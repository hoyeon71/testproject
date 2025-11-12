<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	
	String aGb[] = null;
	String aGbl[] = null;
	
	String lk_sort_yn 	= CommonUtil.isNull(paramMap.get("lk_sort_yn"),"N");
	
	String s_order_ymd 	= CommonUtil.isNull(paramMap.get("s_order_ymd"));

	String s_svr_grp_s 	= CommonUtil.isNull(paramMap.get("s_svr_grp_s"));
	String s_svr_cg 	= CommonUtil.isNull(paramMap.get("s_svr_cg"));
	
	String s_job_kind 	= CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_job_gb 	= CommonUtil.isNull(paramMap.get("s_job_gb"));
	String s_svr_grp 	= CommonUtil.isNull(paramMap.get("s_svr_grp"));
	
	String s_cmd_node 	= CommonUtil.isNull(paramMap.get("s_cmd_node"));
	String sl_cmd_node 	= CommonUtil.isNull(paramMap.get("sl_cmd_node"));
	
	String s_job_work 	= CommonUtil.isNull(paramMap.get("s_job_work"));
	String s_job_grp 	= CommonUtil.isNull(paramMap.get("s_job_grp"));
	String s_job_id 	= CommonUtil.isNull(paramMap.get("s_job_id"));
	String sl_job_id 	= CommonUtil.isNull(paramMap.get("sl_job_id"));
	String s_job_ids 	= CommonUtil.isNull(paramMap.get("s_job_ids"));
	String sl_job_nm 	= CommonUtil.isNull(paramMap.get("sl_job_nm"));
	
	String sl_km = CommonUtil.isNull(paramMap.get("sl_km"));
	
	String s_user_nm = CommonUtil.isNull(paramMap.get("s_user_nm"));
	String s_user_cd = CommonUtil.isNull(paramMap.get("s_user_cd"));
	
	String s_confirm_yn 		= CommonUtil.isNull(paramMap.get("s_confirm_yn"));
	String s_cyclic_yn 			= CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
	String s_approval_yn 		= CommonUtil.isNull(paramMap.get("s_approval_yn"));
	String s_compare_diff_yn 	= CommonUtil.isNull(paramMap.get("s_compare_diff_yn"));
	String s_cal_yn 			= CommonUtil.isNull(paramMap.get("s_cal_yn"));
	
	String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
	String s_group_cd  = CommonUtil.isNull(paramMap.get("s_group_cd"));
	
	// 그래프 조회 시 필요. (s_graph_group 이 Y 이면 업무별(서버별) 그래프로 이동)
	String s_graph_group = CommonUtil.isNull(paramMap.get("s_graph_group"));
	
	List<CommonBean> wList = CommonUtil.getCustomCodeAndList("JOB_WORK"
																,new String[]{"s_use_yn","s_c_etc_4","s_c_etc_5","group_cd","dept_cd","ss_user_gb"}
																,new String[]{"Y",s_job_kind,s_svr_grp,SS_GROUP_CD,SS_DEPT_CD,SS_USER_GB}
															);
	CommonBean wBean = null;
	
	String s_job_work_nm = "";
	if(!"".equals(s_job_work)) {
		wBean = CommonUtil.getCustomCodeDetail("JOB_WORK",s_job_work);
		s_job_work_nm = (String) wBean.getC_nm();
	}
	
	String s_plan_pt = CommonUtil.isNull(paramMap.get("s_plan_pt"));
	
	/* 작업서버전체 필터 추가 */
	String s_cmd_node_opt = CommonUtil.isNull(paramMap.get("s_cmd_node_opt"));
	String cmdNodeOpt = "<option value=''>:: 작업서버전체 ::</option>";
	if(!"".equals(s_cmd_node_opt)){
		String aTmp[] = s_cmd_node_opt.split(",");
		for(int i=0;i<aTmp.length;i++){
			cmdNodeOpt+="<option value='"+aTmp[i]+"'>"+aTmp[i]+"</option>";
		}
	}
	/* 작업서버전체 필터 추가 */
	
	/* 카테고리로 분류 시 사용 */
	String category = CommonUtil.isNull(paramMap.get("category"));
	/* 카테고리로 분류 시 사용 */
	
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
	
// 	String[] aGrp 				= CommonUtil.getMessage("SVR.SYS.GB").split(",");
	
	/*결재요청 버튼 클릭 시 사용*/
// 	String aKind[] 				= CommonUtil.getMessage("JOB.KIND").split(",");
	String aKind[] 				= config_id_array.split(",");
	String aKind_nm[] 			= menu_m_nm_array.split(",");
	
	//기본설정 -> 금지어체크컨펌여부
	String confirm_yn = CommonUtil.getCustomCodeSV("CONFIRM_YN");
// 	//로그인사용자 금지어
// 	UserBean userDetail 		= CommonUtil.getUserDetail(SS_USER_CD);
// 	//로그인사용자 그룹 금지어 
// 	UserBean userGroupDetail 	= CommonUtil.getUserGroupDetail(SS_USER_CD); 
 	
// 	String fb_cmd_group 		= "";
// 	if(!CommonUtil.isNull(userGroupDetail).equals("")) fb_cmd_group = userGroupDetail.getFb_cmd();    
	 
// 	//없는 값 이면 ,제거
// 	fb_cmd = CommonUtil.isNull(userDetail.getFb_cmd());
// 	fb_cmd = CommonUtil.isNull(fb_cmd_group).equals("")?fb_cmd:fb_cmd + "," + CommonUtil.isNull(fb_cmd_group);
	
	String s_work_time 			= CommonUtil.getCustomCodeSV("S_WORK_TIME") + CommonUtil.getCustomCodeSV_2("S_WORK_TIME");
	String e_work_time 			= CommonUtil.getCustomCodeSV("E_WORK_TIME") + CommonUtil.getCustomCodeSV_2("E_WORK_TIME");
	String cal_cd 				= CommonUtil.getCustomCodeSV("CAL_CD");
	String today 				= CommonUtil.getCurDate("YMD");
	boolean bizDay_yn 			= CommonUtil.isBizDay(today, cal_cd);
	
	/*결재선 최소 갯수 비교 변수*/
	int user_approval_count = Integer.parseInt(CommonUtil.getCustomCodeSV("USER_APPROVAL_COUNT"));
	
	/*서브 타이틀 변수 */
	String menuBNm = CommonUtil.isNull(paramMap.get("menuBNm"));
	
%>
<form id="f_checkShellContents" name="f_checkShellContents" method="post" onsubmit="return false;">
	<input type='hidden' id='checkShellContents_result' name='checkShellContents_result' />
</form>

<form id="f_plan" name="f_plan" method="post" onsubmit="return false;">
	<input type='hidden' id='s_job_kind' 		name='s_job_kind' 		value='<%=s_job_kind %>' 	/>
	<input type='hidden' id='s_job_gb' 			name='s_job_gb' 		value='<%=s_job_gb %>' 		/>
	<input type='hidden' id='s_svr_cg' 			name='s_svr_cg' 		value='<%=s_svr_cg %>' 		/>
	<input type='hidden' id='s_svr_grp' 		name='s_svr_grp' 		value='<%=s_svr_grp %>' 	/>
	<div id='hid_inputs' style='display:none;'></div>
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_job_kind' 		name='s_job_kind' 		value='<%=s_job_kind %>' 	/>
					<input type='hidden' id='s_job_gb' 			name='s_job_gb' 		value='<%=s_job_gb %>' 		/>
					<input type='hidden' id='s_svr_cg' 			name='s_svr_cg' 		value='<%=s_svr_cg %>' 		/>
					<input type='hidden' id='s_svr_grp' 		name='s_svr_grp' 		value='<%=s_svr_grp %>' 	/>
					<input type='hidden' id='lk_sort_yn' 		name='lk_sort_yn' 		value='<%=lk_sort_yn %>' 	/>
					<input type='hidden' id='s_cmd_node_opt' 	name='s_cmd_node_opt' 	value='<%=s_cmd_node_opt %>'	/>
					<input type='hidden' id='s_newday_h' 		name='s_newday_h' 		value='<%=new_day_h %>' 	/>
					<input type='hidden' id='category' 			name='category' 		value='<%=category %>' 	/>
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:240px;'>
							<div style='float:left;padding-top:3px;width:70px;'>작업ID</div>
								<input type='text' id='sl_job_id' name='sl_job_id' value='<%=sl_job_id %>' class='ime_disabled_u' style='width:160px;' />
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>작업IDs</div>
								<textarea id='s_job_ids' name='s_job_ids' class='ime_disabled_u' style='width:160px;height:70px;' ><%=s_job_ids %></textarea>
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>작업명</div>
								<input type='text' id='sl_job_nm' name='sl_job_nm' value='<%=sl_job_nm %>' style='width:160px;' />
							<div style='clear:both;' />
							
							<!-- div style='float:left;padding-top:3px;width:70px;'>작업서버</div>
								<input type='text' id='s_cmd_node' name='s_cmd_node' value='<%=s_cmd_node %>' style='width:160px;' />
							<div style='clear:both;' /-->
							<div style='float:left;padding-top:3px;width:70px;'>작업서버</div>
								<input type='text' id='sl_cmd_node' name='sl_cmd_node' value='<%=sl_cmd_node %>' style='width:160px;' />
							<div style='clear:both;' />
							<%-- 
							<div style='float:left;padding-top:3px;width:70px;'>담당자(%)</div>
								<input type='text' id='s_user_nm' name='s_user_nm' value='<%=s_user_nm %>' style='width:160px;' />
							<div style='clear:both;' />
							 --%>
							<div style='float:left;padding-top:3px;width:70px;'>KM</div>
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
						</li>
					</ul>
				
					<div  id='t_<%=gridId %>' class='title_area' >
						<span>
							<%if(s_svr_grp.equals("")) {%>
<%-- 								[전체]<%=CommonUtil.getMessage("CATEGORY.GB.11.GB.1101") %> --%>
								[전체]<%=menuBNm %>
							<%}else {%>
<%-- 								[<%=s_svr_grp_nm  %>] <%=CommonUtil.getMessage("CATEGORY.GB.11.GB.1101") %> --%>
								[<%=s_svr_grp_nm  %>] <%=menuBNm %>
							<%}%>
						</span>
					</div>
				</form>	
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<div id='hid_inputs' style='display:none;'></div>
				
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
					
					<span id='btn_job' >작업담당자</span>
					<%if(!s_job_work.equals("")){%>
						<span id='btn_write'>작업등록</span>
					<%}%>
					<span id='btn_excel' style='display:none'>Excel Export</span>
					<span id='btn_appr'  style='display:none;'>결재요청</span>
					<span id='btn_grp_order' style='display:none;'>그룹오더</span>
					<span id='btn_grp_order_sm' style='display:none;'>그룹오더(SM)</span>
