package com.ghayoun.works.service;

import java.io.*;
import java.util.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import com.ghayoun.works.domain.*;

public interface CommonService extends Serializable{
	
	public List<CommonBean> dGetDeptList(Map map);
	
	public List<CommonBean> dGetGroupList(Map map);
	
	public List<CommonBean> dGetDutyList(Map map);
	
	public List<CommonBean> dGetSvrGrpCntList(Map map);
	
	public List<CommonBean> dGetCustomCodeList(Map map);
	
	public CommonBean dGetCustomCodeDetail(Map map);
	public CommonBean dGetCustomCodeDetail_temp(Map map);
	
	public List<CommonBean> dGetCalendarList(Map map);
	
	public List<CommonBean> dGetCalYList(Map map);
	public List<CommonBean> dGetCalYList2(Map map);
	
	public List<CommonBean> dGetCalExList(Map map);
	
	public List<CommonBean> dGetCalDateList(Map map);
	
	public List<CommonBean> dGetAgentList(Map map);
	
	public List<CommonBean> dGetAgentCntList(Map map);
	
	public List<CommonBean> dGetAgentPreviewList(Map map);
	
	public List<CommonBean> dGetIsBizDay(Map map);
	
	public List<CommonBean> dGetAgentPreviewList2(Map map); //21.07.12 Agent 일괄 변경 팝업 내용 추가 (hostnames)
	
	public List<CommonBean> dGetAgentPreviewHostList(Map map);
	
	public List<String> dGetDefJobIdChk(Map map);
	
	public List dGetItemList(Map map) throws Exception;
	
	public Map getExcelDefJobList_ctm(Map map) throws Exception;
	
	public List<CommonBean> dGetAginfoPreviewCnt(Map map);
	
	public String dGetGroupNm(Map map);
	
	//procedure
	public Map dPrcCtmJobDef(Map map) throws Exception;
	
	//procedure
	public Map dPrcCtmDocUdt(Map map) throws Exception;
	
	//procedure	
	public Map dPrcAgentPreview(Map map) throws Exception;
}
	
	
