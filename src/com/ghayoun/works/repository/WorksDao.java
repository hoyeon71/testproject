package com.ghayoun.works.repository;

import java.util.*;
import java.io.*;

import com.ghayoun.works.domain.*;

public interface WorksDao {
	
	public List<CommonBean> dGetDeptList(Map map);
	public List<CommonBean> dGetDeptListTotal(Map map);
	public List<CommonBean> dGetDutyList(Map map);

	
	public UserBean dGetUserLogin(Map map);
	
	public UserBean dGetUserDetail(Map map);
	public UserBean dGetUserGroupDetail(Map map);
	public List<UserBean> dGetUserList(Map map);
	public List<UserBean> dGetActPlanUserList(Map map);
	
	public List<UserBean> dGetApprovalUserList(Map map);
	
	public List<CommonBean> dGetNoAuth(Map map);
	
	public List<UserBean> dGetUserLoginList(Map map);
	
	public List<CommonBean> dGetGroupExcelInfo(Map map);
	
	public List<UserBean> dGetGroupAgentList(Map map);
	
	public CommonBean dGetUserMsgChkCnt(Map map);
	public List<UserBean> dGetUserMsgList(Map map);
	
	public List<CommonBean> dGetSvrGrpCntList(Map map);
	
	public List<CommonBean> dGetCustomCodeList(Map map);
	
	public CommonBean dGetCustomCodeDetail(Map map);
	public CommonBean dGetCustomCodeDetail_temp(Map map);
	
	public List<CommonBean> dGetCalendarList(Map map);
	
	public List<CommonBean> dGetCalYList(Map map);
	public List<CommonBean> dGetCalYList2(Map map);
	
	public List<CommonBean> dGetCalExList(Map map);
	
	public List<CommonBean> dGetCalDateList(Map map);
	
	public List<UserBean> dGetDeptUserList(Map map);
	
	public List<JobBean> dGetDeptUserList02(Map map); 
	
	public List<JobBean> dGetDeptUserList03(Map map);
	
	public List<JobBean> dGetGroupUserList(Map map);
	public List<JobBean> dGetErrorSmsGroupUserList(Map map);
	public List<CommonBean> dGetGroupList(Map map);
	public List<CommonBean> dGetGroupListTotal(Map map);
	
	public List<MBoardBean> dGetMBoardCodeList(Map map);
	
	public List<MBoardBean> dGetMBoardCodeMList(Map map);
	    
	public List<MBoardBean> dGetMBoardCodeBList(Map map);
	
	public List<CommonBean> dGetTopMenuList(Map map);
	public List<CommonBean> dGetSubMenuList(Map map);
	public List<CommonBean> dGetSystemMenuList(Map map);
	public List<CommonBean> dGetWorkMenuList(Map map);
	
	public List<MBoardBean> dGetMBoardFileList(Map map);
	public List<MBoardBean> dGetMBoardList(Map map);
	

	public List<ApprovalLineBean> dGetApprovalLineConfList(Map map);
	public List<ApprovalLineBean> dGetApprovalLineConfUserList(Map map);
	
	public List<ApprovalLineBean> dGetApprovalLineUserList(Map map);
	
	public List<DocBean> dGetMyDocList(Map map);
    
    public List<DocBean> dGetApprovalDocList(Map map);
	
    public DocBean dGetDocDetail(Map map);
    
    public List<DocBean> dGetMyDocCntList(Map map);

	public List<DocBean> dGetApprovalDocCntList(Map map);
    
	public List<DocBean> dGetDefJobDocCntList(Map map);
	
    public MetaDbBean dGetMetaDbDetail(Map map);
	public List<MetaDbBean> dGetMetaDbList(Map map);
	
	public JobBean dGetJobMemo(Map map);
	public String dGetJobMemoCtm(Map map);
	
	public List<JobBean> dGetDocWorkList(Map map);
	public List<JobBean> dGetDocJobList(Map map);
	public List<AttachBean> dGetDocFileList(Map map);
	public List<JobBean> dGetDocJobErrList(Map map);
	
	public List<JobBean> dGetJobVerHisList(Map map);
	public List<JobBean> dGetJobLkVerHisList(Map map);
	
	public List<JobBean> dGetDefJobWorkCntList(Map map);
	public List<JobBean> dGetActJobWorkCntList(Map map);
	
	public List<JobBean> dGetDefJobDocUdt(Map map);
	public List<JobBean> dGetDefJobUdt(Map map);
	public List<JobBean> dGetDefJobUdtLk(Map map);
	public List<JobBean> dGetDefDocJobUdtLk(Map map);
	public List<JobBean> dGetDefJobDocLkUdt(Map map);
	public List<JobBean> dGetDefDocJobUdt(Map map);
	
	public List<JobBean> dGetDefJobList(Map map);
	
	public List<JobBean> dGetDefJobLkList(Map map);
	
	public List<JobBean> dGetActJobList(Map map);
	
	public List<JobBean> dGetActJobLkList(Map map);
	
	public List<JobBean> dGetActJobLogAllList(Map map);
	public List<JobBean> dGetActJobLogList(Map map);
	
	public List<JobBean> dGetActJobHisList(Map map) ;
	public List<JobBean> dGetActJobAlarmList(Map map) ;
	
	public List<JobBean> dGetDefSvrGrpCntList(Map map);
	public List<JobBean> dGetActSvrGrpCntList(Map map);

