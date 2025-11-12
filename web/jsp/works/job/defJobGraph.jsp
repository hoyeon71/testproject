<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	
	String aGb[] = null;
	
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	
	String s_job_kind 		= CommonUtil.isNull(paramMap.get("s_job_kind"));
	
	String s_job_gb 		= CommonUtil.isNull(paramMap.get("s_job_gb"));
	String s_svr_grp 		= CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String s_svr_cg 		= CommonUtil.isNull(paramMap.get("s_svr_cg"));
	String s_job_work 		= CommonUtil.isNull(paramMap.get("s_job_work"));
	String s_job_grp 		= CommonUtil.isNull(paramMap.get("s_job_grp"));
	String s_cmd_node 		= CommonUtil.isNull(paramMap.get("s_cmd_node"));
	
	String s_approval_yn = CommonUtil.isNull(paramMap.get("s_approval_yn"));
	
	String s_job_class 	= CommonUtil.isNull(paramMap.get("s_job_class"));
	String s_user_cd 	= CommonUtil.isNull(paramMap.get("s_user_cd"));
	String s_group_cd 	= CommonUtil.isNull(paramMap.get("s_group_cd"));
	String s_doc_gb		= CommonUtil.isNull(paramMap.get("s_doc_gb"));
	String s_job_view   = CommonUtil.isNull(paramMap.get("s_job_view"));
	
	CommonBean wBean = null;
	if(!"".equals(s_job_work)) wBean = CommonUtil.getCustomCodeDetail("JOB_WORK",s_job_work);
	
	String s_plan_pt = CommonUtil.isNull(paramMap.get("s_plan_pt"));
	
	String s_cmd_node_opt = CommonUtil.isNull(paramMap.get("s_cmd_node_opt"));
	String s_job_grp_opt = CommonUtil.isNull(paramMap.get("s_job_grp_opt"));
	
	String cmdNodeOpt = "<option value=''>:: 작업서버전체 ::</option>";
	String jobGrpOpt = "<option value=''>:: 작업그룹 ::</option>";
	
	if(!"".equals(s_cmd_node_opt)){
		String aTmp[] = s_cmd_node_opt.split(",");
		for(int i=0;i<aTmp.length;i++){
			cmdNodeOpt+="<option value='"+aTmp[i]+"'>"+aTmp[i]+"</option>";
		}
	}
	if(!"".equals(s_job_grp_opt)){
		String aTmp[] = s_job_grp_opt.split(",");
		for(int i=0;i<aTmp.length;i++){
			jobGrpOpt+="<option value='"+aTmp[i]+"'>"+aTmp[i]+"</option>";
		}
	}
	
	/* 업무그룹 필터 추가 */
	List<CommonBean> wList = CommonUtil.getCustomCodeAndList("JOB_WORK"
			,new String[]{"s_use_yn","s_c_etc_4","s_c_etc_5","group_cd","dept_cd","ss_user_gb"}
			,new String[]{"Y",s_job_kind,s_svr_grp,SS_GROUP_CD,SS_DEPT_CD,SS_USER_GB}
		);
	/* 업무그룹 필터 추가 */
	
	/* 상세 검색 추가 */
	String aGbl[] 				= null;
	String sl_job_id 			= CommonUtil.isNull(paramMap.get("sl_job_id"));
	String sl_job_nm 			= CommonUtil.isNull(paramMap.get("sl_job_nm"));
	String sl_cmd_node 			= CommonUtil.isNull(paramMap.get("sl_cmd_node"));
	String s_user_nm 			= CommonUtil.isNull(paramMap.get("s_user_nm"));
	String sl_km 				= CommonUtil.isNull(paramMap.get("sl_km"));
	String s_cal_yn 			= CommonUtil.isNull(paramMap.get("s_cal_yn"));
	String s_confirm_yn 		= CommonUtil.isNull(paramMap.get("s_confirm_yn"));
	String s_cyclic_yn 			= CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
	String s_compare_diff_yn 	= CommonUtil.isNull(paramMap.get("s_compare_diff_yn"));
	String s_job_ids 			= CommonUtil.isNull(paramMap.get("s_job_ids"));
	/* 상세 검색 추가 */
	
	/* 카테고리로 분류 시 사용 */
	String category = CommonUtil.isNull(paramMap.get("category"));
	/* 카테고리로 분류 시 사용 */
	
	/*시스템구분 목록*/
	List<CommonBean> systemMenuList = (List)request.getAttribute("systemMenuList");
	String s_svr_grp_nm = "";
	String system_gb_nm_array = "";
	String system_gb_id_array = ""; 		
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
		
		if(s_svr_grp.equals(system_gb_id)){
			s_svr_grp_nm = system_gb_nm;
		}
	}
	
	String[] sGN = system_gb_nm_array.split(",");
	String[] aGrp = system_gb_id_array.split(",");  // (servlet.xml → DB)
	
	String s_job_work_nm = "";
	if(null != wBean) {
		s_job_work_nm = CommonUtil.isNull(wBean.getC_nm());
	}
	
	//기본설정 -> 금지어
	String fb_cmd = CommonUtil.getCustomCodeSV("FB_CMD");
	//로그인사용자 금지어
	UserBean userDetail = CommonUtil.getUserDetail(SS_USER_CD);
	//로그인사용자 그룹 금지어
	UserBean userGroupDetail = CommonUtil.getUserGroupDetail(SS_USER_CD);
 	
	String fb_cmd_group = "";
	if(!CommonUtil.isNull(userGroupDetail).equals("")) fb_cmd_group = userGroupDetail.getFb_cmd();    
	 
	fb_cmd = CommonUtil.isNull(userDetail.getFb_cmd()) + "," + CommonUtil.isNull(fb_cmd_group);

	/*결재선 최소 갯수 비교 변수*/
	int user_approval_count = Integer.parseInt(CommonUtil.getCustomCodeSV("USER_APPROVAL_COUNT"));

	
	List<CommonBean> topMenuList = (List)request.getAttribute("topMenuList");
	String s_job_kind_nm	= "";
	String menu_m_nm_array  = "";
	String config_id_array  = "";
	for(int i = 0; topMenuList != null & i < topMenuList.size(); i++) {
		CommonBean topMenuBean = topMenuList.get(i);
		
		String menu_m_cd 		= CommonUtil.isNull(topMenuBean.getMenu_m_cd());
		String menu_m_nm 		= CommonUtil.isNull(topMenuBean.getMenu_m_nm());
		String config_id		= CommonUtil.isNull(topMenuBean.getConfig_id());
		String menu_use_yn		= CommonUtil.isNull(topMenuBean.getUse_yn());
		String admin_yn			= CommonUtil.isNull(topMenuBean.getAdmin_yn());
		if( "N".equals(admin_yn) && "Y".equals(menu_use_yn)){
			if(!menu_m_nm_array.equals("")) menu_m_nm_array += ","; 
			menu_m_nm_array += menu_m_nm;
			if(!config_id_array.equals("")) config_id_array += ","; 
			config_id_array += config_id;
		}
		
		//if(s_svr_grp.equals(system_gb_id)) s_svr_grp_nm = system_gb_nm;
		if(s_job_kind.equals(config_id)) s_job_kind_nm = menu_m_nm;
	}
	
	String aKind[]		= config_id_array.split(",");
	String aKind_nm[]	= menu_m_nm_array.split(",");
	
	String s_work_time 	= CommonUtil.getCustomCodeSV("S_WORK_TIME") + CommonUtil.getCustomCodeSV_2("S_WORK_TIME");
	String e_work_time 	= CommonUtil.getCustomCodeSV("E_WORK_TIME") + CommonUtil.getCustomCodeSV_2("E_WORK_TIME");
	String cal_cd 		= CommonUtil.getCustomCodeSV("CAL_CD");
	String today 		= CommonUtil.getCurDate("YMD");
	boolean bizDay_yn 	= CommonUtil.isBizDay(today, cal_cd);
	
	/*서브 타이틀 변수 */
	String menuBNm 		= CommonUtil.isNull(paramMap.get("menuBNm"));
	
	/*작업그래프 버튼 클릭시 우측상단 리스트 버튼 숨기기 위한 변수*/
	String list_del		= CommonUtil.isNull(paramMap.get("list_del"));
	
	//doc03
	String doc_job_cd 		= CommonUtil.isNull(paramMap.get("doc_job_cd"));
	String edit_yn 			= CommonUtil.isNull(paramMap.get("edit_yn"));
	String compare_yn 		= CommonUtil.isNull(paramMap.get("compare_yn"));
	String doc_state 	    = CommonUtil.isNull(paramMap.get("doc_state"));
	String doc_cd	 	    = CommonUtil.isNull(paramMap.get("doc_cd"));
	String s_udt_job_ids 	= CommonUtil.isNull(paramMap.get("s_udt_job_ids"));
	String s_doc_etc_1 		= CommonUtil.isNull(paramMap.get("s_doc_etc_1"));
	
%>
<form id="f_checkShellContents" name="f_checkShellContents" method="post" onsubmit="return false;">
	<input type='hidden' id='checkShellContents_result' name='checkShellContents_result' />
</form>

<form id="f_plan" name="f_plan" method="post" onsubmit="return false;">
	<input type='hidden' id='s_job_kind' 		name='s_job_kind' 		value='<%=s_job_kind %>' 	/>
	<input type='hidden' id='s_job_gb' 			name='s_job_gb' 		value='<%=s_job_gb %>' 		/>
	<input type='hidden' id='s_svr_cg' 			name='s_svr_cg' 		value='<%=s_svr_cg %>' 		/>
	<input type='hidden' id='s_svr_grp' 		name='s_svr_grp' 		value='<%=s_svr_grp %>' 	/>
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td colspan='2' style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<form id="f_s_1" name="f_s_1" method="post" onsubmit="return false;">
					<input type='hidden' id='s_job_ids' name='s_job_ids' />
				</form>
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='lk_sort_yn' 		name='lk_sort_yn' 		value='Y' 						/>
					<input type='hidden' id='s_newday_h' 		name='s_newday_h' 		value='<%=new_day_h %>' 		/>
					<input type='hidden' id='s_svr_cg' 			name='s_svr_cg' 		value='<%=s_svr_cg %>' 			/>
					<input type='hidden' id='s_job_kind' 		name='s_job_kind' 		value='<%=s_job_kind %>' 		/>
					<input type='hidden' id='s_job_gb' 			name='s_job_gb' 		value='<%=s_job_gb %>' 			/>
					<input type='hidden' id='category' 			name='category' 		value='<%=category %>' 			/>
					
					<input type='hidden' id='s_svr_grp' 		name='s_svr_grp' 		value='<%=s_svr_grp %>' 		/>
					<input type='hidden' id='s_cmd_node_opt' 	name='s_cmd_node_opt' 	value='<%=s_cmd_node_opt %>'	/>
					<input type='hidden' id='s_job_grp_opt' 	name='s_job_grp_opt' 	value='<%=s_job_grp_opt %>' 	/>
					
