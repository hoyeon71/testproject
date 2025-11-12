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

import com.ghayoun.common.util.*;
import com.ghayoun.ctm.*;
import com.ghayoun.ctm.bean.*;


public class JobCtmAlert extends QuartzJobBean {
	private static final Logger logger = LoggerFactory.getLogger(JobCtmAlert.class);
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
				this.prcJobAlert(data_center);
			}
		}	
		
	}
	private String getJobAlertMax(String data_center) throws Exception{
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		String keystmp = "0";
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			sql.setLength(0);
			sql.append( "\n select nvl(to_char(max(alarm_date),'yyyymmddhh24miss'),'0') as alarm_date ");
			sql.append( "\n from CTM_ACT_JOB_ALARM t1 ");
			sql.append( "\n where data_center = '"+data_center+"' ");
			
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			if(rs.next()){
				keystmp = rs.getString("alarm_date");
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
	private void prcJobAlert(String data_center){
		Connection conn = null;
		PreparedStatement ps = null;
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			Map<String, Object> pMap = new HashMap<String, Object>();
			pMap.put("s_data_center",data_center);
			pMap.put("s_alert_yn","N");
			pMap.put("s_alert_max",this.getJobAlertMax(data_center));
			
			Map<String,String> orders = new HashMap<String,String>();
			List<CtmJobBean> tmpList = CtmWorks.getInstance().getActJobAlarmList(pMap);
			
			for(int i=0;i<tmpList.size();i++){
				if(!orders.containsKey(tmpList.get(i).getOrder_ymd())) orders.put(tmpList.get(i).getOrder_ymd(), "");
				orders.put(tmpList.get(i).getOrder_ymd(),orders.get(tmpList.get(i).getOrder_ymd())+"\n"+tmpList.get(i).getOrder_id());	
			}
			List<String> order_ymds = CommonUtil.getKeys(orders.keySet());
			StringBuffer sql = new StringBuffer();
			
			for(int n=0;n<order_ymds.size();n++){
				pMap.put("s_order_ymd", order_ymds.get(n));
				pMap.put("s_order_ids", orders.get(order_ymds.get(n)));
				
				if( orders.get(order_ymds.get(n)).split("\n").length>200 ) pMap.put("s_order_ids", "");
				
				List<CtmJobBean> beanList = CtmWorks.getInstance().getActJobAlarmList(pMap);
				for(int i=0;i<beanList.size();i++){
					CtmJobBean bean = beanList.get(i);
					
					String order_ymd = bean.getOrder_ymd();
					String order_id = bean.getOrder_id();
					String log_seq = bean.getLog_seq();
					
					sql.setLength(0);
					sql.append( "\n update CTM_ACT_JOB_ALARM set ALARM_DATE = current_timestamp ");
					sql.append( "\n where 1=1 ");
					sql.append( "\n and data_center = '"+bean.getData_center()+"'  ");
					sql.append( "\n and order_ymd = '"+order_ymd+"'  ");
					sql.append( "\n and order_id = '"+order_id+"'  ");
					sql.append( "\n and log_seq = "+log_seq+"  ");
					
					ps = conn.prepareStatement(sql.toString());
					ps.executeUpdate();
					ps.close();ps=null;
					
					com.ghayoun.site.Site.getInstance().jobCtmAlert(bean);
				}
			}
			
		}catch(Exception e){
			logger.error("prcJobAlert Exception] : " + e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}
	
}

