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

public class JobCtmSyncDoc extends QuartzJobBean {
	private static final Logger logger = LoggerFactory.getLogger(JobCtmSyncDoc.class);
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
				
				if(!CtmWorks.getInstance().isCtmWorksLock(data_center,ctmInfo.getNewday_time()))  this.prcDocJobDef("02", data_center,ctmInfo.getAuto_sync_yn(),ctmInfo.getCur_order_ymd());
				if(!CtmWorks.getInstance().isCtmWorksLock(data_center,ctmInfo.getNewday_time()))  this.prcDocJobDef("03", data_center,ctmInfo.getAuto_sync_yn(),ctmInfo.getCur_order_ymd());
				if(!CtmWorks.getInstance().isCtmWorksLock(data_center,ctmInfo.getNewday_time()))  this.prcDocJobDef("01", data_center,ctmInfo.getAuto_sync_yn(),ctmInfo.getCur_order_ymd());
				if(!CtmWorks.getInstance().isCtmWorksLock(data_center,ctmInfo.getNewday_time()))  this.prcJobInfoIns(data_center);
			}
		}
		
	}
	
	private void prcJobInfoIns(String data_center){
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		try{
			List<String> defJobNames = CtmEmDb.getInstance().getDefJobNameList(data_center);
			Set<String> chkjobNames = CtmWorks.getInstance().getCtmJobInfoNameList(data_center);
			
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			conn.setAutoCommit(false);
			
			sql.setLength(0);
			sql.append( "\n insert into ctm_job_info(data_center,job_name,ver_seq 	");
			sql.append( "\n ,user_cd 	");
			sql.append( "\n ,ins_date,ins_user_cd,ins_user_ip 	");
			sql.append( "\n )values( '"+data_center+"',?,0 ");
			sql.append( "\n ,'SYSTEM' ");
			sql.append( "\n ,current_timestamp, 'SYSTEM', '0.0.0.0') ");
			ps = conn.prepareStatement(sql.toString());
			for(int i=0;i<defJobNames.size();i++){
				String job_name = defJobNames.get(i).trim();
				
				int n=0;
				if(!"".equals(job_name) && !chkjobNames.contains(job_name) ){
					
					ps.setString(++n,job_name );
					
					ps.addBatch();
					if(i%1000==0) ps.executeBatch();
				}
			}
			ps.executeBatch();
			
			conn.commit();
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			
			logger.error("[prcJobInfoIns]["+data_center+"] : ", e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}
	
	private void prcDocJobDef(String doc_gb, String data_center, String auto_sync_yn, String curOrderYmd){
		
		try{
			Map<String,Object> pMap = new HashMap<String,Object>();
			pMap.put("s_data_center", data_center);
			pMap.put("s_doc_gb", doc_gb);
			pMap.put("s_approval_yn", "Y");
			pMap.put("apply_gb", "AN");
			
			List<CtmJobBean> orderList = new ArrayList<CtmJobBean>();
			
			List<String> sched_tables = new ArrayList<String>();
			List<CtmJobBean> beanList = CtmWorks.getInstance().getDefJobList(pMap);
			for(int i=0;i<beanList.size();i++){
				String sched_table = CtmWorks.getInstance().prcDocJobDef(doc_gb, beanList.get(i));
				
				if(!"".equals(sched_table) && !sched_tables.contains(sched_table)){
					sched_tables.add(sched_table);
					
					if( "01".equals(doc_gb) || "03".equals(doc_gb) ){
						if( CommonUtil.getMessage("CTM.EM.EMPTY_CAL").equals(beanList.get(i).getDays_cal()) ){
							if(!"".equals(beanList.get(i).getActive_from())){
								if( Integer.parseInt(curOrderYmd) < Integer.parseInt(beanList.get(i).getActive_from()) ){
									orderList.add(beanList.get(i));
								}
							}
						}
					}
				}
			}
			
			//if(!"Y".equals(auto_sync_yn) && sched_tables.size()>0){
				for(int i=0;i<sched_tables.size();i++){
					try{
						CtmExe.getInstance().agDefTableUpload(data_center, sched_tables.get(i));
					}catch(Exception e){
						if( "1".equals(CtmEmDb.getInstance().getSchedTableList(data_center, sched_tables.get(i)).get(0).getModified()) ) {
							logger.error("[agDefTableUpload]["+data_center+"]["+doc_gb+"]["+sched_tables.get(i)+"] : "+e.getMessage());
						}
					}
				}
			//}
			
			for(int i=0;i<orderList.size();i++){
				pMap.clear();
				pMap.put("data_center", data_center);
				pMap.put("hold_yn", "N");
				pMap.put("order_ymd", orderList.get(i).getActive_from());
				
				String[] sched_table 	= {orderList.get(i).getSched_table()};
				String[] job_name 		= {orderList.get(i).getJob_name()};
				pMap.put("sched_table", sched_table);
				pMap.put("job_name", job_name);
				
				Map rMap = CtmExe.getInstance().prcJobOrders(pMap,orderList.get(i).getDoc_user_cd(),orderList.get(i).getDoc_cd());
				String r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) logger.error("[order]["+data_center+"]["+doc_gb+"]["+pMap.get("order_ymd")+"]["+orderList.get(i).getSched_table()+"]["+orderList.get(i).getJob_name()+"] : "+rMap.get("r_msg"));
			}
			
		}catch(Exception e){
			logger.error("[prcDocJobDef]["+data_center+"]["+doc_gb+"] : ", e);
		}
	}

}

