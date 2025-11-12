<%@ page language="java" contentType="application/xml; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,java.util.*,java.io.*,java.text.*,java.net.*" %>
<%@ page import="javax.servlet.http.HttpServletRequest" %>
<%@ page import="javax.servlet.http.HttpServletResponse" %>
<%@ page import="javax.servlet.jsp.*" %>
<%@ page import="com.google.gson.*" %>
<%@ page import="com.ghayoun.common.util.*" %>
<%@ page import="com.ghayoun.works.domain.*" %>
<%@ page import="com.ghayoun.works.service.*" %>
<%@ page import="com.ghayoun.mina.*" %>
<%@ page import="com.ghayoun.ctm.*,com.ghayoun.ctm.bean.*" %>
<%@ page import="com.ghayoun.my.*" %>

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
		
		if("calList".equals(itemGb)){
			String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			List<String> itemList		= CtmEmDb.getInstance().getCalList(data_center);
			out.println("<option value=''>:: 캘린더 ::</option>");
			for( int i=0; itemList!=null&&i<itemList.size(); i++ ){
				String cal_cd = itemList.get(i);
				
				out.println("<option value='"+cal_cd+"'>"+cal_cd+"</option>");
			}
		}else if("schedTableList".equals(itemGb)){
			String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			List<CtmTableBean> itemList		= CtmEmDb.getInstance().getSchedTableList(data_center,"");
			out.println("<option value=''>:: 스케줄데이블 ::</option>");
			for( int i=0; itemList!=null&&i<itemList.size(); i++ ){
				CtmTableBean bean = itemList.get(i);
				
				out.println("<option value='"+bean.getSched_table()+"'>"+bean.getSched_table()+"</option>");
			}
		}else if("jobGrpList".equals(itemGb)){
			List<String> itemList		= CtmEmDb.getInstance().getJobGrpList(
													CommonUtil.isNull(paramMap.get("s_gb"))
													,CommonUtil.isNull(paramMap.get("s_data_center"))
													,CommonUtil.isNull(paramMap.get("s_job_work"))
													,CommonUtil.isNull(paramMap.get("s_order_ymd"))
													,CommonUtil.isNull(paramMap.get("s_order_ymd_s"))
													,CommonUtil.isNull(paramMap.get("s_order_ymd_e"))
										);
			out.println("<option value=''>:: 작업그룹 ::</option>");
			for( int i=0; itemList!=null&&i<itemList.size(); i++ ){
				out.println("<option value='"+itemList.get(i)+"'>"+itemList.get(i)+"</option>");
			}
		}
		out.println("</select>");
	}else{
		if("emAlarmList".equals(itemGb)){
			emAlarmList(out,request,paramMap,itemType,itemEtc);
		}else if("defTableList".equals(itemGb)){
			defTableList(out,request,paramMap,itemType,itemEtc);
		}else if("defSvrGrpCntList".equals(itemGb)){
			defSvrGrpCntList(out,request,paramMap,itemType,itemEtc);
		}else if("defJobNodeCntList".equals(itemGb)){
			defJobNodeCntList(out,request,paramMap,itemType,itemEtc);
		}else if("actSvrGrpCntList".equals(itemGb)){
			actSvrGrpCntList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobNodeCntList".equals(itemGb)){
			actJobNodeCntList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobNodeGrpCntList".equals(itemGb)){
			actJobNodeGrpCntList(out,request,paramMap,itemType,itemEtc);
		}else if("actSvrGrpNodeGrpCntList".equals(itemGb)){
			actSvrGrpNodeGrpCntList(out,request,paramMap,itemType,itemEtc);
		}else if("defJobList".equals(itemGb)){
			defJobList(out,request,paramMap,itemType,itemEtc);
		}else if("defJobLkList".equals(itemGb)){
			defJobLkList(out,request,paramMap,itemType,itemEtc);
		}else if("defJobCondInList".equals(itemGb)){
			defJobCondInList(out,request,paramMap,itemType,itemEtc);
		}else if("defJobCondOutList".equals(itemGb)){
			defJobCondOutList(out,request,paramMap,itemType,itemEtc);
		}else if("defJobSetVarList".equals(itemGb)){
			defJobSetVarList(out,request,paramMap,itemType,itemEtc);
		}else if("defJobShoutList".equals(itemGb)){
			defJobShoutList(out,request,paramMap,itemType,itemEtc);
		}else if("defJobResQList".equals(itemGb)){
			defJobResQList(out,request,paramMap,itemType,itemEtc);
		}else if("defJobOnDoList".equals(itemGb)){
			defJobOnDoList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobLogList".equals(itemGb)){
			actJobLogList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobWhy".equals(itemGb)){
			actJobWhy(out,request,paramMap,itemType,itemEtc);
		}else if("actJobSysout".equals(itemGb)){
			actJobSysout(out,request,paramMap,itemType,itemEtc);
		}else if("actJobHisList".equals(itemGb)){
			actJobHisList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobAlarmList".equals(itemGb)){
			actJobAlarmList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobList".equals(itemGb)){
			actJobList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobCondOutList".equals(itemGb)){
			actJobCondOutList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobCondInList".equals(itemGb)){
			actJobCondInList(out,request,paramMap,itemType,itemEtc);
		}else if("actJobSetVarList".equals(itemGb)){
			actJobSetVarList(out,request,paramMap,itemType,itemEtc);
		}else if("docJobList".equals(itemGb)){
			docJobList(out,request,paramMap,itemType,itemEtc);
		}else if("docJobErrList".equals(itemGb)){
			docJobErrList(out,request,paramMap,itemType,itemEtc);
		}else if("docUdtList".equals(itemGb)){
			docUdtList(out,request,paramMap,itemType,itemEtc);
		}else if("docUdtCondInList".equals(itemGb)){
			docUdtCondInList(out,request,paramMap,itemType,itemEtc);
		}else if("docUdtSetVarList".equals(itemGb)){
			docUdtSetVarList(out,request,paramMap,itemType,itemEtc);
		}else if("defJobDocCntList".equals(itemGb)){
			defJobDocCntList(out,request,paramMap,itemType,itemEtc);
		}
	}	
}catch(Exception e){
	e.printStackTrace();
}

if(!"json".equals(itemType)) out.println("</doc>");
else out.print("]");
%>

<%!

private void emAlarmList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	
	List<Map<String,String>> itemList = CtmEmDb.getInstance().getEmAlarmList(paramMap);
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType))  out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType))  out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			Map<String,String> bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(i+1));
			
			jObj.addProperty("host_time",CommonUtil.getDateFormat(1,bean.get("host_time")));
			jObj.addProperty("data_center",bean.get("data_center"));
			jObj.addProperty("appl_name",bean.get("appl_name"));
			jObj.addProperty("group_name",bean.get("group_name"));
			jObj.addProperty("job_name",bean.get("job_name"));
			jObj.addProperty("node_id",bean.get("node_id"));
			jObj.addProperty("run_cnt",bean.get("run_cnt"));
			jObj.addProperty("severity",bean.get("severity"));
			jObj.addProperty("message",CommonUtil.toHtmlEnc(bean.get("message")));
			jObj.addProperty("notes",CommonUtil.toHtmlEnc(bean.get("notes")));
			
			jObj.addProperty("serial",bean.get("serial"));
			jObj.addProperty("order_id",bean.get("order_id"));
						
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

private void defTableList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	
	String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	List<CtmTableBean> itemList = CommonUtil.setRowNums(CtmEmDb.getInstance().getSchedTableList(data_center,""),null);
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType))  out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType))  out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmTableBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			
			jObj.addProperty("data_center",bean.getData_center());
			jObj.addProperty("sched_table",bean.getSched_table());
			jObj.addProperty("user_daily", CommonUtil.isNull(bean.getUser_daily()));
			jObj.addProperty("modified_yn",("1".equals(bean.getModified())?"Y":""));
			jObj.addProperty("last_upload",CommonUtil.getDateFormat(1,bean.getLast_upload()));
						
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

