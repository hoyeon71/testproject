package com.ghayoun.works.service;

import java.io.*;
import java.net.URLDecoder;
import java.util.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import net.sf.json.JSONArray;
import net.sf.json.JSONObject;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;

import com.ghayoun.works.domain.*;
import com.ghayoun.works.service.*;
import com.ghayoun.common.util.*;
import com.ghayoun.quartz.AgSync;
import com.ghayoun.works.repository.*;

public class CommonServiceImpl implements CommonService { 
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private WorksDao worksDao;
	public void setWorksDao(WorksDao worksDao) {
		this.worksDao = worksDao;
	}
	private WorksPrcDao worksPrcDao;
	public void setWorksPrcDao(WorksPrcDao worksPrcDao) {
		this.worksPrcDao = worksPrcDao;
	}
	
	public List<CommonBean> dGetDeptList(Map map){
		return worksDao.dGetDeptList(map);
	}
	
	public List<CommonBean> dGetDeptListTotal(Map map){
		return worksDao.dGetDeptListTotal(map);
	}
	
	public List<CommonBean> dGetAccountList(Map map){
		return worksDao.dGetAccountList(map);
	}
	
	public List<CommonBean> dGetServer_accountList(Map map){
		return worksDao.dGetServer_accountList(map);
	}
	
	public List<CommonBean> dGetCompareServerList(Map map){
		return worksDao.dGetCompareServerList(map);
	}
	
	public String dGetGroupNm(Map map){
		return worksDao.dGetGroupNm(map);
	}
	
	public List<CommonBean> dGetGroupList(Map map){
		return worksDao.dGetGroupList(map);
	}
	
	public List<CommonBean> dGetAginfoPreviewCnt(Map map) {
		return worksDao.dGetAginfoPreviewCnt(map);
	}
	
	public List<CommonBean> dGetDutyList(Map map){
		return worksDao.dGetDutyList(map);
	}
	
	public List<CommonBean> dGetSvrGrpCntList(Map map){
		return worksDao.dGetSvrGrpCntList(map);
	}
	
	public List<CommonBean> dGetCustomCodeList(Map map){
		return worksDao.dGetCustomCodeList(map);
	}

	public CommonBean dGetCustomCodeDetail(Map map){
		return worksDao.dGetCustomCodeDetail(map);
	}
	
	public CommonBean dGetCustomCodeDetail_temp(Map map){
		return worksDao.dGetCustomCodeDetail_temp(map);
	}
	
	public List<CommonBean> dGetCalendarList(Map map){
		return worksDao.dGetCalendarList(map);
	}

	public List<CommonBean> dGetCalYList(Map map){
		return worksDao.dGetCalYList(map);
	}
	
	public List<CommonBean> dGetCalYList2(Map map){
		return worksDao.dGetCalYList2(map);
	}

	public List<CommonBean> dGetCalExList(Map map){
		return worksDao.dGetCalExList(map);
	}
	
	public List<CommonBean> dGetCalDateList(Map map){
		return worksDao.dGetCalDateList(map);
	}
	
	public List<CommonBean> dGetAgentList(Map map){
		return worksDao.dGetAgentList(map);
	}
	
	public List<CommonBean> dGetUserGroupAgentList(Map map){
		return worksDao.dGetUserGroupAgentList(map);
	}
	
	public List<CommonBean> dGetAgentCntList(Map map){
		return worksDao.dGetAgentCntList(map);
	}
	
	public List<CommonBean> dGetActJobCntList(Map map){
		return worksDao.dGetActJobCntList(map);
	}
	public List<CommonBean> dGetFileTransCntList(Map map){
		return worksDao.dGetFileTransCntList(map);
	}
	public List<CommonBean> dGetAgentPreviewList(Map map){
		return worksDao.dGetAgentPreviewList(map);
	}
	
	public List<CommonBean> dGetServerInfoList(Map map){
		return worksDao.dGetServerInfoList(map);
	}
	
	public List<CommonBean> dGetServerInfoList_user(Map map){
		return worksDao.dGetServerInfoList_user(map);
	}
	
	public List<CommonBean> dGetGroupServerList(Map map){
		return worksDao.dGetGroupServerList(map);
	}
	
	public List<CommonBean> dGetGroupServerList_na(Map map){
		return worksDao.dGetGroupServerList_na(map);
	}
	
	public List<CommonBean> dGetOwnerList(Map map) {					//21.07.05 관리자-작업설정관리-계정관리 페이지 추가
		return worksDao.dGetOwnerList(map);
	}
	
	public List<CommonBean> dGetAgentPreviewList2(Map map){				//21.07.09 관리자-Agent관리- 일괄 변경 추가
		return worksDao.dGetAgentPreviewList2(map);
	}
	
	public List<CommonBean> dGetAgentPreviewHostList(Map map){			//22.04.28 host리스트 추가
		return worksDao.dGetAgentPreviewHostList(map);
	}
	
	public List<CommonBean> dGetUserServerList(Map map){
		return worksDao.dGetUserServerList(map);
	}
	
	public List<CommonBean> dGetUserMapServerList(Map map){
		return worksDao.dGetUserMapServerList(map);
	}
	
	public List<CommonBean> dGetAdminMapServerList(Map map){
		return worksDao.dGetAdminMapServerList(map);
	}
	
