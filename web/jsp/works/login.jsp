<%@page import="com.aircuve.web.Auth"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
  response.setHeader("Cache-Control","no-store"); //HTTP 1.1
  response.setHeader("Pragma","no-cache"); //HTTP 1.0
  response.setDateHeader ("Expires", 0);
%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String user_pw 		= CommonUtil.isNull(paramMap.get("user_pw"));
	String chk_sso 		= CommonUtil.isNull(paramMap.get("chk_sso"));
// 	String otp_login 	= CommonUtil.isNull(paramMap.get("otp_login"));
	
	String success 		= "";
	String err_msg 		= "";
	String err_code		= "";
	
// 	if ( !otp_login.equals("N") ) {
	
// 		// OTP 인증
// 		Auth auth = new Auth();
		
// 		String username 	= CommonUtil.isNull(paramMap.get("user_id"));
// 		String otp 			= CommonUtil.isNull(paramMap.get("user_pw"));
// 		String result 		= auth.otpAuth(CommonUtil.getMessage("OTP.IP"), username, otp);
	
// 		com.google.gson.JsonObject jObj = new com.google.gson.JsonParser().parse(result).getAsJsonObject();
		
// 		success 	= CommonUtil.isNull(jObj.get("success")).replaceAll("\"", "");
// 		err_msg 	= CommonUtil.isNull(jObj.get("err_msg")).replaceAll("\"", "");
// 		err_code 	= CommonUtil.isNull(jObj.get("err_code"));
		
// 	} else 
	if(chk_sso.equals("Y")) {
		success = "true";
	} else {
		success = "login";
	}
	
%>

<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />

<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.min.js" ></script>
<script type="text/javascript" src="<%=sContextPath %>/js/common.js" ></script>
<script type="text/javascript" src="<%=sContextPath %>/js/cookie.js" ></script>

<script type="text/javascript" >
<!--

//-->
</script>
</head>

