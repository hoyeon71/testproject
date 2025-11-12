<%@page import="com.ghayoun.works.repository.WorksPrcDao"%>
<%@page import="javax.naming.NamingException"%>
<%@page import="javax.naming.directory.Attributes"%>
<%@page import="javax.naming.directory.SearchResult"%>
<%@page import="javax.naming.NamingEnumeration"%>
<%@page import="javax.naming.directory.SearchControls"%>
<%@page import="javax.naming.directory.InitialDirContext"%>
<%@page import="javax.naming.Context"%>
<%@page import="javax.naming.directory.DirContext"%>
<%@ page language="java" contentType="application/json; charset=UTF-8" pageEncoding="UTF-8"%>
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
	CommonUtil.logger("p_o : " + p_o,null);
	if( p_o.equals("") ) throw new Exception("key["+p_o+"] is null.");
// 	if( !com.ghayoun.site.Site.A_OTP.contains(p_o) ) throw new Exception("key["+p_o+"] is null.");
	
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
	}else if("sendApprovalFinal".equals(req_gb)){
		sendApprovalFinal(rObj, pObj);
	}else if("jobCtmAlert".equals(req_gb)){
		jobCtmAlert(rObj, pObj);
	}else if("smsCall".equals(req_gb)){
		smsCall(rObj, pObj);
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
	
	String strAdUserNm			= "djemalsctm";
	String strAdUserPw			= "5ewWE1Aihktv3KNHWJZogw==";
	String strAdLdapDomain		= "adpusan.co.kr";
// 	String strAdDistName		= "OU=IT본부,OU=부산은행,OU=BS금융그룹,OU=조직단위,OU=BSFNG,DC=adpusan,DC=co,DC=kr";
	String strAdDistName1		= "OU=IT본부,OU=부산은행,OU=BS금융그룹,OU=조직단위,OU=BSFNG,DC=adpusan,DC=co,DC=kr";
	String strAdDistName2		= "OU=정보보호부,OU=독립부서,OU=부산은행,OU=BS금융그룹,OU=조직단위,OU=BSFNG,DC=adpusan,DC=co,DC=kr";
	String strAdDistName3		= "OU=인사부,OU=경영지원본부,OU=부산은행,OU=BS금융그룹,OU=조직단위,OU=BSFNG,DC=adpusan,DC=co,DC=kr";
	String strLdapPathFormat 	= "LDAP://%s/";
	
	String[] strAdDistNames = {strAdDistName1, strAdDistName2, strAdDistName3};
	
	Connection conn 		= null;
	PreparedStatement ps 	= null;
	
	String strClassName	= this.getClass().getName().split("\\.")[this.getClass().getName().split("\\.").length-1];

	Map<String, Object> map 	= new HashMap<String, Object>();
	Map<String, Object> rMap 	= new HashMap<String, Object>();
	
	try {
		
		// DB CONNECTION.
		CommonUtil.logger("syncInsa User DB CONNECTION start ",null);
		conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
		CommonUtil.logger("syncInsa User DB CONNECTION end ",null);
		
		for(int i = 0; i < strAdDistNames.length; i++) {
			
			// AD 인사 정보를 템프 테이블에 등록.
			// TRUNCATE.
	// 		String trunc_sql 		= " TRUNCATE TABLE EZRA.WS_USER_AD ";
			String trunc_sql 		= "{call EZRA.SP_EZRA_TRUNCATE('WS_USER_AD')}";
			ps 						= conn.prepareCall(trunc_sql);
			ps.execute();
			CommonUtil.logger("syncInsa User TRUNCATE end ",null);
			
			String path = String.format(strLdapPathFormat, strAdLdapDomain);
			String filterString = "cn=*";
	
			// LDAP Context
			DirContext context = null;
	
			// LDAP 접속 환경 설정
			Hashtable<String, String> properties = new Hashtable<String, String>();
			
			properties.put(Context.INITIAL_CONTEXT_FACTORY, "com.sun.jndi.ldap.LdapCtxFactory");
			properties.put(Context.PROVIDER_URL, 			path);
			properties.put(Context.SECURITY_AUTHENTICATION, "simple");
			properties.put(Context.SECURITY_PRINCIPAL, 		strAdUserNm);
			properties.put(Context.SECURITY_CREDENTIALS, 	CommonUtil.toCrypDec(strAdUserPw));
			
			int rsCnts = 0;
	
			try {
				CommonService commonService = (CommonService) CommonUtil.getSpringBean("commonService");
				
				context = new InitialDirContext(properties);
				SearchControls searcher = new SearchControls();
	
				// 기본 엔트리에서 시작해서 하위까지 하는거임.
				searcher.setSearchScope(SearchControls.SUBTREE_SCOPE);
				
				NamingEnumeration<SearchResult> results = context.search(strAdDistNames[i], filterString, searcher);
				
				while (results.hasMore()) {
					SearchResult result = results.next();
					Attributes attrs = result.getAttributes();
					
					String strMaxCdSql = "";
					
// 					String dept_nm = CommonUtil.isNull(attrs.get("Department")).replace("department: ", "");
					
// 					map.put("dept_nm", dept_nm);
// 					List<CommonBean> deptList = commonService.dGetDeptList(map);

// 					if(deptList.isEmpty()) {
// 						CommonUtil.logger("dept_nm : " + dept_nm, null);
// 						strMaxCdSql = "(select getMaxCd(max(dept_cd)) from ws_dept where dept_cd like to_char(current_timestamp,'yyyymmdd') || '%')";
// 						if(ps!=null) ps.close();
// // 						ps 				= null;
// 						String sql 		= 	" insert into ws_dept(dept_cd,dept_nm,sort,del_yn,ins_date,ins_user_cd,ins_user_ip) VALUES ";
// 						sql				+= 	" ( " + strMaxCdSql + ", ?, 1, 'N', current_timestamp, '00', '127.0.0.1') ";
// 						ps				= conn.prepareStatement(sql);
// 						ps.setString(1, dept_nm);
// 						ps.executeUpdate();
// 					}
// 					map.clear();
					
					if ( rsCnts == 0) {
						strMaxCdSql = "(SELECT getMaxCd(MAX(user_cd)) FROM WS_USER WHERE user_cd like to_char(current_timestamp,'yyyymmdd') || '%')";
					} else {
						strMaxCdSql = "(SELECT NVL(MAX(user_cd), 1) + 1 FROM EZRA.WS_USER_AD)";
					}
					
					if(ps!=null) ps.close();
// 					ps 				= null;
					String sql 		= 	" INSERT INTO EZRA.WS_USER_AD (USER_CD, USER_ID, USER_PW, USER_NM, DEPT_NM, DUTY_NM, USER_EMAIL, USER_HP, INS_DATE) VALUES ";
					sql				+= 	" ( " + strMaxCdSql + ", ?, ?, ?, ?, ?, ?, ?, sysdate) ";
					ps				= conn.prepareStatement(sql);
	
					ps.setString(1, CommonUtil.isNull(attrs.get("Name")).replace("name: ", ""));
					ps.setString(2, CommonUtil.toSha256(CommonUtil.isNull(attrs.get("Name")).replace("name: ", ""),CommonUtil.isNull(attrs.get("Name")).replace("name: ", "")));
					ps.setString(3, CommonUtil.isNull(attrs.get("displayName")).replace("displayName: ", ""));
					ps.setString(4, CommonUtil.isNull(attrs.get("Department")).replace("department: ", ""));
					String dutyNm =  CommonUtil.isNull(attrs.get("title")).replace("title: ", "").replace("title:", "파트너");
					dutyNm = ( dutyNm.equals("기타") ? dutyNm.replace("기타", "매니저") : dutyNm );
					dutyNm = ( dutyNm.equals("undefined") ? dutyNm.replace("undefined", "기타") : dutyNm );
					ps.setString(5,dutyNm);
					ps.setString(6, CommonUtil.toCrypEnc(CommonUtil.isNull(attrs.get("mail")).replace("mail: ", "")));
					ps.setString(7, CommonUtil.toCrypEnc(CommonUtil.isNull(attrs.get("mobile")).replace("mobile: ", "")));
					
					ps.executeUpdate();
					
					rsCnts++;
	    			//pstmt.addBatch();
				}
			} catch (NamingException e) {
				try{if(ps!=null) ps.close();ps=null;}catch(Exception ee){}
				e.printStackTrace();
			}
			
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			
			CommonUtil.logger("rsCnts.length : " + rsCnts + "건 EZ_USER_AD 저장 완료",null);
			
			// AD 인사 정보와 EzJOBs 사용자 정보 동기화.
			map.put("flag", "WS_USER_AD");
			WorksPrcDao worksPrcDao = ((com.ghayoun.works.repository.WorksPrcDao)CommonUtil.getSpringBean("worksPrcDao"));
			rMap = worksPrcDao.dPrcUser(map);
			
			String rCode 	= CommonUtil.isNull(rMap.get("r_code"));
			
			String rMsg 	= "";
			if ( rCode.equals("-1") ) {
				rMsg 	= CommonUtil.isNull(rMap.get("r_msg"));
			} else {
				rMsg 	= CommonUtil.getMessage(CommonUtil.isNull(rMap.get("r_msg")));
			}
			CommonUtil.logger("rCode : " + rCode, null);
			CommonUtil.logger("r_msg : " + rMsg, null);
			
			String rCnt		= CommonUtil.isNull(rMap.get("r_out"));
			CommonUtil.logger("rCnt.length : " + rCnt + "건 EZ_USER MERGE 완료",null);
			
		}
		
		map.put("flag", "WS_USER_AD_DEL");
		WorksPrcDao worksPrcDao = ((com.ghayoun.works.repository.WorksPrcDao)CommonUtil.getSpringBean("worksPrcDao"));
		rMap = worksPrcDao.dPrcUser(map);
		
	} catch(Exception e) {
		CommonUtil.logger("[" + strClassName + " Exception] : " + e,null);
		try{if(ps!=null) ps.close();ps=null;}catch(Exception ee){}
		try{if(conn!=null) conn.rollback();}catch(Exception ee){}
	}finally{
		try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
		try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
	}
}
private void decDRM(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//CommonUtil.logger("[api_site][decDRM] pObj]"+pObj);
	try{
		
	}catch(Exception e){
		throw e;
	}
}
private synchronized void sendSMS(String job_id, String user_id, String user_hp, String msg) throws Exception{
	
	CommonUtil.logger("[api_site][sendSMS] START", null);

	String message = msg;
	user_hp = user_hp.replaceAll("-", "").trim();
	Connection conn			= null;
	CallableStatement cstmt = null;
	String sql 				= "";
	try {
		
		/* 이력 저장 */
		Map<String, String> rMap 	= new HashMap<String, String>();
		Map<String, Object> sendMap	= new HashMap<String, Object>();

		sendMap.put("flag",				"send");
		sendMap.put("job_id",			job_id);
		sendMap.put("send_gubun",		"SMS");
		sendMap.put("message",			message);
		sendMap.put("send_info",		user_hp);
		sendMap.put("send_user_id",		user_id);
		sendMap.put("return_status",	"START");
		
		AdminService adminService = (AdminService) CommonUtil.getSpringBean("adminService");
		
		CommonUtil.logger("[api_site][sendSMS] dPrcLog START", null);
		
		rMap = adminService.dPrcLog(sendMap);
		
		CommonUtil.logger("[api_site][sendSMS] dPrcLog END", null);
		
		String send_cd = CommonUtil.isNull(rMap.get("r_out"));
		sendMap.put("send_cd",	send_cd);
		/* 이력 저장 */
		
		String db_cd = "SMS";
	 	MetaDbBean metaDbBean = CommonUtil.getMetaDbDetail(db_cd);
 		//Class.forName("core.log.jdbc.driver.OracleDriver");
 		//conn 		= DriverManager.getConnection(smsUrl, smsId, smsPw);
 
 		CommonUtil.logger("[api_site][sendSMS] SMS DB CONNECTION START", null);
 		
		conn = DbUtil.getConnection(
				metaDbBean.getDb_gb()
				, metaDbBean.getDb_url()
				, Integer.parseInt(metaDbBean.getDb_port())
				, metaDbBean.getDb_inst()
				, metaDbBean.getDb_user_id()
				, metaDbBean.getDb_user_pw()
				, metaDbBean.getDb_charset());
		
		CommonUtil.logger("[api_site][sendSMS] SMS DB CONNECTION END", null);
		
		if(message.getBytes().length > 80) {
			sql = 	"{call OWN_DB.SENDMSG_LMS(to_char(sysdate, 'YYYYMMDDHH24MISS'), '2051023', '001001', '982', '99', '001', '001', '1990010022', '2', '0516631781', '"+user_hp+"','0516631781', '"+message+"', '')}";
		} else {
			sql = 	"{call OWN_DB.SENDMSG_LMS(to_char(sysdate, 'YYYYMMDDHH24MISS'), '2051023', '001001', '982', '99', '001', '001', '1990010012', '0', '0516631781', '"+user_hp+"','0516631781', '"+message+"', '')}";
		}
		
		CommonUtil.logger("[api_site][sendSMS] sql : "+sql, null);
		
		cstmt 	= conn.prepareCall(sql);
		cstmt.executeQuery();
		
		CommonUtil.logger("[api_site][sendSMS] SMS SEND COMPLETE", null);
		
		/* 이력 저장 */
		sendMap.put("flag",				"send_ok");
		sendMap.put("return_status",	"OK");
		adminService.dPrcLog(sendMap);
		/* 이력 저장 */
		
		try{if(cstmt!=null) cstmt.close();cstmt=null;}catch(Exception e){}
		try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		
 	} catch (ClassNotFoundException e) {
 		e.printStackTrace();
	}finally {
		try{if(cstmt!=null) cstmt.close();cstmt=null;}catch(Exception e){}
		try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		
		CommonUtil.logger("[api_site][sendSMS] END", null);
	}
}
private void sendEmail(String user_email, String msg) throws Exception{
	try{
		
		
	}catch(Exception e){
		throw e;
	}
}
private void sendMsg(String msg_id, String msg) throws Exception{
	
// 	org.apache.commons.httpclient.HttpClient hc 		= new org.apache.commons.httpclient.HttpClient();	
// 	org.apache.commons.httpclient.methods.PostMethod pm = null;
	
// 	String url = "http://172.23.1.61:12555";
	
// 	pm = new org.apache.commons.httpclient.methods.PostMethod(url);
// 	pm.setRequestHeader("Content-Type", "application/x-www-form-urlencoded;charset=UTF-8");
	
// 	try{
		
// 		pm.addParameter("CMD", "ALERT");
// 		pm.addParameter("Action", "ALERT");
// 		pm.addParameter("SystemName", "EZRA");
// 		pm.addParameter("SystemName_Encode", "UTF-8");
// 		pm.addParameter("RecvID", msg_id);
// 		pm.addParameter("Subject", "[IT운영자동화]이벤트 확인바랍니다.");
// 		pm.addParameter("Subject_Encode", "UTF-8");
// 		pm.addParameter("Contents", msg);
		
// 		int ret_code = hc.executeMethod(pm);
// 		if(ret_code==org.apache.commons.httpclient.HttpStatus.SC_OK){
			
// 		}else{
// 			throw new Exception("msg("+url+") error(code:"+ret_code+").");
// 		}
		
// 	}catch(Exception e){
// 		throw e;
// 	}finally{
// 		if(pm!=null) pm.releaseConnection();
// 	}
	
}

