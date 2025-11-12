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

public class JobApprovalShCompare extends QuartzJobBean {
	private static final Logger logger = LoggerFactory.getLogger(JobApprovalShCompare.class);
	private static final Lock QLOCK = new ReentrantLock();
	
	private static String chkCurDate = "";
	protected void executeInternal(JobExecutionContext jobExecutionContext) throws JobExecutionException {
		String SYSTEM_GB = CommonUtil.getMessage("SYSTEM.GB");
		
		if(com.ghayoun.my.MyInfo.getInstance().isQ() && !"DR".equals(SYSTEM_GB) ){
		
		if(QLOCK.tryLock()){try{
			//Quartz Day Check
			String curDate = CommonUtil.getCurDate("YMD");
			if(!chkCurDate.equals(curDate)){
				logger.info("Quartz Day Check >> "+curDate);
				chkCurDate = curDate;
			}
			
			com.ghayoun.chk.JobApprovalShChk.getInstance().chkApprovalSh();
		}finally{QLOCK.unlock();}}
		
		
		}
	}
	
}