	public List<CommonBean> dGetAgentOwnerList(Map map){
		return worksDao.dGetAgentOwnerList(map);
	}
	
	public List<CommonBean> dGetAgentUserOwnerList(Map map){
		return worksDao.dGetAgentUserOwnerList(map); 
	}
	
	public List<CommonBean> dGetJobOwners(Map map){
		return worksDao.dGetJobOwners(map); 
	}
	
	public List<CommonBean> dGetCompareServer(Map map){
		return worksDao.dGetCompareServer(map); 
	}
	
	public List<CommonBean> dGetIsBizDay(Map map){
		return worksDao.dGetIsBizDay(map);
	}
	
	public List<CommonBean> dGetDirList(Map map) {					
		return worksDao.dGetDirList(map);
	}
	
	public List<CommonBean> dGetServer_dirList(Map map){
		return worksDao.dGetServer_dirList(map);
	}
	
	public List<CommonBean> dGetGroup_dirList(Map map){
		return worksDao.dGetGroup_dirList(map);
	}
	
	public List<CommonBean> dGetUser_group_dirList(Map map){
		return worksDao.dGetUser_group_dirList(map);
	}
	
	public List<String> dGetDefJobIdChk(Map map){
		return worksDao.dGetDefJobIdChk(map);
	}
	
	public List<CommonBean> dGetCrontab_info(Map map){
		return worksDao.dGetCrontab_info(map);
	}
	
	public void agSync(Map map){
		AgSync agsync = new AgSync();
 		agsync.agSync(CommonUtil.isNull(map.get("ss_user_ip")), CommonUtil.isNull(map.get("ss_user_cd")));
	}
	