<!-- 					<span id='btn_plan_def' style='display:none;'>프로젝트등록</span> -->
					<%if(!s_job_work.equals("")) {%>
						<span id='btn_plan_order' style='display:none;'>프로젝트오더</span>
						<span id='btn_plan_order_sm' style='display:none;'>프로젝트오더(SM)</span>
					<%}%>
				</div>
			</h4>
		</td>
	</tr>
</table>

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
	<!-- <li id='contextMenu_01_01' ><a href="#">전체선택</a></li> -->
	<li id='contextMenu_01_02' ><a href="#">작업정보/편집</a></li>
	
	<li id='contextMenu_01_33' ><a href="#">선후행정보</a></li>
	<li id='contextMenu_01_31' ><a href="#">변경이력</a></li>
	<li id='contextMenu_01_32' ><a href="#">승인후 파일변경비교</a></li>
	
	<!-- Map과 동일하게 기능 추가 -->
	<li id='contextMenu_01_21' ><a href="#">결재문서</a></li>
	<!-- Map과 동일하게 기능 추가 -->
	
	<li id='contextMenu_01_23' ><a href="#">수정원복</a></li>
	
	<li class='ui-state-disabled'> ============== </li>
	
	<!-- 우클릭 → 결재요청페이지 -->
	<li id='contextMenu_01_22' ><a href="#">결재[등록/수정]</a></li>
	
	<%if( /* !("IPL".equals(s_job_kind)) && */ 
			( ( ("99".equals(SS_USER_GB) || "98".equals(SS_USER_GB)) && "Y".equals(CommonUtil.getMessage("ERA.A.ORDER_YN")) ) || !"Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.U")) )
	){ %>
	<!-- li id='contextMenu_01_03' ><a href="#">Selected : 작업 [Order]</a></li-->
		<%if(!("IPL_D".equals(s_job_kind) || "IPL".equals(s_job_kind) || "DR".equals(s_job_kind))){ %>
			<li id='contextMenu_01_04' ><a href="#"> 작업(관리자)[Order]</a></li>
		<%}else{%>
			<li id='contextMenu_01_04' ><a href="#"> 관리자[그룹 (Order)]</a></li>
		<%}%>
	<%} %>
	
	<%if(!("IPL_D".equals(s_job_kind) || "IPL".equals(s_job_kind) || "DR".equals(s_job_kind))){ %>
		<li id='contextMenu_01_06' ><a href="#"> 결재[작업 (Order)]</a></li>
	<%}else{%>
		<li id='contextMenu_01_06' ><a href="#"> 결재[그룹 (Order)]</a></li>
	<%}%>
	
	<li id='contextMenu_01_05' ><a href="#"> 결재[삭제]</a></li>
	
</ul>

	
<script>
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = '';
		var doc_cd = getCellValue(gridObj,row,'doc_cd');
		var udt_doc_cd = getCellValue(gridObj,row,'udt_doc_cd');
		var udt_job_id = getCellValue(gridObj,row,'udt_job_id');
		
		//수정요청서가 진행중이면 보여줌. 2025.10.10 이상훈
		if(udt_doc_cd){
			doc_cd = udt_doc_cd;
		}
		
		if (columnDef.id == 'doc_state_nm') {
		    <% if ("99".equals(SS_USER_GB)) { %>
		        ret = "<a href='#' "
		            + "onclick=\""
		            // 🔸 조건: udt_doc_cd가 비어 있고, udt_job_id가 존재하면 alert
		            + "if((!'" + udt_doc_cd + "' || '" + udt_doc_cd + "'=='null' || '" + udt_doc_cd + "'=='undefined') "
		            + "&& ('" + udt_job_id + "' && '" + udt_job_id + "'!='null' && '" + udt_job_id + "'!='undefined')) {"
		            + "alert('진행 중인 작업수정 요청서가 없습니다. \\n기존 문서를 보여줍니다. \\n참고해 주세요.');}"
		            // 🔸 조건 통과 시 popDocView 실행
		            + "popDocView('AA','<%=sContextPath %>','" + doc_cd + "','<%=SS_USER_CD %>','" + udt_doc_cd + "','" + udt_job_id + "');"
		            + "\">" + value + "</a>";
		    <% } else { %>
		        ret = "<a href='#' "
		            + "onclick=\""
		            // 🔸 조건: udt_doc_cd가 비어 있고, udt_job_id가 존재하면 alert
		            + "if((!'" + udt_doc_cd + "' || '" + udt_doc_cd + "'=='null' || '" + udt_doc_cd + "'=='undefined') "
		            + "&& ('" + udt_job_id + "' && '" + udt_job_id + "'!='null' && '" + udt_job_id + "'!='undefined')) {"
		            + "alert('진행 중인 작업수정 요청서가 없습니다. \\n기존 문서를 보여줍니다. \\n참고해 주세요.');}"
		            // 🔸 조건 통과 시 popDocView 실행
		            + "popDocView('V','<%=sContextPath %>','" + doc_cd + "','','" + udt_doc_cd + "','" + udt_job_id + "');"
		            + "\">" + value + "</a>";
		    <% } %>
		}
		
		return ret;
	}
	
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter,field:'doc_state_nm',id:'doc_state_nm',name:'결재',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_work_nm',id:'job_work_nm',name:'업무그룹',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_grp',id:'job_grp',name:'작업그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_nm',id:'job_nm',name:'작업명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_class',id:'job_class',name:'등급',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'confirm_yn',id:'confirm_yn',name:'Confirm',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_gb_nm',id:'job_gb_nm',name:'작업구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_owner',id:'cmd_owner',name:'실행계정',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
// 	   		,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'실행명령어',width:1000,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'pathCmd',id:'pathCmd',name:'실행명령어',width:1000,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_info',id:'cyclic_info',name:'Cyclic',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'in_job_cnt',id:'in_job_cnt',name:'선행',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'sched_time',id:'sched_time',name:'시작시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'sched_time_to',id:'sched_time_to',name:'시작제한시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'crs_time',id:'crs_time',name:'시작한계시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'cri_time',id:'cri_time',name:'종료한계시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'max_time',id:'max_time',name:'수행한계시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'sched',id:'sched',name:'스케줄',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		<%if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(s_job_kind) ){%>
	   		,{formatter:gridCellNoneFormatter,field:'ctm_cond_nm',id:'ctm_cond_nm',name:'CTMCond',width:160,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}%>
	   		
