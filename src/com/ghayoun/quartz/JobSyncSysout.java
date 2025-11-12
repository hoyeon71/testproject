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

import com.ghayoun.mina.ActJobSub;
import com.ghayoun.mina.ActJobWorks;
import com.ghayoun.works.domain.*;
import com.ghayoun.common.util.*;
import com.ghayoun.ctm.CtmWorks;
import com.ghayoun.works.repository.*;
import com.ghayoun.works.service.JobService;

public class JobSyncSysout extends QuartzJobBean {
	private static final Logger logger = LoggerFactory.getLogger(JobSyncSysout.class);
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
			
			if( !JobNewDay.bRun ){
				Map<String, Object> pMap = new HashMap<String, Object>();
				try{
					
					JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
					
					pMap.put("s_sysout_yn", "N");
					List<JobBean> beanList = jobService.dGetActJobHisList(pMap);
					
					if(beanList.size()>0){
						ActJobWorks.getInstance().prcActJobSysouts(beanList);
					}
					
				}catch(Exception e){
					logger.error("[Exception] : " + e);
				}
			}
		}finally{QLOCK.unlock();}}
		
		
		}
	}
	
}

