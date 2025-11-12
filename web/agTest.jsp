<%@page import="com.ghayoun.mina.AgentHandler"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	response.setHeader("Cache-Control","no-store"); //HTTP 1.1
	response.setHeader("Pragma","no-cache"); //HTTP 1.0
	response.setDateHeader ("Expires", 0);
	
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String aGb[] = null;
	
	String ip = CommonUtil.isNull(paramMap.get("ip"));
	String req_gb = CommonUtil.isNull(paramMap.get("req_gb"));
%>

<%

try{
	JsonObject jObj = new JsonObject();
	jObj.addProperty("order_ymd","20150908");
	jObj.addProperty("job_id","iplTest");
	jObj.addProperty("run_cnt","1");
	
	//String cmd = "dir&quot;";
	
	String cmd = "dir";
	
	jObj.addProperty("req_gb",req_gb);
	jObj.addProperty("cmd_owner","administrator");
	jObj.addProperty("cmd",CommonUtil.toHtmlDec(cmd));
	jObj.addProperty("cmd_param","/?");
	
	jObj.addProperty("read_gb","T");
	jObj.addProperty("max_cnt","200");
	
	//System.out.println(CommonUtil.toHtmlDec(cmd));
	//System.out.println(jObj.toString());
	
	//JsonObject jObj_d = JsonObject.fromObject("{}");
	//System.out.println(jObj_d.get("order_ymd"));
	
	//JsonObject jObj_d = JsonObject.fromObject(jObj.toString());
	//System.out.println(jObj_d.get("cmd"));
	
	
	com.ghayoun.mina.AgentHandler ah = new com.ghayoun.mina.AgentHandler(ip,17081,req_gb); 
	System.out.println("iplTest:"+ah.sendMsg(jObj.toString()));

}catch(Exception e){
	out.println(e.getMessage());
}
%>