// 	   		,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'담당자',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'group_nm',id:'group_nm',name:'그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'avg_sec_nm',id:'avg_sec_nm',name:'평균수행',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'order_date',id:'order_date',name:'최종오더일시',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'ins_date',id:'ins_date',name:'등록일시',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'udt_date',id:'udt_date',name:'변경일시',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_gb',id:'job_gb',name:'job_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd_1',id:'user_cd_1',name:'user_cd_1',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd_2',id:'user_cd_2',name:'user_cd_2',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd_3',id:'user_cd_3',name:'user_cd_3',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node_user_cd',id:'cmd_node_user_cd',name:'cmd_node_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'job_work',id:'job_work',name:'job_work',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'business_group_cd',id:'business_group_cd',name:'business_group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd',id:'job_work_user_cd',name:'job_work_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_1',id:'job_work_user_cd_1',name:'job_work_user_cd_1',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_2',id:'job_work_user_cd_2',name:'job_work_user_cd_2',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_3',id:'job_work_user_cd_3',name:'job_work_user_cd_3',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'doc_cd',id:'doc_cd',name:'doc_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'doc_state',id:'doc_state',name:'doc_state',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'compare_diff_yn',id:'compare_diff_yn',name:'compare_diff_yn',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'udt_job_id',id:'udt_job_id',name:'udt_job_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'udt_user_cd',id:'udt_user_cd',name:'udt_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'udt_user_nm',id:'udt_user_nm',name:'udt_user_nm',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'udt_doc_cd',id:'udt_doc_cd',name:'udt_doc_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		
// 		viewGrid_1(gridObj,'ly_'+gridObj.id); 
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');  
		
		var icons = null;
		
		/* 그래프전환버튼 */
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_map' title='Map' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		/* 그래프전환버튼 */
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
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
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_plan_pt'),'<%=s_plan_pt %>');
		
		$("#s_plan_pt").unbind('change').change(function() {
			getDefJobList();
		});
		<%}%>
		
		/* 등급 필터 */
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_class' name='s_job_class' ><option value=''>::등급::</option>";
<%-- 		icons += "<select id='s_job_class' name='s_job_class' ><option value=''>::등급::</option><option value='M'><%=CommonUtil.getMessage("JOB.MAIN.NM") %></option>";
 		<%if( CommonUtil.toArrayList(CommonUtil.getMessage("CUSTOM.CODE.GB").split(",")).contains("JOB_MAIN_01") ){ %>
 		icons += "<option value='M_01'><%=CommonUtil.getMessage("JOB.MAIN_01.NM") %></option>";
 		<%} %>
 		<%if( CommonUtil.toArrayList(CommonUtil.getMessage("CUSTOM.CODE.GB").split(",")).contains("JOB_MAIN_02") ){ %
		icons += "<option value='M_02'><%=CommonUtil.getMessage("JOB.MAIN_02.NM") %></option>";
 		<%} %> --%>
		<%
		aGb = CommonUtil.getMessage("JOB.CLASS").split(",");
		for(int i=0;i<aGb.length;i++){
 		%>	 
			icons += "<option value='<%=aGb[i] %>'><%=aGb[i] %></option>";
		<%}%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_job_class'),'<%=s_job_class %>');
		/* 등급 필터 */
		
		/* 담당 */
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_user_cd' name='s_user_cd' ><option value=''>전체</option>";
		icons += "<option value='<%=SS_USER_CD %>' >그룹</option>";
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		/* 관리자일 경우 : 전체, 그 외 사용자일 경우 : 담당으로 default 설정*/
		<%if(!("99".equals(SS_USER_GB))){%>
			setSelectedValue(document.getElementById('s_user_cd'),'<%=SS_USER_CD %>');
		<%}%>
		/* 담당 */
		
		/* 작업그룹 */
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_grp' name='s_job_grp' style='width:120px;'></select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue_1(document.getElementById('s_job_grp'),'<%=s_job_grp %>','<%=s_job_grp %>');
		/* 작업그룹 */
		
		/* 업무그룹 */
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
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_job_work'),'<%=s_job_work %>');
		/* 업무그룹 */
		
		/* 작업서버전체 필터 추가 */
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_cmd_node' name='s_cmd_node' style='width:120px;' ><%=cmdNodeOpt %></select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_cmd_node'),'<%=s_cmd_node %>');
		/* 작업서버전체 필터 추가 */
		
		/* Forecast 필터 */
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "Forecast : <input type='text' id='s_order_ymd' name='s_order_ymd' style='width:70px;' value='<%=s_order_ymd %>' />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		$("#s_order_ymd").addClass("ime_disabled").addClass("mask-pint").attr("maxlength","8").keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;});
		$("#s_order_ymd").unbind('click').click(function() {
			dpCalMin(this.id,'yymmdd','<%=CommonUtil.getDateAddYMD(curOrderYmd,0,0,1) %>');
		});
		/* Forecast 필터 */
		
		$("#s_job_work").unbind('change').change(function() {
			setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_job_kind='+$('#s_job_kind').val()+'&s_svr_grp='+$('#s_svr_grp').val()+'&s_job_work='+encodeURIComponent($(this).val()),$('#s_job_grp').val() );
		});
		$("#s_job_work").trigger('change');
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getDefJobList();
		});
		
		/* 그래프 전환 버튼 */
		<%if("Y".equals(s_graph_group)){%>
			$('#icon_map').button({icons:{primary:'ui-icon-map'},text:false}).click(function(e){
				goGraph();
			});
		<%}%>
		/* 그래프 전환 버튼 */
		
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getDefJobList();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$('#ly_searchMenu_01').bind('keypress',function(e){
			if(e.keyCode==13) {
				$('#ly_searchMenu_01').hide();
				getDefJobList();
			}
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			$('#ly_ContextMenu_jobs').hide();
			$('#ly_ContextMenu_sJobs').hide();
				
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			if(!$(e.target).is('#ly_searchJobs *,#icon_searchJobs *')) $('#ly_searchJobs').hide();
			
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
		
		$('#'+gridObj.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var job_id = getCellValue(gridObj,cell.row,'job_id');
			
			$('#f_tmp',top.document).empty();
			
			//$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
			//$('#s_job_ids',top.document).val(job_id);
<%-- 			top.popDefJobM('<%=s_job_kind %>','<%=CommonUtil.getMessage("JOB.KIND."+s_job_kind) %>','<%=s_svr_grp %>','<%=s_job_work %>'); --%>
			
			$('#f_tmp',top.document).append("<input type='hidden' id='s_job_id' name='s_job_id' />");
			$('#s_job_id',top.document).val(job_id);
			
			$('#f_tmp',top.document).append("<input type='hidden' id='s_job_kind' name='s_job_kind' />");
			$('#s_job_kind',top.document).val('<%=s_job_kind %>');
			top.popDefJobS();
			
		});	
		$('#'+gridObj.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			var job_id = getCellValue(gridObj,cell.row,'job_id');
			var ver_seq = getCellValue(gridObj,cell.row,'ver_seq');
			var compare_diff_yn = getCellValue(gridObj,cell.row,'compare_diff_yn');
			var cmd_node = getCellValue(gridObj,cell.row,'cmd_node');
			
			<!-- Map과 동일하게 결재문서 메뉴 추가 -->
			var doc_cd = getCellValue(gridObj,cell.row,'doc_cd'); 			
			var doc_state = getCellValue(gridObj,cell.row,'doc_state'); 	
			<!-- Map과 동일하게 결재문서 메뉴 추가 -->
			
			$('#f_tmp',top.document).empty();
			
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj);
			});
			
			$('#contextMenu_01_31').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popJobVerHis(job_id,ver_seq);
			});
			
			$('#contextMenu_01_33').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popLkJob(job_id);
			});
			
			$('#contextMenu_01_23').removeClass('ui-state-disabled').unbind('click').click(function(){
				if(confirm('선택된 작업중 권한이 있는 작업만 원장정보로 복구 됩니다. \n<%=CommonUtil.getMessage("DEBUG.17") %>')){
					
					var aHtml = [];
					
					for(var i=0;i<aSelRow.length;i++){
						var job_id 	= getCellValue(gridObj,aSelRow[i],'job_id');
						aHtml.push("<input type='text' name='job_id' value='"+job_id+"' />");
					} 
					
					$('#f_1 #hid_inputs').html(aHtml.join(''));
					
					goPrc('restore');
				}
			});
			
			if(compare_diff_yn=='Y'){
				$('#contextMenu_01_32').removeClass('ui-state-disabled').unbind('click').click(function(){
					top.popDefShCompare(job_id,cmd_node);
				});
				
				var group_cd 			= getCellValue(gridObj,cell.row,'group_cd');
				<%
// 				if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 && '"+SS_USER_CD+"'!=job_work_user_cd && '"+SS_USER_CD+"'!=job_work_user_cd_1 && '"+SS_USER_CD+"'!=job_work_user_cd_2 && '"+SS_USER_CD+"'!=job_work_user_cd_3 ) $('#contextMenu_01_32').addClass('ui-state-disabled').unbind('click');");
				//if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 ) $('#contextMenu_01_32').addClass('ui-state-disabled').unbind('click');");
				if( !"99".equals(SS_USER_GB) ) out.println("if( '"+SS_GROUP_CD+"'!=group_cd ) $('#contextMenu_01_32').addClass('ui-state-disabled').unbind('click');");
				%>
			}else{
				$('#contextMenu_01_32').addClass('ui-state-disabled').unbind('click');
			}
			
			<!-- Map과 동일하게 결재문서 메뉴 추가 -->
			if(doc_state!=''){
				$('#contextMenu_01_21').removeClass('ui-state-disabled').unbind('click').click(function(){
					popDocView('V','<%=sContextPath %>',doc_cd, '');
				});
			}else{
				$('#contextMenu_01_21').addClass('ui-state-disabled').unbind('click');
			}
			<!-- Map과 동일하게 결재문서 메뉴 추가 -->
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				// 작업정보/편집
				$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					
					$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
					$('#f_tmp',top.document).append("<textarea id='s_udt_job_ids' name='s_udt_job_ids' style='display:none;' />");
					var sTmp = '';
					var sTmpUdt = '';
					var udt_User = '';
					var udt_job_id = '';
					var udt_job_chk_N = '';
					var udt_job_chk_Y = '';
					
					for(var i=0;i<aSelRow.length;i++){
						sTmp += "\n"+getCellValue(gridObj,aSelRow[i],'job_id');	
						$('#s_job_ids',top.document).val(sTmp);
						sTmpUdt += "\n"+getCellValue(gridObj,aSelRow[i],'udt_job_id');	
						$('#s_udt_job_ids',top.document).val(sTmpUdt);
						
						udt_User_nm = getCellValue(gridObj,aSelRow[i],'udt_user_nm');
						udt_User_cd = getCellValue(gridObj,aSelRow[i],'udt_user_cd');
						udt_job_id = getCellValue(gridObj,aSelRow[i],'udt_job_id');  
						 
						//다른 사용자가 수정중인 작업이 있을시 편집불가. 
						if('<%=SS_USER_CD %>' != udt_User_cd && udt_User_cd != ''){   
							udt_User += "\n"+'JOB_ID : ' + getCellValue(gridObj,aSelRow[i],'job_id') + ' ' + '수정사용자 : ' + udt_User_nm; 
						}
						
						//수정중인 작업들만 조회 가능. 
						udt_job_id?udt_job_chk_Y = 'Y' : udt_job_chk_N = 'Y';   
					}
					 
					if(udt_User){
						udt_User += "\n\n"+'다른 사용자가 해당 작업을 수정중입니다.'  
						alert(udt_User);
						return false;
					}
					 
