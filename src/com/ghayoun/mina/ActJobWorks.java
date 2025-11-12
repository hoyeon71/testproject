package com.ghayoun.mina;

import java.sql.*;
import java.io.*;
import java.net.Socket;
import java.util.*;
import java.util.concurrent.*;
import java.text.*;

import javax.servlet.http.HttpServletRequest;

import name.fraser.neil.plaintext.diff_match_patch;
import name.fraser.neil.plaintext.diff_match_patch.Diff;
import net.sf.json.JSONObject;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.common.util.*;
import com.ghayoun.works.domain.*;
import com.ghayoun.works.service.*;

import com.ghayoun.ctm.*;
import com.ghayoun.ctm.bean.CtmInfoBean;
import com.ghayoun.my.*;
import com.ibatis.sqlmap.client.SqlMapClient;
import com.ibatis.sqlmap.client.SqlMapSession;

public class ActJobWorks {
	private static final ActJobWorks actJobWorks = new ActJobWorks();
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private static final ExecutorService ES_SYSOUT = Executors.newFixedThreadPool(10);
	private static final ExecutorService ES_END = Executors.newFixedThreadPool(5);
	private static final ExecutorService ES_CTM = Executors.newFixedThreadPool(2);
	
	private static final Set<String> SYSOUT_JOBS = new HashSet<String>();
	private ActJobWorks(){
		
	}
	
	public static ActJobWorks getInstance(){
		return actJobWorks;
	}
	
