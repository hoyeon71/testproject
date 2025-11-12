<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	
	String aGb[] = null;
	
	String auto_reload = CommonUtil.isNull(paramMap.get("auto_reload"));
	
	String s_job_kind 	= CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_job_gb 	= CommonUtil.isNull(paramMap.get("s_job_gb"));
	String s_svr_grp 	= CommonUtil.isNull(paramMap.get("s_svr_grp"));
	
	String s_cmd_node 	= CommonUtil.isNull(paramMap.get("s_cmd_node"));
	String sl_cmd_node 	= CommonUtil.isNull(paramMap.get("sl_cmd_node"));
	
	String s_order_ymd 	= CommonUtil.isNull(paramMap.get("s_order_ymd"),curOrderYmd);
	String s_job_work 	= CommonUtil.isNull(paramMap.get("s_job_work"));
	String s_job_grp 	= CommonUtil.isNull(paramMap.get("s_job_grp"));
	String s_job_status = CommonUtil.isNull(paramMap.get("s_job_status"));
	String s_job_id 	= CommonUtil.isNull(paramMap.get("s_job_id"));
	String sl_job_id 	= CommonUtil.isNull(paramMap.get("sl_job_id"));
	String s_job_ids 	= CommonUtil.isNull(paramMap.get("s_job_ids"));
	String sl_job_nm 	= CommonUtil.isNull(paramMap.get("sl_job_nm"));
	String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
	String s_cyclic_yn 	= CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
	String s_hold_yn 	= CommonUtil.isNull(paramMap.get("s_hold_yn"));
	String s_del_yn 	= CommonUtil.isNull(paramMap.get("s_del_yn"));
	String s_op_yn 		= CommonUtil.isNull(paramMap.get("s_op_yn"),"N");
	String lk_sort_yn 	= CommonUtil.isNull(paramMap.get("lk_sort_yn"),"N");
	
	String s_user_nm = CommonUtil.isNull(paramMap.get("s_user_nm"));
	String s_user_cd = CommonUtil.isNull(paramMap.get("s_user_cd"));
	
	List<String> s_job_statuses = CommonUtil.getParamList(paramMap, "s_job_statuses");
	
	String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
	
	List<CommonBean> wList = CommonUtil.getCustomCodeAndList("JOB_WORK"
																,new String[]{"s_use_yn","s_c_etc_4","s_c_etc_5","group_cd","dept_cd","ss_user_gb"}
																,new String[]{"Y",s_job_kind,s_svr_grp,SS_GROUP_CD,SS_DEPT_CD,SS_USER_GB}
															);
	
	// 그래프 조회 시 필요. (s_graph_group 이 Y 이면 업무별(서버별) 그래프로 이동)
	String s_graph_group = CommonUtil.isNull(paramMap.get("s_graph_group"));
	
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
	
	/*서브 타이틀 변수 */
	String menuBNm = CommonUtil.isNull(paramMap.get("menuBNm"));
	
	// 외부에서 호출되는 작업 조회인지 확인하기 위핸 파라미터
	String s_ex = CommonUtil.isNull(paramMap.get("s_ex"));
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_op_yn' 		name='s_op_yn' 		value='<%=s_op_yn %>' 		/>
					<input type='hidden' id='s_job_kind' 	name='s_job_kind' 	value='<%=s_job_kind %>' 	/>
					<input type='hidden' id='s_job_gb'		name='s_job_gb' 	value='<%=s_job_gb %>' 		/>
					<input type='hidden' id='s_svr_grp' 	name='s_svr_grp' 	value='<%=s_svr_grp %>' 	/>
					<input type='hidden' id='lk_sort_yn' 	name='lk_sort_yn' 	value='<%=lk_sort_yn %>' 	/>
					<input type='hidden' id='category' 		name='category' 	value='<%=category %>' 		/>
					<input type='hidden' id='s_newday_h' 	name='s_newday_h' 	value='<%=new_day_h %>' 	/>
					<input type='hidden' id='s_ex' 			name='s_ex' 		value='<%=s_ex %>' 			/>
					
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
							<!-- div style='float:left;padding-top:3px;width:70px;'>상태</div>
								<select id='s_job_status' name='s_job_status' style='width:160px;'>
								<option value=''  >전체</option>
								<%
									aGb = CommonUtil.getMessage("JOB.STATUS.GB").split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<option value='"+aGb[i]+"' "+( (s_job_status.equals(aGb[i]))?" selected ":"" )+" >"+CommonUtil.getMessage("JOB.STATUS.GB."+aGb[i])+"</option>");
									}
								%>
								</select>
							<div style='clear:both;' /-->
							
							<div style='float:left;padding-top:3px;width:70px;'>Hold</div>
								<div class='cl_radio'>
								<input type='radio' name='s_hold_yn' id='s_hold_yn_a' value='' checked /><label for='s_hold_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_hold_yn' id='s_hold_yn_"+i+"' value='"+aGb[i]+"' "+( (s_hold_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_hold_yn_"+i+"'> "+aGb[i]+"</label>");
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
							<div style='float:left;padding-top:3px;width:70px;'>Deleted</div>
								<div class='cl_radio'>
								<input type='radio' name='s_del_yn' id='s_del_yn_a' value='' checked /><label for='s_del_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_del_yn' id='s_del_yn_"+i+"' value='"+aGb[i]+"' "+( (s_del_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_del_yn_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
								</div>
							<div style='clear:both;' />
							
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
						</li>
					</ul>
					
					<ul id='ly_searchMenu_r' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_r' style='width:290px;text-align:center;' >
							<div style='padding-bottom:2px;'>Auto Reload (Sec,<span id='ly_reload_time'></span>)</div>
							<div class='cl_radio' >
								<input type='radio' name='auto_reload' id='auto_reload_a' value='' checked /><label for='auto_reload_a'>Stop</label>
								<%
									aGb = "5,10,20,30,60,90".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='auto_reload' id='auto_reload_"+i+"' value='"+aGb[i]+"' "+( (auto_reload.equals(aGb[i]))?" checked ":"" )+" /><label for='auto_reload_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
							</div>
						</li>
					</ul>
					
					<ul id='ly_searchMenu_j' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_j' style='width:380px;text-align:center;' >
							<div style='padding-bottom:2px;'>Job Status</div>
							<div class='cl_radio' >
								<%
									aGb = CommonUtil.getMessage("JOB.STATUS.GB").split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='checkbox' name='s_job_statuses' id='s_job_statuses_"+aGb[i]+"' value='"+aGb[i]+"' "+( (s_job_statuses.contains(aGb[i]))?" checked ":"" )+" /><label for='s_job_statuses_"+aGb[i]+"'>"+CommonUtil.getMessage("JOB.STATUS.GB."+aGb[i])+"</label>");
									}
								%>
							</div>
						</li>
					</ul>
					
					<div  id='t_<%=gridId %>' class='title_area' >
						<span>