<body>
<%	
	UserBean bean		= (UserBean)request.getAttribute("userBean");
	
	if( bean != null ){
		//if( CommonUtil.getSha256(user_pw).equals(bean.getUser_pw()) ){
		boolean bIpChk = false;
		String ip = CommonUtil.getRemoteIp(request);
		/*
		if("99".equals(CommonUtil.isNull(bean.getUser_gb()))){
			String[] aIp = CommonUtil.isNull(bean.getUser_hp()).split(",");
			for(int i=0;i<aIp.length;i++){
				if(ip.equals(aIp[i])){
					bIpChk = true;
					break;
				}
			}
		}else{
			bIpChk = true;
		}
		
		if("00".equals(bean.getUser_cd())) bIpChk = true;
		*/
		
		// 관리자 IP 체크 제외.
		bIpChk 	= true;
		
		if( !CommonUtil.isNull(bean.getAllow_user_ip()).equals("") && !ip.equals(CommonUtil.isNull(bean.getAllow_user_ip())) ){
			bIpChk = false;
		}
		
		// 통합 인증 체크 제외.
// 		chk_sso = "Y";
		
		if(!bIpChk){
			out.println("<script type='text/javascript'>");
			out.println("try{top.viewProgBar(false);}catch(e){}");
			out.println("alert('등록된 IP가 아닙니다.["+ip+"]');");
			out.println("top.document.getElementById('user_pw').value='';");
			out.println("</script>");
		
		// 패스워드 체크가 아닌, OTP 인증 체크로 변경 (2020.05.12. 강명준) 
		//} else if(user_pw.equals(bean.getUser_pw()) || chk_sso.equals("Y")){
		} else if ( success.equals("true") ) {
			
			CommonUtil.setSession(request, bean);
			request.getSession().setAttribute("SS_USER_GB","");
			
			out.println("<script type='text/javascript'>");
			out.println("try{top.viewProgBar(false);}catch(e){}");
			//out.println("rmCookie('userPwcnt"+bean.getUser_id()+"');");
			if("Y".equals(CommonUtil.isNull(bean.getProxy_approval_yn()))){
				int today 				= Integer.parseInt(CommonUtil.getCurDate("YMD"));
				int proxy_approval_to 	= Integer.parseInt(CommonUtil.isNull(bean.getProxy_approval_to())); 
				if(today <= proxy_approval_to ){
					out.println("alert('대리결재가 설정되어 있는 상태입니다.');");
				}
			}
			out.println("var theme='T';try{var sTmp=localStorage.getItem('ezjTheme');if(sTmp!=null && sTmp=='T') theme='T'; }catch(e){}");
			out.println("postHref('"+sContextPath+"/works.do?c=c0000&theme='+theme,'_top');");
			out.println("</script>");
			
			request.getSession().setAttribute("SS_USER_GB",bean.getUser_gb());
			CommonUtil.prcLogin(bean.getUser_cd());
			
		// 자체 로그인
		} else if ( success.equals("login") ) {
			
			String pw_date 			= CommonUtil.isNull(bean.getPw_date(),bean.getIns_date());
			int maxDay 				= Integer.parseInt(CommonUtil.isNull(CommonUtil.getCustomCodeSV("PW_EP_DATE"),"180"));
			int pw_ep_date 			= Integer.parseInt(CommonUtil.getDateAddYMD(pw_date,0,0,maxDay));
			int today 				= Integer.parseInt(CommonUtil.getCurDate("YMD"));

			if ( !user_pw.equals(bean.getUser_pw()) ) {
				
				int pw_cnt = Integer.parseInt(bean.getPw_cnt());
				out.println("<script type='text/javascript'>");
				out.println("try{top.viewProgBar(false);}catch(e){}");

				out.println("alert('"+CommonUtil.getMessage("ERROR.03")+"["+(pw_cnt+1)+"]');");
// 				if(pw_cnt<5){
// 					out.println("alert('"+CommonUtil.getMessage("ERROR.03")+"["+(pw_cnt+1)+"]');");
// 					if(!"00".equals(bean.getUser_cd())) CommonUtil.prcLoginPwCnt(bean.getUser_cd());
// 				}else{
// 					out.println("alert('비밀번호 5회이상 틀렸습니다. (해당 계정은 [잠금상태]입니다. 관리자에게 문의하세요.) ');");
// 				}
				
				out.println("top.document.getElementById('user_pw').value='';");
				out.println("</script>");				
			
			} else if ( CommonUtil.toSha256(CommonUtil.isNull(bean.getUser_id()),CommonUtil.isNull(bean.getUser_id())).equals(user_pw) ) {
				
				CommonUtil.setSession(request, bean);
				out.println("<script type='text/javascript'>");
				out.println("try{top.viewProgBar(false);}catch(e){}");
				out.println("alert('초기비밀번호이거나 아이디와 동일한 비밀번호입니다.');");
				out.println("top.document.getElementById('user_pw').value='';");
				out.println("top.popUdtPw();");
				out.println("</script>");
				
			// 사용자 구분 : 관리자는 비밀번호 주기 만료 예외 처리
			// 김동현 대리님 요청으로 비밀번호 주기 만료 제거 (2023.04.25 강명준)
			// 김민수 대리님 요청으로 비밀번호 주기 만료를 관리자도 적용 (2025.02.13 강명준)
			//} else if ( pw_ep_date <= today && !bean.getUser_gb().equals("99") ) {
			} else if ( pw_ep_date <= today ) {
			
				CommonUtil.setSession(request, bean);
				out.println("<script type='text/javascript'>");
				out.println("try{top.viewProgBar(false);}catch(e){}");
				out.println("alert('비밀번호가 만료되었습니다.["+maxDay+"일]');");
				out.println("top.document.getElementById('user_pw').value='';");
				out.println("top.popUdtPw();");
				out.println("</script>");
				
			} else if ("N".equals(bean.getUse_yn()) ) {
				
				out.println("<script type='text/javascript'>");
				out.println("try{top.viewProgBar(false);}catch(e){}");
				out.println("alert('해당 계정은 [잠금상태]입니다. 관리자에게 문의하세요.');");
				out.println("top.document.getElementById('user_pw').value='';");
				out.println("</script>");
				
			} else {
				
				CommonUtil.setSession(request, bean);
				request.getSession().setAttribute("SS_USER_GB","");
				
				out.println("<script type='text/javascript'>");
				out.println("try{top.viewProgBar(false);}catch(e){}");
				//out.println("rmCookie('userPwcnt"+bean.getUser_id()+"');");
				if("Y".equals(CommonUtil.isNull(bean.getProxy_approval_yn()))){
					int proxy_approval_to 	= Integer.parseInt(CommonUtil.isNull(bean.getProxy_approval_to()));
					if(today <= proxy_approval_to ){
						out.println("alert('대리결재가 설정되어 있는 상태입니다.');");
					}
				}
				out.println("var theme='T';try{var sTmp=localStorage.getItem('ezjTheme');if(sTmp!=null && sTmp=='T') theme='T'; }catch(e){}");
				out.println("postHref('"+sContextPath+"/works.do?c=c0000&theme='+theme,'_top');");
				out.println("</script>");
				
				request.getSession().setAttribute("SS_USER_GB",bean.getUser_gb());
				
				CommonUtil.prcLogin(bean.getUser_cd());
			}
			
		// OTP 인증 실패
		} else {
			
			out.println("<script type='text/javascript'>");
			out.println("try{top.viewProgBar(false);}catch(e){}");
			out.println("alert('"+err_msg+"');");
			out.println("top.document.getElementById('user_pw').value='';");
			out.println("</script>");
		}
		
		
		
		/*			
			try{
			
				
				
				if(!chk_sso.equals("Y")){
				
					if( CommonUtil.toSha256(CommonUtil.isNull(bean.getUser_id()),CommonUtil.isNull(bean.getUser_id())).equals(user_pw)){
						out.println("<script type='text/javascript'>");
						out.println("try{top.viewProgBar(false);}catch(e){}");
						out.println("alert('초기비밀번호이거나 아이디와 동일한 비밀번호입니다.');");
						out.println("top.document.getElementById('user_pw').value='';");
						out.println("top.popUdtPw();");
						out.println("</script>");
						
					} else if ( pw_ep_date <= today ) {
						
						// 사용자 구분 : 관리자는 비밀번호 주기 만료 예외 처리
						if ( !bean.getUser_gb().equals("99") ) {
							out.println("<script type='text/javascript'>");
							out.println("try{top.viewProgBar(false);}catch(e){}");
							out.println("alert('비밀번호가 만료되었습니다.["+maxDay+"일]');");
							out.println("top.document.getElementById('user_pw').value='';");
							out.println("top.popUdtPw();");
							out.println("</script>");
						}
						
					}else if("N".equals(bean.getUse_yn())){
						out.println("<script type='text/javascript'>");
						out.println("try{top.viewProgBar(false);}catch(e){}");
						out.println("alert('해당 계정은 [잠금상태]입니다. 관리자에게 문의하세요.');");
						out.println("top.document.getElementById('user_pw').value='';");
						out.println("</script>");
						
					}else{
						out.println("<script type='text/javascript'>");
						out.println("try{top.viewProgBar(false);}catch(e){}");
						//out.println("rmCookie('userPwcnt"+bean.getUser_id()+"');");
						if("Y".equals(CommonUtil.isNull(bean.getProxy_approval_yn()))){
							out.println("alert('대리결재가 설정되어 있는 상태입니다.');");
						}
						out.println("var theme='B';try{var sTmp=localStorage.getItem('ezjTheme');if(sTmp!=null && sTmp=='T') theme='T'; }catch(e){}");
						out.println("postHref('"+sContextPath+"/works.do?c=c0000&theme='+theme,'_top');");
						out.println("</script>");
						
						request.getSession().setAttribute("SS_USER_GB",bean.getUser_gb());
						CommonUtil.prcLogin(bean.getUser_cd());
					}	
				}else{
					out.println("<script type='text/javascript'>");
					out.println("try{top.viewProgBar(false);}catch(e){}");
					//out.println("rmCookie('userPwcnt"+bean.getUser_id()+"');");
					if("Y".equals(CommonUtil.isNull(bean.getProxy_approval_yn()))){
						out.println("alert('대리결재가 설정되어 있는 상태입니다.');");
					}
					out.println("var theme='B';try{var sTmp=localStorage.getItem('ezjTheme');if(sTmp!=null && sTmp=='T') theme='T'; }catch(e){}");
					out.println("postHref('"+sContextPath+"/works.do?c=c0000&theme='+theme,'_top');");
					out.println("</script>");
					
					request.getSession().setAttribute("SS_USER_GB",bean.getUser_gb());
					CommonUtil.prcLogin(bean.getUser_cd());
				}	
			}catch(Exception e){System.out.println(e);}
		}else{
			int pw_cnt = Integer.parseInt(bean.getPw_cnt());
			out.println("<script type='text/javascript'>");
			out.println("try{top.viewProgBar(false);}catch(e){}");
			//out.println("var userPwcnt = 1;");
			//out.println("if(getCookie('userPwcnt"+bean.getUser_id()+"')!=null) userPwcnt=userPwcnt+parseInt(getCookie('userPwcnt"+bean.getUser_id()+"'),10); ");
			//out.println("setCookie('userPwcnt"+bean.getUser_id()+"',userPwcnt,60*3*1*1000);");
			if(pw_cnt<5){
				//out.println("alert('"+CommonUtil.getMessage("ERROR.03")+"['+userPwcnt+']');");
				out.println("alert('"+CommonUtil.getMessage("ERROR.03")+"["+(pw_cnt+1)+"]');");
				if(!"00".equals(bean.getUser_cd())) CommonUtil.prcLoginPwCnt(bean.getUser_cd());
			}else{
				out.println("alert('비밀번호 5회이상 틀렸습니다. (해당 계정은 [잠금상태]입니다. 관리자에게 문의하세요.) ');");
			}
			
			out.println("top.document.getElementById('user_pw').value='';");
			out.println("</script>");
			
		}		
		*/
		
	}else{
		out.println("<script type='text/javascript'>");
		out.println("try{top.viewProgBar(false);}catch(e){}");
		out.println("alert('"+CommonUtil.getMessage("ERROR.02")+"');");
		out.println("top.document.getElementById('user_pw').value='';");
		out.println("</script>");
	}
	
%>
</body>
</html>