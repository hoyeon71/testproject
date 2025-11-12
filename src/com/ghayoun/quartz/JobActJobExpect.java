package com.ghayoun.quartz;

import org.quartz.JobExecutionContext;
import org.quartz.JobExecutionException;
import org.quartz.StatefulJob;
import org.springframework.scheduling.quartz.QuartzJobBean;

import java.io.*;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.*;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.mina.*;
import com.ghayoun.works.domain.*;
import com.ghayoun.works.service.*;
import com.ghayoun.common.util.*;
import com.ghayoun.ctm.CtmDb;

public class JobActJobExpect extends QuartzJobBean {
	private static final Logger logger = LoggerFactory.getLogger(JobActJobExpect.class);
	private static final Lock QLOCK = new ReentrantLock();
	
	private static JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
	
	private static List<String> chkJobList = new ArrayList<String>();
	private static String new_day_h = "";
	private static String order_ymd = "";
	
	private static String chkCurDate = "";
	protected void executeInternal(JobExecutionContext jobExecutionContext) throws JobExecutionException {
		
		if(com.ghayoun.my.MyInfo.getInstance().isQ()){
		
		if(QLOCK.tryLock()){try{
			//Quartz Day Check
			String curDate = CommonUtil.getCurDate("YMD");
			if(!chkCurDate.equals(curDate)){
				logger.info("Quartz Day Check >> "+curDate);
				chkCurDate = curDate;
			}
			
			chkJobList.clear();
			new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
			order_ymd = CommonUtil.getCurOrderYmd(new_day_h);
			if( !JobNewDay.bRun ){
				Map<String, Object> pMap = new HashMap<String, Object>();
				try{
					this.prcActjobAvg();
					//logger.info("[Avg] chkJobListSize : " +chkJobList.size());
					
					this.prcActjobNoneLkExpectDate();
					//logger.info("[ExpectDate] chkJobListSize : " +chkJobList.size());
					
					loopExpectDate(this.getActJobNoneLkList());
					//logger.info("[Complete] chkJobListSize : " +chkJobList.size());
					
					chkJobList.clear();
				}catch(Exception e){
					logger.error("[Exception] : " + e);
				}
				
			}
		}finally{QLOCK.unlock();}}
		
		}
	}
	
