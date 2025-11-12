package com.ghayoun.works.repository;

import java.util.*;
import java.io.*;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.orm.ibatis.support.SqlMapClientDaoSupport;

import com.ghayoun.works.domain.*;
import com.ghayoun.common.util.*;

public class WorksDaoImpl extends SqlMapClientDaoSupport implements WorksDao { 

    protected final Logger logger = LoggerFactory.getLogger(getClass());
	
    public List<CommonBean> dGetDeptList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.deptList",map);
	    return beanList;
	}
    
    public List<CommonBean> dGetDeptListTotal(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.deptListTotal",map);
	    return beanList;
	}
    
    public List<CommonBean> dGetGroupList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.groupList",map);
	    return beanList;
	}
    
    public List<CommonBean> dGetGroupListTotal(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.groupListTotal",map);
	    return beanList;
	}
    
    public List<CommonBean> dGetDutyList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.dutyList",map);
	    return beanList;
	}
    
    public UserBean dGetUserLogin(Map map){
		UserBean bean = (UserBean)getSqlMapClientTemplate().queryForObject("WORKS.userLogin",map);
	    return bean;
	}
	
	public UserBean dGetUserDetail(Map map){
		UserBean bean = (UserBean)getSqlMapClientTemplate().queryForObject("WORKS.userDetail",map);
	    return bean;
	}
	
	public UserBean dGetUserGroupDetail(Map map){
		UserBean bean = (UserBean)getSqlMapClientTemplate().queryForObject("WORKS.userGroupDetail",map);
	    return bean;
	}
	
	public List<UserBean> dGetUserList(Map map){
    	List<UserBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.userList",map);
	    return beanList;
	}
	
	public List<UserBean> dGetActPlanUserList(Map map){
		List<UserBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.actPlanUserList",map);
		return beanList;
	}
	
	public List<UserBean> dGetApprovalUserList(Map map){
    	List<UserBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.approvalUserList",map);
	    return beanList;
	}
	
	public List<CommonBean> dGetNoAuth(Map map){
		List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.noAuth",map);
	    return beanList;
	}
	
	public List<UserBean> dGetUserLoginList(Map map){
    	List<UserBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.userLoginList",map);
	    return beanList;
	}
	
	public List<CommonBean> dGetGroupExcelInfo(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.groupExcelInfo",map);
	    return beanList;
	}
	
	public List<UserBean> dGetGroupAgentList(Map map){
    	List<UserBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.groupAgentList",map);
	    return beanList;
	}
	
	public CommonBean dGetUserMsgChkCnt(Map map){
		CommonBean bean = (CommonBean)getSqlMapClientTemplate().queryForObject("WORKS.userMsgChkCnt",map);
	    return bean;
	}
	public List<UserBean> dGetUserMsgList(Map map){
    	List<UserBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.userMsgList",map);
	    return beanList;
	}
	
    public List<CommonBean> dGetSvrGrpCntList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.svrGrpCntList",map);
	    return beanList;
	}

    public List<CommonBean> dGetCustomCodeList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.customCodeList",map);
	    return beanList;
	}
    
    public CommonBean dGetCustomCodeDetail(Map map){
    	CommonBean bean = (CommonBean)getSqlMapClientTemplate().queryForObject("COMMON.customCodeDetail",map);
	    return bean;
	}
    
    public CommonBean dGetCustomCodeDetail_temp(Map map){
    	CommonBean bean = (CommonBean)getSqlMapClientTemplate().queryForObject("COMMON.customCodeDetail_temp",map);
	    return bean;
	}
    
    public List<CommonBean> dGetCalendarList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.calendarList",map);
	    return beanList;
	}
    
    public List<CommonBean> dGetCalYList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.calYList",map);
	    return beanList;
	}
    
    public List<CommonBean> dGetCalYList2(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.calYList2",map);
	    return beanList;
	}
    
    public List<CommonBean> dGetCalExList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.calExList",map);
	    return beanList;
	}

    public List<CommonBean> dGetCalDateList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.calDateList",map);
	    return beanList;
	}
    
	public List<UserBean> dGetDeptUserList(Map map){
    	List<UserBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.deptUserList",map);
	    return beanList;
	}
	
    public List<MBoardBean> dGetMBoardCodeList(Map map){
    	List<MBoardBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.mBoardCodeList",map);
	    return beanList;
	}
    public List<MBoardBean> dGetMBoardCodeMList(Map map){
    	List<MBoardBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.mBoardCodeMList",map);
	    return beanList;
	}
    public List<MBoardBean> dGetMBoardCodeBList(Map map){
    	List<MBoardBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.mBoardCodeBList",map);
	    return beanList;
	}
    public List<CommonBean> dGetTopMenuList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.topMenuList",map);
	    return beanList;
	}
    public List<CommonBean> dGetSubMenuList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.subMenuList",map);
	    return beanList;
	}
    public List<CommonBean> dGetSystemMenuList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.systemMenuList",map);
	    return beanList;
	}
    public List<CommonBean> dGetWorkMenuList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.workMenuList",map);
	    return beanList;
	}
    public List<MBoardBean> dGetMBoardFileList(Map map){
    	List<MBoardBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.mBoardFileList",map);
	    return beanList;
	}
    public List<MBoardBean> dGetMBoardList(Map map){
    	List<MBoardBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.mBoardList",map);
	    return beanList;
	}
    

	public List<ApprovalLineBean> dGetApprovalLineConfList(Map map){
    	List<ApprovalLineBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.approvalLineConfList",map);
	    return beanList;
	}
	public List<ApprovalLineBean> dGetApprovalLineConfUserList(Map map){
    	List<ApprovalLineBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.approvalLineConfUserList",map);
	    return beanList;
	}
	
	public List<ApprovalLineBean> dGetApprovalLineUserList(Map map){
    	List<ApprovalLineBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.approvalLineUserList",map);
	    return beanList;
	}
	
	public List<DocBean> dGetMyDocList(Map map){
    	List<DocBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.myDocList",map);
	    return beanList;
	}
	
	public List<DocBean> dGetReportJob(Map map){
    	List<DocBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.dGetReportJob",map);
	    return beanList;
	}
    
    public List<DocBean> dGetApprovalDocList(Map map){
    	List<DocBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.approvalDocList",map);
	    return beanList;
	}
	
    public DocBean dGetDocDetail(Map map){
		DocBean bean =  (DocBean)getSqlMapClientTemplate().queryForObject("WORKS.docDetail",map);
		return bean;
	}
    
	public List<DocBean> dGetMyDocCntList(Map map){
		List<DocBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.myDocCntList",map);
		return beanList;
	}

	public List<DocBean> dGetApprovalDocCntList(Map map){
		List<DocBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.approvalDocCntList",map);
		return beanList;
	}
    
	public List<DocBean> dGetDefJobDocCntList(Map map){
		List<DocBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.defJobDocCntList",map);
		return beanList;
	}
   
	public MetaDbBean dGetMetaDbDetail(Map map){
		MetaDbBean bean = (MetaDbBean)getSqlMapClientTemplate().queryForObject("WORKS.metaDbDetail",map);
	    return bean;
	}
	public List<MetaDbBean> dGetMetaDbList(Map map){
    	List<MetaDbBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.metaDbList",map);
	    return beanList;
	}
	

	public JobBean dGetJobMemo(Map map){
		JobBean bean = (JobBean)getSqlMapClientTemplate().queryForObject("WORKS.jobMemo",map);
	    return bean;
	}

	public String dGetJobMemoCtm(Map map){
		String memo = (String)getSqlMapClientTemplate().queryForObject("WORKS.jobMemoCtm",map);
	    return memo;
	}

	public List<JobBean> dGetDocWorkList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.docWorkList",map);
	    return beanList;
	}
	public List<JobBean> dGetDocJobList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.docJobList",map);
	    return beanList;
	}
	public List<AttachBean> dGetDocFileList(Map map) {
		List<AttachBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.docFileList",map);
	    return beanList;
	}
	public List<JobBean> dGetDocJobErrList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.docJobErrList",map);
	    return beanList;
	}
	
	public List<JobBean> dGetJobVerHisList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.jobVerHisList",map);
	    return beanList;
	}
	public List<JobBean> dGetJobLkVerHisList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.jobLkVerHisList",map);
	    return beanList;
	}

	public List<JobBean> dGetDefJobWorkCntList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.defJobWorkCntList",map);
	    return beanList;
	}
	public List<JobBean> dGetActJobWorkCntList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.actJobWorkCntList",map);
	    return beanList;
	}
	
	public List<JobBean> dGetDefJobDocUdt(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.defJobDocUdt",map);
	    return beanList;
	}
	
	public List<JobBean> dGetDefJobUdt(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.defJobUdt",map);
	    return beanList;
	}
	
	public List<JobBean> dGetDefDocJobUdt(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.defDocJobUdt",map);
	    return beanList;
	}
	
	public List<JobBean> dGetDefJobUdtLk(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.defJobUdtLk",map);
	    return beanList;
	}
	
	public List<JobBean> dGetDefDocJobUdtLk(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.defDocJobUdtLk",map);
	    return beanList;
	}
	
	public List<JobBean> dGetDefJobDocLkUdt(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.defJobDocLkUdt",map);
	    return beanList;
	}
	
	public List<JobBean> dGetDefJobList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.defJobList",map);
	    return beanList;
	}
	
	public List<JobBean> dGetDefJobLkList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.defJobLkList",map);
	    return beanList;
	}
	
	public List<JobBean> dGetActJobList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.actJobList",map);
	    return beanList;
	}
	
	public List<JobBean> dGetActJobLkList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.actJobLkList",map);
	    return beanList;
	}
	
	public List<JobBean> dGetActJobLogAllList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.actJobLogAllList",map);
	    return beanList;
	}public List<JobBean> dGetActJobLogList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.actJobLogList",map);
	    return beanList;
	}
	
	public List<JobBean> dGetActJobHisList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.actJobHisList",map);
	    return beanList;
	}

	public List<JobBean> dGetActJobAlarmList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.actJobAlarmList",map);
	    return beanList;
	}

	public List<JobBean> dGetDefSvrGrpCntList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.defSvrGrpCntList",map);
	    return beanList;
	}
	public List<JobBean> dGetActSvrGrpCntList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.actSvrGrpCntList",map);
	    return beanList;
	}

	public List<JobBean> dGetDefJobNodeCntList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.defJobNodeCntList",map);
	    return beanList;
	}
	public List<JobBean> dGetActJobNodeCntList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.actJobNodeCntList",map);
	    return beanList;
	}
	
	public List<JobBean> dGetDefJobNodeGrpCntList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.defJobNodeGrpCntList",map);
	    return beanList;
	}
	public List<JobBean> dGetActJobNodeGrpCntList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.actJobNodeGrpCntList",map);
	    return beanList;
	}
	
	public List<JobBean> dGetDefSvrGrpNodeCntList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.defSvrGrpNodeCntList",map);
	    return beanList;
	}
	public List<JobBean> dGetActSvrGrpNodeCntList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.actSvrGrpNodeCntList",map);
	    return beanList;
	}
	
	public List<JobBean> dGetDefSvrGrpNodeLkList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.defSvrGrpNodeLkList",map);
	    return beanList;
	}
	public List<JobBean> dGetActSvrGrpNodeLkList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.actSvrGrpNodeLkList",map);
	    return beanList;
	}
	
	public List<JobBean> dGetActSvrGrpNodeGrpCntList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.actSvrGrpNodeGrpCntList",map);
	    return beanList;
	}
	
	
	public List<JobBean> dGetChkNodeItemList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.chkNodeItemList",map);
	    return beanList;
	}

	public List<JobBean> dGetChkSysNodeItemList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.chkSysNodeItemList",map);
	    return beanList;
	}
	
	public List<JobBean> dGetChkSysNodeItemReportList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.chkSysNodeItemReportList",map);
	    return beanList;
	}
	public List<JobBean> dGetPlanDefLkList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.planDefLkList",map);
	    return beanList;
	}
	public List<JobBean> dGetPlanActLkList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.planActLkList",map);
	    return beanList;
	}
	public List<JobBean> dGetPlanActJobChkList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.planActJobChkList",map);
	    return beanList;
	}
	public List<JobBean> dGetPlanActList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.planActList",map);
	    return beanList;
	}
	
	public List<KMBean> dGetKMList(Map map) {
		List<KMBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.kmList",map);
	    return beanList;
	}
	public List<KMBean> dGetKMBvList(Map map) {
		List<KMBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.kmBvList",map);
	    return beanList;
	}
	
	public List<DrFlowBean> dGetDrFlowDefList(Map map) {
		List<DrFlowBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.drFlowDefList",map);
	    return beanList;
	}
	public List<DrFlowBean> dGetDrFlowDefUserList(Map map) {
		List<DrFlowBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.drFlowDefUserList",map);
	    return beanList;
	}
	public List<DrFlowBean> dGetDrFlowActList(Map map) {
		List<DrFlowBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.drFlowActList",map);
	    return beanList;
	}
	public List<DrFlowBean> dGetDrFlowActUserList(Map map) {
		List<DrFlowBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.drFlowActUserList",map);
	    return beanList;
	}
	
	public List<JobBean> dGetJobApprovalShChkList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.jobApprovalShChkList",map);
	    return beanList;
	}
	
	public List<JobBean> dGetCmdOwnerList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.cmdOwnerList",map);
	    return beanList;
	}
	
	public List<JobBean> dGetDeptUserList02(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.deptUserlist02",map);
	    return beanList;
	}
	
	public List<JobBean> dGetDeptUserList03(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.deptUserlist03",map);
	    return beanList;
	}
	
	public List<JobBean> dGetGroupUserList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.groupUserlist",map);
	    return beanList;
	}
	
	public List<JobBean> dGetErrorSmsGroupUserList(Map map) {
		List<JobBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.errorSmsGroupUserList",map);
	    return beanList;
	}
	
	public List<UserBean> dGetUserListTotal(Map map){
    	List<UserBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.userListTotal",map);
	    return beanList;
	}
	
    public List<CommonBean> dGetAgentList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.agentList",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetUserGroupAgentList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.userGroupAgentList",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetAgentCntList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.agentCntList",map);
    	return beanList;
    }
    public List<CommonBean> dGetActJobCntList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.actJobCntList",map);
    	return beanList;
    }
    public List<CommonBean> dGetFileTransCntList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.fileTransCntList",map);
    	return beanList;
    }
    public List<CommonBean> dGetAgentPreviewList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.agentPreviewList",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetServerInfoList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.serverInfoList",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetServerInfoList_user(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.serverInfoList_user",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetGroupServerList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.groupServerList",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetGroupServerList_na(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.groupServerList_na",map);
    	return beanList;
    }
    
    //21.07.05 관리자-작업설정관리-계정관리 페이지 추가
    public List<CommonBean> dGetOwnerList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.ownerList",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetAccountList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.accountList",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetServer_accountList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.server_accountList",map);
    	return beanList;
    }
    
  //21.07.09 관리자-Agent관리- 일괄 변경 추가
    public List<CommonBean> dGetAgentPreviewList2(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.agentPreviewList2",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetAgentPreviewHostList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.agentPreviewHostList",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetAgentOwnerList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.agentOwnerList",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetAgentUserOwnerList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.agentUserOwnerList",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetJobOwners(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.JobOwners",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetCompareServer(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.CompareServer",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetCompareServerList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.compareServerList",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetUserServerList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.userServerList",map);
    	return beanList;
    }
    public List<CommonBean> dGetUserMapServerList(Map map){
    	String itemGb = CommonUtil.isNull(map.get("itemGb"));
    	List<CommonBean> beanList = null;
    	//파일전송 -> 전송요청 시 userMapServerList2 쿼리를 탐 같은 쿼리를 타는데서 필요한 값이 달라서 분기함
    	if("userMapServerList2".equals(itemGb)) {
    		beanList = getSqlMapClientTemplate().queryForList("COMMON.userMapServerList2",map);
    	} else {
    		beanList = getSqlMapClientTemplate().queryForList("COMMON.userMapServerList",map);
    	}
    	return beanList;
    }
    public List<CommonBean> dGetAdminMapServerList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.adminMapServerList",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetIsBizDay(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.isBizDay",map);
    	return beanList;
    }
    
    public List<DocBean> dGetAttachApprovalList(Map map){
    	List<DocBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.attachApprovalList",map);
	    return beanList;
	}
    
    public List<DocBean> dGetAttachTransferList(Map map){
    	List<DocBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.attachTransferList",map);
	    return beanList;
	}
    
    public List<DocBean> getDownFileList(Map map){
    	List<DocBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.downFileList",map);
	    return beanList;
	}
    
    public List<DocBean> getFileDetectList(Map map){
    	List<DocBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.fileDetectList",map);
	    return beanList;
	}
    
    public DocBean dGetDownloadFileName(Map map){
    	DocBean bean = (DocBean)getSqlMapClientTemplate().queryForObject("WORKS.downloadFileName",map);
	    return bean;
	}
    
    public List<CommonBean> dGetDirList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.dirList",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetServer_dirList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.server_dirList",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetGroup_dirList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.group_dirList",map);
    	return beanList;
    }
    public List<CommonBean> dGetUser_group_dirList(Map map){
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.user_group_dirList",map);
    	return beanList;
    }
    
    public List<DocBean> dGetAllApprovalDocList(Map map){
    	List<DocBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.allApprovalDocList",map);
	    return beanList;
	}
    
    public List<DocBean> dGetJobStatList(Map map){
    	List<DocBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.jobStatList",map);
    	return beanList;
    }
    
    public List<UserBean> dGetNewDayYnList(Map map){
		 List<UserBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.newDayYnList",map);
		 return beanList;
	 }
    
    public List<CommonBean> dGetUserMappingServerList(Map map) {
    	
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.userMappingServerList",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetUserMappingServerList2(Map map) {
    	
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.userMappingServerList",map);
    	return beanList;
    }
    
    public List<CommonBean> dGetUserMappingServerList3(Map map) {
    	
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.userMappingServerList3",map);
    	return beanList;
    }
    
    public List<UserBean> dGetUserDetailList(Map map) {
    	
    	List<UserBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.userDetail",map);
    	return beanList;
    }
   
    public List<UserBean> dGetUserGroupDetailList(Map map) {
   	
    	List<UserBean> beanList = getSqlMapClientTemplate().queryForList("WORKS.userGroupDetail",map);
    	return beanList;
   }

	@Override
	public List<String> dGetDefJobIdChk(Map map) {
		List<String> list = getSqlMapClientTemplate().queryForList("COMMON.defJobIdChk",map);
    	return list;
	}
	
	public List<CommonBean> dGetCrontab_info(Map map) {
    	
    	List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.crontab_info",map);
    	return beanList;
    }
	
	public CommonBean dGetJobCntInJobWork(Map map){
		CommonBean bean = (CommonBean)getSqlMapClientTemplate().queryForObject("WORKS.jobCntInJobWork",map);
	    return bean;
	}
   
	public List<JobBean> dGetDiffOrderYmdList(Map map){
		List<JobBean> bean = getSqlMapClientTemplate().queryForList("WORKS.diffOrderYmdList",map);
	    return bean;
	}
	
	public List<JobBean> dGetDiffRunCount(Map map){
		List<JobBean> bean = getSqlMapClientTemplate().queryForList("WORKS.diffRunCnt",map);
	    return bean;
	}
	
	public List<CommonBean> dGetAginfoPreviewCnt(Map map) {
		List<CommonBean> beanList = getSqlMapClientTemplate().queryForList("COMMON.aginfoPreviewCnt", map);
		return beanList;
	}
	
	public CommonBean dGetCheckHeadApprovalCnt(Map map){
    	CommonBean bean = (CommonBean)getSqlMapClientTemplate().queryForObject("WORKS.checkHeadApprovalCnt",map);
	    return bean;
	}
	
	public String dGetGroupNm(Map map){
    	String group_nm = (String)getSqlMapClientTemplate().queryForObject("COMMON.getGroupNm",map);
	    return group_nm;
	}
}