	public String prcActJob(SqlMapSession smss
								, String flag, String order_ymd, String job_id, String run_cnt
								, String job_status, String start_date, String end_date, String cmd_node_r ) throws Exception{
		
		
		logger.debug("ActJobWorks prcActJob.");		
		
		String r_out = "";
		try{
			Map<String, Object> rMap = new HashMap<String, Object>();
			rMap.put("flag", flag);
			rMap.put("order_ymd", order_ymd);
			rMap.put("job_id", job_id);
			rMap.put("run_cnt", run_cnt);
			rMap.put("job_status", job_status);
			rMap.put("start_date", start_date);
			rMap.put("end_date", end_date);
			
			if(!"".equals(cmd_node_r)) rMap.put("cmd_node_r", cmd_node_r);
			
			rMap.put("ss_user_cd", "SYSTEM");
			rMap.put("ss_user_ip", "0.0.0.0");
			smss.queryForObject("WORKS_PRC.spActJobActPrc",rMap);
			
			logger.debug("ActJobWorks prcActJob WORKS_PRC.spActJobActPrc.");
			
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			r_out = CommonUtil.isNull(rMap.get("r_out"));
			
			if( "03".equals(job_status) || "04".equals(job_status) ){
				if("Y".equals(CommonUtil.getMessage("SITE.ALERT."+job_status+".YN"))){
					ES_END.submit(new ActJobAlertRun(order_ymd,job_id));
				}
			} 
			if( "04".equals(job_status) ){
				if("Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN"))){
					ES_CTM.submit(new ActJobCtmCondRun(order_ymd,job_id));
				}
			}
			
		}catch(DefaultServiceException e){
			logger.error("[prcActJob][DefaultServiceException] : " + e);
			throw e;
		}catch(Exception e){
			logger.error("[prcActJob][Exception] : " + e);
			throw e;
		}
		
		return r_out;
	}
	
	public boolean prcActJob(String flag, String order_ymd, String job_id, String run_cnt
								, String job_status, String start_date, String end_date ){
		
		boolean bChk = false;
		
		Map<String, Object> pMap = new HashMap<String, Object>();
		
		Map<String, String> rMap = new HashMap<String, String>();
		String r_code = "";
		try{
			JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
			
			pMap.put("flag", flag);
			pMap.put("order_ymd", order_ymd);
			pMap.put("job_id", job_id);
			pMap.put("run_cnt", run_cnt);
			pMap.put("job_status", job_status);
			pMap.put("start_date", start_date);
			pMap.put("end_date", end_date);
			
			pMap.put("ss_user_cd", "SYSTEM");
			pMap.put("ss_user_ip", "0.0.0.0");
			
			rMap = jobService.dPrcActJobActNoSync(pMap);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			
			bChk = true;
			
			/*
			if( "03".equals(job_status)||"04".equals(job_status) ){
				Map<String, Object> m = new HashMap<String, Object>();
				m.put("s_order_ymd", order_ymd);
				m.put("job_id", job_id);
				m.put("s_sysout_yn", "N");
				List<JobBean> beanList = jobService.dGetActJobHisList(m);
				if(beanList.size()>0){
					prcActJobSysout(beanList);
				}
			}
			*/
			if( "03".equals(job_status) || "04".equals(job_status) ){
				if("Y".equals(CommonUtil.getMessage("SITE.ALERT."+job_status+".YN"))){
					ES_END.submit(new ActJobAlertRun(order_ymd,job_id));
				}
			} 
			if( "04".equals(job_status) ){
				if("Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN"))){
					ES_CTM.submit(new ActJobCtmCondRun(order_ymd,job_id));
				}
			}
		}catch(DefaultServiceException e){
			logger.error("[prcActJob][DefaultServiceException] : " + e);
		}catch(Exception e){
			logger.error("[prcActJob][Exception] : " + e);
		}
		
		return bChk;
	}
	
	public String prcActJobCLI(String host, String act_gb, String order_ymd, String job_id){
		String ret = "-1";
		Map<String, Object> pMap = new HashMap<String, Object>();
		Map<String, String> rMap = new HashMap<String, String>();
		String r_code = "";
		
		String flag = "";
		try{
			JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
			
			//job_confirm,job_hold,job_free,job_order,job_order_hold
			if( "job_order".equals(act_gb) || "job_order_hold".equals(act_gb) ){
				pMap.clear();
				pMap.put("job_id", job_id);
				pMap.put("approval_order_yn", CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.A"));
				List<JobBean> jobList = jobService.dGetDefJobList(pMap);
				if(jobList.size()==0) throw new Exception("["+job_id+"] Job is empty.");
				
				flag = "job_order";
				pMap.clear();
				pMap.put("flag", flag);
				pMap.put("order_ymd", order_ymd);
				pMap.put("job_id", job_id);
				if("job_order_hold".equals(act_gb)) pMap.put("hold_yn", "Y");
				
				pMap.put("ss_user_cd", "API");
				pMap.put("ss_user_ip", host);
				jobService.dPrcDefJobOrder(pMap);
			}else if( "job_confirm".equals(act_gb) || "job_hold".equals(act_gb) || "job_free".equals(act_gb) ){
				pMap.clear();
				pMap.put("s_order_ymd", order_ymd);
				pMap.put("job_id", job_id);
				pMap.put("s_del_yn", "N");
				List<JobBean> jobList = jobService.dGetActJobList(pMap);
				if(jobList.size()==0) throw new Exception("["+order_ymd+"]["+job_id+"] Job is empty.");
				
				flag = act_gb;
				pMap.clear();
				pMap.put("flag", flag);
				pMap.put("order_ymd", order_ymd);
				pMap.put("job_id", job_id);
				
				pMap.put("ss_user_cd", "API");
				pMap.put("ss_user_ip", host);
				jobService.dPrcActJobAct(pMap);
			}else {
				throw new Exception("[act:"+act_gb+"] Action is Unsupported.");
			}
			
			ret = "["+act_gb+"]["+order_ymd+"]["+job_id+"] Action is Completed.";
		}catch(Exception e){
			ret = e.getMessage();
		}
		
		return ret;
	}
	
	
	//sysout--
	public void prcActJobSysouts(List<JobBean> beanList){
		try{
			initChkNodeSys();
			for(int i=0;i<beanList.size();i++){
				JobBean bean = beanList.get(i);
				String key = bean.getOrder_ymd()+bean.getJob_id()+bean.getRun_cnt();
				
				if(SYSOUT_JOBS.contains(key)) continue;
				ES_SYSOUT.submit(new ActJobSysoutRun(key,bean));
			}
		}catch (Exception e) {
			logger.error("[prcActJobSysouts Exception] : " + e);
		}
	}

	private void initChkNodeSys() {
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			conn.setAutoCommit(false);
			
			sql.setLength(0);
			sql.append( 	"\n delete from ws_chk_node_sys t where not exists (select 1 from ws_job_info where job_id = t.job_id and del_yn='N' )	");
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			ps.executeUpdate();
			ps.close();ps=null;
			
			sql.setLength(0);
			sql.append( 	"\n delete from ws_chk_node_sys t where exists ( select 1 from ws_act_job where order_ymd = t.order_ymd and job_id = t.job_id and job_status = '99' )	");
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			ps.executeUpdate();
			ps.close();ps=null;
			
			conn.commit();
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			
			logger.error("[initChkNodeSys Exception] : " + e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
	}
	
	private boolean _prcActJobSysout(JobBean bean) throws Exception{
		boolean bChk = false;
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		try{
			String output = "";
			
			String cmd_node = CommonUtil.isNull(bean.getCmd_node());
			String cmd_node_r = CommonUtil.isNull(bean.getCmd_node_r());
			String job_gb = CommonUtil.isNull(bean.getJob_gb());
			
			if("DU".equals(job_gb)){
				output = "Server is null or Job is Dummy";
				bChk = true;
			}else{
				if("".equals(cmd_node_r)){
					output = "Server is unknown";
					bChk = true;
				}else{
					if( MyInfo.getInstance().isAgLive(cmd_node_r) ){
						output = MyExe.getInstance().getSysout(job_gb,cmd_node_r,bean.getOrder_ymd(),bean.getJob_id(),bean.getRun_cnt());
						bChk = true;
						
						if("".equals(output)) output = "Sysout is null. Check Sysout File or Check Tcp.("+cmd_node_r+")";
					}else{
						bChk = true;
						
						output = "Agent not connected.("+cmd_node_r+")";
					}	
				}
			}
			
			
			if(bChk){
				conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
				conn.setAutoCommit(false);
				
				sql.setLength(0);
				sql.append( 	"\n update ws_act_job_his set   ");
				if( !"".equals(output) ){
					sql.append( 	"\n sysout_yn = 'Y' ");
				}else{
					sql.append( 	"\n ,sysout_recnt = (sysout_recnt+1) ");
					sql.append( 	"\n ,sysout_yn = (case when sysout_recnt<10 then 'N' else 'Y' end ) ");
				}
				sql.append( 	"\n where order_ymd = '"+bean.getOrder_ymd()+"' and job_id = '"+bean.getJob_id()+"' and run_cnt = "+bean.getRun_cnt()+" ");
				logger.debug(sql.toString());
				ps = conn.prepareStatement(sql.toString());
				ps.executeUpdate();
				
				if( !"".equals(output) ){
					ps.close();ps=null;
					sql.setLength(0);
					sql.append( 	"\n update ws_act_job_sysout set   ");
					sql.append( 	"\n sysout = ?  ");
					sql.append( 	"\n where order_ymd = '"+bean.getOrder_ymd()+"' and job_id = '"+bean.getJob_id()+"' and run_cnt = "+bean.getRun_cnt()+" ");
					logger.debug(sql.toString());
					ps = conn.prepareStatement(sql.toString());
					ps.setString(1, output);
					ps.executeUpdate();
				}
				
				conn.commit();
			}
			
			if( "".equals(output) ) bChk = false;
			
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			throw e;
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return bChk;
	}
	
	class ActJobSysoutRun implements Callable<Integer> {
		private String key = "";
		JobBean jobBean = null;
		
		ActJobSysoutRun(String key, JobBean jobBean){
			this.key = key;
			SYSOUT_JOBS.add(key);
			this.jobBean = jobBean;
		}
		public Integer call(){
	    	try{
	    		boolean bChk = _prcActJobSysout(this.jobBean);
	    		
	    		if(bChk){
	    			if("CHK_L".equals(this.jobBean.getJob_kind()) || "IPL_D_2".equals(this.jobBean.getJob_kind())){
	    				if(parseChkStatus(this.jobBean)) prcChkNodeSys(this.jobBean);
	    			}else if( "CHK_N".equals(this.jobBean.getJob_kind()) && "04".equals(this.jobBean.getJob_status()) ){
	    				prcChkItemDiff(this.jobBean);
	    			}else if( "IPL".equals(this.jobBean.getJob_kind()) ){
	    				prcPlanEnd(this.jobBean);
	    			}
	    		}
	    		
	    		if(SYSOUT_JOBS.contains(this.key)) {
	    			SYSOUT_JOBS.remove(this.key);
	    		}
	    	}catch(Exception e){
	    		logger.error("[ActJobSysoutRun Exception] : ["+this.jobBean.getOrder_ymd()+"]["+this.jobBean.getJob_id()+"]["+this.jobBean.getRun_cnt()+"]" + e);
	    		if(SYSOUT_JOBS.contains(this.key)) {
	    			SYSOUT_JOBS.remove(this.key);
	    		}
	    	}finally{
	    		if(SYSOUT_JOBS.contains(this.key)) {
	    			SYSOUT_JOBS.remove(this.key);
	    		}
			}
	    	return 1;
	    }
	}

	class ActJobAlertRun implements Runnable {
		
		String order_ymd = "";
		String job_id = "";
		ActJobAlertRun(String order_ymd, String job_id){
			this.order_ymd = order_ymd;
			this.job_id = job_id;
		}
		public void run(){
			
			logger.debug("ActJobWorks ActJobAlertRun run.");
			
			com.ghayoun.site.Site.getInstance().jobAlert(this.order_ymd,this.job_id);
	    }
	}
	
	class ActJobCtmCondRun implements Runnable {
		
		String order_ymd = "";
		String job_id = "";
		ActJobCtmCondRun(String order_ymd, String job_id){
			this.order_ymd = order_ymd;
			this.job_id = job_id;
		}
		public void run(){
			actJobCtmAddCond(this.order_ymd,this.job_id);
	    }
	}
	
	public void actJobCtmAddCond(String order_ymd, String job_id){
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			Map<String, String> pMap = new HashMap<String, String>();
			pMap.put("s_order_ymd", order_ymd);
			pMap.put("job_id", job_id);
			
			JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
			JobBean jobBean = jobService.dGetActJobList(pMap).get(0);
			
			String Ctm_cond_nm = CommonUtil.isNull(jobBean.getCtm_cond_nm());
			String Ctm_cond_date = CommonUtil.isNull(jobBean.getCtm_cond_date());
			
			if(!"".equals(Ctm_cond_nm)){
				boolean bChk = CtmDb.getInstance().isCond(CommonUtil.getMessage("MY.CTM.DATA_CENTER"), Ctm_cond_nm, jobBean.getOrder_ymd());
				
				if(bChk){
					if("".equals(Ctm_cond_date)){
						sql.setLength(0);
						sql.append( 	"\n update ws_act_job set ");
						sql.append( 	"\n 	ctm_cond_date = current_timestamp	");
						sql.append( 	"\n 	,ctm_cond_err = null	");
						sql.append( 	"\n where order_ymd = '"+jobBean.getOrder_ymd()+"' and job_id = '"+jobBean.getJob_id()+"'	");
						logger.debug(sql.toString());
						ps = conn.prepareStatement(sql.toString());
						ps.executeUpdate();
						
					}
				}else{
					jobBean.setData_center(CommonUtil.getMessage("MY.CTM.DATA_CENTER"));
					jobBean.setCtm_cond(Ctm_cond_nm);
					
					jobBean.setCtm_err_yn("Y");
					jobBean.setCtm_err("");
					
					if("7".equals(CommonUtil.getMessage("JOB.CTM_COND_TYPE"))){
						EmApi_7.getInstance().addCond(jobBean);
					}else if("9".equals(CommonUtil.getMessage("JOB.CTM_COND_TYPE"))){
						EmApi_9.getInstance().addCond(jobBean);
					}else{
						Map<String, Object> rMap = CtmExe.getInstance().prcAddCond(jobBean.getData_center(), jobBean.getCtm_cond(), jobBean.getOrder_ymd());
						if("1".equals(rMap.get("r_code"))) jobBean.setCtm_err_yn("N");
						else jobBean.setCtm_err(CommonUtil.isNull(rMap.get("r_msg")));
					}
					
					if("Y".equals(CommonUtil.isNull(jobBean.getCtm_err_yn()))){
						if("".equals(Ctm_cond_date)){
							sql.setLength(0);
							sql.append( 	"\n update ws_act_job set ");
							sql.append( 	"\n 	ctm_cond_date = null	");
							sql.append( 	"\n 	,ctm_cond_err = ?	");
							sql.append( 	"\n where order_ymd = '"+jobBean.getOrder_ymd()+"' and job_id = '"+jobBean.getJob_id()+"'	");
							logger.debug(sql.toString());
							ps = conn.prepareStatement(sql.toString());
							ps.setString(1, jobBean.getCtm_err());
							ps.executeUpdate();
							ps.close();ps = null;
							
							sql.setLength(0);
							sql.append( "\n insert into ws_act_job_alarm( ");
							sql.append( "\n order_ymd,job_id,log_seq ");
							sql.append( "\n ,run_cnt,log_gb ");
							sql.append( "\n ,ins_date,ins_user_cd,ins_user_ip ");
							sql.append( "\n )values( ");
							sql.append( "\n '"+jobBean.getOrder_ymd()+"','"+jobBean.getJob_id()+"',(select nvl(max(log_seq),0)+1 from ws_act_job_alarm where order_ymd='"+jobBean.getOrder_ymd()+"' and job_id='"+jobBean.getJob_id()+"' ) ");
							sql.append( "\n ,"+jobBean.getRun_cnt()+",'CC' ");
							sql.append( "\n ,current_timestamp,'SYSTEM','0.0.0.0' ");
							sql.append( "\n ) ");
							ps = conn.prepareStatement(sql.toString());
							ps.executeUpdate();
							
							if("Y".equals(CommonUtil.getMessage("SITE.ALERT.CTM_COND.YN"))){
								com.ghayoun.site.Site.getInstance().jobCtmCondAlert(jobBean);
							}
							
						}
					}else{
						sql.setLength(0);
						sql.append( 	"\n update ws_act_job set ");
						sql.append( 	"\n 	ctm_cond_date = current_timestamp	");
						sql.append( 	"\n 	,ctm_cond_err = null	");
						sql.append( 	"\n where order_ymd = '"+jobBean.getOrder_ymd()+"' and job_id = '"+jobBean.getJob_id()+"'	");
						logger.debug(sql.toString());
						ps = conn.prepareStatement(sql.toString());
						ps.executeUpdate();
						
					}
				}
				
			}
			
		}catch(Exception e){
			logger.error("[actJobCtmAddCond Exception] : " + e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
	}

	private boolean parseChkStatus(JobBean bean) throws Exception{
		boolean bChk = false;
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			sql.setLength(0);
			sql.append( 	"\n select t1.sysout_yn, t2.sysout	");
			sql.append( 	"\n  ,getCCodeEtc('4','CMD_NODE',t1.cmd_node) as os_gb 	");
			sql.append( 	"\n from ws_act_job_his t1 left outer join ws_act_job_sysout t2 on t2.order_ymd=t1.order_ymd and t2.job_id=t1.job_id and t2.run_cnt=t1.run_cnt 	");
			sql.append( 	"\n where t1.order_ymd = '"+bean.getOrder_ymd()+"' and t1.job_id = '"+bean.getJob_id()+"' and t1.run_cnt = "+bean.getRun_cnt()+" ");
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			
			String sysout = "";
			String os_gb = "";
			if(rs.next()){
				if("Y".equals(CommonUtil.isNull(rs.getString("sysout_yn")))){
					sysout = CommonUtil.isNull(rs.getString("sysout"));
					os_gb = CommonUtil.isNull(rs.getString("os_gb"));
				}
			}
			
			if(!"".equals(sysout)){
				
				Map<String,String> rMap = new HashMap<String,String>();
				rMap.put("chk_content", "");
				if("03".equals(bean.getJob_status())){
					rMap.put("chk_status", "03");
				}else{
					String job_gb = CommonUtil.isNull(bean.getJob_gb());
					if( "OU".equals(job_gb) || "IF".equals(job_gb) ){
						rMap = getChkStatusParse(sysout,os_gb,job_gb);
					}else{
						rMap.put("chk_status", "04");
					}
				}
				
				if( !"".equals(CommonUtil.isNull(rMap.get("chk_status"))) ){
					bean.setChk_status(CommonUtil.isNull(rMap.get("chk_status")));
					bean.setChk_content(CommonUtil.isNull(rMap.get("chk_content")));
					bChk = true;
				}
			}
			
		}catch(Exception e){
			throw e;
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return  bChk;
	}
	
	private void prcChkNodeSys(JobBean bean) throws Exception{
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			conn.setAutoCommit(false);
			
			String order_ymd = bean.getOrder_ymd();
			String job_id = bean.getJob_id();
			String run_cnt = bean.getRun_cnt();
			String chk_status = bean.getChk_status();
			String chk_content = bean.getChk_content();
			
			sql.setLength(0);
			sql.append( 	"\n delete from ws_chk_node_sys where job_id = '"+job_id+"'	");
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			ps.executeUpdate();
			ps.close();ps=null;
			
			sql.setLength(0);
			sql.append( 	"\n insert into ws_chk_node_sys (ins_date,job_id,order_ymd,run_cnt,chk_status,chk_content)	");
			sql.append( 	"\n values(	current_timestamp,'"+job_id+"','"+order_ymd+"','"+run_cnt+"','"+chk_status+"',? )");
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			ps.setString(1, chk_content);
			ps.executeUpdate();
			ps.close();ps=null;
			
			conn.commit();
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			
			throw e;
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
	}
	
	private Map<String,String> getChkStatusParse(String sysout, String os_gb, String job_gb) throws Exception{
		
		Map<String,String> rMap = new HashMap<String,String>();
		rMap.put("chk_status", "04");
		rMap.put("chk_content", "");
		try{
			String sTmp = CommonUtil.getSysoutOnly(sysout);
			
			int idx_s = sTmp.lastIndexOf("{");
			int idx_e = sTmp.lastIndexOf("}")+1;
			if(idx_s>-1 && idx_s<idx_e){
				sTmp = sTmp.substring(idx_s,idx_e);
				
				// 쌍따옴표 때문에 parseDouble 하다 에러 발생
				// 쌍따옴표 제거 (2020.02.20 강명준)
				//sTmp = sTmp.replaceAll("\"", "");
				
				com.google.gson.JsonObject jObj = new com.google.gson.JsonParser().parse(sTmp).getAsJsonObject();
				//JSONObject jObj = JSONObject.fromObject(sTmp.replaceAll("\r\n", "\n").replaceAll("\n", "\\\\n"));
				rMap.put("chk_content", jObj.toString());
				
				logger.debug("jObj.toString() : " + jObj.toString());
				
				if("OU".equals(job_gb)){
					if(CommonUtil.isNull(jObj.get("LAMP")).replaceAll("\"", "").equals("")) {
						String gb 		= CommonUtil.isNull(jObj.get("G")).replaceAll("\"", "");
						String sVal 	= CommonUtil.isNull(jObj.get("V")).replaceAll("\"", "");
						String sWarn 	= CommonUtil.isNull(jObj.get("W")).replaceAll("\"", "");
						String sCri 	= CommonUtil.isNull(jObj.get("C")).replaceAll("\"", "");
						
						logger.debug("gb : " + gb);
						logger.debug("sVal : " + sVal);
						logger.debug("sWarn : " + sWarn);
						logger.debug("sCri : " + sCri);
						
						double val = Double.parseDouble(sVal);
						double warn = Double.parseDouble(sWarn);
						double cri = Double.parseDouble(sCri);
						
						if("L".equals(gb)){
							if(val<warn) rMap.put("chk_status", "11");
							if(val<cri) rMap.put("chk_status", "12");
						}else if("R".equals(gb)){
							if(val>warn) rMap.put("chk_status", "11");
							if(val>cri) rMap.put("chk_status", "12");
						}else{
							throw new Exception("G is empty.");
						}
					} else {
						String lamp	= CommonUtil.isNull(jObj.get("LAMP")).replaceAll("\"", "");
						
						logger.debug("lamp : " + lamp);
						
						if("E".equals(lamp)){
							rMap.put("chk_status", "10");
						}else if("C".equals(lamp)){
							rMap.put("chk_status", "12");
						}else if("W".equals(lamp)){
							rMap.put("chk_status", "11");
						}else if("O".equals(lamp)){
							rMap.put("chk_status", "04");
						}else {
							throw new Exception("LAMP is empty.");
						}
						
					}
				}
			}else{
				throw new Exception("Sysout parse Error.(string format is not a valid json)");
			}
			
		}catch(Exception e){
			rMap.put("chk_status", "10");
			rMap.put("chk_content", e.toString());
		}
		
		return rMap;
	}
	

	private void prcChkItemDiff(JobBean bean) throws Exception{
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			sql.setLength(0);
			sql.append( 	"\n select t2.sysout 	");
			sql.append( 	"\n from ws_act_job_his t1 left outer join ws_act_job_sysout t2 on t2.order_ymd=t1.order_ymd and t2.job_id=t1.job_id and t2.run_cnt=t1.run_cnt 	");
			sql.append( 	"\n where t1.job_status='04' and t1.sysout_yn='Y' ");
			sql.append( 	"\n and t1.order_ymd = '"+bean.getOrder_ymd()+"' and t1.job_id = '"+bean.getJob_id()+"' and t1.run_cnt = "+bean.getRun_cnt()+" ");
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			
			String sysout = "";
			if(rs.next()){
				sysout = CommonUtil.getSysoutOnly(rs.getString("sysout"));
				
				rs.close();rs=null;
				ps.close();ps=null;
				
				sql.setLength(0);
				sql.append( 	"\n select max(order_ymd) as order_ymd_diff 	");
				sql.append( 	"\n from ws_act_job_his t1 	");
				sql.append( 	"\n where job_status='04' and sysout_yn='Y' ");
				sql.append( 	"\n and order_ymd < '"+bean.getOrder_ymd()+"' and job_id = '"+bean.getJob_id()+"' ");
				ps = conn.prepareStatement(sql.toString());
				rs = ps.executeQuery();
				
				String order_ymd_diff = "";
				if(rs.next()){
					order_ymd_diff = CommonUtil.isNull(rs.getString("order_ymd_diff"));
				}
				rs.close();rs=null;
				ps.close();ps=null;
				
				if(!"".equals(order_ymd_diff)){
					
					sql.setLength(0);
					sql.append( 	"\n select max(run_cnt) as run_cnt_diff 	");
					sql.append( 	"\n from ws_act_job_his t1 	");
					sql.append( 	"\n where job_status='04' and sysout_yn='Y' ");
					sql.append( 	"\n and order_ymd = '"+order_ymd_diff+"' and job_id = '"+bean.getJob_id()+"' ");
					ps = conn.prepareStatement(sql.toString());
					rs = ps.executeQuery();
					
					String run_cnt_diff = "";
					if(rs.next()){
						run_cnt_diff = CommonUtil.isNull(rs.getString("run_cnt_diff"));
					}
					rs.close();rs=null;
					ps.close();ps=null;
					
					if( !"".equals(run_cnt_diff) ){
						sql.setLength(0);
						sql.append( 	"\n select t2.sysout as sysout_diff 	");
						sql.append( 	"\n from ws_act_job_his t1 left outer join ws_act_job_sysout t2 on t2.order_ymd=t1.order_ymd and t2.job_id=t1.job_id and t2.run_cnt=t1.run_cnt 	");
						sql.append( 	"\n where t1.job_status='04' and t1.sysout_yn='Y' ");
						sql.append( 	"\n and t1.order_ymd = '"+order_ymd_diff+"' and t1.job_id = '"+bean.getJob_id()+"' and t1.run_cnt = "+run_cnt_diff+" ");
						ps = conn.prepareStatement(sql.toString());
						rs = ps.executeQuery();
						
						String sysout_diff = "";
						if(rs.next()){
							sysout_diff = CommonUtil.getSysoutOnly(rs.getString("sysout_diff"));
							
							String compare_diff_yn = "N";
							diff_match_patch dmp = new diff_match_patch();
							LinkedList<Diff> diffs = dmp.diff_main(sysout_diff,sysout,true);
							int iDiff = dmp.diff_levenshtein(diffs);
							if(iDiff>0) compare_diff_yn = "Y";
							
							rs.close();rs=null;
							ps.close();ps=null;
							
							sql.setLength(0);
							sql.append( 	"\n update ws_act_job_his set   ");
							sql.append( 	"\n order_ymd_diff = '"+order_ymd_diff+"'  ");
							sql.append( 	"\n ,run_cnt_diff = "+run_cnt_diff+"  ");
							sql.append( 	"\n ,compare_diff_yn = '"+compare_diff_yn+"'  ");
							sql.append( 	"\n where order_ymd = '"+bean.getOrder_ymd()+"' and job_id = '"+bean.getJob_id()+"' and run_cnt = "+bean.getRun_cnt()+" ");
							logger.debug(sql.toString());
							ps = conn.prepareStatement(sql.toString());
							ps.executeUpdate();
							
							//alarm
							if("Y".equals(CommonUtil.getMessage("SITE.ALERT.DIFF.YN"))){
								if("Y".equals(compare_diff_yn)){
									com.ghayoun.site.Site.getInstance().jobDiffAlert(bean.getOrder_ymd(),bean.getJob_id());
								}
							}
							
						}
					}
					
				}
			}
			
		}catch(Exception e){
			throw e;
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
	}
	

	private void prcPlanEnd(JobBean bean) {
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			String job_kind = bean.getJob_kind();
			String order_ymd = bean.getOrder_ymd();
			String job_work = bean.getJob_work();
			
			sql.setLength(0);
			sql.append("\n select 	");
			sql.append("\n 	count(1) as cnt	");
			sql.append("\n 	,sum(case when t1.job_status in ('03','04') then 1 else 0 end) as end_cnt	");
			sql.append("\n from ws_act_job t1	");
			sql.append("\n 	left outer join ws_job_info t2 on t1.job_id = t2.job_id and t1.ver_seq = t2.ver_seq	");
			sql.append("\n 	left outer join ws_plan_act t3 on t2.job_kind = t3.job_kind and t1.order_ymd = t3.order_ymd and t2.job_work = t3.plan	");
			sql.append("\n where 1=1	");
			sql.append("\n and t1.order_ymd = '"+order_ymd+"'	");
			sql.append("\n and t1.job_status<>'99'	");
			sql.append("\n and t2.job_kind = '"+job_kind+"'	");
			sql.append("\n and t2.job_work = '"+job_work+"'	");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			
			String cnt = "0";
			String end_cnt = "0";
			if(rs.next()){
				cnt = CommonUtil.isNull(rs.getString("cnt"),"0");
				end_cnt = CommonUtil.isNull(rs.getString("end_cnt"),"0");
			}
			rs.close();rs=null;
			ps.close();ps=null;
			
			if(!"0".equals(cnt) && cnt.equals(end_cnt)){
				sql.setLength(0);
				sql.append("\n update ws_plan_act set   ");
				sql.append("\n 		start_yn = 'N'  ");
				sql.append("\n where job_kind = '"+job_kind+"' and order_ymd = '"+order_ymd+"' and plan = '"+job_work+"' ");
				logger.debug(sql.toString());
				ps = conn.prepareStatement(sql.toString());
				ps.executeUpdate();
			}
			
		}catch(Exception e){
			logger.error("[ActJobSysoutRun][prcPlanEnd]"+ e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
	}
	
	
	//--sysout
	
	
	public String prcAgInfoPreview(String ag_info) throws Exception{
		
		Map<String,String> rMap 	= new HashMap<String,String>();
		Map<String, String> pMap 	= new HashMap<String, String>();
		
		String r_code = "";
		
		try{
			
			JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");

			com.google.gson.JsonObject jObj = new com.google.gson.JsonParser().parse(ag_info).getAsJsonObject();

			// AGENT 정보 수집
			pMap.put("flag", 				"agent_ins");
			pMap.put("host_name", 			CommonUtil.isNull(jObj.get("HOSTNAME")).replaceAll("\"", ""));
			pMap.put("os_name", 			CommonUtil.isNull(jObj.get("OS_NAME")).replaceAll("\"", ""));
			pMap.put("os_ver", 				CommonUtil.isNull(jObj.get("OS_VER")).replaceAll("\"", ""));
			pMap.put("mgr_ip", 				CommonUtil.isNull(jObj.get("MGR_IP")).replaceAll("\"", ""));
			pMap.put("mgr_port", 			CommonUtil.isNull(jObj.get("MGR_PORT")).replaceAll("\"", ""));
			pMap.put("agt_mac", 			CommonUtil.isNull(jObj.get("AGT_MAC")).replaceAll("\"", ""));
			pMap.put("agt_ip", 				CommonUtil.isNull(jObj.get("AGT_IP")).replaceAll("\"", ""));
			pMap.put("agt_ips", 			CommonUtil.isNull(jObj.get("AGT_IPS")).replaceAll("\"", ""));
			pMap.put("agt_port", 			CommonUtil.isNull(jObj.get("AGT_PORT")).replaceAll("\"", ""));
			pMap.put("agt_port_ft", 		CommonUtil.isNull(jObj.get("AGT_PORT_FT")).replaceAll("\"", ""));
			pMap.put("agt_size_ft", 		CommonUtil.isNull(jObj.get("AGT_SIZE_FT")).replaceAll("\"", ""));
			pMap.put("agt_home", 			CommonUtil.isNull(jObj.get("AGT_HOME")).replaceAll("\"", ""));
			pMap.put("agt_user_start", 		CommonUtil.isNull(jObj.get("AGT_USER_START")).replaceAll("\"", ""));
			pMap.put("agt_ver", 			CommonUtil.isNull(jObj.get("AGT_VER")).replaceAll("\"", ""));
			pMap.put("agt_ver_pl", 			CommonUtil.isNull(jObj.get("AGT_VER_PL")).replaceAll("\"", ""));
			pMap.put("agt_ver_ft", 			CommonUtil.isNull(jObj.get("AGT_VER_FT")).replaceAll("\"", ""));
			pMap.put("agt_thread_max", 		CommonUtil.isNull(jObj.get("AGT_THREAD_MAX")).replaceAll("\"", ""));
			pMap.put("agt_thread_cur",	 	CommonUtil.isNull(jObj.get("AGT_THREAD_CUR")).replaceAll("\"", ""));
			pMap.put("agt_thread_for", 		CommonUtil.isNull(jObj.get("AGT_THREAD_FOR")).replaceAll("\"", ""));
			pMap.put("agt_log_period", 		CommonUtil.isNull(jObj.get("AGT_LOG_PERIOD")).replaceAll("\"", ""));
			pMap.put("agt_sysout_period", 	CommonUtil.isNull(jObj.get("AGT_SYSOUT_PERIOD")).replaceAll("\"", ""));
			pMap.put("agt_thread_max", 		CommonUtil.isNull(jObj.get("AGT_THREAD_MAX")).replaceAll("\"", ""));
			pMap.put("agt_thread_for", 		CommonUtil.isNull(jObj.get("AGT_THREAD_FOR")).replaceAll("\"", ""));
			pMap.put("agt_log_period", 		CommonUtil.isNull(jObj.get("AGT_LOG_PERIOD")).replaceAll("\"", ""));
			pMap.put("agt_err_all", 		CommonUtil.isNull(jObj.get("AGT_ERR_ALL")).replaceAll("\"", ""));
			pMap.put("agt_user_all", 		CommonUtil.isNull(jObj.get("AGT_USER_ALL")).replaceAll("\"", ""));
			pMap.put("agt_jar_size", 		CommonUtil.isNull(jObj.get("AGT_JAR_SIZE")).replaceAll("\"", ""));
			pMap.put("agt_plugin_jar_size", CommonUtil.isNull(jObj.get("AGT_PLUGIN_JAR_SIZE")).replaceAll("\"", ""));
			pMap.put("agt_ft_jar_size", 	CommonUtil.isNull(jObj.get("AGT_FT_JAR_SIZE")).replaceAll("\"", ""));
			
			// 매니저 상태 정상
			pMap.put("mgr_status", 			"01");
			
			pMap.put("ss_user_cd", 			"SYSTEM");
			pMap.put("ss_user_ip", 			"0.0.0.0");
			
			// AGENT_IPS가 여러개 있으면 AGENT_IP 정보 제거 (NOT NULL 이라서 스페이스 하나 설정)
			// AGENT_IPS가 IPv4 1개만 있으면 agt_ip에 넣음
			String agtIps = CommonUtil.isNull(jObj.get("AGT_IPS")).replaceAll("\"", "");
			int ipCount = 0;
			if ( agtIps.indexOf(",") > -1 ) {
				String[] agtIpsArr = agtIps.split(",");
				String agtIp = "";
				for(int i = 0; i < agtIpsArr.length; i++) {
					String agtIpGb = agtIpsArr[i].replaceAll("[0-9]", "");
					if(agtIpGb.equals("...")) {
						agtIp = agtIpsArr[i];
						ipCount++;
					}
				}
				if(ipCount == 1) {
					pMap.put("agt_ip", agtIp);
				} else {
					pMap.put("agt_ip", " ");
				}
			}
			
			rMap = jobService.dPrcAgInfoPreview(pMap);
			
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			
			// AGENT OWNER 수집
			String agt_user_all = CommonUtil.isNull(jObj.get("AGT_USER_ALL")).replaceAll("\"", "");
			
			String[] arr_agt_user_all = agt_user_all.split(",");
			
			// AGENT OWNER 최초 삭제 후 저장
			pMap.put("flag", "owner_del");
			rMap = jobService.dPrcAgInfoPreview(pMap);
			
			for ( int i = 0; i < arr_agt_user_all.length; i++ ) {
				
				pMap.put("owner", CommonUtil.isNull(arr_agt_user_all[i]));
				pMap.put("flag", "owner_ins");
				
				rMap = jobService.dPrcAgInfoPreview(pMap);
				
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				//if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				if( !"1".equals(r_code) ) logger.error("prcAgInfoPreview owner_ins 오류 : " + arr_agt_user_all[i]);
			}
			
		}catch(Exception e){
			
		}
		
		return r_code;
	}
	
	public String prcAgStatusPreview(String ag_info) throws Exception{ 
		
		Map<String,String> rMap 	= new HashMap<String,String>();
		Map<String, String> pMap 	= new HashMap<String, String>();
		
		String r_code = "";
		
		try{
			
			JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");

			com.google.gson.JsonObject jObj = new com.google.gson.JsonParser().parse(ag_info).getAsJsonObject();
			
			pMap.put("agt_ip", 				CommonUtil.isNull(jObj.get("AGT_IP")).replaceAll("\"", ""));
			pMap.put("host_name", 			CommonUtil.isNull(jObj.get("HOSTNAME")).replaceAll("\"", ""));
			pMap.put("agt_mac", 			CommonUtil.isNull(jObj.get("AGT_MAC")).replaceAll("\"", ""));
			pMap.put("user_cd", 			"SYSTEM");
			pMap.put("user_ip", 			"0.0.0.0");
			
			CommonService commonService = (CommonService)CommonUtil.getSpringBean("commonService");
			//hostname, agt_ip 로 ws_agent_preview 에서 최초등록인지 확인필요.
			List<CommonBean> AginfoPreviewCntList = commonService.dGetAginfoPreviewCnt(pMap);
			
			String AGT_IP 		= CommonUtil.isNull(jObj.get("AGT_IP")).replaceAll("\"", "");
			String AGT_PORT 	= CommonUtil.isNull(jObj.get("AGT_PORT")).replaceAll("\"", "");
			String AGT_PORT_FT 	= "";
			
			//기존에 등록되어있는 데이터 (agt_ip) 로 상태체크
			if(0 < AginfoPreviewCntList.size()) {
				
				CommonBean bean = AginfoPreviewCntList.get(0);
				
				AGT_IP 		= CommonUtil.isNull(bean.getAgt_ip());
				AGT_PORT 	= CommonUtil.isNull(bean.getAgt_port());
				AGT_PORT_FT = CommonUtil.isNull(bean.getAgt_port_ft());
			}else {
				AGT_IP 		= CommonUtil.isNull(jObj.get("AGT_IP")).replaceAll("\"", "");
				AGT_PORT 	= CommonUtil.isNull(jObj.get("AGT_PORT")).replaceAll("\"", "");
				AGT_PORT_FT = CommonUtil.isNull(jObj.get("AGT_FT_PORT")).replaceAll("\"", "");
			}
			
			System.out.println("jObj : " + jObj);
			
			logger.info("AGT_IP : " + AGT_IP);
			logger.info("AGT_PORT : " + AGT_PORT);
			logger.info("agt_port_ft : " +AGT_PORT_FT);
			
			// AGENT 상태 체크
			boolean bChk = MyExe.getInstance().getAgtStatusCheck(AGT_IP, AGT_PORT);
			
			if ( bChk ) {
				pMap.put("agt_status", "01");
			} else {
				pMap.put("agt_status", "02");
			}
			
			//에이전트 파일 포트 체크
			String result2	= "";
			
			Socket conn = null;
			try{
				conn = new Socket(AGT_IP,Integer.parseInt(AGT_PORT_FT));
				result2 = conn.isConnected()?"01":"02";
			}catch(Exception e){
				result2 	= "02";
			}finally{
				try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
			}
			
			pMap.put("agt_ft_status", result2);
			
			// AGENT 상태 업데이트
//			pMap.put("flag", "agent_check");
			pMap.put("flag", "status_update");
			rMap = jobService.dPrcAgInfoPreview(pMap);
			
		}catch(Exception e){
			
		}
		
		return r_code;
	}
	
}
