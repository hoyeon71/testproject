<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
  response.setHeader("Cache-Control","no-store"); //HTTP 1.1
  response.setHeader("Pragma","no-cache"); //HTTP 1.0
  response.setDateHeader ("Expires", 0);
  
  response.setHeader("X-Frame-Options", "SAMEORIGIN");
  response.setHeader("X-XSS-Protection", "1; mode=block");
%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
%>

<!DOCTYPE html>
<html>
<head><title><%=CommonUtil.getMessage("HOME.TITLE") %></title>
<meta http-equiv="Content-Type" 	content="text/html; charset=utf-8" />
<meta http-equiv="X-UA-Compatible" 	content="IE=Edge" />

<link href="<%=request.getContextPath() %>/css/common.css" rel="stylesheet" type="text/css" />
<link href="<%=request.getContextPath() %>/css/custom-theme/jquery-ui.custom.css" rel="stylesheet" type="text/css" />
<link href="<%=request.getContextPath() %>/css/custom-theme/jquery-ui.works.css" rel="stylesheet" type="text/css" />

<style type="text/css">
html,body {
	overflow-x:hidden;
	overflow-y:hidden;
}
#ly_wrap{
	background-color:#e7edf0;
}
.login {
	background-color: #FFF;
}
.loginbox {
	background-image: url(<%=request.getContextPath() %>/imgs/login_back.png);
	background-repeat: no-repeat;
	background-position: center;
}
.textbox {
	font-family: "맑은 고딕";
	font-size: 14px;
	color: #999;
	background-position: left center;
}
.checkbox {
	font-family: "맑은 고딕";
	font-size: 14px;
	color: #999;
	background-position: left center;
}
.placeholder { color: gray; }
</style>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/common.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/cookie.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/popup.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/xhrHandler.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.min.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery-ui.custom.min.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.corner.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery-sha256.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.backstretch.min.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.placeholder.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.blockUI.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/works_common.js" ></script>
<script type="text/javascript" >
	function login(){
		var f_1 = document.f_1;
		
		if( isNullInput(f_1.user_id,"[아이디]를 입력하세요.") ) return;
		if( isNullInput(f_1.user_pw,"[비밀번호]를 입력하세요.") ) return;
		
		$('#user_pw').val(toSha256($('#user_pw').val(),$('#user_id').val()));
		
		try{top.viewProgBar(true);}catch(e){}
		f_1.target = "prcFrame";
		f_1.action = "<%=sContextPath %>/common.do?c=login";
		f_1.submit();
	}
</script>
</head>

<%@include file="/jsp/works/common/inc/progBar.jsp"  %>

<body topmargin="0" leftmargin="0" onLoad="document.f_1.user_id.focus();" >
<div id='ly_wrap' style='width:100%;height:100%;'>
	
