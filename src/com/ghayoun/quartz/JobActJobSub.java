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
import com.ghayoun.common.util.*;
import com.ghayoun.ctm.CtmDb;

public class JobActJobSub extends QuartzJobBean {
	private static final Logger logger = LoggerFactory.getLogger(JobActJobSub.class);
	private static final Lock QLOCK = new ReentrantLock();
	
	private static String new_day_h = "";
	private static String order_ymd = "";
	
	private static String chkCurDate = "";
	protected void executeInternal(JobExecutionContext jobExecutionContext) throws JobExecutionException {
		String SYSTEM_GB = CommonUtil.getMessage("SYSTEM.GB");
		String Q_JOB_NDR_YN = CommonUtil.getMessage("Q_JOB_NDR_YN");
		
		//시스템구분 목록 (prod.sysconfig.xml → DB)
		Map<String, Object> map 	= new HashMap<String, Object>();
		map.put("s_use_yn", "Y");
		UserService userService = (UserService)CommonUtil.getSpringBean("userService");
		List<CommonBean> systemMenuList = (List)userService.dGetSystemMenuList(map);
		
		String system_gb_nm_array = "";
		String system_gb_id_array = "";
		String s_svr_grp_nm = "" ;
		for(int i = 0; systemMenuList != null & i < systemMenuList.size(); i++) {
			CommonBean systemMenuBean = systemMenuList.get(i);
			
			String system_gb_nm 	= CommonUtil.isNull(systemMenuBean.getSystem_gb_nm());
			String system_gb_id		= CommonUtil.isNull(systemMenuBean.getSystem_gb_id());
			String use_yn			= CommonUtil.isNull(systemMenuBean.getUse_yn());
			
			if( "Y".equals(use_yn)){
				if(!system_gb_nm_array.equals("")) system_gb_nm_array += ","; 
				system_gb_nm_array += system_gb_nm;
				if(!system_gb_id_array.equals("")) system_gb_id_array += ","; 
				system_gb_id_array += system_gb_id;
			}
			
		}
		
//		logger.info("SYSTEM_GB : " + SYSTEM_GB);
//		logger.info("Q_JOB_NDR_YN : " + Q_JOB_NDR_YN);
		
		if( com.ghayoun.my.MyInfo.getInstance().isQ() ){
		
		if(QLOCK.tryLock()){try{
			
			//Quartz Day Check
			String curDate = CommonUtil.getCurDate("YMD");
			if(!chkCurDate.equals(curDate)){
				logger.info("Quartz Day Check >> "+curDate);
				chkCurDate = curDate;
			}
			
			new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
			order_ymd = CommonUtil.getCurOrderYmd(new_day_h);
			if( !JobNewDay.bRun ){
				
				Map<String, Object> pMap = new HashMap<String, Object>();
				try{
					Set<String> sub_jobs = new HashSet<String>();
					sub_jobs.addAll(ActJobSub.SUB_JOBS);
					
					this.rerunCyclic();
					
					String curDateTime = CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMM");
					
					JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
					
					Map<String, Object> planMap = new HashMap<String, Object>();
					planMap.put("s_job_kind", "IPL");
					planMap.put("s_start_yn", "Y");
					List<JobBean> planIplActLkList = jobService.dGetPlanActLkList(planMap);
					
					pMap.clear();
					pMap.put("s_job_status", "01");
					pMap.put("s_confirm_yn", "N");
					pMap.put("s_hold_yn", "N");
					pMap.put("s_use_yn", "Y");
					
					// MAX WAIT보다 작은 작업은 SUB 불가 처리. (2020.04.17. 강명준)
					pMap.put("s_act_job_sub", "Y");
					
					List<JobBean> actJobList = jobService.dGetActJobList(pMap);
					
					logger.info("actJobList.size() : " + actJobList.size());
					
//					List<String> svr_grps = CommonUtil.toArrayList(CommonUtil.getMessage("SVR.SYS.GB").split(","));
					List<String> svr_grps = CommonUtil.toArrayList(system_gb_id_array.split(","));
					
					List<JobBean> subJobList = new ArrayList<JobBean>();
					for(int i=0; i<actJobList.size();i++ ){
						boolean bChk = false;
						JobBean bean = actJobList.get(i);
						
						if(sub_jobs.contains(bean.getOrder_ymd()+bean.getJob_id())) continue;
						
						if( !svr_grps.contains(bean.getSvr_grp()) )  continue;
						
						if("DR".equals(SYSTEM_GB) && "N".equals(Q_JOB_NDR_YN) ){
							if( !CommonUtil.isNull(bean.getSvr_grp()).startsWith("DR-") ) continue;
						}
						
						if("Y".equals(CommonUtil.isNull(bean.getConfirm_yn())) 
								|| "Y".equals(CommonUtil.isNull(bean.getHold_yn())) ){
							continue;
						}
						
						if("Y".equals(CommonUtil.isNull(bean.getBypass_yn()))){
							bChk = true;
						}else{
							String jobStartTime = CommonUtil.getJobStartTime(bean.getOrder_ymd_r(), new_day_h, bean.getSched_time_h(), bean.getSched_time_m());
							if(Long.parseLong(jobStartTime)<=Long.parseLong(curDateTime)) bChk = true;
							
							if( bChk && !"0".equals(CommonUtil.isNull(bean.getIn_job_cnt())) ){
								bChk = this.isJobLkSuccess(bean);
							}
							
							if(bChk){
								String jobUntilTime = CommonUtil.getJobEndTime(bean.getOrder_ymd_r(), new_day_h, bean.getSched_time_to_h(), bean.getSched_time_to_m());
								if(Long.parseLong(jobUntilTime)<=Long.parseLong(curDateTime)) bChk = false;
							}
							
							if(bChk){
								String job_kind = CommonUtil.isNull(bean.getJob_kind());
								if( ("IPL".equals(job_kind) && bean.getJob_id().indexOf("EX_") < 0) && !this.isPlanFlag(bean,planIplActLkList)) bChk = false;
							}
							
							if(bChk){
								if("Y".equals(CommonUtil.isNull(bean.getCyclic_yn())) && "F".equals(CommonUtil.isNull(bean.getCyclic_start_gb()))){
									if(!this.isRerunFromTime(bean, curDateTime+"00")) bChk=false;
								}
							}
						}
						
						if(bChk) subJobList.add(bean);
						
					}
					
					logger.info("subJobList.size() : " + subJobList.size());
					
					pMap.clear();
					pMap.put("s_job_status", "RO");
					
					// MAX WAIT보다 작은 작업은 SUB 불가 처리. (2020.04.17. 강명준)
					pMap.put("s_act_job_sub", "Y");
					
					List<JobBean> actJobRunOkList = jobService.dGetActJobList(pMap);
					
					for(int i=0; i<actJobRunOkList.size();i++ ){
						JobBean bean = actJobRunOkList.get(i);
						if(!"".equals(CommonUtil.isNull(bean.getReq_date()))) continue;
						
						subJobList.add(bean);
					}
					
					pMap.clear();
					pMap.put("s_job_status", "KL");
					
					// MAX WAIT보다 작은 작업은 SUB 불가 처리. (2020.04.17. 강명준)
					pMap.put("s_act_job_sub", "Y");
					
					List<JobBean> actJobKillList = jobService.dGetActJobList(pMap);
					
					for(int i=0; i<actJobKillList.size();i++ ){
						JobBean bean = actJobKillList.get(i);
						if(!"".equals(CommonUtil.isNull(bean.getReq_date()))) continue;
						
						subJobList.add(bean);
					}
					
					ActJobSub.getInstance().startActJobSubs(subJobList);
				}catch(Exception e){
					logger.error("[Exception] : " + e);
				}
			
			}
		}finally{QLOCK.unlock();}}
		
		}
	}
	