private void sendApprovalMsg(String msg_id, String msg, String doc_user_cd, String doc_user_nm) throws Exception{
	
	org.apache.commons.httpclient.HttpClient hc 		= new org.apache.commons.httpclient.HttpClient();	
	org.apache.commons.httpclient.methods.PostMethod pm = null;
	
	String url = "http://172.23.1.61:12555";
	
	pm = new org.apache.commons.httpclient.methods.PostMethod(url);
	pm.setRequestHeader("Content-Type", "application/x-www-form-urlencoded;charset=UTF-8");
	
	try{
		
		pm.addParameter("CMD", "ALERT");
		pm.addParameter("Action", "ALERT");
		pm.addParameter("SystemName", "EZRA");
		pm.addParameter("SystemName_Encode", "UTF-8");
		pm.addParameter("SendId", doc_user_cd);
		pm.addParameter("SendName", doc_user_nm);
		pm.addParameter("SendName_Encode", "UTF-8");
		pm.addParameter("RecvID", msg_id);
		pm.addParameter("Subject", "[IT운영자동화/결재]결재 승인 바랍니다.");
		pm.addParameter("Subject_Encode", "UTF-8");
		pm.addParameter("Contents", msg);
		
		
		int ret_code = hc.executeMethod(pm);
		if(ret_code==org.apache.commons.httpclient.HttpStatus.SC_OK){
			
		}else{
			throw new Exception("msg("+url+") error(code:"+ret_code+").");
		}
		
	}catch(Exception e){
		throw e;
	}finally{
		if(pm!=null) pm.releaseConnection();
	}
	
}

