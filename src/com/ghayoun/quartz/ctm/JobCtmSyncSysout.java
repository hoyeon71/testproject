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

public class JobCtmSyncSysout extends QuartzJobBean {
	private static final Logger logger = LoggerFactory.getLogger(JobCtmSyncSysout.class);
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
				this.prcJobSysout(data_center);
			}
		}
	}
	
	private void prcJobSysout(String data_center){
		
		try{
			CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(data_center);
			
			Map<String,Object> pMap = new HashMap<String,Object>();
			pMap.put("s_data_center", data_center);
			pMap.put("s_sysout_yn", "N");
			List<CtmJobBean> retList = CtmWorks.getInstance().getActJobRunInfoList(pMap);
			
			for(int i=0;i<retList.size();i++){
				if(!CtmWorks.getInstance().isCtmWorksLock(data_center,ctmInfo.getNewday_time())){
					String output = "";
					
					int sysoutSize = CtmDb.getInstance().getSysoutSize(data_center, CtmWorks.getInstance().toOrderNo(retList.get(i).getOrder_id()), retList.get(i).getRun_cnt());
					if( sysoutSize>-1 ){
						if( sysoutSize>-1 && sysoutSize<=Integer.parseInt(CommonUtil.getMessage("SYSOUT_CTM.MAX_BYTE"))){
							try{
								output = CtmExe.getInstance().agJobSysout(data_center, retList.get(i).getOrder_id(), retList.get(i).getRun_cnt());
							}catch(Exception e){
								output = e.getMessage();
							}
							
						}else{
							output = "Sysout file exceeded limit size (Can be viewed from file system)";
						}
					}else{
						output = "CTM Data is null. ";
					}
					
					this.udtSysout(data_center, retList.get(i).getOrder_ymd(), retList.get(i).getOrder_id(),  retList.get(i).getRun_cnt(), output);
				}
			}
			
		}catch(Exception e){
			logger.error("[prcJobSysout]["+data_center+"] : ", e);
		}
		
	}

	private void udtSysout(String data_center, String order_ymd, String order_id, String run_cnt, String sysout) throws Exception{
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			conn.setAutoCommit(false);
			
			sql.setLength(0);
			sql.append( "\n update ctm_job_act_runinfo set 	");
			sql.append( "\n 	sysout_yn = 'Y' ");
			sql.append( "\n where 1=1 ");
			sql.append( "\n and data_center = '"+data_center+"' ");
			sql.append( "\n and order_ymd = '"+order_ymd+"' ");
			sql.append( "\n and order_id = '"+order_id+"' ");
			sql.append( "\n and run_cnt = "+run_cnt+" ");
			
			ps = conn.prepareStatement(sql.toString());
			ps.executeUpdate();
			ps.close();ps=null;
			
			sql.setLength(0);
			sql.append( "\n update ctm_job_act_sysout set 	");
			sql.append( "\n 	sysout = ? ");
			sql.append( "\n where 1=1 ");
			sql.append( "\n and data_center = '"+data_center+"' ");
			sql.append( "\n and order_ymd = '"+order_ymd+"' ");
			sql.append( "\n and order_id = '"+order_id+"' ");
			sql.append( "\n and run_cnt = "+run_cnt+" ");
			
			ps = conn.prepareStatement(sql.toString());
			ps.setString(1,sysout );
			ps.executeUpdate();
			
			conn.commit();
		}catch(Exception e){
			conn.rollback();
			throw e;
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
	}
	
}