	private boolean isJobLkSuccess(JobBean jobBean){
		JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
		
		Map<String, Object> pMap = new HashMap<String, Object>();
		pMap.put("s_order_ymd", jobBean.getOrder_ymd());
		pMap.put("s_job_id", jobBean.getJob_id());
		List<JobBean> actJobLkList = jobService.dGetActJobLkList(pMap);
		
		Map<String,List<Map<String,String>>> mAnd = new HashMap<String,List<Map<String,String>>>();
		String key = "";
		for(int i=0; i<actJobLkList.size();i++ ){
			JobBean bean = actJobLkList.get(i);
			
			String in_opt = bean.getIn_opt();
			
			if(i==0){
				key = i+"";
				mAnd.put(key, new ArrayList<Map<String,String>>());
			}
			
			Map<String,String> m = new HashMap<String,String>();
			m.put("in_job_id", bean.getIn_job_id());
			m.put("in_ret", bean.getIn_ret());
			m.put("in_job_status", CommonUtil.isNull(bean.getIn_job_status()));
			mAnd.get(key).add(m);
			
			if("O".equals(in_opt)){
				key = (Integer.parseInt(key)+1)+"";
				mAnd.put(key, new ArrayList<Map<String,String>>());
			}
		}
		
		boolean bChk = false;
		Iterator<String> iter = mAnd.keySet().iterator();
		while(iter.hasNext()){
			String mAnd_k = iter.next();
			
			List<Map<String,String>> mJobList = mAnd.get(mAnd_k);
			
			for(int i=0;i<mJobList.size();i++){
				Map<String,String> m = mJobList.get(i);
				String in_job_id = m.get("in_job_id");
				String in_ret = m.get("in_ret");
				String in_job_status = m.get("in_job_status");
				
				if("C".equals(in_ret) && CtmDb.getInstance().isCond(CommonUtil.getMessage("MY.CTM.DATA_CENTER"), in_job_id, jobBean.getOrder_ymd()))  bChk = true;
				else if("S".equals(in_ret) && "04".equals(in_job_status)) bChk = true;
				else if("E".equals(in_ret) && "03".equals(in_job_status)) bChk = true;
				else if("A".equals(in_ret) && ("04".equals(in_job_status)||"03".equals(in_job_status)) ) bChk = true;
				else{
					bChk = false;
					break;
				}
			}
			
			if(bChk) break;
		}
		
		return bChk;
	}
	