// 					if(udt_job_chk_Y == 'Y' && udt_job_chk_N == 'Y'){   
// 						alert('수정 중인 작업들만 진행할 수 있습니다.');
// 						return false;						
// 					} 
					
					$('#f_tmp',top.document).append("<input type='hidden' id='s_job_gb' name='s_job_gb' />");
					$('#s_job_gb',top.document).val('<%=s_job_gb%>');
					
					top.popDefJobM('<%=s_job_kind %>','<%=s_job_kind_nm %>','<%=s_svr_grp %>','<%=s_job_work %>','','<%=s_group_cd %>'); 
					
				});
				
				$('#contextMenu_01_03').removeClass('ui-state-disabled').unbind('click').click(function(){
					var noApprovalJobCnt = 0;
					var aHtml = [];
					for(var i=0;i<aSelRow.length;i++){
						var job_id = getCellValue(gridObj,aSelRow[i],'job_id');
						
// 						var user_cd = getCellValue(gridObj,aSelRow[i],'user_cd');
// 						var user_cd_1 = getCellValue(gridObj,aSelRow[i],'user_cd_1');
// 						var user_cd_2 = getCellValue(gridObj,aSelRow[i],'user_cd_2');
// 						var user_cd_3 = getCellValue(gridObj,aSelRow[i],'user_cd_3');
						
// 						var job_work_user_cd = getCellValue(gridObj,aSelRow[i],'job_work_user_cd');
// 						var job_work_user_cd_1 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_1');
// 						var job_work_user_cd_2 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_2');
// 						var job_work_user_cd_3 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_3');
						
						var group_cd 			= getCellValue(gridObj,aSelRow[i],'group_cd');
						<%
// 						if( (!"99".equals(SS_USER_GB) && !"98".equals(SS_USER_GB)) ) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 && '"+SS_USER_CD+"'!=job_work_user_cd && '"+SS_USER_CD+"'!=job_work_user_cd_1 && '"+SS_USER_CD+"'!=job_work_user_cd_2 && '"+SS_USER_CD+"'!=job_work_user_cd_3 ) continue;");
						//if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 ) continue;");
						if( !"99".equals(SS_USER_GB) ) out.println("if( '"+SS_GROUP_CD+"'!=group_cd ) continue;");
						%>
						
						var doc_state = getCellValue(gridObj,aSelRow[i],'doc_state');
						<%
						if("Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.A")) 
								//&& !"99".equals(SS_USER_GB) 
								){
							out.println("if(doc_state!='02'){ noApprovalJobCnt++; continue; }");
						}
						%>
						
						aHtml.push("<input type='text' name='job_id' value='"+job_id+"' />");
					}
					$('#f_1 #hid_inputs').html(aHtml.join(''));
					
					if(aHtml.length<1){
						alert('<%=CommonUtil.getMessage("ERROR.45") %>');
						return false;
					}
					
					if(confirm('선택된 작업중 권한이 있는 작업만 [Order] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')){
						if('Y'=='<%=CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.A") %>' && noApprovalJobCnt>0){
							if(confirm('<%=CommonUtil.getMessage("ERROR.49") %>')){
								goJobAct('job_order');
							}
						}else{
							goJobAct('job_order');
						}
						
					}
				});
				
				$('#contextMenu_01_04').removeClass('ui-state-disabled').unbind('click').click(function(){
					
					var gridObj_s = {
						id : "g_order"
						,colModel:[
							{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'기준일',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
							<%if( !("IPL".equals(s_job_kind) || "IPL_D".equals(s_job_kind) || "DR".equals(s_job_kind)) ) { %>
							,{formatter:gridCellNoneFormatter,field:'hold_yn',id:'hold_yn',name:'Hold',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
							<%} %>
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
						var noApprovalJobCnt = 0;
						var aHtml = [];
						aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
						
					<%if( !("IPL".equals(s_job_kind) || "IPL_D".equals(s_job_kind) || "DR".equals(s_job_kind)) ) { %>
						for(var i=0;i<aSelRow.length;i++){
							
							var job_id 				= getCellValue(gridObj,aSelRow[i],'job_id');
							var ver_seq 			= getCellValue(gridObj,aSelRow[i],'ver_seq');
	// 						var group_cd 			= getCellValue(gridObj,aSelRow[i],'group_cd');
							
							var doc_state = getCellValue(gridObj,aSelRow[i],'doc_state');
							<%
							if( "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.A")) ){
								out.println("if(doc_state!='02'){ noApprovalJobCnt++; continue; }");
							}
							%>
							
							aHtml.push("<input type='text' name='job_id' value='"+job_id+"' />");
							aHtml.push("<input type='text' name='ver_seq' value='"+ver_seq+"' />");
						}
						
						$('#f_1 #hid_inputs').html(aHtml.join(''));
						
						if(aHtml.length<1){
							alert('<%=CommonUtil.getMessage("ERROR.45") %>');
							return false;
						}
						
						if(confirm('선택된 작업중 권한이 있는 작업만 [Order] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')){
							if('Y'=='<%=CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.A") %>' && noApprovalJobCnt>0){
								if(confirm('<%=CommonUtil.getMessage("ERROR.49") %>')){
									goJobAct('job_order');
								}
							}else{
								goJobAct('job_order');
							}
							
						}
						
					<%} else { %>
						
						$( "#btn_grp_order" ).data('job_work_nm', '');
						$('#f_1 #hid_inputs').empty();
						$('#f_plan #hid_inputs').empty();
						
						var aKey = new Array();
						var aHtml1 = [];
						var aHtmlPlan = [];
						
						aHtml1.push("<input type='hidden' name='order_ymd' value='"+$('#order_ymd').val()+"'  />");
						aHtmlPlan.push("<input type='hidden' name='order_ymd' value='"+$('#order_ymd').val()+"'  />");
						
						for(var i=0;i<aSelRow.length;i++){
							var job_work = getCellValue(gridObj,aSelRow[i],'job_work');
							var job_work_nm = getCellValue(gridObj,aSelRow[i],'job_work_nm');
							
							if( !(aKey.indexOf(job_work)>-1) ){
								aHtml1.push("<input type='hidden' name='job_work' value='"+job_work+"'  />");
								aHtmlPlan.push("<input type='hidden' name='s_job_work' value='"+job_work+"'  />");
								aKey.push(job_work);
								if(aKey.length == 1) {
									$( "#btn_grp_order" ).data('job_work_nm', trim(job_work_nm));
								} else {
									$( "#btn_grp_order" ).data('job_work_nm', $( "#btn_grp_order" ).data('job_work_nm') + ',' + trim(job_work_nm));
								}
							}
						}
						$('#f_1 #hid_inputs').append(aHtml1.join(''));
						$('#f_plan #hid_inputs').append(aHtmlPlan.join(''));
						
						<%if( "IPL_D".equals(s_job_kind) || "DR".equals(s_job_kind) ) { %>
							$('#btn_grp_order').trigger('click');
						<%} else if( "IPL".equals(s_job_kind) ) { %> 
							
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
									
									$('#f_plan #hid_inputs').empty();
									$('#f_plan #hid_inputs').append("<input type='hidden' name='s_job_work' value='+job_work+'  />");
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
								if(s_plan_pt == undefined) {
									s_plan_pt = 'X';
								}
								try{viewProgBar(true);}catch(e){}
								f.target = prcFrameId;
								f.action = "<%=sContextPath %>/works.do?c=c2101_act&flag="+flag+"&s_plan="+job_work+"&s_plan_pt="+s_plan_pt;
								f.submit();
							} else {
								$("#btn_appr").trigger('click');
							}
						<%} %>
						dlClose('dl_order');
					<%} %>
					});
				});
				
				/* 삭제요청서 */
				$('#contextMenu_01_05').removeClass('ui-state-disabled').unbind('click').click(function(){
					var aHtml = [];
					for(var i=0;i<aSelRow.length;i++){
						var job_id = getCellValue(gridObj,aSelRow[i],'job_id');
						var ver_seq = getCellValue(gridObj,aSelRow[i],'ver_seq');
						
// 						var user_cd = getCellValue(gridObj,aSelRow[i],'user_cd');
// 						var user_cd_1 = getCellValue(gridObj,aSelRow[i],'user_cd_1');
// 						var user_cd_2 = getCellValue(gridObj,aSelRow[i],'user_cd_2');
// 						var user_cd_3 = getCellValue(gridObj,aSelRow[i],'user_cd_3');
						
// 						var job_work_user_cd = getCellValue(gridObj,aSelRow[i],'job_work_user_cd');
// 						var job_work_user_cd_1 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_1');
// 						var job_work_user_cd_2 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_2');
// 						var job_work_user_cd_3 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_3');
						
						var group_cd 			= getCellValue(gridObj,aSelRow[i],'group_cd');
						<%
						//if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 && '"+SS_USER_CD+"'!=job_work_user_cd && '"+SS_USER_CD+"'!=job_work_user_cd_1 && '"+SS_USER_CD+"'!=job_work_user_cd_2 && '"+SS_USER_CD+"'!=job_work_user_cd_3 ) continue;");
// 						if( (!"99".equals(SS_USER_GB) && !"98".equals(SS_USER_GB)) ) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 ) continue;");
						if( !"99".equals(SS_USER_GB) ) out.println("if( '"+SS_GROUP_CD+"'!=group_cd && doc_state =='02' ) continue;");
						%>
						
						var doc_state = getCellValue(gridObj,aSelRow[i],'doc_state');
						<%
						if( "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_UDT_YN")) 
								//&& !"99".equals(SS_USER_GB) 
								){
//							out.println("if(doc_state=='01'||doc_state=='03'||doc_state=='02') continue;");
							out.println("if(doc_state=='01'||doc_state=='03') continue;");
						}
						%>
						
						aHtml.push("<input type='text' name='job_id' value='"+job_id+"' />");
						aHtml.push("<input type='text' name='ver_seq' value='"+ver_seq+"' />");
					}
					$('#f_1 #hid_inputs').html(aHtml.join(''));
					
					if(aHtml.length<1){
						alert('<%=CommonUtil.getMessage("ERROR.45") %>');
						return false;
					}

