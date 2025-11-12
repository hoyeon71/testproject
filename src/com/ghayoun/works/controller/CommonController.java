package com.ghayoun.works.controller;

import org.springframework.web.servlet.mvc.Controller;
import org.springframework.web.servlet.mvc.multiaction.*;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.beans.support.PagedListHolder;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.*;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.*;

import com.ghayoun.common.util.*;
import com.ghayoun.works.domain.*;
import com.ghayoun.works.service.*;

public class CommonController extends BaseController {

	private CommonService commonService;
	public void setCommonService(CommonService commonService) {
		this.commonService = commonService;
	}
	private UserService userService;
	public void setUserService(UserService userService) {
		this.userService = userService;
	}
	private MBoardService mBoardService;
	public void setMBoardService(MBoardService mBoardService) {
		this.mBoardService = mBoardService;
	}
	private DocService docService;
	public void setDocService(DocService docService) {
		this.docService = docService;
	}
	private MetaService metaService;
	public void setMetaService(MetaService metaService) {
		this.metaService = metaService;
	}
	private AdminService adminService;
	public void setAdminService(AdminService adminService) {
		this.adminService = adminService;
	}
	
	private JobService jobService;
	public void setJobService(JobService jobService) {
		this.jobService = jobService;
	}
	
	
	public ModelAndView login(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		UserBean userBean = userService.dGetUserLogin(paramMap);
		
		if( userBean != null ) userBean.setKeep_login(CommonUtil.isNull(paramMap.get("keep_login")));
		
		ModelAndView output = null;
		output = new ModelAndView("works/login");
		output.addObject("userBean",userBean);
		
    	return output;
    	
	}
	
	public ModelAndView logout(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		req.getSession().invalidate();
		
		ModelAndView output = null;
		output = new ModelAndView("works/logout");
		
    	return output;
    	
	}
	
	public ModelAndView c00(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		
		String sLink = CommonUtil.isNull(paramMap.get("a"));
		sLink = sLink.replaceAll("\\.", "/");
		
		ModelAndView output = null;
		output = new ModelAndView(sLink);
		
    	return output;
		
    }
	
	public ModelAndView cData(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		String itemGb = CommonUtil.isNull(paramMap.get("itemGb"));
		
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		try{
			List itemList = commonService.dGetItemList(paramMap);

			output = new ModelAndView("works/itemXml");
			output.addObject("itemList",CommonUtil.setRowNums(itemList,null));
		}catch(Exception e){
			logger.error("[itemGb:"+itemGb+"][Exception] : " + e);
			output = new ModelAndView("works/itemXmlErr");
			output.addObject("msg_code","ERROR.500");
		}
			
    	return output;
    	
	}
	
	public ModelAndView cData_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		String itemGb = CommonUtil.isNull(paramMap.get("itemGb"));
		
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		try{
			output = new ModelAndView("works/itemXml_ctm");
		}catch(Exception e){
			logger.error("[itemGb:"+itemGb+"][Exception] : " + e);
			output = new ModelAndView("works/itemXmlErr");
			output.addObject("msg_code","ERROR.500");
		}
			
    	return output;
    	
	}
}
