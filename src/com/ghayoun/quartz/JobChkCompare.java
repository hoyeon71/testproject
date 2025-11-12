package com.ghayoun.quartz;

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

import com.ghayoun.works.domain.*;
import com.ghayoun.chk.ActJobChk;
import com.ghayoun.common.util.*;
import com.ghayoun.works.repository.*;
import com.ghayoun.works.service.JobService;

public class JobChkCompare extends QuartzJobBean {
	private static final Logger logger = LoggerFactory.getLogger(JobChkCompare.class);
	private static final Lock QLOCK = new ReentrantLock();
	
	private static String chkCurDate = "";
	protected void executeInternal(JobExecutionContext jobExecutionContext) throws JobExecutionException {
		
		if( com.ghayoun.my.MyInfo.getInstance().isQ() ){
		
		if(QLOCK.tryLock()){try{
			//Quartz Day Check
			String curDate = CommonUtil.getCurDate("YMD");
			if(!chkCurDate.equals(curDate)){
				logger.info("Quartz Day Check >> "+curDate);
				chkCurDate = curDate;
			}
			
			String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
			String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
			
			this.jobChkCompareRerun(curOrderYmd);
			this.jobChkCompare(curOrderYmd);
		}finally{QLOCK.unlock();}}
		
		}
	}
	