<%-- 					if(confirm('선택된 작업중 권한이 있는 작업만 [삭제] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) { --%>
						if(doc_state == '02'){
							popDocWrite('02', '작업요청서(삭제)', '<%=s_job_kind%>');
							
							setTimeout(function(){
								if($('#approval_line_cd option').size() == 1){
									alert('<%=CommonUtil.getMessage("ERROR.55") %>');
									postHref('<%=sContextPath %>/works.do?c=c0201', '_self');    
									
								}else{
									$('#approval_line_cd').trigger('change');
								}
							}, 100);
						}else if(doc_state != '02'){
							if(confirm('선택된 작업은 결재과정 없이 [삭제] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) {
								goPrc('del');
							}
						}
// 					}
				});
				
				/* 수행의뢰서 */
				$('#contextMenu_01_06').removeClass('ui-state-disabled').unbind('click').click(function(){
					var aHtml = [];
					for(var i=0;i<aSelRow.length;i++){
						var job_id 	= getCellValue(gridObj,aSelRow[i],'job_id');
						var ver_seq = getCellValue(gridObj,aSelRow[i],'ver_seq');
						var sched 	= getCellValue(gridObj,aSelRow[i],'sched');
						
						var group_cd 			= getCellValue(gridObj,aSelRow[i],'group_cd');
						<%
						if( !"99".equals(SS_USER_GB) ) out.println("if( '"+SS_GROUP_CD+"'!=group_cd ) continue;");
						%>
						
						var doc_state = getCellValue(gridObj,aSelRow[i],'doc_state');
						<%
						if( "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_UDT_YN")) 
								){
							out.println("if(doc_state=='01'||doc_state=='03'||doc_state=='04'||doc_state== '') continue;");
						}
						%>
						
						aHtml.push("<input type='text' name='job_id' value='"+job_id+"' />");
						aHtml.push("<input type='text' name='ver_seq' value='"+ver_seq+"' />");
					}
					$('#f_1 #hid_inputs').html(aHtml.join(''));
					
					if(aHtml.length<1){
						alert('<%=CommonUtil.getMessage("ERROR.45") %>');
						return false;
					}

<%-- 				if(confirm('선택된 작업중 권한이 있는 작업만 [order] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) { --%>
					<%if(!("IPL_D".equals(s_job_kind) || "IPL".equals(s_job_kind) || "DR".equals(s_job_kind))){ %>
						popDocWrite('11', '수행의뢰서(비정기)');
						
						setTimeout(function(){
							if($('#approval_line_cd option').size() == 1){
								alert('<%=CommonUtil.getMessage("ERROR.55") %>');
								postHref('<%=sContextPath %>/works.do?c=c0201', '_self');    
								
							}else{
								$('#approval_line_cd').trigger('change');
							}
						}, 100);
					<%}else{%>
						alert('해당 작업은 작업단위가 아닌 업무그룹 단위로 order가 진행됩니다.');
						popDocWrite('31', '수행의뢰서(업무권한)');
						
						setTimeout(function(){
							if($('#approval_line_cd option').size() == 1){
								alert('<%=CommonUtil.getMessage("ERROR.55") %>');
								postHref('<%=sContextPath %>/works.do?c=c0201', '_self');    
								
							}else{
								$('#approval_line_cd').trigger('change');
							}
						}, 100);
					<%}%>
// 					}
				});
				
				//결재요청서 결재[등록/수정]
				$('#contextMenu_01_22').removeClass('ui-state-disabled').unbind('click').click(function(){
					
					if((doc_state=='' || doc_state=='04' || doc_state=='00')){
						popDocWrite('01', '작업요청서(등록)');
						
						setTimeout(function(){
							if($('#approval_line_cd option').size() == 1){
								alert('<%=CommonUtil.getMessage("ERROR.55") %>');
								postHref('<%=sContextPath %>/works.do?c=c0201', '_self');    
								
							}else{
								$('#approval_line_cd').trigger('change');
							}
						}, 1000);    
					}else if(doc_state=='02'){
						popDocWrite('03', '작업요청서(수정)');
						
						setTimeout(function(){
							if($('#approval_line_cd option').size() == 1){
								alert('<%=CommonUtil.getMessage("ERROR.55") %>');
								postHref('<%=sContextPath %>/works.do?c=c0201', '_self');    
								
							}else{
								$('#approval_line_cd').trigger('change');
							}
						}, 1000);
					}
				});
				
 				var chk_approval 	= false;
 				var chk_reject   	= false; 
 				var chk_null     	= false;
 				var chk_noApproval 	= false;
				
				for(var i=0;i<aSelRow.length;i++){
					var job_id = getCellValue(gridObj,aSelRow[i],'job_id');
					
// 					var user_cd = getCellValue(gridObj,aSelRow[i],'user_cd');
// 					var user_cd_1 = getCellValue(gridObj,aSelRow[i],'user_cd_1');
// 					var user_cd_2 = getCellValue(gridObj,aSelRow[i],'user_cd_2');
// 					var user_cd_3 = getCellValue(gridObj,aSelRow[i],'user_cd_3');
					
// 					var job_work_user_cd = getCellValue(gridObj,aSelRow[i],'job_work_user_cd');
// 					var job_work_user_cd_1 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_1');
// 					var job_work_user_cd_2 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_2');
// 					var job_work_user_cd_3 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_3');
					var doc_state = getCellValue(gridObj,aSelRow[i],'doc_state');
					
					var ss_user_cd = '<%=SS_USER_CD %>';
					var group_cd   = getCellValue(gridObj,aSelRow[i],'group_cd');
					var business_group_cd   = getCellValue(gridObj,aSelRow[i],'business_group_cd');
					<%if( !"99".equals(SS_USER_GB) ){ %>
<%--  					if( '<%=SS_GROUP_CD%>'!=group_cd ) { --%>
 					if( '<%=SS_GROUP_CD%>'.indexOf(group_cd) === -1) {
 						$('#contextMenu_01_03,#contextMenu_01_04,#contextMenu_01_05,#contextMenu_01_06,#contextMenu_01_22').addClass('ui-state-disabled').unbind('click');
 					}
 					if( business_group_cd!=group_cd ) {
 						$('#contextMenu_01_03,#contextMenu_01_04,#contextMenu_01_05,#contextMenu_01_06,#contextMenu_01_22').addClass('ui-state-disabled').unbind('click');
 					}
 					<%}%>
 					//작업등록표 우클릭시 해당작업 결재상태가 승인이면 -> 수정요청서
 					//작업등록표 우클릭시 해당작업 결재상태가 공란/반려 -> 등록요청서
 					if(doc_state == '' ||doc_state == '00' ){
 						chk_null = true;
 					}
 					if(doc_state == '02'){
 						chk_approval = true;
 					}
 					if(doc_state == '04'){
 						chk_reject = true;
 					}
 					if(doc_state == '01'){
 						chk_noApproval = true;
 					}
 					if(((chk_null || chk_reject) && chk_approval)|| chk_noApproval ){
 						$('#contextMenu_01_05, #contextMenu_01_06,#contextMenu_01_22').addClass('ui-state-disabled').unbind('click');
 					}

 					if((chk_null || chk_reject)){
 						$('#contextMenu_01_06').addClass('ui-state-disabled').unbind('click');
 					}
 					
 					//담당자&부담당자 사용시 아래 조건 필요
// 					if( ss_user_cd!=user_cd && ss_user_cd!=user_cd_1 && ss_user_cd!=user_cd_2 && ss_user_cd!=user_cd_3 ){
// 						$('#contextMenu_01_05').addClass('ui-state-disabled').unbind('click');
// 						if( ss_user_cd!=job_work_user_cd && ss_user_cd!=job_work_user_cd_1 && ss_user_cd!=job_work_user_cd_2 && ss_user_cd!=job_work_user_cd_3 ){
// 							$('#contextMenu_01_03,#contextMenu_01_04').addClass('ui-state-disabled').unbind('click');
// 						}
// 					}
					<%
					if("Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.A")) 
							//&& !"99".equals(SS_USER_GB) 
							){
						out.println("if(doc_state!='02') $('#contextMenu_01_03,#contextMenu_01_04').addClass('ui-state-disabled').unbind('click');");
					}
					if( "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_UDT_YN")) 
							//&& !"99".equals(SS_USER_GB) 
							){
//						out.println("if(doc_state=='01'||doc_state=='03'||doc_state=='02') $('#contextMenu_01_05').addClass('ui-state-disabled').unbind('click');");
						out.println("if(doc_state=='01'||doc_state=='03') $('#contextMenu_01_05, #contextMenu_01_06').addClass('ui-state-disabled').unbind('click');");
					}
					%>
					
				}
				 
			}else{
				$('#contextMenu_01_02,#contextMenu_01_03,#contextMenu_01_04,#contextMenu_01_05,#contextMenu_01_06').addClass('ui-state-disabled').unbind('click');
			}
			
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		
		<%//if(!"".equals(s_job_work)){%>
		getDefJobList();
		<%//}%>
		
		$( "#btn_job" ).button().unbind('click').click(function(){
			goJob();
		});
		
		$( "#btn_write" ).button().unbind('click').click(function(){
			var addParam = "&s_job_gb=" + "<%=s_job_gb%>";
<%-- 			top.popDefJobW('<%=s_job_kind %>','<%=CommonUtil.getMessage("JOB.KIND."+s_job_kind) %>','<%=s_svr_grp %>','<%=s_job_work %>',addParam); --%>
			top.popDefJobW('<%=s_job_kind %>','<%=s_job_kind_nm %>','<%=s_svr_grp %>','<%=s_job_work %>','<%=s_group_cd %>',addParam);
		});
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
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
					
					$('#f_plan #hid_inputs').empty();