<%-- 							<%if(s_svr_grp.equals("")) {%> --%>
<%-- 								[전체]<%=CommonUtil.getMessage("CATEGORY.GB.12.GB.1201") %> --%>
<%-- 							<%}else {%> --%>
<%-- 								[<%=CommonUtil.getMessage("SVR.SYS.GB."+s_svr_grp+"")  %>] <%=CommonUtil.getMessage("CATEGORY.GB.12.GB.1201") %> --%>
<%-- 								[<%=s_svr_grp_nm  %>] <%=CommonUtil.getMessage("CATEGORY.GB.12.GB.1201") %> --%>
<%-- 							<%} %> --%>
							
							<%if(s_svr_grp.equals("")) {%>
								[전체]<%=menuBNm %>
							<%}else {%>
								[<%=s_svr_grp_nm  %>] <%=menuBNm %>
							<%}%>
							
							<%if("Y".equals(s_op_yn)){ %>
								- OP조회
							<%} %>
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
					
					<%if(!"Y".equals(s_op_yn)){ %>
					<span id='btn_excel' style='display:none'>Excel Export</span>
					<%} %>
				</div>
			</h4>
		</td>
	</tr>
</table>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<!-- <li id='contextMenu_01_01' ><a href="#">전체선택</a></li> -->
	<li id='contextMenu_01_02' ><a href="#">작업정보/편집</a></li>
	
	<li id='contextMenu_01_33' ><a href="#">작업 [선후행정보]</a></li>
	<li id='contextMenu_01_03' ><a href="#">작업 [Log]</a></li>
	<li id='contextMenu_01_05' ><a href="#">작업 [Sysout]</a></li>
	<li id='contextMenu_01_04' ><a href="#">작업 [History]</a></li>
	
	<%if(!"Y".equals(s_op_yn)){ %>
	<li class='ui-state-disabled'> ============== </li>
	
	<li id='contextMenu_01_11' ><a href="#"> 작업 [Confirm]</a></li>
	<li id='contextMenu_01_12' ><a href="#"> 작업 [Hold]</a></li>
	<li id='contextMenu_01_13' ><a href="#"> 작업 [Free]</a></li>
	<li id='contextMenu_01_15' ><a href="#"> 작업 [ForceOK]</a></li>
	<li id='contextMenu_01_16' ><a href="#"> 작업 [ByPass]</a></li>
	<%if( !("CHK_C".equals(s_job_kind)) ){%>
	<li id='contextMenu_01_17' ><a href="#"> 작업 [ReRun]</a></li>
	<%} %>
	<li id='contextMenu_01_14' ><a href="#"> 작업 [Delete]</a></li>
	
	<li id='contextMenu_01_18' ><a href="#"> 작업 [Kill]</a></li>
	<!-- li id='contextMenu_01_19' ><a href="#">Selected : 작업 [RunOK]</a></li-->
	<%} %>
	
</ul>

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
	