	private void rerunCyclic(){
		try{
			String curDateTime = CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS");
			//String curDateTime = CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMM")+"00";
			
			JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
			
			Map<String, Object> pMap = new HashMap<String, Object>();
			//pMap.put("s_order_ymd", order_ymd);
			pMap.put("s_cur_order_term", "C");
			pMap.put("s_cur_order_term_s", order_ymd+new_day_h+"0000");
			pMap.put("s_cur_order_term_e", CommonUtil.getDateAddYMD(order_ymd,0, 0, 1)+new_day_h+"0000");
			pMap.put("s_job_statuses", new String[]{"03","04"});
			pMap.put("s_cyclic_yn", "Y");
			pMap.put("s_del_yn", "N");
			pMap.put("s_use_yn", "Y");
			
			// MAX WAIT보다 작은 작업은 SUB 불가 처리. (2020.04.17. 강명준)
			pMap.put("s_act_job_sub", "Y");
			
			List<JobBean> actJobList = jobService.dGetActJobList(pMap);
			
			for(int i=0;i<actJobList.size();i++){
				JobBean bean = actJobList.get(i);
				String cyclic_start_gb = CommonUtil.isNull(bean.getCyclic_start_gb());
				String cyclic_min = CommonUtil.isNull(bean.getCyclic_min());
				String cyclic_cnt = CommonUtil.isNull(bean.getCyclic_cnt());
				String cyclic_stop_ret = CommonUtil.isNull(bean.getCyclic_stop_ret());
				String cyclic_rerun_cnt = CommonUtil.isNull(bean.getCyclic_rerun_cnt());
				
				String job_status = CommonUtil.isNull(bean.getJob_status());
				if("S".equals(cyclic_stop_ret) &&  "04".equals(job_status) ) continue;
				if("E".equals(cyclic_stop_ret) &&  "03".equals(job_status) ) continue;
				
				if(!"".equals(cyclic_min) && !"".equals(cyclic_cnt) && !"".equals(cyclic_rerun_cnt)){
					int min = Integer.parseInt(cyclic_min);
					int cnt = Integer.parseInt(cyclic_cnt);
					int rerun_cnt = Integer.parseInt(cyclic_rerun_cnt);
					
					if((rerun_cnt+1)==cnt) continue;
					
					String start_date = CommonUtil.isNull(bean.getStart_date()).substring(0,12)+"00";
					String end_date = CommonUtil.isNull(bean.getEnd_date());
					int sec = 0;
					boolean bChk = false;
					if("F".equals(cyclic_start_gb)){
						bChk = this.isRerunFromTime(bean,curDateTime);
					}else{
						if("S".equals(cyclic_start_gb)) sec = CommonUtil.getDiffTimeSec(start_date,curDateTime);
						else sec = CommonUtil.getDiffTimeSec(end_date,curDateTime);
						
						if(sec>=(min*60)) bChk = true;
					}
					
					if(bChk) ActJobWorks.getInstance().prcActJob("job_rerun_c", bean.getOrder_ymd(), bean.getJob_id(), "", "", "", "");
					
				}
			}
			
		}catch(Exception e){
				logger.error("[rerunCyclic Exception] : " + e);
		}
	}
	private boolean isRerunFromTime(JobBean bean, String cur_date){
		boolean bChk = false;
		try{
			long fromDateTime = Long.parseLong( CommonUtil.getJobStartTime(order_ymd, new_day_h, bean.getSched_time_h(), bean.getSched_time_m())+"00" );
			long toDateTime = Long.parseLong( CommonUtil.getDateAddYMD(order_ymd,0, 0, 1)+new_day_h+"0000" );
			long curDateTime = Long.parseLong( cur_date.substring(0,12)+"00" );
			
			long startDateTime = Long.parseLong( CommonUtil.isNull(bean.getStart_date(),"000000000000").substring(0,12)+"00" );
			
			if(fromDateTime!=startDateTime && fromDateTime==curDateTime) return true;
			
			int addSec = Integer.parseInt(bean.getCyclic_min())*60;
			if(addSec<60) throw new Exception("cyclic min error : sec="+addSec);
			while(fromDateTime<toDateTime && fromDateTime<=curDateTime){
				fromDateTime = Long.parseLong( CommonUtil.getDateAddSec(fromDateTime+"", addSec) );
				
				if(fromDateTime==startDateTime) continue;
				if(fromDateTime==curDateTime) return true;
			}
			
		}catch(Exception e){
			logger.error("[isRerunFromTime Exception] : " + e);
		}
		
		return bChk;
	}

