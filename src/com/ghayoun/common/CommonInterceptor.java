package com.ghayoun.common;

import org.springframework.web.servlet.mvc.Controller;
import org.springframework.web.servlet.mvc.multiaction.*;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.handler.*;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.beans.support.PagedListHolder;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.*;
import java.util.*;
import java.net.*;

import com.ghayoun.common.util.*;
import com.ghayoun.works.domain.*;
import com.ghayoun.works.service.*;

public class CommonInterceptor extends HandlerInterceptorAdapter {

	protected final Logger logger = LoggerFactory.getLogger(getClass());

	public boolean preHandle(HttpServletRequest req, HttpServletResponse res, Object handler) 
																					throws Exception {
		
		res.setHeader("Cache-Control","no-store"); //HTTP 1.1
		res.setHeader("Pragma","no-cache"); //HTTP 1.0
		res.setDateHeader ("Expires", 0);
		
		res.setHeader("X-Frame-Options", "SAMEORIGIN");
		res.setHeader("X-XSS-Protection", "1; mode=block");
		
		String referer 	= CommonUtil.isNull(req.getHeader("REFERER"));
		String c 		= CommonUtil.isNull(req.getParameter("c"));
		String a 		= CommonUtil.isNull(req.getParameter("a"));
		String rUri 	= CommonUtil.isNull(req.getRequestURI());
		String ip 		= CommonUtil.getRemoteIp(req);
		
		logger.debug("클라이언트 아이피 : " + ip + ", 호출 함수 : " + c + ", Referer 요청 헤더 : " + referer + " preHandle Call Start.");
		
		// 외부에서 호출
		if ( c.equals("ex_job_order") ) {
			return true;
		}
		
		// 테스트 페이지 제외
		if( referer.indexOf("test") > -1 ) {
			return true;
		}
		//패스워드 페이지 제외
		if( c.equals("popUdtPw") || c.equals("c0102_p") ) {
			return true;
		}
		
		if( rUri.endsWith("/common.do") && ("login".equals(c)||a.startsWith("works.common.error")||a.startsWith("works.api.api")) ){
			return true;
		}
		
		if( "".equals(referer) ){
			req.getSession().invalidate();
			CommonUtil.redirect(req, res, req.getContextPath()+"/common.do?c=c00&a=works.common.error&msg_code=ERROR.10");
			return false;
		}
		
		if( rUri.endsWith("/common.do") && c.startsWith("cData") ){
			if( !CommonUtil.isLogin(req) ){
				req.setAttribute("msg_code", "ERROR.05");
				CommonUtil.dispatch(req, res, req.getContextPath()+"/common.do?c=c00&a=works.itemXmlErr");
				return false;
			}
		}
		
		if( !CommonUtil.isLogin(req) ){
			CommonUtil.redirect(req, res, req.getContextPath()+"/common.do?c=c00&a=works.common.error&msg_code=ERROR.05");
			return false;
		}
		
		if( !"".equals(a) && !a.startsWith("dashboard") && !a.startsWith("works.common") && !a.startsWith("works.pop") ){
			req.getSession().invalidate();
			CommonUtil.redirect(req, res, req.getContextPath()+"/common.do?c=c00&a=works.common.error&msg_code=ERROR.10");
			return false;
		}
		
		/* 관리자, 사용자의 권한을 메뉴관리에서 진행하기 때문에, 이제는 불필요한 로직으로 보임.
		 * 일단 페이지 권한 주석 처리 후 추후 권한 이슈 발생 시 다시 분석 예정 (2021.09.25. 강명준)
		/*
		if( !"99".equals(CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB"))) ){
			if(c.startsWith("a") && !c.startsWith("a04") && !c.startsWith("a21") && !c.startsWith("a1401") ){
				req.getSession().invalidate();
				CommonUtil.redirect(req, res, req.getContextPath()+"/common.do?c=c00&a=works.common.error&msg_code=ERROR.10");
				return false;
			}else{
				String job_kind = CommonUtil.isNull(req.getParameter("job_kind"));
				if("".equals(job_kind)) job_kind = CommonUtil.isNull(req.getParameter("s_job_kind"));
				String chkgb = "";
				if( c.startsWith("c") && c.length()>2 ) chkgb = c.substring(1,3);
				if( "".equals(chkgb) && c.startsWith("a") && c.length()>2 ) chkgb = "A"+c.substring(1,3);
				if( ("11".equals(chkgb) || "16".equals(chkgb)
							|| "12".equals(chkgb) || "13".equals(chkgb)
							|| "14".equals(chkgb) || "19".equals(chkgb) || "81".equals(chkgb))
						&& !"".equals(job_kind) ){
					chkgb = chkgb+"-"+job_kind;
				}else if( "A04".equals(chkgb) && "CTM".equals(job_kind) ){
					chkgb = chkgb+"-"+job_kind;
				}
				
				List<String> SS_NO_AUTHs = CommonUtil.toArrayList(CommonUtil.isNull(req.getSession().getAttribute("SS_NO_AUTH")).split(","));
				if( !"".equals(chkgb) && SS_NO_AUTHs.indexOf(chkgb)>-1 ){
					req.getSession().invalidate();
					CommonUtil.redirect(req, res, req.getContextPath()+"/common.do?c=c00&a=works.common.error&msg_code=ERROR.10");
					return false;
				}
			}
		}
		
		if( !CommonPageAuth.getInstance().isPageAuth(req) ){
			req.getSession().invalidate();
			CommonUtil.redirect(req, res, req.getContextPath()+"/common.do?c=c00&a=works.common.error&msg_code=ERROR.10");
			return false;
		}
		*/
				
		return true;
	}
	
	
	// ModelAndView 가 만들어진 후 호출
	@Override
	public void postHandle(HttpServletRequest req, HttpServletResponse res, Object handler, ModelAndView modelAndView) throws Exception {
		
		// 객체가 있는지 확인한다.
		if (modelAndView != null) {
			
			String referer 	= CommonUtil.isNull(req.getHeader("REFERER"));
			String c 		= CommonUtil.isNull(req.getParameter("c"));
			String a 		= CommonUtil.isNull(req.getParameter("a"));
			String rUri 	= CommonUtil.isNull(req.getRequestURI());
			String ip 		= CommonUtil.getRemoteIp(req);
						
			logger.debug("클라이언트 아이피 : " + ip + ", 호출 함수 : " + c + ", Referer 요청 헤더 : " + referer + " postHandle Call End.");
		}
	 
		//super.postHandle(request, response, handler, modelAndView);
	}
	
	// View 렌더링이 끝난 직후에 호출
	@Override
	public void afterCompletion(HttpServletRequest req, HttpServletResponse res, Object handler, Exception ex) throws Exception {
		
		String referer 	= CommonUtil.isNull(req.getHeader("REFERER"));
		String c 		= CommonUtil.isNull(req.getParameter("c"));
		String a 		= CommonUtil.isNull(req.getParameter("a"));
		String rUri 	= CommonUtil.isNull(req.getRequestURI());
		String ip 		= CommonUtil.getRemoteIp(req);
		
		logger.debug("클라이언트 아이피 : " + ip + ", 호출 함수 : " + c + ", Referer 요청 헤더 : " + referer + " afterCompletion Call End.");
	}

}