private void defSvrGrpCntList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	
	List<CtmInfoBean> itemList = CommonUtil.setRowNums(CtmWorks.getInstance().getDefSvrGrpCntList(paramMap),null);
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmInfoBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			
			jObj.addProperty("svr_grp",bean.getSvr_grp());
			jObj.addProperty("svr_grp_s",CommonUtil.isNull(bean.getSvr_grp_s()));
			
			jObj.addProperty("cnt_total",CommonUtil.comma(bean.getCnt_total()));
			
			jObj.addProperty("cnt_approval_y",CommonUtil.comma(bean.getCnt_approval_y()));
			jObj.addProperty("cnt_approval_n",CommonUtil.comma(bean.getCnt_approval_n()));
			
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
private void defJobNodeCntList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<CtmInfoBean> itemList = CommonUtil.setRowNums(CtmWorks.getInstance().getDefJobNodeCntList(paramMap),null);
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmInfoBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			
			jObj.addProperty("svr_grp",bean.getSvr_grp());
			jObj.addProperty("svr_grp_s",CommonUtil.isNull(bean.getSvr_grp_s()));
			
			jObj.addProperty("cmd_node",CommonUtil.isNull(bean.getCmd_node()));
			jObj.addProperty("cmd_node_nm",CommonUtil.isNull(bean.getCmd_node_nm()));
			jObj.addProperty("cmd_node_user_nm",CommonUtil.isNull(bean.getCmd_node_user_nm()));
			
			jObj.addProperty("cnt_total",CommonUtil.comma(bean.getCnt_total()));
			
			jObj.addProperty("cnt_approval_y",CommonUtil.comma(bean.getCnt_approval_y()));
			jObj.addProperty("cnt_approval_n",CommonUtil.comma(bean.getCnt_approval_n()));
			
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
private void defJobList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	String apply_gb = CommonUtil.isNull(paramMap.get("apply_gb"));
	
	List<CtmJobBean> itemList		= null;
	if("CTM".equals(apply_gb)) itemList = CommonUtil.setRowNums(CtmEmDb.getInstance().getDefJobList(paramMap),null);
	else itemList = CommonUtil.setRowNums(CtmWorks.getInstance().getDefJobList(paramMap),null);
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType))  out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType))  out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			
			jObj.addProperty("key_id",bean.getKey_id());
			jObj.addProperty("key_info",bean.getKey_info());
			
			jObj.addProperty("ctm_table_id",bean.getCtm_table_id());
			jObj.addProperty("ctm_job_id",bean.getCtm_job_id());
			
			jObj.addProperty("in_job_cnt",bean.getIn_job_cnt());
			jObj.addProperty("out_job_cnt",CommonUtil.isNull(bean.getOut_job_cnt(),"0"));
			
			jObj.addProperty("cond_name",CommonUtil.toHtmlEnc(bean.getCond_name()));
			jObj.addProperty("in_ret",CommonUtil.toHtmlEnc(bean.getIn_ret()));
			
			jObj.addProperty("data_center",bean.getData_center());
			jObj.addProperty("sched_table",bean.getSched_table());
			
			jObj.addProperty("appl_name",bean.getAppl_name());
			jObj.addProperty("job_work",bean.getAppl_name());
			jObj.addProperty("job_work_nm",bean.getAppl_name());
			
			jObj.addProperty("group_name",bean.getGroup_name());
			jObj.addProperty("job_grp",bean.getGroup_name());
			jObj.addProperty("job_grp_nm",bean.getGroup_name());
			
			jObj.addProperty("job_name",bean.getJob_name());
			jObj.addProperty("description",CommonUtil.toHtmlEnc(bean.getDescription()));
			
			jObj.addProperty("job_id",bean.getJob_id());
			jObj.addProperty("job_nm",CommonUtil.toHtmlEnc(bean.getJob_nm()));
			
			jObj.addProperty("appl_type",bean.getAppl_type());
			jObj.addProperty("appl_form",bean.getAppl_form());
			jObj.addProperty("task_type",bean.getTask_type());
			
			jObj.addProperty("job_gb",bean.getTask_type());
			jObj.addProperty("job_gb_nm",CommonUtil.getMessage("JOB.GB."+bean.getTask_type()));
			
			jObj.addProperty("memname",CommonUtil.toHtmlEnc(bean.getMemname()));
			jObj.addProperty("mem_lib",CommonUtil.toHtmlEnc(bean.getMem_lib()));
			jObj.addProperty("cmd_line",CommonUtil.toHtmlEnc(bean.getCmd_line()));
			jObj.addProperty("priority",bean.getPriority());
			jObj.addProperty("owner",bean.getOwner());
			jObj.addProperty("critical_yn",("1".equals(bean.getCritical())?"Y":"") );
			jObj.addProperty("confirm_yn",("1".equals(bean.getConfirm_flag())?"Y":"") );
			
			jObj.addProperty("cyclic_yn",("1".equals(bean.getCyclic())?"Y":"") );
			jObj.addProperty("cyclic_info",("1".equals(bean.getCyclic())?"Y":"") );
			jObj.addProperty("cyclic_type",bean.getCyclic_type());
			jObj.addProperty("cyclic_ind",bean.getCyclic_ind());
			jObj.addProperty("cyclic_tolerance",bean.getCyclic_tolerance());
			jObj.addProperty("cyclic_interval",bean.getCyclic_interval());
			jObj.addProperty("cyclic_interval_sequence",bean.getCyclic_interval_sequence());
			jObj.addProperty("cyclic_specific_times",bean.getCyclic_specific_times());
			jObj.addProperty("cyclic_max_rerun",bean.getCyclic_max_rerun());
			
			jObj.addProperty("node_id",bean.getNode_id());
			jObj.addProperty("cmd_node",bean.getNode_id());
			
			jObj.addProperty("days_and_or_ao",("O".equals(bean.getDays_and_or())?"OR":"AND") );
			jObj.addProperty("days_cal",bean.getDays_cal());
			jObj.addProperty("weeks_cal",bean.getWeeks_cal());
			jObj.addProperty("day_str",CommonUtil.toHtmlEnc(bean.getDay_str()));
			jObj.addProperty("w_day_str",CommonUtil.toHtmlEnc(bean.getW_day_str()));
			
			jObj.addProperty("max_wait",bean.getMax_wait());
			jObj.addProperty("from_time",bean.getFrom_time());
			jObj.addProperty("to_time",CommonUtil.toHtmlEnc(bean.getTo_time()));
			
			jObj.addProperty("month_1",bean.getMonth_1());
			jObj.addProperty("month_2",bean.getMonth_2());
			jObj.addProperty("month_3",bean.getMonth_3());
			jObj.addProperty("month_4",bean.getMonth_4());
			jObj.addProperty("month_5",bean.getMonth_5());
			jObj.addProperty("month_6",bean.getMonth_6());
			jObj.addProperty("month_7",bean.getMonth_7());
			jObj.addProperty("month_8",bean.getMonth_8());
			jObj.addProperty("month_9",bean.getMonth_9());
			jObj.addProperty("month_10",bean.getMonth_10());
			jObj.addProperty("month_11",bean.getMonth_11());
			jObj.addProperty("month_12",bean.getMonth_12());
				
			jObj.addProperty("dates_str",bean.getDates_str());
			jObj.addProperty("active_from",bean.getActive_from());
			jObj.addProperty("active_till",bean.getActive_till());
			
			jObj.addProperty("ins_date",CommonUtil.getDateFormat(1,bean.getIns_date()));
			jObj.addProperty("udt_date",CommonUtil.getDateFormat(1,bean.getUdt_date()));
			
			if("Command".equals(bean.getTask_type())){
				jObj.addProperty("cmd",CommonUtil.toHtmlEnc(bean.getCmd_line()));
			}else{
				jObj.addProperty("cmd",CommonUtil.toHtmlEnc(bean.getMemname()));
			}
			
			String sched = "";
			if(CommonUtil.getMessage("CTM.EM.EMPTY_CAL").equals(bean.getDays_cal())){
				sched = "비정기";
				if(!"".equals(bean.getActive_from())) sched = bean.getActive_from();
			}else{
				sched = bean.getDays_cal();
			}
			jObj.addProperty("sched",sched);
			
			jObj.addProperty("sched_time",CommonUtil.getTimeFormat(bean.getFrom_time()));
			
			jObj.addProperty("sched_time_h",CommonUtil.isNull(bean.getFrom_time_h()));
			jObj.addProperty("sched_time_m",CommonUtil.isNull(bean.getFrom_time_m()));
			jObj.addProperty("sched_time_to_h",CommonUtil.isNull(bean.getTo_time_h()));
			jObj.addProperty("sched_time_to_m",CommonUtil.isNull(bean.getTo_time_m()));
			
			jObj.addProperty("ver_seq",bean.getVer_seq());
			jObj.addProperty("job_desc",bean.getJob_desc());
			jObj.addProperty("err_desc",bean.getErr_desc());
			jObj.addProperty("job_class",bean.getJob_class());
			
			jObj.addProperty("crs_time_h",CommonUtil.isNull(bean.getCrs_time_h()));
			jObj.addProperty("crs_time_m",CommonUtil.isNull(bean.getCrs_time_m()));
			jObj.addProperty("cri_time_h",CommonUtil.isNull(bean.getCri_time_h()));
			jObj.addProperty("cri_time_m",CommonUtil.isNull(bean.getCri_time_m()));
			jObj.addProperty("max_time_min",CommonUtil.isNull(bean.getMax_time_min()));
			
			String crs_time = "";
			if(!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))){
				crs_time = bean.getCrs_time_h()+":"+bean.getCrs_time_m();
			}
			String cri_time = "";
			if(!"".equals(CommonUtil.isNull(bean.getCri_time_h()))){
				cri_time = bean.getCri_time_h()+":"+bean.getCri_time_m();
			}
			String max_time = "";
			if(!"".equals(CommonUtil.isNull(bean.getMax_time_min()))){
				max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_min())*60);
			}
			String sched_time_to = "";
			if( !"".equals(CommonUtil.isNull(bean.getTo_time_h())) && !"".equals(CommonUtil.isNull(bean.getTo_time_m())) ){
				sched_time_to = bean.getTo_time_h()+":"+bean.getTo_time_m();
			}
			
			jObj.addProperty("crs_time",crs_time);
			jObj.addProperty("cri_time",cri_time);
			jObj.addProperty("max_time",max_time);
			jObj.addProperty("sched_time_to",sched_time_to);
			
			jObj.addProperty("job_work_user_cd",CommonUtil.isNull(bean.getJob_work_user_cd()));
			jObj.addProperty("job_work_user_cd_1",CommonUtil.isNull(bean.getJob_work_user_cd_1()));
			jObj.addProperty("job_work_user_cd_2",CommonUtil.isNull(bean.getJob_work_user_cd_2()));
			jObj.addProperty("job_work_user_cd_3",CommonUtil.isNull(bean.getJob_work_user_cd_3()));
			
			jObj.addProperty("user_cd",CommonUtil.isNull(bean.getUser_cd()));
			jObj.addProperty("user_nm",CommonUtil.isNull(bean.getUser_nm()));
			jObj.addProperty("dept_nm",CommonUtil.isNull(bean.getDept_nm()));
			jObj.addProperty("duty_nm",CommonUtil.isNull(bean.getDuty_nm()));
			jObj.addProperty("sms_yn",CommonUtil.isNull(bean.getSms_yn()));
			jObj.addProperty("email_yn",CommonUtil.isNull(bean.getEmail_yn()));
			jObj.addProperty("msg_yn",CommonUtil.isNull(bean.getMsg_yn()));
			
			jObj.addProperty("user_cd_1",CommonUtil.isNull(bean.getUser_cd_1()));
			jObj.addProperty("user_nm_1",CommonUtil.isNull(bean.getUser_nm_1()));
			jObj.addProperty("dept_nm_1",CommonUtil.isNull(bean.getDept_nm_1()));
			jObj.addProperty("duty_nm_1",CommonUtil.isNull(bean.getDuty_nm_1()));
			jObj.addProperty("sms_yn_1",CommonUtil.isNull(bean.getSms_yn_1()));
			jObj.addProperty("email_yn_1",CommonUtil.isNull(bean.getEmail_yn_1()));
			jObj.addProperty("msg_yn_1",CommonUtil.isNull(bean.getMsg_yn_1()));
			
			jObj.addProperty("user_cd_2",CommonUtil.isNull(bean.getUser_cd_2()));
			jObj.addProperty("user_nm_2",CommonUtil.isNull(bean.getUser_nm_2()));
			jObj.addProperty("dept_nm_2",CommonUtil.isNull(bean.getDept_nm_2()));
			jObj.addProperty("duty_nm_2",CommonUtil.isNull(bean.getDuty_nm_2()));
			jObj.addProperty("sms_yn_2",CommonUtil.isNull(bean.getSms_yn_2()));
			jObj.addProperty("email_yn_2",CommonUtil.isNull(bean.getEmail_yn_2()));
			jObj.addProperty("msg_yn_2",CommonUtil.isNull(bean.getMsg_yn_2()));
			
			jObj.addProperty("user_cd_3",CommonUtil.isNull(bean.getUser_cd_3()));
			jObj.addProperty("user_nm_3",CommonUtil.isNull(bean.getUser_nm_3()));
			jObj.addProperty("dept_nm_3",CommonUtil.isNull(bean.getDept_nm_3()));
			jObj.addProperty("duty_nm_3",CommonUtil.isNull(bean.getDuty_nm_3()));
			jObj.addProperty("sms_yn_3",CommonUtil.isNull(bean.getSms_yn_3()));
			jObj.addProperty("email_yn_3",CommonUtil.isNull(bean.getEmail_yn_3()));
			jObj.addProperty("msg_yn_3",CommonUtil.isNull(bean.getMsg_yn_3()));
			
			jObj.addProperty("order_date",CommonUtil.getDateFormat(1,bean.getOrder_date()));
			
			jObj.addProperty("avg_sec","");
			jObj.addProperty("avg_sec_nm","");
			if(!"".equals(CommonUtil.isNull(bean.getAvg_sec()))){
				jObj.addProperty("avg_sec",bean.getAvg_sec());
				jObj.addProperty("avg_sec_nm",CommonUtil.getTimeFormat(Integer.parseInt(bean.getAvg_sec())));
			}
			
			jObj.addProperty("apply_date",CommonUtil.getDateFormat(1,bean.getApply_date()));
			jObj.addProperty("apply_reason",CommonUtil.isNull(bean.getApply_reason()));
			jObj.addProperty("apply_err_yn",("Y".equals(bean.getApply_err_yn())?"Y":"") );
			jObj.addProperty("doc_cd",CommonUtil.isNull(bean.getDoc_cd()));
			jObj.addProperty("doc_gb",CommonUtil.isNull(bean.getDoc_gb()));
			jObj.addProperty("doc_gb_nm",CommonUtil.getMessage("DOC.GB."+bean.getDoc_gb()));
			
			String doc_state = CommonUtil.isNull(bean.getDoc_state());
			String doc_state_nm = "";
			if(!"".equals(doc_state) && !"00".equals(doc_state)) doc_state_nm = CommonUtil.getMessage("DOC.STATE."+bean.getDoc_state());
			//if( "02".equals(doc_state) && "Y".equals(CommonUtil.isNull(bean.getCompare_diff_yn())) ) doc_state_nm = "<span style='color:red'>"+doc_state_nm+"</span>";
			
			jObj.addProperty("doc_state",doc_state);
			jObj.addProperty("doc_state_nm",doc_state_nm);
			
			jObj.addProperty("report_date",CommonUtil.getDateFormat(1,bean.getReport_date()));
			jObj.addProperty("doc_user_cd",CommonUtil.isNull(bean.getDoc_user_cd()));
			jObj.addProperty("doc_user_nm",CommonUtil.isNull(bean.getDoc_user_nm()));
			jObj.addProperty("doc_dept_nm",CommonUtil.isNull(bean.getDoc_dept_nm()));
			jObj.addProperty("doc_duty_nm",CommonUtil.isNull(bean.getDoc_duty_nm()));
			jObj.addProperty("doc_user_info","["+bean.getDoc_dept_nm()+"]["+bean.getDoc_duty_nm()+"] "+bean.getDoc_user_nm());
			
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