// 					$('#f_plan #hid_inputs').append("<input type='hidden' name='order_ymd' value='"+$('#order_ymd').val()+"'  />");
					$('#f_plan #hid_inputs').append("<input type='hidden' name='s_job_work' value='"+'<%=s_job_work %>'+"'  />");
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
				if(s_plan_pt == undefined) {
					s_plan_pt = 'X';
				}
				try{viewProgBar(true);}catch(e){}
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=c2101_act&flag="+flag+"&s_plan=<%=s_job_work %>&s_plan_pt="+s_plan_pt; 
				f.submit();
			} else {
				$("#btn_appr").trigger('click');
			}
		});
		
		<%}%><%-- 		<%if( "IPL".equals(s_job_kind) && ( "99".equals(SS_USER_GB) || ( wBean!=null && SS_GROUP_CD.equals(wBean.getGroup_cd()) ) ) ){%> end --%>
		
		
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
// 					$('#f_1 #hid_inputs').append("<input type='hidden' name='order_ymd' value='"+$('#order_ymd').val()+"'  />");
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
					if(!confirm(sGrp + ' 작업을 [Simulation Order(<%=CommonUtil.getMessage("JOB.SM_ORDER.YMD") %>)]합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
				}else{
					if(!confirm(sGrp + ' 작업을 [Order(<%=curOrderYmd %>)]합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
				}
				
				var noApprovalJobCnt = 0;
				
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
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>&s_graph_group=<%=s_graph_group %>";
		f_s.submit();
	}
	
	/* 그래프 전환 작업 */
	function goGraph(){
		var f_s = document.f_s;
		f_s.target = "_self";
		
		<%-- 그래프 하나도 통일하여 주석처리 
		<%if("Y".equals(s_graph_group)){%>
			f_s.action = "<%=sContextPath %>/works.do?c=c1602&layout_gb=C16";
		<%}else{%>
			f_s.action = "<%=sContextPath %>/works.do?c=c1601&layout_gb=C16";
		<%}%> 
		--%>
		
		f_s.action = "<%=sContextPath %>/works.do?c=c1601&layout_gb=C16";
		
		f_s.submit();
	}
	/* 그래프 전환 작업 */
	
	/* 작업 담당자 버튼 추가 */
	function goJob(){
		var f_s = document.f_s;
		f_s.target = "_self";
		
		
		f_s.action = "<%=sContextPath %>/works.do?layout=C11&c=c1102";

		f_s.submit();
	}
	/* 작업 담당자 버튼 추가 */
	
	function goExcel(){
		var f_s = document.f_s;
		
		f_s.target = "_blank";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_excel"; 
		f_s.submit();
	}
	
	function goPrc(flag){

		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c1101_p&flag="+flag; 
		f.submit();
	}
	
	function goJobAct(flag) {
		
		var f = document.f_1;
		
		var sess_user_gb = "<%=SS_USER_GB%>"; 
		
		// 상황실은 후결 처리
		if ( sess_user_gb == "98" ) {
			
			fn_user_search(flag);
		
		// 관리자는 즉시 ORDER
		} else {
		
			try{viewProgBar(true);}catch(e){}
			
			f.target = prcFrameId;
			
			if(flag=='job_order') f.action = "<%=sContextPath %>/works.do?c=c1101_act&flag="+flag+"&order_ymd="+$('#order_ymd').val()+"&hold_yn="+$('#hold_yn').val();
			else f.action = "<%=sContextPath %>/works.do?c=c1101_act&flag="+flag;
			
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
			
			$('#f_1 #hid_inputs').append(aHtml.join(''));
			
			$("#f_1 #hid_inputs [name='doc_title']").val($('#pop_doc_title').val());
			$("#f_1 #hid_inputs [name='doc_content']").val($('#pop_doc_content').val());
			
			try{viewProgBar(true);}catch(e){}
			
			f.target = prcFrameId;
			
			if(flag=='job_order') f.action = "<%=sContextPath %>/works.do?c=c1101_act&flag="+flag+"&order_ymd="+$('#order_ymd').val()+"&hold_yn="+$('#hold_yn').val();
			else f.action = "<%=sContextPath %>/works.do?c=c1101_act&flag="+flag;
		
			f.submit();
			
			dlClose('dl_act');
		});
	}
	
	
	function getDefJobList(){
		<%if( "DR".equals(s_job_kind) || s_job_kind.startsWith("IPL") ){%>
			if($('#s_job_work').val()==''){
				$('#lk_sort_yn').val('N');
			}else{
				$('#lk_sort_yn').val('Y');
			}
		<%}%>
		$('#btn_plan_def').data('plan_pt',$('#s_plan_pt').val());
		$( "#btn_grp_order,#btn_grp_order_sm" ).hide();
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		$( "#btn_excel" ).hide();
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemType=json&itemGb=defJobList';
		
		var xhr = new XHRHandler( url, f_s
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
					<%if( wBean!=null && !"IPL".equals(s_job_kind) && ( "99".equals(SS_USER_GB)||SS_GROUP_CD.equals(wBean.getGroup_cd()) ) ){%>
					$( "#btn_grp_order" ).data('job_grp',trim($('#s_job_grp').val()));
					$( "#btn_grp_order" ).data('cmd_node',trim($('#s_cmd_node').val()));
						<%if( CommonUtil.toArrayList("IPL_D,DR".split(",")).contains(s_job_kind) ){%>
							<%if( "Y".equals(CommonUtil.getMessage("JOB.SM_ORDER.YN")) ){%>
							if(json.length > 0){
								$( "#btn_grp_order_sm" ).show();	
							}
// 							$( "#btn_appr" ).show();
							<%}%>
							<%if( "99".equals(SS_USER_GB) ){%>
							if(json.length > 0){
								$( "#btn_grp_order" ).show();
							}
								<%if( "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_GRP_ORDER_YN.U")) ){%>
								getDocWorkYmdList();
								<%}%>
							<%}else if( CommonUtil.toArrayList(CommonUtil.getMessage("JOB.GRP_ORDER.KIND").split(",")).contains(s_job_kind) ){%>
							if(json.length > 0){
								$( "#btn_grp_order" ).show();
							}
								<%if( "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_GRP_ORDER_YN.U")) ){%>
// 									$( "#btn_grp_order" ).button( "disable" );
									getDocWorkYmdList();
								<%}%>
							<%}%>
						<%}%>	
					<%}%>
					
					/* 작업서버전체 필터 추가 */
					/* json 목록에 있는 서버명을 가져와서 aCmdNode 에 담는다. */
					var aCmdNode = [];
					
					for ( var i = 0; i < json.length; i++ ) {
						var cmd_node = json[i]["cmd_node"];
						if(aCmdNode.indexOf(cmd_node)<0) aCmdNode.push(cmd_node);
					}
					
					var sOpt 	= "";
					var sOpt_s 	= "";
					
					if ($('#s_cmd_node option').length<2) {
						
						sOpt 	= "<option value=''>:: 작업서버전체 ::</option>";
						sOpt_s 	= '';
						
						setArrSort(aCmdNode);
						
						for(var i=0;i<aCmdNode.length;i++){
							sOpt += "<option value='"+aCmdNode[i]+"'>"+aCmdNode[i]+"</option>";
							
							if(sOpt_s!='') sOpt_s+=',';
							sOpt_s+=aCmdNode[i];
						}
						
						$('#s_cmd_node').html(sOpt);
						$('#s_cmd_node_opt').val(sOpt_s);
					}
					/* 작업서버전체 필터 추가 */
							
					var rowsObj = new Array();
					if(json.length=='0'){
					}else{
						rowsObj = json;
						
						$( "#btn_excel" ).show();
					}
					
					gridObj.rows = rowsObj;
					setGridRows(gridObj);
					$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
					//컬럼 자동 조정 기능
					$('body').resizeAllColumns();
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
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
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업ID</div>";
		sHtml+="			<input type='text' id='sl_job_id' name='sl_job_id' class='ime_disabled' style='width:160px;' />";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업명</div>";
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
<%-- 		sHtml+="<input type='hidden' id='fb_cmd' name='fb_cmd' value='<%=fb_cmd %>'/>"; --%>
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
		<%
		out.println("sHtml+=\"<input type='hidden'  id='doc_etc_34' name='doc_etc_34' value='"+s_job_kind+"'>\";");