	private boolean isPlanFlag(JobBean jobBean,List<JobBean> planActLkList){
		boolean bChk = false;
		try{
			String myKey = "";
			Map<String,JobBean> mPlanActGrp = new HashMap<String,JobBean>();
			Map<String,List<String>> mPlanActInGrps = new HashMap<String,List<String>>();
			Map<String,List<String>> mPlanActInGrpsOr = new HashMap<String,List<String>>();
			for(int i=0;i<planActLkList.size();i++){
				JobBean bean = planActLkList.get(i);
				if(!jobBean.getOrder_ymd().equals(bean.getOrder_ymd())) continue;
				
				String key = bean.getPlan()+"__"+bean.getCmd_node()+"__"+bean.getJob_grp();
				
				if("-".equals(bean.getIn_cmd_node())){
					mPlanActGrp.put(key, bean);
					
					if(jobBean.getJob_work().equals(bean.getPlan())
							&& jobBean.getCmd_node().equals(bean.getCmd_node()) 
							&& jobBean.getJob_grp().equals(bean.getJob_grp())) myKey = key;
				}else{
					String in_key = bean.getPlan()+"__"+bean.getIn_cmd_node()+"__"+bean.getIn_job_grp();
					String in_or = CommonUtil.isNull(bean.getOr_grp());
					
					if(!mPlanActInGrps.containsKey(key)){
						mPlanActInGrps.put(key, new ArrayList<String>());
						mPlanActInGrpsOr.put(key, new ArrayList<String>());
					}
					mPlanActInGrps.get(key).add(in_key);
					mPlanActInGrpsOr.get(key).add(in_or);
					
				}
			}
			
			if(!"".equals(myKey)){
				JobBean bean = mPlanActGrp.get(myKey);
				
				if(mPlanActInGrps.containsKey(myKey)){
					List<String> inKeys = mPlanActInGrps.get(myKey);
					List<String> inOrs = mPlanActInGrpsOr.get(myKey);
					bChk = true;
					for(int i=0;i<inKeys.size();i++){
						JobBean in_bean = mPlanActGrp.get(inKeys.get(i));
						String sOr = inOrs.get(i);
						
						if(in_bean==null) continue;
						if(!in_bean.getCnt_success().equals(in_bean.getCnt_total())){
							bChk = false;
							if("".equals(sOr)) break;
							
							for(int j=0;j<inKeys.size();j++){
								JobBean _in_bean = mPlanActGrp.get(inKeys.get(j));
								String _sOr = inOrs.get(j);
								
								if(_in_bean==null) continue;
								if(sOr.equals(_sOr)){
									if(_in_bean.getCnt_success().equals(_in_bean.getCnt_total())){
										bChk = true;
										break;
									}
								}
								
							}
						}
					}
				}else{
					bChk = true;
				}
			}
		}catch(Exception e){
				e.printStackTrace();
				logger.error("[isPlanFlag Exception] : " + e);
		}
		return bChk;
	}	
}