private void sendApprovalFinalMsg(String msg_id, String msg) throws Exception{
	
	org.apache.commons.httpclient.HttpClient hc 		= new org.apache.commons.httpclient.HttpClient();	
	org.apache.commons.httpclient.methods.PostMethod pm = null;
	
	String url = "http://172.23.1.61:12555";
	
	pm = new org.apache.commons.httpclient.methods.PostMethod(url);
	pm.setRequestHeader("Content-Type", "application/x-www-form-urlencoded;charset=UTF-8");
	
	try{
		
		pm.addParameter("CMD", "ALERT");
		pm.addParameter("Action", "ALERT");
		pm.addParameter("SystemName", "EZRA");
		pm.addParameter("SystemName_Encode", "UTF-8");
		pm.addParameter("RecvID", msg_id);
		pm.addParameter("Subject", "[IT운영자동화/결재]결재 완료 되었습니다.");
		pm.addParameter("Subject_Encode", "UTF-8");
		pm.addParameter("Contents", msg);
		
		int ret_code = hc.executeMethod(pm);
		if(ret_code==org.apache.commons.httpclient.HttpStatus.SC_OK){
			
		}else{
			throw new Exception("msg("+url+") error(code:"+ret_code+").");
		}
		
	}catch(Exception e){
		throw e;
	}finally{
		if(pm!=null) pm.releaseConnection();
	}
	
}


