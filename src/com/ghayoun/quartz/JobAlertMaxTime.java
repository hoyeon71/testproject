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
import com.ghayoun.common.util.*;
import com.ghayoun.works.repository.*;
import com.ghayoun.works.service.JobService;

public class JobAlertMaxTime extends QuartzJobBean {
	private static final Logger logger = LoggerFactory.getLogger(JobAlertMaxTime.class);
	private static final Lock QLOCK = new ReentrantLock();
	
	private static String new_day_h = "";
	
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
			
			new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
			
			this.jobMaxTimeAlertChk();
		}finally{QLOCK.unlock();}}
		
		}
	}
	
	private void jobMaxTimeAlertChk(){
		Connection conn = null;
		PreparedStatement ps = null;
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			Map<String, Object> pMap = new HashMap<String, Object>();
			pMap.put("s_over_max_time","A");
			pMap.put("s_newday_h",new_day_h);
			
			JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
			List<JobBean> beanList = jobService.dGetActJobList(pMap);
			
			StringBuffer sql = new StringBuffer();
			for(int i=0;i<beanList.size();i++){
				JobBean bean = beanList.get(i);
				
				String order_ymd = bean.getOrder_ymd();
				String job_id = bean.getJob_id();
				String run_cnt = bean.getRun_cnt();
				String job_status = bean.getJob_status();
				
				sql.setLength(0);
				sql.append( "\n insert into ws_act_job_alarm( ");
				sql.append( "\n order_ymd,job_id,log_seq ");
				sql.append( "\n ,run_cnt,log_gb ");
				sql.append( "\n ,ins_date,ins_user_cd,ins_user_ip ");
				sql.append( "\n )values( ");
				sql.append( "\n '"+order_ymd+"','"+job_id+"',(select nvl(max(log_seq),0)+1 from ws_act_job_alarm where order_ymd='"+order_ymd+"' and job_id='"+job_id+"' ) ");
				sql.append( "\n ,"+run_cnt+",'04' ");
				sql.append( "\n ,current_timestamp,'SYSTEM','0.0.0.0' ");
				sql.append( "\n ) ");
				ps = conn.prepareStatement(sql.toString());
				ps.executeUpdate();
				ps.close();ps = null;
				
				sql.setLength(0);
				sql.append( "\n update ws_act_job set max_alarm_date = current_timestamp ");
				sql.append( "\n where order_ymd = '"+order_ymd+"' and job_id = '"+job_id+"' ");
				ps = conn.prepareStatement(sql.toString());
				ps.executeUpdate();
				ps.close();ps = null;
				
				if("Y".equals(CommonUtil.getMessage("SITE.ALERT.MAX_TIME.YN"))){
					com.ghayoun.site.Site.getInstance().jobMaxTimeAlert(bean);
				}
			}
			
		}catch(Exception e){
			logger.error("jobMaxTimeAlertChk Exception] : " + e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}
	
}

