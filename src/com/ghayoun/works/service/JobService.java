package com.ghayoun.works.service;

import java.io.*;
import java.util.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import com.ghayoun.common.util.CommonUtil;
import com.ghayoun.common.util.DefaultServiceException;
import com.ghayoun.works.domain.*;

public interface JobService extends Serializable{
	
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
	public List<JobBean> dGetDefDocJobUdtLk(Map map);
	public List<JobBean> dGetDefJobUdtLk(Map map);
	public List<JobBean> dGetDefJobDocLkUdt(Map map);
	public List<JobBean> dGetDefDocJobUdt(Map map);
	
	public List<JobBean> dGetDefJobList(Map map);
	
	public List<JobBean> dGetDefJobLkList(Map map);
	

	public List<JobBean> dGetActJobList(Map map);
	
	public List<JobBean> dGetActJobLkList(Map map);
	
	public List<JobBean> dGetActJobLogAllList(Map map);
	public List<JobBean> dGetActJobLogList(Map map);
	
	public List<JobBean> dGetActJobHisList(Map map);
	public List<JobBean> dGetActJobAlarmList(Map map);
	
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
	
	public List<JobBean> dGetPlanActList(Map map);
	
	public List<KMBean> dGetKMList(Map map);
	
	public List<KMBean> dGetKMBvList(Map map);
	
	public List<DrFlowBean> dGetDrFlowDefList(Map map);
	public List<DrFlowBean> dGetDrFlowDefUserList(Map map);
	public List<DrFlowBean> dGetDrFlowActList(Map map);
	public List<DrFlowBean> dGetDrFlowActUserList(Map map);
	
	public List<JobBean> dGetJobApprovalShChkList(Map map);
	public List<JobBean> dGetCmdOwnerList(Map map);
	
	public List<JobBean> dGetDeptUserlist02(Map map);
	public List<JobBean> dGetDeptUserlist03(Map map);
	public List<JobBean> dGetGroupUserList(Map map);
	public List<JobBean> dGetErrorSmsGroupUserList(Map map);
	
	//procedure
	public Map dPrcDefJob(Map map) throws Exception;
	
	public Map dPrcActJob(Map map) throws Exception;
	
	public Map dPrcNewDay(Map map) throws Exception;
	
	public Map dPrcDefJobGrpOrder(Map map) throws Exception;
	public Map dPrcDefJobGrpOrders(Map map) throws Exception;
	
	public Map dPrcDefJobOrder(Map map) throws Exception;
	public Map dPrcExDefJobOrder(Map map) throws Exception;
	public Map dPrcExDefJobOrderResult(Map map) throws Exception;
	
	public Map dPrcDefJobPlanOrder(Map map) throws Exception;
	public Map dPrcDefJobPlanOrders(Map map) throws Exception;
	
	public Map dPrcDefJobUdtUser(Map map) throws Exception;
	public Map dPrcDefJobUdtUserCtm(Map map) throws Exception;
	
	public Map dPrcActJobGrpAct(Map map) throws Exception;
	public Map dPrcCtmActJobAct(Map map) throws Exception;
	public Map dPrcActJobAct(Map map) throws Exception;
	
	public Map dPrcActJobActNoSync(Map map) throws Exception;
	
	public Map dPrcActJobAlarm(Map map) throws Exception;
	public Map dPrcActJobAlarmCtm(Map map) throws Exception;
	
	public Map dPrcChkNodeItem(Map map) throws Exception;
	
	public Map getExcelDefJobList(Map map) throws Exception;
	public Map getCronDefJobList(Map map) throws Exception;
	
	public Map dPrcPlanDefLk(Map map) throws Exception;
	
	public Map dPrcPlanAct(Map map) throws Exception;
	
	public Map dPrcActJobPlanAct(Map map) throws Exception;
	
	public Map prcChkCompareOrder(Map map) throws Exception;
	
	public Map dPrcKMScript(Map map) throws Exception;
	public Map getExcelKMList(Map map) throws Exception;
	
	public Map dPrcKMScriptBv(Map map) throws Exception;
	
	public Map dPrcDrFlow(Map map) throws Exception;
	
	public Map dPrcJobMemo(Map map) throws Exception;
	public Map dPrcJobMemoCtm(Map map) throws Exception;
	
	public Map dPrcAgInfoPreview(Map map) throws Exception;

	public List<JobBean> dGetCheckShellContentsList(Map map);
	public List<JobBean> dGetCheckShellContentsList_bnk(Map map);
	
	public CommonBean dGetJobCntInJobWork(Map map);
	
	public List<JobBean> dGetDiffOrderYmdList(Map map);
	public List<JobBean> dGetDiffRunCount(Map map);
}
	
	
