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
	String str = "{\"U\":\"%\",\"G\":\"R\",\"V\":\"4\",\"W\":\"80\",\"C\":\"90\"}";
	str = str.replaceAll("\"", "");
	
	com.google.gson.JsonObject jObj = new com.google.gson.JsonParser().parse(str).getAsJsonObject();
	
	double val = Double.parseDouble(CommonUtil.isNull(jObj.get("V")));
	double warn = Double.parseDouble(CommonUtil.isNull(jObj.get("W")));
	double cri = Double.parseDouble(CommonUtil.isNull(jObj.get("C")));
	
	out.println("val : " + val);
	out.println("warn : " + warn);
	out.println("cri : " + cri);
%>

