<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	
	String new_day_h 	= CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd 	= CommonUtil.getCurOrderYmd(new_day_h);
	
	String s_job_kind 	= CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_job_gb 	= CommonUtil.isNull(paramMap.get("s_job_gb"));
	String s_svr_grp 	= CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String s_job_status = CommonUtil.isNull(paramMap.get("s_job_status"));
	String s_group_cd   = CommonUtil.isNull(paramMap.get("s_group_cd"));
	String s_group_nm   = CommonUtil.isNull(CommonUtil.getGroupNm(s_group_cd));
	String s_job_view   = CommonUtil.isNull(paramMap.get("s_job_view"));
	
	String init_job_work = CommonUtil.isNull(paramMap.get("init_job_work"));
	
	String aGb[] = null;
	String aGb_name[] = null;
	
	List<CommonBean> wList 			= CommonUtil.getCustomCodeAndList("JOB_WORK"
																,new String[]{"s_use_yn","s_c_etc_4","s_c_etc_5","group_cd","ss_user_gb"}
																,new String[]{"Y",s_job_kind,s_svr_grp,SS_GROUP_CD,SS_USER_GB}
															);
	List<CommonBean> calList 		= CommonUtil.getCustomCodeList("CAL_CD");
	
	List<CommonBean> cmdNodeList = null;
	HashSet<CommonBean> cmdNodeSet = new HashSet<CommonBean>(); 
	
	//관리자의 기존 작업서버리스트 + 그룹에서 할당받은 작업서버 2023.12.13 이상훈  
	if(SS_USER_GB.equals("99")){
		cmdNodeList	= CommonUtil.getCustomCodeAndList("CMD_NODE",new String[]{"s_use_yn"},new String[]{"Y"});
		if(!s_group_cd.equals("")){
			cmdNodeList.clear();
			cmdNodeList.addAll(CommonUtil.getCmdServerList3(s_group_cd)); 
		}
	}else{
	//  기존 CustomCode테이블에서 조회하던 작업서버를 user_agent테이블에서 조회하도록 변경 2021.09.23 이상훈
	//  업무그룹에 매핑된 그룹 + 사용자 + 사용자 그룹 (2025.07.03 이상훈)
		cmdNodeList	= CommonUtil.getCmdServerList(SS_USER_CD, s_group_cd);
	}
	
