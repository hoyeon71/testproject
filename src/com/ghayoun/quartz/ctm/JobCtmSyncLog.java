package com.ghayoun.quartz.ctm;

import org.quartz.JobExecutionContext;
import org.quartz.JobExecutionException;
import org.quartz.StatefulJob;
import org.springframework.scheduling.quartz.QuartzJobBean;

import java.sql.*;
import java.io.*;
import java.util.*;
import java.util.concurrent.locks.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.mina.ActJobWorks;
import com.ghayoun.works.domain.*;
import com.ghayoun.common.util.*;
import com.ghayoun.ctm.*;
import com.ghayoun.ctm.bean.*;
import com.ghayoun.works.repository.*;
import com.ghayoun.works.service.JobService;

public class JobCtmSyncLog extends QuartzJobBean {
	private static final Logger logger = LoggerFactory.getLogger(JobCtmSyncLog.class);
	private static final Lock QLOCK = new ReentrantLock();
	
	private static String chkCurDate = "";
	protected void executeInternal(JobExecutionContext jobExecutionContext) throws JobExecutionException {
		String ctm_yn = CommonUtil.getMessage("CTM.YN");
		
		
		if( "Y".equals(ctm_yn) &&  com.ghayoun.my.MyInfo.getInstance().isQ() ){
		
		if(QLOCK.tryLock()){try{
			//Quartz Day Check
			String curDate = CommonUtil.getCurDate("YMD");
			if(!chkCurDate.equals(curDate)){
				logger.info("Quartz Day Check >> "+curDate);
				chkCurDate = curDate;
			}
			
			try{
				this.executeMain();
			}catch(Exception e){
				logger.error("[Exception] : ", e);
			}
			
		}finally{QLOCK.unlock();}}
		
		
		}
	}
	public void executeMain() throws Exception{
		String[] data_centers = CommonUtil.getMessage("CTM.GB").split(",");
		
		for(int i=0;i<data_centers.length;i++){
			String data_center = CommonUtil.isNull(data_centers[i]);
			if( !"".equals(data_center) ){
				CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(data_center);
				
				if(!CtmWorks.getInstance().isCtmWorksLock(data_center,ctmInfo.getNewday_time())) this.prcActJobLog(data_center);
				if(!CtmWorks.getInstance().isCtmWorksLock(data_center,ctmInfo.getNewday_time())) this.prcJobOrderTime(data_center);
				if(!CtmWorks.getInstance().isCtmWorksLock(data_center,ctmInfo.getNewday_time())) this.prcActJobAlarm(data_center);
				if(!CtmWorks.getInstance().isCtmWorksLock(data_center,ctmInfo.getNewday_time())) this.prcActJobRunInfo(data_center);
				if(!CtmWorks.getInstance().isCtmWorksLock(data_center,ctmInfo.getNewday_time())) this.prcActJobHis(data_center);
				if(!CtmWorks.getInstance().isCtmWorksLock(data_center,ctmInfo.getNewday_time())) this.prcActJobAvgSec(data_center,ctmInfo.getCur_order_ymd());
			}
		}
	}
	private String getActJobLogMaxKey(String data_center) throws Exception{
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		String keystmp = "0";
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			sql.setLength(0);
			sql.append( "\n select nvl(max(keystmp),'0') as keystmp ");
			sql.append( "\n from ctm_job_act_log t1 ");
			sql.append( "\n where data_center = '"+data_center+"' ");
			
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			if(rs.next()){
				keystmp = rs.getString("keystmp");
			}
			
		}catch(Exception e){
			throw e;
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		return keystmp;
	}
	private void prcActJobLog(String data_center){
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		try{
			List<Map<String,String>> retList = CtmDb.getInstance().getActJobLogList(data_center, this.getActJobLogMaxKey(data_center));
				
			if(retList.size()>0){
				conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
				conn.setAutoCommit(false);
				
				sql.setLength(0);
				sql.append("\n insert into ctm_job_act_log (data_center,logdate,logtime,keystmp,job_name,order_id,order_ymd,message,cpu_id)	");
				sql.append("\n values(	?,?,?,?,?,?,?,?,? ) ");
				ps = conn.prepareStatement(sql.toString());
				for(int i=0;i<retList.size();i++){
					Map<String,String> mTmp = retList.get(i);
				
					int n = 0;
					
					ps.setString(++n,data_center );
					ps.setString(++n,mTmp.get("logdate") );
					ps.setString(++n,mTmp.get("logtime") );
					ps.setString(++n,mTmp.get("keystmp") );
					ps.setString(++n,mTmp.get("jobname") );
					ps.setString(++n,CtmWorks.getInstance().toOrderId(mTmp.get("orderno")) );
					ps.setString(++n,mTmp.get("odate") );
					ps.setString(++n,mTmp.get("message") );
					ps.setString(++n,mTmp.get("nodeid") );
					
					ps.addBatch();
					if(i%1000==0) ps.executeBatch();
				}
				ps.executeBatch();
				
				conn.commit();
			}
			
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			
			logger.error("[prcActJobLog]["+data_center+"] : ", e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}
	
	private String getJobOrderTimeMax(String data_center) throws Exception{
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		String order_time = "0";
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			sql.setLength(0);
			sql.append( "\n select nvl(to_char(max(order_date),'yyyymmddhh24miss'),'0') as order_time ");
			sql.append( "\n from ctm_job_info t1 ");
			sql.append( "\n where data_center = '"+data_center+"' ");
			sql.append( "\n and order_date is not null ");
			
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			if(rs.next()){
				order_time = CommonUtil.isNull(rs.getString("order_time"),"0");
			}
			
		}catch(Exception e){
			throw e;
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		return order_time;
	}

	private void prcJobOrderTime(String data_center){
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		try{
			List<Map<String,String>> retList = CtmDb.getInstance().getActJobOrderTimeList(data_center, this.getJobOrderTimeMax(data_center));
			
			if(retList.size()>0){
				conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
				conn.setAutoCommit(false);
				
				sql.setLength(0);
				sql.append( "\n update ctm_job_info set 	");
				sql.append( "\n 	order_date = to_timestamp(?,'yyyymmddhh24miss') ");
				sql.append( "\n where 1=1 ");
				sql.append( "\n and data_center = '"+data_center+"' ");
				sql.append( "\n and job_name = ? ");
				
				ps = conn.prepareStatement(sql.toString());
				for(int i=0;i<retList.size();i++){
					Map<String,String> mTmp = retList.get(i);
				
					int n = 0;
					
					ps.setString(++n,mTmp.get("order_time") );
					ps.setString(++n,mTmp.get("jobname") );
					
					ps.addBatch();
					if(i%1000==0) ps.executeBatch();
				}
				ps.executeBatch();
				
				conn.commit();
			}
			
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			
			logger.error("[prcJobOrderTime]["+data_center+"] : ", e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}

	private String getActJobAlarmTimeMax(String data_center) throws Exception{
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		String ins_date = "0";
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			sql.setLength(0);
			sql.append( "\n select nvl(to_char(max(ins_date),'yyyymmddhh24miss'),'0') as ins_date ");
			sql.append( "\n from ctm_act_job_alarm t1 ");
			sql.append( "\n where data_center = '"+data_center+"' ");
			
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			if(rs.next()){
				ins_date = CommonUtil.isNull(rs.getString("ins_date"),"0");
			}
			
		}catch(Exception e){
			throw e;
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		return ins_date;
	}
	private void prcActJobAlarm(String data_center){
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		try{
			String max_date = this.getActJobAlarmTimeMax(data_center);
			List<Map<String,String>> retList = CtmEmDb.getInstance().getAlarmList(data_center,max_date);
				
			if(retList.size()>0){
				conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
				conn.setAutoCommit(false);
				
				sql.setLength(0);
				sql.append("\n insert into ctm_act_job_alarm (data_center,order_ymd,order_id,log_seq	");
				sql.append("\n ,job_name,description,cpu_id,run_cnt,status,log_gb,log_msg	");
				sql.append("\n ,start_time,end_time,ins_date	");
				sql.append("\n )values(	?,?,?,? ");
				sql.append("\n ,?,?,?,?,?,?,? ");
				sql.append("\n ,?,?,to_timestamp(?,'yyyymmddhh24miss') ) ");
				ps = conn.prepareStatement(sql.toString());
				for(int i=0;i<retList.size();i++){
					Map<String,String> mTmp = retList.get(i);
					
					if( CtmWorks.getInstance().isExistAlarm(data_center, mTmp.get("order_ymd")
															,mTmp.get("order_id"), mTmp.get("log_seq")) ) continue;
					
					int n = 0;
					
					ps.setString(++n,data_center );
					ps.setString(++n,mTmp.get("order_ymd") );
					ps.setString(++n,mTmp.get("order_id") );
					ps.setInt(++n,Integer.parseInt(mTmp.get("log_seq")) );
					ps.setString(++n,mTmp.get("job_name") );
					ps.setString(++n,mTmp.get("description") );
					ps.setString(++n,mTmp.get("cpu_id") );
					ps.setInt(++n,Integer.parseInt(mTmp.get("run_cnt")) );
					ps.setString(++n,mTmp.get("status") );
					ps.setString(++n,mTmp.get("log_gb") );
					ps.setString(++n,mTmp.get("log_msg") );
					ps.setString(++n,mTmp.get("start_time") );
					ps.setString(++n,mTmp.get("end_time") );
					ps.setString(++n,mTmp.get("ins_date") );
					
					ps.addBatch();
					if(i%1000==0) ps.executeBatch();
				}
				ps.executeBatch();
				
				conn.commit();
			}
			
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			
			logger.error("[prcActJobAlarm]["+data_center+"] : ", e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}
	
	private String getActJobRunInfoMax(String data_center) throws Exception{
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		String end_time = "0";
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			sql.setLength(0);
			sql.append( "\n select nvl(end_time,'0') as end_time ");
			sql.append( "\n from ctm_job_act_runinfo t1 ");
			sql.append( "\n where data_center = '"+data_center+"' ");
			
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			if(rs.next()){
				end_time = CommonUtil.isNull(rs.getString("end_time"),"0");
			}
			
		}catch(Exception e){
			throw e;
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		return end_time;
	}
	private void prcActJobRunInfo(String data_center){
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		try{
			String max_date = this.getActJobRunInfoMax(data_center);
			List<Map<String,String>> retList = CtmEmDb.getInstance().getRunInfoList(data_center,max_date);
				
			if(retList.size()>0){
				conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
				conn.setAutoCommit(false);
				
				sql.setLength(0);
				sql.append("\n insert into ctm_job_act_sysout (data_center,order_ymd,order_id,run_cnt	");
				sql.append("\n )values(	?,?,?,? ");
				sql.append("\n ) ");
				ps = conn.prepareStatement(sql.toString());
				for(int i=0;i<retList.size();i++){
					Map<String,String> mTmp = retList.get(i);
					
					if( CtmWorks.getInstance().isExistRunInfo(data_center, mTmp.get("order_ymd")
															,mTmp.get("order_id"), mTmp.get("run_cnt")) ) continue;
					
					int n = 0;
					
					ps.setString(++n,data_center );
					ps.setString(++n,mTmp.get("order_ymd") );
					ps.setString(++n,mTmp.get("order_id") );
					ps.setInt(++n,Integer.parseInt(mTmp.get("run_cnt")) );
					
					ps.addBatch();
					if(i%1000==0) ps.executeBatch();
				}
				ps.executeBatch();
				ps.close();ps=null;
				
				sql.setLength(0);
				sql.append("\n insert into ctm_job_act_runinfo (data_center,order_ymd,order_id,run_cnt	");
				sql.append("\n ,cpu_id,status,start_time,end_time	");
				sql.append("\n ,job_name	");
				sql.append("\n )values(	?,?,?,? ");
				sql.append("\n ,?,?,?,? ");
				sql.append("\n ,? ) ");
				ps = conn.prepareStatement(sql.toString());
				for(int i=0;i<retList.size();i++){
					Map<String,String> mTmp = retList.get(i);
					
					if( CtmWorks.getInstance().isExistRunInfo(data_center, mTmp.get("order_ymd")
															,mTmp.get("order_id"), mTmp.get("run_cnt")) ) continue;
					
					int n = 0;
					
					ps.setString(++n,data_center );
					ps.setString(++n,mTmp.get("order_ymd") );
					ps.setString(++n,mTmp.get("order_id") );
					ps.setInt(++n,Integer.parseInt(mTmp.get("run_cnt")) );
					
					ps.setString(++n,mTmp.get("cpu_id") );
					ps.setString(++n,mTmp.get("status") );
					ps.setString(++n,mTmp.get("start_time") );
					ps.setString(++n,mTmp.get("end_time") );
					
					ps.setString(++n,mTmp.get("job_name") );
					
					ps.addBatch();
					if(i%1000==0) ps.executeBatch();
				}
				ps.executeBatch();
				
				conn.commit();
			}
			
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			
			logger.error("[prcActJobRunInfo]["+data_center+"] : ", e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}

	private String getActJobHisMax(String data_center) throws Exception{
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		String end_time = "0";
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			sql.setLength(0);
			sql.append( "\n select nvl(end_time,'0') as end_time ");
			sql.append( "\n from ctm_job_act t1 ");
			sql.append( "\n where data_center = '"+data_center+"' ");
			
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			if(rs.next()){
				end_time = CommonUtil.isNull(rs.getString("end_time"),"0");
			}
			
		}catch(Exception e){
			throw e;
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		return end_time;
	}
	private void prcActJobHis(String data_center){
		
		String net_name = "";
		try{
			List<String> netNames = CtmEmDb.getInstance().getNetNameList(data_center);
			netNames.add(CtmEmDb.getInstance().getCtmInfo(data_center).getAct_net_nm());
			for(int i=0;i<netNames.size();i++){
				net_name = netNames.get(i);
				
				String max_date = this.getActJobHisMax(data_center);
				this._prcActJobHis(data_center
									, CtmEmDb.getInstance().getActJobHisList(net_name, max_date)
									, CtmEmDb.getInstance().getActJobHisOutList(net_name, max_date)
									, CtmEmDb.getInstance().getActJobHisInList(net_name, max_date)
									, CtmEmDb.getInstance().getActJobHisSetVarList(net_name, max_date)
									, CtmEmDb.getInstance().getActJobHisShoutList(net_name, max_date)
									);
			}
			
		}catch(Exception e){
			logger.error("[prcActJobHis]["+data_center+"]["+net_name+"] : ", e);
		}finally{
			
		}
		
	}
	private void _prcActJobHis(String data_center
									,List<CtmJobBean> jobList
									,List<CtmJobCondOutBean> jobOutList
									,List<CtmJobCondInBean> 	jobInList
									,List<CtmJobSetVarBean> 	jobSetVarList
									,List<CtmJobShoutBean> 	jobShoutList
										) throws Exception{
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		try{
			
			if(jobList.size()>0){
				conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
				conn.setAutoCommit(false);
				
				sql.setLength(0);
				sql.append("\n delete from CTM_JOB_ACT where data_center=? and order_ymd=? and order_id=?	");
				ps = conn.prepareStatement(sql.toString());
				for(int i=0;i<jobList.size();i++){
					CtmJobBean bean = jobList.get(i);
					int n = 0;
					
					ps.setString(++n,data_center );
					ps.setString(++n,bean.getOrder_ymd() );
					ps.setString(++n,bean.getOrder_id() );
					
					ps.addBatch();
					if(i%1000==0) ps.executeBatch();
				}
				ps.executeBatch();
				ps.close();ps=null;
				
				if(jobOutList.size()>0){
					sql.setLength(0);
					sql.append("\n delete from CTM_JOB_ACT_COND_O where data_center=? and order_ymd=? and order_id=?	");
					ps = conn.prepareStatement(sql.toString());
					for(int i=0;i<jobOutList.size();i++){
						CtmJobCondOutBean bean = jobOutList.get(i);
						int n = 0;
						
						ps.setString(++n,data_center );
						ps.setString(++n,bean.getOrder_ymd() );
						ps.setString(++n,bean.getOrder_id() );
						
						ps.addBatch();
						if(i%1000==0) ps.executeBatch();
					}
					ps.executeBatch();
					ps.close();ps=null;
				}
				if(jobInList.size()>0){
					sql.setLength(0);
					sql.append("\n delete from CTM_JOB_ACT_COND_I where data_center=? and order_ymd=? and order_id=?	");
					ps = conn.prepareStatement(sql.toString());
					for(int i=0;i<jobInList.size();i++){
						CtmJobCondInBean bean = jobInList.get(i);
						int n = 0;
						
						ps.setString(++n,data_center );
						ps.setString(++n,bean.getOrder_ymd() );
						ps.setString(++n,bean.getOrder_id() );
						
						ps.addBatch();
						if(i%1000==0) ps.executeBatch();
					}
					ps.executeBatch();
					ps.close();ps=null;
				}
				if(jobSetVarList.size()>0){
					sql.setLength(0);
					sql.append("\n delete from CTM_JOB_ACT_SETVAR where data_center=? and order_ymd=? and order_id=?	");
					ps = conn.prepareStatement(sql.toString());
					for(int i=0;i<jobSetVarList.size();i++){
						CtmJobSetVarBean bean = jobSetVarList.get(i);
						int n = 0;
						
						ps.setString(++n,data_center );
						ps.setString(++n,bean.getOrder_ymd() );
						ps.setString(++n,bean.getOrder_id() );
						
						ps.addBatch();
						if(i%1000==0) ps.executeBatch();
					}
					ps.executeBatch();
					ps.close();ps=null;
				}
				if(jobShoutList.size()>0){
					sql.setLength(0);
					sql.append("\n delete from CTM_JOB_ACT_SHOUT where data_center=? and order_ymd=? and order_id=?	");
					ps = conn.prepareStatement(sql.toString());
					for(int i=0;i<jobShoutList.size();i++){
						CtmJobShoutBean bean = jobShoutList.get(i);
						int n = 0;
						
						ps.setString(++n,data_center );
						ps.setString(++n,bean.getOrder_ymd() );
						ps.setString(++n,bean.getOrder_id() );
						
						ps.addBatch();
						if(i%1000==0) ps.executeBatch();
					}
					ps.executeBatch();
					ps.close();ps=null;
				}
				
				//ins ----------------------------------
				sql.setLength(0);
				sql.append("\n insert into CTM_JOB_ACT (data_center,order_ymd,order_id	");
				
				sql.append("\n ,JOB_NAME	");
				sql.append("\n ,SCHED_TABLE	");
				sql.append("\n ,APPL_NAME	");
				sql.append("\n ,GROUP_NAME	");
				sql.append("\n ,DESCRIPTION	");
				
				sql.append("\n ,APPL_TYPE	");
				sql.append("\n ,APPL_FORM	");
				sql.append("\n ,TASK_TYPE	");
				sql.append("\n ,MEMNAME	");
				sql.append("\n ,MEM_LIB	");
				sql.append("\n ,CMD_LINE	");
				sql.append("\n ,OWNER	");
				
				sql.append("\n ,PRIORITY	");
				sql.append("\n ,CRITICAL	");
				sql.append("\n ,CONFIRM_FLAG	"); 
				sql.append("\n ,CYCLIC	"); 
				sql.append("\n ,CYCLIC_TYPE	");
				
				sql.append("\n ,CYCLIC_IND	");
				sql.append("\n ,CYCLIC_TOLERANCE	");
				sql.append("\n ,CYCLIC_INTERVAL	");
				sql.append("\n ,CYCLIC_INTERVAL_SEQUENCE	");
				sql.append("\n ,CYCLIC_SPECIFIC_TIMES	");
				
				sql.append("\n ,CYCLIC_MAX_RERUN	");
				sql.append("\n ,NODE_ID 	");
				sql.append("\n ,MAX_WAIT 	");
				sql.append("\n ,FROM_TIME 	");
				sql.append("\n ,TO_TIME 	");
				
				sql.append("\n ,CPU_ID 	");
				sql.append("\n ,RUN_CNT 	");
				sql.append("\n ,STATE 	");
				sql.append("\n ,STATUS 	");
				sql.append("\n ,START_TIME 	");
				
				sql.append("\n ,END_TIME 	");
				sql.append("\n ,ORDER_TIME 	");
				
				sql.append("\n )values( ?,?,? ,?,?,?,?,? ,?,?,?,?,?,?,? ,?,?,?,?,? ,?,?,?,?,? ,?,?,?,?,? ,?,?,?,?,? ,?,?  ) ");
				ps = conn.prepareStatement(sql.toString());
				ps = conn.prepareStatement(sql.toString());
				for(int i=0;i<jobList.size();i++){
					CtmJobBean bean = jobList.get(i);
					int n = 0;
					
					ps.setString(++n,data_center );
					ps.setString(++n,bean.getOrder_ymd() );
					ps.setString(++n,bean.getOrder_id() );
					
					ps.setString(++n,bean.getJob_name() );
					ps.setString(++n,bean.getSched_table() );
					ps.setString(++n,bean.getAppl_name() );
					ps.setString(++n,bean.getGroup_name() );
					ps.setString(++n,bean.getDescription() );
					
					ps.setString(++n,bean.getAppl_type() );
					ps.setString(++n,bean.getAppl_form() );
					ps.setString(++n,bean.getTask_type() );
					ps.setString(++n,bean.getMemname() );
					ps.setString(++n,bean.getMem_lib() );
					ps.setString(++n,bean.getCmd_line() );
					ps.setString(++n,bean.getOwner() );
					
					ps.setString(++n,bean.getPriority() );
					ps.setString(++n,bean.getCritical() );
					ps.setString(++n,bean.getConfirm_flag() ); 
					ps.setString(++n,bean.getCyclic() ); 
					ps.setString(++n,bean.getCyclic_type() );
					
					ps.setString(++n,bean.getCyclic_ind() );
					ps.setInt(++n,Integer.parseInt(bean.getCyclic_tolerance()) );
					ps.setString(++n,bean.getCyclic_interval() );
					ps.setString(++n,bean.getCyclic_interval_sequence() );
					ps.setString(++n,bean.getCyclic_specific_times() );
					
					ps.setInt(++n,Integer.parseInt(bean.getCyclic_max_rerun()) );
					ps.setString(++n,bean.getNode_id () );
					ps.setInt(++n,Integer.parseInt(bean.getMax_wait ()) );
					ps.setString(++n,bean.getFrom_time () );
					ps.setString(++n,bean.getTo_time () );
					
					ps.setString(++n,bean.getCpu_id () );
					ps.setInt(++n,Integer.parseInt(bean.getRun_cnt ()) );
					ps.setString(++n,bean.getState () );
					ps.setString(++n,bean.getStatus () );
					ps.setString(++n,bean.getStart_time () );
					
					ps.setString(++n,bean.getEnd_time () );
					ps.setString(++n,bean.getOrder_time () );
					
					ps.addBatch();
					if(i%1000==0) ps.executeBatch();
				}
				ps.executeBatch();
				ps.close();ps=null;
				

				if(jobOutList.size()>0){
					sql.setLength(0);
					sql.append("\n insert into CTM_JOB_ACT_COND_O (data_center,order_ymd,order_id,ISN_	");
					sql.append("\n ,COND_NAME ");
					sql.append("\n ,ODATE ");
					sql.append("\n ,SIGN   ");
					sql.append("\n )values( ?,?,?,? ,?,?,?  ) ");
					ps = conn.prepareStatement(sql.toString());
					for(int i=0;i<jobOutList.size();i++){
						CtmJobCondOutBean bean = jobOutList.get(i);
						int n = 0;
						
						ps.setString(++n,data_center );
						ps.setString(++n,bean.getOrder_ymd() );
						ps.setString(++n,bean.getOrder_id() );
						ps.setInt(++n,Integer.parseInt(bean.getIsn_()) );
						
						ps.setString(++n,bean.getCond_name() );
						ps.setString(++n,bean.getOdate() ); 
						ps.setString(++n,bean.getSign() ); 
						
						ps.addBatch();
						if(i%1000==0) ps.executeBatch();
					}
					ps.executeBatch();
					ps.close();ps=null;
				}
				if(jobInList.size()>0){
					sql.setLength(0);
					sql.append("\n insert into CTM_JOB_ACT_COND_I (data_center,order_ymd,order_id,ISN_	");
					sql.append("\n ,COND_NAME ");
					sql.append("\n ,ODATE ");
					sql.append("\n ,AND_OR   ");
					sql.append("\n ,PARENTHESES   ");
					sql.append("\n )values( ?,?,?,? ,?,?,?,?  ) ");
					ps = conn.prepareStatement(sql.toString());
					for(int i=0;i<jobInList.size();i++){
						CtmJobCondInBean bean = jobInList.get(i);
						int n = 0;
						
						ps.setString(++n,data_center );
						ps.setString(++n,bean.getOrder_ymd() );
						ps.setString(++n,bean.getOrder_id() );
						ps.setInt(++n,Integer.parseInt(bean.getIsn_()) );
						
						ps.setString(++n,bean.getCond_name() );
						ps.setString(++n,bean.getOdate() );
						ps.setString(++n,bean.getAnd_or() );
						ps.setString(++n,bean.getParentheses() );
						
						ps.addBatch();
						if(i%1000==0) ps.executeBatch();
					}
					ps.executeBatch();
					ps.close();ps=null;
				}
				if(jobSetVarList.size()>0){
					sql.setLength(0);
					sql.append("\n insert into CTM_JOB_ACT_SETVAR (data_center,order_ymd,order_id,ISN_	");
					sql.append("\n ,VAR_NAME ");
					sql.append("\n ,VAR_VALUE ");
					sql.append("\n )values( ?,?,?,? ,?,?  ) ");
					ps = conn.prepareStatement(sql.toString());
					for(int i=0;i<jobSetVarList.size();i++){
						CtmJobSetVarBean bean = jobSetVarList.get(i);
						int n = 0;
						
						ps.setString(++n,data_center );
						ps.setString(++n,bean.getOrder_ymd() );
						ps.setString(++n,bean.getOrder_id() );
						ps.setInt(++n,Integer.parseInt(bean.getIsn_()) );
						
						ps.setString(++n,bean.getVar_name() );
						ps.setString(++n,bean.getVar_value() );
						
						ps.addBatch();
						if(i%1000==0) ps.executeBatch();
					}
					ps.executeBatch();
					ps.close();ps=null;
				}
				if(jobShoutList.size()>0){
					sql.setLength(0);
					sql.append("\n insert into CTM_JOB_ACT_SHOUT (data_center,order_ymd,order_id,ISN_	");
					sql.append("\n ,WHEN_COND ");
					sql.append("\n ,SHOUT_TIME ");
					sql.append("\n ,SHOUT_DEST   ");
					sql.append("\n ,URGENCY   ");
					sql.append("\n ,MESSAGE   ");
					sql.append("\n )values( ?,?,?,? ,?,?,?,?,?  ) ");
					ps = conn.prepareStatement(sql.toString());
					for(int i=0;i<jobShoutList.size();i++){
						CtmJobShoutBean bean = jobShoutList.get(i);
						int n = 0;
						
						ps.setString(++n,data_center );
						ps.setString(++n,bean.getOrder_ymd() );
						ps.setString(++n,bean.getOrder_id() );
						ps.setInt(++n,Integer.parseInt(bean.getIsn_()) );
						
						ps.setString(++n,bean.getWhen_cond() );
						ps.setString(++n,bean.getShout_time() );
						ps.setString(++n,bean.getShout_dest() );
						ps.setString(++n,bean.getUrgency() );
						ps.setString(++n,bean.getMessage() );
						
						ps.addBatch();
						if(i%1000==0) ps.executeBatch();
					}
					ps.executeBatch();
					ps.close();ps=null;
				}
				
				
				conn.commit();
			}
			
			
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			throw e;
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}
	
	private void prcActJobAvgSec(String data_center, String order_ymd){
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		try{
				
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			conn.setAutoCommit(false);
				
			sql.setLength(0);
			sql.append( "\n update CTM_JOB_ACT t set 	");
			sql.append( "\n 	avg_sec = (select avg_sec from ctm_job_info where data_center=t.data_center and job_name=t.job_name) ");
			sql.append( "\n where 1=1 ");
			sql.append( "\n and data_center = '"+data_center+"' ");
			sql.append( "\n and order_ymd = '"+order_ymd+"' ");
			sql.append( "\n and avg_sec is null ");
				
			ps = conn.prepareStatement(sql.toString());
			ps.executeUpdate();
			
			conn.commit();
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			
			logger.error("[prcActJobAvgSec]["+data_center+"] : ", e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}
}