<form id="f_1" name="f_1" method="post" onsubmit="return false;">
	
	<input type="hidden" name="keep_login" 	id="keep_login" 	value='N' />
	<input type="hidden" name="otp_login" 	id="otp_login" 		value='N' />
	
	<table width="100%" border="0" cellpadding="0" cellspacing="0">
		<tr>
			<td height="25" colspan="5">&nbsp;</td>
		</tr>
		<tr>
			<td width="35" height="40">&nbsp;</td>
			<td width="264" height="40">
				<%if("Y".equals(CommonUtil.getMessage("SITE.LOGO.YN"))){ %>
				<!-- img src="<%=request.getContextPath() %>/imgs/logo.png" width="264" height="40" /-->
				<%} %>
			</td>
			<td height="40">&nbsp;</td>
			<td width="300" height="40" align="right" class="ezr_title" style='vertical-align:top;'></td>
			<td width="35" height="40">&nbsp;</td>
		</tr>
	</table>
	
	<div id='wrap_login'>
		<%if("Y".equals(CommonUtil.getMessage("SITE.LOGO.YN"))){ %>
		<div style='padding-left:150px;'><img src="<%=request.getContextPath() %>/imgs/common/logo.png"  /></div>
		<%} %>
		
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
							<td>
								<table width="560" border="0" cellspacing="0" cellpadding="0">
									<tr>
										<td width="30" rowspan="1"></td>
										<td height="45" colspan="4" class="login_page_title"><%=CommonUtil.getMessage("SYSTEM.GB.NM") %></td>
									</tr>
									<tr>
										<td height="20" colspan="4"></td>
									</tr>
									<tr>
										<td width="30" rowspan="3">&nbsp;</td>
										<td height="45" colspan="3" align="left" class="textbox" style='vertical-align:middle;'>
											<input type="text" name="user_id" id="user_id" value="" tabindex='1' onkeydown="keyId(event);" placeholder='아이디' onkeypress="if(event.keyCode==13) login();" class='ime_disabled' style='font-size:14px;width:330px;height:40px;padding-left:10px'  />
										</td>
										<td width="150" rowspan="3" style='vertical-align:top;'>
											<img src="/imgs/btn_login_p.png" width="140px" height="90px" border="0" 
												onmouseover="changeImg(this,'/imgs/btn_login_p.png');"
												onmouseout="changeImg(this,'/imgs/btn_login_p.png');" 
												onclick="login();" style='cursor:pointer; float:right;' />
										</td>
										<td width="45" rowspan="3">&nbsp;</td>
									</tr>
									<tr>
										<td height="45" colspan="3" align="left" class="textbox" style='vertical-align:middle;'>
											<input type="password" name='user_pw' id="user_pw" value="" tabindex='2' onkeydown="keyPass(event);" placeholder='비밀번호' onkeypress="if(event.keyCode==13) login();"  style='font-size:14px;width:330px;height:40px; padding-left:10px;' />
										</td>
									</tr>
									<tr>
										<td width="23">
											<img id='chk_keep_login' src="<%=request.getContextPath() %>/imgs/checkbox.png" width="20" height="20" border="0" />
										</td>
										<td width="260" height="36" alignz="left" style='vertical-align:top;padding-top:14px;'>
											<span class="checkbox">&nbsp;로그인 상태 유지</span>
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
		<!-- div style='text-align:right;margin:-20px 15px 0px 0px;'>Copyright (C) Ghayoun I&C. EzRA Reboot Automation Solution All Rights Reserved.</div-->
	</div>
</form>
</div>


<iframe name="prcFrame" src="" style='width:0px;height:0px;border:none;' ></iframe>

<script type="text/javascript" >
	$.backstretch("<%=request.getContextPath() %>/imgs/back/back_index.jpg");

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
		$( document ).disableSelection();
		
		$(':input').live('focus',function(){
			$(this).attr('autocomplete', 'off');
		});
		
		$('input, textarea').placeholder();
	
		$('#chk_keep_login').unbind('click').click(function(){
			if($('#keep_login').val()=='N'){
				$('#keep_login').val('Y');
				changeImg(this,'<%=request.getContextPath() %>/imgs/checkbox_p.png');
			}else{
				$('#keep_login').val('N');
				changeImg(this,'<%=request.getContextPath() %>/imgs/checkbox.png');
			}
		});
		
		initIme();
	});
	
</script>

<div id="dl_pPW" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_pPW' name='if_pPW' src='' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>

<script type="text/javascript" >
	function popUdtPw(){
		var url = '<%=request.getContextPath() %>/works.do?pop_if=Ppw&c=popUdtPw';
		
		//if(dlMap.containsKey('dl_pPW')) dlClose('dl_pPW');
		$('#if_pPW').width(400).height(200);
		dlPopIframe01('dl_pPW','비밀번호',$('#if_pPW').width(),$('#if_pPW').height(),false,false,false);
		
		setTimeout(function(){
			//dlFrontView('dl_pPW');
			$('#if_pPW').attr('src',url);
		}, 300);
	}
	
	//키보드 이벤트로 전체선택(ctrl+a) 되도록(id)
	function keyId(event){
		var keystroke = String.fromCharCode(event.keyCode).toLowerCase();
		
		if(event.ctrlKey && keystroke == 'a'){
			document.getElementById('user_id').select();
		}
	}
	
	//키보드 이벤트로 전체선택(ctrl+a) 되도록(password)
	function keyPass(event){
		var keystroke = String.fromCharCode(event.keyCode).toLowerCase();
		
		if(event.ctrlKey && keystroke == 'a' ){
			document.getElementById('user_pw').select();
		}
	}
</script>
	
</body>
</html>