// msg
private void jobAlert(JsonObject rObj, JSONObject pObj) throws Exception{
	CommonUtil.logger("[api_site][jobAlert] pObj]"+pObj, null);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = "";
		
		msg = "[BNK CTM]["+CommonUtil.getMessage("SYSTEM.GB")+"] ";
		msg += " \n-작업명 " + CommonUtil.isNull(pObj.get("job_id"));
		msg += " \n-작업설명 " + CommonUtil.isNull(pObj.get("job_nm"));
		msg += " \n-" + CommonUtil.getMessage("SITE.ALERT." + CommonUtil.isNull(pObj.get("job_status")) + ".TITLE");
		msg += " \n-일자 " + CommonUtil.isNull(pObj.get("order_ymd")) + "(" + CommonUtil.isNull(pObj.get("run_cnt")) + ")";
// 		msg += " \n-시간 ";
		
		CommonUtil.logger("[api_site][jobAlert msg]"+msg,null);
		
		if("SMS".equals(msg_gb)){
			sendSMS(CommonUtil.isNull(pObj.get("job_id")),CommonUtil.isNull(pObj.get("user_id")),CommonUtil.isNull(pObj.get("user_hp")).replaceAll("-", ""),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(pObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendMsg(CommonUtil.isNull(pObj.get("user_id")),msg);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}
private void jobCrsTimeAlert(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//CommonUtil.logger("[api_site][jobCrsTimeAlert] pObj]"+pObj);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = "";
		
		msg += "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.ALERT.CRS_TIME.TITLE");
		msg += ( "\n-서버: "+CommonUtil.isNull(pObj.get("cmd_node"))+"" );
		msg += ( "\n-기준일:"+CommonUtil.isNull(pObj.get("order_ymd"))+"("+CommonUtil.isNull(pObj.get("run_cnt"))+")" );
		msg += ( "\n-작업ID: "+CommonUtil.isNull(pObj.get("job_id"))+"" );
		//msg += ( "\n- "+CommonUtil.isNull(pObj.get("job_nm"))+"" );
		msg += ( "\n-시간: "+CommonUtil.isNull(pObj.get("crs_time_h"))+":"+CommonUtil.isNull(pObj.get("crs_time_m")) );
		
		CommonUtil.logger("[api_site][jobCrsTimeAlert msg]"+msg, null);
		
		if("SMS".equals(msg_gb)){
			sendSMS(CommonUtil.isNull(pObj.get("job_id")),CommonUtil.isNull(pObj.get("user_id")),CommonUtil.isNull(pObj.get("user_hp")),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(pObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendMsg(CommonUtil.isNull(pObj.get("user_id")),msg);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}
private void jobCriTimeAlert(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//CommonUtil.logger("[api_site][jobCriTimeAlert] pObj]"+pObj);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = "";
		
		msg += "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.ALERT.CRI_TIME.TITLE");
		msg += ( "\n-서버: "+CommonUtil.isNull(pObj.get("cmd_node"))+"" );
		msg += ( "\n-기준일: "+CommonUtil.isNull(pObj.get("order_ymd"))+"("+CommonUtil.isNull(pObj.get("run_cnt"))+")" );
		msg += ( "\n-작업ID "+CommonUtil.isNull(pObj.get("job_id"))+"" );
		//msg += ( "\n- "+CommonUtil.isNull(pObj.get("job_nm"))+"" );
		msg += ( "\n-시간 "+CommonUtil.isNull(pObj.get("cri_time_h"))+":"+CommonUtil.isNull(pObj.get("cri_time_m")) );
		
		//CommonUtil.logger("[api_site][jobCriTimeAlert msg]"+msg);
		
		if("SMS".equals(msg_gb)){
			sendSMS(CommonUtil.isNull(pObj.get("job_id")),CommonUtil.isNull(pObj.get("user_id")),CommonUtil.isNull(pObj.get("user_hp")),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(pObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendMsg(CommonUtil.isNull(pObj.get("user_id")),msg);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}
private void jobMaxTimeAlert(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//CommonUtil.logger("[api_site][jobMaxTimeAlert] pObj]"+pObj);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = "";
		
		msg += "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.ALERT.MAX_TIME.TITLE");
		msg += ( "\n-서버: "+CommonUtil.isNull(pObj.get("cmd_node"))+"" );
		msg += ( "\n-기준일: "+CommonUtil.isNull(pObj.get("order_ymd"))+"("+CommonUtil.isNull(pObj.get("run_cnt"))+")" );
		msg += ( "\n-작업ID "+CommonUtil.isNull(pObj.get("job_id"))+"" );
		//msg += ( "\n- "+CommonUtil.isNull(pObj.get("job_nm"))+"" );
		msg += ( "\n-시간: "+CommonUtil.getTimeFormat(Integer.parseInt(CommonUtil.isNull(pObj.get("max_time_sec"))))+"" );
		
		//CommonUtil.logger("[api_site][jobMaxTimeAlert msg]"+msg);
		
		if("SMS".equals(msg_gb)){
			sendSMS(CommonUtil.isNull(pObj.get("job_id")),CommonUtil.isNull(pObj.get("user_id")),CommonUtil.isNull(pObj.get("user_hp")),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(pObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendMsg(CommonUtil.isNull(pObj.get("user_id")),msg);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}
private void jobDiffAlert(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//CommonUtil.logger("[api_site][jobDiffAlert] pObj]"+pObj);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = "";
		
		msg += "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.ALERT.DIFF.TITLE")+" ("+CommonUtil.getMessage("JOB.KIND."+CommonUtil.isNull(pObj.get("job_kind")))+")";
		msg += ( "\n-서버: "+CommonUtil.isNull(pObj.get("cmd_node"))+"" );
		msg += ( "\n-기준일: "+CommonUtil.isNull(pObj.get("order_ymd")) );
		msg += ( "\n-작업ID: "+CommonUtil.isNull(pObj.get("job_id"))+"" );
		//msg += ( "\n- "+CommonUtil.isNull(pObj.get("job_nm"))+"" );
		
		//CommonUtil.logger("[api_site][jobDiffAlert msg]"+msg);
		
		if("SMS".equals(msg_gb)){
			sendSMS(CommonUtil.isNull(pObj.get("job_id")),CommonUtil.isNull(pObj.get("user_id")),CommonUtil.isNull(pObj.get("user_hp")),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(pObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendMsg(CommonUtil.isNull(pObj.get("user_id")),msg);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}
private void jobCtmCondAlert(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//CommonUtil.logger("[api_site][jobCtmCondAlert] pObj]"+pObj);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = "";
		
		msg += "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.ALERT.CTM_COND.TITLE");
		msg += ( "\n-서버: "+CommonUtil.isNull(pObj.get("cmd_node"))+"" );
		msg += ( "\n-기준일: "+CommonUtil.isNull(pObj.get("order_ymd"))+"("+CommonUtil.isNull(pObj.get("run_cnt"))+")" );
		msg += ( "\n-작업ID: "+CommonUtil.isNull(pObj.get("job_id"))+"" );
		//msg += ( "\n- "+CommonUtil.isNull(pObj.get("job_nm"))+"" );
		msg += ( "\n-CTMCond: "+CommonUtil.isNull(pObj.get("ctm_cond_nm"))+"" );
		
		//CommonUtil.logger("[api_site][jobCtmCondAlert msg]"+msg);
		
		if("SMS".equals(msg_gb)){
			sendSMS(CommonUtil.isNull(pObj.get("job_id")),CommonUtil.isNull(pObj.get("user_id")),CommonUtil.isNull(pObj.get("user_hp")),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(pObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendMsg(CommonUtil.isNull(pObj.get("user_id")),msg);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}
private void drFlowAlert(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//CommonUtil.logger("[api_site][drFlowAlert] pObj]"+pObj);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = "";
		
		msg += CommonUtil.toHtmlDec(CommonUtil.isNull(pObj.get("fl_msg")));
		
		//CommonUtil.logger("[api_site][drFlowAlert msg]"+msg);
		
		if("SMS".equals(msg_gb)){
			sendSMS("",CommonUtil.isNull(pObj.get("user_id")),CommonUtil.isNull(pObj.get("user_hp")),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(pObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendMsg(CommonUtil.isNull(pObj.get("user_id")),msg);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}
private void sendApproval(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//CommonUtil.logger("[api_site][sendApproval] pObj]"+pObj);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = "";
		
		msg += "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.APPROVAL.SEND.TITLE");
		msg += ( "\n-기안일: "+CommonUtil.getDateFormat(1, CommonUtil.isNull(pObj.get("report_date"))) );
		msg += ( "\n-제목: "+CommonUtil.isNull(pObj.get("doc_title"))+"" );
		msg += ( "\n-기안자: "+CommonUtil.isNull(pObj.get("doc_user_nm"))+"" );
		msg += ( "\n-URL: http://10.100.31.131/" );
		
		//CommonUtil.logger("[api_site][sendApproval msg]"+msg);
		
		if("SMS".equals(msg_gb)){
			sendSMS("",CommonUtil.isNull(pObj.get("user_id")),CommonUtil.isNull(pObj.get("user_hp")),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(pObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendApprovalMsg(CommonUtil.isNull(pObj.get("user_id")),msg,CommonUtil.isNull(pObj.get("doc_user_cd")),CommonUtil.isNull(pObj.get("doc_user_nm")));
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}
private void sendApprovalFinal(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//CommonUtil.logger("[api_site][sendApproval] pObj]"+pObj);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = "";
		
		msg += "["+CommonUtil.getMessage("SYSTEM.GB")+"]"+CommonUtil.getMessage("SITE.APPROVAL.SEND.TITLE");
		msg += ( "\n-기안일: "+CommonUtil.getDateFormat(1, CommonUtil.isNull(pObj.get("report_date"))) );
		msg += ( "\n-제목: "+CommonUtil.isNull(pObj.get("doc_title"))+"" );
		msg += ( "\n-기안자: "+CommonUtil.isNull(pObj.get("doc_user_nm"))+"" );
		
		//CommonUtil.logger("[api_site][sendApproval msg]"+msg);
		
		if("SMS".equals(msg_gb)){
			sendSMS("",CommonUtil.isNull(pObj.get("user_id")),CommonUtil.isNull(pObj.get("user_hp")),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(pObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendApprovalFinalMsg(CommonUtil.isNull(pObj.get("user_id")),msg);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}

private void jobCtmAlert(JsonObject rObj, JSONObject pObj) throws Exception{
	
	//CommonUtil.logger("[api_site][jobCtmAlert pObj]"+pObj);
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
		
		//CommonUtil.logger("[api_site][jobCtmAlert msg]"+msg);
		
		if("SMS".equals(msg_gb)){
			sendSMS(CommonUtil.isNull(pObj.get("job_id")),CommonUtil.isNull(pObj.get("user_id")),CommonUtil.isNull(pObj.get("user_hp")),msg);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(pObj.get("user_email")),msg);
		}else if("MSG".equals(msg_gb)){
			sendMsg(CommonUtil.isNull(pObj.get("user_id")),msg);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}

//msg
private void smsCall(JsonObject rObj, JSONObject pObj) throws Exception{
	CommonUtil.logger("[api_site][smsCall] pObj]"+pObj, null);
	try{
		String msg_gb = CommonUtil.isNull(pObj.get("msg_gb"));
		String msg = CommonUtil.isNull(pObj.get("msg"));
		
		CommonUtil.logger("[api_site][smsCall msg]"+msg,null);
		
		if("SMS".equals(msg_gb)){
			sendSMS("",CommonUtil.isNull(pObj.get("user_id")),CommonUtil.isNull(pObj.get("user_hp")).replaceAll("-", ""),msg);
			CommonUtil.logger("sendSMS Call Logging",null);
		}else if("EMAIL".equals(msg_gb)){
			sendEmail(CommonUtil.isNull(pObj.get("user_email")),msg);
			CommonUtil.logger("sendEmail Call Logging",null);
		}else if("MSG".equals(msg_gb)){
			sendMsg(CommonUtil.isNull(pObj.get("user_id")),msg);
			CommonUtil.logger("sendMsg Call Logging",null);
		}else{
			throw new Exception("msg_gb["+msg_gb+"] is null.");
		}
		
	}catch(Exception e){
		throw e;
	}
}
%>

