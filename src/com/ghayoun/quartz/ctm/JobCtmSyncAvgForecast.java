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

public class JobCtmSyncAvgForecast extends QuartzJobBean {
	private static final Logger logger = LoggerFactory.getLogger(JobCtmSyncAvgForecast.class);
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
		
		int forecast_day = Integer.parseInt(CommonUtil.getMessage("CTM.EM.FORECAST.DAY"));
		for(int i=0;i<data_centers.length;i++){
			String data_center = CommonUtil.isNull(data_centers[i]);
			if(!"".equals(data_center) ){
				CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(data_center);
				
				if(!CtmWorks.getInstance().isCtmWorksLock(data_center,ctmInfo.getNewday_time()))  this.prcJobAvgSec(data_center);
				
				if(!CtmWorks.getInstance().isCtmWorksLock(data_center,ctmInfo.getNewday_time())){
					this.prcJobForecastDel(data_center);
					
					String order_ymd = ctmInfo.getCur_order_ymd();
					for(int n=1;n<=forecast_day;n++){
						this.prcJobForecastOdate(data_center, CommonUtil.getDateAddYMD(order_ymd, 0, 0, n));
					}
				}
			}
		}
	}
	
	private String getAvgMaxTime(String data_center) throws Exception{
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		String max_time = "0";
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			sql.setLength(0);
			sql.append( "\n select nvl(to_char(max(avg_date),'yyyymmddhh24miss'),'0') as max_time ");
			sql.append( "\n from ctm_job_info t1 ");
			sql.append( "\n where data_center = '"+data_center+"' ");
			sql.append( "\n and avg_date is not null ");
			
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			if(rs.next()){
				max_time = rs.getString("max_time");
			}
			
		}catch(Exception e){
			throw e;
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		return max_time;
	}
	private void prcJobAvgSec(String data_center){
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		try{
			List<Map<String,String>> retList = CtmEmDb.getInstance().getActJobAvgList(data_center,this.getAvgMaxTime(data_center));
				
			if(retList.size()>0){
				conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
				conn.setAutoCommit(false);
				
				sql.setLength(0);
				sql.append( "\n update ctm_job_info set 	");
				sql.append( "\n 	avg_sec = ? ");
				sql.append( "\n 	,avg_date = to_timestamp(?,'yyyymmddhh24miss') ");
				sql.append( "\n where 1=1 ");
				sql.append( "\n and data_center = '"+data_center+"' ");
				sql.append( "\n and job_name = ? ");
				
				ps = conn.prepareStatement(sql.toString());
				for(int i=0;i<retList.size();i++){
					Map<String,String> mTmp = retList.get(i);
				
					int n = 0;
					
					ps.setInt(++n,Integer.parseInt(mTmp.get("avg_run_time")) );
					ps.setString(++n,mTmp.get("avg_date") );
					ps.setString(++n,mTmp.get("job_name") );
					
					ps.addBatch();
					if(i%1000==0) ps.executeBatch();
				}
				ps.executeBatch();
				
				conn.commit();
			}
			
			logger.info("prcJobAvgSec["+data_center+"] Complete >> "+retList.size());
			
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			
			logger.error("[prcJobAvgSec]["+data_center+"] : ", e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}


	private void prcJobForecastDel(String data_center){
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			sql.setLength(0);
			sql.append( "\n delete from CTM_JOB_FORECAST where data_center = '"+data_center+"'	");
			ps = conn.prepareStatement(sql.toString());
			ps.executeUpdate();
			
		}catch(Exception e){
			logger.error("[prcJobForecastDel]["+data_center+"] : ", e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}
	
	private void prcJobForecastOdate(String data_center, String order_ymd){
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		try{
			String[] outputs = CtmExe.getInstance().agForecastOdate(data_center, order_ymd).split("\n");
			
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			conn.setAutoCommit(false);
			
			Set<String> chk = new HashSet<String>();
			sql.setLength(0);
			sql.append( "\n insert into CTM_JOB_FORECAST(data_center,order_ymd,job_name)values(?,?,?) 	");
			ps = conn.prepareStatement(sql.toString());
			for(int i=0;i<outputs.length;i++){
				String job_name = outputs[i].trim();
				
				int n=0;
				if(!"".equals(job_name) && !chk.contains(job_name) ){
					chk.add(job_name);
					
					ps.setString(++n,data_center );
					ps.setString(++n,order_ymd );
					ps.setString(++n,job_name );
					
					ps.addBatch();
					if(i%1000==0) ps.executeBatch();
				}
			}
			ps.executeBatch();
			
			conn.commit();
			
			logger.info(" prcJobForecastOdate["+data_center+"] Complete >> "+outputs.length);
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			
			logger.error("[prcJobForecastOdate]["+data_center+"] : ", e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}
	
	
}