// // 			out.println("sHtml += \"<option value='"+s_job_kind +"' >"+CommonUtil.getMessage("JOB.KIND."+s_job_kind) +"</option>\" ");
// 			out.println("sHtml += \"<option value='"+s_job_kind +"' >"+s_job_kind_nm+"</option>\" ");
// 				for(int i=0;i<aKind.length;i++){
// 					if(s_job_kind.equals(aKind[i])) continue;
// 					if( "CTM".equals(aKind[i]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
					
// 					if( "IPL".equals(aKind[i]) || CommonUtil.toArrayList(CommonUtil.getMessage("JOB.GRP_ORDER.KIND").split(",")).contains(aKind[i]) ){
// // 						out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
// 						out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
// 					}else if("CHK_C".equals(aKind[i])){
// // 						out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
// 						out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
// 					}else{
// 						if("CTM".equals(aKind[i])){
// 							aGb = CommonUtil.getMessage("CTM.GB").split(",");
// 							for(int n=0;n<aGb.length;n++){
// // 								out.println("if(doc_gb!='31') sHtml += \"<option value='"+aKind[i]+","+aGb[n] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i])+" ["+CommonUtil.getMessage("CTM."+aGb[n]+".NM")+"]" +"</option>\" ");
// 								out.println("if(doc_gb!='31') sHtml += \"<option value='"+aKind[i]+","+aGb[n] +"' >"+aKind_nm[i]+" ["+CommonUtil.getMessage("CTM."+aGb[n]+".NM")+"]" +"</option>\" ");
// 							}
// 						}else{
// // 							out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
// 							out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
// 						}
// 					}
// 				}	
 		%>
			sHtml+="</input>";
		}
		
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
		
