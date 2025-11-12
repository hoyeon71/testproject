﻿﻿<%@page import="com.ghayoun.ctm.bean.CtmInfoBean"%>
<%@page import="com.ghayoun.ctm.bean.CtmJobBean"%>
<%@ page language="java" contentType="application/xml; charset=UTF-8" pageEncoding="UTF-8" trimDirectiveWhitespaces="true" %>
<%@ page import="java.sql.*,java.util.*,java.io.*,java.text.*,java.net.*" %>
<%@ page import="javax.servlet.http.HttpServletRequest" %>
<%@ page import="javax.servlet.http.HttpServletResponse" %>
<%@ page import="javax.servlet.jsp.*" %>
<%@ page import="com.google.gson.*" %>
<%@ page import="com.ghayoun.common.util.*" %>
<%@ page import="com.ghayoun.works.domain.*" %>
<%@ page import="com.ghayoun.works.service.*" %>
<%@ page import="com.ghayoun.mina.*" %>
<%@ page import="com.ghayoun.ctm.*" %>
<%@ page import="com.ghayoun.my.*" %>
<%@ page import="com.ghayoun.works.component.FileTransComp" %>

<%
	response.setHeader("Cache-Control","no-store"); //HTTP 1.1
	response.setHeader("Pragma","no-cache"); //HTTP 1.0
	response.setDateHeader ("Expires", 0);
%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String itemGb = CommonUtil.isNull(paramMap.get("itemGb"));
	
	String itemType = CommonUtil.isNull(paramMap.get("itemType"));
	String itemId = CommonUtil.isNull(paramMap.get("itemId"));
	
	String itemEtc = CommonUtil.isNull(paramMap.get("itemEtc"));
	
	String aGb[] = null;

if(!"json".equals(itemType)) out.println("<doc>");
else out.print("[");

try{
	if("select".equals(itemType)){
		out.println("<select id='"+itemId+"' name='"+itemId+"' >");
		
		String f_opt = CommonUtil.isNull(paramMap.get("f_opt"));
		if("customCodeList".equals(itemGb)){
			String s_c_gb = CommonUtil.isNull(paramMap.get("s_c_gb"));
			
			List<CommonBean> itemList		= (List)request.getAttribute("itemList");
			if(!"".equals(f_opt)) out.println("<option value=''>"+f_opt+"</option>");
			else if(itemList.size()<1) out.println("<option value=''>:: 전체 ::</option>");
			for( int i=0; itemList!=null&&i<itemList.size(); i++ ){
				CommonBean bean = itemList.get(i);
				String v = CommonUtil.isNull(bean.getC_cd());
				String n = CommonUtil.isNull(bean.getC_nm());
				
				if("JOB_WORK".equals(s_c_gb)) n = "["+v+"] "+n;
				out.println("<option value='"+v+"'>"+n+"</option>");
			}
		}else if("customCodeDetail".equals(itemGb)){
			String col_gb = CommonUtil.isNull(paramMap.get("col_gb"));
			
			List<CommonBean> itemList		= (List)request.getAttribute("itemList");
			if(!"".equals(f_opt)) out.println("<option value=''>"+f_opt+"</option>");
			else if(itemList.size()<1) out.println("<option value=''>:: -- ::</option>");
			if(itemList.size()>0){
				CommonBean bean = itemList.get(0);
				
				if("c_etc_91".equals(col_gb)){
					aGb = CommonUtil.isNull(bean.getC_etc_91()).split("\n");
					for(int i=0;i<aGb.length;i++){
						String sTmp = CommonUtil.isNull(aGb[i]);
						if(!"".equals(sTmp)) out.println("<option value='"+sTmp+"'>"+sTmp+"</option>");
					}
					
				}
			}
			
		}else if("approvalLineConfList".equals(itemGb)){
			
			List<ApprovalLineBean> itemList		= (List)request.getAttribute("itemList");
			out.println("<option value=''>::: 결재선선택 :::</option>");
			for( int i=0; itemList!=null&&i<itemList.size(); i++ ){
				ApprovalLineBean bean = itemList.get(i);
				
				out.println("<option value='"+CommonUtil.isNull(bean.getApproval_line_cd())+"'>"+CommonUtil.isNull(bean.getApproval_line_nm())+"</option>");
			}
			
		}else if("jobGrpList".equals(itemGb)){
			List<String> itemList		= MyInfo.getInstance().getJobGrpList(
																	CommonUtil.isNull(paramMap.get("s_gb"))
																	,CommonUtil.isNull(paramMap.get("s_job_kind"))
																	,CommonUtil.isNull(paramMap.get("s_svr_grp"))
																	,CommonUtil.isNull(paramMap.get("s_job_work"))
																	,CommonUtil.isNull(paramMap.get("s_order_ymd"))
																	,CommonUtil.isNull(paramMap.get("s_order_ymd_s"))
																	,CommonUtil.isNull(paramMap.get("s_order_ymd_e"))
																			);
			out.println("<option value=''>:: 작업그룹 ::</option>");
			for( int i=0; itemList!=null&&i<itemList.size(); i++ ){
				out.println("<option value='"+itemList.get(i)+"'>"+itemList.get(i)+"</option>");
			}
		} else if("checkShellContents".equals(itemGb)){

			List itemList = (List)request.getAttribute("itemList");
			
			if( !(null!=itemList && 0<itemList.size()) ){
				out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
			}else{				
				out.println("<items cnt='"+itemList.size()+"' >");				
				for( int i=0; i<itemList.size(); i++ ){
					String r_msg = CommonUtil.isNull(itemList.get(i)); 
					
					out.println("<item>");
					
					out.println("<r_msg><![CDATA["+r_msg+"]]></r_msg>");
															
					out.println("</item>");
				}
				
				out.println("</items>");
			}
		}
		
		out.println("</select>");
	}else{
		if("curDateTime".equals(itemGb)){
			curDateTime(out,request,paramMap,itemType,itemEtc);
		}else if("dynSqlRun".equals(itemGb)){
			dynSqlRun(out,request,paramMap,itemType,itemEtc);
		}else if("agentConnTest".equals(itemGb)){
			agentConnTest(out,request,paramMap,itemType,itemEtc);
		}else if("agentMsg".equals(itemGb)){
			agentMsg(out,request,paramMap,itemType,itemEtc);
		}else if("nodeFileout".equals(itemGb)){
			nodeFileout(out,request,paramMap,itemType,itemEtc);
		}else if("actJobSysout".equals(itemGb)){
			actJobSysout(out,request,paramMap,itemType,itemEtc);
		}else if("actJobWorkout".equals(itemGb)){
			actJobWorkout(out,request,paramMap,itemType,itemEtc);
		}else if("propConfDetail".equals(itemGb)){
			propConfDetail(out,request,paramMap,itemType,itemEtc);
		}else if("userFileList".equals(itemGb)){
			userFileList(out,request,paramMap,itemType,itemEtc);
		}else if("deptList".equals(itemGb)){
			deptList(out,request,paramMap,itemType,itemEtc);
		}else if("deptListTotal".equals(itemGb)){
			deptListTotal(out,request,paramMap,itemType,itemEtc);
		}else if("groupList".equals(itemGb)){
			groupList(out,request,paramMap,itemType,itemEtc);
		}else if("dutyList".equals(itemGb)){
			dutyList(out,request,paramMap,itemType,itemEtc);
		}else if("userList".equals(itemGb)){
			userList(out,request,paramMap,itemType,itemEtc);
		}else if("approvalUserList".equals(itemGb)){
			approvalUserList(out,request,paramMap,itemType,itemEtc);
		}else if("deptUserList".equals(itemGb)){
			deptUserList(out,request,paramMap,itemType,itemEtc);
		}else if("noAuth".equals(itemGb)){
			noAuth(out,request,paramMap,itemType,itemEtc);
		}else if("userLoginList".equals(itemGb)){
			userLoginList(out,request,paramMap,itemType,itemEtc);
		}else if("userLoginYmdList".equals(itemGb)){
			userLoginYmdList(out,request,paramMap,itemType,itemEtc);
		}else if("userMsgChkCnt".equals(itemGb)){
			userMsgChkCnt(out,request,paramMap,itemType,itemEtc);
		}else if("userMsgList".equals(itemGb)){
			userMsgList(out,request,paramMap,itemType,itemEtc);
		}else if("userMsgYmdList".equals(itemGb)){
			userMsgYmdList(out,request,paramMap,itemType,itemEtc);
		}else if("customCodeList".equals(itemGb)||"customCodeDetail".equals(itemGb)){
			customCodeList(out,request,paramMap,itemType,itemEtc);
		}else if("mBoardCodeList".equals(itemGb)){
			mBoardCodeList(out,request,paramMap,itemType,itemEtc);
		}else if("mBoardCodeMList".equals(itemGb)){
			mBoardCodeMList(out,request,paramMap,itemType,itemEtc);
		}else if("mBoardCodeBList".equals(itemGb)){
			mBoardCodeBList(out,request,paramMap,itemType,itemEtc);
		}else if("mBoardList".equals(itemGb)){
			mBoardList(out,request,paramMap,itemType,itemEtc);
		}else if("mBoardFileList".equals(itemGb)){
			mBoardFileList(out,request,paramMap,itemType,itemEtc);
		}else if("approvalLineConfList".equals(itemGb)){
			approvalLineConfList(out,request,paramMap,itemType,itemEtc);
		}else if("approvalLineConfUserList".equals(itemGb)){
			approvalLineConfUserList(out,request,paramMap,itemType,itemEtc);
		}else if("approvalLineUserList".equals(itemGb)){
			approvalLineUserList(out,request,paramMap,itemType,itemEtc);
		}else if("myDocList".equals(itemGb)){
			myDocList(out,request,paramMap,itemType,itemEtc);
		}else if("approvalDocList".equals(itemGb)){
			approvalDocList(out,request,paramMap,itemType,itemEtc);
		}else if("docDetail".equals(itemGb)){
			docDetail(out,request,paramMap,itemType,itemEtc);
		}else if("myDocCntList".equals(itemGb)){
			myDocCntList(out,request,paramMap,itemType,itemEtc);
		}else if("approvalDocCntList".equals(itemGb)){
			approvalDocCntList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobCntList".equals(itemGb)){
			actJobCntList(out,request,paramMap,itemType,itemEtc);
		}else if("fileTransCntList".equals(itemGb)){
			fileTransCntList(out,request,paramMap,itemType,itemEtc);
		}else if("defJobDocCntList".equals(itemGb)){
			defJobDocCntList(out,request,paramMap,itemType,itemEtc);
		}else if("jobMemo".equals(itemGb)){
			jobMemo(out,request,paramMap,itemType,itemEtc);
		}else if("jobMemoCtm".equals(itemGb)){
			jobMemoCtm(out,request,paramMap,itemType,itemEtc);
		}else if("docWorkList".equals(itemGb)){
			docWorkList(out,request,paramMap,itemType,itemEtc);
		}else if("docJobList".equals(itemGb)){
			docJobList(out,request,paramMap,itemType,itemEtc);
		}else if("docFileList".equals(itemGb)){
			docFileList(out,request,paramMap,itemType,itemEtc);
		}else if("docJobErrList".equals(itemGb)){
			docJobErrList(out,request,paramMap,itemType,itemEtc);
		}else if("jobVerHisList".equals(itemGb)){
			jobVerHisList(out,request,paramMap,itemType,itemEtc);
		}else if("jobLkVerHisList".equals(itemGb)){
			jobLkVerHisList(out,request,paramMap,itemType,itemEtc);
		}else if("defJobWorkCntList".equals(itemGb)){
			defJobWorkCntList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobWorkCntList".equals(itemGb)){
			actJobWorkCntList(out,request,paramMap,itemType,itemEtc);
		}else if("defJobDocUdt".equals(itemGb)){
			defJobDocUdt(out,request,paramMap,itemType,itemEtc);
		}else if("defJobUdt".equals(itemGb)){
			defJobUdt(out,request,paramMap,itemType,itemEtc);
		}else if("defDocJobUdt".equals(itemGb)){
			defDocJobUdt(out,request,paramMap,itemType,itemEtc);
		}else if("defJobDocLkUdt".equals(itemGb)){
			defJobDocLkUdt(out,request,paramMap,itemType,itemEtc);
		}else if("defJobUdtLk".equals(itemGb)){
			defJobUdtLk(out,request,paramMap,itemType,itemEtc);
		}else if("defJobList".equals(itemGb)){
			defJobList(out,request,paramMap,itemType,itemEtc);
		}else if("defJobLkList".equals(itemGb)){
			defJobLkList(out,request,paramMap,itemType,itemEtc);
		}else if("defJobLkCtmList".equals(itemGb)){
			defJobLkCtmList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobList".equals(itemGb)){
			actJobList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobLkList".equals(itemGb)){
			actJobLkList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobLkCtmList".equals(itemGb)){
			actJobLkCtmList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobLogAllList".equals(itemGb)){
			actJobLogAllList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobLogList".equals(itemGb)){
			actJobLogList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobHisList".equals(itemGb)){
			actJobHisList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobAlarmList".equals(itemGb)){
			actJobAlarmList(out,request,paramMap,itemType,itemEtc);
		}else if("defSvrGrpCntList".equals(itemGb)){
			defSvrGrpCntList(out,request,paramMap,itemType,itemEtc);
		}else if("actSvrGrpCntList".equals(itemGb)){
			actSvrGrpCntList(out,request,paramMap,itemType,itemEtc);
		}else if("defJobNodeCntList".equals(itemGb)){
			defJobNodeCntList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobNodeCntList".equals(itemGb)){
			actJobNodeCntList(out,request,paramMap,itemType,itemEtc);
		}else if("defJobNodeGrpCntList".equals(itemGb)){
			defJobNodeGrpCntList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobNodeGrpCntList".equals(itemGb)){
			actJobNodeGrpCntList(out,request,paramMap,itemType,itemEtc);
		}else if("defSvrGrpNodeCntList".equals(itemGb)){
			defSvrGrpNodeCntList(out,request,paramMap,itemType,itemEtc);
		}else if("actSvrGrpNodeCntList".equals(itemGb)){
			actSvrGrpNodeCntList(out,request,paramMap,itemType,itemEtc);
		}else if("defSvrGrpNodeLkList".equals(itemGb)){
			defSvrGrpNodeLkList(out,request,paramMap,itemType,itemEtc);
		}else if("actSvrGrpNodeLkList".equals(itemGb)){
			actSvrGrpNodeLkList(out,request,paramMap,itemType,itemEtc);
		}else if("actSvrGrpNodeGrpCntList".equals(itemGb)){
			actSvrGrpNodeGrpCntList(out,request,paramMap,itemType,itemEtc);
		}else if("chkNodeItemList".equals(itemGb)){
			chkNodeItemList(out,request,paramMap,itemType,itemEtc);
		}else if("chkSysNodeItemList".equals(itemGb)){
			chkSysNodeItemList(out,request,paramMap,itemType,itemEtc);
		}else if("chkSysNodeItemReportList".equals(itemGb)){
			chkSysNodeItemReportList(out,request,paramMap,itemType,itemEtc);
		}else if("planDefLkList".equals(itemGb)){
			planDefLkList(out,request,paramMap,itemType,itemEtc);
		}else if("planActLkList".equals(itemGb)){
			planActLkList(out,request,paramMap,itemType,itemEtc);
		}else if("planActList".equals(itemGb)){
			planActList(out,request,paramMap,itemType,itemEtc);
		}else if("kmList".equals(itemGb)){
			kmList(out,request,paramMap,itemType,itemEtc);
		}else if("kmBvList".equals(itemGb)){
			kmBvList(out,request,paramMap,itemType,itemEtc);
		}else if("drFlowDefList".equals(itemGb)){
			drFlowDefList(out,request,paramMap,itemType,itemEtc);
		}else if("drFlowDefUserList".equals(itemGb)){
			drFlowDefUserList(out,request,paramMap,itemType,itemEtc);
		}else if("drFlowActList".equals(itemGb)){
			drFlowActList(out,request,paramMap,itemType,itemEtc);
		}else if("drFlowActUserList".equals(itemGb)){
			drFlowActUserList(out,request,paramMap,itemType,itemEtc);
		}else if("jobApprovalShChkList".equals(itemGb)){
			jobApprovalShChkList(out,request,paramMap,itemType,itemEtc);
		}else if("orderYmdList".equals(itemGb)){
			orderYmdList(out,request,paramMap,itemType,itemEtc);
		}else if("orderYmdList2".equals(itemGb)){
			orderYmdList2(out,request,paramMap,itemType,itemEtc);
		}else if("cronList".equals(itemGb)){
			cronList(out,request,paramMap,itemType,itemEtc);
		}else if("cronUpdate".equals(itemGb)){
			cronUpdate(out,request,paramMap,itemType,itemEtc);
		}else if("userListTotal".equals(itemGb)){
			userListTotal(out,request,paramMap,itemType,itemEtc);
		}else if("agentList".equals(itemGb)){
			agentList(out,request,paramMap,itemType,itemEtc);
		}else if("agentCntList".equals(itemGb)){
			agentCntList(out,request,paramMap,itemType,itemEtc);
		}else if("agentPreviewList".equals(itemGb)){
			agentPreviewList(out,request,paramMap,itemType,itemEtc);
		}else if("agentPreviewCnt".equals(itemGb)){
			agentPreviewCnt(out,request,paramMap,itemType,itemEtc);
		}else if("agentPreviewMsg".equals(itemGb)){
			agentPreviewMsg(out,request,paramMap,itemType,itemEtc);
		}else if("ServerInfoList".equals(itemGb)){
			ServerInfoList(out,request,paramMap,itemType,itemEtc);
		}else if("ServerInfoList_user".equals(itemGb)){
			ServerInfoList_user(out,request,paramMap,itemType,itemEtc);
		}else if("GroupServerList".equals(itemGb)){
			GroupServerList(out,request,paramMap,itemType,itemEtc);
		}else if("GroupServerList_na".equals(itemGb)){
			GroupServerList_na(out,request,paramMap,itemType,itemEtc);
		}else if("UserServerList".equals(itemGb)){
			UserServerList(out,request,paramMap,itemType,itemEtc);
		}else if("userMapServerList".equals(itemGb) || "userMapServerList2".equals(itemGb)){
			userMapServerList(out,request,paramMap,itemType,itemEtc);
		}else if("remoteFileList".equals(itemGb)){
			remoteFileList(out,request,paramMap,itemType,itemEtc);
		}else if("ownerList".equals(itemGb)){							//21.07.05 관리자-작업설정관리-계정관리 페이지 추가
			ownerList(out,request,paramMap,itemType,itemEtc);
		}else if("accountList".equals(itemGb)){
			accountList(out,request,paramMap,itemType,itemEtc);
		}else if("server_accountList".equals(itemGb)){
			server_accountList(out,request,paramMap,itemType,itemEtc);
		}else if("agentOwnerList".equals(itemGb)){
			agentOwnerList(out,request,paramMap,itemType,itemEtc);
		}else if("jobOwners".equals(itemGb)){ 
			JobOwners(out,request,paramMap,itemType,itemEtc);
		}else if("agentPreviewList2".equals(itemGb)){					//21.07.09 관리자-Agent관리- 일괄 변경 추가
			agentPreviewList2(out,request,paramMap,itemType,itemEtc);
		}else if("agentUserOwnerList".equals(itemGb)){					//21.07.09 관리자-Agent관리- 일괄 변경 추가
			agentUserOwnerList(out,request,paramMap,itemType,itemEtc);
		}else if("cronTabList".equals(itemGb)){
			cronTabList(out,request,paramMap,itemType,itemEtc); 
		}else if("topMenuList".equals(itemGb)){
			topMenuList(out,request,paramMap,itemType,itemEtc);
		}else if("subMenuList".equals(itemGb)){
			subMenuList(out,request,paramMap,itemType,itemEtc);
		}else if("systemMenuList".equals(itemGb)){
			systemMenuList(out,request,paramMap,itemType,itemEtc);
		}else if("attachFileList".equals(itemGb)){
			attachFileList(out,request,paramMap,itemType,itemEtc);
		}else if("cmdOwnerList".equals(itemGb)){
			cmdOwnerList(out,request,paramMap,itemType,itemEtc); 
		}else if("attachApprovalList".equals(itemGb)){
			attachApprovalList(out,request,paramMap,itemType,itemEtc);
		}else if("userDownList".equals(itemGb)){
			userDownList(out,request,paramMap,itemType,itemEtc);
		}else if("downFileList".equals(itemGb)){
			downFileList(out,request,paramMap,itemType,itemEtc);
		}else if("fileDetectList".equals(itemGb)){
			fileDetectList(out,request,paramMap,itemType,itemEtc);
		}else if("fileView".equals(itemGb)){
			fileView(out,request,paramMap,itemType,itemEtc);
		}else if("fileView_svr".equals(itemGb)){
			fileView_svr(out,request,paramMap,itemType,itemEtc);
		}else if("checkShellContents_bnk".equals(itemGb)){
			checkShellContents_bnk(out,request,paramMap,itemType,itemEtc);
		}else if("attachTransferList".equals(itemGb)){
			attachTransferList(out,request,paramMap,itemType,itemEtc);
		}else if("getReportJob".equals(itemGb)){
			getReportJob(out,request,paramMap,itemType,itemEtc);
		}else if("dirList".equals(itemGb)){							
			dirList(out,request,paramMap,itemType,itemEtc);
		}else if("server_dirList".equals(itemGb)){							
			server_dirList(out,request,paramMap,itemType,itemEtc);
		}else if("group_dirList".equals(itemGb)){							
			group_dirList(out,request,paramMap,itemType,itemEtc);
		}else if("user_group_dirList".equals(itemGb)){							
			user_group_dirList(out,request,paramMap,itemType,itemEtc);
		}else if("allApprovalDocList".equals(itemGb)){
			allApprovalDocList(out,request,paramMap,itemType,itemEtc);
		}else if("jobStatList".equals(itemGb)){
			jobStatList(out,request,paramMap,itemType,itemEtc);
		}else if("newDayYnList".equals(itemGb)){
			newDayYnList(out,request,paramMap,itemType,itemEtc);
		}else if("logFileView".equals(itemGb)){
			logFileView(out,request,paramMap,itemType,itemEtc);
		}else if("compareServerList".equals(itemGb)){ 
			compareServerList(out,request,paramMap,itemType,itemEtc);
		}else if("compareServer".equals(itemGb)){ 
			compareServer(out,request,paramMap,itemType,itemEtc);
		}else if("workMenuList".equals(itemGb)){
			workMenuList(out,request,paramMap,itemType,itemEtc);
		}else if("userDetailList".equals(itemGb)){
			userDetailList(out,request,paramMap,itemType,itemEtc);
		}else if("userGroupDetailList".equals(itemGb)){
			userGroupDetailList(out,request,paramMap,itemType,itemEtc);
		}else if("agentPreviewHostList".equals(itemGb)){
			agentPreviewHostList(out,request,paramMap,itemType,itemEtc);
		}else if("defJobIdChk".equals(itemGb)){
			defJobIdChk(out,request,paramMap,itemType,itemEtc);
		}else if("cronTabList2".equals(itemGb)){
			crontab_info(out,request,paramMap,itemType,itemEtc);
		}else if("cronTabList3".equals(itemGb)){
			crontab_info(out,request,paramMap,itemType,itemEtc);
		}else if("getHisRunCount".equals(itemGb)){
			getHisRunCount(out,request,paramMap,itemType,itemEtc);
		}else if("fileView_log".equals(itemGb)){
			fileView_log(out,request,paramMap,itemType,itemEtc);
		}else if("checkHeadApprovalCnt".equals(itemGb)){
			checkHeadApprovalCnt(out,request,paramMap,itemType,itemEtc);
		}
		
	}	
}catch(Exception e){
	e.printStackTrace();
}

if(!"json".equals(itemType)) out.println("</doc>");
else out.print("]");
%>

<%!private void curDateTime(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	out.println("<items >");
	out.println("<item >");
	
	String curYmd = CommonUtil.getCurDate("YMD");
	String curTime = CommonUtil.getCurTime("HHMMSS");
	String curDateTime = curYmd+curTime;
	
	out.println("<ymdhms><![CDATA["+curDateTime+"]]></ymdhms>");
	out.println("<ymdhms_1><![CDATA["+CommonUtil.getDateFormat(1,curDateTime)+"]]></ymdhms_1>");
					
	out.println("</item>");
	
	out.println("</items>");
	
}
private void dynSqlRun(JspWriter out, HttpServletRequest req
						, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	String db_cd = CommonUtil.isNull(paramMap.get("db_cd"));
	String sql_text = CommonUtil.toHtmlDec(CommonUtil.isNull(paramMap.get("sql_text")));
	String limit_cnt = CommonUtil.isNull(paramMap.get("limit_cnt"),"0");
	
	MetaDbBean metaDbBean = CommonUtil.getMetaDbDetail(db_cd);
	
	Connection conn 		= null;
	
	PreparedStatement ps 	= null;
	ResultSet rs 			= null;
	String sql = "";
	
	out.println("<items >");
	try{
		conn = DbUtil.getConnection(
							metaDbBean.getDb_gb()
							, metaDbBean.getDb_url()
							, Integer.parseInt(metaDbBean.getDb_port())
							, metaDbBean.getDb_inst()
							, metaDbBean.getDb_user_id()
							, metaDbBean.getDb_user_pw()
							, metaDbBean.getDb_charset()
							);
		
		String sqlLimit = "";
		if("OR".equals(metaDbBean.getDb_gb())){
			sqlLimit = " and rownum<="+limit_cnt +" ";
		}else if("MS".equals(metaDbBean.getDb_gb())){
			sqlLimit = " top "+limit_cnt +" ";
		}else{
			sqlLimit = " limit "+limit_cnt +" ";
		}
		
		if("MS".equals(metaDbBean.getDb_gb())){
			sql = 	" select "+sqlLimit+" * from(";
			sql += 	"\n "+sql_text;
			sql += 	"\n )T where 1=1 ";
		}else{
			sql = 	" select * from(";
			sql += 	"\n "+sql_text;
			sql += 	"\n )T where 1=1 "+sqlLimit;
		}
			
		
		
		out.println("<sql ><![CDATA["+sql+"]]></sql>");
		
		//System.out.println(sql);
		ps = conn.prepareStatement(sql);
		rs = ps.executeQuery();	
			
		ResultSetMetaData rsmd = rs.getMetaData();
		int colCnt = rsmd.getColumnCount();
				
		StringBuilder sb = new StringBuilder();
		out.print("<json ><![CDATA[ [");
		long cnt = 0;
		while(rs.next()){
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",cnt);
			jObj.addProperty("row_num",++cnt);
				
			for(int i=1;i<=colCnt;i++){
				if("BLOB".equals(rsmd.getColumnTypeName(i))){
					jObj.addProperty("col"+i,"binary data");
				}else{
					jObj.addProperty("col"+i,CommonUtil.isNull(rs.getString(i)));
				}
			}
				
			if(cnt>1) sb.append(",");
			sb.append(jObj.toString());
			if(cnt>1 && (cnt%1000)==0){
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		out.print("] ]]></json>");
		
		out.println("<cnt ><![CDATA["+CommonUtil.comma(cnt)+"]]></cnt>");
		
		for(int i=1;i<=colCnt;i++){
			out.print("<item><![CDATA[");
			out.print(rsmd.getColumnName(i));
			out.print("]]></item>");
		}
		
	}catch (Exception e) {
		out.print("<error><![CDATA["+e.getMessage()+"]]></error>");
	}finally {
		try {if(rs!=null) rs.close();}catch(Exception e){}
		try {if(ps!=null) ps.close();}catch(Exception e){}
		try {if(conn!=null) conn.close();}catch(Exception e){}
	}
	out.println("</items>");
	
}
private void agentConnTest(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	String c_cd = CommonUtil.isNull(paramMap.get("c_cd"));
	String ps_yn = CommonUtil.isNull(paramMap.get("ps_yn"));
	
	out.println("<items >");
	out.println("<item >");
	
	if(MyInfo.getInstance().isAgLive(c_cd)) out.println("<conn_yn>Y</conn_yn>");	
	else out.println("<conn_yn>N</conn_yn>");	
	
	if("Y".equals(ps_yn)){
		Socket socket = null;
		BufferedReader br = null;
		try {
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",c_cd);
			
			SocketAddress socketAddress = new InetSocketAddress(CommonUtil.isNull(bean.getC_etc_1()), 17083);	
			socket = new Socket();
			socket.connect(socketAddress,3000);
			
			br = new BufferedReader(new InputStreamReader(new DataInputStream(socket.getInputStream())));
			String line = br.readLine();
			
			if( "1".equals(line) ) {
				out.println("<conn_ps_yn>Y</conn_ps_yn>");
			} else {
				out.println("<conn_ps_yn>N</conn_ps_yn>");
			}
				
		} catch (Exception e) {
			out.println("<conn_ps_yn>N</conn_ps_yn>");
		} finally {
			try {if(br!=null) br.close();}catch(Exception e){}
			try {if(socket!=null) socket.close();}catch(Exception e){}
		}
	}
					
	out.println("</item>");
	
	out.println("</items>");
	
}
private void agentMsg(JspWriter out, HttpServletRequest req
						, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	String req_gb = CommonUtil.isNull(paramMap.get("req_gb"));
	String c_cd = CommonUtil.isNull(paramMap.get("c_cd"));
	String ps_yn = CommonUtil.isNull(paramMap.get("ps_yn"));
	
	String output = "";
	
	out.println("<items >");
	out.println("<item >");
	
	output = MyInfo.getInstance().getAgMsg(req_gb,c_cd);
	if(!"".equals(output)) out.println("<conn_yn>Y</conn_yn>");
	else out.println("<conn_yn>N</conn_yn>");
	
	if( "GETCONFS".equals(req_gb) && !"".equals(output) ){
		JsonObject jObj = new JsonParser().parse(output).getAsJsonObject();
		jObj.addProperty("AG_SIZE",new File(CommonUtil.getAgFilePath()+"/"+CommonUtil.getMessage("AG.JAR")).length()+"");
		jObj.addProperty("AG_PL_SIZE",new File(CommonUtil.getAgPluginFilePath()+"/"+CommonUtil.getMessage("AG.PL.JAR")).length()+"");
		
		output = jObj.toString();
	}
	
	out.println("<r_out><![CDATA["+ output +"]]></r_out>");
	
	if("Y".equals(ps_yn)){
		Socket socket = null;
		BufferedReader br = null;
		try {
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",c_cd);
			
			SocketAddress socketAddress = new InetSocketAddress(CommonUtil.isNull(bean.getC_etc_1()), 17083);	
			socket = new Socket();
			socket.connect(socketAddress,3000);
			
			br = new BufferedReader(new InputStreamReader(new DataInputStream(socket.getInputStream())));
			String line = br.readLine();
			
			if( "1".equals(line) ) {
				out.println("<conn_ps_yn>Y</conn_ps_yn>");
			} else {
				out.println("<conn_ps_yn>N</conn_ps_yn>");
			}
				
		} catch (Exception e) {
			out.println("<conn_ps_yn>N</conn_ps_yn>");
		} finally {
			try {if(br!=null) br.close();}catch(Exception e){}
			try {if(socket!=null) socket.close();}catch(Exception e){}
		}
	}
					
	out.println("</item>");
	
	out.println("</items>");
	
}
private void nodeFileout(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	String order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	String job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
	String run_cnt = CommonUtil.isNull(paramMap.get("s_run_cnt"));
	
	out.println("<items >");
	out.println("<item >");
	
	String rOut = MyInfo.getInstance().getWorkout("SH",order_ymd,job_id,run_cnt).get("output");
	
	out.println("<r_out><![CDATA["+ CommonUtil.toHtmlEnc(CommonUtil.toXml10(rOut)) +"]]></r_out>");
	//System.out.println("<r_out><![CDATA["+ rOut +"]]></r_out>");
	out.println("</item>");
	
	out.println("</items>");
	
}
private void actJobSysout(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	String view_gb 		= CommonUtil.isNull(paramMap.get("view_gb"));
	String s_order_ymd 	= CommonUtil.isNull(paramMap.get("s_order_ymd"));
	String s_job_id 	= CommonUtil.isNull(paramMap.get("s_job_id"));
	String s_run_cnt 	= CommonUtil.isNull(paramMap.get("s_run_cnt"),"0");
	String s_job_gb 	= CommonUtil.isNull(paramMap.get("s_job_gb"));
	
	out.println("<items >");
	out.println("<item >");
	
	String rOut = "";
	
	if("0".equals(s_run_cnt)){
		rOut = "Job Is Not Started."; 
		if(s_job_id.equals("")) rOut = ""; 
	}else{   
		
		if(!"DU".equals(s_job_gb)){
			
			rOut = MyInfo.getInstance().getSysout(view_gb,s_job_gb,s_order_ymd,s_job_id,s_run_cnt);
			
			Map<String, String> pMap = new HashMap<String, String>();
			pMap.put("s_order_ymd", s_order_ymd);
			pMap.put("job_id", s_job_id);
			JobBean bean = ((com.ghayoun.works.service.JobService)CommonUtil.getSpringBean("jobService")).dGetActJobList(pMap).get(0);
			out.println("<job_status><![CDATA["+ bean.getJob_status() +"]]></job_status>");
			out.println("<run_cnt><![CDATA["+ bean.getRun_cnt() +"]]></run_cnt>");
			
		}else{
			rOut = "Server is null or Job is Dummy";
		}
	}
	
	out.println("<r_out><![CDATA["+ CommonUtil.toHtmlEnc(CommonUtil.toXml10(rOut)) +"]]></r_out>");
	//System.out.println("<r_out><![CDATA["+ rOut +"]]></r_out>");
	
	out.println("</item>");
	
	out.println("</items>");
	
}
private void actJobWorkout(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
	String s_run_cnt = CommonUtil.isNull(paramMap.get("s_run_cnt"),"0");
	String s_job_gb = CommonUtil.isNull(paramMap.get("s_job_gb"));
	
	out.println("<items >");
	out.println("<item >");
	
	String rOut = "";
	String work_file_nm = "download";
	if("0".equals(s_run_cnt)){
		rOut = "Job Is Not Started.";
	}else{
		
		if(!"DU".equals(s_job_gb)){
			Map<String,String> mOut = MyInfo.getInstance().getWorkout("WORKOUT",s_order_ymd,s_job_id,s_run_cnt);
			rOut = mOut.get("output");
			work_file_nm = CommonUtil.isNull(mOut.get("file_nm"),"download");
		}else{
			rOut = "Server is null or Job is Dummy";
		}
	
	}
	
	out.println("<r_out><![CDATA["+ CommonUtil.toHtmlEnc(CommonUtil.toXml10(rOut)) +"]]></r_out>");
	out.println("<work_file_nm><![CDATA["+ CommonUtil.toHtmlEnc(CommonUtil.toXml10(work_file_nm)) +"]]></work_file_nm>");
	//System.out.println("<r_out><![CDATA["+ rOut +"]]></r_out>");
	out.println("</item>");
	
	out.println("</items>");
	
}
private void propConfDetail(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	PropertiesUtil pu = new PropertiesUtil("xml", CommonUtil.getCustomPropFilePath(),CommonUtil.getCustomPropFileNm());
	
	List<String> itemList = new ArrayList<String>();
	
	if(pu.containsKey(itemEtc)) itemList.add(itemEtc);
		
	if( !(null!=itemList && 0<itemList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		out.println("<items cnt='"+itemList.size()+"' >");
		
		for( int i=0; i<itemList.size(); i++ ){
			String prop_k = itemList.get(i);
			
			out.println("<item >");
			out.println("<prop_nm><![CDATA["+prop_k+"]]></prop_nm>");
			out.println("<prop_k><![CDATA["+prop_k+"]]></prop_k>");
			out.println("<prop_v><![CDATA["+pu.get(prop_k)+"]]></prop_v>");
			out.println("</item>");
		}
		out.println("</items>");
	}
}
private void userFileList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	String user_cd = CommonUtil.isNull(paramMap.get("user_cd"));
	UserBean userBean = CommonUtil.getUserDetail(user_cd);
	
	List<Map<String,String>> itemList = CommonUtil.getUserFileList(user_cd);
	
	long file_total_size = 0;
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' file_max_mb='"+userBean.getFile_max_mb()+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' file_max_mb='"+userBean.getFile_max_mb()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			Map<String,String> m = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",i+"");
			
			long file_size = Long.parseLong(CommonUtil.isNull(m.get("file_size")));
			file_total_size+=file_size;
			
			jObj.addProperty("file_nm",CommonUtil.isNull(m.get("file_nm")));
			jObj.addProperty("file_size",CommonUtil.isNull(m.get("file_size")));
			jObj.addProperty("file_size_mb",CommonUtil.isNull(m.get("file_size_mb")));
			
			if(i>0) sb.append(",");
			sb.append(jObj.toString());
			if(i>0 && (i%1000)==0){
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		
		if(!"json".equals(itemType)) out.print("] ]]></json>");
		
		out.println("<file_total_size><![CDATA["+file_total_size+"]]></file_total_size>");
		out.println("<file_total_size_mb><![CDATA["+( (file_total_size>0)? CommonUtil.calcMath("ROUND",file_total_size/1024.0/1024.0,2):0 )+"]]></file_total_size_mb>");
		
		if(!"json".equals(itemType)) out.println("</items>");
	}
	
}
private void deptList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<CommonBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		out.println("<items cnt='"+itemList.size()+"' >");
		for( int i=0; i<itemList.size(); i++ ){
			CommonBean bean = itemList.get(i);
			
			out.println("<item >");
			
			out.println("<row_num><![CDATA["+CommonUtil.comma(bean.getRow_num())+"]]></row_num>");
			out.println("<dept_cd><![CDATA["+CommonUtil.isNull(bean.getDept_cd())+"]]></dept_cd>");
			out.println("<dept_nm><![CDATA["+CommonUtil.isNull(bean.getDept_nm())+"]]></dept_nm>");
			out.println("<sort><![CDATA["+CommonUtil.isNull(bean.getSort())+"]]></sort>");
							
			out.println("</item>");
		}
		out.println("</items>");
	}
}

private void deptListTotal(JspWriter out, HttpServletRequest req
		, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
		List<CommonBean> itemList		= (List)req.getAttribute("itemList");
		if( !(null!=itemList && 0<itemList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
		}else{ 
		out.println("<items cnt='"+itemList.size()+"' >");
		for( int i=0; i<itemList.size(); i++ ){
			CommonBean bean = itemList.get(i);
			
			out.println("<item >");
			
			out.println("<row_num><![CDATA["+CommonUtil.comma(bean.getRow_num())+"]]></row_num>");
			out.println("<dept_nm><![CDATA["+CommonUtil.isNull(bean.getDept_nm())+"]]></dept_nm>");
			out.println("<duty_nm><![CDATA["+CommonUtil.isNull(bean.getDuty_nm())+"]]></duty_nm>");
			out.println("<group_nm><![CDATA["+CommonUtil.isNull(bean.getGroup_nm())+"]]></group_nm>");
			out.println("<user_nm><![CDATA["+CommonUtil.isNull(bean.getUser_nm())+"]]></user_nm>");
			out.println("<user_id><![CDATA["+CommonUtil.isNull(bean.getUser_id())+"]]></user_id>");
			out.println("<user_cd><![CDATA["+CommonUtil.isNull(bean.getUser_cd())+"]]></user_cd>");
			out.println("<approval_auth_yn><![CDATA["+CommonUtil.isNull(bean.getApproval_auth_yn())+"]]></approval_auth_yn>");
			out.println("<user_hp><![CDATA["+CommonUtil.isNull(bean.getUser_hp())+"]]></user_hp>");
			out.println("<ft_fb_word><![CDATA["+CommonUtil.isNull(bean.getFt_fb_word())+"]]></ft_fb_word>");
			out.println("<fb_cmd><![CDATA["+CommonUtil.isNull(bean.getFb_cmd())+"]]></fb_cmd>");
			out.println("<serverCnt_group><![CDATA["+CommonUtil.isNull(bean.getServerCnt_group())+"]]></serverCnt_group>");
			out.println("<serverCnt_personal><![CDATA["+CommonUtil.isNull(bean.getServerCnt_personal())+"]]></serverCnt_personal>");
					
			out.println("</item>");
		}
	out.println("</items>");
	}
}

private void groupList(JspWriter out, HttpServletRequest req
		, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{

	List<CommonBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
	out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		out.println("<items cnt='"+itemList.size()+"' >");
		for( int i=0; i<itemList.size(); i++ ){
			CommonBean bean = itemList.get(i);
			
			out.println("<item >");
			
			out.println("<row_num><![CDATA["+CommonUtil.comma(bean.getRow_num())+"]]></row_num>");
			out.println("<group_cd><![CDATA["+CommonUtil.isNull(bean.getGroup_cd())+"]]></group_cd>");
			out.println("<group_nm><![CDATA["+CommonUtil.isNull(bean.getGroup_nm())+"]]></group_nm>");
			out.println("<group_desc><![CDATA["+CommonUtil.isNull(bean.getGroup_desc())+"]]></group_desc>");
			out.println("<ft_fb_word><![CDATA["+CommonUtil.isNull(bean.getFt_fb_word())+"]]></ft_fb_word>");
			out.println("<ipl_sms_yn><![CDATA["+CommonUtil.isNull(bean.getIpl_sms_yn())+"]]></ipl_sms_yn>");
			out.println("<remote_remove_yn><![CDATA["+CommonUtil.isNull(bean.getRemote_remove_yn())+"]]></remote_remove_yn>");
			out.println("<fb_cmd><![CDATA["+CommonUtil.isNull(bean.getFb_cmd())+"]]></fb_cmd>");
			out.println("<serverCnt><![CDATA["+CommonUtil.isNull(bean.getServerCnt())+"]]></serverCnt>");
			out.println("<sort><![CDATA["+CommonUtil.isNull(bean.getSort())+"]]></sort>");
			out.println("<userCnt><![CDATA["+CommonUtil.isNull(bean.getUserCnt())+"]]></userCnt>");
			String group_cd = CommonUtil.isNull(bean.getGroup_cd());
			String udt_dir	=  "<a href='#'><span style='color:red; text-align:right;' onclick=\"udt_dir('"+group_cd+"');\" >[편집]</span></a>";
			out.println("<udt_dir><![CDATA["+udt_dir+" "+CommonUtil.isNull(bean.getDir_nm())+"]]></udt_dir>");
			String udt_dir_list	=  "<a href='#'><span style='color:red; text-align:right;' onclick=\"udt_dir('"+group_cd+"');\" >[보기]</span></a>";
			out.println("<udt_dir_list><![CDATA["+udt_dir_list+" "+CommonUtil.isNull(bean.getDir_nm())+"]]></udt_dir_list>");
			out.println("<error_sms_yn><![CDATA["+CommonUtil.isNull(bean.getError_sms_yn())+"]]></error_sms_yn>");
			
			out.println("</item>");
		}
	out.println("</items>");
	}
}
private void dutyList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
		
	List<CommonBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		out.println("<items cnt='"+itemList.size()+"' >");
		for( int i=0; i<itemList.size(); i++ ){
			CommonBean bean = itemList.get(i);
			
			out.println("<item >");
			
			out.println("<row_num><![CDATA["+CommonUtil.comma(bean.getRow_num())+"]]></row_num>");
			out.println("<duty_cd><![CDATA["+CommonUtil.isNull(bean.getDuty_cd())+"]]></duty_cd>");
			out.println("<duty_nm><![CDATA["+CommonUtil.isNull(bean.getDuty_nm())+"]]></duty_nm>");
			out.println("<sort><![CDATA["+CommonUtil.isNull(bean.getSort())+"]]></sort>");
			
			out.println("</item>");
		}
		out.println("</items>");
	}
}
private void userList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<UserBean> userList		= (List)req.getAttribute("itemList");
	if( !(null!=userList && 0<userList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"'  ></items>");
	}else{
		out.println("<items cnt='"+userList.size()+"'  >");
		for( int i=0; i<userList.size(); i++ ){
			UserBean bean = userList.get(i);
			
			out.println("<item >");
			
			out.println("<row_num><![CDATA["+CommonUtil.comma(bean.getRow_num())+"]]></row_num>");
			out.println("<user_cd><![CDATA["+CommonUtil.isNull(bean.getUser_cd())+"]]></user_cd>");
			out.println("<user_id><![CDATA["+CommonUtil.isNull(bean.getUser_id())+"]]></user_id>");
			out.println("<user_nm><![CDATA["+CommonUtil.isNull(bean.getUser_nm())+"]]></user_nm>");
			out.println("<user_email><![CDATA["+CommonUtil.isNull(bean.getUser_email())+"]]></user_email>");
			out.println("<user_phone><![CDATA["+CommonUtil.isNull(bean.getUser_phone())+"]]></user_phone>");
			out.println("<user_hp><![CDATA["+CommonUtil.isNull(bean.getUser_hp())+"]]></user_hp>");
			out.println("<dept_cd><![CDATA["+CommonUtil.isNull(bean.getDept_cd())+"]]></dept_cd>");
			out.println("<dept_nm><![CDATA["+CommonUtil.isNull(bean.getDept_nm())+"]]></dept_nm>");
			out.println("<duty_cd><![CDATA["+CommonUtil.isNull(bean.getDuty_cd())+"]]></duty_cd>");
			out.println("<duty_nm><![CDATA["+CommonUtil.isNull(bean.getDuty_nm())+"]]></duty_nm>");
			
			out.println("<login_last_date><![CDATA["+CommonUtil.getDateFormat(1,bean.getLogin_last_date())+"]]></login_last_date>");
			
			out.println("<approval_auth_yn><![CDATA["+CommonUtil.isNull(bean.getApproval_auth_yn())+"]]></approval_auth_yn>");
			out.println("<use_yn><![CDATA["+CommonUtil.isNull(bean.getUse_yn())+"]]></use_yn>");
			
			out.println("</item>");
		}
		out.println("</items>");
	}
	
}
private void approvalUserList(JspWriter out, HttpServletRequest req
		, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{

	List<UserBean> userList		= (List)req.getAttribute("itemList");
	if( !(null!=userList && 0<userList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"'  ></items>");
	}else{
		out.println("<items cnt='"+userList.size()+"'  >");
		for( int i=0; i<userList.size(); i++ ){
			UserBean bean = userList.get(i);
		
			out.println("<item >");
		
			out.println("<row_num><![CDATA["+CommonUtil.comma(bean.getRow_num())+"]]></row_num>");
			out.println("<user_cd><![CDATA["+CommonUtil.isNull(bean.getUser_cd())+"]]></user_cd>");
			out.println("<user_id><![CDATA["+CommonUtil.isNull(bean.getUser_id())+"]]></user_id>");
			out.println("<user_nm><![CDATA["+CommonUtil.isNull(bean.getUser_nm())+"]]></user_nm>");
			out.println("<user_email><![CDATA["+CommonUtil.isNull(bean.getUser_email())+"]]></user_email>");
			out.println("<user_phone><![CDATA["+CommonUtil.isNull(bean.getUser_phone())+"]]></user_phone>");
			out.println("<user_hp><![CDATA["+CommonUtil.isNull(bean.getUser_hp())+"]]></user_hp>");
			out.println("<dept_cd><![CDATA["+CommonUtil.isNull(bean.getDept_cd())+"]]></dept_cd>");
			out.println("<dept_nm><![CDATA["+CommonUtil.isNull(bean.getDept_nm())+"]]></dept_nm>");
			out.println("<duty_cd><![CDATA["+CommonUtil.isNull(bean.getDuty_cd())+"]]></duty_cd>");
			out.println("<duty_nm><![CDATA["+CommonUtil.isNull(bean.getDuty_nm())+"]]></duty_nm>");
			out.println("<gb><![CDATA["+CommonUtil.isNull(bean.getDoc_user_gb())+"]]></gb>");
			
			out.println("<login_last_date><![CDATA["+CommonUtil.getDateFormat(1,bean.getLogin_last_date())+"]]></login_last_date>");
			
			out.println("<approval_auth_yn><![CDATA["+CommonUtil.isNull(bean.getApproval_auth_yn())+"]]></approval_auth_yn>");
			out.println("<use_yn><![CDATA["+CommonUtil.isNull(bean.getUse_yn())+"]]></use_yn>");
			
			out.println("</item>");
		}
		out.println("</items>");
	}
	
}
private void deptUserList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<UserBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"'  ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"'  >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			UserBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			
			jObj.addProperty("dept_cd",CommonUtil.isNull(bean.getDept_cd()));
			jObj.addProperty("dept_nm",CommonUtil.isNull(bean.getDept_nm()));
			
			jObj.addProperty("user_cd",CommonUtil.isNull(bean.getUser_cd()));
			jObj.addProperty("user_id",CommonUtil.isNull(bean.getUser_id()));
			jObj.addProperty("user_nm",CommonUtil.isNull(bean.getUser_nm()));
			jObj.addProperty("user_gb",CommonUtil.isNull(bean.getUser_gb()));
			jObj.addProperty("user_nm",CommonUtil.isNull(bean.getUser_nm()));
			
			jObj.addProperty("duty_cd",CommonUtil.isNull(bean.getDuty_cd()));
			jObj.addProperty("duty_nm",CommonUtil.isNull(bean.getDuty_nm()));
			
			jObj.addProperty("approval_auth_yn",CommonUtil.isNull(bean.getApproval_auth_yn()));
			jObj.addProperty("use_yn",CommonUtil.isNull(bean.getUse_yn()));
			jObj.addProperty("file_max_mb",CommonUtil.isNull(bean.getFile_max_mb()));
			
			jObj.addProperty("user_info",CommonUtil.isNull(bean.getUser_nm())+"["+CommonUtil.isNull(bean.getDuty_nm())+"]");
			
			if(i>0) sb.append(",");
			sb.append(jObj.toString());
			if(i>0 && (i%1000)==0){
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		
		if(!"json".equals(itemType)) out.print("] ]]></json>");
		
		if(!"json".equals(itemType)) out.println("</items>");
	}
	
}
private void noAuth(JspWriter out, HttpServletRequest req
						, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<CommonBean> itemList = (List) req.getAttribute("itemList");
	if (!(null != itemList && 0 < itemList.size())) {
		out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "'  ></items>");
	} else {
		out.println("<items cnt='" + itemList.size() + "'  >");
		
		out.print("<json ><![CDATA[ [");
		StringBuilder sb = new StringBuilder();
		String beforeMenuM = "";
		int parentIdx = 0;
		int rowNum = 0;
		for (int i = 0; i < itemList.size(); i++) {
			CommonBean bean = itemList.get(i);
			String menuMCd 		= CommonUtil.isNull(bean.getMenu_m_cd());
			String menuMNm 		= CommonUtil.isNull(bean.getMenu_m_nm());
			String menuBCd 		= CommonUtil.isNull(bean.getMenu_b_cd());
			String menuBNm 		= CommonUtil.isNull(bean.getMenu_b_nm());

			String menuMAuth	= CommonUtil.isNull(bean.getMenu_m_auth());
			String menuBAuth	= CommonUtil.isNull(bean.getMenu_b_auth());
			
			String s_user_gb = CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB"));
			if( (menuMNm.equals("관리자") || menuMNm.equals("환경설정")) && !"99".equals(s_user_gb) ) {
				continue;
			}
			
			JsonObject jObj = new JsonObject();
			
			rowNum++;
			if(!beforeMenuM.equals(menuMCd)) {
				beforeMenuM = menuMCd;
				parentIdx = rowNum;
				jObj.addProperty("row_num",rowNum);
				jObj.addProperty("c_gb_nm",menuMNm);
				
				jObj.addProperty("grid_idx",rowNum);
				jObj.addProperty("c_gb_m",menuMCd);
				jObj.addProperty("c_gb_b","menuM");
				jObj.addProperty("c_gb_m_idx","");
				
				if(menuMAuth.equals("1")) {
					jObj.addProperty("chkBox", true);	
				}
				
				if (rowNum > 1) sb.append(",");
				sb.append(jObj.toString());
				if (rowNum > 1 && (rowNum % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
				
				rowNum++;
				jObj = new JsonObject();
			}
			
			jObj.addProperty("row_num",rowNum);
			jObj.addProperty("c_gb_nm",menuMNm + "-" + menuBNm);
			
			jObj.addProperty("grid_idx",rowNum);
			jObj.addProperty("c_gb_m",menuMCd);
			jObj.addProperty("c_gb_b",menuBCd);
			jObj.addProperty("c_gb_m_idx",parentIdx);
			
			if(menuBAuth.equals("1")) {
				jObj.addProperty("chkBox", true);	
			}
			
			if (rowNum > 1) sb.append(",");
			sb.append(jObj.toString());
			if (rowNum > 1 && (rowNum % 1000) == 0) {
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if (sb.length() > 0) {
			out.print(sb.toString());
			out.flush();
		}
		out.print("] ]]></json>");
		out.println("</items>");
	}
	
	
}

private void userLoginList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
		
	List<UserBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			UserBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			jObj.addProperty("login_cd",CommonUtil.isNull(bean.getLogin_cd()));
			jObj.addProperty("login_ymd",CommonUtil.isNull(bean.getLogin_ymd()));
			jObj.addProperty("user_cd",CommonUtil.isNull(bean.getUser_cd()));
			jObj.addProperty("user_nm",CommonUtil.isNull(bean.getUser_nm()));
			jObj.addProperty("ins_date",CommonUtil.getDateFormat(1,bean.getIns_date()));
			jObj.addProperty("ins_user_ip",CommonUtil.isNull(bean.getIns_user_ip()));
			jObj.addProperty("dept_nm",CommonUtil.isNull(bean.getDept_nm()));
			jObj.addProperty("duty_nm",CommonUtil.isNull(bean.getDuty_nm()));
			jObj.addProperty("user_gb",CommonUtil.isNull(bean.getUser_gb()));
			jObj.addProperty("user_id",CommonUtil.isNull(bean.getUser_id()));
				
			if(i>0) sb.append(",");
			sb.append(jObj.toString());
			if(i>0 && (i%1000)==0){
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		
		if(!"json".equals(itemType)) out.print("] ]]></json>");
		
		if(!"json".equals(itemType)) out.println("</items>");
	}
}
private void userLoginYmdList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	String user_cd = CommonUtil.isNull(paramMap.get("user_cd"));
	
	List<String> itemList		= MyInfo.getInstance().getUserLoginYmds();
	if( !(null!=itemList && 0<itemList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		out.println("<items cnt='"+itemList.size()+"' >");
		
		out.print("<ymds><![CDATA[ ");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			if(i>0) sb.append(",");
			sb.append(itemList.get(i));
			
			if(i>0 && (i%1000)==0){
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		
		out.print(" ]]></ymds>");
		
		out.println("</items>");
	}
}
private void userMsgChkCnt(JspWriter out, HttpServletRequest req
						, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<CommonBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"'  ></items>");
	}else{
		out.println("<items cnt='"+itemList.size()+"'  >");
		for( int i=0; i<itemList.size(); i++ ){
			CommonBean bean = itemList.get(i);
			
			out.println("<item >");
			
			out.println("<total_count><![CDATA["+CommonUtil.isNull(bean.getTotal_count())+"]]></total_count>");
			
			out.println("</item>");
		}
		out.println("</items>");
	}
	
}
private void userMsgList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
		
	List<UserBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			UserBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			jObj.addProperty("user_msg_cd",CommonUtil.isNull(bean.getUser_msg_cd()));
			jObj.addProperty("user_msg",CommonUtil.isNull(bean.getUser_msg()));
			jObj.addProperty("user_cd",CommonUtil.isNull(bean.getUser_cd()));
			jObj.addProperty("user_msg_ymd",CommonUtil.isNull(bean.getUser_msg_ymd()));
			jObj.addProperty("user_msg_chk_yn",CommonUtil.isNull(bean.getUser_msg_chk_yn()));
			jObj.addProperty("ins_date",CommonUtil.getDateFormat(1,bean.getIns_date()));
			jObj.addProperty("ins_user_nm",CommonUtil.isNull(bean.getIns_user_nm()));
			jObj.addProperty("ins_user_ip",CommonUtil.isNull(bean.getIns_user_ip()));
				
			if(i>0) sb.append(",");
			sb.append(jObj.toString());
			if(i>0 && (i%1000)==0){
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		
		if(!"json".equals(itemType)) out.print("] ]]></json>");
		
		if(!"json".equals(itemType)) out.println("</items>");
	}
}
private void userMsgYmdList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	String user_cd = CommonUtil.isNull(paramMap.get("user_cd"));
	
	List<String> itemList		= MyInfo.getInstance().getUserMsgYmds(user_cd);
	if( !(null!=itemList && 0<itemList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		out.println("<items cnt='"+itemList.size()+"' >");
		
		out.print("<ymds><![CDATA[ ");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			if(i>0) sb.append(",");
			sb.append(itemList.get(i));
			
			if(i>0 && (i%1000)==0){
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		
		out.print(" ]]></ymds>");
		
		out.println("</items>");
	}
}
private void customCodeList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
		
	List<CommonBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		Map<String,Map<String,Map<String,String>>> mNodeOwner = new HashMap<String,Map<String,Map<String,String>>>();
		
		String c_gb = CommonUtil.isNull(paramMap.get("s_c_gb"));
		if("CMD_NODE".equals(c_gb)){
			mNodeOwner = MyInfo.getInstance().getSshOwner("");
		}
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CommonBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			jObj.addProperty("c_gb",CommonUtil.isNull(bean.getC_gb()));
			jObj.addProperty("c_cd",CommonUtil.isNull(bean.getC_cd()));
			jObj.addProperty("c_nm",CommonUtil.isNull(bean.getC_nm()));
			jObj.addProperty("c_etc_1",CommonUtil.isNull(bean.getC_etc_1()));
			jObj.addProperty("c_etc_2",CommonUtil.isNull(bean.getC_etc_2()));
			jObj.addProperty("c_etc_3",CommonUtil.isNull(bean.getC_etc_3()));
			jObj.addProperty("c_etc_4",CommonUtil.isNull(bean.getC_etc_4()));
			jObj.addProperty("c_etc_4_os",CommonUtil.getMessage("SVR.OS.GB."+CommonUtil.isNull(bean.getC_etc_4())+".NM"));
//			jObj.addProperty("c_etc_4_jk",CommonUtil.getMessage("JOB.KIND."+CommonUtil.isNull(bean.getC_etc_4())+""));
			jObj.addProperty("c_etc_4_jk",CommonUtil.isNull(bean.getMenu_m_nm()));
			jObj.addProperty("c_etc_4_err",CommonUtil.getMessage("JOB.ALARM.ERR.GB."+CommonUtil.isNull(bean.getC_etc_4())+""));
			jObj.addProperty("c_etc_5",CommonUtil.isNull(bean.getC_etc_5()));
// 			jObj.addProperty("c_etc_5_sg",CommonUtil.getMessage("SVR.SYS.GB."+CommonUtil.isNull(bean.getC_etc_5())+""));
			jObj.addProperty("c_etc_5_sg",CommonUtil.isNull(bean.getSystem_gb_nm()));
			jObj.addProperty("c_etc_5_sg_ctm",CommonUtil.getMessage("CTM."+CommonUtil.isNull(bean.getC_etc_5())+".NM"));
			if( "CMD_NODE".equals(c_gb) ){
				jObj.addProperty("c_etc_6",CommonUtil.isNull(bean.getWork_gb_nm()));
			}else{
				jObj.addProperty("c_etc_6",CommonUtil.isNull(bean.getC_etc_6()));
			}
			
			jObj.addProperty("c_etc_7",CommonUtil.isNull(bean.getC_etc_7()));
			jObj.addProperty("dir_nm",CommonUtil.isNull(bean.getDir_nm()));
			
			String server	= CommonUtil.isNull(bean.getC_cd());
			String agtName	= CommonUtil.isNull(bean.getC_etc_91());
			String agtMac	= CommonUtil.isNull(bean.getC_etc_93());
			String udt	=  "<a href='#'><span style='color:red; text-align:right;' onclick=\"udt_owner('"+server+"','"+agtName+"','"+agtMac+"');\" >[편집]</span></a>";
			String udt_dir	=  "<a href='#'><span style='color:red; text-align:right;' onclick=\"udt_dir('"+server+"');\" >[편집]</span></a>";
			String udt_svr	=  "<a href='#'><span style='color:red; text-align:right;' onclick=\"udt_svr('"+server+"');\" >[편집]</span></a>";
			if(CommonUtil.isNull(bean.getC_gb()).equals("CMD_NODE")){
// 				jObj.addProperty("c_etc_7_us",CommonUtil.isNull(bean.getC_etc_7()) + "    " +  udt);
				
				//AgentLess 서버 Owner 편집 분리처리.
				if(CommonUtil.isNull(bean.getC_etc_3()).toUpperCase().equals("SSH")){
					jObj.addProperty("c_etc_7_us", CommonUtil.isNull(bean.getC_etc_7()));	
				}else{
					jObj.addProperty("c_etc_7_us", udt + " " + CommonUtil.isNull(bean.getC_etc_7()));	
				}
				
				jObj.addProperty("udt_dir", udt_dir+ " " + CommonUtil.isNull(bean.getDir_nm()) );
				jObj.addProperty("udt_svr", udt_svr+ " " + CommonUtil.isNull(bean.getC_etc_8()) );
			}
// 			jObj.addProperty("c_etc_7_us",CommonUtil.isNull(bean.getC_etc_7()));
			if( "CMD_NODE".equals(c_gb) && "SSH".equals(CommonUtil.isNull(bean.getC_etc_3())) ){
				String cmd_node = CommonUtil.isNull(bean.getC_cd());
				String owners[] = CommonUtil.isNull(bean.getC_etc_7()).split(",");
				
				String c_etc_7_us = "";
				if(mNodeOwner.containsKey(cmd_node)){
					Map<String,Map<String,String>> m = mNodeOwner.get(cmd_node);
					for(int j=0;j<owners.length;j++){
						String owner = CommonUtil.isNull(owners[j]);
						if(!"".equals(c_etc_7_us)) c_etc_7_us+=",";
						if(!"".equals(owner)){
							if(m.containsKey(owner)){
								c_etc_7_us += "<a href='#'><span title='"+CommonUtil.getDateFormat(1,m.get(owner).get("INS_DATE"))+"' onclick=\"popSshPw('"+cmd_node+"','"+owner+"');\" >"+owner+"</span></a>";
							}else{
								c_etc_7_us += "<a href='#'><span style='color:orange' onclick=\"popSshPw('"+cmd_node+"','"+owner+"');\" >"+owner+"</span></a>";
							}
						}
					}
				}else{
					for(int j=0;j<owners.length;j++){
						String owner = CommonUtil.isNull(owners[j]);
						if(!"".equals(c_etc_7_us)) c_etc_7_us+=",";
						if(!"".equals(owner)) c_etc_7_us += "<a href='#'><span style='color:orange' onclick=\"popSshPw('"+cmd_node+"','"+owner+"');\" >"+owner+"</span></a>";
					}
				}
// 				jObj.addProperty("c_etc_7_us",c_etc_7_us + udt);
// 				jObj.addProperty("c_etc_7_us",udt + " " + c_etc_7_us );
				jObj.addProperty("c_etc_7_us", c_etc_7_us ); 
			}
			
			jObj.addProperty("c_etc_8",CommonUtil.isNull(bean.getC_etc_8()));
			jObj.addProperty("c_etc_9",CommonUtil.isNull(bean.getC_etc_9()));
			
			jObj.addProperty("c_etc_78",CommonUtil.isNull(bean.getC_etc_7())+":"+CommonUtil.isNull(bean.getC_etc_8()));
			
			jObj.addProperty("c_etc_91",CommonUtil.isNull(bean.getC_etc_91()));
			jObj.addProperty("c_etc_92",CommonUtil.isNull(bean.getC_etc_92()));
			jObj.addProperty("c_etc_93",CommonUtil.isNull(bean.getC_etc_93()));
			jObj.addProperty("ins_date",CommonUtil.isNull(bean.getIns_date()));
			
			jObj.addProperty("c_user_cd",CommonUtil.isNull(bean.getC_user_cd()));
			jObj.addProperty("c_user_nm",CommonUtil.isNull(bean.getC_user_nm()));
			jObj.addProperty("dept_nm",CommonUtil.isNull(bean.getDept_nm()));
			jObj.addProperty("duty_nm",CommonUtil.isNull(bean.getDuty_nm()));
			
			jObj.addProperty("c_user_cd_1",CommonUtil.isNull(bean.getC_user_cd_1()));
			jObj.addProperty("c_user_nm_1",CommonUtil.isNull(bean.getC_user_nm_1()));
			jObj.addProperty("dept_nm_1",CommonUtil.isNull(bean.getDept_nm_1()));
			jObj.addProperty("duty_nm_1",CommonUtil.isNull(bean.getDuty_nm_1()));
			
			jObj.addProperty("c_user_cd_2",CommonUtil.isNull(bean.getC_user_cd_2()));
			jObj.addProperty("c_user_nm_2",CommonUtil.isNull(bean.getC_user_nm_2()));
			jObj.addProperty("dept_nm_2",CommonUtil.isNull(bean.getDept_nm_2()));
			jObj.addProperty("duty_nm_2",CommonUtil.isNull(bean.getDuty_nm_2()));
			
			jObj.addProperty("c_user_cd_3",CommonUtil.isNull(bean.getC_user_cd_3()));
			jObj.addProperty("c_user_nm_3",CommonUtil.isNull(bean.getC_user_nm_3()));
			jObj.addProperty("dept_nm_3",CommonUtil.isNull(bean.getDept_nm_3()));
			jObj.addProperty("duty_nm_3",CommonUtil.isNull(bean.getDuty_nm_3()));
			
			jObj.addProperty("sort",CommonUtil.isNull(bean.getSort()));
			jObj.addProperty("use_yn",CommonUtil.isNull(bean.getUse_yn())); 
			
			jObj.addProperty("group_cd",CommonUtil.isNull(bean.getGroup_nm()));
			jObj.addProperty("dept_cd",CommonUtil.isNull(bean.getGroup_dept_nm()));
			jObj.addProperty("regular",CommonUtil.isNull(bean.getRegular()));
			jObj.addProperty("irregular",CommonUtil.isNull(bean.getIrregular()));
			jObj.addProperty("job_cnt",CommonUtil.isNull(bean.getJob_cnt()));
			
			if(i>0) sb.append(",");
			sb.append(jObj.toString());
			if(i>0 && (i%1000)==0){
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		
		if(!"json".equals(itemType)) out.print("] ]]></json>");
		
		if(!"json".equals(itemType)) out.println("</items>");
	}
}

private void mBoardCodeList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<MBoardBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"'  ></items>");
	}else{
		out.println("<items cnt='"+itemList.size()+"'  >");
		for( int i=0; i<itemList.size(); i++ ){
			MBoardBean bean = itemList.get(i);
			
			out.println("<item >");
			
			out.println("<row_num><![CDATA["+CommonUtil.comma(bean.getRow_num())+"]]></row_num>");
			
			out.println("<m_code_cd><![CDATA["+CommonUtil.isNull(bean.getM_code_cd())+"]]></m_code_cd>");
			out.println("<m_code_nm><![CDATA["+CommonUtil.isNull(bean.getM_code_nm())+"]]></m_code_nm>");
			
			out.println("<b_code_cd><![CDATA["+CommonUtil.isNull(bean.getB_code_cd())+"]]></b_code_cd>");
			out.println("<b_code_nm><![CDATA["+CommonUtil.isNull(bean.getB_code_nm())+"]]></b_code_nm>");
			
			out.println("</item>");
		}
		out.println("</items>");
	}
	
}
private void mBoardCodeMList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<MBoardBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"'  ></items>");
	}else{
		out.println("<items cnt='"+itemList.size()+"'  >");
		for( int i=0; i<itemList.size(); i++ ){
			MBoardBean bean = itemList.get(i);
			
			out.println("<item >");
			
			out.println("<row_num><![CDATA["+CommonUtil.comma(bean.getRow_num())+"]]></row_num>");
			
			out.println("<m_code_cd><![CDATA["+CommonUtil.isNull(bean.getM_code_cd())+"]]></m_code_cd>");
			out.println("<m_code_nm><![CDATA["+CommonUtil.isNull(bean.getM_code_nm())+"]]></m_code_nm>");
			
			out.println("<mboard_gb><![CDATA["+CommonUtil.isNull(bean.getMboard_gb())+"]]></mboard_gb>");
			out.println("<mboard_gb_nm><![CDATA["+CommonUtil.getMessage("MBOARD.GB."+bean.getMboard_gb())+"]]></mboard_gb_nm>");
			
			out.println("<sort><![CDATA["+CommonUtil.isNull(bean.getSort())+"]]></sort>");
			out.println("<use_yn><![CDATA["+CommonUtil.isNull(bean.getUse_yn())+"]]></use_yn>");
			
			out.println("</item>");
		}
		out.println("</items>");
	}
	
}
private void mBoardCodeBList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<MBoardBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"'  ></items>");
	}else{
		out.println("<items cnt='"+itemList.size()+"'  >");
		for( int i=0; i<itemList.size(); i++ ){
			MBoardBean bean = itemList.get(i);
			
			out.println("<item >");
			
			out.println("<row_num><![CDATA["+CommonUtil.comma(bean.getRow_num())+"]]></row_num>");
			
			out.println("<b_code_cd><![CDATA["+CommonUtil.isNull(bean.getB_code_cd())+"]]></b_code_cd>");
			out.println("<b_code_nm><![CDATA["+CommonUtil.isNull(bean.getB_code_nm())+"]]></b_code_nm>");
			
			out.println("<m_code_cd><![CDATA["+CommonUtil.isNull(bean.getM_code_cd())+"]]></m_code_cd>");
			out.println("<m_code_nm><![CDATA["+CommonUtil.isNull(bean.getM_code_nm())+"]]></m_code_nm>");
			out.println("<mboard_gb><![CDATA["+CommonUtil.isNull(bean.getMboard_gb())+"]]></mboard_gb>");
			out.println("<mboard_gb_nm><![CDATA["+CommonUtil.getMessage("MBOARD.GB."+bean.getMboard_gb())+"]]></mboard_gb_nm>");
			
			out.println("<admin_yn><![CDATA["+CommonUtil.isNull(bean.getAdmin_yn())+"]]></admin_yn>");
			out.println("<html_yn><![CDATA["+CommonUtil.isNull(bean.getHtml_yn())+"]]></html_yn>");
			out.println("<file_yn><![CDATA["+CommonUtil.isNull(bean.getFile_yn())+"]]></file_yn>");
			
			out.println("<sort><![CDATA["+CommonUtil.isNull(bean.getSort())+"]]></sort>");
			out.println("<use_yn><![CDATA["+CommonUtil.isNull(bean.getUse_yn())+"]]></use_yn>");
			
			out.println("</item>");
		}
		out.println("</items>");
	}
	
}
private void mBoardList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<MBoardBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"'  ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"'  >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			MBoardBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			jObj.addProperty("b_cd",bean.getB_cd());
			jObj.addProperty("b_title",CommonUtil.isNull(bean.getB_title()));
			jObj.addProperty("b_content",CommonUtil.isNull(bean.getB_content()));
			jObj.addProperty("ins_date",CommonUtil.getDateFormat(1,bean.getIns_date()));
			
			jObj.addProperty("pop_yn",CommonUtil.isNull(bean.getPop_yn()));
			
			jObj.addProperty("b_code_cd",CommonUtil.isNull(bean.getB_code_cd()));
			
			jObj.addProperty("file_count",CommonUtil.isNull(bean.getFile_count())); 
			jObj.addProperty("user_cd",CommonUtil.isNull(bean.getUser_cd()));
			jObj.addProperty("user_nm",CommonUtil.isNull(bean.getUser_nm()));
			jObj.addProperty("dept_nm",CommonUtil.isNull(bean.getDept_nm()));
			jObj.addProperty("duty_nm",CommonUtil.isNull(bean.getDuty_nm()));
			
			jObj.addProperty("user_info","["+CommonUtil.isNull(bean.getDept_nm())+"] "+CommonUtil.isNull(bean.getUser_nm()));
			
			if(i>0) sb.append(",");
			sb.append(jObj.toString());
			if(i>0 && (i%1000)==0){
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		
		if(!"json".equals(itemType)) out.print("] ]]></json>");
		
		if(!"json".equals(itemType)) out.println("</items>");
	}
	
}
private void mBoardFileList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<MBoardBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"'  ></items>");
	}else{
		out.println("<items cnt='"+itemList.size()+"'  >");
		for( int i=0; i<itemList.size(); i++ ){
			MBoardBean bean = itemList.get(i);
			
			out.println("<item >");
			
			out.println("<row_num><![CDATA["+CommonUtil.comma(bean.getRow_num())+"]]></row_num>");
			
			out.println("<b_cd><![CDATA["+CommonUtil.isNull(bean.getB_cd())+"]]></b_cd>");
			out.println("<b_file_seq><![CDATA["+CommonUtil.isNull(bean.getB_file_seq())+"]]></b_file_seq>");
			out.println("<b_file_ym><![CDATA["+CommonUtil.isNull(bean.getB_file_ym())+"]]></b_file_ym>");
			out.println("<b_file_nm><![CDATA["+CommonUtil.isNull(bean.getB_file_nm())+"]]></b_file_nm>");
			out.println("<b_file_nm_org><![CDATA["+CommonUtil.isNull(bean.getB_file_nm_org())+"]]></b_file_nm_org>");
			
			out.println("</item>");
		}
		out.println("</items>");
	}
	
}
private void approvalLineConfList(JspWriter out, HttpServletRequest req
									, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<ApprovalLineBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		out.println("<items cnt='"+itemList.size()+"' >");
		for( int i=0; i<itemList.size(); i++ ){
			ApprovalLineBean bean = itemList.get(i);
			
			out.println("<item >");
			out.println("<row_num><![CDATA["+CommonUtil.comma(bean.getRow_num())+"]]></row_num>");
			
			out.println("<approval_line_cd><![CDATA["+CommonUtil.isNull(bean.getApproval_line_cd())+"]]></approval_line_cd>");
			out.println("<approval_line_nm><![CDATA["+CommonUtil.isNull(bean.getApproval_line_nm())+"]]></approval_line_nm>");
							
			out.println("</item>");
		}
		out.println("</items>");
	}
}
private void approvalLineConfUserList(JspWriter out, HttpServletRequest req
										, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<ApprovalLineBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		out.println("<items cnt='"+itemList.size()+"' >");
		for( int i=0; i<itemList.size(); i++ ){
			ApprovalLineBean bean = itemList.get(i);
			
			out.println("<item >");
			
			out.println("<approval_line_cd><![CDATA["+CommonUtil.isNull(bean.getApproval_line_cd())+"]]></approval_line_cd>");
			out.println("<approval_seq><![CDATA["+CommonUtil.isNull(bean.getApproval_seq())+"]]></approval_seq>");
			
			out.println("<approval_order><![CDATA["+CommonUtil.isNull(bean.getApproval_order())+"]]></approval_order>");
			out.println("<approval_gb><![CDATA["+CommonUtil.isNull(bean.getApproval_gb())+"]]></approval_gb>");
			out.println("<approval_gb_nm><![CDATA["+CommonUtil.getMessage("APPROVAL.GB."+bean.getApproval_gb())+"]]></approval_gb_nm>");
			out.println("<approval_user_cd><![CDATA["+CommonUtil.isNull(bean.getApproval_user_cd())+"]]></approval_user_cd>");
			out.println("<approval_user_nm><![CDATA["+CommonUtil.isNull(bean.getApproval_user_nm())+"]]></approval_user_nm>");
			out.println("<approval_dept_nm><![CDATA["+CommonUtil.isNull(bean.getApproval_dept_nm())+"]]></approval_dept_nm>");
			out.println("<approval_duty_nm><![CDATA["+CommonUtil.isNull(bean.getApproval_duty_nm())+"]]></approval_duty_nm>");
							
			out.println("</item>");
		}
		out.println("</items>");
	}
}
private void approvalLineUserList(JspWriter out, HttpServletRequest req
									, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<ApprovalLineBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		out.println("<items cnt='"+itemList.size()+"' >");
		for( int i=0; i<itemList.size(); i++ ){
			ApprovalLineBean bean = itemList.get(i);
			
			out.println("<item >");
			
			out.println("<doc_cd><![CDATA["+CommonUtil.isNull(bean.getDoc_cd())+"]]></doc_cd>");
			out.println("<approval_seq><![CDATA["+CommonUtil.isNull(bean.getApproval_seq())+"]]></approval_seq>");
			
			out.println("<approval_user_cd><![CDATA["+CommonUtil.isNull(bean.getApproval_user_cd())+"]]></approval_user_cd>");
			out.println("<approval_user_nm><![CDATA["+CommonUtil.isNull(bean.getApproval_user_nm())+"]]></approval_user_nm>");
			out.println("<approval_dept_nm><![CDATA["+CommonUtil.isNull(bean.getApproval_dept_nm())+"]]></approval_dept_nm>");
			out.println("<approval_duty_nm><![CDATA["+CommonUtil.isNull(bean.getApproval_duty_nm())+"]]></approval_duty_nm>");
		
			out.println("<proxy_approval_yn><![CDATA["+CommonUtil.isNull(bean.getProxy_approval_yn())+"]]></proxy_approval_yn>");
			out.println("<org_approval_user_cd><![CDATA["+CommonUtil.isNull(bean.getOrg_approval_user_cd())+"]]></org_approval_user_cd>");
			out.println("<org_approval_user_nm><![CDATA["+CommonUtil.isNull(bean.getOrg_approval_user_nm())+"]]></org_approval_user_nm>");
			out.println("<org_approval_dept_nm><![CDATA["+CommonUtil.isNull(bean.getOrg_approval_dept_nm())+"]]></org_approval_dept_nm>");
			out.println("<org_approval_duty_nm><![CDATA["+CommonUtil.isNull(bean.getOrg_approval_duty_nm())+"]]></org_approval_duty_nm>");
			
			out.println("<approval_order><![CDATA["+CommonUtil.isNull(bean.getApproval_order())+"]]></approval_order>");
			out.println("<approval_gb><![CDATA["+CommonUtil.isNull(bean.getApproval_gb())+"]]></approval_gb>");
			out.println("<approval_gb_nm><![CDATA["+CommonUtil.getMessage("APPROVAL.GB."+bean.getApproval_gb())+"]]></approval_gb_nm>");
			
			out.println("<approval_state><![CDATA["+CommonUtil.isNull(bean.getApproval_state())+"]]></approval_state>");
			out.println("<approval_state_nm><![CDATA["+CommonUtil.getMessage("DOC.APPROVAL.STATE."+bean.getApproval_state())+"]]></approval_state_nm>");
			out.println("<approval_date><![CDATA["+CommonUtil.getDateFormat(1,bean.getApproval_date())+"]]></approval_date>");
			out.println("<approval_comment><![CDATA["+CommonUtil.isNull(bean.getApproval_comment())+"]]></approval_comment>");
			
			out.println("</item>");
		}
		out.println("</items>");
	}
}

private void myDocList(JspWriter out, HttpServletRequest req
						, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<DocBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			DocBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			jObj.addProperty("doc_cd",bean.getDoc_cd());
			jObj.addProperty("doc_title",CommonUtil.isNull(bean.getDoc_title()));
			jObj.addProperty("doc_content",CommonUtil.isNull(bean.getDoc_content()));
			jObj.addProperty("doc_gb",CommonUtil.isNull(bean.getDoc_gb()));
			
			// 파일전송 결재 문서구분 내용 추가
			String trans_gb = CommonUtil.isNull(bean.getTrans_gb());
			if(trans_gb.equals("")){
				jObj.addProperty("doc_gb_nm",CommonUtil.getMessage("DOC.GB."+bean.getDoc_gb()));
			}else{
				jObj.addProperty("doc_gb_nm","파일전송(" + CommonUtil.getMessage("FILE.STATE."+bean.getTrans_gb())+")");
			}
			
			jObj.addProperty("doc_etc_1",CommonUtil.isNull(bean.getDoc_etc_1()));
			jObj.addProperty("doc_etc_2",CommonUtil.isNull(bean.getDoc_etc_2()));
			jObj.addProperty("doc_etc_3",CommonUtil.isNull(bean.getDoc_etc_3()));
			jObj.addProperty("doc_etc_3_nm",CommonUtil.getMessage("JOB.KIND."+bean.getDoc_etc_3()));
			jObj.addProperty("doc_etc_4",CommonUtil.isNull(bean.getDoc_etc_4()));
			jObj.addProperty("doc_etc_5",CommonUtil.isNull(bean.getDoc_etc_5()));
			jObj.addProperty("doc_etc_6",CommonUtil.isNull(bean.getDoc_etc_6()));
			
			jObj.addProperty("sr_id",CommonUtil.isNull(bean.getSr_id()));
			jObj.addProperty("sr_title",CommonUtil.isNull(bean.getSr_title()));
			
			jObj.addProperty("doc_user_cd",CommonUtil.isNull(bean.getDoc_user_cd()));
			jObj.addProperty("doc_dept_nm",CommonUtil.isNull(bean.getDoc_dept_nm()));
			jObj.addProperty("doc_duty_nm",CommonUtil.isNull(bean.getDoc_duty_nm()));
			jObj.addProperty("doc_user_info","["+bean.getDoc_dept_nm()+"]["+bean.getDoc_duty_nm()+"] "+bean.getDoc_user_nm());
			
			jObj.addProperty("doc_state",CommonUtil.isNull(bean.getDoc_state()));
			jObj.addProperty("doc_state_nm",CommonUtil.getMessage("DOC.STATE."+bean.getDoc_state()));
			jObj.addProperty("report_date",CommonUtil.getDateFormat(1,bean.getReport_date()));
			jObj.addProperty("ins_date",CommonUtil.getDateFormat(1,bean.getIns_date()));
			
			if(i>0) sb.append(",");
			sb.append(jObj.toString());
			if(i>0 && (i%1000)==0){
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		
		if(!"json".equals(itemType)) out.print("] ]]></json>");
		
		if(!"json".equals(itemType)) out.println("</items>");
	}
}

private void approvalDocList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<DocBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			DocBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			jObj.addProperty("doc_cd",bean.getDoc_cd());
			jObj.addProperty("doc_title",CommonUtil.isNull(bean.getDoc_title()));
			jObj.addProperty("doc_content",CommonUtil.isNull(bean.getDoc_content()));
			jObj.addProperty("doc_gb",CommonUtil.isNull(bean.getDoc_gb()));

			// 파일전송 결재 문서구분 내용 추가
			String trans_gb = CommonUtil.isNull(bean.getTrans_gb());
			if(trans_gb.equals("")){
				jObj.addProperty("doc_gb_nm",CommonUtil.getMessage("DOC.GB."+bean.getDoc_gb()));
			}else{
				jObj.addProperty("doc_gb_nm","파일전송(" + CommonUtil.getMessage("FILE.STATE."+bean.getTrans_gb())+")");
			}
			
			jObj.addProperty("doc_etc_1",CommonUtil.isNull(bean.getDoc_etc_1()));
			jObj.addProperty("doc_etc_2",CommonUtil.isNull(bean.getDoc_etc_2()));
			jObj.addProperty("doc_etc_3",CommonUtil.isNull(bean.getDoc_etc_3()));
			jObj.addProperty("doc_etc_3_nm",CommonUtil.getMessage("JOB.KIND."+bean.getDoc_etc_3()));
			jObj.addProperty("doc_etc_4",CommonUtil.isNull(bean.getDoc_etc_4()));
			jObj.addProperty("doc_etc_5",CommonUtil.isNull(bean.getDoc_etc_5()));
			jObj.addProperty("doc_etc_6",CommonUtil.isNull(bean.getDoc_etc_6()));
			
			jObj.addProperty("sr_id",CommonUtil.isNull(bean.getSr_id()));
			jObj.addProperty("sr_title",CommonUtil.isNull(bean.getSr_title()));
			
			jObj.addProperty("doc_user_cd",CommonUtil.isNull(bean.getDoc_user_cd()));
			jObj.addProperty("doc_user_nm",CommonUtil.isNull(bean.getDoc_user_nm()));
			jObj.addProperty("doc_dept_nm",CommonUtil.isNull(bean.getDoc_dept_nm()));
			jObj.addProperty("doc_duty_nm",CommonUtil.isNull(bean.getDoc_duty_nm()));
			jObj.addProperty("doc_user_info","["+bean.getDoc_dept_nm()+"]["+bean.getDoc_duty_nm()+"] "+bean.getDoc_user_nm());
			jObj.addProperty("doc_state",CommonUtil.isNull(bean.getDoc_state()));
			jObj.addProperty("doc_state_nm",CommonUtil.getMessage("DOC.STATE."+bean.getDoc_state()));
			jObj.addProperty("report_date",CommonUtil.getDateFormat(1,bean.getReport_date()));
			
			String approval_user_info = CommonUtil.isNull(bean.getApproval_user_nm());
			String approval_state = "";
			String approval_date = "";
			
			if(approval_user_info.equals("")) {
				approval_user_info = "["+bean.getDoc_dept_nm()+"]["+bean.getDoc_duty_nm()+"] "+bean.getDoc_user_nm();
				approval_state = CommonUtil.isNull(bean.getDoc_state());
				approval_date = CommonUtil.getDateFormat(1,bean.getReport_date());
			} else {
				approval_user_info = "["+bean.getApproval_dept_nm()+"]["+bean.getApproval_duty_nm()+"] "+bean.getApproval_user_nm();
				approval_state = CommonUtil.isNull(bean.getApproval_state());
				approval_date = CommonUtil.getDateFormat(1,bean.getApproval_date());
			}
			
			jObj.addProperty("approval_state",approval_state);
			jObj.addProperty("approval_state_nm",CommonUtil.getMessage("DOC.APPROVAL.STATE."+approval_state));
			
			String approval_state_nm_report = "";
			
			if(CommonUtil.getMessage("DOC.APPROVAL.STATE."+approval_state).equals("미결")){
				approval_state_nm_report = "후결대기";
			}else{
				approval_state_nm_report = CommonUtil.getMessage("DOC.APPROVAL.STATE."+approval_state);
			}
			jObj.addProperty("approval_state_nm_report",approval_state_nm_report);
			
			jObj.addProperty("approval_date",approval_date);
			
			jObj.addProperty("approval_user_cd",CommonUtil.isNull(bean.getApproval_user_cd()));
			jObj.addProperty("approval_user_nm",CommonUtil.isNull(bean.getApproval_user_nm()));
			jObj.addProperty("approval_dept_nm",CommonUtil.isNull(bean.getApproval_dept_nm()));
			jObj.addProperty("approval_duty_nm",CommonUtil.isNull(bean.getApproval_duty_nm()));
			jObj.addProperty("approval_user_info",approval_user_info);
			
			if(i>0) sb.append(",");
			sb.append(jObj.toString());
			if(i>0 && (i%1000)==0){
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		
		if(!"json".equals(itemType)) out.print("] ]]></json>");
		
		if(!"json".equals(itemType)) out.println("</items>");
	}
}
private void docDetail(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
		
	List<DocBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		out.println("<items cnt='"+itemList.size()+"' >");
		for( int i=0; i<itemList.size(); i++ ){
			DocBean bean = itemList.get(i);
			
			out.println("<item >");
			
			out.println("<doc_cd><![CDATA["+CommonUtil.isNull(bean.getDoc_cd())+"]]></doc_cd>");
			out.println("<doc_title><![CDATA["+CommonUtil.isNull(bean.getDoc_title())+"]]></doc_title>");
			out.println("<doc_content><![CDATA["+CommonUtil.isNull(bean.getDoc_content())+"]]></doc_content>");
			
			out.println("<doc_gb><![CDATA["+CommonUtil.isNull(bean.getDoc_gb())+"]]></doc_gb>");
			
			// 파일전송 결재 문서구분 내용 추가
			String trans_gb = CommonUtil.isNull(bean.getTrans_gb());
			if(trans_gb.equals("")){
				out.println("<doc_gb_nm><![CDATA["+CommonUtil.getMessage("DOC.GB."+bean.getDoc_gb())+"]]></doc_gb_nm>");
			}else{
				out.println("<doc_gb_nm><![CDATA["+"파일전송("+CommonUtil.getMessage("FILE.STATE."+bean.getTrans_gb())+")"+"]]></doc_gb_nm>");
			}
			
			out.println("<doc_etc_1><![CDATA["+CommonUtil.isNull(bean.getDoc_etc_1())+"]]></doc_etc_1>");
			out.println("<doc_etc_2><![CDATA["+CommonUtil.isNull(bean.getDoc_etc_2())+"]]></doc_etc_2>");
			out.println("<doc_etc_3><![CDATA["+CommonUtil.isNull(bean.getDoc_etc_3())+"]]></doc_etc_3>");
			out.println("<doc_etc_3_nm><![CDATA["+CommonUtil.getMessage("JOB.KIND."+bean.getDoc_etc_3())+"]]></doc_etc_3_nm>");
			out.println("<doc_etc_4><![CDATA["+CommonUtil.isNull(bean.getDoc_etc_4())+"]]></doc_etc_4>");
			out.println("<doc_etc_5><![CDATA["+CommonUtil.isNull(bean.getDoc_etc_5())+"]]></doc_etc_5>");
			out.println("<doc_etc_6><![CDATA["+CommonUtil.isNull(bean.getDoc_etc_6())+"]]></doc_etc_6>");
			
			out.println("<sr_id><![CDATA["+CommonUtil.isNull(bean.getSr_id())+"]]></sr_id>");
			out.println("<sr_title><![CDATA["+CommonUtil.isNull(bean.getSr_title())+"]]></sr_title>");
			
			out.println("<doc_user_cd><![CDATA["+CommonUtil.isNull(bean.getDoc_user_cd())+"]]></doc_user_cd>");
			out.println("<doc_user_nm><![CDATA["+CommonUtil.isNull(bean.getDoc_user_nm())+"]]></doc_user_nm>");
			out.println("<doc_dept_nm><![CDATA["+CommonUtil.isNull(bean.getDoc_dept_nm())+"]]></doc_dept_nm>");
			out.println("<doc_duty_nm><![CDATA["+CommonUtil.isNull(bean.getDoc_duty_nm())+"]]></doc_duty_nm>");
			
			out.println("<doc_state><![CDATA["+CommonUtil.isNull(bean.getDoc_state())+"]]></doc_state>");
			out.println("<doc_state_nm><![CDATA["+CommonUtil.getMessage("DOC.STATE."+bean.getDoc_state())+"]]></doc_state_nm>");
			out.println("<report_date><![CDATA["+CommonUtil.getDateFormat(1,bean.getReport_date())+"]]></report_date>");
			out.println("<cur_approval_order><![CDATA["+CommonUtil.isNull(bean.getCur_approval_order())+"]]></cur_approval_order>");
			
			out.println("<ins_date><![CDATA["+CommonUtil.getDateFormat(1,bean.getIns_date())+"]]></ins_date>");
			
			out.println("<recevie_cd><![CDATA["+CommonUtil.isNull(bean.getRecevie_cd())+"]]></recevie_cd>");
			out.println("<trans_gb><![CDATA["+CommonUtil.isNull(bean.getTrans_gb())+"]]></trans_gb>");
			out.println("<file_read><![CDATA["+CommonUtil.isNull(bean.getFile_read())+"]]></file_read>");
			
			out.println("</item>");
		}
		out.println("</items>");
	}
}
private void myDocCntList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<DocBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			DocBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			jObj.addProperty("doc_cnt_01",bean.getDoc_cnt_01());
			jObj.addProperty("doc_cnt_02",bean.getDoc_cnt_02());
			jObj.addProperty("doc_cnt_04",bean.getDoc_cnt_04());
			
			if(i>0) sb.append(",");
			sb.append(jObj.toString());
			if(i>0 && (i%1000)==0){
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		
		if(!"json".equals(itemType)) out.print("] ]]></json>");
		
		if(!"json".equals(itemType)) out.println("</items>");
	}
}
private void approvalDocCntList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<DocBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			DocBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			jObj.addProperty("doc_cnt_01",bean.getDoc_cnt_01());
			jObj.addProperty("doc_cnt_98",bean.getDoc_cnt_98());
			jObj.addProperty("doc_cnt_99",bean.getDoc_cnt_99());
			
			if(i>0) sb.append(",");
			sb.append(jObj.toString());
			if(i>0 && (i%1000)==0){
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		
		if(!"json".equals(itemType)) out.print("] ]]></json>");
		
		if(!"json".equals(itemType)) out.println("</items>");
	}
}
private void actJobCntList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<JobBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			JobBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			jObj.addProperty("wait_cnt",bean.getWait_cnt());
			jObj.addProperty("running_cnt",bean.getRunning_cnt());
			jObj.addProperty("error_cnt",bean.getError_cnt());
			jObj.addProperty("success_cnt",bean.getSuccess_cnt());
			jObj.addProperty("job_kind",bean.getJob_kind());
			
			if(i>0) sb.append(",");
			sb.append(jObj.toString());
			if(i>0 && (i%1000)==0){
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		
		if(!"json".equals(itemType)) out.print("] ]]></json>");
		
		if(!"json".equals(itemType)) out.println("</items>");
	}
}
private void fileTransCntList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<CommonBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CommonBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			jObj.addProperty("ps_success_cnt",bean.getPs_success_cnt());
			jObj.addProperty("ps_fail_cnt",bean.getPs_fail_cnt());
			jObj.addProperty("ss_success_cnt",bean.getSs_success_cnt());
			jObj.addProperty("ss_fail_cnt",bean.getSs_fail_cnt());
			jObj.addProperty("sp_success_cnt",bean.getSp_success_cnt());
			jObj.addProperty("sp_fail_cnt",bean.getSp_fail_cnt());
			jObj.addProperty("trans_gb",bean.getTrans_gb());
			
			if(i>0) sb.append(",");
			sb.append(jObj.toString());
			if(i>0 && (i%1000)==0){
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		
		if(!"json".equals(itemType)) out.print("] ]]></json>");
		
		if(!"json".equals(itemType)) out.println("</items>");
	}
}


private void defJobDocCntList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<DocBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			DocBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			jObj.addProperty("doc_cnt_01",bean.getDoc_cnt_01());
			jObj.addProperty("doc_cnt_02",bean.getDoc_cnt_02());
			
			if(i>0) sb.append(",");
			sb.append(jObj.toString());
			if(i>0 && (i%1000)==0){
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		
		if(!"json".equals(itemType)) out.print("] ]]></json>");
		
		if(!"json".equals(itemType)) out.println("</items>");
	}
}
private void jobMemo(JspWriter out, HttpServletRequest req
						, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
		
	List<JobBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		out.println("<items cnt='"+itemList.size()+"' >");
		for( int i=0; i<itemList.size(); i++ ){
			JobBean bean = itemList.get(i);
			
			out.println("<item >");
			
			out.println("<job_memo><![CDATA["+CommonUtil.isNull(bean.getJob_memo())+"]]></job_memo>");
			
			out.println("</item>");
		}
		out.println("</items>");
	}
}
private void jobMemoCtm(JspWriter out, HttpServletRequest req
						, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
		
	List<String> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		out.println("<items cnt='"+itemList.size()+"' >");
		for( int i=0; i<itemList.size(); i++ ){
			String s = itemList.get(i);
			
			out.println("<item >");
			
			out.println("<job_memo><![CDATA["+CommonUtil.isNull(s)+"]]></job_memo>");
			
			out.println("</item>");
		}
		out.println("</items>");
	}
}
private void docWorkList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<JobBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			JobBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			
			jObj.addProperty("doc_cd",CommonUtil.isNull(bean.getDoc_cd()));
			
			jObj.addProperty("job_work",CommonUtil.isNull(bean.getJob_work()));
			jObj.addProperty("job_work_nm",CommonUtil.isNull(bean.getJob_work_nm()));
			
			jObj.addProperty("job_kind",CommonUtil.isNull(bean.getJob_kind()));
			jObj.addProperty("svr_grp",CommonUtil.isNull(bean.getSvr_grp()));
			
			jObj.addProperty("order_ymd",CommonUtil.isNull(bean.getOrder_ymd()));
			
			if(i>0) sb.append(",");
			sb.append(jObj.toString());
			if(i>0 && (i%1000)==0){
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		
		if(!"json".equals(itemType)) out.print("] ]]></json>");
		
		if(!"json".equals(itemType)) out.println("</items>");
	}
}
private void docJobList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<JobBean> itemList		= (List)req.getAttribute("itemList");
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			JobBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			
			jObj.addProperty("doc_cd",CommonUtil.isNull(bean.getDoc_cd()));
			
			jObj.addProperty("job_id",bean.getJob_id());
			jObj.addProperty("ver_seq",bean.getVer_seq());
			
			jObj.addProperty("job_kind",CommonUtil.isNull(bean.getJob_kind()));
			jObj.addProperty("job_work",CommonUtil.isNull(bean.getJob_work()));
			jObj.addProperty("job_work_nm",CommonUtil.isNull(bean.getJob_work_nm()));
			jObj.addProperty("job_grp",CommonUtil.isNull(bean.getJob_grp()));
			jObj.addProperty("job_grp_nm",CommonUtil.isNull(bean.getJob_grp()));
			jObj.addProperty("job_nm",CommonUtil.isNull(bean.getJob_nm()));
			jObj.addProperty("job_desc",CommonUtil.isNull(bean.getJob_desc()));
			jObj.addProperty("err_desc",CommonUtil.isNull(bean.getErr_desc()));
			jObj.addProperty("user_cd",CommonUtil.isNull(bean.getUser_cd()));
			jObj.addProperty("user_nm",CommonUtil.isNull(bean.getUser_nm()));
			jObj.addProperty("dept_nm",CommonUtil.isNull(bean.getDept_nm()));
			jObj.addProperty("duty_nm",CommonUtil.isNull(bean.getDuty_nm()));
			
			jObj.addProperty("job_class",CommonUtil.isNull(bean.getJob_class()));
			jObj.addProperty("max_wait",CommonUtil.isNull(bean.getMax_wait()));
			
			jObj.addProperty("udt_date",CommonUtil.getDateFormat(1,bean.getUdt_date()));
			
			jObj.addProperty("cmd",CommonUtil.isNull(bean.getCmd()));
			jObj.addProperty("cmd_node",CommonUtil.isNull(bean.getCmd_node()));
			jObj.addProperty("cmd_owner",CommonUtil.isNull(bean.getCmd_owner()));
			jObj.addProperty("udt_job_id",CommonUtil.isNull(bean.getUdt_job_id()));
			if(i>0) sb.append(",");
			sb.append(jObj.toString());
			if(i>0 && (i%1000)==0){
				out.print(sb.toString());
				out.flush();
				sb.setLength(0);
			}
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		
		if(!"json".equals(itemType)) out.print("] ]]></json>");
		
		if(!"json".equals(itemType)) out.println("</items>");
	}
}

	private void docFileList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception {

		List<AttachBean> itemList = (List) req.getAttribute("itemList");
		
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				AttachBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", 		i);
				jObj.addProperty("file_nm", 		CommonUtil.isNull(bean.getFile_nm()));
				jObj.addProperty("recevie_dir", 	CommonUtil.isNull(bean.getRecevie_dir()));
				jObj.addProperty("recevie_cd", 		CommonUtil.isNull(bean.getRecevie_cd()));
				jObj.addProperty("detect_cnt", 		CommonUtil.isNull(bean.getDetect_cnt()));
				jObj.addProperty("file_result", 	CommonUtil.isNull(bean.getFile_result()));
				jObj.addProperty("file_seq", 		CommonUtil.isNull(bean.getFile_seq()));
				jObj.addProperty("source_svr", 		CommonUtil.isNull(bean.getSend_cd()));
				jObj.addProperty("receive_svr", 	CommonUtil.isNull(bean.getRecevie_cd()));
				jObj.addProperty("user_id", 		CommonUtil.isNull(bean.getUser_id()));
				jObj.addProperty("send_def_dir", 	CommonUtil.isNull(bean.getSend_def_dir()));
				jObj.addProperty("send_cd", 		CommonUtil.isNull(bean.getSend_cd()));

				if (i > 0) {
					sb.append(",");
				}
				sb.append(jObj.toString());
				
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void docJobErrList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("doc_cd", CommonUtil.isNull(bean.getDoc_cd()));

				jObj.addProperty("order_ymd", bean.getOrder_ymd());
				jObj.addProperty("job_id", bean.getJob_id());
				jObj.addProperty("log_seq", bean.getLog_seq());

				jObj.addProperty("run_cnt", CommonUtil.isNull(bean.getRun_cnt()));
				jObj.addProperty("log_gb", CommonUtil.isNull(bean.getLog_gb()));
				jObj.addProperty("log_gb_nm", CommonUtil.getMessage("JOB.LOG.GB." + bean.getLog_gb()));

				jObj.addProperty("err_act", CommonUtil.isNull(bean.getErr_act()));

				jObj.addProperty("job_nm", CommonUtil.isNull(bean.getJob_nm()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void jobVerHisList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("udt_gb_nm", CommonUtil.getMessage("JOB.UDT.GB." + bean.getUdt_gb()));

				jObj.addProperty("job_id", bean.getJob_id());
				jObj.addProperty("ver_seq", bean.getVer_seq());
				jObj.addProperty("his_seq", bean.getHis_seq());

				jObj.addProperty("cal_cd", CommonUtil.isNull(bean.getCal_cd()));
				jObj.addProperty("cal_nm", CommonUtil.isNull(bean.getCal_nm()));
				jObj.addProperty("sched_ymd", CommonUtil.isNull(bean.getSched_ymd()));
				jObj.addProperty("sched_time_h", CommonUtil.isNull(bean.getSched_time_h()));
				jObj.addProperty("sched_time_m", CommonUtil.isNull(bean.getSched_time_m()));
				jObj.addProperty("sched_time_to_h", CommonUtil.isNull(bean.getSched_time_to_h()));
				jObj.addProperty("sched_time_to_m", CommonUtil.isNull(bean.getSched_time_to_m()));
				jObj.addProperty("crs_time_h", CommonUtil.isNull(bean.getCrs_time_h()));
				jObj.addProperty("crs_time_m", CommonUtil.isNull(bean.getCrs_time_m()));
				jObj.addProperty("cri_time_h", CommonUtil.isNull(bean.getCri_time_h()));
				jObj.addProperty("cri_time_m", CommonUtil.isNull(bean.getCri_time_m()));
				jObj.addProperty("max_time_sec", CommonUtil.isNull(bean.getMax_time_sec()));

				String sched = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_ymd()))) {
					sched = CommonUtil.getDateFormat(1, CommonUtil.isNull(bean.getSched_ymd()));
				} else {
					sched = CommonUtil.isNull(bean.getCal_nm());
				}
				String sched_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_time_h()))) {
					sched_time = bean.getSched_time_h() + ":" + bean.getSched_time_m();
				}
				String sched_time_to = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_time_to_h()))) {
					sched_time_to = bean.getSched_time_to_h() + ":" + bean.getSched_time_to_m();
				}
				String crs_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))) {
					crs_time = bean.getCrs_time_h() + ":" + bean.getCrs_time_m();
				}
				String cri_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getCri_time_h()))) {
					cri_time = bean.getCri_time_h() + ":" + bean.getCri_time_m();
				}
				String max_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getMax_time_sec()))) {
					max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_sec()));
				}

				jObj.addProperty("sched", sched);
				jObj.addProperty("sched_ymd_nm", CommonUtil.getDateFormat(1, bean.getSched_ymd()));
				jObj.addProperty("sched_time", sched_time);
				jObj.addProperty("sched_time_to", sched_time_to);
				jObj.addProperty("crs_time", crs_time);
				jObj.addProperty("cri_time", cri_time);
				jObj.addProperty("max_time", max_time);

				jObj.addProperty("job_gb", CommonUtil.isNull(bean.getJob_gb()));
				jObj.addProperty("job_gb_nm", CommonUtil.getMessage("JOB.GB." + bean.getJob_gb()));

				jObj.addProperty("cmd", CommonUtil.isNull(bean.getCmd()));
				jObj.addProperty("cmd_param", CommonUtil.isNull(bean.getCmd_param()));
				jObj.addProperty("cmd_path", CommonUtil.isNull(bean.getCmd_path()));
				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_owner", CommonUtil.isNull(bean.getCmd_owner()));

				jObj.addProperty("str_input", CommonUtil.isNull(bean.getStr_input()));
				jObj.addProperty("str_suc", CommonUtil.isNull(bean.getStr_suc()));
				jObj.addProperty("str_err", CommonUtil.isNull(bean.getStr_err()));

				jObj.addProperty("cyclic_yn", CommonUtil.isNull(bean.getCyclic_yn()));
				jObj.addProperty("cyclic_start_gb", CommonUtil.isNull(bean.getCyclic_start_gb()));
				jObj.addProperty("cyclic_min", CommonUtil.isNull(bean.getCyclic_min()));
				jObj.addProperty("cyclic_cnt", CommonUtil.isNull(bean.getCyclic_cnt()));
				jObj.addProperty("cyclic_stop_ret", CommonUtil.isNull(bean.getCyclic_stop_ret()));

				String cyclic_info = CommonUtil.isNull(bean.getCyclic_yn());
				if ("Y".equals(cyclic_info)) {
					cyclic_info += (" - " + bean.getCyclic_start_gb() + ":" + bean.getCyclic_min() + "m("
							+ bean.getCyclic_cnt() + ")");
					if (!"".equals(CommonUtil.isNull(bean.getCyclic_stop_ret())))
						cyclic_info += (" : " + bean.getCyclic_stop_ret());
				}
				jObj.addProperty("cyclic_info", cyclic_info);

				jObj.addProperty("job_kind", CommonUtil.isNull(bean.getJob_kind()));
				jObj.addProperty("job_work", CommonUtil.isNull(bean.getJob_work()));
				jObj.addProperty("job_work_nm", CommonUtil.isNull(bean.getJob_work_nm()));
				jObj.addProperty("job_grp", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_grp_nm", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_nm", CommonUtil.isNull(bean.getJob_nm()));
				jObj.addProperty("job_desc", CommonUtil.isNull(bean.getJob_desc()));
				jObj.addProperty("err_desc", CommonUtil.isNull(bean.getErr_desc()));
				jObj.addProperty("user_cd", CommonUtil.isNull(bean.getUser_cd()));
				jObj.addProperty("user_nm", CommonUtil.isNull(bean.getUser_nm()));
				jObj.addProperty("dept_nm", CommonUtil.isNull(bean.getDept_nm()));
				jObj.addProperty("duty_nm", CommonUtil.isNull(bean.getDuty_nm()));

				jObj.addProperty("job_class", CommonUtil.isNull(bean.getJob_class()));
				jObj.addProperty("max_wait", CommonUtil.isNull(bean.getMax_wait()));

				jObj.addProperty("udt_date", CommonUtil.getDateFormat(1, bean.getUdt_date()));
				jObj.addProperty("udt_user_cd", CommonUtil.isNull(bean.getUdt_user_cd()));
				jObj.addProperty("udt_user_nm", CommonUtil.isNull(bean.getUdt_user_nm()));
				jObj.addProperty("udt_dept_nm", CommonUtil.isNull(bean.getUdt_dept_nm()));
				jObj.addProperty("udt_duty_nm", CommonUtil.isNull(bean.getUdt_duty_nm()));

				jObj.addProperty("doc_cd", CommonUtil.isNull(bean.getDoc_cd()));
				String doc_state = CommonUtil.isNull(bean.getDoc_state());
				String doc_state_nm = "";
				if (!"".equals(doc_state) && !"00".equals(doc_state))
					doc_state_nm = CommonUtil.getMessage("DOC.STATE." + bean.getDoc_state());
				jObj.addProperty("doc_state", doc_state);
				jObj.addProperty("doc_state_nm", doc_state_nm);
				jObj.addProperty("doc_title", CommonUtil.isNull(bean.getDoc_title()));

				jObj.addProperty("doc_gb", CommonUtil.isNull(bean.getDoc_gb()));
				jObj.addProperty("doc_gb_nm", CommonUtil.getMessage("DOC.GB." + bean.getDoc_gb()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void jobLkVerHisList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("job_id", bean.getJob_id());
				jObj.addProperty("ver_seq", bean.getVer_seq());
				jObj.addProperty("his_seq", bean.getHis_seq());

				jObj.addProperty("in_job_id", bean.getIn_job_id());
				jObj.addProperty("in_ret", bean.getIn_ret());
				jObj.addProperty("in_ret_nm", CommonUtil.getMessage("JOB.IN_RET." + bean.getIn_ret()));
				jObj.addProperty("in_opt", bean.getIn_opt());
				jObj.addProperty("in_opt_nm", CommonUtil.getMessage("JOB.IN_OPT." + bean.getIn_opt()));

				jObj.addProperty("in_order", bean.getIn_order());

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void defJobWorkCntList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("job_kind", bean.getJob_kind());
				jObj.addProperty("job_work", CommonUtil.isNull(bean.getJob_work()));
				jObj.addProperty("job_work_nm", CommonUtil.isNull(bean.getJob_work_nm()));

				jObj.addProperty("cnt_svr", CommonUtil.comma(bean.getCnt_svr()));
				jObj.addProperty("cnt_total", CommonUtil.comma(bean.getCnt_total()));
				jObj.addProperty("cnt_approval_y", CommonUtil.comma(bean.getCnt_approval_y()));
				jObj.addProperty("cnt_approval_n", CommonUtil.comma(bean.getCnt_approval_n()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void actJobWorkCntList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("order_ymd", bean.getOrder_ymd());
				jObj.addProperty("job_kind", bean.getJob_kind());
				jObj.addProperty("job_work", CommonUtil.isNull(bean.getJob_work()));
				jObj.addProperty("job_work_nm", CommonUtil.isNull(bean.getJob_work_nm()));

				jObj.addProperty("cnt_svr", CommonUtil.comma(bean.getCnt_svr()));
				jObj.addProperty("cnt_total", CommonUtil.comma(bean.getCnt_total()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void defJobDocUdt(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("job_id", bean.getJob_id());
				jObj.addProperty("ver_seq", bean.getVer_seq());

				jObj.addProperty("cal_cd", CommonUtil.isNull(bean.getCal_cd()));
				jObj.addProperty("cal_nm", CommonUtil.isNull(bean.getCal_nm()));
				jObj.addProperty("sched_ymd", CommonUtil.isNull(bean.getSched_ymd()));
				jObj.addProperty("sched_time_h", CommonUtil.isNull(bean.getSched_time_h()));
				jObj.addProperty("sched_time_m", CommonUtil.isNull(bean.getSched_time_m()));
				jObj.addProperty("sched_time_to_h", CommonUtil.isNull(bean.getSched_time_to_h()));
				jObj.addProperty("sched_time_to_m", CommonUtil.isNull(bean.getSched_time_to_m()));
				jObj.addProperty("crs_time_h", CommonUtil.isNull(bean.getCrs_time_h()));
				jObj.addProperty("crs_time_m", CommonUtil.isNull(bean.getCrs_time_m()));
				jObj.addProperty("cri_time_h", CommonUtil.isNull(bean.getCri_time_h()));
				jObj.addProperty("cri_time_m", CommonUtil.isNull(bean.getCri_time_m()));
				jObj.addProperty("max_time_sec", CommonUtil.isNull(bean.getMax_time_sec()));

				String sched = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_ymd()))) {
					sched = CommonUtil.getDateFormat(1, CommonUtil.isNull(bean.getSched_ymd()));
				} else {
					sched = CommonUtil.isNull(bean.getCal_nm());
				}
				String sched_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_time_h()))) {
					sched_time = bean.getSched_time_h() + ":" + bean.getSched_time_m();
				}
				String sched_time_to = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_time_to_h()))) {
					sched_time_to = bean.getSched_time_to_h() + ":" + bean.getSched_time_to_m();
				}
				String crs_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))) {
					crs_time = bean.getCrs_time_h() + ":" + bean.getCrs_time_m();
				}
				String cri_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getCri_time_h()))) {
					cri_time = bean.getCri_time_h() + ":" + bean.getCri_time_m();
				}
				String max_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getMax_time_sec()))) {
					max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_sec()));
					String[] aTmp = max_time.split(":");
					jObj.addProperty("max_time_h", aTmp[0]);
					jObj.addProperty("max_time_m", aTmp[1]);
					jObj.addProperty("max_time_s", aTmp[2]);
				}

				jObj.addProperty("sched", sched);
				jObj.addProperty("sched_ymd_nm", CommonUtil.getDateFormat(1, bean.getSched_ymd()));
				jObj.addProperty("sched_time", sched_time);
				jObj.addProperty("sched_time_to", sched_time_to);
				jObj.addProperty("crs_time", crs_time);
				jObj.addProperty("cri_time", cri_time);
				jObj.addProperty("max_time", max_time);

				jObj.addProperty("job_gb", CommonUtil.isNull(bean.getJob_gb()));
				jObj.addProperty("job_gb_nm", CommonUtil.getMessage("JOB.GB." + bean.getJob_gb()));

				jObj.addProperty("cmd", CommonUtil.isNull(bean.getCmd()));
				jObj.addProperty("cmd_param", CommonUtil.isNull(bean.getCmd_param()));
				jObj.addProperty("cmd_path", CommonUtil.isNull(bean.getCmd_path()));
				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_owner", CommonUtil.isNull(bean.getCmd_owner()));

				jObj.addProperty("str_input", CommonUtil.isNull(bean.getStr_input()));
				jObj.addProperty("str_suc", CommonUtil.isNull(bean.getStr_suc()));
				jObj.addProperty("str_err", CommonUtil.isNull(bean.getStr_err()));

				jObj.addProperty("cyclic_yn", CommonUtil.isNull(bean.getCyclic_yn()));
				jObj.addProperty("cyclic_start_gb", CommonUtil.isNull(bean.getCyclic_start_gb()));
				jObj.addProperty("cyclic_min", CommonUtil.isNull(bean.getCyclic_min()));
				jObj.addProperty("cyclic_cnt", CommonUtil.isNull(bean.getCyclic_cnt()));
				jObj.addProperty("cyclic_stop_ret", CommonUtil.isNull(bean.getCyclic_stop_ret()));

				String cyclic_info = CommonUtil.isNull(bean.getCyclic_yn());
				if ("Y".equals(cyclic_info)) {
					cyclic_info += (" - " + bean.getCyclic_start_gb() + ":" + bean.getCyclic_min() + "m("
							+ bean.getCyclic_cnt() + ")");
					if (!"".equals(CommonUtil.isNull(bean.getCyclic_stop_ret())))
						cyclic_info += (" : " + bean.getCyclic_stop_ret());
				}
				jObj.addProperty("cyclic_info", cyclic_info);

				jObj.addProperty("confirm_yn", CommonUtil.isNull(bean.getConfirm_yn()));

				jObj.addProperty("in_job_cnt", CommonUtil.isNull(bean.getIn_job_cnt()));

				jObj.addProperty("svr_grp", CommonUtil.isNull(bean.getSvr_grp()));
				jObj.addProperty("job_kind", CommonUtil.isNull(bean.getJob_kind()));
				jObj.addProperty("job_work", CommonUtil.isNull(bean.getJob_work()));
				jObj.addProperty("job_work_nm", CommonUtil.isNull(bean.getJob_work_nm()));
				jObj.addProperty("job_grp", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_grp_nm", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_nm", CommonUtil.isNull(bean.getJob_nm()));
				jObj.addProperty("job_desc", CommonUtil.isNull(bean.getJob_desc()));
				jObj.addProperty("err_desc", CommonUtil.isNull(bean.getErr_desc()));

				jObj.addProperty("job_class", CommonUtil.isNull(bean.getJob_class()));
				jObj.addProperty("max_wait", CommonUtil.isNull(bean.getMax_wait()));

				jObj.addProperty("user_cd", CommonUtil.isNull(bean.getUser_cd()));
				jObj.addProperty("user_nm", CommonUtil.isNull(bean.getUser_nm()));
				jObj.addProperty("dept_nm", CommonUtil.isNull(bean.getDept_nm()));
				jObj.addProperty("duty_nm", CommonUtil.isNull(bean.getDuty_nm()));

				String ctm_cond_nm 			= CommonUtil.isNull(bean.getCtm_cond_nm());
				String ctm_data_center 		= "";
				String ctm_data_center_nm	= "";
				String ctm_cond 			= ctm_cond_nm;
				if(ctm_cond_nm.indexOf(",") > 0) {
					ctm_data_center = ctm_cond_nm.split(",")[0];
					ctm_cond 		= ctm_cond_nm.split(",")[1];
					ctm_data_center_nm = CommonUtil.getMessage("CTM.NM." + ctm_data_center.toUpperCase());
					ctm_cond_nm = "[" + ctm_data_center_nm + "]" + ctm_cond;
				}
				
				jObj.addProperty("ctm_data_center", 	ctm_data_center);
				jObj.addProperty("ctm_data_center_nm", 	ctm_data_center_nm);
				jObj.addProperty("ctm_cond", 			ctm_cond);
				jObj.addProperty("ctm_cond_nm", 		ctm_cond_nm);
// 				jObj.addProperty("ctm_cond_nm", CommonUtil.isNull(bean.getCtm_cond_nm()));

				jObj.addProperty("group_cd", CommonUtil.isNull(bean.getGroup_cd()));
				jObj.addProperty("group_nm", CommonUtil.isNull(bean.getGroup_nm()));
				jObj.addProperty("business_group_cd", CommonUtil.isNull(bean.getBusiness_group_cd()));
				jObj.addProperty("user_group_cd", CommonUtil.isNull(bean.getUser_group_cd()));
				
				jObj.addProperty("user_cd_1", "");
				jObj.addProperty("user_cd_2", "");
				jObj.addProperty("user_cd_3", "");
				jObj.addProperty("cmd_node_user_cd", "");
				jObj.addProperty("job_work_user_cd", "");
				jObj.addProperty("doc_cd", "");
				jObj.addProperty("doc_state", "");

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}
	
	private void defJobUdt(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) { 
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("job_id", bean.getJob_id());
				jObj.addProperty("udt_job_id", bean.getUdt_job_id());
				jObj.addProperty("doc_state", bean.getDoc_state());  
				
				jObj.addProperty("ver_seq", bean.getVer_seq());

				jObj.addProperty("cal_cd", CommonUtil.isNull(bean.getCal_cd()));
				jObj.addProperty("cal_nm", CommonUtil.isNull(bean.getCal_nm()));
				jObj.addProperty("sched_ymd", CommonUtil.isNull(bean.getSched_ymd()));
				jObj.addProperty("sched_time_h", CommonUtil.isNull(bean.getSched_time_h()));
				jObj.addProperty("sched_time_m", CommonUtil.isNull(bean.getSched_time_m()));
				jObj.addProperty("sched_time_to_h", CommonUtil.isNull(bean.getSched_time_to_h()));
				jObj.addProperty("sched_time_to_m", CommonUtil.isNull(bean.getSched_time_to_m()));
				jObj.addProperty("crs_time_h", CommonUtil.isNull(bean.getCrs_time_h()));
				jObj.addProperty("crs_time_m", CommonUtil.isNull(bean.getCrs_time_m()));
				jObj.addProperty("cri_time_h", CommonUtil.isNull(bean.getCri_time_h()));
				jObj.addProperty("cri_time_m", CommonUtil.isNull(bean.getCri_time_m()));
				jObj.addProperty("max_time_sec", CommonUtil.isNull(bean.getMax_time_sec()));

				String sched = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_ymd()))) {
					sched = CommonUtil.getDateFormat(1, CommonUtil.isNull(bean.getSched_ymd()));
				} else {
					sched = CommonUtil.isNull(bean.getCal_nm());
				}
				String sched_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_time_h()))) {
					sched_time = bean.getSched_time_h() + ":" + bean.getSched_time_m();
				}
				String sched_time_to = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_time_to_h()))) {
					sched_time_to = bean.getSched_time_to_h() + ":" + bean.getSched_time_to_m();
				}
				String crs_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))) {
					crs_time = bean.getCrs_time_h() + ":" + bean.getCrs_time_m();
				}
				String cri_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getCri_time_h()))) {
					cri_time = bean.getCri_time_h() + ":" + bean.getCri_time_m();
				}
				String max_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getMax_time_sec()))) {
					max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_sec()));
					String[] aTmp = max_time.split(":");
					jObj.addProperty("max_time_h", aTmp[0]);
					jObj.addProperty("max_time_m", aTmp[1]);
					jObj.addProperty("max_time_s", aTmp[2]);
				}

				jObj.addProperty("sched", sched);
				jObj.addProperty("sched_ymd_nm", CommonUtil.getDateFormat(1, bean.getSched_ymd()));
				jObj.addProperty("sched_time", sched_time);
				jObj.addProperty("sched_time_to", sched_time_to);
				jObj.addProperty("crs_time", crs_time);
				jObj.addProperty("cri_time", cri_time);
				jObj.addProperty("max_time", max_time);

				jObj.addProperty("job_gb", CommonUtil.isNull(bean.getJob_gb()));
				jObj.addProperty("job_gb_nm", CommonUtil.getMessage("JOB.GB." + bean.getJob_gb()));

				jObj.addProperty("cmd", CommonUtil.isNull(bean.getCmd()));
				jObj.addProperty("cmd_param", CommonUtil.isNull(bean.getCmd_param()));
				jObj.addProperty("cmd_path", CommonUtil.isNull(bean.getCmd_path()));
				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_owner", CommonUtil.isNull(bean.getCmd_owner()));

				jObj.addProperty("str_input", CommonUtil.isNull(bean.getStr_input()));
				jObj.addProperty("str_suc", CommonUtil.isNull(bean.getStr_suc()));
				jObj.addProperty("str_err", CommonUtil.isNull(bean.getStr_err()));

				jObj.addProperty("cyclic_yn", CommonUtil.isNull(bean.getCyclic_yn()));
				jObj.addProperty("cyclic_start_gb", CommonUtil.isNull(bean.getCyclic_start_gb()));
				jObj.addProperty("cyclic_min", CommonUtil.isNull(bean.getCyclic_min()));
				jObj.addProperty("cyclic_cnt", CommonUtil.isNull(bean.getCyclic_cnt()));
				jObj.addProperty("cyclic_stop_ret", CommonUtil.isNull(bean.getCyclic_stop_ret()));

				String cyclic_info = CommonUtil.isNull(bean.getCyclic_yn());
				if ("Y".equals(cyclic_info)) {
					cyclic_info += (" - " + bean.getCyclic_start_gb() + ":" + bean.getCyclic_min() + "m("
							+ bean.getCyclic_cnt() + ")");
					if (!"".equals(CommonUtil.isNull(bean.getCyclic_stop_ret())))
						cyclic_info += (" : " + bean.getCyclic_stop_ret());
				}
				jObj.addProperty("cyclic_info", cyclic_info);

				jObj.addProperty("confirm_yn", CommonUtil.isNull(bean.getConfirm_yn()));
				
				jObj.addProperty("in_job_cnt", CommonUtil.isNull(bean.getIn_job_cnt()));

				jObj.addProperty("svr_grp", CommonUtil.isNull(bean.getSvr_grp()));
				jObj.addProperty("job_kind", CommonUtil.isNull(bean.getJob_kind()));
				jObj.addProperty("job_work", CommonUtil.isNull(bean.getJob_work()));
				jObj.addProperty("job_work_nm", CommonUtil.isNull(bean.getJob_work_nm()));
				jObj.addProperty("job_grp", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_grp_nm", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_nm", CommonUtil.isNull(bean.getJob_nm()));
				jObj.addProperty("job_desc", CommonUtil.isNull(bean.getJob_desc()));
				jObj.addProperty("err_desc", CommonUtil.isNull(bean.getErr_desc()));

				jObj.addProperty("job_class", CommonUtil.isNull(bean.getJob_class()));
				jObj.addProperty("max_wait", CommonUtil.isNull(bean.getMax_wait()));

				jObj.addProperty("user_cd", CommonUtil.isNull(bean.getUser_cd()));
				jObj.addProperty("user_nm", CommonUtil.isNull(bean.getUser_nm()));
				jObj.addProperty("dept_nm", CommonUtil.isNull(bean.getDept_nm()));
				jObj.addProperty("duty_nm", CommonUtil.isNull(bean.getDuty_nm()));

				String ctm_cond_nm 			= CommonUtil.isNull(bean.getCtm_cond_nm());
				String ctm_data_center 		= "";
				String ctm_data_center_nm	= "";
				String ctm_cond 			= ctm_cond_nm;
				if(ctm_cond_nm.indexOf(",") > 0) {
					ctm_data_center = ctm_cond_nm.split(",")[0];
					ctm_cond 		= ctm_cond_nm.split(",")[1];
					ctm_data_center_nm = CommonUtil.getMessage("CTM.NM." + ctm_data_center.toUpperCase());
					ctm_cond_nm = "[" + ctm_data_center_nm + "]" + ctm_cond;
				}
				
				jObj.addProperty("ctm_data_center", 	ctm_data_center);
				jObj.addProperty("ctm_data_center_nm", 	ctm_data_center_nm);
				jObj.addProperty("ctm_cond", 			ctm_cond);
				jObj.addProperty("ctm_cond_nm", 		ctm_cond_nm);
// 				jObj.addProperty("ctm_cond_nm", CommonUtil.isNull(bean.getCtm_cond_nm()));

				jObj.addProperty("group_cd", CommonUtil.isNull(bean.getGroup_cd()));
				jObj.addProperty("group_nm", CommonUtil.isNull(bean.getGroup_nm()));
				jObj.addProperty("business_group_cd", CommonUtil.isNull(bean.getBusiness_group_cd()));
				jObj.addProperty("user_group_cd", CommonUtil.isNull(bean.getUser_group_cd()));
				
				jObj.addProperty("user_cd_1", "");
				jObj.addProperty("user_cd_2", "");
				jObj.addProperty("user_cd_3", "");
				jObj.addProperty("cmd_node_user_cd", "");
				jObj.addProperty("job_work_user_cd", "");
				jObj.addProperty("doc_cd", "");
				
				jObj.addProperty("ins_date", CommonUtil.getDateFormat(1, bean.getIns_date()));
				jObj.addProperty("udt_date", CommonUtil.getDateFormat(1, bean.getUdt_date()));
				jObj.addProperty("order_date", CommonUtil.getDateFormat(1, bean.getOrder_date()));
				jObj.addProperty("avg_sec", "");
				jObj.addProperty("avg_sec_nm", "");
				if (!"".equals(CommonUtil.isNull(bean.getAvg_sec()))) {
					jObj.addProperty("avg_sec", bean.getAvg_sec());
					jObj.addProperty("avg_sec_nm", CommonUtil.getTimeFormat(Integer.parseInt(bean.getAvg_sec())));
				}
				
				jObj.addProperty("doc_cd", CommonUtil.isNull(bean.getDoc_cd()));
				String doc_state = CommonUtil.isNull(bean.getDoc_state());
				String doc_state_nm = "";
				
				if (!"".equals(doc_state) && !"00".equals(doc_state))
					doc_state_nm = CommonUtil.getMessage("DOC.STATE." + bean.getDoc_state());
				
				jObj.addProperty("doc_state", doc_state);
				jObj.addProperty("doc_state_nm", doc_state_nm);
				jObj.addProperty("doc_title", CommonUtil.isNull(bean.getDoc_title()));
				jObj.addProperty("success_sms_yn", CommonUtil.isNull(bean.getSuccess_sms_yn()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}
	
	private void defDocJobUdt(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) { 
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("job_id", bean.getJob_id());
				jObj.addProperty("udt_job_id", bean.getUdt_job_id());
				jObj.addProperty("doc_state", bean.getDoc_state());  
				
				jObj.addProperty("ver_seq", bean.getVer_seq());

				jObj.addProperty("cal_cd", CommonUtil.isNull(bean.getCal_cd()));
				jObj.addProperty("cal_nm", CommonUtil.isNull(bean.getCal_nm()));
				jObj.addProperty("sched_ymd", CommonUtil.isNull(bean.getSched_ymd()));
				jObj.addProperty("sched_time_h", CommonUtil.isNull(bean.getSched_time_h()));
				jObj.addProperty("sched_time_m", CommonUtil.isNull(bean.getSched_time_m()));
				jObj.addProperty("sched_time_to_h", CommonUtil.isNull(bean.getSched_time_to_h()));
				jObj.addProperty("sched_time_to_m", CommonUtil.isNull(bean.getSched_time_to_m()));
				jObj.addProperty("crs_time_h", CommonUtil.isNull(bean.getCrs_time_h()));
				jObj.addProperty("crs_time_m", CommonUtil.isNull(bean.getCrs_time_m()));
				jObj.addProperty("cri_time_h", CommonUtil.isNull(bean.getCri_time_h()));
				jObj.addProperty("cri_time_m", CommonUtil.isNull(bean.getCri_time_m()));
				jObj.addProperty("max_time_sec", CommonUtil.isNull(bean.getMax_time_sec()));

				String sched = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_ymd()))) {
					sched = CommonUtil.getDateFormat(1, CommonUtil.isNull(bean.getSched_ymd()));
				} else {
					sched = CommonUtil.isNull(bean.getCal_nm());
				}
				String sched_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_time_h()))) {
					sched_time = bean.getSched_time_h() + ":" + bean.getSched_time_m();
				}
				String sched_time_to = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_time_to_h()))) {
					sched_time_to = bean.getSched_time_to_h() + ":" + bean.getSched_time_to_m();
				}
				String crs_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))) {
					crs_time = bean.getCrs_time_h() + ":" + bean.getCrs_time_m();
				}
				String cri_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getCri_time_h()))) {
					cri_time = bean.getCri_time_h() + ":" + bean.getCri_time_m();
				}
				String max_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getMax_time_sec()))) {
					max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_sec()));
					String[] aTmp = max_time.split(":");
					jObj.addProperty("max_time_h", aTmp[0]);
					jObj.addProperty("max_time_m", aTmp[1]);
					jObj.addProperty("max_time_s", aTmp[2]);
				}

				jObj.addProperty("sched", sched);
				jObj.addProperty("sched_ymd_nm", CommonUtil.getDateFormat(1, bean.getSched_ymd()));
				jObj.addProperty("sched_time", sched_time);
				jObj.addProperty("sched_time_to", sched_time_to);
				jObj.addProperty("crs_time", crs_time);
				jObj.addProperty("cri_time", cri_time);
				jObj.addProperty("max_time", max_time);

				jObj.addProperty("job_gb", CommonUtil.isNull(bean.getJob_gb()));
				jObj.addProperty("job_gb_nm", CommonUtil.getMessage("JOB.GB." + bean.getJob_gb()));

				jObj.addProperty("cmd", CommonUtil.isNull(bean.getCmd()));
				jObj.addProperty("cmd_param", CommonUtil.isNull(bean.getCmd_param()));
				jObj.addProperty("cmd_path", CommonUtil.isNull(bean.getCmd_path()));
				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_owner", CommonUtil.isNull(bean.getCmd_owner()));

				jObj.addProperty("str_input", CommonUtil.isNull(bean.getStr_input()));
				jObj.addProperty("str_suc", CommonUtil.isNull(bean.getStr_suc()));
				jObj.addProperty("str_err", CommonUtil.isNull(bean.getStr_err()));

				jObj.addProperty("cyclic_yn", CommonUtil.isNull(bean.getCyclic_yn()));
				jObj.addProperty("cyclic_start_gb", CommonUtil.isNull(bean.getCyclic_start_gb()));
				jObj.addProperty("cyclic_min", CommonUtil.isNull(bean.getCyclic_min()));
				jObj.addProperty("cyclic_cnt", CommonUtil.isNull(bean.getCyclic_cnt()));
				jObj.addProperty("cyclic_stop_ret", CommonUtil.isNull(bean.getCyclic_stop_ret()));

				String cyclic_info = CommonUtil.isNull(bean.getCyclic_yn());
				if ("Y".equals(cyclic_info)) {
					cyclic_info += (" - " + bean.getCyclic_start_gb() + ":" + bean.getCyclic_min() + "m("
							+ bean.getCyclic_cnt() + ")");
					if (!"".equals(CommonUtil.isNull(bean.getCyclic_stop_ret())))
						cyclic_info += (" : " + bean.getCyclic_stop_ret());
				}
				jObj.addProperty("cyclic_info", cyclic_info);

				jObj.addProperty("confirm_yn", CommonUtil.isNull(bean.getConfirm_yn()));
				
				jObj.addProperty("in_job_cnt", CommonUtil.isNull(bean.getIn_job_cnt()));

				jObj.addProperty("svr_grp", CommonUtil.isNull(bean.getSvr_grp()));
				jObj.addProperty("job_kind", CommonUtil.isNull(bean.getJob_kind()));
				jObj.addProperty("job_work", CommonUtil.isNull(bean.getJob_work()));
				jObj.addProperty("job_work_nm", CommonUtil.isNull(bean.getJob_work_nm()));
				jObj.addProperty("job_grp", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_grp_nm", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_nm", CommonUtil.isNull(bean.getJob_nm()));
				jObj.addProperty("job_desc", CommonUtil.isNull(bean.getJob_desc()));
				jObj.addProperty("err_desc", CommonUtil.isNull(bean.getErr_desc()));

				jObj.addProperty("job_class", CommonUtil.isNull(bean.getJob_class()));
				jObj.addProperty("max_wait", CommonUtil.isNull(bean.getMax_wait()));

				jObj.addProperty("user_cd", CommonUtil.isNull(bean.getUser_cd()));
				jObj.addProperty("user_nm", CommonUtil.isNull(bean.getUser_nm()));
				jObj.addProperty("dept_nm", CommonUtil.isNull(bean.getDept_nm()));
				jObj.addProperty("duty_nm", CommonUtil.isNull(bean.getDuty_nm()));

				String ctm_cond_nm 			= CommonUtil.isNull(bean.getCtm_cond_nm());
				String ctm_data_center 		= "";
				String ctm_data_center_nm	= "";
				String ctm_cond 			= ctm_cond_nm;
				if(ctm_cond_nm.indexOf(",") > 0) {
					ctm_data_center = ctm_cond_nm.split(",")[0];
					ctm_cond 		= ctm_cond_nm.split(",")[1];
					ctm_data_center_nm = CommonUtil.getMessage("CTM.NM." + ctm_data_center.toUpperCase());
					ctm_cond_nm = "[" + ctm_data_center_nm + "]" + ctm_cond;
				}
				
				jObj.addProperty("ctm_data_center", 	ctm_data_center);
				jObj.addProperty("ctm_data_center_nm", 	ctm_data_center_nm);
				jObj.addProperty("ctm_cond", 			ctm_cond);
				jObj.addProperty("ctm_cond_nm", 		ctm_cond_nm);
// 				jObj.addProperty("ctm_cond_nm", CommonUtil.isNull(bean.getCtm_cond_nm()));

				jObj.addProperty("group_cd", CommonUtil.isNull(bean.getGroup_cd()));
				jObj.addProperty("group_nm", CommonUtil.isNull(bean.getGroup_nm()));
				jObj.addProperty("business_group_cd", CommonUtil.isNull(bean.getBusiness_group_cd()));
				jObj.addProperty("user_group_cd", CommonUtil.isNull(bean.getUser_group_cd()));
				
				jObj.addProperty("user_cd_1", "");
				jObj.addProperty("user_cd_2", "");
				jObj.addProperty("user_cd_3", "");
				jObj.addProperty("cmd_node_user_cd", "");
				jObj.addProperty("job_work_user_cd", "");
				jObj.addProperty("doc_cd", "");
				
				jObj.addProperty("ins_date", CommonUtil.getDateFormat(1, bean.getIns_date()));
				jObj.addProperty("udt_date", CommonUtil.getDateFormat(1, bean.getUdt_date()));
				jObj.addProperty("order_date", CommonUtil.getDateFormat(1, bean.getOrder_date()));
				jObj.addProperty("avg_sec", "");
				jObj.addProperty("avg_sec_nm", "");
				if (!"".equals(CommonUtil.isNull(bean.getAvg_sec()))) {
					jObj.addProperty("avg_sec", bean.getAvg_sec());
					jObj.addProperty("avg_sec_nm", CommonUtil.getTimeFormat(Integer.parseInt(bean.getAvg_sec())));
				}
				
				jObj.addProperty("doc_cd", CommonUtil.isNull(bean.getDoc_cd()));
				String doc_state = CommonUtil.isNull(bean.getDoc_state());
				String doc_state_nm = "";
				
				if (!"".equals(doc_state) && !"00".equals(doc_state))
					doc_state_nm = CommonUtil.getMessage("DOC.STATE." + bean.getDoc_state());
				
				jObj.addProperty("doc_state", doc_state);
				jObj.addProperty("doc_state_nm", doc_state_nm);
				jObj.addProperty("doc_title", CommonUtil.isNull(bean.getDoc_title()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void defJobDocLkUdt(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("job_id", bean.getJob_id());
				jObj.addProperty("in_job_id", bean.getIn_job_id());
				jObj.addProperty("in_ret", bean.getIn_ret());
				jObj.addProperty("in_ret_nm", CommonUtil.getMessage("JOB.IN_RET." + bean.getIn_ret()));
				jObj.addProperty("in_opt", bean.getIn_opt());
				jObj.addProperty("in_opt_nm", CommonUtil.getMessage("JOB.IN_OPT." + bean.getIn_opt()));

				jObj.addProperty("in_order", bean.getIn_order());

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}
	
	private void defJobUdtLk(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("job_id", bean.getJob_id());
				jObj.addProperty("in_job_id", bean.getIn_job_id());
				
				
				String in_job_id 			= CommonUtil.isNull(bean.getIn_job_id());
				String in_data_center 		= "";
				String in_data_center_nm	= "";
				String in_job_id_nm			= in_job_id;
				if(in_job_id.indexOf(",") > 0) {
					in_data_center		= in_job_id.split(",")[0];
					in_job_id_nm		= in_job_id.split(",")[1];
					in_data_center_nm	= CommonUtil.getMessage("CTM.NM." + in_data_center.toUpperCase());
					in_job_id_nm		= "[" + in_data_center_nm + "]" + in_job_id_nm;
				}
				 
				jObj.addProperty("in_job_id_nm", in_job_id_nm);
				jObj.addProperty("in_ret", bean.getIn_ret());
				jObj.addProperty("in_ret_nm", CommonUtil.getMessage("JOB.IN_RET." + bean.getIn_ret()));
				jObj.addProperty("in_opt", bean.getIn_opt());
				jObj.addProperty("in_opt_nm", CommonUtil.getMessage("JOB.IN_OPT." + bean.getIn_opt()));

				jObj.addProperty("in_order", bean.getIn_order());

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}
	
	private void defJobList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("job_id", bean.getJob_id());
				
// 				String job_status = bean.getJob_status(); 
// 				if(!job_status.isEmpty() || !job_status.equals(""))   
// 				jObj.addProperty("job_status", CommonUtil.getMessage("JOB.STATUS.GB." + bean.getJob_status()));
				jObj.addProperty("ver_seq", bean.getVer_seq()); 

				jObj.addProperty("cal_cd", CommonUtil.isNull(bean.getCal_cd()));
				jObj.addProperty("cal_nm", CommonUtil.isNull(bean.getCal_nm()));
				jObj.addProperty("sched_ymd", CommonUtil.isNull(bean.getSched_ymd()));
				jObj.addProperty("sched_time_h", CommonUtil.isNull(bean.getSched_time_h()));
				jObj.addProperty("sched_time_m", CommonUtil.isNull(bean.getSched_time_m()));
				jObj.addProperty("sched_time_to_h", CommonUtil.isNull(bean.getSched_time_to_h()));
				jObj.addProperty("sched_time_to_m", CommonUtil.isNull(bean.getSched_time_to_m()));
				jObj.addProperty("crs_time_h", CommonUtil.isNull(bean.getCrs_time_h()));
				jObj.addProperty("crs_time_m", CommonUtil.isNull(bean.getCrs_time_m()));
				jObj.addProperty("cri_time_h", CommonUtil.isNull(bean.getCri_time_h()));
				jObj.addProperty("cri_time_m", CommonUtil.isNull(bean.getCri_time_m()));
				jObj.addProperty("max_time_sec", CommonUtil.isNull(bean.getMax_time_sec()));

				String sched = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_ymd()))) {
					sched = CommonUtil.getDateFormat(1, CommonUtil.isNull(bean.getSched_ymd()));
				} else {
					sched = CommonUtil.isNull(bean.getCal_nm());
				}
				String sched_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_time_h()))) {
					sched_time = bean.getSched_time_h() + ":" + bean.getSched_time_m();
				}
				String sched_time_to = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_time_to_h()))) {
					sched_time_to = bean.getSched_time_to_h() + ":" + bean.getSched_time_to_m();
				}
				String crs_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))) {
					crs_time = bean.getCrs_time_h() + ":" + bean.getCrs_time_m();
				}
				String cri_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getCri_time_h()))) {
					cri_time = bean.getCri_time_h() + ":" + bean.getCri_time_m();
				}
				String max_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getMax_time_sec()))) {
					max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_sec()));
					String[] aTmp = max_time.split(":");
					jObj.addProperty("max_time_h", aTmp[0]);
					jObj.addProperty("max_time_m", aTmp[1]);
					jObj.addProperty("max_time_s", aTmp[2]);
				}

				jObj.addProperty("sched", sched);
				jObj.addProperty("sched_ymd_nm", CommonUtil.getDateFormat(1, bean.getSched_ymd()));
				jObj.addProperty("sched_time", sched_time);
				jObj.addProperty("sched_time_to", sched_time_to);
				jObj.addProperty("crs_time", crs_time);
				jObj.addProperty("cri_time", cri_time);
				jObj.addProperty("max_time", max_time);

				jObj.addProperty("job_gb", CommonUtil.isNull(bean.getJob_gb()));
				jObj.addProperty("job_gb_nm", CommonUtil.getMessage("JOB.GB." + bean.getJob_gb()));
				
				String pathCmd = "";
				if(!"".equals(CommonUtil.isNull(bean.getCmd_path()))){
					pathCmd = CommonUtil.isNull(bean.getCmd_path());
					jObj.addProperty("pathCmd", pathCmd + CommonUtil.isNull(bean.getCmd()));
				}else{
					jObj.addProperty("pathCmd", CommonUtil.isNull(bean.getCmd()));
				}
				
				jObj.addProperty("cmd", CommonUtil.isNull(bean.getCmd()));
				jObj.addProperty("cmd_param", CommonUtil.isNull(bean.getCmd_param()));
				jObj.addProperty("cmd_path", CommonUtil.isNull(bean.getCmd_path()));
				
				String cmd_node = "";
				if(CommonUtil.isNull(bean.getUse_yn()).equals("N")){
					cmd_node = "<span style='color:red'>" + CommonUtil.isNull(bean.getCmd_node()) + "</span>"; 
				}else{
					cmd_node = CommonUtil.isNull(bean.getCmd_node());
				}
				
				jObj.addProperty("cmd_node", cmd_node);
				jObj.addProperty("cmd_owner", CommonUtil.isNull(bean.getCmd_owner()));
				jObj.addProperty("cmd_node_user_cd", CommonUtil.isNull(bean.getCmd_node_user_cd()));

				jObj.addProperty("str_input", CommonUtil.isNull(bean.getStr_input()));
				jObj.addProperty("str_suc", CommonUtil.isNull(bean.getStr_suc()));
				jObj.addProperty("str_err", CommonUtil.isNull(bean.getStr_err()));

				jObj.addProperty("cyclic_yn", CommonUtil.isNull(bean.getCyclic_yn()));
				jObj.addProperty("cyclic_start_gb", CommonUtil.isNull(bean.getCyclic_start_gb()));
				jObj.addProperty("cyclic_min", CommonUtil.isNull(bean.getCyclic_min()));
				jObj.addProperty("cyclic_cnt", CommonUtil.isNull(bean.getCyclic_cnt()));
				jObj.addProperty("cyclic_stop_ret", CommonUtil.isNull(bean.getCyclic_stop_ret()));

				String cyclic_info = CommonUtil.isNull(bean.getCyclic_yn());
				if ("Y".equals(cyclic_info)) {
					cyclic_info += (" - " + bean.getCyclic_start_gb() + ":" + bean.getCyclic_min() + "m("
							+ bean.getCyclic_cnt() + ")");
					if (!"".equals(CommonUtil.isNull(bean.getCyclic_stop_ret())))
						cyclic_info += (" : " + bean.getCyclic_stop_ret());
				}
				jObj.addProperty("cyclic_info", cyclic_info);

				jObj.addProperty("confirm_yn", CommonUtil.isNull(bean.getConfirm_yn()));

				jObj.addProperty("in_job_cnt", CommonUtil.isNull(bean.getIn_job_cnt()));
				jObj.addProperty("out_job_cnt", CommonUtil.isNull(bean.getOut_job_cnt(), "0"));

				jObj.addProperty("svr_grp", CommonUtil.isNull(bean.getSvr_grp()));
				jObj.addProperty("job_kind", CommonUtil.isNull(bean.getJob_kind()));
				jObj.addProperty("job_work", CommonUtil.isNull(bean.getJob_work()));
				jObj.addProperty("job_work_nm", CommonUtil.isNull(bean.getJob_work_nm()));
				jObj.addProperty("job_work_user_cd", CommonUtil.isNull(bean.getJob_work_user_cd()));
				jObj.addProperty("job_work_user_cd_1", CommonUtil.isNull(bean.getJob_work_user_cd_1()));
				jObj.addProperty("job_work_user_cd_2", CommonUtil.isNull(bean.getJob_work_user_cd_2()));
				jObj.addProperty("job_work_user_cd_3", CommonUtil.isNull(bean.getJob_work_user_cd_3()));
				jObj.addProperty("job_grp", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_grp_nm", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_nm", CommonUtil.isNull(bean.getJob_nm()));
				jObj.addProperty("job_desc", CommonUtil.isNull(bean.getJob_desc()));
				jObj.addProperty("err_desc", CommonUtil.isNull(bean.getErr_desc()));

				jObj.addProperty("job_class", CommonUtil.isNull(bean.getJob_class()));
				jObj.addProperty("max_wait", CommonUtil.isNull(bean.getMax_wait()));

				jObj.addProperty("user_cd", CommonUtil.isNull(bean.getUser_cd()));
				jObj.addProperty("user_nm", CommonUtil.isNull(bean.getUser_nm()));
				jObj.addProperty("dept_nm", CommonUtil.isNull(bean.getDept_nm()));
				jObj.addProperty("duty_nm", CommonUtil.isNull(bean.getDuty_nm()));
				jObj.addProperty("sms_yn", CommonUtil.isNull(bean.getSms_yn()));
				jObj.addProperty("email_yn", CommonUtil.isNull(bean.getEmail_yn()));
				jObj.addProperty("msg_yn", CommonUtil.isNull(bean.getMsg_yn()));

				jObj.addProperty("user_cd_1", CommonUtil.isNull(bean.getUser_cd_1()));
				jObj.addProperty("user_nm_1", CommonUtil.isNull(bean.getUser_nm_1()));
				jObj.addProperty("dept_nm_1", CommonUtil.isNull(bean.getDept_nm_1()));
				jObj.addProperty("duty_nm_1", CommonUtil.isNull(bean.getDuty_nm_1()));
				jObj.addProperty("sms_yn_1", CommonUtil.isNull(bean.getSms_yn_1()));
				jObj.addProperty("email_yn_1", CommonUtil.isNull(bean.getEmail_yn_1()));
				jObj.addProperty("msg_yn_1", CommonUtil.isNull(bean.getMsg_yn_1()));

				jObj.addProperty("user_cd_2", CommonUtil.isNull(bean.getUser_cd_2()));
				jObj.addProperty("user_nm_2", CommonUtil.isNull(bean.getUser_nm_2()));
				jObj.addProperty("dept_nm_2", CommonUtil.isNull(bean.getDept_nm_2()));
				jObj.addProperty("duty_nm_2", CommonUtil.isNull(bean.getDuty_nm_2()));
				jObj.addProperty("sms_yn_2", CommonUtil.isNull(bean.getSms_yn_2()));
				jObj.addProperty("email_yn_2", CommonUtil.isNull(bean.getEmail_yn_2()));
				jObj.addProperty("msg_yn_2", CommonUtil.isNull(bean.getMsg_yn_2()));

				jObj.addProperty("user_cd_3", CommonUtil.isNull(bean.getUser_cd_3()));
				jObj.addProperty("user_nm_3", CommonUtil.isNull(bean.getUser_nm_3()));
				jObj.addProperty("dept_nm_3", CommonUtil.isNull(bean.getDept_nm_3()));
				jObj.addProperty("duty_nm_3", CommonUtil.isNull(bean.getDuty_nm_3()));
				jObj.addProperty("sms_yn_3", CommonUtil.isNull(bean.getSms_yn_3()));
				jObj.addProperty("email_yn_3", CommonUtil.isNull(bean.getEmail_yn_3()));
				jObj.addProperty("msg_yn_3", CommonUtil.isNull(bean.getMsg_yn_3()));

				jObj.addProperty("dept_nm", CommonUtil.isNull(bean.getManagerDept_nm()));
				jObj.addProperty("dept_cd", CommonUtil.isNull(bean.getManagerDept_cd()));
				jObj.addProperty("user_gb", CommonUtil.isNull(bean.getUser_gb()));
				jObj.addProperty("group_nm", CommonUtil.isNull(bean.getGroup_nm()));
				jObj.addProperty("group_cd", CommonUtil.isNull(bean.getGroup_cd()));
				jObj.addProperty("business_group_cd", CommonUtil.isNull(bean.getBusiness_group_cd()));
				jObj.addProperty("user_group_cd", CommonUtil.isNull(bean.getUser_group_cd()));

				jObj.addProperty("ins_date", CommonUtil.getDateFormat(1, bean.getIns_date()));
				jObj.addProperty("udt_date", CommonUtil.getDateFormat(1, bean.getUdt_date()));

				jObj.addProperty("success_sms_yn", CommonUtil.getDateFormat(1, bean.getSuccess_sms_yn()));

				jObj.addProperty("order_date", CommonUtil.getDateFormat(1, bean.getOrder_date()));

				jObj.addProperty("avg_sec", "");
				jObj.addProperty("avg_sec_nm", "");
				if (!"".equals(CommonUtil.isNull(bean.getAvg_sec()))) {
					jObj.addProperty("avg_sec", bean.getAvg_sec());
					jObj.addProperty("avg_sec_nm", CommonUtil.getTimeFormat(Integer.parseInt(bean.getAvg_sec())));
				}

				jObj.addProperty("doc_cd", CommonUtil.isNull(bean.getDoc_cd()));
				String doc_state = CommonUtil.isNull(bean.getDoc_state());
				String doc_state_nm = ""; 
				String udt_job_id = CommonUtil.isNull(bean.getUdt_job_id());
				 
				if (!"".equals(doc_state) && !"00".equals(doc_state))
					doc_state_nm = CommonUtil.getMessage("DOC.STATE." + bean.getDoc_state());
				
				//결재구분이 승인이고 ws_job_approval_shchk.compare_diff_yn 이 'Y'이면 결재구분명 빨강표시
				if ("02".equals(doc_state) && "Y".equals(CommonUtil.isNull(bean.getCompare_diff_yn())))
					doc_state_nm = "<span style='color:red' title='승인 후 Script 파일 내용에 변경이 있습니다.'>" + doc_state_nm + "</span>"; 
				
				//수정중인 작업이 있다면 결재구분명 파란색으로 표시 
				if (!"".equals(udt_job_id))  
					doc_state_nm = "<span style='color:blue' title='수정중인 작업입니다.'>" + doc_state_nm + "</span>"; 
				
				jObj.addProperty("udt_job_id", udt_job_id);
				jObj.addProperty("udt_user_cd", CommonUtil.isNull(bean.getUdt_user_cd()));
				jObj.addProperty("udt_user_nm", CommonUtil.isNull(bean.getUdt_user_nm()));
				jObj.addProperty("doc_state", doc_state);
				jObj.addProperty("doc_state_nm", doc_state_nm);
				jObj.addProperty("doc_title", CommonUtil.isNull(bean.getDoc_title()));

				jObj.addProperty("doc_gb", CommonUtil.isNull(bean.getDoc_gb()));
				jObj.addProperty("doc_gb_nm", CommonUtil.getMessage("DOC.GB." + bean.getDoc_gb()));

				String ctm_cond_nm 			= CommonUtil.isNull(bean.getCtm_cond_nm());
				String ctm_data_center 		= "";
				String ctm_data_center_nm	= "";
				String ctm_cond 			= ctm_cond_nm;
				if(ctm_cond_nm.indexOf(",") > 0) {
					ctm_data_center = ctm_cond_nm.split(",")[0];
					ctm_cond 		= ctm_cond_nm.split(",")[1];
					ctm_data_center_nm = CommonUtil.getMessage("CTM.NM." + ctm_data_center.toUpperCase());
					ctm_cond_nm = "<div title=\"[" + ctm_data_center_nm + "]" + ctm_cond + "\" > Y </div>";
				}
				jObj.addProperty("ctm_data_center", 	ctm_data_center);
				jObj.addProperty("ctm_data_center_nm", 	ctm_data_center_nm);
				jObj.addProperty("ctm_cond", 			ctm_cond);
				jObj.addProperty("ctm_cond_nm", 		ctm_cond_nm);
// 				jObj.addProperty("ctm_cond_nm", 	CommonUtil.isNull(bean.getCtm_cond_nm()));

				jObj.addProperty("cmd_node_2", CommonUtil.isNull(bean.getCmd_node_2()));

				jObj.addProperty("compare_diff_yn", CommonUtil.isNull(bean.getCompare_diff_yn()));
				jObj.addProperty("c_etc_4_jk",CommonUtil.isNull(bean.getMenu_m_nm()));
				jObj.addProperty("udt_doc_cd",CommonUtil.isNull(bean.getUdt_doc_cd()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void defJobLkList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		String chk_ctmcond_yn 	= CommonUtil.isNull(paramMap.get("chk_ctmcond_yn"));
		String s_ctm_cond_nm 	= CommonUtil.isNull(paramMap.get("s_ctm_cond_nm"));
		
		List<String> ctmCondOutList = null;
		
		// 후행 작업이 CTM
		if( "Y".equals(chk_ctmcond_yn) && !s_ctm_cond_nm.equals("") ) {
			ctmCondOutList = CtmDb.getInstance().outCondDefList(CommonUtil.getMessage("MY.CTM.DATA_CENTER"), s_ctm_cond_nm);
		}
		
		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if( !(null!=itemList && 0<itemList.size()) && !(null!=ctmCondOutList && 0<ctmCondOutList.size()) ){
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if(ctmCondOutList != null) {
				if(!"json".equals(itemType)) out.println("<items cnt='"+(itemList.size()+ctmCondOutList.size())+"' >");
			}else {
				if(!"json".equals(itemType)) out.println("<items cnt='"+(itemList.size())+"' >");
			}

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			// 후행 작업에 CTM이 있을 경우 itemList에 ADD
			if ( ctmCondOutList != null ) {

				for ( int ii = 0; ii < ctmCondOutList.size(); ii++ ) {
					
					JobBean jobbean = new JobBean();
					
					jobbean.setJob_id(ctmCondOutList.get(ii));
					jobbean.setCtm_cond("CTM");
					itemList.add(jobbean);
				}
			}
			
			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				String in_job_id 			= CommonUtil.isNull(bean.getIn_job_id());
				String in_data_center 		= "";
				String in_data_center_nm	= "";
				String in_job_id_nm			= in_job_id;
				String in_cond_nm			= in_job_id;
				if(CommonUtil.isNull(bean.getIn_ret()).equals("C") && in_job_id.indexOf(",") > 0) {
					
					in_data_center	= in_job_id.split(",")[0];
					in_cond_nm		= in_job_id.split(",")[1];
					in_job_id_nm 	= in_cond_nm.replace(CommonUtil.getMessage("CTM.COND.POSTFIX"), "");
					in_job_id		= in_data_center + "," + in_job_id_nm;
					
					Map<String, Object> ctmMap = new HashMap();
					ctmMap.put("s_data_center", in_data_center);
					ctmMap.put("s_job_id", in_job_id_nm);
					List ctmList = CommonUtil.setRowNums(CtmEmDb.getInstance().getDefJobList(ctmMap),null);
					
					jObj.addProperty("job_nm",				"");
					jObj.addProperty("job_grp",				"");
					jObj.addProperty("job_class",			"");
					jObj.addProperty("confirm_yn",			"");
					jObj.addProperty("job_gb_nm",			"");
					jObj.addProperty("cmd_node",			"");
					jObj.addProperty("cmd_owner",			"");
					jObj.addProperty("cmd",					"");
					jObj.addProperty("cyclic_info",			"");
					jObj.addProperty("in_job_cnt",			"");
					jObj.addProperty("sched_time",			"");
					jObj.addProperty("sched_time_to",		"");
					jObj.addProperty("crs_time",			"");
					jObj.addProperty("cri_time",			"");
					jObj.addProperty("max_time",			"");
					jObj.addProperty("sched",				"");
					jObj.addProperty("avg_sec_nm",			"");
					jObj.addProperty("order_date",			"");
					jObj.addProperty("ins_date",			"");
					jObj.addProperty("udt_date",			"");
					jObj.addProperty("group_nm",			"EZJOBS");
					jObj.addProperty("doc_state_nm",		"");
					jObj.addProperty("job_work_nm",			"CTM");
					
					if(ctmList.isEmpty()) {
						jObj.addProperty("in_job_id_chk", "N");
					} else {
						CtmJobBean ctmbean = (CtmJobBean)ctmList.get(0);
						jObj.addProperty("in_job_id_chk", "Y");
						jObj.addProperty("job_nm",				CommonUtil.isNull(ctmbean.getDescription()));
// 						jObj.addProperty("job_grp",				"");
// 						jObj.addProperty("job_class",			"");
						jObj.addProperty("confirm_yn",			CommonUtil.isNull(ctmbean.getConfirm_flag()).equals("1")?"Y":"");
						jObj.addProperty("job_gb_nm",			CommonUtil.isNull(ctmbean.getTask_type()));
						jObj.addProperty("cmd_node",			CommonUtil.isNull(ctmbean.getNode_id()));
						jObj.addProperty("cmd_owner",			CommonUtil.isNull(ctmbean.getOwner()));
						jObj.addProperty("cmd",					CommonUtil.isNull(ctmbean.getCmd_line()));
						jObj.addProperty("cyclic_info",			CommonUtil.isNull(ctmbean.getCyclic()).equals("1")?"Y":"N");
						jObj.addProperty("in_job_cnt",			CommonUtil.isNull(ctmbean.getIn_job_cnt()));
						jObj.addProperty("in_jobs",				CommonUtil.isNull(ctmbean.getIn_key_info()).replace(CommonUtil.getMessage("CTM.COND.POSTFIX"), ""));
						jObj.addProperty("sched_time",			CommonUtil.isNull(ctmbean.getFrom_time()));
// 						jObj.addProperty("sched_time_to",		"");
// 						jObj.addProperty("crs_time",			"");
// 						jObj.addProperty("cri_time",			"");
// 						jObj.addProperty("max_time",			"");
						jObj.addProperty("sched",				CommonUtil.isNull(ctmbean.getDays_cal()));
// 						jObj.addProperty("avg_sec_nm",			"");
// 						jObj.addProperty("order_date",			"");
						jObj.addProperty("ins_date",			CommonUtil.getDateFormat(1, CommonUtil.isNull(ctmbean.getIns_date())));
						jObj.addProperty("udt_date",			CommonUtil.isNull(ctmbean.getUdt_date()));
						jObj.addProperty("in_data_center",		in_data_center);
						
					}
					
					in_data_center_nm	= CommonUtil.getMessage("CTM.NM." + in_data_center.toUpperCase());
					in_job_id_nm		= "[" + in_data_center_nm + "]" + in_job_id_nm;
				}
				
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));
				jObj.addProperty("job_id", CommonUtil.isNull(bean.getJob_id()));
				jObj.addProperty("in_job_id_nm", in_job_id_nm);
				jObj.addProperty("in_job_id", in_job_id);
// 				jObj.addProperty("in_job_id", bean.getIn_job_id());
				
				String job_status = CommonUtil.getMessage("JOB.STATUS.GB." + bean.getJob_status());
				if(job_status.isEmpty() || job_status.equals("")) job_status = "Not Ordered"; 
				jObj.addProperty("job_status", job_status);  
				jObj.addProperty("in_ret", bean.getIn_ret());
				jObj.addProperty("in_ret_nm", CommonUtil.getMessage("JOB.IN_RET." + bean.getIn_ret()));
				jObj.addProperty("in_opt", bean.getIn_opt());
				jObj.addProperty("in_opt_nm", CommonUtil.getMessage("JOB.IN_OPT." + bean.getIn_opt()));

				jObj.addProperty("in_order", bean.getIn_order());

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}
	
	private void defJobLkCtmList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		String data_center	= CommonUtil.isNull(paramMap.get("data_center"));
		String out_job 		= CommonUtil.isNull(paramMap.get("out_job"));
		String in_jobs		= CommonUtil.isNull(paramMap.get("in_jobs"));
		
		Map<String, Object> ctmMap = new HashMap();
		
		ctmMap.put("s_data_center", data_center);
		ctmMap.put("s_job_ids", in_jobs);
		ctmMap.put("s_out_job", out_job.split(",")[1]);
		List<CtmJobBean> itemList = CommonUtil.setRowNums(CtmEmDb.getInstance().getDefJobLkAllList(ctmMap),null);
		
		if( !(null!=itemList && 0<itemList.size()) ){
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if(!"json".equals(itemType)) out.println("<items cnt='"+(itemList.size())+"' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");
			
			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				CtmJobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				if(CommonUtil.isNull(bean.getAct_yn()).equals("N")) {
					jObj.addProperty("in_job_id_chk", "N");
				} else {
					jObj.addProperty("in_job_id_chk", "Y");
				}
				
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));
				jObj.addProperty("job_id", CommonUtil.isNull(bean.getJob_id()));
				
				jObj.addProperty("job_nm",				CommonUtil.isNull(bean.getDescription()));
				jObj.addProperty("job_grp",				"");
				jObj.addProperty("job_class",			"");
				jObj.addProperty("confirm_yn",			CommonUtil.isNull(bean.getConfirm_flag()).equals("1")?"Y":"");
				jObj.addProperty("job_gb_nm",			CommonUtil.isNull(bean.getTask_type()));
				jObj.addProperty("cmd_node",			CommonUtil.isNull(bean.getNode_id()));
				jObj.addProperty("cmd_owner",			CommonUtil.isNull(bean.getOwner()));
				jObj.addProperty("cmd",					CommonUtil.isNull(bean.getCmd_line()));
				jObj.addProperty("cyclic_info",			CommonUtil.isNull(bean.getCyclic()).equals("1")?"Y":"N");
				jObj.addProperty("in_job_cnt",			CommonUtil.isNull(bean.getIn_job_cnt()));
				jObj.addProperty("in_jobs",				CommonUtil.isNull(bean.getIn_key_info()));
				jObj.addProperty("sched_time",			CommonUtil.isNull(bean.getFrom_time()));
				jObj.addProperty("sched_time_to",		"");
				jObj.addProperty("crs_time",			"");
				jObj.addProperty("cri_time",			"");
				jObj.addProperty("max_time",			"");
				jObj.addProperty("sched",				CommonUtil.isNull(bean.getDays_cal()));
				jObj.addProperty("avg_sec_nm",			"");
				jObj.addProperty("order_date",			"");
				jObj.addProperty("ins_date",			CommonUtil.getDateFormat(1, CommonUtil.isNull(bean.getIns_date())));
				jObj.addProperty("udt_date",			CommonUtil.isNull(bean.getUdt_date()));
				jObj.addProperty("group_nm",			"EZJOBS");
				jObj.addProperty("doc_state_nm",		"");
				jObj.addProperty("job_work_nm",			"CTM");
				
				jObj.addProperty("in_job_id",			data_center + "," + CommonUtil.isNull(bean.getIn_key_info()));
				
				String cond_name = CommonUtil.isNull(bean.getCond_name());
				jObj.addProperty("out_job_id",			cond_name);
				
				String job_status = CommonUtil.getMessage("JOB.STATUS.GB." + bean.getJob_status());
				if(job_status.isEmpty() || job_status.equals("")) job_status = "Not Ordered"; 
				jObj.addProperty("job_status", job_status);  
				jObj.addProperty("in_ret", bean.getIn_ret());
				jObj.addProperty("in_ret_nm", CommonUtil.getMessage("JOB.IN_RET." + bean.getIn_ret()));
				jObj.addProperty("in_opt", bean.getIn_opt());
				jObj.addProperty("in_opt_nm", CommonUtil.getMessage("JOB.IN_OPT." + bean.getIn_opt()));

				jObj.addProperty("in_order", bean.getIn_order());

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void actJobList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("svr_grp", CommonUtil.isNull(bean.getSvr_grp()));
				jObj.addProperty("svr_grp_s", CommonUtil.isNull(bean.getSvr_grp_s()));

				jObj.addProperty("order_ymd", bean.getOrder_ymd());
				jObj.addProperty("job_id", bean.getJob_id());
				jObj.addProperty("ver_seq", bean.getVer_seq());

				jObj.addProperty("sched_time_h", CommonUtil.isNull(bean.getSched_time_h()));
				jObj.addProperty("sched_time_m", CommonUtil.isNull(bean.getSched_time_m()));
				jObj.addProperty("sched_time_to_h", CommonUtil.isNull(bean.getSched_time_to_h()));
				jObj.addProperty("sched_time_to_m", CommonUtil.isNull(bean.getSched_time_to_m()));
				jObj.addProperty("crs_time_h", CommonUtil.isNull(bean.getCrs_time_h()));
				jObj.addProperty("crs_time_m", CommonUtil.isNull(bean.getCrs_time_m()));
				jObj.addProperty("cri_time_h", CommonUtil.isNull(bean.getCri_time_h()));
				jObj.addProperty("cri_time_m", CommonUtil.isNull(bean.getCri_time_m()));
				jObj.addProperty("max_time_sec", CommonUtil.isNull(bean.getMax_time_sec()));

				String sched_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_time_h()))) {
					sched_time = bean.getSched_time_h() + ":" + bean.getSched_time_m();
				}
				String sched_time_to = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_time_to_h()))) {
					sched_time_to = bean.getSched_time_to_h() + ":" + bean.getSched_time_to_m();
				}
				String crs_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))) {
					crs_time = bean.getCrs_time_h() + ":" + bean.getCrs_time_m();
				}
				String cri_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getCri_time_h()))) {
					cri_time = bean.getCri_time_h() + ":" + bean.getCri_time_m();
				}
				String max_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getMax_time_sec()))) {
					max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_sec()));
					String[] aTmp = max_time.split(":");
					jObj.addProperty("max_time_h", aTmp[0]);
					jObj.addProperty("max_time_m", aTmp[1]);
					jObj.addProperty("max_time_s", aTmp[2]);
				}

				String time_over_yn = "N";
				if (!"".equals(crs_time) && CommonUtil.isJobTimeOver("crs", new_day_h, bean)) {
					time_over_yn = "Y";
					crs_time = "<span style='color:red'>" + crs_time + "</span>";
				}
				if (!"".equals(cri_time) && CommonUtil.isJobTimeOver("cri", new_day_h, bean)) {
					time_over_yn = "Y";
					cri_time = "<span style='color:red'>" + cri_time + "</span>";
				}
				if (!"".equals(max_time) && CommonUtil.isJobTimeOver("max", new_day_h, bean)) {
					time_over_yn = "Y";
					max_time = "<span style='color:red'>" + max_time + "</span>";
				}
				if (!"".equals(sched_time_to) && CommonUtil.isJobTimeOver("to", new_day_h, bean)) {
					time_over_yn = "Y";
					sched_time_to = "<span style='color:red'>" + sched_time_to + "</span>";
				}
				jObj.addProperty("time_over_yn", time_over_yn);

				jObj.addProperty("sched_time", sched_time);
				jObj.addProperty("sched_time_to", sched_time_to);
				jObj.addProperty("crs_time", crs_time);
				jObj.addProperty("cri_time", cri_time);
				jObj.addProperty("max_time", max_time);

				jObj.addProperty("bypass_yn", bean.getBypass_yn());

				jObj.addProperty("job_gb", CommonUtil.isNull(bean.getJob_gb()));
				jObj.addProperty("job_gb_nm", CommonUtil.getMessage("JOB.GB." + bean.getJob_gb()));
				
				
				String pathCmd = "";
				if(!"".equals(CommonUtil.isNull(bean.getCmd_path()))){
					pathCmd = CommonUtil.isNull(bean.getCmd_path());
					jObj.addProperty("pathCmd", pathCmd + CommonUtil.isNull(bean.getCmd()));
				}else{
					jObj.addProperty("pathCmd", CommonUtil.isNull(bean.getCmd()));
				}
				
				jObj.addProperty("cmd", CommonUtil.isNull(bean.getCmd()));
				jObj.addProperty("cmd_param", CommonUtil.isNull(bean.getCmd_param()));
				jObj.addProperty("cmd_path", CommonUtil.isNull(bean.getCmd_path()));
				
				String cmd_node = "";
				if(CommonUtil.isNull(bean.getUse_yn()).equals("N")){
					cmd_node = "<span style='color:red'>" + CommonUtil.isNull(bean.getCmd_node()) + "</span>"; 
				}else{
					cmd_node = CommonUtil.isNull(bean.getCmd_node());
				}
				
				jObj.addProperty("cmd_node", cmd_node);
				jObj.addProperty("cmd_owner", CommonUtil.isNull(bean.getCmd_owner()));
				jObj.addProperty("cmd_node_user_cd", CommonUtil.isNull(bean.getCmd_node_user_cd()));

				jObj.addProperty("cmd_node_r", CommonUtil.isNull(bean.getCmd_node_r()));

				jObj.addProperty("str_input", CommonUtil.isNull(bean.getStr_input()));
				jObj.addProperty("str_suc", CommonUtil.isNull(bean.getStr_suc()));
				jObj.addProperty("str_err", CommonUtil.isNull(bean.getStr_err()));

				jObj.addProperty("cyclic_yn", CommonUtil.isNull(bean.getCyclic_yn()));
				jObj.addProperty("cyclic_start_gb", CommonUtil.isNull(bean.getCyclic_start_gb()));
				jObj.addProperty("cyclic_min", CommonUtil.isNull(bean.getCyclic_min()));
				jObj.addProperty("cyclic_cnt", CommonUtil.isNull(bean.getCyclic_cnt()));
				jObj.addProperty("cyclic_stop_ret", CommonUtil.isNull(bean.getCyclic_stop_ret()));

				jObj.addProperty("cyclic_rerun_cnt", CommonUtil.isNull(bean.getCyclic_rerun_cnt()));

				String cyclic_info = CommonUtil.isNull(bean.getCyclic_yn());
				if ("Y".equals(cyclic_info)) {
					cyclic_info += (" - " + bean.getCyclic_start_gb() + ":" + bean.getCyclic_min() + "m("
							+ (Integer.parseInt(bean.getCyclic_rerun_cnt()) + 1) + "/" + bean.getCyclic_cnt() + ")");
					if (!"".equals(CommonUtil.isNull(bean.getCyclic_stop_ret())))
						cyclic_info += (" : " + bean.getCyclic_stop_ret());
				}
				jObj.addProperty("cyclic_info", cyclic_info);

				jObj.addProperty("confirm_yn", CommonUtil.isNull(bean.getConfirm_yn()));
				jObj.addProperty("hold_yn", CommonUtil.isNull(bean.getHold_yn()));

				jObj.addProperty("f_confirm_yn", "N");
				if ("Y".equals(CommonUtil.isNull(bean.getConfirm_yn()))) {
					if (CommonUtil.isForceConfirm(CommonUtil.isNull(bean.getJob_kind()),
							CommonUtil.isNull(bean.getCmd_owner()), CommonUtil.isNull(bean.getCmd()),
							CommonUtil.isNull(bean.getCmd_param()))) {
						jObj.addProperty("f_confirm_yn", "Y");
					}
				}

				jObj.addProperty("job_kind", CommonUtil.isNull(bean.getJob_kind()));
				jObj.addProperty("job_kind_nm", CommonUtil.getMessage("JOB.KIND." + bean.getJob_kind()));
				jObj.addProperty("job_work", CommonUtil.isNull(bean.getJob_work()));
				jObj.addProperty("job_work_nm", CommonUtil.isNull(bean.getJob_work_nm()));
				jObj.addProperty("job_work_user_cd", CommonUtil.isNull(bean.getJob_work_user_cd()));
				jObj.addProperty("job_work_user_cd_1", CommonUtil.isNull(bean.getJob_work_user_cd_1()));
				jObj.addProperty("job_work_user_cd_2", CommonUtil.isNull(bean.getJob_work_user_cd_2()));
				jObj.addProperty("job_work_user_cd_3", CommonUtil.isNull(bean.getJob_work_user_cd_3()));
				jObj.addProperty("job_grp", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_grp_nm", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_nm", CommonUtil.isNull(bean.getJob_nm()));
				jObj.addProperty("job_desc", CommonUtil.isNull(bean.getJob_desc()));
				jObj.addProperty("err_desc", CommonUtil.isNull(bean.getErr_desc()));

				jObj.addProperty("job_class", CommonUtil.isNull(bean.getJob_class()));
				jObj.addProperty("max_wait", CommonUtil.isNull(bean.getMax_wait()));

				jObj.addProperty("user_cd", CommonUtil.isNull(bean.getUser_cd()));
				jObj.addProperty("user_nm", CommonUtil.isNull(bean.getUser_nm()));
				jObj.addProperty("dept_nm", CommonUtil.isNull(bean.getDept_nm()));
				jObj.addProperty("duty_nm", CommonUtil.isNull(bean.getDuty_nm()));
				jObj.addProperty("sms_yn", CommonUtil.isNull(bean.getSms_yn()));
				jObj.addProperty("email_yn", CommonUtil.isNull(bean.getEmail_yn()));
				jObj.addProperty("msg_yn", CommonUtil.isNull(bean.getMsg_yn()));

				jObj.addProperty("user_cd_1", CommonUtil.isNull(bean.getUser_cd_1()));
				jObj.addProperty("user_nm_1", CommonUtil.isNull(bean.getUser_nm_1()));
				jObj.addProperty("dept_nm_1", CommonUtil.isNull(bean.getDept_nm_1()));
				jObj.addProperty("duty_nm_1", CommonUtil.isNull(bean.getDuty_nm_1()));
				jObj.addProperty("sms_yn_1", CommonUtil.isNull(bean.getSms_yn_1()));
				jObj.addProperty("email_yn_1", CommonUtil.isNull(bean.getEmail_yn_1()));
				jObj.addProperty("msg_yn_1", CommonUtil.isNull(bean.getMsg_yn_1()));

				jObj.addProperty("user_cd_2", CommonUtil.isNull(bean.getUser_cd_2()));
				jObj.addProperty("user_nm_2", CommonUtil.isNull(bean.getUser_nm_2()));
				jObj.addProperty("dept_nm_2", CommonUtil.isNull(bean.getDept_nm_2()));
				jObj.addProperty("duty_nm_2", CommonUtil.isNull(bean.getDuty_nm_2()));
				jObj.addProperty("sms_yn_2", CommonUtil.isNull(bean.getSms_yn_2()));
				jObj.addProperty("email_yn_2", CommonUtil.isNull(bean.getEmail_yn_2()));
				jObj.addProperty("msg_yn_2", CommonUtil.isNull(bean.getMsg_yn_2()));

				jObj.addProperty("user_cd_3", CommonUtil.isNull(bean.getUser_cd_3()));
				jObj.addProperty("user_nm_3", CommonUtil.isNull(bean.getUser_nm_3()));
				jObj.addProperty("dept_nm_3", CommonUtil.isNull(bean.getDept_nm_3()));
				jObj.addProperty("duty_nm_3", CommonUtil.isNull(bean.getDuty_nm_3()));
				jObj.addProperty("sms_yn_3", CommonUtil.isNull(bean.getSms_yn_3()));
				jObj.addProperty("email_yn_3", CommonUtil.isNull(bean.getEmail_yn_3()));
				jObj.addProperty("msg_yn_3", CommonUtil.isNull(bean.getMsg_yn_3()));

				String job_status_to = CommonUtil.toJobStatus(new_day_h, bean.getJob_status(),
						CommonUtil.isNull(bean.getConfirm_yn()), CommonUtil.isNull(bean.getIn_job_cnt()),
						CommonUtil.isNull(bean.getOrder_ymd_r()), CommonUtil.isNull(bean.getSched_time_h()),
						CommonUtil.isNull(bean.getSched_time_m()), CommonUtil.isNull(bean.getAg_wait()));
				String job_status_nm = CommonUtil.getMessage("JOB.STATUS.GB." + job_status_to);
				if ("Y".equals(jObj.get("f_confirm_yn").getAsString())) {
					job_status_nm += "[L]";
				}
				String job_status_nm_c = "<span style='font-weight:bold;color:"
						+ CommonUtil.getMessage("JOB.STATUS.GB." + job_status_to + ".COLOR") + "'>" + job_status_nm
						+ "</span>";

				jObj.addProperty("run_cnt", CommonUtil.isNull(bean.getRun_cnt()));
				jObj.addProperty("job_status", bean.getJob_status());
				jObj.addProperty("job_status_to", job_status_to);
				jObj.addProperty("job_status_nm", job_status_nm);
				jObj.addProperty("job_status_nm_c", job_status_nm_c);
				jObj.addProperty("job_status_c", CommonUtil.getMessage("JOB.STATUS.GB." + job_status_to + ".COLOR"));
				jObj.addProperty("start_date", CommonUtil.getDateFormat(1, bean.getStart_date()));
				jObj.addProperty("end_date", CommonUtil.getDateFormat(1, bean.getEnd_date()));
				jObj.addProperty("elapsed_time", CommonUtil.getDiffTime(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));
				jObj.addProperty("elapsed_time_sec", CommonUtil.getDiffTimeSec(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));

				jObj.addProperty("in_job_cnt", CommonUtil.isNull(bean.getIn_job_cnt()));
				jObj.addProperty("out_job_cnt", CommonUtil.isNull(bean.getOut_job_cnt(), "0"));

				jObj.addProperty("order_date", CommonUtil.getDateFormat(1, bean.getOrder_date()));
				jObj.addProperty("udt_date", CommonUtil.getDateFormat(1, bean.getUdt_date()));

				jObj.addProperty("avg_sec", "");
				jObj.addProperty("avg_sec_nm", "");
				if (!"".equals(CommonUtil.isNull(bean.getAvg_sec()))) {
					jObj.addProperty("avg_sec", bean.getAvg_sec());
					jObj.addProperty("avg_sec_nm", CommonUtil.getTimeFormat(Integer.parseInt(bean.getAvg_sec())));
				}

				jObj.addProperty("expect_date", CommonUtil.getDateFormat(1, bean.getExpect_date()));
				
				String ctm_cond_nm 			= CommonUtil.isNull(bean.getCtm_cond_nm());
				String ctm_data_center 		= "";
				String ctm_data_center_nm	= "";
				String ctm_cond 			= ctm_cond_nm;
				if(ctm_cond_nm.indexOf(",") > 0) {
					ctm_data_center = ctm_cond_nm.split(",")[0];
					ctm_cond 		= ctm_cond_nm.split(",")[1];
					ctm_data_center_nm = CommonUtil.getMessage("CTM.NM." + ctm_data_center.toUpperCase());
					ctm_cond_nm = "<div title=\"[" + ctm_data_center_nm + "]" + ctm_cond + "\" > Y </div>";
				}
				jObj.addProperty("ctm_data_center", 	ctm_data_center);
				jObj.addProperty("ctm_data_center_nm", 	ctm_data_center_nm);
				jObj.addProperty("ctm_cond", 			ctm_cond);
				jObj.addProperty("ctm_cond_nm", 		ctm_cond_nm);
// 				jObj.addProperty("ctm_cond_nm", CommonUtil.isNull(bean.getCtm_cond_nm()));
				
				jObj.addProperty("ctm_cond_date", CommonUtil.getDateFormat(1, bean.getCtm_cond_date()));
				jObj.addProperty("ctm_cond_err", CommonUtil.isNull(bean.getCtm_cond_err()));

				String ctm_cond_info = CommonUtil.isNull(bean.getCtm_cond_err());
				if ("".equals(ctm_cond_info))
					ctm_cond_info = CommonUtil.getDateFormat(1, bean.getCtm_cond_date());
				jObj.addProperty("ctm_cond_info", ctm_cond_info);

				jObj.addProperty("cmd_node_1", CommonUtil.isNull(bean.getCmd_node_1()));
				jObj.addProperty("cmd_node_2", CommonUtil.isNull(bean.getCmd_node_2()));
				jObj.addProperty("compare_date", CommonUtil.getDateFormat(1, bean.getCompare_date()));
				jObj.addProperty("compare_diff_yn", CommonUtil.isNull(bean.getCompare_diff_yn()));
				jObj.addProperty("compare_diff", "");

				jObj.addProperty("deadline_date",
						CommonUtil.getDateFormat(1, CommonUtil.getJobDeadLineTime(new_day_h, bean)));

				jObj.addProperty("remain_max_wait", CommonUtil.isNull(bean.getRemain_max_wait()));

				jObj.addProperty("group_cd", CommonUtil.isNull(bean.getGroup_cd()));
				jObj.addProperty("dept_cd", CommonUtil.isNull(bean.getManagerDept_cd()));
				
				jObj.addProperty("group_nm", CommonUtil.isNull(bean.getGroup_nm()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.print("</items>");
		}
	}

	private void actJobLkList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		String s_order_ymd 		= CommonUtil.isNull(paramMap.get("s_order_ymd"));
		String chk_ctmcond_yn 	= CommonUtil.isNull(paramMap.get("chk_ctmcond_yn"));
		String s_ctm_cond_nm 	= CommonUtil.isNull(paramMap.get("s_ctm_cond_nm"));

		List<String> ctmCondList 	= null;
		List<String> ctmCondOutList = null;
		
		// 선행 작업이 CTM
// 		if( "Y".equals(chk_ctmcond_yn) && CommonUtil.toArrayList(CommonUtil.getMessage("JOB.IN_RET").split(",")).indexOf("C") > -1 ) {
// 			ctmCondList = CtmDb.getInstance().condList(CommonUtil.getMessage("MY.CTM.DATA_CENTER"), s_order_ymd);
// 		}

		// 후행 작업이 CTM
		if( "Y".equals(chk_ctmcond_yn) && !s_ctm_cond_nm.equals("") ) {
			ctmCondOutList = CtmDb.getInstance().outCondList(CommonUtil.getMessage("MY.CTM.DATA_CENTER"), s_order_ymd, s_ctm_cond_nm, "I");
		}
		

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if( !(null!=itemList && 0<itemList.size()) && !(null!=ctmCondOutList && 0<ctmCondOutList.size()) ){
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if(ctmCondOutList != null) {
				if(!"json".equals(itemType)) out.println("<items cnt='"+(itemList.size()+ctmCondOutList.size())+"' >");
			}else {
				if(!"json".equals(itemType)) out.println("<items cnt='"+(itemList.size())+"' >");
			}

			if (!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
			
			// 후행 작업에 CTM이 있을 경우 itemList에 ADD
			if ( ctmCondOutList != null ) {

				for ( int ii = 0; ii < ctmCondOutList.size(); ii++ ) {
					
					JobBean jobbean = new JobBean();
					
					// ctmCondOutList에는 [작업명,상태] 형식으로 저장되어 있다.
					jobbean.setJob_id(ctmCondOutList.get(ii).split(",")[0]);
					jobbean.setJob_status(ctmCondOutList.get(ii).split(",")[1]);
					jobbean.setCtm_cond("CTM");
					itemList.add(jobbean);
				}
			}
			
			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();
				
				String in_job_id 			= CommonUtil.isNull(bean.getIn_job_id());
				String in_data_center 		= "";
				String in_data_center_nm	= "";
				String in_job_id_nm			= in_job_id;
				String in_cond_nm			= in_job_id;
				if(CommonUtil.isNull(bean.getIn_ret()).equals("C") && in_job_id.indexOf(",") > 0) {
					
					in_data_center	= in_job_id.split(",")[0];
					in_cond_nm		= in_job_id.split(",")[1];
					in_job_id_nm 	= in_cond_nm.replace(CommonUtil.getMessage("CTM.COND.POSTFIX"), "");
					in_job_id		= in_data_center + "," + in_job_id_nm;
					
					CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(in_data_center);
					
					Map<String, Object> ctmMap = new HashMap();
					ctmMap.put("s_data_center", in_data_center);
					ctmMap.put("s_job_id", in_job_id_nm);
					ctmMap.put("s_order_ymd", s_order_ymd);
					Map<String, CtmJobBean> ctmActMap = CtmEmDb.getInstance().getActJobList(ctmMap, ctmInfo.getAct_net_nm());
					
// 					List<CtmJobBean> beanList = new ArrayList<CtmJobBean>();
// 					for(Map.Entry<String, Object> entry : ctmMap.entrySet()){
// 						beanList.add(ctmMap.get(CommonUtil.isNull(entry.getKey())));
// 					 }
// 					List ctmList = CommonUtil.setRowNums(,null);
					
					jObj.addProperty("job_nm",				"");
					jObj.addProperty("job_status_nm_c",		"");
					jObj.addProperty("job_grp",				"");
					jObj.addProperty("job_class",			"");
					jObj.addProperty("job_gb_nm",			"");
					jObj.addProperty("cmd_node",			"");
					jObj.addProperty("cmd_owner",			"");
					jObj.addProperty("cmd",					"");
					jObj.addProperty("cyclic_info",			"");
					jObj.addProperty("in_job_cnt",			"");
					jObj.addProperty("sched_time",			"");
					jObj.addProperty("sched_time_to",		"");
					jObj.addProperty("crs_time",			"");
					jObj.addProperty("cri_time",			"");
					jObj.addProperty("max_time",			"");
					jObj.addProperty("run_cnt",				"");
					jObj.addProperty("avg_sec_nm",			"");
					jObj.addProperty("start_date",			"");
					jObj.addProperty("end_date",			"");
					jObj.addProperty("elapsed_time",		"");
					jObj.addProperty("ctm_cond_nm",			"");
					jObj.addProperty("group_nm",			"EZJOBS");
					jObj.addProperty("job_work_nm",			"CTM");
					
					if(ctmActMap.isEmpty()) {
						jObj.addProperty("in_job_id_chk", "N");
					} else {
						
						CtmJobBean ctmbean = null; 
						for(Map.Entry<String, CtmJobBean> entry : ctmActMap.entrySet()){
							ctmbean = (CtmJobBean)ctmActMap.get(CommonUtil.isNull(entry.getKey()));
							
							jObj.addProperty("in_job_id_chk", "Y");
							jObj.addProperty("job_nm",				CommonUtil.isNull(ctmbean.getDescription()));
	// 						jObj.addProperty("job_grp",				"");
	// 						jObj.addProperty("job_class",			"");
							jObj.addProperty("job_gb_nm",			CommonUtil.isNull(ctmbean.getTask_type()));
							jObj.addProperty("cmd_node",			CommonUtil.isNull(ctmbean.getNode_id()));
							jObj.addProperty("cmd_owner",			CommonUtil.isNull(ctmbean.getOwner()));
							jObj.addProperty("cmd",					CommonUtil.isNull(ctmbean.getCmd_line()));
							jObj.addProperty("cyclic_info",			CommonUtil.isNull(ctmbean.getCyclic()).equals("1")?"Y":"N");
							jObj.addProperty("in_job_cnt",			CommonUtil.isNull(ctmbean.getIn_job_cnt()));
							jObj.addProperty("in_jobs",				CommonUtil.isNull(ctmbean.getIn_key_info()).replace(CommonUtil.getMessage("CTM.COND.POSTFIX"), ""));
							jObj.addProperty("sched_time",			CommonUtil.isNull(ctmbean.getFrom_time()));
							jObj.addProperty("sched_time_to",		"");
							jObj.addProperty("crs_time",			"");
							jObj.addProperty("cri_time",			"");
							jObj.addProperty("max_time",			"");
							jObj.addProperty("run_cnt",				CommonUtil.isNull(bean.getRun_cnt()));
							jObj.addProperty("avg_sec_nm",			"");
							jObj.addProperty("start_date",			CommonUtil.getDateFormat(1, bean.getStart_date()));
							jObj.addProperty("end_date",			CommonUtil.getDateFormat(1, bean.getEnd_date()));
							
							jObj.addProperty("in_data_center",		in_data_center);
							
							String newday_time = CtmEmDb.getInstance().getCtmInfo(in_data_center).getNewday_time();
							String job_status_to = CommonUtil.toJobStatus_ctm(newday_time,ctmbean.getState(),ctmbean.getStatus()
									,CommonUtil.isNull(ctmbean.getOrder_ymd()),CommonUtil.isNull(ctmbean.getFrom_time_h()),CommonUtil.isNull(ctmbean.getFrom_time_m()) );
							jObj.addProperty("job_status_to",job_status_to);
							
							jObj.addProperty("job_status",CommonUtil.getJobStatusCode_ctm(job_status_to));
							
			 				String job_status_nm = CommonUtil.getMessage("JOB.STATUS.GB."+job_status_to);
			 				jObj.addProperty("job_status_nm",job_status_nm);
			 				String job_status_nm_c = "<span style='font-weight:bold;color:"+CommonUtil.getMessage("JOB.STATUS.GB."+job_status_to+".COLOR")+"'>"+job_status_nm+"</span>";
			 				jObj.addProperty("job_status_nm_c",job_status_nm_c);
						
						}
						
					}
					
					in_data_center_nm	= CommonUtil.getMessage("CTM.NM." + in_data_center.toUpperCase());
					in_job_id_nm		= "[" + in_data_center_nm + "]" + in_job_id_nm;
				}

				// 선행 작업 상태
				String in_job_status_nm 	= CommonUtil.getMessage("JOB.STATUS.GB."+bean.getIn_job_status());
				String in_job_status_nm_c	= "<span style='font-weight:bold;color:" + CommonUtil.getMessage("JOB.STATUS.GB." + bean.getIn_job_status() + ".COLOR") + "'>" + in_job_status_nm + "</span>";
				
				jObj.addProperty("grid_idx",			i);
				jObj.addProperty("row_num",				CommonUtil.comma(bean.getRow_num()));
				jObj.addProperty("order_ymd",			bean.getOrder_ymd());
				jObj.addProperty("job_id",				bean.getJob_id());
				jObj.addProperty("in_job_id_nm",		in_job_id_nm);
				jObj.addProperty("in_job_id",			in_job_id);
// 				jObj.addProperty("in_job_id",			bean.getIn_job_id());
				jObj.addProperty("in_ret",				bean.getIn_ret());
				jObj.addProperty("in_ret_nm",			CommonUtil.getMessage("JOB.IN_RET." + bean.getIn_ret()));
				jObj.addProperty("in_opt",				bean.getIn_opt());
				jObj.addProperty("in_opt_nm",			CommonUtil.getMessage("JOB.IN_OPT." + bean.getIn_opt()));
				jObj.addProperty("in_order",			bean.getIn_order());
				jObj.addProperty("in_job_status_nm",	in_job_status_nm);
				jObj.addProperty("in_job_status_nm_c",	in_job_status_nm_c);
				jObj.addProperty("is_ctmcond_yn",		"N");
				if ("C".equals(bean.getIn_ret()) && ctmCondList != null && ctmCondList.contains(bean.getIn_job_id())) {
					jObj.addProperty("is_ctmcond_yn", "Y");
				}
				// 작업 선후행 정보 팝업에서 CTMCond 선행을 조회 할 경우 상태 값 표시 (2020.09.08 강명준)
				if ( "C".equals(bean.getIn_ret()) ) {
					if(CtmDb.getInstance().isCond(CommonUtil.getMessage("MY.CTM.DATA_CENTER"), in_job_id, s_order_ymd)) {
						jObj.addProperty("in_job_status_nm_c", "<span style='font-weight:bold;color:#469840'>발행 완료</span>");
					} else {
						jObj.addProperty("in_job_status_nm_c", "<span style='font-weight:bold;color:#737373'>미발행</span>");
					}
// 					if ( ctmCondList!=null && ctmCondList.contains(bean.getIn_job_id())) {
// 						jObj.addProperty("in_job_status_nm_c", "<span style='font-weight:bold;color:#469840'>발행 완료</span>");
// 					} else {
// 						jObj.addProperty("in_job_status_nm_c", "<span style='font-weight:bold;color:#737373'>미발행</span>");
// 					}
				}

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void actJobLkCtmList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		String data_center	= CommonUtil.isNull(paramMap.get("data_center"));
		String out_job 		= CommonUtil.isNull(paramMap.get("out_job"));
		String in_jobs		= CommonUtil.isNull(paramMap.get("in_jobs"));
		String s_order_ymd	= CommonUtil.isNull(paramMap.get("s_order_ymd"));
		
		Map<String, Object> ctmMap = new HashMap();

		if(data_center != null) {
			CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(data_center);
			ctmMap.put("act_net_nm", ctmInfo.getAct_net_nm());
		}
		ctmMap.put("s_data_center", data_center);
		ctmMap.put("s_order_ymd", s_order_ymd);
		ctmMap.put("s_job_ids", in_jobs);
		ctmMap.put("s_out_job", out_job.split(",")[1]);
		List<CtmJobBean> itemList = CommonUtil.setRowNums(CtmEmDb.getInstance().getActJobLkAllList(ctmMap),null);
		
		if( !(null!=itemList && 0<itemList.size()) ){
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if(!"json".equals(itemType)) out.println("<items cnt='"+(itemList.size())+"' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");
			
			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				CtmJobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				if(CommonUtil.isNull(bean.getAct_yn()).equals("N")) {
					jObj.addProperty("in_job_id_chk", "N");
				} else {
					jObj.addProperty("in_job_id_chk", "Y");
				}
				
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));
				jObj.addProperty("job_id", CommonUtil.isNull(bean.getJob_id()));
				
				jObj.addProperty("job_nm",				CommonUtil.isNull(bean.getDescription()));
				jObj.addProperty("job_grp",				"");
				jObj.addProperty("job_class",			"");
				jObj.addProperty("job_gb_nm",			CommonUtil.isNull(bean.getTask_type()));
				jObj.addProperty("cmd_node",			CommonUtil.isNull(bean.getNode_id()));
				jObj.addProperty("cmd_owner",			CommonUtil.isNull(bean.getOwner()));
				jObj.addProperty("cmd",					CommonUtil.isNull(bean.getCmd_line()));
				jObj.addProperty("cyclic_info",			CommonUtil.isNull(bean.getCyclic()).equals("1")?"Y":"N");
				jObj.addProperty("in_job_cnt",			CommonUtil.isNull(bean.getIn_job_cnt()));
				jObj.addProperty("in_jobs",				CommonUtil.isNull(bean.getIn_key_info()).replace(CommonUtil.getMessage("CTM.COND.POSTFIX"), ""));
				jObj.addProperty("sched_time",			CommonUtil.isNull(bean.getFrom_time()));
				jObj.addProperty("sched_time_to",		"");
				jObj.addProperty("crs_time",			"");
				jObj.addProperty("cri_time",			"");
				jObj.addProperty("max_time",			"");
				jObj.addProperty("run_cnt",				CommonUtil.isNull(bean.getRun_cnt()));
				jObj.addProperty("avg_sec_nm",			"");
				jObj.addProperty("start_date",			CommonUtil.getDateFormat(1, bean.getStart_time()));
				jObj.addProperty("end_date",			CommonUtil.getDateFormat(1, bean.getEnd_time()));
				jObj.addProperty("elapsed_time",		"");
				jObj.addProperty("ctm_cond_nm",			"");
				jObj.addProperty("group_nm",			"EZJOBS");
				jObj.addProperty("job_work_nm",			"CTM");
				
				jObj.addProperty("in_job_id",			data_center + "," + CommonUtil.isNull(bean.getIn_key_info()));
				
				String cond_name = CommonUtil.isNull(bean.getCond_name());
				jObj.addProperty("out_job_id",			cond_name);
				
				jObj.addProperty("in_ret", bean.getIn_ret());
				jObj.addProperty("in_ret_nm", CommonUtil.getMessage("JOB.IN_RET." + bean.getIn_ret()));
				jObj.addProperty("in_opt", bean.getIn_opt());
				jObj.addProperty("in_opt_nm", CommonUtil.getMessage("JOB.IN_OPT." + bean.getIn_opt()));

				jObj.addProperty("in_order", bean.getIn_order());
				
				String newday_time = CtmEmDb.getInstance().getCtmInfo(data_center).getNewday_time();
				String job_status_to = CommonUtil.toJobStatus_ctm(newday_time,bean.getState(),bean.getStatus()
						,CommonUtil.isNull(bean.getOrder_ymd()),CommonUtil.isNull(bean.getFrom_time_h()),CommonUtil.isNull(bean.getFrom_time_m()) );
				jObj.addProperty("job_status_to",job_status_to);
				
				jObj.addProperty("job_status",CommonUtil.getJobStatusCode_ctm(job_status_to));
				
				String job_status_nm = CommonUtil.getMessage("JOB.STATUS.GB."+job_status_to);
				jObj.addProperty("job_status_nm",job_status_nm);
				String job_status_nm_c = "<span style='font-weight:bold;color:"+CommonUtil.getMessage("JOB.STATUS.GB."+job_status_to+".COLOR")+"'>"+job_status_nm+"</span>";
				jObj.addProperty("job_status_nm_c",job_status_nm_c);

				jObj.addProperty("run_cnt", CommonUtil.isNull(bean.getRun_cnt()));
				
				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}
	
	private void actJobLogAllList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("order_ymd", bean.getOrder_ymd());
				jObj.addProperty("job_id", bean.getJob_id());
				jObj.addProperty("log_seq", bean.getLog_seq());

				jObj.addProperty("run_cnt", CommonUtil.isNull(bean.getRun_cnt()));
				jObj.addProperty("log_gb", CommonUtil.isNull(bean.getLog_gb()));
				jObj.addProperty("log_gb_nm", CommonUtil.getMessage("JOB.LOG.GB." + bean.getLog_gb()));

				jObj.addProperty("ins_date", CommonUtil.getDateFormat(1, bean.getIns_date()));
				jObj.addProperty("user_cd", CommonUtil.isNull(bean.getUser_cd()));
				jObj.addProperty("user_nm", CommonUtil.isNull(bean.getUser_nm()));
				jObj.addProperty("dept_nm", CommonUtil.isNull(bean.getDept_nm()));
				jObj.addProperty("duty_nm", CommonUtil.isNull(bean.getDuty_nm()));

				jObj.addProperty("job_gb", CommonUtil.isNull(bean.getJob_gb()));
				jObj.addProperty("job_gb_nm", CommonUtil.getMessage("JOB.GB." + bean.getJob_gb()));

				jObj.addProperty("cmd", CommonUtil.isNull(bean.getCmd()));
				jObj.addProperty("cmd_param", CommonUtil.isNull(bean.getCmd_param()));
				jObj.addProperty("cmd_path", CommonUtil.isNull(bean.getCmd_path()));
				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_owner", CommonUtil.isNull(bean.getCmd_owner()));

				jObj.addProperty("cmd_node_r", CommonUtil.isNull(bean.getCmd_node_r()));

				jObj.addProperty("str_input", CommonUtil.isNull(bean.getStr_input()));
				jObj.addProperty("str_suc", CommonUtil.isNull(bean.getStr_suc()));
				jObj.addProperty("str_err", CommonUtil.isNull(bean.getStr_err()));

				jObj.addProperty("cyclic_yn", CommonUtil.isNull(bean.getCyclic_yn()));
				jObj.addProperty("cyclic_start_gb", CommonUtil.isNull(bean.getCyclic_start_gb()));
				jObj.addProperty("cyclic_min", CommonUtil.isNull(bean.getCyclic_min()));
				jObj.addProperty("cyclic_cnt", CommonUtil.isNull(bean.getCyclic_cnt()));
				jObj.addProperty("cyclic_stop_ret", CommonUtil.isNull(bean.getCyclic_stop_ret()));

				jObj.addProperty("cyclic_rerun_cnt", CommonUtil.isNull(bean.getCyclic_rerun_cnt()));

				String cyclic_info = CommonUtil.isNull(bean.getCyclic_yn());
				if ("Y".equals(cyclic_info)) {
					cyclic_info += (" - " + bean.getCyclic_start_gb() + ":" + bean.getCyclic_start_gb() + ":"
							+ bean.getCyclic_min() + "m(" + (Integer.parseInt(bean.getCyclic_rerun_cnt()) + 1) + "/"
							+ bean.getCyclic_cnt() + ")");
					if (!"".equals(CommonUtil.isNull(bean.getCyclic_stop_ret())))
						cyclic_info += (" : " + bean.getCyclic_stop_ret());
				}
				jObj.addProperty("cyclic_info", cyclic_info);

				jObj.addProperty("ver_seq", CommonUtil.isNull(bean.getVer_seq()));
				jObj.addProperty("job_kind", CommonUtil.isNull(bean.getJob_kind()));
				jObj.addProperty("job_work", CommonUtil.isNull(bean.getJob_work()));
				jObj.addProperty("job_work_nm", CommonUtil.isNull(bean.getJob_work_nm()));
				jObj.addProperty("job_grp", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_nm", CommonUtil.isNull(bean.getJob_nm()));
				jObj.addProperty("job_desc", CommonUtil.isNull(bean.getJob_desc()));
				jObj.addProperty("err_desc", CommonUtil.isNull(bean.getErr_desc()));

				jObj.addProperty("job_class", CommonUtil.isNull(bean.getJob_class()));
				jObj.addProperty("max_wait", CommonUtil.isNull(bean.getMax_wait()));

				String job_status_to = CommonUtil.toJobStatus(new_day_h, bean.getJob_status(),
						CommonUtil.isNull(bean.getConfirm_yn()), CommonUtil.isNull(bean.getIn_job_cnt()),
						CommonUtil.isNull(bean.getOrder_ymd_r()), CommonUtil.isNull(bean.getSched_time_h()),
						CommonUtil.isNull(bean.getSched_time_m()), CommonUtil.isNull(bean.getAg_wait()));
				String job_status_nm = CommonUtil.getMessage("JOB.STATUS.GB." + job_status_to);
				String job_status_nm_c = "<span style='font-weight:bold;color:"
						+ CommonUtil.getMessage("JOB.STATUS.GB." + job_status_to + ".COLOR") + "'>" + job_status_nm
						+ "</span>";

				jObj.addProperty("job_status", bean.getJob_status());
				jObj.addProperty("job_status_to", job_status_to);
				jObj.addProperty("job_status_nm", job_status_nm);
				jObj.addProperty("job_status_nm_c", job_status_nm_c);
				jObj.addProperty("job_status_c", CommonUtil.getMessage("JOB.STATUS.GB." + job_status_to + ".COLOR"));
				jObj.addProperty("start_date", CommonUtil.getDateFormat(1, bean.getStart_date()));
				jObj.addProperty("end_date", CommonUtil.getDateFormat(1, bean.getEnd_date()));
				jObj.addProperty("elapsed_time", CommonUtil.getDiffTime(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void actJobLogList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			Map<String, CommonBean> mCal = CommonUtil.toMapCustomCodeList(CommonUtil.getCustomCodeList("CAL_CD", ""));

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("order_ymd", bean.getOrder_ymd());
				jObj.addProperty("job_id", bean.getJob_id());
				jObj.addProperty("log_seq", bean.getLog_seq());

				jObj.addProperty("run_cnt", CommonUtil.isNull(bean.getRun_cnt()));
				jObj.addProperty("log_gb", CommonUtil.isNull(bean.getLog_gb()));

				String log_gb_nm = CommonUtil.getMessage("JOB.LOG.GB." + bean.getLog_gb());
				if ("01".equals(CommonUtil.isNull(bean.getLog_gb()))
						&& mCal.containsKey(CommonUtil.isNull(bean.getLog_msg()))) {
					log_gb_nm += " [" + mCal.get(CommonUtil.isNull(bean.getLog_msg())).getC_nm() + "]";
				}
				jObj.addProperty("log_gb_nm", log_gb_nm);

				jObj.addProperty("ins_date", CommonUtil.getDateFormat(1, bean.getIns_date()));
				jObj.addProperty("user_cd", CommonUtil.isNull(bean.getUser_cd()));
				jObj.addProperty("user_nm", CommonUtil.isNull(bean.getUser_nm()));
				jObj.addProperty("dept_nm", CommonUtil.isNull(bean.getDept_nm()));
				jObj.addProperty("duty_nm", CommonUtil.isNull(bean.getDuty_nm()));

				jObj.addProperty("ins_user_ip", bean.getIns_user_ip());

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void actJobHisList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("order_w", CommonUtil.getDateOfWeekKor(bean.getOrder_ymd()));

				jObj.addProperty("order_ymd", bean.getOrder_ymd());
				jObj.addProperty("job_id", bean.getJob_id());
				jObj.addProperty("run_cnt", bean.getRun_cnt());

				jObj.addProperty("ver_seq", bean.getVer_seq());

				jObj.addProperty("sched_time_h", CommonUtil.isNull(bean.getSched_time_h()));
				jObj.addProperty("sched_time_m", CommonUtil.isNull(bean.getSched_time_m()));
				jObj.addProperty("sched_time_to_h", CommonUtil.isNull(bean.getSched_time_to_h()));
				jObj.addProperty("sched_time_to_m", CommonUtil.isNull(bean.getSched_time_to_m()));
				jObj.addProperty("crs_time_h", CommonUtil.isNull(bean.getCrs_time_h()));
				jObj.addProperty("crs_time_m", CommonUtil.isNull(bean.getCrs_time_m()));
				jObj.addProperty("cri_time_h", CommonUtil.isNull(bean.getCri_time_h()));
				jObj.addProperty("cri_time_m", CommonUtil.isNull(bean.getCri_time_m()));
				jObj.addProperty("max_time_sec", CommonUtil.isNull(bean.getMax_time_sec()));

				String sched_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_time_h()))) {
					sched_time = bean.getSched_time_h() + ":" + bean.getSched_time_m();
				}
				String sched_time_to = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_time_to_h()))) {
					sched_time_to = bean.getSched_time_to_h() + ":" + bean.getSched_time_to_m();
				}
				String crs_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))) {
					crs_time = bean.getCrs_time_h() + ":" + bean.getCrs_time_m();
				}
				String cri_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getCri_time_h()))) {
					cri_time = bean.getCri_time_h() + ":" + bean.getCri_time_m();
				}
				String max_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getMax_time_sec()))) {
					max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_sec()));
				}

				jObj.addProperty("sched_time", sched_time);
				jObj.addProperty("sched_time_to", sched_time_to);
				jObj.addProperty("crs_time", crs_time);
				jObj.addProperty("cri_time", cri_time);
				jObj.addProperty("max_time", max_time);

				jObj.addProperty("job_gb", CommonUtil.isNull(bean.getJob_gb()));
				jObj.addProperty("job_gb_nm", CommonUtil.getMessage("JOB.GB." + bean.getJob_gb()));

				jObj.addProperty("cmd", CommonUtil.isNull(bean.getCmd()));
				jObj.addProperty("cmd_param", CommonUtil.isNull(bean.getCmd_param()));
				jObj.addProperty("cmd_path", CommonUtil.isNull(bean.getCmd_path()));
				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_owner", CommonUtil.isNull(bean.getCmd_owner()));
				jObj.addProperty("cmd_node_user_cd", CommonUtil.isNull(bean.getCmd_node_user_cd()));

				jObj.addProperty("cmd_node_r", CommonUtil.isNull(bean.getCmd_node_r()));

				jObj.addProperty("str_input", CommonUtil.isNull(bean.getStr_input()));
				jObj.addProperty("str_suc", CommonUtil.isNull(bean.getStr_suc()));
				jObj.addProperty("str_err", CommonUtil.isNull(bean.getStr_err()));

				jObj.addProperty("cyclic_yn", CommonUtil.isNull(bean.getCyclic_yn()));
				jObj.addProperty("cyclic_start_gb", CommonUtil.isNull(bean.getCyclic_start_gb()));
				jObj.addProperty("cyclic_min", CommonUtil.isNull(bean.getCyclic_min()));
				jObj.addProperty("cyclic_cnt", CommonUtil.isNull(bean.getCyclic_cnt()));
				jObj.addProperty("cyclic_stop_ret", CommonUtil.isNull(bean.getCyclic_stop_ret()));

				jObj.addProperty("cyclic_rerun_cnt", CommonUtil.isNull(bean.getCyclic_rerun_cnt()));

				String cyclic_info = CommonUtil.isNull(bean.getCyclic_yn());
				if ("Y".equals(cyclic_info)) {
					cyclic_info += (" - " + bean.getCyclic_start_gb() + ":" + bean.getCyclic_min() + "m("
							+ (Integer.parseInt(bean.getCyclic_rerun_cnt()) + 1) + "/" + bean.getCyclic_cnt() + ")");
					if (!"".equals(CommonUtil.isNull(bean.getCyclic_stop_ret())))
						cyclic_info += (" : " + bean.getCyclic_stop_ret());
				}
				jObj.addProperty("cyclic_info", cyclic_info);

				String job_status_to = CommonUtil.toJobStatus(new_day_h, bean.getJob_status(),
						CommonUtil.isNull(bean.getConfirm_yn()), CommonUtil.isNull(bean.getIn_job_cnt()),
						CommonUtil.isNull(bean.getOrder_ymd_r()), CommonUtil.isNull(bean.getSched_time_h()),
						CommonUtil.isNull(bean.getSched_time_m()), CommonUtil.isNull(bean.getAg_wait()));
				String job_status_nm = CommonUtil.getMessage("JOB.STATUS.GB." + job_status_to);
				String job_status_nm_c = "<span style='font-weight:bold;color:"
						+ CommonUtil.getMessage("JOB.STATUS.GB." + job_status_to + ".COLOR") + "'>" + job_status_nm
						+ "</span>";

				jObj.addProperty("job_status", bean.getJob_status());
				jObj.addProperty("job_status_to", job_status_to);
				jObj.addProperty("job_status_nm", job_status_nm);
				jObj.addProperty("job_status_nm_c", job_status_nm_c);
				jObj.addProperty("start_date", CommonUtil.getDateFormat(1, bean.getStart_date()));
				jObj.addProperty("end_date", CommonUtil.getDateFormat(1, bean.getEnd_date()));
				jObj.addProperty("elapsed_time", CommonUtil.getDiffTime(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));
				jObj.addProperty("elapsed_time_sec", CommonUtil.getDiffTimeSec(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));

				jObj.addProperty("job_kind", CommonUtil.isNull(bean.getJob_kind()));
				jObj.addProperty("job_work", CommonUtil.isNull(bean.getJob_work()));
				jObj.addProperty("job_work_nm", CommonUtil.isNull(bean.getJob_work_nm()));
				jObj.addProperty("job_work_user_cd", CommonUtil.isNull(bean.getJob_work_user_cd()));
				jObj.addProperty("job_work_user_cd_1", CommonUtil.isNull(bean.getJob_work_user_cd_1()));
				jObj.addProperty("job_work_user_cd_2", CommonUtil.isNull(bean.getJob_work_user_cd_2()));
				jObj.addProperty("job_work_user_cd_3", CommonUtil.isNull(bean.getJob_work_user_cd_3()));
				jObj.addProperty("job_grp", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_grp_nm", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_nm", CommonUtil.isNull(bean.getJob_nm()));
				jObj.addProperty("job_desc", CommonUtil.isNull(bean.getJob_desc()));
				jObj.addProperty("err_desc", CommonUtil.isNull(bean.getErr_desc()));

				jObj.addProperty("job_class", CommonUtil.isNull(bean.getJob_class()));
				jObj.addProperty("max_wait", CommonUtil.isNull(bean.getMax_wait()));

				jObj.addProperty("user_cd", CommonUtil.isNull(bean.getUser_cd()));
				jObj.addProperty("user_nm", CommonUtil.isNull(bean.getUser_nm()));
				jObj.addProperty("dept_nm", CommonUtil.isNull(bean.getDept_nm()));
				jObj.addProperty("duty_nm", CommonUtil.isNull(bean.getDuty_nm()));

				jObj.addProperty("user_cd_1", CommonUtil.isNull(bean.getUser_cd_1()));
				jObj.addProperty("user_nm_1", CommonUtil.isNull(bean.getUser_nm_1()));
				jObj.addProperty("dept_nm_1", CommonUtil.isNull(bean.getDept_nm_1()));
				jObj.addProperty("duty_nm_1", CommonUtil.isNull(bean.getDuty_nm_1()));

				jObj.addProperty("user_cd_2", CommonUtil.isNull(bean.getUser_cd_2()));
				jObj.addProperty("user_nm_2", CommonUtil.isNull(bean.getUser_nm_2()));
				jObj.addProperty("dept_nm_2", CommonUtil.isNull(bean.getDept_nm_2()));
				jObj.addProperty("duty_nm_2", CommonUtil.isNull(bean.getDuty_nm_2()));

				jObj.addProperty("user_cd_3", CommonUtil.isNull(bean.getUser_cd_3()));
				jObj.addProperty("user_nm_3", CommonUtil.isNull(bean.getUser_nm_3()));
				jObj.addProperty("dept_nm_3", CommonUtil.isNull(bean.getDept_nm_3()));
				jObj.addProperty("duty_nm_3", CommonUtil.isNull(bean.getDuty_nm_3()));

				jObj.addProperty("group_cd", CommonUtil.isNull(bean.getGroup_cd()));
				jObj.addProperty("group_nm", CommonUtil.isNull(bean.getGroup_nm()));
				
				jObj.addProperty("bypass_yn", bean.getBypass_yn());
				jObj.addProperty("force_ok", bean.getForce_ok());

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void actJobAlarmList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("order_ymd", bean.getOrder_ymd());
				jObj.addProperty("job_id", bean.getJob_id());
				jObj.addProperty("log_seq", bean.getLog_seq());

				jObj.addProperty("run_cnt", bean.getRun_cnt());
				jObj.addProperty("log_gb", bean.getLog_gb());
				jObj.addProperty("log_gb_nm", CommonUtil.getMessage("JOB.ALARM.LOG.GB." + bean.getLog_gb()));
				jObj.addProperty("log_msg", CommonUtil.isNull(bean.getLog_msg()));
				jObj.addProperty("err_act", CommonUtil.isNull(bean.getErr_act()));

				jObj.addProperty("err_gb", CommonUtil.isNull(bean.getErr_gb()));
				jObj.addProperty("err_cd", CommonUtil.isNull(bean.getErr_cd()));
				jObj.addProperty("err_content", CommonUtil.isNull(bean.getErr_content()));
				jObj.addProperty("err_pgm", CommonUtil.isNull(bean.getErr_pgm()));
				jObj.addProperty("err_ymd", CommonUtil.isNull(bean.getErr_ymd()));
				jObj.addProperty("err_time_h", CommonUtil.isNull(bean.getErr_time_h()));
				jObj.addProperty("err_time_m", CommonUtil.isNull(bean.getErr_time_m()));
				jObj.addProperty("err_new_yn", CommonUtil.isNull(bean.getErr_new_yn()));
				jObj.addProperty("err_user_cd", CommonUtil.isNull(bean.getErr_user_cd()));
				jObj.addProperty("err_user_nm", CommonUtil.isNull(bean.getErr_user_nm()));

				String err_date_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getErr_ymd()))) {
					err_date_time = CommonUtil.getDateFormat(1, bean.getErr_ymd());
					err_date_time += " " + bean.getErr_time_h() + ":" + bean.getErr_time_m();
				}
				String err_nm = CommonUtil.getMessage("JOB.ALARM.ERR.GB." + CommonUtil.isNull(bean.getErr_gb()));
				if (!"".equals(CommonUtil.isNull(bean.getErr_nm()))) {
					err_nm = "[" + err_nm + "] " + CommonUtil.isNull(bean.getErr_nm());
				}

				jObj.addProperty("err_date_time", err_date_time);
				jObj.addProperty("err_nm", err_nm);

				jObj.addProperty("doc_cd", CommonUtil.isNull(bean.getDoc_cd()));
				jObj.addProperty("doc_state", CommonUtil.isNull(bean.getDoc_state()));
				jObj.addProperty("doc_state_nm", CommonUtil.getMessage("DOC.STATE." + bean.getDoc_state()));

				jObj.addProperty("udt_date", CommonUtil.getDateFormat(1, bean.getUdt_date()));

				jObj.addProperty("udt_gb", bean.getUdt_gb());

				jObj.addProperty("ver_seq", bean.getVer_seq());

				jObj.addProperty("sched_time_h", CommonUtil.isNull(bean.getSched_time_h()));
				jObj.addProperty("sched_time_m", CommonUtil.isNull(bean.getSched_time_m()));
				jObj.addProperty("sched_time_to_h", CommonUtil.isNull(bean.getSched_time_to_h()));
				jObj.addProperty("sched_time_to_m", CommonUtil.isNull(bean.getSched_time_to_m()));
				jObj.addProperty("crs_time_h", CommonUtil.isNull(bean.getCrs_time_h()));
				jObj.addProperty("crs_time_m", CommonUtil.isNull(bean.getCrs_time_m()));
				jObj.addProperty("cri_time_h", CommonUtil.isNull(bean.getCri_time_h()));
				jObj.addProperty("cri_time_m", CommonUtil.isNull(bean.getCri_time_m()));
				jObj.addProperty("max_time_sec", CommonUtil.isNull(bean.getMax_time_sec()));

				String sched_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_time_h()))) {
					sched_time = bean.getSched_time_h() + ":" + bean.getSched_time_m();
				}
				String sched_time_to = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_time_to_h()))) {
					sched_time_to = bean.getSched_time_to_h() + ":" + bean.getSched_time_to_m();
				}
				String crs_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))) {
					crs_time = bean.getCrs_time_h() + ":" + bean.getCrs_time_m();
				}
				String cri_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getCri_time_h()))) {
					cri_time = bean.getCri_time_h() + ":" + bean.getCri_time_m();
				}
				String max_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getMax_time_sec()))) {
					max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_sec()));
				}

				String time_over_yn = "N";
				if (!"".equals(crs_time) && CommonUtil.isJobTimeOver("crs", new_day_h, bean)) {
					time_over_yn = "Y";
					crs_time = "<span style='color:red'>" + crs_time + "</span>";
				}
				if (!"".equals(cri_time) && CommonUtil.isJobTimeOver("cri", new_day_h, bean)) {
					time_over_yn = "Y";
					cri_time = "<span style='color:red'>" + cri_time + "</span>";
				}
				if (!"".equals(max_time) && CommonUtil.isJobTimeOver("max", new_day_h, bean)) {
					time_over_yn = "Y";
					max_time = "<span style='color:red'>" + max_time + "</span>";
				}
				if (!"".equals(sched_time_to) && CommonUtil.isJobTimeOver("to", new_day_h, bean)) {
					time_over_yn = "Y";
					sched_time_to = "<span style='color:red'>" + sched_time_to + "</span>";
				}
				jObj.addProperty("time_over_yn", time_over_yn);

				jObj.addProperty("sched_time", sched_time);
				jObj.addProperty("sched_time_to", sched_time_to);
				jObj.addProperty("crs_time", crs_time);
				jObj.addProperty("cri_time", cri_time);
				jObj.addProperty("max_time", max_time);

				jObj.addProperty("job_gb", CommonUtil.isNull(bean.getJob_gb()));
				jObj.addProperty("job_gb_nm", CommonUtil.getMessage("JOB.GB." + bean.getJob_gb()));

				jObj.addProperty("cmd", CommonUtil.isNull(bean.getCmd()));
				jObj.addProperty("cmd_param", CommonUtil.isNull(bean.getCmd_param()));
				jObj.addProperty("cmd_path", CommonUtil.isNull(bean.getCmd_path()));
				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_owner", CommonUtil.isNull(bean.getCmd_owner()));
				jObj.addProperty("cmd_node_user_cd", CommonUtil.isNull(bean.getCmd_node_user_cd()));

				jObj.addProperty("cmd_node_r", CommonUtil.isNull(bean.getCmd_node_r()));

				jObj.addProperty("str_input", CommonUtil.isNull(bean.getStr_input()));
				jObj.addProperty("str_suc", CommonUtil.isNull(bean.getStr_suc()));
				jObj.addProperty("str_err", CommonUtil.isNull(bean.getStr_err()));

				jObj.addProperty("cyclic_yn", CommonUtil.isNull(bean.getCyclic_yn()));
				jObj.addProperty("cyclic_start_gb", CommonUtil.isNull(bean.getCyclic_start_gb()));
				jObj.addProperty("cyclic_min", CommonUtil.isNull(bean.getCyclic_min()));
				jObj.addProperty("cyclic_cnt", CommonUtil.isNull(bean.getCyclic_cnt()));
				jObj.addProperty("cyclic_stop_ret", CommonUtil.isNull(bean.getCyclic_stop_ret()));

				jObj.addProperty("cyclic_rerun_cnt", CommonUtil.isNull(bean.getCyclic_rerun_cnt()));

				String cyclic_info = CommonUtil.isNull(bean.getCyclic_yn());
				if ("Y".equals(cyclic_info)) {
					cyclic_info += (" - " + bean.getCyclic_start_gb() + ":" + bean.getCyclic_min() + "m("
							+ (Integer.parseInt(bean.getCyclic_rerun_cnt()) + 1) + "/" + bean.getCyclic_cnt() + ")");
					if (!"".equals(CommonUtil.isNull(bean.getCyclic_stop_ret())))
						cyclic_info += (" : " + bean.getCyclic_stop_ret());
				}
				jObj.addProperty("cyclic_info", cyclic_info);

				String job_status_to = CommonUtil.toJobStatus(new_day_h, bean.getJob_status(),
						CommonUtil.isNull(bean.getConfirm_yn()), CommonUtil.isNull(bean.getIn_job_cnt()),
						CommonUtil.isNull(bean.getOrder_ymd_r()), CommonUtil.isNull(bean.getSched_time_h()),
						CommonUtil.isNull(bean.getSched_time_m()), CommonUtil.isNull(bean.getAg_wait()));
				String job_status_nm = CommonUtil.getMessage("JOB.STATUS.GB." + job_status_to);
				String job_status_nm_c = "<span style='font-weight:bold;color:"
						+ CommonUtil.getMessage("JOB.STATUS.GB." + job_status_to + ".COLOR") + "'>" + job_status_nm
						+ "</span>";

				jObj.addProperty("job_status", bean.getJob_status());
				jObj.addProperty("job_status_to", job_status_to);
				jObj.addProperty("job_status_nm", job_status_nm);
				jObj.addProperty("job_status_nm_c", job_status_nm_c);
				jObj.addProperty("start_date", CommonUtil.getDateFormat(1, bean.getStart_date()));
				jObj.addProperty("end_date", CommonUtil.getDateFormat(1, bean.getEnd_date()));
				jObj.addProperty("elapsed_time", CommonUtil.getDiffTime(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));
				jObj.addProperty("elapsed_time_sec", CommonUtil.getDiffTimeSec(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));

				jObj.addProperty("job_kind", CommonUtil.isNull(bean.getJob_kind()));
				jObj.addProperty("job_kind_nm", CommonUtil.getMessage("JOB.KIND." + bean.getJob_kind()));
				jObj.addProperty("job_work", CommonUtil.isNull(bean.getJob_work()));
				jObj.addProperty("job_work_nm", CommonUtil.isNull(bean.getJob_work_nm()));
				jObj.addProperty("job_work_user_cd", CommonUtil.isNull(bean.getJob_work_user_cd()));
				jObj.addProperty("job_work_user_cd_1", CommonUtil.isNull(bean.getJob_work_user_cd_1()));
				jObj.addProperty("job_work_user_cd_2", CommonUtil.isNull(bean.getJob_work_user_cd_2()));
				jObj.addProperty("job_work_user_cd_3", CommonUtil.isNull(bean.getJob_work_user_cd_3()));
				jObj.addProperty("job_grp", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_grp_nm", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_nm", CommonUtil.isNull(bean.getJob_nm()));
				jObj.addProperty("job_desc", CommonUtil.isNull(bean.getJob_desc()));
				jObj.addProperty("err_desc", CommonUtil.isNull(bean.getErr_desc()));

				jObj.addProperty("job_class", CommonUtil.isNull(bean.getJob_class()));
				jObj.addProperty("max_wait", CommonUtil.isNull(bean.getMax_wait()));

				jObj.addProperty("user_cd", CommonUtil.isNull(bean.getUser_cd()));
				jObj.addProperty("user_nm", CommonUtil.isNull(bean.getUser_nm()));
				jObj.addProperty("dept_nm", CommonUtil.isNull(bean.getDept_nm()));
				jObj.addProperty("duty_nm", CommonUtil.isNull(bean.getDuty_nm()));

				jObj.addProperty("user_cd_1", CommonUtil.isNull(bean.getUser_cd_1()));
				jObj.addProperty("user_nm_1", CommonUtil.isNull(bean.getUser_nm_1()));
				jObj.addProperty("dept_nm_1", CommonUtil.isNull(bean.getDept_nm_1()));
				jObj.addProperty("duty_nm_1", CommonUtil.isNull(bean.getDuty_nm_1()));

				jObj.addProperty("user_cd_2", CommonUtil.isNull(bean.getUser_cd_2()));
				jObj.addProperty("user_nm_2", CommonUtil.isNull(bean.getUser_nm_2()));
				jObj.addProperty("dept_nm_2", CommonUtil.isNull(bean.getDept_nm_2()));
				jObj.addProperty("duty_nm_2", CommonUtil.isNull(bean.getDuty_nm_2()));

				jObj.addProperty("user_cd_3", CommonUtil.isNull(bean.getUser_cd_3()));
				jObj.addProperty("user_nm_3", CommonUtil.isNull(bean.getUser_nm_3()));
				jObj.addProperty("dept_nm_3", CommonUtil.isNull(bean.getDept_nm_3()));
				jObj.addProperty("duty_nm_3", CommonUtil.isNull(bean.getDuty_nm_3()));
				
				jObj.addProperty("group_cd", CommonUtil.isNull(bean.getGroup_cd()));
				jObj.addProperty("group_nm", CommonUtil.isNull(bean.getGroup_nm()));

				jObj.addProperty("bypass_yn", bean.getBypass_yn());
				jObj.addProperty("force_ok", bean.getForce_ok());

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void defSvrGrpCntList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("svr_grp", bean.getSvr_grp());
				jObj.addProperty("svr_grp_s", CommonUtil.isNull(bean.getSvr_grp_s()));

				jObj.addProperty("cnt_total", CommonUtil.comma(bean.getCnt_total()));

				jObj.addProperty("cnt_approval_y", CommonUtil.comma(bean.getCnt_approval_y()));
				jObj.addProperty("cnt_approval_n", CommonUtil.comma(bean.getCnt_approval_n()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void actSvrGrpCntList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("svr_grp", bean.getSvr_grp());
				jObj.addProperty("svr_grp_s", CommonUtil.isNull(bean.getSvr_grp_s()));

				jObj.addProperty("cnt_total", CommonUtil.comma(bean.getCnt_total()));
				jObj.addProperty("cnt_wait", CommonUtil.comma(bean.getCnt_wait()));
				jObj.addProperty("cnt_running", CommonUtil.comma(bean.getCnt_running()));
				jObj.addProperty("cnt_error", CommonUtil.comma(bean.getCnt_error()));
				jObj.addProperty("cnt_success", CommonUtil.comma(bean.getCnt_success()));

				jObj.addProperty("start_date", CommonUtil.getDateFormat(1, bean.getStart_date()));
				jObj.addProperty("end_date", CommonUtil.getDateFormat(1, bean.getEnd_date()));
				jObj.addProperty("elapsed_time", CommonUtil.getDiffTime(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));
				jObj.addProperty("elapsed_time_sec", CommonUtil.getDiffTimeSec(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void defJobNodeCntList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_node_nm", CommonUtil.isNull(bean.getCmd_node_nm()));
				jObj.addProperty("cmd_node_user_nm", CommonUtil.isNull(bean.getCmd_node_user_nm()));

				jObj.addProperty("cnt_total", CommonUtil.comma(bean.getCnt_total()));

				jObj.addProperty("cnt_approval_y", CommonUtil.comma(bean.getCnt_approval_y()));
				jObj.addProperty("cnt_approval_n", CommonUtil.comma(bean.getCnt_approval_n()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void actJobNodeCntList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_node_nm", CommonUtil.isNull(bean.getCmd_node_nm()));
				jObj.addProperty("cmd_node_user_nm", CommonUtil.isNull(bean.getCmd_node_user_nm()));

				jObj.addProperty("cnt_total", CommonUtil.comma(bean.getCnt_total()));
				jObj.addProperty("cnt_wait", CommonUtil.comma(bean.getCnt_wait()));
				jObj.addProperty("cnt_running", CommonUtil.comma(bean.getCnt_running()));
				jObj.addProperty("cnt_error", CommonUtil.comma(bean.getCnt_error()));
				jObj.addProperty("cnt_success", CommonUtil.comma(bean.getCnt_success()));

				jObj.addProperty("start_date", CommonUtil.getDateFormat(1, bean.getStart_date()));
				jObj.addProperty("end_date", CommonUtil.getDateFormat(1, bean.getEnd_date()));
				jObj.addProperty("elapsed_time", CommonUtil.getDiffTime(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));
				jObj.addProperty("elapsed_time_sec", CommonUtil.getDiffTimeSec(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void defJobNodeGrpCntList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap,
			String itemType, String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_node_nm", CommonUtil.isNull(bean.getCmd_node_nm()));
				jObj.addProperty("cmd_node_user_nm", CommonUtil.isNull(bean.getCmd_node_user_nm()));

				jObj.addProperty("job_grp", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_grp_nm", CommonUtil.isNull(bean.getJob_grp()));

				jObj.addProperty("cnt_total", CommonUtil.comma(bean.getCnt_total()));

				jObj.addProperty("cnt_approval_y", CommonUtil.comma(bean.getCnt_approval_y()));
				jObj.addProperty("cnt_approval_n", CommonUtil.comma(bean.getCnt_approval_n()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void actJobNodeGrpCntList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap,
			String itemType, String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_node_nm", CommonUtil.isNull(bean.getCmd_node_nm()));
				jObj.addProperty("cmd_node_user_nm", CommonUtil.isNull(bean.getCmd_node_user_nm()));

				jObj.addProperty("job_grp", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_grp_nm", CommonUtil.isNull(bean.getJob_grp()));

				jObj.addProperty("cnt_total", CommonUtil.comma(bean.getCnt_total()));
				jObj.addProperty("cnt_wait", CommonUtil.comma(bean.getCnt_wait()));
				jObj.addProperty("cnt_running", CommonUtil.comma(bean.getCnt_running()));
				jObj.addProperty("cnt_error", CommonUtil.comma(bean.getCnt_error()));
				jObj.addProperty("cnt_success", CommonUtil.comma(bean.getCnt_success()));

				jObj.addProperty("start_date", CommonUtil.getDateFormat(1, bean.getStart_date()));
				jObj.addProperty("end_date", CommonUtil.getDateFormat(1, bean.getEnd_date()));
				jObj.addProperty("elapsed_time", CommonUtil.getDiffTime(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));
				jObj.addProperty("elapsed_time_sec", CommonUtil.getDiffTimeSec(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void defSvrGrpNodeCntList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap,
			String itemType, String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("svr_grp", bean.getSvr_grp());
				jObj.addProperty("svr_grp_s", CommonUtil.isNull(bean.getSvr_grp_s()));

				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_node_nm", CommonUtil.isNull(bean.getCmd_node_nm()));
				jObj.addProperty("cmd_node_user_nm", CommonUtil.isNull(bean.getCmd_node_user_nm()));

				jObj.addProperty("cnt_total", CommonUtil.comma(bean.getCnt_total()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void actSvrGrpNodeCntList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap,
			String itemType, String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("svr_grp", bean.getSvr_grp());
				jObj.addProperty("svr_grp_s", CommonUtil.isNull(bean.getSvr_grp_s()));

				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_node_nm", CommonUtil.isNull(bean.getCmd_node_nm()));
				jObj.addProperty("cmd_node_user_nm", CommonUtil.isNull(bean.getCmd_node_user_nm()));

				jObj.addProperty("cnt_total", CommonUtil.comma(bean.getCnt_total()));
				jObj.addProperty("cnt_wait", CommonUtil.comma(bean.getCnt_wait()));
				jObj.addProperty("cnt_running", CommonUtil.comma(bean.getCnt_running()));
				jObj.addProperty("cnt_error", CommonUtil.comma(bean.getCnt_error()));
				jObj.addProperty("cnt_success", CommonUtil.comma(bean.getCnt_success()));

				jObj.addProperty("start_date", CommonUtil.getDateFormat(1, bean.getStart_date()));
				jObj.addProperty("end_date", CommonUtil.getDateFormat(1, bean.getEnd_date()));
				jObj.addProperty("elapsed_time", CommonUtil.getDiffTime(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));
				jObj.addProperty("elapsed_time_sec", CommonUtil.getDiffTimeSec(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void defSvrGrpNodeLkList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap,
			String itemType, String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("svr_grp", bean.getSvr_grp());
				jObj.addProperty("svr_grp_s", CommonUtil.isNull(bean.getSvr_grp_s()));

				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void actSvrGrpNodeLkList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap,
			String itemType, String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("svr_grp", bean.getSvr_grp());
				jObj.addProperty("svr_grp_s", CommonUtil.isNull(bean.getSvr_grp_s()));

				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void actSvrGrpNodeGrpCntList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap,
			String itemType, String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("svr_grp", bean.getSvr_grp());
				jObj.addProperty("job_work_nm", CommonUtil.isNull(bean.getJob_work_nm()));
				jObj.addProperty("job_kind_nm", CommonUtil.getMessage("JOB.KIND." + bean.getJob_kind()));
				jObj.addProperty("job_grp", CommonUtil.isNull(bean.getJob_grp()));

				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_node_nm", CommonUtil.isNull(bean.getCmd_node_nm()));
				jObj.addProperty("cmd_node_user_nm", CommonUtil.isNull(bean.getCmd_node_user_nm()));

				jObj.addProperty("cnt_total", CommonUtil.comma(bean.getCnt_total()));
				jObj.addProperty("cnt_wait", CommonUtil.comma(bean.getCnt_wait()));
				jObj.addProperty("cnt_running", CommonUtil.comma(bean.getCnt_running()));
				jObj.addProperty("cnt_error", CommonUtil.comma(bean.getCnt_error()));
				jObj.addProperty("cnt_success", CommonUtil.comma(bean.getCnt_success()));

				jObj.addProperty("start_date", CommonUtil.getDateFormat(1, bean.getStart_date()));
				jObj.addProperty("end_date", CommonUtil.getDateFormat(1, bean.getEnd_date()));
				jObj.addProperty("elapsed_time", CommonUtil.getDiffTime(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));
				jObj.addProperty("elapsed_time_sec", CommonUtil.getDiffTimeSec(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void chkNodeItemList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("order_ymd", bean.getOrder_ymd());
				jObj.addProperty("job_id", bean.getJob_id());
				jObj.addProperty("ver_seq", bean.getVer_seq());

				jObj.addProperty("sched_time_h", CommonUtil.isNull(bean.getSched_time_h()));
				jObj.addProperty("sched_time_m", CommonUtil.isNull(bean.getSched_time_m()));
				jObj.addProperty("sched_time_to_h", CommonUtil.isNull(bean.getSched_time_to_h()));
				jObj.addProperty("sched_time_to_m", CommonUtil.isNull(bean.getSched_time_to_m()));
				jObj.addProperty("crs_time_h", CommonUtil.isNull(bean.getCrs_time_h()));
				jObj.addProperty("crs_time_m", CommonUtil.isNull(bean.getCrs_time_m()));
				jObj.addProperty("cri_time_h", CommonUtil.isNull(bean.getCri_time_h()));
				jObj.addProperty("cri_time_m", CommonUtil.isNull(bean.getCri_time_m()));
				jObj.addProperty("max_time_sec", CommonUtil.isNull(bean.getMax_time_sec()));

				String sched_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_time_h()))) {
					sched_time = bean.getSched_time_h() + ":" + bean.getSched_time_m();
				}
				String sched_time_to = "";
				if (!"".equals(CommonUtil.isNull(bean.getSched_time_to_h()))) {
					sched_time_to = bean.getSched_time_to_h() + ":" + bean.getSched_time_to_m();
				}
				String crs_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))) {
					crs_time = bean.getCrs_time_h() + ":" + bean.getCrs_time_m();
				}
				String cri_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getCri_time_h()))) {
					cri_time = bean.getCri_time_h() + ":" + bean.getCri_time_m();
				}
				String max_time = "";
				if (!"".equals(CommonUtil.isNull(bean.getMax_time_sec()))) {
					max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_sec()));
				}

				String time_over_yn = "N";
				if (!"".equals(crs_time) && CommonUtil.isJobTimeOver("crs", new_day_h, bean)) {
					time_over_yn = "Y";
					crs_time = "<span style='color:red'>" + crs_time + "</span>";
				}
				if (!"".equals(cri_time) && CommonUtil.isJobTimeOver("cri", new_day_h, bean)) {
					time_over_yn = "Y";
					cri_time = "<span style='color:red'>" + cri_time + "</span>";
				}
				if (!"".equals(max_time) && CommonUtil.isJobTimeOver("max", new_day_h, bean)) {
					time_over_yn = "Y";
					max_time = "<span style='color:red'>" + max_time + "</span>";
				}
				if (!"".equals(sched_time_to) && CommonUtil.isJobTimeOver("to", new_day_h, bean)) {
					time_over_yn = "Y";
					sched_time_to = "<span style='color:red'>" + sched_time_to + "</span>";
				}
				jObj.addProperty("time_over_yn", time_over_yn);

				jObj.addProperty("sched_time", sched_time);
				jObj.addProperty("sched_time_to", sched_time_to);
				jObj.addProperty("crs_time", crs_time);
				jObj.addProperty("cri_time", cri_time);
				jObj.addProperty("max_time", max_time);

				jObj.addProperty("job_gb", CommonUtil.isNull(bean.getJob_gb()));

				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_node_user_cd", CommonUtil.isNull(bean.getCmd_node_user_cd()));

				jObj.addProperty("job_work", CommonUtil.isNull(bean.getJob_work()));
				jObj.addProperty("job_work_nm", CommonUtil.isNull(bean.getJob_work_nm()));
				jObj.addProperty("job_work_user_cd", CommonUtil.isNull(bean.getJob_work_user_cd()));
				jObj.addProperty("job_work_user_cd_1", CommonUtil.isNull(bean.getJob_work_user_cd_1()));
				jObj.addProperty("job_work_user_cd_2", CommonUtil.isNull(bean.getJob_work_user_cd_2()));
				jObj.addProperty("job_work_user_cd_3", CommonUtil.isNull(bean.getJob_work_user_cd_3()));
				jObj.addProperty("job_grp", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_grp_nm", CommonUtil.isNull(bean.getJob_grp()));

				jObj.addProperty("job_nm", CommonUtil.isNull(bean.getJob_nm()));
				jObj.addProperty("job_desc", CommonUtil.isNull(bean.getJob_desc()));
				jObj.addProperty("err_desc", CommonUtil.isNull(bean.getErr_desc()));

				jObj.addProperty("job_class", CommonUtil.isNull(bean.getJob_class()));
				jObj.addProperty("max_wait", CommonUtil.isNull(bean.getMax_wait()));

				jObj.addProperty("user_cd", CommonUtil.isNull(bean.getUser_cd()));
				jObj.addProperty("user_nm", CommonUtil.isNull(bean.getUser_nm()));
				jObj.addProperty("dept_nm", CommonUtil.isNull(bean.getDept_nm()));
				jObj.addProperty("duty_nm", CommonUtil.isNull(bean.getDuty_nm()));

				jObj.addProperty("user_cd_1", CommonUtil.isNull(bean.getUser_cd_1()));
				jObj.addProperty("user_nm_1", CommonUtil.isNull(bean.getUser_nm_1()));
				jObj.addProperty("dept_nm_1", CommonUtil.isNull(bean.getDept_nm_1()));
				jObj.addProperty("duty_nm_1", CommonUtil.isNull(bean.getDuty_nm_1()));

				jObj.addProperty("user_cd_2", CommonUtil.isNull(bean.getUser_cd_2()));
				jObj.addProperty("user_nm_2", CommonUtil.isNull(bean.getUser_nm_2()));
				jObj.addProperty("dept_nm_2", CommonUtil.isNull(bean.getDept_nm_2()));
				jObj.addProperty("duty_nm_2", CommonUtil.isNull(bean.getDuty_nm_2()));

				jObj.addProperty("user_cd_3", CommonUtil.isNull(bean.getUser_cd_3()));
				jObj.addProperty("user_nm_3", CommonUtil.isNull(bean.getUser_nm_3()));
				jObj.addProperty("dept_nm_3", CommonUtil.isNull(bean.getDept_nm_3()));
				jObj.addProperty("duty_nm_3", CommonUtil.isNull(bean.getDuty_nm_3()));

				String job_status_to = CommonUtil.toJobStatus(new_day_h, bean.getJob_status(),
						CommonUtil.isNull(bean.getConfirm_yn()), CommonUtil.isNull(bean.getIn_job_cnt()),
						CommonUtil.isNull(bean.getOrder_ymd_r()), CommonUtil.isNull(bean.getSched_time_h()),
						CommonUtil.isNull(bean.getSched_time_m()), CommonUtil.isNull(bean.getAg_wait()));
				String job_status_nm = CommonUtil.getMessage("JOB.STATUS.GB." + job_status_to);
				String job_status_nm_c = "<span style='font-weight:bold;color:"
						+ CommonUtil.getMessage("JOB.STATUS.GB." + job_status_to + ".COLOR") + "'>" + job_status_nm
						+ "</span>";

				jObj.addProperty("run_cnt", CommonUtil.isNull(bean.getRun_cnt()));
				jObj.addProperty("job_status", bean.getJob_status());
				jObj.addProperty("job_status_to", job_status_to);
				jObj.addProperty("job_status_nm", job_status_nm);
				jObj.addProperty("job_status_nm_c", job_status_nm_c);
				jObj.addProperty("start_date", CommonUtil.getDateFormat(1, bean.getStart_date()));
				jObj.addProperty("end_date", CommonUtil.getDateFormat(1, bean.getEnd_date()));

				jObj.addProperty("sysout", CommonUtil.toHtmlEnc(CommonUtil.getSysoutOnly(bean.getSysout())));
				jObj.addProperty("chk_yn", CommonUtil.isNull(bean.getChk_yn()));
				jObj.addProperty("chk_content", CommonUtil.isNull(bean.getChk_content()));
				jObj.addProperty("udt_date", CommonUtil.getDateFormat(1, bean.getUdt_date()));
				jObj.addProperty("udt_user_cd", CommonUtil.isNull(bean.getUdt_user_cd()));
				jObj.addProperty("udt_user_nm", CommonUtil.isNull(bean.getUdt_user_nm()));
				jObj.addProperty("udt_dept_nm", CommonUtil.isNull(bean.getUdt_dept_nm()));
				jObj.addProperty("udt_duty_nm", CommonUtil.isNull(bean.getUdt_duty_nm()));

				jObj.addProperty("compare_diff_yn", CommonUtil.isNull(bean.getCompare_diff_yn()));
				jObj.addProperty("order_ymd_diff", CommonUtil.isNull(bean.getOrder_ymd_diff()));
				jObj.addProperty("run_cnt_diff", CommonUtil.isNull(bean.getRun_cnt_diff()));
				jObj.addProperty("group_nm", CommonUtil.isNull(bean.getGroup_nm()));
				jObj.addProperty("cyclic_yn", CommonUtil.isNull(bean.getCyclic_yn()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void chkSysNodeItemList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap,
			String itemType, String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();

			int title_num = 0;
			String str_title_num = "0,0";
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);
				JsonObject jObj = new JsonObject();
				String chk_content = CommonUtil.isNull(bean.getChk_content());

				if (!"".equals(chk_content) && "OU".equals(CommonUtil.isNull(bean.getJob_gb()))
						&& !"03".equals(CommonUtil.isNull(bean.getChk_status()))
						&& !"10".equals(CommonUtil.isNull(bean.getChk_status()))) {
					net.sf.json.JSONObject _jObj = net.sf.json.JSONObject.fromObject(chk_content);
					if (!CommonUtil.isNull(_jObj.get("LAMP")).equals("")) {
						if (title_num < _jObj.size()) {
							title_num = _jObj.size();
							str_title_num = title_num + "," + i;
						}
					}
				}
			}
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("order_ymd", bean.getOrder_ymd());
				jObj.addProperty("job_id", bean.getJob_id());

				jObj.addProperty("run_cnt", CommonUtil.isNull(bean.getRun_cnt()));
				jObj.addProperty("chk_status", CommonUtil.isNull(bean.getChk_status()));
				String chk_content = CommonUtil.isNull(bean.getChk_content());
				if (!"".equals(chk_content) && !chk_content.contains("LAMP")
						&& "OU".equals(CommonUtil.isNull(bean.getJob_gb()))
						&& !"03".equals(CommonUtil.isNull(bean.getChk_status()))
						&& !"10".equals(CommonUtil.isNull(bean.getChk_status()))) {

					net.sf.json.JSONObject _jObj = net.sf.json.JSONObject.fromObject(chk_content);
					if (CommonUtil.isNull(_jObj.get("LAMP")).equals("")) {
						String chk_u = CommonUtil.isNull(_jObj.get("U"));
						String chk_g = CommonUtil.isNull(_jObj.get("G"));
						String chk_v = CommonUtil.isNull(_jObj.get("V"));
						String chk_w = CommonUtil.isNull(_jObj.get("W"));
						String chk_c = CommonUtil.isNull(_jObj.get("C"));

						chk_content = chk_v + chk_u + " (" + chk_w + "/" + chk_c + ")";
					}
				}

				jObj.addProperty("title_num", str_title_num);
				jObj.addProperty("chk_content", chk_content);

				jObj.addProperty("ins_date", CommonUtil.getDateFormat(1, bean.getIns_date()));

				jObj.addProperty("ver_seq", bean.getVer_seq());
				jObj.addProperty("job_gb", CommonUtil.isNull(bean.getJob_gb()));
				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_owner", CommonUtil.isNull(bean.getCmd_owner()));

				jObj.addProperty("job_work", CommonUtil.isNull(bean.getJob_work()));
				jObj.addProperty("job_work_nm", CommonUtil.isNull(bean.getJob_work_nm()));
				jObj.addProperty("job_grp", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_nm", CommonUtil.isNull(bean.getJob_nm()));
				jObj.addProperty("job_class", CommonUtil.isNull(bean.getJob_class()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void chkSysNodeItemReportList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap,
			String itemType, String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			String system_gb = "";
			int j = 0;

			int sum_total = 0;
			int sum_ok = 0;
			int sum_caution = 0;
			int sum_nok = 0;
			int sum_chk_error = 0;
			int sum_danger = 0;
			int sum_error = 0;

			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				int cnt_error = 0;

				if (system_gb.equals("")) {
					system_gb = CommonUtil.isNull(bean.getSystem_gb());
				}

				if (!system_gb.equals(CommonUtil.isNull(bean.getSystem_gb()))) {
					jObj = new JsonObject();
					jObj.addProperty("grid_idx", j++);
					jObj.addProperty("system_gb", CommonUtil.getMessage("SVR.SYS.GB." + system_gb));
					jObj.addProperty("category", "");
					jObj.addProperty("job_work_nm", "Total");

					jObj.addProperty("cnt_total", sum_total);

					jObj.addProperty("cnt_ok", sum_ok);
					jObj.addProperty("cnt_caution", sum_caution);
					jObj.addProperty("cnt_nok", sum_nok);
					jObj.addProperty("cnt_chk_error", sum_chk_error);
					jObj.addProperty("cnt_danger", sum_danger);
					jObj.addProperty("cnt_error", sum_error);

					system_gb = CommonUtil.isNull(bean.getSystem_gb());

					sum_total = 0;
					sum_ok = 0;
					sum_caution = 0;
					sum_nok = 0;
					sum_chk_error = 0;
					sum_danger = 0;
					sum_error = 0;

					if (i > 0)
						sb.append(",");
					sb.append(jObj.toString());
					if (i > 0 && (i % 1000) == 0) {
						out.print(sb.toString());
						out.flush();
						sb.setLength(0);
					}
				}

				jObj.addProperty("grid_idx", j++);

				jObj.addProperty("system_gb",
						CommonUtil.getMessage("SVR.SYS.GB." + CommonUtil.isNull(bean.getSystem_gb())));
				jObj.addProperty("category", CommonUtil.isNull(bean.getCategory()));
				jObj.addProperty("job_work_nm", CommonUtil.isNull(bean.getJob_work_nm()));

				jObj.addProperty("cnt_total", CommonUtil.isNull(bean.getCnt_total()));

				jObj.addProperty("cnt_ok", CommonUtil.isNull(bean.getCnt_ok()));
				jObj.addProperty("cnt_caution", CommonUtil.isNull(bean.getCnt_caution()));
				jObj.addProperty("cnt_nok", CommonUtil.isNull(bean.getCnt_nok()));
				jObj.addProperty("cnt_chk_error", CommonUtil.isNull(bean.getCnt_chk_error()));
				jObj.addProperty("cnt_danger", CommonUtil.isNull(bean.getCnt_danger()));

				cnt_error += Integer.parseInt(CommonUtil.isNull(bean.getCnt_nok(), "0"));
				cnt_error += Integer.parseInt(CommonUtil.isNull(bean.getCnt_chk_error(), "0"));
				cnt_error += Integer.parseInt(CommonUtil.isNull(bean.getCnt_danger(), "0"));

				jObj.addProperty("cnt_error", cnt_error);

				sum_total += Integer.parseInt(CommonUtil.isNull(bean.getCnt_total(), "0"));
				sum_ok += Integer.parseInt(CommonUtil.isNull(bean.getCnt_ok(), "0"));
				sum_caution += Integer.parseInt(CommonUtil.isNull(bean.getCnt_caution(), "0"));
				sum_nok += Integer.parseInt(CommonUtil.isNull(bean.getCnt_nok(), "0"));
				sum_chk_error += Integer.parseInt(CommonUtil.isNull(bean.getCnt_chk_error(), "0"));
				sum_danger += Integer.parseInt(CommonUtil.isNull(bean.getCnt_danger(), "0"));
				sum_error += cnt_error;

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			JsonObject jObj = new JsonObject();
			jObj.addProperty("grid_idx", j++);
			jObj.addProperty("system_gb", CommonUtil.getMessage("SVR.SYS.GB." + system_gb));
			jObj.addProperty("category", "");
			jObj.addProperty("job_work_nm", "Total");

			jObj.addProperty("cnt_total", sum_total);

			jObj.addProperty("cnt_ok", sum_ok);
			jObj.addProperty("cnt_caution", sum_caution);
			jObj.addProperty("cnt_nok", sum_nok);
			jObj.addProperty("cnt_chk_error", sum_chk_error);
			jObj.addProperty("cnt_danger", sum_danger);
			jObj.addProperty("cnt_error", sum_error);

			sb.append(",");
			sb.append(jObj.toString());
			out.print(sb.toString());
			out.flush();
			sb.setLength(0);

			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void planDefLkList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_node_nm", CommonUtil.isNull(bean.getCmd_node_nm()));

				jObj.addProperty("job_grp", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_grp_nm", CommonUtil.isNull(bean.getJob_grp()));

				jObj.addProperty("cnt_total", CommonUtil.comma(bean.getCnt_total()));

				jObj.addProperty("cnt_approval_y", CommonUtil.comma(bean.getCnt_approval_y()));
				jObj.addProperty("cnt_approval_n", CommonUtil.comma(bean.getCnt_approval_n()));

				jObj.addProperty("plan", CommonUtil.isNull(bean.getPlan()));
				jObj.addProperty("in_cmd_node", CommonUtil.isNull(bean.getIn_cmd_node()));
				jObj.addProperty("in_job_grp", CommonUtil.isNull(bean.getIn_job_grp()));
				jObj.addProperty("or_grp", CommonUtil.isNull(bean.getOr_grp()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void planActLkList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_node_nm", CommonUtil.isNull(bean.getCmd_node_nm()));

				jObj.addProperty("job_grp", CommonUtil.isNull(bean.getJob_grp()));
				jObj.addProperty("job_grp_nm", CommonUtil.isNull(bean.getJob_grp()));

				jObj.addProperty("cnt_total", CommonUtil.comma(bean.getCnt_total()));
				jObj.addProperty("cnt_wait", CommonUtil.comma(bean.getCnt_wait()));
				jObj.addProperty("cnt_running", CommonUtil.comma(bean.getCnt_running()));
				jObj.addProperty("cnt_error", CommonUtil.comma(bean.getCnt_error()));
				jObj.addProperty("cnt_success", CommonUtil.comma(bean.getCnt_success()));

				jObj.addProperty("start_date", CommonUtil.getDateFormat(1, bean.getStart_date()));
				jObj.addProperty("end_date", CommonUtil.getDateFormat(1, bean.getEnd_date()));
				jObj.addProperty("elapsed_time", CommonUtil.getDiffTime(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));
				jObj.addProperty("elapsed_time_sec", CommonUtil.getDiffTimeSec(bean.getStart_date(), CommonUtil
						.isNull(bean.getEnd_date(), CommonUtil.getCurDate("YMD") + CommonUtil.getCurTime("HHMMSS"))));

				jObj.addProperty("plan", CommonUtil.isNull(bean.getPlan()));
				jObj.addProperty("in_cmd_node", CommonUtil.isNull(bean.getIn_cmd_node()));
				jObj.addProperty("in_job_grp", CommonUtil.isNull(bean.getIn_job_grp()));
				jObj.addProperty("or_grp", CommonUtil.isNull(bean.getOr_grp()));

				jObj.addProperty("start_yn", CommonUtil.isNull(bean.getStart_yn()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void planActList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("order_ymd", CommonUtil.isNull(bean.getOrder_ymd()));
				jObj.addProperty("plan", CommonUtil.isNull(bean.getPlan()));
				jObj.addProperty("plan_nm", CommonUtil.isNull(bean.getPlan_nm()));
				jObj.addProperty("job_work_user_cd", CommonUtil.isNull(bean.getJob_work_user_cd()));
				jObj.addProperty("job_work_user_cd_1", CommonUtil.isNull(bean.getJob_work_user_cd_1()));
				jObj.addProperty("job_work_user_cd_2", CommonUtil.isNull(bean.getJob_work_user_cd_2()));
				jObj.addProperty("job_work_user_cd_3", CommonUtil.isNull(bean.getJob_work_user_cd_3()));
				jObj.addProperty("start_yn", CommonUtil.isNull(bean.getStart_yn()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void kmList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<KMBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				KMBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("sc_id", CommonUtil.isNull(bean.getSc_id()));
				jObj.addProperty("sc_nm", CommonUtil.isNull(bean.getSc_nm()));
				jObj.addProperty("sc_desc", CommonUtil.isNull(bean.getSc_desc()));
				jObj.addProperty("sc_content", CommonUtil.isNull(bean.getSc_content()));

				jObj.addProperty("os_gb", CommonUtil.isNull(bean.getOs_gb()));
				jObj.addProperty("os_gb_nm",
						CommonUtil.getMessage("SVR.OS.GB." + CommonUtil.isNull(bean.getOs_gb()) + ".NM"));

				jObj.addProperty("sc_grp_m", CommonUtil.isNull(bean.getSc_grp_m()));
				jObj.addProperty("sc_grp_s", CommonUtil.isNull(bean.getSc_grp_s()));

				jObj.addProperty("user_cd", CommonUtil.isNull(bean.getUser_cd()));
				jObj.addProperty("user_nm", CommonUtil.isNull(bean.getUser_nm()));
				jObj.addProperty("dept_nm", CommonUtil.isNull(bean.getDept_nm()));
				jObj.addProperty("duty_nm", CommonUtil.isNull(bean.getDuty_nm()));

				jObj.addProperty("ins_date", CommonUtil.getDateFormat(1, bean.getIns_date()));
				jObj.addProperty("udt_date", CommonUtil.getDateFormat(1, bean.getUdt_date()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void kmBvList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<KMBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				KMBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("sc_id", CommonUtil.isNull(bean.getSc_id()));
				jObj.addProperty("sc_bv", CommonUtil.isNull(bean.getSc_bv()));
				jObj.addProperty("sc_bv_enc", "XXXXXXXXXXXXXX");
				jObj.addProperty("sc_bv_dec", CommonUtil.toCrypDec(bean.getSc_bv_enc()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void drFlowDefList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<DrFlowBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				DrFlowBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("fl_id", CommonUtil.isNull(bean.getFl_id()));
				jObj.addProperty("fl_desc", CommonUtil.isNull(bean.getFl_desc()));
				jObj.addProperty("fl_msg", CommonUtil.isNull(bean.getFl_msg()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void drFlowDefUserList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<DrFlowBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				DrFlowBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("fl_id", CommonUtil.isNull(bean.getFl_id()));

				jObj.addProperty("user_cd", CommonUtil.isNull(bean.getUser_cd()));
				jObj.addProperty("user_info",
						"[" + CommonUtil.isNull(bean.getDept_nm()) + "] " + CommonUtil.isNull(bean.getUser_nm()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void drFlowActList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<DrFlowBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				DrFlowBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("order_ymd", CommonUtil.isNull(bean.getOrder_ymd()));
				jObj.addProperty("fl_id", CommonUtil.isNull(bean.getFl_id()));
				jObj.addProperty("fl_desc", CommonUtil.isNull(bean.getFl_desc()));
				jObj.addProperty("fl_msg", CommonUtil.isNull(bean.getFl_msg()));

				jObj.addProperty("msg_date", CommonUtil.getDateFormat(1, bean.getMsg_date()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void drFlowActUserList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<DrFlowBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				DrFlowBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("order_ymd", CommonUtil.isNull(bean.getOrder_ymd()));
				jObj.addProperty("fl_id", CommonUtil.isNull(bean.getFl_id()));

				jObj.addProperty("user_cd", CommonUtil.isNull(bean.getUser_cd()));
				jObj.addProperty("user_info",
						"[" + CommonUtil.isNull(bean.getDept_nm()) + "] " + CommonUtil.isNull(bean.getUser_nm()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void jobApprovalShChkList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap,
			String itemType, String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));

				jObj.addProperty("job_id", CommonUtil.isNull(bean.getJob_id()));
				jObj.addProperty("job_nm", CommonUtil.isNull(bean.getJob_nm()));
				jObj.addProperty("cmd", CommonUtil.isNull(bean.getCmd()));
				jObj.addProperty("cmd_path", CommonUtil.isNull(bean.getCmd_path()));
				jObj.addProperty("cmd_node", CommonUtil.isNull(bean.getCmd_node()));
				jObj.addProperty("cmd_owner", CommonUtil.isNull(bean.getCmd_owner()));
				jObj.addProperty("doc_cd", CommonUtil.isNull(bean.getDoc_cd()));
				jObj.addProperty("compare_diff_yn", CommonUtil.isNull(bean.getCompare_diff_yn()));
				jObj.addProperty("sh_content_org", CommonUtil.toCrypDec(bean.getSh_content_org()));
				jObj.addProperty("sh_content_new", CommonUtil.toCrypDec(bean.getSh_content_new()));
				jObj.addProperty("udt_date", CommonUtil.getDateFormat(1, bean.getUdt_date()));

				jObj.addProperty("file_nm", CommonUtil.isNull(bean.getCmd()).split(" ")[0]);

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void orderYmdList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		String job_kind = CommonUtil.isNull(paramMap.get("job_kind"));
		String svr_grp = CommonUtil.isNull(paramMap.get("svr_grp"));
		String job_work = CommonUtil.isNull(paramMap.get("job_work"));
		String del_yn = CommonUtil.isNull(paramMap.get("del_yn"));

		List<String> itemList = MyInfo.getInstance().getOrderYmds(job_kind, svr_grp, job_work, del_yn);
		if (!(null != itemList && 0 < itemList.size())) {
			out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			out.println("<items cnt='" + itemList.size() + "' >");

			out.print("<order_ymds><![CDATA[ ");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				if (i > 0)
					sb.append(",");
				sb.append(itemList.get(i));

				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			out.print(" ]]></order_ymds>");

			out.println("</items>");
		}
	}
	
	private void orderYmdList2(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		String job_kind 	= CommonUtil.isNull(paramMap.get("job_kind"));
		String svr_grp 		= CommonUtil.isNull(paramMap.get("svr_grp"));
		String job_work 	= CommonUtil.isNull(paramMap.get("job_work"));
		String del_yn 		= CommonUtil.isNull(paramMap.get("del_yn"));
		String group_cd 	= CommonUtil.isNull(paramMap.get("group_cd"));
		String dept_cd 		= CommonUtil.isNull(paramMap.get("dept_cd"));
		System.out.println("group_cd : " + group_cd);
		System.out.println("dept_cd : " + dept_cd);
		List<String> itemList = MyInfo.getInstance().getOrderYmds2(job_kind, svr_grp, job_work, del_yn, group_cd, dept_cd);
		if (!(null != itemList && 0 < itemList.size())) {
			out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			out.println("<items cnt='" + itemList.size() + "' >");

			out.print("<order_ymds><![CDATA[ ");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				if (i > 0)
					sb.append(",");
				sb.append(itemList.get(i));

				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			out.print(" ]]></order_ymds>");

			out.println("</items>");
		}
	}

	/*
	Usage: list>   $0 R|r"
	   append> $0 C|c {User} {Cmd} {Sched}" a.sh "c" "user" "ls -alt" "* * * * *"
	   update> $0 U|u {User} {Cmd} {OldSched} {NewSched}"
	   delete> $0 D|d {User} {Cmd} {Sched}"
	*/
	private void cronList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		String cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));

		String json = "";

		out.println("<items >");
		out.println("<item >");

		try {
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE", cmd_node);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(), "0");

			String req_gb = "GETKMCRON";
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb", req_gb);
			jObj.addProperty("km", CommonUtil.toCrypEnc(CommonUtil.getKMScript("U_CRON")));

			Map<String, String> rMap = new AgentHandler(host, Integer.parseInt(port), req_gb).sendMsg(jObj.toString());
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			String r_msg = CommonUtil.isNull(rMap.get("r_msg"));

			if (!"1".equals(r_code))
				throw new Exception(r_msg);

			out.print("<json ><![CDATA[ ");
			out.print(r_msg);
			out.print(" ]]></json>");
		} catch (Exception e) {
			out.print("<error><![CDATA[" + e.getMessage() + "]]></error>");
		}

		out.println("</item>");

		out.println("</items>");

	}

	/*
	Usage: list>   $0 R|r"
	   append> $0 C|c {User} {Cmd} {Sched}" a.sh "c" "user" "ls -alt" "* * * * *"
	   update> $0 U|u {User} {Cmd} {OldSched} {NewSched}"
	   delete> $0 D|d {User} {Cmd} {Sched}"
	*/
	private void cronUpdate(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		String cmd_node = CommonUtil.isNull(paramMap.get("cmd_node"));

		String flag = CommonUtil.isNull(paramMap.get("flag"));
		String user = CommonUtil.toHtmlDec(CommonUtil.isNull(paramMap.get("owner"))).replaceAll("\"", "\\\"");
		String cmd = CommonUtil.toHtmlDec(CommonUtil.isNull(paramMap.get("cmd"))).replaceAll("\"", "\\\"");
		String sched = CommonUtil.toHtmlDec(CommonUtil.isNull(paramMap.get("sched"))).replaceAll("\"", "\\\"");
		String sched_org = CommonUtil.toHtmlDec(CommonUtil.isNull(paramMap.get("sched_org"))).replaceAll("\"", "\\\"");

		String param = flag + " \"" + user + "\" \"" + cmd + "\" ";
		if ("U".equals(flag))
			param += "\"" + sched_org + "\" \"" + sched + "\"";
		else
			param += "\"" + sched + "\"";

		out.println("<items >");
		out.println("<item >");

		try {
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE", cmd_node);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(), "0");

			String req_gb = "SETKMCRON";
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb", req_gb);
			jObj.addProperty("km", CommonUtil.toCrypEnc(CommonUtil.getKMScript("U_CRON")));
			jObj.addProperty("param", CommonUtil.toCrypEnc(param));

			Map<String, String> rMap = new AgentHandler(host, Integer.parseInt(port), req_gb).sendMsg(jObj.toString());
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			String r_msg = CommonUtil.isNull(rMap.get("r_msg"));

			out.print("<ret ><![CDATA[ ");
			out.print(r_msg);
			out.print(" ]]></ret>");
		} catch (Exception e) {
			out.print("<ret><![CDATA[" + e.getMessage() + "]]></ret>");
		}

		out.println("</item>");

		out.println("</items>");

	}

	/*  사용자목록  */
	private void userListTotal(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<UserBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				UserBean bean = itemList.get(i);

				CommonUtil.toCrypDecUserBean(bean);

				JsonObject jObj = new JsonObject();
				
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));
				jObj.addProperty("user_id", CommonUtil.isNull(bean.getUser_id()));
				jObj.addProperty("user_cd", CommonUtil.isNull(bean.getUser_cd()));
				jObj.addProperty("user_nm", CommonUtil.isNull(bean.getUser_nm()));
				jObj.addProperty("user_gb", CommonUtil.isNull(bean.getUser_gb()));
				jObj.addProperty("dept_nm", CommonUtil.isNull(bean.getDept_nm()));
				jObj.addProperty("duty_nm", CommonUtil.isNull(bean.getDuty_nm()));
				jObj.addProperty("group_nm", CommonUtil.isNull(bean.getGroup_nm()));
				jObj.addProperty("group_desc", CommonUtil.isNull(bean.getGroup_desc()));
				jObj.addProperty("group_cd", CommonUtil.isNull(bean.getGroup_cd()));
				jObj.addProperty("user_hp", CommonUtil.isNull(bean.getUser_hp()));
				jObj.addProperty("user_phone", CommonUtil.isNull(bean.getUser_phone()));
				jObj.addProperty("user_email", CommonUtil.isNull(bean.getUser_email()));
				jObj.addProperty("allow_user_ip", CommonUtil.isNull(bean.getAllow_user_ip()));
				jObj.addProperty("login_last_date", CommonUtil.getDateFormat(1, bean.getLogin_last_date()));
				jObj.addProperty("serverCnt_group", CommonUtil.isNull(bean.getServerCnt_group()));
				jObj.addProperty("serverCnt_personal", CommonUtil.isNull(bean.getServerCnt_personal()));
				jObj.addProperty("approval_auth_yn", CommonUtil.isNull(bean.getApproval_auth_yn()));
				jObj.addProperty("use_yn", CommonUtil.isNull(bean.getUse_yn()));
				jObj.addProperty("dept_cd", CommonUtil.isNull(bean.getDept_cd()));
				jObj.addProperty("duty_cd", CommonUtil.isNull(bean.getDuty_cd()));
				jObj.addProperty("fb_cmd", CommonUtil.isNull(bean.getFb_cmd())); 
				jObj.addProperty("ft_fb_word", CommonUtil.isNull(bean.getFt_fb_word()));
				jObj.addProperty("remote_remove_yn", CommonUtil.isNull(bean.getRemote_remove_yn()));
				String user_cd = CommonUtil.isNull(bean.getUser_cd());
				String group_cd = CommonUtil.isNull(bean.getGroup_cd());
				String udt_dir	=  "<a href='#'><span style='color:red; text-align:right;' onclick=\"udt_dir('"+user_cd+"','"+group_cd+"');\" >[편집]</span></a>";
				jObj.addProperty("udt_dir", udt_dir+ " " + CommonUtil.isNull(bean.getDir_nm()) );

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void agentList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			int ly_ag_cnt_on = 0;
			int ly_ag_cnt_off = 0;
			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				// 				jObj.addProperty("row_num", 	CommonUtil.comma(bean.getRow_num()));
				jObj.addProperty("c_cd", CommonUtil.isNull(bean.getC_cd()));
				jObj.addProperty("c_etc_1", CommonUtil.isNull(bean.getC_etc_1()));
				jObj.addProperty("c_etc_2", CommonUtil.isNull(bean.getC_etc_2()));
				// 				jObj.addProperty("c_etc_3", 	CommonUtil.isNull(bean.getC_etc_3()));
				// 				jObj.addProperty("c_etc_4", 	CommonUtil.isNull(bean.getC_etc_4()));
				jObj.addProperty("c_etc_4_os",
						CommonUtil.getMessage("SVR.OS.GB." + CommonUtil.isNull(bean.getC_etc_4()) + ".NM"));
				// 				jObj.addProperty("c_etc_5", 	CommonUtil.isNull(bean.getC_etc_5()));
				jObj.addProperty("c_etc_5_sg",
						CommonUtil.getMessage("SVR.SYS.GB." + CommonUtil.isNull(bean.getC_etc_5()) + ""));
				jObj.addProperty("c_etc_6", CommonUtil.isNull(bean.getC_etc_6()));

				String agent_status = CommonUtil.isNull(bean.getAgent_status());
				jObj.addProperty("conn_yn", agent_status);
				if (agent_status.equals("Y")) {
					agent_status = "Online";
					ly_ag_cnt_on++;
				} else {
					agent_status = "<span style='color:red'>Not Responding</span>";
					ly_ag_cnt_off++;
				}
				jObj.addProperty("conn_status", agent_status);
				jObj.addProperty("AG.VER", CommonUtil.isNull(bean.getAg_ver()));
				jObj.addProperty("AG.PL.VER", CommonUtil.isNull(bean.getAg_pl_ver()));
				jObj.addProperty("SERVER.HOST", CommonUtil.isNull(bean.getServer_host()));
				jObj.addProperty("SERVER.PORT", CommonUtil.isNull(bean.getServer_port()));
				jObj.addProperty("SERVER.AG.PORT", CommonUtil.isNull(bean.getServer_ag_port()));
				jObj.addProperty("AG.CUR_THREAD", CommonUtil.isNull(bean.getAg_cur_thread()));
				jObj.addProperty("AG.MAX_THREAD", CommonUtil.isNull(bean.getAg_max_thread()));
				jObj.addProperty("AG.FOR_THREAD", CommonUtil.isNull(bean.getAg_for_thread()));
				jObj.addProperty("SYSOUT.MAXDAY", CommonUtil.isNull(bean.getSysout_maxday()));
				jObj.addProperty("LOG.MAXDAY", CommonUtil.isNull(bean.getLog_maxday()));
				jObj.addProperty("FT.SIZE", CommonUtil.isNull(bean.getFt_size()));
				jObj.addProperty("SYSOUT.ERR_ALL", CommonUtil.isNull(bean.getSysout_err_all()));
				jObj.addProperty("AG_SIZE", CommonUtil.isNull(bean.getAg_size()));
				jObj.addProperty("AG_PL_SIZE", CommonUtil.isNull(bean.getAg_pl_size()));

				jObj.addProperty("use_yn", CommonUtil.isNull(bean.getUse_yn()));
				String udt_date = bean.getUdt_date();
				if (!udt_date.equals("") && udt_date.length() > 16) {
					udt_date = udt_date.substring(0, 16);
				}
				jObj.addProperty("udt_date", udt_date);

				// 				jObj.addProperty("sort", 			CommonUtil.isNull(bean.getSort()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType)) {
				out.print("] ]]></json>");

				out.println("<cnt ly_ag_cnt_on='" + ly_ag_cnt_on + "' ly_ag_cnt_off='" + ly_ag_cnt_off + "'>");
				out.println("</cnt>");
			}
			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void agentCntList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();

				jObj.addProperty("total", CommonUtil.isNull(bean.getC_etc_1()));
				jObj.addProperty("success", CommonUtil.isNull(bean.getC_etc_2()));
				jObj.addProperty("fail", CommonUtil.isNull(bean.getC_etc_3()));

				// 				String udt_date = bean.getUdt_date();
				// 				if(!udt_date.equals("") && udt_date.length() > 16) {
				// 					udt_date = udt_date.substring(0, 16);
				// 				}
				// 				jObj.addProperty("udt_date", 		udt_date);

				// 				jObj.addProperty("sort", 			CommonUtil.isNull(bean.getSort()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void ServerInfoList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("c_cd", CommonUtil.isNull(bean.getC_cd()));
				jObj.addProperty("c_nm", CommonUtil.isNull(bean.getC_nm()));
				jObj.addProperty("c_etc_1", CommonUtil.isNull(bean.getC_etc_1()));
				jObj.addProperty("c_etc_2", CommonUtil.isNull(bean.getC_etc_2()));
				jObj.addProperty("c_etc_3", CommonUtil.isNull(bean.getC_etc_3()));
				jObj.addProperty("c_etc_4", CommonUtil.isNull(bean.getC_etc_4()));
				jObj.addProperty("c_etc_6", CommonUtil.isNull(bean.getC_etc_6()));
				jObj.addProperty("c_etc_7_us", CommonUtil.isNull(bean.getC_etc_7()));
				jObj.addProperty("system_nm", CommonUtil.isNull(bean.getSystem_gb_nm()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}
	
	private void ServerInfoList_user(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("c_cd", CommonUtil.isNull(bean.getC_cd()));
				jObj.addProperty("c_nm", CommonUtil.isNull(bean.getC_nm()));
				jObj.addProperty("c_etc_1", CommonUtil.isNull(bean.getC_etc_1()));
				jObj.addProperty("c_etc_2", CommonUtil.isNull(bean.getC_etc_2()));
				jObj.addProperty("c_etc_3", CommonUtil.isNull(bean.getC_etc_3()));
				jObj.addProperty("c_etc_4", CommonUtil.isNull(bean.getC_etc_4()));
				jObj.addProperty("c_etc_6", CommonUtil.isNull(bean.getC_etc_6()));
				jObj.addProperty("c_etc_7_us", CommonUtil.isNull(bean.getC_etc_7()));
				jObj.addProperty("system_nm", CommonUtil.isNull(bean.getSystem_gb_nm()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void GroupServerList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("c_cd", CommonUtil.isNull(bean.getC_cd()));
				jObj.addProperty("c_nm", CommonUtil.isNull(bean.getC_nm()));
				jObj.addProperty("c_etc_1", CommonUtil.isNull(bean.getC_etc_1()));
				jObj.addProperty("c_etc_2", CommonUtil.isNull(bean.getC_etc_2()));
				jObj.addProperty("c_etc_3", CommonUtil.isNull(bean.getC_etc_3()));
				jObj.addProperty("c_etc_4_os", CommonUtil.isNull(bean.getC_etc_4()));
				jObj.addProperty("c_etc_5_sg", CommonUtil.isNull(bean.getSystem_gb_nm()));
				jObj.addProperty("c_etc_6", CommonUtil.isNull(bean.getC_etc_6()));
				jObj.addProperty("c_etc_7_us", CommonUtil.isNull(bean.getC_etc_7()));
				jObj.addProperty("c_etc_9", CommonUtil.isNull(bean.getC_etc_9()));
				jObj.addProperty("accountCnt", CommonUtil.isNull(bean.getAccountCnt()));
// 				jObj.addProperty("accountCnt", "<a href='#'><span style='color:orange' onclick=\"addAccount();\" >"+CommonUtil.isNull(bean.getAccountCnt())+"</span></a>");
				jObj.addProperty("group_cd", CommonUtil.isNull(bean.getGroup_cd()));
				jObj.addProperty("c_user_cd",CommonUtil.isNull(bean.getC_user_cd()));
				jObj.addProperty("c_user_nm",CommonUtil.isNull(bean.getC_user_nm()));
				jObj.addProperty("dept_nm",CommonUtil.isNull(bean.getDept_nm()));
				jObj.addProperty("duty_nm",CommonUtil.isNull(bean.getDuty_nm()));
				
				jObj.addProperty("c_user_cd_1",CommonUtil.isNull(bean.getC_user_cd_1()));
				jObj.addProperty("c_user_nm_1",CommonUtil.isNull(bean.getC_user_nm_1()));
				jObj.addProperty("dept_nm_1",CommonUtil.isNull(bean.getDept_nm_1()));
				jObj.addProperty("duty_nm_1",CommonUtil.isNull(bean.getDuty_nm_1()));
				
				jObj.addProperty("c_user_cd_2",CommonUtil.isNull(bean.getC_user_cd_2()));
				jObj.addProperty("c_user_nm_2",CommonUtil.isNull(bean.getC_user_nm_2()));
				jObj.addProperty("dept_nm_2",CommonUtil.isNull(bean.getDept_nm_2()));
				jObj.addProperty("duty_nm_2",CommonUtil.isNull(bean.getDuty_nm_2()));
				
				jObj.addProperty("c_user_cd_3",CommonUtil.isNull(bean.getC_user_cd_3()));
				jObj.addProperty("c_user_nm_3",CommonUtil.isNull(bean.getC_user_nm_3()));
				jObj.addProperty("dept_nm_3",CommonUtil.isNull(bean.getDept_nm_3()));
				jObj.addProperty("duty_nm_3",CommonUtil.isNull(bean.getDuty_nm_3()));
				jObj.addProperty("system_nm",CommonUtil.isNull(bean.getSystem_gb_nm()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}
	
	private void GroupServerList_na(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("c_cd", CommonUtil.isNull(bean.getC_cd()));
				jObj.addProperty("c_nm", CommonUtil.isNull(bean.getC_nm()));
				jObj.addProperty("c_etc_1", CommonUtil.isNull(bean.getC_etc_1()));
				jObj.addProperty("c_etc_2", CommonUtil.isNull(bean.getC_etc_2()));
				jObj.addProperty("c_etc_3", CommonUtil.isNull(bean.getC_etc_3()));
				jObj.addProperty("c_etc_4_os", CommonUtil.isNull(bean.getC_etc_4()));
				jObj.addProperty("c_etc_4", CommonUtil.isNull(bean.getC_etc_4()));
				jObj.addProperty("c_etc_5_sg", CommonUtil.isNull(bean.getSystem_gb_nm()));
				jObj.addProperty("c_etc_6", CommonUtil.isNull(bean.getC_etc_6()));
				jObj.addProperty("c_etc_7_us", CommonUtil.isNull(bean.getC_etc_7()));
				jObj.addProperty("c_etc_9", CommonUtil.isNull(bean.getC_etc_9()));
				jObj.addProperty("accountCnt", CommonUtil.isNull(bean.getAccountCnt()));
				jObj.addProperty("group_cd", CommonUtil.isNull(bean.getGroup_cd()));
				jObj.addProperty("c_user_cd",CommonUtil.isNull(bean.getC_user_cd()));
				jObj.addProperty("c_user_nm",CommonUtil.isNull(bean.getC_user_nm()));
				jObj.addProperty("dept_nm",CommonUtil.isNull(bean.getDept_nm()));
				jObj.addProperty("duty_nm",CommonUtil.isNull(bean.getDuty_nm()));
				
				jObj.addProperty("c_user_cd_1",CommonUtil.isNull(bean.getC_user_cd_1()));
				jObj.addProperty("c_user_nm_1",CommonUtil.isNull(bean.getC_user_nm_1()));
				jObj.addProperty("dept_nm_1",CommonUtil.isNull(bean.getDept_nm_1()));
				jObj.addProperty("duty_nm_1",CommonUtil.isNull(bean.getDuty_nm_1()));
				
				jObj.addProperty("c_user_cd_2",CommonUtil.isNull(bean.getC_user_cd_2()));
				jObj.addProperty("c_user_nm_2",CommonUtil.isNull(bean.getC_user_nm_2()));
				jObj.addProperty("dept_nm_2",CommonUtil.isNull(bean.getDept_nm_2()));
				jObj.addProperty("duty_nm_2",CommonUtil.isNull(bean.getDuty_nm_2()));
				
				jObj.addProperty("c_user_cd_3",CommonUtil.isNull(bean.getC_user_cd_3()));
				jObj.addProperty("c_user_nm_3",CommonUtil.isNull(bean.getC_user_nm_3()));
				jObj.addProperty("dept_nm_3",CommonUtil.isNull(bean.getDept_nm_3()));
				jObj.addProperty("duty_nm_3",CommonUtil.isNull(bean.getDuty_nm_3()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}


	private void accountList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();

			CommonBean bean = itemList.get(0);

			String accountCnt = "";
			String[] arr_accountCnt;

			accountCnt = CommonUtil.isNull(bean.getC_etc_7());
			arr_accountCnt = accountCnt.split(",");

			for (int i = 0; i < arr_accountCnt.length; i++) {

				JsonObject jObj = new JsonObject();
				jObj.addProperty("grid_idx", i);
				// 				jObj.addProperty("c_etc_7", CommonUtil.isNull(bean.getC_etc_7()));
				jObj.addProperty("c_etc_7", CommonUtil.isNull(arr_accountCnt[i]));
				jObj.addProperty("c_cd", CommonUtil.isNull(bean.getC_cd()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}
	
	private void server_accountList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			
// 			CommonBean bean = itemList.get(0);
			
// 			String accountCnt = ""; 
// 			String[] arr_accountCnt;
			
// 			accountCnt = CommonUtil.isNull(bean.getC_etc_7());
// 			arr_accountCnt = accountCnt.split(",");
			
			for (int i = 0; i < itemList.size(); i++) {
				
				CommonBean bean = itemList.get(i);
				
				JsonObject jObj = new JsonObject(); 
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("hostname", CommonUtil.isNull(bean.getHostname()));
				jObj.addProperty("owner", CommonUtil.isNull(bean.getOwner()));
				
// 				jObj.addProperty("c_etc_7", CommonUtil.isNull(bean.getC_etc_7()));
// 				jObj.addProperty("c_etc_7", CommonUtil.isNull(arr_accountCnt[i]));
// 				jObj.addProperty("c_cd", CommonUtil.isNull(bean.getC_cd()));

				if (i > 0)	sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void agentPreviewList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);
				String mgr_status = CommonUtil.isNull(bean.getMgr_status());
				String agt_status = CommonUtil.isNull(bean.getAgt_status());
				String ft_status = CommonUtil.isNull(bean.getAgt_ft_status());

				String mgrPort = CommonUtil.isNull(bean.getMgr_port());
				String agtPort = CommonUtil.isNull(bean.getAgt_port());
				String agtPortFt = CommonUtil.isNull(bean.getAgt_port_ft());

				String status = null;
				String statusHangul = null;
				
				mgrPort = mgr_status.equals("01") ? "<font color='#469840'>" + mgrPort + "</font>"
						: mgr_status.equals("02") ? "<font color='#DE4F4F'>" + mgrPort + "</font>"
						: "<font color='#FFD400'>" + mgrPort + "</font>";
				agtPort = agt_status.equals("01") ? "<font color='#469840'>" + agtPort + "</font>"
						: "<font color='#DE4F4F'>" + agtPort + "</font>";
				agtPortFt = ft_status.equals("01") ? "<font color='#469840'>" + agtPortFt + "</font>"
						: "<font color='#DE4F4F'>" + agtPortFt + "</font>";

				if (agt_status.equals("01") && ft_status.equals("01") && mgr_status.equals("01")) {
					statusHangul = "정상";
					status = "<img src='" + req.getContextPath() + "/imgs/icon_s/chk-04.png' />";
				} else if (agt_status.equals("02") && ft_status.equals("02") && mgr_status.equals("02")) {
					statusHangul = "비정상";
					status = "<img src='" + req.getContextPath() + "/imgs/icon_s/chk-12.png' />";
				} else {
					statusHangul = "일부정상";
					status = "<img src='" + req.getContextPath() + "/imgs/icon_s/chk-11.png' />";
				}

				String udt_date = CommonUtil.isNull(bean.getUdt_date());
				if (udt_date.equals("")) {
					udt_date = CommonUtil.isNull(bean.getIns_date());
				}
				
				// AGENT_IP 가 없을 경우 HOSTNAME을 빨간색으로 표시
				String strHostName = CommonUtil.isNull(bean.getHostname());
				if ( CommonUtil.isNull(bean.getAgt_ip()).equals("") ) {
					strHostName = "<font color='#DE4F4F'>" + strHostName + "</font>";
				}
				
				// AGENT_IPS 와 AGENT_IP 가 불일치 하면 HOSTNAME을 빨간색으로 표시
				boolean bAgtIpCheck	= false;
				String strAgtIp 	= CommonUtil.isNull(bean.getAgt_ip());
				String strAgtIps 	= CommonUtil.isNull(bean.getAgt_ips());
				String arrAgtIps[] 	= strAgtIps.split(",");
				
				for (int j=0;j<arrAgtIps.length;j++) {
					String agt_ip = CommonUtil.isNull(arrAgtIps[j]);
					
					if ( agt_ip.equals(strAgtIp) ) {
						bAgtIpCheck = true;
					}
				}
				if ( !bAgtIpCheck ) {
					strHostName = "<font color='#DE4F4F'>" + strHostName + "</font>";
				}
				
				String agtVer 	= CommonUtil.isNull(bean.getAgt_ver());
				String agtPlVer = CommonUtil.isNull(bean.getAgt_ver_pl());
				String agtFtVer = CommonUtil.isNull(bean.getAgt_ver_ft());
				
				String agSize 	= new File(CommonUtil.getAgFilePath()+"/"+CommonUtil.getMessage("AG.JAR")).length()+"";
				String agPlSize = new File(CommonUtil.getAgPluginFilePath()+"/"+CommonUtil.getMessage("AG.PL.JAR")).length()+"";
				String agFtSize = new File(CommonUtil.getAgFtFilePath()+"/"+CommonUtil.getMessage("AG.FT.JAR")).length()+"";
				
				String agtJarSize 		= CommonUtil.isNull(bean.getAgt_jar_size(), "0");
				String agtPluginJarSize = CommonUtil.isNull(bean.getAgt_plugin_jar_size(), "0");
				String agtFtJarSize 	= CommonUtil.isNull(bean.getAgt_ft_jar_size(), "0");
				
				String color 	= "black";
				if(!agSize.equals(agtJarSize)) color = "red";
				agtVer = "<div style='color:"+color+"' title='"+agtJarSize+"/"+agSize+"' >"+agtVer+"</div>";
				color 	= "black";
				if(!agPlSize.equals(agtPluginJarSize)) color = "red";
				agtPlVer = "<div style='color:"+color+"' title='"+agtPluginJarSize+"/"+agPlSize+"'>"+agtPlVer+"</div>";
				color 	= "black";
				if(!agFtSize.equals(agtFtJarSize)) color = "red";
				agtFtVer = "<div style='color:"+color+"' title='"+agtFtJarSize+"/"+agFtSize+"'>"+agtFtVer+"</div>";

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", 			i);
				jObj.addProperty("row_num", 			(i + 1));
				jObj.addProperty("host_name", 			strHostName);
				jObj.addProperty("os_name", 			CommonUtil.isNull(bean.getOs_name()));
				jObj.addProperty("os_ver", 				CommonUtil.isNull(bean.getOs_ver()));
				jObj.addProperty("mgr_ip", 				CommonUtil.isNull(bean.getMgr_ip()));
				jObj.addProperty("mgr_port", 			mgrPort);
				jObj.addProperty("agt_ip", 				CommonUtil.isNull(bean.getAgt_ip()));
				jObj.addProperty("agt_ips", 			CommonUtil.isNull(bean.getAgt_ips()));
				jObj.addProperty("agt_port", 			agtPort);
				jObj.addProperty("agt_mac", 			CommonUtil.isNull(bean.getAgt_mac()));
				jObj.addProperty("agt_port_ft", 		agtPortFt);
				jObj.addProperty("agt_size_ft", 		CommonUtil.isNull(bean.getAgt_size_ft()));
				jObj.addProperty("agt_home", 			CommonUtil.isNull(bean.getAgt_home()));
				jObj.addProperty("agt_user_start", 		CommonUtil.isNull(bean.getAgt_user_start()));
				jObj.addProperty("agt_ver", 			agtVer);
				jObj.addProperty("agt_ver_pl", 			agtPlVer);
				jObj.addProperty("agt_ver_ft", 			agtFtVer);
				jObj.addProperty("agt_thread_max", 		CommonUtil.isNull(bean.getAgt_thread_max()));
				jObj.addProperty("agt_thread_cur", 		CommonUtil.isNull(bean.getAgt_thread_cur()));
				jObj.addProperty("agt_thread_for", 		CommonUtil.isNull(bean.getAgt_thread_for()));
				jObj.addProperty("agt_log_period", 		CommonUtil.isNull(bean.getAgt_log_period()));
				jObj.addProperty("agt_sysout_period", 	CommonUtil.isNull(bean.getAgt_sysout_period()));
				jObj.addProperty("agt_err_all", 		CommonUtil.isNull(bean.getAgt_err_all()));
				jObj.addProperty("conn_status_hangul", 	statusHangul);
				jObj.addProperty("conn_status", 		status);
				jObj.addProperty("udt_date", 			udt_date);
				jObj.addProperty("ins_yn", 				CommonUtil.isNull(bean.getC_cd()).equals("")?"N":"Y");
				
				// 				jObj.addProperty("ins_date", 			CommonUtil.isNull(bean.getIns_date()));
				// 				jObj.addProperty("ins_user_cd", 		CommonUtil.isNull(bean.getIns_user_cd()));
				// 				jObj.addProperty("ins_user_ip", 		CommonUtil.isNull(bean.getIns_user_ip()));
				// 				jObj.addProperty("system_gb", 			CommonUtil.isNull(bean.getC_etc_5()));
				
// 				jObj.addProperty("system_gb", 			CommonUtil.getMessage("SVR.SYS.GB." + CommonUtil.isNull(bean.getC_etc_5()) + ""));
				jObj.addProperty("system_gb", 			CommonUtil.isNull(bean.getSystem_gb_nm()));
				jObj.addProperty("work_gb", 			CommonUtil.isNull(bean.getWork_gb_nm()));
				jObj.addProperty("job_owners", 			CommonUtil.isNull(bean.getJob_owners()));
				jObj.addProperty("agt_user_all", 		CommonUtil.isNull(bean.getJob_owners()));
				jObj.addProperty("c_cd", 				CommonUtil.isNull(bean.getC_cd()));

// 				String strSetting = "";
// 				strSetting += "<a href='#'><span style='color:orange' onclick=\"getAgentConnTest('"
// 						+ CommonUtil.isNull(bean.getHostname()) + "', '" + i + "');\" >[체크]</span></a> ";
// 				if (CommonUtil.isNull(bean.getC_cd()).equals("")) {
// 					strSetting = "<a href='#'><span style='color:orange' onclick=\"goPrc('ins', '"
// 							+ CommonUtil.isNull(bean.getHostname()) + "');\" >[등록]</span></a> " + strSetting;
// 					jObj.addProperty("setting", strSetting);
// 				} else {
// 					jObj.addProperty("setting", strSetting);
// 				}

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	
	private void agentPreviewCnt(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			int statOkCnt = 0;
			int statNotOkCnt = 0;
			int statWaitCnt = 0;
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);
				String mgr_status = CommonUtil.isNull(bean.getMgr_status());
				String agt_status = CommonUtil.isNull(bean.getAgt_status());
				String ft_status = CommonUtil.isNull(bean.getAgt_ft_status());

				String status = null;
				String statusHangul = null;
				

				if (agt_status.equals("01") && ft_status.equals("01") && mgr_status.equals("01")) {
					statusHangul = "정상";
					status = "<img src='" + req.getContextPath() + "/imgs/icon_s/chk-04.png' />";
					statOkCnt++;
				} else if (agt_status.equals("02") && ft_status.equals("02") && mgr_status.equals("02")) {
					statusHangul = "비정상";
					status = "<img src='" + req.getContextPath() + "/imgs/icon_s/chk-12.png' />";
					statNotOkCnt++;
				} else {
					statusHangul = "일부정상";
					status = "<img src='" + req.getContextPath() + "/imgs/icon_s/chk-11.png' />";
					statWaitCnt++;
				}
				
			}
			JsonObject jObj = new JsonObject();
			jObj.addProperty("statOkCnt", 			statOkCnt);
			jObj.addProperty("statNotOkCnt", 		statNotOkCnt);
			jObj.addProperty("statWaitCnt", 		statWaitCnt);

			sb.append(jObj.toString());
			out.print(sb.toString());
			out.flush();
			sb.setLength(0);
			
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}
	
	private void agentPreviewMsg(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {
		String req_gb 		= CommonUtil.isNull(paramMap.get("req_gb"));
		String host_name 	= CommonUtil.isNull(paramMap.get("host_name"));
		String agt_ip 		= CommonUtil.isNull(paramMap.get("agt_ip"));
		String agt_port 	= CommonUtil.isNull(paramMap.get("agt_port"));
		String agt_port_ft 	= CommonUtil.isNull(paramMap.get("agt_port_ft"));

		String output = "";
		StringBuilder sb = new StringBuilder();
		JsonObject jObj = new JsonObject();

		//에이전트 통신
		output = MyInfo.getInstance().getAgPreviewMsg(req_gb, host_name, agt_ip, agt_port, agt_port_ft);
		System.out.println("output : " + output);
		
		if(req_gb.equals("CONNCHK")) {
		//01 : 정상, 02 : 비정상
		String status[] = {"mgr_status", "agt_status", "agt_ft_status"};
		if(!"".equals(output)) {
			JsonObject jObjAgInfo = new JsonParser().parse(output).getAsJsonObject();
			for(int i = 0; i < status.length; i++) {
				JsonElement state = jObjAgInfo.get(status[i].toUpperCase());
				paramMap.put(status[i],state.getAsString());
// 				System.out.println(state.getAsString());
			}
			
			jObjAgInfo.addProperty("AG_SIZE",new File(CommonUtil.getAgFilePath()+"/"+CommonUtil.getMessage("AG.JAR")).length()+"");
			jObjAgInfo.addProperty("AG_PL_SIZE",new File(CommonUtil.getAgPluginFilePath()+"/"+CommonUtil.getMessage("AG.PL.JAR")).length()+"");
			
			String agInfo = jObjAgInfo.toString();
			jObj.addProperty("r_out", agInfo);
		}
		} else if(req_gb.equals("GETCONFS")) {
			if(output.startsWith("00")) {
			/* 매니저 -> 에이전트 실패 */
				paramMap.put("mgr_status", "02");
				jObj.addProperty("mgr_status", "02");
				
				paramMap.put("agt_status", "02");
				jObj.addProperty("agt_status", "02");
				
				paramMap.put("agt_ft_status", "02");
				jObj.addProperty("agt_ft_status", "02");
			} else if(output.startsWith("11")) {
			/* 매니저 <- 에이전트 실패 */
				paramMap.put("mgr_status", "02");
				jObj.addProperty("mgr_status", "02");
				
				paramMap.put("agt_status", "01");
				jObj.addProperty("agt_status", "01");
				
				paramMap.put("agt_ft_status", "01");
				jObj.addProperty("agt_ft_status", "01");
			} else if(output.startsWith("22")) {
			/* 매니저 <-> 에이전트 성공 */
				paramMap.put("mgr_status", "01");
				jObj.addProperty("mgr_status", "01");
				
				paramMap.put("agt_status", "01");
				jObj.addProperty("agt_status", "01");
				
				paramMap.put("agt_ft_status", "01");
				jObj.addProperty("agt_ft_status", "01");
			} else if(output.startsWith("12")) {
			/* 매니저 <- 에이전트 실패 기본 */
				paramMap.put("mgr_status", "03");
				jObj.addProperty("mgr_status", "03");
				
				paramMap.put("agt_status", "01");
				jObj.addProperty("agt_status", "01");
				
				paramMap.put("agt_ft_status", "01");
				jObj.addProperty("agt_ft_status", "01");
			} else if(output.startsWith("21")) {
			/* 매니저 <- 에이전트 실패 파일 */
				paramMap.put("mgr_status", "03");
				jObj.addProperty("mgr_status", "03");
				
				paramMap.put("agt_status", "01");
				jObj.addProperty("agt_status", "01");
				
				paramMap.put("agt_ft_status", "01");
				jObj.addProperty("agt_ft_status", "01");
			} else if(output.startsWith("20")) {
			/* 매니저 <-> 에이전트 성공 기본 */
			/* 매니저 -> 에이전트 실패 파일 */
				paramMap.put("mgr_status", "01");
				jObj.addProperty("mgr_status", "01");
				
				paramMap.put("agt_status", "01");
				jObj.addProperty("agt_status", "01");
				
				paramMap.put("agt_ft_status", "02");
				jObj.addProperty("agt_ft_status", "02");
			} else if(output.startsWith("02")) {
				/* 매니저 -> 에이전트 실패 기본 */
				/* 매니저 <-> 에이전트 성공 파일 */
				paramMap.put("mgr_status", "01");
				jObj.addProperty("mgr_status", "01");
				
				paramMap.put("agt_status", "02");
				jObj.addProperty("agt_status", "02");
				
				paramMap.put("agt_ft_status", "01");
				jObj.addProperty("agt_ft_status", "01");
			} else if(output.startsWith("01")) {
				/* 매니저 -> 에이전트 실패 기본 */
				/* 매니저 <- 에이전트 실패 파일 */
				paramMap.put("mgr_status", "03");
				jObj.addProperty("mgr_status", "03");
				
				paramMap.put("agt_status", "02");
				jObj.addProperty("agt_status", "02");
				
				paramMap.put("agt_ft_status", "01");
				jObj.addProperty("agt_ft_status", "01");
			} else if(output.startsWith("10")) {
				/* 매니저 <- 에이전트 실패 기본 */
				/* 매니저 -> 에이전트 실패 파일 */
				paramMap.put("mgr_status", "03");
				jObj.addProperty("mgr_status", "03");
				
				paramMap.put("agt_status", "01");
				jObj.addProperty("agt_status", "01");
				
				paramMap.put("agt_ft_status", "02");
				jObj.addProperty("agt_ft_status", "02");
			}
				
			if(!"".equals(output)) {
				String agInfo = output.substring(2);
				if(!"".equals(agInfo)) {
					JsonObject jObjAgInfo = new JsonParser().parse(agInfo).getAsJsonObject();
					jObjAgInfo.addProperty("AG_SIZE",new File(CommonUtil.getAgFilePath()+"/"+CommonUtil.getMessage("AG.JAR")).length()+"");
					jObjAgInfo.addProperty("AG_PL_SIZE",new File(CommonUtil.getAgPluginFilePath()+"/"+CommonUtil.getMessage("AG.PL.JAR")).length()+"");
					
					agInfo = jObjAgInfo.toString();
					jObj.addProperty("r_out", agInfo);
				}
			}
		}
		
		
		if (!"json".equals(itemType)) {
			out.println("<items >");
			out.print("<json ><![CDATA[ [");
		}

		// WS_AGENT_PREVIEW 상태 업데이트
		Map<String, Object> rMap = new HashMap<String, Object>();
		paramMap.put("flag", "status_update");
		paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
		paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
		CommonService commonService = (CommonService) CommonUtil.getSpringBean("commonService");
		try {
			rMap = commonService.dPrcAgentPreview(paramMap);

			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if (r_code.equals("1")) {
				String r_out = CommonUtil.isNull(rMap.get("r_out"));
				jObj.addProperty("sysdate", r_out);
				// 				out.println("<sysdate>" + r_out + "</sysdate>");
			}
		} catch (DefaultServiceException e) {
			jObj.addProperty("error_yn", "Y");
			// 			out.println("<error_yn>Y</error_yn>");
		} catch (Exception e) {
			jObj.addProperty("error_yn", "Y");
			// 			out.println("<error_yn>Y</error_yn>");
		}
		// WS_AGENT_PREVIEW 상태 업데이트

		sb.append(jObj.toString());
		if (sb.length() > 0) {
			out.print(sb.toString());
			out.flush();
		}

		if (!"json".equals(itemType)) {
			out.print("] ]]></json>");
			out.println("</items>");
		}
	}

	private void cronTabList_2(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {
		
		/* 기존 크론탭 파일을 읽어들이는 방식 */ 
// 		String cronTabFilePath = CommonUtil.getMessage("CRON.TAB.FILE.PATH");
// 		String strHostName = CommonUtil.isNull(paramMap.get("s_host_name"));
// 		String s_user_gb = CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB"));

// 		Gson gson = new Gson();
// 		JsonParser parser = new JsonParser();
// 		JsonArray jsonArr1 = new JsonArray();
// 		JsonObject jsonObject = new JsonObject();
// 		String json;
// 		File file = new File(cronTabFilePath);

// 		List<CommonBean> itemList2 = (List) req.getAttribute("itemList");
// 		List<Map<String, Object>> itemList = new ArrayList<Map<String, Object>>();
// 		Map<String, Object> jMap = new LinkedHashMap<String, Object>();

// 		if (file.exists()) {
// 			BufferedReader inFile = new BufferedReader(new FileReader(file));
// 			String sLine = null;
// 			while ((sLine = inFile.readLine()) != null) {
// 				//sLine = sLine.replaceAll("\'", "\"");	
// 				if (sLine.contains(strHostName)) {
// 					jsonArr1.add(sLine);
// 				}
// 			}

// 			if (jsonArr1 != null) {
// 				int jsonSize = jsonArr1.size();
// 				for (int ji = 0; ji < jsonSize; ji++) {

// 					jMap = (Map) gson.fromJson(jsonArr1.get(ji).getAsString(), jMap.getClass());
// 					if (s_user_gb.equals("99")) {
// 						itemList.add(jMap);
// 					} else {
// 						for (int kl = 0; kl < itemList2.size(); kl++) {
// 							CommonBean bean = itemList2.get(kl);
// 							String strAgentName = CommonUtil.isNull(bean.getAgent_name());
// 							String strOwner = CommonUtil.isNull(bean.getC_etc_3());

// 							if (strAgentName.equals(CommonUtil.isNull(jMap.get("Hostname")))
// 									&& strOwner.equals(CommonUtil.isNull(jMap.get("OS-User")))) {
// 								itemList.add(jMap);
// 							}
// 						}
// 					}
// 				}
// 			}

// 		}

// 		if (!(null != itemList && 0 < itemList.size())) {
// 			if (!"json".equals(itemType))
// 				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
// 		} else {
// 			if (!"json".equals(itemType))
// 				out.println("<items cnt='" + itemList.size() + "' >");

// 			if (!"json".equals(itemType))
// 				out.print("<json ><![CDATA[ [");

// 			StringBuilder sb = new StringBuilder();
// 			JsonObject jObj = new JsonObject();
// 			for (int i = 0; i < itemList.size(); i++) {
// 				Map<String, Object> itemMap = itemList.get(i);

// 				jObj.addProperty("grid_idx", i);

// 				for (Map.Entry<String, Object> itmeEntry : itemMap.entrySet()) {

// 					jObj.addProperty(itmeEntry.getKey().toString(), itmeEntry.getValue().toString());

// 				}

// 				if (i > 0)
// 					sb.append(",");
// 				sb.append(jObj.toString());
// 				if (i > 0 && (i % 1000) == 0) {
// 					out.print(sb.toString());
// 					out.flush();
// 					sb.setLength(0);
// 				}
// 			}

// 			if (sb.length() > 0) {
// 				out.print(sb.toString());
// 				out.flush();
// 			}

// 			if (!"json".equals(itemType))
// 				out.print("] ]]></json>");
// 			if (!"json".equals(itemType))
// 				out.println("</items>");  

// 		}

	}
	
	private void cronTabList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {
		
		String r_code = "";
		String r_msg = "";
		
		String host				= CommonUtil.isNull(paramMap.get("host"));
		String port				= CommonUtil.isNull(paramMap.get("port"));
		String cmd_owner		= CommonUtil.isNull(paramMap.get("s_cmd_owner")); 
		String os_gb			= CommonUtil.isNull(paramMap.get("os_gb"));
		String fvc				= CommonUtil.isNull(paramMap.get("fvc")); 
		String[] arrExpression;
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		Map<String, Object> reqMap 	= new HashMap<String, Object>();
			
		FileTransComp ftc 			= new FileTransComp();
		
		try{
			List<CommonBean> itemList = (List) req.getAttribute("itemList");
			if (!(null != itemList && 0 < itemList.size())) {
				if (!"json".equals(itemType))
					out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
			} else {
				if (!"json".equals(itemType))
					out.println("<items cnt='" + itemList.size() + "' >");

				if (!"json".equals(itemType))
					out.print("<json ><![CDATA[ [");
				
				reqMap.put("agent_addr", 	host); 
				reqMap.put("agent_port", 	port);
				reqMap.put("cmd_owner", 	cmd_owner);  
				reqMap.put("fvc", 			"fvc");
				if(os_gb.equals("LINUX")){
					reqMap.put("use_cmd", 		"crontab -l -u" + " " + cmd_owner);
				}else{
					reqMap.put("use_cmd", 		"crontab -l" + " " + cmd_owner);
				}
				
				System.out.println("reqMap : " + reqMap); 
				
				
				String sResult = ftc.excuteCm(reqMap);
				
// 				if(sResult.contains("no cron")){
// 					r_msg = "해당 계정의 크론탭 정보가 없습니다.11"; 
// 					throw new Exception(r_msg);  
// 				}
				
				StringBuilder sb = new StringBuilder();
				
				//크론탭 조회결과 null 체크
				if(!sResult.trim().isEmpty()){  
					
					System.out.println("sResult : " + sResult); 
					
					String[] cronTabCnt = sResult.split("\\n");
					
					ArrayList cronTabRows = new ArrayList();
					
					//'#'으로 시작하는 라인, 공백으로 구성된 라인 제거
					for (int i = 0; i < cronTabCnt.length; i++) {
						int j = 0;
						if(!cronTabCnt[i].trim().startsWith("#") && !cronTabCnt[i].isEmpty()){      
							cronTabRows.add(j, cronTabCnt[i]); 
							j++;
						} 
					}
			
					for (int i = 0; i < cronTabRows.size(); i++) { 
						
						CommonBean bean = itemList.get(0);
						
						String strCommand = "";

						JsonObject jObj = new JsonObject();

						jObj.addProperty("grid_idx"		, i);
						jObj.addProperty("row_num"		, CommonUtil.comma(bean.getRow_num()));
						jObj.addProperty("system_gb"	, CommonUtil.isNull(bean.getSystem_gb_nm()));
						jObj.addProperty("host_name"	, CommonUtil.isNull(bean.getC_cd()));
						jObj.addProperty("OS"			, CommonUtil.isNull(bean.getC_etc_4()));
						jObj.addProperty("IP"			, CommonUtil.isNull(bean.getC_etc_1()));
						jObj.addProperty("owner"		, CommonUtil.isNull(bean.getC_etc_7()));
						
						arrExpression = cronTabRows.get(i).toString().split("\\s+");
						String word = "";
						
						//비정상 크론식 체크로직
		 				for(int k=0; k < 3; k++){
		 					for(int a=0; a < arrExpression[k].length(); a++){
		 						word = arrExpression[k];
								if(!String.valueOf(word.charAt(a)).matches("^[0-9]*$") && !String.valueOf(word.charAt(a)).matches("[^a-zA-Z0-9\\s]")){
									r_msg = "error"; 
									jObj.addProperty("err_msg"		, r_msg);
									jObj.addProperty("err_msg_1"	, sResult);
			 					}  
		 					}
	 					}
						jObj.addProperty("minutes"		, arrExpression[0]);
						jObj.addProperty("hours"		, arrExpression[1]);
						jObj.addProperty("month"		, arrExpression[3]); 
						jObj.addProperty("day"			, arrExpression[2]);
						jObj.addProperty("dayOfWeek"	, arrExpression[4]);
						strCommand = CommonUtil.isNull(cronTabRows.get(i));
						strCommand = strCommand.substring(strCommand.indexOf(CommonUtil.isNull(arrExpression[5])));
						jObj.addProperty("command"		, strCommand);

						if (i > 0)
							sb.append(",");
						sb.append(jObj.toString());
						if (i > 0 && (i % 1000) == 0) {
							out.print(sb.toString());
							out.flush();
							sb.setLength(0);
						}
					}
					
					if (sb.length() > 0) {
						out.print(sb.toString());
						out.flush();
					}
				}else{
					System.out.println("sResult111 : " + sResult);   
					
					CommonBean bean = itemList.get(0);
					
					String strCommand = "";

					JsonObject jObj = new JsonObject();
					
					sb.append(jObj.toString()); 
					
					if (sb.length() > 0) {
						out.print(sb.toString());
						out.flush();
					} 
				}

				if (!"json".equals(itemType))
					out.print("] ]]></json>");
				if (!"json".equals(itemType))
					out.println("</items>");
			} 
			  
		} catch (Exception e) {
			out.print("<error><![CDATA[" + e.getMessage() + "1112222" + "]]></error>");
			if (!"json".equals(itemType))
				out.print("] ]]></json>"); 
			if (!"json".equals(itemType))
				out.println("</items>"); 
		}
	}
	
	private void crontab_info(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			out.println("<items cnt='" + itemList.size() + "' >");
			
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);

				out.println("<item >"); 

				out.println("<CRON_CD><![CDATA[" + CommonUtil.isNull(bean.getCron_cd()) + "]]></CRON_CD>");
				out.println("<SYSTEM_GB><![CDATA[" + CommonUtil.isNull(bean.getSystem_gb_nm()) + "]]></SYSTEM_GB>");  
				out.println("<HOST_NAME><![CDATA[" + CommonUtil.isNull(bean.getHost_name()) + "]]></HOST_NAME>");
				out.println("<OS><![CDATA[" + CommonUtil.isNull(bean.getOs()) + "]]></OS>"); 
				out.println("<IP><![CDATA[" + CommonUtil.isNull(bean.getIp()) + "]]></IP>");
				out.println("<OWNER><![CDATA[" + CommonUtil.isNull(bean.getOwner()) + "]]></OWNER>");
				out.println("<MINUTES><![CDATA[" + CommonUtil.isNull(bean.getMinutes()) + "]]></MINUTES>");
				out.println("<HOURS><![CDATA[" + CommonUtil.isNull(bean.getHours()) + "]]></HOURS>");
				out.println("<DAYS><![CDATA[" + CommonUtil.isNull(bean.getDays()) + "]]></DAYS>");
				out.println("<MONTHS><![CDATA[" + CommonUtil.isNull(bean.getMonths()) + "]]></MONTHS>");
				out.println("<DAYOFWEEK><![CDATA[" + CommonUtil.isNull(bean.getDayofweek()) + "]]></DAYOFWEEK>");
				out.println("<COMMAND><![CDATA[" + CommonUtil.isNull(bean.getCommand()) + "]]></COMMAND>");
				
				out.println("</item>");
			}
			out.println("</items>");
		}
	}


	//21.07.05 관리자-작업설정관리-계정관리 페이지 추가
	private void ownerList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			out.println("<items cnt='" + itemList.size() + "' >");
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);

				out.println("<item >");

				out.println("<row_num><![CDATA[" + CommonUtil.isNull(bean.getRow_num()) + "]]></row_num>");
				out.println("<owner><![CDATA[" + CommonUtil.isNull(bean.getOwner()) + "]]></owner>");
				out.println("<ch_owner><![CDATA[" + CommonUtil.isNull(bean.getCh_owner()) + "]]></ch_owner>");

				out.println("</item>");
			}
			out.println("</items>");
		}
	}

	//21.07.09 관리자-Agent관리- 일괄 변경 추가
	private void agentPreviewList2(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);
				String agt_status = CommonUtil.isNull(bean.getAgt_status());
				String ft_status = CommonUtil.isNull(bean.getAgt_ft_status());

				String status = null;

				String udt_date = CommonUtil.isNull(bean.getUdt_date());
				if (udt_date.equals("")) {
					udt_date = CommonUtil.isNull(bean.getIns_date());
				}

				JsonObject jObj = new JsonObject();

				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", (i + 1));
				jObj.addProperty("host_name", CommonUtil.isNull(bean.getHostname()));
				jObj.addProperty("os_name", CommonUtil.isNull(bean.getOs_name()));
				jObj.addProperty("os_ver", CommonUtil.isNull(bean.getOs_ver()));
				jObj.addProperty("mgr_ip", CommonUtil.isNull(bean.getMgr_ip()));
				jObj.addProperty("mgr_port", CommonUtil.isNull(bean.getMgr_port()));
				jObj.addProperty("agt_ip", CommonUtil.isNull(bean.getAgt_ip()));
				jObj.addProperty("agt_ips", CommonUtil.isNull(bean.getAgt_ips()));
				jObj.addProperty("agt_port", CommonUtil.isNull(bean.getAgt_port()));
				jObj.addProperty("agt_mac", CommonUtil.isNull(bean.getAgt_mac()));
				jObj.addProperty("agt_port_ft", CommonUtil.isNull(bean.getAgt_port_ft()));
				jObj.addProperty("agt_size_ft", CommonUtil.isNull(bean.getAgt_size_ft()));
				jObj.addProperty("agt_home", CommonUtil.isNull(bean.getAgt_home()));
				jObj.addProperty("agt_user_start", CommonUtil.isNull(bean.getAgt_user_start()));
				jObj.addProperty("agt_ver", CommonUtil.isNull(bean.getAgt_ver()));
				jObj.addProperty("agt_ver_pl", CommonUtil.isNull(bean.getAgt_ver_pl()));
				jObj.addProperty("agt_ver_ft", 	CommonUtil.isNull(bean.getAgt_ver_ft()));
				jObj.addProperty("agt_thread_max", CommonUtil.isNull(bean.getAgt_thread_max()));
				jObj.addProperty("agt_thread_cur", CommonUtil.isNull(bean.getAgt_thread_cur()));
				jObj.addProperty("agt_thread_for", CommonUtil.isNull(bean.getAgt_thread_for()));
				jObj.addProperty("agt_log_period", CommonUtil.isNull(bean.getAgt_log_period()));
				jObj.addProperty("agt_sysout_period", CommonUtil.isNull(bean.getAgt_sysout_period()));
				jObj.addProperty("agt_err_all", CommonUtil.isNull(bean.getAgt_err_all()));
				jObj.addProperty("conn_status", status);
				jObj.addProperty("udt_date", udt_date);
				// 				jObj.addProperty("ins_date", 			CommonUtil.isNull(bean.getIns_date()));
				// 				jObj.addProperty("ins_user_cd", 		CommonUtil.isNull(bean.getIns_user_cd()));
				// 				jObj.addProperty("ins_user_ip", 		CommonUtil.isNull(bean.getIns_user_ip()));
				// 				jObj.addProperty("system_gb", 			CommonUtil.isNull(bean.getC_etc_5()));
				jObj.addProperty("system_gb",
						CommonUtil.getMessage("SVR.SYS.GB." + CommonUtil.isNull(bean.getC_etc_5()) + ""));
				jObj.addProperty("work_gb", CommonUtil.isNull(bean.getC_etc_6()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void UserServerList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
// 		System.out.println("itemList.size() : " + itemList.size()); 
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("c_cd", CommonUtil.isNull(bean.getC_cd()));
				jObj.addProperty("c_nm", CommonUtil.isNull(bean.getC_nm()));
				jObj.addProperty("c_etc_1", CommonUtil.isNull(bean.getC_etc_1()));
				jObj.addProperty("c_etc_2", CommonUtil.isNull(bean.getC_etc_2()));
				jObj.addProperty("c_etc_3", CommonUtil.isNull(bean.getC_etc_3()));
				jObj.addProperty("c_etc_4_os", CommonUtil.isNull(bean.getC_etc_4()));
				jObj.addProperty("c_etc_5_sg", CommonUtil.isNull(bean.getC_etc_5()));
				jObj.addProperty("c_etc_6", CommonUtil.isNull(bean.getC_etc_6()));
				jObj.addProperty("c_etc_7_us", CommonUtil.isNull(bean.getC_etc_7()));
				jObj.addProperty("c_etc_9", CommonUtil.isNull(bean.getC_etc_9()));
				jObj.addProperty("accountCnt", CommonUtil.isNull(bean.getAccountCnt()));
// 				jObj.addProperty("accountCnt", "<a href='#'><span style='color:orange' onclick=\"addAccount();\" >"+CommonUtil.isNull(bean.getAccountCnt())+"</span></a>");
				jObj.addProperty("user_cd", CommonUtil.isNull(bean.getUser_cd()));
				jObj.addProperty("c_user_cd",CommonUtil.isNull(bean.getC_user_cd()));
				jObj.addProperty("c_user_nm",CommonUtil.isNull(bean.getC_user_nm()));
				jObj.addProperty("dept_nm",CommonUtil.isNull(bean.getDept_nm()));
				jObj.addProperty("duty_nm",CommonUtil.isNull(bean.getDuty_nm()));
				
				jObj.addProperty("c_user_cd_1",CommonUtil.isNull(bean.getC_user_cd_1()));
				jObj.addProperty("c_user_nm_1",CommonUtil.isNull(bean.getC_user_nm_1()));
				jObj.addProperty("dept_nm_1",CommonUtil.isNull(bean.getDept_nm_1()));
				jObj.addProperty("duty_nm_1",CommonUtil.isNull(bean.getDuty_nm_1()));
				
				jObj.addProperty("c_user_cd_2",CommonUtil.isNull(bean.getC_user_cd_2()));
				jObj.addProperty("c_user_nm_2",CommonUtil.isNull(bean.getC_user_nm_2()));
				jObj.addProperty("dept_nm_2",CommonUtil.isNull(bean.getDept_nm_2()));
				jObj.addProperty("duty_nm_2",CommonUtil.isNull(bean.getDuty_nm_2()));
				
				jObj.addProperty("c_user_cd_3",CommonUtil.isNull(bean.getC_user_cd_3()));
				jObj.addProperty("c_user_nm_3",CommonUtil.isNull(bean.getC_user_nm_3()));
				jObj.addProperty("dept_nm_3",CommonUtil.isNull(bean.getDept_nm_3()));
				jObj.addProperty("duty_nm_3",CommonUtil.isNull(bean.getDuty_nm_3()));
				jObj.addProperty("system_nm",CommonUtil.isNull(bean.getSystem_gb_nm()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void userMapServerList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");

		if (!(null != itemList && 0 < itemList.size())) {
			out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			out.println("<items cnt='" + itemList.size() + "' >");
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);

				out.println("<item >");

				out.println("<user_cd><![CDATA[" + CommonUtil.isNull(bean.getUser_cd()) + "]]></user_cd>");
				out.println("<c_cd><![CDATA[" + CommonUtil.isNull(bean.getC_cd()) + "]]></c_cd>");
				out.println("<c_nm><![CDATA[" + CommonUtil.isNull(bean.getC_nm()) + "]]></c_nm>");
				out.println("<c_etc_1><![CDATA[" + CommonUtil.isNull(bean.getC_etc_1()) + "]]></c_etc_1>");
				out.println("<c_etc_2><![CDATA[" + CommonUtil.isNull(bean.getC_etc_2()) + "]]></c_etc_2>");
				out.println("<c_etc_3><![CDATA[" + CommonUtil.isNull(bean.getC_etc_3()) + "]]></c_etc_3>");
				out.println("<c_etc_4><![CDATA[" + CommonUtil.isNull(bean.getC_etc_4()) + "]]></c_etc_4>");
				out.println("<c_etc_5><![CDATA[" + CommonUtil.isNull(bean.getC_etc_5()) + "]]></c_etc_5>");
				out.println("<c_etc_6><![CDATA[" + CommonUtil.isNull(bean.getC_etc_6()) + "]]></c_etc_6>");
				out.println("<c_etc_7><![CDATA[" + CommonUtil.isNull(bean.getC_etc_7()) + "]]></c_etc_7>");
				out.println("<agt_port_ft><![CDATA[" + CommonUtil.isNull(bean.getAgt_port_ft()) + "]]></agt_port_ft>");
				out.println("<agt_home><![CDATA[" + CommonUtil.isNull(bean.getAgt_home()) + "]]></agt_home>");

				out.println("</item>");
			}
			out.println("</items>");
		}
	}

	private void remoteFileList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<AttachBean> itemList = (List) req.getAttribute("itemList");

		if (!(null != itemList && 0 < itemList.size())) {
			out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			out.println("<items cnt='" + itemList.size() + "' >");
			for (int i = 0; i < itemList.size(); i++) {
				AttachBean bean = itemList.get(i);

				out.println("<item >");

				out.println("<FILE_NAME><![CDATA[" + CommonUtil.isNull(bean.getFile_name()) + "]]></FILE_NAME>");
				out.println("<FILE_SIZE><![CDATA[" + CommonUtil.isNull(bean.getFile_size()) + "]]></FILE_SIZE>");
				out.println("<FILE_TYPE><![CDATA[" + CommonUtil.isNull(bean.getFile_type()) + "]]></FILE_TYPE>");
				out.println("<FILE_LAST_ACCESS><![CDATA[" + CommonUtil.isNull(bean.getFile_last_access())+ "]]></FILE_LAST_ACCESS>");
				out.println("<FILE_PERMISSION><![CDATA[" + CommonUtil.isNull(bean.getFile_permission())+ "]]></FILE_PERMISSION>");
				out.println("<FILE_OWNER><![CDATA[" + CommonUtil.isNull(bean.getFile_owner()) + "]]></FILE_OWNER>");
				out.println("<FILE_GROUP><![CDATA[" + CommonUtil.isNull(bean.getFile_group()) + "]]></FILE_GROUP>");
				out.println("<DIR_YN><![CDATA[" + CommonUtil.isNull(bean.getDir_yn()) + "]]></DIR_YN>");
				out.println("<FILE_HASH_CODE><![CDATA[" + CommonUtil.isNull(bean.getHashcode()) + "]]></FILE_HASH_CODE>");
				out.println("<AGENT_HOME_DIR><![CDATA[" + CommonUtil.isNull(bean.getAgent_home_dir()) + "]]></AGENT_HOME_DIR>");
				
				out.println("</item>");
			}
			out.println("</items>");
		}
	}

	private void agentOwnerList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();

			System.out.println("itemList : " + itemList.size());
			for (int i = 0; i < itemList.size(); i++) {

				CommonBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("group_cd", CommonUtil.isNull(bean.getGroup_cd()));
				jObj.addProperty("agent_name", CommonUtil.isNull(bean.getAgent_name()));
				jObj.addProperty("owner", CommonUtil.isNull(bean.getOwner()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}

	}

	private void agentUserOwnerList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap,
			String itemType, String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();

			System.out.println("itemList : " + itemList.size());
			for (int i = 0; i < itemList.size(); i++) {

				CommonBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("group_cd", CommonUtil.isNull(bean.getGroup_cd()));
				jObj.addProperty("agent_name", CommonUtil.isNull(bean.getAgent_name()));
				jObj.addProperty("owner", CommonUtil.isNull(bean.getOwner()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}

	}
	
	private void JobOwners(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {
		
		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			
			System.out.println("itemList : " + itemList.size());
			for (int i = 0; i < itemList.size(); i++) {
				
				CommonBean bean = itemList.get(i);
				 
				JsonObject jObj = new JsonObject(); 
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("C_ETC_7", CommonUtil.isNull(bean.getC_etc_7()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString()); 
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}
	
	}
	
	private void compareServer(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {
		
		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			
			System.out.println("itemList : " + itemList.size());
			for (int i = 0; i < itemList.size(); i++) {
				
				CommonBean bean = itemList.get(i);
				 
				JsonObject jObj = new JsonObject(); 
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("C_ETC_8", CommonUtil.isNull(bean.getC_etc_8()));

				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			
			if (sb.length() > 0) {
				out.print(sb.toString()); 
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}
	
	private void compareServerList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			
			for (int i = 0; i < itemList.size(); i++) {
				
				CommonBean bean = itemList.get(i);
				
				JsonObject jObj = new JsonObject(); 
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("com_svr", CommonUtil.isNull(bean.getC_cd()));
				
				if (i > 0)	sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}

	private void topMenuList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "'  ></items>");
		} else {
			out.println("<items cnt='" + itemList.size() + "'  >");
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);

				out.println("<item >");

				out.println("<row_num><![CDATA[" + CommonUtil.comma(bean.getRow_num()) + "]]></row_num>");

				out.println("<menu_m_cd><![CDATA[" + CommonUtil.isNull(bean.getMenu_m_cd()) + "]]></menu_m_cd>");
				out.println("<menu_m_nm><![CDATA[" + CommonUtil.isNull(bean.getMenu_m_nm()) + "]]></menu_m_nm>");
				out.println("<menu_id><![CDATA[" + CommonUtil.isNull(bean.getMenu_id()) + "]]></menu_id>");

			// 				out.println("<mboard_gb_nm><![CDATA[" + CommonUtil.getMessage("MBOARD.GB." + bean.getMboard_gb()) + "]]></mboard_gb_nm>");

				out.println("<sort><![CDATA[" + CommonUtil.isNull(bean.getSort()) + "]]></sort>");
				out.println("<use_yn><![CDATA[" + CommonUtil.isNull(bean.getUse_yn()) + "]]></use_yn>");
				out.println("<admin_yn><![CDATA[" + CommonUtil.isNull(bean.getAdmin_yn()) + "]]></admin_yn>");
				out.println("<config_id><![CDATA[" + CommonUtil.isNull(bean.getConfig_id()) + "]]></config_id>");
				out.println("<error_sms_yn><![CDATA[" + CommonUtil.isNull(bean.getError_sms_yn()) + "]]></error_sms_yn>");

				out.println("</item>");
			}
			out.println("</items>");
		}

	}

	private void subMenuList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "'  ></items>");
		} else {
			out.println("<items cnt='" + itemList.size() + "'  >");
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);

				out.println("<item >");

				out.println("<row_num><![CDATA[" + CommonUtil.comma(bean.getRow_num()) + "]]></row_num>");

				out.println("<menu_m_cd><![CDATA[" + CommonUtil.isNull(bean.getMenu_m_cd()) + "]]></menu_m_cd>");
				out.println("<menu_m_nm><![CDATA[" + CommonUtil.isNull(bean.getMenu_m_nm()) + "]]></menu_m_nm>");
				out.println("<menu_b_cd><![CDATA[" + CommonUtil.isNull(bean.getMenu_b_cd()) + "]]></menu_b_cd>");
				out.println("<menu_b_nm><![CDATA[" + CommonUtil.isNull(bean.getMenu_b_nm()) + "]]></menu_b_nm>");

				out.println("<sort><![CDATA[" + CommonUtil.isNull(bean.getSort()) + "]]></sort>");
				out.println("<use_yn><![CDATA[" + CommonUtil.isNull(bean.getUse_yn()) + "]]></use_yn>");

				out.println("<menu_link><![CDATA[" + CommonUtil.isNull(bean.getMenu_link()) + "]]></menu_link>");

				out.println("</item>");
			}
			out.println("</items>");
		}

	}
	
	private void systemMenuList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "'  ></items>");
		} else {
			out.println("<items cnt='" + itemList.size() + "'  >");
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);

				out.println("<item >");

				out.println("<row_num><![CDATA[" + CommonUtil.comma(bean.getRow_num()) + "]]></row_num>");

				out.println("<system_gb_cd><![CDATA[" + CommonUtil.isNull(bean.getSystem_gb_cd()) + "]]></system_gb_cd>");
				out.println("<system_gb_nm><![CDATA[" + CommonUtil.isNull(bean.getSystem_gb_nm()) + "]]></system_gb_nm>");
				out.println("<system_gb_id><![CDATA[" + CommonUtil.isNull(bean.getSystem_gb_id()) + "]]></system_gb_id>");
				out.println("<sort><![CDATA[" + CommonUtil.isNull(bean.getSort()) + "]]></sort>");
				out.println("<use_yn><![CDATA[" + CommonUtil.isNull(bean.getUse_yn()) + "]]></use_yn>");

				out.println("</item>");
			}
			out.println("</items>");
		}
	}
	
	private void workMenuList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "'  ></items>");
		} else {
			out.println("<items cnt='" + itemList.size() + "'  >");
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);

				out.println("<item >");

				out.println("<row_num><![CDATA[" + CommonUtil.comma(bean.getRow_num()) + "]]></row_num>");

				out.println("<work_gb_cd><![CDATA[" + CommonUtil.isNull(bean.getWork_gb_cd()) + "]]></work_gb_cd>");
				out.println("<work_gb_nm><![CDATA[" + CommonUtil.isNull(bean.getWork_gb_nm()) + "]]></work_gb_nm>");
				out.println("<work_gb_id><![CDATA[" + CommonUtil.isNull(bean.getWork_gb_id()) + "]]></work_gb_id>");
				out.println("<sort><![CDATA[" + CommonUtil.isNull(bean.getSort()) + "]]></sort>");
				out.println("<use_yn><![CDATA[" + CommonUtil.isNull(bean.getUse_yn()) + "]]></use_yn>");

				out.println("</item>");
			}
			out.println("</items>");
		}
	}

	private void attachFileList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<AttachBean> itemList = (List) req.getAttribute("itemList");

// 		System.out.println("itemList.size()2 : " + itemList.size());

		if (!(null != itemList && 0 < itemList.size())) {
			out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			out.println("<items cnt='" + itemList.size() + "' >");
			for (int i = 0; i < itemList.size(); i++) {
				AttachBean bean = itemList.get(i);

// 				System.out.println("itemList.size() : " + itemList.size());

				out.println("<item >");

				out.println("<FILE_SEQ><![CDATA[" + CommonUtil.isNull(bean.getFile_seq()) + "]]></FILE_SEQ>");
				out.println("<TITLE><![CDATA[" + CommonUtil.isNull(bean.getTitle()) + "]]></TITLE>");
				out.println("<FILE_SORT><![CDATA[" + CommonUtil.isNull(bean.getFile_sort()) + "]]></FILE_SORT>");
				out.println("<FILE_NM><![CDATA[" + CommonUtil.isNull(bean.getFile_nm()) + "]]></FILE_NM>");
				out.println("<SEND_FILE_DIR><![CDATA[" + CommonUtil.isNull(bean.getSend_file_dir()) + "]]></SEND_FILE_DIR>");
				out.println("<FILE_DIR><![CDATA[" + CommonUtil.isNull(bean.getFile_dir()) + "]]></FILE_DIR>");
				out.println("<FILE_SIZE><![CDATA[" + CommonUtil.isNull(bean.getFile_size()) + "]]></FILE_SIZE>");
				out.println("<RECEVIE_NM><![CDATA[" + CommonUtil.isNull(bean.getRecevie_nm()) + "]]></RECEVIE_NM>");
				out.println("<RECEVIE_CD><![CDATA[" + CommonUtil.isNull(bean.getRecevie_cd()) + "]]></RECEVIE_CD>");
				out.println("<RECEVIE_OWNER><![CDATA[" + CommonUtil.isNull(bean.getRecevie_owner()) + "]]></RECEVIE_OWNER>");
				out.println("<FILE_PERMISSION><![CDATA[" + CommonUtil.isNull(bean.getFile_permission()) + "]]></FILE_PERMISSION>");
				out.println("<SEND_CD><![CDATA[" + CommonUtil.isNull(bean.getSend_cd()) + "]]></SEND_CD>");
				out.println("<USER_ID><![CDATA[" + CommonUtil.isNull(bean.getUser_id()) + "]]></USER_ID>");
				out.println("<USER_CD><![CDATA[" + CommonUtil.isNull(bean.getUser_cd()) + "]]></USER_CD>");

				out.println("</item>");
			}
			out.println("</items>");
		}
	}
	
	private void cmdOwnerList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<JobBean> itemList = (List) req.getAttribute("itemList");

		if (!(null != itemList && 0 < itemList.size())) {
			out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			out.println("<items cnt='" + itemList.size() + "' >");
			for (int i = 0; i < itemList.size(); i++) {
				JobBean bean = itemList.get(i);

// 				System.out.println("itemList.size() : " + itemList.size());

				out.println("<item >");

				out.println("<USER_CD><![CDATA[" + CommonUtil.isNull(bean.getUser_cd()) + "]]></USER_CD>");
				out.println("<AGENT_NAME><![CDATA[" + CommonUtil.isNull(bean.getAgent_name()) + "]]></AGENT_NAME>");
				out.println("<OWNER><![CDATA[" + CommonUtil.isNull(bean.getOwner()) + "]]></OWNER>");

				out.println("</item>");
			}
			out.println("</items>");
		}
	}
	
	private void attachApprovalList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception {

		List<DocBean> itemList = (List) req.getAttribute("itemList");
		
		if (!(null != itemList && 0 < itemList.size())) {
			out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "'  ></items>");
		} else {
			out.println("<items cnt='" + itemList.size() + "'  >");
			for (int i = 0; i < itemList.size(); i++) {
				
				DocBean bean = itemList.get(i);

				out.println("<item >");

				out.println("<DOC_CD><![CDATA["+CommonUtil.isNull(bean.getDoc_cd())+"]]></DOC_CD>");
				out.println("<FILE_SEQ><![CDATA["+CommonUtil.isNull(bean.getFile_seq())+"]]></FILE_SEQ>");
				out.println("<DOC_TITLE><![CDATA["+CommonUtil.isNull(bean.getDoc_title())+"]]></DOC_TITLE>");
				out.println("<DOC_STATE><![CDATA["+CommonUtil.getMessage("DOC.STATE."+bean.getDoc_state())+"]]></DOC_STATE>");
				out.println("<REPORT_DATE><![CDATA["+CommonUtil.isNull(bean.getReport_date())+"]]></REPORT_DATE>");
				out.println("<INS_DATE><![CDATA["+CommonUtil.isNull(bean.getIns_date())+"]]></INS_DATE>");
				out.println("<SEND_USER_NM><![CDATA["+CommonUtil.isNull(bean.getSend_user_nm())+"]]></SEND_USER_NM>");
				out.println("<RECEVIE_USER_NM><![CDATA["+CommonUtil.isNull(bean.getRecevie_user_nm())+"]]></RECEVIE_USER_NM>");
				out.println("<FILE_COUNT><![CDATA["+CommonUtil.isNull(bean.getFile_count())+"]]></FILE_COUNT>");
				
				out.println("</item>");
			}
			out.println("</items>");
		}

	}
	
	private void attachTransferList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception {

		List<DocBean> itemList = (List) req.getAttribute("itemList");
		
		if (!(null != itemList && 0 < itemList.size())) {
			out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "'  ></items>");
		} else {
			out.println("<items cnt='" + itemList.size() + "'  >");
			for (int i = 0; i < itemList.size(); i++) {
				
				DocBean bean = itemList.get(i);

				out.println("<item >");

				out.println("<DOC_CD><![CDATA["+CommonUtil.isNull(bean.getDoc_cd())+"]]></DOC_CD>");
				out.println("<FILE_SEQ><![CDATA["+CommonUtil.isNull(bean.getFile_seq())+"]]></FILE_SEQ>");
				out.println("<DOC_TITLE><![CDATA["+CommonUtil.isNull(bean.getDoc_title())+"]]></DOC_TITLE>");
				out.println("<SEND_USER_NM><![CDATA["+CommonUtil.isNull(bean.getSend_user_nm())+"]]></SEND_USER_NM>");
				out.println("<RECEVIE_USER_NM><![CDATA["+CommonUtil.isNull(bean.getRecevie_user_nm())+"]]></RECEVIE_USER_NM>");
				out.println("<FILE_COUNT><![CDATA["+CommonUtil.isNull(bean.getFile_count())+"]]></FILE_COUNT>");
				out.println("<REPORT_DATE><![CDATA["+CommonUtil.isNull(bean.getReport_date())+"]]></REPORT_DATE>");
				out.println("<INS_DATE><![CDATA["+CommonUtil.isNull(bean.getIns_date())+"]]></INS_DATE>");
				out.println("<FT_FB_WORD_NUM><![CDATA["+CommonUtil.isNull(bean.getFt_fb_word_num())+"]]></FT_FB_WORD_NUM>");
				out.println("<FILE_NM><![CDATA["+CommonUtil.isNull(bean.getFile_nm())+"]]></FILE_NM>");
				out.println("<RECEVIE_DIR><![CDATA["+CommonUtil.isNull(bean.getRecevie_dir())+"]]></RECEVIE_DIR>");
				out.println("<FILE_SIZE><![CDATA["+CommonUtil.isNull(bean.getFile_size())+"]]></FILE_SIZE>");
				out.println("<FILE_RESULT><![CDATA["+CommonUtil.isNull(bean.getFile_result())+"]]></FILE_RESULT>");
				out.println("<FILE_SORT><![CDATA["+CommonUtil.isNull(bean.getFile_sort())+"]]></FILE_SORT>");
				out.println("<DOC_USER_NM><![CDATA["+CommonUtil.isNull(bean.getDoc_user_nm())+"]]></DOC_USER_NM>");
				
				out.println("</item>");
			}
			out.println("</items>");
		}
	}
	
	private void downFileList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception {

		List<DocBean> itemList = (List) req.getAttribute("itemList");
		
		if (!(null != itemList && 0 < itemList.size())) {
			out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "'  ></items>");
		} else {
			out.println("<items cnt='" + itemList.size() + "'  >");
			for (int i = 0; i < itemList.size(); i++) {
				
				DocBean bean = itemList.get(i);

				out.println("<item >");

				out.println("<FILE_SEQ><![CDATA["+CommonUtil.isNull(bean.getFile_seq())+"]]></FILE_SEQ>");
				out.println("<FILE_SORT><![CDATA["+CommonUtil.isNull(bean.getFile_sort())+"]]></FILE_SORT>");
				out.println("<FILE_NM><![CDATA["+CommonUtil.isNull(bean.getFile_nm())+"]]></FILE_NM>");
				out.println("<FILE_SIZE><![CDATA["+CommonUtil.isNull(bean.getFile_size())+"]]></FILE_SIZE>");
				out.println("<SEND_CD><![CDATA["+CommonUtil.isNull(bean.getSend_cd())+"]]></SEND_CD>");
				out.println("<RECEVIE_DIR><![CDATA["+CommonUtil.isNull(bean.getRecevie_dir())+"]]></RECEVIE_DIR>");
				out.println("<FILE_RESULT><![CDATA["+CommonUtil.isNull(bean.getFile_result())+"]]></FILE_RESULT>");
				out.println("<SEND_DEF_DIR><![CDATA["+CommonUtil.isNull(bean.getSend_def_dir())+"]]></SEND_DEF_DIR>");
				
				out.println("</item>");
			}
			out.println("</items>");
		}

	}
	
	private void fileDetectList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception {

		List<DocBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "'  ></items>");
		} else {
			out.println("<items cnt='" + itemList.size() + "'  >");
			for (int i = 0; i < itemList.size(); i++) {
				
				DocBean bean = itemList.get(i);

				out.println("<item >");

				out.println("<FILE_SEQ><![CDATA["+CommonUtil.isNull(bean.getFile_seq())+"]]></FILE_SEQ>");
				out.println("<FILE_SORT><![CDATA["+CommonUtil.isNull(bean.getFile_sort())+"]]></FILE_SORT>");
				out.println("<FILE_NM><![CDATA["+CommonUtil.isNull(bean.getFile_nm())+"]]></FILE_NM>");
				out.println("<FILE_DETECT_INFO><![CDATA["+CommonUtil.isNull(bean.getFile_detect_info())+"]]></FILE_DETECT_INFO>");
				out.println("<FILE_DETECT_CNT><![CDATA["+CommonUtil.isNull(bean.getFile_detect_cnt())+"]]></FILE_DETECT_CNT>");
				out.println("<FILE_DETECT_CODE><![CDATA["+CommonUtil.isNull(bean.getFile_detect_code())+"]]></FILE_DETECT_CODE>");
				
				out.println("</item>");
			}
			out.println("</items>");
		}

	}
	
	private void userDownList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<StatisBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "'  ></items>");
		} else {
			out.println("<items cnt='" + itemList.size() + "'  >");
			for (int i = 0; i < itemList.size(); i++) {
				
				StatisBean bean = itemList.get(i);

				out.println("<item >");

				out.println("<DOWN_DATE><![CDATA["+CommonUtil.isNull(bean.getDown_date())+"]]></DOWN_DATE>");
				out.println("<USER_NM><![CDATA["+CommonUtil.isNull(bean.getUser_nm())+"]]></USER_NM>");
				out.println("<DEPT_NM><![CDATA["+CommonUtil.isNull(bean.getDept_nm())+"]]></DEPT_NM>");
				out.println("<FILE_DIR><![CDATA["+CommonUtil.isNull(bean.getFile_dir())+"]]></FILE_DIR>");
				out.println("<FILE_NM><![CDATA["+CommonUtil.isNull(bean.getFile_nm())+"]]></FILE_NM>");
				out.println("<DOWN_CNT><![CDATA["+CommonUtil.isNull(bean.getDown_cnt())+"]]></DOWN_CNT>");
				out.println("<FILE_DETECT_CNT><![CDATA["+CommonUtil.isNull(bean.getFile_detect_cnt())+"]]></FILE_DETECT_CNT>");

				out.println("</item>");
			}
			out.println("</items>");
		}
	}
	
	private void fileView(JspWriter out, HttpServletRequest req
			, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
		String file_name 			= CommonUtil.isNull(paramMap.get("file_name"));
		String ser_dir				= CommonUtil.isNull(paramMap.get("ser_dir"));
		String remote_dir2			= CommonUtil.isNull(paramMap.get("remote_dir2"));
		String host					= CommonUtil.isNull(paramMap.get("host"));
		String port					= CommonUtil.isNull(paramMap.get("port"));
		String ser_os				= CommonUtil.isNull(paramMap.get("ser_os"));
		String tail					= CommonUtil.isNull(paramMap.get("tail"));

		String fvc					= CommonUtil.isNull(paramMap.get("fvc"));
		String keyword				= CommonUtil.isNull(paramMap.get("keyword"));
		String max_file_line		= CommonUtil.getCustomCodeSV("MAX_FILE_LINE");
		
		//파일명이 띄어쓰기가 들어갈 경우를 대비하여 파일명을 ''로 묶어준다.
		if(!ser_os.equals("WINDOWS")) {
			file_name = "\'" + file_name + "\'" ;
		}

		Map<String, Object> rMap 	= new HashMap<String, Object>();
		Map<String, Object> reqMap 	= new HashMap<String, Object>();
		
		FileTransComp ftc 			= new FileTransComp();

		out.println("<items >");
		out.println("<item >");

		if(tail.equals("true")){
			if(ser_os.equals("WINDOWS")) {
				if(keyword.equals("")){
					reqMap.put("agent_addr", host); 
					reqMap.put("agent_port", port);
					reqMap.put("use_cmd", "chcp 65001 & PowerShell -C \"Get-Content '"+ remote_dir2 +"\\" +file_name+"' -Tail " + max_file_line + " -Encoding utf8" + "\"");
					reqMap.put("fvc", "chk_fvc");
				}else{
					reqMap.put("agent_addr", host); 
					reqMap.put("agent_port", port);
					reqMap.put("use_cmd", "chcp 65001 & PowerShell -C \"Get-Content '"+ remote_dir2 +"\\" +file_name+"' -Tail " + max_file_line+ " | Select-String "+ "'" + keyword+ "'" + " -Encoding utf8" + "\"");
					reqMap.put("fvc", "chk_fvc");
				}
			}else {
				if(keyword.equals("")){
					reqMap.put("agent_addr", host); 
					reqMap.put("agent_port", port);
					reqMap.put("use_cmd", "cd " + ser_dir + remote_dir2 + ";" + "tail -" + max_file_line + " " + file_name +" | cat -n");
					reqMap.put("fvc", "chk_fvc");
				}else{
					reqMap.put("agent_addr", host); 
					reqMap.put("agent_port", port);
// 					reqMap.put("use_cmd", "cd " + ser_dir + remote_dir2 + ";" + "tail -" + max_file_line + " " + file_name + " | strings -n 1 | grep -n '" + keyword + "'");
					reqMap.put("use_cmd", "cd " + ser_dir + remote_dir2 + ";" + "grep -a -n '" + keyword + "' " + file_name);
					reqMap.put("fvc", "chk_fvc");
				}
			}

			String sResult = ftc.excuteCm(reqMap);
			
			sResult = sResult.replaceAll("<", "&lt;");
			sResult = sResult.replaceAll(">", "&gt;");
			sResult = sResult.replaceAll("", "");
			
			if(ser_os.equals("WINDOWS")) {
				// 첫 번째 줄 제거
				int firstNewLineIndex = sResult.indexOf("\n");  // 첫 번째 줄 바꿈 문자의 인덱스를 찾습니다.
				if (firstNewLineIndex != -1) {
					sResult = sResult.substring(firstNewLineIndex + 1); // 첫 번째 줄 바꿈 문자 이후의 내용을 추출합니다.
				}
			}
			
			out.println("<r_out><![CDATA["+ sResult +"]]></r_out>");

		}else{
			String strFileViewFrom	= CommonUtil.isNull(paramMap.get("strFileViewFrom"));
			String strFileViewTo	= CommonUtil.isNull(paramMap.get("strFileViewTo"));
			String diff				= String.valueOf(Integer.parseInt(strFileViewTo) - Integer.parseInt(strFileViewFrom) + 1);

			if((Integer.parseInt(strFileViewTo) - Integer.parseInt(strFileViewFrom)) > Integer.parseInt(max_file_line)){
				String sResult = "조회 가능 범위는 " + max_file_line + "을 넘을 수 없습니다.";
				
				out.println("<r_out><![CDATA["+ sResult +"]]></r_out>");
			}else {
				if(ser_os.equals("WINDOWS")) {
					if(keyword.equals("")){
						reqMap.put("agent_addr", host); 
						reqMap.put("agent_port", port);
						reqMap.put("use_cmd", "chcp 65001 & PowerShell -C \"Get-Content '"+ remote_dir2  +"\\" + file_name+"' -TotalCount " + strFileViewTo + " -Encoding UTF8" + " | Select -Last "+ diff + "\"");
						reqMap.put("fvc", "chk_fvc");
					}else{
						reqMap.put("agent_addr", host); 
						reqMap.put("agent_port", port);
						reqMap.put("use_cmd", "chcp 65001 & PowerShell -C \"Get-Content '"+ remote_dir2  +"\\" + file_name+"' -TotalCount " + strFileViewTo + " -Encoding UTF8" + " | Select -Last "+ diff + " | Select-String "+ "'" + keyword+ "'" + "\"");
						reqMap.put("fvc", "chk_fvc");
					}
				}else {
					if(keyword.equals("")){
						reqMap.put("agent_addr", 	host);
						reqMap.put("agent_port", 	port);
// 						reqMap.put("use_cmd", 		"cd " + ser_dir + remote_dir2 + ";" + "sed -n '" + strFileViewFrom + ","+ strFileViewTo+"p' " + file_name +" | cat -n");
						reqMap.put("use_cmd", 		"cd " + ser_dir + remote_dir2 + ";" + "awk 'NR>=" + strFileViewFrom + " && NR<="+ strFileViewTo+"  {print NR, $0}' " + file_name);

						reqMap.put("fvc", 	"fvc");
					}else{
						reqMap.put("agent_addr", 	host);
						reqMap.put("agent_port", 	port);
// 						reqMap.put("use_cmd", 		"cd " + ser_dir + remote_dir2 + ";" + "sed -n '" + strFileViewFrom + ","+ strFileViewTo+"p' " + file_name + " | strings -n 1 | grep -n '" + keyword + "'");
						reqMap.put("use_cmd", 		"cd " + ser_dir + remote_dir2 + ";" + "grep -a -n '" + keyword + "' " + file_name);
						reqMap.put("fvc", 	"fvc");
					}
				}
				
				String sResult = ftc.excuteCm(reqMap);
				
				sResult = sResult.replaceAll("<", "&lt;");
				sResult = sResult.replaceAll(">", "&gt;");
				sResult = sResult.replaceAll("", "");
				
				if(ser_os.equals("WINDOWS")) {
					// 첫 번째 줄 제거
					int firstNewLineIndex = sResult.indexOf("\n");  // 첫 번째 줄 바꿈 문자의 인덱스를 찾습니다.
					if (firstNewLineIndex != -1) {
						sResult = sResult.substring(firstNewLineIndex + 1); // 첫 번째 줄 바꿈 문자 이후의 내용을 추출합니다.
					}
				}
				
				out.println("<r_out><![CDATA["+ sResult +"]]></r_out>");
				
			}
		}
		out.println("</item>");
		out.println("</items>");
	}
	
	private void fileView_svr(JspWriter out, HttpServletRequest req
			, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
		String file_nm 			= CommonUtil.isNull(paramMap.get("file_nm"));
		String dir				= CommonUtil.isNull(paramMap.get("dir")) +"/" + CommonUtil.isNull(paramMap.get("file_nm"));
		String tail				= CommonUtil.isNull(paramMap.get("tail"));

		String max_file_line	= CommonUtil.getCustomCodeSV("MAX_FILE_LINE");

		Map<String, Object> rMap 	= new HashMap<String, Object>();
		Map<String, Object> reqMap 	= new HashMap<String, Object>();

		out.println("<items >");
		out.println("<item >"); 
		
		if(tail.equals("true")){
			File file = new File(dir);
			
			if(file.exists()){
				FileInputStream fileInputStream = new FileInputStream(file);
				InputStreamReader inputStreamReader = new InputStreamReader(fileInputStream, "UTF-8");
				BufferedReader inFile = new BufferedReader(inputStreamReader);

				String sResult = "";
				while( ( sResult =  inFile.readLine()) != null ){
					sResult = sResult.replaceAll("<", "&lt;");
					sResult = sResult.replaceAll(">", "&gt;");
					sResult += "\n";
					out.println("<r_out><![CDATA["+ sResult +"]]></r_out>");
				}
				inFile.close();
			}else{
				String sResult = "해당 파일이 존재하지 않습니다.";
				out.println("<r_out><![CDATA["+ sResult +"]]></r_out>");
			}

		}else{
			String strFileViewFrom	= CommonUtil.isNull(paramMap.get("strFileViewFrom"));
			String strFileViewTo	= CommonUtil.isNull(paramMap.get("strFileViewTo"));
			String diff				= String.valueOf(Integer.parseInt(strFileViewTo) - Integer.parseInt(strFileViewFrom) + 1);
// 			System.out.println("strFileViewFrom : " + strFileViewFrom);
// 			System.out.println("strFileViewTo : " + strFileViewTo);
			
			File file = new File(dir);
			
			if((Integer.parseInt(strFileViewTo) - Integer.parseInt(strFileViewFrom)) > Integer.parseInt(max_file_line)){
				String sResult = "조회 가능 범위는 " + max_file_line + "을 넘을 수 없습니다.";
				
				out.println("<r_out><![CDATA["+ sResult +"]]></r_out>");
			}else {
				if(file.exists()){
					FileInputStream fileInputStream = new FileInputStream(file);
					InputStreamReader inputStreamReader = new InputStreamReader(fileInputStream, "UTF-8");
					BufferedReader inFile = new BufferedReader(inputStreamReader);

					String sResult = "";
					int count = 0;
					while((sResult = inFile.readLine()) != null) {
						count++;
			            if((count >= Integer.parseInt(strFileViewFrom)) && (count <= Integer.parseInt(strFileViewTo))){
			            	sResult = sResult.replaceAll("<", "&lt;");
							sResult = sResult.replaceAll(">", "&gt;");
			            	sResult += "\n";
							out.println("<r_out><![CDATA["+ sResult +"]]></r_out>");
			            }
			        }  
					inFile.close();
				}else{
					String sResult = "해당 파일이 존재하지 않습니다.";
					out.println("<r_out><![CDATA["+ sResult +"]]></r_out>");
				}
			}
		}
		out.println("</item>");
		out.println("</items>");
	}
	
	private void fileView_log(JspWriter out, HttpServletRequest req
			, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
		String file_name 			= CommonUtil.isNull(paramMap.get("file_name"));
		String ser_dir				= CommonUtil.isNull(paramMap.get("ser_dir"));
		String remote_dir2			= CommonUtil.isNull(paramMap.get("remote_dir2"));
		String host					= CommonUtil.isNull(paramMap.get("host"));
		String port					= CommonUtil.isNull(paramMap.get("port"));
		String ser_os				= CommonUtil.isNull(paramMap.get("ser_os"));
		String tail					= CommonUtil.isNull(paramMap.get("tail"));

		String fvc					= CommonUtil.isNull(paramMap.get("fvc"));
		String keyword				= CommonUtil.isNull(paramMap.get("keyword"));
		String max_file_line		= CommonUtil.getCustomCodeSV("MAX_FILE_LINE");
		String click_count			= CommonUtil.isNull(paramMap.get("click_count"));
		String agt_home				= CommonUtil.isNull(paramMap.get("agt_home"));
		
		//파일명이 띄어쓰기가 들어갈 경우를 대비하여 파일명을 ''로 묶어준다.
		if(!ser_os.equals("WINDOWS")) {
			file_name = "\'" + file_name + "\'" ;
		}
		
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		Map<String, Object> reqMap 	= new HashMap<String, Object>();
		
		FileTransComp ftc 			= new FileTransComp();

		out.println("<items >");
		out.println("<item >");

		String strFileViewTo	= CommonUtil.isNull(paramMap.get("strFileViewTo"));
		String diff				= String.valueOf(Integer.parseInt(strFileViewTo)/2);

		if(Integer.parseInt(strFileViewTo) > Integer.parseInt(max_file_line)){
			String sResult = " 조회 가능 범위는 " + max_file_line + " (설정값)을 넘을 수 없습니다.";
			out.println("<r_out><![CDATA["+ sResult +"]]></r_out>");
		}else {
			if(ser_os.equals("WINDOWS")) {
				reqMap.put("agent_addr", 	host);
				reqMap.put("agent_port", 	port);
				reqMap.put("use_cmd", 		"cd \"" + ser_dir + remote_dir2 + "\" & " + "chcp 65001 & powershell -ExecutionPolicy Bypass -File \""+ agt_home +"/search_log_windows.ps1" + "\" \"" + ser_dir + remote_dir2 + "\\" + file_name + "\" \"" + keyword + "\" " + click_count + " " + diff);
				reqMap.put("count", 		click_count);
				reqMap.put("ser_os", 		ser_os);
				reqMap.put("agt_home", 		agt_home);
			}else{
				reqMap.put("agent_addr", 	host);
				reqMap.put("agent_port", 	port);
				reqMap.put("use_cmd", 		"cd " + ser_dir + remote_dir2 + ";" + agt_home +"/search_log_linux.sh" + " " + file_name + " '" + keyword + "' " + click_count + " " + diff);
				reqMap.put("count", 		click_count);
				reqMap.put("ser_os", 		ser_os);
				reqMap.put("agt_home", 		agt_home);
			}
			
			String sResult = ftc.excuteCm(reqMap);
			
			sResult = sResult.replaceAll("<", "&lt;").replaceAll(">", "&gt;").replaceAll("", "");
			
			// 첫 번째 줄의 내용을 저장할 변수 선언 (첫째줄에는 일치하는 단어가 있는 라인값이 담겨있음)
	        String firstLine = "";

	        // 전체 데이터를 줄 단위로 나눔
	        String[] lines = sResult.split("\n");

        	if(ser_os.equals("WINDOWS")) {
        		if(lines.length > 2){
	        		// 첫 번째 줄을 firstLine에 담고
			        firstLine = lines[1];
			        
			        // 나머지 줄들을 다시 sResult에 재구성
			        StringBuilder remainingLines = new StringBuilder();
			        for (int i = 2; i < lines.length; i++) {
			            remainingLines.append(lines[i]).append("\n");
			        }
			        
			        sResult = remainingLines.toString();
        		}else{
        			sResult = lines[1];
        		}
        	}else{
	        	if(lines.length > 1){
	        		// 첫 번째 줄을 firstLine에 담고
			        firstLine = lines[0];
			        
			        // 나머지 줄들을 다시 sResult에 재구성
			        StringBuilder remainingLines = new StringBuilder();
			        for (int i = 1; i < lines.length; i++) {
			            remainingLines.append(lines[i]).append("\n");
			        }
			        
			        sResult = remainingLines.toString();
	        	}
	        }
			
			out.println("<r_out><![CDATA["+ sResult +"]]></r_out>");
			out.println("<matchLine><![CDATA["+ firstLine +"]]></matchLine>");
			
		}
		
		out.println("</item>");
		out.println("</items>");
	}
	
	private void checkShellContents_bnk(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List itemList = (List)req.getAttribute("itemList");


		for( int i=0; i<itemList.size(); i++ ){
			StringBuilder sb = new StringBuilder();
			JsonObject jObj = new JsonObject();
			
			String r_msg = CommonUtil.isNull(itemList.get(i));
			jObj.addProperty("r_msg", r_msg); 
			
			if(i>0) sb.append(",");
			sb.append(jObj.toString());   
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}
		}
		
	}
	
	private void getReportJob(JspWriter out, HttpServletRequest req
			, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{

		List<DocBean> itemList		= (List)req.getAttribute("itemList");
		if( !(null!=itemList && 0<itemList.size()) ){
			if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
		}else{
			if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
			
			if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
			
			StringBuilder sb = new StringBuilder();
			for( int i=0; i<itemList.size(); i++ ){
			DocBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			jObj.addProperty("doc_cd",bean.getDoc_cd());
			jObj.addProperty("doc_title",CommonUtil.isNull(bean.getDoc_title()));
			jObj.addProperty("doc_content",CommonUtil.isNull(bean.getDoc_content()));
			jObj.addProperty("doc_gb",CommonUtil.isNull(bean.getDoc_gb()));
			jObj.addProperty("doc_gb_nm",CommonUtil.getMessage("DOC.GB."+bean.getDoc_gb()));
			
			jObj.addProperty("doc_etc_1",CommonUtil.isNull(bean.getDoc_etc_1()));
			jObj.addProperty("doc_etc_2",CommonUtil.isNull(bean.getDoc_etc_2()));
			jObj.addProperty("doc_etc_3",CommonUtil.isNull(bean.getDoc_etc_3()));
			jObj.addProperty("doc_etc_3_nm",CommonUtil.getMessage("JOB.KIND."+bean.getDoc_etc_3()));
			jObj.addProperty("doc_etc_4",CommonUtil.isNull(bean.getDoc_etc_4()));
			jObj.addProperty("doc_etc_5",CommonUtil.isNull(bean.getDoc_etc_5()));
			jObj.addProperty("doc_etc_6",CommonUtil.isNull(bean.getDoc_etc_6()));
			
			jObj.addProperty("sr_id",CommonUtil.isNull(bean.getSr_id()));
			jObj.addProperty("sr_title",CommonUtil.isNull(bean.getSr_title()));
			
			jObj.addProperty("doc_user_cd",CommonUtil.isNull(bean.getDoc_user_cd()));
			jObj.addProperty("doc_dept_nm",CommonUtil.isNull(bean.getDoc_dept_nm()));
			jObj.addProperty("doc_duty_nm",CommonUtil.isNull(bean.getDoc_duty_nm()));
			jObj.addProperty("doc_user_info","["+bean.getDoc_dept_nm()+"]["+bean.getDoc_duty_nm()+"] "+bean.getDoc_user_nm());
			
			jObj.addProperty("doc_state",CommonUtil.isNull(bean.getDoc_state()));
			jObj.addProperty("job_id",CommonUtil.isNull(bean.getJob_id()));
			jObj.addProperty("doc_state_nm",CommonUtil.getMessage("DOC.STATE."+bean.getDoc_state()));
			jObj.addProperty("report_date",CommonUtil.getDateFormat(1,bean.getReport_date()));
			jObj.addProperty("ins_date",CommonUtil.getDateFormat(1,bean.getIns_date()));
			
			if(i>0) sb.append(",");
			sb.append(jObj.toString());
				if(i>0 && (i%1000)==0){
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if(sb.length()>0){
				out.print(sb.toString());
				out.flush();
			}
		
			if(!"json".equals(itemType)) out.print("] ]]></json>");
		
			if(!"json".equals(itemType)) out.println("</items>");
		}
	}
	
	private void dirList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			out.println("<items cnt='" + itemList.size() + "' >");
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);

				out.println("<item >");

				out.println("<dir_nm><![CDATA[" + CommonUtil.isNull(bean.getDir_nm()) + "]]></dir_nm>");
				out.println("<dir_common_cd><![CDATA[" + CommonUtil.isNull(bean.getDir_common_cd()) + "]]></dir_common_cd>");

				out.println("</item>");
			}
			out.println("</items>");
		}
	}
	
	private void server_dirList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			
			for (int i = 0; i < itemList.size(); i++) {
				
				CommonBean bean = itemList.get(i);
				
				JsonObject jObj = new JsonObject(); 
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("hostname", CommonUtil.isNull(bean.getHostname()));
				jObj.addProperty("dir_nm", CommonUtil.isNull(bean.getDir_nm()));
				jObj.addProperty("dir_agent_cd", CommonUtil.isNull(bean.getDir_agent_cd()));
				
				if (i > 0)	sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}
	
	private void group_dirList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			
			for (int i = 0; i < itemList.size(); i++) {
				
				CommonBean bean = itemList.get(i);
				
				JsonObject jObj = new JsonObject(); 
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("group_cd", CommonUtil.isNull(bean.getGroup_cd()));
				jObj.addProperty("dir_nm", CommonUtil.isNull(bean.getDir_nm()));
				jObj.addProperty("dir_group_cd", CommonUtil.isNull(bean.getDir_group_cd()));

				if (i > 0)	sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}
	
	private void user_group_dirList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType,
			String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			
			for (int i = 0; i < itemList.size(); i++) {
				
				CommonBean bean = itemList.get(i);
				
				JsonObject jObj = new JsonObject(); 
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("user_cd", CommonUtil.isNull(bean.getUser_cd()));
				jObj.addProperty("group_cd", CommonUtil.isNull(bean.getGroup_cd()));
				jObj.addProperty("dir_nm", CommonUtil.isNull(bean.getDir_nm()));
				jObj.addProperty("group_user_dir_cd", CommonUtil.isNull(bean.getGroup_user_dir_cd()));

				if (i > 0)	sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");
			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}
	
	private void allApprovalDocList(JspWriter out, HttpServletRequest req
			, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{

		List<DocBean> itemList		= (List)req.getAttribute("itemList");
		if( !(null!=itemList && 0<itemList.size()) ){
			if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
		}else{
			if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
			
			if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
			
			StringBuilder sb = new StringBuilder();
			for( int i=0; i<itemList.size(); i++ ){
				DocBean bean = itemList.get(i);
				
				JsonObject jObj = new JsonObject();
				
				jObj.addProperty("grid_idx",i);
				jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
				jObj.addProperty("doc_cd",bean.getDoc_cd());
				jObj.addProperty("doc_title",CommonUtil.isNull(bean.getDoc_title()));
				jObj.addProperty("doc_content",CommonUtil.isNull(bean.getDoc_content()));
				jObj.addProperty("doc_gb",CommonUtil.isNull(bean.getDoc_gb()));
				
				// 파일전송 결재 문서구분 내용 추가
				String trans_gb = CommonUtil.isNull(bean.getTrans_gb());
				if(trans_gb.equals("")){
					jObj.addProperty("doc_gb_nm",CommonUtil.getMessage("DOC.GB."+bean.getDoc_gb()));
				}else{
					jObj.addProperty("doc_gb_nm","파일전송(" + CommonUtil.getMessage("FILE.STATE."+bean.getTrans_gb())+")");
				}
				
				jObj.addProperty("doc_etc_1",CommonUtil.isNull(bean.getDoc_etc_1()));
				jObj.addProperty("doc_etc_2",CommonUtil.isNull(bean.getDoc_etc_2()));
				jObj.addProperty("doc_etc_3",CommonUtil.isNull(bean.getDoc_etc_3()));
				jObj.addProperty("doc_etc_3_nm",CommonUtil.getMessage("JOB.KIND."+bean.getDoc_etc_3()));
				jObj.addProperty("doc_etc_4",CommonUtil.isNull(bean.getDoc_etc_4()));
				jObj.addProperty("doc_etc_5",CommonUtil.isNull(bean.getDoc_etc_5()));
				jObj.addProperty("doc_etc_6",CommonUtil.isNull(bean.getDoc_etc_6()));
				
				jObj.addProperty("sr_id",CommonUtil.isNull(bean.getSr_id()));
				jObj.addProperty("sr_title",CommonUtil.isNull(bean.getSr_title()));
				
				jObj.addProperty("doc_user_cd",CommonUtil.isNull(bean.getDoc_user_cd()));
				jObj.addProperty("doc_user_nm",CommonUtil.isNull(bean.getDoc_user_nm()));
				jObj.addProperty("doc_dept_nm",CommonUtil.isNull(bean.getDoc_dept_nm()));
				jObj.addProperty("doc_duty_nm",CommonUtil.isNull(bean.getDoc_duty_nm()));
				jObj.addProperty("doc_user_info","["+bean.getDoc_dept_nm()+"]["+bean.getDoc_duty_nm()+"] "+bean.getDoc_user_nm());
				jObj.addProperty("doc_state",CommonUtil.isNull(bean.getDoc_state()));
				jObj.addProperty("doc_state_nm",CommonUtil.getMessage("DOC.STATE."+bean.getDoc_state()));
				jObj.addProperty("report_date",CommonUtil.getDateFormat(1,bean.getReport_date()));
				
				String approval_user_info = CommonUtil.isNull(bean.getApproval_user_nm());
				String approval_state = "";
				String approval_date = "";
				
				if(approval_user_info.equals("")) {
					approval_user_info = "["+bean.getDoc_dept_nm()+"]["+bean.getDoc_duty_nm()+"] "+bean.getDoc_user_nm();
					approval_state = CommonUtil.isNull(bean.getDoc_state());
					approval_date = CommonUtil.getDateFormat(1,bean.getReport_date());
				} else {
					approval_user_info = "["+bean.getApproval_dept_nm()+"]["+bean.getApproval_duty_nm()+"] "+bean.getApproval_user_nm();
					approval_state = CommonUtil.isNull(bean.getApproval_state());
					approval_date = CommonUtil.getDateFormat(1,bean.getApproval_date());
				}
				
				jObj.addProperty("approval_state",approval_state);
				jObj.addProperty("approval_state_nm",CommonUtil.getMessage("DOC.APPROVAL.STATE."+approval_state));
				
				jObj.addProperty("approval_date",approval_date);
				
				jObj.addProperty("approval_user_cd",CommonUtil.isNull(bean.getApproval_user_cd()));
				jObj.addProperty("approval_user_nm",CommonUtil.isNull(bean.getApproval_user_nm()));
				jObj.addProperty("approval_dept_nm",CommonUtil.isNull(bean.getApproval_dept_nm()));
				jObj.addProperty("approval_duty_nm",CommonUtil.isNull(bean.getApproval_duty_nm()));
				jObj.addProperty("approval_user_info",approval_user_info);
				
				if(i>0) sb.append(",");
				sb.append(jObj.toString());
				if(i>0 && (i%1000)==0){
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if(sb.length()>0){
				out.print(sb.toString());
				out.flush();
			}
			
			if(!"json".equals(itemType)) out.print("] ]]></json>");
			
			if(!"json".equals(itemType)) out.println("</items>");
		}
	}
	
	private void jobStatList(JspWriter out, HttpServletRequest req
			, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{

		List<JobBean> itemList		= (List)req.getAttribute("itemList");
		if( !(null!=itemList && 0<itemList.size()) ){
			if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
		}else{
			if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
			
			if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
			
			StringBuilder sb = new StringBuilder();
			for( int i=0; i<itemList.size(); i++ ){
				JobBean bean = itemList.get(i);
				
				JsonObject jObj = new JsonObject();
				System.out.println("bean : " + bean.getCnt_01());
				jObj.addProperty("grid_idx",i);
				jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
				jObj.addProperty("month",bean.getMonth());
				jObj.addProperty("job_kind",CommonUtil.getMessage("JOB.KIND." + bean.getJob_kind()));
				jObj.addProperty("cnt_01",bean.getCnt_01());
				jObj.addProperty("cnt_02",bean.getCnt_02());
				jObj.addProperty("cnt_03",bean.getCnt_03());
				jObj.addProperty("cnt_11",bean.getCnt_11());
				jObj.addProperty("cnt_31",bean.getCnt_31());
				jObj.addProperty("cnt_51",bean.getCnt_51());
				
				
				if(i>0) sb.append(",");
				sb.append(jObj.toString());
				if(i>0 && (i%1000)==0){
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if(sb.length()>0){
				out.print(sb.toString());
				out.flush();
			}
			
			if(!"json".equals(itemType)) out.print("] ]]></json>");
			
			if(!"json".equals(itemType)) out.println("</items>");
		}
	}
	
	private void newDayYnList(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception {

		List<CommonBean> itemList = (List) req.getAttribute("itemList");
		
		if (!(null != itemList && 0 < itemList.size())) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='" + itemList.size() + "' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			for (int i = 0; i < itemList.size(); i++) {
				CommonBean bean = itemList.get(i);

				JsonObject jObj = new JsonObject();
				jObj.addProperty("grid_idx", i);
				jObj.addProperty("row_num", CommonUtil.comma(bean.getRow_num()));
				jObj.addProperty("cal_ymd", CommonUtil.getDateFormat(1, CommonUtil.isNull(bean.getCal_ymd())));
				String sTmp = CommonUtil.isNull(bean.getIns_date());
				String sDate = "";
				if(!sTmp.equals("")) {
					sTmp = sTmp.replaceAll("[-:]", "").replaceAll(":", "").replaceAll("\\p{Z}", "");
					sDate = sTmp.substring(0,4)+"/"+ sTmp.substring(4,6)+"/"+ sTmp.substring(6,8)+" "+ sTmp.substring(8,10)+":"+sTmp.substring(10,12)+":"+ sTmp.substring(12,14);
				}
				jObj.addProperty("ins_date", sDate);
				jObj.addProperty("log_view", "");
				
				if (i > 0)
					sb.append(",");
				sb.append(jObj.toString());
				if (i > 0 && (i % 1000) == 0) {
					out.print(sb.toString());
					out.flush();
					sb.setLength(0);
				}
			}
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}
	
	private void logFileView(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception {
		
		String strFileName		= CommonUtil.isNull(paramMap.get("fileName"));		
		String strFileLogDir	= CommonUtil.getMessage("NEWDAY.LOG.DIR");
		String strFile 			= FileUtil.readFile(new File(strFileLogDir, strFileName));
		
		if ( strFile.equals("") ) {
			strFile = "파일 또는 파일 안의 내용이 없습니다.";
		}
		
		if (!(null != strFile && !strFile.equals(""))) {
			if (!"json".equals(itemType))
				out.println("<items cnt='0' msg='" + CommonUtil.getMessage("DEBUG.06") + "' ></items>");
		} else {
			if (!"json".equals(itemType))
				out.println("<items cnt='1' >");

			if (!"json".equals(itemType))
				out.print("<json ><![CDATA[ [");

			StringBuilder sb = new StringBuilder();
			JsonObject jObj = new JsonObject();
			jObj.addProperty("contents", strFile);
			sb.append(jObj.toString());
			
			if (sb.length() > 0) {
				out.print(sb.toString());
				out.flush();
			}

			if (!"json".equals(itemType))
				out.print("] ]]></json>");

			if (!"json".equals(itemType))
				out.println("</items>");
		}
	}
	
	private void userDetailList(JspWriter out, HttpServletRequest req
				, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
		List<UserBean> userList		= (List)req.getAttribute("itemList");
		if( !(null!=userList && 0<userList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"'  ></items>");
		}else{
			out.println("<items cnt='"+userList.size()+"'  >");
			for( int i=0; i<userList.size(); i++ ){
				UserBean bean = userList.get(i);
				
				out.println("<item >");
				
				out.println("<row_num><![CDATA["+CommonUtil.comma(bean.getRow_num())+"]]></row_num>");
				out.println("<user_cd><![CDATA["+CommonUtil.isNull(bean.getUser_cd())+"]]></user_cd>");
				out.println("<user_id><![CDATA["+CommonUtil.isNull(bean.getUser_id())+"]]></user_id>");
				out.println("<user_nm><![CDATA["+CommonUtil.isNull(bean.getUser_nm())+"]]></user_nm>");
				out.println("<user_email><![CDATA["+CommonUtil.isNull(bean.getUser_email())+"]]></user_email>");
				out.println("<user_phone><![CDATA["+CommonUtil.isNull(bean.getUser_phone())+"]]></user_phone>");
				out.println("<user_hp><![CDATA["+CommonUtil.isNull(bean.getUser_hp())+"]]></user_hp>");
				out.println("<dept_cd><![CDATA["+CommonUtil.isNull(bean.getDept_cd())+"]]></dept_cd>");
				out.println("<dept_nm><![CDATA["+CommonUtil.isNull(bean.getDept_nm())+"]]></dept_nm>");
				out.println("<duty_cd><![CDATA["+CommonUtil.isNull(bean.getDuty_cd())+"]]></duty_cd>");
				out.println("<duty_nm><![CDATA["+CommonUtil.isNull(bean.getDuty_nm())+"]]></duty_nm>");
				
				out.println("<login_last_date><![CDATA["+CommonUtil.getDateFormat(1,bean.getLogin_last_date())+"]]></login_last_date>");
				
				out.println("<approval_auth_yn><![CDATA["+CommonUtil.isNull(bean.getApproval_auth_yn())+"]]></approval_auth_yn>");
				out.println("<use_yn><![CDATA["+CommonUtil.isNull(bean.getUse_yn())+"]]></use_yn>");
				out.println("<fb_cmd><![CDATA["+CommonUtil.isNull(bean.getFb_cmd())+"]]></fb_cmd>"); 
				
				out.println("</item>");
			}
			out.println("</items>");
		}
	}
	
	private void userGroupDetailList(JspWriter out, HttpServletRequest req 
			, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{

		List<UserBean> userList		= (List)req.getAttribute("itemList");
		if( !(null!=userList && 0<userList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"'  ></items>");
		}else{
			out.println("<items cnt='"+userList.size()+"'  >");
			for( int i=0; i<userList.size(); i++ ){
				UserBean bean = userList.get(i);
				
				out.println("<item >");
				
				out.println("<row_num><![CDATA["+CommonUtil.comma(bean.getRow_num())+"]]></row_num>");
				out.println("<user_id><![CDATA["+CommonUtil.isNull(bean.getUser_id())+"]]></user_id>");
				out.println("<user_nm><![CDATA["+CommonUtil.isNull(bean.getUser_nm())+"]]></user_nm>");
				 
				out.println("<fb_cmd><![CDATA["+CommonUtil.isNull(bean.getFb_cmd())+"]]></fb_cmd>"); 
				
				out.println("</item>"); 
			}
			out.println("</items>");
		}
	}
	
	private void agentPreviewHostList(JspWriter out, HttpServletRequest req 
			, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{

		List<CommonBean> itemList		= (List)req.getAttribute("itemList");
		if( !(null!=itemList && 0<itemList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"'  ></items>");
		}else{
			out.println("<items cnt='"+itemList.size()+"'  >");
			for( int i=0; i<itemList.size(); i++ ){
				CommonBean bean = itemList.get(i);
				
				out.println("<item >");
				
				out.println("<host_name><![CDATA["+CommonUtil.comma(bean.getHostname())+"]]></host_name>");
				out.println("<agt_ip><![CDATA["+CommonUtil.isNull(bean.getAgt_ip())+"]]></agt_ip>");
				out.println("<agt_mac><![CDATA["+CommonUtil.isNull(bean.getAgt_mac())+"]]></agt_mac>");
				
				out.println("</item>"); 
			}
			out.println("</items>");
		}
	}
	
	private void defJobIdChk(JspWriter out, HttpServletRequest req 
			, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
		
		List<String> itemList		= (List)req.getAttribute("itemList");
		if( !(null!=itemList && 0<itemList.size()) ){
			out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
		}else{
			out.println("<items cnt='"+itemList.size()+"' >");
			out.println("<item >");
			String jobIds = "";
			for( int i=0; i<itemList.size(); i++ ){
				String jobId = itemList.get(i);
				if(!jobIds.equals("")) {
					jobIds += ",";
				}
				jobIds += jobId;
			}
			out.println("<job_ids><![CDATA["+jobIds+"]]></job_ids>");
			out.println("</item >");
			out.println("</items>");
		}
		
	}
	
	private void getHisRunCount(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{

		String s_order_ymd 	= CommonUtil.isNull(paramMap.get("s_order_ymd"));
		String s_job_id 	= CommonUtil.isNull(paramMap.get("s_job_id"));
		
		out.println("<items >");
		out.println("<item >");
			
		Map<String, String> pMap = new HashMap<String, String>();
		
		pMap.put("s_order_ymd", s_order_ymd);
		pMap.put("s_job_id", s_job_id);
		
		JobBean bean = ((com.ghayoun.works.service.JobService)CommonUtil.getSpringBean("jobService")).dGetDiffRunCount(pMap).get(0);
		
		out.println("<RUN_CNT><![CDATA["+ CommonUtil.isNull(bean.getRun_cnt()) +"]]></RUN_CNT>");
		
		out.println("</item>");
		out.println("</items>");

	}
	
	private void checkHeadApprovalCnt(JspWriter out, HttpServletRequest req, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{

		List<CommonBean> itemList		= (List)req.getAttribute("itemList");
		
		if( !(null!=itemList && 0<itemList.size()) ){
			out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"'  ></items>");
		}else{
			out.println("<items cnt='"+itemList.size()+"'  >");
			for( int i=0; i<itemList.size(); i++ ){
				CommonBean bean = itemList.get(i);

				out.println("<item >");
				out.println("<total_count><![CDATA["+CommonUtil.isNull(bean.getTotal_count())+"]]></total_count>");
				out.println("</item>");
			}
			
			out.println("</items>");
		}
	}
	
%>

