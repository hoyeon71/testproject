<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
  response.setHeader("Cache-Control","no-store"); //HTTP 1.1
  response.setHeader("Pragma","no-cache"); //HTTP 1.0
  response.setDateHeader ("Expires", 0);
%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);

	String msg_code = CommonUtil.isNull(paramMap.get("msg_code"));
%>

<!DOCTYPE html>
<html>
<head><title><%=CommonUtil.getMessage("HOME.TITLE") %></title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta http-equiv="X-UA-Compatible" content="IE=Edge">

<link href="<%=request.getContextPath() %>/css/common.css" rel="stylesheet" type="text/css" />
<link href="<%=request.getContextPath() %>/css/custom-theme/jquery-ui.custom.css" rel="stylesheet" type="text/css" />
<link href="<%=request.getContextPath() %>/css/custom-theme/jquery-ui.works.css" rel="stylesheet" type="text/css" />

<style type="text/css">
html,body {
	overflow-x:hidden;
	overflow-y:hidden;
}

.login {
	background-color: #FFF;
	
	
}
.loginbox {
	background-image: url(<%=request.getContextPath() %>/imgs/login_back.png);
	background-repeat: no-repeat;
	background-position: center;
}


</style>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/common.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/cookie.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/popup.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/xhrHandler.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.min.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery-ui.custom.min.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.corner.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/works_common.js" ></script>
<script type="text/javascript" >
<!--
	function goHome(){
		postHref('<%=request.getContextPath() %>/index.jsp','_top');
	}
//-->
</script>
</head>

<body topmargin="0" leftmargin="0"  >

<div id='ly_wrap' style='width:100%;height:100%;'>
	
	<input type="hidden" name="keep_login" id="keep_login" value='N' />
	
	<table width="100%" border="0" cellpadding="0" cellspacing="0">
		<tr>
			<td height="25" colspan="5">&nbsp;</td>
		</tr>
		<tr>
			<td width="35" height="40">&nbsp;</td>
			<td width="264" height="40"></td>
			<td height="40">&nbsp;</td>
			<td width="300" height="40" align="right" class="ezr_title" style='vertical-align:top;'></td>
			<td width="35" height="40">&nbsp;</td>
		</tr>
	</table>
	
	<div id='wrap_login'>
		<table width="646px" border="0" cellpadding="0" cellspacing="0" class="loginbox">
			<tr>
				<td width="580" height="450" align="center" style='vertical-align:middle;'>
					<table width="560" height="380" border="0" cellspacing="0" cellpadding="0">
						<tr>
							<td height="76" align="left" style='vertical-align:middle;padding-top:10px;padding-left:34px;'>
								<img src="/imgs/bnk_login_logo.png">
							</td>
						</tr>
						<tr>
							<td style='padding-top:50px;vertical-align:top;'>
								<table width="560" border="0" cellspacing="0" cellpadding="0">
								<tr>
									<td width="30px;" rowspan="4"></td>
									<td height="40px;" colspan="2" class="error_title"> 
										System Message
									</td>
									<td width="40px;" rowspan="4"></td>
								</tr>
								<tr>
									<td height="20px;" colspan="2"></td>
								</tr>
									<tr>
										<td style='font-size:25px; font-weight:bold;' >
											<%=CommonUtil.getMessage(msg_code) %>
										</td>
									</tr>
									<tr>
										<td style='padding-top:100px;font-size:18px;text-align:right;' >
											[ <a href='javascript:goHome();' >Home</a> ]
										</td>
									</tr>
								</table>
							</td>
						</tr>
					</table>
				</td>
			</tr>
		</table>
		<div id="footer_index">
	
			<p class="copyright">
				CopyRight 2021 GhaYoun Information & Communication INC All Right Reserved.
			</p>

		</div>
	</div>

</div>


<script type="text/javascript" >
<!--
	$(window).resize(function(){
		setTimeout(function(){
			$('#wrap_login').css({'position':'absolute'}).position({
				my: "center center"
				,at: "center center"
				,of:$(window)
			});
		}, 10); 
		
	}).trigger('resize');
	
	$(document).ready(function(){
		
	});
	
//-->
</script>

	
</body>
</html>