	private void jobChkCompareRerun(String cur_order_ymd){
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			sql.setLength(0);
			sql.append( "\n select  ");
			sql.append( "\n 	t1.order_ymd ");
			sql.append( "\n 	, t1.job_id ");
			sql.append( "\n 	, t1.cmd_node_1 ");
			sql.append( "\n 	, t1.cmd_node_2 ");
//			sql.append( "\n 	, ( ");
//			sql.append( "\n 		select ");
//			sql.append( "\n 			count(Regexp_Substr(t1.cmd_node_2,'[^,]+', 1, Level)) ");
//			sql.append( "\n 		from dual ");
//			sql.append( "\n 		Connect By Regexp_Substr(t1.cmd_node_2, '[^,]+', 1, LEVEL) Is Not NULL ");
//			sql.append( "\n 	) AS cmd_node_cnt ");
			sql.append( "\n from ws_act_job t1 ");
			sql.append( "\n 		left outer join ws_job_info t2 on t1.job_id = t2.job_id and t1.ver_seq = t2.ver_seq ");
			sql.append( "\n 		left outer join ws_act_job_his t3 on t1.order_ymd=t3.order_ymd and t1.job_id=t3.job_id and t1.run_cnt=t3.run_cnt ");
			sql.append( "\n where 1=1 ");
			sql.append( "\n and t1.order_ymd = '"+cur_order_ymd+"' ");
			sql.append( "\n and t2.job_kind = 'CHK_C' ");
			sql.append( "\n and t1.job_status in ('03','04') ");
			sql.append( "\n and t1.run_cnt <> 0 ");
			sql.append( "\n and t3.sysout_yn = 'Y' ");
			sql.append( "\n and t1.run_cnt <= ( ");
			sql.append( "\n 					select ");
			sql.append( "\n 						count(regexp_substr(t1.cmd_node_2,'[^,]+', 1, level)) ");
			sql.append( "\n 					from dual ");
			sql.append( "\n 					connect by regexp_substr(t1.cmd_node_2, '[^,]+', 1, level) is not null ");
			sql.append( "\n 				) ");
				
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			while(rs.next()){
				String order_ymd = CommonUtil.isNull(rs.getString("order_ymd"));
				String job_id = CommonUtil.isNull(rs.getString("job_id"));
				
				String cmd_node_1	= CommonUtil.isNull(rs.getString("cmd_node_1"));
				String cmd_node_2	= CommonUtil.isNull(rs.getString("cmd_node_2"));
				
				ActJobChk.getInstance().rerunChkCompareJob(order_ymd, job_id, cmd_node_1, cmd_node_2);
			}
			
		}catch(Exception e){
			logger.error("jobChkCompareRerun Exception] : " + e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}

	private void jobChkCompare(String cur_order_ymd){
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			sql.setLength(0);
			sql.append( "\n select  ");
			sql.append( "\n 	t1.order_ymd, t1.job_id, t3_s.sysout as sysout_1, t4_s.sysout as sysout_2");
			sql.append( "\n 	, t1.run_cnt ");
			sql.append( "\n 	, ( ");
			sql.append( "\n 		select ");
			sql.append( "\n 			count(Regexp_Substr(t1.cmd_node_2,'[^,]+', 1, Level)) ");
			sql.append( "\n 		from dual ");
			sql.append( "\n 		Connect By Regexp_Substr(t1.cmd_node_2, '[^,]+', 1, LEVEL) Is Not NULL ");
			sql.append( "\n 	) AS cmd_node_cnt ");
//			sql.append( "\n 	, ( CASE WHEN ");
//			sql.append( "\n 			t1.run_cnt-1 == ( ");
//			sql.append( "\n 							select ");
//			sql.append( "\n 								count(Regexp_Substr(t1.cmd_node_2,'[^,]+', 1, Level)) ");
//			sql.append( "\n 							from dual ");
//			sql.append( "\n 							Connect By Regexp_Substr(t1.cmd_node_2, '[^,]+', 1, LEVEL) Is Not NULL ");
//			sql.append( "\n 						) THEN 'Y' ELSE 'N' END");
//			sql.append( "\n 	) AS compare_end ");
			sql.append( "\n from ws_act_job t1 ");
			sql.append( "\n 		left outer join ws_job_info t2 on t1.job_id = t2.job_id and t1.ver_seq = t2.ver_seq ");
			sql.append( "\n 		left outer join ws_act_job_his t3 on t1.order_ymd=t3.order_ymd and t1.job_id=t3.job_id and t3.run_cnt=1 ");
			sql.append( "\n 		left outer join ws_act_job_sysout t3_s on t3_s.order_ymd=t3.order_ymd and t3_s.job_id=t3.job_id and t3_s.run_cnt=t3.run_cnt ");
			sql.append( "\n 		left outer join ws_act_job_his t4 on t1.order_ymd=t4.order_ymd and t1.job_id=t4.job_id and t4.run_cnt=t1.run_cnt ");
			sql.append( "\n 		left outer join ws_act_job_sysout t4_s on t4_s.order_ymd=t4.order_ymd and t4_s.job_id=t4.job_id and t4_s.run_cnt=t4.run_cnt ");
			sql.append( "\n where 1=1 ");
			sql.append( "\n and t1.order_ymd = '"+cur_order_ymd+"' ");
			sql.append( "\n and t2.job_kind = 'CHK_C' ");
			sql.append( "\n and t1.job_status in ('01','03','04') ");
			sql.append( "\n and t1.run_cnt > 1 ");
			sql.append( "\n and t1.compare_date is null ");
			sql.append( "\n and t3.sysout_yn = 'Y' ");
			sql.append( "\n and t4.sysout_yn = 'Y' ");
			sql.append( "\n and t1.run_cnt <= ( ");
			sql.append( "\n 					select ");
			sql.append( "\n 						count(regexp_substr(t1.cmd_node_2,'[^,]+', 1, level)) + 1 ");
			sql.append( "\n 					from dual ");
			sql.append( "\n 					connect by regexp_substr(t1.cmd_node_2, '[^,]+', 1, level) is not null ");
			sql.append( "\n 				) ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			while(rs.next()){
				
				String order_ymd	= CommonUtil.isNull(rs.getString("order_ymd"));
				String job_id		= CommonUtil.isNull(rs.getString("job_id"));
				String sysout_1		= CommonUtil.getSysoutOnly(rs.getString("sysout_1"));
				String sysout_2		= CommonUtil.getSysoutOnly(rs.getString("sysout_2"));
				
				int run_cnt			= rs.getInt("run_cnt");
				int cmd_node_cnt	= rs.getInt("cmd_node_cnt");
				String compare_start	= "";
				if(run_cnt == 2) {
					compare_start = "Y";
				}
				
				String compare_end	= "";
				if(run_cnt-1 == cmd_node_cnt) {
					compare_end = "Y";
				}
					
				ActJobChk.getInstance().diffChkCompareJob(order_ymd, job_id, sysout_1, sysout_2, compare_start, compare_end);
			}
			
		}catch(Exception e){
			logger.error("jobChkCompare Exception] : " + e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}
	
}

