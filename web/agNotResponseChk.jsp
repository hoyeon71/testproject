<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="com.ghayoun.my.*"%>

<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	response.setHeader("Cache-Control","no-store"); //HTTP 1.1
	response.setHeader("Pragma","no-cache"); //HTTP 1.0
	response.setDateHeader ("Expires", 0);
	
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
%>

<%

try{
	List<CommonBean> beanList = CommonUtil.getCustomCodeList("CMD_NODE");
	int iChk = 0;
	for(int i=0;i<beanList.size();i++){
		boolean bChk = MyInfo.getInstance().isAgLive(beanList.get(i).getC_cd());
		if(!bChk){
			out.println("["+CommonUtil.getDateFormat(1,CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS"))+"]["+beanList.get(i).getC_cd()+"] Not Responding");
			iChk++;
		}
	}
	if(beanList.size()>0 && iChk==0) out.println("Agents are online.");
}catch(Exception e){
	out.println("Exception Check Program.");
}

%>
