<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
  response.setHeader("Cache-Control","no-store"); //HTTP 1.1
  response.setHeader("Pragma","no-cache"); //HTTP 1.0
  response.setDateHeader ("Expires", 0);
%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String c = CommonUtil.isNull(paramMap.get("c"));
	
%>

<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />

<script type="text/javascript" src="<%=sContextPath %>/js/common.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.min.js" ></script>

<script type="text/javascript" >
<!--

//-->
</script>
</head>

<body>

<%	
	Map rMap 		= (Map)request.getAttribute("rMap");
	String r_code = CommonUtil.isNull(rMap.get("r_code"));
	String r_msgcode = CommonUtil.isNull(rMap.get("r_msgcode"));
	String r_msg = CommonUtil.isNull(rMap.get("r_msg"));
	String r_out = CommonUtil.isNull(rMap.get("r_out"));
	
	r_msg = r_msg.replaceAll("\"","").replaceAll("'","").replaceAll("\r\n","\n").replaceAll("\n","\\\\n");
	String tmpMsg = "";
	if( !"".equals(r_msgcode) ) tmpMsg = CommonUtil.getMessage(CommonUtil.isNull(rMap.get("r_msgcode")));
	tmpMsg = tmpMsg.replaceAll("\""," ").replaceAll("'"," ");
	if( !"".equals(tmpMsg) ){
		if( !"".equals(r_msg) ){
			r_msg = tmpMsg+"\\n"+r_msg;
		}else{
			r_msg = tmpMsg;
		}
	}
	
	if( c.equals("c18ps_excel_import") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			out.println("</script>");
			
			List<Map<String,String>> mExList = (List<Map<String,String>>)rMap.get("mExList");
			
			out.println("<textarea id='jTmp' style='display:none;'>"+CommonUtil.toJsonList(mExList)+"</textarea>");
			
			out.println("<script type='text/javascript'>");
			out.println("parent.dlClose('dl_import');");
			out.println("parent.getExcelProcessList($('#jTmp').val());$('#jTmp').remove();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c18ps_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.getProcessList();");
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}
	
%>
</body>
</html>



