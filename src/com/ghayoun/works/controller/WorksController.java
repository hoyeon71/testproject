package com.ghayoun.works.controller;

import com.google.gson.*;

import net.ew.excute.NetClient;
import net.sf.json.JSONArray;
import net.sf.json.JSONObject;

import org.springframework.web.servlet.mvc.Controller;
import org.springframework.web.servlet.mvc.multiaction.*;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.beans.support.PagedListHolder;
import org.springframework.util.FileCopyUtils;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.io.FileUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.*;
import java.nio.file.Files;
import java.util.*;
import java.sql.*;
import java.text.SimpleDateFormat;

import com.ghayoun.common.config.Config;
import com.ghayoun.common.util.*;
import com.ghayoun.ctm.CtmEmDb;
import com.ghayoun.ctm.CtmExe;
import com.ghayoun.ctm.CtmWorks;
import com.ghayoun.ctm.bean.CtmJobBean;
import com.ghayoun.mina.AgentHandler;
import com.ghayoun.my.MyInfo;
import com.ghayoun.quartz.JobNewDay;
import com.ghayoun.site.Site;
import com.ghayoun.works.component.FileTransComp;
import com.ghayoun.works.domain.*;
import com.ghayoun.works.repository.AttachDao;
import com.ghayoun.works.service.*;

import com.ghayoun.quartz.BatchIscanProc;
import com.ghayoun.quartz.CrontabInfo;
import com.ghayoun.quartz.CtmCalSync;

@org.springframework.stereotype.Controller
@RequestMapping(value = "/works.do")
public class WorksController extends BaseController{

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
	
	private AttachService attachService;
	public void setAttachService(AttachService attachService){
		this.attachService = attachService;
	}
	
	private ServerService serverService;
	public void setServerService(ServerService serverService){
		this.serverService = serverService;
	}
	
	private StatisService statisService;
	public void setStatisService(StatisService statisService){
		this.statisService = statisService;
	}
	
	private IscanService iscanService;
	public void setIscanService(IscanService iscanService){
		this.iscanService = iscanService;
	}
	
