<%@page import="com.aircuve.web.Auth"%>
<%@page import="org.apache.log4j.Logger"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
	Auth auth = new Auth();

	String username 	= request.getParameter("username");
	String otp 			= request.getParameter("otp");
	
	String result 		= auth.otpAuth("172.16.100.236", "s1213188", "736766");
	
	//out.println("result: " + result);
	
	com.google.gson.JsonObject jObj = new com.google.gson.JsonParser().parse(result).getAsJsonObject();
	
	out.println("success : " + jObj.get("success"));
	out.println("err_msg : " + jObj.get("err_msg"));
	out.println("err_code : " + jObj.get("err_code"));
%>