	public List dGetItemList(Map map) throws Exception{
		List l = new ArrayList();
    	String itemGb = CommonUtil.isNull(map.get("itemGb"));
    	
    	try{
    		AdminService adminService 	= (AdminService)CommonUtil.getSpringBean("adminService");
    		UserService userService 	= (UserService)CommonUtil.getSpringBean("userService");
    		MBoardService mBoardService = (MBoardService)CommonUtil.getSpringBean("mBoardService");
    		DocService docService 		= (DocService)CommonUtil.getSpringBean("docService");
    		MetaService metaService 	= (MetaService)CommonUtil.getSpringBean("metaService");
    		AttachService attachService = (AttachService)CommonUtil.getSpringBean("attachService");
    		JobService jobService 		= (JobService)CommonUtil.getSpringBean("jobService");
    		StatisService statisService = (StatisService)CommonUtil.getSpringBean("statisService");
    		
    		
    		if("deptList".equals(itemGb)){
				l = dGetDeptList(map);
    		}else if("deptListTotal".equals(itemGb)){
    			l = dGetDeptListTotal(map);
			}else if("dutyList".equals(itemGb)){
				l = dGetDutyList(map);
			}else if("groupList".equals(itemGb)){
				l = dGetGroupList(map);
			}else if("userList".equals(itemGb)){
				System.out.println("gb : " + map.get("gb"));
				if(CommonUtil.isNull(map.get("gb")).equals("")) {
					List<String> lTmp = new ArrayList<String>();
					String[] aTmp = CommonUtil.getCustomCodeSV("USER_APPROVAL_LINE").split(",");
					for(int i=0;i<aTmp.length;i++){
						lTmp.add(aTmp[i].trim());
					}
					map.put("s_duty_nms", lTmp);
				}else if(CommonUtil.isNull(map.get("gb")).equals("A")){
					List<String> lTmp = new ArrayList<String>();
					String[] aTmp = CommonUtil.getCustomCodeSV("FINAL_APPROVAL_LINE").split(",");
					for(int i=0;i<aTmp.length;i++){
						lTmp.add(aTmp[i].trim());
					}
					
					// 결재권자로 설정되어 있으면 노출 (2021.12.17. 강명준)
					//map.put("s_duty_nms", lTmp);
				}
				l = userService.dGetUserList(map);
			}else if("approvalUserList".equals(itemGb)){
				l = userService.dGetApprovalUserList(map);
			}else if("deptUserList".equals(itemGb)){
				l = userService.dGetDeptUserList(map);
			}else if("noAuth".equals(itemGb)){
				l = userService.dGetNoAuth(map);
			}else if("userLoginList".equals(itemGb)){
				l = userService.dGetUserLoginList(map);
			}else if("userMsgChkCnt".equals(itemGb)){
				CommonBean bean = userService.dGetUserMsgChkCnt(map);
				if(bean!=null) l.add(bean);
			}else if("userMsgList".equals(itemGb)){
				l = userService.dGetUserMsgList(map);
			}else if("customCodeList".equals(itemGb)){
				l = dGetCustomCodeList(map);
			}else if("customCodeDetail".equals(itemGb)){
				CommonBean bean = dGetCustomCodeDetail(map);
				if(bean!=null) l.add(bean);
			}else if("mBoardCodeList".equals(itemGb)){
				l = mBoardService.dGetMBoardCodeList(map);
			}else if("mBoardCodeMList".equals(itemGb)){
				l = mBoardService.dGetMBoardCodeMList(map);
			}else if("mBoardCodeBList".equals(itemGb)){
				l = mBoardService.dGetMBoardCodeBList(map);
			}else if("mBoardList".equals(itemGb)){
				l = mBoardService.dGetMBoardList(map);
			}else if("mBoardFileList".equals(itemGb)){
				l = mBoardService.dGetMBoardFileList(map);
			}else if("approvalLineConfList".equals(itemGb)){
				l = docService.dGetApprovalLineConfList(map);
			}else if("approvalLineConfUserList".equals(itemGb)){
				l = docService.dGetApprovalLineConfUserList(map);
			}else if("approvalLineUserList".equals(itemGb)){
				l = docService.dGetApprovalLineUserList(map);
			}else if("myDocList".equals(itemGb)){
				l = docService.dGetMyDocList(map);
			}else if("approvalDocList".equals(itemGb)){
				if(CommonUtil.isNull(map.get("report_gb")).equals("Y") ) {
					map.put("add", "(+)");
				}
				l = docService.dGetApprovalDocList(map);
			}else if("docDetail".equals(itemGb)){
				DocBean bean = docService.dGetDocDetail(map);
				if(bean!=null) l.add(bean);
			}else if("jobMemo".equals(itemGb)){
				JobBean bean = jobService.dGetJobMemo(map);
				if(bean!=null) l.add(bean);
			}else if("jobMemoCtm".equals(itemGb)){
				String bean = jobService.dGetJobMemoCtm(map);
				if(bean!=null) l.add(bean);
			}else if("docWorkList".equals(itemGb)){
				l = jobService.dGetDocWorkList(map);
			}else if("docJobList".equals(itemGb)){
				l = jobService.dGetDocJobList(map);
			}else if("docFileList".equals(itemGb)){
				l = jobService.dGetDocFileList(map);
			}else if("docJobErrList".equals(itemGb)){
				l = jobService.dGetDocJobErrList(map);
			}else if("jobVerHisList".equals(itemGb)){
				l = jobService.dGetJobVerHisList(map);
			}else if("jobLkVerHisList".equals(itemGb)){
				l = jobService.dGetJobLkVerHisList(map);
			}else if("myDocCntList".equals(itemGb)){
				l = docService.dGetMyDocCntList(map);
			}else if("approvalDocCntList".equals(itemGb)){
				l = docService.dGetApprovalDocCntList(map);
			}else if("defJobDocCntList".equals(itemGb)){
				l = docService.dGetDefJobDocCntList(map);
			}else if("defJobWorkCntList".equals(itemGb)){
				l = jobService.dGetDefJobWorkCntList(map);
			}else if("actJobWorkCntList".equals(itemGb)){
				l = jobService.dGetActJobWorkCntList(map);
			}else if("defJobDocUdt".equals(itemGb)){
				l = jobService.dGetDefJobDocUdt(map);
			}else if("defJobUdt".equals(itemGb)){
				l = jobService.dGetDefJobUdt(map);
			}else if("defDocJobUdt".equals(itemGb)){
				l = jobService.dGetDefDocJobUdt(map);
			}else if("defJobUdtLk".equals(itemGb)){
				l = jobService.dGetDefJobUdtLk(map);
			}else if("defDocJobUdtLk".equals(itemGb)){
				l = jobService.dGetDefDocJobUdtLk(map);
			}else if("defJobDocLkUdt".equals(itemGb)){
				l = jobService.dGetDefJobDocLkUdt(map);
			}else if("defJobList".equals(itemGb)){
				//s_job_ids 특수문자 디코딩처리.
				if(!CommonUtil.isNull(map.get("s_job_ids")).equals("")) map.put("s_job_ids", CommonUtil.isNull(map.get("s_job_ids")).replaceAll("&apos;", ""));
				l = jobService.dGetDefJobList(map);
			}else if("defJobLkList".equals(itemGb)){
				//s_job_ids 특수문자 디코딩처리.
				if(!CommonUtil.isNull(map.get("s_job_ids")).equals("")) map.put("s_job_ids", CommonUtil.isNull(map.get("s_job_ids")).replaceAll("&apos;", ""));
				l = jobService.dGetDefJobLkList(map);
			}else if("actJobList".equals(itemGb)){
				l = jobService.dGetActJobList(map);
			}else if("actJobLkList".equals(itemGb)){
				l = jobService.dGetActJobLkList(map);
			}else if("actJobLogAllList".equals(itemGb)){
				l = jobService.dGetActJobLogAllList(map);
			}else if("actJobLogList".equals(itemGb)){
				l = jobService.dGetActJobLogList(map);
			}else if("actJobHisList".equals(itemGb)){
				l = jobService.dGetActJobHisList(map);
			}else if("actJobAlarmList".equals(itemGb)){
				l = jobService.dGetActJobAlarmList(map);
			}else if("defSvrGrpCntList".equals(itemGb)){
				l = jobService.dGetDefSvrGrpCntList(map);
			}else if("actSvrGrpCntList".equals(itemGb)){
				l = jobService.dGetActSvrGrpCntList(map);
			}else if("defJobNodeCntList".equals(itemGb)){
				l = jobService.dGetDefJobNodeCntList(map);
			}else if("actJobNodeCntList".equals(itemGb)){
				l = jobService.dGetActJobNodeCntList(map);
			}else if("defJobNodeGrpCntList".equals(itemGb)){
				l = jobService.dGetDefJobNodeGrpCntList(map);
			}else if("actJobNodeGrpCntList".equals(itemGb)){
				l = jobService.dGetActJobNodeGrpCntList(map);
			}else if("defSvrGrpNodeCntList".equals(itemGb)){
				l = jobService.dGetDefSvrGrpNodeCntList(map);
			}else if("actSvrGrpNodeCntList".equals(itemGb)){
				l = jobService.dGetActSvrGrpNodeCntList(map);
			}else if("defSvrGrpNodeLkList".equals(itemGb)){
				l = jobService.dGetDefSvrGrpNodeLkList(map);
			}else if("actSvrGrpNodeLkList".equals(itemGb)){
				l = jobService.dGetActSvrGrpNodeLkList(map);
			}else if("actSvrGrpNodeGrpCntList".equals(itemGb)){
				l = jobService.dGetActSvrGrpNodeGrpCntList(map);
			}else if("chkNodeItemList".equals(itemGb)){
				l = jobService.dGetChkNodeItemList(map);
			}else if("chkSysNodeItemList".equals(itemGb)){
				l = jobService.dGetChkSysNodeItemList(map);
			}else if("chkSysNodeItemReportList".equals(itemGb)){
				l = jobService.dGetChkSysNodeItemReportList(map);
			}else if("planDefLkList".equals(itemGb)){
				l = jobService.dGetPlanDefLkList(map);
			}else if("planActLkList".equals(itemGb)){
				l = jobService.dGetPlanActLkList(map);
			}else if("planActList".equals(itemGb)){
				l = jobService.dGetPlanActList(map);
			}else if("kmList".equals(itemGb)){
				l = jobService.dGetKMList(map);
			}else if("kmBvList".equals(itemGb)){
				l = jobService.dGetKMBvList(map);
			}else if("drFlowDefList".equals(itemGb)){
				l = jobService.dGetDrFlowDefList(map);
			}else if("drFlowDefUserList".equals(itemGb)){
				l = jobService.dGetDrFlowDefUserList(map);
			}else if("drFlowActList".equals(itemGb)){
				l = jobService.dGetDrFlowActList(map);
			}else if("drFlowActUserList".equals(itemGb)){
				l = jobService.dGetDrFlowActUserList(map);
			}else if("jobApprovalShChkList".equals(itemGb)){
				l = jobService.dGetJobApprovalShChkList(map);
			}else if(itemGb.equals("cmdOwnerList")){
				l = jobService.dGetCmdOwnerList(map); 
			}else if("userListTotal".equals(itemGb)){
				l = userService.dGetUserListTotal(map);
			}else if("agentList".equals(itemGb)){
				l = this.dGetAgentList(map);
			}else if("cronTabList".equals(itemGb)){
				l = this.dGetCustomCodeList(map);
			}else if("cronTabList2".equals(itemGb)){
				l = this.dGetCrontab_info(map);
			}else if("cronTabList3".equals(itemGb)){
				String cron_cds	= CommonUtil.isNull(map.get("cron_cds"));
				String[] cronCdArr	= cron_cds.split(",");
					map.put("cron_cds", cronCdArr);
				l = this.dGetCrontab_info(map);
			}else if("agSync".equals(itemGb)){
				this.agSync(map);
			}else if("agentCntList".equals(itemGb)){
				l = this.dGetAgentCntList(map);
			}else if("actJobCntList".equals(itemGb)){
				l = this.dGetActJobCntList(map);
			}else if("fileTransCntList".equals(itemGb)){
				l = this.dGetFileTransCntList(map);
			}else if("agentPreviewList".equals(itemGb)){
				l = this.dGetAgentPreviewList(map);
			}else if("agentPreviewCnt".equals(itemGb)){
				l = this.dGetAgentPreviewList(map);
			}else if("ServerInfoList".equals(itemGb)){
				map.put("agent_names", CommonUtil.isNull(map.get("agent_names")).replaceAll("&apos;", "\'"));
				String s_value2	= CommonUtil.isNull(map.get("s_value2"));
				if(s_value2.contains("_") && (s_value2.length() == 2)) {
					map.put("s_value2_1", s_value2.substring(0, s_value2.indexOf("_")));
				}
				l = this.dGetServerInfoList(map);
			}else if("ServerInfoList_user".equals(itemGb)){
				map.put("agent_names", CommonUtil.isNull(map.get("agent_names")).replaceAll("&apos;", "\'"));
				String s_value2	= CommonUtil.isNull(map.get("s_value2"));
				if(s_value2.contains("_") && (s_value2.length() == 2)) {
					map.put("s_value2_1", s_value2.substring(0, s_value2.indexOf("_")));
				}
				l = this.dGetServerInfoList_user(map);
			}else if("GroupServerList".equals(itemGb)){
				String s_value	= CommonUtil.isNull(map.get("s_value"));
				if(s_value.contains("_") && (s_value.length() == 2)) {
					map.put("s_value_1", s_value.substring(0, s_value.indexOf("_")));
				}
				l = this.dGetGroupServerList(map);
			}else if("GroupServerList_na".equals(itemGb)){
				l = this.dGetGroupServerList_na(map);
			}else if ("ownerList".equals(itemGb)) {			 	//21.07.05 관리자-작업설정관리-계정관리 페이지 추가
				l = this.dGetOwnerList(map);
			}else if("accountList".equals(itemGb)){
				l = this.dGetAccountList(map);
			}else if("server_accountList".equals(itemGb)){
				l = this.dGetServer_accountList(map);
			}else if("agentPreviewList2".equals(itemGb)){		//21.07.09 관리자-Agent관리- 일괄 변경 추가
				String hostNames	= CommonUtil.isNull(map.get("host_names"));
				String agtMacs		= CommonUtil.isNull(map.get("agt_macs"));
				String[] hostNameArr	= hostNames.split(",");
				String[] agtMacArr		= agtMacs.split(",");
				map.put("host_names", hostNameArr);
				map.put("agt_macs", agtMacArr);
				l = this.dGetAgentPreviewList2(map);
			}else if("UserServerList".equals(itemGb)){
				String s_value2	= CommonUtil.isNull(map.get("s_value2"));
				if(s_value2.contains("_") && (s_value2.length() == 2)) {
					map.put("s_value2_1", s_value2.substring(0, s_value2.indexOf("_")));
				}
				l = this.dGetUserServerList(map);
			}else if("userMapServerList".equals(itemGb) || "userMapServerList2".equals(itemGb)){
				String s_user_gb = CommonUtil.isNull(map.get("ss_user_gb"));
				if(s_user_gb.equals("99")) {
					l = this.dGetAdminMapServerList(map);	
				}else {
					l = this.dGetUserMapServerList(map);	
				}
			}else if(itemGb.equals("sftpRemoteFileList")){
				l = attachService.getSftpRemoteFileList(map);
			}else if(itemGb.equals("remoteFileList")){
				l = attachService.getRemoteFileList(map);
			}else if("agentOwnerList".equals(itemGb)){
				l = this.dGetAgentOwnerList(map);
			}else if("agentUserOwnerList".equals(itemGb)){
				l = this.dGetAgentUserOwnerList(map);
			}else if("jobOwners".equals(itemGb)){
				l = this.dGetJobOwners(map);
			}else if("checkShellContents".equals(itemGb)){
				l = jobService.dGetCheckShellContentsList(map);
			}else if("checkShellContents_bnk".equals(itemGb)){
				l = jobService.dGetCheckShellContentsList_bnk(map);
			}else if("topMenuList".equals(itemGb)){
				l = adminService.dGetTopMenuList(map);
			}else if("subMenuList".equals(itemGb)){
				l = adminService.dGetSubMenuList(map);
			}else if(itemGb.equals("attachFileList")){
				l = attachService.getUploadFileList(map);
			}else if(itemGb.equals("attachApprovalList")){
				l = docService.dGetAttachApprovalList(map);
			}else if(itemGb.equals("userDownList")){
				l = statisService.getUserDownList(map);
			}else if(itemGb.equals("downFileList")){
				l = docService.getDownFileList(map);
			}else if(itemGb.equals("attachTransferList")){
				l = docService.dGetAttachTransferList(map);
			}else if(itemGb.equals("fileDetectList")){
				l = docService.getFileDetectList(map);
			}else if("getReportJob".equals(itemGb)){
				l = docService.dGetReportJob(map);
			}else if ("dirList".equals(itemGb)) {			 	
				l = this.dGetDirList(map);
			}else if("server_dirList".equals(itemGb)){
				l = this.dGetServer_dirList(map);
			}else if("group_dirList".equals(itemGb)){
				l = this.dGetGroup_dirList(map);
			}else if("user_group_dirList".equals(itemGb)){
				System.out.println("map : " + map);
				l = this.dGetUser_group_dirList(map);
			}else if("allApprovalDocList".equals(itemGb)){
				if(CommonUtil.isNull(map.get("report_gb")).equals("Y") ) {
					map.put("add", "(+)");
				}
				l = docService.dGetAllApprovalDocList(map);
				
			}else if("jobStatList".equals(itemGb)){
				l = docService.dGetJobStatList(map);
				
			}else if("newDayYnList".equals(itemGb)){
				l = adminService.dGetNewDayYnList(map);
			}else if("logFileView".equals(itemGb)){
				l = null;
				
			}else if ("userMappingServerList".equals(itemGb)  ) {
				l = this.dGetUserMappingServerList(map);
			}else if ("userMappingServerList2".equals(itemGb)  ) {
				l = this.dGetUserMappingServerList2(map);
			}else if ("userMappingServerList3".equals(itemGb)  ) {
				l = this.dGetUserMappingServerList3(map);
			}else if("systemMenuList".equals(itemGb)){
				l = adminService.dGetSystemMenuList(map);
			}else if("compareServer".equals(itemGb)){
				l = this.dGetCompareServer(map);
			}else if("compareServerList".equals(itemGb)){
				l = this.dGetCompareServerList(map);
			}else if("workMenuList".equals(itemGb)){
				l = adminService.dGetWorkMenuList(map);
			}else if("userDetailList".equals(itemGb)){
				l = userService.dGetUserDetailList(map);
			}else if("userGroupDetailList".equals(itemGb)){
				l = userService.dGetUserGroupDetailList(map);
			}else if("agentPreviewHostList".equals(itemGb)){
				l = this.dGetAgentPreviewHostList(map);
			}else if("defJobIdChk".equals(itemGb)){
				String job_ids = CommonUtil.isNull(map.get("job_ids"));
				
				if(!"".equals(job_ids)){
					List<String> lTmp = new ArrayList<String>();
					String[] aTmp = job_ids.split(",");
					for(int i=0;i<aTmp.length;i++){
						lTmp.add(aTmp[i].trim());
					}
					map.put("job_ids", lTmp);
				}
				l = this.dGetDefJobIdChk(map);
			}else if("checkHeadApprovalCnt".equals(itemGb)){
				CommonBean bean = userService.dGetCheckHeadApprovalCnt(map);
				if(bean!=null) l.add(bean);
			}
    	}catch(Exception e){
    		throw e;
    	}
		
		return l;
	}
	