private void defJobLkList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	String apply_gb = CommonUtil.isNull(paramMap.get("apply_gb"));
	
	List<CtmJobBean> itemList		= null;
	if("CTM".equals(apply_gb)) itemList = CtmEmDb.getInstance().getDefJobLkList(paramMap);
	else itemList = CtmWorks.getInstance().getDefJobLkList(paramMap);
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType))  out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType))  out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("key_id",bean.getKey_id());
			jObj.addProperty("key_info",bean.getKey_info());
			
			jObj.addProperty("in_opt",CommonUtil.toHtmlEnc(bean.getIn_opt()));
			jObj.addProperty("in_order",CommonUtil.toHtmlEnc(bean.getIn_order()));
			jObj.addProperty("in_ret",CommonUtil.toHtmlEnc(bean.getIn_ret()));
			
			jObj.addProperty("in_key_id",CommonUtil.toHtmlEnc(bean.getIn_key_id()));
			jObj.addProperty("in_key_info",CommonUtil.toHtmlEnc(bean.getIn_key_info()));
						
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


private void defJobCondInList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	String apply_gb = CommonUtil.isNull(paramMap.get("apply_gb"));
	
	List<CtmJobCondInBean> itemList		= null;
	if("CTM".equals(apply_gb)) itemList = CtmEmDb.getInstance().getDefJobCondInList(paramMap);
	else itemList = CtmWorks.getInstance().getDefJobCondInList(paramMap);
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType))  out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType))  out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobCondInBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			
			jObj.addProperty("key",bean.getKey());
			
			jObj.addProperty("cond_name",CommonUtil.toHtmlEnc(bean.getCond_name()));
			jObj.addProperty("odate",CommonUtil.toHtmlEnc(bean.getOdate()));
			jObj.addProperty("and_or",CommonUtil.toHtmlEnc(bean.getAnd_or()));
			jObj.addProperty("parentheses",CommonUtil.toHtmlEnc(bean.getParentheses()));
			
			jObj.addProperty("isn_",CommonUtil.toHtmlEnc(bean.getIsn_()));
			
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

private void defJobCondOutList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	String apply_gb = CommonUtil.isNull(paramMap.get("apply_gb"));
	
	List<CtmJobCondOutBean> itemList		= null;
	if("CTM".equals(apply_gb)) itemList = CtmEmDb.getInstance().getDefJobCondOutList(paramMap);
	else itemList = CtmWorks.getInstance().getDefJobCondOutList(paramMap);
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType))  out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType))  out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobCondOutBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			
			jObj.addProperty("key",bean.getKey());
			
			jObj.addProperty("cond_name",CommonUtil.toHtmlEnc(bean.getCond_name()));
			jObj.addProperty("odate",CommonUtil.toHtmlEnc(bean.getOdate()));
			jObj.addProperty("sign",CommonUtil.toHtmlEnc(bean.getSign()));
						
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

private void defJobSetVarList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	String apply_gb = CommonUtil.isNull(paramMap.get("apply_gb"));
	
	List<CtmJobSetVarBean> itemList		= null;
	if("CTM".equals(apply_gb)) itemList = CtmEmDb.getInstance().getDefJobSetVarList(paramMap);
	else itemList = CtmWorks.getInstance().getDefJobSetVarList(paramMap);
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType))  out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType))  out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobSetVarBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			
			jObj.addProperty("key",bean.getKey());
			
			jObj.addProperty("var_name",CommonUtil.toHtmlEnc(bean.getVar_name()));
			jObj.addProperty("var_value",CommonUtil.toHtmlEnc(bean.getVar_value()));
						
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

private void defJobShoutList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	String apply_gb = CommonUtil.isNull(paramMap.get("apply_gb"));
	
	List<CtmJobShoutBean> itemList		= null;
	if("CTM".equals(apply_gb)) itemList = CtmEmDb.getInstance().getDefJobShoutList(paramMap);
	else itemList = CtmWorks.getInstance().getDefJobShoutList(paramMap);
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType))  out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType))  out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobShoutBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			
			jObj.addProperty("key",bean.getKey());
			
			jObj.addProperty("when_cond",CommonUtil.toHtmlEnc(bean.getWhen_cond()));
			jObj.addProperty("shout_time",CommonUtil.toHtmlEnc(bean.getShout_time()));
			jObj.addProperty("shout_dest",CommonUtil.toHtmlEnc(bean.getShout_dest()));
			jObj.addProperty("urgency",CommonUtil.toHtmlEnc(bean.getUrgency()));
			jObj.addProperty("message",CommonUtil.toHtmlEnc(bean.getMessage()));
						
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

private void defJobResQList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	String apply_gb = CommonUtil.isNull(paramMap.get("apply_gb"));
	
	List<CtmJobResQBean> itemList		= null;
	if("CTM".equals(apply_gb)) itemList = CtmEmDb.getInstance().getDefJobResQList(paramMap);
	else itemList = CtmWorks.getInstance().getDefJobResQList(paramMap);
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType))  out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType))  out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobResQBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			
			jObj.addProperty("key",bean.getKey());
			
			jObj.addProperty("res_name",CommonUtil.toHtmlEnc(bean.getRes_name()));
			jObj.addProperty("quant",CommonUtil.toHtmlEnc(bean.getQuant()));
						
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