	public List<JobBean> dGetDefJobNodeCntList(Map map);
	public List<JobBean> dGetActJobNodeCntList(Map map);
	
	public List<JobBean> dGetDefJobNodeGrpCntList(Map map);
	public List<JobBean> dGetActJobNodeGrpCntList(Map map);
	
	public List<JobBean> dGetDefSvrGrpNodeCntList(Map map);
	public List<JobBean> dGetActSvrGrpNodeCntList(Map map);
	
	public List<JobBean> dGetDefSvrGrpNodeLkList(Map map);
	public List<JobBean> dGetActSvrGrpNodeLkList(Map map);
	
	public List<JobBean> dGetActSvrGrpNodeGrpCntList(Map map);
	
	public List<JobBean> dGetChkNodeItemList(Map map);
	
	public List<JobBean> dGetChkSysNodeItemList(Map map);
	public List<JobBean> dGetChkSysNodeItemReportList(Map map);
	
	public List<JobBean> dGetPlanDefLkList(Map map);
	public List<JobBean> dGetPlanActLkList(Map map);
	public List<JobBean> dGetPlanActJobChkList(Map map);
	public List<JobBean> dGetPlanActList(Map map) ;
	
	public List<KMBean> dGetKMList(Map map);
	public List<KMBean> dGetKMBvList(Map map);
	
	public List<DrFlowBean> dGetDrFlowDefList(Map map);
	public List<DrFlowBean> dGetDrFlowDefUserList(Map map);
	public List<DrFlowBean> dGetDrFlowActList(Map map);
	public List<DrFlowBean> dGetDrFlowActUserList(Map map);
	
	public List<JobBean> dGetJobApprovalShChkList(Map map);
	public List<JobBean> dGetCmdOwnerList(Map map);
	
	public List<UserBean> dGetUserListTotal(Map map);
	
	public List<CommonBean> dGetAgentList(Map map);
	public List<CommonBean> dGetUserGroupAgentList(Map map);
	
	public List<CommonBean> dGetAgentCntList(Map map);
	public List<CommonBean> dGetActJobCntList(Map map);
	public List<CommonBean> dGetFileTransCntList(Map map);
	
	public List<CommonBean> dGetAgentPreviewList(Map map);
	
	public List<CommonBean> dGetServerInfoList(Map map);
	public List<CommonBean> dGetServerInfoList_user(Map map);
	public List<CommonBean> dGetGroupServerList(Map map);
	public List<CommonBean> dGetGroupServerList_na(Map map);
	public List<CommonBean> dGetAccountList(Map map);
	public List<CommonBean> dGetServer_accountList(Map map);
	public List<CommonBean> dGetCompareServerList(Map map);
	public List<CommonBean> dGetAgentOwnerList(Map map);
	public List<CommonBean> dGetAgentUserOwnerList(Map map);
	public List<CommonBean> dGetJobOwners(Map map);
	public List<CommonBean> dGetCompareServer(Map map);
	public List<CommonBean> dGetUserServerList(Map map);
	public List<CommonBean> dGetUserMapServerList(Map map);
	public List<CommonBean> dGetAdminMapServerList(Map map);
	
	public List<CommonBean> dGetOwnerList(Map map); 			//21.07.05 관리자-작업설정관리-계정관리 페이지 추가
	
	public List<CommonBean> dGetAgentPreviewList2(Map map);		//21.07.09 관리자-Agent관리- 일괄 변경 추가
	
	public List<CommonBean> dGetAgentPreviewHostList(Map map);
	
	public List<CommonBean> dGetIsBizDay(Map map);
	
	public List<DocBean> dGetAttachApprovalList(Map map);
	
	public List<DocBean> dGetAttachTransferList(Map map);
	
	public List<DocBean> getDownFileList(Map map);
	
	public List<DocBean> getFileDetectList(Map map);
	
	public DocBean dGetDownloadFileName(Map map);
	
	public List<DocBean> dGetReportJob(Map map);
	
	public List<CommonBean> dGetDirList(Map map);
	
	public List<CommonBean> dGetServer_dirList(Map map);
	
	public List<CommonBean> dGetGroup_dirList(Map map);
	public List<CommonBean> dGetUser_group_dirList(Map map);
	
	public List<DocBean> dGetAllApprovalDocList(Map map);
	public List<DocBean> dGetJobStatList(Map map);
	
	public List<UserBean> dGetNewDayYnList(Map map);
	
	public List<CommonBean> dGetUserMappingServerList(Map map);
	public List<CommonBean> dGetUserMappingServerList2(Map map);
	public List<CommonBean> dGetUserMappingServerList3(Map map);
	
	public List<UserBean> dGetUserDetailList(Map map);
	public List<UserBean> dGetUserGroupDetailList(Map map);
	
	public List<String> dGetDefJobIdChk(Map map);
	public List<CommonBean> dGetCrontab_info(Map map);
	
	public CommonBean dGetJobCntInJobWork(Map map);
	public List<JobBean> dGetDiffOrderYmdList(Map map);
	public List<JobBean> dGetDiffRunCount(Map map);
	public List<CommonBean> dGetAginfoPreviewCnt(Map map);
	
	public CommonBean dGetCheckHeadApprovalCnt(Map map);
	public String dGetGroupNm(Map map);
}

