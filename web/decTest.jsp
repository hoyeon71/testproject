<%@page import="com.ghayoun.mina.AgentHandler"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	response.setHeader("Cache-Control","no-store"); //HTTP 1.1
	response.setHeader("Pragma","no-cache"); //HTTP 1.0
	response.setDateHeader ("Expires", 0); 
	
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	out.println("ENC TEST : " +CommonUtil.toCrypEnc("1234"));
	out.println("<br/>");
	out.println("DEC TEST : " +CommonUtil.toCrypDec("ZPQvQlNdyvj39xQBXctBig=="));

%>

