<%@ page language="java" contentType="application/xml; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,java.util.*,java.io.*,java.text.*,java.net.*" %>
<%@ page import="javax.servlet.http.HttpServletRequest" %>
<%@ page import="javax.servlet.http.HttpServletResponse" %>
<%@ page import="javax.servlet.jsp.*" %>
<%@ page import="com.google.gson.*" %>
<%@ page import="net.sf.json.*" %>
<%@ page import="com.ghayoun.common.util.*" %>
<%@ page import="com.ghayoun.works.domain.*" %>
<%@ page import="com.ghayoun.works.service.*" %>
<%@ page import="com.ghayoun.mina.*" %>
<%@ page import="com.ghayoun.ctm.*" %>
<%@ page import="com.ghayoun.ctm.bean.*" %>
<%@ page import="com.ghayoun.my.*" %>
<%
	response.setHeader("Cache-Control","no-store"); //HTTP 1.1
	response.setHeader("Pragma","no-cache"); //HTTP 1.0
	response.setDateHeader ("Expires", 0);
%>

<%

Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
String req_gb = CommonUtil.isNull(paramMap.get("req_gb"));
String p_o = CommonUtil.toCrypDec(CommonUtil.isNull(paramMap.get("p_o")));
String msg = CommonUtil.toCrypDec(CommonUtil.isNull(paramMap.get("msg")));

JsonObject rObj = new JsonObject();
try{
	rObj.addProperty("r_code","1");
	
	if( !com.ghayoun.site.Site.A_OTP.contains(p_o) ) throw new Exception("key["+p_o+"] is null.");
	
	JSONObject pObj = JSONObject.fromObject(msg);
	if("syncInsa".equals(req_gb)){
		syncInsa(rObj, pObj);
	}else if("decDRM".equals(req_gb)){
		decDRM(rObj, pObj);
	}else if("jobAlert".equals(req_gb)){
		jobAlert(rObj, pObj);
	}else if("jobCrsTimeAlert".equals(req_gb)){
		jobCrsTimeAlert(rObj, pObj);
	}else if("jobCriTimeAlert".equals(req_gb)){
		jobCriTimeAlert(rObj, pObj);
	}else if("jobMaxTimeAlert".equals(req_gb)){
		jobMaxTimeAlert(rObj, pObj);
	}else if("jobDiffAlert".equals(req_gb)){
		jobDiffAlert(rObj, pObj);
	}else if("jobCtmCondAlert".equals(req_gb)){
		jobCtmCondAlert(rObj, pObj);
	}else if("drFlowAlert".equals(req_gb)){
		drFlowAlert(rObj, pObj);
	}else if("sendApproval".equals(req_gb)){
		sendApproval(rObj, pObj);
	}else if("jobCtmAlert".equals(req_gb)){
		jobCtmAlert(rObj, pObj);
	}else{
		throw new Exception("req_gb["+req_gb+"] is null.");
	}
	
	out.print(rObj.toString());
}catch(Exception e){
	rObj.addProperty("r_code","-1");
	rObj.addProperty("r_msg",e.getMessage());
	
	out.print(rObj.toString());
}
%>

<%!

//site add

private void syncInsa(JsonObject rObj, JSONObject pObj) throws Exception{
	
	System.out.println("[api_site][syncInsa] pObj]"+pObj);
	try{
		
	}catch(Exception e){
		throw e;
	}
}
private void decDRM(JsonObject rObj, JSONObject pObj) throws Exception{
	
	System.out.println("[api_site][decDRM] pObj]"+pObj);
	try{
		
	}catch(Exception e){
		throw e;
	}
}
private void sendSMS(String user_hp, String msg) throws Exception{
	try{
		
		
	}catch(Exception e){
		throw e;
	}
}
private void sendEmail(String user_email, String msg) throws Exception{
	try{
		
		
	}catch(Exception e){
		throw e;
	}
}
private void sendMsg(String msg_id, String msg) throws Exception{
	try{
		
		
	}catch(Exception e){
		throw e;
	}
}