private void defJobOnDoList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	String apply_gb = CommonUtil.isNull(paramMap.get("apply_gb"));
	
	List<CtmJobOnDoBean> itemList		= null;
	if("CTM".equals(apply_gb)) itemList = CtmEmDb.getInstance().getDefJobOnDoList(paramMap);
	else itemList = CtmWorks.getInstance().getDefJobOnDoList(paramMap);
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType))  out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType))  out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobOnDoBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			
			jObj.addProperty("key",bean.getKey());
			
			jObj.addProperty("ondo_type",bean.getOndo_type());
			
			jObj.addProperty("on_stmt",CommonUtil.toHtmlEnc(bean.getOn_stmt()));
			jObj.addProperty("on_code",CommonUtil.toHtmlEnc(bean.getOn_code()));
			
			jObj.addProperty("do_act",CommonUtil.toHtmlEnc(bean.getDo_act()));
			
			jObj.addProperty("shout_dest",CommonUtil.toHtmlEnc(bean.getShout_dest()));
			jObj.addProperty("shout_urgency",CommonUtil.toHtmlEnc(bean.getShout_urgency()));
			jObj.addProperty("shout_message",CommonUtil.toHtmlEnc(bean.getShout_message()));
			
			jObj.addProperty("cond_name",CommonUtil.toHtmlEnc(bean.getCond_name()));
			jObj.addProperty("cond_odate",CommonUtil.toHtmlEnc(bean.getCond_odate()));
			jObj.addProperty("cond_sign",CommonUtil.toHtmlEnc(bean.getCond_sign()));
			
			jObj.addProperty("var_name",CommonUtil.toHtmlEnc(bean.getVar_name()));
			jObj.addProperty("var_value",CommonUtil.toHtmlEnc(bean.getVar_value()));
			
			jObj.addProperty("force_table",CommonUtil.toHtmlEnc(bean.getForce_table()));
			jObj.addProperty("force_job",CommonUtil.toHtmlEnc(bean.getForce_job()));
			jObj.addProperty("force_odate",CommonUtil.toHtmlEnc(bean.getForce_odate()));
			
			jObj.addProperty("output_opt",CommonUtil.toHtmlEnc(bean.getOutput_opt()));
			jObj.addProperty("output_parm",CommonUtil.toHtmlEnc(bean.getOutput_parm()));
			
			jObj.addProperty("mail_urgency",CommonUtil.toHtmlEnc(bean.getMail_urgency()));
			jObj.addProperty("mail_dest",CommonUtil.toHtmlEnc(bean.getMail_dest()));
			jObj.addProperty("mail_dest_cc",CommonUtil.toHtmlEnc(bean.getMail_dest_cc()));
			jObj.addProperty("mail_subject",CommonUtil.toHtmlEnc(bean.getMail_subject()));
			jObj.addProperty("mail_message",CommonUtil.toHtmlEnc(bean.getMail_message()));
			
			String ondo_parms = "";
			if("ON".equals(bean.getOndo_type())){
				ondo_parms+="stmt="+bean.getOn_stmt();
				ondo_parms+=", code="+bean.getOn_code();
			}else if("DO".equals(bean.getOndo_type())){
				ondo_parms+="action="+bean.getDo_act();
			}else if("DOSHOUT".equals(bean.getOndo_type())){
				ondo_parms+="dest="+bean.getShout_dest();
				ondo_parms+=", urgency="+bean.getShout_urgency();
				ondo_parms+=", message="+bean.getShout_message();
			}else if("DOCOND".equals(bean.getOndo_type())){
				ondo_parms+="condition="+bean.getCond_name();
				ondo_parms+=", odate="+bean.getCond_odate();
				ondo_parms+=", sign="+bean.getCond_sign();
			}else if("DOVARIABLE".equals(bean.getOndo_type())){
				ondo_parms+="name="+bean.getVar_name();
				ondo_parms+=", value="+bean.getVar_value();
			}else if("DOFORCEJOB".equals(bean.getOndo_type())){
				ondo_parms+="sched_table="+bean.getForce_table();
				ondo_parms+=", job="+bean.getForce_job();
				ondo_parms+=", odate="+bean.getForce_odate();
			}else if("DOOUTPUT".equals(bean.getOndo_type())){
				ondo_parms+="sysopt="+bean.getOutput_opt();
				ondo_parms+=", parm="+bean.getOutput_parm();
			}else if("DOMAIL".equals(bean.getOndo_type())){
				ondo_parms+="urgency="+bean.getMail_urgency();
				ondo_parms+=", dest="+bean.getMail_dest();
				ondo_parms+=", dest_cc="+bean.getMail_dest_cc();
				ondo_parms+=", subject="+bean.getMail_subject();
				ondo_parms+=", message="+bean.getMail_message();
			}
			
			jObj.addProperty("ondo_parms",CommonUtil.toHtmlEnc(ondo_parms));
						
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
private void actJobLogList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<CtmJobBean> itemList		= CommonUtil.setRowNums(CtmWorks.getInstance().getActJobLogList(paramMap),null);
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			
			jObj.addProperty("data_center",bean.getData_center());
			jObj.addProperty("order_ymd",bean.getOrder_ymd());
			jObj.addProperty("order_id",bean.getOrder_id());
			
			jObj.addProperty("job_name",bean.getJob_name());
			jObj.addProperty("job_id",bean.getJob_name());
			
			jObj.addProperty("log_gb_nm",bean.getLog_msg());
			
			jObj.addProperty("cpu_id",bean.getCpu_id());
			
			jObj.addProperty("ins_date",CommonUtil.getDateFormat(1,bean.getIns_date()));
			jObj.addProperty("user_cd",CommonUtil.isNull(bean.getUser_cd()));
			jObj.addProperty("user_nm",CommonUtil.isNull(bean.getUser_nm()));
			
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
private void actJobWhy(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	String act_yn = CommonUtil.isNull(paramMap.get("act_yn"));
	String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	String order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	String order_id = CommonUtil.isNull(paramMap.get("s_order_id"));
	
	
	out.println("<items >");
	out.println("<item >");
	
	String rOut = CtmWorks.getInstance().getJobWhy(act_yn,data_center,order_id);
	
	out.println("<r_out><![CDATA["+ CommonUtil.toHtmlEnc(CommonUtil.toXml10(rOut)) +"]]></r_out>");
	//System.out.println("<r_out><![CDATA["+ rOut +"]]></r_out>");
	
	out.println("</item>");
	
	out.println("</items>");
	
}
private void actJobSysout(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	String act_yn = CommonUtil.isNull(paramMap.get("act_yn"));
	String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	String order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	String order_id = CommonUtil.isNull(paramMap.get("s_order_id"));
	String run_cnt = CommonUtil.isNull(paramMap.get("s_run_cnt"),"0");
	
	String cpu_id = CommonUtil.isNull(paramMap.get("s_cpu_id"));
	
	out.println("<items >");
	out.println("<item >");
	
	String rOut = "";
	if("0".equals(run_cnt)){
		rOut = "Job Is Not Started.";
	}else{
		rOut = CtmWorks.getInstance().getJobSysout(act_yn,data_center,order_ymd,order_id,run_cnt,cpu_id);
	}
	
	out.println("<r_out><![CDATA["+ CommonUtil.toHtmlEnc(CommonUtil.toXml10(rOut)) +"]]></r_out>");
	//System.out.println("<r_out><![CDATA["+ rOut +"]]></r_out>");
	
	out.println("</item>");
	
	out.println("</items>");
	
}
private void actJobHisList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	
	List<CtmJobBean> itemList		= CommonUtil.setRowNums(CtmWorks.getInstance().getActJobRunInfoList(paramMap),null);
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		String newday_time = CtmEmDb.getInstance().getCtmInfo(data_center).getNewday_time();
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			
			jObj.addProperty("order_w",CommonUtil.getDateOfWeekKor(bean.getOrder_ymd()));
			
			jObj.addProperty("data_center",bean.getData_center());
			jObj.addProperty("order_ymd",bean.getOrder_ymd());
			jObj.addProperty("order_id",bean.getOrder_id());
			
			jObj.addProperty("job_name",bean.getJob_name());
			jObj.addProperty("job_id",bean.getJob_name());
			
			String job_status_to = CommonUtil.toJobStatus_ctm(newday_time,bean.getState(),bean.getStatus()
					,CommonUtil.isNull(bean.getOrder_ymd()),CommonUtil.isNull(bean.getFrom_time_h()),CommonUtil.isNull(bean.getFrom_time_m()) );
			String job_status_nm = CommonUtil.getMessage("JOB.STATUS.GB."+job_status_to);
			String job_status_nm_c = "<span style='font-weight:bold;color:"+CommonUtil.getMessage("JOB.STATUS.GB."+job_status_to+".COLOR")+"'>"+job_status_nm+"</span>";
			
			jObj.addProperty("job_status",CommonUtil.getJobStatusCode_ctm(job_status_to));
			jObj.addProperty("job_status_to",job_status_to);
			jObj.addProperty("job_status_nm",job_status_nm);
			jObj.addProperty("job_status_nm_c",job_status_nm_c);
			
			jObj.addProperty("cpu_id",CommonUtil.isNull(bean.getCpu_id()));
			jObj.addProperty("run_cnt",CommonUtil.isNull(bean.getRun_cnt()));
			jObj.addProperty("start_date",CommonUtil.getDateFormat(1,bean.getStart_time()));
			jObj.addProperty("end_date",CommonUtil.getDateFormat(1,bean.getEnd_time()));
			jObj.addProperty("elapsed_time",CommonUtil.getDiffTime(bean.getStart_time(),CommonUtil.isNull(bean.getEnd_time(),CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS"))) );
			jObj.addProperty("elapsed_time_sec",CommonUtil.getDiffTimeSec(bean.getStart_time(),CommonUtil.isNull(bean.getEnd_time(),CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS"))) );
			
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
private void actJobAlarmList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	
	List<CtmJobBean> itemList		= CommonUtil.setRowNums(CtmWorks.getInstance().getActJobAlarmList(paramMap),null);
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		String newday_time = CtmEmDb.getInstance().getCtmInfo(data_center).getNewday_time();
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			
			jObj.addProperty("job_kind_nm",CommonUtil.getMessage("JOB.KIND.CTM"));
			
			jObj.addProperty("data_center",bean.getData_center());
			jObj.addProperty("order_ymd",bean.getOrder_ymd());
			jObj.addProperty("order_id",bean.getOrder_id());
			jObj.addProperty("log_seq",bean.getLog_seq());
			
			jObj.addProperty("act_yn",bean.getAct_yn());
			
			jObj.addProperty("log_gb",bean.getLog_gb());
			jObj.addProperty("log_gb_nm",CommonUtil.getMessage("JOB.ALARM.LOG.GB."+bean.getLog_gb()));
			jObj.addProperty("log_msg",CommonUtil.isNull(bean.getLog_msg()));
			jObj.addProperty("err_act",CommonUtil.isNull(bean.getErr_act()));
			
			jObj.addProperty("err_gb",CommonUtil.isNull(bean.getErr_gb()));
			jObj.addProperty("err_cd",CommonUtil.isNull(bean.getErr_cd()));
			jObj.addProperty("err_content",CommonUtil.isNull(bean.getErr_content()));
			jObj.addProperty("err_pgm",CommonUtil.isNull(bean.getErr_pgm()));
			jObj.addProperty("err_ymd",CommonUtil.isNull(bean.getErr_ymd()));
			jObj.addProperty("err_time_h",CommonUtil.isNull(bean.getErr_time_h()));
			jObj.addProperty("err_time_m",CommonUtil.isNull(bean.getErr_time_m()));
			jObj.addProperty("err_new_yn",CommonUtil.isNull(bean.getErr_new_yn()));
			jObj.addProperty("err_user_cd",CommonUtil.isNull(bean.getErr_user_cd()));
			jObj.addProperty("err_user_nm",CommonUtil.isNull(bean.getErr_user_nm()));
			
			String err_date_time = "";
			if(!"".equals(CommonUtil.isNull(bean.getErr_ymd()))){
				err_date_time = CommonUtil.getDateFormat(1,bean.getErr_ymd());
				err_date_time += " "+bean.getErr_time_h()+":"+bean.getErr_time_m();
			}
			String err_nm = CommonUtil.getMessage("JOB.ALARM.ERR.GB."+CommonUtil.isNull(bean.getErr_gb()));
			if(!"".equals(CommonUtil.isNull(bean.getErr_nm()))){
				err_nm ="["+err_nm+"] "+CommonUtil.isNull(bean.getErr_nm());
			}
			
			jObj.addProperty("err_date_time",err_date_time);
			jObj.addProperty("err_nm",err_nm);
			
			jObj.addProperty("doc_cd",CommonUtil.isNull(bean.getDoc_cd()));
			jObj.addProperty("doc_state",CommonUtil.isNull(bean.getDoc_state()));
			jObj.addProperty("doc_state_nm",CommonUtil.getMessage("DOC.STATE."+bean.getDoc_state()));
			
			jObj.addProperty("udt_date",CommonUtil.getDateFormat(1,bean.getUdt_date()));
			
			jObj.addProperty("appl_name",bean.getAppl_name());
			jObj.addProperty("job_work",bean.getAppl_name());
			jObj.addProperty("job_work_nm",bean.getAppl_name());
			
			jObj.addProperty("group_name",bean.getGroup_name());
			jObj.addProperty("job_grp",bean.getGroup_name());
			jObj.addProperty("job_grp_nm",bean.getGroup_name());
			
			jObj.addProperty("job_name",bean.getJob_name());
			jObj.addProperty("description",CommonUtil.toHtmlEnc(bean.getDescription()));
			
			jObj.addProperty("job_id",bean.getJob_id());
			jObj.addProperty("job_nm",CommonUtil.toHtmlEnc(bean.getJob_nm()));
			
			jObj.addProperty("appl_type",bean.getAppl_type());
			jObj.addProperty("appl_form",bean.getAppl_form());
			jObj.addProperty("task_type",bean.getTask_type());
			
			jObj.addProperty("job_gb",bean.getTask_type());
			jObj.addProperty("job_gb_nm",CommonUtil.getMessage("JOB.GB."+bean.getTask_type()));
			
			jObj.addProperty("memname",CommonUtil.toHtmlEnc(bean.getMemname()));
			jObj.addProperty("mem_lib",CommonUtil.toHtmlEnc(bean.getMem_lib()));
			jObj.addProperty("cmd_line",CommonUtil.toHtmlEnc(bean.getCmd_line()));
			jObj.addProperty("priority",bean.getPriority());
			jObj.addProperty("owner",bean.getOwner());
			jObj.addProperty("critical_yn",("1".equals(bean.getCritical())?"Y":"") );
			jObj.addProperty("confirm_yn",("1".equals(bean.getConfirm_flag())?"Y":"") );
			
			jObj.addProperty("cyclic_yn",("1".equals(bean.getCyclic())?"Y":"") );
			jObj.addProperty("cyclic_info",("1".equals(bean.getCyclic())?"Y":"") );
			jObj.addProperty("cyclic_type",bean.getCyclic_type());
			jObj.addProperty("cyclic_ind",bean.getCyclic_ind());
			jObj.addProperty("cyclic_tolerance",bean.getCyclic_tolerance());
			jObj.addProperty("cyclic_interval",bean.getCyclic_interval());
			jObj.addProperty("cyclic_interval_sequence",bean.getCyclic_interval_sequence());
			jObj.addProperty("cyclic_specific_times",bean.getCyclic_specific_times());
			jObj.addProperty("cyclic_max_rerun",bean.getCyclic_max_rerun());
			
			jObj.addProperty("node_id",bean.getNode_id());
			jObj.addProperty("cmd_node",bean.getNode_id());
			
			jObj.addProperty("max_wait",bean.getMax_wait());
			jObj.addProperty("from_time",bean.getFrom_time());
			jObj.addProperty("to_time",CommonUtil.toHtmlEnc(bean.getTo_time()));
			
			if("Command".equals(bean.getTask_type())){
				jObj.addProperty("cmd",CommonUtil.toHtmlEnc(bean.getCmd_line()));
			}else{
				jObj.addProperty("cmd",CommonUtil.toHtmlEnc(bean.getMemname()));
			}
			
			jObj.addProperty("sched_time",CommonUtil.getTimeFormat(bean.getFrom_time()));
			
			jObj.addProperty("sched_time_h",CommonUtil.isNull(bean.getFrom_time_h()));
			jObj.addProperty("sched_time_m",CommonUtil.isNull(bean.getFrom_time_m()));
			jObj.addProperty("sched_time_to_h",CommonUtil.isNull(bean.getTo_time_h()));
			jObj.addProperty("sched_time_to_m",CommonUtil.isNull(bean.getTo_time_m()));
			
			String job_status_to = CommonUtil.toJobStatus_ctm(newday_time,bean.getState(),bean.getStatus()
					,CommonUtil.isNull(bean.getOrder_ymd()),CommonUtil.isNull(bean.getFrom_time_h()),CommonUtil.isNull(bean.getFrom_time_m()) );
			String job_status_nm = CommonUtil.getMessage("JOB.STATUS.GB."+job_status_to);
			String job_status_nm_c = "<span style='font-weight:bold;color:"+CommonUtil.getMessage("JOB.STATUS.GB."+job_status_to+".COLOR")+"'>"+job_status_nm+"</span>";
			
			jObj.addProperty("job_status",CommonUtil.getJobStatusCode_ctm(job_status_to));
			jObj.addProperty("job_status_to",job_status_to);
			jObj.addProperty("job_status_nm",job_status_nm);
			jObj.addProperty("job_status_nm_c",job_status_nm_c);
			
			jObj.addProperty("hold_yn",("1".equals(bean.getHold_flag())?"Y":"") );
			jObj.addProperty("cpu_id",CommonUtil.isNull(bean.getCpu_id()));
			jObj.addProperty("run_cnt",CommonUtil.isNull(bean.getRun_cnt()));
			jObj.addProperty("start_date",CommonUtil.getDateFormat(1,bean.getStart_time()));
			jObj.addProperty("end_date",CommonUtil.getDateFormat(1,bean.getEnd_time()));
			jObj.addProperty("elapsed_time",CommonUtil.getDiffTime(bean.getStart_time(),CommonUtil.isNull(bean.getEnd_time(),CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS"))) );
			jObj.addProperty("elapsed_time_sec",CommonUtil.getDiffTimeSec(bean.getStart_time(),CommonUtil.isNull(bean.getEnd_time(),CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS"))) );
			
			jObj.addProperty("job_desc",bean.getJob_desc());
			jObj.addProperty("err_desc",bean.getErr_desc());
			jObj.addProperty("job_class",bean.getJob_class());
			
			jObj.addProperty("crs_time_h",CommonUtil.isNull(bean.getCrs_time_h()));
			jObj.addProperty("crs_time_m",CommonUtil.isNull(bean.getCrs_time_m()));
			jObj.addProperty("cri_time_h",CommonUtil.isNull(bean.getCri_time_h()));
			jObj.addProperty("cri_time_m",CommonUtil.isNull(bean.getCri_time_m()));
			jObj.addProperty("max_time_min",CommonUtil.isNull(bean.getMax_time_min()));
			
			String crs_time = "";
			if(!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))){
				crs_time = bean.getCrs_time_h()+":"+bean.getCrs_time_m();
			}
			String cri_time = "";
			if(!"".equals(CommonUtil.isNull(bean.getCri_time_h()))){
				cri_time = bean.getCri_time_h()+":"+bean.getCri_time_m();
			}
			String max_time = "";
			if(!"".equals(CommonUtil.isNull(bean.getMax_time_min()))){
				max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_min())*60);
			}
			String sched_time_to = "";
			if( !"".equals(CommonUtil.isNull(bean.getTo_time_h())) && !"".equals(CommonUtil.isNull(bean.getTo_time_m())) ){
				sched_time_to = bean.getTo_time_h()+":"+bean.getTo_time_m();
			}
			
			String time_over_yn = "N";
			if( !"".equals(crs_time) && CommonUtil.isJobTimeOver_ctm("crs",newday_time,bean) ) {
				time_over_yn = "Y";
				crs_time = "<span style='color:red'>"+crs_time+"</span>";
			}
			if( !"".equals(cri_time) && CommonUtil.isJobTimeOver_ctm("cri",newday_time,bean) ) {
				time_over_yn = "Y";
				cri_time = "<span style='color:red'>"+cri_time+"</span>";
			}
			if( !"".equals(max_time) && CommonUtil.isJobTimeOver_ctm("max",newday_time,bean) ) {
				time_over_yn = "Y";
				max_time = "<span style='color:red'>"+max_time+"</span>";
			}
			if( !"".equals(sched_time_to) && CommonUtil.isJobTimeOver_ctm("to",newday_time,bean) ) {
				time_over_yn = "Y";
				sched_time_to = "<span style='color:red'>"+sched_time_to+"</span>";
			}
			jObj.addProperty("time_over_yn",time_over_yn);
			
			jObj.addProperty("crs_time",crs_time);
			jObj.addProperty("cri_time",cri_time);
			jObj.addProperty("max_time",max_time);
			jObj.addProperty("sched_time_to",sched_time_to);
			
			jObj.addProperty("job_work_user_cd",CommonUtil.isNull(bean.getJob_work_user_cd()));
			jObj.addProperty("job_work_user_cd_1",CommonUtil.isNull(bean.getJob_work_user_cd_1()));
			jObj.addProperty("job_work_user_cd_2",CommonUtil.isNull(bean.getJob_work_user_cd_2()));
			jObj.addProperty("job_work_user_cd_3",CommonUtil.isNull(bean.getJob_work_user_cd_3()));
			
			jObj.addProperty("user_cd",CommonUtil.isNull(bean.getUser_cd()));
			jObj.addProperty("user_nm",CommonUtil.isNull(bean.getUser_nm()));
			jObj.addProperty("dept_nm",CommonUtil.isNull(bean.getDept_nm()));
			jObj.addProperty("duty_nm",CommonUtil.isNull(bean.getDuty_nm()));
			
			jObj.addProperty("user_cd_1",CommonUtil.isNull(bean.getUser_cd_1()));
			jObj.addProperty("user_nm_1",CommonUtil.isNull(bean.getUser_nm_1()));
			jObj.addProperty("dept_nm_1",CommonUtil.isNull(bean.getDept_nm_1()));
			jObj.addProperty("duty_nm_1",CommonUtil.isNull(bean.getDuty_nm_1()));
			
			jObj.addProperty("user_cd_2",CommonUtil.isNull(bean.getUser_cd_2()));
			jObj.addProperty("user_nm_2",CommonUtil.isNull(bean.getUser_nm_2()));
			jObj.addProperty("dept_nm_2",CommonUtil.isNull(bean.getDept_nm_2()));
			jObj.addProperty("duty_nm_2",CommonUtil.isNull(bean.getDuty_nm_2()));
			
			jObj.addProperty("user_cd_3",CommonUtil.isNull(bean.getUser_cd_3()));
			jObj.addProperty("user_nm_3",CommonUtil.isNull(bean.getUser_nm_3()));
			jObj.addProperty("dept_nm_3",CommonUtil.isNull(bean.getDept_nm_3()));
			jObj.addProperty("duty_nm_3",CommonUtil.isNull(bean.getDuty_nm_3()));
			
			jObj.addProperty("avg_sec","");
			jObj.addProperty("avg_sec_nm","");
			if(!"".equals(CommonUtil.isNull(bean.getAvg_sec()))){
				jObj.addProperty("avg_sec",bean.getAvg_sec());
				jObj.addProperty("avg_sec_nm",CommonUtil.getTimeFormat(Integer.parseInt(bean.getAvg_sec())));
			}
			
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
private void actJobList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	
	String s_svr_cg = CommonUtil.isNull(paramMap.get("s_svr_cg"));
	Map<String,CommonBean> mNode = CommonUtil.toMapCustomCodeList(CommonUtil.getCustomCodeAndList("CTM_CMD_NODE"
															,new String[]{"s_c_etc_5"}
															,new String[]{data_center}
														));
	
	List<CtmJobBean> itemList		= CommonUtil.setRowNums(CtmWorks.getInstance().getActJobList(paramMap),null);
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		String newday_time = CtmEmDb.getInstance().getCtmInfo(data_center).getNewday_time();
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			
			jObj.addProperty("key_id",bean.getKey_id());
			jObj.addProperty("key_info",bean.getKey_info());
			
			jObj.addProperty("job_kind_nm",CommonUtil.getMessage("JOB.KIND.CTM"));
			
			jObj.addProperty("data_center",bean.getData_center());
			jObj.addProperty("sched_table",bean.getSched_table());
			
			jObj.addProperty("order_ymd",bean.getOrder_ymd());
			jObj.addProperty("order_id",bean.getOrder_id());
			
			jObj.addProperty("act_yn",bean.getAct_yn());
			
			jObj.addProperty("in_job_cnt",bean.getIn_job_cnt());
			jObj.addProperty("out_job_cnt",CommonUtil.isNull(bean.getOut_job_cnt(),"0"));
			
			jObj.addProperty("cond_name",CommonUtil.toHtmlEnc(bean.getCond_name()));
			jObj.addProperty("in_ret",CommonUtil.toHtmlEnc(bean.getIn_ret()));
			
			jObj.addProperty("appl_name",bean.getAppl_name());
			jObj.addProperty("job_work",bean.getAppl_name());
			jObj.addProperty("job_work_nm",bean.getAppl_name());
			
			jObj.addProperty("group_name",bean.getGroup_name());
			jObj.addProperty("job_grp",bean.getGroup_name());
			jObj.addProperty("job_grp_nm",bean.getGroup_name());
			
			jObj.addProperty("job_name",bean.getJob_name());
			jObj.addProperty("description",CommonUtil.toHtmlEnc(bean.getDescription()));
			
			jObj.addProperty("job_id",bean.getJob_id());
			jObj.addProperty("job_nm",CommonUtil.toHtmlEnc(bean.getJob_nm()));
			
			jObj.addProperty("appl_type",bean.getAppl_type());
			jObj.addProperty("appl_form",bean.getAppl_form());
			jObj.addProperty("task_type",bean.getTask_type());
			
			jObj.addProperty("job_gb",bean.getTask_type());
			jObj.addProperty("job_gb_nm",CommonUtil.getMessage("JOB.GB."+bean.getTask_type()));
			
			jObj.addProperty("memname",CommonUtil.toHtmlEnc(bean.getMemname()));
			jObj.addProperty("mem_lib",CommonUtil.toHtmlEnc(bean.getMem_lib()));
			jObj.addProperty("cmd_line",CommonUtil.toHtmlEnc(bean.getCmd_line()));
			jObj.addProperty("priority",bean.getPriority());
			jObj.addProperty("owner",bean.getOwner());
			jObj.addProperty("critical_yn",("1".equals(bean.getCritical())?"Y":"") );
			jObj.addProperty("confirm_yn",("1".equals(bean.getConfirm_flag())?"Y":"") );
			
			jObj.addProperty("cyclic_yn",("1".equals(bean.getCyclic())?"Y":"") );
			jObj.addProperty("cyclic_info",("1".equals(bean.getCyclic())?"Y":"") );
			jObj.addProperty("cyclic_type",bean.getCyclic_type());
			jObj.addProperty("cyclic_ind",bean.getCyclic_ind());
			jObj.addProperty("cyclic_tolerance",bean.getCyclic_tolerance());
			jObj.addProperty("cyclic_interval",bean.getCyclic_interval());
			jObj.addProperty("cyclic_interval_sequence",bean.getCyclic_interval_sequence());
			jObj.addProperty("cyclic_specific_times",bean.getCyclic_specific_times());
			jObj.addProperty("cyclic_max_rerun",bean.getCyclic_max_rerun());
			
			jObj.addProperty("node_id",bean.getNode_id());
			jObj.addProperty("cmd_node",bean.getNode_id());
			
			if(mNode.containsKey(bean.getNode_id())){
				if("OS".equals(s_svr_cg)) jObj.addProperty("svr_grp_s",mNode.get(bean.getNode_id()).getC_etc_4());
				else jObj.addProperty("svr_grp_s",mNode.get(bean.getNode_id()).getC_etc_6());
			}else{
				jObj.addProperty("svr_grp_s","");
			}
			
			jObj.addProperty("max_wait",bean.getMax_wait());
			jObj.addProperty("from_time",bean.getFrom_time());
			jObj.addProperty("to_time",CommonUtil.toHtmlEnc(bean.getTo_time()));
			
			if("Command".equals(bean.getTask_type())){
				jObj.addProperty("cmd",CommonUtil.toHtmlEnc(bean.getCmd_line()));
			}else{
				jObj.addProperty("cmd",CommonUtil.toHtmlEnc(bean.getMemname()));
			}
			
			jObj.addProperty("sched_time",CommonUtil.getTimeFormat(bean.getFrom_time()));
			
			jObj.addProperty("sched_time_h",CommonUtil.isNull(bean.getFrom_time_h()));
			jObj.addProperty("sched_time_m",CommonUtil.isNull(bean.getFrom_time_m()));
			jObj.addProperty("sched_time_to_h",CommonUtil.isNull(bean.getTo_time_h()));
			jObj.addProperty("sched_time_to_m",CommonUtil.isNull(bean.getTo_time_m()));
			
			String job_status_to = CommonUtil.toJobStatus_ctm(newday_time,bean.getState(),bean.getStatus()
					,CommonUtil.isNull(bean.getOrder_ymd()),CommonUtil.isNull(bean.getFrom_time_h()),CommonUtil.isNull(bean.getFrom_time_m()) );
			String job_status_nm = CommonUtil.getMessage("JOB.STATUS.GB."+job_status_to);
			String job_status_nm_c = "<span style='font-weight:bold;color:"+CommonUtil.getMessage("JOB.STATUS.GB."+job_status_to+".COLOR")+"'>"+job_status_nm+"</span>";
			
			jObj.addProperty("job_status",CommonUtil.getJobStatusCode_ctm(job_status_to));
			jObj.addProperty("job_status_to",job_status_to);
			jObj.addProperty("job_status_nm",job_status_nm);
			jObj.addProperty("job_status_nm_c",job_status_nm_c);
			
			jObj.addProperty("hold_yn",("1".equals(bean.getHold_flag())?"Y":"") );
			jObj.addProperty("cpu_id",CommonUtil.isNull(bean.getCpu_id()));
			jObj.addProperty("run_cnt",CommonUtil.isNull(bean.getRun_cnt()));
			jObj.addProperty("start_date",CommonUtil.getDateFormat(1,bean.getStart_time()));
			jObj.addProperty("end_date",CommonUtil.getDateFormat(1,bean.getEnd_time()));
			jObj.addProperty("elapsed_time",CommonUtil.getDiffTime(bean.getStart_time(),CommonUtil.isNull(bean.getEnd_time(),CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS"))) );
			jObj.addProperty("elapsed_time_sec",CommonUtil.getDiffTimeSec(bean.getStart_time(),CommonUtil.isNull(bean.getEnd_time(),CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS"))) );
			
			jObj.addProperty("job_desc",bean.getJob_desc());
			jObj.addProperty("err_desc",bean.getErr_desc());
			jObj.addProperty("job_class",bean.getJob_class());
			
			jObj.addProperty("crs_time_h",CommonUtil.isNull(bean.getCrs_time_h()));
			jObj.addProperty("crs_time_m",CommonUtil.isNull(bean.getCrs_time_m()));
			jObj.addProperty("cri_time_h",CommonUtil.isNull(bean.getCri_time_h()));
			jObj.addProperty("cri_time_m",CommonUtil.isNull(bean.getCri_time_m()));
			jObj.addProperty("max_time_min",CommonUtil.isNull(bean.getMax_time_min()));
			
			String crs_time = "";
			if(!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))){
				crs_time = bean.getCrs_time_h()+":"+bean.getCrs_time_m();
			}
			String cri_time = "";
			if(!"".equals(CommonUtil.isNull(bean.getCri_time_h()))){
				cri_time = bean.getCri_time_h()+":"+bean.getCri_time_m();
			}
			String max_time = "";
			if(!"".equals(CommonUtil.isNull(bean.getMax_time_min()))){
				max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_min())*60);
			}
			String sched_time_to = "";
			if( !"".equals(CommonUtil.isNull(bean.getTo_time_h())) && !"".equals(CommonUtil.isNull(bean.getTo_time_m())) ){
				sched_time_to = bean.getTo_time_h()+":"+bean.getTo_time_m();
			}
			
			String time_over_yn = "N";
			if( !"".equals(crs_time) && CommonUtil.isJobTimeOver_ctm("crs",newday_time,bean) ) {
				time_over_yn = "Y";
				crs_time = "<span style='color:red'>"+crs_time+"</span>";
			}
			if( !"".equals(cri_time) && CommonUtil.isJobTimeOver_ctm("cri",newday_time,bean) ) {
				time_over_yn = "Y";
				cri_time = "<span style='color:red'>"+cri_time+"</span>";
			}
			if( !"".equals(max_time) && CommonUtil.isJobTimeOver_ctm("max",newday_time,bean) ) {
				time_over_yn = "Y";
				max_time = "<span style='color:red'>"+max_time+"</span>";
			}
			if( !"".equals(sched_time_to) && CommonUtil.isJobTimeOver_ctm("to",newday_time,bean) ) {
				time_over_yn = "Y";
				sched_time_to = "<span style='color:red'>"+sched_time_to+"</span>";
			}
			jObj.addProperty("time_over_yn",time_over_yn);
			
			jObj.addProperty("crs_time",crs_time);
			jObj.addProperty("cri_time",cri_time);
			jObj.addProperty("max_time",max_time);
			jObj.addProperty("sched_time_to",sched_time_to);
			
			jObj.addProperty("job_work_user_cd",CommonUtil.isNull(bean.getJob_work_user_cd()));
			jObj.addProperty("job_work_user_cd_1",CommonUtil.isNull(bean.getJob_work_user_cd_1()));
			jObj.addProperty("job_work_user_cd_2",CommonUtil.isNull(bean.getJob_work_user_cd_2()));
			jObj.addProperty("job_work_user_cd_3",CommonUtil.isNull(bean.getJob_work_user_cd_3()));
			
			jObj.addProperty("user_cd",CommonUtil.isNull(bean.getUser_cd()));
			jObj.addProperty("user_nm",CommonUtil.isNull(bean.getUser_nm()));
			jObj.addProperty("dept_nm",CommonUtil.isNull(bean.getDept_nm()));
			jObj.addProperty("duty_nm",CommonUtil.isNull(bean.getDuty_nm()));
			
			jObj.addProperty("user_cd_1",CommonUtil.isNull(bean.getUser_cd_1()));
			jObj.addProperty("user_nm_1",CommonUtil.isNull(bean.getUser_nm_1()));
			jObj.addProperty("dept_nm_1",CommonUtil.isNull(bean.getDept_nm_1()));
			jObj.addProperty("duty_nm_1",CommonUtil.isNull(bean.getDuty_nm_1()));
			
			jObj.addProperty("user_cd_2",CommonUtil.isNull(bean.getUser_cd_2()));
			jObj.addProperty("user_nm_2",CommonUtil.isNull(bean.getUser_nm_2()));
			jObj.addProperty("dept_nm_2",CommonUtil.isNull(bean.getDept_nm_2()));
			jObj.addProperty("duty_nm_2",CommonUtil.isNull(bean.getDuty_nm_2()));
			
			jObj.addProperty("user_cd_3",CommonUtil.isNull(bean.getUser_cd_3()));
			jObj.addProperty("user_nm_3",CommonUtil.isNull(bean.getUser_nm_3()));
			jObj.addProperty("dept_nm_3",CommonUtil.isNull(bean.getDept_nm_3()));
			jObj.addProperty("duty_nm_3",CommonUtil.isNull(bean.getDuty_nm_3()));
			
			jObj.addProperty("avg_sec","");
			jObj.addProperty("avg_sec_nm","");
			if(!"".equals(CommonUtil.isNull(bean.getAvg_sec()))){
				jObj.addProperty("avg_sec",bean.getAvg_sec());
				jObj.addProperty("avg_sec_nm",CommonUtil.getTimeFormat(Integer.parseInt(bean.getAvg_sec())));
			}
			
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

private void actJobCondInList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<CtmJobCondInBean> itemList		= CtmWorks.getInstance().getActJobCondInList(paramMap);
	
	String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	String chk_ctmcond_yn = CommonUtil.isNull(paramMap.get("chk_ctmcond_yn"));
	
	List<String> ctmCondList = null;
	if( "Y".equals(chk_ctmcond_yn) ){
		ctmCondList = CtmDb.getInstance().condList(s_data_center, s_order_ymd);
	}
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType))  out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType))  out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobCondInBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			
			jObj.addProperty("key",bean.getKey());
			
			jObj.addProperty("cond_name",CommonUtil.toHtmlEnc(bean.getCond_name()));
			jObj.addProperty("odate",CommonUtil.toHtmlEnc(bean.getOdate()));
			jObj.addProperty("and_or",CommonUtil.toHtmlEnc(bean.getAnd_or()));
			jObj.addProperty("parentheses",CommonUtil.toHtmlEnc(bean.getParentheses()));
			
			jObj.addProperty("isn_",CommonUtil.toHtmlEnc(bean.getIsn_()));
			
			jObj.addProperty("is_ctmcond_yn","N");
			if(ctmCondList!=null && ctmCondList.contains(bean.getCond_name())){
				jObj.addProperty("is_ctmcond_yn","Y");
			}
			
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

private void actJobCondOutList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<CtmJobCondOutBean> itemList		= CtmWorks.getInstance().getActJobCondOutList(paramMap);
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType))  out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType))  out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobCondOutBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			
			jObj.addProperty("key",bean.getKey());
			
			jObj.addProperty("cond_name",CommonUtil.toHtmlEnc(bean.getCond_name()));
			jObj.addProperty("odate",CommonUtil.toHtmlEnc(bean.getOdate()));
			jObj.addProperty("sign",CommonUtil.toHtmlEnc(bean.getSign()));
						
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

private void actJobSetVarList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	String apply_gb = CommonUtil.isNull(paramMap.get("apply_gb"));
	
	List<CtmJobSetVarBean> itemList		= CtmWorks.getInstance().getActJobSetVarList(paramMap);
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType))  out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType))  out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobSetVarBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			
			jObj.addProperty("key",bean.getKey());
			
			jObj.addProperty("var_name",CommonUtil.toHtmlEnc(bean.getVar_name()));
			jObj.addProperty("var_value",CommonUtil.toHtmlEnc(bean.getVar_value()));
						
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