<%-- 					<textarea id='s_udt_job_ids' name='s_udt_job_ids' style='display:none;' ><%=s_udt_job_ids %></textarea> --%>

					<input type='hidden' id='s_udt_job_ids' name='s_udt_job_ids' value='<%=s_udt_job_ids %>' />
					<input type='hidden' id='s_doc_etc_1'   name='s_doc_etc_1'   value='<%=s_doc_etc_1 %>' />
					<input type='hidden' id='doc_job_cd'    name='doc_job_cd'    value='<%=doc_job_cd %>' />
					<input type='hidden' id='edit_yn'       name='edit_yn'       value='<%=edit_yn %>' />
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:240px;'>
							<%-- <div style='float:left;padding-top:3px;width:60px;'>작업ID</div>
								<input type='text' id='g_job_id' name='g_job_id' value='<%=CommonUtil.isNull(paramMap.get("g_job_id")) %>' class='ime_disabled_u' style='width:160px;' />
							<div style='clear:both;' /> --%>
								
							<!-- list 상세 검색  -->
							<div style='float:left;padding-top:3px;width:70px;'>작업ID</div>
								<input type='text' id='sl_job_id' name='sl_job_id' value='<%=sl_job_id %>' class='ime_disabled_u' style='width:160px;' />
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>작업IDs</div>
							
								<%if(compare_yn.equals("Y")){%>
									<textarea id='s_job_ids' name='s_job_ids' class='ime_disabled_u' style='width:160px;height:70px;' ><%=s_udt_job_ids %></textarea>
								<%}else{%>
									<textarea id='s_job_ids' name='s_job_ids' class='ime_disabled_u' style='width:160px;height:70px;' ><%=s_job_ids %></textarea>
								<%}%>
								
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>작업명</div>
								<input type='text' id='sl_job_nm' name='sl_job_nm' value='<%=sl_job_nm %>' style='width:160px;' />
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>작업서버</div>
								<input type='text' id='sl_cmd_node' name='sl_cmd_node' value='<%=sl_cmd_node %>' style='width:160px;' />
							<div style='clear:both;' />
							<%-- 
							<div style='float:left;padding-top:3px;width:70px;'>담당자(%)</div>
								<input type='text' id='s_user_nm' name='s_user_nm' value='<%=s_user_nm %>' style='width:160px;' />
							<div style='clear:both;' />
							 --%>
							<div style='float:left;padding-top:3px;width:70px;'>KM(%)</div>
								<input type='text' id='sl_km' name='sl_km' value='<%=sl_km %>' class='ime_disabled_u' style='width:160px;' />
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>정기/비정기</div>
								<div class='cl_radio'>
								<input type='radio' name='s_cal_yn' id='s_cal_yn_a' value='' checked /><label for='s_cal_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(",");
									aGbl = "정기,비정기".split(",");
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_cal_yn' id='s_cal_yn_"+i+"' value='"+aGb[i]+"' "+( (s_cal_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_cal_yn_"+i+"'> "+aGbl[i]+"</label>");
									}
								%>
								</div>
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>Confirm</div>
								<div class='cl_radio'>
								<input type='radio' name='s_confirm_yn' id='s_confirm_yn_a' value='' checked /><label for='s_confirm_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_confirm_yn' id='s_confirm_yn_"+i+"' value='"+aGb[i]+"' "+( (s_confirm_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_confirm_yn_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
								</div>
							<div style='clear:both;' />
							<div style='float:left;padding-top:3px;width:70px;'>Cyclic</div>
								<div class='cl_radio'>
								<input type='radio' name='s_cyclic_yn' id='s_cyclic_yn_a' value='' checked /><label for='s_cyclic_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_cyclic_yn' id='s_cyclic_yn_"+i+"' value='"+aGb[i]+"' "+( (s_cyclic_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_cyclic_yn_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
								</div>
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>승인여부</div>
								<div class='cl_radio'>
								<input type='radio' name='s_approval_yn' id='s_approval_yn_a' value='' checked /><label for='s_approval_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_approval_yn' id='s_approval_yn_"+i+"' value='"+aGb[i]+"' "+( (s_approval_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_approval_yn_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
								</div>
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>승인후파일변경여부</div>
								<div class='cl_radio'>
								<input type='radio' name='s_compare_diff_yn' id='s_compare_diff_yn_a' value='' checked /><label for='s_compare_diff_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_compare_diff_yn' id='s_compare_diff_yn_"+i+"' value='"+aGb[i]+"' "+( (s_compare_diff_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_compare_diff_yn_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
								</div>
							<div style='clear:both;' />
							
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
							<!-- list 상세 검색  -->
							
							<!-- 우클릭 옵션을 위해 활성화  -->
							<input type='hidden' id='g_job_id' name='g_job_id' value='' class='ime_disabled_u' style='width:160px;' />
							<!-- 우클릭 옵션을 위해 활성화  -->
							
							<!-- <div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>그래프내 검색</span>
							</div> -->
						</li>
					</ul>
					
					<div id='ly_title' class='title_area' >
						<%if(wBean==null){ %>
							<%if("M".equals(s_job_class)){ %>
<%-- 							[<%=s_svr_grp_nm %>] <%=CommonUtil.getMessage("JOB.MAIN.NM") %> --%>
								<%=CommonUtil.getMessage("JOB.MAIN.NM") %>
							<%}%>
						<%}else{ %>
<%-- 							[<%=s_svr_grp_nm %>] <%=wBean.getC_nm() %> --%>
							<%=wBean.getC_nm() %>
						<%} %>
					</div>
				</form>
			</h4>
		</td>
	</tr>
	<tr>
		<td colspan='2' class='ui-works-border' style='vertical-align:top;' >
			<div id='ly_svg_wrap' style='overflow:scroll'>
				<svg xmlns='http://www.w3.org/2000/svg' id='ly_svg' >
					
					<g transform="translate(20,20)"></g>
					
					<style >
						.clusters rect {
						  fill: #ffffff;
						  stroke: #999;
						  stroke-width: 2.0px;
						}
						.clusters tspan {
						  font-family:맑은 고딕;font-size:18px;font-weight:bold;fill:#4374D9;
						}
						
						text {font-family:맑은 고딕;font-size:11px;}
						
						.rect_warn {stroke:#DE4F4F; stroke-width:2px;} 
						.rect_default {stroke:#999; stroke-width:2px;}
						.rect_sel {stroke:#4374D9; stroke-width:3px;}
						
						.edge_default {stroke:#999; stroke-width:1.5px;}
						.edge_dash_default {stroke:#999; stroke-width:1.5px; stroke-dasharray:5,5}
						.marker_default {fill:#999;}
						
						.edge_cond {stroke:#4374D9; stroke-width:1.9px;}
						.edge_dash_cond {stroke:#4374D9; stroke-width:1.9px; stroke-dasharray:5,5}
						.marker_cond {fill:#4374D9;}
						
						.edge_none {stroke:#fff;fill-opacity:0;stroke-opacity:0;}
						.marker_none {fill:#fff;fill-opacity:0;stroke-opacity:0;}
					</style>
				</svg>
			</div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div style='padding-top:5px;float:left;'>
						-[S]- : Success, -[E]- : Error, -[A]- : All, -[C]- : CTMCond, [O] : 최종오더일시
					</div>
					
					<span id='btn_write'>작업등록</span>
					<span id='btn_pdf' style='display:none'>Image Export</span>
					<span id='btn_appr'  style='display:none;'>결재요청</span>
					<span id='btn_grp_order' style='display:none;'>그룹오더</span>
					<span id='btn_grp_order_sm' style='display:none;'>그룹오더(SM)</span>
<!-- 					<span id='btn_plan_def' style='display:none;'>프로젝트등록</span> -->
					<span id='btn_plan_order' style='display:none;'>프로젝트오더</span>
					<span id='btn_plan_order_sm' style='display:none;'>프로젝트오더(SM)</span>
					
				</div>
			</h4>
		</td>
	</tr>
		
</table>

<div style="padding-top:3px;position:absolute;bottom:70px;right:40px;width:130px;height:58px;border:1px solid #000;z-index:1997;background:#ffffff;background:rgba(255,255,255,0.7);">
	<%
	out.println("<div style='padding:0px 3px 3px 3px;float:left;width:10px;' >");
	out.println("<span style='background:"+CommonUtil.getMessage("JOB.STATUS.GB.01.COLOR")+";' >&nbsp;&nbsp;</span>");
	out.println("</div>");
	out.println("<div style='padding:0px 3px 3px 3px;float:left;width:60px;' >");
	out.println("<span >승인</span>");
	out.println("</div><span id='node_cnt_01' class='cl_node_cnt' >0</span>");
	out.println("<div style='clear:both;' />");
	out.println("<div style='padding:0px 3px 3px 3px;float:left;width:10px;' >");
	out.println("<span style='background:"+CommonUtil.getMessage("JOB.STATUS.GB.03.COLOR")+";' >&nbsp;&nbsp;</span>");
	out.println("</div>");
	out.println("<div style='padding:0px 3px 3px 3px;float:left;width:60px;' >");
	out.println("<span >미승인</span>");
	out.println("</div><span id='node_cnt_03' class='cl_node_cnt' >0</span>");
	out.println("<div style='clear:both;' />");
	out.println("<div style='padding:0px 3px 3px 3px;float:left;width:10px;' >");
	out.println("<span style='border:1px dotted #000;' >&nbsp;&nbsp;</span>");
	out.println("</div>");
	out.println("<div style='padding:0px 3px 3px 3px;float:left;width:100px;' >");
	out.println("<span >No Jobs Found.</span>");
	out.println("</div>");
	out.println("<div style='clear:both;' />");
	%>
</div>

<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
	<div id='hid_inputs' style='display:none;'></div>
</form>

<ul id='ly_node_desc' style='width:300px;position:absolute;z-index:1;display:none;'>
	<li id='node_desc' style='padding:5px 10px 5px 10px;' ></li>
</ul>

<div id="dl_order" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_order' style='vertical-align:top;' >
			<div id="g_order" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_order' >작업오더</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<div id="dl_act" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_act' style='vertical-align:top;' >
			<div id="g_act" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_act' >작업결재</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_04' ><a href="#">작업정보/편집</a></li>
	
	<li id='contextMenu_01_01' ><a href="#">선후행추적</a></li>
	<li id='contextMenu_01_02' ><a href="#">선행추적</a></li>
	<li id='contextMenu_01_03' ><a href="#">후행추적</a></li>
	
	<li id='contextMenu_01_31' ><a href="#">변경이력</a></li>
	<li id='contextMenu_01_32' ><a href="#">승인후 파일변경비교</a></li>
	<li id='contextMenu_01_21' ><a href="#">결재문서</a></li>
	
	<%if(!"list_del".equals(list_del)){ %>
		<li class='ui-state-disabled'> ============== </li>
		<%if( !("CHK_C".equals(s_job_kind) || "IPL".equals(s_job_kind))
				&& ( ( ("99".equals(SS_USER_GB)) && "Y".equals(CommonUtil.getMessage("ERA.A.ORDER_YN")))
						|| !"Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.U")) )
		){ %>
		<!-- li id='contextMenu_01_11' ><a href="#">작업 [Order]</a></li-->
		<li id='contextMenu_01_13' ><a href="#">작업 [Order]</a></li>
		<%} %>
		
		<li id='contextMenu_01_12' ><a href="#">작업 [삭제]</a></li>
	<%} %>
</ul>

<script>
	var cond_post_fix = '<%=CommonUtil.getMessage("CTM.COND.POSTFIX") %>';
	
	var g = null;
	var render = null;
	var svg = null;
	var svg_g = null;
	var zoom = null;
	$(document).ready(function(){
		
		var resizeBody = function(){
			$('#ly_svg_wrap').width(0);
			$('#ly_svg_wrap').height(0);
			setTimeout(function(){
				$('#ly_svg_wrap').width($('#ly_svg_wrap').parent().width());
				$('#ly_svg_wrap').height($('#ly_svg_wrap').parent().height());
				
				if(svg!=null){
					var box = svg.node().getBBox();
					var svg_w = $('#ly_svg_wrap').width();
					var svg_h = $('#ly_svg_wrap').height();
					if(svg_w<box.width) svg_w = box.width;
					if(svg_h<box.height) svg_h = box.height;
					$('#ly_svg').attr('width',(svg_w+box.x+20)+'px').attr('height',(svg_h+box.y+20)+'px');
				}
			}, 350);
		};
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();
		
		var icons = null;
		
		/* 표 전환버튼 */
		<%if(!"list_del".equals(list_del)){ %>
			icons = "<div style='float:right'>";
			icons += "<a href='#' id='icon_list' title='List' style='height:15px;' ></a>";
			icons += "</div>";
			$('#ly_title').append(icons);
		<%}%>
		/* 표 전환버튼 */
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_minus' title='축소' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_plus' title='확대' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		$('#icon_plus').button({icons:{primary:'ui-icon-plus'},text:false}).click(function(e){
			zoom.scale(zoom.scale()*1.05).event(svg);
		});
		
		$('#icon_minus').button({icons:{primary:'ui-icon-minus'},text:false}).click(function(e){
			zoom.scale(zoom.scale()*0.95).event(svg);
		});
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		<%if(wBean!=null && "IPL".equals(s_job_kind)){%>
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_plan_pt' name='s_plan_pt'  >";
		<%
		aGb = CommonUtil.getMessage("PLAN.PT.GB").split(",");
		for(int i=0;i<aGb.length;i++){
		%>
		icons += "<option value='<%=aGb[i] %>' ><%=CommonUtil.getMessage("PLAN.PT.GB."+aGb[i]) %></option>";	
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		setSelectedValue(document.getElementById('s_plan_pt'),'<%=s_plan_pt %>');
		
		$("#s_plan_pt").unbind('change').change(function() {
			getDefJobList();
		});
		<%}%>
		
		<%-- 동일 메뉴의 다른 탭 화면과 필터 통일을 위해 승인여부 주석처리 
		icons = "<div style='float:right;padding-right:3px;<%if(c.indexOf("pop")>-1) out.print("display:none;"); %>'>";
		icons += "<select id='s_approval_yn' name='s_approval_yn' ><option value=''>승인여부</option><option value='Y'>승인</option></select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		setSelectedValue(document.getElementById('s_approval_yn'),'<%=s_approval_yn %>'); --%>
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_class' name='s_job_class' ><option value=''>::등급::</option><option value='M'><%=CommonUtil.getMessage("JOB.MAIN.NM") %></option>";
		<%if( CommonUtil.toArrayList(CommonUtil.getMessage("CUSTOM.CODE.GB").split(",")).contains("JOB_MAIN_01") ){ %>
		icons += "<option value='M_01'><%=CommonUtil.getMessage("JOB.MAIN_01.NM") %></option>";
		<%} %>
		<%if( CommonUtil.toArrayList(CommonUtil.getMessage("CUSTOM.CODE.GB").split(",")).contains("JOB_MAIN_02") ){ %>
		icons += "<option value='M_02'><%=CommonUtil.getMessage("JOB.MAIN_02.NM") %></option>";
		<%} %>
		<%
		aGb = CommonUtil.getMessage("JOB.CLASS").split(",");
		for(int i=0;i<aGb.length;i++){
		%>	
			icons += "<option value='<%=aGb[i] %>'><%=aGb[i] %></option>";
		<%}%>
		icons += "</select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		setSelectedValue(document.getElementById('s_job_class'),'<%=s_job_class %>');
		<%
		if(wBean==null){
			out.println("$('#s_job_class option[value!=\""+s_job_class+"\"]').remove();");
		}
		%>
		
		/* 담당 필터 추가 */
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_user_cd' name='s_user_cd' ><option value=''>전체</option>";
		icons += "<option value='<%=SS_USER_CD %>' >그룹</option>";
		icons += "</select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		setSelectedValue(document.getElementById('s_user_cd'),'<%=s_user_cd %>');
		/* 담당 필터 추가 */
		
		icons = "<div style='float:right;padding-right:3px;'>";
		//icons += "그룹 : <input type='text' id='s_job_grp' name='s_job_grp' class='ime_disabled_u' style='width:100px;' />";
		icons += "<select id='s_job_grp' name='s_job_grp' style='width:100px;' ><%=jobGrpOpt %></select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		//$('#s_job_grp').val('<%=s_job_grp%>');
		setSelectedValue(document.getElementById('s_job_grp'),'<%=s_job_grp %>');
		
		//$("#s_job_grp").unbind('change').change(function() {
		//	getDefJobList();
		//});
		
		/* 업무그룹 필터 추가 */
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_work' name='s_job_work' style='width:200px;'><option value=''  >:: 업무그룹 ::</option>";
<%
		for(int i=0;i<wList.size();i++){
			String group_cd 		= CommonUtil.isNull(wList.get(i).getGroup_cd(), "-1");
			String group_dept_cd 	= CommonUtil.isNull(wList.get(i).getGroup_dept_cd(), "-1");
			
			String gcd_chk = "";
			if( !"99".equals(SS_USER_GB) && !"98".equals(SS_USER_GB) ) {
				if(group_cd.equals(SS_GROUP_CD)) {
					gcd_chk = "Y";
				}
				if(group_dept_cd.equals(SS_DEPT_CD)) {
					gcd_chk = "N";
				}
			} else {
				gcd_chk = "Y";
			}
			
			if(gcd_chk.equals("")) {
				continue;
			}
			
			out.println(""
			+ "icons += \"<option value='" + CommonUtil.isNull(wList.get(i).getC_cd()) + "' gcd='" + gcd_chk + "' >["
			+ CommonUtil.isNull(wList.get(i).getC_cd()) + "] " + CommonUtil.isNull(wList.get(i).getC_nm()) + "</option>\""
			+	"");
		}	
%>
		icons += "</select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		setSelectedValue(document.getElementById('s_job_work'),'<%=s_job_work %>');
		/* 업무그룹 필터 추가 */
		
		icons = "<div style='float:right;padding-right:3px;'>";
		//icons += "서버 : <input type='text' id='s_cmd_node' name='s_cmd_node' style='width:100px;' />";
		icons += "<select id='s_cmd_node' name='s_cmd_node' style='width:120px;' ><%=cmdNodeOpt %></select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		//$('#s_cmd_node').val('<%=s_cmd_node%>');
		setSelectedValue(document.getElementById('s_cmd_node'),'<%=s_cmd_node %>');
		
		//$("#s_cmd_node").unbind('change').change(function() {
		//	getDefJobList();
		//});
		
		icons = "<div style='float:right;padding-right:3px;<%if(c.indexOf("pop")>-1) out.print("display:none;"); %>'>";
		icons += "Forecast : <input type='text' id='s_order_ymd' name='s_order_ymd' style='width:70px;' value='<%=s_order_ymd %>' />";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		$("#s_order_ymd").addClass("ime_disabled").addClass("mask-pint").attr("maxlength","8").keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;});
		$("#s_order_ymd").unbind('click').click(function() {
			dpCalMin(this.id,'yymmdd','<%=CommonUtil.getDateAddYMD(curOrderYmd,0,0,1) %>');
		});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getDefJobList();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getDefJobList();
				searchNode($('#g_job_id').val(),0);
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		/* 업무그룹 필터 추가 */
		$("#s_job_work").unbind('change').change(function() {
			setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_job_kind='+$('#s_job_kind').val()+'&s_svr_grp='+$('#s_svr_grp').val()+'&s_job_work='+encodeURIComponent($(this).val()),$('#s_job_grp').val() );
		});
		$("#s_job_work").trigger('change');
		/* 업무그룹 필터 추가 */
		
		/* 표 전환버튼 */
		$('#icon_list').button({icons:{primary:'ui-icon-list'},text:false}).click(function(e){
			goList();
		});
		/* 표 전환버튼 */
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			if(!$(e.target).is('#ly_node_desc *')) $('#ly_node_desc').hide();
			
			if($('#dl_order').data('dialog') !=null 
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_order *')){
				try{dlClose('dl_order');}catch(e){}
			}
		}).contextmenu(function(e){
			if($('#dl_order').data('dialog') !=null 
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_order *')){
				try{dlClose('dl_order');}catch(e){}
			}
		});
		
		g = new dagreD3.graphlib.Graph({compound:true}).setGraph({
			nodesep: 40
			,ranksep: 20
			,rankdir: 'TB'
			
			,marginx: 20
			,marginy: 20
		}).setDefaultEdgeLabel(function() { return {}; });
		
		render = new dagreD3.render();
		
		svg = d3.select("#ly_svg");
		svg_g = svg.select("g");
		
		setNodesTagColor(svg);
		
		zoom = d3.behavior.zoom().scaleExtent([.4, 1.6]).on("zoom", function() {
			//if(d3.event.sourceEvent.shiftKey) return false;
			
			var translates = [0,0];
			translates[0] = d3.event.translate[0];
			translates[1] = d3.event.translate[1];
			if(translates[0]<18){
				$('#ly_svg_wrap').scrollLeft($('#ly_svg_wrap').scrollLeft()+Math.abs(translates[0]));
				translates[0] = 20;
			}
			if(translates[1]<18){
				$('#ly_svg_wrap').scrollTop($('#ly_svg_wrap').scrollTop()+Math.abs(translates[1]));
				translates[1] = 20;
			}
			
			svg_g.attr("transform", "translate(" + translates + ")"+"scale(" + d3.event.scale + ")");
			
			var box = svg.node().getBBox();
			var svg_w = $('#ly_svg_wrap').width();
			var svg_h = $('#ly_svg_wrap').height();
			if(svg_w<box.width) svg_w = box.width;
			if(svg_h<box.height) svg_h = box.height;
			$('#ly_svg').attr('width',(svg_w+box.x+20)+'px').attr('height',(svg_h+box.y+20)+'px');
		});
		svg.call(zoom).on("dblclick.zoom",null).on("wheel.zoom",null).on("mousewheel.zoom",null);
		
		/*
		$('#ly_svg_wrap').bind('mousewheel',function(e){
			if(e.shiftKey){
				var delta = e.originalEvent.wheelDelta*(-1);
				$(this).scrollTop($(this).scrollTop()+delta);
			}
		});
		*/
		
		setTimeout(function(){
			getDefJobList();
		},400);
		
		$( "#btn_write" ).button().unbind('click').click(function(){
			top.popDefJobW('<%=s_job_kind %>','<%=CommonUtil.getMessage("JOB.KIND."+s_job_kind) %>','<%=s_svr_grp %>','<%=s_job_work %>');
		});
		$( "#btn_appr" ).button().unbind('click').click(function(){
			
			popDocWrite('31', '수행의뢰서(업무권한)');
			
			setTimeout(function(){
				if($('#approval_line_cd option').size() == 1){
					alert('<%=CommonUtil.getMessage("ERROR.55") %>');
					postHref('<%=sContextPath %>/works.do?c=c0201', '_self');    
					
				}else{
					$('#approval_line_cd').trigger('change');
				}
			}, 100);
		});
		
		<%if( "IPL".equals(s_job_kind) && ( "99".equals(SS_USER_GB) || ( wBean!=null && SS_GROUP_CD.equals(wBean.getGroup_cd()) ) ) ){%>
		
		$( "#btn_plan_def" ).show().button().unbind('click').click(function(){
			top.popPlanDef('<%=s_job_kind %>','<%=s_job_work %>','<%=s_svr_grp %>',$(this).data('plan_pt'));
		});
		
		$( "#btn_plan_order,#btn_plan_order_sm" ).show().button().unbind('click').click(function(){
			var permission_chk = false;
		<%if("99".equals(SS_USER_GB)){%>
			permission_chk = true;
		<%}%>
			if($(this).attr('id') == 'btn_grp_order_sm'){
				permission_chk = true;
			}
			if(permission_chk) {
				if($(this).attr('id')=='btn_plan_order'){
					if($( "#btn_plan_order" ).button( "option", "disabled" )) return false;
				}
				
				var flag = 'job_plan_order';
				if($(this).attr('id')=='btn_plan_order_sm') flag = 'job_plan_order_sm';
				
				var job_work_nm = $( "#btn_grp_order" ).data('job_work_nm');
				if( job_work_nm == '' || job_work_nm == undefined ) {
					job_work_nm = '<%=s_job_work_nm %>';
					
					$('#f_1 #hid_inputs').empty();
					$('#f_1 #hid_inputs').append("<input type='hidden' name='s_job_work' value='"+'<%=s_job_work %>'+"'  />");
				}
				
				var sGrp = '';
				if('<%=s_svr_grp %>' != '') {
					sGrp = '[<%=s_svr_grp %>]-';
				}
				sGrp += '[업무:' + job_work_nm + ']';
				
				if(flag=='job_plan_order_sm'){
					if(!confirm(sGrp + ' 프로젝트 작업을 [Simulation Order(<%=CommonUtil.getMessage("JOB.SM_ORDER.YMD") %>)]합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
				}else{
					if(!confirm(sGrp + ' 프로젝트 작업을 [Order(<%=curOrderYmd %>)]합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
				}
				
				//if(!confirm('<%=CommonUtil.getMessage("ERROR.49") %>')) return false;
				
				var f = document.f_plan;
				var s_plan_pt = $('#f_s #s_plan_pt option:selected').val();
				try{viewProgBar(true);}catch(e){}
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=c2101_act&flag="+flag+"&s_plan=<%=s_job_work %>&s_plan_pt="+s_plan_pt; 
				f.submit();
			} else {
				$("#btn_appr").trigger('click');
			}
		});
		
		<%}%> <%-- <%if( "IPL".equals(s_job_kind) && ( "99".equals(SS_USER_GB) || ( wBean!=null && SS_GROUP_CD.equals(wBean.getGroup_cd()) ) ) ){%> end --%>
		
		$( "#btn_grp_order,#btn_grp_order_sm" ).button().unbind('click').click(function(){
			var permission_chk = false;
		<%if("99".equals(SS_USER_GB)){%>
			permission_chk = true;
		<%}%>
			if($(this).attr('id') == 'btn_grp_order_sm'){
				permission_chk = true;
			}
			
			if(permission_chk) {
				if($(this).attr('id')=='btn_grp_order'){
					if($( "#btn_grp_order" ).button( "option", "disabled" )) return false;
				}
				
				var flag = 'job_grp_order';
				if($(this).attr('id')=='btn_grp_order_sm') flag = 'job_grp_order_sm';
				
				var job_work_nm = $( "#btn_grp_order" ).data('job_work_nm');
				if( job_work_nm == '' || job_work_nm == undefined ) {
					job_work_nm = '<%=s_job_work_nm %>';
					
					$('#f_1 #hid_inputs').empty();
					$('#f_1 #hid_inputs').append("<input type='hidden' name='job_work' value='"+'<%=s_job_work %>'+"'  />");
				}
				
				var url = "<%=sContextPath %>/works.do?c=c1601_act&flag="+flag+"&job_kind=<%=s_job_kind %>&svr_grp="+encodeURIComponent('<%=s_svr_grp %>');
				
				var sGrp = '';
				if('<%=s_svr_grp %>' != '') {
					sGrp = '[<%=s_svr_grp %>]-';
				}
				sGrp += '[업무:' + job_work_nm + ']';
				
	// 			var cmd_node = $( "#btn_grp_order" ).data('cmd_node');
	// 			if(cmd_node!=null&&cmd_node!=''){
	// 				url += ('&cmd_node='+cmd_node);
	// 				sGrp += ('[서버:'+cmd_node+']');
	// 			}
	// 			var job_grp = $( "#btn_grp_order" ).data('job_grp');
	// 			if(job_grp!=null&&job_grp!=''){
	// 				url += ('&job_grp='+job_grp);
	// 				sGrp += ('[그룹:'+job_grp+']');
	// 			}
				
				if(flag=='job_grp_order_sm'){
					if(!confirm(sGrp+' 작업을 [Simulation Order(<%=CommonUtil.getMessage("JOB.SM_ORDER.YMD") %>)]합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
				}else{
					if(!confirm(sGrp+' 작업을 [Order(<%=curOrderYmd %>)]합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
				}
				
				var noApprovalJobCnt = 0;
				g.nodes().forEach(function(v) {
					var node = g.node(v);
					if(cmd_node!=null&&cmd_node!=''&&node.cmd_node!=null&&cmd_node!=node.cmd_node){
						return true;
					}
					if(job_grp!=null&&job_grp!=''&&node.job_grp!=null&&job_grp!=node.job_grp){
						return true;
					}
					
					if(node.doc_state !=null && node.doc_state!='02') noApprovalJobCnt++;
				});
				
				if('Y'=='<%=CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.GRP") %>' && noApprovalJobCnt>0){
					if(!confirm('<%=CommonUtil.getMessage("ERROR.49") %>')) return false;
				}
				
				var f = document.f_1;
				
				var sess_user_gb = "<%=SS_USER_GB%>"; 
				
				// 상황실은 후결 처리   (관리자랑 동일)
	 			if ( sess_user_gb == "98" ) {
	 				fn_user_search_grp_order(flag, url);
				// 관리자는 즉시 ORDER
	 			} else {
				
					try{viewProgBar(true);}catch(e){}
					
					f.target = prcFrameId;
					f.action = url; 
					f.submit();
	 			}
	 		} else {
				$("#btn_appr").trigger('click');
			}
		});
		
		$( "#btn_pdf" ).button().unbind('click').click(function(){
			goPDF();
		});
	});
	
	
	
	// 의뢰자 선택
	function fn_user_search_grp_order(flag, order_url){
	
		var frm = document.f_1;
		
		var sHtml2="<div id='dl_tmp3' style='overflow:hidden;display:none;padding:0;border-top:1px solid blue;border-bottom:1px solid blue;border-left:1px solid blue;border-right:1px solid blue;'>";
		sHtml2+="<form id='form3' name='form3' method='post' onsubmit='return false;'>";
		sHtml2+="<table style='width:100%;height:280px;;border:none;'><tr><td style='vertical-align:top;height:100%;width:500px;'>";
		sHtml2+="<select name='ser_gubun' id='ser_gubun' style='height:28px;'>";
		sHtml2+="<option value='user_nm'>사용자명</option>";
		sHtml2+="<option value='user_id'>아이디</option>";
		sHtml2+="</select>";
		sHtml2+="&nbsp;";
		sHtml2+="<input type='text' name='ser_user_nm' id='ser_user_nm' />&nbsp;<span id='btn_usersearch'>검색</span>";
		sHtml2+="<table style='width:100%;height:100%;border:none;'>";
		sHtml2+="<tr><td id='ly_g_tmp3' style='vertical-align:top;' >";
		sHtml2+="<div id='g_tmp3' class='ui-widget-header ui-corner-all'></div>";
		sHtml2+="</td></tr>";
		sHtml2+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
		sHtml2+="<div align='right' class='btn_area_s'>";
		sHtml2+="<div id='ly_total_cnt3' style='padding-top:5px;float:left;'></div>";
		sHtml2+="</div>";
		sHtml2+="</h5></td></tr></table>";
		
		sHtml2+="</td></tr></table>";
		
		sHtml2+="</form>";
		
		$('#dl_tmp3').remove();
		$('body').append(sHtml2);
		
		dlPop01('dl_tmp3', "사용자 목록", 400, 325, false);
		
		var gridObj3 = {
			id : "g_tmp3"
			,colModel:[
				
				{formatter:gridCellNoneFormatter,field:'dept_nm',id:'dept_nm',name:'부서명',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
				,{formatter:gridCellNoneFormatter,field:'duty_nm',id:'duty_nm',name:'직책',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
				,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'사용자명',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
				,{formatter:gridCellNoneFormatter,field:'user_id',id:'user_id',name:'아이디',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
				,{formatter:gridCellNoneFormatter,field:'CHOICE',id:'CHOICE',name:'선택',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				
		   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
		};
		
		viewGrid_1(gridObj3,'ly_'+gridObj3.id);
		
		$("#ser_user_nm").focus();
		
		$('#ser_user_nm').placeholder().unbind('keypress').keypress(function(e){
			if(e.keyCode==13 && trim($('#ser_user_nm').val())!=''){				
				var ser_gubun = $("select[name='ser_gubun'] option:selected").val();	
				
				if($(this).val() == ""){
					alert("검색어를 입력해 주세요.");
					$("#ser_user_nm").focus();
					return;
				}
				
				getUserList_grp_order(ser_gubun, $(this).val(), "1", flag, order_url);
			}
		});
		
		
		$("#btn_usersearch").button().unbind("click").click(function(){
			var ser_gubun = $("select[name='ser_gubun'] option:selected").val();
			var ser_user_nm = $("#ser_user_nm").val();
			
			if(ser_user_nm == ""){
				alert("검색어를 입력해 주세요.");
				return;
			}
			getUserList_grp_order(ser_gubun, ser_user_nm, "1", flag, order_url);
		});
	}
	
	function getUserList_grp_order(gubun, text, btn, flag, order_url) {
		
		try{viewProgBar(true);}catch(e){}
		
		$('#ly_total_cnt3').html('');
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userList&p_search_gubun='+gubun+'&p_search_text='+encodeURIComponent(text);
		
		var xhr = new XHRHandler( url, null
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
						alert('세션이 만료되었습니다 다시 로그인해 주세요');
						return false;
					}
					
					if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
						goCommonError('','_self',$(xmlDoc).find('msg_code').text());
						return false;
					}
					$(xmlDoc).find('doc').each(function(){
						
						var items = $(this).find('items');
						var rowsObj = new Array();
						
						if(items.attr('cnt')=='0'){
						}else{
							items.find('item').each(function(i){
								
								var dept_nm = $(this).find("dept_nm").text();
								var duty_nm = $(this).find("duty_nm").text();
								var user_nm = $(this).find("user_nm").text();
								var user_cd = $(this).find("user_cd").text();
								var user_id = $(this).find("user_id").text();
											
								rowsObj.push({'grid_idx':i+1
									,'dept_nm':dept_nm
									,'duty_nm':duty_nm
									,'user_nm':user_nm
									,'user_id':user_id
									,'CHOICE':"<div><a href=\"javascript:goUserSeqSelect_grp_order('"+user_cd+"', '"+user_id+"', '"+user_nm+"', '"+btn+"', '"+flag+"', '"+order_url+"');\" ><font color='red'>[선택]</font></a></div>"
									,'user_cd':user_cd
								});								
							});
							
						}
						var obj = $("#g_tmp3").data('gridObj');
						obj.rows = rowsObj;
						setGridRows(obj);
						
						$('#ly_total_cnt3').html('[ TOTAL : '+items.attr('cnt')+' ]');
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function goUserSeqSelect_grp_order(cd, id, nm, btn, flag, order_url){
		
		dlClose('dl_tmp3');

		popApprovalInfo_grp_order(flag, cd, order_url);
	}
	
	function popApprovalInfo_grp_order(flag, cd, order_url) {
		
		var f = document.f_1;
		
		var headerObj 	= new Array();
		
		var hTmp1 		= "";
		var hTmp2 		= "";
		
		var ss_user_nm 			= "<%=SS_USER_NM%>";
		var user_cd 			= "<%=SS_USER_CD %>";
		var default_title 		= "";
		var post_approval_yn 	= "";
		
		if ( cd != "" ) {
			default_title 		= ss_user_nm + " 후결 처리";
			user_cd 			= cd;
			post_approval_yn 	= "Y";
		}
		
		hTmp1 += "<div class='cellTitle_1' >결재선</div>";
		hTmp2 += "<div class='cellContent_1' ><select id='pop_approval_line_cd' name='pop_approval_line_cd' style='height:17px;' ></select></div>";
		hTmp1 += "<div class='cellTitle_1' >제 목</div>";
		hTmp2 += "<div class='cellContent_1'><div class='gridInput_area' ><input type='text' name='pop_doc_title' id='pop_doc_title' value='"+default_title+"' style='width:100%;border:0px none;'></div></div>";
		hTmp1 += "<div class='cellTitle_1' style='height:80px;'>내 용</div>";
		hTmp2 += "<div class='cellContent_1' style='height:80px;'><div class='gridInput_area' ><textarea name='pop_doc_content' id='pop_doc_content' wrap='off' style='width:100%;height:75px;'>"+default_title+"</textarea></div></div>";
		headerObj.push({name:hTmp1,id_s:'c_1',id_e:'c_1'});
		headerObj.push({name:hTmp2,id_s:'c_2',id_e:'c_2'});
		var gridObj_s = {
			id : "g_act"
			,colModel:[
		  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구 분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내 용',width:395,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			   	
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
			,headerRowHeight:240
			,colspan:headerObj
			,vscroll:false
		};
		
		$('#'+gridObj_s.id).width(500);
		
		viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
		
		setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=pop_approval_line_cd&itemGb=approvalLineConfList&s_approval_cnt_yn=Y&s_user_cd='+user_cd);
		
		initIme();
		
		dlPop01('dl_act','그룹작업 [Order]',480,220,false);
		
		$( "#btn_act" ).button().unbind('click').click(function(){
			
			if( isNullInput($('#pop_approval_line_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[결재선]","") %>') ) return false;
			if( isNullInput($('#pop_doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
			if( isNullInput($('#pop_doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
			
			var aHtml = [];
			aHtml.push("<input type='hidden' name='doc_gb' 				value='11' 	/>");
			aHtml.push("<input type='hidden' name='doc_state' 			value='01'  />");
			aHtml.push("<input type='hidden' name='doc_etc_1' 			value='' />");
			aHtml.push("<input type='hidden' name='doc_etc_2' 			value='N' />");
			aHtml.push("<input type='hidden' name='doc_etc_3' 			value='<%=s_job_kind %>' />");
			aHtml.push("<input type='hidden' name='doc_title' 			value=''  />");
			aHtml.push("<input type='hidden' name='doc_content' 		value=''  />");
			aHtml.push("<input type='hidden' name='approval_line_cd' 	value='"+$('#pop_approval_line_cd').val()+"' />");
			aHtml.push("<input type='hidden' name='post_approval_yn' 	value='"+post_approval_yn+"' />");
			aHtml.push("<input type='hidden' name='now_user_cd' 		value='"+user_cd+"' />");
			
			$('#hid_inputs').append(aHtml.join(''));
			
			$("#hid_inputs [name='doc_title']").val($('#pop_doc_title').val());
			$("#hid_inputs [name='doc_content']").val($('#pop_doc_content').val());
			
			try{viewProgBar(true);}catch(e){}
			
			f.target = prcFrameId;
			f.action = order_url;
		
			f.submit();
			
			dlClose('dl_act');
		});
	}
	
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	/* 표 전환 작업 */
	function goList(){
		var f_s = document.f_s;
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=c1101&s_graph_group=Y";
		f_s.submit();
	}
	/* 표 전환 작업 */
	
	function goPDF(){
		/*
		$('#hid_inputs').empty();
		$('#hid_inputs').append("<input type='hidden' id='svg_t' name='svg_t' />");
		$('#hid_inputs').append("<input type='hidden' id='svg_w' name='svg_w' />");
		$('#hid_inputs').append("<input type='hidden' id='svg_h' name='svg_h' />");
		$('#hid_inputs').append("<input type='hidden' id='svg_x' name='svg_x' />");
		$('#hid_inputs').append("<input type='hidden' id='svg_y' name='svg_y' />");
		
		var box = svg.node().getBBox();
		$('#svg_t').val($('#ly_svg_wrap').html());
		$('#svg_w').val(box.width);
		$('#svg_h').val(box.height);
		$('#svg_x').val(box.x);
		$('#svg_y').val(box.y);
		
		var f_1 = document.f_1;
		
		f_1.target = "_blank";
		f_1.action = "<%=sContextPath %>/works.do?c=c1601_img&job_kind=<%=s_job_kind %>"; 
		f_1.submit();
		*/
		
		exportDataSvg($('#ly_svg_wrap').html(),'defJobGraph');
	}
	
	function goPrc(flag){
		
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c1101_p&flag="+flag; 
		f.submit();
	}
	
	function goJobAct(flag){
		
		var f = document.f_1;
		
		var sess_user_gb = "<%=SS_USER_GB%>"; 
		
		// 상황실은 후결 처리   (관리자랑 동일)
 		if ( sess_user_gb == "98" ) {
 			fn_user_search(flag);
		// 관리자는 즉시 ORDER
 		} else {
			try{viewProgBar(true);}catch(e){}
			
			f.target = prcFrameId;
			
			if(flag=='job_order') f.action = "<%=sContextPath %>/works.do?c=c1601_act&flag="+flag+"&order_ymd="+$('#order_ymd').val()+"&hold_yn="+$('#hold_yn').val();
			else f.action = "<%=sContextPath %>/works.do?c=c1601_act&flag="+flag; 
			
			f.submit();
 		}
	}
	
	
	// 의뢰자 선택
	function fn_user_search(flag){
	
		var frm = document.f_1;
		
		var sHtml2="<div id='dl_tmp3' style='overflow:hidden;display:none;padding:0;border-top:1px solid blue;border-bottom:1px solid blue;border-left:1px solid blue;border-right:1px solid blue;'>";
		sHtml2+="<form id='form3' name='form3' method='post' onsubmit='return false;'>";
		sHtml2+="<table style='width:100%;height:280px;;border:none;'><tr><td style='vertical-align:top;height:100%;width:500px;'>";
		sHtml2+="<select name='ser_gubun' id='ser_gubun' style='height:28px;'>";
		sHtml2+="<option value='user_nm'>사용자명</option>";
		sHtml2+="<option value='user_id'>아이디</option>";
		sHtml2+="</select>";
		sHtml2+="&nbsp;";
		sHtml2+="<input type='text' name='ser_user_nm' id='ser_user_nm' />&nbsp;<span id='btn_usersearch'>검색</span>";
		sHtml2+="<table style='width:100%;height:100%;border:none;'>";
		sHtml2+="<tr><td id='ly_g_tmp3' style='vertical-align:top;' >";
		sHtml2+="<div id='g_tmp3' class='ui-widget-header ui-corner-all'></div>";
		sHtml2+="</td></tr>";
		sHtml2+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
		sHtml2+="<div align='right' class='btn_area_s'>";
		sHtml2+="<div id='ly_total_cnt3' style='padding-top:5px;float:left;'></div>";
		sHtml2+="</div>";
		sHtml2+="</h5></td></tr></table>";
		
		sHtml2+="</td></tr></table>";
		
		sHtml2+="</form>";
		
		$('#dl_tmp3').remove();
		$('body').append(sHtml2);
		
		dlPop01('dl_tmp3', "사용자 목록", 400, 325, false);
		
		var gridObj3 = {
			id : "g_tmp3"
			,colModel:[
				
				{formatter:gridCellNoneFormatter,field:'dept_nm',id:'dept_nm',name:'부서명',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
				,{formatter:gridCellNoneFormatter,field:'duty_nm',id:'duty_nm',name:'직책',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
				,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'사용자명',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
				,{formatter:gridCellNoneFormatter,field:'user_id',id:'user_id',name:'아이디',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
				,{formatter:gridCellNoneFormatter,field:'CHOICE',id:'CHOICE',name:'선택',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				
		   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
		};
		
		viewGrid_1(gridObj3,'ly_'+gridObj3.id);
		
		$("#ser_user_nm").focus();
		
		$('#ser_user_nm').placeholder().unbind('keypress').keypress(function(e){
			if(e.keyCode==13 && trim($('#ser_user_nm').val())!=''){				
				var ser_gubun = $("select[name='ser_gubun'] option:selected").val();	
				
				if($(this).val() == ""){
					alert("검색어를 입력해 주세요.");
					$("#ser_user_nm").focus();
					return;
				}
				
				getUserList(ser_gubun, $(this).val(), "1", flag);
			}
		});
		
		
		$("#btn_usersearch").button().unbind("click").click(function(){
			var ser_gubun = $("select[name='ser_gubun'] option:selected").val();
			var ser_user_nm = $("#ser_user_nm").val();
			
			if(ser_user_nm == ""){
				alert("검색어를 입력해 주세요.");
				return;
			}
			getUserList(ser_gubun, ser_user_nm, "1", flag);
		});
	}
	
	function getUserList(gubun, text, btn, flag) {
		
		try{viewProgBar(true);}catch(e){}
		
		$('#ly_total_cnt3').html('');
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userList&p_search_gubun='+gubun+'&p_search_text='+encodeURIComponent(text);
		
		var xhr = new XHRHandler( url, null
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
						alert('세션이 만료되었습니다 다시 로그인해 주세요');
						return false;
					}
					
					if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
						goCommonError('','_self',$(xmlDoc).find('msg_code').text());
						return false;
					}
					$(xmlDoc).find('doc').each(function(){
						
						var items = $(this).find('items');
						var rowsObj = new Array();
						
						if(items.attr('cnt')=='0'){
						}else{
							items.find('item').each(function(i){
								
								var dept_nm = $(this).find("dept_nm").text();
								var duty_nm = $(this).find("duty_nm").text();
								var user_nm = $(this).find("user_nm").text();
								var user_cd = $(this).find("user_cd").text();
								var user_id = $(this).find("user_id").text();
											
								rowsObj.push({'grid_idx':i+1
									,'dept_nm':dept_nm
									,'duty_nm':duty_nm
									,'user_nm':user_nm
									,'user_id':user_id
									,'CHOICE':"<div><a href=\"javascript:goUserSeqSelect('"+user_cd+"', '"+user_id+"', '"+user_nm+"', '"+btn+"', '"+flag+"');\" ><font color='red'>[선택]</font></a></div>"
									,'user_cd':user_cd
								});								
							});
							
						}
						var obj = $("#g_tmp3").data('gridObj');
						obj.rows = rowsObj;
						setGridRows(obj);
						
						$('#ly_total_cnt3').html('[ TOTAL : '+items.attr('cnt')+' ]');
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function goUserSeqSelect(cd, id, nm, btn, flag){
		
		dlClose('dl_tmp3');
		popApprovalInfo(flag, cd);
	}
	
	function popApprovalInfo(flag, cd) {

		var f = document.f_1;
		
		var headerObj 	= new Array();
		
		var hTmp1 		= "";
		var hTmp2 		= "";
		
		var ss_user_nm 			= "<%=SS_USER_NM%>";
		var user_cd 			= "<%=SS_USER_CD %>";
		var default_title 		= "";
		var post_approval_yn 	= "";
		
		if ( cd != "" ) {
			default_title 		= ss_user_nm + " 후결 처리";
			user_cd 			= cd;
			post_approval_yn 	= "Y";
		}

		hTmp1 += "<div class='cellTitle_1' >결재선</div>";
		hTmp2 += "<div class='cellContent_1' ><select id='pop_approval_line_cd' name='pop_approval_line_cd' style='height:17px;' ></select></div>";
		hTmp1 += "<div class='cellTitle_1' >제 목</div>";
		hTmp2 += "<div class='cellContent_1'><div class='gridInput_area' ><input type='text' name='pop_doc_title' id='pop_doc_title' value='"+default_title+"' style='width:100%;border:0px none;'></div></div>";
		hTmp1 += "<div class='cellTitle_1' style='height:80px;'>내 용</div>";
		hTmp2 += "<div class='cellContent_1' style='height:80px;'><div class='gridInput_area' ><textarea name='pop_doc_content' id='pop_doc_content' wrap='off' style='width:100%;height:75px;'>"+default_title+"</textarea></div></div>";
		headerObj.push({name:hTmp1,id_s:'c_1',id_e:'c_1'});
		headerObj.push({name:hTmp2,id_s:'c_2',id_e:'c_2'});
		var gridObj_s = {
			id : "g_act"
			,colModel:[
		  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구 분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내 용',width:395,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			   	
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
			,headerRowHeight:240
			,colspan:headerObj
			,vscroll:false
		};

		$('#'+gridObj_s.id).width(500);
		
		viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
		
		setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=pop_approval_line_cd&itemGb=approvalLineConfList&s_approval_cnt_yn=Y&s_user_cd='+user_cd);
		
		initIme();
		
		dlPop01('dl_act','작업 [Order]',480,220,false);
		
		$( "#btn_act" ).button().unbind('click').click(function(){
			
			if( isNullInput($('#pop_approval_line_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[결재선]","") %>') ) return false;
			if( isNullInput($('#pop_doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
			if( isNullInput($('#pop_doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
			
			var aHtml = [];
			aHtml.push("<input type='hidden' name='doc_gb' 				value='11' 	/>");
			aHtml.push("<input type='hidden' name='doc_state' 			value='01'  />");
			aHtml.push("<input type='hidden' name='doc_etc_1' 			value='"+$('#order_ymd').val()+"' />");
			aHtml.push("<input type='hidden' name='doc_etc_2' 			value='"+$('#hold_yn').val()+"' />");
			aHtml.push("<input type='hidden' name='doc_etc_3' 			value='<%=s_job_kind %>' />");
			aHtml.push("<input type='hidden' name='doc_title' 			value=''  />");
			aHtml.push("<input type='hidden' name='doc_content' 		value=''  />");
			aHtml.push("<input type='hidden' name='approval_line_cd' 	value='"+$('#pop_approval_line_cd').val()+"' />");
			aHtml.push("<input type='hidden' name='post_approval_yn' 	value='"+post_approval_yn+"' />");
			aHtml.push("<input type='hidden' name='now_user_cd' 		value='"+user_cd+"' />");
			
			$('#hid_inputs').append(aHtml.join(''));
			
			$("#hid_inputs [name='doc_title']").val($('#pop_doc_title').val());
			$("#hid_inputs [name='doc_content']").val($('#pop_doc_content').val());
			
			try{viewProgBar(true);}catch(e){}
			
			f.target = prcFrameId;
			
			if(flag=='job_order') f.action = "<%=sContextPath %>/works.do?c=c1101_act&flag="+flag+"&order_ymd="+$('#order_ymd').val()+"&hold_yn="+$('#hold_yn').val();
			else f.action = "<%=sContextPath %>/works.do?c=c1101_act&flag="+flag;
		
			f.submit();
			
			dlClose('dl_act');
		});
	}
	
	
	//svg
	function setNodesTagColor(svg){
		var defs = svg.append('svg:defs');
		
		var job_status = new Array();
		<%
		out.println("job_status.push({'id':'01','c':'"+CommonUtil.getMessage("JOB.STATUS.GB.01.COLOR")+"'});");
		out.println("job_status.push({'id':'03','c':'"+CommonUtil.getMessage("JOB.STATUS.GB.03.COLOR")+"'});");
		out.println("job_status.push({'id':'NONE','c':'#ffffff'});");
		%>
			
		for(var i=0;i<job_status.length;i++){
			defs.append("svg:pattern").attr("id", "tag_"+job_status[i].id).attr("width", '100%').attr("height", '100%').attr("x", 0).attr("y", 0).attr("patternUnits", "objectBoundingBox")
		    .append("svg:rect").attr("fill", job_status[i].c).attr("width", 15).attr("height", '100%').attr("x", 0).attr("y", 0);
		}
	}	
	
	
	/////////////////
	/*
	function gRemoveAll(){
		g.edges().forEach(function(v) {
			g.removeEdge(v);
		});
		g.nodes().forEach(function(v) {
			g.removeNode(v);
		});
	}
	*/
	
	/*
	linear - piecewise linear segments, as in a polyline.
	linear-closed - close the linear segments to form a polygon.
	step - alternate between horizontal and vertical segments, as in a step function.
	step-before - alternate between vertical and horizontal segments, as in a step function.
	step-after - alternate between horizontal and vertical segments, as in a step function.
	basis - a B-spline, with control point duplication on the ends.
	basis-open - an open B-spline; may not intersect the start or end.
	basis-closed - a closed B-spline, as in a loop.
	bundle - equivalent to basis, except the tension parameter is used to straighten the spline.
	cardinal - a Cardinal spline, with control point duplication on the ends.
	cardinal-open - an open Cardinal spline; may not intersect the start or end, but will intersect other control points.
	cardinal-closed - a closed Cardinal spline, as in a loop.
	monotone - cubic interpolation that preserves monotonicity in y.
	*/
	
	function translateEdge(e, dx, dy) {
	    e.points.forEach(function (p) {
	        p.x = p.x + dx;
	        p.y = p.y + dy;
	    });
	}
	function calcPoints(e) {
		 var edge = g.edge(e),
	      tail = g.node(e.v),
	      head = g.node(e.w),
	      points = edge.points.slice(1, edge.points.length - 1);
		  points.unshift(intersectRect(tail, points[0]));
		  points.push(intersectRect(head, points[points.length - 1]));
	    
	    return d3.svg.line()
	    .x(function(d) { return d.x; })
	    .y(function(d) { return d.y; }).interpolate("basis")(points);
	}
	function intersectRect(node, point) {
		var x = node.x;
		var y = node.y;
		
		// Rectangle intersection algorithm from:
		var dx = point.x - x;
		var dy = point.y - y;
		var w = node.width / 1.7;
		var h = node.height / 1.5;
		
		var sx, sy;
		if (Math.abs(dy) * w > Math.abs(dx) * h) {
		  // Intersection is top or bottom of rect.
		  if (dy < 0) {
		    h = -h;
		  }
		  sx = dy === 0 ? 0 : h * dx / dy;
		  sy = h;
		} else {
		  // Intersection is left or right of rect.
		  if (dx < 0) {
		    w = -w;
		  }
		  sx = w;
		  sy = dx === 0 ? 0 : w * dy / dx;
		}
		
		return {x: x + sx, y: y + sy};
	}
	function dragEvent(){
		var nodeDrag = d3.behavior.drag()
		.on("dragstart", function(d){
			d3.event.sourceEvent.stopPropagation();
		})
		.on("drag", function(d){
			var node = d3.select(this);
	        var selectedNode = g.node(d);
			var prevX = selectedNode.x;
			var prevY = selectedNode.y;
			
			if( selectedNode.id.indexOf('__g')==0 ) return false;
			//$('#'+selectedNode.id).data('drag','Y');
			
		    selectedNode.x += d3.event.dx;
		    selectedNode.y += d3.event.dy;
			node.attr('transform', 'translate(' + selectedNode.x + ',' + selectedNode.y + ')');
	
			var dx = selectedNode.x - prevX;
			var dy = selectedNode.y - prevY;
			
			var arrows = render.arrows();
			g.edges().forEach(function (e) {
				if (e.v == d || e.w == d) {
					var edge = g.edge(e.v, e.w);
					translateEdge(edge, dx, dy);
					
					//id에 ,들어갈 시 오류
					var edgeId = edge.id.replace(",", "\\,");
					
					$('#' + edgeId).find('path').attr('d', calcPoints(e));
					
// 					var label = $('#L_' + edge.id);
// 					var label = $("[id='L_" + edgeId + "']");
					var label = $('#L_' + edgeId);
					var xforms = label.attr('transform');
					if (xforms != "") {
						var parts  = /translate\(\s*([^\s,)]+)[ ,]?([^\s,)]+)?/.exec(xforms);
						var X = parseInt(parts[1])+dx, Y = parseInt(parts[2])+dy;
						if (isNaN(Y)) Y = dy;
						label.attr('transform','translate('+X+','+Y+')');
					}            
					
					var cl_path = $('#' + edgeId).find('path').attr('class');
					var cl_marker = $('#' + edgeId).find('marker').attr('class');
					
					d3.select('#' + edgeId + ' defs *').remove();
					arrowhead = arrows[edge.arrowhead];
					arrowhead(d3.select('#' + edgeId + ' defs'), edge.arrowheadId, edge, "arrowhead");
					
					$('#' + edgeId).find('path').attr('class',cl_path);
					$('#' + edgeId).find('marker').attr('class',cl_marker);
				}
			});
			
		})
		.on("dragend",function(d){
			var selectedNode = g.node(d);
			setTimeout(function(){
				$('#'+selectedNode.id).data('drag','N');
			},300);
			
		});
		
		nodeDrag.call(svg.selectAll("g.node"));
	}
	
	function g_hasNode(k){
		return mNode.containsKey(k);
	}
	function g_hasEdge(s,t){
		return mEdge.containsKey(s+'-'+t);
	}
	function g_setParent(k,v){
		mParent.put(k,v);
	}
	function g_setNode(k,o){
		mNode.put(k,o);
	}
	function g_setEdge(s,t,l){
		mEdge.put( s+'-'+t, { id:s+'-'+t,label: l, lineInterpolate:'basis',s:s,t:t } );
	}
	function g_sets(){
		g.edges().forEach(function(v) {
			if(!mEdge.containsKey(g.edge(v).id)) g.removeEdge(v);
		});
		g.nodes().forEach(function(v) {
			if(!mNode.containsKey(g.node(v).id)) g.removeNode(v);
		});
		
		var nodes = mNode.keys();
		for(var i=0;i<nodes.length;i++){
			g.setNode(nodes[i], mNode.get(nodes[i]));
		}
		var parents = mParent.keys();
		for(var i=0;i<parents.length;i++){
			g.setParent(parents[i], mParent.get(parents[i]));
		}
		var edges = mEdge.keys();
		for(var i=0;i<edges.length;i++){
			g.setEdge( mEdge.get(edges[i]).s, mEdge.get(edges[i]).t, mEdge.get(edges[i]) );
		}
		
	}
	
	function gRender(){
		for(var i=0;i<aGrpEdge.length;i++){
			var gs = mGrpEdgeV.get('__gs'+aGrpEdge[i].s.replace('__g',''));
			var gt = mGrpEdgeV.get('__gt'+aGrpEdge[i].t.replace('__g',''));
			var _gs = mGrpEdgeV.get('___gs'+aGrpEdge[i].s.replace('__g',''));
			var _gt = mGrpEdgeV.get('___gt'+aGrpEdge[i].t.replace('__g',''));
			if(gs !=null && gs.length>0 && gt !=null && gt.length>0 && _gs==_gt){
				for(var j=0;j<gs.length;j++){
					var v_in_job_id = gs[j];
					
					for(var k=0;k<gt.length;k++){
						var v_job_id = gt[k];
						g_setEdge(v_in_job_id,v_job_id,'');
					}
				}
			}
		}
		g_sets();
		$( "#btn_pdf" ).hide();
		$('#ly_svg g').empty();
		
// 		for (const index of g.nodes()) {
// 			var node = g.node(index);
// 			if(node == undefined) continue;
// 			node.rx = node.ry = 5;	
			
// 			$('#ly_svg').data(node.id,node);
			
// 			if($('#node_cnt_'+node.job_status).length>0 ) $('#node_cnt_'+node.job_status).html(parseInt($('#node_cnt_'+node.job_status).html(),10)+1);
// 		}
		
		g.nodes().forEach(function(v) {
			var node = g.node(v);
			if(node == undefined) return;
			
			node.rx = node.ry = 5;
			$('#ly_svg').data(node.id,node);
			if($('#node_cnt_'+node.job_status).length>0 ) $('#node_cnt_'+node.job_status).html(parseInt($('#node_cnt_'+node.job_status).html(),10)+1);
		});
		g.edges().forEach(function(v) {
			var edge = g.edge(v);
			
			$('#ly_svg').data(edge.id,edge);
		});
		render(svg_g, g);
		
		svg.selectAll("g.edgeLabel g").attr("id", function (e) {
			return 'L_'+e.v + "-" + e.w;
		});
		dragEvent();
		
		var box = svg.node().getBBox();
		var svg_w = $('#ly_svg_wrap').width();
		var svg_h = $('#ly_svg_wrap').height();
		if(svg_w<box.width) svg_w = box.width;
		if(svg_h<box.height) svg_h = box.height;
		$('#ly_svg').attr('width',(svg_w+box.x+20)+'px').attr('height',(svg_h+box.y+20)+'px');
		
		
		initNodeStyle();
		initEdgeStyle();
		initEvt();
		
		if($('#g_job_id').val()!='') searchNode($('#g_job_id').val());
		
		//결재문서에서 제공하는 작업그래프에서는 하단버튼 제거
		<%if(!s_doc_gb.equals("")){ %>     
			$('#btn_pdf').hide();
			$('#btn_write').hide();  
		<%}else{ %>
			if(g.nodes().length>0) $( "#btn_pdf" ).show(); 		
		<%} %>
		
		for(var i=0;i<aGrpEdge.length;i++){
			gRender_grp(aGrpEdge[i]);
		}
	}
	
	function gRender_grp(jObj){
		var gNode_s = $('#ly_svg').data(jObj.s);
		var gNode_t = $('#ly_svg').data(jObj.t);
		svg_g.append("defs").append("marker").attr("id", "__a"+jObj.s+jObj.t)
			.attr("refX", 9)
			.attr("refY", 5)
			.attr("viewBox", '0 0 10 10')
			.attr("markerUnits", "strokeWidth")
			.attr("markerWidth", 6)
			.attr("markerHeight", 4)
			.attr("orient","auto")
			.append("path").attr("d", 'M 0 0 L 10 5 L 0 10 z').attr("fill", "#4374D9").attr("fill-opacity",".5");
		
		//var ddd = d3.svg.diagonal();
		//ddd.source({"x":gNode_s.x+(svg.select("#"+gNode_s.id+" rect").attr('width')/2), "y":gNode_s.y})
		//ddd.target({"x":gNode_t.x-(svg.select("#"+gNode_t.id+" rect").attr('width')/2), "y":gNode_t.y});
		
		var lineData = [];
		//if(gNode_s.y<gNode_t.y){
			lineData.push({"y":gNode_s.y+( svg.select("#"+gNode_s.id+" rect").attr('height')/2 ), "x":gNode_s.x-3});
			lineData.push({"y":gNode_t.y-(svg.select("#"+gNode_t.id+" rect").attr('height')/2), "x":gNode_t.x-3});
		//}else{
		//	lineData.push({"y":gNode_s.y-( svg.select("#"+gNode_s.id+" rect").attr('height')/2 ), "x":gNode_s.x+3});
		//	lineData.push({"y":gNode_t.y+(svg.select("#"+gNode_t.id+" rect").attr('height')/2), "x":gNode_t.x+3});
		//}
		var lineFunc = d3.svg.line().x(function(d) { return d.x; }).y(function(d) { return d.y; }).interpolate('basis');
		
		svg_g.append("path").attr('id',"__p"+jObj.s+jObj.t).attr("marker-end", "url(#__a"+jObj.s+jObj.t+")")
			.attr("fill-opacity","0").attr("stroke-opacity",".18").attr("stroke", "#4374D9").attr("stroke-width", "3px")
			.attr("d", lineFunc(lineData));
		
		var lineText = jObj.in_job_grp;
		if(jObj.in_cmd_node!=jObj.cmd_node) lineText+='('+jObj.in_cmd_node+')';
		
		if(jObj.or_grp!='') lineText += '-'+jObj.or_grp;
		svg_g.append('text').attr("dy",'-.5em')
			.append("textPath").style("text-anchor","end").attr("xlink:href", "#__p"+jObj.s+jObj.t).attr("startOffset","95%")
			.text(lineText);
		
		//console.log(svg_g.html());
	}
	
	function initNodeStyle(){
		$('g.node').each(function(i){
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			nodeObj.find('rect').attr('class','rect_default');
			nodeObj.find('rect').css({'fill':'url(#tag_'+node.job_status+')'});
			
			if(node.job_status=='NONE' && nodeId.indexOf('__g')==0 ){
				nodeObj.data("node_desc","No Jobs Found. [This is Group.]");
				return true;
			}
			
			if(node.job_status=='NONE'){
				nodeObj.find('rect').css({'stroke-dasharray':'7,5'});
				nodeObj.data("node_desc","No Jobs Found.");
				return true;
			}
			
			if(node.confirm_yn) nodeObj.find('rect').css({'stroke-dasharray':'7,5'});
			
			var node_desc = "";
			node_desc += "<div style='font-weight:bold;' >[ "+node.job_id+" ] "+node.job_nm+"</div>";
			node_desc += "<div style='margin:5px 0px 3px 0px;height:0px;border-top:2px solid #FFA873;' ></div>";
			
			node_desc += "<div id='node_desc_m' style='display:none;'><textarea id='job_memo_t' wrap='off' class='ime_readonly' ></textarea></div>";
			node_desc += "<div id='node_desc_i' >";
			node_desc += "<div style='float:left;width:80px;' >작업그룹</div>";
			node_desc += "<span >"+node.job_grp+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >등급</div>";
			node_desc += "<span >"+node.job_class+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >Confirm</div>";
			node_desc += "<span >"+( (node.confirm_yn!='')? node.confirm_yn:'N' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >작업구분</div>";
			node_desc += "<span >"+node.job_gb_nm+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >작업서버</div>";
			node_desc += "<span >"+node.cmd_node+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >실행계정</div>";
			node_desc += "<span >"+node.cmd_owner+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >실행명령어</div>";
			node_desc += "<span >"+node.cmd+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >Cyclic</div>";
			node_desc += "<span >"+node.cyclic_info+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >선행작업수</div>";
			node_desc += "<span >"+node.in_job_cnt+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >시작시간</div>";
			node_desc += "<span >"+( (node.sched_time!='')? node.sched_time:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >시작제한시간</div>";
			node_desc += "<span >"+( (node.sched_time_to!='')? node.sched_time_to:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >시작한계시간</div>";
			node_desc += "<span >"+( (node.crs_time!='')? node.crs_time:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >종료한계시간</div>";
			node_desc += "<span >"+( (node.cri_time!='')? node.cri_time:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >수행한계시간</div>";
			node_desc += "<span >"+( (node.max_time!='')? node.max_time:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >스케줄</div>";
			node_desc += "<span >"+( (node.sched!='')? node.sched:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >평균수행</div>";
			node_desc += "<span >"+( (node.avg_sec_nm!='')? node.avg_sec_nm:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >최종오더일시</div>";
			node_desc += "<span >"+( (node.order_date!='')? node.order_date:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >등록일시</div>";
			node_desc += "<span >"+( (node.ins_date!='')? node.ins_date:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >변경일시</div>";
			node_desc += "<span >"+( (node.udt_date!='')? node.udt_date:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >그룹</div>";
			node_desc += "<span >"+node.group_nm+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >결재상태</div>";
			node_desc += "<span >"+( (node.doc_state_nm!='')? node.doc_state_nm:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "</div>";
			
			node_desc += "<div style='margin:10px 0px 3px 0px;height:0px;border-top:2px solid #CFCFCF;' ></div>";
			node_desc += "<div style='font-weight:bold;text-align:right;color:#E1E1E1;' ><div style='float:left'><a href='#' id='icon_memo' title='Memo' ><img src='<%=sContextPath %>/imgs/icon_j/icon_lnb11.png' style='width:22px;height:16px;' ></img></a></div>"+node.job_work_nm+"</div>";
			
			node_desc += "</div>";
			nodeObj.data("node_desc",node_desc);
		});
		
	}	
	function initEdgeStyle(){
		$('g.edgePath').each(function(){
			var edgeObj = $(this);
			var edgeId = edgeObj.attr('id');
			var edge = $('#ly_svg').data(edgeId);
			
			edgeObj.find('path').attr('class','edge_default');
			edgeObj.find('marker').attr('class','marker_default');
			
			if(edge.label==''){
				edgeObj.find('path').attr('class','edge_none');
				edgeObj.find('marker').attr('class','marker_none');
			}
		});
		
	}	
	
	function initEvt(){
		$('g.node').unbind('click').bind("click",function(e){
			if ($(this).data('drag')=='Y') return false;
			
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			if(node.job_status=='NONE') return false;
			
// 			initNodeStyle();
// 			nodeObj.find('rect').attr('class','rect_sel');
			
			$('#g_job_id').val(nodeId);
			searchNode($('#g_job_id').val());
			
			setTimeout(function(){
				$( "#node_desc" ).html(nodeObj.data('node_desc'));
				
				if(e.pageX > $('#ly_svg_wrap').width()-200){
					$( "#ly_node_desc" ).css({ opacity: 0.9 }).menu({disabled:true}).show().position({my: "left+10px top+10px",at: "left top",of: $('#ly_svg_wrap'),collision: "fit" });
				}else{
					$( "#ly_node_desc" ).css({ opacity: 0.9 }).menu({disabled:true}).show().position({my: "right-25px top+10px",at: "right top",of: $('#ly_svg_wrap'),collision: "fit" });
				}
				
				initIme();
				$("#icon_memo").unbind('click').click(function() {
					if( $('#node_desc_i').is(":visible") ){
						$('#job_memo_t').height($('#node_desc_i').height()-4).width($('#node_desc_i').width()-5);
						$('#node_desc_m').show();
						$('#node_desc_i').hide();
						
						var xhr = new XHRHandler('<%=sContextPath %>/common.do?c=cData&itemGb=jobMemo&job_id='+node.job_id+'&ver_seq='+node.ver_seq, null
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
										
										var job_memo = '';
										if(items.attr('cnt')=='0'){
										}else{
											items.find('item').each(function(i){
												job_memo = $(this).find('job_memo').text();
											});
										}
										
										$('#job_memo_t').val(toHtmlV(job_memo));
									});
									
								}
						, null ).sendRequest();
						
						var bChk = true;
						<%
						if( !"99".equals(SS_USER_GB) ) out.println("if( '"+SS_GROUP_CD+"'!= node.group_cd ) bChk = false;");
						%>
						if(bChk){
							$("#job_memo_t").removeClass('ime_readonly').attr("readonly",false).unbind('keydown').unbind('blur').blur(function() {
								$('#hid_inputs').empty();
								$('#hid_inputs').append("<input type='hidden' name='job_id' value='"+node.job_id+"' />");
								$('#hid_inputs').append("<input type='hidden' name='ver_seq' value='"+node.ver_seq+"' />");
								$('#hid_inputs').append("<input type='hidden' id='job_memo' name='job_memo'  />");
								$('#job_memo').val($('#job_memo_t').val());
								
								var f = document.f_1;
								
								f.target = prcFrameId;
								f.action = "<%=sContextPath %>/works.do?c=c1101_memo&flag=udt_info"; 
								f.submit();
							});
						}
					}else{
						$('#node_desc_m').hide();
						$('#node_desc_i').show();
					}
				});
			},50);
			
		});
		
		$('g.node').unbind('dblclick').bind("dblclick",function(e){
			e.preventDefault();
			
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			if(node.job_work_nm == 'CTM') return false;
			if(node.job_status=='NONE') return false;
			
			$('#f_tmp',top.document).empty();
			
			//$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
			//$('#s_job_ids',top.document).val(node.job_id);
			//top.popDefJobM('<%=s_job_kind %>','<%=CommonUtil.getMessage("JOB.KIND."+s_job_kind) %>',node.svr_grp,node.job_work);
			
			$('#f_tmp',top.document).append("<input type='hidden' id='s_job_id' name='s_job_id' />");
			$('#s_job_id',top.document).val(node.job_id);
			
			$('#f_tmp',top.document).append("<input type='hidden' id='s_job_kind' name='s_job_kind' />");
			$('#s_job_kind',top.document).val('<%=s_job_kind %>');
			top.popDefJobS();
		});
		$('g.node').unbind('contextmenu').bind("contextmenu",function(e){
			e.preventDefault();
			if ($(this).data('drag')=='Y') return false;
			
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			if(node.job_work_nm == 'CTM') return false;
			if(node.job_status=='NONE') return false;
			
			if( nodeObj.find('rect').attr('class')!= 'rect_sel' ) return false;
			
			$('#f_tmp',top.document).empty();
			
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				initEdgeStyle();
				viewInCondEdge(node.id);
				viewOutCondEdge(node.id);
			});
			$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
				initEdgeStyle();
				viewInCondEdge(node.id);
			});
			$('#contextMenu_01_03').removeClass('ui-state-disabled').unbind('click').click(function(){
				initEdgeStyle();
				viewOutCondEdge(node.id);
			});
			
			$('#contextMenu_01_31').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popJobVerHis(node.job_id,node.ver_seq);
			});
			
			if(node.compare_diff_yn=='Y'){
				$('#contextMenu_01_32').removeClass('ui-state-disabled').unbind('click').click(function(){
					top.popDefShCompare(node.job_id,node.cmd_node);
				});
				<%
				if( (!"99".equals(SS_USER_GB) && !"98".equals(SS_USER_GB)) ) out.println("if( '"+SS_GROUP_CD+"'!= node.group_cd ) $('#contextMenu_01_32').addClass('ui-state-disabled').unbind('click');");
				%>
			}else{
				$('#contextMenu_01_32').addClass('ui-state-disabled').unbind('click');
			}
			
			$('#contextMenu_01_04').removeClass('ui-state-disabled').unbind('click').click(function(){
				$('#f_tmp',top.document).empty();
				$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
				
				$('#s_job_ids',top.document).val(node.job_id);
				
				top.popDefJobM('<%=s_job_kind %>','<%=CommonUtil.getMessage("JOB.KIND."+s_job_kind) %>',node.svr_grp,node.job_work);
			});
			
			if(node.doc_state!=''){
				$('#contextMenu_01_21').removeClass('ui-state-disabled').unbind('click').click(function(){
					popDocView('V','<%=sContextPath %>',node.doc_cd, '');
				});
			}else{
				$('#contextMenu_01_21').addClass('ui-state-disabled').unbind('click');
			}
			
			//act
			var bChk = true;
			var bChkA = true;
			$('#contextMenu_01_11,#contextMenu_01_12,#contextMenu_01_13').addClass('ui-state-disabled').unbind('click');
			<%
// 				if(!"99".equals(SS_USER_GB) && !"98".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=node.user_cd && '"+SS_USER_CD+"'!=node.user_cd_1 && '"+SS_USER_CD+"'!=node.user_cd_2 && '"+SS_USER_CD+"'!=node.user_cd_3 && '"+SS_USER_CD+"'!= node.job_work_user_cd && '"+SS_USER_CD+"'!= node.job_work_user_cd_1 && '"+SS_USER_CD+"'!= node.job_work_user_cd_2 && '"+SS_USER_CD+"'!= node.job_work_user_cd_3 ) bChk = false;");
				//if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=node.user_cd && '"+SS_USER_CD+"'!=node.user_cd_1 && '"+SS_USER_CD+"'!=node.user_cd_2 && '"+SS_USER_CD+"'!=node.user_cd_3 ) bChk = false;");
				if( !"99".equals(SS_USER_GB) ) out.println("if( '"+SS_GROUP_CD+"'!= node.group_cd ) bChk = false;");
			%>
			
			if(bChk){
				bChkA = true;
				<%
				if("Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.A")) 
						//&& !"99".equals(SS_USER_GB) 
					){
					out.println("if(node.doc_state!='02') bChkA = false;");
				}
				%>
				
				//if(node.job_work!='<%=s_job_work %>') bChkA = false;
				
				if(bChkA){
					$('#contextMenu_01_11').removeClass('ui-state-disabled').unbind('click').click(function(){
						
						$('#hid_inputs').empty();
						
						$('#hid_inputs').append("<input type='text' name='job_id' value='"+node.job_id+"' />");
						$('#hid_inputs').append("<input type='text' name='ver_seq' value='"+node.ver_seq+"' />");
						
						if(confirm('작업 [Order] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_order');
					});
					
					$('#contextMenu_01_13').removeClass('ui-state-disabled').unbind('click').click(function(){
						
						$('#hid_inputs').empty();
						
						$('#hid_inputs').append("<input type='text' name='job_id' value='"+node.job_id+"' />");
						$('#hid_inputs').append("<input type='text' name='ver_seq' value='"+node.ver_seq+"' />");
						
						var gridObj_s = {
							id : "g_order"
							,colModel:[
								{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'기준일',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
								,{formatter:gridCellNoneFormatter,field:'hold_yn',id:'hold_yn',name:'Hold',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
								
								,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							]
							,rows:[]
							,vscroll:false
						};
						
						$('#'+gridObj_s.id).width(300);
						viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
						
						var rowsObj = new Array();
						rowsObj.push({
							grid_idx:0
							
							,order_ymd:"<div class='gridInput_area' ><input type='text' id='order_ymd' class='ime_readonly' value='<%=curOrderYmd %>' style='width:100%;' /></div>"
							,hold_yn:"<div class='gridInput_area' ><select id='hold_yn' style='width:100%;'><option value='Y' >Y</option><option value='N' >N</option></select></div>"
						});
						gridObj_s.rows = rowsObj;
						setGridRows(gridObj_s);
						
						$("#order_ymd").unbind('click').click(function() {
							dpCal(this.id,'yymmdd');
						});
						initIme();
						
						dlPop01('dl_order','작업 [Order]',220,120,false);
						
						$( "#btn_order" ).button().unbind('click').click(function(){
							if(confirm('작업 [Order] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_order');
						});
						
					});
				}
				bChkA = true;
				<%
// 				if( (!"99".equals(SS_USER_GB) && !"98".equals(SS_USER_GB)) ) out.println("if( '"+SS_USER_CD+"'!=node.user_cd && '"+SS_USER_CD+"'!=node.user_cd_1 && '"+SS_USER_CD+"'!=node.user_cd_2 && '"+SS_USER_CD+"'!=node.user_cd_3 ) bChkA = false;");
				if( !"99".equals(SS_USER_GB) ) out.println("if( '"+SS_GROUP_CD+"'!= node.group_cd ) bChkA = false;");
				if( "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_UDT_YN")) 
						//&& !"99".equals(SS_USER_GB) 
						){
					out.println("if(node.doc_state=='01'||node.doc_state=='03'||node.doc_state=='02') bChkA = false;");
				}
				%>
				
				//if(node.job_work!='<%=s_job_work %>') bChkA = false;
				
				if(bChkA){
					$('#contextMenu_01_12').removeClass('ui-state-disabled').unbind('click').click(function(){
						
						$('#hid_inputs').empty();
						
						$('#hid_inputs').append("<input type='text' name='job_id' value='"+node.job_id+"' />");
						$('#hid_inputs').append("<input type='text' name='ver_seq' value='"+node.ver_seq+"' />");
						
						if(confirm('작업 [삭제] <%=CommonUtil.getMessage("DEBUG.17") %>')) goPrc('del');
					});
				}
			}
			
			$('#ly_node_desc').hide();
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
			
			//결재문서에서 제공하는 작업그래프에는 우클릭 기능 제한.
			<%if(!s_doc_gb.equals("")){ %>  
				$("#contextMenu_01_04").addClass("ui-state-disabled");
				$("#contextMenu_01_12").addClass("ui-state-disabled");  
				$("#contextMenu_01_21").addClass("ui-state-disabled"); 
			<%} %>  
		});
			
	}
	

	function searchNode(job_id,gb){
		var iChk = 0;
		$('g.node').each(function(i){
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			if(node.job_status=='NONE') return true;
			
			if(node.id == job_id){
				initNodeStyle();
				nodeObj.find('rect').attr('class','rect_sel');
				
				//initEdgeStyle();
				//viewInCondEdge(node.id);
				//viewOutCondEdge(node.id);
				
				iChk++;
				
				if(gb!=null && gb==0){
					var box = svg.node().getBBox();
					if($('#ly_svg_wrap').width()<(node.x+box.x)){
						$('#ly_svg_wrap').animate({scrollLeft:(node.x*zoom.scale())-($('#ly_svg_wrap').width()*($('#ly_svg_wrap').width()/(box.width+box.x)))-(180*zoom.scale())+box.x}, '500');
					}
					if($('#ly_svg_wrap').height()<(node.y+box.y)){
						$('#ly_svg_wrap').animate({scrollTop:(node.y*zoom.scale())-($('#ly_svg_wrap').height()*($('#ly_svg_wrap').height()/(box.height+box.y)))+(70*zoom.scale())+box.y}, '500');
					}
				}
				
				return false;
			}
		});
		
		//if(iChk==0) alert("해당 [작업ID] 그래프에 존재하지 않습니다.[작업ID]을 확인하세요.");
	}	
	
	function viewInCondEdge(job_id){
		$('g.edgePath').each(function(i){
			var edgeObj = $(this);
			var edgeId = edgeObj.attr('id');
			var edge = $('#ly_svg').data(edgeId);
			
			var node = $('#ly_svg').data(edge.s);
			
			if(edge.label=='') return true;
			
			if( edgeObj.find('marker').attr('class')!='marker_cond' ){
				if( edge.t==job_id){
					edgeObj.find('path').attr('class','edge_cond');
					edgeObj.find('marker').attr('class','marker_cond');
					
					viewInCondEdge(edge.s);
				}
			}
		});
	}	
	function viewOutCondEdge(job_id){
		$('g.edgePath').each(function(i){
			var edgeObj = $(this);
			var edgeId = edgeObj.attr('id');
			var edge = $('#ly_svg').data(edgeId);
			
			var node = $('#ly_svg').data(edge.s);
			
			if(edge.label=='') return true;
			
			if( edgeObj.find('marker').attr('class')!='marker_cond' ){
				if( edge.s==job_id){
					edgeObj.find('path').attr('class','edge_cond');
					edgeObj.find('marker').attr('class','marker_cond');
					
					viewOutCondEdge(edge.t);
				}
			}
		});
	}	
	
	var mParent = new Map();
	var mNode = new Map();
	var mEdge = new Map();
	
	var mJob = new Map();
	var aGrpEdge = [];
	var mGrpEdgeV = new Map();
	function getDefJobList(){
	
		try{viewProgBar(true);}catch(e){}
		
		$('.cl_node_cnt').each(function(){ $(this).html(0); });
		$('#btn_plan_def').data('plan_pt',$('#s_plan_pt').val());
		$( "#btn_grp_order,#btn_grp_order_sm" ).hide();
		
		mParent.clear();
		mNode.clear();
		mEdge.clear();
		//gRemoveAll();
		
		mJob.clear();
		aGrpEdge.length=0;
		mGrpEdgeV.clear();
		
		$('#s_job_ids').val('');
		
		<%if( wBean!=null && "IPL".equals(s_job_kind) ){%>
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=planDefLkList&s_plan=<%=s_job_work %>';
		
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
							
							$.each(rowsObj,function(idx,data){
								var cmd_node = rowsObj[idx].cmd_node;
								var job_grp = rowsObj[idx].job_grp;
								
								var in_cmd_node = rowsObj[idx].in_cmd_node;
								var in_job_grp = rowsObj[idx].in_job_grp;
								
								if(in_cmd_node=='-'){
									if( !g_hasNode('_s'+cmd_node) ){
										g_setNode('_s'+cmd_node,{label:cmd_node,clusterLabelPos:'top',_h:20});	
											
									}
									if( !g_hasNode('_g'+cmd_node+job_grp) ){
										g_setNode('_g'+cmd_node+job_grp,{label:'',clusterLabelPos:'top',style:'stroke:#4374D9;stroke-opacity:.7;stroke-width:3.0px;'});	
										g_setParent('_g'+cmd_node+job_grp, '_s'+cmd_node);
											
										g_setNode('__g'+cmd_node+job_grp,{id:'__g'+cmd_node+job_grp,label:job_grp,job_status:'NONE'});	
										g_setParent('__g'+cmd_node+job_grp, '_g'+cmd_node+job_grp);
										
										mGrpEdgeV.put('__gs'+cmd_node+job_grp,[]);
										mGrpEdgeV.put('__gt'+cmd_node+job_grp,[]);
									}
								}
							});	
							
							$.each(rowsObj,function(idx,data){
								var cmd_node = rowsObj[idx].cmd_node;
								var job_grp = rowsObj[idx].job_grp;
								
								var in_cmd_node = rowsObj[idx].in_cmd_node;
								var in_job_grp = rowsObj[idx].in_job_grp;
								var or_grp = rowsObj[idx].or_grp;
								
								if(in_cmd_node!='-' && g_hasNode('__g'+in_cmd_node+in_job_grp) && g_hasNode('__g'+cmd_node+job_grp) ){
									//g_setEdge('__g'+in_cmd_node+in_job_grp, '__g'+cmd_node+job_grp, or_grp);
									aGrpEdge.push( {s:'__g'+in_cmd_node+in_job_grp
													, t:'__g'+cmd_node+job_grp
													, or_grp:or_grp
													, cmd_node:cmd_node
													, job_grp:job_grp
													, in_cmd_node:in_cmd_node
													, in_job_grp:in_job_grp
													} );
								}
							});	
						}
						
					});
					_getDefJobList();
				}
		, null );
		
		xhr.sendRequest();
		<%}else{%>
		_getDefJobList();
		<%}%>
	}
	
	var aCmdNode = [];
	var aJobGrp = [];
	
	function _getDefJobList(){
		
		//aCmdNode.length=0;
		//aJobGrp.length=0;
		
		<%if( wBean!=null && "IPL".equals(s_job_kind) ){%>
			if($('#s_plan_pt').val()!='' && $('#s_plan_pt').val()!='X') url += '&s_plan=<%=s_job_work %>';
		<%}%>
		
		var url = '';
		
		var compare_yn  = '<%=compare_yn%>';
		var ss_user_cd 	= '<%=SS_USER_CD%>';
		var doc_state   = '<%=doc_state%>';
		var doc_cd     	= '<%=doc_cd%>';
		var s_job_view 	= '<%=s_job_view%>';
		
		//수정이력이 없는 작업
		if(compare_yn != 'Y'){
			url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobList+&s_job_view='+s_job_view;
		}else if(doc_state != '02'){
			url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobUdt&user_cd='+ss_user_cd+'&s_job_view='+s_job_view;
		//(완결)수정요청서 작업보기.
		}else{
			url = '<%=sContextPath %>/common.do?c=cData&itemGb=defDocJobUdt&user_cd='+ss_user_cd+'&doc_cd='+doc_cd+'&s_job_view='+s_job_view;
		}
		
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
						
						var _rowsObj = new Array();
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							_rowsObj = $.parseJSON($(this).find('json').text());
							
<%-- 							<%if( wBean!=null && !"IPL".equals(s_job_kind) && ( "99".equals(SS_USER_GB)||"98".equals(SS_USER_GB)||SS_GROUP_CD.equals(wBean.getGroup_cd())||SS_DEPT_CD.equals(wBean.getDept_cd()) ) ){%> --%>
							<%if( wBean!=null && !"IPL".equals(s_job_kind) && ( "99".equals(SS_USER_GB)||SS_GROUP_CD.equals(wBean.getGroup_cd()) ) ){%>
							$( "#btn_grp_order" ).data('job_grp',trim($('#s_job_grp').val()));
							$( "#btn_grp_order" ).data('cmd_node',trim($('#s_cmd_node').val()));
								<%if( CommonUtil.toArrayList("IPL_D,DR".split(",")).contains(s_job_kind) ){%>
									<%if( "Y".equals(CommonUtil.getMessage("JOB.SM_ORDER.YN")) ){%>
									$( "#btn_grp_order_sm" ).show();
// 									$( "#btn_appr" ).show();
									<%}%>
									<%if( "99".equals(SS_USER_GB) ){%>
									$( "#btn_grp_order" ).show();
										<%if( "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_GRP_ORDER_YN.U")) ){%>
										getDocWorkYmdList();
										<%}%>
									<%}else if( CommonUtil.toArrayList(CommonUtil.getMessage("JOB.GRP_ORDER.KIND").split(",")).contains(s_job_kind) ){%>
										$( "#btn_grp_order" ).show();
										<%if( "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_GRP_ORDER_YN.U")) ){%>
											$( "#btn_grp_order" ).button( "disable" );
											getDocWorkYmdList();
										<%}%>
									<%}%>
								<%}%>	
							<%}%>
						}
						
						$.each(_rowsObj,function(idx,data){
							if(_rowsObj[idx].out_job_cnt=='0') rowsObj.push(_rowsObj[idx]);
						});
						$.each(_rowsObj,function(idx,data){
							if(_rowsObj[idx].out_job_cnt!='0') rowsObj.push(_rowsObj[idx]);
						});
						
						$.each(rowsObj,function(idx,data){
							var job_id = rowsObj[idx].job_id;
							var job_nm = toHtmlV(rowsObj[idx].job_nm);
							
							var cmd_node = rowsObj[idx].cmd_node;
							var job_work = rowsObj[idx].job_work;
							var job_grp = rowsObj[idx].job_grp;
							
							var order_date = rowsObj[idx].order_date;
							
							var ctm_cond_nm = rowsObj[idx].ctm_cond_nm;
							
							<%if( wBean!=null && "IPL".equals(s_job_kind) ){%>
								if( !g_hasNode('_s'+cmd_node) ){
									g_setNode('_s'+cmd_node,{label:cmd_node,clusterLabelPos:'top',_h:20});	
									
								}
								if( !g_hasNode('_g'+cmd_node+job_grp) ){
									g_setNode('_g'+cmd_node+job_grp,{label:'',clusterLabelPos:'top'});	
									g_setParent('_g'+cmd_node+job_grp, '_s'+cmd_node);
									
									g_setNode('__g'+cmd_node+job_grp,{id:'__g'+cmd_node+job_grp,label:job_grp,job_status:'NONE'});	
									g_setParent('__g'+cmd_node+job_grp, '_g'+cmd_node+job_grp);
									
								}
								
								if(mGrpEdgeV.containsKey('__gs'+cmd_node+job_grp)){
									mGrpEdgeV.get('__gs'+cmd_node+job_grp).push(job_id);
									mGrpEdgeV.get('__gt'+cmd_node+job_grp).push(job_id);
									mGrpEdgeV.put('___gs'+cmd_node+job_grp,cmd_node);
									mGrpEdgeV.put('___gt'+cmd_node+job_grp,cmd_node);
									mGrpEdgeV.put(job_id,cmd_node+job_grp);
								}
								
							<%}%>
							
							rowsObj[idx].job_status='01';
							if(rowsObj[idx].doc_state!='02') rowsObj[idx].job_status='03'; 
							
							rowsObj[idx].id=job_id;
							<%if( wBean!=null ){%>
							rowsObj[idx].label='['+job_grp+']'+' '+cmd_node+'\n'+job_id+'\n'+job_nm;
							<%}else{%>
							rowsObj[idx].label='['+job_work+']'+'['+job_grp+'] '+cmd_node+'\n'+job_id+'\n'+job_nm;
							<%}%>
							rowsObj[idx].width=180;
							rowsObj[idx].height=70;
							rowsObj[idx].align='left';
							rowsObj[idx].pad_l=50;
							rowsObj[idx].valign='top';
							
							var sTmp = '\n──────────────\n';
							if(order_date != '' ) sTmp += '[O] '+order_date;
							else sTmp += '[O] --';
							rowsObj[idx].label = rowsObj[idx].label+sTmp;
							
							if(trim(ctm_cond_nm)!=''){
								rowsObj[idx].height=80;
								if(ctm_cond_nm.indexOf("title=\"") > -1) {
									ctm_cond_nm = ctm_cond_nm.substring(ctm_cond_nm.indexOf("title=\"")+"title=\"".length, ctm_cond_nm.indexOf("\" >"));
								}
								sTmp = '\n[CTM]'+ctm_cond_nm;
								rowsObj[idx].label = rowsObj[idx].label+sTmp;
							}
							
							g_setNode(job_id,rowsObj[idx]);	
							
							<%if( wBean!=null && "IPL".equals(s_job_kind) ){%>
							g_setParent(job_id, '_g'+cmd_node+job_grp);
							<%}%>
							
							if(aCmdNode.indexOf(cmd_node)<0) aCmdNode.push(cmd_node);
							if(aJobGrp.indexOf(job_grp)<0) aJobGrp.push(job_grp);
						});
						
						var sOpt = "";
						var sOpt_s = "";
						if($('#s_cmd_node option').length<2){
							sOpt = "<option value=''>:: 작업서버전체 ::</option>";
							sOpt_s = '';
							
							setArrSort(aCmdNode);
							for(var i=0;i<aCmdNode.length;i++){
								sOpt += "<option value='"+aCmdNode[i]+"'>"+aCmdNode[i]+"</option>";
								
								if(sOpt_s!='') sOpt_s+=',';
								sOpt_s+=aCmdNode[i];
							}
							$('#s_cmd_node').html(sOpt);
							$('#s_cmd_node_opt').val(sOpt_s);
						}
						if($('#s_job_grp option').length<2){
							sOpt = "<option value=''>:: 작업그룹 ::</option>";
							sOpt_s = '';
							
							setArrSort(aJobGrp);
							for(var i=0;i<aJobGrp.length;i++){
								sOpt += "<option value='"+aJobGrp[i]+"'>"+aJobGrp[i]+"</option>";
								
								if(sOpt_s!='') sOpt_s+=',';
								sOpt_s+=aJobGrp[i];
							}
							$('#s_job_grp').html(sOpt);
							$('#s_job_grp_opt').val(sOpt_s);
						}
					});
					
					getDefJobLkList();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDefJobLkList(){
		
		var url = '';
		
		var compare_yn  = '<%=compare_yn%>';
		var doc_state   = '<%=doc_state%>';
		var doc_cd     	= '<%=doc_cd%>';
		var ss_user_cd 	= '<%=SS_USER_CD%>';
		
		//수정이력이 없는 작업
		if(compare_yn != 'Y'){
			url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobLkList';  
		}else if(doc_state != '02'){
			url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobUdtLk';
		//(완결)수정요청서 작업보기.
		}else{
			url = '<%=sContextPath %>/common.do?c=cData&itemGb=defDocJobUdt&user_cd='+ss_user_cd+'&doc_cd='+doc_cd;
		}
		
		<%if( wBean!=null && "IPL".equals(s_job_kind) ){%>
		if($('#s_plan_pt').val()!='' && $('#s_plan_pt').val()!='X') url += '&s_plan=<%=s_job_work %>';
		<%}%>
		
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
						
						let job_ids = $('#f_s #s_job_ids').val();
						let job_ids_arr = job_ids.split("\n"); 
						
						$.each(rowsObj,function(idx,data){
							var job_id = rowsObj[idx].job_id;
							var in_job_id = rowsObj[idx].in_job_id;
							var in_ret = rowsObj[idx].in_ret;
							var in_opt_nm = rowsObj[idx].in_opt_nm;
							var in_order = rowsObj[idx].in_order;
							
							let p12_chk = null;
							if( '<%=s_job_kind%>' != 'IPL' && '<%=s_job_kind%>' != 'IPL_D' && '<%=s_job_kind%>' != 'DR' ) {
								if($('iframe').get(0).id.indexOf("prcFrameP12") > -1 ) {
									p12_chk = false;
									for(i in job_ids_arr) {
										if( job_ids_arr[i].indexOf(in_job_id) > -1 ) {
											p12_chk = true;	
										}
									}
								}
							}
							if(p12_chk == null || p12_chk == true ) {
								if(in_ret=='C'){
// 									var jObj = {};
									if(rowsObj[idx].in_job_id_chk == 'Y' ) {
										rowsObj[idx].job_id = rowsObj[idx].in_job_id_nm;
										rowsObj[idx].job_status = "01";
										rowsObj[idx].align='left';
										rowsObj[idx].pad_l=50;
										rowsObj[idx].valign='top';
									} else {
										rowsObj[idx].job_status = "NONE";
									}
									rowsObj[idx].id=in_job_id;
									rowsObj[idx].label="[CTM]" + rowsObj[idx].in_job_id_nm;
									rowsObj[idx].width=180;
									rowsObj[idx].height=20;
									
									g_setNode(in_job_id,rowsObj[idx]);
								}else if(!g_hasNode(in_job_id)) {
									mJob.put(in_job_id, '');
								}
								
								g_setEdge(in_job_id, job_id, '['+in_ret+'] '+in_opt_nm+'-'+in_order+'');
								if(in_ret=='C' && rowsObj[idx].in_job_id_chk == 'Y' ) {
									getCtmDefJobLkList(rowsObj[idx].in_data_center, rowsObj[idx].in_job_id, rowsObj[idx].in_jobs);
								}
							}
							
							<%if( wBean!=null && "IPL".equals(s_job_kind) ){%>
							if(in_ret!='C'){
								if(mGrpEdgeV.containsKey(job_id)){
									var iTmp = mGrpEdgeV.get('__gs'+mGrpEdgeV.get(job_id)).indexOf(in_job_id);
									if(iTmp>-1) mGrpEdgeV.get('__gs'+mGrpEdgeV.get(job_id)).splice(iTmp,1);
									iTmp = mGrpEdgeV.get('__gt'+mGrpEdgeV.get(job_id)).indexOf(job_id);
									if(iTmp>-1) mGrpEdgeV.get('__gt'+mGrpEdgeV.get(job_id)).splice(iTmp,1);
								}
							}
							<%}%>
						});
						
					});
					
					getDefJobList_1();
					
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDefJobList_1(){
		if( mJob.size()==0){
			gRender();
			try{viewProgBar(false);}catch(e){}
			return;
		}
		
		var keys = mJob.keys();
		for(var i=0;i<keys.length;i++){
			$('#s_job_ids').val($('#s_job_ids').val()+'\n'+keys[i]);
		}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobList';
		
		var xhr = new XHRHandler( url, f_s_1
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
						
						$.each(rowsObj,function(idx,data){
							var job_id = rowsObj[idx].job_id;
							var job_nm = toHtmlV(rowsObj[idx].job_nm);
							
							var cmd_node = rowsObj[idx].cmd_node;
							var job_work = rowsObj[idx].job_work;
							var job_grp = rowsObj[idx].job_grp;
							
							var order_date = rowsObj[idx].order_date;
							
							var ctm_cond_nm = rowsObj[idx].ctm_cond_nm;
							
							rowsObj[idx].job_status='01';
							if(rowsObj[idx].doc_state!='02') rowsObj[idx].job_status='03'; 
							
							rowsObj[idx].id=job_id;
							if('<%=s_job_work %>'==job_work){
								rowsObj[idx].label='['+job_grp+']'+' '+cmd_node+'\n'+job_id+'\n'+job_nm;
							}else{
								rowsObj[idx].label='['+job_work+']'+'['+job_grp+'] '+cmd_node+'\n'+job_id+'\n'+job_nm;
							}
							rowsObj[idx].width=180;
							rowsObj[idx].height=70;
							rowsObj[idx].align='left';
							rowsObj[idx].pad_l=50;
							rowsObj[idx].valign='top';
							
							var sTmp = '\n──────────────\n';
							if(order_date != '' ) sTmp += '[O] '+order_date;
							else sTmp += '[O] --';
							rowsObj[idx].label = rowsObj[idx].label+sTmp;
							
							if(trim(ctm_cond_nm)!=''){
								rowsObj[idx].height=80;
								sTmp = '\n[CTM] '+ctm_cond_nm;
								rowsObj[idx].label = rowsObj[idx].label+sTmp;
							}
							
							mJob.remove(job_id);
							g_setNode(job_id,rowsObj[idx]);	
							
						});
						
					});
					
					keys = mJob.keys();
					for(var i=0;i<keys.length;i++){
						var job_id = keys[i];
						
						var jObj = {};
								
						jObj.job_status = "NONE";
						jObj.id=job_id;
						jObj.label=job_id;
						jObj.width=180;
						jObj.height=20;
						
						g_setNode(job_id,jObj);	
						
					}
					getDefJobLkList_1();
				}
		, null );
		
		xhr.sendRequest();
	}
	

	function getDefJobLkList_1(){
		if($('#s_job_ids').val()==''){
			gRender();
			try{viewProgBar(false);}catch(e){}
			return;
		}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobLkList';
		
		var xhr = new XHRHandler( url, f_s_1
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
						
						$.each(rowsObj,function(idx,data){
							var job_id = rowsObj[idx].job_id;
							var in_job_id = rowsObj[idx].in_job_id;
							var in_ret = rowsObj[idx].in_ret;
							var in_opt_nm = rowsObj[idx].in_opt_nm;
							var in_order = rowsObj[idx].in_order;
							
							if(g_hasNode(in_job_id)) g_setEdge(in_job_id, job_id, '['+in_ret+'] '+in_opt_nm+'-'+in_order+'');
						});
						
					});
					
					gRender();
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getCtmDefJobLkList(data_center, out_job, in_jobs){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobLkCtmList&data_center='+data_center+'&out_job='+out_job+'&in_jobs='+in_jobs;
		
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
						
						$.each(rowsObj,function(idx,data){
							var job_id = rowsObj[idx].job_id;
							var in_job_id = rowsObj[idx].in_job_id;
							var in_ret = "CTM";
							var in_opt_nm = rowsObj[idx].in_opt_nm;
							var in_order = rowsObj[idx].in_order;
							
							rowsObj[idx].job_id = job_id;
							if(rowsObj[idx].in_job_id_chk == 'Y' ) {
								rowsObj[idx].job_status = "01";
							} else {
								rowsObj[idx].job_status = "NONE";
							}
							rowsObj[idx].align='left';
							rowsObj[idx].pad_l=50;
							rowsObj[idx].valign='top';
							
							rowsObj[idx].id=job_id;
							rowsObj[idx].label="[CTM]" + job_id;
							rowsObj[idx].width=180;
							rowsObj[idx].height=20;
							
							g_setNode(job_id,rowsObj[idx]);
							
// 							if(!g_hasNode(job_id)) {
// 								mJob.put(job_id, '');
// 							}
							if(in_jobs.indexOf(job_id) > -1) {
	 							g_setEdge(job_id, out_job, '['+in_ret+']-'+job_id + cond_post_fix);
							} else {
								g_setEdge(job_id, rowsObj[idx].out_job_id, '['+in_ret+']-'+job_id);
							}
						});
						
						gRender();
						
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDocWorkYmdList(){
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=docWorkList&job_work=<%=s_job_work %>&order_ymd=<%=curOrderYmd %>';
		
		var xhr = new XHRHandler( url, frm
			,function(){
				var xmlDoc = this.req.responseXML;
				if(xmlDoc==null){
					try{viewProgBar(false);}catch(e){}
					//alert('접속에러');
					return false;
				}
				if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
					goCommonError(sContextPath,'_self',$(xmlDoc).find('msg_code').text());
					return false;
				}
				$(xmlDoc).find('doc').each(function(){
					
					var items = $(this).find('items');
						
					var rowsObj = new Array();
					if(items.attr('cnt')=='0'){
					}else{
						rowsObj = $.parseJSON($(this).find('json').text());
					}
					
					var order_ymds = [];
					$.each(rowsObj,function(idx,data){
						var order_ymd = rowsObj[idx].order_ymd;
						
						if(order_ymds.indexOf(order_ymd)<0) order_ymds.push(order_ymd);
					});
					
					var sTitle = "<div style='font-weight:bold;font-size:14px;padding:0 0 5px 0;'>[업무권한(승인) 기준일]</div>";
					for(var i=0;i<order_ymds.length;i++){
						sTitle+= "<div>"+order_ymds[i]+"</div>";
					}
					if(order_ymds.length==0) sTitle+= "<div>승인된일자가 없습니다.</div>";
					$("#btn_grp_order").attr('title',sTitle);
					
					if(order_ymds.indexOf('<%=curOrderYmd %>')>-1) $( "#btn_grp_order" ).button( "enable" );
				});
				
			}
		, null );
		
		xhr.sendRequest();
	}
	
	$("#btn_grp_order").poshytip({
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
	var aKey = new Array();
	function popDocWrite(doc_gb,doc_gb_nm,s_job_kind){
		aKey.length = 0;
		
		var sHtml="<div id='dl_tmp' style='overflow:hidden;display:none;padding:0;'>";
		
		sHtml+="<form id='f_2_s' name='f_2_s' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' id='s_job_kind' name='s_job_kind' />";
		sHtml+="<input type='hidden' id='s_data_center' name='s_data_center' />";
		
		sHtml+="<ul id='ly_searchJobs' style='position:absolute;z-index:2999;display:none;'>";
		sHtml+="	<li style='width:240px;'>";
		
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;' class='cl_svr_grp'>시스템</div>";
		sHtml+="			<select id='s_svr_grp' name='s_svr_grp' style='width:160px;' class='cl_svr_grp' >";
<%
		for(int i=0;i<aGrp.length;i++){
%>
<%-- 		sHtml+="			<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("SVR.SYS.GB."+aGrp[i]+"") %></option>";	 --%>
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
		sHtml+="<input type='hidden' id='fb_cmd' name='fb_cmd' value='<%=fb_cmd %>'/>";
		sHtml+="<input type='hidden' id='doc_gb' name='doc_gb' value='"+doc_gb+"' />";
		
		sHtml+="<div id='hid_inputs' style='display:none;'></div>";
		
		sHtml+="<table style='width:100%;height:585px;border:none;'><tr><td style='vertical-align:top;height:100%;width:65%;' >";
		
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
		
		if (doc_gb != '51') {
			sHtml+="<select id='doc_etc_34' name='doc_etc_34' >";
		<%
// 			out.println("sHtml += \"<option value='"+s_job_kind +"' >"+CommonUtil.getMessage("JOB.KIND."+s_job_kind) +"</option>\" ");
			out.println("sHtml += \"<option value='"+s_job_kind +"' >"+s_job_kind_nm+"</option>\" ");
				for(int i=0;i<aKind.length;i++){
					if(s_job_kind.equals(aKind[i])) continue;
					if( "CTM".equals(aKind[i]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
					
					if( "IPL".equals(aKind[i]) || CommonUtil.toArrayList(CommonUtil.getMessage("JOB.GRP_ORDER.KIND").split(",")).contains(aKind[i]) ){
// 						out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
						out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
					}else if("CHK_C".equals(aKind[i])){
// 						out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
						out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
					}else{
						if("CTM".equals(aKind[i])){
							aGb = CommonUtil.getMessage("CTM.GB").split(",");
							for(int n=0;n<aGb.length;n++){
// 								out.println("if(doc_gb!='31') sHtml += \"<option value='"+aKind[i]+","+aGb[n] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i])+" ["+CommonUtil.getMessage("CTM."+aGb[n]+".NM")+"]" +"</option>\" ");
								out.println("if(doc_gb!='31') sHtml += \"<option value='"+aKind[i]+","+aGb[n] +"' >"+aKind_nm[i]+" ["+CommonUtil.getMessage("CTM."+aGb[n]+".NM")+"]" +"</option>\" ");
							}
						}else{
// 							out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
							out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
						}
					}
				}	
		%>
			sHtml+="</select>";
		}
		
		sHtml+="			</span></div>";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="</h4></td></tr>";
		
		sHtml+="<tr><td id='ly_g_tmp1' style='vertical-align:top;' >";
		sHtml+="<div id='g_tmp1' class='ui-widget-header ui-corner-all' ></div>";
		sHtml+="</td></tr>";
		sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
		sHtml+="<div align='right' class='btn_area_s' >";
		if(doc_gb!='31' && doc_gb!='51') sHtml+="<span id='btn_job_view' style='float:left;' >"+( (doc_gb=='03'||doc_gb=='13')?"작업수정":"작업보기" )+"</span>";
		sHtml+="&nbsp";
		if(doc_gb=='01'||doc_gb=='03'||doc_gb=='11'||doc_gb=='31') sHtml+="<span id='btn_job_graph' style='float:left; margin-left:4px;' >작업그래프</span>";
		if(doc_gb=='03'||doc_gb=='13') sHtml+="<span id='ly_doc03_text' style='float:left;color:red;' >*문서저장후 목록에 있는 작업을 수정합니다.</span>";
		sHtml+="<span id='btn_admin' style='display:none;' >관리자즉시결재</span>";
		if(doc_gb!='41')  sHtml+="<span id='btn_ins' >저장</span>";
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
		
		if(doc_gb=='03'||doc_gb=='13'){
			$('#btn_job_view').hide();
			$('#btn_report').hide();
		}
		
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
					getAutoWorkList($('#s_job_kind').val());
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
		if(doc_gb=='11'){
			hTmp1 += "<div class='cellTitle_1' >기준일</div>";
			hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' > ( Hold : <select id='doc_etc_2' name='doc_etc_2' ><option value='Y' >Y</option><option value='N' >N</option></select> )</div>";
			hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
			hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
		}else if(doc_gb=='12'||doc_gb=='13'){
			hTmp1 += "<div class='cellTitle_1' >기준일</div>";
			hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' ></div>";
			hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
			hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
		}else if(doc_gb=='41'){
			hTmp1 += "<div class='cellTitle_1' >기준일</div>";
			hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' ></div>";
			hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
			hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
		}else if(doc_gb=='31'){
			hTmp1 += "<div class='cellTitle_1' >기준일</div>";
			hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' ></div>";
			hTmp1 += "<div class='cellTitle_1' style='height:210px;'>업무</div>";
			hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
		}else{
			hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
			hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
		}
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
		
// 		viewGrid_1(gridObj_s,'ly_'+gridObj_s.id,{enableColumnReorder:true},'AUTO');
		viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
		
		$("#doc_etc_34").unbind('change').change(function() {
			var doc_etc_34 = $(this).val();
			var doc_etc_3 = doc_etc_34;
			var doc_etc_4 = '';
			if(doc_etc_34.indexOf(',')>-1){
				doc_etc_3 = doc_etc_34.split(',')[0];
				doc_etc_4 = doc_etc_34.split(',')[1];
			}
			
			$('#f_2_s #s_job_kind').val(doc_etc_3);
			
			$('.cl_svr_grp').show();
			$('#f_2_s #s_svr_grp').prop('disabled',false);
			if(doc_etc_3=='DR'){
				$('#f_2_s #s_svr_grp option').prop('disabled',true);
				$('#f_2_s #s_svr_grp option[value=""]').prop('disabled',false);
				$('#f_2_s #s_svr_grp option[value*=DR]').prop('disabled',false);
				$('#f_2_s #s_svr_grp option:enabled:first').prop('selected',true);
			}else if(doc_etc_3=='CTM'){
				$('#f_2_s #s_data_center').val(doc_etc_4);
				$('.cl_svr_grp').hide();
				$('#f_2_s #s_svr_grp').prop('disabled',true);
				setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=CTM_JOB_WORK&s_c_etc_5='+encodeURIComponent(doc_etc_4)+'&f_opt='+encodeURIComponent(':: 업무그룹 ::') );
				$("#f_2_s #s_job_work").trigger('change');
			}else{
				$('#f_2_s #s_svr_grp option').prop('disabled',false);
				$('#f_2_s #s_svr_grp option:enabled:first').prop('selected',true);
			}
			if(doc_etc_3!='CTM' && doc_gb!='31') $("#s_svr_grp").trigger('change');
			
			var chg_yn = 'N';
			if( $('#doc_etc_3').val()!=doc_etc_3 || (doc_etc_3=='CTM' && $('#doc_etc_4').val()!=doc_etc_4) ){
				chg_yn='Y';
			}
			
			$('#doc_etc_3').val(doc_etc_3);
			$('#doc_etc_4').val(doc_etc_4);
			
			getApprovalLineConfUserList(doc_gb,$('#approval_line_cd').val());
			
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
						getAutoWorkList($('#f_s #s_job_kind').val(), $('#f_s #s_svr_grp').val());
					}else{
						if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
// 						else getAutoDefJobList(doc_gb, $('#s_job_kind').val());
						else getAutoDefJobList(doc_gb, $('#f_2_s #s_job_kind').val(), $('#f_2_s #s_svr_grp').val());
					}
				}		
				
			}
			
		});
		$("#f_2_s #s_svr_grp").unbind('change').change(function() {
			setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=JOB_WORK&s_c_etc_4='+$("#s_job_kind").val()+'&s_c_etc_5='+encodeURIComponent($(this).val())+'&f_opt='+encodeURIComponent(':: 업무그룹 ::') );
			$("#s_job_work").trigger('change');
		});
		$("#f_2_s #s_job_work").change(function() {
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
			   		,{formatter:gridCellNoneFormatter,field:'svr_grp',id:'svr_grp',name:'svr_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		
			   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'log_seq',id:'log_seq',name:'log_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		
			   		,{formatter:gridCellNoneFormatter,field:'order_id',id:'order_id',name:'order_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'discription',id:'discription',name:'discription',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'sched_table',id:'sched_table',name:'sched_table',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   	]
				,rows:[]
				,grid_idx:0
			};
		
		viewGrid_1(gridObj_s_3,'ly_'+gridObj_s_3.id,{enableColumnReorder:true},'AUTO');
		
		/* 선택한 작업 목록 추가된 상태로 요청서 보여주는 작업 소스 */
		var obj = $('#g_jobs').data('gridObj');
		var iAddRow = 0;
		
		if(doc_gb=='31'){
			var job_work = '<%=s_job_work%>';
			var job_work_nm = '<%=s_job_work_nm%>';
			
			var job_kind = '<%=s_job_kind%>';
			var svr_grp = '<%=s_svr_grp%>';
			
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
		/* 선택한 작업 목록 추가된 상태로 요청서 보여주는 작업 소스 */		
		
		if(doc_gb=='31'){
			$('#'+gridObj_s_3.id).data('grid').onDblClick.subscribe(function (e, args) {
				
				e.preventDefault();
				
				var grid = $('#'+gridObj_s_3.id).data('grid');
				var cell = grid.getCellFromEvent(e);
				
				var job_kind = getCellValue(gridObj_s_3,cell.row,'job_kind');
				var job_work = getCellValue(gridObj_s_3,cell.row,'job_work');
				var svr_grp = getCellValue(gridObj_s_3,cell.row,'svr_grp');
				
				top.popDefJobGraph(
						job_kind
						,job_work
						,''
						,''
						,svr_grp
						);
			});	
		}
		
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
						
						top.popDefJobM();
					}
					
				}
				
			}
			
		});
		
		$( "#btn_job_graph" ).button().unbind('click').click(function(){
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
						,''
						,job_ids
						,doc_gb 
						);
			}
		}); 
		
		<%if("99".equals(SS_USER_GB)){ %>
		if(doc_gb=='01'||doc_gb=='02'){
			$( "#btn_admin" ).show().button().unbind('click').click(function(){
				
				if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
				if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
				
				$('#f_2 #hid_inputs').empty();
				var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
				if(len>0){
					
					var aHtml = [];
					if($('#doc_etc_3').val()=='CTM'){
						for(var i=0;i<len;i++){
							aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
						}
					}else{
						for(var i=0;i<len;i++){
							aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
						}
					}
					
					$('#f_2 #hid_inputs').html(aHtml.join(''));
					
				}else{
					alert('[작업] <%=CommonUtil.getMessage("ERROR.16") %>');
					return false;
				}
				
				if(confirm('[결재요청,결재]과정을 생략하고 작업을 승인합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')){
					$('#f_2 #doc_state').val('02');
					goPrc_doc('ins');
				}
				
			});
		}
		<%}%>
		
		$( "#btn_ins" ).button().unbind('click').click(function(){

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
									
									var key = job_id;
									
									if(doc_gb=='41'){
										if($('#doc_etc_3').val()=='CTM') key = order_id;
										key += log_seq;
									}
									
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
					getAutoWorkList($('#s_job_kind').val());
				}else{
					if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
					else {
// 						alert($('#s_svr_grp').val());
// 						alert(doc_gb);
						getAutoDefJobList(doc_gb, $('#f_2_s #s_job_kind').val(), $('#f_2_s #s_svr_grp').val());
					}
				} 
			}
			
		});
		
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
			
			var fb_cmd = '<%=fb_cmd %>';
			var arr_fb_cmd = fb_cmd.split(',');  
			var checkShellContents_result = "";
			var r_msg = "";   
			if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
			if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
			if( isNullInput($('#f_2 #approval_line_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[결재선]","") %>') ) return false;
			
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
					}
					//결재문서의 작업 금지어체크 (등록, 비정기수행)
					else if(doc_gb=='01' || doc_gb=='11'){
						aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
						aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
						aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
						aHtml.push("<input type='hidden' name='description' value='"+getCellValue(gridObj_s_3,i,'description')+"'  />");
						aHtml.push("<input type='hidden' name='sched_table' value='"+getCellValue(gridObj_s_3,i,'sched_table')+"'  />");  
						for(var j=0;j<arr_fb_cmd.length;j++){
							if(arr_fb_cmd[j] == '') continue;
// 							if(getCellValue(gridObj_s_3,i,'cmd').includes(arr_fb_cmd[j])){
							if(getCellValue(gridObj_s_3,i,'cmd').indexOf(arr_fb_cmd[j]) != -1 ){
								r_msg += 'JOB_ID : ' + getCellValue(gridObj_s_3,i,'job_id') + " '" + arr_fb_cmd[j] + "' " + '해당작업의 실행명령어 문자열 중 금지어가 포함되어 있습니다.' + "\n";
								// 								break;
							}
						}
					}else{
						if($('#doc_etc_3').val()=='CTM'){
							if(doc_gb=='01'||doc_gb=='02'||doc_gb=='03'){
								aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
								aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
							}else{
								aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
								aHtml.push("<input type='hidden' name='description' value='"+getCellValue(gridObj_s_3,i,'description')+"'  />");
								aHtml.push("<input type='hidden' name='sched_table' value='"+getCellValue(gridObj_s_3,i,'sched_table')+"'  />");
							}
							
						}else{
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
		dlPop02('dl_tmp',doc_gb_nm,1300,600,false,true);
		
		$("#doc_etc_1").val('<%=curOrderYmd %>').unbind('click').click(function() {
			if(doc_gb=='31') dpCalMin(this.id,'yymmdd','<%=curOrderYmd %>');
			else dpCal(this.id,'yymmdd');
		});
		
		if(doc_gb=='41'){
			$("#doc_etc_1").data('v',$("#doc_etc_1").val());
			
			$("#doc_etc_1").unbind('change').change(function(e){
				if($("#doc_etc_1").data('v')!=$("#doc_etc_1").val()){
					aKey.length=0;
					gridObj_s_3.rows.length=0;
					gridObj_s_3.grid_idx=0;
					setGridRows(gridObj_s_3);
					
					if( $('#g_tmp2_1').data('hid')!=null && $('#g_tmp2_1').data('hid')=='N' ){
						if($('#doc_etc_3').val()=='CTM') getAutoJobErrList_ctm($('#doc_etc_1').val());
						else getAutoJobErrList($('#doc_etc_1').val());
					}
					
				}
				
				$("#doc_etc_1").data('v',$("#doc_etc_1").val());
			});
		}
		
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
	
	function getAutoWorkList(s_job_kind, s_svr_grp){
		if($('#g_tmp2_1').data('hid')!='N') return false;
		
		try{viewProgBar(true);}catch(e){}
		
		var frm = null;
		
		var f_2_s = document.f_2_s;
		f_2_s.s_job_kind.value = s_job_kind;
		f_2_s.s_svr_grp.value = s_svr_grp;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=customCodeList&s_use_yn=Y&s_c_gb=JOB_WORK';
		
		<%if( !"99".equals(SS_USER_GB) ) out.println("url += '&s_c_user_cd="+SS_USER_CD+"';");%>
		
		var xhr = new XHRHandler( url, f_2_s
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
						
						$.each(rowsObj,function(idx,data){
							rowsObj[idx].job_work = rowsObj[idx].c_cd;
							rowsObj[idx].job_work_nm = rowsObj[idx].c_nm;
							
							rowsObj[idx].job_kind = rowsObj[idx].c_etc_4;
							rowsObj[idx].svr_grp = rowsObj[idx].c_etc_5;
						});
					}
					
					var obj = $('#g_tmp2_1').data('gridObj');
					obj.rows = rowsObj;
					setGridRows(obj);
					//컬럼 자동 조정 기능
					$('body').resizeAllColumns(); 
					
				});
				
				try{viewProgBar(false);}catch(e){}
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

		if ($('#checkShellContents_result').val() != "" ) {  
			if( !confirm($('#checkShellContents_result').val() + "\n\n계속 진행 하시겠습니까?")) return;       
		}
		
		if( !confirm("처리하시겠습니까?") ) return;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c0202_p&flag="+flag+"&workHour_yn="+workHour_yn+"&defJobYn=Y";
		f.submit();
	}
	
	//수정요청서 저장 후 호출(result.jsp)
	function popDocModify(doc_cd,pop_yn){
		aKey.length = 0;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=docDetail&s_doc_cd='+doc_cd;
			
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
					
					$(xmlDoc).find('doc').each(function() {
				
						var doc_title 		= '';
						var doc_content 	= '';						
						var doc_gb 			= '';
						var doc_gb_nm 		= '';						
						var doc_etc_1 		= '';
						var doc_etc_2 		= '';
						var doc_etc_3 		= '';
						var doc_etc_4 		= '';						
						var doc_user_cd 	= '';
						var doc_user_nm 	= '';
						var doc_dept_nm 	= '';
						var doc_duty_nm 	= '';						
						var doc_state 		= '';
						var doc_state_nm 	= '';
						var report_date 	= '';						
						var ins_date 		= '';
						var recevie_cd 		= '';
						var trans_gb 		= '';
						
						var items 	= $(this).find('items');						
						var rowsObj = new Array();
						
						if(items.attr('cnt')=='0'){
						}else{
							
							items.find('item').each(function(i) {
								
								doc_title 		= $(this).find('doc_title').text();
								doc_content 	= $(this).find('doc_content').text();								
								doc_gb 			= $(this).find('doc_gb').text();
								doc_gb_nm 		= $(this).find('doc_gb_nm').text();								
								doc_etc_1 		= $(this).find('doc_etc_1').text();
								doc_etc_2 		= $(this).find('doc_etc_2').text();
								doc_etc_3 		= $(this).find('doc_etc_3').text();
								doc_etc_4 		= $(this).find('doc_etc_4').text();								
								doc_user_cd 	= $(this).find('doc_user_cd').text();
								doc_user_nm 	= $(this).find('doc_user_nm').text();
								doc_dept_nm 	= $(this).find('doc_dept_nm').text();
								doc_duty_nm 	= $(this).find('doc_duty_nm').text();								
								doc_state 		= $(this).find('doc_state').text();
								doc_state_nm	= $(this).find('doc_state_nm').text();
								report_date 	= $(this).find('report_date').text();								
								ins_date 		= $(this).find('ins_date').text();
								recevie_cd 		= $(this).find('recevie_cd').text();
								trans_gb 		= $(this).find('trans_gb').text();
								
							});
						
						}
						
						var sHtml="<div id='dl_tmp' style='overflow:hidden;display:none;padding:0;'>";
						
						sHtml+="<form id='f_2_s' name='f_2_s' method='post' onsubmit='return false;'>";
						sHtml+="<input type='hidden' id='s_job_kind' name='s_job_kind' />";
						sHtml+="<input type='hidden' id='s_data_center' name='s_data_center' />";
						
						sHtml+="<ul id='ly_searchJobs' style='position:absolute;z-index:2999;display:none;'>";
						sHtml+="	<li style='width:240px;'>";
						
						sHtml+="		<div style='float:left;padding-top:3px;width:70px;' class='cl_svr_grp' >시스템</div>";
						sHtml+="			<select id='s_svr_grp' name='s_svr_grp' style='width:160px;' class='cl_svr_grp'>";
				<%
						for(int i=0;i<aGrp.length;i++){
				%>
<%-- 						sHtml+="			<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("SVR.SYS.GB."+aGrp[i]+"") %></option>";	 --%>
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
						sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업서버</div>";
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
						sHtml+="<input type='hidden' id='fb_cmd' name='fb_cmd' value='<%=fb_cmd %>'/>";
						sHtml+="<input type='hidden' id='doc_gb' name='doc_gb' value='"+doc_gb+"' />";
						
						sHtml+="<div id='hid_inputs' style='display:none;'></div>";
						
						sHtml+="<table style='width:100%;height:585px;border:none;'><tr><td style='vertical-align:top;height:100%;width:65%;' >";
						
						sHtml+="<table style='width:100%;height:100%;border:none;'><tr style='height:10px;'><td style='vertical-align:top;'><h4 class='ui-widget-header ui-corner-all'><div class='title_area' ><span style='float:left;'>";
						
						if(doc_gb=='11'||doc_gb=='12'||doc_gb=='13'||doc_gb=='31'){
							sHtml+="의뢰서";
						}else if (doc_gb == "51"){
							sHtml+="파일전송";
						}else{
							sHtml+="요청서";
						}
						
						sHtml+="</span>";
						
						sHtml+="<span style='float:right;margin:2px 3px 0px 0px;'><input type='hidden' id='doc_etc_3' name='doc_etc_3'/><input type='hidden' id='doc_etc_4' name='doc_etc_4'/>  ";
						
						if (doc_gb != '51') {
							sHtml+="<select id='doc_etc_34' name='doc_etc_34' >";
						<%
								for(int i=0;i<aKind.length;i++){
									if( "CTM".equals(aKind[i]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
									
									if( "IPL".equals(aKind[i]) || CommonUtil.toArrayList(CommonUtil.getMessage("JOB.GRP_ORDER.KIND").split(",")).contains(aKind[i]) ){
// 										out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
										out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
									}else if("CHK_C".equals(aKind[i])){
// 										out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
										out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
									}else{
										if("CTM".equals(aKind[i])){
											aGb = CommonUtil.getMessage("CTM.GB").split(",");
											for(int n=0;n<aGb.length;n++){
// 												out.println("if(doc_gb!='31') sHtml += \"<option value='"+aKind[i]+","+aGb[n] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i])+" ["+CommonUtil.getMessage("CTM."+aGb[n]+".NM")+"]" +"</option>\" ");
												out.println("if(doc_gb!='31') sHtml += \"<option value='"+aKind[i]+","+aGb[n] +"' >"+aKind_nm[i]+" ["+CommonUtil.getMessage("CTM."+aGb[n]+".NM")+"]" +"</option>\" ");
											}
										}else{
// 											out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
											out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
										}
									}
								}	
						%>
							sHtml+="</select>";
						}
						
						sHtml+="			</span></div>";
						sHtml+="		<div style='clear:both;' />";
						sHtml+="</h4></td></tr>";
						
						sHtml+="<tr><td id='ly_g_tmp1' style='vertical-align:top;' >";
						sHtml+="<div id='g_tmp1' class='ui-widget-header ui-corner-all' ></div>";
						sHtml+="</td></tr>";
						sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
						
						if(doc_user_cd=='<%=SS_USER_CD %>'){
						sHtml+="<div align='right' class='btn_area_s' >";
						if(doc_gb!='31' && doc_gb!='51') sHtml+="<span id='btn_job_view' style='float:left;' >"+( (doc_gb=='03'||doc_gb=='13')?"작업수정":"작업보기" )+"</span>";
						sHtml+="&nbsp";
						if(doc_gb=='01'||doc_gb=='03'||doc_gb=='11'||doc_gb=='31') sHtml+="<span id='btn_job_graph' style='float:left; margin-left:4px;' >작업그래프</span>";
						if(doc_gb=='03'||doc_gb=='13') sHtml+="<span id='ly_doc03_text' style='float:left;color:red;' >*문서저장후 목록에 있는 작업을 수정합니다.</span>";
						sHtml+="<span id='btn_admin' style='display:none;'>관리자즉시결재</span>";
						sHtml+="&nbsp";
						sHtml+="<span id='btn_udt' style='display:none;'>저장</span>";
						sHtml+="&nbsp";
						sHtml+="<span id='btn_del' style='display:none;'>삭제</span>";
						sHtml+="</div>";
						}
						sHtml+="</h5></td></tr></table>";
						
						sHtml+="</td><td style='vertical-align:top;width:2px;height:100%;' ></td><td style='vertical-align:top;height:100%;width:35%;' >";
						
						sHtml+="<table style='width:100%;height:100%;border:none;'><tr style='height:10px;'><td style='vertical-align:top;'><h4  class='ui-widget-header ui-corner-all'  >";
						sHtml+="<div id='t_g_tmp2' class='title_area' ><select id='approval_line_cd' name='approval_line_cd' style='height:17px' ></select></div>";
						if(doc_gb!='51') sHtml+="<div id='t_g_tmp2_1' class='title_area' style='display:none;'>"+( (doc_gb=='31')?"업무선택":"작업선택" )+"</div>";
						sHtml+="</h4></td></tr>";
						sHtml+="<tr><td id='ly_g_tmp2' style='vertical-align:top;' >";
						sHtml+="<div id='g_tmp2' class='ui-widget-header ui-corner-all' ></div>";
						sHtml+="<div id='g_tmp2_1' class='ui-widget-header ui-corner-all' style='display:none;' ></div>";
						sHtml+="</td></tr>";
						sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
						
						if(doc_user_cd=='<%=SS_USER_CD %>'){
						sHtml+="<div align='right' class='btn_area_s' >";
						if(doc_gb!='51') sHtml+="<span id='btn_jobs' style='float:left;' >"+( (doc_gb=='31')?"업무선택":"작업선택" )+"</span>";
						sHtml+="<span id='btn_line' style='float:left;display:none;' >결재선선택</span>";
						sHtml+="<span id='btn_report' style='float:right;'>결재요청</span>";
						sHtml+="</div>";
						}
						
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
						
						if(pop_yn!=null && pop_yn=='Y'){
							
						}else{
							$('#dl_tmp').remove();
							$('body').append(sHtml);
						}
						
						if(doc_gb=='03'||doc_gb=='13'){
							$('#btn_job_view').show();
							$('#btn_report').show();
							$('#ly_doc03_text').hide();
						}
						
						$('#btn_ins').hide();
						$('#btn_udt').show();
						$('#btn_del').show();
						$('#btn_report').show();
						
						var icons = null;
						icons = "<div style='float:right'>";
						icons += "<a href='#' id='icon_searchJobs' title='Search' style='height:15px;' ></a>";
						icons += "</div>";
						$("#t_g_tmp2_1").append(icons);
						
						$('#icon_searchJobs').button({icons:{primary:'ui-icon-search'},text:false}).unbind('click').click(function(e){
							$('#btn_searchJobs').button().unbind('click').click(function(){
								$('#ly_searchJobs').hide();
								if(doc_gb=='31') getAutoWorkList($('#s_job_kind').val());
								else if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
// 								else getAutoDefJobList(doc_gb);
								else getAutoDefJobList(doc_gb, $('#s_job_kind').val(), $('#s_svr_grp').val());
							});
							
							$( "#ly_searchJobs" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "right top",at: "center",of: e,collision: "fit" });
						});
						
						var headerObj = new Array();
						var hTmp1 = "";
						var hTmp2 = "";
						hTmp1 += "<div class='cellTitle_1' >문서번호</div>";
						hTmp2 += "<div class='cellContent_1' >"+doc_cd+"</div>";
						hTmp1 += "<div class='cellTitle_1' >기안자</div>";
						hTmp2 += "<div class='cellContent_1' >["+doc_dept_nm+"]["+doc_duty_nm+"] "+doc_user_nm+"</div>";
						hTmp1 += "<div class='cellTitle_1' >제 목</div>";
						hTmp2 += "<div class='cellContent_1'><div class='gridInput_area' ><input type='text' name='doc_title' id='doc_title' style='width:100%;border:0px none;'></div></div>";
						hTmp2 += "<div class='cellContent_1'><div class='gridInput_area' ><input type='text' name='doc_title' id='doc_title' style='width:100%;border:0px none;'></div></div>";
						if(doc_gb=='51'){
							hTmp1 += "<div class='cellTitle_1' style='height:140px;'>내 용</div>";
							hTmp2 += "<div class='cellContent_1' style='height:140px;'><div class='gridInput_area' ><textarea name='doc_content' id='doc_content' wrap='off' style='width:100%;height:135px;'></textarea></div></div>";
						}else{
							hTmp1 += "<div class='cellTitle_1' style='height:160px;'>내 용</div>";
							hTmp2 += "<div class='cellContent_1' style='height:160px;'><div class='gridInput_area' ><textarea name='doc_content' id='doc_content' wrap='off' style='width:100%;height:155px;'></textarea></div></div>";
						}
						if(doc_gb=='11'){
							hTmp1 += "<div class='cellTitle_1' >기준일</div>";
							hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' > ( Hold : <select id='doc_etc_2' name='doc_etc_2' ><option value='Y' >Y</option><option value='N' >N</option></select> )</div>";
							hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
							hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
						}else if(doc_gb=='12'||doc_gb=='13'){
							hTmp1 += "<div class='cellTitle_1' >기준일</div>";
							hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' ></div>";
							hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
							hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
						}else if(doc_gb=='31'){
							hTmp1 += "<div class='cellTitle_1' >기준일</div>";
							hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' ></div>";
							hTmp1 += "<div class='cellTitle_1' style='height:210px;'>업무</div>";
							hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
						}else if(doc_gb=='51'){
							
							if ( trans_gb == '00' || trans_gb == '01' ) {
								hTmp1 += "<div class='cellTitle_1' >서버명</div>";
								hTmp2 += "<div class='cellContent_1' >"+recevie_cd+"</div>";
							}
							
							hTmp1 += "<div class='cellTitle_1' style='height:210px;'>파일</div>";
							hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
							hTmp2 += "<input type='hidden' id='doc_etc_1' name='doc_etc_1' value='"+doc_etc_1+"'>";
						}else{
							hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
							hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
						}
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
						
						if(pop_yn!=null && pop_yn=='Y'){
							gridObj_s = $('#'+gridObj_s.id).data('gridObj');
						}else{
							viewGrid_1(gridObj_s,'ly_'+gridObj_s.id,{enableColumnReorder:true},'AUTO');
						}
						
						$('#ly_doc_cd').html(doc_cd);
						$('#doc_cd').val(doc_cd);
						$('#doc_title').val(toHtmlV(doc_title));
						$('#doc_content').val(toHtmlV(doc_content));
						
						$('#doc_etc_1').val(toHtmlV(doc_etc_1));
						$('#doc_etc_2').val(toHtmlV(doc_etc_2));
						$('#doc_etc_3').val(toHtmlV(doc_etc_3));
						$('#doc_etc_4').val(toHtmlV(doc_etc_4));
						
						var _doc_etc_34 = $('#doc_etc_3').val();
						if($('#doc_etc_4').val()!='') _doc_etc_34+=','+$('#doc_etc_4').val();
						setSelectedValue(document.getElementById('doc_etc_34'),_doc_etc_34);
						$("#doc_etc_34").unbind('change').change(function() {
							var doc_etc_34 = $(this).val();
							var _doc_etc_3 = doc_etc_34;
							var _doc_etc_4 = '';
							if(doc_etc_34.indexOf(',')>-1){
								_doc_etc_3 = doc_etc_34.split(',')[0];
								_doc_etc_4 = doc_etc_34.split(',')[1];
							}
							
							$('#f_2_s #s_job_kind').val(_doc_etc_3);
							
							$('.cl_svr_grp').show();
							$('#f_2_s #s_svr_grp').prop('disabled',false);
							if(_doc_etc_3=='DR'){
								$('#f_2_s #s_svr_grp option').prop('disabled',true);
								$('#f_2_s #s_svr_grp option[value=""]').prop('disabled',false);
								$('#f_2_s #s_svr_grp option[value*=DR]').prop('disabled',false);
								$('#f_2_s #s_svr_grp option:enabled:first').prop('selected',true);
							}else if(_doc_etc_3=='CTM'){
								$('#f_2_s #s_data_center').val(_doc_etc_4);
								$('.cl_svr_grp').hide();
								$('#f_2_s #s_svr_grp').prop('disabled',true);
								setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=CTM_JOB_WORK&s_c_etc_5='+encodeURIComponent(_doc_etc_4)+'&f_opt='+encodeURIComponent(':: 업무그룹 ::') );
								$("#f_2_s #s_job_work").trigger('change');
							}else{
								$('#f_2_s #s_svr_grp option').prop('disabled',false);
								$('#f_2_s #s_svr_grp option:enabled:first').prop('selected',true);
							}
							if(_doc_etc_3!='CTM' && doc_gb!='31') $("#f_2_s #s_svr_grp").trigger('change');
							
							var chg_yn = 'N';
							if( $('#doc_etc_3').val()!=_doc_etc_3 || (_doc_etc_3=='CTM' && $('#doc_etc_4').val()!=_doc_etc_4) ){
								chg_yn='Y';
							}
							
							$('#doc_etc_3').val(_doc_etc_3);
							$('#doc_etc_4').val(_doc_etc_4);
							
							getApprovalLineConfUserList(doc_gb,$('#approval_line_cd').val());
							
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
										getAutoWorkList($('#f_s #s_job_kind').val(), $('#f_s #s_svr_grp').val());
									}else{
										if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
// 										else getAutoDefJobList(doc_gb);
										else getAutoDefJobList(doc_gb, $('#f_2_s #s_job_kind').val(), $('#f_2_s #s_svr_grp').val());
									}
								}
							}
							
						});
						$("#f_2_s #s_svr_grp").unbind('change').change(function() {
							setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=JOB_WORK&s_c_etc_4='+$("#f_2_s #s_job_kind").val()+'&s_c_etc_5='+encodeURIComponent($(this).val())+'&f_opt='+encodeURIComponent(':: 업무그룹 ::') );
							$("#f_2_s #s_job_work").trigger('change');
						});
						$("#f_2_s #s_job_work").change(function() {
							if($('#f_2_s #s_job_kind').val()=='CTM') setSelectItemList('<%=sContextPath %>/common.do?c=cData_ctm&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_data_center='+$('#f_2_s #s_data_center').val()+'&s_job_work='+encodeURIComponent($(this).val()) );
							else setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_job_kind='+$('#f_2_s #s_job_kind').val()+'&s_svr_grp='+$('#f_2_s #s_svr_grp').val()+'&s_job_work='+encodeURIComponent($(this).val()) );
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
						
						if(pop_yn!=null && pop_yn=='Y'){
							gridObj_s_2 = $('#'+gridObj_s_2.id).data('gridObj');
						}else{
// 							viewGrid_1(gridObj_s_2,"ly_"+gridObj_s_2.id);
							viewGrid_1(gridObj_s_2,'ly_'+gridObj_s_2.id,{enableColumnReorder:true},'AUTO');
						}
						
						// 파일전송일 경우 하단의 작업 목록 그리드 대신 파일 목록 그리드 조회
						if (doc_gb == '51') {
						
							var gridObj_s_3 = {
								id : "g_jobs"
								,colModel:[
	    
									{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:40,minWidth:40,headerCssClass:'cellCenter',cssClass:'cellCenter'}
									,{formatter:gridCellNoneFormatter,field:'file_nm',id:'file_nm',name:'파일명',width:160,minWidth:160,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:'recevie_dir',id:'recevie_dir',name:'위치',width:210,minWidth:210,headerCssClass:'cellCenter',cssClass:'cellLeft'}
							   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   	]
								,rows:[]
								,grid_idx:0
							};
							
						} else {
							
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
							   		,{formatter:gridCellNoneFormatter,field:'svr_grp',id:'svr_grp',name:'svr_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		
							   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'log_seq',id:'log_seq',name:'log_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		
							   		,{formatter:gridCellNoneFormatter,field:'order_id',id:'order_id',name:'order_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'discription',id:'discription',name:'discription',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'sched_table',id:'sched_table',name:'sched_table',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   	]
								,rows:[]
								,grid_idx:0
							};
						}
							
						if(pop_yn!=null && pop_yn=='Y'){
							destroyGrid(gridObj_s_3);
							viewGrid_1(gridObj_s_3,'ly_'+gridObj_s_3.id,{enableColumnReorder:true},'AUTO');
						}else{
							viewGrid_1(gridObj_s_3,'ly_'+gridObj_s_3.id,{enableColumnReorder:true},'AUTO');
						}
						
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
										
										key = getCellValueGridIdx(gridObj_s_3,grid_idxs[i],(doc_gb=='31')?'job_work':'job_id');
										aKey.splice(aKey.indexOf(key),1);
										delGridRowGridIdx(gridObj_s_3,grid_idxs[i]);
									}
									
									if(doc_gb=='03'||doc_gb=='13'){
										$('#btn_job_view').hide();
										$('#btn_report').hide();
										$('#ly_doc03_text').show();
									}
								});
							}else{
								$('#contextMenu_jobs_02').addClass('ui-state-disabled').unbind('click');
							}
								
							$( "#ly_ContextMenu_jobs" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
						});
						
						if(doc_gb=='31'){
							$('#'+gridObj_s_3.id).data('grid').onDblClick.subscribe(function (e, args) {
								
								e.preventDefault();
								
								var grid = $('#'+gridObj_s_3.id).data('grid');
								var cell = grid.getCellFromEvent(e);
								
								var job_kind = getCellValue(gridObj_s_3,cell.row,'job_kind');
								var job_work = getCellValue(gridObj_s_3,cell.row,'job_work');
								var svr_grp = getCellValue(gridObj_s_3,cell.row,'svr_grp');
								
								top.popDefJobGraph(
										job_kind
										,job_work
										,''
										,''
										,svr_grp
										);
							});	
						}
						
						setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=approval_line_cd&itemGb=approvalLineConfList&s_user_cd=<%=SS_USER_CD %>');
						
						$('#approval_line_cd').unbind('change').change(function(){
							getApprovalLineConfUserList(doc_gb,$(this).val());
						});
						
						//내문서 -> 보관문서 -> 결재선 한개일 경우 자동 세팅 
						setTimeout(function(){
							if($('#approval_line_cd option').size() == 2){  
								$('#approval_line_cd').trigger('change');
							} 
						}, 300);   
						
						$( "#btn_job_view" ).button().unbind('click').click(function(){
							
							if($('#doc_etc_3').val()=='CTM'){
								$('#f_tmp',top.document).empty();
								$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
								
								var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
								if(len>0){
									
									var sTmp = '';
									for(var i=0;i<len;i++){
										sTmp += "\n"+getCellValue(gridObj_s_3,i,'job_id');	
									}
									$('#s_job_ids',top.document).val(sTmp);
									
									if(doc_gb=='01' || doc_gb=='03'){
										$('#f_tmp',top.document).append("<input type='hidden' id='s_doc_cd' name='s_doc_cd' />");
										$('#s_doc_cd',top.document).val(doc_cd);
										
										top.popDefJobM_ctm($('#doc_etc_3').val(),'',$('#doc_etc_4').val(),'');
									}else if(doc_gb=='13'){
										$('#f_tmp',top.document).append("<input type='hidden' id='s_doc_cd' name='s_doc_cd' />");
										$('#s_doc_cd',top.document).val(doc_cd);
										
										top.popActJobM_ctm($('#doc_etc_3').val(),'',$('#doc_etc_4').val());
									}else{
										top.popDefJobV_ctm($('#doc_etc_3').val(),'',$('#doc_etc_4').val());
									}
								}
							}else{
								$('#f_tmp',top.document).empty();
								$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
								
								var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
								if(len>0){
									
									var sTmp = '';
									for(var i=0;i<len;i++){
										sTmp += "\n"+getCellValue(gridObj_s_3,i,'job_id');	
									}
									$('#s_job_ids',top.document).val(sTmp);
									
									if(doc_gb=='03') top.popDefJobMDocUdt(doc_cd,'Y');
									else top.popDefJobM();
								}
							}
							
						});
						
						$( "#btn_job_graph" ).button().unbind('click').click(function(){
							var len = $('#'+gridObj_s_3.id).data('dataView').getLength(); 
							if(len>0){
									var obj 	= $('#'+gridObj_s_3.id).data('gridObj');
									var grid 	= $('#'+gridObj_s_3.id).data('grid');
									
									var job_kind = '<%=s_job_kind%>';
									var job_work = '<%=s_job_work%>';
		// 							var svr_grp = getCellValue(gridObj_s_3, 0,'svr_grp');
									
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
											,''
											,''
											,''
											,''
											,job_ids
											,doc_gb
											);
								}
							});
						
						<%if("99".equals(SS_USER_GB)){ %>
						if(doc_gb=='01'||doc_gb=='02'||doc_gb=='03'||doc_gb=='51'){
							$( "#btn_admin" ).show().button().unbind('click').click(function(){
								
								if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
								if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
								
								$('#f_2 #hid_inputs').empty();
								var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
								if(len>0){
									
									var aHtml = [];
									if($('#doc_etc_3').val()=='CTM'){
										for(var i=0;i<len;i++){
											aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
											aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
										}
									}else{
										for(var i=0;i<len;i++){
											aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
											aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
										}
									}
									
									$('#f_2 #hid_inputs').html(aHtml.join(''));
									
								}else{
									alert('[작업] <%=CommonUtil.getMessage("ERROR.16") %>');
									return false;
								}
								
								if(confirm('[결재요청,결재]과정을 생략하고 작업을 승인합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')){
									$('#f_2 #doc_state').val('02');
									goPrc_doc('udt');
								}
								
							});
						}
						<%}%>
						
						$( "#btn_udt" ).button().unbind('click').click(function(){
							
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
									}else{
										if($('#doc_etc_3').val()=='CTM'){
											if(doc_gb=='01'||doc_gb=='02'||doc_gb=='03'){
												aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
												aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
											}else{
												aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
												aHtml.push("<input type='hidden' name='description' value='"+getCellValue(gridObj_s_3,i,'description')+"'  />");
												aHtml.push("<input type='hidden' name='sched_table' value='"+getCellValue(gridObj_s_3,i,'sched_table')+"'  />");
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
							goPrc_doc('udt');
						});
						
						$( "#btn_del" ).button().unbind('click').click(function(){
							if(confirm('<%=CommonUtil.getMessage("DEBUG.07") %>')) goPrc_doc('del');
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
									   	]
										,rows:[]
								};
								
// 								viewGrid_1(gridObj_s_2_1,"ly_g_tmp2");  
								viewGrid_1(gridObj_s_2_1,'ly_g_tmp2',{enableColumnReorder:true},'AUTO');   
								
								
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
													
													var job_id 			= getCellValue(gridObj_s_2_1,aSelRow[i],'job_id');
													var ver_seq 		= getCellValue(gridObj_s_2_1,aSelRow[i],'ver_seq');
													var job_nm 			= getCellValue(gridObj_s_2_1,aSelRow[i],'job_nm');
													var description 	= getCellValue(gridObj_s_2_1,aSelRow[i],'description');
													var sched_table 	= getCellValue(gridObj_s_2_1,aSelRow[i],'sched_table');
													
													var cmd_node 		= getCellValue(gridObj_s_2_1,aSelRow[i],'cmd_node');
													var cmd_owner 		= getCellValue(gridObj_s_2_1,aSelRow[i],'cmd_owner');
													var cmd 			= getCellValue(gridObj_s_2_1,aSelRow[i],'cmd');	
													
													var key 			= job_id;
													
													if(!(aKey.indexOf(key)>-1)){
														obj.grid_idx++;
														var row = {
																job_id:job_id
																,ver_seq:ver_seq
																,job_nm:job_nm																
																,grid_idx:obj.grid_idx																
																,description:description
																,sched_table:sched_table
																
																,cmd_node:cmd_node
																,cmd_owner:cmd_owner
																,cmd:cmd 
														};
														
														aKey.push(key);
														addGridRow(obj,row);
														
														iAddRow++;
													}
												}
												
											}
											if( (doc_gb=='03'||doc_gb=='13') && iAddRow>0){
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
									getAutoWorkList($('#s_job_kind').val());
								}else{
									if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
// 									else getAutoDefJobList(doc_gb);
									else getAutoDefJobList(doc_gb, $('#s_job_kind').val(), $('#s_svr_grp').val());
								} 
							}
							
						});
						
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
							
							if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
							if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
							if( isNullInput($('#f_2 #approval_line_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[결재선]","") %>') ) return false;
							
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
									}else{
										if($('#doc_etc_3').val()=='CTM'){
											if(doc_gb=='01'||doc_gb=='02'||doc_gb=='03'){
												aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
												aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
											}else{
												aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
												aHtml.push("<input type='hidden' name='description' value='"+getCellValue(gridObj_s_3,i,'description')+"'  />");
												aHtml.push("<input type='hidden' name='sched_table' value='"+getCellValue(gridObj_s_3,i,'sched_table')+"'  />");
											}
											
										}else{
											aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
											aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
										}
										
									}
								}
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
							goPrc_doc('udt');
						});
						
						if(doc_gb=='02'||doc_gb=='12') doc_gb_nm = "<span style='color:red;'>"+doc_gb_nm+"</span>";
						else if(doc_gb=='03'||doc_gb=='13') doc_gb_nm = "<span style='color:blue;'>"+doc_gb_nm+"</span>";
						
						if(pop_yn!=null && pop_yn=='Y'){
							
						}else{
							dlPop02('dl_tmp',doc_gb_nm,1300,600,false,function(){getMyList();});
						}
						
						$("#doc_etc_1").val(doc_etc_1).unbind('click').click(function() {
							if(doc_gb=='31') dpCalMin(this.id,'yymmdd','<%=curOrderYmd %>');
							else dpCal(this.id,'yymmdd');
						});
						
						initIme();
						
						if (doc_gb=='31') {
							getDocWorkListMy(doc_cd);
						} else {
							if($('#doc_etc_3').val()=='CTM') {
								getDocJobListMy_ctm(doc_cd,doc_gb,$('#doc_etc_4').val());
							} else {
								if (doc_gb == '51') {
									getDocJobListMy_file(doc_cd, doc_gb);
								} else {
									getDocJobListMy(doc_cd,doc_gb);
								}
							}
						}
						
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDocWorkListMy(doc_cd){
		try{viewProgBar(true);}catch(e){}
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=docWorkList&doc_cd='+doc_cd;
		
		var xhr = new XHRHandler( url, frm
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
					
					var obj = $('#g_jobs').data('gridObj');
					obj.rows = rowsObj;
					setGridRows(obj);
					//컬럼 자동 조정 기능
					$('body').resizeAllColumns();
					
					$.each(rowsObj,function(idx,data){
						var job_work = rowsObj[idx].job_work;
						
						aKey.push(job_work);
						obj.grid_idx++;
					});
				});
				
				try{viewProgBar(false);}catch(e){}
			}
		, null );
		
		xhr.sendRequest();
	}
</script>