// 	if(!"".equals(s_svr_grp) && CommonUtil.toArrayList("NORMAL,IPL,IPL_D,DR".split(",")).contains(s_job_kind)
// 			&& !"DR-COMM".equals(s_svr_grp) && !"DEV-COMM".equals(s_svr_grp) && !"COMM".equals(s_svr_grp) ){
// 		if(s_svr_grp.startsWith("DR-")){ 
// 			cmdNodeList.addAll(CommonUtil.getCustomCodeAndList("CMD_NODE",new String[]{"s_use_yn","s_c_etc_5"},new String[]{"Y","DR-COMM"}));
// 		}else if(s_svr_grp.startsWith("DEV-")){
// 			cmdNodeList.addAll(CommonUtil.getCustomCodeAndList("CMD_NODE",new String[]{"s_use_yn","s_c_etc_5"},new String[]{"Y","DEV-COMM"}));
// 		}else{
// 			cmdNodeList.addAll(CommonUtil.getCustomCodeAndList("CMD_NODE",new String[]{"s_use_yn","s_c_etc_5"},new String[]{"Y","COMM"})); 
// 		} 
// 	}	
		
	if("DR".equals(s_job_kind)){
		for(int i=0;i<cmdNodeList.size();i++){
			if(!CommonUtil.isNull(cmdNodeList.get(i).getC_etc_5()).startsWith("DR-")){
				cmdNodeList.remove(i);
				i--;
			}
		}
	}
	
	if("CHK_C".equals(s_job_kind)){
		for(int i=0;i<cmdNodeList.size();i++){
			if("".equals(CommonUtil.isNull(cmdNodeList.get(i).getC_etc_8()))){
				cmdNodeList.remove(i);
				i--;
			}
		}
	}
	
	String udt_all = "Y";
	if("Y".equals(CommonUtil.getMessage("JOB.APPROVAL_UDT_YN")) && !"99".equals(SS_USER_GB)) udt_all = "N";
	
	
	//doc03
	String doc_job_cd 	 = CommonUtil.isNull(paramMap.get("doc_job_cd"));
	String edit_yn 		 = CommonUtil.isNull(paramMap.get("edit_yn"));
	String compare_yn 	 = CommonUtil.isNull(paramMap.get("compare_yn"));
	String doc_state 	 = CommonUtil.isNull(paramMap.get("doc_state"));
	String doc_cd	 	 = CommonUtil.isNull(paramMap.get("doc_cd"));
	String s_job_ids 	 = CommonUtil.isNull(paramMap.get("s_job_ids"));
	String s_udt_job_ids = CommonUtil.isNull(paramMap.get("s_udt_job_ids"));
	String s_doc_etc_1 	 = CommonUtil.isNull(paramMap.get("s_doc_etc_1"));

	if(!"".equals(doc_job_cd) && "Y".equals(edit_yn) ){
		udt_all = "Y";
		
		String aKind[] = CommonUtil.getMessage("JOB.KIND").split(",");
		String aSvrGrp[] = CommonUtil.getMessage("SVR.SYS.GB").split(",");
		for(int n=0; n<aKind.length;n++){
			if( "CTM".equals(aKind[n]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
			
			String job_kind = aKind[n];
// 			for(int k=0; k<aSvrGrp.length;k++){
// 				String svr_grp = aSvrGrp[k];
				
// 				out.print("<select id='"+job_kind+svr_grp+"_job_work' style='display:none;'><option value=''>--</option>");
// 				for(int i=0;i<wList.size();i++){
					
// 					if(!job_kind.equals(CommonUtil.isNull(wList.get(i).getC_etc_4()))) continue;
// 					if(!svr_grp.equals(CommonUtil.isNull(wList.get(i).getC_etc_5()))) continue;
					
// 					out.print("<option value='"+wList.get(i).getC_cd()+"' >["+wList.get(i).getC_cd()+"] "+wList.get(i).getC_nm()+"</option>");
// 				}
// 				out.print("</select>");
				
// 				out.print("<select id='"+job_kind+svr_grp+"_cmd_node' style='display:none;'><option value=''>--</option>");
// 				for(int i=0;i<cmdNodeList.size();i++){
// 					String c_etc_5 = CommonUtil.isNull(cmdNodeList.get(i).getC_etc_5());
					
// 					if( CommonUtil.toArrayList("NORMAL,IPL,IPL_D,DR".split(",")).contains(job_kind)
// 							&& !"DR-COMM".equals(svr_grp) && !"DEV-COMM".equals(svr_grp) && !"COMM".equals(svr_grp) ){
// 						if(svr_grp.startsWith("DR-")){
// 							if(!svr_grp.equals(c_etc_5) && !"DR-COMM".equals(c_etc_5) ) continue;
// 						}else if(svr_grp.startsWith("DEV-")){
// 							if(!svr_grp.equals(c_etc_5) && !"DEV-COMM".equals(c_etc_5) ) continue;
// 						}else{
// 							if(!svr_grp.equals(c_etc_5) && !"COMM".equals(c_etc_5) ) continue;
// 						}
// 					}else{
// 						if(!svr_grp.equals(c_etc_5)) continue;
// 					}	
					
// 					if("DR".equals(job_kind) && !c_etc_5.startsWith("DR-") ) continue;
// 					if("CHK_C".equals(job_kind) && "".equals(CommonUtil.isNull(cmdNodeList.get(i).getC_etc_8())) ) continue;
					
// 					out.print("<option value='"+cmdNodeList.get(i).getC_cd()+"' >"+cmdNodeList.get(i).getC_cd()+"</option>");
// 				}
// 				out.print("</select>");
// 			}  
			
			aGb = CommonUtil.getMessage("JOB.GB."+job_kind).split(",");
			out.print("<select id='"+job_kind+"_job_gb' style='display:none;'><option value=''>--</option>");
			for(int i=0;i<aGb.length;i++){
				out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.GB."+aGb[i])+"</option>");
			}
			out.print("</select>");
			
		}
	}
	//--
	
	// TransFile 일 경우 KM 스크립트 자동 셋팅
   String ft_script_u    = CommonUtil.getCustomCodeSV("FT_SCRIPT_U");
   String ft_script_w    = CommonUtil.getCustomCodeSV("FT_SCRIPT_W");
   String arrServerOs    = "";
   String arrAgentIp	 = "";
   String arrAgentPort	 = "";
   
   for(int i=0;i<cmdNodeList.size();i++){
      
      String strServerName   = CommonUtil.isNull(cmdNodeList.get(i).getC_cd());
      String strServerOs     = CommonUtil.isNull(cmdNodeList.get(i).getC_etc_4());
      String strAgentIp      = CommonUtil.isNull(cmdNodeList.get(i).getC_etc_92());
      String strAgentPort    = CommonUtil.isNull(cmdNodeList.get(i).getAgt_port_ft()); 
      
      arrServerOs   += strServerName + "," + strServerOs  + "|"; 
      arrAgentIp    += strServerName + "," + strAgentIp   + "|";
      arrAgentPort  += strServerName + "," + strAgentPort + "|";  
   }
   
   if ( !arrServerOs.equals("") ) {
       arrServerOs = arrServerOs.substring(0, arrServerOs.length()-1);
   }
   if ( !arrAgentIp.equals("") ) {
	   arrAgentIp = arrAgentIp.substring(0, arrAgentIp.length()-1); 
   }
   if ( !arrAgentPort.equals("") ) {
	   arrAgentPort = arrAgentPort.substring(0, arrAgentPort.length()-1);
   }
   
   List<CommonBean> groupList		= (List)request.getAttribute("groupList");

	/*결재선 최소 갯수 비교 변수*/
	int user_approval_count = Integer.parseInt(CommonUtil.getCustomCodeSV("USER_APPROVAL_COUNT"));
	 
	
	//(업무)구분 목록
	List<CommonBean> topMenuList = (List)request.getAttribute("topMenuList");
	String s_job_kind_nm	= "";
	String menu_m_nm_array  = "";
	String config_id_array  = "";
	for(int i = 0; topMenuList != null & i < topMenuList.size(); i++) {
		CommonBean topMenuBean = topMenuList.get(i);
		
		String menu_m_cd 		= CommonUtil.isNull(topMenuBean.getMenu_m_cd());
		String menu_m_nm 		= CommonUtil.isNull(topMenuBean.getMenu_m_nm());
		String config_id		= CommonUtil.isNull(topMenuBean.getConfig_id());
		String menu_use_yn			= CommonUtil.isNull(topMenuBean.getUse_yn());
		String admin_yn			= CommonUtil.isNull(topMenuBean.getAdmin_yn());
		if( "N".equals(admin_yn) && "Y".equals(menu_use_yn)){
			if(!menu_m_nm_array.equals("")) menu_m_nm_array += ","; 
			menu_m_nm_array += menu_m_nm;
			if(!config_id_array.equals("")) config_id_array += ","; 
			config_id_array += config_id;
		}
		
		if(s_job_kind.equals(config_id)) s_job_kind_nm = menu_m_nm;
	}
	
	//시스템구분 목록
	List<CommonBean> systemMenuList = (List)request.getAttribute("systemMenuList");
	
	String system_gb_nm_array = "";
	String system_gb_id_array = "";
	String s_svr_grp_nm = "" ;
	for(int i = 0; systemMenuList != null & i < systemMenuList.size(); i++) {
		CommonBean systemMenuBean = systemMenuList.get(i);
		
		String system_gb_nm 	= CommonUtil.isNull(systemMenuBean.getSystem_gb_nm());
		String system_gb_id		= CommonUtil.isNull(systemMenuBean.getSystem_gb_id());
		String use_yn			= CommonUtil.isNull(systemMenuBean.getUse_yn());
		
		if( "Y".equals(use_yn)){
			if(!system_gb_nm_array.equals("")) system_gb_nm_array += ","; 
			system_gb_nm_array += system_gb_nm;
			if(!system_gb_id_array.equals("")) system_gb_id_array += ","; 
			system_gb_id_array += system_gb_id;
		}
		
		if(s_svr_grp.equals(system_gb_id)) s_svr_grp_nm = system_gb_nm;
	}
	
	String[] sGN = system_gb_nm_array.split(",");
	String[] aGrp = system_gb_id_array.split(",");  // (servlet.xml → DB)
	
	String aKind[] 				= config_id_array.split(",");
	String aKind_nm[] 			= menu_m_nm_array.split(","); 
	
	String s_job_work 	= CommonUtil.isNull(paramMap.get("s_job_work")); 
	String s_job_work_nm = "";
	CommonBean wBean = null; 
	if(!"".equals(s_job_work)) {
		wBean = CommonUtil.getCustomCodeDetail("JOB_WORK",s_job_work);
		s_job_work_nm = (String) wBean.getC_nm();
	}
	
	String s_work_time = CommonUtil.getCustomCodeSV("S_WORK_TIME") + CommonUtil.getCustomCodeSV_2("S_WORK_TIME");
	String e_work_time = CommonUtil.getCustomCodeSV("E_WORK_TIME") + CommonUtil.getCustomCodeSV_2("E_WORK_TIME");
	String cal_cd = CommonUtil.getCustomCodeSV("CAL_CD");
	String today = CommonUtil.getCurDate("YMD");
 	
	boolean bizDay_yn = CommonUtil.isBizDay(today, cal_cd);  
%>
<style>
	.t_diff{color:red}
	
	.textarea_org{
		height:80px;width:100%;border:0px none;
	}
	.textarea_max{
		position:fixed;width:100% !important;height:100% !important;border:0px none;top:0px;left:0px;
	}
	
</style>
<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_job_kind' name='s_job_kind' value='<%=s_job_kind %>' />
	<input type='hidden' id='s_svr_grp' name='s_svr_grp' value='<%=s_svr_grp %>' />
	
	<textarea id='s_job_ids' name='s_job_ids' style='display:none;' ><%=s_job_ids %></textarea>
	<textarea id='s_udt_job_ids' name='s_udt_job_ids' style='display:none;' ><%=s_udt_job_ids %></textarea>
	<input type='hidden' id='s_doc_etc_1' name='s_doc_etc_1' value='<%=s_doc_etc_1 %>' />
	
	<input type='hidden' id='doc_job_cd' name='doc_job_cd' value='<%=doc_job_cd %>' />
	<input type='hidden' id='edit_yn' name='edit_yn' value='<%=edit_yn %>' />
</form>

<form id="f_1" name="f_1" method="post" onsubmit="return false;" style='width:100%;height:100%;'>
	<input type='hidden' name='job_kind' value='<%=s_job_kind %>' />
	<input type='hidden' id='udt_all' name='udt_all' value='<%=udt_all %>' />
	
	<input type='hidden' name='doc_job_cd' value='<%=doc_job_cd %>' />
	
<table style='width:100%;height:100%;border:none;' >
	<tr>
		<td colspan='2' style='vertical-align:top;' >
			<table class='sub_table' style='width:100%;border:none;'>
				<tr style='height:10px;'>
					<td style='vertical-align:top;' >
						<h4  class="ui-widget-header ui-corner-all"  >
							<div id='t_01' class='title_area' >
								기본정보
								<%if("Y".equals(CommonUtil.getMessage("JOB.APPROVAL_UDT_YN"))){ %>
								<span style='color:red;'>[ 작업서버, 실행(계정,경로,명령어,인수), 스케줄, 특정일, 시작시간, 선행작업 변경시 -> 작업수정요청서 결재후 반영. ]</span>
								<%} %>
							</div>
						</h4>
					</td>
				</tr>
				<tr>
					<td id='ly_g_01' style='vertical-align:top;' >
						<div id="g_01" class="ui-widget-header ui-corner-all" ></div>
					</td>
				</tr>
			</table>
		</td>
	</tr>
	<tr style='height:150px;'>
		<td style='vertical-align:top;width:800px;' >   
<!-- 		<td style='vertical-align:top;width:55%;' >    -->
			<table class='sub_table' style='width:100%;border:none;'>
				<tr style='height:10px;'>
					<td style='vertical-align:top;' >
						<h4  class="ui-widget-header ui-corner-all"  >
							<div id='t_02' class='title_area' > 
								<span></span>
							</div>
						</h4>
					</td>
				</tr>
				<tr>
					<td id='ly_g_02' style='vertical-align:top;' >
						<div id="g_02" class="ui-widget-header ui-corner-all" >
						</div>
					</td>
				</tr>
			</table>		
		</td>
		<td style='vertical-align:top;width:320px;' > 
<!-- 		<td style='vertical-align:top;' >  -->
			<table class='sub_table' style='width:100%;border:none;'>
				<tr style='height:10px;'>
					<td style='vertical-align:top;' >  
						<h4  class="ui-widget-header ui-corner-all"  >
							<div id='t_03' class='title_area' >
								<span id="t_lk">선행작업</span> 
							</div>
						</h4>
					</td>
				</tr>
				<tr>
<!-- 					<td id='ly_g_03' style='vertical-align:top;width:450px;' >     -->
<!-- 						<div id='g_03_ins' class='ui-widget-header ui-corner-all' style='width:411px;height:120px;display:none;' ></div> -->
<!-- 						<div id='g_03' class='ui-widget-header ui-corner-all' style='width:411px;height:120px;display:none;' ></div> -->
<!-- 					</td> -->   
						<td id='ly_g_03' style='vertical-align:top;width:550px;' >    
							<div id='g_03_ins' class='ui-widget-header ui-corner-all' style='width:550px;height:120px;display:none;' ></div> 
							<div id='g_03'     class='ui-widget-header ui-corner-all' style='width:550px;height:120px;display:none;' ></div>  
						</td>
				</tr>
			</table>		
		</td>
	</tr>
	<tr style='height:10px;'>
		<td colspan='2' style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<%if(!"".equals(s_job_kind)){ %>
					<div style='float:left;'>
						<span id='btn_import_pop' style='display:none'>Excel Import</span>
						<span style='color:red;'> 1. 실행경로는 절대경로 입력 | 2. 스케줄(비정기이외) 캘린더 선택시 특정일은 무시.</span>
					</div>
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>수정</span>
					<span id='btn_del' style='display:none'>삭제</span>
					<span id='btn_ins' style='display:none'>등록</span>
					<span id='btn_report_pop' style='display:none'>결재요청</span>
					<%} %>
					<%if(!"".equals(doc_job_cd)){ %>
					<div style='float:left;'>
						<span style='color:red;'> 1. 실행경로는 절대경로 입력 | 2. 스케줄(비정기이외) 캘린더 선택시 특정일은 무시.</span>
					</div>
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>수정</span>
					<%} %>
				</div>
			</h4>
		</td>
	</tr>
	<tr style='height:2px;'><td colspan='2'></td></tr>
</table>

</form>

<div id="dl_import" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr >
		<td id='ly_g_import' style='vertical-align:top;' >
			<form id="f_import" name="f_import" method="post" onsubmit="return false;" enctype="multipart/form-data">
				<input type='hidden' name='job_kind' value='<%=s_job_kind %>' />
				<input type='hidden' name='svr_grp' value='<%=s_svr_grp %>' />
				
				<div id="g_import" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<div style='float:left;'>
						<span id='btn_excel_sample' >Excel Sample</span>
					</div>
					
					<span id='btn_import' >Import</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<div id="dl_ctm_search" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s_ctm" name="f_s_ctm" method="post" onsubmit="return false;">
					<div  id='t_ctm_search' class='title_area' >
						<div style='float:right'>
							<a href='#' id='ctm_icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>
						</div>
						<div style='float:right;padding-right:3px;'>
							<input type='text' id='sl_job_id' name='sl_job_id' value='' style='width:160px;' />
						</div>
						<div style='float:right;padding-right:3px;'>
							<select id='s_data_center' name='s_data_center' >
								<option value=''>:: DATA_CENTER ::</option>
								<%
								aGb = CommonUtil.getMessage("CTM.DATA_CENTER").split(",");
								for(int i=0;i<aGb.length;i++){
									out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("CTM.DATA_CENTER.NM").split(",")[i]+"</option>");
								}
								%>
							</select>
						</div>
					</div>
				</form>	
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_g_ctm_search' style='vertical-align:top;' >
			<form id="f_ctm_search" name="f_ctm_search" method="post" onsubmit="return false;" >
<%-- 				<input type='hidden' name='svr_grp' value='<%=s_svr_grp %>' /> --%>
				
				<div id="g_ctm_search" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_ctm_ins' >선택</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">등록복사</a></li>
	<li id='contextMenu_01_02' ><a href="#">파일보기</a></li>
</ul>

<ul id="ly_ContextMenu_02" style='position:absolute;z-index:999999;display:none;'>
	<li id='contextMenu_02_01' ><a href="#">확대/축소</a></li>
</ul>

<script>

	var cond_post_fix = '<%=CommonUtil.getMessage("CTM.COND.POSTFIX") %>';
	
	var headerObj_1 = new Array();
<%-- 	headerObj_1.push({name:"<div class='gridInput_area' ><select id='i_job_work' name='job_work' style='width:100%;' class='cl_ins' ><option value=''>--</option><%for(int i=0;i<wList.size();i++){String group_cd = CommonUtil.isNull(wList.get(i).getGroup_cd()); if( "99".equals(SS_USER_GB) || "98".equals(SS_USER_GB) || group_cd.equals(SS_GROUP_CD) ) {out.print("<option value='"+wList.get(i).getC_cd()+"' "+( (init_job_work.equals(wList.get(i).getC_cd()))?" selected ":"" )+" >["+wList.get(i).getC_cd()+"] "+wList.get(i).getC_nm()+"</option>");}}%></select></div>",id_s:'job_work_nm',id_e:'job_work_nm'}); --%>
	headerObj_1.push({name:"<div class='gridInput_area' ><select id='i_job_work' name='job_work' style='width:100%;' class='cl_ins' ><option value=''>--</option><%for(int i=0;i<wList.size();i++){out.print("<option value='"+wList.get(i).getC_cd()+"' "+( (init_job_work.equals(wList.get(i).getC_cd()))?" selected ":"" )+" >["+wList.get(i).getC_cd()+"] "+wList.get(i).getC_nm()+"</option>");}%></select></div>",id_s:'job_work_nm',id_e:'job_work_nm'});
	headerObj_1.push({name:"<div class='gridInput_area' ><input type='text' id='i_job_id' name='job_id' style='width:100%;' class='cl_ins ime_disabled_u'  ></div>",id_s:'job_id',id_e:'job_id'});
	headerObj_1.push({name:"<div class='gridInput_area' ><input type='text' id='i_job_nm' name='job_nm' style='width:100%;' class='cl_ins ' ></div>",id_s:'job_nm',id_e:'job_nm'});
	
	headerObj_1.push({name:"<div class='gridInput_area' ><input type='text' id='i_job_grp' name='job_grp' style='width:100%;' class='cl_ins ime_disabled_u'></div>",id_s:'job_grp_nm',id_e:'job_grp_nm'});
	
	var strHeaderName = "<div class='gridInput_area' ><select id='i_job_gb' name='job_gb' style='width:100%;' class='cl_ins' onchange=\"setSelectJobGb('i',this.value);\"><option value=''>--</option>";
	<%
	aGb = CommonUtil.getMessage("JOB.GB."+s_job_kind).split(",");
	out.print("strHeaderName += \"");
	for(int i=0;i<aGb.length;i++) {
		if(s_job_kind.equals("CHK_L") && s_job_gb.equals("IF")) {
			if(!aGb[i].equals("IF")) continue;
		} else if(s_job_kind.equals("CHK_L") && s_job_gb.equals("NIF")) {
			if(aGb[i].equals("IF")) continue;
		}
		out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.GB."+aGb[i])+"</option>");
	}
	out.print("\"");
	%>
	;
	strHeaderName += "</select></div>"
	headerObj_1.push({name:strHeaderName,id_s:'job_gb_nm',id_e:'job_gb_nm'});
	
	headerObj_1.push({name:"<div class='gridInput_area' ><select id='i_confirm_yn' name='confirm_yn' style='width:100%;' class='cl_ins'><option value='N' >N</option><option value='Y' >Y</option></select></div>",id_s:'confirm_yn',id_e:'confirm_yn'});
	headerObj_1.push({name:"<div class='gridInput_area' ><input type='text' id='i_cmd' name='cmd' style='width:100%;' class='cl_ins' ></div>",id_s:'cmd',id_e:'cmd'});
	headerObj_1.push({name:"<div class='gridInput_area' ><input type='text' id='i_cmd_path' name='cmd_path' style='width:100%;' class='cl_ins' ></div>",id_s:'cmd_path',id_e:'cmd_path'});
	headerObj_1.push({name:"<div class='gridInput_area' ><select id='i_cmd_node' name='cmd_node' style='width:100%;' class='cl_ins' onchange=\"setSelectNodeOwner('i',this.value);\" ><option value=''>--</option><%for(int i=0;i<cmdNodeList.size();i++){out.print("<option value='"+cmdNodeList.get(i).getC_cd()+"' >"+cmdNodeList.get(i).getC_cd()+"</option>");}%></select></div>",id_s:'cmd_node',id_e:'cmd_node'}); 
	headerObj_1.push({name:"<div class='gridInput_area' ><select id='i_cmd_owner' name='cmd_owner' style='width:100%;' class='cl_ins' ><option value=''>--</option></select></div>",id_s:'cmd_owner',id_e:'cmd_owner'});
	
	<%if(("IPL".equals(s_job_kind) || "IPL_D".equals(s_job_kind) || "DR".equals(s_job_kind))){ %>
		headerObj_1.push({name:"<div class='gridInput_area' style='text-align:center;'><%=calList.get(0).getC_nm()%><input type='hidden' id='i_cal_cd' name='cal_cd' style='width:100%;' value='<%=calList.get(0).getC_cd()%>' class='cl_ins'></div>",id_s:'cal_nm',id_e:'cal_nm'});
<%-- 		headerObj_1.push({name:"<div class='gridInput_area' style='text-align:center;'><%=SS_GROUP_NM%><input type='hidden' id=i_group_nm name='group_nm' value='<%=SS_GROUP_CD%>' class='cl_ins' ></div>",id_s:'group_nm',id_e:'group_nm'}); --%>
		headerObj_1.push({name:"<div class='gridInput_area' ><input type='hidden' id='i_sched_ymd' name='sched_ymd' style='width:100%;' class='cl_ins' ></div>",id_s:'sched_ymd_nm',id_e:'sched_ymd_nm'});
	<%}else{%>
		headerObj_1.push({name:"<div class='gridInput_area' ><select id='i_cal_cd' name='cal_cd' style='width:100%;' class='cl_ins'><%for(int i=0;i<calList.size();i++){out.print("<option value='"+calList.get(i).getC_cd()+"' >["+calList.get(i).getC_cd()+"] "+calList.get(i).getC_nm()+"</option>");}%></select></div>",id_s:'cal_nm',id_e:'cal_nm'});
		headerObj_1.push({name:"<div class='gridInput_area' ><input type='text' id='i_sched_ymd' name='sched_ymd' style='width:100%;' class='cl_ins' ></div>",id_s:'sched_ymd_nm',id_e:'sched_ymd_nm'});
	<%}%>
	headerObj_1.push({name:"<div class='gridInput_area' ><select id='i_sched_time_h' name='sched_time_h' class='cl_ins' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='i_sched_time_m' name='sched_time_m' class='cl_ins' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>",id_s:'sched_time',id_e:'sched_time'});
	headerObj_1.push({name:"<div class='gridInput_area' ><select id='i_sched_time_to_h' name='sched_time_to_h' class='cl_ins' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='i_sched_time_to_m' name='sched_time_to_m' class='cl_ins' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>",id_s:'sched_time_to',id_e:'sched_time_to'});
	headerObj_1.push({name:"<div class='gridInput_area' ><select id='i_crs_time_h' name='crs_time_h' class='cl_ins' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='i_crs_time_m' name='crs_time_m' class='cl_ins' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>",id_s:'crs_time',id_e:'crs_time'});
	headerObj_1.push({name:"<div class='gridInput_area' ><select id='i_cri_time_h' name='cri_time_h' class='cl_ins' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='i_cri_time_m' name='cri_time_m' class='cl_ins' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>",id_s:'cri_time',id_e:'cri_time'});
	headerObj_1.push({name:"<div class='gridInput_area' ><input type='hidden' id='i_max_time_sec' name='max_time_sec'  class='cl_ins' /><select id='i_max_time_h' name='max_time_h' class='cl_ins' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='i_max_time_m' name='max_time_m' class='cl_ins' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='i_max_time_s' name='max_time_s' class='cl_ins' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>",id_s:'max_time',id_e:'max_time'});
	headerObj_1.push({name:"<div class='gridInput_area' ><input type='text' id='i_str_input' name='str_input' style='width:100%;' class='cl_ins' ></div>",id_s:'str_input',id_e:'str_input'});
	headerObj_1.push({name:"<div class='gridInput_area' ><input type='text' id='i_str_suc' name='str_suc' style='width:100%;' class='cl_ins' ></div>",id_s:'str_suc',id_e:'str_suc'});
	headerObj_1.push({name:"<div class='gridInput_area' ><input type='text' id='i_str_err' name='str_err' style='width:100%;' class='cl_ins' ></div>",id_s:'str_err',id_e:'str_err'});
	
	headerObj_1.push({name:"<div class='gridInput_area' ><select id='i_job_class' name='job_class' style='width:100%;' class='cl_ins'><%aGb = CommonUtil.getMessage("JOB.CLASS").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>",id_s:'job_class',id_e:'job_class'});
	headerObj_1.push({name:"<div class='gridInput_area' ><input type='text' id='i_max_wait' name='max_wait' maxlength=2 style='width:100%;' class='cl_ins ime_disabled_num' ></div>",id_s:'max_wait',id_e:'max_wait'});
	headerObj_1.push({name:"<div class='gridInput_area' style='text-align:center;'><%=s_group_nm%><input type='hidden' id=i_group_nm name='group_nm' value='<%=s_group_cd%>' class='cl_ins' ></div>",id_s:'group_nm',id_e:'group_nm'});
	headerObj_1.push({name:"<div class='gridInput_area' ><select id='i_success_sms_yn' name='success_sms_yn' style='width:100%;' class='cl_ins'><option value='N' >N</option><option value='Y' >Y</option></select></div>",id_s:'success_sms_yn',id_e:'success_sms_yn'});
	
	<%if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(s_job_kind) ){%>
	headerObj_1.push({name:"<div class='gridInput_area' ><select id='i_ctm_data_center_nm' name='ctm_data_center_nm' style='width:100%;' class='cl_ins'><option value=''>--</option><%aGb = CommonUtil.getMessage("CTM.DATA_CENTER").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("CTM.DATA_CENTER.NM").split(",")[i]+"</option>");}%></select></div>",id_s:'ctm_data_center_nm',id_e:'ctm_data_center_nm'});
	headerObj_1.push({name:"<div class='gridInput_area' ><input type='text' id='i_ctm_cond' name='ctm_cond' style='width:100%;' class='cl_ins ime_disabled' ><input type='hidden' id='i_ctm_cond_nm' name='ctm_cond_nm' class='cl_ins' ></div>",id_s:'ctm_cond',id_e:'ctm_cond'});
	<%}%>
	
	var cyclic_i = '';
	cyclic_i+="<select id='i_cyclic_yn' name='cyclic_yn' class='cl_ins' ><%aGb = "N,Y".split(",");aGb_name = "N (미사용),Y (사용)".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb_name[i]+"</option>");}%></select>"; 
	cyclic_i+="<select id='i_cyclic_start_gb' name='cyclic_start_gb' class='cl_ins' ><%aGb = "E,S,F".split(",");aGb_name = "E (End-Time 기준),S (Start-Time 기준),F (시작시간 기준)".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb_name[i]+"</option>");}%></select>";  
	cyclic_i+=", <input type='text' id='i_cyclic_min' name='cyclic_min' maxlength=3 style='width:22px' class='cl_ins ime_disabled_num' > 분"; 
	cyclic_i+=", <input type='text' id='i_cyclic_cnt' name='cyclic_cnt' maxlength=4 style='width:30px' class='cl_ins ime_disabled_num' > 회"; 
	cyclic_i+=", <select id='i_cyclic_stop_ret' name='cyclic_stop_ret' class='cl_ins' ><option value=''>--</option><%aGb = CommonUtil.getMessage("CYCLIC.STOP_RET").split(",");aGb_name = CommonUtil.getMessage("CYCLIC.STOP_RET_NAME").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb_name[i]+"</option>");}%></select>";
	
	headerObj_1.push({name:"<div class='gridInput_area' >"+cyclic_i+"</div>",id_s:'cyclic_info',id_e:'cyclic_info'});
	
	var g_01 = {
		id : 'g_01'
		,colModel:[
			{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'순번',width:40,headerCssClass:'cellCenter',cssClass:'cellCenter'} 
			//,{formatter:gridCellNoneFormatter,field:'doc_state_nm',id:'doc_state_nm',name:'결재',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'job_work_nm',id:'job_work_nm',name:'<span id="t_job_work_nm">업무그룹</span> <span style="color:red;">*</span>',width:150,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'job_grp_nm',id:'job_grp_nm',name:'<span id="t_job_grp_nm">작업그룹</span> <span style="color:red;">*</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		<%if(!s_job_status.equals("")){%> 
	   		,{formatter:gridCellNoneFormatter,field:'job_status',id:'job_status',name:'작업상태',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		<%}%>
	   		,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID <span style="color:red;">*</span>',width:200,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellLeft'} 
			,{formatter:gridCellNoneFormatter,field:'job_nm',id:'job_nm',name:'<span id="t_job_nm">작업명</span> <span style="color:red;">*</span>',width:200,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			,{formatter:gridCellNoneFormatter,field:'job_class',id:'job_class',name:'<span id="t_job_class">등급</span> <span style="color:red;">*</span>',width:60,minWidth:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'confirm_yn',id:'confirm_yn',name:'<span id="t_confirm_yn">Confirm</span> <span style="color:red;">*</span>',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'job_gb_nm',id:'job_gb_nm',name:'<span id="t_job_gb_nm">작업구분</span> <span style="color:red;">*</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
			,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'<span id="t_cmd_node">작업서버</span> <span style="color:red;">*</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'} 
	   		,{formatter:gridCellNoneFormatter,field:'cmd_owner',id:'cmd_owner',name:'<span id="t_cmd_owner">실행계정</span> <span style="color:red;">*</span>',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_path',id:'cmd_path',name:'<span id="t_cmd_path">실행경로</span>',width:150,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'<span id="t_cmd">실행명령어 (KM-*:KMScript)</span> <span style="color:red;">*</span>',width:250,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'str_input',id:'str_input',name:'<span id="t_str_input">Input String</span>',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'str_suc',id:'str_suc',name:'<span id="t_str_suc">Success String</span>',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'str_err',id:'str_err',name:'<span id="t_str_err">Error String</span>',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_info',id:'cyclic_info',name:'<span id="t_cyclic_info">Cyclic(YN,시작기준,분,횟수,종료)</span>',width:450,minWidth:450,headerCssClass:'cellCenter',cssClass:'cellCenter'}      
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cal_nm',id:'cal_nm',name:'<span id="t_cal_nm">스케줄</span> <span style="color:red;">*</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_ymd_nm',id:'sched_ymd_nm',name:'<span id="t_sched_ymd_nm">특정일</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_time',id:'sched_time',name:'<span id="t_sched_time">시작시간</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_time_to',id:'sched_time_to',name:'<span id="t_sched_time_to">시작제한시간</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'crs_time',id:'crs_time',name:'<span id="t_crs_time">시작한계시간</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'cri_time',id:'cri_time',name:'<span id="t_cri_time">종료한계시간</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'max_time',id:'max_time',name:'<span id="t_max_time">수행한계시간</span>',width:150,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'max_wait',id:'max_wait',name:'<span id="t_max_wait">Max Wait</span>',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		<%if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(s_job_kind) ){%>
	   		,{formatter:gridCellNoneFormatter,field:'ctm_data_center_nm',id:'ctm_data_center_nm',name:'<span id="t_ctm_data_center_nm">CTM-DataCenter</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'ctm_cond',id:'ctm_cond',name:'<span id="t_ctm_cond">CTMCond</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'ctm_data_center',id:'ctm_data_center',name:'ctm_data_center',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'ctm_cond_nm',id:'ctm_cond_nm',name:'ctm_cond_nm',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}%>
	   		
// 	   		,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'담당자',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'} 
	   		,{formatter:gridCellNoneFormatter,field:'group_nm',id:'group_nm',name:'그룹 <span style="color:red;">*</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'success_sms_yn',id:'success_sms_yn',name:'<span id="t_success_sms_yn">작업성공시 SMS수신여부</span>',width:160,headrCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_grp',id:'job_grp',name:'job_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'} 
	   		,{formatter:gridCellNoneFormatter,field:'job_gb',id:'job_gb',name:'job_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cal_cd',id:'cal_cd',name:'cal_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_time_h',id:'sched_time_h',name:'sched_time_h',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_time_m',id:'sched_time_m',name:'sched_time_m',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_time_to_h',id:'sched_time_to_h',name:'sched_time_to_h',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_time_to_m',id:'sched_time_to_m',name:'sched_time_to_m',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'crs_time_h',id:'crs_time_h',name:'crs_time_h',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'crs_time_m',id:'crs_time_m',name:'crs_time_m',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cri_time_h',id:'cri_time_h',name:'cri_time_h',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cri_time_m',id:'cri_time_m',name:'cri_time_m',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'max_time_h',id:'max_time_h',name:'max_time_h',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'max_time_m',id:'max_time_m',name:'max_time_m',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'max_time_s',id:'max_time_s',name:'max_time_s',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   			   		
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_yn',id:'cyclic_yn',name:'cyclic_yn',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_start_gb',id:'cyclic_start_gb',name:'cyclic_start_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_min',id:'cyclic_min',name:'cyclic_min',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_cnt',id:'cyclic_cnt',name:'cyclic_cnt',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_stop_ret',id:'cyclic_stop_ret',name:'cyclic_stop_ret',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd_1',id:'user_cd_1',name:'user_cd_1',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd_2',id:'user_cd_2',name:'user_cd_2',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd_3',id:'user_cd_3',name:'user_cd_3',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node_user_cd',id:'cmd_node_user_cd',name:'cmd_node_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'svr_grp',id:'svr_grp',name:'svr_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_kind',id:'job_kind',name:'job_kind',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_work',id:'job_work',name:'job_work',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd',id:'job_work_user_cd',name:'job_work_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_1',id:'job_work_user_cd_1',name:'job_work_user_cd_1',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_2',id:'job_work_user_cd_2',name:'job_work_user_cd_2',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_3',id:'job_work_user_cd_3',name:'job_work_user_cd_3',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'business_group_cd',id:'business_group_cd',name:'business_group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_group_cd',id:'user_group_cd',name:'user_group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'doc_cd',id:'doc_cd',name:'doc_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'udt_job_id',id:'udt_job_id',name:'udt_job_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'doc_state',id:'doc_state',name:'doc_state',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'doc_gb',id:'doc_gb',name:'doc_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
	<%if(!"".equals(s_job_kind)){ %>
		,headerRowHeight:27
		,colspan:headerObj_1
	<%} %>	
		,grid_idx:0
		,udt_row_org:{}
		,udtIdx:-1
		,selectedIdx:-1
		
		,job_kind:"<%=s_job_kind %>"
	};
	
	var headerObj_2 = new Array();
	headerObj_2.push({name:"<div class='cellContent_1' id='ly_cmd_param' style='height:100px;' ></div>",id_s:'cmd_param',id_e:'cmd_param'});
	headerObj_2.push({name:"<div class='cellContent_1' id='ly_job_desc' style='height:100px;' ></div>",id_s:'job_desc',id_e:'job_desc'});
	headerObj_2.push({name:"<div class='cellContent_1' id='ly_err_desc' style='height:100px;' ></div>",id_s:'err_desc',id_e:'err_desc'});
	var g_02 = {
			id : 'g_02'
			,colModel:[
			    
			  	// TransFile 이면 서버선택 버튼 노출
				/* {formatter:gridCellNoneFormatter,field:'cmd_param',id:'cmd_param',
			  		name:'<span id="t_cmd_param">실행인수</span><span style="float:right;" id="btn_pop_server">서버선택</span>',
			  		width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'
				} */
				{formatter:gridCellNoneFormatter,field:'cmd_param',id:'cmd_param',name:'<span id="t_cmd_param">실행인수</span><span id="t_ft_button"></span>',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				
				,{formatter:gridCellNoneFormatter,field:'job_desc',id:'job_desc',name:'<span id="t_job_desc">작업상세</span>',width:220,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   		,{formatter:gridCellNoneFormatter,field:'err_desc',id:'err_desc',name:'<span id="t_err_desc">오류상세</span>',width:220,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   		
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
			,headerRowHeight:100
			,colspan:headerObj_2
			,vscroll:false
		};
	
	var g_03 = {
		id : 'g_03'
		,colModel:[
			{formatter:gridCellNoneFormatter,field:'in_job_id_nm',id:'in_job_id_nm',name:'작업ID',width:330,minWidth:250,headerCssClass:'cellCenter',cssClass:'cellLeft'}  
	   		,{formatter:gridCellNoneFormatter,field:'in_opt_nm',id:'in_opt_nm',name:'구분',width:70,minWidth:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'in_ret_nm',id:'in_ret_nm',name:'조건',width:90,minWidth:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}  
	   		,{formatter:gridCellNoneFormatter,field:'ctm_search',id:'ctm_search',name:'',width:37,minWidth:37,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		<%if(!s_job_status.equals("")){%> 
	   		,{formatter:gridCellNoneFormatter,field:'job_status',id:'job_status',name:'작업상태',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		<%}%> 
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'in_job_id',id:'in_job_id',name:'in_job_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'in_opt',id:'in_opt',name:'in_opt',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'in_ret',id:'in_ret',name:'in_ret',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll:false
		,grid_idx:0
	};  
	var g_03_ins = {
			id : 'g_03_ins'
			,colModel:[ 
				{formatter:gridCellNoneFormatter,field:'in_job_id_nm',id:'in_job_id_nm',name:'작업ID',width:330,minWidth:250,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   		,{formatter:gridCellNoneFormatter,field:'in_opt_nm',id:'in_opt_nm',name:'구분',width:70,minWidth:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'in_ret_nm',id:'in_ret_nm',name:'조건',width:90,minWidth:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'ctm_search',id:'ctm_search',name:'',width:37,minWidth:37,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'in_job_id',id:'in_job_id',name:'in_job_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'in_opt',id:'in_opt',name:'in_opt',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'in_ret',id:'in_ret',name:'in_ret',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[] 
			,vscroll:false
			,grid_idx:0
		};
	
	var s_t_02 = "작업을 선택하세요.";
	$(document).ready(function(){
		viewGrid_1(g_01,'ly_'+g_01.id,{enableColumnReorder:true},'AUTO');     
		setGridOptions(g_01,{multiSelect:false});
		
		$(":input[name*='_ymd']").addClass("ime_disabled").addClass("mask-pint").attr("maxlength","8").keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;});
		$(":input[name*='_ymd']").unbind('click').click(function() {
			dpCalMin(this.id,'yymmdd','<%=CommonUtil.getDateAddYMD(curOrderYmd,0,0,1) %>');
		});
		
		viewGrid_1(g_02,'ly_'+g_02.id);
		
		$('#ly_cmd_param').append("<textarea id='i_cmd_param' name='cmd_param' class='textarea_org cl_ins' wrap='off'  ></textarea>");
		$('#ly_job_desc').append("<textarea id='i_job_desc' name='job_desc' class='textarea_org cl_ins' wrap='off'  ></textarea>");
		$('#ly_err_desc').append("<textarea id='i_err_desc' name='err_desc' class='textarea_org cl_ins' wrap='off'  ></textarea>");
		
		$('#ly_cmd_param').append("<textarea id='cmd_param' name='cmd_param' wrap='off' class='textarea_org ime_readonly'  ></textarea>");
		$('#ly_job_desc').append("<textarea id='job_desc' name='job_desc' wrap='off' class='textarea_org ime_readonly'  ></textarea>");
		$('#ly_err_desc').append("<textarea id='err_desc' name='err_desc' wrap='off' class='textarea_org ime_readonly'  ></textarea>");
		
		$('#g_03').show();  
		viewGrid_1(g_03,null);  
		$('#g_03').hide();
		$('#g_03_ins').show();
		viewGrid_1(g_03_ins,null);  
		
		$('#t_02 span').html(s_t_02);
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01,#ly_ContextMenu_02').hide();
			
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			e.preventDefault();
		});
		
		var icons = null;
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='btn_bind_v' title=\"<%=CommonUtil.getBindVarTitle() %>\" style='height:15px;' ></a>";
		icons += "</div>";
		icons += "<div style='float:right'>";
		icons += "<a href='#' id='btn_bind_v_ctm' title=\"<%=CommonUtil.getBindVarTitleCtm() %>\" style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_02').append(icons);
		$('#btn_bind_v_ctm').button({icons:{primary:'ui-icon-help'},text:false});
		$('#btn_bind_v').button({icons:{primary:'ui-icon-help'},text:false});
		
		$('.cl_ins').focusin(function(e){
			clearGridSelected(g_01);
			
			initG03();
			$('#g_03').hide();
			
			$('#t_02 span').html(s_t_02);
			$('#t_02').data('job_id',null);
			
			$('#cmd_param,#job_desc,#err_desc').hide().prop('disabled',true);
			$('#i_cmd_param,#i_job_desc,#i_err_desc').show();
			$('#g_03_ins').show();
			
			$('#icon_03_del,#icon_03_add').show();
			$( "#btn_ins,#btn_import_pop" ).show();
			
			initIme();
		});
		
		$('#'+g_01.id).data('grid').onSelectedRowsChanged.subscribe(function (e, args) {
			
			var job_id='';
			var grid_idx='';
			var aSelRow = new Array;
			aSelRow = $('#'+g_01.id).data('grid').getSelectedRows();
			
			if(aSelRow.length>0){
				job_id = getCellValue(g_01,aSelRow[0],'job_id');
				grid_idx = getCellValue(g_01,aSelRow[0],'grid_idx');
				
				if(g_01.selectedIdx==aSelRow[0]) return false;
				
				g_01.selectedIdx = aSelRow[0];
				clearModify();
				
				$('#i_cmd_param,#i_job_desc,#i_err_desc').hide();
				$( "#btn_ins,#btn_import_pop" ).hide(); 
				
				$('#cmd_param').show().val(toHtmlV(g_01.rows[g_01.selectedIdx].cmd_param)).addClass('ime_readonly').prop('disabled',false);
				$('#job_desc').show().val(toHtmlV(g_01.rows[g_01.selectedIdx].job_desc)).addClass('ime_readonly').prop('disabled',false);
				$('#err_desc').show().val(toHtmlV(g_01.rows[g_01.selectedIdx].err_desc)).addClass('ime_readonly').prop('disabled',false);
				$('#t_02 span').html(job_id);
				$('#t_02').data('job_id',job_id);
				
				viewG03(job_id);
				
				$('#icon_03_del,#icon_03_add').hide();
				
				initIme();
			}
			
			initIme();
		});
		
		<%if(!"".equals(s_job_kind) || (!"".equals(doc_job_cd) && "Y".equals(edit_yn)) ){ %>
		$('#'+g_01.id).data('grid').onDblClick.subscribe(function (e, args) { 
			e.preventDefault();
			var grid = $('#'+g_01.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var group_cd 			= getCellValue(g_01,cell.row,'group_cd');
			var business_group_cd	= getCellValue(g_01,cell.row,'business_group_cd');
			var user_group_cd		= getCellValue(g_01,cell.row,'user_group_cd');
			var doc_state 			= getCellValue(g_01,cell.row,'doc_state');
			
<%-- 			<% if( !"99".equals(SS_USER_GB) ) out.println("if( business_group_cd != group_cd ) { alert('해당 작업의 권한이 없습니다.'); return false; }"); %> --%>
			 
			<%
			if("".equals(doc_job_cd)){
				
				if( "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_UDT_YN")) && !"99".equals(SS_USER_GB) ){
					
// 					out.println("if( group_cd != business_group_cd || group_cd != user_group_cd) { alert('해당 작업의 권한이 없습니다.'); return false; }");
// 					out.println("if( group_cd != user_group_cd) { alert('해당 작업의 권한이 없습니다.'); return false; }"); 
					out.println("if (user_group_cd.indexOf(group_cd) === -1) { alert('해당 작업의 권한이 없습니다.'); return false; }");  

 					out.println(" else { $('#udt_all').val('Y'); }");
					out.print("if(doc_state=='01') { alert('승인되지 않은 작업은 편집이 불가능합니다'); return false; }");    
					
// 					out.print("if(doc_state=='01'||doc_state=='02'||doc_state=='03') { alert('결재[등록/수정] 에서 작업 편집 가능합니다.'); return false; }");
// 					out.println(" else { $('#udt_all').val('Y'); }");
					
// 					out.print("if(doc_state=='01'||doc_state=='02'||doc_state=='03') { alert('관리자를 제외한 미결, 승인, 보류 상태일 경우 작업편집이 불가능 합니다.'); return false; }");
// 					out.println("if(doc_state=='01'||doc_state=='03') return false;");
// 					out.println("if(doc_state!='02') $('#udt_all').val('Y');");
					
				}
			}
			%> 
			
			if(g_01.udtIdx==cell.row) return false;
			
			g_01.udtIdx = cell.row;
			g_01.udt_row_org = $.extend(true,{},g_01.rows[g_01.udtIdx]);
			
			var grid_idx = getCellValue(g_01,g_01.udtIdx,'grid_idx');
			
			var job_kind 		= getCellValue(g_01,g_01.udtIdx,'job_kind');
			var svr_grp 		= getCellValue(g_01,g_01.udtIdx,'svr_grp');
			g_01.job_kind 		= job_kind;
			
			var job_id 			= getCellValue(g_01,g_01.udtIdx,'job_id');
			var ver_seq 		= getCellValue(g_01,g_01.udtIdx,'ver_seq');
			var job_nm 			= getCellValue(g_01,g_01.udtIdx,'job_nm');
			var udt_job_id 		= getCellValue(g_01,g_01.udtIdx,'udt_job_id');
			var doc_state 		= getCellValue(g_01,g_01.udtIdx,'doc_state');
			var doc_gb	 		= getCellValue(g_01,g_01.udtIdx,'doc_gb');
			var job_work 		= getCellValue(g_01,g_01.udtIdx,'job_work');
			var job_grp 		= getCellValue(g_01,g_01.udtIdx,'job_grp');
			var job_gb 			= getCellValue(g_01,g_01.udtIdx,'job_gb');
			
			var cal_cd 			= getCellValue(g_01,g_01.udtIdx,'cal_cd');
			var sched_ymd 		= getCellValue(g_01,g_01.udtIdx,'sched_ymd');
			var sched_time_h 	= getCellValue(g_01,g_01.udtIdx,'sched_time_h');
			var sched_time_m 	= getCellValue(g_01,g_01.udtIdx,'sched_time_m');
			var sched_time_to_h = getCellValue(g_01,g_01.udtIdx,'sched_time_to_h');
			var sched_time_to_m = getCellValue(g_01,g_01.udtIdx,'sched_time_to_m');
			var crs_time_h 		= getCellValue(g_01,g_01.udtIdx,'crs_time_h');
			var crs_time_m 		= getCellValue(g_01,g_01.udtIdx,'crs_time_m');
			var cri_time_h 		= getCellValue(g_01,g_01.udtIdx,'cri_time_h');
			var cri_time_m 		= getCellValue(g_01,g_01.udtIdx,'cri_time_m');
			var max_time_h 		= getCellValue(g_01,g_01.udtIdx,'max_time_h');
			var max_time_m 		= getCellValue(g_01,g_01.udtIdx,'max_time_m');
			var max_time_s 		= getCellValue(g_01,g_01.udtIdx,'max_time_s');
			
			var confirm_yn 		= getCellValue(g_01,g_01.udtIdx,'confirm_yn');
			
			var cmd_node 		= getCellValue(g_01,g_01.udtIdx,'cmd_node');
			var cmd_owner 		= getCellValue(g_01,g_01.udtIdx,'cmd_owner');
			var cmd 			= getCellValue(g_01,g_01.udtIdx,'cmd');
			var cmd_path 		= getCellValue(g_01,g_01.udtIdx,'cmd_path');
			
			var str_input 		= getCellValue(g_01,g_01.udtIdx,'str_input');
			var str_suc 		= getCellValue(g_01,g_01.udtIdx,'str_suc');
			var str_err 		= getCellValue(g_01,g_01.udtIdx,'str_err');
			
			var job_class 		= getCellValue(g_01,g_01.udtIdx,'job_class');
			var max_wait 		= getCellValue(g_01,g_01.udtIdx,'max_wait');
			
			<%if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(s_job_kind) ){%>
// 			var ctm_cond_nm 	= getCellValue(g_01,aSelRow[0],'ctm_cond_nm');
			var ctm_data_center = getCellValue(g_01,g_01.udtIdx,'ctm_data_center');
			var ctm_cond 		= getCellValue(g_01,g_01.udtIdx,'ctm_cond');
			<%}%>
			var cyclic_yn 		= getCellValue(g_01,g_01.udtIdx,'cyclic_yn');
			var cyclic_start_gb = getCellValue(g_01,g_01.udtIdx,'cyclic_start_gb');
			var cyclic_min 		= getCellValue(g_01,g_01.udtIdx,'cyclic_min');
			var cyclic_cnt 		= getCellValue(g_01,g_01.udtIdx,'cyclic_cnt');
			var cyclic_stop_ret = getCellValue(g_01,g_01.udtIdx,'cyclic_stop_ret');
			
			var success_sms_yn 	= getCellValue(g_01,g_01.udtIdx,'success_sms_yn');
			
			var group_cd 		= getCellValue(g_01,g_01.udtIdx,'group_cd');
			var group_nm 		= getCellValue(g_01,g_01.udtIdx,'group_nm');

			setCellValue(g_01,g_01.udtIdx,'job_nm',"<div class='gridInput_area' ><input type='hidden' id='job_id"+grid_idx+"' name='job_id' ><input type='hidden' id='ver_seq"+grid_idx+"' name='ver_seq' ><input type='text' id='job_nm"+grid_idx+"' name='job_nm' style='width:100%;'></div>");
			setCellValue(g_01,g_01.udtIdx,'udt_job_id',"<div class='gridInput_area' ><input type='text' id='udt_job_id"+grid_idx+"' name='udt_job_id' style='width:100%;'></div>");
			setCellValue(g_01,g_01.udtIdx,'doc_state',"<div class='gridInput_area' ><input type='text' id='doc_state"+grid_idx+"' name='doc_state' style='width:100%;'></div>");
			setCellValue(g_01,g_01.udtIdx,'doc_gb',"<div class='gridInput_area' ><input type='text' id='doc_gb"+grid_idx+"' name='doc_gb' style='width:100%;'></div>");
			
			setCellValue(g_01,g_01.udtIdx,'job_work_nm',"<div class='gridInput_area' ><select id='job_work"+grid_idx+"' name='job_work' style='width:100%;' ><option value=''>--</option><%for(int i=0;i<wList.size();i++){out.print("<option value='"+wList.get(i).getC_cd()+"' >["+wList.get(i).getC_cd()+"] "+wList.get(i).getC_nm()+"</option>");}%></select></div>");
			setCellValue(g_01,g_01.udtIdx,'job_grp_nm',"<div class='gridInput_area' ><input type='text' id='job_grp"+grid_idx+"' name='job_grp' style='width:100%;' class='ime_disabled_u' ></div>");
			
			setCellValue(g_01,g_01.udtIdx,'confirm_yn',"<div class='gridInput_area' ><select id='confirm_yn"+grid_idx+"' name='confirm_yn' style='width:100%;'><option value='N' >N</option><option value='Y' >Y</option></select></div>");
			setCellValue(g_01,g_01.udtIdx,'success_sms_yn',"<div class='gridInput_area' ><select id='success_sms_yn"+grid_idx+"' name='success_sms_yn' style='width:100%;'><option value='N' >N</option><option value='Y' >Y</option></select></div>");
			
			if(group_cd == '') group_cd = '<%=SS_GROUP_CD%>';
			if(group_nm == '') group_nm = '<%=SS_GROUP_NM%>';
			setCellValue(g_01,g_01.udtIdx,'group_nm',"<div class='gridInput_area' >"+group_nm+"<input type='hidden' id=group_nm"+grid_idx+"' name='group_nm' value='" + group_cd + "' ></div>");
			 
			setCellValue(g_01,g_01.udtIdx,'str_input',"<div class='gridInput_area' ><input type='text' id='str_input"+grid_idx+"' name='str_input' style='width:100%;'></div>"); 
			setCellValue(g_01,g_01.udtIdx,'str_suc',"<div class='gridInput_area' ><input type='text' id='str_suc"+grid_idx+"' name='str_suc' style='width:100%;'></div>");
			setCellValue(g_01,g_01.udtIdx,'str_err',"<div class='gridInput_area' ><input type='text' id='str_err"+grid_idx+"' name='str_err' style='width:100%;'></div>");
			
			setCellValue(g_01,g_01.udtIdx,'job_class',"<div class='gridInput_area' ><select id='job_class"+grid_idx+"' name='job_class' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.CLASS").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			setCellValue(g_01,g_01.udtIdx,'max_wait',"<div class='gridInput_area' ><input type='text' id='max_wait"+grid_idx+"' name='max_wait' maxlength=2 style='width:100%;' class='ime_disabled_num' ></div>");
			
			<%if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(s_job_kind) ){%>
			setCellValue(g_01,g_01.udtIdx,'ctm_data_center_nm',"<div class='gridInput_area' ><select id='ctm_data_center_nm"+grid_idx+"' name='ctm_data_center_nm' style='width:100%;'><option value=''>--</option><%aGb = CommonUtil.getMessage("CTM.DATA_CENTER").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("CTM.DATA_CENTER.NM").split(",")[i]+"</option>");}%></select></div>");
			setCellValue(g_01,g_01.udtIdx,'ctm_cond',"<div class='gridInput_area' ><input type='text' id='ctm_cond"+grid_idx+"' name='ctm_cond' style='width:100%;' class='ime_disabled' ><input type='hidden' id='ctm_cond_nm"+grid_idx+"' name='ctm_cond_nm' ></div>");
			<%}%>
			
			cyclic_i = '';
			cyclic_i+="<select id='cyclic_yn"+grid_idx+"' name='cyclic_yn' ><%aGb = "N,Y".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>";
			cyclic_i+="<select id='cyclic_start_gb"+grid_idx+"' name='cyclic_start_gb' ><%aGb = "E,S,F".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>";
			cyclic_i+=", <input type='text' id='cyclic_min"+grid_idx+"' name='cyclic_min' maxlength=3 style='width:22px' class='ime_disabled_num' >m";
			cyclic_i+=", <input type='text' id='cyclic_cnt"+grid_idx+"' name='cyclic_cnt' maxlength=4 style='width:30px' class='ime_disabled_num' >n";
			cyclic_i+=", <select id='cyclic_stop_ret"+grid_idx+"' name='cyclic_stop_ret' ><option value=''>--</option><%aGb = CommonUtil.getMessage("CYCLIC.STOP_RET").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>";
			setCellValue(g_01,g_01.udtIdx,'cyclic_info',"<div class='gridInput_area' >"+cyclic_i+"</div>");
			
			setCellValue(g_01,g_01.udtIdx,'crs_time',"<div class='gridInput_area' ><select id='crs_time_h"+grid_idx+"' name='crs_time_h' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='crs_time_m"+grid_idx+"' name='crs_time_m' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			setCellValue(g_01,g_01.udtIdx,'cri_time',"<div class='gridInput_area' ><select id='cri_time_h"+grid_idx+"' name='cri_time_h' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='cri_time_m"+grid_idx+"' name='cri_time_m' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			setCellValue(g_01,g_01.udtIdx,'max_time',"<div class='gridInput_area' ><input type='hidden' id='max_time_sec"+grid_idx+"' name='max_time_sec' /><select id='max_time_h"+grid_idx+"' name='max_time_h' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='max_time_m"+grid_idx+"' name='max_time_m' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='max_time_s"+grid_idx+"' name='max_time_s' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			
			if($('#udt_all').val()=='Y'){ 
				setCellValue(g_01,g_01.udtIdx,'job_gb_nm',"<div class='gridInput_area' ><select id='job_gb"+grid_idx+"' name='job_gb' style='width:100%;' onchange=\"setSelectJobGb('"+grid_idx+"',this.value);\"><%aGb = CommonUtil.getMessage("JOB.GB."+s_job_kind).split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.GB."+aGb[i])+"</option>");}%></select></div>");
				
				setCellValue(g_01,g_01.udtIdx,'cmd',"<div class='gridInput_area' ><input type='text' id='cmd"+grid_idx+"' name='cmd' style='width:100%;'></div>");
				setCellValue(g_01,g_01.udtIdx,'cmd_path',"<div class='gridInput_area' ><input type='text' id='cmd_path"+grid_idx+"' name='cmd_path' style='width:100%;'></div>");
				setCellValue(g_01,g_01.udtIdx,'cmd_node',"<div class='gridInput_area' ><select id='cmd_node"+grid_idx+"' name='cmd_node' style='width:100%;' onchange=\"setSelectNodeOwner('"+grid_idx+"',this.value);\" ><option value=''>--</option><%for(int i=0;i<cmdNodeList.size();i++){out.print("<option value='"+cmdNodeList.get(i).getC_cd()+"' >"+cmdNodeList.get(i).getC_cd()+"</option>");}%></select></div>");
				setCellValue(g_01,g_01.udtIdx,'cmd_owner',"<div class='gridInput_area' ><select id='cmd_owner"+grid_idx+"' name='cmd_owner' style='width:100%;'><option value=''>--</option></select></div>");
				
				<%if(!("IPL".equals(s_job_kind) || "IPL_D".equals(s_job_kind) || "DR".equals(s_job_kind))){ %>
					setCellValue(g_01,g_01.udtIdx,'cal_nm',"<div class='gridInput_area' ><select id='cal_cd"+grid_idx+"' name='cal_cd' style='width:100%;'><%for(int i=0;i<calList.size();i++){out.print("<option value='"+calList.get(i).getC_cd()+"' >["+calList.get(i).getC_cd()+"] "+calList.get(i).getC_nm()+"</option>");}%></select></select></div>");
				<%}else{%>
				setCellValue(g_01,g_01.udtIdx,'cal_nm',"<div class='gridInput_area' ><input type='hidden' id='cal_cd"+grid_idx+"' name='cal_cd' style='width:100%;' value='"+cal_cd+"'>"+cal_cd+"</div>");
				<%}%>
				setCellValue(g_01,g_01.udtIdx,'sched_ymd_nm',"<div class='gridInput_area' ><input type='text' id='sched_ymd"+grid_idx+"'  name='sched_ymd' style='width:100%;'></div>");
				setCellValue(g_01,g_01.udtIdx,'sched_time',"<div class='gridInput_area' ><select id='sched_time_h"+grid_idx+"' name='sched_time_h' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='sched_time_m"+grid_idx+"' name='sched_time_m' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
				setCellValue(g_01,g_01.udtIdx,'sched_time_to',"<div class='gridInput_area' ><select id='sched_time_to_h"+grid_idx+"' name='sched_time_to_h' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='sched_time_to_m"+grid_idx+"' name='sched_time_to_m' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			}
			
			setCellValueRowEnd(g_01,g_01.udtIdx);
			
			if($('#doc_job_cd').val()!=''){
// 				select2select(document.getElementById('job_work'+grid_idx),document.getElementById(job_kind+svr_grp+'_job_work'));
// 				select2select(document.getElementById('cmd_node'+grid_idx),document.getElementById(job_kind+svr_grp+'_cmd_node'));
				
				select2select(document.getElementById('job_gb'+grid_idx),document.getElementById(job_kind+'_job_gb'));
			}
			
			$('#job_id'+grid_idx).val(job_id);
			$('#ver_seq'+grid_idx).val(ver_seq);
			$('#job_nm'+grid_idx).val(job_nm);
			$('#udt_job_id'+grid_idx).val(udt_job_id); 
			$('#doc_state'+grid_idx).val(doc_state);
			$('#doc_gb'+grid_idx).val(doc_gb);
			setSelectedValue(document.getElementById('job_work'+grid_idx),job_work);
			$('#job_grp'+grid_idx).val(job_grp);
			
			if($(this).attr('id')=='btn_udt' && $("[name='udt_job_id']:enabled").eq(i).val() == '' &&  $("[name='doc_state']:enabled").eq(i).val() == '02'){ 
				$("[name='udt_job_id']:enabled").eq(i).val($("[name='job_id']:enabled").eq(i).val());  
			}
			
			//승인된 작업 최초 수정시 udt_job_id 값 세팅
			if(udt_job_id == '' && doc_state == '02'){  
				$('#udt_job_id'+grid_idx).val(job_id);
			} 
			
			setSelectedValue(document.getElementById('crs_time_h'+grid_idx),crs_time_h);
			setSelectedValue(document.getElementById('crs_time_m'+grid_idx),crs_time_m);
			setSelectedValue(document.getElementById('cri_time_h'+grid_idx),cri_time_h);
			setSelectedValue(document.getElementById('cri_time_m'+grid_idx),cri_time_m);
			setSelectedValue(document.getElementById('max_time_h'+grid_idx),max_time_h);
			setSelectedValue(document.getElementById('max_time_m'+grid_idx),max_time_m);
			setSelectedValue(document.getElementById('max_time_s'+grid_idx),max_time_s);
			
			setSelectedValue(document.getElementById('confirm_yn'+grid_idx),confirm_yn);
			setSelectedValue(document.getElementById('success_sms_yn'+grid_idx),success_sms_yn);
			setSelectedValue(document.getElementById('group_nm'+grid_idx),group_cd);
			
			$('#str_input'+grid_idx).val(str_input);
			$('#str_suc'+grid_idx).val(str_suc);
			$('#str_err'+grid_idx).val(str_err);
			
			setSelectedValue(document.getElementById('job_class'+grid_idx),job_class);
			$('#max_wait'+grid_idx).val(max_wait);
			
			<%if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(s_job_kind) ){%>
			setSelectedValue(document.getElementById('ctm_data_center_nm'+grid_idx),ctm_data_center);
			$('#ctm_cond'+grid_idx).val(ctm_cond);
// 				$('#ctm_cond_nm'+grid_idx).val(ctm_cond_nm);
			<%}%>
			
			setSelectedValue(document.getElementById('cyclic_yn'+grid_idx),cyclic_yn);
			setSelectedValue(document.getElementById('cyclic_start_gb'+grid_idx),cyclic_start_gb);
			$('#cyclic_min'+grid_idx).val(cyclic_min);
			$('#cyclic_cnt'+grid_idx).val(cyclic_cnt);
			setSelectedValue(document.getElementById('cyclic_stop_ret'+grid_idx),cyclic_stop_ret);
			
			if($('#udt_all').val()=='Y'){
				setSelectedValue(document.getElementById('job_gb'+grid_idx),job_gb);
				
				setSelectedValue(document.getElementById('cal_cd'+grid_idx),cal_cd);
				$('#sched_ymd'+grid_idx).val(sched_ymd);
				setSelectedValue(document.getElementById('sched_time_h'+grid_idx),sched_time_h);
				setSelectedValue(document.getElementById('sched_time_m'+grid_idx),sched_time_m);
				setSelectedValue(document.getElementById('sched_time_to_h'+grid_idx),sched_time_to_h);
				setSelectedValue(document.getElementById('sched_time_to_m'+grid_idx),sched_time_to_m);
				
				$('#cmd_owner'+grid_idx).data('org_v',cmd_owner);
				setSelectedValue(document.getElementById('cmd_node'+grid_idx),cmd_node);
				setSelectNodeOwner(grid_idx+'',cmd_node);
				
				setSelectJobGb(grid_idx+'',job_gb);
				
				$('#cmd'+grid_idx).val(cmd);
				$('#cmd_path'+grid_idx).val(cmd_path);
				
				$('#cmd_param').removeClass('ime_readonly').attr("readonly",false).unbind('keydown');
			}
			
			$(":input[name*='_ymd']").addClass("ime_disabled").addClass("mask-pint").attr("maxlength","8").keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;});
			$(":input[name*='_ymd']").unbind('click').click(function() {
				dpCalMin(this.id,'yymmdd','<%=CommonUtil.getDateAddYMD(curOrderYmd,0,0,1) %>');
			});
			
			$('#job_desc').removeClass('ime_readonly').attr("readonly",false).unbind('keydown');
			$('#err_desc').removeClass('ime_readonly').attr("readonly",false).unbind('keydown');
			
			$('#i_cmd_param,#i_job_desc,#i_err_desc').hide();
			$( "#btn_ins,#btn_import_pop" ).hide();
			$('.cl_ins').prop('disabled',true);
			
			$( "#btn_cancel,#btn_udt,#btn_del" ).show();
			$( "#btn_report_pop" ).hide();
			
			<%
			if("".equals(doc_job_cd)){
				if( "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_UDT_YN")) 
						//&& !"99".equals(SS_USER_GB) 
						){
					out.println("if(doc_state=='01'||doc_state=='03'||doc_state=='02') $( '#btn_del' ).hide();");
				}
			}
			%>
			
			if($('#udt_all').val()=='Y'){
			$('#icon_03_del,#icon_03_add').show();
			
			var len = $('#'+g_03.id).data('dataView').getLength();
			for(var i=0;i<len;i++){
				grid_idx = getCellValue(g_03,i,'grid_idx');
				
				var in_job_id = getCellValue(g_03,i,'in_job_id');
				var in_opt = getCellValue(g_03,i,'in_opt');
				var in_ret = getCellValue(g_03,i,'in_ret');
				
				setCellValue(g_03,i,'in_job_id_nm',"<div class='gridInput_area' ><input type='text' id='"+job_id+"__in_job_id"+grid_idx+"' name='"+job_id+"__in_job_id' class='ime_disabled_u' style='width:100%;'></div>");
				setCellValue(g_03,i,'in_opt_nm',"<div class='gridInput_area' ><select id='"+job_id+"__in_opt"+grid_idx+"' name='"+job_id+"__in_opt' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.IN_OPT").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.IN_OPT."+aGb[i])+"</option>");}%></select></div>");
				setCellValue(g_03,i,'in_ret_nm',"<div class='gridInput_area' ><select id='"+job_id+"__in_ret"+grid_idx+"' name='"+job_id+"__in_ret' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.IN_RET").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.IN_RET."+aGb[i])+"</option>");}%></select></div>");
				
				setCellValueRowEnd(g_03,i);
				
// 				$('#'+job_id+'__in_job_id'+grid_idx).val(in_job_id);
				setSelectedValue(document.getElementById(job_id+'__in_opt'+grid_idx),in_opt);
				setSelectedValue(document.getElementById(job_id+'__in_ret'+grid_idx),in_ret);
				
				if(in_ret == 'C') {
					$.when(
							$('#'+job_id+'__in_ret'+grid_idx).trigger('change')
					).done(function() {
						if(in_job_id.indexOf(",") > 0) {
							let data_center 	= in_job_id.split(",")[0];
							let in_job_ctm		= in_job_id.split(",")[1];
							
							setSelectedValue(document.getElementById(job_id+'__in_data_center'+grid_idx),data_center);
			 				$('#'+job_id+'__in_job_ctm'+grid_idx).val(in_job_ctm);
						}
			 			$('#'+job_id+'__in_job_id'+grid_idx).val(in_job_id);
					});
				} else {
					$('#'+job_id+'__in_job_id'+grid_idx).val(in_job_id);
				}
				
				
				$('#'+job_id+'__in_job_id'+grid_idx).unbind('keypress').keypress(function(e){
					if(e.keyCode==13 && trim($(this).val())!=''){
						getAutoDefJobList(this,job_kind);
					}
				});
			}
			
			$('#cmd'+grid_idx).unbind('keypress').keypress(function(e){
				if(e.keyCode==13 && $('#cmd_node'+grid_idx).val()!='' ){
					var sCmd = trim($(this).val());
					if(sCmd.length>3 && sCmd.substring(0,3)=='KM-' && trim(sCmd.substring(3,4))!=''){
						getAutoKMList(this,sCmd.substring(3),$('#cmd_node'+grid_idx).val());
					}
				}
			});
			}
			
			initIme();
		});	
		<%}%>
		
		<%if(!"".equals(s_job_kind) ){ %>
		$('#'+g_01.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			var grid = $('#'+g_01.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			  
			var aSelRow = new Array;
			aSelRow = $('#'+g_01.id).data('grid').getSelectedRows();
			if(g_01.udtIdx<0 && aSelRow.length>0){
				$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
					var job_id = getCellValue(g_01,aSelRow[0],'job_id');
					var job_nm = getCellValue(g_01,aSelRow[0],'job_nm');
					var job_work = getCellValue(g_01,aSelRow[0],'job_work');
					var job_grp = getCellValue(g_01,aSelRow[0],'job_grp');
					var job_gb = getCellValue(g_01,aSelRow[0],'job_gb');
					
					var cal_cd = getCellValue(g_01,aSelRow[0],'cal_cd');
					var sched_ymd = getCellValue(g_01,aSelRow[0],'sched_ymd');
					var sched_time_h = getCellValue(g_01,aSelRow[0],'sched_time_h');
					var sched_time_m = getCellValue(g_01,aSelRow[0],'sched_time_m');
					var sched_time_to_h = getCellValue(g_01,aSelRow[0],'sched_time_to_h');
					var sched_time_to_m = getCellValue(g_01,aSelRow[0],'sched_time_to_m');
					var crs_time_h = getCellValue(g_01,aSelRow[0],'crs_time_h');
					var crs_time_m = getCellValue(g_01,aSelRow[0],'crs_time_m');
					var cri_time_h = getCellValue(g_01,aSelRow[0],'cri_time_h');
					var cri_time_m = getCellValue(g_01,aSelRow[0],'cri_time_m');
					var max_time_h = getCellValue(g_01,aSelRow[0],'max_time_h');
					var max_time_m = getCellValue(g_01,aSelRow[0],'max_time_m');
					var max_time_s = getCellValue(g_01,aSelRow[0],'max_time_s');
					
					var confirm_yn = getCellValue(g_01,aSelRow[0],'confirm_yn');
					var success_sms_yn = getCellValue(g_01,aSelRow[0],'success_sms_yn');
					var group_nm = getCellValue(g_01,aSelRow[0],'group_nm');
					
					var cmd_node = getCellValue(g_01,aSelRow[0],'cmd_node');
					var cmd_owner = getCellValue(g_01,aSelRow[0],'cmd_owner');
					var cmd = getCellValue(g_01,aSelRow[0],'cmd');
					var cmd_path = getCellValue(g_01,aSelRow[0],'cmd_path');
					
					var str_input = getCellValue(g_01,aSelRow[0],'str_input');
					var str_suc = getCellValue(g_01,aSelRow[0],'str_suc');
					var str_err = getCellValue(g_01,aSelRow[0],'str_err');
					
					var job_class = getCellValue(g_01,aSelRow[0],'job_class');
					var max_wait = getCellValue(g_01,aSelRow[0],'max_wait');
					
					<%if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(s_job_kind) ){%>
// 					var ctm_cond_nm = getCellValue(g_01,aSelRow[0],'ctm_cond_nm');
					var ctm_data_center = getCellValue(g_01,aSelRow[0],'ctm_data_center');
					var ctm_cond 		= getCellValue(g_01,aSelRow[0],'ctm_cond');
					<%}%>
					
					var cyclic_yn = getCellValue(g_01,aSelRow[0],'cyclic_yn');
					var cyclic_start_gb = getCellValue(g_01,aSelRow[0],'cyclic_start_gb');
					var cyclic_min = getCellValue(g_01,aSelRow[0],'cyclic_min');
					var cyclic_cnt = getCellValue(g_01,aSelRow[0],'cyclic_cnt');
					var cyclic_stop_ret = getCellValue(g_01,aSelRow[0],'cyclic_stop_ret');
					
					var cmd_param = getCellValue(g_01,aSelRow[0],'cmd_param');
					var job_desc = getCellValue(g_01,aSelRow[0],'job_desc');
					var err_desc = getCellValue(g_01,aSelRow[0],'err_desc');
					
					var g_rows = $('#ly_g_03').data('g_rows'+job_id);
					
					
					$('#i_job_id').focus();
					
					$('#i_job_id').val(job_id);
					$('#i_job_nm').val(job_nm);
					setSelectedValue(document.getElementById('i_job_work'),job_work);
					$('#i_job_grp').val(job_grp);
					setSelectedValue(document.getElementById('i_job_gb'),job_gb);
					setSelectedValue(document.getElementById('i_confirm_yn'),confirm_yn);
					
					$('#i_cmd_owner').data('org_v',cmd_owner);
					setSelectedValue(document.getElementById('i_cmd_node'),cmd_node);
					setSelectNodeOwner('i',cmd_node);
					
					setSelectJobGb('i',job_gb);
					
					$('#i_str_input').val(str_input);
					$('#i_str_suc').val(str_suc);
					$('#i_str_err').val(str_err);
					
					setSelectedValue(document.getElementById('i_job_class'),job_class);
					setSelectedValue(document.getElementById('i_success_sms_yn'),success_sms_yn);
					setSelectedValue(document.getElementById('i_group_nm'),group_nm);
					$('#i_max_wait').val(max_wait);
					
					<%if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(s_job_kind) ){%>
// 					$('#i_ctm_cond_nm').val(ctm_cond_nm);
					setSelectedValue(document.getElementById('i_ctm_data_center_nm'),ctm_data_center);
					$('#i_ctm_cond').val(ctm_cond);
					<%}%>
					
					setSelectedValue(document.getElementById('i_cyclic_yn'),'N');
					setSelectedValue(document.getElementById('i_cyclic_start_gb'),'E');
					$('#i_cyclic_min').val('');
					$('#i_cyclic_cnt').val('');
					setSelectedValue(document.getElementById('i_cyclic_stop_ret'),'');
					setSelectedValue(document.getElementById('i_cyclic_yn'),cyclic_yn);
					setSelectedValue(document.getElementById('i_cyclic_start_gb'),cyclic_start_gb);
					$('#i_cyclic_min').val(cyclic_min);
					$('#i_cyclic_cnt').val(cyclic_cnt);
					setSelectedValue(document.getElementById('i_cyclic_stop_ret'),cyclic_stop_ret);
					
					$('#i_cmd_param').val(toHtmlV(cmd_param));
					$('#i_job_desc').val(toHtmlV(job_desc));
					$('#i_err_desc').val(toHtmlV(err_desc));
					$('#i_cmd_path').val(cmd_path);
					$('#i_cmd').val(cmd);
					
					setSelectedValue(document.getElementById('i_cal_cd'),cal_cd);
					$('#i_sched_ymd').val(sched_ymd);
					setSelectedValue(document.getElementById('i_sched_time_h'),sched_time_h);
					setSelectedValue(document.getElementById('i_sched_time_m'),sched_time_m);
					setSelectedValue(document.getElementById('i_sched_time_to_h'),sched_time_to_h);
					setSelectedValue(document.getElementById('i_sched_time_to_m'),sched_time_to_m);
					setSelectedValue(document.getElementById('i_crs_time_h'),crs_time_h);
					setSelectedValue(document.getElementById('i_crs_time_m'),crs_time_m);
					setSelectedValue(document.getElementById('i_cri_time_h'),cri_time_h);
					setSelectedValue(document.getElementById('i_cri_time_m'),cri_time_m);
					setSelectedValue(document.getElementById('i_max_time_h'),max_time_h);
					setSelectedValue(document.getElementById('i_max_time_m'),max_time_m);
					setSelectedValue(document.getElementById('i_max_time_s'),max_time_s);
					setSelectedValue(document.getElementById('i_group_nm'), group_cd);    
					
					g_03_ins.rows.length = 0;
					g_03_ins.grid_idx = 0;
					clearGridSelected(g_03_ins);  
					setGridRows(g_03_ins);
					
					copyArrObjs(g_rows,g_03_ins.rows);
					for(var i=0;i<g_03_ins.rows.length;i++){
						g_03_ins.grid_idx++;
						g_03_ins.rows[i].grid_idx = g_03_ins.grid_idx;
					} 
					setGridRows(g_03_ins);
					
					var len = $('#'+g_03_ins.id).data('dataView').getLength();
					for(var i=0;i<len;i++){
						var grid_idx = getCellValue(g_03_ins,i,'grid_idx');
						
						var in_job_id = getCellValue(g_03_ins,i,'in_job_id');
						var in_opt = getCellValue(g_03_ins,i,'in_opt');
						var in_ret = getCellValue(g_03_ins,i,'in_ret');
						
						setCellValue(g_03_ins,i,'in_job_id_nm',"<div class='gridInput_area' ><input type='text' id='in_job_id"+grid_idx+"' name='in_job_id' class='ime_disabled_u' style='width:100%;'></div>");
						setCellValue(g_03_ins,i,'in_opt_nm',"<div class='gridInput_area' ><select id='in_opt"+grid_idx+"' name='in_opt' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.IN_OPT").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.IN_OPT."+aGb[i])+"</option>");}%></select></div>");
						setCellValue(g_03_ins,i,'in_ret_nm',"<div class='gridInput_area' ><select id='in_ret"+grid_idx+"' name='in_ret' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.IN_RET").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.IN_RET."+aGb[i])+"</option>");}%></select></div>");
						
						setCellValueRowEnd(g_03_ins,i); 
						
// 						$('#in_job_id'+grid_idx).val(in_job_id);
// 						setSelectedValue(document.getElementById(job_id+'__in_opt'+grid_idx),in_opt);
// 						setSelectedValue(document.getElementById(job_id+'__in_ret'+grid_idx),in_ret);
						
// 						$('#in_job_id'+grid_idx).val(in_job_id);
						setSelectedValue(document.getElementById('in_opt'+grid_idx),in_opt);
						setSelectedValue(document.getElementById('in_ret'+grid_idx),in_ret);
						
						if(in_ret == 'C') {
							$.when(
									$('#in_ret'+grid_idx).trigger('change')
							).done(function() {
								if(in_job_id.indexOf(",") > 0) {
									let data_center 	= in_job_id.split(",")[0];
									let in_job_ctm		= in_job_id.split(",")[1];
									
									setSelectedValue(document.getElementById('in_data_center'+grid_idx),data_center);
					 				$('#in_job_ctm'+grid_idx).val(in_job_ctm);
								}
					 			$('#in_job_id'+grid_idx).val(in_job_id);
							});
						} else {
							$('#in_job_id'+grid_idx).val(in_job_id);
						}
						
						
						$("#in_job_id"+grid_idx).addClass('cl_ins');  
						$("#in_opt"+grid_idx).addClass('cl_ins');
						$("#in_ret"+grid_idx).addClass('cl_ins');
						
						$('#'+job_id+'__in_job_id'+grid_idx).unbind('keypress').keypress(function(e){
							if(e.keyCode==13 && trim($(this).val())!=''){
								getAutoDefJobList(this);
							}
						});
						  
						$('#in_job_id'+grid_idx).unbind('keypress').keypress(function(e){  
							if(e.keyCode==13 && trim($(this).val())!=''){
								getAutoDefJobList(this);
							}
						});
					}
					
					initIme();
					$('#i_job_id').focus();
					
				});
				
				$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					var cmd_node = getCellValue(g_01,aSelRow[0],'cmd_node');
					var cmd_path = getCellValue(g_01,aSelRow[0],'cmd_path');
					var cmd = getCellValue(g_01,aSelRow[0],'cmd');
					
					top.popJobFileout(getCellValue(g_01,aSelRow[0],'job_id'),'','',cmd_node,cmd_path,cmd);
				});
				
