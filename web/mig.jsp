<%@page import="com.ghayoun.mina.AgentHandler"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	response.setHeader("Cache-Control","no-store"); //HTTP 1.1
	response.setHeader("Pragma","no-cache"); //HTTP 1.0
	response.setDateHeader ("Expires", 0); 
	
	if(1==1) return;
%>
<%
System.out.println("시작");
out.println("시작");

Connection conn_s = null;
Connection conn_t = null;
try{
	
}catch(Exception e){
	try{if(conn_t!=null) conn_t.rollback();}catch(Exception ee){}
	
	out.println(e.getMessage());
}finally{
	try{if(conn_s!=null) conn_s.close();conn_s=null;}catch(Exception e){}
	try{if(conn_t!=null) conn_t.close();conn_t=null;}catch(Exception e){}
}
System.out.println("종료");
out.println("종료");

%>
