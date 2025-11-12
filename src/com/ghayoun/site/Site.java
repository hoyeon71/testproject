package com.ghayoun.site;

import java.sql.*;
import java.io.*;
import java.util.*;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;
import java.text.*;
import java.net.*;

import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.common.util.*;
import com.ghayoun.ctm.CtmExe;
import com.ghayoun.works.domain.*;
import com.ghayoun.works.service.*;

import com.ghayoun.mina.*;
import com.ghayoun.my.MyInfo;

import com.ghayoun.ctm.bean.CtmJobBean;

import net.sf.json.JSONObject;
import org.apache.commons.httpclient.*;
import org.apache.commons.httpclient.HttpStatus;
import org.apache.commons.httpclient.methods.*;

public class Site {
	private static final Site site = new Site();
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	public static Set<String> A_OTP = new HashSet<String>();
	
	private Site(){
		
	}
	
	public static Site getInstance(){
		return site;
	}
	
	public void useIdLock(){
		Connection conn = null;
		PreparedStatement ps = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			String curDate = CommonUtil.getCurDate("YMD");
			int maxDay = Integer.parseInt(CommonUtil.isNull(CommonUtil.getCustomCodeSV("ID_EP_DATE"),"180"));
			int id_ep_date = Integer.parseInt(CommonUtil.getDateAddYMD(curDate,0,0,-maxDay));
			
			sql.setLength(0);
			sql.append( "\n update ws_user  ");
			sql.append( "\n set use_yn = 'N' ");
			sql.append( "\n 		,udt_date 	= current_timestamp ");
			sql.append( "\n 		,udt_user_cd = 'SYSTEM' ");
			sql.append( "\n 		,udt_user_ip = '0.0.0.0' ");
			sql.append( "\n where 1=1 ");
			sql.append( "\n and user_cd not in ('SYSTEM','API','00') ");
			sql.append( "\n and to_char(case when login_last_date is not null then login_last_date else ins_date end,'yyyymmdd') <= '"+id_ep_date+"' ");
			ps = conn.prepareStatement(sql.toString());
			ps.executeUpdate();
			ps.close();ps = null;
			
		}catch(Exception e){
			logger.error("useIdLock Exception] : " + e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
	}

	private synchronized String getAp(){
		CommonUtil.sleepRun(1);
		
		String ap = System.currentTimeMillis()+"";
		A_OTP.add(ap);
	
		return CommonUtil.toCrypEnc(ap);
	}
	private void removeAp(String ap_enc){
		A_OTP.remove(CommonUtil.toCrypDec(ap_enc));
	}
	
	private JSONObject api(String gb, String msg){
		
		logger.debug("gb : " + gb);
		logger.debug("msg : " + msg);
		
		HttpClient hc = new HttpClient();
		
		PostMethod pm = null;
		String ap_enc = this.getAp();
		
		JSONObject jObj = new JSONObject();
		jObj.put("r_code", "-1");
		try{
			pm = new PostMethod("http://"+CommonUtil.getBaseUrl()+"/common.do?c=c00&a=works.api.api_site");
			pm.addParameter("p_o", ap_enc);
			pm.addParameter("req_gb", gb);
			pm.addParameter("msg", CommonUtil.toCrypEnc(msg));
			
			int ret_code = hc.executeMethod(pm);
			if(ret_code==HttpStatus.SC_OK){
				JSONObject rObj = JSONObject.fromObject(CommonUtil.isNull(pm.getResponseBodyAsString()));
				if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					
				jObj.put("r_code", "1");
				jObj.put("r_msg", CommonUtil.isNull(rObj.get("r_msg")));
			}else{
				throw new Exception("http error(code:"+ret_code+").");
			}
			
		}catch(Exception e){
			logger.error("api",e);
			jObj.put("r_msg", e.getMessage());
		}finally{
			this.removeAp(ap_enc);
			if(pm!=null) pm.releaseConnection();
		}
		
		return jObj;
	}
	
	public void syncInsa(Map<String, Object> rMap){
		try{
			JSONObject jObj = new JSONObject();
			
			JSONObject rObj = this.api("syncInsa", jObj.toString());
			if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
		}catch(Exception e){
			logger.error("syncInsa Exception : "+e);
			
			rMap.put("r_code", "-1");
			rMap.put("r_msgcode", "ERROR.01");
			rMap.put("r_msg",e.getMessage());
		}
	}
	
	public void decDRM(String file_path, String file_nm){
		try{
			JSONObject jObj = new JSONObject();
			
			jObj.put("file_path",file_path);
			jObj.put("file_nm",file_nm);
			
			JSONObject rObj = this.api("decDRM", jObj.toString());
			if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
		}catch(Exception e){
			logger.error("decDRM Exception : "+e);
		}
		
		
		
	}
	
	public void jobAlert(String order_ymd, String job_id){
		try{
			Map<String, String> pMap = new HashMap<String, String>();
			pMap.put("s_order_ymd", order_ymd);
			pMap.put("job_id", job_id);
			JobService jobService	= (JobService)CommonUtil.getSpringBean("jobService");
			JobBean jobBean			= jobService.dGetActJobList(pMap).get(0);
			
			String job_status		= jobBean.getJob_status();
			String success_sms_yn	= jobBean.getSuccess_sms_yn();
			String group_cd			= jobBean.getGroup_cd();
			String error_sms_yn		= jobBean.getError_sms_yn();
			
			Map<String, String> groupMap = new HashMap<String, String>();
			groupMap.put("group_cd", group_cd);
			//작업에 등록된 그룹원 조회
			List groupUserlist = jobService.dGetGroupUserList(groupMap);
			
//			String managerDept_cd = jobBean.getManagerDept_cd();
//			String businessDept_cd = jobBean.getBusiness_dept_cd();
//			String businessGroup_cd = jobBean.getBusiness_group_cd();
//			String user_gb = jobBean.getUser_gb();
//			Map<String, String> deptMap = new HashMap<String, String>();
//			deptMap.put("dept_cd", managerDept_cd);
//			작업에 등록된 부서원 조회
//			List deptUserlist = jobService.dGetDeptUserlist02(deptMap);
//			작업에 등록된 사용자권한과 동일한 사용자 조회
//			deptMap.put("user_gb", user_gb);
//			List gbUserlist = jobService.dGetDeptUserlist03(deptMap);
			
			//작업 담당자 리스트
//			List<String> user_cdlist = new ArrayList<>();
//			user_cdlist.add(CommonUtil.isNull(jobBean.getUser_cd()));
//			user_cdlist.add(CommonUtil.isNull(jobBean.getUser_cd_1()));
//			user_cdlist.add(CommonUtil.isNull(jobBean.getUser_cd_2()));
//			user_cdlist.add(CommonUtil.isNull(jobBean.getUser_cd_3()));
			
			List<String> sendUserList = new ArrayList<>();
			List<Object> sendUserList02 = new ArrayList<>();
			
			if(groupUserlist.size() >= 1) {
				for(int i=0; i< groupUserlist.size(); i++)
				{
					JobBean groupUserBean = (JobBean) groupUserlist.get(i);
					sendUserList.add(CommonUtil.isNull(groupUserBean.getGroup_user_cd()));
				}
			}else {
				logger.info("해당 작업의 그룹원이 없습니다. 작업ID : " + job_id);
			}
			
			for(int i=0; i< sendUserList.size(); i++)
			{
				if(!sendUserList02.contains(sendUserList.get(i)))
					sendUserList02.add(sendUserList.get(i));
			}
			
			logger.info("sendUserList02: " + sendUserList02.size());
			
			String cyclic_yn = CommonUtil.isNull(jobBean.getCyclic_yn());
			String cyclic_cnt = CommonUtil.isNull(jobBean.getCyclic_cnt());
			String cyclic_stop_ret = CommonUtil.isNull(jobBean.getCyclic_stop_ret());
			String cyclic_rerun_cnt = CommonUtil.isNull(jobBean.getCyclic_rerun_cnt());
			
			String job_class = CommonUtil.isNull(jobBean.getJob_class());
			
			logger.info("job_status ::::: " + job_status);
			
			//작업성공시
			if( "04".equals(job_status) ){
				//if( !"S".equals(job_class) )  return;
				//작업등록 -> 작업성공시 sms_yn "Y" 일때만 발송!
				
				logger.info("성공시 SMS전송 여부 체크 ::: " + success_sms_yn);
				
				if( "N".equals(success_sms_yn) )  return; 
				if( "Y".equals(cyclic_yn) && !"S".equals(cyclic_stop_ret) ) return;
			}
			
			//작업실패시
			if( "03".equals(job_status) && "Y".equals(cyclic_yn) && "S".equals(cyclic_stop_ret) 
						&& !"".equals(cyclic_cnt) && !"".equals(cyclic_rerun_cnt) ){
					
				int cnt = Integer.parseInt(cyclic_cnt);
				int rerun_cnt = Integer.parseInt(cyclic_rerun_cnt);
					
				if((rerun_cnt+1)<cnt) return;
			}
			
			logger.info("상위메뉴에 오류SMS전송 여부 체크 ::: " + error_sms_yn);
			
			//상위메뉴에 오류SMS전송 여부 체크
			if( "03".equals(job_status) && "Y".equals(error_sms_yn)){
				
				//그룹관리에 sms 전송여부 Y인 리스트 가져옴
				List errorSmsGroupUserlist = jobService.dGetErrorSmsGroupUserList(groupMap);
				
				if(errorSmsGroupUserlist.size() >= 1) {
					for(int i=0; i< errorSmsGroupUserlist.size(); i++){
						JobBean errorSmsGroupUserBean 	= (JobBean) errorSmsGroupUserlist.get(i);
						String errorSmsGroupUserCd 		= CommonUtil.isNull(errorSmsGroupUserBean.getGroup_user_cd());
						
						if(!sendUserList02.contains(errorSmsGroupUserCd)) {
							logger.info("그룹관리 오류sms로 인해 추가되는 유저 ::: " + errorSmsGroupUserCd);
							sendUserList02.add(errorSmsGroupUserCd);
						}
					}
				}
			}
			
			String msg = "";
			msg = CommonUtil.getCustomCodeSV("ALERT_SMS");
			msg = msg.replace("{system_gb}", CommonUtil.getMessage("SYSTEM.GB"));
			msg = msg.replace("{status}", CommonUtil.getMessage("SITE.ALERT."+job_status+".TITLE"));
			msg = msg.replace("{agent_nm}", jobBean.getCmd_node());
			msg = msg.replace("{order_ymd}", jobBean.getOrder_ymd());
			msg = msg.replace("{run_cnt}", jobBean.getRun_cnt());
			msg = msg.replace("{job_id}", jobBean.getJob_id());
			
			String user_cd	= "";
//			String sms_yn	= "";
//			String email_yn	= "";
//			String msg_yn	= "";
			
			String job_kind = CommonUtil.isNull(jobBean.getJob_kind());
			boolean job_kind_sms = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT."+job_status+".JOB_KIND.SMS").split(",")).contains(job_kind);
			boolean job_kind_email = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT."+job_status+".JOB_KIND.EMAIL").split(",")).contains(job_kind);
			boolean job_kind_msg = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT."+job_status+".JOB_KIND.MSG").split(",")).contains(job_kind);
		
			for(int i=0;i< sendUserList02.size(); i++){
				user_cd = (String)sendUserList02.get(i);
				
//				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.SMS.YN"))) sms_yn = "N";
//				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.MSG.YN"))) msg_yn = "N";
//				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.EMAIL.YN"))) email_yn = "N";
				
				if("00".equals(user_cd) || "SYSTEM".equals(user_cd) || "API".equals(user_cd) ) continue;
				
				if( !"".equals(user_cd) ) MyInfo.getInstance().prcUserMsg(msg, user_cd, "SYSTEM", "0.0.0.0");

				if( !"".equals(user_cd)){
					UserBean userBean = CommonUtil.getUserDetail(user_cd);
					
					logger.info("user_cd : " + CommonUtil.isNull(userBean.getUser_cd()));
					logger.info("user_id : " + CommonUtil.isNull(userBean.getUser_id()));
					logger.info("user_nm : " + CommonUtil.isNull(userBean.getUser_nm()));
					logger.info("user_hp : " + CommonUtil.isNull(userBean.getUser_hp()));
					logger.info("job_kind_sms : " + job_kind_sms);
					logger.info("job_kind_email : " + job_kind_email);
					logger.info("job_kind_msg : " + job_kind_msg);
					
					String keys = "job_id,job_nm,order_ymd,run_cnt,job_status,cmd_node";
					JSONObject jObj = JSONObject.fromObject( CommonUtil.beanTomap(jobBean,CommonUtil.toArrayList(keys.split(","))) );
					
					jObj.put("user_cd", CommonUtil.isNull(userBean.getUser_cd()));
					jObj.put("user_id", CommonUtil.isNull(userBean.getUser_id()));
					jObj.put("user_nm", CommonUtil.isNull(userBean.getUser_nm()));
					jObj.put("user_hp", CommonUtil.isNull(userBean.getUser_hp()));
					jObj.put("user_email", CommonUtil.isNull(userBean.getUser_email()));
					
					if(job_kind_sms && !"".equals(CommonUtil.isNull(userBean.getUser_hp())) ){
						logger.info("msg_gb ::::: SMS");
						
						jObj.put("msg_gb", "SMS");
						// 작업오류시 sms 변경부분
						jObj.put("msg", msg);
						JSONObject rObj = this.api("smsCall", jObj.toString());
						//작업오류시 sms 변경부분
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					if(job_kind_email && !"".equals(CommonUtil.isNull(userBean.getUser_email())) ){
						logger.info("msg_gb ::::: EMAIL");
						
						jObj.put("msg_gb", "EMAIL");
						JSONObject rObj = this.api("jobAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					if(job_kind_msg ){
						logger.info("msg_gb ::::: MSG");
						
						jObj.put("msg_gb", "MSG");
						JSONObject rObj = this.api("jobAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
				}
			}
			
		}catch(Exception e){
			logger.error("jobAlert Exception] : " + e);
		}
		
	}
	
	public void jobCrsTimeAlert(JobBean jobBean){
		try{
			String msg = "";
			msg = "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.ALERT.CRS_TIME.TITLE");
			msg += ( "\n- "+jobBean.getCmd_node()+"" );
			msg += ( "\n- "+jobBean.getOrder_ymd()+"("+jobBean.getRun_cnt()+")" );
			msg += ( "\n- "+jobBean.getJob_id()+"" );
			//msg += ( "\n- "+jobBean.getJob_nm()+"" );
			msg += ( "\n- "+jobBean.getCrs_time_h()+":"+jobBean.getCrs_time_m() );
			
			String user_cd	= "";
//			String sms_yn	= "";
//			String email_yn	= "";
//			String msg_yn	= "";
			
			List<String> sendUserList = new ArrayList<>();
			/* 작업에 등록된 그룹원 */
			Map<String, String> groupMap = new HashMap<String, String>();
			String group_cd = jobBean.getGroup_cd();
			
			groupMap.put("group_cd", group_cd);
			JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
			List groupUserlist = jobService.dGetGroupUserList(groupMap);
			/* 작업에 등록된 그룹원 */
			
			if(groupUserlist.size() >= 1) {
				for(int i=0; i< groupUserlist.size(); i++)
				{
					JobBean groupUserBean = (JobBean) groupUserlist.get(i);
					sendUserList.add(CommonUtil.isNull(groupUserBean.getGroup_user_cd()));
					logger.info("groupUserBean.getGroup_user_cd() : " + groupUserBean.getGroup_user_cd());
					System.out.println("groupUserBean.getGroup_user_cd() : " + groupUserBean.getGroup_user_cd());
				}
			}else {
				logger.info("해당 작업의 그룹원이 없습니다. 작업ID : " + CommonUtil.isNull(jobBean.getJob_id()));
			}
			
			String job_kind = CommonUtil.isNull(jobBean.getJob_kind());
			boolean job_kind_sms = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT.CRS_TIME.JOB_KIND.SMS").split(",")).contains(job_kind);
			boolean job_kind_email = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT.CRS_TIME.JOB_KIND.EMAIL").split(",")).contains(job_kind);
			boolean job_kind_msg = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT.CRS_TIME.JOB_KIND.MSG").split(",")).contains(job_kind);
			
			for(int i = 0; i < sendUserList.size(); i++){
				user_cd = (String)sendUserList.get(i);
				
//				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.SMS.YN"))) sms_yn = "N";
//				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.MSG.YN"))) msg_yn = "N";
//				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.EMAIL.YN"))) email_yn = "N";
				
				if("00".equals(user_cd) || "SYSTEM".equals(user_cd) || "API".equals(user_cd) ) continue;
				
				if( !"".equals(user_cd) ) MyInfo.getInstance().prcUserMsg(msg, user_cd, "SYSTEM", "0.0.0.0");
				
				if( !"".equals(user_cd)){
					UserBean userBean = CommonUtil.getUserDetail(user_cd);
					
					logger.info("user_cd : " + CommonUtil.isNull(userBean.getUser_cd()));
					logger.info("user_id : " + CommonUtil.isNull(userBean.getUser_id()));
					logger.info("user_nm : " + CommonUtil.isNull(userBean.getUser_nm()));
					logger.info("user_hp : " + CommonUtil.isNull(userBean.getUser_hp()));
					
					String keys = "job_id,job_nm,order_ymd,run_cnt,job_status,cmd_node,crs_time_h,crs_time_m";
					JSONObject jObj = JSONObject.fromObject( CommonUtil.beanTomap(jobBean,CommonUtil.toArrayList(keys.split(","))) );
					
					jObj.put("user_cd", CommonUtil.isNull(userBean.getUser_cd()));
					jObj.put("user_id", CommonUtil.isNull(userBean.getUser_id()));
					jObj.put("user_nm", CommonUtil.isNull(userBean.getUser_nm()));
					jObj.put("user_hp", CommonUtil.isNull(userBean.getUser_hp()));
					jObj.put("user_email", CommonUtil.isNull(userBean.getUser_email()));
					
					if(job_kind_sms && !"".equals(CommonUtil.isNull(userBean.getUser_hp())) ){
						jObj.put("msg_gb", "SMS");
						JSONObject rObj = this.api("jobCrsTimeAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					if(job_kind_email && !"".equals(CommonUtil.isNull(userBean.getUser_email())) ){
						jObj.put("msg_gb", "EMAIL");
						JSONObject rObj = this.api("jobCrsTimeAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					if(job_kind_msg ){
						jObj.put("msg_gb", "MSG");
						JSONObject rObj = this.api("jobCrsTimeAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					logger.debug("job_kind_msg : " + job_kind_msg);
				}
			}
			
		}catch(Exception e){
			logger.error("jobCrsTimeAlert Exception] : " + e);
		}
		
	}

	public void jobCriTimeAlert(JobBean jobBean){
		try{
			String msg = "";
			msg = "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.ALERT.CRI_TIME.TITLE");
			msg += ( "\n- "+jobBean.getCmd_node()+"" );
			msg += ( "\n- "+jobBean.getOrder_ymd()+"("+jobBean.getRun_cnt()+")" );
			msg += ( "\n- "+jobBean.getJob_id()+"" );
			//msg += ( "\n- "+jobBean.getJob_nm()+"" );
			msg += ( "\n- "+jobBean.getCri_time_h()+":"+jobBean.getCri_time_m() );
			
			List<String> sendUserList = new ArrayList<>();
			
			/* 작업에 등록된 그룹원 */
			Map<String, String> groupMap = new HashMap<String, String>();
			String group_cd = jobBean.getGroup_cd();
			List groupUserlist = null;
			if(!group_cd.equals("")) {
			groupMap.put("group_cd", group_cd);
			JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
				groupUserlist = jobService.dGetGroupUserList(groupMap);
			}
			/* 작업에 등록된 그룹원 */
			
			if(groupUserlist != null && groupUserlist.size() >= 1) {
				for(int i=0; i< groupUserlist.size(); i++)
				{
					JobBean groupUserBean = (JobBean) groupUserlist.get(i);
					sendUserList.add(CommonUtil.isNull(groupUserBean.getGroup_user_cd()));
					logger.info("groupUserBean.getGroup_user_cd() : " + groupUserBean.getGroup_user_cd());
				}
			}else {
				logger.info("해당 작업의 그룹원이 없습니다. 작업ID : " + CommonUtil.isNull(jobBean.getJob_id()));
			}
			
			String job_kind = CommonUtil.isNull(jobBean.getJob_kind());
			boolean job_kind_sms = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT.CRI_TIME.JOB_KIND.SMS").split(",")).contains(job_kind);
			boolean job_kind_email = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT.CRI_TIME.JOB_KIND.EMAIL").split(",")).contains(job_kind);
			boolean job_kind_msg = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT.CRI_TIME.JOB_KIND.MSG").split(",")).contains(job_kind);
			
			String user_cd	= "";
//			String sms_yn	= "";
//			String email_yn	= "";
//			String msg_yn	= "";
			
			for(int i = 0; i < sendUserList.size(); i++){
				user_cd = (String)sendUserList.get(i);
				
//				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.SMS.YN"))) sms_yn = "N";
//				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.MSG.YN"))) msg_yn = "N";
//				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.EMAIL.YN"))) email_yn = "N";
				
				if("00".equals(user_cd) || "SYSTEM".equals(user_cd) || "API".equals(user_cd) ) continue;
				
				if( !"".equals(user_cd) ) MyInfo.getInstance().prcUserMsg(msg, user_cd, "SYSTEM", "0.0.0.0");
				
				if( !"".equals(user_cd)){
					UserBean userBean = CommonUtil.getUserDetail(user_cd);
					
					logger.info("user_cd : " + CommonUtil.isNull(userBean.getUser_cd()));
					logger.info("user_id : " + CommonUtil.isNull(userBean.getUser_id()));
					logger.info("user_nm : " + CommonUtil.isNull(userBean.getUser_nm()));
					logger.info("user_hp : " + CommonUtil.isNull(userBean.getUser_hp()));
					
					String keys = "job_id,job_nm,order_ymd,run_cnt,job_status,cmd_node,cri_time_h,cri_time_m";
					JSONObject jObj = JSONObject.fromObject( CommonUtil.beanTomap(jobBean,CommonUtil.toArrayList(keys.split(","))) );
					
					jObj.put("user_cd", CommonUtil.isNull(userBean.getUser_cd()));
					jObj.put("user_id", CommonUtil.isNull(userBean.getUser_id()));
					jObj.put("user_nm", CommonUtil.isNull(userBean.getUser_nm()));
					jObj.put("user_hp", CommonUtil.isNull(userBean.getUser_hp()));
					jObj.put("user_email", CommonUtil.isNull(userBean.getUser_email()));
					
					if(job_kind_sms && !"".equals(CommonUtil.isNull(userBean.getUser_hp())) ){
						jObj.put("msg_gb", "SMS");
						JSONObject rObj = this.api("jobCriTimeAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					if(job_kind_email && !"".equals(CommonUtil.isNull(userBean.getUser_email())) ){
						jObj.put("msg_gb", "EMAIL");
						JSONObject rObj = this.api("jobCriTimeAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					if(job_kind_msg ){
						jObj.put("msg_gb", "MSG");
						JSONObject rObj = this.api("jobCriTimeAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					logger.debug("job_kind_msg : " + job_kind_msg);
				}
			}
			
		}catch(Exception e){
			logger.error("jobCriTimeAlert Exception] : " + e);
		}
		
	}

	public void jobMaxTimeAlert(JobBean jobBean){
		try{
			String msg = "";
			msg = "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.ALERT.MAX_TIME.TITLE");
			msg += ( "\n- "+jobBean.getCmd_node()+"" );
			msg += ( "\n- "+jobBean.getOrder_ymd()+"("+jobBean.getRun_cnt()+")" );
			msg += ( "\n- "+jobBean.getJob_id()+"" );
			//msg += ( "\n- "+jobBean.getJob_nm()+"" );
			msg += ( "\n- "+CommonUtil.getTimeFormat(Integer.parseInt(jobBean.getMax_time_sec()))+"" );
			
			String user_cd	= "";
//			String sms_yn	= "";
//			String email_yn	= "";
//			String msg_yn	= "";
			
			List<String> sendUserList = new ArrayList<>();
			
			/* 작업에 등록된 그룹원 */
			Map<String, String> groupMap = new HashMap<String, String>();
			String group_cd = jobBean.getGroup_cd();
			
			groupMap.put("group_cd", group_cd);
			JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
			List groupUserlist = jobService.dGetGroupUserList(groupMap);
			/* 작업에 등록된 그룹원 */
			
			if(groupUserlist.size() >= 1) {
				for(int i=0; i< groupUserlist.size(); i++)
				{
					JobBean groupUserBean = (JobBean) groupUserlist.get(i);
					sendUserList.add(CommonUtil.isNull(groupUserBean.getGroup_user_cd()));
					logger.info("groupUserBean.getGroup_user_cd() : " + groupUserBean.getGroup_user_cd());
					System.out.println("groupUserBean.getGroup_user_cd() : " + groupUserBean.getGroup_user_cd());
				}
			}else {
				logger.info("해당 작업의 그룹원이 없습니다. 작업ID : " + CommonUtil.isNull(jobBean.getJob_id()));
			}
			
			String job_kind = CommonUtil.isNull(jobBean.getJob_kind());
			boolean job_kind_sms = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT.MAX_TIME.JOB_KIND.SMS").split(",")).contains(job_kind);
			boolean job_kind_email = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT.MAX_TIME.JOB_KIND.EMAIL").split(",")).contains(job_kind);
			boolean job_kind_msg = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT.MAX_TIME.JOB_KIND.MSG").split(",")).contains(job_kind);
			
			for(int i = 0; i < sendUserList.size(); i++){
				user_cd = (String)sendUserList.get(i);
				
//				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.SMS.YN"))) sms_yn = "N";
//				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.MSG.YN"))) msg_yn = "N";
//				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.EMAIL.YN"))) email_yn = "N";
				
				if("00".equals(user_cd) || "SYSTEM".equals(user_cd) || "API".equals(user_cd) ) continue;
				
				if( !"".equals(user_cd) ) MyInfo.getInstance().prcUserMsg(msg, user_cd, "SYSTEM", "0.0.0.0");
				
				if( !"".equals(user_cd)){
					UserBean userBean = CommonUtil.getUserDetail(user_cd);
					
					logger.info("user_cd : " + CommonUtil.isNull(userBean.getUser_cd()));
					logger.info("user_id : " + CommonUtil.isNull(userBean.getUser_id()));
					logger.info("user_nm : " + CommonUtil.isNull(userBean.getUser_nm()));
					logger.info("user_hp : " + CommonUtil.isNull(userBean.getUser_hp()));
					
					String keys = "job_id,job_nm,order_ymd,run_cnt,job_status,cmd_node,max_time_sec";
					JSONObject jObj = JSONObject.fromObject( CommonUtil.beanTomap(jobBean,CommonUtil.toArrayList(keys.split(","))) );
					
					jObj.put("user_cd", CommonUtil.isNull(userBean.getUser_cd()));
					jObj.put("user_id", CommonUtil.isNull(userBean.getUser_id()));
					jObj.put("user_nm", CommonUtil.isNull(userBean.getUser_nm()));
					jObj.put("user_hp", CommonUtil.isNull(userBean.getUser_hp()));
					jObj.put("user_email", CommonUtil.isNull(userBean.getUser_email()));
					
					if(job_kind_sms && !"".equals(CommonUtil.isNull(userBean.getUser_hp())) ){
						jObj.put("msg_gb", "SMS");
						JSONObject rObj = this.api("jobMaxTimeAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					if(job_kind_email && !"".equals(CommonUtil.isNull(userBean.getUser_email())) ){
						jObj.put("msg_gb", "EMAIL");
						JSONObject rObj = this.api("jobMaxTimeAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					if(job_kind_msg ){
						jObj.put("msg_gb", "MSG");
						JSONObject rObj = this.api("jobMaxTimeAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					logger.debug("job_kind_msg : " + job_kind_msg);
				}
			}
			
		}catch(Exception e){
			logger.error("jobMaxTimeAlert Exception] : " + e);
		}
		
	}
	
	public void jobDiffAlert(String order_ymd, String job_id){
		try{
			Map<String, String> pMap = new HashMap<String, String>();
			pMap.put("s_order_ymd", order_ymd);
			pMap.put("job_id", job_id);
			
			JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
			JobBean jobBean = jobService.dGetActJobList(pMap).get(0);
			
			String msg = "";
			msg = "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.ALERT.DIFF.TITLE")+" ("+CommonUtil.getMessage("JOB.KIND."+jobBean.getJob_kind())+")";
			msg += ( "\n- "+jobBean.getCmd_node()+"" );
			msg += ( "\n- "+jobBean.getOrder_ymd() );
			msg += ( "\n- "+jobBean.getJob_id()+"" );
			//msg += ( "\n- "+jobBean.getJob_nm()+"" );
			
			String user_cd = "";
			String sms_yn = "";
			String email_yn = "";
			String msg_yn = "";
			
			String job_kind = CommonUtil.isNull(jobBean.getJob_kind());
			boolean job_kind_sms = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT.DIFF.JOB_KIND.SMS").split(",")).contains(job_kind);
			boolean job_kind_email = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT.DIFF.JOB_KIND.EMAIL").split(",")).contains(job_kind);
			boolean job_kind_msg = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT.DIFF.JOB_KIND.MSG").split(",")).contains(job_kind);
			for(int i=0;i<4;i++){
				if(i==0){
					user_cd = CommonUtil.isNull(jobBean.getUser_cd());
					sms_yn = CommonUtil.isNull(jobBean.getSms_yn());
					email_yn = CommonUtil.isNull(jobBean.getEmail_yn());
					msg_yn = CommonUtil.isNull(jobBean.getMsg_yn());
				}else if(i==1){
					user_cd = CommonUtil.isNull(jobBean.getUser_cd_1());
					sms_yn = CommonUtil.isNull(jobBean.getSms_yn_1());
					email_yn = CommonUtil.isNull(jobBean.getEmail_yn_1());
					msg_yn = CommonUtil.isNull(jobBean.getMsg_yn_1());
				}else if(i==2){
					user_cd = CommonUtil.isNull(jobBean.getUser_cd_2());
					sms_yn = CommonUtil.isNull(jobBean.getSms_yn_2());
					email_yn = CommonUtil.isNull(jobBean.getEmail_yn_2());
					msg_yn = CommonUtil.isNull(jobBean.getMsg_yn_2());
				}else if(i==3){
					user_cd = CommonUtil.isNull(jobBean.getUser_cd_3());
					sms_yn = CommonUtil.isNull(jobBean.getSms_yn_3());
					email_yn = CommonUtil.isNull(jobBean.getEmail_yn_3());
					msg_yn = CommonUtil.isNull(jobBean.getMsg_yn_3());
				}
				
				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.SMS.YN"))) sms_yn = "N";
				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.MSG.YN"))) msg_yn = "N";
				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.EMAIL.YN"))) email_yn = "N";
				
				if("00".equals(user_cd) || "SYSTEM".equals(user_cd) || "API".equals(user_cd) ) continue;
				
				if( !"".equals(user_cd) ) MyInfo.getInstance().prcUserMsg(msg, user_cd, "SYSTEM", "0.0.0.0");
				
				if( !"".equals(user_cd) && ( "Y".equals(sms_yn) || "Y".equals(email_yn) || "Y".equals(msg_yn) ) ){
					UserBean userBean = CommonUtil.getUserDetail(user_cd);
					
					String keys = "job_kind,job_id,job_nm,order_ymd,run_cnt,job_status,cmd_node";
					JSONObject jObj = JSONObject.fromObject( CommonUtil.beanTomap(jobBean,CommonUtil.toArrayList(keys.split(","))) );
					
					jObj.put("user_cd", CommonUtil.isNull(userBean.getUser_cd()));
					jObj.put("user_id", CommonUtil.isNull(userBean.getUser_id()));
					jObj.put("user_nm", CommonUtil.isNull(userBean.getUser_nm()));
					jObj.put("user_hp", CommonUtil.isNull(userBean.getUser_hp()));
					jObj.put("user_email", CommonUtil.isNull(userBean.getUser_email()));
					if(job_kind_sms && "Y".equals(sms_yn) && !"".equals(CommonUtil.isNull(userBean.getUser_hp())) ){
						jObj.put("msg_gb", "SMS");
						JSONObject rObj = this.api("jobDiffAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					if(job_kind_email && "Y".equals(email_yn) && !"".equals(CommonUtil.isNull(userBean.getUser_email())) ){
						jObj.put("msg_gb", "EMAIL");
						JSONObject rObj = this.api("jobDiffAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					if(job_kind_msg && "Y".equals(msg_yn)){
						jObj.put("msg_gb", "MSG");
						JSONObject rObj = this.api("jobDiffAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
				}
			}
			
			
		}catch(Exception e){
			logger.error("jobDiffAlert Exception] : " + e);
		}
		
	}
	
	public void jobCtmCondAlert(JobBean jobBean){
		try{
			String msg = "";
			msg = "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.ALERT.CTM_COND.TITLE");
			msg += ( "\n- "+jobBean.getCmd_node()+"" );
			msg += ( "\n- "+jobBean.getOrder_ymd()+"("+jobBean.getRun_cnt()+")" );
			msg += ( "\n- "+jobBean.getJob_id()+"" );
			//msg += ( "\n- "+jobBean.getJob_nm()+"" );
			msg += ( "\n- "+jobBean.getCtm_cond_nm()+"" );
			
			String user_cd = "";
			String sms_yn = "";
			String email_yn = "";
			String msg_yn = "";
			
			String job_kind = CommonUtil.isNull(jobBean.getJob_kind());
			boolean job_kind_sms = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT.CTM_COND.JOB_KIND.SMS").split(",")).contains(job_kind);
			boolean job_kind_email = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT.CTM_COND.JOB_KIND.EMAIL").split(",")).contains(job_kind);
			boolean job_kind_msg = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT.CTM_COND.JOB_KIND.MSG").split(",")).contains(job_kind);
			for(int i=0;i<4;i++){
				if(i==0){
					user_cd = CommonUtil.isNull(jobBean.getUser_cd());
					sms_yn = CommonUtil.isNull(jobBean.getSms_yn());
					email_yn = CommonUtil.isNull(jobBean.getEmail_yn());
					msg_yn = CommonUtil.isNull(jobBean.getMsg_yn());
				}else if(i==1){
					user_cd = CommonUtil.isNull(jobBean.getUser_cd_1());
					sms_yn = CommonUtil.isNull(jobBean.getSms_yn_1());
					email_yn = CommonUtil.isNull(jobBean.getEmail_yn_1());
					msg_yn = CommonUtil.isNull(jobBean.getMsg_yn_1());
				}else if(i==2){
					user_cd = CommonUtil.isNull(jobBean.getUser_cd_2());
					sms_yn = CommonUtil.isNull(jobBean.getSms_yn_2());
					email_yn = CommonUtil.isNull(jobBean.getEmail_yn_2());
					msg_yn = CommonUtil.isNull(jobBean.getMsg_yn_2());
				}else if(i==3){
					user_cd = CommonUtil.isNull(jobBean.getUser_cd_3());
					sms_yn = CommonUtil.isNull(jobBean.getSms_yn_3());
					email_yn = CommonUtil.isNull(jobBean.getEmail_yn_3());
					msg_yn = CommonUtil.isNull(jobBean.getMsg_yn_3());
				}
				
				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.SMS.YN"))) sms_yn = "N";
				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.MSG.YN"))) msg_yn = "N";
				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.EMAIL.YN"))) email_yn = "N";
				
				if("00".equals(user_cd) || "SYSTEM".equals(user_cd) || "API".equals(user_cd) ) continue;
				
				if( !"".equals(user_cd) ) MyInfo.getInstance().prcUserMsg(msg, user_cd, "SYSTEM", "0.0.0.0");
				
				if( !"".equals(user_cd) && ( "Y".equals(sms_yn) || "Y".equals(email_yn) || "Y".equals(msg_yn) ) ){
					UserBean userBean = CommonUtil.getUserDetail(user_cd);
					
					String keys = "job_id,job_nm,order_ymd,run_cnt,job_status,cmd_node,ctm_cond_nm";
					JSONObject jObj = JSONObject.fromObject( CommonUtil.beanTomap(jobBean,CommonUtil.toArrayList(keys.split(","))) );
					
					jObj.put("user_cd", CommonUtil.isNull(userBean.getUser_cd()));
					jObj.put("user_id", CommonUtil.isNull(userBean.getUser_id()));
					jObj.put("user_nm", CommonUtil.isNull(userBean.getUser_nm()));
					jObj.put("user_hp", CommonUtil.isNull(userBean.getUser_hp()));
					jObj.put("user_email", CommonUtil.isNull(userBean.getUser_email()));
					if(job_kind_sms && "Y".equals(sms_yn) && !"".equals(CommonUtil.isNull(userBean.getUser_hp())) ){
						jObj.put("msg_gb", "SMS");
						JSONObject rObj = this.api("jobCtmCondAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					if(job_kind_email && "Y".equals(email_yn) && !"".equals(CommonUtil.isNull(userBean.getUser_email())) ){
						jObj.put("msg_gb", "EMAIL");
						JSONObject rObj = this.api("jobCtmCondAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					if(job_kind_msg && "Y".equals(msg_yn)){
						jObj.put("msg_gb", "MSG");
						JSONObject rObj = this.api("jobCtmCondAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
				}
			}
			
			
		}catch(Exception e){
			logger.error("jobCtmCondAlert Exception] : " + e);
		}
		
	}
	
	public void drFlowAlert(String order_ymd, String fl_id){
		try{
			Map<String, String> pMap = new HashMap<String, String>();
			pMap.put("s_order_ymd", order_ymd);
			pMap.put("s_fl_id", fl_id);
			
			JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
			List<DrFlowBean> msgUserList = jobService.dGetDrFlowActUserList(pMap);
			
			String msg = "";
			
			String user_cd = "";
			String sms_yn = "";
			String email_yn = "";
			String msg_yn = "";
			for(int i=0;i<msgUserList.size();i++){
				DrFlowBean bean = msgUserList.get(i);
				
				user_cd = bean.getUser_cd();
				msg = CommonUtil.toHtmlDec(bean.getFl_msg());
				
				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.DRFLOW.SMS.YN"))) sms_yn = "N";
				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.DRFLOW.MSG.YN"))) msg_yn = "N";
				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.DRFLOW.EMAIL.YN"))) email_yn = "N";
				
				if( !"".equals(user_cd) && ( "Y".equals(sms_yn) || "Y".equals(email_yn) || "Y".equals(msg_yn) ) ){
					UserBean userBean = CommonUtil.getUserDetail(user_cd);
					
					JSONObject jObj = JSONObject.fromObject(CommonUtil.beanTomap(bean));
					jObj.put("user_cd", CommonUtil.isNull(userBean.getUser_cd()));
					jObj.put("user_id", CommonUtil.isNull(userBean.getUser_id()));
					jObj.put("user_nm", CommonUtil.isNull(userBean.getUser_nm()));
					jObj.put("user_hp", CommonUtil.isNull(userBean.getUser_hp()));
					jObj.put("user_email", CommonUtil.isNull(userBean.getUser_email()));
					if( "Y".equals(sms_yn) && !"".equals(CommonUtil.isNull(userBean.getUser_hp())) ){
						jObj.put("msg_gb", "SMS");
						JSONObject rObj = this.api("drFlowAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					if( "Y".equals(email_yn) && !"".equals(CommonUtil.isNull(userBean.getUser_email())) ){
						jObj.put("msg_gb", "EMAIL");
						JSONObject rObj = this.api("drFlowAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					if( "Y".equals(msg_yn)){
						jObj.put("msg_gb", "MSG");
						JSONObject rObj = this.api("drFlowAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
				}
			}
			
			
		}catch(Exception e){
			logger.error("drFlowAlert Exception] : " + e);
		}
		
	}
	
	public synchronized void sendApproval(String doc_cd) {
		
		if("Y".equals(CommonUtil.getMessage("SITE.APPROVAL.SEND.YN"))){
			
			try{
				Map<String, String> pMap = new HashMap<String, String>();
				
				pMap.put("s_doc_cd", 			doc_cd);
				pMap.put("s_approval_state", 	"01");
				pMap.put("s_alarm_yn", 			"N");
				
				DocService docService = (DocService)CommonUtil.getSpringBean("docService");
				List<DocBean> docList = docService.dGetApprovalDocList(pMap);
				
				String user_cd 	= "";
				String sms_yn 	= CommonUtil.getMessage("SITE.APPROVAL.SMS.YN");
				String email_yn = CommonUtil.getMessage("SITE.APPROVAL.EMAIL.YN");
				String msg_yn 	= CommonUtil.getMessage("SITE.APPROVAL.MSG.YN");
				
				for(int i=0;i<docList.size();i++){
					
					DocBean docBean = docList.get(i);
					
					String msg = "";
					msg = "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.APPROVAL.SEND.TITLE");
					msg += ( "\n- "+CommonUtil.getDateFormat(1, docBean.getReport_date()) );
					msg += ( "\n- "+docBean.getDoc_title()+"" );
					msg += ( "\n- "+docBean.getDoc_user_nm()+"" );
					
					user_cd = CommonUtil.isNull(docBean.getApproval_user_cd());
					
					MyInfo.getInstance().prcApprovalAlarm(doc_cd,docBean.getApproval_seq());
					
					System.out.println("1111111111111111111111111111111111111111111111111");
					
					if( !"".equals(user_cd) ) MyInfo.getInstance().prcUserMsg(msg, user_cd, "SYSTEM", "0.0.0.0");
					
					if( !"".equals(user_cd) && ( "Y".equals(sms_yn) || "Y".equals(email_yn) || "Y".equals(msg_yn) ) ){
						
						UserBean userBean = CommonUtil.getUserDetail(user_cd);
						
						String keys = "doc_cd,doc_gb,doc_state,doc_title,doc_user_nm,report_date";
						JSONObject jObj = JSONObject.fromObject( CommonUtil.beanTomap(docBean,CommonUtil.toArrayList(keys.split(","))) );
						
						jObj.put("user_cd", 	CommonUtil.isNull(userBean.getUser_cd()));
						jObj.put("user_id", 	CommonUtil.isNull(userBean.getUser_id()));
						jObj.put("user_nm", 	CommonUtil.isNull(userBean.getUser_nm()));
						jObj.put("user_hp", 	CommonUtil.isNull(userBean.getUser_hp()));
						jObj.put("user_email", 	CommonUtil.isNull(userBean.getUser_email()));
						
						/*
						 * // SMS 발송 if( "Y".equals(sms_yn) &&
						 * !"".equals(CommonUtil.isNull(userBean.getUser_hp())) ){ jObj.put("msg_gb",
						 * "SMS"); JSONObject rObj = this.api("sendApproval", jObj.toString());
						 * if(!"1".equals(rObj.get("r_code"))) throw new
						 * Exception(CommonUtil.isNull(rObj.get("r_msg"))); }
						 * 
						 * // 메일 발송 if( "Y".equals(email_yn) &&
						 * !"".equals(CommonUtil.isNull(userBean.getUser_email())) ){ jObj.put("msg_gb",
						 * "EMAIL"); JSONObject rObj = this.api("sendApproval", jObj.toString());
						 * if(!"1".equals(rObj.get("r_code"))) throw new
						 * Exception(CommonUtil.isNull(rObj.get("r_msg"))); }
						 * 
						 * // 메신저 발송 if( "Y".equals(msg_yn)){ jObj.put("msg_gb", "MSG"); JSONObject rObj
						 * = this.api("sendApproval", jObj.toString());
						 * if(!"1".equals(rObj.get("r_code"))) throw new
						 * Exception(CommonUtil.isNull(rObj.get("r_msg"))); }
						 */
					}
				}
				
			}catch(Exception e){
				logger.error("sendApproval Exception] : " + e);
			}
		}
		
	}
	
		//전결 알림발송
		public synchronized void sendApproval_passive(String doc_cd) {
		
		if("Y".equals(CommonUtil.getMessage("SITE.APPROVAL.SEND.YN"))){
			try{
				Map<String, String> pMap = new HashMap<String, String>();
				
				pMap.put("s_doc_cd", 			doc_cd);
				pMap.put("i_approval_state", 	"99");
				pMap.put("s_alarm_yn", 			"N");
				
				DocService docService = (DocService)CommonUtil.getSpringBean("docService");
				List<DocBean> docList = docService.dGetApprovalDocList(pMap);
				
				String user_cd 	= "";
				String sms_yn 	= CommonUtil.getMessage("SITE.APPROVAL.SMS.YN");
				String email_yn = CommonUtil.getMessage("SITE.APPROVAL.EMAIL.YN");
				String msg_yn 	= CommonUtil.getMessage("SITE.APPROVAL.MSG.YN");
				
				System.out.println("docListSize : " + docList.size());
				
				for(int i=0;i<docList.size();i++){
					
					DocBean docBean = docList.get(i);
					
					String msg = "";
					msg = "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.APPROVALPASSIVE.SEND.TITLE");
					msg += ( "\n- "+CommonUtil.getDateFormat(1, docBean.getReport_date()) );
					msg += ( "\n- "+docBean.getDoc_title()+"" );
					msg += ( "\n- "+docBean.getDoc_user_nm()+"" );
					
					user_cd = CommonUtil.isNull(docBean.getApproval_user_cd());
					
//					MyInfo.getInstance().prcApprovalAlarm(doc_cd,docBean.getApproval_seq());
					
					System.out.println("user_cd : " + user_cd);
					System.out.println("msg : " + msg);
					
					if( !"".equals(user_cd) ) MyInfo.getInstance().prcUserMsg(msg, user_cd, "SYSTEM", "0.0.0.0");
					
					System.out.println("젼결 통보알림완료!!!");
					
					if( !"".equals(user_cd) && ( "Y".equals(sms_yn) || "Y".equals(email_yn) || "Y".equals(msg_yn) ) ){
						
						UserBean userBean = CommonUtil.getUserDetail(user_cd);
						
						String keys = "doc_cd,doc_gb,doc_state,doc_title,doc_user_nm,report_date";
						JSONObject jObj = JSONObject.fromObject( CommonUtil.beanTomap(docBean,CommonUtil.toArrayList(keys.split(","))) );
						
						jObj.put("user_cd", 	CommonUtil.isNull(userBean.getUser_cd()));
						jObj.put("user_id", 	CommonUtil.isNull(userBean.getUser_id()));
						jObj.put("user_nm", 	CommonUtil.isNull(userBean.getUser_nm()));
						jObj.put("user_hp", 	CommonUtil.isNull(userBean.getUser_hp()));
						jObj.put("user_email", 	CommonUtil.isNull(userBean.getUser_email()));
						
						/*
						 * // SMS 발송 if( "Y".equals(sms_yn) &&
						 * !"".equals(CommonUtil.isNull(userBean.getUser_hp())) ){ jObj.put("msg_gb",
						 * "SMS"); JSONObject rObj = this.api("sendApproval", jObj.toString());
						 * if(!"1".equals(rObj.get("r_code"))) throw new
						 * Exception(CommonUtil.isNull(rObj.get("r_msg"))); }
						 * 
						 * // 메일 발송 if( "Y".equals(email_yn) &&
						 * !"".equals(CommonUtil.isNull(userBean.getUser_email())) ){ jObj.put("msg_gb",
						 * "EMAIL"); JSONObject rObj = this.api("sendApproval", jObj.toString());
						 * if(!"1".equals(rObj.get("r_code"))) throw new
						 * Exception(CommonUtil.isNull(rObj.get("r_msg"))); }
						 * 
						 * // 메신저 발송 if( "Y".equals(msg_yn)){ jObj.put("msg_gb", "MSG"); JSONObject rObj
						 * = this.api("sendApproval", jObj.toString());
						 * if(!"1".equals(rObj.get("r_code"))) throw new
						 * Exception(CommonUtil.isNull(rObj.get("r_msg"))); }
						 */
					}
				}
				
			}catch(Exception e){
				logger.error("sendApproval Exception] : " + e);
			}
		}
		
	}

	public synchronized void sendApprovalFinal(String doc_cd) {
		
		if("Y".equals(CommonUtil.getMessage("SITE.APPROVAL.SEND.YN"))){
			
			try{
				Map<String, String> pMap = new HashMap<String, String>();
				
				pMap.put("s_doc_cd", 			doc_cd);
				pMap.put("s_approval_state", 	"02");
				pMap.put("s_alarm_yn", 			"N");
				
				DocService docService = (DocService)CommonUtil.getSpringBean("docService");
				List<DocBean> docList = docService.dGetApprovalDocList(pMap);
				
				String user_cd 	= "";
				String sms_yn 	= CommonUtil.getMessage("SITE.APPROVAL.SMS.YN");
				String email_yn = CommonUtil.getMessage("SITE.APPROVAL.EMAIL.YN");
				String msg_yn 	= CommonUtil.getMessage("SITE.APPROVAL.MSG.YN");
				
				System.out.println("docList.size() : " + docList.size());
				
				for(int i=0;i<docList.size();i++){
					
					DocBean docBean = docList.get(i);
					
					String msg = "";
					msg = "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.APPROVAL.SEND.TITLE");
					msg += ( "\n- "+CommonUtil.getDateFormat(1, docBean.getReport_date()) );
					msg += ( "\n- "+docBean.getDoc_title()+"" );
					msg += ( "\n- "+docBean.getDoc_user_nm()+"" );
					
					user_cd = CommonUtil.isNull(docBean.getDoc_user_cd());
					System.out.println("user_cd : " + user_cd);
					if( !"".equals(user_cd) ) MyInfo.getInstance().prcUserMsg(msg, user_cd, "SYSTEM", "0.0.0.0");
					
					if( !"".equals(user_cd) && ( "Y".equals(sms_yn) || "Y".equals(email_yn) || "Y".equals(msg_yn) ) ){
						
						UserBean userBean = CommonUtil.getUserDetail(user_cd);
						
						String keys = "doc_cd,doc_gb,doc_state,doc_title,doc_user_nm,report_date";
						JSONObject jObj = JSONObject.fromObject( CommonUtil.beanTomap(docBean,CommonUtil.toArrayList(keys.split(","))) );
						
						jObj.put("user_cd", 	CommonUtil.isNull(userBean.getUser_cd()));
						jObj.put("user_id", 	CommonUtil.isNull(userBean.getUser_id()));
						jObj.put("user_nm", 	CommonUtil.isNull(userBean.getUser_nm()));
						jObj.put("user_hp", 	CommonUtil.isNull(userBean.getUser_hp()));
						jObj.put("user_email", 	CommonUtil.isNull(userBean.getUser_email()));
						
						/*// SMS 발송
						if( "Y".equals(sms_yn) && !"".equals(CommonUtil.isNull(userBean.getUser_hp())) ){
							jObj.put("msg_gb", "SMS");
							JSONObject rObj = this.api("sendApproval", jObj.toString());
							if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
						}

						// 메일 발송
						if( "Y".equals(email_yn) && !"".equals(CommonUtil.isNull(userBean.getUser_email())) ){
							jObj.put("msg_gb", "EMAIL");
							JSONObject rObj = this.api("sendApproval", jObj.toString());
							if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
						}
						*/
						// 메신저 발송
						/*
						 * if( "Y".equals(msg_yn)){ if(docList.size() == i+1){
						 * if(CommonUtil.isNull(docBean.getApproval_state()).equals("02")){
						 * jObj.put("msg_gb", "MSG"); JSONObject rObj = this.api("sendApprovalFinal",
						 * jObj.toString());
						 * 
						 * if(!"1".equals(rObj.get("r_code"))) throw new
						 * Exception(CommonUtil.isNull(rObj.get("r_msg"))); } } }
						 */
					}
				}
				
			}catch(Exception e){
				logger.error("sendApproval Exception] : " + e);
			}
		}
		
	}
	
	public void jobCtmAlert(CtmJobBean jobBean){
		try{
			String gb = "";
			if("01".equals(jobBean.getLog_gb())) gb = "03";
			else if("02".equals(jobBean.getLog_gb())) gb = "CRS_TIME";
			else if("03".equals(jobBean.getLog_gb())) gb = "CRI_TIME";
			else if("04".equals(jobBean.getLog_gb())) gb = "MAX_TIME";
			else if("SS".equals(jobBean.getLog_gb())) gb = "04";
			else return;
			
			if( !"Y".equals(CommonUtil.getMessage("SITE.ALERT."+gb+".YN")) ) return;
			
			String msg = "";
			msg = "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.ALERT.CTM."+gb+".TITLE");
			msg += ( "\n- "+jobBean.getCpu_id()+"" );
			msg += ( "\n- "+jobBean.getOrder_ymd()+"("+jobBean.getRun_cnt()+")" );
			msg += ( "\n- "+jobBean.getJob_id()+"" );
			
			String user_cd = "";
			String sms_yn = "";
			String email_yn = "";
			String msg_yn = "";
			
			String job_kind = "CTM";
			boolean job_kind_sms = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT."+gb+".JOB_KIND.SMS").split(",")).contains(job_kind);
			boolean job_kind_email = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT."+gb+".JOB_KIND.EMAIL").split(",")).contains(job_kind);
			boolean job_kind_msg = CommonUtil.toArrayList(CommonUtil.getMessage("SITE.ALERT."+gb+".JOB_KIND.MSG").split(",")).contains(job_kind);
			for(int i=0;i<4;i++){
				if(i==0){
					user_cd = CommonUtil.isNull(jobBean.getUser_cd());
					sms_yn = CommonUtil.isNull(jobBean.getSms_yn());
					email_yn = CommonUtil.isNull(jobBean.getEmail_yn());
					msg_yn = CommonUtil.isNull(jobBean.getMsg_yn());
				}else if(i==1){
					user_cd = CommonUtil.isNull(jobBean.getUser_cd_1());
					sms_yn = CommonUtil.isNull(jobBean.getSms_yn_1());
					email_yn = CommonUtil.isNull(jobBean.getEmail_yn_1());
					msg_yn = CommonUtil.isNull(jobBean.getMsg_yn_1());
				}else if(i==2){
					user_cd = CommonUtil.isNull(jobBean.getUser_cd_2());
					sms_yn = CommonUtil.isNull(jobBean.getSms_yn_2());
					email_yn = CommonUtil.isNull(jobBean.getEmail_yn_2());
					msg_yn = CommonUtil.isNull(jobBean.getMsg_yn_2());
				}else if(i==3){
					user_cd = CommonUtil.isNull(jobBean.getUser_cd_3());
					sms_yn = CommonUtil.isNull(jobBean.getSms_yn_3());
					email_yn = CommonUtil.isNull(jobBean.getEmail_yn_3());
					msg_yn = CommonUtil.isNull(jobBean.getMsg_yn_3());
				}
				
				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.SMS.YN"))) sms_yn = "N";
				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.MSG.YN"))) msg_yn = "N";
				if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.EMAIL.YN"))) email_yn = "N";
				
				if("00".equals(user_cd) || "SYSTEM".equals(user_cd) || "API".equals(user_cd) ) continue;
				
				if( !"".equals(user_cd) ) MyInfo.getInstance().prcUserMsg(msg, user_cd, "SYSTEM", "0.0.0.0");
				
				if( !"".equals(user_cd) && ( "Y".equals(sms_yn) || "Y".equals(email_yn) || "Y".equals(msg_yn) ) ){
					UserBean userBean = CommonUtil.getUserDetail(user_cd);
					
					String keys = "data_center,job_id,job_nm,order_ymd,order_id,run_cnt,log_gb,cmd_node,cpu_id";
					JSONObject jObj = JSONObject.fromObject( CommonUtil.beanTomap(jobBean,CommonUtil.toArrayList(keys.split(","))) );
					
					jObj.put("user_cd", CommonUtil.isNull(userBean.getUser_cd()));
					jObj.put("user_id", CommonUtil.isNull(userBean.getUser_id()));
					jObj.put("user_nm", CommonUtil.isNull(userBean.getUser_nm()));
					jObj.put("user_hp", CommonUtil.isNull(userBean.getUser_hp()));
					jObj.put("user_email", CommonUtil.isNull(userBean.getUser_email()));
					if(job_kind_sms && "Y".equals(sms_yn) && !"".equals(CommonUtil.isNull(userBean.getUser_hp())) ){
						jObj.put("msg_gb", "SMS");
						JSONObject rObj = this.api("jobCtmAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					if(job_kind_email && "Y".equals(email_yn) && !"".equals(CommonUtil.isNull(userBean.getUser_email())) ){
						jObj.put("msg_gb", "EMAIL");
						JSONObject rObj = this.api("jobCtmAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
					if(job_kind_msg && "Y".equals(msg_yn)){
						jObj.put("msg_gb", "MSG");
						JSONObject rObj = this.api("jobCtmAlert", jObj.toString());
						if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
					}
				}
			}
			
			
		}catch(Exception e){
			logger.error("jobCtmAlert Exception] : " + e);
		}
		
	}
	
	public void smsCall(String user_cd, String msg){
		try{
			UserBean userBean = CommonUtil.getUserDetail(user_cd);
			
			JSONObject jObj = new JSONObject();
			JSONObject rObj = new JSONObject();
			rObj.put("r_code", "1");
			
			jObj.put("user_cd", CommonUtil.isNull(userBean.getUser_cd()));
			jObj.put("user_id", CommonUtil.isNull(userBean.getUser_id()));
			jObj.put("user_nm", CommonUtil.isNull(userBean.getUser_nm()));
			jObj.put("user_hp", CommonUtil.isNull(userBean.getUser_hp()));
			jObj.put("user_email", CommonUtil.isNull(userBean.getUser_email()));
			jObj.put("msg", msg);
			jObj.put("msg_gb", "SMS");
			if(!CommonUtil.isNull(userBean.getUser_hp()).equals("")) {
				rObj = this.api("smsCall", jObj.toString());
			}
			 
			if(!"1".equals(rObj.get("r_code"))) throw new Exception(CommonUtil.isNull(rObj.get("r_msg")));
			
		}catch(Exception e){
			logger.error("jobAlert Exception] : " + e);
		}
	}
	
}
