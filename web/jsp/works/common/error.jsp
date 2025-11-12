<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
  response.setHeader("Cache-Control","no-store"); //HTTP 1.1
  response.setHeader("Pragma","no-cache"); //HTTP 1.0
  response.setDateHeader ("Expires", 0);
  
  response.setStatus(200);
%>

<%
	
	String msg_code = CommonUtil.isNull(request.getParameter("msg_code"));

%>
<!DOCTYPE html>
<html >
<head><title>::ERROR::</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<script type="text/javascript" src="<%=request.getContextPath() %>/js/common.js" ></script>

<script type="text/javascript">
<!--
	
//-->
</script>
</head>

<body topmargin="0" leftmargin="0"   >
<%
	out.println("<script type='text/javascript'>");
	out.println("try{top.viewProgBar(false);}catch(e){}");
	out.println("try{parent.viewProgBar(false);}catch(e){}");
	out.println("try{viewProgBar(false);}catch(e){}");
	if( "ERROR.05".equals(msg_code) || "ERROR.10".equals(msg_code) 
			|| "ERROR.500".equals(msg_code) || "ERROR.403".equals(msg_code) || "ERROR.404".equals(msg_code) 
			){
		out.println("postHref('"+request.getContextPath()+"/common.do?c=c00&a=works.common.errorPage&msg_code="+msg_code+"','_top');");
	}else{
		out.println("alert('"+CommonUtil.getMessage(msg_code)+"');");
	}
	out.println("</script>");
%>
	
</body>
</html>