// 		if(doc_gb=='03'||doc_gb=='13'){
		if(doc_gb=='13'){
			$('#btn_job_view').hide();
			$('#btn_report').hide();
		}
		
		if(doc_gb=='03'){  
			$('#btn_jobs').hide(); 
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
		
// 		viewGrid_1(gridObj_s_2,"ly_"+gridObj_s_2.id);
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
		
// 		viewGrid_1(gridObj_s_3,"ly_"+gridObj_s_3.id);
		viewGrid_1(gridObj_s_3,'ly_'+gridObj_s_3.id,{enableColumnReorder:true},'AUTO');
		
		/* 선택한 작업 목록 추가된 상태로 요청서 보여주는 작업 소스 */
		var aSelRow = new Array;
		aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
		var obj = $('#g_jobs').data('gridObj');
		var iAddRow = 0;
		if(aSelRow.length>0){
			for(var i=0;i<aSelRow.length;i++){
				if(doc_gb=='31'){
					var job_work = getCellValue(gridObj,aSelRow[i],'job_work');
					var job_work_nm = getCellValue(gridObj,aSelRow[i],'job_work_nm');
					
					var job_kind = getCellValue(gridObj,aSelRow[i],'job_kind');
					var svr_grp = getCellValue(gridObj,aSelRow[i],'svr_grp');
					var job_work_ghp = getCellValue(gridObj,aSelRow[i],'job_work');
					
					var key = job_work;
					
					if(!(aKey.indexOf(key)>-1)){
						obj.grid_idx++;
						var row = {
								job_work:job_work
								,job_work_nm:job_work_nm
								,job_work_ghp:job_work_ghp 
								
								,job_kind:job_kind
								,svr_grp:svr_grp
								
								,grid_idx:obj.grid_idx
						};
						
						aKey.push(key);
						addGridRow(obj,row);
						
						iAddRow++;
					}
				}else{
					var job_id = getCellValue(gridObj,aSelRow[i],'job_id');
					var ver_seq = getCellValue(gridObj,aSelRow[i],'ver_seq');
					var job_nm = getCellValue(gridObj,aSelRow[i],'job_nm');
					
					var order_ymd = getCellValue(gridObj,aSelRow[i],'order_ymd');
					var log_seq = getCellValue(gridObj,aSelRow[i],'log_seq');
					
					var order_id = getCellValue(gridObj,aSelRow[i],'order_id');
					
					var description = getCellValue(gridObj,aSelRow[i],'description');
					var sched_table = getCellValue(gridObj,aSelRow[i],'sched_table');
					
					var cmd_node = getCellValue(gridObj,aSelRow[i],'cmd_node');
					var cmd_owner = getCellValue(gridObj,aSelRow[i],'cmd_owner');
					var cmd = getCellValue(gridObj,aSelRow[i],'cmd');
					var udt_job_id = getCellValue(gridObj,aSelRow[i],'udt_job_id'); 
					
					var svr_grp = getCellValue(gridObj,aSelRow[i],'svr_grp');
					var job_work_ghp = getCellValue(gridObj,aSelRow[i],'job_work');
					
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
		}else{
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
						,''
						,''
						,'list_del'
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
					//수정요청서 결재의뢰시 수정한내용이 있는 작업만 저장가능
					}else if(doc_gb=='03'){
						if(!getCellValue(gridObj_s_3,i,'udt_job_id')){
						alert('수정중인 작업들만 저장 가능합니다!');  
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
			<%-- var fb_cmd = '<%=fb_cmd %>'; --%>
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
							job_command = getCellValue(gridObj_s_3,i,'cmd');
							if(job_command.trim().indexOf(arr_fb_cmd[j].trim()) != -1 ){
								r_msg += 'JOB_ID : ' + getCellValue(gridObj_s_3,i,'job_id') + " '" + arr_fb_cmd[j] + "' " + '해당작업의 실행명령어 문자열 중 금지어가 포함되어 있습니다.' + "\n";
							}
						}
					}//수정요청서 결재의뢰시 수정한내용이 있는 작업만 의뢰가능
					else if(doc_gb=='03'){
						if(!getCellValue(gridObj_s_3,i,'udt_job_id')){
							alert('수정중인 작업들만 결재요청 가능합니다!');
							return false;  
							}
						for(var i=0;i<len;i++){
							aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />"); 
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
		
	function goPrc_doc(flag){
		var workHour_yn  = "";
		var s_work_time = "<%=s_work_time%>";
		var e_work_time = "<%=e_work_time%>";
		var bizDay_yn = "<%=bizDay_yn%>";
		var end = "";
		var chk_forbid = "";
		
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
			chk_forbid = 'Y';
			<%if(confirm_yn.equals("Y")){%>  
			if( !confirm($('#checkShellContents_result').val() + "\n\n계속 진행 하시겠습니까?")) return;	
			<%}else{%>
				alert($('#checkShellContents_result').val());
				return false; 
			<%}%>      
		}
		
		if( !confirm("처리하시겠습니까?") ) return;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
<%-- 		f.action = "<%=sContextPath %>/works.do?c=c0202_p&flag="+flag+"&workHour_yn="+workHour_yn+"&defJobYn=Y"; --%>
		f.action = "<%=sContextPath %>/works.do?c=c0202_p&flag="+flag+"&workHour_yn="+workHour_yn+"&defJobYn=Y&chk_forbid="+chk_forbid;   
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
						sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업ID</div>";
						sHtml+="			<input type='text' id='sl_job_id' name='sl_job_id' class='ime_disabled' style='width:160px;' />";
						sHtml+="		<div style='clear:both;' />";
						sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업명</div>";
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
<%-- 						sHtml+="<input type='hidden' id='fb_cmd' name='fb_cmd' value='<%=fb_cmd %>'/>"; --%>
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
<%-- 							sHtml+="<input type='hidden' id='doc_etc_34' name='doc_etc_34' value='"+<%=s_job_kind%> +"'>"; --%>
						<%
						out.println("sHtml+=\"<input type='hidden'  id='doc_etc_34' name='doc_etc_34' value='"+s_job_kind+"'>\";");
// 								for(int i=0;i<aKind.length;i++){
// 									if( "CTM".equals(aKind[i]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
									
// 									if( "IPL".equals(aKind[i]) || CommonUtil.toArrayList(CommonUtil.getMessage("JOB.GRP_ORDER.KIND").split(",")).contains(aKind[i]) ){
// // 										out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
// 										out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
// 									}else if("CHK_C".equals(aKind[i])){
// // 										out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
// 										out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
// 									}else{
// 										if("CTM".equals(aKind[i])){
// 											aGb = CommonUtil.getMessage("CTM.GB").split(",");
// 											for(int n=0;n<aGb.length;n++){
// // 												out.println("if(doc_gb!='31') sHtml += \"<option value='"+aKind[i]+","+aGb[n] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i])+" ["+CommonUtil.getMessage("CTM."+aGb[n]+".NM")+"]" +"</option>\" ");
// 												out.println("if(doc_gb!='31') sHtml += \"<option value='"+aKind[i]+","+aGb[n] +"' >"+aKind_nm[i]+" ["+CommonUtil.getMessage("CTM."+aGb[n]+".NM")+"]" +"</option>\" ");
// 											}
// 										}else{
// // 											out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
// 											out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
// 										}
// 									}
// 								}	
 						%>
							sHtml+="</input>";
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
// 						if(doc_gb!='31' && doc_gb!='51') sHtml+="<span id='btn_job_view' style='float:left;' >"+( (doc_gb=='03'||doc_gb=='13')?"작업수정":"작업보기" )+"</span>";
						if(doc_gb!='31' && doc_gb!='51') sHtml+="<span id='btn_job_view' style='float:left;' >"+( "작업보기" )+"</span>";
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
								if(doc_gb=='31') getAutoWorkList($('#s_job_kind').val(), $('#s_svr_grp').val());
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
							
							$('#s_job_kind').val(_doc_etc_3);
							
							$('.cl_svr_grp').show();
							$('#s_svr_grp').prop('disabled',false);
							if(_doc_etc_3=='DR'){
								$('#s_svr_grp option').prop('disabled',true);
								$('#s_svr_grp option[value=""]').prop('disabled',false);
								$('#s_svr_grp option[value*=DR]').prop('disabled',false);
								$('#s_svr_grp option:enabled:first').prop('selected',true);
							}else if(_doc_etc_3=='CTM'){
								$('#s_data_center').val(_doc_etc_4);
								$('.cl_svr_grp').hide();
								$('#s_svr_grp').prop('disabled',true);
								setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=CTM_JOB_WORK&s_c_etc_5='+encodeURIComponent(_doc_etc_4)+'&f_opt='+encodeURIComponent(':: 업무그룹 ::') );
								$("#s_job_work").trigger('change');
							}else{
								$('#s_svr_grp option').prop('disabled',false);
								$('#s_svr_grp option:enabled:first').prop('selected',true);
							}
							if(_doc_etc_3!='CTM' && doc_gb!='31') $("#s_svr_grp").trigger('change');
							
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
										getAutoWorkList($('#s_job_kind').val(), $('#s_svr_grp').val());
									}else{
										if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
// 										else getAutoDefJobList(doc_gb);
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
 							   		,{formatter:gridCellNoneFormatter,field:'udt_job_id',id:'udt_job_id',name:'udt_job_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'} 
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
										,''
										,''
										,'list_del'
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
									
 								if(doc_gb=='03') top.popDefJobMUdt('Y');    
 								else top.popDefJobM(); 

// 								top.popDefJobM();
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
									   		,{formatter:gridCellNoneFormatter,field:'udt_job_id',id:'udt_job_id',name:'udt_job_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'} 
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
									getAutoWorkList($('#s_job_kind').val(), $('#s_svr_grp').val());
								}else{
									if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
// 									else getAutoDefJobList(doc_gb);
									else getAutoDefJobList(doc_gb, $('#s_job_kind').val(), $('#s_svr_grp').val());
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
									//수정요청서 결재의뢰시 수정한내용이 있는 작업만 의뢰가능
									}else if(doc_gb=='03'){
										if(!getCellValue(gridObj_s_3,i,'udt_job_id')){
											alert('수정중인 작업들만 결재요청 가능합니다!'); 
											return false; 
											}   
										for(var i=0;i<len;i++){
											aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
											aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />"); 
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
		
	function getApprovalLineConfUserList(doc_gb,approval_line_cd){
		var a_approval_line_cd = '';
		
		if(doc_gb=='01' || doc_gb=='02'|| doc_gb=='03') a_approval_line_cd = 'A1';
		else if(doc_gb=='11'||doc_gb=='12'||doc_gb=='13' || doc_gb=='21' || doc_gb=='31') a_approval_line_cd = 'A2';
		else a_approval_line_cd = 'A';
		
		doc_etc_34 = $('#doc_etc_34').val();
		if('<%=CommonUtil.getMessage("SYSTEM.GB")%>' != 'D'){
			if((doc_etc_34 == 'IPL' || doc_etc_34 == 'IPL_D')&&(doc_gb == '01' || doc_gb == '03')) {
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
	
	function getAutoDefJobList(doc_gb, s_job_kind, s_svr_grp){
		if($('#g_tmp2_1').data('hid')!='N') return false;
		try{viewProgBar(true);}catch(e){}

		var frm = null;

		var f_2_s = document.f_2_s;
		f_2_s.s_job_kind.value = s_job_kind;
		f_2_s.s_svr_grp.value = s_svr_grp;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobList';
		if(doc_gb=='01') url += '&report_yn=N';
		else if(doc_gb=='02') url += '&s_approval_yn=Y';
		else if(doc_gb=='03') url += '&s_approval_yn=Y';
		else if(doc_gb=='11') url += '&s_approval_yn=Y';
		else if(doc_gb=='12') url += '&s_approval_yn=Y';
		else if(doc_gb=='13') url += '&s_approval_yn=Y';

		<%if( !"99".equals(SS_USER_GB) ) out.println("if(doc_gb=='11'||doc_gb=='12'||doc_gb=='13') url += '&sw_user_cd="+SS_USER_CD+"';else url += '&s_user_cd="+SS_USER_CD+"';");%>
		
		//결재문서내의 작업검색조건 추가
		url += '&chk_doc_yn=Y'; 
		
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
					}
					
					var obj = $('#g_tmp2_1').data('gridObj');
					obj.rows = rowsObj;
					setGridRows(obj);
					
				});
				
				try{viewProgBar(false);}catch(e){}
			}
		, null );
		
		xhr.sendRequest();
	}
	
	//수정요청 저장 후 다시 불러올 때 사용
	function getDocJobListMy(doc_cd,doc_gb){
		try{viewProgBar(true);}catch(e){}
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=docJobList&doc_cd='+doc_cd;
		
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
					
					if( (doc_gb=='03'||doc_gb=='13') && rowsObj.length==0){
						$('#btn_job_view').hide();
						$('#btn_report').hide();
						$('#ly_doc03_text').show();
					}
					
					var obj = $('#g_jobs').data('gridObj');
					obj.rows = rowsObj;
					setGridRows(obj);
					
					//컬럼 자동 조정 기능
					$('body').resizeAllColumns();  
					
					$.each(rowsObj,function(idx,data){
						var job_id = rowsObj[idx].job_id;
						
						aKey.push(job_id);
						obj.grid_idx++;
					});
				});
				
				try{viewProgBar(false);}catch(e){}
			}
		, null );
		
		xhr.sendRequest();
	}
	
	//수행의뢰서(업무권한)에서 업무목록 조회 함수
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
</script>

