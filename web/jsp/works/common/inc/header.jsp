<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page import="java.sql.*,java.util.*,java.io.*,java.text.*,java.net.*,java.security.*,java.security.spec.*" %>
<%@ page import="javax.servlet.http.HttpServletRequest" %>
<%@ page import="javax.servlet.http.HttpServletResponse" %>
<%@ page import="com.google.gson.*" %>
<%@ page import="com.ghayoun.common.util.*" %>
<%@ page import="com.ghayoun.works.domain.*" %>
<%@ page import="com.ghayoun.ctm.*" %> 
<%@ page import="com.ghayoun.ctm.bean.*" %>

<%
	String sContextPath = request.getContextPath(); 
	
	String SS_USER_CD 		= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_CD"));
	String SS_USER_ID 		= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_ID"));
	String SS_USER_NM 		= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_NM"));
	String SS_USER_GB 		= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_GB"));
	String SS_USER_EMAIL 	= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_EMAIL"));
	String SS_USER_HP 		= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_HP"));
	String SS_USER_PHONE 	= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_PHONE"));
	String SS_DEPT_CD 		= CommonUtil.isNull(request.getSession().getAttribute("SS_DEPT_CD"));
	String SS_DEPT_NM 		= CommonUtil.isNull(request.getSession().getAttribute("SS_DEPT_NM"));
	String SS_DUTY_NM 		= CommonUtil.isNull(request.getSession().getAttribute("SS_DUTY_NM"));
	String SS_NO_AUTH 		= CommonUtil.isNull(request.getSession().getAttribute("SS_NO_AUTH"));
	String SS_GROUP_CD 		= CommonUtil.isNull(request.getSession().getAttribute("SS_GROUP_CD"));
	String SS_GROUP_NM 		= CommonUtil.isNull(request.getSession().getAttribute("SS_GROUP_NM"));
	
	String SS_USER_IP 		= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_IP"));
	
	String SS_KEEP_LOGIN 	= CommonUtil.isNull(request.getSession().getAttribute("SS_KEEP_LOGIN"));
	
	String SS_PUBKEY_MOD 	= CommonUtil.isNull(request.getSession().getAttribute("SS_PUBKEY_MOD"));
	String SS_PUBKEY_EXP 	= CommonUtil.isNull(request.getSession().getAttribute("SS_PUBKEY_EXP"));
	
%>