// msg
private void jobAlert(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//System.out.println("[api_site][jobAlert] pObj]"+pObj);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = "";
		
		msg += "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.ALERT."+CommonUtil.isNull(pObj.get("job_status"))+".TITLE");
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("cmd_node"))+"" );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("order_ymd"))+"("+CommonUtil.isNull(pObj.get("run_cnt"))+")" );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("job_id"))+"" );
		//msg += ( "\n- "+CommonUtil.isNull(pObj.get("job_nm"))+"" );
		
		System.out.println("[api_site][jobAlert msg]"+msg);
		
		if("SMS".equals(msg_gb)){
			sendSMS(CommonUtil.isNull(rObj.get("user_hp")),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(rObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendMsg(CommonUtil.isNull(rObj.get("user_id")),msg);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}
private void jobCrsTimeAlert(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//System.out.println("[api_site][jobCrsTimeAlert] pObj]"+pObj);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = "";
		
		msg += "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.ALERT.CRS_TIME.TITLE");
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("cmd_node"))+"" );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("order_ymd"))+"("+CommonUtil.isNull(pObj.get("run_cnt"))+")" );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("job_id"))+"" );
		//msg += ( "\n- "+CommonUtil.isNull(pObj.get("job_nm"))+"" );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("crs_time_h"))+":"+CommonUtil.isNull(pObj.get("crs_time_m")) );
		
		//System.out.println("[api_site][jobCrsTimeAlert msg]"+msg);
		
		if("SMS".equals(msg_gb)){
			sendSMS(CommonUtil.isNull(rObj.get("user_hp")),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(rObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendMsg(CommonUtil.isNull(rObj.get("user_id")),msg);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}
private void jobCriTimeAlert(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//System.out.println("[api_site][jobCriTimeAlert] pObj]"+pObj);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = "";
		
		msg += "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.ALERT.CRI_TIME.TITLE");
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("cmd_node"))+"" );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("order_ymd"))+"("+CommonUtil.isNull(pObj.get("run_cnt"))+")" );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("job_id"))+"" );
		//msg += ( "\n- "+CommonUtil.isNull(pObj.get("job_nm"))+"" );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("cri_time_h"))+":"+CommonUtil.isNull(pObj.get("cri_time_m")) );
		
		//System.out.println("[api_site][jobCriTimeAlert msg]"+msg);
		
		if("SMS".equals(msg_gb)){
			sendSMS(CommonUtil.isNull(rObj.get("user_hp")),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(rObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendMsg(CommonUtil.isNull(rObj.get("user_id")),msg);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}
private void jobMaxTimeAlert(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//System.out.println("[api_site][jobMaxTimeAlert] pObj]"+pObj);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = "";
		
		msg += "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.ALERT.MAX_TIME.TITLE");
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("cmd_node"))+"" );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("order_ymd"))+"("+CommonUtil.isNull(pObj.get("run_cnt"))+")" );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("job_id"))+"" );
		//msg += ( "\n- "+CommonUtil.isNull(pObj.get("job_nm"))+"" );
		msg += ( "\n- "+CommonUtil.getTimeFormat(Integer.parseInt(CommonUtil.isNull(pObj.get("max_time_sec"))))+"" );
		
		//System.out.println("[api_site][jobMaxTimeAlert msg]"+msg);
		
		if("SMS".equals(msg_gb)){
			sendSMS(CommonUtil.isNull(rObj.get("user_hp")),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(rObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendMsg(CommonUtil.isNull(rObj.get("user_id")),msg);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}
private void jobDiffAlert(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//System.out.println("[api_site][jobDiffAlert] pObj]"+pObj);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = "";
		
		msg += "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.ALERT.DIFF.TITLE")+" ("+CommonUtil.getMessage("JOB.KIND."+CommonUtil.isNull(pObj.get("job_kind")))+")";
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("cmd_node"))+"" );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("order_ymd")) );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("job_id"))+"" );
		//msg += ( "\n- "+CommonUtil.isNull(pObj.get("job_nm"))+"" );
		
		//System.out.println("[api_site][jobDiffAlert msg]"+msg);
		
		if("SMS".equals(msg_gb)){
			sendSMS(CommonUtil.isNull(rObj.get("user_hp")),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(rObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendMsg(CommonUtil.isNull(rObj.get("user_id")),msg);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}
private void jobCtmCondAlert(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//System.out.println("[api_site][jobCtmCondAlert] pObj]"+pObj);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = "";
		
		msg += "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.ALERT.CTM_COND.TITLE");
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("cmd_node"))+"" );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("order_ymd"))+"("+CommonUtil.isNull(pObj.get("run_cnt"))+")" );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("job_id"))+"" );
		//msg += ( "\n- "+CommonUtil.isNull(pObj.get("job_nm"))+"" );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("ctm_cond_nm"))+"" );
		
		//System.out.println("[api_site][jobCtmCondAlert msg]"+msg);
		
		if("SMS".equals(msg_gb)){
			sendSMS(CommonUtil.isNull(rObj.get("user_hp")),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(rObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendMsg(CommonUtil.isNull(rObj.get("user_id")),msg);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}
private void drFlowAlert(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//System.out.println("[api_site][drFlowAlert] pObj]"+pObj);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = "";
		
		msg += CommonUtil.toHtmlDec(CommonUtil.isNull(pObj.get("fl_msg")));
		
		//System.out.println("[api_site][drFlowAlert msg]"+msg);
		
		if("SMS".equals(msg_gb)){
			sendSMS(CommonUtil.isNull(rObj.get("user_hp")),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(rObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendMsg(CommonUtil.isNull(rObj.get("user_id")),msg);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}
private void sendApproval(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//System.out.println("[api_site][sendApproval] pObj]"+pObj);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = "";
		
		msg += "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.APPROVAL.SEND.TITLE");
		msg += ( "\n- "+CommonUtil.getDateFormat(1, CommonUtil.isNull(pObj.get("report_date"))) );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("doc_title"))+"" );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("doc_user_nm"))+"" );
		
		//System.out.println("[api_site][sendApproval msg]"+msg);
		
		if("SMS".equals(msg_gb)){
			sendSMS(CommonUtil.isNull(rObj.get("user_hp")),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(rObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendMsg(CommonUtil.isNull(rObj.get("user_id")),msg);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}
private void jobCtmAlert(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//System.out.println("[api_site][jobCtmAlert pObj]"+pObj);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = "";
		
		String gb = "";
		if("01".equals(CommonUtil.isNull(pObj.get("log_gb")))) gb = "03";
		else if("02".equals(CommonUtil.isNull(pObj.get("log_gb")))) gb = "CRS_TIME";
		else if("03".equals(CommonUtil.isNull(pObj.get("log_gb")))) gb = "CRI_TIME";
		else if("04".equals(CommonUtil.isNull(pObj.get("log_gb")))) gb = "MAX_TIME";
		else if("SS".equals(CommonUtil.isNull(pObj.get("log_gb")))) gb = "04";
		
		msg += "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.ALERT.CTM."+gb+".TITLE");
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("cpu_id"))+"" );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("order_ymd"))+"("+CommonUtil.isNull(pObj.get("run_cnt"))+")" );
		msg += ( "\n- "+CommonUtil.isNull(pObj.get("job_id"))+"" );
		
		//System.out.println("[api_site][jobCtmAlert msg]"+msg);
		
		if("SMS".equals(msg_gb)){
			sendSMS(CommonUtil.isNull(rObj.get("user_hp")),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(rObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendMsg(CommonUtil.isNull(rObj.get("user_id")),msg);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}
%>