	private void prcActjobAvg() throws Exception{
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			conn.setAutoCommit(false);
			
			String minOrderYmd = CommonUtil.getDateAddYMD(order_ymd, 0, 0, Integer.parseInt(CommonUtil.getMessage("EXPECT_DATE.ADDDAY")) );
			
			List<Map<String,String>> jobList = new ArrayList<Map<String,String>>();
			
			sql.setLength(0);
			sql.append( "\n 	select t.job_id, round( sum(s.sec*w)/sum(s.w) ) as avg_sec  ");
			sql.append( "\n  from ws_act_job t, ( select order_ymd, job_id, ver_seq   ");
			sql.append( "\n  			,getDateDiffSec(start_date,end_date) as sec	");
			sql.append( "\n  			,row_number() over (PARTITION BY job_id order by order_ymd, run_cnt) as w	");
			sql.append( "\n  		from ws_act_job_his  ");
			sql.append( "\n  		where order_ymd > '"+minOrderYmd+"' and avg_yn='Y' and job_status = '04' and job_gb not in ('DU','SM') and force_ok <> 'Y' ");
			sql.append( "\n 			and order_ymd < '"+order_ymd+"' ) s  ");
			sql.append( "\n 	where 1=1 ");
			sql.append( "\n 	and t.order_ymd = '"+order_ymd+"' ");
			sql.append( "\n 	and t.o_avg_sec is null ");
			sql.append( "\n  and s.job_id = t.job_id and s.ver_seq = t.ver_seq ");
			sql.append( "\n  group by t.job_id  ");
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			
			while(rs.next()){
				Map<String,String> m = new HashMap<String,String>();
				m.put("job_id", CommonUtil.isNull(rs.getString("job_id")));
				m.put("avg_sec", CommonUtil.isNull(rs.getString("avg_sec")));
				
				jobList.add(m);
			}
			rs.close();rs=null;
			ps.close();ps=null;
			
			if(jobList.size()>0){
				sql.setLength(0);
				sql.append( "	update ws_act_job set o_avg_sec = ? where order_ymd = ? and job_id = ? ");
				ps = conn.prepareStatement(sql.toString());
				for(int i=0;i<jobList.size();i++){
					Map<String,String> m = jobList.get(i);
					
					ps.setInt(1,Integer.parseInt(m.get("avg_sec")) );
					ps.setString(2,order_ymd );
					ps.setString(3,m.get("job_id") );
					
					ps.addBatch();
					if(i%1000==0) ps.executeBatch();
				}
				ps.executeBatch();
				ps.close();ps=null;
			}
			jobList.clear();
			
			sql.setLength(0);
			sql.append( "\n 	update ws_act_job_his t set  ");
			sql.append( "\n  	avg_yn = 'N'  ");
			sql.append( "\n  where 1=1  ");
			sql.append( "\n  and exists ( select 1 from (  ");
			sql.append( "\n                  select t1.order_ymd, t1.job_id, t1.ver_seq, t1.run_cnt  ");
			sql.append( "\n                      ,FLOOR(t2.o_avg_sec*0.2) as sec_min, CEIL(t2.o_avg_sec*1.8) as sec_max, getDateDiffSec(t1.start_date,t2.end_date) as sec  ");
			sql.append( "\n                  from ws_act_job_his t1,  ws_act_job t2  ");
			sql.append( "\n                  where 1=1  ");
			sql.append( "\n                  and t1.order_ymd = t2.order_ymd and t1.job_id = t2.job_id and t1.ver_seq = t2.ver_seq   ");
			sql.append( "\n                  and t1.order_ymd > '"+minOrderYmd+"' and t1.order_ymd < '"+order_ymd+"'  ");
			sql.append( "\n                  and t1.avg_yn='Y' and t1.job_status = '04' and t1.job_gb not in ('DU','SM') and t1.force_ok <> 'Y'   ");
			sql.append( "\n                  and t2.o_avg_sec is not null  ");
			sql.append( "\n                  ) s where 1=1  ");
			sql.append( "\n                and (s.sec_min > s.sec or s.sec > s.sec_max)  ");
			sql.append( "\n                and t.order_ymd = s.order_ymd and t.job_id = s.job_id and t.ver_seq = s.ver_seq and t.run_cnt = s.run_cnt   ");
			sql.append( "\n              )  ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			ps.executeUpdate();
			ps.close();ps=null;
			
			sql.setLength(0);
			sql.append( "\n 	select t.job_id, round( sum(s.sec*w)/sum(s.w) ) as avg_sec  ");
			sql.append( "\n  from ws_act_job t, ( select order_ymd, job_id, ver_seq   ");
			sql.append( "\n  			,getDateDiffSec(start_date,end_date) as sec	");
			sql.append( "\n  			,row_number() over (PARTITION BY job_id order by order_ymd, run_cnt) as w	");
			sql.append( "\n  		from ws_act_job_his  ");
			sql.append( "\n  		where order_ymd > '"+minOrderYmd+"' and avg_yn='Y' and job_status = '04' and job_gb not in ('DU','SM') and force_ok <> 'Y' ");
			sql.append( "\n 			and order_ymd < '"+order_ymd+"' ) s  ");
			sql.append( "\n 	where 1=1 ");
			sql.append( "\n 	and t.order_ymd = '"+order_ymd+"' ");
			sql.append( "\n 	and t.avg_sec is null ");
			sql.append( "\n  and s.job_id = t.job_id and s.ver_seq = t.ver_seq ");
			sql.append( "\n  group by t.job_id  ");
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			
			while(rs.next()){
				Map<String,String> m = new HashMap<String,String>();
				m.put("job_id", CommonUtil.isNull(rs.getString("job_id")));
				m.put("avg_sec", CommonUtil.isNull(rs.getString("avg_sec")));
				
				jobList.add(m);
			}
			rs.close();rs=null;
			ps.close();ps=null;
			
			if(jobList.size()>0){
				sql.setLength(0);
				sql.append( "	update ws_act_job set avg_sec = ? where order_ymd = ? and job_id = ? ");
				ps = conn.prepareStatement(sql.toString());
				for(int i=0;i<jobList.size();i++){
					Map<String,String> m = jobList.get(i);
					
					ps.setInt(1,Integer.parseInt(m.get("avg_sec")) );
					ps.setString(2,order_ymd );
					ps.setString(3,m.get("job_id") );
					
					ps.addBatch();
					if(i%1000==0) ps.executeBatch();
				}
				ps.executeBatch();
				ps.close();ps=null;
				
				sql.setLength(0);
				sql.append( "	update ws_def_job set avg_sec = ? where job_id = ? ");
				ps = conn.prepareStatement(sql.toString());
				for(int i=0;i<jobList.size();i++){
					Map<String,String> m = jobList.get(i);
					
					ps.setInt(1,Integer.parseInt(m.get("avg_sec")) );
					ps.setString(2,m.get("job_id") );
					
					ps.addBatch();
					if(i%1000==0) ps.executeBatch();
				}
				ps.executeBatch();
				ps.close();ps=null;
			}
			jobList.clear();
			
			conn.commit();
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			throw e;
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
	}

	private void prcActjobNoneLkExpectDate() throws Exception{
		Connection conn = null;
		PreparedStatement ps = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			conn.setAutoCommit(false);
			
			sql.setLength(0);
			sql.append( "\n 	update ws_act_job t set  ");
			sql.append( "\n  	expect_date = (case   ");
			//sql.append( "\n  						when confirm_yn = 'Y' or hold_yn='Y' then null  ");
			sql.append( "\n  						when to_timestamp(getJobStartTime(order_ymd_r,'"+new_day_h+"',sched_time_h,sched_time_m)||'00','yyyymmddhh24miss') < current_timestamp then current_timestamp  ");
			sql.append( "\n  					else to_timestamp(getJobStartTime(order_ymd_r,'"+new_day_h+"',sched_time_h,sched_time_m)||'00','yyyymmddhh24miss') end ) ");
			sql.append( "\n 	where 1=1 ");
			sql.append( "\n 	and order_ymd = '"+order_ymd+"' ");
			sql.append( "\n 	and job_status in ('01','SB') ");
			sql.append( "\n 	and not exists ( select 1 from ws_act_job_lk where order_ymd = t.order_ymd and job_id = t.job_id) ");
			sql.append( "\n 	and not exists (  ");
			sql.append( "\n 			select 1 from ws_job_info s1, ws_plan_act_lk s2  ");
			sql.append( "\n 			where t.job_id = s1.job_id and t.ver_seq = s1.ver_seq    ");
			sql.append( "\n 			and s1.job_kind = 'IPL'    ");
			sql.append( "\n 			and s1.job_kind = s2.job_kind  ");
			sql.append( "\n 			and t.order_ymd = s2.order_ymd  ");
			sql.append( "\n 			and s1.job_work = s2.plan  ");
			sql.append( "\n 			and t.cmd_node = s2.cmd_node  ");
			sql.append( "\n 			and s1.job_grp = s2.job_grp  ");
			sql.append( "\n 			and s2.in_cmd_node <> '-'  ");
			sql.append( "\n 	)  ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			ps.executeUpdate();
			
			conn.commit();
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			throw e;
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
	}
	
	private void prcActjobExpectDate(String job_id, String expect_date) throws Exception{
		Connection conn = null;
		PreparedStatement ps = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			conn.setAutoCommit(false);
			
			sql.setLength(0);
			sql.append( "\n 	update ws_act_job set  ");
			if("".equals(expect_date)) sql.append( "\n  	expect_date = null ");
			else sql.append( "\n  	expect_date = to_timestamp('"+expect_date+"','yyyymmddhh24miss') ");
			sql.append( "\n 	where 1=1 ");
			sql.append( "\n 	and order_ymd = '"+order_ymd+"' ");
			sql.append( "\n 	and job_id = '"+job_id+"' ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			ps.executeUpdate();
			
			conn.commit();
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			throw e;
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
	}
	

	private List<Map<String,String>> getActJobNoneLkList() throws Exception{
		String SYSTEM_GB = CommonUtil.getMessage("SYSTEM.GB");
		String Q_JOB_NDR_YN = CommonUtil.getMessage("Q_JOB_NDR_YN");
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		StringBuffer sql = new StringBuffer();
		List<Map<String,String>> mJobs = new ArrayList<Map<String,String>>();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			sql.setLength(0);
			sql.append( "\n 	select t.job_id, t1.job_kind, t1.job_work, t.cmd_node, t1.job_grp  ");
			sql.append( "\n  		,cc.c_etc_5 as svr_grp 									");
			sql.append( "\n  from ws_act_job t left outer join ws_job_info t1 on t.job_id = t1.job_id and t.ver_seq = t1.ver_seq ");
			sql.append( "\n 							left outer join ws_custom_code cc on cc.c_gb='CMD_NODE' and t.cmd_node = cc.c_cd ");
			sql.append( "\n 	where 1=1 ");
			sql.append( "\n 	and t.order_ymd = '"+order_ymd+"' ");
			sql.append( "\n 	and t1.job_kind in ('NORMAL','IPL','IPL_D','DR') ");
			sql.append( "\n 	and not exists ( select 1 from ws_act_job_lk where order_ymd = t.order_ymd and job_id = t.job_id) ");
			sql.append( "\n 	and exists ( select 1 from ws_act_job_lk where order_ymd = t.order_ymd and in_job_id = t.job_id) ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			
			while(rs.next()){
				if("DR".equals(SYSTEM_GB) && "N".equals(Q_JOB_NDR_YN) ){
					if( !CommonUtil.isNull(rs.getString("svr_grp")).startsWith("DR-") ) continue;
				}
				
				Map<String,String> m = new HashMap<String,String>();
				m.put("job_id", CommonUtil.isNull(rs.getString("job_id")));
				m.put("job_kind", CommonUtil.isNull(rs.getString("job_kind")));
				m.put("job_work", CommonUtil.isNull(rs.getString("job_work")));
				m.put("cmd_node", CommonUtil.isNull(rs.getString("cmd_node")));
				m.put("job_grp", CommonUtil.isNull(rs.getString("job_grp")));
				mJobs.add(m);
			}
			rs.close();rs=null;
			ps.close();ps=null;
			
			sql.setLength(0);
			sql.append( "\n 	select t.job_id, t1.job_kind, t1.job_work, t.cmd_node, t1.job_grp  ");
			sql.append( "\n  		,cc.c_etc_5 as svr_grp 									");
			sql.append( "\n  from ws_act_job t left outer join ws_job_info t1 on t.job_id = t1.job_id and t.ver_seq = t1.ver_seq ");
			sql.append( "\n 							left outer join ws_custom_code cc on cc.c_gb='CMD_NODE' and t.cmd_node = cc.c_cd ");
			sql.append( "\n 	where 1=1 ");
			sql.append( "\n 	and t.order_ymd = '"+order_ymd+"' ");
			sql.append( "\n 	and t1.job_kind = 'IPL' ");
			sql.append( "\n 	and not exists ( select 1 from ws_act_job_lk where order_ymd = t.order_ymd and job_id = t.job_id) ");
			sql.append( "\n 	and not exists (  ");
			sql.append( "\n 			select 1 from ws_plan_act_lk  ");
			sql.append( "\n 			where job_kind = t1.job_kind  ");
			sql.append( "\n 			and order_ymd = t.order_ymd  ");
			sql.append( "\n 			and plan = t1.job_work  ");
			sql.append( "\n 			and cmd_node = t.cmd_node  ");
			sql.append( "\n 			and job_grp = t1.job_grp  ");
			sql.append( "\n 			and in_cmd_node <> '-'  ");
			sql.append( "\n 	)  ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			
			while(rs.next()){
				if("DR".equals(SYSTEM_GB) && "N".equals(Q_JOB_NDR_YN) ){
					if( !CommonUtil.isNull(rs.getString("svr_grp")).startsWith("DR-") ) continue;
				}
				
				Map<String,String> m = new HashMap<String,String>();
				m.put("job_id", CommonUtil.isNull(rs.getString("job_id")));
				m.put("job_kind", CommonUtil.isNull(rs.getString("job_kind")));
				m.put("job_work", CommonUtil.isNull(rs.getString("job_work")));
				m.put("cmd_node", CommonUtil.isNull(rs.getString("cmd_node")));
				m.put("job_grp", CommonUtil.isNull(rs.getString("job_grp")));
				mJobs.add(m);
			}
			
		}catch(Exception e){
			throw e;
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		return mJobs;
	}
	
	private void loopExpectDate(List<Map<String,String>> mJobs) throws Exception{
		
		List<Map<String,String>> _mJobs = new ArrayList<Map<String,String>>();
		for(int n=0;n<mJobs.size();n++){
			String job_id = mJobs.get(n).get("job_id");
			String job_kind = mJobs.get(n).get("job_kind");
			
			Map<String, Object> pMap = new HashMap<String, Object>();
			pMap.put("s_order_ymd", order_ymd);
			pMap.put("s_in_job_id",job_id);
			List<JobBean> actJobList = jobService.dGetActJobLkList(pMap);
			if(actJobList.size()==0 && "IPL".equals(job_kind)){
				actJobList = getActJobNoneLkGrpLkList(mJobs.get(n));
			}
			for(int i=0; i<actJobList.size();i++ ){
				String _job_id = actJobList.get(i).getJob_id();
				String _job_status = actJobList.get(i).getJob_status();
				
				String _job_kind = actJobList.get(i).getJob_kind();
				String _job_work = actJobList.get(i).getJob_work();
				String _cmd_node = actJobList.get(i).getCmd_node();
				String _job_grp = actJobList.get(i).getJob_grp();
				
				if(chkJobList.contains(_job_id)) continue;
				if(!("01".equals(_job_status) || "SB".equals(_job_status))) continue;
				
				Map<String,String> m = new HashMap<String,String>();
				m.put("job_id", _job_id);
				m.put("job_kind", _job_kind);
				m.put("job_work", _job_work);
				m.put("cmd_node", _cmd_node);
				m.put("job_grp", _job_grp);
				
				String expect_date = getExpectDate(m);
				this.prcActjobExpectDate(_job_id, expect_date);
				
				_mJobs.add(m);
				chkJobList.add(_job_id);
			}
		}
		mJobs.clear();
		mJobs = null;
		
		if(_mJobs.size()>0) loopExpectDate(_mJobs);
	}
	
	
	
	private String getExpectDate(Map<String,String> mJob) throws Exception{
		
		int addSec = Integer.parseInt(CommonUtil.getMessage("EXPECT_DATE.ADDSEC"));
		
		String job_id = mJob.get("job_id");
		String job_kind = mJob.get("job_kind");
		
		Map<String, Object> pMap = new HashMap<String, Object>();
		pMap.put("s_order_ymd", order_ymd);
		pMap.put("s_job_id", job_id);
		List<JobBean> actJobLkList = jobService.dGetActJobLkList(pMap);
		
		if(actJobLkList.size()==0 && "IPL".equals(job_kind)){
			actJobLkList = getActJobLastLkGrpLkList(mJob);
		}
		
		Map<String,List<Map<String,String>>> mAnd = new HashMap<String,List<Map<String,String>>>();
		String key = "";
		for(int i=0; i<actJobLkList.size();i++ ){
			JobBean bean = actJobLkList.get(i);
			
			String in_opt = bean.getIn_opt();
			
			if(i==0){
				key = i+"";
				mAnd.put(key, new ArrayList<Map<String,String>>());
			}
			
			Map<String,String> m = new HashMap<String,String>();
			m.put("in_job_id", bean.getIn_job_id());
			m.put("in_ret", bean.getIn_ret());
			m.put("in_job_status", CommonUtil.isNull(bean.getIn_job_status()));
			m.put("start_date", CommonUtil.isNull(bean.getStart_date()));
			m.put("end_date", CommonUtil.isNull(bean.getEnd_date()));
			m.put("avg_sec", CommonUtil.isNull(bean.getAvg_sec()));
			m.put("expect_date", CommonUtil.isNull(bean.getExpect_date()));
			mAnd.get(key).add(m);
			
			if("O".equals(in_opt)){
				key = (Integer.parseInt(key)+1)+"";
				mAnd.put(key, new ArrayList<Map<String,String>>());
			}
		}
		
		Map<String,Long> mRet = new HashMap<String,Long>();
		Iterator<String> iter = mAnd.keySet().iterator();
		while(iter.hasNext()){
			String mAnd_k = iter.next();
			
			List<Map<String,String>> mJobList = mAnd.get(mAnd_k);
			
			if(mJobList.size()>0){
				long iRet = 0;
				boolean bChk = true;
				for(int i=0;i<mJobList.size();i++){
					Map<String,String> m = mJobList.get(i);
					String in_job_id = m.get("in_job_id");
					String in_ret = m.get("in_ret");
					String in_job_status = m.get("in_job_status");
					String start_date = m.get("start_date");
					String end_date = m.get("end_date");
					String avg_sec = m.get("avg_sec");
					String expect_date = m.get("expect_date");
					
					if("C".equals(in_ret)){
						if(!CtmDb.getInstance().isCond(CommonUtil.getMessage("MY.CTM.DATA_CENTER"), in_job_id, order_ymd)){
							bChk=false;break;
						}else{
							continue;
						}
					}
					if("S".equals(in_ret) && "03".equals(in_job_status)){
						bChk=false;break;
					}
					if("E".equals(in_ret) && "04".equals(in_job_status)){
						bChk=false;break;
					}
					if("RO".equals(in_job_status) || "KL".equals(in_job_status) || "".equals(in_job_status) ){
						bChk=false;break;
					}
					if("".equals(end_date) && "".equals(avg_sec)){
						bChk=false;break;
					}
					
					String sTmp = "";
					if(!"".equals(end_date)){ 
						sTmp = end_date;
						avg_sec = "0";
					}else if(!"".equals(start_date))  sTmp = start_date;
					else if(!"".equals(expect_date))  sTmp = expect_date;
					else{
						bChk=false;break;
					}
					
					if(iRet==0) iRet = Long.parseLong(sTmp);
					
					int iAvgSec = Integer.parseInt(avg_sec)+addSec;
					if(!"".equals(start_date) && "".equals(end_date)){
						 String cur_date = CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS");
						 int iCurSec = CommonUtil.getDiffTimeSec(start_date, cur_date);
						 if(iAvgSec<iCurSec) iAvgSec=iCurSec;
					}
					
					long iTmp = Long.parseLong(CommonUtil.getDateAddSec(sTmp, iAvgSec));
					if(iTmp>iRet) iRet = iTmp;
					
				}
				
				if(bChk && iRet>0) mRet.put(mAnd_k, iRet);
			}
			
		}
		
		if(mRet.isEmpty()) return "";
		long iRet = 0;
		Iterator<String> iterRet = mRet.keySet().iterator();
		while(iterRet.hasNext()){
			String mAnd_k = iterRet.next();
			long iTmp = mRet.get(mAnd_k);
			
			if(iRet==0){
				iRet = iTmp;
			}else if(iTmp<iRet){
				iRet = iTmp;
			}
		}
		
		return iRet+"";
	}
	
	private List<JobBean> getActJobNoneLkGrpLkList(Map<String,String> mJob) throws Exception{
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		StringBuffer sql = new StringBuffer();
		List<JobBean> jobList = new ArrayList<JobBean>();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			sql.setLength(0);
			sql.append( "\n 	select    ");
			sql.append( "\n  		t1.job_id, t2.job_kind, t2.job_work, t1.cmd_node, t2.job_grp, t1.job_status  ");
			sql.append( "\n  from  ws_act_job t1 left outer join ws_job_info t2 on t1.job_id = t2.job_id and t1.ver_seq = t2.ver_seq  ");
			sql.append( "\n  where 1=1  ");
			sql.append( "\n  and t1.job_status <> '99'  ");
			sql.append( "\n  and t2.job_kind = '"+mJob.get("job_kind")+"'  ");
			sql.append( "\n  and t1.order_ymd = '"+order_ymd+"' ");
			sql.append( "\n  and t2.job_work = '"+mJob.get("job_work")+"'  ");
			sql.append( "\n  and not exists ( select 1 from ws_act_job_lk where order_ymd = t1.order_ymd and job_id = t1.job_id)  ");
			sql.append( "\n  and exists (    ");
			sql.append( "\n  			select 1 from ws_plan_act_lk s  ");
			sql.append( "\n  			where 1=1  ");
			sql.append( "\n              and s.job_kind = t2.job_kind    ");
			sql.append( "\n  			and s.order_ymd = t1.order_ymd    ");
			sql.append( "\n  			and s.plan = t2.job_work  ");
			sql.append( "\n              and s.cmd_node = t1.cmd_node  ");
			sql.append( "\n              and s.job_grp = t2.job_grp  ");
			sql.append( "\n              and s.in_cmd_node = '"+mJob.get("cmd_node")+"'  ");
			sql.append( "\n              and s.in_job_grp = '"+mJob.get("job_grp")+"'  ");
			sql.append( "\n  )   ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			
			while(rs.next()){
				JobBean bean = new JobBean();
				bean.setJob_id(CommonUtil.isNull(rs.getString("job_id")));
				bean.setJob_kind(CommonUtil.isNull(rs.getString("job_kind")));
				bean.setJob_work(CommonUtil.isNull(rs.getString("job_work")));
				bean.setCmd_node(CommonUtil.isNull(rs.getString("cmd_node")));
				bean.setJob_grp(CommonUtil.isNull(rs.getString("job_grp")));
				bean.setJob_status(CommonUtil.isNull(rs.getString("job_status")));
				
				jobList.add(bean);
			}
			
		}catch(Exception e){
			throw e;
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		return jobList;
	}
	
	private List<JobBean> getActJobLastLkGrpLkList(Map<String,String> mJob) throws Exception{
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		StringBuffer sql = new StringBuffer();
		List<JobBean> jobList = new ArrayList<JobBean>();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			sql.setLength(0);
			sql.append( "\n 	select    ");
			sql.append( "\n  		t1.job_id as in_job_id, 'S' as in_ret, 'A' as in_opt, t1.job_status as in_job_status, t1.avg_sec  ");
			sql.append( "\n  		,to_char(t1.start_date,'yyyymmddhh24miss') as start_date  ");
			sql.append( "\n  		,to_char(t1.end_date,'yyyymmddhh24miss') as end_date  ");
			sql.append( "\n  		,to_char(t1.expect_date,'yyyymmddhh24miss') as expect_date  ");
			sql.append( "\n  		,s.or_grp, s.in_cmd_node, s.in_job_grp  ");
			sql.append( "\n  from  ws_act_job t1 left outer join ws_job_info t2 on t1.job_id = t2.job_id and t1.ver_seq = t2.ver_seq  ");
			sql.append( "\n  						left outer join ws_plan_act_lk s  ");
			sql.append( "\n  										on s.job_kind = t2.job_kind and s.order_ymd = t1.order_ymd and s.plan = t2.job_work ");
			sql.append( "\n  										and s.in_cmd_node = t1.cmd_node and s.in_job_grp = t2.job_grp ");
			sql.append( "\n  where 1=1  ");
			sql.append( "\n  and s.cmd_node = '"+mJob.get("cmd_node")+"'  ");
			sql.append( "\n  and s.job_grp = '"+mJob.get("job_grp")+"'  ");
			sql.append( "\n  and t1.job_status <> '99'  ");
			sql.append( "\n  and t2.job_kind = '"+mJob.get("job_kind")+"'  ");
			sql.append( "\n  and t1.order_ymd = '"+order_ymd+"' ");
			sql.append( "\n  and t2.job_work = '"+mJob.get("job_work")+"'  ");
			sql.append( "\n  and not exists ( select 1 from ws_act_job_lk where order_ymd = t1.order_ymd and in_job_id = t1.job_id)  ");
			sql.append( "\n  order by  s.or_grp, s.in_cmd_node, s.in_job_grp  ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			
			while(rs.next()){
				JobBean bean = new JobBean();
				bean.setIn_job_id(CommonUtil.isNull(rs.getString("in_job_id")));
				bean.setIn_ret(CommonUtil.isNull(rs.getString("in_ret")));
				bean.setIn_opt(CommonUtil.isNull(rs.getString("in_opt")));
				bean.setIn_job_status(CommonUtil.isNull(rs.getString("in_job_status")));
				bean.setAvg_sec(CommonUtil.isNull(rs.getString("avg_sec")));
				bean.setStart_date(CommonUtil.isNull(rs.getString("start_date")));
				bean.setEnd_date(CommonUtil.isNull(rs.getString("end_date")));
				bean.setExpect_date(CommonUtil.isNull(rs.getString("expect_date")));
				
				bean.setOr_grp(CommonUtil.isNull(rs.getString("or_grp")));
				bean.setIn_cmd_node(CommonUtil.isNull(rs.getString("in_cmd_node")));
				bean.setIn_job_grp(CommonUtil.isNull(rs.getString("in_job_grp")));
				
				int len = jobList.size();
				if(len>0){
					if(!"".equals(bean.getOr_grp())){
						JobBean _bean = jobList.get(len-1);
						if(!"".equals(_bean.getOr_grp())
								&& bean.getOr_grp().equals(_bean.getOr_grp())
								&& (!bean.getIn_cmd_node().equals(_bean.getIn_cmd_node()) || !bean.getIn_job_grp().equals(_bean.getIn_job_grp()))
								){
							_bean.setIn_opt("O");
						}
					}
				}
				
				jobList.add(bean);
			}
			
		}catch(Exception e){
			throw e;
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		return jobList;
	}
	
}