private void actSvrGrpCntList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	
	List<CtmInfoBean> itemList = CommonUtil.setRowNums(CtmWorks.getInstance().getActSvrGrpCntList(paramMap),null);
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmInfoBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			
			jObj.addProperty("svr_grp",bean.getSvr_grp());
			jObj.addProperty("svr_grp_s",CommonUtil.isNull(bean.getSvr_grp_s()));
			
			jObj.addProperty("cnt_total",CommonUtil.comma(bean.getCnt_total()));
			jObj.addProperty("cnt_wait",CommonUtil.comma(bean.getCnt_wait()));
			jObj.addProperty("cnt_running",CommonUtil.comma(bean.getCnt_running()));
			jObj.addProperty("cnt_error",CommonUtil.comma(bean.getCnt_error()));
			jObj.addProperty("cnt_success",CommonUtil.comma(bean.getCnt_success()));
			
			jObj.addProperty("start_date",CommonUtil.getDateFormat(1,bean.getStart_date()));
			jObj.addProperty("end_date",CommonUtil.getDateFormat(1,bean.getEnd_date()));
			jObj.addProperty("elapsed_time",CommonUtil.getDiffTime(bean.getStart_date(),CommonUtil.isNull(bean.getEnd_date(),CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS"))) );
			jObj.addProperty("elapsed_time_sec",CommonUtil.getDiffTimeSec(bean.getStart_date(),CommonUtil.isNull(bean.getEnd_date(),CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS"))) );
			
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
private void actJobNodeCntList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<CtmInfoBean> itemList = CommonUtil.setRowNums(CtmWorks.getInstance().getActJobNodeCntList(paramMap),null);
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmInfoBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			
			jObj.addProperty("svr_grp",bean.getSvr_grp());
			jObj.addProperty("svr_grp_s",CommonUtil.isNull(bean.getSvr_grp_s()));
			
			jObj.addProperty("cmd_node",CommonUtil.isNull(bean.getCmd_node()));
			jObj.addProperty("cmd_node_nm",CommonUtil.isNull(bean.getCmd_node_nm()));
			jObj.addProperty("cmd_node_user_nm",CommonUtil.isNull(bean.getCmd_node_user_nm()));
			
			jObj.addProperty("cnt_total",CommonUtil.comma(bean.getCnt_total()));
			jObj.addProperty("cnt_wait",CommonUtil.comma(bean.getCnt_wait()));
			jObj.addProperty("cnt_running",CommonUtil.comma(bean.getCnt_running()));
			jObj.addProperty("cnt_error",CommonUtil.comma(bean.getCnt_error()));
			jObj.addProperty("cnt_success",CommonUtil.comma(bean.getCnt_success()));
			
			jObj.addProperty("start_date",CommonUtil.getDateFormat(1,bean.getStart_date()));
			jObj.addProperty("end_date",CommonUtil.getDateFormat(1,bean.getEnd_date()));
			jObj.addProperty("elapsed_time",CommonUtil.getDiffTime(bean.getStart_date(),CommonUtil.isNull(bean.getEnd_date(),CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS"))) );
			jObj.addProperty("elapsed_time_sec",CommonUtil.getDiffTimeSec(bean.getStart_date(),CommonUtil.isNull(bean.getEnd_date(),CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS"))) );
			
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
private void actJobNodeGrpCntList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<CtmInfoBean> itemList = CommonUtil.setRowNums(CtmWorks.getInstance().getActJobNodeGrpCntList(paramMap),null);
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
	
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmInfoBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			
			jObj.addProperty("cmd_node",CommonUtil.isNull(bean.getCmd_node()));
			jObj.addProperty("cmd_node_nm",CommonUtil.isNull(bean.getCmd_node_nm()));
			jObj.addProperty("cmd_node_user_nm",CommonUtil.isNull(bean.getCmd_node_user_nm()));
			
			jObj.addProperty("group_name",bean.getGroup_name());
			jObj.addProperty("job_grp",bean.getGroup_name());
			jObj.addProperty("job_grp_nm",bean.getGroup_name());
			
			jObj.addProperty("cnt_total",CommonUtil.comma(bean.getCnt_total()));
			jObj.addProperty("cnt_wait",CommonUtil.comma(bean.getCnt_wait()));
			jObj.addProperty("cnt_running",CommonUtil.comma(bean.getCnt_running()));
			jObj.addProperty("cnt_error",CommonUtil.comma(bean.getCnt_error()));
			jObj.addProperty("cnt_success",CommonUtil.comma(bean.getCnt_success()));
			
			jObj.addProperty("start_date",CommonUtil.getDateFormat(1,bean.getStart_date()));
			jObj.addProperty("end_date",CommonUtil.getDateFormat(1,bean.getEnd_date()));
			jObj.addProperty("elapsed_time",CommonUtil.getDiffTime(bean.getStart_date(),CommonUtil.isNull(bean.getEnd_date(),CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS"))) );
			jObj.addProperty("elapsed_time_sec",CommonUtil.getDiffTimeSec(bean.getStart_date(),CommonUtil.isNull(bean.getEnd_date(),CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS"))) );
			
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
private void actSvrGrpNodeGrpCntList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<CtmInfoBean> itemList = CommonUtil.setRowNums(CtmWorks.getInstance().getActSvrGrpNodeGrpCntList(paramMap),null);
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
	
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmInfoBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			
			jObj.addProperty("svr_grp",bean.getSvr_grp());
			jObj.addProperty("appl_name",bean.getAppl_name());
			jObj.addProperty("job_work",bean.getAppl_name());
			jObj.addProperty("job_work_nm",bean.getAppl_name());
			
			jObj.addProperty("group_name",bean.getGroup_name());
			jObj.addProperty("job_grp",bean.getGroup_name());
			jObj.addProperty("job_grp_nm",bean.getGroup_name());
			
			jObj.addProperty("cmd_node",CommonUtil.isNull(bean.getCmd_node()));
			jObj.addProperty("cmd_node_nm",CommonUtil.isNull(bean.getCmd_node_nm()));
			jObj.addProperty("cmd_node_user_nm",CommonUtil.isNull(bean.getCmd_node_user_nm()));
			
			jObj.addProperty("cnt_total",CommonUtil.comma(bean.getCnt_total()));
			jObj.addProperty("cnt_wait",CommonUtil.comma(bean.getCnt_wait()));
			jObj.addProperty("cnt_running",CommonUtil.comma(bean.getCnt_running()));
			jObj.addProperty("cnt_error",CommonUtil.comma(bean.getCnt_error()));
			jObj.addProperty("cnt_success",CommonUtil.comma(bean.getCnt_success()));
			
			jObj.addProperty("start_date",CommonUtil.getDateFormat(1,bean.getStart_date()));
			jObj.addProperty("end_date",CommonUtil.getDateFormat(1,bean.getEnd_date()));
			jObj.addProperty("elapsed_time",CommonUtil.getDiffTime(bean.getStart_date(),CommonUtil.isNull(bean.getEnd_date(),CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS"))) );
			jObj.addProperty("elapsed_time_sec",CommonUtil.getDiffTimeSec(bean.getStart_date(),CommonUtil.isNull(bean.getEnd_date(),CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS"))) );
			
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
	
	String doc_gb = CommonUtil.isNull(paramMap.get("s_doc_gb"));
	List<CtmJobBean> itemList = null;
	if("01".equals(doc_gb)||"02".equals(doc_gb)||"03".equals(doc_gb)){
		itemList		= CommonUtil.setRowNums(CtmWorks.getInstance().getDefJobList(paramMap),null);
	}else{
		itemList = CommonUtil.setRowNums(CtmWorks.getInstance().getDocJobList(paramMap),null);
	}
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			
			jObj.addProperty("doc_cd",bean.getDoc_cd());
			jObj.addProperty("data_center",bean.getData_center());
			jObj.addProperty("sched_table",bean.getSched_table());
			
			jObj.addProperty("ver_seq",bean.getVer_seq());
			jObj.addProperty("job_id",bean.getJob_id());
			jObj.addProperty("job_nm",CommonUtil.toHtmlEnc(bean.getJob_nm()));
			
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
private void docJobErrList(JspWriter out, HttpServletRequest req
								, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<CtmJobBean> itemList = CommonUtil.setRowNums(CtmWorks.getInstance().getDocJobErrList(paramMap),null);
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			
			jObj.addProperty("doc_cd",bean.getDoc_cd());
			jObj.addProperty("data_center",bean.getData_center());
			jObj.addProperty("order_ymd",bean.getOrder_ymd());
			jObj.addProperty("order_id",bean.getOrder_id());
			jObj.addProperty("log_seq",bean.getLog_seq());
			
			jObj.addProperty("log_gb",bean.getLog_gb());
			jObj.addProperty("log_gb_nm",CommonUtil.getMessage("JOB.ALARM.LOG.GB."+bean.getLog_gb()));
			jObj.addProperty("log_msg",CommonUtil.isNull(bean.getLog_msg()));
			jObj.addProperty("err_act",CommonUtil.isNull(bean.getErr_act()));
			
			jObj.addProperty("job_id",bean.getJob_id());
			jObj.addProperty("job_nm",CommonUtil.toHtmlEnc(bean.getJob_nm()));
			
			jObj.addProperty("run_cnt",CommonUtil.isNull(bean.getRun_cnt()));
			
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
	
	paramMap.put("v_gb","TOTAL");
	List<CtmInfoBean> itemList = CommonUtil.setRowNums(CtmWorks.getInstance().getDefJobNodeCntList(paramMap),null);
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType)) out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType)) out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmInfoBean bean = itemList.get(i);
			
			if(!"".equals(bean.getCmd_node())) continue;
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			jObj.addProperty("doc_cnt_01",bean.getCnt_approval_n());
			jObj.addProperty("doc_cnt_02",bean.getCnt_approval_y());
			
			sb.append(jObj.toString());
			break;
		}
		if(sb.length()>0){
			out.print(sb.toString());
			out.flush();
		}
		
		if(!"json".equals(itemType)) out.print("] ]]></json>");
		
		if(!"json".equals(itemType)) out.println("</items>");
	}
}
private void docUdtList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	Map<String,CtmJobBean> mUdt = CtmWorks.getInstance().getDocJobUdtList(paramMap);
	List<String> lTmp = CommonUtil.getKeys(mUdt.keySet());
	String s_job_ids = "";
	for(int i=0;i<lTmp.size();i++){
		s_job_ids += "\n"+lTmp.get(i);
	}
	
	List<CtmJobBean> itemList		= null;
	if( lTmp.size()>0 ){
		paramMap.clear();
		paramMap.put("apply_gb","CTM");
		paramMap.put("s_data_center",mUdt.get(lTmp.get(0)).getData_center());
		paramMap.put("s_job_ids",s_job_ids);
		itemList = CommonUtil.setRowNums(CtmEmDb.getInstance().getDefJobList(paramMap),null);
	}
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType))  out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType))  out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			jObj.addProperty("row_num",CommonUtil.comma(bean.getRow_num()));
			
			jObj.addProperty("key_id",bean.getKey_id());
			jObj.addProperty("key_info",bean.getKey_info());
			
			jObj.addProperty("ctm_table_id",bean.getCtm_table_id());
			jObj.addProperty("ctm_job_id",bean.getCtm_job_id());
			
			jObj.addProperty("in_job_cnt",bean.getIn_job_cnt());
			
			jObj.addProperty("cond_name",CommonUtil.toHtmlEnc(bean.getCond_name()));
			jObj.addProperty("in_ret",CommonUtil.toHtmlEnc(bean.getIn_ret()));
			
			jObj.addProperty("data_center",bean.getData_center());
			jObj.addProperty("sched_table",bean.getSched_table());
			
			jObj.addProperty("appl_name",bean.getAppl_name());
			jObj.addProperty("job_work",bean.getAppl_name());
			jObj.addProperty("job_work_nm",bean.getAppl_name());
			
			jObj.addProperty("group_name",bean.getGroup_name());
			jObj.addProperty("job_grp",bean.getGroup_name());
			jObj.addProperty("job_grp_nm",bean.getGroup_name());
			
			jObj.addProperty("job_name",bean.getJob_name());
			jObj.addProperty("description",CommonUtil.toHtmlEnc(bean.getDescription()));
			
			jObj.addProperty("job_id",bean.getJob_id());
			jObj.addProperty("job_nm",CommonUtil.toHtmlEnc(bean.getJob_nm()));
			
			jObj.addProperty("appl_type",bean.getAppl_type());
			jObj.addProperty("appl_form",bean.getAppl_form());
			jObj.addProperty("task_type",bean.getTask_type());
			
			jObj.addProperty("job_gb",bean.getTask_type());
			jObj.addProperty("job_gb_nm",CommonUtil.getMessage("JOB.GB."+bean.getTask_type()));
			
			jObj.addProperty("memname",CommonUtil.toHtmlEnc(bean.getMemname()));
			jObj.addProperty("mem_lib",CommonUtil.toHtmlEnc(bean.getMem_lib()));
			jObj.addProperty("cmd_line",CommonUtil.toHtmlEnc(bean.getCmd_line()));
			jObj.addProperty("priority",bean.getPriority());
			jObj.addProperty("owner",bean.getOwner());
			jObj.addProperty("critical_yn",("1".equals(bean.getCritical())?"Y":"") );
			jObj.addProperty("confirm_yn",("1".equals(bean.getConfirm_flag())?"Y":"") );
			
			jObj.addProperty("cyclic_yn",("1".equals(bean.getCyclic())?"Y":"") );
			jObj.addProperty("cyclic_info",("1".equals(bean.getCyclic())?"Y":"") );
			jObj.addProperty("cyclic_type",bean.getCyclic_type());
			jObj.addProperty("cyclic_ind",bean.getCyclic_ind());
			jObj.addProperty("cyclic_tolerance",bean.getCyclic_tolerance());
			jObj.addProperty("cyclic_interval",bean.getCyclic_interval());
			jObj.addProperty("cyclic_interval_sequence",bean.getCyclic_interval_sequence());
			jObj.addProperty("cyclic_specific_times",bean.getCyclic_specific_times());
			jObj.addProperty("cyclic_max_rerun",bean.getCyclic_max_rerun());
			
			jObj.addProperty("node_id",bean.getNode_id());
			jObj.addProperty("cmd_node",bean.getNode_id());
			
			jObj.addProperty("days_and_or_ao",("O".equals(bean.getDays_and_or())?"OR":"AND") );
			jObj.addProperty("days_cal",bean.getDays_cal());
			jObj.addProperty("weeks_cal",bean.getWeeks_cal());
			jObj.addProperty("day_str",CommonUtil.toHtmlEnc(bean.getDay_str()));
			jObj.addProperty("w_day_str",CommonUtil.toHtmlEnc(bean.getW_day_str()));
			
			jObj.addProperty("max_wait",bean.getMax_wait());
			jObj.addProperty("from_time",bean.getFrom_time());
			jObj.addProperty("to_time",CommonUtil.toHtmlEnc(bean.getTo_time()));
			
			jObj.addProperty("month_1",bean.getMonth_1());
			jObj.addProperty("month_2",bean.getMonth_2());
			jObj.addProperty("month_3",bean.getMonth_3());
			jObj.addProperty("month_4",bean.getMonth_4());
			jObj.addProperty("month_5",bean.getMonth_5());
			jObj.addProperty("month_6",bean.getMonth_6());
			jObj.addProperty("month_7",bean.getMonth_7());
			jObj.addProperty("month_8",bean.getMonth_8());
			jObj.addProperty("month_9",bean.getMonth_9());
			jObj.addProperty("month_10",bean.getMonth_10());
			jObj.addProperty("month_11",bean.getMonth_11());
			jObj.addProperty("month_12",bean.getMonth_12());
				
			jObj.addProperty("dates_str",bean.getDates_str());
			jObj.addProperty("active_from",bean.getActive_from());
			jObj.addProperty("active_till",bean.getActive_till());
			
			jObj.addProperty("ins_date",CommonUtil.getDateFormat(1,bean.getIns_date()));
			jObj.addProperty("udt_date",CommonUtil.getDateFormat(1,bean.getUdt_date()));
			
			if("Command".equals(bean.getTask_type())){
				jObj.addProperty("cmd",CommonUtil.toHtmlEnc(bean.getCmd_line()));
			}else{
				jObj.addProperty("cmd",CommonUtil.toHtmlEnc(bean.getMemname()));
			}
			
			String sched = "";
			if(CommonUtil.getMessage("CTM.EM.EMPTY_CAL").equals(bean.getDays_cal())){
				sched = "비정기";
				if(!"".equals(bean.getActive_from())) sched = bean.getActive_from();
			}else{
				sched = bean.getDays_cal();
			}
			jObj.addProperty("sched",sched);
			
			jObj.addProperty("sched_time",CommonUtil.getTimeFormat(bean.getFrom_time()));
			
			jObj.addProperty("sched_time_h",CommonUtil.isNull(bean.getFrom_time_h()));
			jObj.addProperty("sched_time_m",CommonUtil.isNull(bean.getFrom_time_m()));
			jObj.addProperty("sched_time_to_h",CommonUtil.isNull(bean.getTo_time_h()));
			jObj.addProperty("sched_time_to_m",CommonUtil.isNull(bean.getTo_time_m()));
			
			jObj.addProperty("ver_seq",bean.getVer_seq());
			jObj.addProperty("job_desc",bean.getJob_desc());
			jObj.addProperty("err_desc",bean.getErr_desc());
			jObj.addProperty("job_class",bean.getJob_class());
			
			jObj.addProperty("crs_time_h",CommonUtil.isNull(bean.getCrs_time_h()));
			jObj.addProperty("crs_time_m",CommonUtil.isNull(bean.getCrs_time_m()));
			jObj.addProperty("cri_time_h",CommonUtil.isNull(bean.getCri_time_h()));
			jObj.addProperty("cri_time_m",CommonUtil.isNull(bean.getCri_time_m()));
			jObj.addProperty("max_time_min",CommonUtil.isNull(bean.getMax_time_min()));
			
			String crs_time = "";
			if(!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))){
				crs_time = bean.getCrs_time_h()+":"+bean.getCrs_time_m();
			}
			String cri_time = "";
			if(!"".equals(CommonUtil.isNull(bean.getCri_time_h()))){
				cri_time = bean.getCri_time_h()+":"+bean.getCri_time_m();
			}
			String max_time = "";
			if(!"".equals(CommonUtil.isNull(bean.getMax_time_min()))){
				max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_min())*60);
			}
			String sched_time_to = "";
			if( !"".equals(CommonUtil.isNull(bean.getTo_time_h())) && !"".equals(CommonUtil.isNull(bean.getTo_time_m())) ){
				sched_time_to = bean.getTo_time_h()+":"+bean.getTo_time_m();
			}
			
			jObj.addProperty("crs_time",crs_time);
			jObj.addProperty("cri_time",cri_time);
			jObj.addProperty("max_time",max_time);
			jObj.addProperty("sched_time_to",sched_time_to);
			
			jObj.addProperty("job_work_user_cd",CommonUtil.isNull(bean.getJob_work_user_cd()));
			jObj.addProperty("job_work_user_cd_1",CommonUtil.isNull(bean.getJob_work_user_cd_1()));
			jObj.addProperty("job_work_user_cd_2",CommonUtil.isNull(bean.getJob_work_user_cd_2()));
			jObj.addProperty("job_work_user_cd_3",CommonUtil.isNull(bean.getJob_work_user_cd_3()));
			
			jObj.addProperty("user_cd",CommonUtil.isNull(bean.getUser_cd()));
			jObj.addProperty("user_nm",CommonUtil.isNull(bean.getUser_nm()));
			jObj.addProperty("dept_nm",CommonUtil.isNull(bean.getDept_nm()));
			jObj.addProperty("duty_nm",CommonUtil.isNull(bean.getDuty_nm()));
			jObj.addProperty("sms_yn",CommonUtil.isNull(bean.getSms_yn()));
			jObj.addProperty("email_yn",CommonUtil.isNull(bean.getEmail_yn()));
			jObj.addProperty("msg_yn",CommonUtil.isNull(bean.getMsg_yn()));
			
			jObj.addProperty("user_cd_1",CommonUtil.isNull(bean.getUser_cd_1()));
			jObj.addProperty("user_nm_1",CommonUtil.isNull(bean.getUser_nm_1()));
			jObj.addProperty("dept_nm_1",CommonUtil.isNull(bean.getDept_nm_1()));
			jObj.addProperty("duty_nm_1",CommonUtil.isNull(bean.getDuty_nm_1()));
			jObj.addProperty("sms_yn_1",CommonUtil.isNull(bean.getSms_yn_1()));
			jObj.addProperty("email_yn_1",CommonUtil.isNull(bean.getEmail_yn_1()));
			jObj.addProperty("msg_yn_1",CommonUtil.isNull(bean.getMsg_yn_1()));
			
			jObj.addProperty("user_cd_2",CommonUtil.isNull(bean.getUser_cd_2()));
			jObj.addProperty("user_nm_2",CommonUtil.isNull(bean.getUser_nm_2()));
			jObj.addProperty("dept_nm_2",CommonUtil.isNull(bean.getDept_nm_2()));
			jObj.addProperty("duty_nm_2",CommonUtil.isNull(bean.getDuty_nm_2()));
			jObj.addProperty("sms_yn_2",CommonUtil.isNull(bean.getSms_yn_2()));
			jObj.addProperty("email_yn_2",CommonUtil.isNull(bean.getEmail_yn_2()));
			jObj.addProperty("msg_yn_2",CommonUtil.isNull(bean.getMsg_yn_2()));
			
			jObj.addProperty("user_cd_3",CommonUtil.isNull(bean.getUser_cd_3()));
			jObj.addProperty("user_nm_3",CommonUtil.isNull(bean.getUser_nm_3()));
			jObj.addProperty("dept_nm_3",CommonUtil.isNull(bean.getDept_nm_3()));
			jObj.addProperty("duty_nm_3",CommonUtil.isNull(bean.getDuty_nm_3()));
			jObj.addProperty("sms_yn_3",CommonUtil.isNull(bean.getSms_yn_3()));
			jObj.addProperty("email_yn_3",CommonUtil.isNull(bean.getEmail_yn_3()));
			jObj.addProperty("msg_yn_3",CommonUtil.isNull(bean.getMsg_yn_3()));
			
			jObj.addProperty("order_date",CommonUtil.getDateFormat(1,bean.getOrder_date()));
			
			jObj.addProperty("avg_sec","");
			jObj.addProperty("avg_sec_nm","");
			if(!"".equals(CommonUtil.isNull(bean.getAvg_sec()))){
				jObj.addProperty("avg_sec",bean.getAvg_sec());
				jObj.addProperty("avg_sec_nm",CommonUtil.getTimeFormat(Integer.parseInt(bean.getAvg_sec())));
			}
			
			jObj.addProperty("doc_cd",CommonUtil.toHtmlEnc(mUdt.get(bean.getJob_name()).getDoc_cd()));
			jObj.addProperty("memname",CommonUtil.toHtmlEnc(mUdt.get(bean.getJob_name()).getMemname()));
			jObj.addProperty("mem_lib",CommonUtil.toHtmlEnc(mUdt.get(bean.getJob_name()).getMem_lib()));
			jObj.addProperty("cmd_line",CommonUtil.toHtmlEnc(mUdt.get(bean.getJob_name()).getCmd_line()));
			jObj.addProperty("owner",mUdt.get(bean.getJob_name()).getOwner());
			jObj.addProperty("from_time",mUdt.get(bean.getJob_name()).getFrom_time());
			jObj.addProperty("to_time",CommonUtil.toHtmlEnc(mUdt.get(bean.getJob_name()).getTo_time()));
			
			jObj.addProperty("sched_time",CommonUtil.getTimeFormat(mUdt.get(bean.getJob_name()).getFrom_time()));
			jObj.addProperty("sched_time_h",CommonUtil.isNull(mUdt.get(bean.getJob_name()).getFrom_time_h()));
			jObj.addProperty("sched_time_m",CommonUtil.isNull(mUdt.get(bean.getJob_name()).getFrom_time_m()));
			jObj.addProperty("sched_time_to_h",CommonUtil.isNull(mUdt.get(bean.getJob_name()).getTo_time_h()));
			jObj.addProperty("sched_time_to_m",CommonUtil.isNull(mUdt.get(bean.getJob_name()).getTo_time_m()));
			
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

private void docUdtCondInList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<CtmJobCondInBean> itemList		= CtmWorks.getInstance().getDocJobUdtCondInList(paramMap);
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType))  out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType))  out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobCondInBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			
			jObj.addProperty("cond_name",CommonUtil.toHtmlEnc(bean.getCond_name()));
			jObj.addProperty("odate",CommonUtil.toHtmlEnc(bean.getOdate()));
			jObj.addProperty("and_or",CommonUtil.toHtmlEnc(bean.getAnd_or()));
			
			jObj.addProperty("isn_",CommonUtil.toHtmlEnc(bean.getIsn_()));
			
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

private void docUdtSetVarList(JspWriter out, HttpServletRequest req
							, Map<String, Object> paramMap, String itemType, String itemEtc) throws Exception{
	
	List<CtmJobSetVarBean> itemList		= CtmWorks.getInstance().getDocJobUdtSetVarList(paramMap);
	
	if( !(null!=itemList && 0<itemList.size()) ){
		if(!"json".equals(itemType))  out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		if(!"json".equals(itemType))  out.println("<items cnt='"+itemList.size()+"' >");
		
		if(!"json".equals(itemType)) out.print("<json ><![CDATA[ [");
		
		StringBuilder sb = new StringBuilder();
		for( int i=0; i<itemList.size(); i++ ){
			CtmJobSetVarBean bean = itemList.get(i);
			
			JsonObject jObj = new JsonObject();
			
			jObj.addProperty("grid_idx",i);
			
			jObj.addProperty("var_name",CommonUtil.toHtmlEnc(bean.getVar_name()));
			jObj.addProperty("var_value",CommonUtil.toHtmlEnc(bean.getVar_value()));
			
			jObj.addProperty("isn_",CommonUtil.toHtmlEnc(bean.getIsn_()));
			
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


%>