<script>
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = value;
		if(columnDef.id=='elapsed_time'){
			var avg_sec = getCellValue(gridObj,row,'avg_sec');
			var elapsed_time_sec = getCellValue(gridObj,row,'elapsed_time_sec');
			if(isJobAvgOver(avg_sec,elapsed_time_sec)) ret = "<span style='color:red;' >"+ret+"</span>";
			
		}
		return ret;
	}
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'start_date',id:'start_date',name:'시작일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'end_date',id:'end_date',name:'종료일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellCustomFormatter,field:'elapsed_time',id:'elapsed_time',name:"<span title='"+titleJobAvgOver()+"'>경과시간※</span>",width:70,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'avg_sec_nm',id:'avg_sec_nm',name:'평균수행',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'run_cnt',id:'run_cnt',name:'RunCnt',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'job_work_nm',id:'job_work_nm',name:'업무그룹',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_grp',id:'job_grp',name:'작업그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_nm',id:'job_nm',name:'작업명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		
// 	   		,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'담당자',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'group_nm',id:'group_nm',name:'그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'job_status_nm_c',id:'job_status_nm_c',name:'상태',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'hold_yn',id:'hold_yn',name:'Hold',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'in_job_cnt',id:'in_job_cnt',name:'선행',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'sched_time',id:'sched_time',name:'시작시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%if(!"Y".equals(s_op_yn)){ %>
	   		,{formatter:gridCellNoneFormatter,field:'sched_time_to',id:'sched_time_to',name:'시작제한시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'crs_time',id:'crs_time',name:'시작한계시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'cri_time',id:'cri_time',name:'종료한계시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'max_time',id:'max_time',name:'수행한계시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_info',id:'cyclic_info',name:'Cyclic',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}%>
	   		
	   		<%if(!"Y".equals(s_op_yn)){ %>
	   		,{formatter:gridCellNoneFormatter,field:'job_gb_nm',id:'job_gb_nm',name:'작업구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_owner',id:'cmd_owner',name:'실행계정',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
// 	   		,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'실행명령어',width:1000,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'pathCmd',id:'pathCmd',name:'실행명령어',width:1000,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		<%}%>
	   		
	   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'기준일',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		<%if(!"Y".equals(s_op_yn)){ %>
	   		,{formatter:gridCellNoneFormatter,field:'job_class',id:'job_class',name:'등급',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}%>
	   		
	   		<%if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(s_job_kind) ){%>
	   		,{formatter:gridCellNoneFormatter,field:'ctm_cond_nm',id:'ctm_cond_nm',name:'CTMCond',width:160,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'ctm_cond_info',id:'ctm_cond_info',name:'CTM-OutCond-Info',width:160,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		<%}%>
	   		
	   		,{formatter:gridCellNoneFormatter,field:'udt_date',id:'udt_date',name:'변경일시',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_gb',id:'job_gb',name:'job_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_status',id:'job_status',name:'job_status',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'f_confirm_yn',id:'f_confirm_yn',name:'f_confirm_yn',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd_1',id:'user_cd_1',name:'user_cd_1',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd_2',id:'user_cd_2',name:'user_cd_2',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd_3',id:'user_cd_3',name:'user_cd_3',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node_user_cd',id:'cmd_node_user_cd',name:'cmd_node_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'job_work',id:'job_work',name:'job_work',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd',id:'job_work_user_cd',name:'job_work_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_1',id:'job_work_user_cd_1',name:'job_work_user_cd_1',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_2',id:'job_work_user_cd_2',name:'job_work_user_cd_2',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_3',id:'job_work_user_cd_3',name:'job_work_user_cd_3',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'avg_sec',id:'avg_sec',name:'avg_sec',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'elapsed_time_sec',id:'elapsed_time_sec',name:'elapsed_time_sec',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'remain_max_wait',id:'remain_max_wait',name:'remain_max_wait',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_status',id:'job_status',name:'job_status',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'} 
	   		
	   	]
		,rows:[]
	};
	
	var v_auto_reload = null;
	function autoReload(){
		if(v_auto_reload!=null){
			clearTimeout(v_auto_reload);
			v_auto_reload = null;
		}
		var sec = $("[name='auto_reload']:checked").val();
		if(sec!=null && sec!=''){
			v_auto_reload = setTimeout(function(){
				$('#ly_reload_time').html((new Date()).format('yyyy/MM/dd HH:mm:ss'));
				getActJobList();
			},parseInt(sec,10)*1000);
			
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-pause'} ).button('refresh');
		}else{
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-play'} ).button('refresh');
			
		}
	}
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		
		<%if("Y".equals(s_op_yn)){ %>
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');  
		<%}else{%>
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');  
		<%}%>
		
		var icons = null;
		
		<%if("Y".equals(s_op_yn)){ %>
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_volume' title='Alarm Volume' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		$('#icon_volume').button({icons:{primary:'ui-icon-volume-on'},text:false}).click(function(e){
			if(audio !=null){
				if(audio.muted){
					$( "#icon_volume" ).button( "option", "icons", {primary:'ui-icon-volume-on'} ).button('refresh');
					audio.muted = false;
				}else{
					$( "#icon_volume" ).button( "option", "icons", {primary:'ui-icon-volume-off'} ).button('refresh');
					audio.muted = true;
				}
			}
		});
		<%}%>
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_map' title='Map' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_r' title='Auto Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_j' title='Job Status' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_class' name='s_job_class' ><option value=''>::등급::</option>";
		<%--
		icons += "<select id='s_job_class' name='s_job_class' ><option value=''>::등급::</option><option value='M'><%=CommonUtil.getMessage("JOB.MAIN.NM") %></option>";
		<%if( CommonUtil.toArrayList(CommonUtil.getMessage("CUSTOM.CODE.GB").split(",")).contains("JOB_MAIN_01") ){ %>
		icons += "<option value='M_01'><%=CommonUtil.getMessage("JOB.MAIN_01.NM") %></option>";
		<%} %>
		<%if( CommonUtil.toArrayList(CommonUtil.getMessage("CUSTOM.CODE.GB").split(",")).contains("JOB_MAIN_02") ){ %>
		icons += "<option value='M_02'><%=CommonUtil.getMessage("JOB.MAIN_02.NM") %></option>";
		<%} %> 
		--%>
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
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_user_cd' name='s_user_cd' ><option value=''>전체</option>";
		icons += "<option value='<%=SS_USER_CD %>' >그룹</option>";
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		/* 관리자일 경우 : 전체, 그 외 사용자일 경우 : 담당으로 default 설정*/
<%-- 		<%if(!("99".equals(SS_USER_GB))){%> --%>
<%-- 			setSelectedValue(document.getElementById('s_user_cd'),'<%=s_user_cd %>'); --%>
<%-- 		<%}%> --%>
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_grp' name='s_job_grp' style='width:120px;'></select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue_1(document.getElementById('s_job_grp'),'<%=s_job_grp %>','<%=s_job_grp %>');
		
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
		
		$('#s_job_work').change(function(){
			<%if(!("99".equals(SS_USER_GB))){%>
				setDpCalOrderYmds2('<%=sContextPath %>','s_order_ymd','<%=s_job_kind %>','<%=s_svr_grp %>',$(this).val(),'','<%=SS_GROUP_CD%>','<%=SS_DEPT_CD%>' );
			<%}else{%>
				setDpCalOrderYmds('<%=sContextPath %>','s_order_ymd','<%=s_job_kind %>','<%=s_svr_grp %>',$(this).val());
			<%}%>
		});
		
		/* 작업서버전체 필터 추가 */
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_cmd_node' name='s_cmd_node' style='width:120px;' ><%=cmdNodeOpt %></select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_cmd_node'),'<%=s_cmd_node %>');
		/* 작업서버전체 필터 추가 */
		
		//기준일
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "기준일 : <input type='text' id='s_order_ymd' name='s_order_ymd' style='width:70px;' value='<%=s_order_ymd %>' />"
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);

		<%if(!("99".equals(SS_USER_GB))){%>
			setDpCalOrderYmds2('<%=sContextPath %>','s_order_ymd','<%=s_job_kind %>','<%=s_svr_grp %>',$(this).val(),'','<%=SS_GROUP_CD%>','<%=SS_DEPT_CD%>' );
		<%}else{%>
			setDpCalOrderYmds('<%=sContextPath %>','s_order_ymd','<%=s_job_kind %>','<%=s_svr_grp %>',$(this).val());
		<%}%>
		$("#s_order_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCal(this.id,'yymmdd');
		});
		
		$("#s_order_ymd,#s_job_work").change(function() {
			//setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=ACT&s_job_kind='+$('#s_job_kind').val()+'&s_svr_grp='+$('#s_svr_grp').val()+'&s_job_work='+encodeURIComponent($('#s_job_work').val())+'&s_order_ymd='+$('#s_order_ymd').val(),$('#s_job_grp').val() );
			setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_job_kind='+$('#s_job_kind').val()+'&s_svr_grp='+$('#s_svr_grp').val()+'&s_job_work='+encodeURIComponent($('#s_job_work').val()),$('#s_job_grp').val() );
		});
		$("#s_job_work").trigger('change');
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getActJobList();
		});
		
		$('#ly_searchMenu_01').bind('keypress',function(e){
			if(e.keyCode==13) {
				$('#ly_searchMenu_01').hide();
				getActJobList();
			}
		});
		
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getActJobList();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		/* 그래프 전환 버튼 */
		<%if("Y".equals(s_graph_group)){%>
			$('#icon_map').button({icons:{primary:'ui-icon-map'},text:false}).click(function(e){
				goGraph();
			});
		<%}%>
		/* 그래프 전환 버튼 */
		
		$("[name='auto_reload']").on('change', function(){
			autoReload();
		});
		$('#icon_searchMenu_r').button({icons:{primary:'ui-icon-play'},text:false}).click(function(e){
			$( "#ly_searchMenu_r" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$("[name='s_job_statuses']").on('change', function(){
			getActJobList();
		});
		$('#icon_searchMenu_j').button({icons:{primary:'ui-icon-check'},text:false}).click(function(e){
			$( "#ly_searchMenu_j" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_j *,#icon_searchMenu_j *')) $('#ly_searchMenu_j').hide();
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			
			if($('#dl_act').data('dialog') !=null 
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_act *')){
				try{dlClose('dl_act');}catch(e){}
			}
		}).contextmenu(function(e){
			if($('#dl_act').data('dialog') !=null 
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_act *')){
				try{dlClose('dl_act');}catch(e){}
			}
		});
		
		$('#'+gridObj.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var order_ymd = getCellValue(gridObj,cell.row,'order_ymd');
			var job_id = getCellValue(gridObj,cell.row,'job_id');
			
			$('#f_tmp',top.document).empty();
			$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd'  />");
			$('#f_tmp',top.document).append("<input type='hidden' id='job_id' name='job_id'  />");
			
			$('#s_order_ymd',top.document).val(order_ymd);
			$('#job_id',top.document).val(job_id);
			
			$('#f_tmp',top.document).append("<input type='hidden' id='s_job_kind' name='s_job_kind' />");
			$('#s_job_kind',top.document).val('<%=s_job_kind %>');
			top.popActJobS();
			
		});	
		$('#'+gridObj.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var order_ymd = getCellValue(gridObj,cell.row,'order_ymd');
			var job_id = getCellValue(gridObj,cell.row,'job_id');
			var ver_seq = getCellValue(gridObj,cell.row,'ver_seq');
			var run_cnt = getCellValue(gridObj,cell.row,'run_cnt');
			var job_gb = getCellValue(gridObj,cell.row,'job_gb');
			var cmd_node = getCellValue(gridObj,cell.row,'cmd_node');
			
			$('#f_tmp',top.document).empty();
			
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj);
			});
			
			/* 우클릭 옵션 수정 작업 */
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					$('#f_tmp',top.document).empty();
					$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd' style='display:none;' />");
					$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
					var sTmp = '';
					for(var i=0;i<aSelRow.length;i++){
						sTmp += "\n"+getCellValue(gridObj,aSelRow[i],'job_id');	
						$('#s_job_ids',top.document).val(sTmp);
					}
					$('#s_order_ymd',top.document).val(order_ymd);
					
					top.popActJobM();
				});
				  
				$('#contextMenu_01_11,#contextMenu_01_12,#contextMenu_01_13,#contextMenu_01_14,#contextMenu_01_15,#contextMenu_01_16,#contextMenu_01_17,#contextMenu_01_18,#contextMenu_01_19').addClass('ui-state-disabled').unbind('click');
				var bChk = true;
				var aHtml = [];
				for (var i = 0; i < aSelRow.length; i++ ) {
					
					var order_ymd 			= getCellValue(gridObj,aSelRow[i],'order_ymd');
					var job_id 				= getCellValue(gridObj,aSelRow[i],'job_id');
					var hold_yn				= getCellValue(gridObj,aSelRow[i],'hold_yn');
					var f_confirm_yn 		= getCellValue(gridObj,aSelRow[i],'f_confirm_yn');
					var job_work 			= getCellValue(gridObj,aSelRow[i],'job_work');
					var job_status 			= getCellValue(gridObj,aSelRow[i],'job_status');
// 					var user_cd 			= getCellValue(gridObj,aSelRow[i],'user_cd');
// 					var user_cd_1 			= getCellValue(gridObj,aSelRow[i],'user_cd_1');
// 					var user_cd_2 			= getCellValue(gridObj,aSelRow[i],'user_cd_2');
// 					var user_cd_3 			= getCellValue(gridObj,aSelRow[i],'user_cd_3');
// 					var job_work_user_cd 	= getCellValue(gridObj,aSelRow[i],'job_work_user_cd');
// 					var job_work_user_cd_1 	= getCellValue(gridObj,aSelRow[i],'job_work_user_cd_1');
// 					var job_work_user_cd_2 	= getCellValue(gridObj,aSelRow[i],'job_work_user_cd_2');
// 					var job_work_user_cd_3 	= getCellValue(gridObj,aSelRow[i],'job_work_user_cd_3');
					var group_cd 			= getCellValue(gridObj,aSelRow[i],'group_cd');
					var dept_cd 			= getCellValue(gridObj,aSelRow[i],'dept_cd');
					
					var ss_user_cd 			= '<%=SS_USER_CD %>';
					var ss_group_cd 		= '<%=SS_GROUP_CD %>';
					var ss_dept_cd 			= '<%=SS_DEPT_CD %>';
					
					var confirm_yn 			= getCellValue(gridObj,aSelRow[i],'confirm_yn');
					var remain_max_wait 	= getCellValue(gridObj,aSelRow[i],'remain_max_wait');
					
					<%
					if( !"99".equals(SS_USER_GB) ) out.println("if( '"+SS_GROUP_CD+"'!=group_cd ) continue;");
					%>
					
					<%if(!CommonUtil.isForceConfirmAuth()){%>
						if($(this).attr('id')=='contextMenu_01_11' && f_confirm_yn=='Y') continue); 
					<%}%>
					
					aHtml.push("<input type='text' name='order_ymd' value='"+order_ymd+"' />");
					aHtml.push("<input type='text' name='job_id' value='"+job_id+"' />");
					aHtml.push("<input type='text' name='c_cd' value='<%=s_job_work %>' />");
					
					// MAX WAIT보다 작은 작업은 상태 변경 불가 처리. (2020.04.17. 강명준)
					if ( remain_max_wait < 0 ) {
						bChk = false; 
					}
					
