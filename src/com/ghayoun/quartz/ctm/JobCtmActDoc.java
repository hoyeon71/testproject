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
import com.ghayoun.ctm.bean.CtmInfoBean;
import com.ghayoun.ctm.bean.CtmJobBean;
import com.ghayoun.works.repository.*;
import com.ghayoun.works.service.JobService;

public class JobCtmActDoc extends QuartzJobBean {
	private static final Logger logger = LoggerFactory.getLogger(JobCtmActDoc.class);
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
			if(!"".equals(data_center) ){
				CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(data_center);
				
				if(!CtmWorks.getInstance().isCtmWorksLock(data_center,ctmInfo.getNewday_time()))  this.prcDocJob("12", data_center,ctmInfo.getCur_order_ymd());
				if(!CtmWorks.getInstance().isCtmWorksLock(data_center,ctmInfo.getNewday_time()))  this.prcDocJob("13", data_center,ctmInfo.getCur_order_ymd());
			}
		}
		
	}
	
	private void prcDocJob(String doc_gb, String data_center, String order_ymd){
		
		try{
			Map<String,Object> pMap = new HashMap<String,Object>();
			pMap.put("s_doc_gb", doc_gb);
			pMap.put("s_approval_yn", "Y");
			pMap.put("apply_gb", "AN");
			pMap.put("s_data_center", data_center);
			pMap.put("s_order_ymd", order_ymd);
			
			List<CtmJobBean> beanList = CtmWorks.getInstance().getDocJobList(pMap);
			for(int i=0;i<beanList.size();i++){
				CtmWorks.getInstance().prcDocJob(doc_gb, beanList.get(i));
			}
			
		}catch(Exception e){
			logger.error("[prcDocJob]["+data_center+"]["+doc_gb+"] : ", e);
		}
	}

}