	public ModelAndView c0000(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/M/common/main");
		
		paramMap.put("s_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		output.addObject("SubMenuList", userService.dGetNoAuth(paramMap));
		paramMap.remove("s_user_gb");
		
    	return output;
    	
	}
	
	public ModelAndView c00(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		String layout_gb = CommonUtil.isNull(paramMap.get("layout_gb"));
		List myDocCntList = new ArrayList();
		List approvalDocCntList = new ArrayList();
		
		//내정보
		if(layout_gb.equals("C01")) {
			String main_search_date = CommonUtil.getCustomCodeSV("MAIN_SEARCH_DATE");
			
//			paramMap.put("MAIN_SEARCH_DATE", main_search_date);
			paramMap.put("s_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
			
			myDocCntList = docService.dGetMyDocCntList(paramMap);
			approvalDocCntList = docService.dGetApprovalDocCntList(paramMap);	
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/"+layout_gb+"/common/body_empty");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		if(layout_gb.equals("C01")) {
			output.addObject("myDocCntList", myDocCntList);
			output.addObject("approvalDocCntList", approvalDocCntList);
		}
		
    	return output;
    }
	
	public ModelAndView c0101(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		paramMap.put("s_user_cd", paramMap.get("ss_user_cd"));
		
		UserBean userDetail = CommonUtil.getUserDetail((String)paramMap.get("s_user_cd"));
		
		ModelAndView output = null;
		output = new ModelAndView("works/C01/user/userInfo");
		output.addObject("userDetail",userDetail);
		output.addObject("deptList",commonService.dGetDeptList(paramMap));
		output.addObject("dutyList",commonService.dGetDutyList(paramMap));
		output.addObject("groupList",commonService.dGetGroupList(paramMap));
		
    	return output;
    }

	public ModelAndView c0101_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = userService.dPrcUser(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	public ModelAndView c0102(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C01/user/userPw");
		
    	return output;
    }
	
	public ModelAndView c0102_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			if("udt_pw".equals(flag)){
				String user_cd = CommonUtil.isNull(paramMap.get("ss_user_cd"));
				paramMap.put("user_cd", user_cd);
				
				String user_pw = CommonUtil.isNull(paramMap.get("user_pw"));
				String user_pw_org = CommonUtil.isNull(paramMap.get("user_pw_org"));
				
				String user_pw_rsa = CommonUtil.isNull(paramMap.get("user_pw_rsa"));
				
				String _user_pw_org = CommonUtil.getUserDetail(user_cd).getUser_pw();
				if(!_user_pw_org.equals(user_pw_org)){
					rMap.put("r_code", "-1");
					rMap.put("r_msgcode", "ERROR.51");
					throw new DefaultServiceException(rMap);
				}
				if(!CommonUtil.isPW(CommonUtil.toRsaDec(req, user_pw_rsa))){
					rMap.put("r_code", "-1");
					rMap.put("r_msgcode", "ERROR.09");
					throw new DefaultServiceException(rMap);
				}
				
			}
			
			rMap = userService.dPrcUser(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c0103(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		paramMap.put("s_user_cd", paramMap.get("ss_user_cd"));
		
		UserBean userDetail = CommonUtil.getUserDetail((String)paramMap.get("s_user_cd"));
		
		ModelAndView output = null;
		output = new ModelAndView("works/C01/user/userProxyApproval");
		output.addObject("userDetail",userDetail);
		
    	return output;
    }
	
	public ModelAndView c0103_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = userService.dPrcUser(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c0104(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C01/user/userFileList");
		
    	return output;
    }

	public ModelAndView c0104_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParametersMulti(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		String user_cd = CommonUtil.isNull(paramMap.get("user_cd"));
		String file_nms = CommonUtil.isNull(paramMap.get("file_nms"));
		
		try{
			long file_max_size = Long.parseLong(CommonUtil.isNull(paramMap.get("file_max_mb"),"0"))*1024*1024;
			long file_total_size = Long.parseLong(CommonUtil.isNull(paramMap.get("file_total_size"),"0"));
			
			if("up_file".equals(flag)){
				
				MultipartHttpServletRequest multi = (MultipartHttpServletRequest) paramMap.get("MREQUEST");
				Iterator fileNameIterator = multi.getFileNames();
				while (fileNameIterator.hasNext()) {
					List<MultipartFile> multiFiles = multi.getFiles((String) fileNameIterator.next());
					for(int i=0;multiFiles!=null&&i<multiFiles.size();i++){
						MultipartFile multiFile = multiFiles.get(i);
						if(!multiFile.isEmpty()){
							file_total_size+=multiFile.getSize();
							if(file_max_size<file_total_size){
								throw new Exception("Limit the maximum size of file in User Filesystem("+file_total_size+"/"+file_max_size+") : "+multiFile.getSize()+"(byte)");
							}
							if(!FileUpload.uploadFormFile(multiFile, CommonUtil.getDefaultFilePathUsers()+File.separator+user_cd, multiFile.getOriginalFilename())){
								throw new Exception("uploadFormFile");
							}
						}
					}
				}
			}else if("del_files".equals(flag)){
				CommonUtil.delUserFiles(user_cd, file_nms.split(","));
			}
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	public ModelAndView c0105(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C01/user/userMsgList");
		
    	return output;
    }

	public ModelAndView c0105_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = userService.dPrcUserMsgPrc(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c0201(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		paramMap.put("s_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C02/doc/approvalLineConfList");
		
    	return output;
    }

	public ModelAndView c0201_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = docService.dPrcApprovalLineConf(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c0201_user(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = docService.dPrcApprovalLineConfUser(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	
	public ModelAndView c0202(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		paramMap.put("s_ins_ymd_to", CommonUtil.isNull(paramMap.get("s_ins_ymd_to")));
		paramMap.put("s_ins_ymd_from", CommonUtil.isNull(paramMap.get("s_ins_ymd_from")));
		paramMap.put("s_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		
		List myDocCntList = docService.dGetMyDocCntList(paramMap);
		List approvalDocCntList = docService.dGetApprovalDocCntList(paramMap);
		
		ModelAndView output = null;
		output = new ModelAndView("works/C01/doc/myDocList");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		output.addObject("topMenuList", userService.dGetTopMenuList(paramMap));
		output.addObject("myDocCntList", myDocCntList);
		output.addObject("approvalDocCntList", approvalDocCntList);
		
    	return output;
    	
	}
	
	public ModelAndView c0202_p(HttpServletRequest req, HttpServletResponse res ) throws ServletException, IOException, Exception {
		
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		
		String c = CommonUtil.isNull(paramMap.get("c"));
		
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		paramMap.put("sgb", CommonUtil.getMessage("SYSTEM.GB"));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			
			rMap = docService.dPrcDoc(paramMap);
			
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	public ModelAndView c0203(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		paramMap.put("s_ins_ymd_to", CommonUtil.isNull(paramMap.get("s_ins_ymd_to")));
		paramMap.put("s_ins_ymd_from", CommonUtil.isNull(paramMap.get("s_ins_ymd_from")));
		paramMap.put("s_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		
		List myDocCntList = docService.dGetMyDocCntList(paramMap);
		List approvalDocCntList = docService.dGetApprovalDocCntList(paramMap);
		
		ModelAndView output = null;
		output = new ModelAndView("works/C01/doc/approvalDocList");
		output.addObject("paramMap",paramMap);
		output.addObject("myDocCntList",myDocCntList);
		output.addObject("approvalDocCntList",approvalDocCntList);
		
    	return output;
    	
	}
	
	public ModelAndView c0203_approval(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = docService.dPrcDocApproval(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	public ModelAndView c0203_excel(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("customCodeList", commonService.dGetCustomCodeList(paramMap));
		
		
		return output;
	}
	
	public ModelAndView c7101(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String v_gb = CommonUtil.isNull(paramMap.get("v_gb"));
		String s_b_code_cd = CommonUtil.isNull(paramMap.get("s_b_code_cd"));
		
		MBoardBean bCodeDetail = null;
		if(!"".equals(s_b_code_cd)){
			bCodeDetail = mBoardService.dGetMBoardCodeBList(paramMap).get(0);
		}
		
		ModelAndView output = null;
		if("".equals(v_gb)){
			output = new ModelAndView("works/C71/common/body_empty");
		}else if("L".equals(v_gb)){
			output = new ModelAndView("works/C71/mboard/mbList");
		}else if("V".equals(v_gb) || "W".equals(v_gb) ){
			output = new ModelAndView("works/C71/mboard/mbDetail");
		}
		
		if(bCodeDetail!=null){
			output.addObject("bCodeDetail",bCodeDetail);
		}
		
    	return output;
    }
	
	public ModelAndView c7101_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParametersMulti(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = mBoardService.dPrcMBoard(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	public ModelAndView c1101(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C11/job/defJobList");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		output.addObject("topMenuList", userService.dGetTopMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView c1101_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C11/job/defJobList_ctm");
		
    	return output;
    }
	
	public ModelAndView c1101_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = jobService.dPrcDefJob(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c1101_memo(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = jobService.dPrcJobMemo(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c1101_act(HttpServletRequest req, HttpServletResponse res ) throws ServletException, IOException, Exception {
		
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		
		String c = CommonUtil.isNull(paramMap.get("c"));
		
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		try{
			if("job_order".equals(flag)){
				rMap = jobService.dPrcDefJobOrder(paramMap);
			}else if("job_udt_user".equals(flag)){
				rMap = jobService.dPrcDefJobUdtUser(paramMap);
			}
			
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c1101_excel(HttpServletRequest req, HttpServletResponse res ) 
											throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("defJobList", jobService.dGetDefJobList(paramMap));
		output.addObject("defJobLkList", jobService.dGetDefJobLkList(paramMap));
		return output;
	}
	
	public ModelAndView c1101_excel_sample(HttpServletRequest req, HttpServletResponse res ) 
											throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		return output;
	}

	public ModelAndView c1101_excel_import(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParametersMulti(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		paramMap.put("ss_group_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_GROUP_CD")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		try{
			rMap = jobService.getExcelDefJobList(paramMap);
			
			List<Map> mExList 		= (List<Map>) rMap.get("mExList");
			List<Map> mExErrorList	= (List<Map>) rMap.get("mExErrorList");
			int insCnt				= mExList.size();
			int errCnt				= mExErrorList.size();
			String r_msg			= CommonUtil.isNull(rMap.get("r_msg"));
			
			int errCnt2 = errCnt;
			int insCnt2 = insCnt;
			for(int i = 0; i < mExList.size(); i++) {
				Map<String,Object> eMap = mExList.get(i);
				try {
					jobService.dPrcDefJob(eMap);
				}catch(DefaultServiceException e){
					int errNum	= Integer.parseInt(CommonUtil.isNull(mExList.get(i).get("num"), "0"));
					int exNum	= 0;
					for(int j = 0; j < mExErrorList.size(); j++) {
						exNum = Integer.parseInt(CommonUtil.isNull(mExErrorList.get(j).get("num"), "0"));
						if(errNum < exNum) {
							mExErrorList.add(j, mExList.get(i));
							r_msg = r_msg.replaceFirst(exNum + "행", errNum + "행," + exNum + "행");
							break;
						}
					}
					if(errNum > exNum) {
						mExErrorList.add(mExList.get(i));
						r_msg = r_msg.replaceFirst(exNum + "행", exNum + "행," + errNum + "행");
					}
					insCnt2--;
					errCnt2++;
				}
			}
			r_msg = r_msg.replaceFirst(insCnt + "개가 등록되었", insCnt2 + "개가 등록되었");
			r_msg = r_msg.replaceFirst(errCnt + "개가 등록되지", errCnt2 + "개가 등록되지");
			rMap.put("mExErrorList",	mExErrorList);
			rMap.put("r_msg",			r_msg);
			
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c1101_excel_import_errform(HttpServletRequest req, HttpServletResponse res)
			throws ServletException, IOException, Exception {

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);

		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		Map<String, Object> rMap = new HashMap<String, Object>();

		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popDefJobImport");
		output.addObject("paramMap", paramMap);

		return output;
	}
	
	public ModelAndView c1101_ctm_excel(HttpServletRequest req, HttpServletResponse res ) 
											throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		return output;
	}

	public ModelAndView c1101_ctm_excel_in(HttpServletRequest req, HttpServletResponse res ) 
											throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		return output;
	}
	
	public ModelAndView c1101_ctm_act(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		try{
			if("job_order".equals(flag)){
				rMap = CtmExe.getInstance().prcJobOrders(paramMap,(String)paramMap.get("ss_user_cd"),null);
			}
			
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c1101_ctm_memo(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = jobService.dPrcJobMemoCtm(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c1102(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		paramMap.put("ss_group_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_GROUP_CD")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String layout = CommonUtil.isNull(paramMap.get("layout"));
		
		ModelAndView output = null;
		output = new ModelAndView("works/"+layout+"/job/defJobUserList");
		
		output.addObject("deptList",commonService.dGetDeptList(paramMap));
		output.addObject("groupList",commonService.dGetGroupList(paramMap));
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView c1102_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String layout = CommonUtil.isNull(paramMap.get("layout"));
		
		ModelAndView output = null;
		output = new ModelAndView("works/"+layout+"/job/defJobUserList_ctm");
		
    	return output;
    }

	public ModelAndView c1102_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = jobService.dPrcDefJobUdtUser(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c1102_ctm_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = jobService.dPrcDefJobUdtUserCtm(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c1191(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String layout = CommonUtil.isNull(paramMap.get("layout"));
		
		ModelAndView output = null;
		output = new ModelAndView("works/"+layout+"/job/defJobSync_ctm");
		
    	return output;
    }
	
	public ModelAndView c1191_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		try{
			if("udt_reason".equals(flag)){
				rMap = ((com.ghayoun.works.repository.WorksPrcDao)CommonUtil.getSpringBean("worksPrcDao")).dPrcCtmJobInfoVer(paramMap);
			}else if("table_upload".equals(flag)){
				String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
				String sched_table = CommonUtil.isNull(paramMap.get("s_sched_table"));
				if("".equals(data_center)||"".equals(sched_table)) throw new Exception("Parameter[ctm or table] is null.");
				try{
					rMap.put("r_code","1");
					rMap.put("r_msgcode","DEBUG.01");
					CtmExe.getInstance().agDefTableUpload(data_center, sched_table);
				}catch(Exception e){
					if( "1".equals(CtmEmDb.getInstance().getSchedTableList(data_center, sched_table).get(0).getModified()) ) {
						throw e;
					}
				}
			}
			
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	public ModelAndView c1201(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C12/job/actJobList");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView c1201_excel(HttpServletRequest req, HttpServletResponse res ) 
											throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("actJobList", jobService.dGetActJobList(paramMap));
		output.addObject("actJobLkList", jobService.dGetActJobLkList(paramMap));
		return output;
	}

	public ModelAndView c1201_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = jobService.dPrcActJob(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c1201_act(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		try{
			rMap = jobService.dPrcActJobAct(paramMap);
			
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c1201_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C12/job/actJobList_ctm");
		
    	return output;
    }

	public ModelAndView c1201_ctm_excel(HttpServletRequest req, HttpServletResponse res ) 
											throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		return output;
	}
	
	public ModelAndView c1201_ctm_act(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		String approval_line_cd = CommonUtil.isNull(paramMap.get("approval_line_cd"));
		try{
			rMap = jobService.dPrcCtmActJobAct(paramMap);
			
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c1301(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C13/job/actJobGraph");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView c1301_pdf(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/pdfDown");
		
    	return output;
    }

	public ModelAndView c1301_img(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/pdfDown");
		
    	return output;
    }

	public ModelAndView c1301_act(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		try{
			if("grp_rerun".equals(flag)||"grp_hold".equals(flag)||"grp_free".equals(flag)){
				rMap = jobService.dPrcActJobGrpAct(paramMap);
				
				String strStatus = "";
				
				if("grp_free".equals(flag)) {
					strStatus = "진행";
				}else if("grp_hold".equals(flag)) {
					strStatus = "대기";
				}else {
					strStatus = "재시작";
				}
				
				List userList = new ArrayList();
				CommonBean wBean = CommonUtil.getCustomCodeDetail("JOB_WORK",CommonUtil.isNull(paramMap.get("job_work")));
				//조작자 추가부분 시작
				String codeMsg = CommonUtil.getCustomCodeSV("ACT_SMS").replace("{job_work}", CommonUtil.isNull(wBean.getC_nm())).replace("{status}", strStatus).replace("{user_nm}", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_NM")));
				//조작자 추가부분 종료
				Map<String, Object> pMap = new HashMap<String, Object>();
				pMap.put("flag", "ins");
				pMap.put("user_msg", codeMsg);
				pMap.put("ss_user_cd", CommonUtil.isNull(paramMap.get("ss_user_cd")));
				pMap.put("ss_user_ip", CommonUtil.isNull(paramMap.get("ss_user_ip")));
				pMap.put("s_group_cd", CommonUtil.isNull(wBean.getGroup_cd()));
				
				userList = userService.dGetActPlanUserList(pMap);
				
				for(int j=0; j<userList.size(); j++) {
					UserBean bean = (UserBean) userList.get(j);
					
					pMap.put("user_cd", CommonUtil.isNull(bean.getUser_cd()));
					userService.dPrcUserMsgPrc(pMap);
					
					com.ghayoun.site.Site.getInstance().smsCall(CommonUtil.isNull(bean.getUser_cd()), codeMsg);
				}
			}else if("plan_rerun".equals(flag)||"start_y".equals(flag)||"start_n".equals(flag)||"grp_del".equals(flag)){
				if("plan_rerun".equals(flag)){
					rMap = jobService.dPrcActJobPlanAct(paramMap);
				}else{
					rMap = jobService.dPrcPlanAct(paramMap);
				}
				if("plan_rerun".equals(flag)||"start_y".equals(flag)||"start_n".equals(flag)) {
					String strStatus = "";
					
					if("start_y".equals(flag)) {
						strStatus = "진행";
					}else if("start_n".equals(flag)) {
						strStatus = "대기";
					}else {
						strStatus = "재시작";
					}
					
					List userList = new ArrayList();
					CommonBean wBean = CommonUtil.getCustomCodeDetail("JOB_WORK",CommonUtil.isNull(paramMap.get("plan")));
					//조작자 추가부분 시작
					String codeMsg = CommonUtil.getCustomCodeSV("ACT_SMS").replace("{job_work}", CommonUtil.isNull(wBean.getC_nm())).replace("{status}", strStatus).replace("{user_nm}", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_NM")));
					//조작자 추가부분 종료
					Map<String, Object> pMap = new HashMap<String, Object>();
					pMap.put("flag", "ins");
					pMap.put("user_msg", codeMsg);
					pMap.put("ss_user_cd", CommonUtil.isNull(paramMap.get("ss_user_cd")));
					pMap.put("ss_user_ip", CommonUtil.isNull(paramMap.get("ss_user_ip")));
					pMap.put("s_group_cd", CommonUtil.isNull(wBean.getGroup_cd()));
					
					userList = userService.dGetActPlanUserList(pMap);
					
					for(int j=0; j<userList.size(); j++) {
						UserBean bean = (UserBean) userList.get(j);
						
						pMap.put("user_cd", CommonUtil.isNull(bean.getUser_cd()));
						userService.dPrcUserMsgPrc(pMap);
						
						com.ghayoun.site.Site.getInstance().smsCall(CommonUtil.isNull(bean.getUser_cd()), codeMsg);
					}
				}
				
			}else{
				rMap = jobService.dPrcActJobAct(paramMap);
			}
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c1301_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C13/job/actJobGraph_ctm");
		
    	return output;
    }
	
	public ModelAndView c1302(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C13/job/actSvrGrpNodeGraph");
		
    	return output;
    }
	
	public ModelAndView c1302_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C13/job/actSvrGrpNodeGraph_ctm");
		
    	return output;
    }
	
	public ModelAndView c1401(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C14/job/actJobNodeGrpChart");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView c1402(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C14/job/actSvrGrpNodeChart");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
    	return output;
    }
	
	public ModelAndView c1401_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C14/job/actJobNodeGrpChart_ctm");
		
    	return output;
    }

	public ModelAndView c1402_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C14/job/actSvrGrpNodeChart_ctm");
		
    	return output;
    }

	public ModelAndView c1501(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C15/job/defJobNoneLkList");
		
    	return output;
    }
	
	public ModelAndView c1502(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C15/job/actJobNoneLkList");
		
    	return output;
    }

	public ModelAndView c1503(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C15/job/actJobTimeChart");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
    	return output;
    }
	
	public ModelAndView c1505(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C15/job/actJobAlarmList");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView c1505_excel(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		return output;
    }

	public ModelAndView c1505_ctm_excel(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		return output;
    }

	public ModelAndView c1505_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = jobService.dPrcActJobAlarm(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c1505_ctm_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = jobService.dPrcActJobAlarmCtm(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	public ModelAndView c1505_em(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C15/job/emAlarmList");
		
    	return output;
    }

	public ModelAndView c1505_em_excel(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		return output;
    }

	public ModelAndView c1506(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C15/job/actSvrGrpNodeGrpCntList");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView c1506_excel(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("actSvrGrpNodeGrpCntList", jobService.dGetActSvrGrpNodeGrpCntList(paramMap));
    	return output;
    }

	public ModelAndView c1506_ctm_excel(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		return output;
    }

	public ModelAndView c1507(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C15/job/forecastJobList");
		
    	return output;
    }
	

	public ModelAndView c1508(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C15/job/actJobLogAllList");
		
    	return output;
    }

	public ModelAndView c1508_excel(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("actJobLogAllList", jobService.dGetActJobLogAllList(paramMap));
    	return output;
    }

	public ModelAndView c1509(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C15/job/actJobViewList");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		output.addObject("topMenuList", userService.dGetTopMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView c1509_excel(HttpServletRequest req, HttpServletResponse res ) 
											throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		return output;
	}

	public ModelAndView c1509_ctm_excel(HttpServletRequest req, HttpServletResponse res ) 
											throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		return output;
	}
	
	public ModelAndView c1510(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C10/job/actJobCompareList");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView c1510_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = jobService.prcChkCompareOrder(paramMap);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c1511(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C15/job/defJobWorkCntList");
		
    	return output;
    }
	
	public ModelAndView c1511_excel(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("defJobList", jobService.dGetDefJobList(paramMap));
		output.addObject("defJobLkList", jobService.dGetDefJobLkList(paramMap));
    	return output;
    }

	public ModelAndView c1512(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C15/job/defJobWorkCntList");
		
    	return output;
    }

	public ModelAndView c1512_excel(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("defJobList", jobService.dGetDefJobList(paramMap));
		output.addObject("defJobLkList", jobService.dGetDefJobLkList(paramMap));
		output.addObject("planDefLkList", jobService.dGetPlanDefLkList(paramMap));
		
    	return output;
    }

	public ModelAndView c1512_D(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C15/job/defJobWorkCntList");
		
    	return output;
    }

	public ModelAndView c1512_D_excel(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("defJobList", jobService.dGetDefJobList(paramMap));
		output.addObject("defJobLkList", jobService.dGetDefJobLkList(paramMap));
		
    	return output;
    }

	public ModelAndView c1513(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C15/job/actJobWorkCntList");
		
    	return output;
    }
	
	public ModelAndView c1513_excel(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("actJobList", jobService.dGetActJobList(paramMap));
		output.addObject("actJobLkList", jobService.dGetActJobLkList(paramMap));
    	return output;
    }

	public ModelAndView c1514(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C15/job/actJobWorkCntList");
		
    	return output;
    }

	public ModelAndView c1514_excel(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("actJobList", jobService.dGetActJobList(paramMap));
		output.addObject("actJobLkList", jobService.dGetActJobLkList(paramMap));
		output.addObject("planActLkList", jobService.dGetPlanActLkList(paramMap));
		
    	return output;
    }

	public ModelAndView c1514_D(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C15/job/actJobWorkCntList");
		
    	return output;
    }

	public ModelAndView c1514_D_excel(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("actJobList", jobService.dGetActJobList(paramMap));
		output.addObject("actJobLkList", jobService.dGetActJobLkList(paramMap));
		
    	return output;
    }

	public ModelAndView c1516(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C15/job/actSvrGrpMonthCntList");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView c1516_excel(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		return output;
    }

	public ModelAndView c1601(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C16/job/defJobGraph");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		output.addObject("topMenuList", userService.dGetTopMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView c1601_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C16/job/defJobGraph_ctm");
		
    	return output;
    }

	public ModelAndView c1601_pdf(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/pdfDown");
		
    	return output;
    }

	public ModelAndView c1601_img(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/pdfDown");
		
    	return output;
    }

	public ModelAndView c1601_act(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		try{
			if("job_order".equals(flag)){
				rMap = jobService.dPrcDefJobOrder(paramMap);
			}else if("job_grp_order".equals(flag)){
				rMap = jobService.dPrcDefJobGrpOrders(paramMap);
			}else if("job_grp_order_sm".equals(flag)){
				rMap = jobService.dPrcDefJobGrpOrder(paramMap);
			}
			
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c1601_ctm_act(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		try{
			if("job_order".equals(flag)){
				rMap = CtmExe.getInstance().prcJobOrders(paramMap,(String)paramMap.get("ss_user_cd"),null);
			}
			
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    }
	
	public ModelAndView c1602(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C16/job/defSvrGrpNodeGraph");
		
    	return output;
    }

	public ModelAndView c1602_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C16/job/defSvrGrpNodeGraph_ctm");
		
    	return output;
    }
	
	public ModelAndView c1701(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C17/job/chkNodeItem");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView c1701_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = jobService.dPrcChkNodeItem(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c1702(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C17/job/chkNodeItemList");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView c1702_excel(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("chkNodeItemList", jobService.dGetChkNodeItemList(paramMap));
    	return output;
    }

	public ModelAndView c1801(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C18/job/chkAgList");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView c1801_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, String> rMap 	= new HashMap<String, String>();
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		try{
			String c_cd = CommonUtil.isNull(paramMap.get("c_cd"));
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",c_cd);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(),"0");
			
			if("udt_conf".equals(flag)){
				String req_gb = "SETCONFS";
				JsonObject jObj = new JsonObject();
				jObj.addProperty("req_gb",req_gb);
				jObj.addProperty("SERVER.HOST",CommonUtil.isNull(paramMap.get("server_host")));
				jObj.addProperty("SERVER.PORT",CommonUtil.isNull(paramMap.get("server_port")));
				jObj.addProperty("SERVER.AG.PORT",CommonUtil.isNull(paramMap.get("server_ag_port")));
				jObj.addProperty("AG.MAX_THREAD",CommonUtil.isNull(paramMap.get("ag_max_thread")));
				jObj.addProperty("AG.FOR_THREAD",CommonUtil.isNull(paramMap.get("ag_for_thread")));
				jObj.addProperty("SYSOUT.MAXDAY",CommonUtil.isNull(paramMap.get("sysout_maxday")));
				jObj.addProperty("LOG.MAXDAY",CommonUtil.isNull(paramMap.get("log_maxday")));
				jObj.addProperty("FT.SIZE",CommonUtil.isNull(paramMap.get("ft_size")));
				jObj.addProperty("SYSOUT.ERR_ALL",CommonUtil.isNull(paramMap.get("sysout_err_all")));
				
				rMap = new AgentHandler(host,Integer.parseInt(port),req_gb).sendMsg(jObj.toString());
				String r_code = CommonUtil.isNull(rMap.get("r_code"));
				String r_msg = CommonUtil.isNull(rMap.get("r_msg"));
				if( !"1".equals(r_code) ){
					throw new Exception("Agent [SETCONFS] : "+host);
				}else{
					paramMap.put("agent_name", c_cd);
					adminService.dPrcAgent(paramMap);
					rMap.put("r_msgcode","DEBUG.01");
					rMap.put("r_msg","");
				}
			}else if("init_ag_ver".equals(flag) || "init_ag_ver_cur".equals(flag)
						|| "init_ag_pl_ver".equals(flag) || "init_ag_pl_ver_cur".equals(flag)
													){
				String req_gb = "SETCONFS";
				JsonObject jObj = new JsonObject();
				jObj.addProperty("req_gb",req_gb);
				if("init_ag_ver".equals(flag)) jObj.addProperty("AG.VER","0");
				else if("init_ag_ver_cur".equals(flag)) jObj.addProperty("AG.VER",CommonUtil.getCurAgProp("AG.VER"));
				else if("init_ag_pl_ver".equals(flag)) jObj.addProperty("AG.PL.VER","0");
				else if("init_ag_pl_ver_cur".equals(flag)) jObj.addProperty("AG.PL.VER",CommonUtil.getCurAgProp("AG.PL.VER"));
				
				rMap = new AgentHandler(host,Integer.parseInt(port),req_gb).sendMsg(jObj.toString());
				String r_code = CommonUtil.isNull(rMap.get("r_code"));
				String r_msg = CommonUtil.isNull(rMap.get("r_msg"));
				if( !"1".equals(r_code) ){
					throw new Exception("Agent [SETCONFS] : "+host);
				}else{
					rMap.put("r_msgcode","DEBUG.01");
					rMap.put("r_msg","");
				}
			}else if("udt_ag".equals(flag)){
				File f = new File(CommonUtil.getAgFilePath()+"/"+CommonUtil.getMessage("AG.JAR"));
				if(!f.exists()) throw new Exception("File not found.");
				String ag_file = new String(Base64Coder.encode(FileUtils.readFileToByteArray(f)));
				
				String req_gb = "SETAGVER";
				JsonObject jObj = new JsonObject();
				jObj.addProperty("req_gb",req_gb);
				jObj.addProperty("ag_ver",CommonUtil.getCurAgProp("AG.VER"));
				jObj.addProperty("ag_file",ag_file);
				
				rMap = new AgentHandler(host,Integer.parseInt(port),req_gb).sendMsg(jObj.toString());
				String r_code = CommonUtil.isNull(rMap.get("r_code"));
				String r_msg = CommonUtil.isNull(rMap.get("r_msg"));
				if( !"1".equals(r_code) ){
					throw new Exception("Agent [SETAGVER] : "+host);
				}else if( !"1".equals(r_msg) ){
					rMap.put("r_code","-1");
					rMap.put("r_msgcode","ERROR.01");
					rMap.put("r_msg",r_msg);
				}else{
					rMap.put("r_msgcode","DEBUG.01");
					rMap.put("r_msg","");
				}
			}else if("udt_ag_pl".equals(flag)){
				File f = new File(CommonUtil.getAgPluginFilePath()+"/"+CommonUtil.getMessage("AG.PL.JAR"));
				if(!f.exists()) throw new Exception("File not found.");
				String ag_pl_file = new String(Base64Coder.encode(FileUtils.readFileToByteArray(f)));
				
				String req_gb = "SETAGPLVER";
				JsonObject jObj = new JsonObject();
				jObj.addProperty("req_gb",req_gb);
				jObj.addProperty("ag_pl_ver",CommonUtil.getCurAgProp("AG.PL.VER"));
				jObj.addProperty("ag_pl_file",ag_pl_file);
				
				rMap = new AgentHandler(host,Integer.parseInt(port),req_gb).sendMsg(jObj.toString());
				String r_code = CommonUtil.isNull(rMap.get("r_code"));
				String r_msg = CommonUtil.isNull(rMap.get("r_msg"));
				if( !"1".equals(r_code) ){
					throw new Exception("Agent [SETAGPLVER] : "+host);
				}else if( !"1".equals(r_msg) ){
					rMap.put("r_code","-1");
					rMap.put("r_msgcode","ERROR.01");
					rMap.put("r_msg",r_msg);
				}else{
					rMap.put("r_msgcode","DEBUG.01");
					rMap.put("r_msg","");
				}
			}
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c1802(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C18/job/chkSysNodeList");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView c1802_excel(HttpServletRequest req, HttpServletResponse res ) 
											throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("chkSysNodeItemList", jobService.dGetChkSysNodeItemList(paramMap));
		return output;
	}
	
	public ModelAndView c1803(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		String s_condition = CommonUtil.isNull(paramMap.get("s_condition")); 	//수집현황에서 넘어왔을 때 해당 변수 값 존재
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		
		output = new ModelAndView("works/C20/job/chkSysNodeInfoList");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView c1803_excel(HttpServletRequest req, HttpServletResponse res ) 
											throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("chkSysNodeItemList", jobService.dGetChkSysNodeItemList(paramMap));
		return output;
	}
	
	public ModelAndView c1803_excel_r(HttpServletRequest req, HttpServletResponse res ) 
											throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("chkSysNodeItemList", jobService.dGetChkSysNodeItemList(paramMap));
		return output;
	}
	
	public ModelAndView c1804(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C18/job/chkSysNodeReportList");
		
		return output;
	}
		
	public ModelAndView c1804_excel(HttpServletRequest req, HttpServletResponse res ) 
					throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("chkSysNodeReportList", jobService.dGetChkSysNodeItemReportList(paramMap));
		return output;
	}
	
	public ModelAndView c1901(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C19/job/actJobGantt");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView c1902(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C19/job/actSvrGrpNodeGantt");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
    	return output;
    }
	
	public ModelAndView c1901_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C19/job/actJobGantt_ctm");
		
    	return output;
    }

	public ModelAndView c1902_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C19/job/actSvrGrpNodeGantt_ctm");
		
    	return output;
    }

	public ModelAndView c2101(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		
		output = new ModelAndView("works/C21/job/planDef");
		
    	return output;
    }

	public ModelAndView c2101_if(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/I/job/planDef_if");
		
    	return output;
    }

	public ModelAndView c2101_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = jobService.dPrcPlanDefLk(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c2101_act(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		try{
			rMap = jobService.dPrcDefJobPlanOrders(paramMap);
			
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	public ModelAndView c2201(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C22/job/planAct");
		
    	return output;
    }
	
	public ModelAndView c2201_if(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/I/job/planAct_if");
		
    	return output;
    }

	public ModelAndView c2201_act(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		try{
			if("plan_rerun".equals(flag)){
				rMap = jobService.dPrcActJobPlanAct(paramMap);
			}else{
				rMap = jobService.dPrcPlanAct(paramMap);
			}
			
			
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView c3101(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/C31/job/cronList");
		
    	return output;
    }
	
	
	//admin
	public ModelAndView a0101(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A01/admin/deptList");
		
    	return output;
    }

	public ModelAndView a0101_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = adminService.dPrcDept(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	public ModelAndView a0102(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A01/admin/dutyList");
		
    	return output;
    }

	public ModelAndView a0102_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = adminService.dPrcDuty(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	public ModelAndView a0103_n(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A01/admin/userInfo_new");
		output.addObject("deptList",commonService.dGetDeptList(paramMap));
		output.addObject("dutyList",commonService.dGetDutyList(paramMap));
		output.addObject("groupList",commonService.dGetGroupList(paramMap));
		
    	return output;
    }
	
	public ModelAndView a0103(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		UserBean userDetail = CommonUtil.getUserDetail((String)paramMap.get("s_user_cd"));
		
		ModelAndView output = null;
		output = new ModelAndView("works/A01/admin/userInfo");
		output.addObject("userDetail",userDetail);
		output.addObject("deptList",commonService.dGetDeptList(paramMap));
		output.addObject("dutyList",commonService.dGetDutyList(paramMap));
		output.addObject("groupList",commonService.dGetGroupList(paramMap));
		
    	return output;
    }
	
	public ModelAndView a0103_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		try{
			if("insa_sync".equals(flag)){
				com.ghayoun.site.Site.getInstance().syncInsa(rMap);
			}else{
				rMap = userService.dPrcUser(paramMap);
			}
			
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView a0104(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A01/admin/userFileInfo");
		
    	return output;
    }

	public ModelAndView a0104_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		try{
			if("udt_file_mb".equals(flag)){
				rMap = userService.dPrcUser(paramMap);
			}else if("del_files".equals(flag)){
				String user_cd = CommonUtil.isNull(paramMap.get("user_cd"));
				String file_nms = CommonUtil.isNull(paramMap.get("file_nms"));
				CommonUtil.delUserFiles(user_cd, file_nms.split(","));
				
				rMap.put("r_code", "1");
				rMap.put("r_msgcode", "DEBUG.01");
			}
			
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView a0105(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A01/admin/userLoginList");
		
    	return output;
    }
	
	public ModelAndView a0105_excel(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		
		return output;
	}
	
	//그룹정보
	public ModelAndView a0106(HttpServletRequest req, HttpServletResponse res ) 
				throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A01/admin/groupList");
		
		return output;
	}
	
	public ModelAndView a0106_excel(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("customCodeList", commonService.dGetCustomCodeList(paramMap));
		
		
		return output;
	}
	
	public ModelAndView a0106_p(HttpServletRequest req, HttpServletResponse res ) 
				throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = adminService.dPrcGroup(paramMap);
			
			}catch(DefaultServiceException e){
				rMap = e.getResultMap();
		
		logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
		if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
		if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
		if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
		
		logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
		return output;

	}
	
	//사용자목록 
	public ModelAndView a0107(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A01/admin/userList");
		
		
		return output;
	}
	
	public ModelAndView a0107_excel(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("customCodeList", commonService.dGetCustomCodeList(paramMap));
		
		return output;
	}
	
	//부서사용자조회 
	public ModelAndView a0108(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A01/admin/deptListTotal");
		
		return output;
	}
	
	//그룹사용자조회 
	public ModelAndView a0109(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A01/admin/GroupListTotal");
		
		return output;
	}
	
	public ModelAndView a0301(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		Map<String, Object> rMap 	= new HashMap<String, Object>();
		ModelAndView output = null;
		
		String layout_gb = CommonUtil.isNull(paramMap.get("layout_gb"));
		output = new ModelAndView("works/"+layout_gb+"/admin/customCodeList");
		
		output.addObject("groupList",commonService.dGetGroupList(paramMap));
		output.addObject("deptList",commonService.dGetDeptList(paramMap));
		output.addObject("topMenuList", userService.dGetTopMenuList(paramMap));
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		output.addObject("workMenuList", userService.dGetWorkMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView a0301_excel(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("customCodeList", commonService.dGetCustomCodeList(paramMap));
		
    	return output;
    }

	public ModelAndView a0301_excel_sample(HttpServletRequest req, HttpServletResponse res ) 
											throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		output.addObject("workMenuList", userService.dGetWorkMenuList(paramMap));
		return output;
	}

	public ModelAndView a0301_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = adminService.dPrcCustomCode(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView a0301_ssh(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = adminService.dPrcSshOwner(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView a0301_excel_import(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParametersMulti(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = adminService.getExcelCustomCodeList(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	public ModelAndView a0301_com_svr(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
		rMap = adminService.dPrcCustomCode_com_svr(paramMap);
		}catch(DefaultServiceException e){
		rMap = e.getResultMap();
		
		logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
		if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
		if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
		if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
		
		logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
		return output;
		
		}
	
	public ModelAndView a0302(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		
		String layout_gb = CommonUtil.isNull(paramMap.get("layout_gb"));
		output = new ModelAndView("works/"+layout_gb+"/admin/customPropDetail");
		
    	return output;
    }
	
	public ModelAndView a0302_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			PropertiesUtil pu = new PropertiesUtil("xml",CommonUtil.getCustomPropFilePath(),CommonUtil.getCustomPropFileNm());
			
			List<Map<String, Object>> paramMapList = CommonUtil.getParamMapList("prop_k", paramMap);
			for(int i=0;i<paramMapList.size();i++){
				Map<String, Object> m = paramMapList.get(i);
				
				String prop_k = CommonUtil.isNull(m.get("prop_k"));
				String prop_v = CommonUtil.isNull(m.get("prop_v"));
				
				pu.put(prop_k, prop_v);
			}
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	//21.07.05 관리자-작업설정관리-계정관리 페이지 추가 (a0303, a0303_p)
	public ModelAndView a0303(HttpServletRequest req, HttpServletResponse res)
			throws ServletException, IOException, Exception {
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		Map<String, Object> rMap = new HashMap<String, Object>();
		
		String layout_gb = CommonUtil.isNull(paramMap.get("layout_gb"));

		ModelAndView output = null;
//		output = new ModelAndView("works/A03/admin/accountManager");
		output = new ModelAndView("works/"+layout_gb+"/admin/accountManager");

		return output;
	}
	
	public ModelAndView a0303_p(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException, Exception {
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = adminService.dPrcOwners(paramMap);
			
			}catch(DefaultServiceException e){
				rMap = e.getResultMap();
		
		logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
		if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
		if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
		if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
		
		logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
		return output;

	}
	
	public ModelAndView a0304(HttpServletRequest req, HttpServletResponse res)
			throws ServletException, IOException, Exception {
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		Map<String, Object> rMap = new HashMap<String, Object>();
		
		String layout_gb = CommonUtil.isNull(paramMap.get("layout_gb"));

		ModelAndView output = null;
//		output = new ModelAndView("works/A03/admin/commonRoute");
		output = new ModelAndView("works/"+layout_gb+"/admin/commonRoute");

		return output;
	}
	
	public ModelAndView a0304_p(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException, Exception {
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = adminService.dPrcDirCommon(paramMap);
			
			}catch(DefaultServiceException e){
				rMap = e.getResultMap();
		
		logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
		if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
		if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
		if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
		
		logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		
		if("del_server".equals(flag)) {
			String hostname = CommonUtil.isNull(paramMap.get("hostname"));
		}
		
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
		return output;

	}
	
	public ModelAndView a0401(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		String s_c_gb = CommonUtil.isNull(paramMap.get("s_c_gb"));
		if(s_c_gb.equals("CAL_CD")) {
			output = new ModelAndView("works/A04/admin/customCodeList");
			output.addObject("groupList",		commonService.dGetGroupList(paramMap));
			output.addObject("deptList",		commonService.dGetDeptList(paramMap));
			output.addObject("systemMenuList", 	userService.dGetSystemMenuList(paramMap));
			output.addObject("topMenuList", 	userService.dGetTopMenuList(paramMap));
			output.addObject("workMenuList", 	userService.dGetWorkMenuList(paramMap));
		} else {
			output = new ModelAndView("works/A04/admin/calDateInfo");
			output.addObject("calDateList",commonService.dGetCalDateList(paramMap));
		}
		
		output.addObject("paramMap", paramMap);
		output.addObject("adm", CommonUtil.isNull(paramMap.get("adm")));
		output.addObject("SS_USER_GB", CommonUtil.isNull(paramMap.get("SS_USER_GB")));
		
    	return output;
    }

	public ModelAndView a0401_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A04/admin/calDateInfo_ctm");
		
    	return output;
    }
	
	public ModelAndView a0401_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = adminService.dPrcCalDate(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	public ModelAndView a0402(HttpServletRequest req, HttpServletResponse res ) 
				throws ServletException, IOException, Exception{
	Map<String, Object> paramMap = CommonUtil.collectParameters(req);
	String c = CommonUtil.isNull(paramMap.get("c"));
	paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
	paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
	paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
	
	Map<String, Object> rMap 	= new HashMap<String, Object>();
	
	ModelAndView output = null;
	String s_c_gb = CommonUtil.isNull(paramMap.get("s_c_gb"));
	
//	if(s_c_gb.equals("CAL_CD")) {
	output = new ModelAndView("works/A04/admin/calSelect");
//	} else {
//	output = new ModelAndView("works/A04/admin/calDateInfo");
//	output.addObject("calDateList",commonService.dGetCalDateList(paramMap));
//	}
	
	output.addObject("paramMap", paramMap);
	output.addObject("adm", CommonUtil.isNull(paramMap.get("adm")));
	output.addObject("SS_USER_GB", CommonUtil.isNull(paramMap.get("SS_USER_GB")));
	
	return output;
	}

	public ModelAndView a0501(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A05/admin/agentList");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		output.addObject("workMenuList", userService.dGetWorkMenuList(paramMap));
		
		return output;
	}
	
	public ModelAndView a0501_p(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		String c = CommonUtil.isNull(paramMap.get("c"));
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		Map<String, String> rMap = new HashMap<String, String>();
		try{
			if(flag.equals("ins")) {
				if(paramMap.get("c_etc_91").getClass().equals(String.class)){
					rMap = adminService.dPrcCustomCode(paramMap);
				}else{
					String c_etc_91[] = (String[])paramMap.get("c_etc_91");
					String r_msgs = "";
					
					for(int j=0;j<c_etc_91.length;j++){
						Map<String,Object> m = new HashMap<String,Object>();
						Iterator<String> iter = paramMap.keySet().iterator();
						while(iter.hasNext()){
							String key = iter.next();
							if(paramMap.get(key)!=null){
								if(paramMap.get(key).getClass().equals(String.class)){
									m.put(key,(String)paramMap.get(key));
								}else if(paramMap.get(key).getClass().equals(String[].class)){
									m.put(key,((String[])paramMap.get(key))[j]);
								}
							}
						}
						rMap = adminService.dPrcCustomCode(m);
						String r_code = CommonUtil.isNull(rMap.get("r_code"));
						String r_msg = CommonUtil.isNull(rMap.get("r_msg"));
						
						if( !"1".equals(r_code) ){
							r_msgs += r_msg;
							r_msgs += "\n";
						}else{
//							rMap = commonService.dPrcAgentPreview(m);
//							r_code = rMap.get("r_code");
//							if( !"1".equals(r_code) ){ 
//							}
						}
						rMap.put("r_msg", r_msgs);
					}
				}
			} else if(flag.equals("del")) {
				
				String r_msgs = "";
				
				String hostName 		= CommonUtil.isNull(paramMap.get("host_name"));
				String agtMac			= CommonUtil.isNull(paramMap.get("agt_mac"));
				String cCd				= CommonUtil.isNull(paramMap.get("c_cd"));
				
				String[] arrHostName	= hostName.split(",");
				String[] arragtMac		= agtMac.split(",");
				String[] arrcCd			= cCd.split(",");
				
				for(int i = 0; i < arrHostName.length; i++) {
					
					paramMap.put("host_name", 	arrHostName[i]);
					paramMap.put("agt_mac", 	arragtMac[i]);
					paramMap.put("c_cd", 		arrcCd[i]);
					
					rMap = commonService.dPrcAgentPreview(paramMap);
					
					String r_code = CommonUtil.isNull(rMap.get("r_code"));
					if( !"1".equals(r_code) ){
						String r_msg = CommonUtil.isNull(rMap.get("r_msg"));
						r_msgs += r_msg;
						r_msgs += "\n";
					}
					rMap.put("r_msg", r_msgs);
				}
			} else if(flag.equals("udt_agent_ip")) {
				rMap = commonService.dPrcAgentPreview(paramMap);
				String r_code = rMap.get("r_code");
				if( !"1".equals(r_code) ){ 
					throw new Exception("dPrcAgentPreview [PRC] : " + flag); 
				}
				
				String agtUserAll = CommonUtil.isNull(paramMap.get("agt_user_all"));
				
				String[] arrAgtUserAll = agtUserAll.split(",");
				
				// AGENT OWNER 최초 삭제 후 저장
				paramMap.put("flag", "owner_del");
				rMap = jobService.dPrcAgInfoPreview(paramMap);
				
				for ( int i = 0; i < arrAgtUserAll.length; i++ ) {
					
					paramMap.put("owner", CommonUtil.isNull(arrAgtUserAll[i]));
					paramMap.put("flag", "owner_ins");
					
					rMap = jobService.dPrcAgInfoPreview(paramMap);
					
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					//if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);

					//if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
					if( !"1".equals(r_code) ) logger.error("prcAgInfoPreview owner_ins 오류 : " + arrAgtUserAll[i]);
				}
				
			} else if("udt_ag".equals(flag)) {
				File f = new File(CommonUtil.getAgFilePath()+"/"+CommonUtil.getMessage("AG.JAR"));
				if(!f.exists()) throw new Exception("File not found.");
				String ag_file = new String(Base64Coder.encode(FileUtils.readFileToByteArray(f)));
				
				String agtVer 	= CommonUtil.getCurAgProp("AG.VER"); 
				String agSize 	= new File(CommonUtil.getAgFilePath()+"/"+CommonUtil.getMessage("AG.JAR")).length()+"";
				
				String req_gb = "SETAGVER";
				JsonObject jObj = new JsonObject();
				jObj.addProperty("req_gb",req_gb);
				jObj.addProperty("ag_ver",agtVer);
				jObj.addProperty("ag_file",ag_file);
				
				String hostName = CommonUtil.isNull(paramMap.get("host_name"));
				String agtMac	= CommonUtil.isNull(paramMap.get("agt_mac"));
				String host 	= CommonUtil.isNull(paramMap.get("agt_ip"));
				String port 	= CommonUtil.isNull(paramMap.get("agt_port"));
				
				String[] arrHostName 	= hostName.split(",");
				String[] arrAgtMac		= agtMac.split(",");
				String[] arrHost 		= host.split(",");
				String[] arrPort 		= port.split(",");
				for ( int i = 0; i < arrHost.length; i++ ) {
					rMap = new AgentHandler(arrHost[i],Integer.parseInt(arrPort[i]),req_gb).sendMsg(jObj.toString());
					
					String r_code = CommonUtil.isNull(rMap.get("r_code"));
					String r_msg = CommonUtil.isNull(rMap.get("r_msg"));
					
					if( !"1".equals(r_code) ){
						rMap.put("r_code","-1");
						rMap.put("r_msgcode","ERROR.01");
						rMap.put("r_msg",r_msg);
//						throw new Exception("Agent [SETAGVER] : "+host);
					}else if( !"1".equals(r_msg) ){
						rMap.put("r_code","-1");
						rMap.put("r_msgcode","ERROR.01");
						rMap.put("r_msg",r_msg);
					}else{
						rMap.put("r_msgcode","DEBUG.01");
						rMap.put("r_msg","");
						
						Map<String, Object> agentPrcMap = new HashMap<String, Object>();
						
						agentPrcMap.put("flag", 		"udt_agent_ver");
						agentPrcMap.put("host_name", 	arrHostName[i]);
						agentPrcMap.put("agt_mac", 		arrAgtMac[i]);
						agentPrcMap.put("agt_ver", 		agtVer);
						agentPrcMap.put("agt_jar_size", agSize);
						
						logger.info("[c:"+c+"][agentPrcMap:"+agentPrcMap+"] : dPrcAgentPreview");
						rMap = commonService.dPrcAgentPreview(agentPrcMap);
					}
				}
			} else if("udt_ag_pl".equals(flag)){
				File f = new File(CommonUtil.getAgPluginFilePath()+"/"+CommonUtil.getMessage("AG.PL.JAR"));
				if(!f.exists()) throw new Exception("File not found.");
				String ag_pl_file = new String(Base64Coder.encode(FileUtils.readFileToByteArray(f)));
				
				String agtVer 	= CommonUtil.getCurAgProp("AG.PL.VER");
				String agPlSize = new File(CommonUtil.getAgPluginFilePath()+"/"+CommonUtil.getMessage("AG.PL.JAR")).length()+"";
				
				String req_gb = "SETAGPLVER";
				JsonObject jObj = new JsonObject();
				jObj.addProperty("req_gb",req_gb);
				jObj.addProperty("ag_pl_ver",agtVer);
				jObj.addProperty("ag_pl_file",ag_pl_file);
				
				String hostName = CommonUtil.isNull(paramMap.get("host_name"));
				String agtMac	= CommonUtil.isNull(paramMap.get("agt_mac"));
				String host 	= CommonUtil.isNull(paramMap.get("agt_ip"));
				String port 	= CommonUtil.isNull(paramMap.get("agt_port"));
				
				String[] arrHostName 	= hostName.split(",");
				String[] arrAgtMac		= agtMac.split(",");
				String[] arrHost 		= host.split(",");
				String[] arrPort 		= port.split(",");
				for ( int i = 0; i < arrHost.length; i++ ) {
					rMap = new AgentHandler(arrHost[i],Integer.parseInt(arrPort[i]),req_gb).sendMsg(jObj.toString());
					
					String r_code = CommonUtil.isNull(rMap.get("r_code"));
					String r_msg = CommonUtil.isNull(rMap.get("r_msg"));
					
					if( !"1".equals(r_code) ){
						rMap.put("r_code","-1");
						rMap.put("r_msgcode","ERROR.01");
						rMap.put("r_msg",r_msg);
//						throw new Exception("Agent [SETAGPLVER] : "+host);
					}else if( !"1".equals(r_msg) ){
						rMap.put("r_code","-1");
						rMap.put("r_msgcode","ERROR.01");
						rMap.put("r_msg",r_msg);
					}else{
						rMap.put("r_msgcode","DEBUG.01");
						rMap.put("r_msg","");
						
						Map<String, Object> agentPrcMap = new HashMap<String, Object>();
						
						agentPrcMap.put("flag", 				"udt_agent_ver");
						agentPrcMap.put("host_name", 			arrHostName[i]);
						agentPrcMap.put("agt_mac", 				arrAgtMac[i]);
						agentPrcMap.put("agt_ver_pl", 			agtVer);
						agentPrcMap.put("agt_plugin_jar_size",	agPlSize);
						
						logger.info("[c:"+c+"][agentPrcMap:"+agentPrcMap+"] : dPrcAgentPreview");
						rMap = commonService.dPrcAgentPreview(agentPrcMap);
					}
				}
				
			} else if("udt_ag_ft".equals(flag)) {
				File f = new File(CommonUtil.getAgFtFilePath()+"/"+CommonUtil.getMessage("AG.FT.JAR"));
				if(!f.exists()) throw new Exception("File not found.");
				String ag_file = new String(Base64Coder.encode(FileUtils.readFileToByteArray(f)));
				
				String agtVer = CommonUtil.getCurAgFtProp("CLIENT.VERSION");
				String agFtSize = new File(CommonUtil.getAgFtFilePath()+"/"+CommonUtil.getMessage("AG.FT.JAR")).length()+"";
				
				String req_gb = "SETAGFTVER";
				JsonObject jObj = new JsonObject();
				jObj.addProperty("req_gb",req_gb);
				jObj.addProperty("ag_ver",agtVer);
				jObj.addProperty("ag_file",ag_file);
				
				String hostName = CommonUtil.isNull(paramMap.get("host_name"));
				String agtMac	= CommonUtil.isNull(paramMap.get("agt_mac"));
				String host 	= CommonUtil.isNull(paramMap.get("agt_ip"));
				String port 	= CommonUtil.isNull(paramMap.get("agt_port"));
				
				String[] arrHostName 	= hostName.split(",");
				String[] arrAgtMac		= agtMac.split(",");
				String[] arrHost 		= host.split(",");
				String[] arrPort 		= port.split(",");
				for ( int i = 0; i < arrHost.length; i++ ) {
					rMap = new AgentHandler(arrHost[i],Integer.parseInt(arrPort[i]),req_gb).sendMsg(jObj.toString());
					
					String r_code = CommonUtil.isNull(rMap.get("r_code"));
					String r_msg = CommonUtil.isNull(rMap.get("r_msg"));
					if( !"1".equals(r_code) ){
						rMap.put("r_code","-1");
						rMap.put("r_msgcode","ERROR.01");
						rMap.put("r_msg",r_msg);
//					throw new Exception("Agent [SETAGVER] : "+host);
					}else if( !"1".equals(r_msg) ){
						rMap.put("r_code","-1");
						rMap.put("r_msgcode","ERROR.01");
						rMap.put("r_msg",r_msg);
					}else{
						rMap.put("r_msgcode","DEBUG.01");
						rMap.put("r_msg","");
						
						Map<String, Object> agentPrcMap = new HashMap<String, Object>();
						
						agentPrcMap.put("flag", 			"udt_agent_ver");
						agentPrcMap.put("host_name", 		arrHostName[i]);
						agentPrcMap.put("agt_mac", 			arrAgtMac[i]);
						agentPrcMap.put("agt_ver_ft", 		agtVer);
						agentPrcMap.put("agt_ft_jar_size", 	agFtSize);
						
						logger.info("[c:"+c+"][agentPrcMap:"+agentPrcMap+"] : dPrcAgentPreview");
						rMap = commonService.dPrcAgentPreview(agentPrcMap);
					}
				}
				
			} else if(	"init_ag_ver".equals(flag) 			|| 
						"init_ag_ver_cur".equals(flag) 		|| 
						"init_ag_pl_ver".equals(flag) 		|| 
						"init_ag_pl_ver_cur".equals(flag) 	||
						"init_ag_ft_ver".equals(flag)		||
						"init_ag_ft_ver_cur".equals(flag)
					) {
				
				String req_gb = "";
				if(flag.startsWith("init_ag_ft")) {
					req_gb = "SETFTCONFS";
				} else {
					req_gb = "SETCONFS";
				}
				
				String agtVer = ""; 
				JsonObject jObj = new JsonObject();
				jObj.addProperty("req_gb",req_gb);
				if("init_ag_ver".equals(flag)) {jObj.addProperty("AG.VER","0"); agtVer = "0";}
				else if("init_ag_ver_cur".equals(flag)) {jObj.addProperty("AG.VER",CommonUtil.getCurAgProp("AG.VER")); agtVer = CommonUtil.getCurAgProp("AG.VER");} 
				else if("init_ag_pl_ver".equals(flag)) {jObj.addProperty("AG.PL.VER","0"); agtVer = "0";}
				else if("init_ag_pl_ver_cur".equals(flag)) {jObj.addProperty("AG.PL.VER",CommonUtil.getCurAgProp("AG.PL.VER")); agtVer = CommonUtil.getCurAgProp("AG.PL.VER");}
				else if("init_ag_ft_ver".equals(flag)) {jObj.addProperty("AGENT.VERSION","0"); agtVer = "0";}
				else if("init_ag_ft_ver_cur".equals(flag)) {jObj.addProperty("AGENT.VERSION",CommonUtil.getCurAgFtProp("CLIENT.VERSION")); agtVer = CommonUtil.getCurAgFtProp("CLIENT.VERSION");}
				
				String hostName = CommonUtil.isNull(paramMap.get("host_name"));
				String agtMac	= CommonUtil.isNull(paramMap.get("agt_mac"));
				String host 	= CommonUtil.isNull(paramMap.get("agt_ip"));
				String port 	= CommonUtil.isNull(paramMap.get("agt_port"));
				
				String[] arrHostName 	= hostName.split(",");
				String[] arrAgtMac		= agtMac.split(",");
				String[] arrHost 		= host.split(",");
				String[] arrPort 		= port.split(",");
				for ( int i = 0; i < arrHost.length; i++ ) {
					rMap = new AgentHandler(arrHost[i],Integer.parseInt(arrPort[i]),req_gb).sendMsg(jObj.toString());
					
					String r_code = CommonUtil.isNull(rMap.get("r_code"));
					String r_msg = CommonUtil.isNull(rMap.get("r_msg"));
					if( !"1".equals(r_code) ){
						rMap.put("r_code","-1");
						rMap.put("r_msgcode","ERROR.01");
						rMap.put("r_msg",r_msg);
//						throw new Exception("Agent [SETCONFS] : "+host);
					}else{
						rMap.put("r_msgcode","DEBUG.01");
						rMap.put("r_msg","");
						
						Map<String, Object> agentPrcMap = new HashMap<String, Object>();
						
						agentPrcMap.put("flag",			"udt_agent_ver");
						agentPrcMap.put("host_name",	arrHostName[i]);
						agentPrcMap.put("agt_mac",		arrAgtMac[i]);
						
						if( flag.startsWith("init_ag_ft") ) {
							agentPrcMap.put("agt_ver_ft", agtVer);
						} else if( flag.startsWith("init_ag_pl") ) {
							agentPrcMap.put("agt_ver_pl", agtVer);
						} else {
							agentPrcMap.put("agt_ver", agtVer);
						}
						logger.info("[c:"+c+"][agentPrcMap:"+agentPrcMap+"] : dPrcAgentPreview");
						rMap = commonService.dPrcAgentPreview(agentPrcMap);
					}
				}
				
			} else if("reload".equals(flag)) {
				
				String req_gb = "RELOAD";
				JsonObject jObj = new JsonObject();
				jObj.addProperty("req_gb",req_gb);
				
				String hostName = CommonUtil.isNull(paramMap.get("host_name"));
				String host 	= CommonUtil.isNull(paramMap.get("agt_ip"));
				String port 	= CommonUtil.isNull(paramMap.get("agt_port"));
				
				String[] arrHostName 	= hostName.split(",");
				String[] arrHost 		= host.split(",");
				String[] arrPort 		= port.split(",");
				for ( int i = 0; i < arrHost.length; i++ ) {
					rMap = new AgentHandler(arrHost[i],Integer.parseInt(arrPort[i]),req_gb).sendMsg(jObj.toString());
					
					String r_code = CommonUtil.isNull(rMap.get("r_code"));
					String r_msg = CommonUtil.isNull(rMap.get("r_msg"));
					if( !"1".equals(r_code) ){
						rMap.put("r_code","-1");
						rMap.put("r_msgcode","ERROR.01");
						rMap.put("r_msg",r_msg);
//						throw new Exception("Agent [RELOAD] : "+host);
					}else if( !"1".equals(r_msg) ){
						rMap.put("r_code","-1");
						rMap.put("r_msgcode","ERROR.01");
						rMap.put("r_msg",r_msg);
					}else{
						rMap.put("r_msgcode","DEBUG.01");
						rMap.put("r_msg","");
					}
				}
			}
			
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
	}
	
	/* 일괄 변경 반영 */
	public ModelAndView a0502_p(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		String c 	= CommonUtil.isNull(paramMap.get("c"));
		String flag = CommonUtil.isNull(paramMap.get("flag"));

		Map<String, String> rMap 		= new HashMap<String, String>();
		
		if(paramMap.get("host_name").getClass().equals(String.class)){
			/* agent 변경점 전달 */
			String host 		= CommonUtil.isNull(paramMap.get("agt_ip"));
			String call_port 	= CommonUtil.isNull(paramMap.get("agt_call_port"));
			String port	 		= CommonUtil.isNull(paramMap.get("agt_port"));
			
			String req_gb = "SETCONFS";
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("req_gb",req_gb);
			jObj.addProperty("SERVER.HOST",		CommonUtil.isNull(paramMap.get("mgr_ip")));
			jObj.addProperty("SERVER.PORT",		CommonUtil.isNull(paramMap.get("mgr_port")));
			//jObj.addProperty("SERVER.AG.PORT",	CommonUtil.isNull(paramMap.get("server_ag_port")));
			jObj.addProperty("SERVER.AG.PORT",	CommonUtil.isNull(paramMap.get("agt_port")));
			jObj.addProperty("AG.MAX_THREAD",	CommonUtil.isNull(paramMap.get("agt_thread_max")));
			jObj.addProperty("AG.FOR_THREAD",	CommonUtil.isNull(paramMap.get("agt_thread_for")));
			jObj.addProperty("SYSOUT.MAXDAY",	CommonUtil.isNull(paramMap.get("agt_sysout_period")));
			jObj.addProperty("LOG.MAXDAY",		CommonUtil.isNull(paramMap.get("agt_log_period")));
			jObj.addProperty("AGENT.FILE.SIZE",	CommonUtil.isNull(paramMap.get("agt_size_ft")));
			jObj.addProperty("AGENT.PORT",		CommonUtil.isNull(paramMap.get("agt_port_ft")));
			jObj.addProperty("SYSOUT.ERR_ALL",	CommonUtil.isNull(paramMap.get("agt_err_all")));
			
			logger.info("1");
			logger.info("jObj.toString() : " + jObj.toString());
			logger.info("port : " + CommonUtil.isNull(paramMap.get("port")));
			
			try {
				//rMap = new AgentHandler(host,Integer.parseInt(port),req_gb).sendMsg(jObj.toString());
				rMap = new AgentHandler(host,Integer.parseInt(call_port),req_gb).sendMsg(jObj.toString());
			}catch (Exception e) {
				String msg = e.getMessage();
				if(msg.indexOf("Not Connected. : ") > -1) {
					rMap.put("r_code", "-1");
					rMap.put("r_msg", "Not Connected.. : " + host + ":" + call_port);
				}
			}
			/* agent 변경점 전달 */
			
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			String r_msg = CommonUtil.isNull(rMap.get("r_msg"));
			
			if( "1".equals(r_code) ){
				rMap = commonService.dPrcAgentPreview(paramMap);
				r_code = rMap.get("r_code");
//				if( !"1".equals(r_code) ){ 
//					throw new Exception("dPrcAgentPreview [PRC] : " + flag); 
//				}
			}else {
					r_msg = "변경이 적용되지 않았습니다.";
					rMap.put("r_msg", r_msg);
			}
		}else{
			String host_name[] = (String[])paramMap.get("host_name");
			String r_msgs = "";
			
			for(int j=0;j<host_name.length;j++){
				Map<String,Object> m = new HashMap<String,Object>();
				Iterator<String> iter = paramMap.keySet().iterator();
				while(iter.hasNext()){
					String key = iter.next();
					if(paramMap.get(key)!=null){
						if(paramMap.get(key).getClass().equals(String.class)){
							m.put(key,(String)paramMap.get(key));
						}else if(paramMap.get(key).getClass().equals(String[].class)){
							//if(key.equals("hostname")) {
							//	m.put("host_name",((String[])paramMap.get(key))[j]);
							//} else {
								m.put(key,((String[])paramMap.get(key))[j]);
							//}
						}
					}
				}

				/* agent 변경점 전달 */
				String host 		= CommonUtil.isNull(m.get("agt_ip"));
				String call_port 	= CommonUtil.isNull(m.get("agt_call_port"));
				String port 		= CommonUtil.isNull(m.get("agt_port"));
				
				String req_gb 		= "SETCONFS";
				JsonObject jObj 	= new JsonObject();
				
				jObj.addProperty("req_gb",req_gb);
				jObj.addProperty("SERVER.HOST",		CommonUtil.isNull(m.get("mgr_ip")));
				jObj.addProperty("SERVER.PORT",		CommonUtil.isNull(m.get("mgr_port")));
//				jObj.addProperty("SERVER.AG.PORT",	CommonUtil.isNull(m.get("server_ag_port")));
				jObj.addProperty("SERVER.AG.PORT",	CommonUtil.isNull(m.get("agt_port")));
				jObj.addProperty("AG.MAX_THREAD",	CommonUtil.isNull(m.get("agt_thread_max")));
				jObj.addProperty("AG.FOR_THREAD",	CommonUtil.isNull(m.get("agt_thread_for")));
				jObj.addProperty("SYSOUT.MAXDAY",	CommonUtil.isNull(m.get("agt_sysout_period")));
				jObj.addProperty("LOG.MAXDAY",		CommonUtil.isNull(m.get("agt_log_period")));
				jObj.addProperty("FT.SIZE",			CommonUtil.isNull(m.get("agt_size_ft")));
				jObj.addProperty("FT.PORT",			CommonUtil.isNull(m.get("agt_port_ft")));
				jObj.addProperty("SYSOUT.ERR_ALL",	CommonUtil.isNull(m.get("agt_err_all")));
				
				logger.info("2");
				logger.info("jObj.toString() : " + jObj.toString());
				logger.info("port : " + CommonUtil.isNull(paramMap.get("port")));
				
				
				try { rMap = new
						AgentHandler(host,Integer.parseInt(call_port),req_gb).sendMsg(jObj.toString());
					}catch (Exception e) { String msg = e.getMessage();
						if(msg.indexOf("Not Connected. : ") > -1) { rMap.put("r_code", "-1");
							rMap.put("r_msg", "Not Connected.. : " + host + ":" + call_port); 
						} 
					}
				/* agent 변경점 전달 */
				
				String r_code = CommonUtil.isNull(rMap.get("r_code"));
				String r_msg = CommonUtil.isNull(rMap.get("r_msg"));
				
				if( !"1".equals(r_code) ){
//					throw new Exception("Agent [SETCONFS] : "+host);
					r_msgs += r_msg;
					r_msgs += "\n";
				}else{
					rMap = commonService.dPrcAgentPreview(m);
					r_code = rMap.get("r_code");
					if( !"1".equals(r_code) ){ 
//						throw new Exception("dPrcAgentPreview [PRC] : " + flag); 
					}
				}
				rMap.put("r_msg", r_msgs);
			}
		}
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
	}
	/* 일괄 변경 반영 */
	
	public ModelAndView a0501_s(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		ModelAndView output = null;
		output = new ModelAndView("works/A05_USER/job/agentListStatus");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		output.addObject("workMenuList", userService.dGetWorkMenuList(paramMap));
		
		return output;
	}
	
	public ModelAndView a0701(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		
		String layout_gb = CommonUtil.isNull(paramMap.get("layout_gb"));
		output = new ModelAndView("works/"+layout_gb+"/mboard/codeMList");
		
    	return output;
    }

	public ModelAndView a0701_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = mBoardService.dPrcMBoardCodeM(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	public ModelAndView a0702(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		String layout_gb = CommonUtil.isNull(paramMap.get("layout_gb"));
		output = new ModelAndView("works/"+layout_gb+"/mboard/codeBList");
		output.addObject("codeMList",mBoardService.dGetMBoardCodeMList(paramMap));
		
    	return output;
    }

	public ModelAndView a0702_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = mBoardService.dPrcMBoardCodeB(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	public ModelAndView a0801(HttpServletRequest req, HttpServletResponse res)
			throws ServletException, IOException, Exception {
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		Map<String, Object> rMap = new HashMap<String, Object>();

		ModelAndView output = null;

		String layout_gb = CommonUtil.isNull(paramMap.get("layout_gb"));
		output = new ModelAndView("works/" + layout_gb + "/admin/topMenu");

		return output;
	}

	public ModelAndView a0801_p(HttpServletRequest req, HttpServletResponse res)
			throws ServletException, IOException, Exception {
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		Map<String, Object> rMap = new HashMap<String, Object>();

		try {
			rMap = adminService.dPrcTopMenu(paramMap);
		} catch (DefaultServiceException e) {
			rMap = e.getResultMap();

			logger.error("[c:" + c + "][DefaultServiceException] : " + e);
		} catch (Exception e) {
			if ("".equals(CommonUtil.isNull(rMap.get("r_code"))))
				rMap.put("r_code", "-1");
			if ("".equals(CommonUtil.isNull(rMap.get("r_msgcode"))))
				rMap.put("r_msgcode", "ERROR.01");
			if ("".equals(CommonUtil.isNull(rMap.get("r_msg"))))
				rMap.put("r_msg", e.getMessage());

			logger.error("[c:" + c + "][Exception] : " + e);
		}

		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap", rMap);

		return output;

	}

	public ModelAndView a0802(HttpServletRequest req, HttpServletResponse res)
			throws ServletException, IOException, Exception {
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		Map<String, Object> rMap = new HashMap<String, Object>();

		ModelAndView output = null;
		String layout_gb = CommonUtil.isNull(paramMap.get("layout_gb"));
		output = new ModelAndView("works/" + layout_gb + "/admin/subMenu");
//		output.addObject("codeMList", mBoardService.dGetMBoardCodeMList(paramMap));
		output.addObject("topMenuList", adminService.dGetTopMenuList(paramMap));

		return output;
	}

	public ModelAndView a0802_p(HttpServletRequest req, HttpServletResponse res)
			throws ServletException, IOException, Exception {
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		Map<String, Object> rMap = new HashMap<String, Object>();

		try {
			rMap = adminService.dPrcSubMenu(paramMap);
		} catch (DefaultServiceException e) {
			rMap = e.getResultMap();

			logger.error("[c:" + c + "][DefaultServiceException] : " + e);
		} catch (Exception e) {
			if ("".equals(CommonUtil.isNull(rMap.get("r_code"))))
				rMap.put("r_code", "-1");
			if ("".equals(CommonUtil.isNull(rMap.get("r_msgcode"))))
				rMap.put("r_msgcode", "ERROR.01");
			if ("".equals(CommonUtil.isNull(rMap.get("r_msg"))))
				rMap.put("r_msg", e.getMessage());

			logger.error("[c:" + c + "][Exception] : " + e);
		}

		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap", rMap);

		return output;

	}
	
	public ModelAndView a0803(HttpServletRequest req, HttpServletResponse res)
			throws ServletException, IOException, Exception {
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		Map<String, Object> rMap = new HashMap<String, Object>();

		ModelAndView output = null;

		String layout_gb = CommonUtil.isNull(paramMap.get("layout_gb"));
		output = new ModelAndView("works/" + layout_gb + "/admin/systemMenu");

		return output;
	}
	
	public ModelAndView a0803_p(HttpServletRequest req, HttpServletResponse res)
			throws ServletException, IOException, Exception {
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		Map<String, Object> rMap = new HashMap<String, Object>();

		try {
			rMap = adminService.dPrcSystemMenu(paramMap);
		} catch (DefaultServiceException e) {
			rMap = e.getResultMap();

			logger.error("[c:" + c + "][DefaultServiceException] : " + e);
		} catch (Exception e) {
			if ("".equals(CommonUtil.isNull(rMap.get("r_code"))))
				rMap.put("r_code", "-1");
			if ("".equals(CommonUtil.isNull(rMap.get("r_msgcode"))))
				rMap.put("r_msgcode", "ERROR.01");
			if ("".equals(CommonUtil.isNull(rMap.get("r_msg"))))
				rMap.put("r_msg", e.getMessage());

			logger.error("[c:" + c + "][Exception] : " + e);
		}

		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap", rMap);

		return output;

	}
	
	public ModelAndView a0804(HttpServletRequest req, HttpServletResponse res)
			throws ServletException, IOException, Exception {
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		Map<String, Object> rMap = new HashMap<String, Object>();

		ModelAndView output = null;

		String layout_gb = CommonUtil.isNull(paramMap.get("layout_gb"));
		output = new ModelAndView("works/" + layout_gb + "/admin/workMenu");

		return output;
	}
	
	public ModelAndView a0804_p(HttpServletRequest req, HttpServletResponse res)
			throws ServletException, IOException, Exception {
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		Map<String, Object> rMap = new HashMap<String, Object>();

		try {
			rMap = adminService.dPrcWorkMenu(paramMap);
		} catch (DefaultServiceException e) {
			rMap = e.getResultMap();

			logger.error("[c:" + c + "][DefaultServiceException] : " + e);
		} catch (Exception e) {
			if ("".equals(CommonUtil.isNull(rMap.get("r_code"))))
				rMap.put("r_code", "-1");
			if ("".equals(CommonUtil.isNull(rMap.get("r_msgcode"))))
				rMap.put("r_msgcode", "ERROR.01");
			if ("".equals(CommonUtil.isNull(rMap.get("r_msg"))))
				rMap.put("r_msg", e.getMessage());

			logger.error("[c:" + c + "][Exception] : " + e);
		}

		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap", rMap);

		return output;

	}
	
	public ModelAndView a0901(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException, Exception {
		
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		
		String c = CommonUtil.isNull(paramMap.get("c"));
		
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		Map<String, Object> rMap = new HashMap<String, Object>();

		ModelAndView output = null;
		output = new ModelAndView("works/A09/admin/newDayStateChk");

		return output;
	}
	
	public ModelAndView a0901_p(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException, Exception {

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		
		String c = CommonUtil.isNull(paramMap.get("c"));
		
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		Map<String, Object> rMap = new HashMap<String, Object>();

		try {
			// manual : 수동 실행
//			String strFlag =  CommonUtil.isNull(paramMap.get("flag"));
			JobNewDay jobNewDay = new JobNewDay();
			rMap = jobNewDay.JobNewDayCall("manual");
		} catch (Exception e) {
			if ("".equals(CommonUtil.isNull(rMap.get("r_code"))))
				rMap.put("r_code", "-1");
			if ("".equals(CommonUtil.isNull(rMap.get("r_msgcode"))))
				rMap.put("r_msgcode", "ERROR.01");
			if ("".equals(CommonUtil.isNull(rMap.get("r_msg"))))
				rMap.put("r_msg", e.getMessage());

			logger.error("[c:" + c + "][Exception] : " + e);
		}

		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap", rMap);

		return output;

	}
	
	public ModelAndView a0902(HttpServletRequest req, HttpServletResponse res ) throws ServletException, IOException, Exception{
		
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A09/admin/noAuth");
		
		return output;
	}
		
	public ModelAndView a0902_p(HttpServletRequest req, HttpServletResponse res ) throws ServletException, IOException, Exception{
		
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
		rMap = userService.dPrcNoAuth(paramMap);
		}catch(DefaultServiceException e){
		rMap = e.getResultMap();
		
		logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
		if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
		if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
		if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
		
		logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
		return output;
	}
	

	public ModelAndView a1101_n(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		String layout_gb = CommonUtil.isNull(paramMap.get("layout_gb"));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
//		output = new ModelAndView("works/A11/admin/metaDbInfo_new");
		output = new ModelAndView("works/"+layout_gb+"/admin/metaDbInfo_new");
		
    	return output;
    }
	
	public ModelAndView a1101(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		MetaDbBean metaDbDetail = CommonUtil.getMetaDbDetail((String)paramMap.get("s_db_cd"));
		
		String layout_gb = CommonUtil.isNull(paramMap.get("layout_gb"));
		
		ModelAndView output = null;
//		output = new ModelAndView("works/A11/admin/metaDbInfo");
		output = new ModelAndView("works/"+layout_gb+"/admin/metaDbInfo");
		output.addObject("metaDbDetail",metaDbDetail);
		
    	return output;
    }
	
	public ModelAndView a1101_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = metaService.dPrcMetaDb(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	public ModelAndView a1101_connTest(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		Connection conn = null;
		try{
			conn = DbUtil.getConnection(
										CommonUtil.isNull(paramMap.get("db_gb"))
										, CommonUtil.isNull(paramMap.get("db_url"))
										, Integer.parseInt(CommonUtil.isNull(paramMap.get("db_port")) )
										, CommonUtil.isNull(paramMap.get("db_inst"))
										, CommonUtil.isNull(paramMap.get("db_user_id"))
										, CommonUtil.toRsaDec(req,CommonUtil.isNull(paramMap.get("db_user_pw"))) 
										, ""
										);
			
			rMap.put("r_code","1");
			rMap.put("r_msgcode","DEBUG.14");
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.24");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}finally{
			if(conn!=null) {try{conn.close();conn=null;}catch(Exception e){}}
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	public ModelAndView a1201(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		String layout_gb = CommonUtil.isNull(paramMap.get("layout_gb"));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
//		output = new ModelAndView("works/A11/admin/dynSql");
		output = new ModelAndView("works/"+layout_gb+"/admin/dynSql");
		
    	return output;
    }

	public ModelAndView a1201_excel(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		
    	return output;
    }
	
	public ModelAndView a2101(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A21/admin/kmList");
		
    	return output;
    }

	public ModelAndView a2101_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = jobService.dPrcKMScript(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView a2101_bv(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = jobService.dPrcKMScriptBv(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView a2101_excel(HttpServletRequest req, HttpServletResponse res ) 
											throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("kmList", jobService.dGetKMList(paramMap));
		return output;
	}
	
	public ModelAndView a2101_excel_sample(HttpServletRequest req, HttpServletResponse res ) 
											throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		return output;
	}

	public ModelAndView a2101_excel_import(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParametersMulti(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = jobService.getExcelKMList(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}

	public ModelAndView a2201(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A22/admin/drFlowDefList");
		
    	return output;
    }

	public ModelAndView a2201_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		try{
			rMap = jobService.dPrcDrFlow(paramMap);
			
			if("fl_act".equals(flag)){
				String order_ymd = CommonUtil.isNull(paramMap.get("order_ymd"));
				String fl_id = CommonUtil.isNull(paramMap.get("fl_id"));
				com.ghayoun.site.Site.getInstance().drFlowAlert(order_ymd, fl_id);
			}
			
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	public ModelAndView a2202(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A22/admin/drFlowActList");
		
    	return output;
    }

	public ModelAndView a2202_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			rMap = jobService.dPrcDrFlow(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
	}
	
	//보고서 사용자로그인이력
	public ModelAndView a1301(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A13/report/userLoginList");
		
		return output;
		}
	
	public ModelAndView a1301_excel(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		
		return output;
	}
	
	//보고서 사용자목록 
	public ModelAndView a1302(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A13/report/userList");
		
		
		return output;
	}
	
	public ModelAndView a1302_excel(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("customCodeList", commonService.dGetCustomCodeList(paramMap));
		
		
		return output;
	}
	
	//보고서 결재문서 
	public ModelAndView a1303(HttpServletRequest req, HttpServletResponse res ) 
									throws ServletException, IOException, Exception{
	Map<String, Object> paramMap = CommonUtil.collectParameters(req);
	String c = CommonUtil.isNull(paramMap.get("c"));
	paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
	paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
	paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
	
	
	Map<String, Object> rMap 	= new HashMap<String, Object>();
	
	ModelAndView output = null;
	output = new ModelAndView("works/A13/report/approvalDocList");
	
	return output;
	
	}
	
	public ModelAndView a1303_excel(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		
		return output;
	}
	
	//작업별 권한 현황 
	public ModelAndView a1304(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A13/report/customCodeList");
		
		output.addObject("groupList",commonService.dGetGroupList(paramMap));
		output.addObject("deptList",commonService.dGetDeptList(paramMap));
		
		return output;
	}
	
	public ModelAndView a1304_excel(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		
		return output;
	}
	public ModelAndView a1401(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A14/admin/cronTabList");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
		return output;
	}
	
	public ModelAndView a1401_p(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try {
			// manual : 수동 실행
//				String strFlag =  CommonUtil.isNull(paramMap.get("flag"));
			CrontabInfo crontab = new CrontabInfo();
			crontab.cronTabCall();
			
//				rMap = jobNewDay.JobNewDayCall("manual");
		} catch (Exception e) {
			if ("".equals(CommonUtil.isNull(rMap.get("r_code"))))
				rMap.put("r_code", "-1");
			if ("".equals(CommonUtil.isNull(rMap.get("r_msgcode"))))
				rMap.put("r_msgcode", "ERROR.01");
			if ("".equals(CommonUtil.isNull(rMap.get("r_msg"))))
				rMap.put("r_msg", e.getMessage());

			logger.error("[c:" + c + "][Exception] : " + e);
		}

		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap", rMap);

		return output;
	}
	
	public ModelAndView a1401_cronjob_import(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParametersMulti(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		try{
			
			rMap = jobService.getCronDefJobList(paramMap);
			
			List<Map> mExList 		= (List<Map>) rMap.get("mExList");
			List<Map> mExErrorList	= (List<Map>) rMap.get("mExErrorList");
			int insCnt				= mExList.size();
			int errCnt				= mExErrorList.size();
			String r_msg			= CommonUtil.isNull(rMap.get("r_msg"));
			String r_msg_1			= CommonUtil.isNull(rMap.get("r_msg_1"));
			
			int errCnt2 = errCnt;
			int insCnt2 = insCnt;
			
			for(int i = 0; i < mExList.size(); i++) {
				Map<String,Object> eMap = mExList.get(i);
				try {
					jobService.dPrcDefJob(eMap);
				}catch(DefaultServiceException e){
					logger.error("[c:"+c+"][DefaultServiceException1111] : " + e);
					int errNum	= Integer.parseInt(CommonUtil.isNull(mExList.get(i).get("num"), "0"));
					int exNum	= 0;
					for(int j = 0; j < mExErrorList.size(); j++) {
						exNum = Integer.parseInt(CommonUtil.isNull(mExErrorList.get(j).get("num"), "0"));
						if(errNum < exNum) {
							mExErrorList.add(j, mExList.get(i));
							r_msg = r_msg.replaceFirst(exNum + "행", errNum + "행," + exNum + "행");
							break;
						}
					}
					if(errNum > exNum) {
						mExErrorList.add(mExList.get(i));
						r_msg = r_msg.replaceFirst(exNum + "행", exNum + "행," + errNum + "행");
					}
					insCnt2--;
					errCnt2++;
				}
			}
			
			r_msg = r_msg.replaceFirst(insCnt + "개가 등록되었", insCnt2 + "개가 등록되었");
			r_msg = r_msg.replaceFirst(errCnt + "개가 등록되지", errCnt2 + "개가 등록되지");
			rMap.put("mExErrorList",	mExErrorList);
			rMap.put("r_msg",			r_msg);
			rMap.put("r_msg_1",			r_msg_1);
			
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
		
		}
	
	public ModelAndView a1401_excel(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		return output;
	}
	//popup
	
	public ModelAndView popUdtPw(HttpServletRequest req, HttpServletResponse res ) 
							throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/user/userPw");
		
		return output;
	}

	public ModelAndView popDashBoard(HttpServletRequest req, HttpServletResponse res ) 
							throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popDashBoard");
		
		return output;
	}
	
	public ModelAndView popJobVerHis(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popJobVerHis");
		
    	return output;
    }
	
	public ModelAndView popDefJobW(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popDefJobM");
		output.addObject("groupList",commonService.dGetGroupList(paramMap));
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		output.addObject("topMenuList", userService.dGetTopMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView popDefJobM(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popDefJobM");
		output.addObject("groupList",commonService.dGetGroupList(paramMap));
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		output.addObject("topMenuList", userService.dGetTopMenuList(paramMap));
		
    	return output;
    }
	
	public ModelAndView popDefJobCron(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popDefJobCron");
		output.addObject("groupList",commonService.dGetGroupList(paramMap));
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		output.addObject("topMenuList", userService.dGetTopMenuList(paramMap));
		
		return output;
	}

	public ModelAndView popDefJobS(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popDefJobS");
		
    	return output;
    }
	
	public ModelAndView popDefJobV(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popDefJobV");
		
		return output;
	}

	public ModelAndView popDefJobV_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String[] aGrp = null;
		String addUrl = "";
		List<CommonBean> applList = null;
		List<CommonBean> nodeList = null;
		List<CommonBean> applTypeList = null;
		List<Map<String,String>> calYList = null;
		
		aGrp = CommonUtil.getMessage("CTM.GB").split(",");
		addUrl = "_ctm";
		
		applList = CommonUtil.getCustomCodeAndList("CTM_JOB_WORK"
					,new String[]{"s_use_yn"}
					,new String[]{"Y"}
		);
		nodeList = CommonUtil.getCustomCodeAndList("CTM_CMD_NODE"
					,new String[]{"s_use_yn","s_c_etc_5"}
					,new String[]{"Y",CommonUtil.isNull(paramMap.get("s_data_center"))}
		);
		applTypeList = CommonUtil.getCustomCodeAndList("CTM_APPL_FT"
					,new String[]{"s_use_yn"}
					,new String[]{"Y"}
		);
		calYList = CtmEmDb.getInstance().getCalYList(paramMap.get("s_data_center").toString());
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popDefJobV_ctm");
		output.addObject("ja_appl", JSONArray.fromObject(applList));
		output.addObject("ja_node", JSONArray.fromObject(nodeList));
		output.addObject("ja_cal", JSONArray.fromObject(calYList));
		output.addObject("ja_appl_type", JSONArray.fromObject(applTypeList));
		
    	return output;
    }

	public ModelAndView popActJobM(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popActJobM");
		
    	return output;
    }

	public ModelAndView popActJobS(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popActJobS");
		
    	return output;
    }

	public ModelAndView popActJobHisS(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popActJobHisS");
		
    	return output;
    }

	public ModelAndView popActJobV_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popActJobV_ctm");
		
    	return output;
    }

	public ModelAndView popActJobLog(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popActJobLog");
		
    	return output;
    }

	public ModelAndView popActJobLog_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popActJobLog_ctm");
		
    	return output;
    }

	public ModelAndView popActJobHis(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popActJobHis");
		
    	return output;
    }

	public ModelAndView popActJobHis_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popActJobHis_ctm");
		
    	return output;
    }

	public ModelAndView popActJobWhy_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popActJobWhy_ctm");
		
    	return output;
    }

	public ModelAndView popActJobSysout(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popActJobSysout");
		
    	return output;
    }

	public ModelAndView popActJobSysout_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popActJobSysout_ctm");
		
    	return output;
    }

	public ModelAndView popActJobSysout_input(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, String> rMap 	= new HashMap<String, String>();
		
		try{
			String order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
			String job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String run_cnt = CommonUtil.isNull(paramMap.get("s_run_cnt"),"0");
			String str_input = CommonUtil.isNull(paramMap.get("s_input"));
			
			String cmd_node_r = CommonUtil.isNull(paramMap.get("s_cmd_node_r"));
			
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",cmd_node_r);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(),"0");
			
			String req_gb = "INPUT";
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb",req_gb);
			jObj.addProperty("order_ymd",order_ymd);
			jObj.addProperty("job_id",job_id);
			jObj.addProperty("run_cnt",run_cnt);
			jObj.addProperty("str_input",CommonUtil.toCrypEnc(CommonUtil.toHtmlDec(str_input)));
			
			rMap = new AgentHandler(host,Integer.parseInt(port),req_gb).sendMsg(jObj.toString());
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			String r_msg = CommonUtil.isNull(rMap.get("r_msg"));
			if( !"1".equals(r_code) ){
				throw new Exception("Agent [INPUT] Error: "+host);
			}else if( !"1".equals(r_msg) ){
				rMap.put("r_code","-1");
				rMap.put("r_msgcode","ERROR.01");
				rMap.put("r_msg",r_msg);
			}else{
				rMap.put("r_msgcode","DEBUG.01");
				rMap.put("r_msg","");
			}
			
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
    	return output;
    	
    }
	
	public ModelAndView popActJobCompareAll(HttpServletRequest req, HttpServletResponse res ) 
				throws ServletException, IOException, Exception{
	Map<String, Object> paramMap = CommonUtil.collectParameters(req);
	String c = CommonUtil.isNull(paramMap.get("c"));
	paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
	paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
	paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
	
	
	Map<String, Object> rMap 	= new HashMap<String, Object>();
	
	ModelAndView output = null;
	output = new ModelAndView("works/P/pop/popActJobCompareAll");
	
	return output;
	}
	
	public ModelAndView popActJobCompare(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popActJobCompare");
		
    	return output;
    }

	public ModelAndView popActJobCompareDate(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popActJobCompareDate");
		
    	return output;
    }

	public ModelAndView popJobFileout(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popJobFileout");
		
    	return output;
    }

	public ModelAndView popDefJobGraph(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		
		output = new ModelAndView("works/P/job/defJobGraph");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		output.addObject("topMenuList", userService.dGetTopMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView popActJobGraph(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/job/actJobGraph");
		
    	return output;
    }

	public ModelAndView popPlanDef(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/job/planDef");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		output.addObject("topMenuList", userService.dGetTopMenuList(paramMap));
		
    	return output;
    }

	public ModelAndView popDefShCompare(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popDefShCompare");
		
    	return output;
    }

	public ModelAndView popActJobErr(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popActJobErr");
		
    	return output;
    }

	public ModelAndView popDefJobForecast_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popDefJobForecast_ctm");
		
    	return output;
    }
	
	public ModelAndView popDefJobM_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String[] aGrp = null;
		String addUrl = "";
		List<CommonBean> applList = null;
		List<CommonBean> nodeList = null;
		List<CommonBean> applTypeList = null;
		List<Map<String,String>> calYList = null;
		
		aGrp = CommonUtil.getMessage("CTM.GB").split(",");
		addUrl = "_ctm";
		
		applList = CommonUtil.getCustomCodeAndList("CTM_JOB_WORK"
					,new String[]{"s_use_yn"}
					,new String[]{"Y"}
		);
		nodeList = CommonUtil.getCustomCodeAndList("CTM_CMD_NODE"
					,new String[]{"s_use_yn","s_c_etc_5"}
					,new String[]{"Y",CommonUtil.isNull(paramMap.get("s_data_center"))}
		);
		applTypeList = CommonUtil.getCustomCodeAndList("CTM_APPL_FT"
					,new String[]{"s_use_yn"}
					,new String[]{"Y"}
		);
		calYList = CtmEmDb.getInstance().getCalYList(paramMap.get("s_data_center").toString());
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popDefJobM_ctm");
		output.addObject("ja_appl", JSONArray.fromObject(applList));
		output.addObject("ja_node", JSONArray.fromObject(nodeList));
		output.addObject("ja_cal", JSONArray.fromObject(calYList));
		output.addObject("ja_appl_type", JSONArray.fromObject(applTypeList));
		
		return output;
	}
	
	public ModelAndView popDefJobM_ctm_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap = new HashMap<String, Object>();
		
		try{
			rMap = commonService.dPrcCtmJobDef(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
		
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
		return output;
	}

	public ModelAndView popCtmJobInfoVer(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popCtmJobInfoVer");
		
    	return output;
    }

	public ModelAndView popBoard(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/mboard/mbDetail");
		
		output.addObject("bCodeDetail",mBoardService.dGetMBoardCodeBList(paramMap).get(0));
		
    	return output;
    }
	
	public ModelAndView popActJobM_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String[] aGrp = null;
		String addUrl = "";
		List<CommonBean> applList = null;
		List<CommonBean> nodeList = null;
		List<CommonBean> applTypeList = null;
		List<Map<String,String>> calYList = null;
		
		aGrp = CommonUtil.getMessage("CTM.GB").split(",");
		addUrl = "_ctm";
		
		applList = CommonUtil.getCustomCodeAndList("CTM_JOB_WORK"
					,new String[]{"s_use_yn"}
					,new String[]{"Y"}
		);
		nodeList = CommonUtil.getCustomCodeAndList("CTM_CMD_NODE"
					,new String[]{"s_use_yn","s_c_etc_5"}
					,new String[]{"Y",CommonUtil.isNull(paramMap.get("s_data_center"))}
		);
		applTypeList = CommonUtil.getCustomCodeAndList("CTM_APPL_FT"
					,new String[]{"s_use_yn"}
					,new String[]{"Y"}
		);
		calYList = CtmEmDb.getInstance().getCalYList(paramMap.get("s_data_center").toString());
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popActJobM_ctm");
		output.addObject("ja_appl", JSONArray.fromObject(applList));
		output.addObject("ja_node", JSONArray.fromObject(nodeList));
		output.addObject("ja_cal", JSONArray.fromObject(calYList));
		output.addObject("ja_appl_type", JSONArray.fromObject(applTypeList));
		
		return output;
	}
	
	public ModelAndView popActJobM_ctm_p(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap = new HashMap<String, Object>();
		
		try{
			rMap = commonService.dPrcCtmDocUdt(paramMap);
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
		return output;
	}
	
	public ModelAndView popLkJob(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		String order_ymd 	= CommonUtil.isNull(paramMap.get("s_order_ymd"));
		
		List jobList = null;
		// CTM-OutCond 구하기
		if ( order_ymd.equals("") ) {
			jobList = jobService.dGetDefJobList(paramMap);
		} else {
			jobList = jobService.dGetActJobList(paramMap);
		}
		
		String strCtmCondNm = "";
		
		if ( jobList != null ) {
			for( int i=0; i<jobList.size(); i++ ){
				JobBean bean = (JobBean) jobList.get(i);
				strCtmCondNm = CommonUtil.isNull(bean.getCtm_cond_nm());
			}
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popLkJob");
		output.addObject("s_ctm_cond_nm", strCtmCondNm);
		
    	return output;
    }

	public ModelAndView popLkJob_ctm(HttpServletRequest req, HttpServletResponse res ) 
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popLkJob_ctm");
		
    	return output;
    }
	
	public ModelAndView popChkSysNode(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popChkSysNode");
		
		return output;
	}
	
	public ModelAndView popGroupAg(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
//		output.addObject("bCodeDetail",mBoardService.dGetMBoardCodeBList(paramMap).get(0));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popGroupAg");
		
		return output;
	}
	
	public ModelAndView popGroupServerList(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popGroupServerList");
		
		return output;
	}
	
	public ModelAndView popApprSmsList(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popApprSmsList");
		
		return output;
	}
	
	public ModelAndView popActSmsList(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popActSmsList");
		
		return output;
	}
	
	public ModelAndView prcUserMsg(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			UserService userService = (UserService)CommonUtil.getSpringBean("userService");
						
			Map<String, Object> pMap = new HashMap<String, Object>();
			pMap.put("flag", "ins");
			pMap.put("user_msg", CommonUtil.toHtmlEnc(CommonUtil.isNull(paramMap.get("msg"))));
			pMap.put("ss_user_cd", CommonUtil.isNull(paramMap.get("ss_user_cd")));
			pMap.put("ss_user_ip", CommonUtil.isNull(paramMap.get("ss_user_ip")));
			
			List<Map<String,Object>> paramMapList = CommonUtil.getParamMapList("user_cd", paramMap);
			
			for(int i=0;i<paramMapList.size();i++){
				Map<String,Object> mTmp = paramMapList.get(i);
				pMap.put("user_cd", CommonUtil.isNull(mTmp.get("user_cd")));
				
				rMap = userService.dPrcUserMsgPrc(pMap);
			}
			
			
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
		
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
		return output;
		
	}
	
	public ModelAndView prcGrpMsg(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		List userList = new ArrayList();
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			UserService userService = (UserService)CommonUtil.getSpringBean("userService");
						
			Map<String, Object> pMap = new HashMap<String, Object>();
			pMap.put("flag", "ins");
			pMap.put("user_msg", CommonUtil.toHtmlEnc(CommonUtil.isNull(paramMap.get("msg"))));
			pMap.put("ss_user_cd", CommonUtil.isNull(paramMap.get("ss_user_cd")));
			pMap.put("ss_user_ip", CommonUtil.isNull(paramMap.get("ss_user_ip")));
			
			paramMap.put("s_group_cd", CommonUtil.isNull(paramMap.get("group_cd")));
			List<Map<String,Object>> paramMapList = CommonUtil.getParamMapList("group_cd", paramMap);
			
			for(int i=0;i<paramMapList.size();i++){
				
				Map<String,Object> mTmp = paramMapList.get(i);
				userList = userService.dGetUserList(mTmp);
				
				for(int j=0; j<userList.size(); j++) {
					UserBean bean = (UserBean) userList.get(j);
					pMap.put("user_cd", CommonUtil.isNull(bean.getUser_cd()));
					rMap = userService.dPrcUserMsgPrc(pMap);
				}
			}
			
			
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
		
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
		return output;
		
	}
	
	public ModelAndView popFileTrans(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException, Exception{
		
		String toGo = "works/C81/attach/attachSerTransfer";
		logger.debug(toGo);
		
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		
		paramMap.put("ss_user_ip", 	CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", 	CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("s_user_cd", 	CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("DEPT_CD", 	CommonUtil.isNull(req.getSession().getAttribute("SS_DEPT_CD")));
		
		String remote_loc 	= CommonUtil.isNull(paramMap.get("remote_loc"));
		String current_loc 	= CommonUtil.isNull(paramMap.get("current_loc"));
		String file_seq 	= CommonUtil.isNull(paramMap.get("FILE_SEQ"));
		String target 		= CommonUtil.isNull(paramMap.get("target"));
		
		paramMap.put("remote_loc", 	remote_loc);
		paramMap.put("current_loc", current_loc);
		paramMap.put("USER_CD", 	CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		
		//결재선
		paramMap.put("s_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		List<ApprovalLineBean> list2 = docService.dGetApprovalLineConfList(paramMap); 
		if(list2 == null || list2.size() == 0){
			
			paramMap.put("flag", "ins");
			paramMap.put("approval_line_cd", "");
			paramMap.put("approval_line_nm", "aaa");
			paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
			//paramMap.put("ss_user_cd", "abcdef");
			paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
			docService.dPrcApprovalLineConf(paramMap);
		}
		
		//결재선중 작은 값을 가져온다.
		paramMap.put("USER_CD", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		//String approval_cd = docService.getApprovalLineCd(paramMap);
	
		String max_file_size 		= CommonUtil.getMessage("MAX.FILE.SIZE");
		String tot_max_file_size 	= CommonUtil.getMessage("TOT.MAX.FILE.SIZE");
		String max_file_cnt 		= CommonUtil.getMessage("MAX.FILE.CNT");
		String ex_file_property 	= CommonUtil.getMessage("EX.FILE.PROPERTY");
		
		String[] gb 	= null;
		String gb_nm 	= "";
		String gb_cd 	= CommonUtil.getMessage("SERVER.GB");
		gb 				= CommonUtil.getMessage("SERVER.GB").split(",");
		
		for(int i=0;i<gb.length;i++){
			if(i== gb.length-1){
				gb_nm += CommonUtil.getMessage("SERVER.GB."+gb[i]);
			}else{
				gb_nm += CommonUtil.getMessage("SERVER.GB."+gb[i])+",";
			}
		}
		
		List<ServerBean> bean_list = null;
		
		ModelAndView output = null;
		output = new ModelAndView(toGo);
		output.addObject("UserDetailList", userService.dGetUserDetailList(paramMap));
		output.addObject("UserGroupDetailList", userService.dGetUserGroupDetailList(paramMap));
		
		//output.addObject("approval_line_cd", approval_cd);
		output.addObject("max_file_size", 		max_file_size);
		output.addObject("tot_max_file_size", 	tot_max_file_size);
		output.addObject("max_file_cnt", 		max_file_cnt);
		output.addObject("ex_file_property", 	ex_file_property);
		output.addObject("GB_CD", 				gb_cd);
		output.addObject("GB_NM", 				gb_nm);
		
		if(!file_seq.equals("")){
			bean_list = attachService.getServerConnectInfo(paramMap);
			if(bean_list.size() > 0){
				output.addObject("TITLE", 			bean_list.get(0).getTitle());
				output.addObject("SEND_NM", 		bean_list.get(0).getSend_nm());
				output.addObject("SEND_CD", 		bean_list.get(0).getSend_cd());
				output.addObject("SEND_IP", 		bean_list.get(0).getSend_ip());
				output.addObject("SEND_ID", 		bean_list.get(0).getSend_id());
				output.addObject("SEND_PW", 		bean_list.get(0).getSend_pw());
				output.addObject("SEND_PORT", 		bean_list.get(0).getSend_port());
				output.addObject("SEND_SER_DIR", 	bean_list.get(0).getSend_ser_dir());
				output.addObject("RECEVIE_NM", 		bean_list.get(0).getRecevie_nm());
				output.addObject("RECEVIE_CD", 		bean_list.get(0).getRecevie_cd());
				output.addObject("RECEVIE_IP", 		bean_list.get(0).getRecevie_ip());
				output.addObject("RECEVIE_ID", 		bean_list.get(0).getRecevie_id());
				output.addObject("RECEVIE_PW", 		bean_list.get(0).getRecevie_pw());
				output.addObject("RECEVIE_PORT", 	bean_list.get(0).getRecevie_port());
				output.addObject("RECEVIE_SER_DIR", bean_list.get(0).getRecevie_ser_dir());
			}
		}
		
		return output;
	}
	
public ModelAndView popFileManage(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException, Exception{
		
		String toGo = "works/C81/attach/attachFileManage";
		logger.debug(toGo);
		
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		
		paramMap.put("ss_user_ip", 	CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", 	CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("s_user_cd", 	CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("DEPT_CD", 	CommonUtil.isNull(req.getSession().getAttribute("SS_DEPT_CD")));
		
		String remote_loc 	= CommonUtil.isNull(paramMap.get("remote_loc"));
		String current_loc 	= CommonUtil.isNull(paramMap.get("current_loc"));
		String file_seq 	= CommonUtil.isNull(paramMap.get("FILE_SEQ"));
		String target 		= CommonUtil.isNull(paramMap.get("target"));
		
		paramMap.put("remote_loc", 	remote_loc);
		paramMap.put("current_loc", current_loc);
		paramMap.put("USER_CD", 	CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		
		//결재선
		paramMap.put("s_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		List<ApprovalLineBean> list2 = docService.dGetApprovalLineConfList(paramMap); 
		if(list2 == null || list2.size() == 0){
			
			paramMap.put("flag", "ins");
			paramMap.put("approval_line_cd", "");
			paramMap.put("approval_line_nm", "aaa");
			paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
			paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
			docService.dPrcApprovalLineConf(paramMap);
		}
		
		//결재선중 작은 값을 가져온다.
		paramMap.put("USER_CD", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
	
		String max_file_size 		= CommonUtil.getMessage("MAX.FILE.SIZE");
		String tot_max_file_size 	= CommonUtil.getMessage("TOT.MAX.FILE.SIZE");
		String max_file_cnt 		= CommonUtil.getMessage("MAX.FILE.CNT");
		String ex_file_property 	= CommonUtil.getMessage("EX.FILE.PROPERTY");
		
		String[] gb 	= null;
		String gb_nm 	= "";
		String gb_cd 	= CommonUtil.getMessage("SERVER.GB");
		gb 				= CommonUtil.getMessage("SERVER.GB").split(",");
		
		for(int i=0;i<gb.length;i++){
			if(i== gb.length-1){
				gb_nm += CommonUtil.getMessage("SERVER.GB."+gb[i]);
			}else{
				gb_nm += CommonUtil.getMessage("SERVER.GB."+gb[i])+",";
			}
		}
		
		List<ServerBean> bean_list = null;
		
		ModelAndView output = null;
		output = new ModelAndView(toGo);
		output.addObject("UserDetailList", userService.dGetUserDetailList(paramMap));
		output.addObject("UserGroupDetailList", userService.dGetUserGroupDetailList(paramMap));
		
		//output.addObject("approval_line_cd", approval_cd);
		output.addObject("max_file_size", 		max_file_size);
		output.addObject("tot_max_file_size", 	tot_max_file_size);
		output.addObject("max_file_cnt", 		max_file_cnt);
		output.addObject("ex_file_property", 	ex_file_property);
		output.addObject("GB_CD", 				gb_cd);
		output.addObject("GB_NM", 				gb_nm);
		
		logger.debug("paramMap :  " + paramMap);
		
		if(!file_seq.equals("")){
			bean_list = attachService.getServerConnectInfo(paramMap);
			if(bean_list.size() > 0){
				output.addObject("TITLE", 			bean_list.get(0).getTitle());
				output.addObject("SEND_NM", 		bean_list.get(0).getSend_nm());
				output.addObject("SEND_CD", 		bean_list.get(0).getSend_cd());
				output.addObject("SEND_IP", 		bean_list.get(0).getSend_ip());
				output.addObject("SEND_ID", 		bean_list.get(0).getSend_id());
				output.addObject("SEND_PW", 		bean_list.get(0).getSend_pw());
				output.addObject("SEND_PORT", 		bean_list.get(0).getSend_port());
				output.addObject("SEND_SER_DIR", 	bean_list.get(0).getSend_ser_dir());
				output.addObject("RECEVIE_NM", 		bean_list.get(0).getRecevie_nm());
				output.addObject("RECEVIE_CD", 		bean_list.get(0).getRecevie_cd());
				output.addObject("RECEVIE_IP", 		bean_list.get(0).getRecevie_ip());
				output.addObject("RECEVIE_ID", 		bean_list.get(0).getRecevie_id());
				output.addObject("RECEVIE_PW", 		bean_list.get(0).getRecevie_pw());
				output.addObject("RECEVIE_PORT", 	bean_list.get(0).getRecevie_port());
				output.addObject("RECEVIE_SER_DIR", bean_list.get(0).getRecevie_ser_dir());
			}
		}
		
		return output;
	}
	
	@SuppressWarnings("unchecked")
	public ModelAndView prcPopFileTrans(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException, Exception{
		
		String toGo = "works/result";
		logger.debug(toGo);
		
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String proc = CommonUtil.isNull(paramMap.get("PROC")); // <<<<<<<<<<< 파일 처리 분기 >>>>>>>>>>>
		String c = CommonUtil.isNull(paramMap.get("c"));
		String trans_gb = CommonUtil.isNull(paramMap.get("TRANS_GB"));

		logger.debug("proc:"+proc);
		logger.debug("c:"+c);
		logger.debug("trans_gb:"+trans_gb);
		
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		
		Map<String, String> map = null;
		try{
			
			if(proc.equals("FILEDEL")){
				map = attachService.setOneFileDel(paramMap, req);
			}
			else if(proc.equals("FILEDELALL")){
				
				String file_seq = CommonUtil.isNull(paramMap.get("FILE_SEQ"));
				String file_sort = CommonUtil.isNull(paramMap.get("FILE_SORT"));
				
				String[] arr_file_seq = file_seq.split("[|]");
				String[] arr_file_sort = file_sort.split("[|]");
								
				for(int i=0;i<arr_file_seq.length;i++){
					
					paramMap.put("FILE_SEQ", CommonUtil.isNull(arr_file_seq[i]));
					paramMap.put("FILE_SORT", CommonUtil.isNull(arr_file_sort[i]));
										
					map = attachService.setOneFileDelAll(paramMap, req);	
				}
				
			}
			else if(proc.equals("TRANS_UPDATE")){ //vidtem 결재요청 버튼
				String cusCnt = Config.getString("cusinfo.cusinfomincnt");
				
				map = attachService.setAttachTransStatusUpdate(paramMap);
				
				BatchIscanProc iscanProc = new BatchIscanProc();
				iscanProc.executeIscanProc(paramMap);
				
				map = new HashMap<String, String>();
				//String file_seq = CommonUtil.isNull(map.get("FILE_SEQ"));
				
				//paramMap.put("FILE_SEQ", file_seq);
				String imp_ter_yn = "N";
				String cusinfo_detect_yn = "N";
				if(trans_gb.equals("02")){
					paramMap.put("USER_CD", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
					//String imp_ter = userService.getUserImportantTer(paramMap);
					//imp_ter = CommonUtil.isNull(imp_ter);
					//if(imp_ter.equals(CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")))){
						//imp_ter_yn = "Y";
					//}
					
					int cusinfo_detect_cnt = iscanService.getFileCusinfoDetectCnt(paramMap); 
					if(cusinfo_detect_cnt > Integer.parseInt(cusCnt)){
						cusinfo_detect_yn = "Y";
					}
										
					if(imp_ter_yn.equals("N") && cusinfo_detect_yn.equals("N") ){
						paramMap.put("APPROVAL_STATE", "02");
						attachService.setfileApprovalStateUpdate(paramMap);
					}
				}
							
				//map = new HashMap<String, String>();
				map.put("PROC", 				proc);
				map.put("IMP_TER_YN", 			imp_ter_yn);
				map.put("CUSINFO_DETECT_YN", 	cusinfo_detect_yn);
				map.put("TRANS_GB", 			CommonUtil.isNull(paramMap.get("TRANS_GB")));
				map.put("r_code", 				"1");
				map.put("r_msgcode", 			"DEBUG.01");
			}
			else if(proc.equals("APPROVAL")){ //vidtem 상신 버튼
				
				try{
					map = docService.dPrcDoc(paramMap);
					
					String r_out = CommonUtil.isNull(map.get("r_out"));
					String r_code = CommonUtil.isNull(map.get("r_code"));
					String doc_state = CommonUtil.isNull(paramMap.get("doc_state"));

					if(r_code.equals("1") && !r_out.equals("")){
						if(doc_state.equals("01")){
							paramMap.put("DOC_CD", r_out);
							
							String approval_user_id = "";
							
							/*
							List<ApprovalLineBean> approval_info = docService.getApprovalLineNext(paramMap);
							if(approval_info.size() > 0){
								for(int i=0;i<approval_info.size();i++){
									ApprovalLineBean bean = approval_info.get(i);
									
									String approval_state = CommonUtil.isNull(bean.getApproval_state());
									approval_user_id = CommonUtil.isNull(bean.getUser_id());
									
									if(approval_state.equals("03") || approval_state.equals("04")){
										break;
									}else if(approval_state.equals("02")){
										continue;
									}else if(approval_state.equals("01")){
										break;
									}
								}	
							}
							*/							
						}
					}
					
					map.put("PROC", proc);
					map.put("TRANS_GB", CommonUtil.isNull(paramMap.get("TRANS_GB")));
				}catch(DefaultServiceException e){
					map = e.getResultMap();
				}catch(Exception e){
					if("".equals(CommonUtil.isNull(map.get("r_code")))) map.put("r_code","-1");
					if("".equals(CommonUtil.isNull(map.get("r_msgcode")))) map.put("r_msgcode","ERROR.01");
					if("".equals(CommonUtil.isNull(map.get("r_msg")))) map.put("r_msg",e.getMessage());
					
					logger.error("[c:"+c+"][Exception] : " , e);
				}
			}
			else if(proc.equals("TRANS_RESERVE")){
				map = attachService.setFileTransReserveInsert(paramMap);
				map.put("PROC", proc);
			}
			else if(proc.equals("TRANS_RESERVE_DEL")){
				map = attachService.setFileTransReserveDelete(paramMap);
				map.put("PROC", proc);
			}
			else{ //vidtem 서버에서 미리 download : proc->INS
				map = attachService.setFileTransferApp(paramMap, req); 
			}
		}catch(Exception e){
			e.getMessage();
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",map);
		
		return output;
	}
	
	// 전송추가시 처리
	@RequestMapping(value = "/works.do", params = "c=c2002_p", method = RequestMethod.POST)
	@ResponseBody
	public ModelAndView c2002_p(HttpServletRequest req, HttpServletResponse res, AttachBean attach) throws ServletException, IOException, Exception{
		String toGo = "works/result";
		logger.debug(toGo);
		
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String proc = CommonUtil.isNull(paramMap.get("PROC"));
		
		Map<String, String> map = null;
		try{
			if(proc.equals("DEL")){
				map = attachService.setFileDel(paramMap, req);
			}
			else if(proc.equals("FILEDEL")){
				map = attachService.setOneFileDel(paramMap, req);
			}
			else{  //vidtem 전송추가
				
				int cnt = 0;
				String target = CommonUtil.isNull(paramMap.get("target"));
				if(proc.equals("INS")) {
					String currentPath1 = CommonUtil.isNull(paramMap.get("remote_dir1"));
					String currentPath2 = CommonUtil.isNull(paramMap.get("remote_dir2"));
	
				    List<AttachBean> allowed = null;
					try {
						System.out.println("paramMap : " + paramMap);
						paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
						paramMap.put("agent_nm", CommonUtil.isNull(paramMap.get("recevie_cd")));
						allowed = CommonUtil.fetchAllowedDirs(paramMap);
					} catch (Exception e) {
						// TODO Auto-generated catch block
						e.printStackTrace();
					}
					if(!target.equals("00")) {
					    if (!CommonUtil.isAllowedPath(currentPath1, allowed)) {
					        Map<String,String> emap = new HashMap<>();
					        emap.put("r_code","-1");
					        emap.put("r_msg","허용되지 않은 경로입니다\n관리자에게 문의 바랍니다.");
					        ModelAndView mv = new ModelAndView("works/result");
					        mv.addObject("rMap", emap);
					        return mv;
					    }
					}
				    if (!CommonUtil.isAllowedPath(currentPath2, allowed)) {
				    	Map<String,String> emap = new HashMap<>();
				    	emap.put("r_code","-1");
				    	emap.put("r_msg","허용되지 않은 경로입니다\n관리자에게 문의 바랍니다.");
				    	ModelAndView mv = new ModelAndView("works/result");
				    	mv.addObject("rMap", emap);
				    	return mv;
				    }
				}
				if(target.equals("00") || target.equals("02")){
					String sFolderCheck = attach.getFolder_check();
					if(sFolderCheck.equals("on")) {
						attach.setFiles(attach.getFiles_folder());
					}
					
					List<MultipartFile> att = attach.getFiles();
					for(MultipartFile multifile : att){
						if(multifile != null && !multifile.getOriginalFilename().isEmpty()){
							long file_size = multifile.getSize();
							String file_nm = multifile.getOriginalFilename();
							file_nm = file_nm.toLowerCase();
							
							if(file_nm.indexOf(".") > -1){
								file_nm = file_nm.substring(file_nm.lastIndexOf("."));
								
								if(file_nm.equals(".jsp") || file_nm.equals(".exe") || file_nm.equals(".com")){
									++cnt;
								}
							}
						}
					}
					
					if(cnt > 0){
						map = new HashMap<String, String>();
						
						map.put("r_code", "-1");
						map.put("r_msgcode", "ERROR.41");
					}
					else{
						
						if(CommonUtil.getMessage("file.manager.check").equals("Y")){
							//Manager 서버에 임시 저장하기전에 용량 체크
							Map<String, Object> reqMap 	= new HashMap<String, Object>();
							FileTransComp ftc 			= new FileTransComp();
							reqMap.put("agent_addr", 	CommonUtil.getMessage("init.host"));
							
							if ( CommonUtil.getMessage("SYSTEM.GB").equals("D") ) {
								reqMap.put("agent_port", 	"47082");	
							} else if ( CommonUtil.getMessage("SYSTEM.GB").equals("P") ) {
								reqMap.put("agent_port", 	"37082");
							}
							
							reqMap.put("use_cmd", "df -P "+ CommonUtil.getMessage("file.upload.dir") +" | awk 'NR==2 {print $5}'");
//							reqMap.put("use_cmd", "df -P . | awk 'NR==2 {print $5}'");
						
						
							String sResult = ftc.excuteCm(reqMap);
							int ft_manager_size = Integer.parseInt(CommonUtil.getCustomCodeSV("FT_MANAGER_SIZE"));
							logger.debug("Manager usefull ::: " + sResult);
							logger.debug("Manager usefull CONFIG ::: " + ft_manager_size);
							if (!sResult.equals("")) {
								sResult = sResult.replace("%", "");
								if(Integer.parseInt(sResult) >= ft_manager_size) throw new Exception("NAS용량이 95% 이상입니다.");
							}
						}
						
						//Manager 서버용량이 충분하면 임시저장 진행
						map = attachService.setFileUpload(paramMap, attach, req);
					}
				}
			}
		}catch(Exception e){
//			e.getMessage();
			logger.error("파일 처리 중 예외 발생 : ", e.toString());
			if (map == null) map = new HashMap<String, String>();
			map.put("r_code", "-1");
			map.put("r_msg", e.toString());
		}
		
		ModelAndView output = null;
		output = new ModelAndView(toGo);
		output.addObject("rMap",map);
		
		return output;
	}
	
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/works.do", params = "c=c2003_p", method = RequestMethod.POST)
	@ResponseBody
	public ModelAndView c2003_p(HttpServletRequest req, HttpServletResponse res, AttachBean attach) throws ServletException, IOException, Exception{
		
		String toGo = "works/result";
		logger.debug(toGo);
		
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String proc 	= CommonUtil.isNull(paramMap.get("PROC")); // <<<<<<<<<<< 파일 처리 분기 >>>>>>>>>>>
		String c 		= CommonUtil.isNull(paramMap.get("c"));
		String trans_gb = CommonUtil.isNull(paramMap.get("TRANS_GB"));
		String target 	= CommonUtil.isNull(paramMap.get("target"));
		String cmd      = CommonUtil.isNull(paramMap.get("cmd"),"cmd");

		logger.debug("proc:"+proc);
		logger.debug("c:"+c);
		logger.debug("trans_gb:"+trans_gb);
		
		logger.info("paramMap : " + paramMap);
		
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		
		paramMap.put("doc_gb", "51");
		
		Map<String, String> map = null;
		try{
			
			if(proc.equals("FILEDEL")){
				map = attachService.setOneFileDel(paramMap, req);
			}
			else if(proc.equals("FILEDELALL")){
				
				String file_seq		= CommonUtil.isNull(paramMap.get("FILE_SEQ"));
				String file_sort	= CommonUtil.isNull(paramMap.get("FILE_SORT"));
				String send_cd		= CommonUtil.isNull(paramMap.get("SEND_CD"));
				
				String[] arr_file_seq 	= file_seq.split("[|]");
				String[] arr_file_sort 	= file_sort.split("[|]");
				String[] arr_send_cd 	= send_cd.split("[|]");
								
				for(int i=0;i<arr_file_seq.length;i++){
					
					paramMap.put("FILE_SEQ", 	CommonUtil.isNull(arr_file_seq[i]));
					paramMap.put("FILE_SORT", 	CommonUtil.isNull(arr_file_sort[i]));
					paramMap.put("SEND_CD", 	CommonUtil.isNull(arr_send_cd[i]));
							
					map = attachService.setOneFileDelAll(paramMap, req);	
				}
				
			}
			else if(proc.equals("TRANS_UPDATE")){ //vidtem 결재요청 버튼
				String cusCnt = Config.getString("cusinfo.cusinfomincnt");
				
				map = attachService.setAttachTransStatusUpdate(paramMap);
				
				BatchIscanProc iscanProc = new BatchIscanProc();
				iscanProc.executeIscanProc(paramMap);
				
				map = new HashMap<String, String>();
				//String file_seq = CommonUtil.isNull(map.get("FILE_SEQ"));
				
				//paramMap.put("FILE_SEQ", file_seq);
				String imp_ter_yn 			= "N";
				String cusinfo_detect_yn 	= "N";
				
				// 금지어 추출 카운트
				String file_fbword_detect_yn = "N";
				String file_fbword_detect_cnt = attachService.getFileFbWordDetectCnt(paramMap);
				
				if ( Integer.parseInt(file_fbword_detect_cnt) > 0 ) {
					file_fbword_detect_yn = "Y";
				}
				
				if(trans_gb.equals("02")){
					
					paramMap.put("USER_CD", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
					/*String imp_ter = userService.getUserImportantTer(paramMap);
					imp_ter = CommonUtil.isNull(imp_ter);
					if(imp_ter.equals(CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")))){
						imp_ter_yn = "Y";
					}*/
					
					int cusinfo_detect_cnt = iscanService.getFileCusinfoDetectCnt(paramMap);
					if(cusinfo_detect_cnt > Integer.parseInt(cusCnt)){
						cusinfo_detect_yn = "Y";
					}
										
					if(imp_ter_yn.equals("N") && cusinfo_detect_yn.equals("N") ){
						paramMap.put("APPROVAL_STATE", "02");
						attachService.setfileApprovalStateUpdate(paramMap);
					}
				}
							
				//map = new HashMap<String, String>();
				
				map.put("fbword_detect_yn", 	file_fbword_detect_yn);
				map.put("PROC", 				proc);
				map.put("IMP_TER_YN", 			imp_ter_yn);
				map.put("CUSINFO_DETECT_YN", 	cusinfo_detect_yn);
				map.put("TRANS_GB", 			CommonUtil.isNull(paramMap.get("TRANS_GB")));
				map.put("r_code", 				"1");
				map.put("r_msgcode", 			"DEBUG.01");
			}
			else if(proc.equals("APPROVAL")){ //vidtem 상신(결재) 버튼

				try{
					
					// 파일 seq를 WS_DOC 의 doc_etc_1 에 넣는다.
					// 추가 컬럼으로 인한 영향도 없애기 위해 (2021.09.04 강명준)
					paramMap.put("doc_etc_1", CommonUtil.isNull(paramMap.get("file_seq")));

					map = docService.dPrcDoc(paramMap);

				}catch(DefaultServiceException e){
					map = e.getResultMap();
				}catch(Exception e){
					if("".equals(CommonUtil.isNull(map.get("r_code")))) map.put("r_code","-1");
					if("".equals(CommonUtil.isNull(map.get("r_msgcode")))) map.put("r_msgcode","ERROR.01");
					if("".equals(CommonUtil.isNull(map.get("r_msg")))) map.put("r_msg",e.getMessage());
					
					logger.error("[c:"+c+"][Exception] : " , e);
				}

			}
			else if(proc.equals("TRANS_RESERVE")){
				map = attachService.setFileTransReserveInsert(paramMap);
				map.put("PROC", proc);
			}
			else if(proc.equals("TRANS_RESERVE_DEL")){
				map = attachService.setFileTransReserveDelete(paramMap);
				map.put("PROC", proc);
			}
			else if (proc.equals("FILEINFO_UPDATE")) {
			    String file_seq   = CommonUtil.isNull(paramMap.get("FILE_SEQ"));
			    String file_sort  = CommonUtil.isNull(paramMap.get("FILE_SORT"));
			    String file_nm    = CommonUtil.isNull(paramMap.get("FILE_NM"));

			    String recvOwner  = CommonUtil.isNull(paramMap.get("RECEIVE_OWNER"));
			    if (recvOwner.isEmpty()) recvOwner = CommonUtil.isNull(paramMap.get("RECEVIE_OWNER"));
			    
			    String sendPerm   = CommonUtil.isNull(paramMap.get("SEND_PERMISSION"));
			    String sendPermNum= CommonUtil.isNull(paramMap.get("SEND_PERMISSION_NUM"));

			    String[] aSeq  = file_seq.split("[|]");
			    String[] aSort = file_sort.split("[|]");
			    String[] aNm   = file_nm.split("[|]");
			    String[] aPerm = (sendPerm.isEmpty()    ? new String[aSeq.length] : sendPerm.split("[|]"));
			    String[] aOwn  = (recvOwner.isEmpty()   ? new String[aSeq.length] : recvOwner.split("[|]"));

			    for (int i = 0; i < aSeq.length; i++) {
			        Map<String,Object> m = new HashMap<>();
			        m.put("FILE_SEQ", aSeq[i]);
			        m.put("FILE_SORT", aSort[i]);
			        m.put("FILE_NM", (i < aNm.length  ? aNm[i]  : ""));
			        m.put("SEND_PERMISSION", (i < aPerm.length ? aPerm[i] : ""));
			        m.put("RECEVIE_OWNER", (i < aOwn.length ? aOwn[i] : ""));

			        attachService.fileTransInfoUpdate(m);
			    }

			    Map<String,String> map2 = new HashMap<>();
			    map2.put("r_code","1");
			    map2.put("r_msgcode","DEBUG.01");
			    ModelAndView mv = new ModelAndView("works/result");
			    mv.addObject("map", map2);
			    return mv;
			}

			else{ //vidtem 서버에서 미리 download : proc->INS (전송추가)
				if(proc.equals("INS") && !target.equals("03")) {
					String currentPath1 = CommonUtil.isNull(paramMap.get("remote_dir1"));
					String currentPath2 = CommonUtil.isNull(paramMap.get("remote_dir2"));

				    List<AttachBean> allowed = null;
					try {
						System.out.println("allowed paramMap : " + paramMap);
						paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
						paramMap.put("agent_nm", CommonUtil.isNull(paramMap.get("recevie_cd")));
						allowed = CommonUtil.fetchAllowedDirs(paramMap);
					} catch (Exception e) {
						e.printStackTrace();
					}
					if (!CommonUtil.isAllowedPath(currentPath1, allowed)) {
				        Map<String,String> emap = new HashMap<>();
				        emap.put("r_code","-1");
				        emap.put("r_msg","허용되지 않은 경로입니다\n관리자에게 문의 바랍니다.");
				        ModelAndView mv = new ModelAndView("works/result");
				        mv.addObject("rMap", emap);
				        return mv;
				    }
					if (!CommonUtil.isAllowedPath(currentPath2, allowed)) {
				        Map<String,String> emap = new HashMap<>();
				        emap.put("r_code","-1");
				        emap.put("r_msg","허용되지 않은 경로입니다\n관리자에게 문의 바랍니다.");
				        ModelAndView mv = new ModelAndView("works/result");
				        mv.addObject("rMap", emap);
				        return mv;
				    }
				}
				if(proc.equals("INS") && CommonUtil.getMessage("file.manager.check").equals("Y")) {
					//Manager 서버에 임시 저장하기전에 용량 체크
					Map<String, Object> reqMap 	= new HashMap<String, Object>();
					FileTransComp ftc 			= new FileTransComp();
					reqMap.put("agent_addr", 	CommonUtil.getMessage("init.host"));
					
					if ( CommonUtil.getMessage("SYSTEM.GB").equals("D") ) {
						reqMap.put("agent_port", 	"47082");	
					} else if ( CommonUtil.getMessage("SYSTEM.GB").equals("P") ) {
						reqMap.put("agent_port", 	"37082");
					}
					
//					reqMap.put("use_cmd", "df -P . | awk 'NR==2 {print $5}'");
					if(CommonUtil.getMessage("TRANS_GB").equals("01")){
						reqMap.put("use_cmd", "df -P "+ CommonUtil.getMessage("file.transfile.dir") +" | awk 'NR==2 {print $5}'");
					}else {
						reqMap.put("use_cmd", "df -P "+ CommonUtil.getMessage("file.download.dir") +" | awk 'NR==2 {print $5}'");
					}
					
					String sResult = ftc.excuteCm(reqMap);
					int ft_manager_size = Integer.parseInt(CommonUtil.getCustomCodeSV("FT_MANAGER_SIZE"));
					logger.debug("Manager usefull ::: " + sResult);
					logger.debug("Manager usefull CONFIG ::: " + ft_manager_size);
					if (!sResult.equals("")) {
						sResult = sResult.replace("%", "");
						if(Integer.parseInt(sResult) >= ft_manager_size) throw new Exception("NAS용량이 " + ft_manager_size + " 이상입니다.");
					}
				}
				
				//Manager 서버용량이 충분하면 임시저장 진행
				logger.info("############## paramMap : " + paramMap);
				paramMap.put("cmd", cmd);
				map = attachService.setFileTransferApp(paramMap, req); 
			}
		}catch(Exception e){
//			e.getMessage();
			logger.error("파일 처리 중 예외 발생 : ", e.toString());
			if (map == null) map = new HashMap<String, String>();
			map.put("r_code", "-1");
			map.put("r_msg", e.toString());
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",map);
		
		return output;
	}
	
	// 다운로드 목록 조회
	public ModelAndView c2005(HttpServletRequest req, HttpServletResponse res ) throws ServletException, IOException, Exception{

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
						
		ModelAndView output = null;
		output = new ModelAndView("works/C82/attach/attachApprovalList");
		
		return output;
	}
	
	// 전송통계 조회
	public ModelAndView c2006(HttpServletRequest req, HttpServletResponse res ) throws ServletException, IOException, Exception{

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		
		String c = CommonUtil.isNull(paramMap.get("c"));
		
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		
		SimpleDateFormat formatter 	= new SimpleDateFormat("yyyyMMdd"); 
		String today     			= formatter.format(new java.util.Date()); 
		String cur_year  			= today.substring(0,4);
		
		paramMap.put("YYYY", CommonUtil.isNull(paramMap.get("YYYY"), cur_year));
		
		Map<String, String> map = statisService.getStatisMonth(paramMap);
		
		ModelAndView output = null;
		
		output = new ModelAndView("works/C83/attach/statisMonth");
		
		output.addObject("ins_date", 			map.get("INS_DATE"));
		output.addObject("approval_total_cnt", 	map.get("APPROVAL_TOTAL_CNT"));
		output.addObject("approval_yes", 		map.get("APPROVAL_YES"));
		output.addObject("approval_no", 		map.get("APPROVAL_NO"));
		output.addObject("row_total_cnt", 		map.get("ROW_TOTAL_CNT"));
		output.addObject("row_yes", 			map.get("ROW_YES"));
		output.addObject("row_no", 				map.get("ROW_NO"));
		output.addObject("YYYY", 				CommonUtil.isNull(paramMap.get("YYYY")));
		output.addObject("ORI_YYYY", 			cur_year);
		
		return output;
	}
	
	// 전송내역 조회
	public ModelAndView c2007(HttpServletRequest req, HttpServletResponse res ) throws ServletException, IOException, Exception{

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		
		ModelAndView output = null;
		output = new ModelAndView("works/C83/attach/attachTransferList");
		
		return output;
	}
	
	// 다운로드내역 조회
	public ModelAndView c2008(HttpServletRequest req, HttpServletResponse res ) throws ServletException, IOException, Exception{

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		
		ModelAndView output = null;
		output = new ModelAndView("works/C83/attach/attachDownloadList");
		
		return output;
	}
			    
	public void fileDownload(HttpServletRequest req, HttpServletResponse res) throws Exception{
		
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);

		String fileRoot 		= "";
		String path 			= "";
		String file_seq 		= "";
		String file_nm 			= "";
		String file_dir 		= "";
		String file_sort 		= "";
		String recevie_cd 		= "";
		String send_cd 			= "";
		String file_ext_nm 		= "";
		String file_ext_dir 	= "";
		String send_def_dir 	= "";
		
		String zip_yn 		= CommonUtil.isNull(paramMap.get("zip_yn"));
		file_seq 			= CommonUtil.isNull(paramMap.get("file_seq"));
		file_sort 			= CommonUtil.isNull(paramMap.get("file_sort"));
		send_cd 			= CommonUtil.isNull(paramMap.get("send_cd"));
		fileRoot 			= "file.download.dir";
		
		// 파일명 가져오기
		String strFileName	= "";
		DocBean docBean 	= docService.dGetDownloadFileName(paramMap);
		if ( docBean != null ) {
			strFileName 	= CommonUtil.isNull(docBean.getFile_nm());
		}
		
		if(zip_yn.equals("Y")){
			//fileRoot = "file.upload.dir";
			file_ext_nm 	= CommonUtil.isNull(paramMap.get("FILE_EXT_NM"));
			file_ext_dir 	= CommonUtil.isNull(paramMap.get("FILE_EXT_DIR"));
			file_nm 		= file_ext_nm;
			path 			= Config.getString(fileRoot)+"/Temp/Extract"+file_ext_dir+"/"+file_ext_nm;
		}else{
			//fileRoot = "file.upload.dir";
			file_seq 		= CommonUtil.isNull(paramMap.get("file_seq"));
			file_nm 		= CommonUtil.isNull(paramMap.get("file_nm"));
			file_dir 		= CommonUtil.isNull(paramMap.get("FILE_DIR"));
			recevie_cd 		= CommonUtil.isNull(paramMap.get("RECEVIE_CD"));
			send_def_dir 	= CommonUtil.isNull(paramMap.get("send_def_dir"));
			
			//path = Config.getString(fileRoot)+"/Temp/"+file_seq+file_dir+"/"+file_nm;
			//path 			= Config.getString(fileRoot)+"/Temp/"+file_seq+"/"+recevie_cd+file_dir+"/"+file_nm;
//			path 			= CommonUtil.getMessage("file.download.dir") + "/" + file_seq + "/" + strRecevieCd + "/" + send_cd + "/" + strFileName;
			path 			= CommonUtil.getMessage("file.download.dir") + "/" + file_seq + "/" + send_cd + "/" + send_def_dir + "/" + strFileName;
		}
		
		path = CommonUtil.getDirReplace(path);
		
		logger.info("#WorksController | fileDownload | file path :"+path);
		
		File file = new File(path);
		
		res.setContentType("application/x-msdownload;");
		res.setHeader("Content-Type", "application/octet-stream; charset=UTF-8");
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(strFileName,"UTF-8").replaceAll("\\+","%20"));
		
		OutputStream out 	= res.getOutputStream();
		FileInputStream fis = null;
		try{
			fis = new FileInputStream(file);
			FileCopyUtils.copy(fis, out);
		}finally{
			if(fis != null){
				try{
					fis.close();
				}catch(IOException ex){
					ex.getMessage();
				}
			}
			
			out.flush();
		}
    }
	
	public void allFileDownload(HttpServletRequest req, HttpServletResponse res) throws Exception{

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		
		try {
		
			String c 			= CommonUtil.isNull(paramMap.get("c"));
			String filePath 	= CommonUtil.getMessage("file.download.dir");
			String file_seq		= CommonUtil.isNull(paramMap.get("file_seq"));
			
			filePath			= filePath + "/" + file_seq + ".zip";
			
			logger.info("(allFileDownload)filePath ::: " + filePath);
			
			/*
			String encPath 		= String.format("%s/Encrypt", filePath);
			String extPath 		= String.format("%s/Temp", filePath);
			String encFileDir 	= String.format("%s/%s.zip", encPath, doc_cd);
			String extFileDir 	= String.format("%s/%s.zip", extPath, doc_cd);
			
			logger.debug("encPath : "+ encPath);
			logger.debug("extPath : "+ extPath);
			logger.debug("encFileDir : "+ encFileDir);
			logger.debug("extFileDir : "+ extFileDir);
			
			File file = new File(extPath);
			if (!file.exists()) {
				file.mkdirs();
			}
			
			SecurFile sf = new SecurFile(encPath);
			sf.decrypt(new File(encFileDir), new File(extFileDir));
			
			paramMap.put("USER_CD", 		CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
			paramMap.put("DOWN_IP", 		CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
			paramMap.put("FILE_SORT", 		"0");
			paramMap.put("FILE_CONTENT", 	file_seq);
			
			attachService.setAttachFileDownInsert(paramMap);
			*/

			res.setContentType("application/x-msdownload;");
			res.setHeader("Content-Type", "application/octet-stream; charset=UTF-8");
			res.setHeader("Content-Disposition", "attachment; filename="+ java.net.URLEncoder.encode(file_seq + ".zip", "UTF-8").replaceAll("\\+", "%20"));
			
			File fileZip = new File(filePath);

			OutputStream out 	= res.getOutputStream();
			FileInputStream fis = null;
			
			try {
				fis = new FileInputStream(fileZip);
				FileCopyUtils.copy(fis, out);
			} finally {
				if (fis != null) {
					try {
						fis.close();
					} catch (IOException ex) {
						ex.getMessage();
					}
				}
				out.flush();
				
				// zip 파일 삭제 주석
				//FileHandler.singleFileDelete2(filePath);
			}

		} catch (Exception ex) {
			ex.getMessage();
		}
	}
	
	public ModelAndView a0201(HttpServletRequest req, HttpServletResponse res)
			throws ServletException, IOException, Exception {
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		Map<String, Object> rMap = new HashMap<String, Object>();

		ModelAndView output = null;
		output = new ModelAndView("works/A02/admin/noAuth");

		return output;
	}

	public ModelAndView a0201_p(HttpServletRequest req, HttpServletResponse res)
			throws ServletException, IOException, Exception {
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		Map<String, Object> rMap = new HashMap<String, Object>();

		try {
			rMap = userService.dPrcNoAuth(paramMap);
		} catch (DefaultServiceException e) {
			rMap = e.getResultMap();

			logger.error("[c:" + c + "][DefaultServiceException] : " + e);
		} catch (Exception e) {
			if ("".equals(CommonUtil.isNull(rMap.get("r_code"))))
				rMap.put("r_code", "-1");
			if ("".equals(CommonUtil.isNull(rMap.get("r_msgcode"))))
				rMap.put("r_msgcode", "ERROR.01");
			if ("".equals(CommonUtil.isNull(rMap.get("r_msg"))))
				rMap.put("r_msg", e.getMessage());

			logger.error("[c:" + c + "][Exception] : " + e);
		}

		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap", rMap);

		return output;
	}
	
	public ModelAndView chownCall(HttpServletRequest req, HttpServletResponse res) throws Exception{

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);

		String file_name 	= CommonUtil.isNull(paramMap.get("file_name"));
		String ser_dir		= CommonUtil.isNull(paramMap.get("ser_dir"));
		String remote_dir2	= CommonUtil.isNull(paramMap.get("remote_dir2"));
		String chown_owner	= CommonUtil.isNull(paramMap.get("chown_owner"));
		String chown_group	= CommonUtil.isNull(paramMap.get("chown_group"));
		String host			= CommonUtil.isNull(paramMap.get("host"));
		String port			= CommonUtil.isNull(paramMap.get("port"));
		
		file_name			= file_name.replaceAll("[|]", " ");
		
		//파일명이 띄어쓰기가 들어갈 경우를 대비하여 파일명을 ''로 묶어준다.
		file_name = "\'" + file_name + "\'" ;
		
		Map<String, Object> reqMap 	= new HashMap<String, Object>();
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		FileTransComp ftc 			= new FileTransComp();
		
		reqMap.put("agent_addr", 	host);
		reqMap.put("agent_port", 	port);
		reqMap.put("use_cmd", 		"cd " + ser_dir + remote_dir2 + ";" + "chown -R " + chown_owner + ":" + chown_group + " " + file_name);
		
		String sResult = ftc.excuteCm(reqMap);
		
		if ( sResult.equals("") ) {
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
		} else {
			rMap.put("r_code", "-1");
			rMap.put("r_msg", sResult);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap", rMap);

		return output;
	}
	
	public ModelAndView chmodCall(HttpServletRequest req, HttpServletResponse res) throws Exception{

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);

		String file_name 	= CommonUtil.isNull(paramMap.get("file_name"));
		String ser_dir		= CommonUtil.isNull(paramMap.get("ser_dir"));
		String remote_dir2	= CommonUtil.isNull(paramMap.get("remote_dir2"));
		String chmod_auth	= CommonUtil.isNull(paramMap.get("chmod_auth"));
		String host			= CommonUtil.isNull(paramMap.get("host"));
		String port			= CommonUtil.isNull(paramMap.get("port"));
		
		file_name			= file_name.replaceAll("[|]", " ");
		
		//파일명이 띄어쓰기가 들어갈 경우를 대비하여 파일명을 ''로 묶어준다.
		file_name = "\'" + file_name + "\'" ;
		
		Map<String, Object> reqMap 	= new HashMap<String, Object>();
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		FileTransComp ftc 			= new FileTransComp();
		
		reqMap.put("agent_addr", 	host);
		reqMap.put("agent_port", 	port);
		reqMap.put("use_cmd", 		"cd " + ser_dir + remote_dir2 + ";" + "chmod -R " + chmod_auth + " " + file_name);
		
		String sResult = ftc.excuteCm(reqMap);
		
		if ( sResult.equals("") ) {
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
		} else {
			rMap.put("r_code", "-1");
			rMap.put("r_msg", sResult);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap", rMap);

		return output;
	}
	
	public ModelAndView renameCall(HttpServletRequest req, HttpServletResponse res) throws Exception{

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);

		String file_name 	= CommonUtil.isNull(paramMap.get("file_name"));
		String ser_dir		= CommonUtil.isNull(paramMap.get("ser_dir"));
		String remote_dir2	= CommonUtil.isNull(paramMap.get("remote_dir2"));
		String rename		= CommonUtil.isNull(paramMap.get("rename"));
		String host			= CommonUtil.isNull(paramMap.get("host"));
		String port			= CommonUtil.isNull(paramMap.get("port"));
		
		file_name			= file_name.replaceAll("[|]", " ");
		
		//파일명이 띄어쓰기가 들어갈 경우를 대비하여 파일명을 ''로 묶어준다.
		file_name 			= "\'" + file_name + "\'" ;
		rename 				= "\'" + rename + "\'" ;
		
		Map<String, Object> reqMap 	= new HashMap<String, Object>();
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		FileTransComp ftc 			= new FileTransComp();
		
		reqMap.put("agent_addr", 	host);
		reqMap.put("agent_port", 	port);
		reqMap.put("use_cmd", 		"cd " + ser_dir + remote_dir2 + ";" + "mv " + file_name + " " + rename);
		
		String sResult = ftc.excuteCm(reqMap);
		
		if ( sResult.equals("") ) {
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
		} else {
			rMap.put("r_code", "-1");
			rMap.put("r_msg", sResult);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap", rMap);

		return output;
	}
	
	public ModelAndView fileViewCall(HttpServletRequest req, HttpServletResponse res) throws Exception{

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);

		String file_name 		= CommonUtil.isNull(paramMap.get("file_name"));
		String ser_dir			= CommonUtil.isNull(paramMap.get("ser_dir"));
		String remote_dir2		= CommonUtil.isNull(paramMap.get("remote_dir2"));
		String host				= CommonUtil.isNull(paramMap.get("host"));
		String port				= CommonUtil.isNull(paramMap.get("port"));
		String tail				= CommonUtil.isNull(paramMap.get("tail"));
		String ser_os			= CommonUtil.isNull(paramMap.get("ser_os"));
		String max_file_line	= CommonUtil.getCustomCodeSV("MAX_FILE_LINE");
		
		if((tail.equals("true"))) {
//			Map<String, Object> rMap 		= new HashMap<String, Object>();
//			Map<String, Object> reqMap 		= new HashMap<String, Object>();
			
//			FileTransComp ftc = new FileTransComp();
			
//			if(ser_os.equals("WINDOWS")) {
//				reqMap.put("agent_addr", host); 
//				reqMap.put("agent_port", port);
				//reqMap.put("use_cmd", "cd " + ser_dir + remote_dir2 + ";" + "tail -n " + max_file_line + " " + file_name);
//				reqMap.put("use_cmd", "PowerShell -C \"Get-Content "+ remote_dir2 +"\\" +file_name+" -Tail " + max_file_line + "\"");
//				reqMap.put("fvc", "chk_fvc");
//			}else {
//				reqMap.put("agent_addr", host); 
//				reqMap.put("agent_port", port);
//				reqMap.put("use_cmd", "cd " + ser_dir + remote_dir2 + ";" + "tail -n " + max_file_line + " " + file_name);
//				reqMap.put("fvc", "chk_fvc");
//			}
			
//			String sResult = ftc.excuteCm(reqMap);
			
//			rMap.put("r_code", "1"); 
//			rMap.put("r_msg", sResult);
			ModelAndView output = null;
			output = new ModelAndView("works/P/pop/popAttachSerTransfer_tail");
//			output.addObject("rMap",rMap);
			
			return output;
			
		}else {
			ModelAndView output = null;
			//alert창 → 팝업창으로 변경 
			/* output = new ModelAndView("works/result"); */
			output = new ModelAndView("works/P/pop/popAttachSerTransfer");
			//output.addObject("rMap", rMap);
			
			return output;
			
		}
	}
	
	public ModelAndView fileViewCall_log(HttpServletRequest req, HttpServletResponse res) throws Exception{

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);

		String file_name 		= CommonUtil.isNull(paramMap.get("file_name"));
		String ser_dir			= CommonUtil.isNull(paramMap.get("ser_dir"));
		String remote_dir2		= CommonUtil.isNull(paramMap.get("remote_dir2"));
		String host				= CommonUtil.isNull(paramMap.get("host"));
		String port				= CommonUtil.isNull(paramMap.get("port"));
		String tail				= CommonUtil.isNull(paramMap.get("tail"));
		String ser_os			= CommonUtil.isNull(paramMap.get("ser_os"));
		String max_file_line	= CommonUtil.getCustomCodeSV("MAX_FILE_LINE");
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popAttachSerTransfer_log");
		
		return output;
			
	}
	
	public ModelAndView removeCall(HttpServletRequest req, HttpServletResponse res) throws Exception{

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);

		String ser_dir			= CommonUtil.isNull(paramMap.get("ser_dir"));
		String remote_target	= CommonUtil.isNull(paramMap.get("remote_target"));
		String remote_dir		= "";
		if(remote_target.equals("right")) {
			remote_dir		= CommonUtil.isNull(paramMap.get("remote_dir2"));
		}else {
			remote_dir		= CommonUtil.isNull(paramMap.get("remote_dir1"));
		}
		String host				= CommonUtil.isNull(paramMap.get("host"));
		String port				= CommonUtil.isNull(paramMap.get("port"));
		String file_name 		= CommonUtil.isNull(paramMap.get("file_name"));
		String fileList 		= ""; 
		String[] file_names;
		
		file_names = file_name.split("[|]");
		
		//파일명이 띄어쓰기가 들어갈 경우를 대비하여 파일명을 ''로 묶어준다.
		if(file_names.length > 0) {
			for(int i = 0;i< file_names.length;i++ ) {
				fileList += "\'" + file_names[i] +  "\' " ;
			}
		}
		
		Map<String, Object> reqMap 	= new HashMap<String, Object>();
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		FileTransComp ftc 			= new FileTransComp();
		
		reqMap.put("agent_addr", 	host);
		reqMap.put("agent_port", 	port);
		reqMap.put("use_cmd", 		"cd " + ser_dir + remote_dir + ";" + "rm -rf " + fileList);
		
		String sResult = ftc.excuteCm(reqMap);
		
		if ( sResult.equals("") ) {
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
		} else {
			rMap.put("r_code", "-1");
			rMap.put("r_msg", sResult);
		}
		rMap.put("remote_target", remote_target);
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap", rMap);

		return output;
	}
	
	public ModelAndView copyCall(HttpServletRequest req, HttpServletResponse res) throws Exception{

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);

		String file_name 		= CommonUtil.isNull(paramMap.get("file_name"));
		String ser_dir			= CommonUtil.isNull(paramMap.get("ser_dir"));
		String remote_target	= CommonUtil.isNull(paramMap.get("remote_target"));
		String remote_dir		= "";
		if(remote_target.equals("right")) {
			remote_dir		= CommonUtil.isNull(paramMap.get("remote_dir2"));
		}else {
			remote_dir		= CommonUtil.isNull(paramMap.get("remote_dir1"));
		}
			
		String rename			= CommonUtil.isNull(paramMap.get("rename"));
		String host				= CommonUtil.isNull(paramMap.get("host"));
		String port				= CommonUtil.isNull(paramMap.get("port"));
		
		file_name				= file_name.replaceAll("[|]", " ");
		
		//파일명이 띄어쓰기가 들어갈 경우를 대비하여 파일명을 ''로 묶어준다.
		file_name = "\'" + file_name + "\'" ;
		
		Map<String, Object> reqMap 	= new HashMap<String, Object>();
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		FileTransComp ftc 			= new FileTransComp();
		
		reqMap.put("agent_addr", 	host);
		reqMap.put("agent_port", 	port);
		reqMap.put("use_cmd", 		"cd " + ser_dir + remote_dir + ";" + "cp -r " + file_name + " " + rename);
		
		String sResult = ftc.excuteCm(reqMap);
		
		if ( sResult.equals("") ) {
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
		} else {
			rMap.put("r_code", "-1");
			rMap.put("r_msg", sResult);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap", rMap);

		return output;
	}
	
	public ModelAndView nullCopyCall(HttpServletRequest req, HttpServletResponse res) throws Exception{

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);

		String file_name 		= CommonUtil.isNull(paramMap.get("file_name"));
		String ser_dir			= CommonUtil.isNull(paramMap.get("ser_dir"));
		String remote_target	= CommonUtil.isNull(paramMap.get("remote_target"));
		String remote_dir		= "";
		if(remote_target.equals("right")) {
			remote_dir		= CommonUtil.isNull(paramMap.get("remote_dir2"));
		}else {
			remote_dir		= CommonUtil.isNull(paramMap.get("remote_dir1"));
		}
			
		String rename			= CommonUtil.isNull(paramMap.get("rename"));
		String host				= CommonUtil.isNull(paramMap.get("host"));
		String port				= CommonUtil.isNull(paramMap.get("port"));
		
		file_name				= file_name.replaceAll("[|]", " ");
		
		//파일명이 띄어쓰기가 들어갈 경우를 대비하여 파일명을 ''로 묶어준다.
		file_name = "\'" + file_name + "\'" ;
		
		Map<String, Object> reqMap 	= new HashMap<String, Object>();
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		FileTransComp ftc 			= new FileTransComp();
		
		reqMap.put("agent_addr", 	host);
		reqMap.put("agent_port", 	port);
		reqMap.put("use_cmd", 		"cd " + ser_dir + remote_dir + ";" + "cat /dev/null > " + file_name);
		
		String sResult = ftc.excuteCm(reqMap);
		
		if ( sResult.equals("") ) {
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
		} else {
			rMap.put("r_code", "-1");
			rMap.put("r_msg", sResult);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap", rMap);

		return output;
	}
	
	public ModelAndView cronTabView(HttpServletRequest req, HttpServletResponse res) throws Exception{

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);

		String cmd_owner		= CommonUtil.isNull(paramMap.get("s_cmd_owner")); 
		String host				= CommonUtil.isNull(paramMap.get("host"));
		String port				= CommonUtil.isNull(paramMap.get("port"));
		String os_gb			= CommonUtil.isNull(paramMap.get("os_gb"));
		String fvc				= CommonUtil.isNull(paramMap.get("fvc"));
		String hostname			= CommonUtil.isNull(paramMap.get("s_c_cd"));
		String adm				= CommonUtil.isNull(paramMap.get("adm"));
		String[] arrExpression;
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		Map<String, Object> reqMap = new HashMap<String, Object>();
		
		FileTransComp ftc = new FileTransComp();
		
		reqMap.put("agent_addr", 	host); 
		reqMap.put("agent_port", 	port);
		reqMap.put("cmd_owner", 	cmd_owner);  
		if(os_gb.equals("LINUX")){
			reqMap.put("use_cmd", 		"crontab -l -u" + " " + cmd_owner);	 
		}else{
			reqMap.put("use_cmd", 		"crontab -l" + " " + cmd_owner);	
		}
		reqMap.put("fvc", 			"fvc");
		
		String sResult = ftc.excuteCm(reqMap);
		
		rMap.put("r_code", "1"); 
		rMap.put("r_msg", sResult);
		rMap.put("cmd_owner", cmd_owner);
		rMap.put("host", host);
		rMap.put("port", port);
		rMap.put("hostname", hostname);
		rMap.put("os_gb", os_gb);
		rMap.put("adm", adm);

		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popCronTabView");
		output.addObject("rMap",rMap);
		
		return output;
	}
	
	public ModelAndView cronTabView_udt(HttpServletRequest req, HttpServletResponse res) throws Exception{
		
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);

		String cmd_owner		= CommonUtil.isNull(paramMap.get("cmd_owner")); 
		String host				= CommonUtil.isNull(paramMap.get("host"));
		String port				= CommonUtil.isNull(paramMap.get("port"));
		String os_gb			= CommonUtil.isNull(paramMap.get("os_gb"));
		String fvc				= CommonUtil.isNull(paramMap.get("fvc"));
		String r_msg			= CommonUtil.isNull(paramMap.get("r_msg"));
		String r_out			= CommonUtil.isNull(paramMap.get("r_out"));
		String hostname			= CommonUtil.isNull(paramMap.get("hostname"));
		String adm				= CommonUtil.isNull(paramMap.get("adm"));
		String[] arrExpression;
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		Map<String, Object> reqMap = new HashMap<String, Object>();
		
		FileTransComp ftc = new FileTransComp();
		
		reqMap.put("agent_addr", 	host); 
		reqMap.put("agent_port", 	port);
		reqMap.put("cmd_owner", 	cmd_owner);
		reqMap.put("os_gb", 		os_gb);
		reqMap.put("fvc", 			"fvc");
		reqMap.put("r_msg", 		r_msg);
		reqMap.put("r_out", 		r_out);
		reqMap.put("hostname", 		hostname);
		
		//크론탭 파일 업데이트.
		String sResult = ftc.updateCronTab(reqMap);
		
		//크론탭 수정후 재수집.
		CrontabInfo.getInstance().udt_collectCronTab(reqMap);
		
		rMap.put("r_code", "1"); 
		rMap.put("r_msgcode", "DEBUG.01");
		rMap.put("adm", adm);
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
		return output;
	}
	
	public ModelAndView popServerW(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException, Exception {
		
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		
		String c = CommonUtil.isNull(paramMap.get("c"));
		
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		Map<String, Object> rMap = new HashMap<String, Object>();

		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popServerW");

		return output;
	}
	
	public ModelAndView a1305(HttpServletRequest req, HttpServletResponse res ) throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A13/report/regularJob");
		
		return output;
	}
	
	public ModelAndView a1307(HttpServletRequest req, HttpServletResponse res ) throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A13/report/allApprovalDocList");
		
		return output;
	}
	
	public ModelAndView a1308(HttpServletRequest req, HttpServletResponse res ) throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		
		output = new ModelAndView("works/A13/report/jobStatList");
		
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		output.addObject("topMenuList", userService.dGetTopMenuList(paramMap));
		return output;
	}
	
	public ModelAndView a1307_excel(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/common/excelDown");
		output.addObject("customCodeList", commonService.dGetCustomCodeList(paramMap));
		
		
		return output;
	}
	
	public ModelAndView a1701(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A17/admin/groupList_user");
		
		return output;
	}
	
	public ModelAndView popUserAg(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		System.out.println(paramMap);
		
//		output.addObject("bCodeDetail",mBoardService.dGetMBoardCodeBList(paramMap).get(0));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popUserAg");
		
		return output;
	}
	
	public ModelAndView popUserAg_p(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException, Exception {
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			/* rMap = adminService.dPrcOwners(paramMap); */
			rMap = adminService.dPrcUsers(paramMap);
			
			}catch(DefaultServiceException e){
				rMap = e.getResultMap();
		
		logger.error("[c:"+c+"][DefaultServiceException] : " + e);
		}catch(Exception e){
		if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
		if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
		if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
		
		logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
		return output;
	}
	
	//그룹사용자조회 
	public ModelAndView a0110(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		ModelAndView output = null;
		output = new ModelAndView("works/A01/admin/serverListTotal");
		output.addObject("systemMenuList", userService.dGetSystemMenuList(paramMap));
		
		return output;
	}
	
	public ModelAndView fileViewCall_svr(HttpServletRequest req, HttpServletResponse res) throws Exception{

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
//		String file_nm 			= CommonUtil.isNull(paramMap.get("file_nm"));
//		String file_seq			= CommonUtil.isNull(paramMap.get("file_seq"));
//		String ser_dir			= CommonUtil.isNull(paramMap.get("ser_dir"));
//		String tail				= CommonUtil.isNull(paramMap.get("tail"));
//		String host				= CommonUtil.isNull(paramMap.get("host"));
//		String doc_cd			= CommonUtil.isNull(paramMap.get("doc_cd"));
//		String max_file_line	= CommonUtil.getCustomCodeSV("MAX_FILE_LINE");

		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popAttachSerTransfer_svr");
		
		return output;
			
	}
	
	public ModelAndView fileLog(HttpServletRequest req, HttpServletResponse res) throws Exception{

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));

		String max_file_line	= CommonUtil.getCustomCodeSV("MAX_FILE_LINE");
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
//		String file_nm 			= CommonUtil.isNull(paramMap.get("file_nm"));
//		String file_seq			= CommonUtil.isNull(paramMap.get("file_seq"));
//		String ser_dir			= CommonUtil.isNull(paramMap.get("ser_dir"));
//		String tail				= CommonUtil.isNull(paramMap.get("tail"));
//		String host				= CommonUtil.isNull(paramMap.get("host"));
//		String doc_cd			= CommonUtil.isNull(paramMap.get("doc_cd"));

		ModelAndView output = null;
		output = new ModelAndView("works/C84/attach/attachFileLog");
		output.addObject("UserDetailList", userService.dGetUserDetailList(paramMap));
		output.addObject("UserGroupDetailList", userService.dGetUserGroupDetailList(paramMap));
		
		return output;
			
	}
	
	public ModelAndView ex_job_order(HttpServletRequest req, HttpServletResponse res ) throws ServletException, IOException, Exception {
		
		Map<String, Object> paramMap 	= CommonUtil.collectParameters(req);		
		
		String c 			= CommonUtil.isNull(paramMap.get("c"));
		String job_id		= CommonUtil.isNull(paramMap.get("job_id"));
		String curDateTime 	= CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS");
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		Map<String, Object> pMap 	= new HashMap<String, Object>();
		
		try{
			
			// 외부에서 호출하는 작업은 PREFIX 를 붙여준다.
			job_id = "EX_" + job_id;
			paramMap.put("job_id", job_id);
			
			rMap = jobService.dPrcExDefJobOrder(paramMap);
			
			String r_code 		= CommonUtil.isNull(rMap.get("r_code"));
			String job_work 	= CommonUtil.isNull(rMap.get("job_work"));
			String job_work_nm 	= CommonUtil.isNull(rMap.get("job_work_nm"));
			String svr_grp_nm 	= CommonUtil.isNull(rMap.get("svr_grp_nm"));
			String user_nm 		= CommonUtil.isNull(rMap.get("user_nm"));
			String order_ymd	= CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H"));
			String order_ymd_r 	= order_ymd;
			
			if( "1".equals(r_code) ){
				
				pMap.put("order_ymd", 	order_ymd);
				pMap.put("job_work", 	job_work);
				
				// 수행 영역에 업무 그룹이 최초 들어올 경우에만 SMS 발송
				CommonBean commonBean 	= jobService.dGetJobCntInJobWork(pMap);
				int total_cnt 			= 0;
				
				if( commonBean != null ) {
					total_cnt = commonBean.getTotal_count();
				}
				
				if ( total_cnt == 1 ) {
				
					// SMS 발송 로직 시작
					List userList = new ArrayList();
					
					CommonBean wBean = CommonUtil.getCustomCodeDetail("JOB_WORK", job_work);
					
					//조작자 추가부분 시작
					String codeMsg = CommonUtil.getCustomCodeSV("ACT_EX_SMS").replace("{job_id}", job_id).replace("{시스템구분}", svr_grp_nm).replace("{업무그룹}", job_work_nm).replace("{사용자이름}", user_nm);
					//조작자 추가부분 종료
	
					//Map<String, Object> pMap = new HashMap<String, Object>();
					pMap.put("flag",		"ins");
					pMap.put("user_msg", 	codeMsg);
					pMap.put("ss_user_cd", 	"1");
					pMap.put("ss_user_ip", 	"0.0.0.1");
					pMap.put("s_group_cd", 	CommonUtil.isNull(wBean.getGroup_cd()));
					
					userList = userService.dGetActPlanUserList(pMap);
					
					for(int j=0; j<userList.size(); j++) {
						UserBean bean = (UserBean) userList.get(j);
						
						pMap.put("user_cd", CommonUtil.isNull(bean.getUser_cd()));
						userService.dPrcUserMsgPrc(pMap);
						
						com.ghayoun.site.Site.getInstance().smsCall(CommonUtil.isNull(bean.getUser_cd()), codeMsg);
					}
					// SMS 발송 로직 종료
				}
				
				// ss_user_cd 초기화 해야 작업의 상태를 정상적으로 구해 올 수 있다.
				paramMap.put("ss_user_cd", 		"");
				paramMap.put("s_order_ymd", 	order_ymd);
				paramMap.put("order_ymd", 		order_ymd);
				paramMap.put("job_id", 			job_id);
				
				// 5초 단위로 1분 수행 후 Timeout 메시지 처리
				int iChkCnt = 0;

				while (true) {

					// 작업 상태 확인
					List<JobBean> beanList = jobService.dGetActJobList(paramMap);
					
					for ( int i = 0; i < beanList.size(); i++ ) {
						
						String run_cnt 		= CommonUtil.isNull(beanList.get(i).getRun_cnt());
						String job_status 	= CommonUtil.isNull(beanList.get(i).getJob_status());
						
						System.out.println("작업 오더 후 작업 상태 확인 : 수행 횟수(" + run_cnt + ") " + job_status);
						
						if ( job_status.equals("01") || job_status.equals("SB") || job_status.equals("02") ) {
			
							rMap.put("r_code", 	"-2");
							rMap.put("r_msg", 	"수행 결과를 가져올 수 없습니다.(10분 Timeout) 별도 확인 부탁드립니다.");

							//throw new DefaultServiceException(rMap);
							
						// 작업 실패
						} else if ( job_status.equals("03") ) {
							
							rMap.put("r_code", 	"-1");
							rMap.put("r_msg", 	"작업 수행 완료 : Error");
							
						} else if ( job_status.equals("04") ) {
							
							rMap.put("r_code", 	"0");
							rMap.put("r_msg", 	"작업 수행 완료 : Success");
						
						} else {
							
							rMap.put("r_code", 	"-1");
							rMap.put("r_msg", 	"Unknown");
						}
					}
					
					if ( iChkCnt == 120 || CommonUtil.isNull(rMap.get("r_code")).equals("0") || CommonUtil.isNull(rMap.get("r_code")).equals("-1") ) {
						break;
					}
					
					iChkCnt++;
	 				Thread.sleep(5000);
				}
			}
			
		}catch(DefaultServiceException e){
			rMap = e.getResultMap();
			
			logger.error("[c:"+c+"][DefaultServiceException] : " + e);
			
		}catch(Exception e){
			
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
		
		ModelAndView output = new ModelAndView();
		
		output.setViewName("jsonView");
		
		// 성공 0, 실패 1 통일 (2023.05.23 강명준)
		if ( !CommonUtil.isNull(rMap.get("r_code")).equals("0") ) {
			rMap.put("r_code", "1");
		}
		
		output.addObject("returnCode", 		CommonUtil.isNull(rMap.get("r_code")));
		output.addObject("returnMsg", 		CommonUtil.isNull(rMap.get("r_msg")));
		
		paramMap.put("order_ymd", 	CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H")));
		paramMap.put("call_date", 	curDateTime);
		paramMap.put("return_code", CommonUtil.isNull(rMap.get("r_code")));
		paramMap.put("return_msg", 	CommonUtil.isNull(rMap.get("r_msg")));
		
		// 형상 오더 결과 저장
		rMap = jobService.dPrcExDefJobOrderResult(paramMap);
		
    	return output;
    	
	}
	
	public ModelAndView ctmCalSync(HttpServletRequest req, HttpServletResponse res ) throws ServletException, IOException, Exception{

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		paramMap.put("s_cal_cd", CommonUtil.isNull(paramMap.get("cal_cd")));
		paramMap.put("s_year", CommonUtil.isNull(paramMap.get("cal_y")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		System.out.println("paramMapparamMapparamMap : " + paramMap);
		ModelAndView output = null;
		output = new ModelAndView("works/P/pop/popCtmCalSync");
		output.addObject("calDateList",commonService.dGetCalDateList(paramMap));
		
		return output;
	}
	
	public ModelAndView ctmCalSync_ctm(HttpServletRequest req, HttpServletResponse res ) 
				throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			CtmCalSync ctmcalsync = new CtmCalSync();
			
			rMap = ctmcalsync.ctmCalSync(paramMap);
			
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}

		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
		return output;
	}
	
	public ModelAndView ctmCalView(HttpServletRequest req, HttpServletResponse res ) throws ServletException, IOException, Exception{

		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();

		ModelAndView output = null;
//		output = new ModelAndView("works/A04/admin/calDateInfo_ctm");
		output = new ModelAndView("works/P/pop/popCtmCalView");
		
		return output;
	}
	
	public ModelAndView ctmCalView_ctm(HttpServletRequest req, HttpServletResponse res ) 
			throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		String c = CommonUtil.isNull(paramMap.get("c"));
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		try{
			CtmCalSync ctmcalsync = new CtmCalSync();
			
			rMap = ctmcalsync.ctmCalInsert(paramMap);
			
		}catch(Exception e){
			if("".equals(CommonUtil.isNull(rMap.get("r_code")))) rMap.put("r_code","-1");
			if("".equals(CommonUtil.isNull(rMap.get("r_msgcode")))) rMap.put("r_msgcode","ERROR.01");
			if("".equals(CommonUtil.isNull(rMap.get("r_msg")))) rMap.put("r_msg",e.getMessage());
			
			logger.error("[c:"+c+"][Exception] : " + e);
		}
	
		ModelAndView output = null;
		output = new ModelAndView("works/result");
		output.addObject("rMap",rMap);
		
		return output;
	}
	
	@RequestMapping(value = "/works.do", params = "c=excuteCmCall", method = RequestMethod.POST)
	public void excuteCmCall(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException, Exception {
	    Map<String, Object> paramMap = CommonUtil.collectParameters(req);
	    res.setContentType("text/plain; charset=UTF-8");

	    String cMresult = "";
	    String cmdPath = "";
	    String basePath = "";
	    StringBuilder cmdBuilder = new StringBuilder();

	    try {
	        String file_name 		= CommonUtil.isNull(paramMap.get("file_name"));
	        String file_seq 		= CommonUtil.isNull(paramMap.get("file_seq"));
	        String recevie_cd 		= CommonUtil.isNull(paramMap.get("recevie_cd"));
	        String remote_dir2 		= CommonUtil.isNull(paramMap.get("remote_dir2"));
	        String target 			= CommonUtil.isNull(paramMap.get("target"));
	        String send_cd 			= CommonUtil.isNull(paramMap.get("send_cd"));
	        String send_def_dir 	= CommonUtil.isNull(paramMap.get("send_def_dir"));
	        String recevie_def_dir 	= CommonUtil.isNull(paramMap.get("recevie_def_dir"));
	        String filePath;
	        
	        if ("01".equals(target)) {
	            filePath = CommonUtil.getMessage("file.transfile.dir");
	        } else if ("03".equals(target)) {
	            filePath = CommonUtil.getMessage("file.download.dir");
	        } else {
	            filePath = CommonUtil.getMessage("file.upload.dir");
	        }
	        
	        if (file_seq == null || file_seq.isEmpty()) {
	            file_seq = attachService.getAttachCurrentSeq();
	            cmdPath = filePath + "/" + file_seq;

	            cmdBuilder.append(String.format("find '%s' -type f -exec ls -l {} \\; | awk '{sum+=$5} END {print sum}'", cmdPath));
	        } 
	        else {
	        	file_seq = attachService.getAttachCurrentSeq();
	        	cmdPath = filePath + "/" + file_seq;

	        	cmdBuilder = new StringBuilder();

	        	if ("03".equals(target)) {
	        		if (!"".equals(send_def_dir) && !"/".equals(send_def_dir)) {
	        			basePath = cmdPath + "/" + send_cd + "/" + send_def_dir;
	        		} else {
	        			basePath = cmdPath + "/" + send_cd;
	        		}
	        	} else {
	        		basePath = cmdPath + "/" + recevie_cd;
	        	}
	        	
	        	if (!"".equals(remote_dir2) && !"/".equals(remote_dir2)) {
	        		basePath = basePath + remote_dir2;
	        	}
	        	
	        	String[] filenames = file_name.split("\\|");

	        	cmdBuilder.append("sum=0; ");
	        	
	        	for (String name : filenames) {
	        	    if (name == null || name.trim().isEmpty() || "=".equals(name.trim())) continue;

	        	    String safeName = name.replace("\"", "\\\"");

	        	    String fullPath = basePath + "/" + safeName;
	        	    
	        	    cmdBuilder.append(String.format(
        	    	    "if [ -f \"%s\" ]; then " +
        	    	    "size=$(LC_ALL=C wc -c \"%s\" 2>/dev/null | awk '{print $1}'); " +
        	    	    "expr \"$size\" + 0 >/dev/null 2>&1 || size=0; " +
        	    	    "sum=$(expr $sum + $size); " +
        	    	    "fi; ",
        	    	    fullPath, fullPath
        	    	));
	        	}

	        	cmdBuilder.append("echo $sum");
	        }

//	        List<String> command = Arrays.asList("sh", "-c", cmdBuilder.toString());
//	        
//	        ProcessBuilder pb = new ProcessBuilder(command);
//	        Process process = pb.start();
//
//	        StringBuilder output = new StringBuilder();
//	        
//	        try (BufferedReader stdout = new BufferedReader(new InputStreamReader(process.getInputStream()));
//	             BufferedReader stderr = new BufferedReader(new InputStreamReader(process.getErrorStream()))) {
//
//	            String line;
//	            while ((line = stdout.readLine()) != null) {
//	                output.append(line.trim());
//	            }
//
//	            int exitCode = process.waitFor();
//	            if (exitCode == 0) {
//	                cMresult = output.toString();
//	            } else {
//	                StringBuilder errLog = new StringBuilder();
//	                while ((line = stderr.readLine()) != null) {
//	                    errLog.append(line).append("\n");
//	                }
//	                System.err.println("명령 실행 실패:\n" + errLog);
//	                cMresult = "ERROR: Command failed";
//	            }
//	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	        cMresult = "ERROR: Exception occurred";
	    }

	    // 5. 응답 반환
	    res.getWriter().write(cMresult);
	}
}

