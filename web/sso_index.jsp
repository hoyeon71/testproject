<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	String strAppUrl = CommonUtil.isNull(request.getParameter("APPURL"), "");

	if( strAppUrl.equals("1") ) {
		response.sendRedirect(sContextPath  + "/index.jsp");
	}
%>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>	
<head>
<TITLE>부산은행 통합인증 로그인</TITLE>
<META http-equiv="Content-Type" content="text/html; charset=UTF-8">

<SCRIPT type="text/javascript" language="javascript">

/*============================== 업무시스템 정보입력 Start ==============================*/

// 1.업무시스템의 호스트명을 할당. ND의 외부계정								<=== [시스템 담당자 확인/수정]
var SERVICE_NAME = "EZRA";

// 2.업무시스템의 포트 제외한 URL(IP 불가) 할당									<=== [시스템 담당자 확인/수정]
//var SERVER_URL = "http://pbjobs.adpusan.co.kr";
//var SERVER_URL = "http://10.130.1.58";
// var SERVER_URL = "http://130.10.101.80";
var SERVER_URL = "http://dezra.adpusan.co.kr";

// 3.업무시스템의 접속 포트 할당												<=== [시스템 담당자 확인/수정]
// var SERVER_PORT = "9000";
var SERVER_PORT = "80";

// 4.ASCP페이지의 경로, 해당 변수들을 고려해 뒷부분 작성						<=== [시스템 담당자 확인/수정]
//var ASCP_URL = SERVER_URL + ":" + SERVER_PORT + "/index.jsp";
var ASCP_URL = SERVER_URL + ":" + SERVER_PORT;

/*============================== 업무시스템 정보입력 End ==============================*/

/*-------------------------------------------------------------------------------------------------------------------------*/
/*----------------------------------------				SSO서버 설정			   ----------------------------------------*/
/*-------------------------------------------------------------------------------------------------------------------------*/

// 5.SSO NLS 서버 도메인 네임
//-- 각 업무시스템의 서버환경에 맞게 주석을 제거하여 사용
var NLS_NAME = "devsso.adpusan.co.kr";		// 개발 NLS 서버
//var NLS_NAME = "uatsso.adpusan.co.kr";		// 검증 NLS 서버
//var NLS_NAME = "eam.adpusan.co.kr";			// 운영 NLS 서버

// 6.SSO NLS 서버 URL
var NLS_URL = "http://" + NLS_NAME;

// 7.SSO NLS 서버 포트(개발/검증/운영 SSO 서버 모두 동일)
var NLS_PORT = "7002";

// 8.NLS Login/Logout/Error URL
var NLS_LOGIN_URL  = NLS_URL + ":" + NLS_PORT + "/nls3/clientLogin.jsp";
var NLS_LOGOUT_URL = NLS_URL + ":" + NLS_PORT + "/nls3/logout.jsp";
var NLS_ERROR_URL  = NLS_URL + ":" + NLS_PORT + "/nls3/error.jsp";

// 9.NLS의 RPC2
//-- 각 업무시스템의 서버환경에 맞게 주석을 제거하여 사용
var ND_NAME = "devsso.adpusan.co.kr";					// 개발 ND 서버
//var ND_NAME = "uatsso.adpusan.co.kr";					// 검증 ND 서버
//var ND_NAME = "nd.adpusan.co.kr";					// 운영 ND 서버

// 10. Nexess Daemon URL
var ND_URL = "http://" + ND_NAME;

// 11.ND 포트번호(개발/검증/운영 SSO 서버 모두 동일)
var ND_PORT = "5480";

var	TOA = "1";
var SSO_DOMAIN = ".adpusan.co.kr";
var SSO_ID_NAME = "InitechEamUID";

/*-------------------------------------------------------------------------------------------------------------------------*/
/*----------------------------------------				SSO서버 설정			   ----------------------------------------*/
/*-------------------------------------------------------------------------------------------------------------------------*/

/**
 *	SSO 로그인 처리
 */
function ssoProcess(){
	var NCApiObj = null;
	var ssoId	 = null;

	// 01. ND / NLS 정상작동여부 확인			
	if(!NEXESS_API.isNDOK() || !NEXESS_API.isNLSOK()) {
		// 에러시 업무 로그인 페이지로 이동
		goAppLoginPage();
		return;
	}

	// 02. 통합인증 로그인 여부 확인
	if(NEXESS_API.isLogin() == 0) {
		goLoginPage();
		return;
	}

	// 03. 통합인증 로그인(행번) 아이디 획득
	ssoId = NEXESS_API.GetLoginID();

	if(ssoId != null || ssoId != ""){
		var f = document.frm;

		// 05. 업무시스템에서 사용할 session(parameter)에 획득한 로그인 ID세팅			<=== [시스템 담당자 확인/수정]
		f.user_id.value = ssoId;
		f.user_hp.value = NEXESS_API.GetExtentionalField(ssoId, "MOBILE");
		f.user_nm.value = NEXESS_API.GetExtentionalField(ssoId, "KNAME");

		// 06. 이동할 업무시스템 URL 입력							<=== [시스템 담당자 확인/수정]
		f.action = "<%=sContextPath %>/common.do?c=login";
		f.submit();
	} else {
		goErrorPage(1002);
	}
}

/**
 *	통합인증 로그인 페이지로 이동
 */
function goLoginPage(){
	location.href = NLS_LOGIN_URL + "?UURL=" + ASCP_URL + "&RTOA=" + TOA;
}

/**
 *	NC(Nexess Client) 설치 페이지로 이동
 */
function goNCInstallPage(){
	location.href = NLS_LOGIN_URL + "?UURL=" + ASCP_URL + "&RTOA=" + TOA;
}

/**
 *	통합인증 에러페이지로 이동
 */
function goErrorPage(error_code){
	location.href = NLS_ERROR_URL & "?errorCode=" & error_code
}

/**
 *	업무 로그인 페이지로 이동																<=== [시스템 담당자 확인/수정]
 */
function goAppLoginPage(){

	var f = document.forms(0);

	f.hhtxt행번.value = "";
	f.action	  = "<%=sContextPath %>/index.jsp";
	f.submit();
}
	
</script>
</head>

<body onload="javascript:ssoProcess()">

	<!--[시스템 담당자 확인/수정]-->
	<OBJECT ID="NEXESS_API" CLASSID="CLSID:9F8BFC33-D777-4015-9C30-858670F4A9B0" codebase="http://devsso.adpusan.co.kr:7002/nls3/nclient/NexessClient.exe" VIEWASTEXT></OBJECT>
	
	<form name="frm" method="post" action="">
	<input type="hidden" name="user_id">
	<input type="hidden" name="user_hp">
	<input type="hidden" name="user_nm">
	<input type="hidden" name="vParam" id="vParam">
	<input type="hidden" name="chk_sso" id="chk_sso" value="Y">
	
	<table style="width:100%;height:100%;">
	<tr>
		<td align="center" valign="middle">
			<img src="/imgs/common/prog_bar.gif" alt="loding">
		</td>
	</tr>
	</table>

	</form>
	
</body>
</html>