// 					관리자,상황실 사용자만 작업상태즉시변경 사용가능 (관리자만)
					<%if( !"99".equals(SS_USER_GB) ){ %>     
						 if( ss_group_cd!=group_cd) { 
							 bChk = false;
						 }
					<%}%>
					if(bChk) {
						 if(f_confirm_yn=='Y'){ 
							<%if(CommonUtil.isForceConfirmAuth()){%>
							$('#contextMenu_01_11').removeClass('ui-state-disabled').unbind('click').click(function(){
								if(confirm('[Confirm] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_confirm', 'Confirm', order_ymd);
							});
							<%}%> 
						} else if(confirm_yn=='Y') {
							$('#contextMenu_01_11').removeClass('ui-state-disabled').unbind('click').click(function(){
								if(confirm('[Confirm] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_confirm', 'Confirm', order_ymd);
							}); 
						}
						if(hold_yn!='Y' ){
							$('#contextMenu_01_12').removeClass('ui-state-disabled').unbind('click').click(function(){
								if(confirm('[Hold] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_hold', 'Hold', order_ymd);
							});
						}
						if(hold_yn=='Y' ){
							$('#contextMenu_01_13').removeClass('ui-state-disabled').unbind('click').click(function(){
								if(confirm('[Free] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_free', 'Free', order_ymd);
							});
						}
						if(hold_yn=='Y' 
								){
							$('#contextMenu_01_15').removeClass('ui-state-disabled').unbind('click').click(function(){
								if(confirm('[ForceOK] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_fok', 'ForceOK', order_ymd);
							});
						}
						if(hold_yn=='Y' && !(job_status=="RO"||job_status=="KL"||job_status=="SB"||job_status=="02") ){
							$('#contextMenu_01_14').removeClass('ui-state-disabled').unbind('click').click(function(){
								if(confirm('[Delete] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_del', 'Delete', order_ymd);
							});
						}
						if(f_confirm_yn!='Y' && job_status=='01' ){
							$('#contextMenu_01_16').removeClass('ui-state-disabled').unbind('click').click(function(){
								if(confirm('[ByPass] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_bypass', 'ByPass', order_ymd);
							});
						}
						if(job_status=='03'||job_status=='04' ){
							$('#contextMenu_01_17').removeClass('ui-state-disabled').unbind('click').click(function(){
								if(confirm('[ReRun] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_rerun', 'ReRun', order_ymd);  
							});
						}
						if( job_status=='02' ){
							$('#contextMenu_01_18').removeClass('ui-state-disabled').unbind('click').click(function(){
								if(confirm('[Kill] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_kill', 'Kill', order_ymd);
							});
							$('#contextMenu_01_19').removeClass('ui-state-disabled').unbind('click').click(function(){
								if(confirm('[RunOK] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_rok', 'RunOK', order_ymd);  
							});
						}
					}
				}
				$('#hid_inputs').html(aHtml.join(''));

// 				if(aHtml.length<1){
<%-- 					alert('<%=CommonUtil.getMessage("ERROR.45") %>'); --%>
// 					return false;
// 				}
				/* 우클릭 옵션 수정 작업 */
			
			<%-- 우클릭 옵션 수정 작업 전 원본 
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					$('#f_tmp',top.document).empty();
					$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd' style='display:none;' />");
					$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
					var sTmp = '';
					for(var i=0;i<aSelRow.length;i++){
						sTmp += "\n"+getCellValue(gridObj,aSelRow[i],'job_id');	
						$('#s_job_ids',top.document).val(sTmp);
					}
					$('#s_order_ymd',top.document).val(order_ymd);
					
					top.popActJobM();
				});
				
				/* 우클릭 시 바로 팝업되도록 위치이동 */
				for(var i=0;i<aSelRow.length;i++){
					var remain_max_wait = getCellValue(gridObj,aSelRow[i],'remain_max_wait');
					
					// MAX WAIT보다 작은 작업은 상태 변경 불가 처리. (2020.04.17. 강명준)
					if ( remain_max_wait < 0 ) {
						alert("해당 작업은 MAX WAIT을 초과하였습니다.");
						return;
					}
				}
				/* 우클릭 시 바로 팝업되도록 위치이동 */
				
				$('#contextMenu_01_11,#contextMenu_01_12,#contextMenu_01_13,#contextMenu_01_14,#contextMenu_01_15,#contextMenu_01_16,#contextMenu_01_17,#contextMenu_01_18,#contextMenu_01_19').addClass('ui-state-disabled').unbind('click').click(function(){
					var aHtml = [];
					for(var i=0;i<aSelRow.length;i++){
						var order_ymd = getCellValue(gridObj,aSelRow[i],'order_ymd');
						var job_id = getCellValue(gridObj,aSelRow[i],'job_id');
						
						var f_confirm_yn = getCellValue(gridObj,aSelRow[i],'f_confirm_yn');
						
						var user_cd = getCellValue(gridObj,aSelRow[i],'user_cd');
						var user_cd_1 = getCellValue(gridObj,aSelRow[i],'user_cd_1');
						var user_cd_2 = getCellValue(gridObj,aSelRow[i],'user_cd_2');
						var user_cd_3 = getCellValue(gridObj,aSelRow[i],'user_cd_3');
						var job_work_user_cd = getCellValue(gridObj,aSelRow[i],'job_work_user_cd');
						var job_work_user_cd_1 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_1');
						var job_work_user_cd_2 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_2');
						var job_work_user_cd_3 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_3');
						/* var remain_max_wait = getCellValue(gridObj,aSelRow[i],'remain_max_wait'); */
						var group_cd = getCellValue(gridObj,aSelRow[i],'group_cd');
						
						// MAX WAIT보다 작은 작업은 상태 변경 불가 처리. (2020.04.17. 강명준)
						/* if ( remain_max_wait < 0 ) {
							alert("해당 작업은 MAX WAIT을 초과하였습니다.");
							return;
						} */
						
						<%
						if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 && '"+SS_USER_CD+"'!=job_work_user_cd && '"+SS_USER_CD+"'!=job_work_user_cd_1 && '"+SS_USER_CD+"'!=job_work_user_cd_2 && '"+SS_USER_CD+"'!=job_work_user_cd_3 && '"+SS_GROUP_CD+"'!=group_cd && '"+SS_DEPT_CD+"'!=dept_cd ) continue;");
						//if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 ) continue;");
						%>
						
						<%if(!CommonUtil.isForceConfirmAuth()){%>
							if($(this).attr('id')=='contextMenu_01_11' && f_confirm_yn=='Y') continue; 
						<%}%>
						
						aHtml.push("<input type='text' name='order_ymd' value='"+order_ymd+"' />");
						aHtml.push("<input type='text' name='job_id' value='"+job_id+"' />");
					}
					$('#hid_inputs').html(aHtml.join(''));
					
					if(aHtml.length<1){
						alert('<%=CommonUtil.getMessage("ERROR.45") %>');
						return false;
					}
					
					if($(this).attr('id')=='contextMenu_01_11') if(confirm('선택된 작업중 권한이 있는 작업만 [Confirm] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_confirm');
					if($(this).attr('id')=='contextMenu_01_12') if(confirm('선택된 작업중 권한이 있는 작업만 [Hold] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_hold');
					if($(this).attr('id')=='contextMenu_01_13') if(confirm('선택된 작업중 권한이 있는 작업만 [Free] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_free');
					
					if($(this).attr('id')=='contextMenu_01_15'){
						<%if( !("99".equals(SS_USER_GB) && "Y".equals(CommonUtil.getMessage("ERA.A.ACT_YN"))) 
								&& "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ACT_YN")) && CommonUtil.toArrayList(CommonUtil.getMessage("JOB.APPROVAL_ACT_YN.GB").split(",")).contains(s_job_kind) ){%>
						popJobAct('job_fok', 'ForceOK', order_ymd);
						<%}else{%>
						if(confirm('선택된 작업중 권한이 있는 실행중이 아닌 작업[Hold]만 [ForceOK] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_fok');
						<%}%>
					}
					
					if($(this).attr('id')=='contextMenu_01_16') if(confirm('선택된 작업중 권한이 있는 작업만 [ByPass] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_bypass');
					
					if($(this).attr('id')=='contextMenu_01_17'){
						<%if( !("99".equals(SS_USER_GB) && "Y".equals(CommonUtil.getMessage("ERA.A.ACT_YN"))) 
								&& "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ACT_YN")) && CommonUtil.toArrayList(CommonUtil.getMessage("JOB.APPROVAL_ACT_YN.GB").split(",")).contains(s_job_kind) ){%>
						popJobAct('job_rerun', 'ReRun', order_ymd);
						<%}else{%>
						if(confirm('선택된 작업중 권한이 있는 작업만 [ReRun] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_rerun');
						<%}%>
					}
					
					if($(this).attr('id')=='contextMenu_01_14'){
						<%if( !("99".equals(SS_USER_GB) && "Y".equals(CommonUtil.getMessage("ERA.A.ACT_YN"))) 
								&& "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ACT_YN")) && CommonUtil.toArrayList(CommonUtil.getMessage("JOB.APPROVAL_ACT_YN.GB").split(",")).contains(s_job_kind) ){%>
						popJobAct('job_del', 'Delete', order_ymd);
						<%}else{%>
						if(confirm('선택된 작업중 권한이 있는 실행중이 아닌 작업[Hold]만 [Delete] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_del');
						<%}%>
					}
					
					if($(this).attr('id')=='contextMenu_01_18') if(confirm('선택된 작업중 권한이 있는 실행중인 작업[Sub,Running]만 [Kill] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_kill');
					if($(this).attr('id')=='contextMenu_01_19') if(confirm('선택된 작업중 권한이 있는 실행중인 작업[Sub,Running]만 [RunOK] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_rok');
					
				});
				
				for(var i=0;i<aSelRow.length;i++){
					var order_ymd = getCellValue(gridObj,aSelRow[i],'order_ymd');
					var job_id = getCellValue(gridObj,aSelRow[i],'job_id');
					
					var f_confirm_yn = getCellValue(gridObj,aSelRow[i],'f_confirm_yn');
					
					var user_cd = getCellValue(gridObj,aSelRow[i],'user_cd');
					var user_cd_1 = getCellValue(gridObj,aSelRow[i],'user_cd_1');
					var user_cd_2 = getCellValue(gridObj,aSelRow[i],'user_cd_2');
					var user_cd_3 = getCellValue(gridObj,aSelRow[i],'user_cd_3');
					var job_work_user_cd = getCellValue(gridObj,aSelRow[i],'job_work_user_cd');
					var job_work_user_cd_1 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_1');
					var job_work_user_cd_2 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_2');
					var job_work_user_cd_3 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_3');
					var group_cd = getCellValue(gridObj,aSelRow[i],'group_cd');
					var dept_cd = getCellValue(gridObj,aSelRow[i],'dept_cd');
					
					var ss_user_cd = '<%=SS_USER_CD %>';
					var ss_group_cd = '<%=SS_GROUP_CD %>';
					var ss_dept_cd = '<%=SS_DEPT_CD %>';
					<%if(!"99".equals(SS_USER_GB)){ %>
						 if( ss_user_cd!=user_cd && ss_user_cd!=user_cd_1 
							&& ss_user_cd!=user_cd_2 && ss_user_cd!=user_cd_3 
							&& ss_user_cd!=job_work_user_cd && ss_user_cd!=job_work_user_cd_1 
							&& ss_user_cd!=job_work_user_cd_2 && ss_user_cd!=job_work_user_cd_3
							&& ss_group_cd!=group_cd && ss_dept_cd!=dept_cd) {
						$('#contextMenu_01_11,#contextMenu_01_12,#contextMenu_01_13,#contextMenu_01_14,#contextMenu_01_15,#contextMenu_01_16,#contextMenu_01_17,#contextMenu_01_18,#contextMenu_01_19').addClass('ui-state-disabled').unbind('click');
						break;
					}
					<%}%>
					<%if(!CommonUtil.isForceConfirmAuth()){%>
						if(f_confirm_yn=='Y') $('#contextMenu_01_11').addClass('ui-state-disabled').unbind('click');
					<%}%>
				} 
				우클릭 옵션 수정 작업 전 원본 --%>
				
			}else{
				$('#contextMenu_01_02').addClass('ui-state-disabled').unbind('click');
				
				$('#contextMenu_01_11,#contextMenu_01_12,#contextMenu_01_13,#contextMenu_01_14,#contextMenu_01_15,#contextMenu_01_16,#contextMenu_01_17,#contextMenu_01_18,#contextMenu_01_19').addClass('ui-state-disabled').unbind('click');
				
			}
			
			$('#contextMenu_01_03').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popActJobLog(order_ymd,job_id);
			});
			$('#contextMenu_01_04').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popActJobHis(job_id);
			});
			$('#contextMenu_01_05').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popActJobSysout(order_ymd,job_id,run_cnt,job_gb,cmd_node);
			});
			
			$('#contextMenu_01_33').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popLkJob(job_id,order_ymd);
			});
			
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		<%//if(!"".equals(s_job_work)){%>
		getActJobList();
		<%//}%>
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
		});
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	/* 그래프 전환 작업 */
	function goGraph(){
		var f_s = document.f_s;
		f_s.target = "_self";
		
		<%-- <%if("Y".equals(s_graph_group)){%>
			f_s.action = "<%=sContextPath %>/works.do?c=c1302&s_svr_cg=WORK";
			f_s.submit();
		<%}else{%>
			f_s.action = "<%=sContextPath %>/works.do?c=c1301&s_svr_cg=WORK";
			f_s.submit();
		<%}%> --%>
		
		f_s.action = "<%=sContextPath %>/works.do?c=c1301&s_svr_cg=WORK";
		f_s.submit();
	}
	/* 그래프 전환 작업 */
	
	function goExcel(){
		var f_s = document.f_s;
		
		f_s.target = "_blank";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_excel"; 
		f_s.submit();
	}

	function goJobAct(flag){
		
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c1201_act&flag="+flag; 
		f.submit();
	}
	
	function getActJobList(){
		<%if( "DR".equals(s_job_kind) || s_job_kind.startsWith("IPL") ){%>
		if($('#s_job_work').val()==''){
			$('#lk_sort_yn').val('N');
		}else{
			$('#lk_sort_yn').val('Y');
		}
		<%}%>
		
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		$( "#btn_excel" ).hide();
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemType=json&itemGb=actJobList';
		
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
					
					var rowsObj = new Array();
					if(json.length=='0'){
					}else{
						rowsObj = json;
							
						$( "#btn_excel" ).show();
					}
					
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
					
					gridObj.rows = rowsObj;
					setGridRows(gridObj);
					$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
// 					컬럼 자동 조정 기능 
					$('body').resizeAllColumns();    
					
					if(audio!=null){
						try{audio.pause();}catch(e){}
						$.each(rowsObj,function(idx,data){
							var job_status_to = rowsObj[idx].job_status_to;
							
							if(job_status_to=='03'){
								try{audio.play();}catch(e){}
								return false;
							}
						});
					}
					
					try{viewProgBar(false);}catch(e){}
					autoReload();
				}
		, null );
		
		xhr.sendRequest();
	}
		
	function popJobAct(flag, act_gb, order_ymd){
		var headerObj = new Array();
		var hTmp1 = "";
		var hTmp2 = "";
		hTmp1 += "<div class='cellTitle_1' >결재선</div>";
		hTmp2 += "<div class='cellContent_1' ><select id='pop_approval_line_cd' name='pop_approval_line_cd' style='height:17px;' ></select></div>";
		hTmp1 += "<div class='cellTitle_1' >제 목</div>";
		hTmp2 += "<div class='cellContent_1'><div class='gridInput_area' ><input type='text' name='pop_doc_title' id='pop_doc_title' style='width:100%;border:0px none;'></div></div>";
		hTmp1 += "<div class='cellTitle_1' style='height:80px;'>내 용</div>";
		hTmp2 += "<div class='cellContent_1' style='height:80px;'><div class='gridInput_area' ><textarea name='pop_doc_content' id='pop_doc_content' wrap='off' style='width:100%;height:75px;'></textarea></div></div>";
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
		
		setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=pop_approval_line_cd&itemGb=approvalLineConfList&s_approval_cnt_yn=Y&s_user_cd=<%=SS_USER_CD %>');
		
		initIme();
		
		dlPop01('dl_act','작업 ['+act_gb+']',480,220,false);
		
		$( "#btn_act" ).button().unbind('click').click(function(){
			
			if( isNullInput($('#pop_approval_line_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[결재선]","") %>') ) return false;
			if( isNullInput($('#pop_doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
			if( isNullInput($('#pop_doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
			
			var aHtml = [];
			aHtml.push("<input type='hidden' name='doc_gb' value='21'  />");
			aHtml.push("<input type='hidden' name='doc_state' value='01'  />");
			aHtml.push("<input type='hidden' name='doc_etc_1' value='"+order_ymd+"'  />");
			aHtml.push("<input type='hidden' name='doc_etc_2' value='"+act_gb+"'  />");
			aHtml.push("<input type='hidden' name='doc_etc_3' value='<%=s_job_kind %>'  />");
			aHtml.push("<input type='hidden' name='doc_title' value=''  />");
			aHtml.push("<input type='hidden' name='doc_content' value=''  />");
			aHtml.push("<input type='hidden' name='approval_line_cd' value='"+$('#pop_approval_line_cd').val()+"'  />");
			$('#hid_inputs').append(aHtml.join(''));
			
			$("#hid_inputs [name='doc_title']").val($('#pop_doc_title').val());
			$("#hid_inputs [name='doc_content']").val($('#pop_doc_content').val());
			
			if(flag=='job_fok'||flag=='job_del'){
				if(confirm('선택된 작업중 권한이 있는 실행중이 아닌 작업[Hold]만 ['+act_gb+'] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct(flag);
			}else{
				if(confirm('선택된 작업중 권한이 있는 작업만 ['+act_gb+'] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct(flag);
			}
		});
	}
	
	var audio = null;
	<%if("Y".equals(s_op_yn)){ %>
	try{
		audio = new Audio("<%=sContextPath %>/imgs/sound/pizzicato.mp3");
		audio.loop= true;
	}catch(e){}
	<%}%>
	
</script>