	public Map getExcelDefJobList_ctm(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		File f = null;
		String file_path = "";
		String file_nm = "";
		try{
			MultipartHttpServletRequest multi = (MultipartHttpServletRequest) map.get("MREQUEST");
			
			Iterator fileNameIterator = multi.getFileNames();
			while (fileNameIterator.hasNext()) {
					
				List<MultipartFile> multiFiles = multi.getFiles((String) fileNameIterator.next());
					
				for(int i=0;multiFiles!=null&&i<multiFiles.size();i++){
					MultipartFile multiFile = multiFiles.get(i);
						
					if(!multiFile.isEmpty()){
						
						file_path = CommonUtil.getDefaultFilePathTmp();
						file_nm = System.currentTimeMillis()+"."+CommonUtil.getFileKb(multiFile.getOriginalFilename());
						
						if(!FileUpload.uploadFormFile(multiFile, file_path, file_nm)){
							throw new Exception("FileUpload.uploadFormFile");
						}
					}
				}
			}
			
			ExcelUtil eu = new ExcelUtil();
			ArrayList<String[]> exList = eu.getExcelRead(file_path, file_nm);
			
			String[] aEx = {	"job_work","job_grp"
								,"job_id","job_nm","job_class","confirm_yn","job_gb"
								,"cmd_node","cmd_owner","cmd_path","cmd","cmd_param"
								,"str_input","str_suc","str_err","cyclic_info"
								,"job_desc","err_desc","in_job_ids"
								,"cal_cd","sched_ymd","sched_time_h","sched_time_m","sched_time_to_h","sched_time_to_m"
								,"crs_time_h","crs_time_m","cri_time_h","cri_time_m"
								,"max_time_h","max_time_m","max_time_s"
								,"max_wait"
								,"ctm_cond_nm"};
			
			List<Map> mExList = new ArrayList<Map>();
			for(int i=1; null!=exList&&i<exList.size(); i++){
				
				String[] items = exList.get(i);
				if(null!=items&&0<items.length){
					Map<String,String> mTmp = new HashMap<String,String>();
					for(int j=0;j<items.length&&j<aEx.length;j++){
						String sTmp = CommonUtil.isNull(items[j]);
						if( "job_id".equals(aEx[j]) || "job_gb".equals(aEx[j]) || "job_grp".equals(aEx[j])
								|| "cyclic_info".equals(aEx[j]) || "confirm_yn".equals(aEx[j])
								|| "in_job_ids".equals(aEx[j]) ) sTmp = sTmp.toUpperCase();
						if( "job_gb".equals(aEx[j]) ) sTmp = CommonUtil.getMessage("JOB.GB.E."+sTmp);
						
						mTmp.put(aEx[j], sTmp);
					}
					
					if("".equals(mTmp.get("job_id"))) break;
					mExList.add(mTmp);
				}
			
			}
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			rMap.put("mExList", mExList);
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}finally{
			try{new File(file_path,file_nm).delete();}catch(Exception e){};
		}
		
		return rMap;
	}
	
	
	// procedure
	public synchronized Map dPrcCtmJobDef(Map map) throws Exception {
		Map rMap = new HashMap();
		
		String key = "";
		List<Map<String,Object>> pMapList = null;
		String r_code = "";
		String r_ver_seq = "";
		String flag = CommonUtil.isNull(map.get("flag"));
		String data_center = CommonUtil.isNull(map.get("data_center"));
		String job_name = CommonUtil.isNull(map.get("job_name"));
		
		try {
			
			if(flag.equals("udt")) {
				Map delMap = new HashMap();
				
				delMap.put("flag", "del");
				delMap.put("data_center", data_center);
				delMap.put("job_name", job_name);
				
				rMap = worksPrcDao.dPrcCtmJobDefCondI(delMap);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				
				rMap = worksPrcDao.dPrcCtmJobDefCondO(delMap);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				
				rMap = worksPrcDao.dPrcCtmJobDefSetVar(delMap);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				
				rMap = worksPrcDao.dPrcCtmJobDefShout(delMap);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				
				rMap = worksPrcDao.dPrcCtmJobDefResQ(delMap);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				
				rMap = worksPrcDao.dPrcCtmJobDefOnDo(delMap);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}
			
			/* ctm_job_def */
			rMap = worksPrcDao.dPrcCtmJobInfoVer(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			r_ver_seq = CommonUtil.isNull(rMap.get("r_ver_seq"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			System.out.println(job_name + " dPrcCtmJobInfoVer success");
			
			map.put("ver_seq", r_ver_seq);
			
			/* ctm_job_def */
			rMap = worksPrcDao.dPrcCtmJobDef(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			System.out.println(job_name + " dPrcCtmJobDef success");
			
			/* ctm_job_def_cond_i */
			key = "cond_i_name,cond_i_odate,cond_i_and_or";
			//pMapList.clear();
			pMapList = CommonUtil.getParamMapList(key, map);
			
			for (int i=0; i<pMapList.size(); i++) {
				
				Map<String,Object> nameMap = pMapList.get(i);
				
				map.put("cond_name", CommonUtil.isNull(nameMap.get("cond_i_name")));
				map.put("odate", CommonUtil.isNull(nameMap.get("cond_i_odate")));
				map.put("and_or", CommonUtil.isNull(nameMap.get("cond_i_and_or")));
				
				rMap = worksPrcDao.dPrcCtmJobDefCondI(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}
			
			System.out.println(job_name + " dPrcCtmJobDefCondI success");
			
			/* ctm_job_def_cond_o */
			key = "cond_o_name,cond_o_odate,cond_o_sign";
			pMapList.clear();
			pMapList = CommonUtil.getParamMapList(key, map);
			
			for (int i=0; i<pMapList.size(); i++) {
				
				Map<String,Object> nameMap = pMapList.get(i);
				
				map.put("cond_name", CommonUtil.isNull(nameMap.get("cond_o_name")));
				map.put("odate", CommonUtil.isNull(nameMap.get("cond_o_odate")));
				map.put("sign", CommonUtil.isNull(nameMap.get("cond_o_sign")));
				
				rMap = worksPrcDao.dPrcCtmJobDefCondO(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}
			
			System.out.println(job_name + " dPrcCtmJobDefCondO success");
			
			/* ctm_job_def_setvar */
			key = "var_name,var_value";
			pMapList.clear();
			pMapList = CommonUtil.getParamMapList(key, map);
			
			for (int i=0; i<pMapList.size(); i++) {
				
				Map<String,Object> nameMap = pMapList.get(i);
				
				map.put("var_name", CommonUtil.isNull(nameMap.get("var_name")));
				map.put("var_value", CommonUtil.isNull(nameMap.get("var_value")));
				
				rMap = worksPrcDao.dPrcCtmJobDefSetVar(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}
			
			System.out.println(job_name + " dPrcCtmJobDefSetVar success");
			
			/* ctm_job_def_shout */
			key = "shout_when_cond,shout_time,shout_dest,shout_urgency,shout_message";
			pMapList.clear();
			pMapList = CommonUtil.getParamMapList(key, map);
			
			for (int i=0; i<pMapList.size(); i++) {
				
				Map<String,Object> nameMap = pMapList.get(i);
				
				map.put("when_cond", CommonUtil.isNull(nameMap.get("shout_when_cond")));
				map.put("shout_time", URLDecoder.decode(CommonUtil.isNull(nameMap.get("shout_time"))));	// > 특수문자처리
				map.put("shout_dest", CommonUtil.isNull(nameMap.get("shout_dest")));
				map.put("urgency", CommonUtil.isNull(nameMap.get("shout_urgency")));
				map.put("message", CommonUtil.isNull(nameMap.get("shout_message")));
				
				rMap = worksPrcDao.dPrcCtmJobDefShout(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}
			
			System.out.println(job_name + " dPrcCtmJobDefShout success");
			
			/* ctm_job_def_res_q */
			key = "res_name,quant";
			pMapList.clear();
			pMapList = CommonUtil.getParamMapList(key, map);
			
			for (int i=0; i<pMapList.size(); i++) {
				
				Map<String,Object> nameMap = pMapList.get(i);
				
				map.put("res_name", CommonUtil.isNull(nameMap.get("res_name")));
				map.put("quant", CommonUtil.isNull(nameMap.get("quant")));
				
				rMap = worksPrcDao.dPrcCtmJobDefResQ(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}
			
			System.out.println(job_name + " dPrcCtmJobDefResQ success");
			
			/* ctm_job_def_ondo */
			key = "ondo_type,on_stmt,on_code,do_act,do_shout_dest,do_shout_urgency,do_shout_message,do_cond_name"
					+ "do_cond_odate,do_cond_sign,do_var_name,do_var_value,do_force_table,do_force_job,do_force_odate,do_output_opt"
					+ "do_output_parm,do_mail_urgency,do_mail_dest,do_mail_dest_cc,do_mail_subject,do_mail_message";
			
			int if_no = -1;
			
			pMapList.clear();
			pMapList = CommonUtil.getParamMapList(key, map);
			
			for (int i=0; i<pMapList.size(); i++) {
				
				Map<String,Object> nameMap = pMapList.get(i);
				
				if(CommonUtil.isNull(nameMap.get("ondo_type")).equals("ON")) {
					++if_no;
				}
				
				map.put("if_no", Integer.toString(if_no));
				map.put("ondo_type", CommonUtil.isNull(nameMap.get("ondo_type")));
				map.put("on_stmt", CommonUtil.isNull(nameMap.get("on_stmt")));
				map.put("on_code", CommonUtil.isNull(nameMap.get("on_code")));
				map.put("do_act", CommonUtil.isNull(nameMap.get("do_act")));
				map.put("shout_dest", CommonUtil.isNull(nameMap.get("do_shout_dest")));
				map.put("shout_urgency", CommonUtil.isNull(nameMap.get("do_shout_urgency")));
				map.put("shout_message", CommonUtil.isNull(nameMap.get("do_shout_message")));
				map.put("cond_name", CommonUtil.isNull(nameMap.get("do_cond_name")));
				map.put("cond_odate", CommonUtil.isNull(nameMap.get("do_cond_odate")));
				map.put("cond_sign", CommonUtil.isNull(nameMap.get("do_cond_sign")));
				map.put("var_name", CommonUtil.isNull(nameMap.get("do_var_name")));
				map.put("var_value", CommonUtil.isNull(nameMap.get("do_var_value")));
				map.put("force_table", CommonUtil.isNull(nameMap.get("do_force_table")));
				map.put("force_job", CommonUtil.isNull(nameMap.get("do_force_job")));
				map.put("force_odate", CommonUtil.isNull(nameMap.get("do_force_odate")));
				map.put("output_opt", CommonUtil.isNull(nameMap.get("do_output_opt")));
				map.put("output_parm", CommonUtil.isNull(nameMap.get("do_output_parm")));
				map.put("mail_urgency", CommonUtil.isNull(nameMap.get("do_mail_urgency")));
				map.put("mail_dest", CommonUtil.isNull(nameMap.get("do_mail_dest")));
				map.put("mail_dest_cc", CommonUtil.isNull(nameMap.get("do_mail_dest_cc")));
				map.put("mail_subject", CommonUtil.isNull(nameMap.get("do_mail_subject")));
				map.put("mail_message", CommonUtil.isNull(nameMap.get("do_mail_message")));
				
				rMap = worksPrcDao.dPrcCtmJobDefOnDo(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}
			
			System.out.println(job_name + " dPrcCtmJobDefOnDo success");
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	// procedure
	public synchronized Map dPrcCtmDocUdt(Map map) throws Exception {
		Map rMap = new HashMap();
		
		String key = "";
		List<Map<String,Object>> pMapList = null;
		String r_code = "";
		String r_ver_seq = "";
		String flag = CommonUtil.isNull(map.get("flag"));
		String doc_cd = CommonUtil.isNull(map.get("doc_cd"));
		String job_name = CommonUtil.isNull(map.get("job_name"));
		
		try {
			
			if(flag.equals("udt")) {
				Map delMap = new HashMap();
				
				delMap.put("flag", "del");
				delMap.put("doc_cd", doc_cd);
				delMap.put("job_name", job_name);
				
				rMap = worksPrcDao.dPrcCtmDocUdtCondI(delMap);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				
				rMap = worksPrcDao.dPrcCtmDocUdtSetVar(delMap);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}
			
			/* ctm_doc_udt */
			rMap = worksPrcDao.dPrcCtmDocUdt(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			System.out.println(job_name + " dPrcCtmDocUdt success");
			
			/* ctm_doc_udt_cond_i */
			key = "cond_i_name,cond_i_odate,cond_i_and_or";
			//pMapList.clear();
			pMapList = CommonUtil.getParamMapList(key, map);
			
			for (int i=0; i<pMapList.size(); i++) {
				
				Map<String,Object> nameMap = pMapList.get(i);
				
				map.put("cond_name", CommonUtil.isNull(nameMap.get("cond_i_name")));
				map.put("odate", CommonUtil.isNull(nameMap.get("cond_i_odate")));
				map.put("and_or", CommonUtil.isNull(nameMap.get("cond_i_and_or")));
				
				rMap = worksPrcDao.dPrcCtmDocUdtCondI(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}
			
			System.out.println(job_name + " dPrcCtmDocUdtCondI success");
			
			/* ctm_doc_udt_setvar */
			key = "var_name,var_value";
			pMapList.clear();
			pMapList = CommonUtil.getParamMapList(key, map);
			
			for (int i=0; i<pMapList.size(); i++) {
				
				Map<String,Object> nameMap = pMapList.get(i);
				
				map.put("var_name", CommonUtil.isNull(nameMap.get("var_name")));
				map.put("var_value", CommonUtil.isNull(nameMap.get("var_value")));
				
				rMap = worksPrcDao.dPrcCtmDocUdtSetVar(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}
			
			System.out.println(job_name + " dPrcCtmDocUdtSetVar success");
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public synchronized Map dPrcAgentPreview(Map map) throws Exception {
		
		String r_code = "";
		Map rMap = new HashMap();
		try {
			String flag 		= CommonUtil.isNull(map.get("flag"));
			String host_name 	= CommonUtil.isNull(map.get("host_name"));
			String agt_mac 		= CommonUtil.isNull(map.get("agt_mac"));
			
			if(!"".equals(host_name) && host_name.contains(",")){
				List<String> lTmp = new ArrayList<String>();
				
				String[] aTmp 	= host_name.split(",");
				String[] aTmp2 	= agt_mac.split(",");
				
				for(int i=0;i<aTmp.length;i++){
					
					map.put("host_name", aTmp[i].trim());
					map.put("agt_mac", aTmp2[i].trim());
					
					rMap = worksPrcDao.dPrcAgentPreview(map);
				}
			} else {
				rMap = worksPrcDao.dPrcAgentPreview(map);
			}
			
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		return rMap;
	}
	
	public List<CommonBean> dGetUserMappingServerList(Map map){
		return worksDao.dGetUserMappingServerList(map);
	}
	
	public List<CommonBean> dGetUserMappingServerList2(Map map){
		return worksDao.dGetUserMappingServerList2(map);
	}
	
	public List<CommonBean> dGetUserMappingServerList3(Map map){
		return worksDao.dGetUserMappingServerList3(map);
	}
}
