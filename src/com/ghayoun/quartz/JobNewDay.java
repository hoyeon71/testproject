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
import com.ghayoun.works.repository.*;
import com.ghayoun.common.util.*;
import com.ghayoun.ctm.CtmWorks;

public class JobNewDay extends QuartzJobBean {
	private static final Logger logger = LoggerFactory.getLogger(JobNewDay.class);
	private static final Lock QLOCK = new ReentrantLock();
	
	private static JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
	
	private static String new_day_h = "";
	private static String order_ymd = "";
	
	private static String chkCurDate = "";
	public static boolean bRun = false;
	protected void executeInternal(JobExecutionContext jobExecutionContext) throws JobExecutionException {
		try {
			// auto : 배치 실행
			JobNewDayCall("auto");
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	
	public Map<String, Object> JobNewDayCall(String flag) {
		
		String strLogPath 	= CommonUtil.getMessage("NEWDAY.LOG.DIR");
		String strLogFile 	= "JobNewDay";
		
		Map<String, Object> pMap = new HashMap<String, Object>();
		Map<String, Object> rMap = new HashMap<String, Object>();

		// 해당 폴더 없으면 생성.
		if ( !new File(strLogPath).exists() ) {
			new File(strLogPath).mkdirs();
		}
		
		TraceLogUtil.TraceLog("[JobNewDay] CHECK", strLogPath, strLogFile);
		
		if(com.ghayoun.my.MyInfo.getInstance().isQ()){
			
			TraceLogUtil.TraceLog("[JobNewDay] START", strLogPath, strLogFile);
			TraceLogUtil.TraceLog("[JobNewDay] isQ Success.", strLogPath, strLogFile);
			
			if(QLOCK.tryLock()){try{
				
				TraceLogUtil.TraceLog("[JobNewDay] tryLock.", strLogPath, strLogFile);
				
				//Quartz Day Check
				String curDate = CommonUtil.getCurDate("YMD");
				if(!chkCurDate.equals(curDate)){
					logger.info("Quartz Day Check >> "+curDate);
					chkCurDate = curDate;
				}
				
				bRun = false;
				
				new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
				order_ymd = CommonUtil.getCurOrderYmd(new_day_h);
				
				TraceLogUtil.TraceLog("[JobNewDay] new_day_h : " + new_day_h, strLogPath, strLogFile);
				TraceLogUtil.TraceLog("[JobNewDay] now hh : " + CommonUtil.getCurTime("HH"), strLogPath, strLogFile);
				TraceLogUtil.TraceLog("[JobNewDay] order_ymd : " + order_ymd, strLogPath, strLogFile);
				TraceLogUtil.TraceLog("[JobNewDay] flag (auto-자동실행, manual-수동실행) : " + flag, strLogPath, strLogFile);
				TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
				
				if(new_day_h.equals(CommonUtil.getCurTime("HH")) || flag.equals("manual")){
					bRun = true;
					
					String r_code 		= "";
					String r_msgcode 	= "";
					
					pMap.put("ss_user_cd", "SYSTEM");
					pMap.put("ss_user_ip", "0.0.0.0");
					pMap.put("order_ymd", order_ymd);
					try{
						TraceLogUtil.TraceLog("[JobNewDay] job_maxwait START", strLogPath, strLogFile);
						TraceLogUtil.TraceLog("[JobNewDay] job_maxwait MAX_WAIT : " + CommonUtil.getCustomCodeSV("MAX_WAIT"), strLogPath, strLogFile);
						
						pMap.put("flag", "job_maxwait");
						pMap.put("max_day", CommonUtil.getCustomCodeSV("MAX_WAIT"));
						rMap = jobService.dPrcNewDay(pMap);
						
						r_code 		= CommonUtil.isNull(rMap.get("r_code"));
						r_msgcode 	= CommonUtil.isNull(rMap.get("r_msgcode"));
						if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
						
						logger.info("[MAX_WAIT Complete]");
						TraceLogUtil.TraceLog("[JobNewDay] job_maxwait RESULT : " + CommonUtil.getMessage(r_msgcode), strLogPath, strLogFile);
						TraceLogUtil.TraceLog("[JobNewDay] MAX_WAIT Complete", strLogPath, strLogFile);
						TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
						
					}catch(DefaultServiceException e){
						logger.error("[MAX_WAIT][DefaultServiceException] : " + e);
						TraceLogUtil.TraceLog("[MAX_WAIT][DefaultServiceException] : " + e, strLogPath, strLogFile);
						TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
					}catch(Exception e){
						logger.error("[MAX_WAIT Exception] : " + e);
						TraceLogUtil.TraceLog("[MAX_WAIT Exception] : " + e, strLogPath, strLogFile);
						TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
					}
					
					try{
						TraceLogUtil.TraceLog("[JobNewDay] job_maxhis START", strLogPath, strLogFile);
						TraceLogUtil.TraceLog("[JobNewDay] job_maxhis MAX_HIS : " + CommonUtil.getCustomCodeSV("MAX_HIS"), strLogPath, strLogFile);
						
						pMap.put("flag", "job_maxhis");
						pMap.put("max_day", CommonUtil.getCustomCodeSV("MAX_HIS"));
						rMap = jobService.dPrcNewDay(pMap);
						
						r_code 		= CommonUtil.isNull(rMap.get("r_code"));
						r_msgcode 	= CommonUtil.isNull(rMap.get("r_msgcode"));
						if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
						
						logger.info("[MAX_HIS Complete]");
						TraceLogUtil.TraceLog("[JobNewDay] job_maxhis RESULT : " + CommonUtil.getMessage(r_msgcode), strLogPath, strLogFile);
						TraceLogUtil.TraceLog("[JobNewDay] MAX_HIS Complete", strLogPath, strLogFile);
						TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
					
					}catch(DefaultServiceException e){
						logger.error("[MAX_HIS][DefaultServiceException] : " + e);
						TraceLogUtil.TraceLog("[MAX_HIS][DefaultServiceException] : " + e, strLogPath, strLogFile);
						TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
					}catch(Exception e){
						logger.error("[MAX_HIS Exception] : " + e);
						TraceLogUtil.TraceLog("[MAX_HIS Exception] : " + e, strLogPath, strLogFile);
						TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
					}
					
					try{
						logger.info("[JobNewDay] job_maxhis_sysout START");
						logger.info("[JobNewDay] job_maxhis_sysout MAX_HIS_SYSOUT : " + CommonUtil.getCustomCodeSV("MAX_HIS_SYSOUT"));
						TraceLogUtil.TraceLog("[JobNewDay] job_maxhis_sysout START", strLogPath, strLogFile);
						TraceLogUtil.TraceLog("[JobNewDay] job_maxhis_sysout MAX_HIS_SYSOUT : " + CommonUtil.getCustomCodeSV("MAX_HIS_SYSOUT"), strLogPath, strLogFile);
						
						pMap.put("flag", "job_maxhis_sysout");
						pMap.put("max_day", CommonUtil.getCustomCodeSV("MAX_HIS_SYSOUT"));
						rMap = jobService.dPrcNewDay(pMap);
						
						r_code 		= CommonUtil.isNull(rMap.get("r_code"));
						r_msgcode 	= CommonUtil.isNull(rMap.get("r_msgcode"));
						if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
						
						logger.info("[MAX_HIS_SYSOUT Complete]");
						TraceLogUtil.TraceLog("[JobNewDay] job_maxhis_sysout RESULT : " + CommonUtil.getMessage(r_msgcode), strLogPath, strLogFile);
						TraceLogUtil.TraceLog("[JobNewDay] MAX_HIS_SYSOUT Complete", strLogPath, strLogFile);
						TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
					}catch(DefaultServiceException e){
						logger.error("[MAX_HIS_SYSOUT][DefaultServiceException] : " + e);
						TraceLogUtil.TraceLog("[MAX_HIS_SYSOUT][DefaultServiceException] : " + e, strLogPath, strLogFile);
						TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
					}catch(Exception e){
						logger.error("[MAX_HIS_SYSOUT Exception] : " + e);
						TraceLogUtil.TraceLog("[MAX_HIS_SYSOUT Exception] : " + e, strLogPath, strLogFile);
						TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
					}
					
					try{
						TraceLogUtil.TraceLog("[JobNewDay] job_newday START", strLogPath, strLogFile);
//						TraceLogUtil.TraceLog("[JobNewDay] DELETE : ws_chk_node_sys, ws_chk_node_item, ws_act_job_his, ws_act_job_sysout, ws_act_job_alarm, ws_act_job_log, ws_act_job_lk, ws_act_job", strLogPath, strLogFile);
//						TraceLogUtil.TraceLog("[JobNewDay] job_newday1 JOB.APPROVAL_ORDER_YN.S : " + CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.S"), strLogPath, strLogFile);
						
						pMap.put("flag", "job_newday");
						pMap.put("approval_order_yn", CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.S"));
						rMap = jobService.dPrcNewDay(pMap);

						r_code 		= CommonUtil.isNull(rMap.get("r_code"));
						r_msgcode 	= CommonUtil.isNull(rMap.get("r_msgcode"));
						if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
						
						logger.info("[job_newday Complete]");
						TraceLogUtil.TraceLog("[JobNewDay] job_newday1 RESULT : " + CommonUtil.getMessage(r_msgcode), strLogPath, strLogFile);
						TraceLogUtil.TraceLog("[JobNewDay] job_newday1 Complete", strLogPath, strLogFile);
						TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
						
					}catch(DefaultServiceException e){
						logger.error("[NEWDAY][DefaultServiceException] : " + e);
						TraceLogUtil.TraceLog("[NEWDAY][DefaultServiceException] : " + e, strLogPath, strLogFile);
						TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
					}catch(Exception e){
						logger.error("[NEWDAY Exception] : " + e);
						TraceLogUtil.TraceLog("[NEWDAY Exception] : " + e, strLogPath, strLogFile);
						TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
						
						try{
							// DB LOCK 등의 Exception 발생 시 1회 더 수행
							rMap = jobService.dPrcNewDay(pMap);
							
							r_code 		= CommonUtil.isNull(rMap.get("r_code"));
							r_msgcode 	= CommonUtil.isNull(rMap.get("r_msgcode"));
							if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
							
							TraceLogUtil.TraceLog("[JobNewDay] job_newday RETRY RESULT : " + CommonUtil.getMessage(r_msgcode), strLogPath, strLogFile);
							TraceLogUtil.TraceLog("[JobNewDay] job_newday RETRY Complete", strLogPath, strLogFile);
							TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
							
						}catch(DefaultServiceException ee){
							logger.error("[NEWDAY RETRY][DefaultServiceException] : " + e);
							TraceLogUtil.TraceLog("[NEWDAY RETRY][DefaultServiceException]", strLogPath, strLogFile);
							TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
						}catch(Exception ee){
							logger.error("[NEWDAY RETRY Exception] : " + e);
							TraceLogUtil.TraceLog("[NEWDAY RETRY][Exception]", strLogPath, strLogFile);
							TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
						}
					}
					
					bRun = false;
				}
			}finally{
				QLOCK.unlock();
				
				logger.info("[JobNewDay - QLOCK.unlock()]");
				TraceLogUtil.TraceLog("[JobNewDay] QLOCK.unlock()", strLogPath, strLogFile);
			}}
		}
		
		logger.info("[JobNewDay END]");
		TraceLogUtil.TraceLog("[JobNewDay] END", strLogPath, strLogFile);
		TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
		TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
		TraceLogUtil.TraceLogNewLine(strLogPath, strLogFile);
		
		return rMap;
	}
	
}