// 				var user_cd = getCellValue(g_01,aSelRow[0],'user_cd');
// 				var user_cd_1 = getCellValue(g_01,aSelRow[0],'user_cd_1');
// 				var user_cd_2 = getCellValue(g_01,aSelRow[0],'user_cd_2');
// 				var user_cd_3 = getCellValue(g_01,aSelRow[0],'user_cd_3');
// 				var job_work_user_cd = getCellValue(g_01,aSelRow[0],'job_work_user_cd');
// 				var job_work_user_cd_1 = getCellValue(g_01,aSelRow[0],'job_work_user_cd_1');
// 				var job_work_user_cd_2 = getCellValue(g_01,aSelRow[0],'job_work_user_cd_2');
// 				var job_work_user_cd_3 = getCellValue(g_01,aSelRow[0],'job_work_user_cd_3');
				
				var group_cd 			= getCellValue(g_01,aSelRow[0],'group_cd');
				<%
// 					if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 && '"+SS_USER_CD+"'!=job_work_user_cd && '"+SS_USER_CD+"'!=job_work_user_cd_1 && '"+SS_USER_CD+"'!=job_work_user_cd_2 && '"+SS_USER_CD+"'!=job_work_user_cd_3 ) $('#contextMenu_01_02').addClass('ui-state-disabled').unbind('click');");
					if( !"99".equals(SS_USER_GB) ) out.println("if( '"+SS_GROUP_CD+"'!=group_cd ) $('#contextMenu_01_02').addClass('ui-state-disabled').unbind('click');");
				%>
				
			}else{
				$('#contextMenu_01_01,#contextMenu_01_02').addClass('ui-state-disabled').unbind('click');
				
			}
			
			$( "#ly_ContextMenu_02" ).hide();
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		<%}%>
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_03_del' title='제외' style='height:15px;display:none;' ></a>";
		icons += "</div>";
		$('#t_03').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_03_add' title='추가' style='height:15px;display:none;' ></a>";
		icons += "</div>";
		$('#t_03').append(icons);
		
		$('#icon_03_add').button({icons:{primary:'ui-icon-plus'},text:false}).click(function(e){
			var job_id=$('#t_02').data('job_id');
			
			if(job_id==null){
				g_03_ins.grid_idx++;
				//입력값 자동으로 대문자로 변경 ime_disabled → ime_disabled_u )
				var row = {
						in_job_id_nm:"<div class='gridInput_area' ><input type='text' id='in_job_id"+g_03_ins.grid_idx+"' name='in_job_id' class='ime_disabled_u' style='width:100%;'></div>"
						,in_opt_nm:"<div class='gridInput_area' ><select id='in_opt"+g_03_ins.grid_idx+"' name='in_opt' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.IN_OPT").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.IN_OPT."+aGb[i])+"</option>");}%></select></div>"
						,in_ret_nm:"<div class='gridInput_area' ><select id='in_ret"+g_03_ins.grid_idx+"' name='in_ret' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.IN_RET").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.IN_RET."+aGb[i])+"</option>");}%></select></div>"
						,grid_idx:g_03_ins.grid_idx
				};
				
				addGridRow(g_03_ins,row);
				
				$("#in_job_id"+g_03_ins.grid_idx).addClass('cl_ins');
				$("#in_opt"+g_03_ins.grid_idx).addClass('cl_ins');
				$("#in_ret"+g_03_ins.grid_idx).addClass('cl_ins');
				
				$('#in_job_id'+g_03_ins.grid_idx).unbind('keypress').keypress(function(e){
					if(e.keyCode==13 && trim($(this).val())!=''){
						getAutoDefJobList(this);
					}
				});
			}else{
				g_03.grid_idx++;
				
				var row = { 
						in_job_id_nm:"<div class='gridInput_area' ><input type='text' id='"+job_id+"__in_job_id"+g_03.grid_idx+"' name='"+job_id+"__in_job_id' class='ime_disabled_u' style='width:100%;'></div>"
						,in_opt_nm:"<div class='gridInput_area' ><select id='"+job_id+"__in_opt"+g_03.grid_idx+"' name='"+job_id+"__in_opt' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.IN_OPT").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.IN_OPT."+aGb[i])+"</option>");}%></select></div>"
						,in_ret_nm:"<div class='gridInput_area' ><select id='"+job_id+"__in_ret"+g_03.grid_idx+"' name='"+job_id+"__in_ret' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.IN_RET").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.IN_RET."+aGb[i])+"</option>");}%></select></div>"
						,grid_idx:g_03.grid_idx
				};
				
				addGridRow(g_03,row);
				
				$('#'+job_id+'__in_job_id'+g_03.grid_idx).unbind('keypress').keypress(function(e){
					if(e.keyCode==13 && trim($(this).val())!=''){
						getAutoDefJobList(this);
					}
				});
			}
			
			initIme();
		});
		$('#icon_03_del').button({icons:{primary:'ui-icon-minus'},text:false}).click(function(e){
			var job_id=$('#t_02').data('job_id');
			
			var grid_idxs = [];
			if(job_id==null){
				var aSelRow = $('#'+g_03_ins.id).data('grid').getSelectedRows();
				for(var i=0;i<aSelRow.length;i++){
					grid_idxs.push(getCellValue(g_03_ins,aSelRow[i],'grid_idx'));
				}
				for(var i=0;i<grid_idxs.length;i++){
					delGridRowNoInvGridIdx(g_03_ins,grid_idxs[i]);
				}
			}else{
				var aSelRow = $('#'+g_03.id).data('grid').getSelectedRows();
				for(var i=0;i<aSelRow.length;i++){
					grid_idxs.push(getCellValue(g_03,aSelRow[i],'grid_idx'));
				}
				for(var i=0;i<grid_idxs.length;i++){
					delGridRowNoInvGridIdx(g_03,grid_idxs[i]);
				}
			}
			
		});
		
		$( "#btn_import_pop" ).button().unbind('click').click(function(){
			var gridObj_s = {
				id : "g_import"
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'file_excel',id:'file_excel',name:'Excel',width:380,headerCssClass:'cellCenter',cssClass:'cellLeft'}
					   	
					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				]
				,rows:[]
			};
			
			viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);    
			
			var rowsObj = new Array();
			rowsObj.push({
				grid_idx:0
				
				,file_excel:"<div class='gridInput_area' ><input type='file' id='file_excel' name='file_excel' style='width:100%;'  /></div>"
			});
			//rowsObj.push({
			//	grid_idx:1
				
			//	,file_excel:"* 순서 : 스키마 | 테이블 | 대상스키마 | 대상테이블 | 컬럼 | 대상컬럼"
			//});
			gridObj_s.rows = rowsObj;
			setGridRows(gridObj_s);
			
			initIme();
			
			dlPop01('dl_import','Excel Import',400,150,false);
			
			$( "#btn_excel_sample" ).button().unbind('click').click(function(){
				var f = document.f_import;
				
				f.target = "_blank";
				f.action = "<%=sContextPath %>/works.do?c=c1101_excel_sample"; 
				f.submit();
			});	
			
			$( "#btn_import" ).show().button().unbind('click').click(function(){
				if( !("xls" == getFileKb($('#file_excel').val()) || "xlsx" == getFileKb($('#file_excel').val())) ){
					alert("["+getFileKb($('#file_excel').val())+"] <%=CommonUtil.getMessage("ERROR.21") %>");
					return false;
				}
				
				var f = document.f_import;
				
				try{viewProgBar(true);}catch(e){}
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=c1101_excel_import"; 
				f.submit();
			});
		});
		
		$( "#btn_del" ).button().unbind('click').click(function(){
			if($("[name='job_id']:enabled").length<1){
				alert("<%=CommonUtil.getMessage("ERROR.16") %>");
				return false;
			}
			
			if(confirm('해당 작업을 <%=CommonUtil.getMessage("DEBUG.07") %>')) goPrc('del');
		});
		
		//수정결재요청
		$( "#btn_report_pop" ).button().unbind('click').click(function(){
			var len = $('#'+g_01.id).data('dataView').getLength(); 
			var udt_job_id = '';
			
			for(var i=0;i<len;i++){
				udt_job_id = getCellValue(g_01, i, 'udt_job_id');
				if(udt_job_id == '' || udt_job_id == null || udt_job_id == 'undefined'){
					alert('수정내용이 있는 작업만 결재요청 진행 가능합니다.');
					return false; 
				}				
			}
			popDocWrite('03', '작업요청서(수정)'); 
		});	
		
		$( "#btn_ins,#btn_udt" ).button().unbind('click').click(function(){
			
			var is_job_id_chk = false;
			
			if($(this).attr('id')=='btn_ins'){
				if(!isJobId($('#i_job_id').val())){
					try{viewProgBar(false);}catch(e){}
					alert('<%=CommonUtil.getMessage("ERROR.28") %>');
					$('#i_job_id').focus();
					return false;
				}
				
			}
			
			if($("[name='job_id']:enabled").length<1){
				try{viewProgBar(false);}catch(e){}
				alert("<%=CommonUtil.getMessage("ERROR.16") %>");
				return false;
			}
			
			var bErr = false;
			$("[name='job_id']:enabled").each(function(i){
				
				if( isNullInput($("[name='job_nm']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[작업명]","") %>') ){
					bErr = true;
					return false;
				}else if( isNullInput($("[name='job_work']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[업무그룹]","") %>') ){
					bErr = true;
					return false;
				}else if( isNullInput($("[name='job_grp']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[작업그룹]","") %>') ){
					bErr = true;
					return false;
				}else if( isNullInput($("[name='job_gb']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[작업구분]","") %>') ){
					bErr = true;
					return false;
				}else if( isNullInput($("[name='cmd_node']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[작업서버]","") %>') ){
					bErr = true;
					return false;
				}else if( isNullInput($("[name='group_nm']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[그룹]","") %>') ){
					bErr = true;
					return false;
				}
				
				<%if("IPL".equals(s_job_kind) ){ %> 
// 					IPL_서버 작업ID 포맷체크  
					if(!$('input[name=job_id]:enabled').val().startsWith('I_' + $('[name=cmd_node]:enabled').eq(i).val().toUpperCase() + '_')) { 
						is_job_id_chk = true;
					}
				
					if(is_job_id_chk) {
						alert('작업ID가 [작업그룹_작업서버] 형식으로 되어있지 않습니다.'); 
						bErr = true;
						return false;
					}
				<%} %>
				
				if(!isJobGrp($("[name='job_grp']:enabled").eq(i).val())){
					alert('<%=CommonUtil.getMessage("ERROR.40") %>');
					$("[name='job_grp']:enabled").eq(i).focus();
					bErr = true;
					return false;
				}
				
				if(g_01.job_kind=="IPL" 
						//|| g_01.job_kind=="CHK_C"
						){
// 					if(trim($("[name='sched_ymd']:enabled").eq(i).val())!='' || $("[name='cal_cd']:enabled").eq(i).val()!='ETC'){
					if(trim($("[name='sched_ymd']:enabled").eq(i).val())!=''){
						alert("해당 카테고리의 작업은 스케줄을 입력할수 없습니다.");
						bErr = true;
						return false;
					}
				}
				
				if(g_01.job_kind=="CHK_C" || g_01.job_kind=="CHK_N" || g_01.job_kind=="CHK_L"){
					if( $("[name='in_job_id']:enabled").length>0 ){
						alert("해당 카테고리의 작업은 선행작업을 입력할수 없습니다.");
						bErr = true;
						return false;
					}
				}
				
				if(g_01.job_kind=="CHK_C" || g_01.job_kind=="CHK_N"){
					if(trim($("[name='cyclic_yn']:enabled").eq(i).val())=='Y'){
						//alert("해당 카테고리의 작업은 Cyclic을 입력할수 없습니다.");
						//bErr = true;
						//return false;
					}
				}
				
				/*
				if(g_01.job_kind=="CHK_C"){
					if($("[name='sched_time_h']:enabled").eq(i).val()!=''
						|| $("[name='sched_time_m']:enabled").eq(i).val()!=''){
						alert("해당 카테고리의 작업은 시작시간을 입력할수 없습니다.");
						bErr = true;
						return false;
					}
					if($("[name='sched_time_to_h']:enabled").eq(i).val()!=''
						|| $("[name='sched_time_to_m']:enabled").eq(i).val()!=''){
						alert("해당 카테고리의 작업은 시작제한시간을 입력할수 없습니다.");
						bErr = true;
						return false;
					}
				}
				*/
				//일상점검 비정기작업 시작시간 검증 제거 2023.04.25 이상훈
				// 이전비교 비정기작업 시작시간 검증 제거 추가 2023.06.11 강명준 
				//if(g_01.job_kind=="CHK_N" || (g_01.job_kind=="CHK_L" && $("[name='cal_cd']:enabled").eq(i).val()!='ETC')){
				if((g_01.job_kind=="CHK_N" || g_01.job_kind=="CHK_L") && $("[name='cal_cd']:enabled").eq(i).val()!='ETC'){
					if( isNullInput($("[name='sched_time_h']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시작시간]","") %>') ){
						bErr = true;
						return false;
					}
				}
				
				if($("[name='job_gb']:enabled").eq(i).val()!='DU'){
					
					if($("[name='job_gb']:enabled").eq(i).val()!='WA'){
						if( isNullInput($("[name='cmd_owner']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[실행계정]","") %>') ){
							bErr = true;
							return false;
						}
						if( isNullInput($("[name='cmd']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[실행명령어]","") %>') ){
							bErr = true;
							return false;
						}
						
						var sTmp = trim($("[name='cmd_path']:enabled").eq(i).val());
						if(sTmp.length>0){
							sTmp = sTmp.substring(sTmp.length-1);
							//alert(sTmp);
							if(sTmp!='/' && sTmp!='\\'){
								alert("<%=CommonUtil.getMessage("ERROR.39") %>");
								
								bErr = true;
								return false;
							}
						}
					}
					
				}
				
				if($("[name='cyclic_yn']:enabled").eq(i).val()=='Y'){
					if( isNullInput($("[name='cyclic_min']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Cyclic(분)]","") %>') ){
						bErr = true;
						return false;
					}else{
						if(parseInt($("[name='cyclic_min']:enabled").eq(i).val(),10)<1){
							alert('<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Cyclic(분)]","") %>');
							$("[name='cyclic_min']:enabled").eq(i).focus();
							bErr = true;
							return false;
						}
					}
					if( isNullInput($("[name='cyclic_cnt']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Cyclic(횟수)]","") %>') ){
						bErr = true;
						return false;
					}else{
						if(parseInt($("[name='cyclic_cnt']:enabled").eq(i).val(),10)<1){
							alert('<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Cyclic(횟수)]","") %>');
							$("[name='cyclic_cnt']:enabled").eq(i).focus();
							bErr = true;
							return false;
						}
					}
				}
				
				if($("[name='sched_time_h']:enabled").eq(i).val()!='' || $("[name='sched_time_m']:enabled").eq(i).val()!='' ){
					if( isNullInput($("[name='sched_time_h']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시작시간]","") %>') ){
						bErr = true;
						return false;
					}
					if( isNullInput($("[name='sched_time_m']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시작시간]","") %>') ){
						bErr = true;
						return false;
					}
					
				}
				if($("[name='sched_time_to_h']:enabled").eq(i).val()!='' || $("[name='sched_time_to_m']:enabled").eq(i).val()!='' ){
					if( isNullInput($("[name='sched_time_to_h']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시작제한시간]","") %>') ){
						bErr = true;
						return false;
					}
					if( isNullInput($("[name='sched_time_to_m']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시작제한시간]","") %>') ){
						bErr = true;
						return false;
					}
					
				}
				if($("[name='crs_time_h']:enabled").eq(i).val()!='' || $("[name='crs_time_m']:enabled").eq(i).val()!='' ){
					if( isNullInput($("[name='crs_time_h']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시작한계시간]","") %>') ){
						bErr = true;
						return false;
					}
					if( isNullInput($("[name='crs_time_m']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시작한계시간]","") %>') ){
						bErr = true;
						return false;
					}
					
				}
				if($("[name='cri_time_h']:enabled").eq(i).val()!='' || $("[name='cri_time_m']:enabled").eq(i).val()!='' ){
					if( isNullInput($("[name='cri_time_h']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[종료한계시간]","") %>') ){
						bErr = true;
						return false;
					}
					if( isNullInput($("[name='cri_time_m']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[종료한계시간]","") %>') ){
						bErr = true;
						return false;
					}
					
				}
				$("[name='max_time_sec']:enabled").eq(i).val('');
				if($("[name='max_time_h']:enabled").eq(i).val()!='' || $("[name='max_time_m']:enabled").eq(i).val()!='' || $("[name='max_time_s']:enabled").eq(i).val()!='' ){
					if( isNullInput($("[name='max_time_h']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[수행한계시간]","") %>') ){
						bErr = true;
						return false;
					}
					if( isNullInput($("[name='max_time_m']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[수행한계시간]","") %>') ){
						bErr = true;
						return false;
					}
					if( isNullInput($("[name='max_time_s']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[수행한계시간]","") %>') ){
						bErr = true;
						return false;
					}
					var iTmp = parseInt($("[name='max_time_s']:enabled").eq(i).val(),10);
					iTmp += (parseInt($("[name='max_time_m']:enabled").eq(i).val(),10)*60);
					iTmp += (parseInt($("[name='max_time_h']:enabled").eq(i).val(),10)*60*60);
					if(iTmp>0) $("[name='max_time_sec']:enabled").eq(i).val(iTmp);
				}
				
				if(g_01.job_kind=="IPL" || g_01.job_kind=="IPL_D" || g_01.job_kind=="DR"){
					if( trim($("[name='max_wait']:enabled").eq(i).val())=='' ){
						$("[name='max_wait']:enabled").eq(i).val('1');
					}
				}
				<%if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(s_job_kind) ){%>
				if( ($("[name='ctm_data_center_nm']:enabled").eq(i).val()!='' && $("[name='ctm_cond']:enabled").eq(i).val()=='') 
						|| ($("[name='ctm_data_center_nm']:enabled").eq(i).val()=='' && $("[name='ctm_cond']:enabled").eq(i).val()!='') 
				){
					if( isNullInput($("[name='ctm_data_center_nm']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[CTM-DataCenter]","") %>') ){
						bErr = true;
						return false;
					}
					if( isNullInput($("[name='ctm_cond']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[ctm_cond]","") %>') ){
						bErr = true;
						return false;
					}
				} else if ( $("[name='ctm_data_center_nm']:enabled").eq(i).val()!='' && $("[name='ctm_cond']:enabled").eq(i).val()!='' ) {
					let ctm_data_center_nm = $("[name='ctm_data_center_nm']:enabled").eq(i).val();
					let ctm_cond = $("[name='ctm_cond']:enabled").eq(i).val();
					$("[name='ctm_cond_nm']:enabled").eq(i).val(ctm_data_center_nm + "," + ctm_cond);
				}
				<%}%>
				
				
			});
			
			if(!bErr){
				if($(this).attr('id')=='btn_ins') goPrc('ins');
				else goPrc('udt');
			}else{
				try{viewProgBar(false);}catch(e){}
				initExcelJob();
			}
		});
		
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			var aSelRow = new Array;
			aSelRow = $('#'+g_01.id).data('grid').getSelectedRows();
			g_01.selectedIdx = -1;
			setGridSelectedRow(g_01,aSelRow[0]);
			
			$( "#btn_report_pop" ).show(); 
		});
		
		$('#i_cmd').unbind('keypress').keypress(function(e){
			if(e.keyCode==13 && $('#i_cmd_node').val()!='' ){
				var sCmd = trim($(this).val());
				if(sCmd.length>3 && sCmd.substring(0,3)=='KM-' && trim(sCmd.substring(3,4))!=''){
					getAutoKMList(this,sCmd.substring(3),$('#i_cmd_node').val());
				}
			}
		});
		
		$("textarea").unbind('contextmenu').contextmenu(function(e) {
			e.preventDefault();
			
			var obj = this;
			$('#contextMenu_02_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				if($(obj).hasClass('textarea_org')){
					$('#ly_cmd_param').parent().parent().hide();
					$('#ly_job_desc').parent().parent().hide();
					$('#ly_err_desc').parent().parent().hide();
					$('#ly_g_03').hide();
					
					$('#ly_'+$(obj).attr('name')).parent().parent().show();
					$(obj).removeClass('textarea_org').addClass('textarea_max');
					
				}else{
					$('#ly_cmd_param').parent().parent().show();
					$('#ly_job_desc').parent().parent().show();
					$('#ly_err_desc').parent().parent().show();
					$('#ly_g_03').show();
					$(obj).removeClass('textarea_max').addClass('textarea_org');
				}
				
				//resetFocusDocumentTextSelection(obj);
			});
		
			$( "#ly_ContextMenu_01" ).hide();
			$( "#ly_ContextMenu_02" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
			
		});
		
		$('select[name$=ctm_data_center_nm]').live('change', function() {
			if( $(this).val() == '' ) {
				$("[name='ctm_cond']:enabled").eq(0).val('');
			} else {
				var job_id = $("[name='job_id']:enabled").eq(0).val();
				$("[name='ctm_cond']:enabled").eq(0).val('EZRA_' + job_id + cond_post_fix);
			}
			
		});
		
		//ctm 선행으로 추가
		$('select[name$=in_ret]').live('change', function() {
			let this_name	= $(this).attr("name");
			
			let this_id		= '';
			let this_idx	= '';
			let job_id		= '';
			let in_opt 		= '';
			let in_ret 		= '';
			
			this_id		= $(this).attr("id");
			this_idx	= this_id.charAt(this_id.length-1);
			job_id		= this_id.replace('in_ret' + this_idx, '');
			in_opt 		= $('#'+job_id+'in_opt'+this_idx).val();
			in_ret 		= $('#'+job_id+'in_ret'+this_idx).val();
			
			let cellVal		= '';
			let cellVal2	= '';
			if($(this).val() == 'C') {
				cellVal	= "<div class='gridInput_area' >";
				cellVal	+= "<select id='"+job_id+"in_data_center"+this_idx+"' name='__in_data_center' style='width:25%;' class='cl_ins'>";
				cellVal += "<option value=''>--</option>";
				cellVal += "<%aGb = CommonUtil.getMessage("CTM.DATA_CENTER").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("CTM.DATA_CENTER.NM").split(",")[i]+"</option>");}%>";
				cellVal += "</select>";
				cellVal += "<input type='text' id='"+job_id+"in_job_ctm"+this_idx+"' name='__in_job_ctm' class='ime_disabled_u' style='width:75%;'>";
				cellVal += "<input type='hidden' id='"+job_id+"in_job_id"+this_idx+"' name='"+job_id+"in_job_id'>";
				cellVal += "</div>";
				
				cellVal2 = "<a href='#' id='"+job_id+"ctm_search"+this_idx+"' name='ctm_search' title='Search' ></a>";
			} else {
				cellVal = "<div class='gridInput_area' >";
				cellVal += "<input type='text' id='"+job_id+"in_job_id"+this_idx+"' name='"+job_id+"in_job_id' class='ime_disabled_u' style='width:100%;'>";
				cellVal += "</div>";
			}
			
			if(job_id == '') {
				setCellValue(g_03_ins,this_idx-1,'in_job_id_nm', cellVal);
				setCellValue(g_03_ins,this_idx-1,'ctm_search', cellVal2);
				setCellValueRowEnd(g_03_ins,this_idx-1);
// 				$('#in_opt'+this_idx).val(in_opt);
// 				$('#in_ret'+this_idx).val(in_ret);
			} else {
				setCellValue(g_03,this_idx-1,'in_job_id_nm', cellVal);
				setCellValue(g_03,this_idx-1,'ctm_search', cellVal2);
				setCellValueRowEnd(g_03,this_idx-1);
			}
			$('#'+job_id+'in_opt'+this_idx).val(in_opt);
			$('#'+job_id+'in_ret'+this_idx).val(in_ret);
			
			initIme();
			
			
			$('a[name=ctm_search]').button({icons:{primary:'ui-icon-search'},text:false}).unbind('click').click(function(e){
				
				dlClose('dl_ctm_search');
				$("#s_data_center").val('');
				$("#sl_job_id").val('');
				
				let search_id	= '';
				let search_idx	= '';
				let ctm_job_id	= '';
				
				search_id	= $(this).attr("id");
				search_idx	= search_id.charAt(search_id.length-1);
				ctm_job_id	= search_id.replace('ctm_search' + search_idx, '');
				
				var gridObj_ctm = {
					id : "g_ctm_search"
					,colModel:[
						{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'ctm_job_name',width:380,headerCssClass:'cellCenter',cssClass:'cellLeft'}
						   	
						,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					]
					,rows:[]
				};
					
				viewGrid_1(gridObj_ctm,'ly_'+gridObj_ctm.id);    
				
				dlPop01('dl_ctm_search','CTM 정기작업',400,500,false);
				
				$('#ctm_icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).unbind('click').click(function(e){
					if($("#s_data_center").val() == '') {
						alert("DATA_CENTER를 선택하세요.");
						return;
					}
					getCtmJobList();
				});
				
				$( "#btn_ctm_ins" ).show().button().unbind('click').click(function(){
					
					var aSelRow = new Array;
					aSelRow = $('#'+gridObj_ctm.id).data('grid').getSelectedRows();
					
					if(aSelRow.length == 1) {
						$('#'+ctm_job_id+'in_data_center'+search_idx).val($("#s_data_center").val());
						
						var job_name_cond = getCellValue(gridObj_ctm, aSelRow[0], 'job_id') + cond_post_fix;
						$('#'+ctm_job_id+'in_job_ctm'+search_idx).val(job_name_cond);
						
						$('#' + ctm_job_id + 'in_job_id' + search_idx).val($("#s_data_center").val() + ',' + job_name_cond);
						
						dlClose('dl_ctm_search');
					} else {
						alert('하나를 선택해주세요.');
						return;
					}
				});
			});
			
		});
		
		$('input[name$=__in_job_ctm]').live('keyup', function() {
			let this_id		= '';
			let this_idx	= '';
			let job_id		= '';
			let data_center	= '';
			
			this_id		= $(this).attr("id");
			this_idx	= this_id.charAt(this_id.length-1);
			job_id		= this_id.replace('in_job_ctm' + this_idx, '');
			data_center = $('#' + job_id + 'in_data_center' + this_idx).val();
			
			if(data_center != '' && $(this).val() != '') {
				$('#' + job_id + 'in_job_id' + this_idx).val(data_center + ',' + $(this).val());
			} else {
				$('#' + job_id + 'in_job_id' + this_idx).val('');
			}
		});
		
		$('select[name$=__in_data_center]').live('change', function() {
			let this_id		= '';
			let this_idx	= '';
			let job_id		= '';
			let job_ctm		= '';
			
			this_id		= $(this).attr("id");
			this_idx	= this_id.charAt(this_id.length-1);
			job_id		= this_id.replace('in_data_center' + this_idx, '');
			job_ctm		= $('#' + job_id + 'in_job_ctm' + this_idx).val();
				
			if(job_ctm != '' && $(this).val() != '') {
				$('#' + job_id + 'in_job_id' + this_idx).val($(this).val() + ',' + job_ctm);
			} else {
				$('#' + job_id + 'in_job_id' + this_idx).val('');
			}
		});
		
		$( "#btn_pop_server" ).button().unbind('click').click(function(){
			top.popServerW("<%=s_job_kind%>");
		});
		
		// IPL서버 작업_ID 자동포맷
		<%if("IPL".equals(s_job_kind) ){ %>
			$(document).on('propertychange change keyup paste input', '#i_job_id, input[id^=job_id]', function(e){ 
				// job_id 변경 
// 				jobIdDefine();     
			});
			
			$(document).on('change', '#i_cmd_node, select[id^=cmd_node]', function(e){
				// job_id 변경
				jobIdDefine();  
			});
		<%} %>
		
		getDefJobList();
	});
	
	
	function clearModify(){
		var idx = g_01.udtIdx;
		if(idx>-1){
			g_01.rows[idx] = $.extend(true,{},g_01.udt_row_org);
			setGridRow(g_01,idx,g_01.rows[idx]);
			
			g_01.udtIdx = -1;
			g_01.udt_row_org = {};
			
		}
		
		$('#icon_03_del,#icon_03_add').hide();
		$( "#btn_cancel,#btn_udt,#btn_del" ).hide();
		
		$('.cl_ins').prop('disabled',false);
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		
		var ss_user_cd 	= '<%=SS_USER_CD%>';
		var ss_user_gb 	= '<%=SS_USER_GB%>';
		
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
<%-- 		f.action = "<%=sContextPath %>/works.do?c=c1101_p&win_gb=M&flag="+flag; --%>
		f.action = "<%=sContextPath %>/works.do?c=c1101_p&win_gb=M&flag="+flag+"&ss_user_cd="+ss_user_cd+"&ss_user_gb="+ss_user_gb;   
		f.submit();
	}
	
	function initG03(){
		g_03.rows.length = 0;
		g_03.grid_idx = 0;
		clearGridSelected(g_03);
		setGridRows(g_03); 
	}
	
	function viewG03(job_id,gb){
		$('#g_03_ins').hide();
		initG03();
		var g_rows = $('#ly_g_03').data('g_rows'+job_id);
		copyArrObjs(g_rows,g_03.rows);
		for(var i=0;i<g_03.rows.length;i++){
			g_03.grid_idx++;
			g_03.rows[i].grid_idx = g_03.grid_idx;
		}   
		setGridRows(g_03); 
		$('#g_03').show();
		
		try{ 
			setDiffTitle(g_01.rows[g_01.selectedIdx],mCurJob.get(job_id), $('#ly_g_03').data('g_rows'+job_id),mCurJobLk.get(job_id),gb); 
			
// 			if($('#doc_job_cd').val()!=''){
// 				setDiffTitle(g_01.rows[g_01.selectedIdx],mCurJob.get(job_id), $('#ly_g_03').data('g_rows'+job_id),mCurJobLk.get(job_id));
// 			}
		}catch(e){}
	}
	
	function initG01(){
		aJob.length = 0;
		g_01.rows.length = 0;
		g_01.grid_idx = 0;
		g_01.udt_row_org = {};
		g_01.udtIdx = -1;
		clearGridSelected(g_01);
		setGridRows(g_01);
		$($('#'+g_01.id).data('grid').getContainerNode()).off();
		
		$.each($('#ly_g_03').data(), function (i) {
			$('#ly_g_03').removeData(i);
		});
	}
	
	function delSearchJob(job_id){
		var aReJob = [];
		var s_job_ids = $('#s_job_ids').val();
		if(s_job_ids != ''){
			var aTmp = s_job_ids.split('\n');
			for(var i=0;i<aTmp.length;i++){
				var _job_id = aTmp[i].trim();
				if(_job_id!=job_id){
					aReJob.push(_job_id);
				}
			}
		}
		$('#s_job_ids').val(aReJob.join('\n'));
	}
	
	function getInsDefJob(job_id){
		$('#s_job_ids').val($('#s_job_ids').val()+'\n'+job_id);
		getDefJob('ins',job_id); 
	}
	
	function getUdtDefJob(job_id,udt_job_id){ 
		getDefJob('udt',job_id,'',udt_job_id);  
	}
	
	function getDelDefJob(job_id){
		delSearchJob(job_id);
		
		$('#ly_g_03').data('g_rows'+job_id,null);
		
		delGridRow(g_01,g_01.udtIdx);
		g_01.udtIdx = -1;
		g_01.udt_row_org = {};
		
		$('#icon_03_del,#icon_03_add').hide();
		$( "#btn_cancel,#btn_udt,#btn_del" ).hide();
		
		$('.cl_ins').prop('disabled',false);
		$( "#i_job_id" ).focus();
	}
	
	function getDefJobExcelList(job_ids) {
		
		$('#s_job_ids').val($('#s_job_ids').val()+'\n'+job_ids);
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobList';
		
		if(job_ids == '') {return;}
// 		if($('#s_job_ids').val().replace('\n', '') == '') {return;}
		
		var xhr = new XHRHandler( url, f_s
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
						//alert('접속에러');
						return false;
					}
					if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
						goCommonError('<%=sContextPath %>','_self',$(xmlDoc).find('msg_code').text());
						return false;
					}
					$(xmlDoc).find('doc').each(function(){
						
						var items = $(this).find('items');
						
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
							try{viewProgBar(false);}catch(e){}
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
							g_01.rows = rowsObj;
							setGridRows(g_01);
							//컬럼 자동 조정 기능  
							$('body').resizeAllColumns();    
							
							$($('#'+g_01.id).data('grid').getContainerNode()).off();
							
							$('.cl_ins').focusin(function(e){
								clearGridSelected(g_01);
								
								initG03();
								$('#g_03').hide();
								
								$('#t_02 span').html(s_t_02);
								$('#t_02').data('job_id',null);
								
								$('#cmd_param,#job_desc,#err_desc').hide().prop('disabled',true);
								$('#i_cmd_param,#i_job_desc,#i_err_desc').show();
								$('#g_03_ins').show();
								
								$('#icon_03_del,#icon_03_add').show();
								$( "#btn_ins,#btn_import_pop" ).show();
								
								initIme();
							});
							getDefJobLkExcelList();
// 							getDefJobLkList(gb,job_id,doc_etc_1,udt_job_id);
							
							//수정중인 작업들로만 구성되었을때 결재요청 버튼 표시 
// 							if(udt_job_chk_Y == 'Y' && udt_job_chk_N == '') $( "#btn_report_pop" ).show();
						}
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDefJobLkExcelList(){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobLkList';
		
		var xhr = new XHRHandler( url, f_s
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
						//alert('접속에러');
						return false;
					}
					if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
						goCommonError('<%=sContextPath %>','_self',$(xmlDoc).find('msg_code').text());
						return false;
					}
					$(xmlDoc).find('doc').each(function(){
						
						var items = $(this).find('items');
						
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
						}
						
						$('#s_job_ids').val($('#s_job_ids').val().trim().replace(/'/g, ""));
						
						var aTmp = $('#s_job_ids').val().split('\n');
						for(var i=0;i<aTmp.length;i++){
							var rowsJobObj = new Array();
							var _job_id = aTmp[i].trim();
							if(_job_id == '') continue;
							$('#ly_g_03').data('g_rows'+_job_id,rowsJobObj);
						}
						
						let job_id1 = "";
						var rowsJobObj = new Array();
						$.each(rowsObj, function(_key, _value) {
							let job_id2 = _value.job_id;
							
							if(_key == 0) { 
								job_id1 = job_id2;
							}
							
							if(job_id1 != job_id2) {
								let rowsJobObjCopy = rowsJobObj.slice(0);
		 						$('#ly_g_03').data('g_rows'+job_id1,rowsJobObjCopy);
								job_id1 = job_id2;
								rowsJobObj.length = 0;
							}
							
							rowsJobObj.push(_value);
						});
						
						$('#ly_g_03').data('g_rows'+job_id1,rowsJobObj);
					});
					
					try{viewProgBar(false);}catch(e){}
					
				}
		, null );
		
		xhr.sendRequest();
	}
	
	var aJob = [];
	var aUdtJob = [];
	function getDefJobList(){
		try{viewProgBar(true);}catch(e){}
		initExcelJob();
		
		initG01();
		initG03();
		
		$('#g_03').hide();
		$('#g_03_ins').show();
		
		var doc_etc_1 = $('#s_doc_etc_1').val();
		var s_job_ids = $('#s_job_ids').val();
		var s_udt_job_ids = $('#s_udt_job_ids').val();
		if(s_job_ids != ''){
			var aTmp = s_job_ids.split('\n');
			var aTmpUdt = s_udt_job_ids.split('\n');
			for(var i=0;i<aTmp.length;i++){
				var job_id = aTmp[i].trim();
				var udt_job_id = aTmpUdt[i]; 
				if(job_id!=''){
					aJob.push(job_id);
					aUdtJob.push(udt_job_id);
				}
			}
		}

		if(aJob.length>0){
			getDefJob('init',aJob[0],doc_etc_1,aUdtJob[0]); 
		}else{
			$( "#i_job_id" ).focus();
			try{viewProgBar(false);}catch(e){}
		}
	}
	
	function getDefJob(gb,job_id,doc_etc_1,udt_job_id){
		
		var url           = '';
		var compare_yn    = '<%=compare_yn%>';
		var doc_state     = '<%=doc_state%>';
		var doc_cd     	  = '<%=doc_cd%>';
		var udt_job_chk_Y = '';
		var udt_job_chk_N = '';
		var ss_user_cd 	  = '<%=SS_USER_CD%>';
		var s_job_view 	  = '<%=s_job_view%>';
		
		//수정이력이 없는 작업
		if((!udt_job_id || udt_job_id == 'undefined') && compare_yn != 'Y'){
			udt_job_chk_N = 'N'
			url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobList&job_id='+encodeURIComponent(job_id)+'&s_doc_etc_1='+doc_etc_1+'&s_job_view='+s_job_view;
		}else if(doc_state != '02'){
			udt_job_chk_Y = 'Y'
			url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobUdt&job_id='+encodeURIComponent(job_id)+'&user_cd='+ss_user_cd+'&s_job_view='+s_job_view;
		//(완결)수정요청서 작업보기.
		}else{
			url = '<%=sContextPath %>/common.do?c=cData&itemGb=defDocJobUdt&job_id='+encodeURIComponent(job_id)+'&user_cd='+ss_user_cd+'&doc_cd='+doc_cd+'&s_job_view='+s_job_view;
		}
		
		var xhr = new XHRHandler( url, null
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
						//alert('접속에러');
						return false;
					}
					if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
						goCommonError('<%=sContextPath %>','_self',$(xmlDoc).find('msg_code').text());
						return false;
					}
					$(xmlDoc).find('doc').each(function(){
						
						var items = $(this).find('items');
						
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
							delSearchJob(job_id);
							
							if('init'==gb){
								aJob.splice(aJob.indexOf(job_id),1);
								aUdtJob.splice(aUdtJob.indexOf(udt_job_id),1);
								if(aJob.length>0){
									getDefJob(gb,aJob[0],doc_etc_1,aUdtJob[0]);
									return false;
								} 
							}
							
							try{viewProgBar(false);}catch(e){}
							
							if('udt'!=gb) $( "#i_job_id" ).focus();
							
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
							var jObj = rowsObj[0];
							
							if('udt'==gb){
								var idx = g_01.udtIdx;
								jObj.grid_idx = g_01.rows[idx].grid_idx;
								
								setGridRow(g_01,idx,jObj);
								g_01.udtIdx = -1;
								g_01.udt_row_org = {};
								
								$('#cmd_param,#job_desc,#err_desc').addClass('ime_readonly');
								
								$('#icon_03_del,#icon_03_add').hide();
								$( "#btn_cancel,#btn_udt,#btn_del" ).hide();
								
								$('.cl_ins').prop('disabled',false);
								
								initIme();
							}else{
								jObj.grid_idx = ++g_01.grid_idx;
								addGridRow(g_01,jObj);
							} 
							
							//컬럼 자동 조정 기능  
							$('body').resizeAllColumns();    
							$($('#'+g_01.id).data('grid').getContainerNode()).off(); 
							$('.cl_ins').focusin(function(e){
								clearGridSelected(g_01);
								
								initG03();
								$('#g_03').hide();
								
								$('#t_02 span').html(s_t_02);
								$('#t_02').data('job_id',null);
								
								$('#cmd_param,#job_desc,#err_desc').hide().prop('disabled',true);
								$('#i_cmd_param,#i_job_desc,#i_err_desc').show();
								$('#g_03_ins').show();
								
								$('#icon_03_del,#icon_03_add').show();
								$( "#btn_ins,#btn_import_pop" ).show();
								
								initIme();
							});
							
							getDefJobLkList(gb,job_id,doc_etc_1,udt_job_id);
							 
// 							if($('#doc_job_cd').val()!='') getCurDefJob(job_id,doc_etc_1);
							if(!udt_job_id || udt_job_id == 'undefined'){
								 
							}else{
								getCurDefJob(job_id,doc_etc_1);    
							}
							
							//수정중인 작업들로만 구성되었을때 결재요청 버튼 표시 
							if(udt_job_chk_Y == 'Y' && udt_job_chk_N == '') $( "#btn_report_pop" ).show();
						}
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDefJobLkList(gb,job_id,doc_etc_1,udt_job_id){
		
		var url = '';
		
		var compare_yn  = '<%=compare_yn%>';
		var doc_state   = '<%=doc_state%>';
		var doc_cd     	= '<%=doc_cd%>';
		var ss_user_cd 	= '<%=SS_USER_CD%>';
		var s_job_view 	= '<%=s_job_view%>';
		
		//수정이력이 없는 작업
		if((!udt_job_id || udt_job_id == 'undefined') && compare_yn != 'Y'){
			url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobLkList&s_job_id='+encodeURIComponent(job_id)+'&s_job_view='+s_job_view;
		}else if(doc_state != '02'){
			url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobUdtLk&job_id='+encodeURIComponent(job_id)+'&s_job_view='+s_job_view;
		//(완결)수정요청서 작업보기.
		}else{
			url = '<%=sContextPath %>/common.do?c=cData&itemGb=defDocJobUdtLk&job_id='+encodeURIComponent(job_id)+'&user_cd='+ss_user_cd+'&doc_cd='+doc_cd+'&s_job_view='+s_job_view;
		}
		
		var xhr = new XHRHandler( url, null
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
						//alert('접속에러');
						return false;
					}
					if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
						goCommonError('<%=sContextPath %>','_self',$(xmlDoc).find('msg_code').text());
						return false;
					}
					$(xmlDoc).find('doc').each(function(){
						
						var items = $(this).find('items');
						
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
						}
						
						$('#ly_g_03').data('g_rows'+job_id,rowsObj);
						
// 						if($('#doc_job_cd').val()!='') getCurDefJobLkList(job_id);
						if(!udt_job_id || udt_job_id == 'undefined'){
							
						}else{
							getCurDefJobLkList(job_id);  
						} 
						 
					});
					
					if('udt'==gb){
						viewG03(job_id,gb);
					}else{
						$( "#i_job_id" ).focus();
						setGridScrollRowToTop(g_01,$('#'+g_01.id).data('dataView').getLength()-1);
// 						viewG03(job_id);
					}
					
					if('init'==gb){
						aJob.splice(aJob.indexOf(job_id),1);
						aUdtJob.splice(aUdtJob.indexOf(udt_job_id),1);
						if(aJob.length>0){
							getDefJob(gb,aJob[0],doc_etc_1,aUdtJob[0]); 
						}else{
							try{viewProgBar(false);}catch(e){}
						}
					}else if('ins'==gb){
						if(aExcelJob.length>0){
							insExcelJob(aExcelJob[0]);
						}else{
							try{viewProgBar(false);}catch(e){}
						}
					}else{
						try{viewProgBar(false);}catch(e){}
					}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	var mCurJob = new Map();
	var mCurJobLk = new Map();
	function getCurDefJob(job_id){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobList&job_id='+job_id; 
		
		var xhr = new XHRHandler( url, null
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
						//alert('접속에러');
						return false;
					}
					if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
						goCommonError('<%=sContextPath %>','_self',$(xmlDoc).find('msg_code').text());
						return false;
					}
					$(xmlDoc).find('doc').each(function(){
						
						var items = $(this).find('items');
						
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							mCurJob.put(job_id,$.parseJSON($(this).find('json').text())[0]);
						}
						
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getCurDefJobLkList(job_id){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobLkList&s_job_id='+job_id;
		
		var xhr = new XHRHandler( url, null
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
						//alert('접속에러');
						return false;
					}
					if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
						goCommonError('<%=sContextPath %>','_self',$(xmlDoc).find('msg_code').text());
						return false;
					}
					$(xmlDoc).find('doc').each(function(){
						
						var items = $(this).find('items');
						
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
						}
						mCurJobLk.put(job_id,rowsObj);
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	
	function setDiffTitle(oJob,_oJob,oJobLk,_oJobLk,gb){ 
		
		$('.t_diff').removeClass('t_diff'); 
		
		var diff_cnt = 0;
		var job_id = '';
		
		var t = '';
		if(oJob!=null && _oJob!=null){
			$.each(oJob, function(k, v) {
				//타이틀 직전데이터 초기화			
				$('#t_'+k).poshytip('update', '');
				
				if(k == 'job_id') job_id = v;
				 
				$.each(_oJob, function(_k, _v) {  
					
					//직전데이터와 다르면 헤더 빨간색 + 마우스오버 툴팁 원장데이터 표시
					if(k==_k && v!=_v){ 
						if(_v !=null && _v.length>0){
							t = _v;
						}else{
							t = 'Value is Empty.';
						}  
						if(k!='grid_idx') {
	 						var asta = ""; 
	 						if($('#t_'+k).next().text() == '*') {
	 							asta = "<span style='color:red;'>*</span>";
	 						} 
							$('#t_'+k).addClass('t_diff');
							$('#t_'+k).attr('title', t);  
							$('#t_'+k).poshytip('update', t);
						}
						if (k !== 'grid_idx' && k !== 'dept_nm' && k !== 'doc_cd' && k !== 'cyclic_start_gb' && k !== 'doc_state_nm') {
				            diff_cnt++;
				        }
					}
 				});
			});
		}
		t = '';
		if(oJobLk!=null && _oJobLk!=null){
			if(oJobLk.length>0 && _oJobLk.length<1){
				t = 'Value is Empty.';
			}else if(_oJobLk.length>0){
				$.each(_oJobLk,function(idx,data){
					t += ( "<div style='float:left;width:270px;'>"+_oJobLk[idx].in_job_id+"</div> : "+_oJobLk[idx].in_opt_nm+", "+_oJobLk[idx].in_ret_nm+"<div style='clear:both;'/>" );
				});
				
				var _t = ''; 
				$.each(oJobLk,function(idx,data){
					_t += ( "<div style='float:left;width:270px;'>"+oJobLk[idx].in_job_id+"</div> : "+oJobLk[idx].in_opt_nm+", "+oJobLk[idx].in_ret_nm+"<div style='clear:both;'/>" );
				});
				if(t==_t) t='';
				if(t!='' && _oJobLk.length>10){
					t = "<div style='padding-right:10px;overflow-y:scroll;height:"+(10*15)+"px'>"+t+"</div>";
				}
			}
			if(t!=''){
				$('#t_lk').attr('title',t); 
				$('#t_lk').addClass('t_diff');
			}
		}
		
		console.log("diff_cnt : " + diff_cnt);   
		
		//수정데이터를 다시 원복하면 파란색으로 표시된 결재문구를 되돌림.
		if(gb == 'udt' && diff_cnt == 0 ) reset_udt_state(job_id);  
	}
	
	function reset_udt_state(job_id) {
	    var flag = 'reset_udt_state';

	    try { viewProgBar(true); } catch (e) {}

	    // AJAX 요청
	    $.ajax({
	        url: "<%=sContextPath %>/works.do", // 서버 URL
	        method: "POST",                    // 요청 방식
	        data: {
	            c: "c1101_p",                  // 요청 파라미터
	            win_gb: "M",
	            flag: flag,
	            job_id: job_id
	        },
	        success: function (response) {
	            try { viewProgBar(false); } catch (e) {}
	            console.log(response); // 서버 응답 확인
	        },
	        error: function (xhr, status, error) {
	            try { viewProgBar(false); } catch (e) {}
	            console.error(xhr.responseText);
	        }
	    });
	}
	
	function insBind(obj){
		var job_id = $('#t_02').data('job_id');
		var f = $(obj).data('f');
		if(f!=null && f.is(":visible") && !f.hasClass("ime_readonly")
			&& (f.attr('name')=='cmd'||f.attr('name')=='cmd_param'||f.attr('name')=='cmd_path'||f.attr('name')=='str_suc'||f.attr('name')=='str_err' 
				||f.attr('name')=='i_cmd'||f.attr('name')=='i_cmd_param'||f.attr('name')=='i_cmd_path'||f.attr('name')=='i_str_suc'||f.attr('name')=='i_str_err' )){
			f.insertAtCaret($(obj).text());
		}
		//if($('#cmd_param').is(":visible") && !$('#cmd_param').hasClass("ime_readonly")){
		//	$('#cmd_param').insertAtCaret($(obj).text());
		//}else if($('#i_cmd_param').is(":visible")){
		//	$('#i_cmd_param').insertAtCaret($(obj).text());
		//}
	}
	$("#btn_bind_v").poshytip({
		className: 'tip-yellowsimple'
		,bgImageFrameSize:12
		,showTimeout: 50
		,hideTimeout:100
		,liveEvents:true
		,allowTipHover: true
		,followCursor:false
		,showOn:'hover' // 'hover', 'focus', 'none'
		,alignTo: 'target' // 'cursor', 'target'
		,alignX: 'center' // 'right', 'center', 'left', 'inner-left', 'inner-right'
		,alignY:'top' //'bottom', 'center', 'top', 'inner-bottom', 'inner-top'
		,offsetY:5
	});
	
	$("#btn_bind_v_ctm").poshytip({
		className: 'tip-yellowsimple'
		,bgImageFrameSize:12
		,showTimeout: 50
		,hideTimeout:100
		,liveEvents:true
		,allowTipHover: true
		,followCursor:false
		,showOn:'hover' // 'hover', 'focus', 'none'
		,alignTo: 'target' // 'cursor', 'target'
		,alignX: 'center' // 'right', 'center', 'left', 'inner-left', 'inner-right'
		,alignY:'top' //'bottom', 'center', 'top', 'inner-bottom', 'inner-top'
		,offsetY:5
	});
	
	$(".t_diff").poshytip({
		className: 'tip-yellowsimple'
		,bgImageFrameSize:12
		,showTimeout: 50
		,hideTimeout:100
		,liveEvents:true
		,allowTipHover: true
		,followCursor:false
		,showOn:'hover' // 'hover', 'focus', 'none'
		,alignTo: 'target' // 'cursor', 'target'
		,alignX: 'center' // 'right', 'center', 'left', 'inner-left', 'inner-right'
		,alignY:'top' //'bottom', 'center', 'top', 'inner-bottom', 'inner-top'
		,offsetY:0
	});

	function getAutoDefJobList(obj,job_kind){
		var frm = null;
		
		var job_work = $("[name='job_work']:enabled").val();
		
		if(job_work==''){
			alert('업무그룹을 선택후에 검색하세요.');
			return false;
		}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobList&s_job_kind='+g_01.job_kind+'&s_job_work='+job_work+'&sl_job_id='+encodeURIComponent($(obj).val());
		
		var xhr = new XHRHandler( url, frm
			,function(){
				var xmlDoc = this.req.responseXML;
				
				$(xmlDoc).find('doc').each(function(){
					
					var items = $(this).find('items');
					
					var rowsObj = new Array();
					
					var aTags = new Array();
					if(items.attr('cnt')=='0'){
					}else{
						rowsObj = $.parseJSON($(this).find('json').text());
						
						$.each(rowsObj,function(i,data){
							aTags.push({value: rowsObj[i].job_id
										,label:'['+rowsObj[i].job_id+'] '+rowsObj[i].job_nm
										,job_id:rowsObj[i].job_id
										});
						});
					}
					
					try{$( obj ).autocomplete( "destroy" );}catch(e){};
					$( obj ).autocomplete({
						source: aTags
						,autoFocus: false
						,focus: function( event, ui ) {
									
								}
						,select: function( event, ui ) {
									$(this).val(ui.item.value);
								}
						,disabled: false
						,create: function( event, ui ) {
									$(this).autocomplete('search',$(this).val()); 
								}
						,close: function( event, ui ) {
									$(this).autocomplete( "destroy" );
									$(this).blur();
								}
						,position: { my : "center bottom", at: "center top" }
						
					}).data( "autocomplete" )._renderItem = function( ul, item ) {
																return $( "<li></li>" )
																	.data( "item.autocomplete", item )
																	.append( "<a>" + item.label + "</a>" )
																	.appendTo( ul );
															};
					
				});
				
			}
		, null );
		
		xhr.sendRequest();
	}
	

	function getAutoKMList(obj,sc_id,cmd_node){
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=kmList&s_cmd_node='+encodeURIComponent(cmd_node)+'&sl_sc_id='+encodeURIComponent(sc_id);
		
		var xhr = new XHRHandler( url, frm
			,function(){
				var xmlDoc = this.req.responseXML;
				
				$(xmlDoc).find('doc').each(function(){
					
					var items = $(this).find('items');
					
					var rowsObj = new Array();
					
					var aTags = new Array();
					if(items.attr('cnt')=='0'){
					}else{
						rowsObj = $.parseJSON($(this).find('json').text());
						
						$.each(rowsObj,function(i,data){
							aTags.push({value: 'KM-'+rowsObj[i].sc_id
										,label:'['+rowsObj[i].sc_id+'] '+rowsObj[i].sc_nm
										,sc_id:rowsObj[i].sc_id
										});
						});
					}
					
					try{$( obj ).autocomplete( "destroy" );}catch(e){};
					$( obj ).autocomplete({
						source: aTags
						,autoFocus: false
						,focus: function( event, ui ) {
									
								}
						,select: function( event, ui ) {
									$(this).val(ui.item.value);
								}
						,disabled: false
						,create: function( event, ui ) {
									$(this).autocomplete('search',sc_id); 
								}
						,close: function( event, ui ) {
									$(this).autocomplete( "destroy" );
									$(this).blur();
								}
						,position: { my : "center top", at: "center bottom" }
						
					}).data( "autocomplete" )._renderItem = function( ul, item ) {
																return $( "<li></li>" )
																	.data( "item.autocomplete", item )
																	.append( "<a>" + item.label + "</a>" )
																	.appendTo( ul );
															};
					
				});
				
			}
		, null );
		
		xhr.sendRequest();
	}
	
	
	var aExcelJob = [];
	function initExcelJob(){
		aExcelJob.length = 0;
	}
	function getExcelDefJobList(s){
		initExcelJob();
		
		aExcelJob = $.parseJSON(s);
		
		if(aExcelJob.length>0) insExcelJob(aExcelJob[0]);
	}
	function insExcelJob(jObj){
		
		$('#i_job_id').val(jObj.job_id);
		$('#i_job_nm').val(jObj.job_nm);
		setSelectJobGb('i',jObj.job_gb); 
		setSelectedValue(document.getElementById('i_job_work'),jObj.job_work);
		$('#i_job_grp').val(jObj.job_grp);
		setSelectedValue(document.getElementById('i_job_gb'),jObj.job_gb);
		setSelectedValue(document.getElementById('i_confirm_yn'),jObj.confirm_yn);
		$('#i_cmd').val(jObj.cmd);
		$('#i_cmd_path').val(jObj.cmd_path);
		
		$('#i_cmd_owner').data('org_v',jObj.cmd_owner);
// 		setSelectedValue(document.getElementById('i_cmd_node'),jObj.cmd_node);
// 		setSelectNodeOwner('i',jObj.cmd_node);
		let i_cmd_node_obj = document.getElementById('i_cmd_node');
		var cmd_node = "";
		if( i_cmd_node_obj != null ){
			for(var i=0; i<i_cmd_node_obj.length; i++){
				if(i_cmd_node_obj[i].value.toUpperCase() == jObj.cmd_node.toUpperCase()){
					cmd_node = i_cmd_node_obj[i].value;
					i_cmd_node_obj[i].selected = true;
				}
			}
		}
		setSelectNodeOwner('i',cmd_node);
		
		$('#i_str_input').val(jObj.str_input);
		$('#i_str_suc').val(jObj.str_suc);
		$('#i_str_err').val(jObj.str_err);
		
		setSelectedValue(document.getElementById('i_job_class'),jObj.job_class);
		setSelectedValue(document.getElementById('i_success_sms_yn'),jObj.success_sms_yn);
		setSelectedText(document.getElementById('i_group_nm'),jObj.group_nm);
		$('#i_max_wait').val(jObj.max_wait);  
		
		<%if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(s_job_kind) ){%>
		$('#i_ctm_cond_nm').val(jObj.ctm_cond_nm);
		<%}%>
		
		setSelectedValue(document.getElementById('i_cyclic_yn'),'N');
		setSelectedValue(document.getElementById('i_cyclic_start_gb'),'E');
		$('#i_cyclic_min').val('');
		$('#i_cyclic_cnt').val('');
		setSelectedValue(document.getElementById('i_cyclic_stop_ret'),'');
		var cyclic_info = jObj.cyclic_info;
		if(cyclic_info!=null && cyclic_info.length>0){
			if( cyclic_info.indexOf('|') >-1){
				var aTmp = cyclic_info.split('|');
				for(var j=0;j<aTmp.length;j++){
					var sTmp = aTmp[j];
					
					if(sTmp !=null && sTmp != ''){
						sTmp = trim(sTmp);
						
						if(j==0) setSelectedValue(document.getElementById('i_cyclic_yn'),sTmp);
						if(j==1) setSelectedValue(document.getElementById('i_cyclic_start_gb'),sTmp);
						if(j==2) $('#i_cyclic_min').val(sTmp);
						if(j==3) $('#i_cyclic_cnt').val(sTmp);
						if(j==4) setSelectedValue(document.getElementById('i_cyclic_stop_ret'),sTmp);
					}	
				}
			}
		}	
		
		$('#i_cmd_param').val(toHtmlV(jObj.cmd_param));
		$('#i_job_desc').val(toHtmlV(jObj.job_desc));
		$('#i_err_desc').val(toHtmlV(jObj.err_desc));
		
		setSelectedValue(document.getElementById('i_cal_cd'),jObj.cal_cd);
		$('#i_sched_ymd').val(jObj.sched_ymd);
		setSelectedValue(document.getElementById('i_sched_time_h'),jObj.sched_time_h);
		setSelectedValue(document.getElementById('i_sched_time_m'),jObj.sched_time_m);
		setSelectedValue(document.getElementById('i_sched_time_to_h'),jObj.sched_time_to_h);
		setSelectedValue(document.getElementById('i_sched_time_to_m'),jObj.sched_time_to_m);
		setSelectedValue(document.getElementById('i_crs_time_h'),jObj.crs_time_h);
		setSelectedValue(document.getElementById('i_crs_time_m'),jObj.crs_time_m);
		setSelectedValue(document.getElementById('i_cri_time_h'),jObj.cri_time_h);
		setSelectedValue(document.getElementById('i_cri_time_m'),jObj.cri_time_m);
		setSelectedValue(document.getElementById('i_max_time_h'),jObj.max_time_h);
		setSelectedValue(document.getElementById('i_max_time_m'),jObj.max_time_m);
		setSelectedValue(document.getElementById('i_max_time_s'),jObj.max_time_s);
		
		g_03_ins.rows.length = 0;
		g_03_ins.grid_idx = 0;
		clearGridSelected(g_03_ins);
		setGridRows(g_03_ins);     
		
		var in_job_ids = jObj.in_job_ids;
		if(in_job_ids!=null && in_job_ids.length>0){
			var aTmp = in_job_ids.split(',');
			for(var j=0;j<aTmp.length;j++){
				var sTmp = aTmp[j];
				
				if(sTmp !=null && sTmp != ''){
					var in_job_id = '';
					var in_opt = '';
					var in_ret = '';
					if( sTmp.indexOf('|') >-1){
						var aTmp1 = sTmp.split('|');
						in_job_id = trim(aTmp1[0]);
						in_opt = trim(aTmp1[1]);
						if( in_opt!='A' && in_opt!='O' ) in_opt = 'A';
						try{
							in_ret = trim(aTmp1[2]);
							if( in_ret!='S' && in_ret!='E' && in_ret!='A' && in_ret!='C' ) in_ret = 'S';
						}catch(e){
							in_ret = 'S';
						}
					}else{
						in_job_id = trim(sTmp);
						in_opt = 'A';
						in_ret = 'S';
					}
					
					g_03_ins.grid_idx++;
					var row = {
							in_job_id_nm:"<div class='gridInput_area' ><input type='text' id='in_job_id"+g_03_ins.grid_idx+"' name='in_job_id' class='ime_disabled_u' style='width:100%;'></div>"
							,in_opt_nm:"<div class='gridInput_area' ><select id='in_opt"+g_03_ins.grid_idx+"' name='in_opt' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.IN_OPT").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.IN_OPT."+aGb[i])+"</option>");}%></select></div>"
							,in_ret_nm:"<div class='gridInput_area' ><select id='in_ret"+g_03_ins.grid_idx+"' name='in_ret' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.IN_RET").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.IN_RET."+aGb[i])+"</option>");}%></select></div>"
							,grid_idx:g_03_ins.grid_idx
					};
					addGridRow(g_03_ins,row);
			 		
					$("#in_job_id"+g_03_ins.grid_idx).val(in_job_id);
					setSelectedValue(document.getElementById("in_opt"+g_03_ins.grid_idx),in_opt);
					setSelectedValue(document.getElementById("in_ret"+g_03_ins.grid_idx),in_ret);
					
					$("#in_job_id"+g_03_ins.grid_idx).addClass('cl_ins');
					$("#in_opt"+g_03_ins.grid_idx).addClass('cl_ins');
					$("#in_ret"+g_03_ins.grid_idx).addClass('cl_ins');
					
					$('#in_job_id'+g_03_ins.grid_idx).unbind('keypress').keypress(function(e){
						if(e.keyCode==13 && trim($(this).val())!=''){
							getAutoDefJobList(this);
						}
					});
				}
				
			}
		}
		
		initIme();
		
		aExcelJob.shift();
		
// 		setTimeout(() => {
// 			$('#btn_ins').trigger('click');
// 		}, 1000);

		setTimeout(function(){
			$('#btn_ins').trigger('click');
		}, 1000);  
		
		 
// 		$.when(
// 				setSelectNodeOwner('i',jObj.cmd_node)
// 		).done(function(){
// 			$('#btn_ins').trigger('click');
// 		});
		
	}
	
	var mNodeOwners = new Map();
	<%
	for(int i=0;i<cmdNodeList.size();i++){
		String node = CommonUtil.isNull(cmdNodeList.get(i).getC_cd());
		out.println("mNodeOwners.put('"+node+"',[]);");
		String[] owners = CommonUtil.isNull(cmdNodeList.get(i).getC_etc_7()).split(",");
		for(int j=0;j<owners.length;j++){
			String owner = CommonUtil.isNull(owners[j]);
			if(!"".equals(owner)){
				out.println("mNodeOwners.get('"+node+"').push('"+owner+"');");
			}
		}
	}
	%>
	
	function setSelectNodeOwner(idx,node){
		
		var ss_user_cd 	= '<%=SS_USER_CD%>';
		var ss_user_gb 	= '<%=SS_USER_GB%>';
		
		// 관리자의 실행계정은 기존 로직으로 해야 정상 노출됨 (2021.10.11 강명준)
		if ( ss_user_gb == "99" ) {
			
			var id = '';
			
			if(idx=='i') id = 'i_cmd_owner';			
			else id = 'cmd_owner'+idx;
			
			var org_v = $('#'+id).data('org_v');
			
			var aHtml = [];
			aHtml.push("<option value=''>--</option>");
			
			if(node !=''){
				var owners = mNodeOwners.get(node);
				for(var i=0;owners!=null && i<owners.length;i++){
					aHtml.push("<option value='"+owners[i]+"'>"+owners[i]+"</option>");
				}
			}
			
			$('#'+id).html(aHtml.join(''));
			
			if(node !='' && org_v !=null && org_v != '') setSelectedValue(document.getElementById(id),org_v);
			
		} else {
			
			var url = '<%=sContextPath %>/common.do?c=cData&itemGb=cmdOwnerList&user_cd='+ss_user_cd+'&node='+node;  
	 		
			var xhr = new XHRHandler( url, null
					,function(){
						var xmlDoc = this.req.responseXML;
						if(xmlDoc==null){
							try{viewProgBar(false);}catch(e){}
							//alert('접속에러');
							return false;
						}
						if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
							goCommonError('<%=sContextPath %>','_self',$(xmlDoc).find('msg_code').text());
							return false;
						}
						$(xmlDoc).find('doc').each(function(){
							var items = $(this).find('items');
							
	 						var rowsObj = new Array();
							if(items.attr('cnt')=='0'){
							}else{
								var arr_owner = [];
								
								items.find('item').each(function(i){
									
									var owners = $(this).find('OWNER').text();
									arr_owner.push(owners); 
								});
								var id = ''; 
								if(idx=='i') id = 'i_cmd_owner';
								else id = 'cmd_owner'+idx;
								
								var org_v = $('#'+id).data('org_v'); 
								var aHtml = [];
								aHtml.push("<option value=''>--</option>");
								  
								if(node !=''){ 
									for(var i=0;arr_owner!=null && i<arr_owner.length;i++){
										aHtml.push("<option value='"+arr_owner[i]+"'>"+arr_owner[i]+"</option>");
									}
								}
								
								$('#'+id).html(aHtml.join(''));  
								
								if(node !='' && org_v !=null && org_v != '') setSelectedValue(document.getElementById(id),org_v);
							}
						});
					}
			, null );
			
			xhr.sendRequest();
		}
		
	    var ft_script_u    = "<%=ft_script_u%>";
	    var ft_script_w    = "<%=ft_script_w%>"; 
	    var arr_server_os  = "<%=arrServerOs%>";
	    arr_server_os 	   = arr_server_os.split('|');
	    var server_os 	   = "";
		
		if(idx == 'i'){
			var cmd_node       = document.getElementById("i_cmd_node").value;
			var job_gb	       = document.getElementById("i_job_gb").value; 
			  
		  //- 작업서버의 OS를 확인해서 윈도우면 KM-W_SEND_FILES, 그 외에는 KM-U_SEND_FILES 
		    if(job_gb == "TF"){
				for(i=0; i<arr_server_os.length; i++){
					server_os = arr_server_os[i].split(',');
					if(cmd_node == server_os[0]){
						if(server_os[1] == 'WINDOWS'){  
							$('#i_cmd').val(ft_script_w);
						}else{
							$('#i_cmd').val(ft_script_u); 
						}
					} 
				}
		    }
		}else{
			cmd_node       = $('#cmd_node'+idx).val();  
			job_gb	       = $('#job_gb'+idx).val(); 
			  
// 		  //- 작업서버의 OS를 확인해서 윈도우면 KM-W_SEND_FILES, 그 외에는 KM-U_SEND_FILES 
		    if(job_gb == "TF"){
				for(i=0; i<arr_server_os.length; i++){
					server_os = arr_server_os[i].split(',');
					if(cmd_node == server_os[0]){
						if(server_os[1] == 'WINDOWS'){   
							$('#cmd'+idx).val(ft_script_w);
						}else{
							$('#cmd'+idx).val(ft_script_u);  
						}
					}
				}
		    } 
		}
	} 
	
	function setSelectJobGb(idx, job_gb) { 
		
		var cmd_node       = "";
		var node_owner     = "";
	    var ft_script_u    = "<%=ft_script_u%>";
	    var ft_script_w    = "<%=ft_script_w%>";
	    var ft_script      = "";
	    var arr_server_os  = "<%=arrServerOs%>";
	    arr_server_os 	   = arr_server_os.split('|'); 
	    var server_os 	   = "";
		
		// FileTrans UI 제공
		if ( job_gb == "TF" ) {
			
<%-- 			document.getElementById("t_ft_button").innerHTML = "<img src='<%=request.getContextPath() %>/imgs/contents_log.gif' style='height:15px;padding:0px 0px 0px 10px;cursor:pointer;' onClick=\"top.popServerW('<%=s_job_kind%>', '"+cmd_node+"', '"+node_owner+"', '"+job_gb+"');\" />"; --%>
			document.getElementById("t_ft_button").innerHTML = "<img src='<%=request.getContextPath() %>/imgs/contents_log.gif' style='height:15px;padding:0px 0px 0px 10px;cursor:pointer;' onClick=\"getPopServerInfo('"+idx+"');\" />";    
				
			if(idx == 'i'){
				cmd_node       = document.getElementById("i_cmd_node").value;
// 				node_owner     = document.getElementById("i_cmd_owner").value;
				for(i=0; i<arr_server_os.length; i++){
					server_os = arr_server_os[i].split(',');
					if(cmd_node == server_os[0]){
						if(server_os[1] == 'WINDOWS'){
							$('#i_cmd').val(ft_script_w);
						}else{
							$('#i_cmd').val(ft_script_u); 
						} 
					}
				} 
			}else{  
				cmd_node       = $('#cmd_node'+idx).val();
// 				node_owner     = $('#node_owner'+idx).val(); 
				for(i=0; i<arr_server_os.length; i++){
					server_os = arr_server_os[i].split(',');
					if(cmd_node == server_os[0]){
						if(server_os[1] == 'WINDOWS'){
							$('#cmd'+idx).val(ft_script_w); 
						}else{
							$('#cmd'+idx).val(ft_script_u);  
						}
					}
				}
			}
			 
		} else {
			document.getElementById("t_ft_button").innerHTML = "";
			
			//작업구분 선택시 실행명령어(KM) 초기화 시키는 부분
			<%if(!("IPL".equals(s_job_kind) || "IPL_D".equals(s_job_kind) || "DR".equals(s_job_kind))){ %>
				if(idx == 'i'){ 
					$('#i_cmd').val(''); 
				}else{  
					$('#cmd'+idx).val('');   
				}
			<%}%>
		}
	}
	
	function getPopServerInfo(idx) {
		
		var cmd_node       = "";
		var node_owner     = ""; 
		var agent_ip	   = "";
	    var agt_port_ft	   = "";
	    var job_kind 	   = "<%=s_job_kind%>";   
	    var arr_agent_ip   = "<%=arrAgentIp%>";
	    arr_agent_ip 	   = arr_agent_ip.split('|'); 
	    var s_agent_ip 	   = "";
	    var agent_ip	   = "";
	    var arr_agent_port = "<%=arrAgentPort%>";
	    arr_agent_port 	   = arr_agent_port.split('|');
	    var s_agent_port   = "";
	    var agent_port 	   = ""; 
		 
		if(idx == 'i'){
			cmd_node       = document.getElementById("i_cmd_node").value;
			node_owner     = document.getElementById("i_cmd_owner").value;
		}else{  
			cmd_node       = $('#cmd_node'+idx).val();
			node_owner     = $('#cmd_owner'+idx).val(); 
		}
		
		if(cmd_node == ""){   
			alert('작업서버를 선택하세요.');
			return;
		}
		if(node_owner == ""){ 
			alert('실행계정을 선택하세요.');
			return;
		}
		
		for(i=0; i<arr_agent_ip.length; i++){
			s_agent_ip = arr_agent_ip[i].split(',');
			if(cmd_node == s_agent_ip[0]){
				agent_ip = s_agent_ip[1];  
			} 
		}
		
		for(i=0; i<arr_agent_port.length; i++){
			s_agent_port = arr_agent_port[i].split(',');
			if(cmd_node == s_agent_port[0]){
				agent_port = s_agent_port[1];  
			} 
		} 
		
		top.popServerW(job_kind, cmd_node, node_owner, agent_ip, agent_port);     
	} 
	
//	작업ID 포맷 자동완성 
	function jobIdDefine() {
	
		var job_id = $('input[name=job_id]:enabled[type=text]').val();
		var job_grp = $('input[name=job_grp]:enabled[type=text]').val(); 
		var cmd_node = $('select[name=cmd_node]:enabled').val();
		
		var first_job_id = '';    
		var is_job_id_chk = false;
		
		if(job_id != undefined) {
// 			if(job_grp != '' && job_grp != undefined) {
				 
				first_job_id = 'I_' + cmd_node.toUpperCase() + '_';      
				
				$('input[name=job_id]:enabled').val(first_job_id); 
				
// 				if(job_id != '') { 
// 						if(job_id != job_grp.toUpperCase()+'_') {
// 							is_job_id_chk = true; 
// 						}
// 					}
// 				} 
			}
		}
	

	/*결재요청 버튼 클릭시 사용되는 function은 아래 모두*/
	var aKey = new Array(); 
	function popDocWrite(doc_gb,doc_gb_nm,s_job_kind){
		
		aKey.length = 0;
		
		var sHtml="<div id='dl_tmp' style='overflow:hidden;display:none;padding:0;'>";
		
		sHtml+="<form id='f_2_s' name='f_2_s' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' id='s_job_kind' name='s_job_kind' />";
		sHtml+="<input type='hidden' id='s_data_center' name='s_data_center' />";
		
		sHtml+="<input type='hidden' id='user_fb_cmd' name='user_fb_cmd'>";  
		sHtml+="<input type='hidden' id='group_fb_cmd' name='group_fb_cmd'>"; 
		
		sHtml+="<ul id='ly_searchJobs' style='position:absolute;z-index:2999;display:none;'>";
		sHtml+="	<li style='width:240px;'>";
		
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;' class='cl_svr_grp'>시스템</div>";
		sHtml+="			<select id='s_svr_grp' name='s_svr_grp' style='width:160px;' class='cl_svr_grp' >";
<%
		for(int i=0;i<aGrp.length;i++){
%>
		sHtml+="			<option value='<%=aGrp[i] %>' ><%=sGN[i] %></option>";
<%
		}	
%>
		sHtml+="			</select>";
		sHtml+="		<div style='clear:both;' class='cl_svr_grp' />";
		
		if(doc_gb!='31'){
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>업무그룹</div>";
		sHtml+="			<select id='s_job_work' name='s_job_work' style='width:160px;'><option value=''>전체</option></select>";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업그룹</div>";
		sHtml+="			<select id='s_job_grp' name='s_job_grp' style='width:160px;'></select>";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업ID(%)</div>";
		sHtml+="			<input type='text' id='sl_job_id' name='sl_job_id' class='ime_disabled' style='width:160px;' />";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업명(%)</div>";
		sHtml+="			<input type='text' id='sl_job_nm' name='sl_job_nm' style='width:160px;' />";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업IDs</div>";
		sHtml+="			<textarea id='s_job_ids' name='s_job_ids' class='ime_disabled' style='width:160px;height:70px;' ></textarea>";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업서버(%)</div>";
		sHtml+="			<input type='text' id='sl_cmd_node' name='sl_cmd_node' style='width:160px;' />";
		sHtml+="		<div style='clear:both;' />";
		}
		sHtml+="		<div style='text-align:right;padding:5px 2px 2px 0px'>";
		sHtml+="			<span id='btn_searchJobs'>검색</span>";
		sHtml+="		</div>";
		sHtml+="	</li>";
		sHtml+="</ul>";
		sHtml+="</form>";
		
		sHtml+="<form id='f_2' name='f_2' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' id='doc_cd' name='doc_cd' />";
		sHtml+="<input type='hidden' id='doc_state' name='doc_state' />";
<%-- 		sHtml+="<input type='hidden' id='fb_cmd' name='fb_cmd' value='<%=fb_cmd %>'/>"; --%>
		sHtml+="<input type='hidden' id='doc_gb' name='doc_gb' value='"+doc_gb+"' />";
		
		sHtml+="<div id='hid_inputs' style='display:none;'></div>";
		
		sHtml+="<table style='width:100%;height:520px;border:none;'><tr><td style='vertical-align:top;height:100%;width:65%;' >";     
		
		sHtml+="<table style='width:100%;height:100%;border:none;'><tr style='height:10px;'><td style='vertical-align:top;'><h4  class='ui-widget-header ui-corner-all'  ><div class='title_area' ><span style='float:left;'>";
		if(doc_gb=='41'){
			sHtml+="보고서";
		}else if(doc_gb=='11'||doc_gb=='12'||doc_gb=='13'||doc_gb=='31'){
			sHtml+="의뢰서";
		}else if (doc_gb == '51') {
			sHtml+="파일전송";
		}else{
			sHtml+="요청서";
		}
		sHtml+="</span>";
		
		sHtml+="<span style='float:right;margin:2px 3px 0px 0px;'><input type='hidden' id='doc_etc_3' name='doc_etc_3'/><input type='hidden' id='doc_etc_4' name='doc_etc_4'/>  ";
		
// 		if (doc_gb != '51') {
// 			sHtml+="<select id='doc_etc_34' name='doc_etc_34' >";
<%-- 		<% --%>
// // 			out.println("sHtml += \"<option value='"+s_job_kind +"' >"+CommonUtil.getMessage("JOB.KIND."+s_job_kind) +"</option>\" ");
// 			out.println("sHtml += \"<option value='"+s_job_kind +"' >"+s_job_kind_nm+"</option>\" ");
// 				for(int i=0;i<aKind.length;i++){
// 					if(s_job_kind.equals(aKind[i])) continue;
// 					if( "CTM".equals(aKind[i]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
					
// 					if( "IPL".equals(aKind[i]) || CommonUtil.toArrayList(CommonUtil.getMessage("JOB.GRP_ORDER.KIND").split(",")).contains(aKind[i]) ){
// 						out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
// 					}else if("CHK_C".equals(aKind[i])){
// 						out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
// 					}else{
// 						if("CTM".equals(aKind[i])){
// 							aGb = CommonUtil.getMessage("CTM.GB").split(",");
// 							for(int n=0;n<aGb.length;n++){
// 								out.println("if(doc_gb!='31') sHtml += \"<option value='"+aKind[i]+","+aGb[n] +"' >"+aKind_nm[i]+" ["+CommonUtil.getMessage("CTM."+aGb[n]+".NM")+"]" +"</option>\" ");
// 							}
// 						}else{
// 							out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
// 						}
// 					}
// 				}	
<%-- 		%> --%>
// 			sHtml+="</select>";
// 		}
		
		sHtml+="			</span></div>";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="</h4></td></tr>";
		
		sHtml+="<tr><td id='ly_g_tmp1' style='vertical-align:top;' >";
		sHtml+="<div id='g_tmp1' class='ui-widget-header ui-corner-all' ></div>";
		sHtml+="</td></tr>";
		sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
		sHtml+="<div align='right' class='btn_area_s' >";
// 		if(doc_gb!='31' && doc_gb!='51') sHtml+="<span id='btn_job_view' style='float:left;' >"+( (doc_gb=='03'||doc_gb=='13')?"작업수정":"작업보기" )+"</span>";
		if(doc_gb!='31' && doc_gb!='51') sHtml+="<span id='btn_job_view' style='float:left;' >"+( "작업보기" )+"</span>"; 
		sHtml+="&nbsp";
		if(doc_gb=='01'||doc_gb=='03'||doc_gb=='11'||doc_gb=='31') sHtml+="<span id='btn_job_graph' style='float:left; margin-left:4px;' >작업그래프</span>";
// 		if(doc_gb=='03'||doc_gb=='13') sHtml+="<span id='ly_doc03_text' style='float:left;color:red;' >*문서저장후 목록에 있는 작업을 수정합니다.</span>";
		if(doc_gb=='03'||doc_gb=='13') sHtml+="<span id='ly_doc03_text' style='float:left;color:red;' ></span>"; 
		sHtml+="<span id='btn_admin' style='display:none;' >관리자즉시결재</span>";
// 		if(doc_gb!='41')  sHtml+="<span id='btn_inss' >저장</span>";
		sHtml+="<span id='btn_udt' style='display:none;'>저장</span>";
		sHtml+="&nbsp";
		sHtml+="<span id='btn_del' style='display:none;'>삭제</span>";
		sHtml+="</div>";
		sHtml+="</h5></td></tr></table>";
		
		sHtml+="</td><td style='vertical-align:top;width:2px;height:100%;' ></td><td style='vertical-align:top;height:100%;width:35%;' >";
		
		sHtml+="<table style='width:100%;height:100%;border:none;'><tr style='height:10px;'><td style='vertical-align:top;'><h4  class='ui-widget-header ui-corner-all'  >";
		sHtml+="<div id='t_g_tmp2' class='title_area' ><select id='approval_line_cd' name='approval_line_cd' style='height:17px' ></select></div>";
		sHtml+="<div id='t_g_tmp2_1' class='title_area' style='display:none;'>"+( (doc_gb=='31')?"업무선택":"작업선택" )+"</div>";
		sHtml+="</h4></td></tr>";
		sHtml+="<tr><td id='ly_g_tmp2' style='vertical-align:top;' >";
		sHtml+="<div id='g_tmp2' class='ui-widget-header ui-corner-all' ></div>";
		sHtml+="<div id='g_tmp2_1' class='ui-widget-header ui-corner-all' style='display:none;' ></div>";
		sHtml+="</td></tr>";
		sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
		sHtml+="<div align='right' class='btn_area_s' >";
		sHtml+="<span id='btn_jobs' style='float:left;' >"+( (doc_gb=='31')?"업무선택":"작업선택" )+"</span>";
		sHtml+="<span id='btn_line' style='float:left;display:none;' >결재선선택</span>";
		sHtml+="<span id='btn_report' style='float:right;' >결재요청</span>";
		sHtml+="</div>";
		sHtml+="</h5></td></tr></table>";
		
		sHtml+="</td></tr></table>";
		
		sHtml+="</form>";
		
		sHtml+="<ul id='ly_ContextMenu_jobs' style='position:absolute;z-index:2999;display:none;'>";
		sHtml+="<li id='contextMenu_jobs_01' ><a href='#'>전체선택</a></li>";
		sHtml+="<li id='contextMenu_jobs_02' ><a href='#'>Selected : 제외</a></li>";
		sHtml+="</ul>";
		
		sHtml+="<ul id='ly_ContextMenu_sJobs' style='position:absolute;z-index:2999;display:none;'>";
		sHtml+="<li id='contextMenu_sJobs_01' ><a href='#'>전체선택</a></li>";
		sHtml+="<li id='contextMenu_sJobs_02' ><a href='#'>Selected : 추가</a></li>";
		sHtml+="</ul>";
		
		sHtml+="</div>";
		
		$('#dl_tmp').remove();
		$('body').append(sHtml);
		
		var icons = null;
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchJobs' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$("#t_g_tmp2_1").append(icons);
		
		$('#icon_searchJobs').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchJobs').button().unbind('click').click(function(){
				$('#ly_searchJobs').hide();
				if(doc_gb=='41'){ 
					if($('#doc_etc_3').val()=='CTM') getAutoJobErrList_ctm($('#doc_etc_1').val());
					else getAutoJobErrList($('#doc_etc_1').val());
				}else if(doc_gb=='31'){ 
					getAutoWorkList($('#s_job_kind').val(), $('#s_svr_grp').val());
				}else{ 
					if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
// 					else getAutoDefJobList(doc_gb, $('#s_job_kind').val());
					else getAutoDefJobList(doc_gb, $('#s_job_kind').val(), $('#s_svr_grp').val());
				}
				
			});
			
			$( "#ly_searchJobs" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "right top",at: "center",of: e,collision: "fit" });
		});
		
		var headerObj = new Array();
		var hTmp1 = "";
		var hTmp2 = "";
		
		//hTmp1 += "<div class='cellTitle_1' >문서번호</div>";
		//hTmp2 += "<div class='cellContent_1' ><span id='ly_doc_cd'></span></div>";
		hTmp1 += "<div class='cellTitle_1' >기안자</div>";
		hTmp2 += "<div class='cellContent_1' >[<%=SS_DEPT_NM %>][<%=SS_DUTY_NM %>] <%=SS_USER_NM %></div>";
		hTmp1 += "<div class='cellTitle_1' >제 목</div>";
		hTmp2 += "<div class='cellContent_1'><div class='gridInput_area' ><input type='text' name='doc_title' id='doc_title' style='width:100%;border:0px none;'></div></div>";
		hTmp1 += "<div class='cellTitle_1' style='height:180px;'>내 용</div>";
		hTmp2 += "<div class='cellContent_1' style='height:180px;'><div class='gridInput_area' ><textarea name='doc_content' id='doc_content' wrap='off' style='width:100%;height:175px;'></textarea></div></div>";
		hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
		hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
		
		headerObj.push({name:hTmp1,id_s:'c_1',id_e:'c_1'});
		headerObj.push({name:hTmp2,id_s:'c_2',id_e:'c_2'});
		var gridObj_s = {
			id : "g_tmp1"
			,colModel:[
		  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구 분',width:95,minWidth:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내 용',width:720,minWidth:450,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			   	
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
			,headerRowHeight:500
			,colspan:headerObj
			,vscroll:false
		};
		
		viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
		
		$("#doc_etc_34").unbind('change').change(function() {
			var doc_etc_34 = $(this).val();
			var doc_etc_3 = doc_etc_34;
			var doc_etc_4 = '';
			if(doc_etc_34.indexOf(',')>-1){
				doc_etc_3 = doc_etc_34.split(',')[0];
				doc_etc_4 = doc_etc_34.split(',')[1];
			}
			
			$('#s_job_kind').val(doc_etc_3);
			
			$('.cl_svr_grp').show();
			$('#s_svr_grp').prop('disabled',false);
			if(doc_etc_3=='DR'){
				$('#s_svr_grp option').prop('disabled',true);
				$('#s_svr_grp option[value=""]').prop('disabled',false);
				$('#s_svr_grp option[value*=DR]').prop('disabled',false);
				$('#s_svr_grp option:enabled:first').prop('selected',true);
			}else if(doc_etc_3=='CTM'){
				$('#s_data_center').val(doc_etc_4);
				$('.cl_svr_grp').hide();
				$('#s_svr_grp').prop('disabled',true);
				setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=CTM_JOB_WORK&s_c_etc_5='+encodeURIComponent(doc_etc_4)+'&f_opt='+encodeURIComponent(':: 업무그룹 ::') );
				$("#s_job_work").trigger('change');
			}else{
				$('#s_svr_grp option').prop('disabled',false);
				$('#s_svr_grp option:enabled:first').prop('selected',true);
			}
			if(doc_etc_3!='CTM' && doc_gb!='31') $("#s_svr_grp").trigger('change');
			
			var chg_yn = 'N';
			if( $('#doc_etc_3').val()!=doc_etc_3 || (doc_etc_3=='CTM' && $('#doc_etc_4').val()!=doc_etc_4) ){
				chg_yn='Y';
			}
			
			$('#doc_etc_3').val(doc_etc_3);
			$('#doc_etc_4').val(doc_etc_4);
			
			setTimeout(function(){
				getApprovalLineConfUserList(doc_gb,$('#approval_line_cd').val()); 
			}, 1000); 
			
			if( chg_yn=='Y' ){
				if(aKey.length>0){
					aKey.length=0;
					gridObj_s_3.rows.length=0;
					gridObj_s_3.grid_idx=0;
					setGridRows(gridObj_s_3);
				}
				
				if( $('#g_tmp2_1').data('hid')!=null && $('#g_tmp2_1').data('hid')=='N' ){
					if(doc_gb=='41'){
						if($('#doc_etc_3').val()=='CTM') getAutoJobErrList_ctm($('#doc_etc_1').val());
						else getAutoJobErrList($('#doc_etc_1').val());
					}else if(doc_gb=='31'){
						getAutoWorkList($('#s_job_kind').val(), $('#s_svr_grp').val());
					}else{
						if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
// 						else getAutoDefJobList(doc_gb, $('#s_job_kind').val());
						else getAutoDefJobList(doc_gb, $('#s_job_kind').val(), $('#s_svr_grp').val());
					}
				}		
				
			}
			
		});
		$("#s_svr_grp").unbind('change').change(function() {
			setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=JOB_WORK&s_c_etc_4='+$("#s_job_kind").val()+'&s_c_etc_5='+encodeURIComponent($(this).val())+'&f_opt='+encodeURIComponent(':: 업무그룹 ::') );
			$("#s_job_work").trigger('change');
		});
		$("#s_job_work").change(function() {
			if($('#s_job_kind').val()=='CTM') setSelectItemList('<%=sContextPath %>/common.do?c=cData_ctm&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_data_center='+$('#s_data_center').val()+'&s_job_work='+encodeURIComponent($(this).val()) );
			else setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_job_kind='+$('#s_job_kind').val()+'&s_svr_grp='+$('#s_svr_grp').val()+'&s_job_work='+encodeURIComponent($(this).val()) );
		});
		$("#doc_etc_34").trigger('change');
		
		var gridObj_s_2 = {
			id : "g_tmp2"
			,colModel:[
				{formatter:gridCellNoneFormatter,field:'approval_order',id:'approval_order',name:'결재순서',width:70,minWidth:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'approval_gb_nm',id:'approval_gb_nm',name:'결재구분',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'approval_user_nm',id:'approval_user_nm',name:'결재자',width:233,minWidth:233,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			   	
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
		};
		
		viewGrid_1(gridObj_s_2,'ly_'+gridObj_s_2.id,{enableColumnReorder:true},'AUTO');
		
		var gridObj_s_3 = {
				id : "g_jobs"
				,colModel:[
					{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work':'job_id',id:(doc_gb=='31')?'job_work':'job_id',name:(doc_gb=='31')?'업무코드':'작업ID',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellLeft'}
					,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work_nm':'job_nm',id:(doc_gb=='31')?'job_work_nm':'job_nm',name:(doc_gb=='31')?'업무명':'작업명',width:198,minWidth:198,headerCssClass:'cellCenter',cssClass:'cellLeft'}

					,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:100,minWidth:100,headerCssClass:(doc_gb=='31')?'cellHid':'cellCenter',cssClass:(doc_gb=='31')?'cellHid':'cellLeft'}
			   		,{formatter:gridCellNoneFormatter,field:'cmd_owner',id:'cmd_owner',name:'실행계정',width:100,minWidth:100,headerCssClass:(doc_gb=='31')?'cellHid':'cellCenter',cssClass:(doc_gb=='31')?'cellHid':'cellLeft'}
		   			,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'실행명령어',width:200,minWidth:200,headerCssClass:(doc_gb=='31')?'cellHid':'cellCenter',cssClass:(doc_gb=='31')?'cellHid':'cellLeft'}
			   		
		   			,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		
			   		,{formatter:gridCellNoneFormatter,field:'job_kind',id:'job_kind',name:'job_kind',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'job_work_ghp',id:'job_work_ghp',name:'job_work_ghp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'svr_grp',id:'svr_grp',name:'svr_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		
			   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'log_seq',id:'log_seq',name:'log_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		
			   		,{formatter:gridCellNoneFormatter,field:'order_id',id:'order_id',name:'order_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'discription',id:'discription',name:'discription',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'sched_table',id:'sched_table',name:'sched_table',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'udt_job_id',id:'udt_job_id',name:'udt_job_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   	]
				,rows:[]
				,grid_idx:0
			};
		
		viewGrid_1(gridObj_s_3,'ly_'+gridObj_s_3.id,{enableColumnReorder:true},'AUTO');
		
		/* 선택한 작업 목록 추가된 상태로 요청서 보여주는 작업 소스 */
		var aSelRow = new Array;
		aSelRow = $('#'+g_01.id).data('grid').getSelectedRows(); 
		var len = $('#'+g_01.id).data('dataView').getLength();
		var obj = $('#g_jobs').data('gridObj');
		var iAddRow = 0;
		if(len>0){
			for(var i=0;i<len;i++){
					
					var job_id 			= getCellValue(g_01, i ,'job_id');  
					var ver_seq 		= getCellValue(g_01, i ,'ver_seq');
					var job_nm 			= getCellValue(g_01, i,'job_nm'); 
					var order_ymd 		= getCellValue(g_01, i ,'order_ymd');
					var log_seq 		= getCellValue(g_01, i ,'log_seq');
					var order_id 		= getCellValue(g_01, i ,'order_id');
					var description 	= getCellValue(g_01, i ,'description');
					var sched_table 	= getCellValue(g_01, i ,'sched_table');
					var cmd_node 		= getCellValue(g_01, i ,'cmd_node');
					var cmd_owner 		= getCellValue(g_01, i ,'cmd_owner');
					var cmd 			= getCellValue(g_01, i ,'cmd');
					var udt_job_id 		= getCellValue(g_01, i ,'udt_job_id'); 
					var svr_grp 		= getCellValue(g_01, i ,'svr_grp'); 
					var job_work_ghp 	= getCellValue(g_01, i ,'job_work'); 
					var key = job_id;
					
					if(!(aKey.indexOf(key)>-1)){
						obj.grid_idx++;
						var row = {
								job_id:job_id
								,ver_seq:ver_seq 
								,job_nm:job_nm 
								
								,order_ymd:order_ymd
								,log_seq:log_seq
								
								,order_id:order_id
								,description:description
								,sched_table:sched_table
	
								,cmd_node:cmd_node
								,cmd_owner:cmd_owner
								,cmd:cmd 
								,udt_job_id:udt_job_id
								,job_work_ghp:job_work_ghp
								,svr_grp:svr_grp
								
								,grid_idx:obj.grid_idx
						};
						
						aKey.push(key);
						addGridRow(obj,row);
						
						iAddRow++;
					}
				
			}
		}
		/* 선택한 작업 목록 추가된 상태로 요청서 보여주는 작업 소스 */		
		$('#'+gridObj_s_3.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			var grid = $('#'+gridObj_s_3.id).data('grid');
			
			$('#contextMenu_jobs_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj_s_3);
			});
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj_s_3.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				$('#contextMenu_jobs_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					var grid_idxs = [];
					for(var i=0;i<aSelRow.length;i++){
						grid_idxs.push(getCellValue(gridObj_s_3,aSelRow[i],'grid_idx'));
					}
					for(var i=0;i<grid_idxs.length;i++){
						var key = '';
						if(doc_gb=='41'){
							if($('#doc_etc_3').val()=='CTM'){
								key = getCellValueGridIdx(gridObj_s_3,grid_idxs[i],'order_id')+getCellValueGridIdx(gridObj_s_3,grid_idxs[i],'log_seq');
							}else{
								key = getCellValueGridIdx(gridObj_s_3,grid_idxs[i],'job_id')+getCellValueGridIdx(gridObj_s_3,grid_idxs[i],'log_seq');
							}
							
						}else{
							key = getCellValueGridIdx(gridObj_s_3,grid_idxs[i],(doc_gb=='31')?'job_work':'job_id');
						}
						aKey.splice(aKey.indexOf(key),1);
						delGridRowGridIdx(gridObj_s_3,grid_idxs[i]);
					}
				});
			}else{
				$('#contextMenu_jobs_02').addClass('ui-state-disabled').unbind('click');
			}
				
			$( "#ly_ContextMenu_jobs" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		
		setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=approval_line_cd&itemGb=approvalLineConfList&s_user_cd=<%=SS_USER_CD %>');
		
		$('#approval_line_cd').change(function(){
			getApprovalLineConfUserList(doc_gb,$(this).val());
		});
		
		$( "#btn_job_view" ).button().unbind('click').click(function(){
			
			$('#f_tmp',top.document).empty();
			
			var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
			if(len>0){
				var sTmp = '';
				
				if(doc_gb=='41'){
					if($('#doc_etc_3').val()=='CTM'){
						$('#f_tmp',top.document).append("<textarea id='s_order_id_seqs' name='s_order_id_seqs' style='display:none;' />");
						
						for(var i=0;i<len;i++){
							sTmp += "\n"+getCellValue(gridObj_s_3,i,'order_id')+getCellValue(gridObj_s_3,i,'log_seq');	
						}
						$('#s_order_id_seqs',top.document).val(sTmp);
						
						$('#f_tmp',top.document).append("<input type='hidden' id='s_data_center' name='s_data_center' />");
						$('#s_data_center',top.document).val($('#doc_etc_4').val());
						
						$('#f_tmp',top.document).append("<input type='hidden' id='s_job_kind' name='s_job_kind' />");
						$('#s_job_kind',top.document).val($('#doc_etc_34').val());
						top.popActJobErr($('#doc_etc_1').val());
					}else{
						$('#f_tmp',top.document).append("<textarea id='s_job_id_seqs' name='s_job_id_seqs' style='display:none;' />");
						
						for(var i=0;i<len;i++){
							sTmp += "\n"+getCellValue(gridObj_s_3,i,'job_id')+getCellValue(gridObj_s_3,i,'log_seq');	
						}
						
						
						$('#f_tmp',top.document).append("<input type='hidden' id='s_job_kind' name='s_job_kind' />");
						$('#s_job_kind',top.document).val($('#doc_etc_34').val());
						top.popActJobErr($('#doc_etc_1').val());
					}
					
				}else{
					if($('#doc_etc_3').val()=='CTM'){
						$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
						
						for(var i=0;i<len;i++){
							sTmp += "\n"+getCellValue(gridObj_s_3,i,'job_id');	
						}
						$('#s_job_ids',top.document).val(sTmp);
						
						if(doc_gb=='01'){
							$('#f_tmp',top.document).append("<input type='hidden' name='apply_gb' value='DOC_EMPTY' />");
							top.popDefJobM_ctm($('#doc_etc_3').val(),'',$('#doc_etc_4').val(),'');
						}else{
							top.popDefJobV_ctm($('#doc_etc_3').val(),'',$('#doc_etc_4').val());
						}
					}else{
						$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
						
						for(var i=0;i<len;i++){
							sTmp += "\n"+getCellValue(gridObj_s_3,i,'job_id');	
						}
						$('#s_job_ids',top.document).val(sTmp);
						
						
						if(doc_gb=='03') top.popDefJobMUdt('Y'); 
						else top.popDefJobM();   
						
// 						top.popDefJobM();
					}
					
				}
				
			}
			
		});
		
		$( "#btn_job_graph" ).button().unbind('click').click(function(){
			if(doc_gb=='03'){
				var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
				if(len>0){
						var obj 	= $('#'+gridObj_s_3.id).data('gridObj');
						var grid 	= $('#'+gridObj_s_3.id).data('grid');
						 
						var job_kind = '<%=s_job_kind%>';
						var job_work = '<%=s_job_work%>';
						var svr_grp  = getCellValue(gridObj_s_3, 0,'svr_grp');
						
						var job_ids = '';
						for(let i = 0; i < grid.getDataLength(); i++) {
							var job_id = getCellValue(gridObj_s_3, i, 'job_id');
							if(job_ids != '') {
								job_ids += "\n"; 
							}
							job_ids += job_id;  
						}
						   
						top.popDefJobGraphUdt(
								job_kind
								,job_work
								,''
								,''
								,svr_grp
								,job_ids
								,doc_gb
								,'list_del'
								,'Y'
								);
					}
			} else{
				var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
				if(len>0){
					var obj 	= $('#'+gridObj_s_3.id).data('gridObj');
					var grid 	= $('#'+gridObj_s_3.id).data('grid');
					
					var job_kind = '<%=s_job_kind%>';
					var job_work = '<%=s_job_work%>';
					var svr_grp = getCellValue(gridObj_s_3, 0,'svr_grp');  

					var job_ids = '';
					for(let i = 0; i < grid.getDataLength(); i++) {
						var job_id = getCellValue(gridObj_s_3, i, 'job_id');
						if(job_ids != '') {
							job_ids += "\n";
						}
						job_ids += job_id;
					}
					
					top.popDefJobGraph(
							job_kind 
							,job_work
							,''
							,''
							,svr_grp
							,job_ids
							,doc_gb
							,'list_del'
							);
				}
			}
		}); 
		
		
		$( "#btn_inss" ).button().unbind('click').click(function(){
			
			if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
			if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
			
			$('#f_2 #hid_inputs').empty();
			var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
			if(len>0){
				
				var aHtml = [];
				for(var i=0;i<len;i++){
					if(doc_gb=='41'){
						if($('#doc_etc_3').val()=='CTM'){
							aHtml.push("<input type='hidden' name='order_ymd' value='"+getCellValue(gridObj_s_3,i,'order_ymd')+"'  />");
							aHtml.push("<input type='hidden' name='order_id' value='"+getCellValue(gridObj_s_3,i,'order_id')+"'  />");
							aHtml.push("<input type='hidden' name='log_seq' value='"+getCellValue(gridObj_s_3,i,'log_seq')+"'  />");
						}else{
							aHtml.push("<input type='hidden' name='order_ymd' value='"+getCellValue(gridObj_s_3,i,'order_ymd')+"'  />");
							aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='log_seq' value='"+getCellValue(gridObj_s_3,i,'log_seq')+"'  />");
						}
						
					}else if(doc_gb=='31'){
						aHtml.push("<input type='hidden' name='job_work' value='"+getCellValue(gridObj_s_3,i,'job_work')+"'  />");
					//수정요청서 결재의뢰시 수정한내용이 있는 작업만 저장가능
					}else if(doc_gb=='03'){
						if(!getCellValue(gridObj_s_3,i,'udt_job_id')){
						alert('수정중인 작업들만 저장 가능합니다');  
						return false;    
						}
						for(var i=0;i<len;i++){
							aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />"); 
						}
					}else{
						if($('#doc_etc_3').val()=='CTM'){
							if(doc_gb=='01'||doc_gb=='02'||doc_gb=='03'){
								for(var i=0;i<len;i++){
									aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
									aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
								}
							}else{
								for(var i=0;i<len;i++){
									aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
									aHtml.push("<input type='hidden' name='sched_table' value='"+getCellValue(gridObj_s_3,i,'sched_table')+"'  />");
									aHtml.push("<input type='hidden' name='description' value='"+getCellValue(gridObj_s_3,i,'description')+"'  />");
								}
							}
							
						}else{
							aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
						}
					}
				}
				$('#f_2 #hid_inputs').html(aHtml.join(''));
				
			}
			
			$('#f_2 #doc_state').val('00');
			goPrc_doc('ins');
		});
		
		$( "#btn_jobs" ).button().unbind('click').click(function(){
			
			$(this).hide();
			$('#btn_line').show();
			$('#t_g_tmp2').hide();
			$('#t_g_tmp2_1').show();
			
			$('#g_tmp2').hide().data('hid','Y');
			$('#g_tmp2_1').show().data('hid','N');
			var gridObj_s_2_1 = $('#g_tmp2_1').data('gridObj');
			if(gridObj_s_2_1==null){
				gridObj_s_2_1 = {
						id : "g_tmp2_1"
						,colModel:[
							{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
							,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work':'job_id',id:(doc_gb=='31')?'job_work':'job_id',name:(doc_gb=='31')?'업무코드':'작업ID',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellLeft'}
							,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work_nm':'job_nm',id:(doc_gb=='31')?'job_work_nm':'job_nm',name:(doc_gb=='31')?'업무명':'작업명',width:198,minWidth:198,headerCssClass:'cellCenter',cssClass:'cellLeft'}
					   		
							,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'cmd_owner',id:'cmd_owner',name:'실행계정',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				   			,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'실행명령어',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							
					   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		
					   		,{formatter:gridCellNoneFormatter,field:'job_kind',id:'job_kind',name:'job_kind',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'svr_grp',id:'svr_grp',name:'svr_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		
					   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'log_seq',id:'log_seq',name:'log_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		
					   		,{formatter:gridCellNoneFormatter,field:'order_id',id:'order_id',name:'order_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'discription',id:'discription',name:'discription',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'sched_table',id:'sched_table',name:'sched_table',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'udt_job_id',id:'udt_job_id',name:'udt_job_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 					   		,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'cmd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   	]
						,rows:[]
				};
				
				viewGrid_1(gridObj_s_2_1,"ly_g_tmp2"); 
// 				viewGrid_1(gridObj_s_2_1,'ly_g_tmp2'+gridObj_s_2_1.id,{enableColumnReorder:true},'AUTO');
				
				$('#'+gridObj_s_2_1.id).data('grid').onContextMenu.subscribe(function (e) {
					e.preventDefault();
					
					$('#contextMenu_sJobs_01').removeClass('ui-state-disabled').unbind('click').click(function(){
						setGridSelectedRowsAll(gridObj_s_2_1);
					});
					
					var aSelRow = new Array;
					aSelRow = $('#'+gridObj_s_2_1.id).data('grid').getSelectedRows();
					if(aSelRow.length>0){
						$('#contextMenu_sJobs_02').removeClass('ui-state-disabled').unbind('click').click(function(){
							var obj = $('#g_jobs').data('gridObj');
							var iAddRow = 0;
							for(var i=0;i<aSelRow.length;i++){
								if(doc_gb=='31'){
									var job_work = getCellValue(gridObj_s_2_1,aSelRow[i],'job_work');
									var job_work_nm = getCellValue(gridObj_s_2_1,aSelRow[i],'job_work_nm');
									
									var job_kind = getCellValue(gridObj_s_2_1,aSelRow[i],'job_kind');
									var svr_grp = getCellValue(gridObj_s_2_1,aSelRow[i],'svr_grp');
									
									var key = job_work;
									
									if(!(aKey.indexOf(key)>-1)){
										obj.grid_idx++;
										var row = {
												job_work:job_work
												,job_work_nm:job_work_nm
												
												,job_kind:job_kind
												,svr_grp:svr_grp
												
												,grid_idx:obj.grid_idx
										};
										
										aKey.push(key);
										addGridRow(obj,row);
										
										iAddRow++;
									}
								}else{
									var job_id = getCellValue(gridObj_s_2_1,aSelRow[i],'job_id');
									var ver_seq = getCellValue(gridObj_s_2_1,aSelRow[i],'ver_seq');
									var job_nm = getCellValue(gridObj_s_2_1,aSelRow[i],'job_nm');
									
									var order_ymd = getCellValue(gridObj_s_2_1,aSelRow[i],'order_ymd');
									var log_seq = getCellValue(gridObj_s_2_1,aSelRow[i],'log_seq');
									
									var order_id = getCellValue(gridObj_s_2_1,aSelRow[i],'order_id');
									
									var description = getCellValue(gridObj_s_2_1,aSelRow[i],'description');
									var sched_table = getCellValue(gridObj_s_2_1,aSelRow[i],'sched_table');

									var cmd_node = getCellValue(gridObj_s_2_1,aSelRow[i],'cmd_node');
									var cmd_owner = getCellValue(gridObj_s_2_1,aSelRow[i],'cmd_owner');
									var cmd = getCellValue(gridObj_s_2_1,aSelRow[i],'cmd');
									var udt_job_id = getCellValue(gridObj_s_2_1,aSelRow[i],'udt_job_id');
									
									var key = job_id;
									
									if(!(aKey.indexOf(key)>-1)){
										obj.grid_idx++;
										var row = {
												job_id:job_id
												,ver_seq:ver_seq
												,job_nm:job_nm
												
												,order_ymd:order_ymd
												,log_seq:log_seq
												
												,order_id:order_id
												,description:description
												,sched_table:sched_table
												
												,cmd_node:cmd_node
												,cmd_owner:cmd_owner
												,cmd:cmd 
												,udt_job_id:udt_job_id
												
												,grid_idx:obj.grid_idx
										};
										
										aKey.push(key);
										addGridRow(obj,row);
										
										iAddRow++;
									}
								}
								
							}
							if( (doc_gb=='03'||doc_gb=='13')  && iAddRow>0){
								$('#btn_job_view').hide();
								$('#btn_report').hide();
								$('#ly_doc03_text').show();
							}
							$('#ly_ContextMenu_sJobs').hide();
						});
					}else{
						$('#contextMenu_sJobs_02').addClass('ui-state-disabled').unbind('click');
					}
						
					$( "#ly_ContextMenu_sJobs" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
				});
				
				if(doc_gb=='41'){
					if($('#doc_etc_3').val()=='CTM') getAutoJobErrList_ctm($('#doc_etc_1').val());
					else getAutoJobErrList($('#doc_etc_1').val());
				}else if(doc_gb=='31'){
					getAutoWorkList($('#s_job_kind').val(), $('#s_svr_grp').val());
				}else{
					if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
					else {
// 						alert($('#s_svr_grp').val());
// 						alert(doc_gb);
						getAutoDefJobList(doc_gb, $('#s_job_kind').val(), $('#s_svr_grp').val());
					}
				} 
			}
			
		});
		
		//의뢰자 금지어조회
		getUserDetail('<%=sContextPath %>','<%=SS_USER_CD %>');  
		//의뢰자 그룹 금지어조회    
		getUserGroupDetail('<%=sContextPath %>','<%=SS_USER_CD %>');
		
		$( "#btn_line" ).button().unbind('click').click(function(){
			$(this).hide();
			$('#btn_jobs').show();
			$('#t_g_tmp2').show();
			$('#t_g_tmp2_1').hide();
			
			$('#g_tmp2').show().data('hid','N');
			$('#g_tmp2_1').hide().data('hid','Y');
		});
		
		$( "#btn_report" ).button().unbind('click').click(function(){
			
			//환경설정 > 기본설정의 최소 결재자 수 비교
			var approval_count = $('#'+gridObj_s_2.id).data('dataView').getLength();

			if(parseInt(approval_count) < <%=user_approval_count%>){
				alert("최소 결재 수보다 적습니다. 최소 결재 수 : "+<%=user_approval_count%>+"명");
				return false;
			}
			
			var fb_cmd = $( "#user_fb_cmd" ).val() + ',' +  $( "#group_fb_cmd" ).val();
<%-- 			var fb_cmd = '<%=fb_cmd %>'; --%> 
			var arr_fb_cmd = fb_cmd.split(',');
			let set_fb_cmd = new Set(arr_fb_cmd); 
			set_fb_cmd.forEach(function(element){
				arr_fb_cmd.push(element);
			})
// 			ie에 안먹힘
// 			arr_fb_cmd = Array.from(set_fb_cmd);
			
			var checkShellContents_result = "";
			var job_command = "";
			var r_msg = "";
			var chk_udt = "";
			if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
			if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
			if( isNullInput($('#f_2 #approval_line_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[결재선]","") %>') ) return false;
			
			$('#f_2 #hid_inputs').empty();
			var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
			
			if(len>0){
				
				var aHtml = [];
				for(var i=0;i<len;i++){
					//수정요청서 결재의뢰시 수정한내용이 있는 작업만 의뢰가능
					if(doc_gb=='03'){
						if(!getCellValue(gridObj_s_3,i,'udt_job_id')){
							alert('수정중인 작업들만 결재요청 가능합니다!');
							return false;  
							}
						for(var i=0;i<len;i++){
							aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />"); 
						}
					}
				}
				$('#checkShellContents_result').val(r_msg);
				$('#f_2 #hid_inputs').html(aHtml.join(''));
				
			}else{
				if(doc_gb=='31') alert('[업무] <%=CommonUtil.getMessage("ERROR.16") %>');
				else alert('[작업] <%=CommonUtil.getMessage("ERROR.16") %>');
				return false;
			}
			
			if($('#'+gridObj_s_2.id).data('dataView').getLength()==0){
				alert('<%=CommonUtil.getMessage("ERROR.30") %>');
				return false;
			}
			
			$('#f_2 #doc_state').val('01');
			
			goPrc_doc('ins');
			 
		});
		
		if(doc_gb=='02'||doc_gb=='12') doc_gb_nm = "<span style='color:red;'>"+doc_gb_nm+"</span>";
		else if(doc_gb=='03'||doc_gb=='13') doc_gb_nm = "<span style='color:blue;'>"+doc_gb_nm+"</span>";
// 		dlPop02('dl_tmp',doc_gb_nm,1000,500,false,function(){getMyList();});
		dlPop02('dl_tmp',doc_gb_nm,1200,600,false,true);
		
		$("#doc_etc_1").val('<%=curOrderYmd %>').unbind('click').click(function() {
			if(doc_gb=='31') dpCalMin(this.id,'yymmdd','<%=curOrderYmd %>');
			else dpCal(this.id,'yymmdd');
		});
		
		
		initIme();
	}
	
	function getApprovalLineConfUserList(doc_gb,approval_line_cd){
		var a_approval_line_cd = '';

		if(doc_gb=='01' || doc_gb=='02'|| doc_gb=='03') a_approval_line_cd = 'A1';
		else if(doc_gb=='11'||doc_gb=='12'||doc_gb=='13' || doc_gb=='21' || doc_gb=='31') a_approval_line_cd = 'A2';
		else a_approval_line_cd = 'A';
		
		doc_etc_34 = $('#doc_etc_34').val();
		if('<%=CommonUtil.getMessage("SYSTEM.GB")%>' != 'D'){
			if((doc_etc_34 == 'IPL' || doc_etc_34 == 'IPL_D' )&&(doc_gb == '01' || doc_gb == '03')) {
				a_approval_line_cd = 'A3';
			}
		}

		if(approval_line_cd=='') a_approval_line_cd = '';
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=approvalLineConfUserList&a_approval_line_cd='+a_approval_line_cd+'&s_approval_line_cd='+approval_line_cd;
		
		var xhr = new XHRHandler( url, null
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
						//alert('접속에러');
						return false;
					}
					if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
						goCommonError('<%=sContextPath %>','_self',$(xmlDoc).find('msg_code').text());
						return false;
					}
					$(xmlDoc).find('doc').each(function(){
						
						var items = $(this).find('items');
						
						var rowsObj = new Array();
						
						if(items.attr('cnt')=='0'){
						}else{
							
							items.find('item').each(function(i){
								var approval_line_cd = $(this).find('approval_line_cd').text();
								var approval_seq = $(this).find('approval_seq').text();
								
								var approval_user_cd = $(this).find('approval_user_cd').text();
								var approval_user_nm = $(this).find('approval_user_nm').text();
								var approval_dept_nm = $(this).find('approval_dept_nm').text();
								var approval_duty_nm = $(this).find('approval_duty_nm').text();
								
								var approval_order = $(this).find('approval_order').text();
								var approval_gb = $(this).find('approval_gb').text();
								var approval_gb_nm = $(this).find('approval_gb_nm').text();
								
								rowsObj.push({'grid_idx':i
												,'approval_line_cd':approval_line_cd
												,'approval_seq':approval_seq
												
												,'approval_user_cd':approval_user_cd
												,'approval_user_nm':'['+approval_dept_nm+']'+'['+approval_duty_nm+'] '+approval_user_nm
												
												,'approval_order':approval_order
												,'approval_gb':approval_gb
												,'approval_gb_nm':approval_gb_nm
												
								});
								
							});
						
						}
						var obj = $("#g_tmp2").data('gridObj');
						obj.rows = rowsObj;
						setGridRows(obj);
						
					});
				}
		, null );
		
		xhr.sendRequest();
	} 

	function goPrc_doc(flag){
		var workHour_yn  = "";
		var s_work_time = "<%=s_work_time%>";
		var e_work_time = "<%=e_work_time%>";
		var bizDay_yn = "<%=bizDay_yn%>";
		var end = "";
		
		if(flag == "ins" ){
			var today = new Date();
			
			var hh = ('0' + today.getHours()).slice(-2); 
			var mm = ('0' + today.getMinutes()).slice(-2);
			var curTime = ('0' + today.getHours()).slice(-2) + ('0' + today.getMinutes()).slice(-2);
			
			//업무시간 외 또는 휴일이면 해당문서는 즉시 승인, 결재선 후결처리 2021.08.06 이상훈 
			if(curTime < s_work_time || curTime > e_work_time || bizDay_yn == 'false'){ 
				if( !confirm("업무시간이 아니거나 휴무일입니다." + "\n\n계속 진행 하시겠습니까?") ) return;  
				workHour_yn = 'N';   
			}
		}

		var f = document.f_2;

		if( !confirm("처리하시겠습니까?") ) return; 
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c0202_p&flag="+flag+"&workHour_yn="+workHour_yn+"&defJobYn=Y";
		f.submit();
	}
	
	function getCtmJobList(){ 
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&apply_gb=CTM&itemType=json&itemGb=defJobList';
		
		var xhr = new XHRHandler( url, f_s_ctm
				,function(){
					var json = null;
					try{
						json = $.parseJSON(this.req.responseText);
					}catch(e){
						var xmlDoc = this.req.responseXML;
						if(xmlDoc==null){
							try{viewProgBar(false);}catch(e){}
							//alert('접속에러');
							return false;
						}
						if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
							goCommonError('<%=sContextPath %>','_self',$(xmlDoc).find('msg_code').text());
							return false;
						}
					}
					
					var rowsObj = new Array();
					if(json.length=='0'){
					}else{
						rowsObj = json;
					}
					
					var gridObj_ctm = $("#g_ctm_search").data('gridObj');
					gridObj_ctm.rows = rowsObj;
					setGridRows(gridObj_ctm);
//						$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
					
					initIme();
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}


</script>

 