<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@page import="com.ghayoun.works.service.*"%>

<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	response.setHeader("Cache-Control","no-store"); //HTTP 1.1
	response.setHeader("Pragma","no-cache"); //HTTP 1.0
	response.setDateHeader ("Expires", 0);
	
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String aGb[] = null;
	
	String userToken = CommonUtil.isNull(paramMap.get("userToken"));
	
	String job_id = CommonUtil.isNull(paramMap.get("job_id"));
	String order_ymd = CommonUtil.isNull(paramMap.get("order_ymd"));
	String hold_yn = CommonUtil.isNull(paramMap.get("hold_yn"));
	
	paramMap.put("flag", "job_order");
	paramMap.put("job_id", job_id);
	paramMap.put("order_ymd", order_ymd);
	paramMap.put("hold_yn", hold_yn);
	
	paramMap.put("ss_user_cd", "00");
	paramMap.put("ss_user_ip", "192.168.10.222");
%>
<%

try{
	
	JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
	Map rMap = new HashMap();
	rMap = jobService.dPrcDefJobOrder(paramMap);
	
	out.println(rMap);
}catch(Exception e){
	out.println(e);
}
%>
