<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String auto_reload = CommonUtil.isNull(paramMap.get("auto_reload"));
	
	String s_job_kind 	= CommonUtil.isNull(paramMap.get("s_job_kind"),("Y".equals(CommonUtil.getMessage("CTM.YN")))?"CTM":"" );
	String s_job_gb 	= CommonUtil.isNull(paramMap.get("s_job_gb"));
	String s_svr_grp 	= CommonUtil.isNull(paramMap.get("s_svr_grp"));
	
	String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	
	String curOrderYmd = "";
	if("CTM".equals(s_job_kind)){
		s_data_center = CommonUtil.isNull(s_data_center,CommonUtil.getMessage("CTM.GB").split(",")[0]);
		curOrderYmd = CtmEmDb.getInstance().getCtmInfo(s_data_center).getCur_order_ymd();
	}else{
		curOrderYmd = CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H"));
	}
	
	String s_order_ymd_s = CommonUtil.isNull(paramMap.get("s_order_ymd_s"),curOrderYmd);
	String s_order_ymd_e = CommonUtil.isNull(paramMap.get("s_order_ymd_e"),curOrderYmd);
	
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
	String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
	String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
	String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
	String sl_job_nm = CommonUtil.isNull(paramMap.get("sl_job_nm"));
	
	String s_user_nm = CommonUtil.isNull(paramMap.get("s_user_nm"));
	
	String s_err_act_yn = CommonUtil.isNull(paramMap.get("s_err_act_yn"));
	String s_approval_yn = CommonUtil.isNull(paramMap.get("s_approval_yn"));
	
	String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
	String s_log_gb = CommonUtil.isNull(paramMap.get("s_log_gb"));
	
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
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_order_ymd' 			name='s_order_ymd' 			value='<%=s_order_ymd_e %>' 			/>
					<%-- <input type='hidden' id='s_job_kind' 			name='s_job_kind' 			value='<%=s_job_kind %>' 				/> <!-- 메뉴별 통계 조회시 사용 --> --%>
					<input type='hidden' id='s_job_gb'				name='s_job_gb' 			value='<%=s_job_gb %>' 					/>
					<input type='hidden' id='s_cyclic_status_yn' 	name='s_cyclic_status_yn' 	value='Y' 								/>
					<input type='hidden' id='s_log_gbs' 			name='s_log_gbs' 			value='01&#10;02&#10;03&#10;04&#10;CC'	/>
					
					<%if(s_job_kind.equals("")){%>
						<!-- <input type='hidden' id='s_job_kind' 	name='s_job_kind' 	value='' 	/> -->
					<%}else{%>
						<input type='hidden' id='s_job_kind' 	name='s_job_kind' 	value='<%=s_job_kind %>' 	/> <!-- 메뉴별 통계 조회시 사용 -->
					<%}%> 
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:240px;'>
							
							<div style='float:left;padding-top:3px;width:70px;'>작업ID</div>
								<input type='text' id='sl_job_id' name='sl_job_id' value='<%=sl_job_id %>' class='ime_disabled' style='width:160px;' />
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>작업IDs</div>
								<textarea id='s_job_ids' name='s_job_ids' class='ime_disabled' style='width:160px;height:70px;' ><%=s_job_ids %></textarea>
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
							<div style='float:left;padding-top:3px;width:70px;'>오류구분</div>
								<select id='s_log_gb' name='s_log_gb' style='width:160px;'>
								<option value=''  >전체</option>
								<%
									aGb = CommonUtil.getMessage("JOB.ALARM.LOG.GB").split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<option value='"+aGb[i]+"' "+( (s_log_gb.equals(aGb[i]))?" selected ":"" )+" >"+CommonUtil.getMessage("JOB.ALARM.LOG.GB."+aGb[i])+"</option>");
									}
								%>
								</select>
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>오류조치</div>
								<div class='cl_radio'>
								<input type='radio' name='s_err_act_yn' id='s_err_act_yn_a' value='' checked /><label for='s_err_act_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_err_act_yn' id='s_err_act_yn_"+i+"' value='"+aGb[i]+"' "+( (s_err_act_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_err_act_yn_"+i+"'> "+aGb[i]+"</label>");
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
				
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("CATEGORY.GB.15.GB.1505") %></span>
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
					
					<span id='btn_excel' style='display:none'>Excel Export</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">전체선택</a></li>
	<li id='contextMenu_01_02' ><a href="#">작업정보</a></li>
	<li id='contextMenu_01_03' ><a href="#">작업 [Log]</a></li>
	<li id='contextMenu_01_05' ><a href="#">작업 [Sysout]</a></li>
	<li id='contextMenu_01_04' ><a href="#">작업 [History]</a></li>
</ul>


<div id="dl_errAct" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_errAct' style='vertical-align:top;' >
			<form id="f_2" name="f_2" method="post" onsubmit="return false;">
				<input type='hidden' name='order_ymd' />
				<input type='hidden' name='job_id' />
				<input type='hidden' name='log_seq' />
				
				<input type='hidden' name='data_center' />
				<input type='hidden' name='order_id' />
				<input type='hidden' name='job_name' />
				
				<div id="g_errAct" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_udt' >저장</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>
	
<script>
	
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = '';
		
		if(columnDef.id=='err_act'){
			var err_act = getCellValue(gridObj,row,'err_act');
			
// 			var user_cd = getCellValue(gridObj,row,'user_cd');
// 			var user_cd_1 = getCellValue(gridObj,row,'user_cd_1');
// 			var user_cd_2 = getCellValue(gridObj,row,'user_cd_2');
// 			var user_cd_3 = getCellValue(gridObj,row,'user_cd_3');
// 			var job_work_user_cd = getCellValue(gridObj,row,'job_work_user_cd');
// 			var job_work_user_cd_1 = getCellValue(gridObj,row,'job_work_user_cd_1');
// 			var job_work_user_cd_2 = getCellValue(gridObj,row,'job_work_user_cd_2');
// 			var job_work_user_cd_3 = getCellValue(gridObj,row,'job_work_user_cd_3');
			
			var group_cd 	= getCellValue(gridObj,row,'group_cd');
			var doc_state 	= getCellValue(gridObj,row,'doc_state');
			
			var gb = 'M';
			<%
			if(!"99".equals(SS_USER_GB) && !"98".equals(SS_USER_GB) ) out.println("if( '"+SS_GROUP_CD+"'!=group_cd ) gb = 'V'; ");
			%>
			
			if(doc_state=='01' || doc_state=='02' || doc_state=='03' ) gb = 'V';
			
			if(err_act!=''){
				ret = "<a href='#' id='ly_act' onclick=\"popErrAct('"+gb+"',"+row+");\" >"+value+"</a>";	
			}else{
				if(gb=='M') ret = "<a href='#' id='ly_act' onclick=\"popErrAct('"+gb+"',"+row+");\" >[ 입력 ]</a>";
			}
		}else{
			if(columnDef.id=='doc_state_nm'){
				var doc_cd = getCellValue(gridObj,row,'doc_cd');
				<%if("99".equals(SS_USER_GB)){%>
				ret = "<a href='#' onclick=\"popDocView('AA','<%=sContextPath %>','"+doc_cd+"', '<%=SS_USER_CD %>');\" />"+value+"</a>";
				<%}else{%>
				ret = "<a href='#' onclick=\"popDocView('V','<%=sContextPath %>','"+doc_cd+"', '');\" />"+value+"</a>";
				<%}%>
			}
		}
		
		return ret;
	}
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter,field:'doc_state_nm',id:'doc_state_nm',name:'결재',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'기준일',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		<%if(s_job_kind.equals("")){%>
			,{formatter:gridCellNoneFormatter,field:'job_kind_nm',id:'job_kind_nm',name:'구분',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
			<%}%>
	   		,{formatter:gridCellNoneFormatter,field:'job_work_nm',id:'job_work_nm',name:'업무그룹',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_grp_nm',id:'job_grp_nm',name:'작업그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_nm',id:'job_nm',name:'작업명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_class',id:'job_class',name:'등급',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_gb_nm',id:'job_gb_nm',name:'작업구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'sched_time',id:'sched_time',name:'시작시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		//,{formatter:gridCellNoneFormatter,field:'sched_time_to',id:'sched_time_to',name:'시작제한시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'crs_time',id:'crs_time',name:'시작한계시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'cri_time',id:'cri_time',name:'종료한계시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		//,{formatter:gridCellNoneFormatter,field:'max_time',id:'max_time',name:'수행한계시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'run_cnt',id:'run_cnt',name:'RunCnt',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_status_nm_c',id:'job_status_nm_c',name:'상태',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'log_gb_nm',id:'log_gb_nm',name:'오류구분',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'start_date',id:'start_date',name:'시작일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'end_date',id:'end_date',name:'종료일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'elapsed_time',id:'elapsed_time',name:'경과시간',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'err_date_time',id:'err_date_time',name:'조치일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'err_new_yn',id:'err_new_yn',name:'신규여부',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'err_user_nm',id:'err_user_nm',name:'처리자',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'err_nm',id:'err_nm',name:'분류',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'err_content',id:'err_content',name:'상세내용',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'err_pgm',id:'err_pgb',name:'연관프로그램',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		
	   		,{formatter:gridCellCustomFormatter,field:'err_act',id:'err_act',name:'오류조치',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
// 	   		,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'담당자',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			,{formatter:gridCellNoneFormatter,field:'group_nm',id:'group_nm',name:'그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_gb',id:'job_gb',name:'job_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd_1',id:'user_cd_1',name:'user_cd_1',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd_2',id:'user_cd_2',name:'user_cd_2',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd_3',id:'user_cd_3',name:'user_cd_3',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'job_work',id:'job_work',name:'job_work',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd',id:'job_work_user_cd',name:'job_work_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_1',id:'job_work_user_cd_1',name:'job_work_user_cd_1',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_2',id:'job_work_user_cd_2',name:'job_work_user_cd_2',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_3',id:'job_work_user_cd_3',name:'job_work_user_cd_3',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'log_seq',id:'log_seq',name:'log_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'log_gb',id:'log_gb',name:'log_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'udt_gb',id:'udt_gb',name:'udt_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'doc_cd',id:'doc_cd',name:'doc_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'doc_state',id:'doc_state',name:'doc_state',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'data_center',id:'data_center',name:'data_center',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'order_id',id:'order_id',name:'order_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'act_yn',id:'act_yn',name:'act_yn',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cpu_id',id:'cpu_id',name:'cpu_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'err_gb',id:'err_gb',name:'err_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'err_cd',id:'err_cd',name:'err_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'err_ymd',id:'err_ymd',name:'err_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'err_time_h',id:'err_time_h',name:'err_time_h',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'err_time_m',id:'err_time_m',name:'err_time_m',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'err_user_cd',id:'err_user_cd',name:'err_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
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
				getActJobAlarmList();
				
			},parseInt(sec,10)*1000);
			
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-pause'} ).button('refresh');
		}else{
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-play'} ).button('refresh');
			
		}
	}
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO'); 
		
		var icons = null;
		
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
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_r' title='Auto Reload' style='height:15px;' ></a>";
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
		
		//작업그룹 선택 필터
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_grp' name='s_job_grp' style='width:120px;'></select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue_1(document.getElementById('s_job_grp'),'<%=s_job_grp %>','<%=s_job_grp %>');
		
		//업무그룹 선택 필터
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_work' name='s_job_work' style='width:150px;' ><option value=''>::업무그룹::</option></select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue_1(document.getElementById('s_job_work'),'<%=s_job_work %>');
		
		//시스템구분 필터
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_svr_grp' name='s_svr_grp' style='width:100px;' ><option value=''>::시스템구분::</option><";
		<%
// 		String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
		for(int i=0;i<aGrp.length;i++){
		%>
<%-- 		icons += "<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("SVR.SYS.GB."+aGrp[i]+"") %></option>"; --%>
		icons += "<option value='<%=aGrp[i] %>' ><%=sGN[i] %></option>";
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_svr_grp'),'<%=s_svr_grp %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_data_center' name='s_data_center' style='width:80px;' >";
		<%
		aGrp = CommonUtil.getMessage("CTM.GB").split(",");
		for(int i=0;i<aGrp.length;i++){
		%>
		icons += "<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("CTM."+aGrp[i]+".NM") %></option>";	
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_data_center'),'<%=s_data_center %>');
		
		//업무정보 > 작업통계 에서만 사용
		<%if(s_job_kind.equals("")){%>
			icons = "<div style='float:right;padding-right:3px;'>";
			icons += "<select id='s_job_kind' name='s_job_kind' ><option value=''>::전체(구분)::</option>";
			<%
			String aKind[] = CommonUtil.getMessage("JOB.KIND").split(",");
			for(int i=0;i<aKind.length;i++){
				if( "CTM".equals(aKind[i]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
				
				if( !( "CTM".equals(aKind[i]) || "NORMAL".equals(aKind[i]) || aKind[i].startsWith("IPL") || "DR".equals(aKind[i]) || "CHK_N".equals(aKind[i]) || "CHK_L".equals(aKind[i]) || "CHK_C".equals(aKind[i]) ) ) continue;
			%>
			icons += "<option value='<%=aKind[i] %>' ><%=CommonUtil.getMessage("JOB.KIND."+aKind[i]) %></option>";	
			<%
			}	
			%>
			icons += "</select>";
			icons += "</div>";
			$('#t_<%=gridId %>').append(icons);
			setSelectedValue(document.getElementById('s_job_kind'),'<%=s_job_kind %>');
		<%}%>
		
		// 구분값 선택 안된 경우 업무그룹&작업그룹 비활성화
//  		if($("#s_job_kind").val() == "")
// 		{
// 			$("#s_job_grp").attr("disabled", true);
// 			$("#s_job_work").attr("disabled", true);
// 		}
		
		$("#s_job_kind").unbind('change').change(function() {
			if($(this).val()=='CTM'){
				$('#s_log_gb option[value="CC"]').prop('disabled',true);
				$('#s_svr_grp').parent().hide();
				$('#s_data_center').parent().show();
				
				$("#s_data_center").trigger('change');
			}else{
				$('#s_log_gb option[value="CC"]').prop('disabled',false);
				$('#s_svr_grp').parent().show();
				$('#s_data_center').parent().hide();
				
				if($(this).val()=='DR'){
					$('#s_svr_grp option').prop('disabled',true);
					$('#s_svr_grp option[value=""]').prop('disabled',false);
					$('#s_svr_grp option[value*=DR]').prop('disabled',false);
					$('#s_svr_grp option:enabled:first').prop('selected',true);
				}else{
					$('#s_svr_grp option').prop('disabled',false);
				}
				$("#s_svr_grp").trigger('change');
			}
			
		});
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "~<input type='text' id='s_order_ymd_e' name='s_order_ymd_e' style='width:60px;' value='<%=s_order_ymd_e %>'  />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;'>";
		icons += "기준일 : <input type='text' id='s_order_ymd_s' name='s_order_ymd_s' style='width:60px;' value='<%=s_order_ymd_s %>'  />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		$("#s_order_ymd_s,#s_order_ymd_e").addClass("ime_readonly").unbind('click').click(function() {
			dpCal(this.id,'yymmdd');
		});
		
		$("#s_svr_grp").unbind('change').change(function() {
			let SS_GROUP_CD = '<%=SS_GROUP_CD%>';
			let SS_DEPT_CD 	= '<%=SS_DEPT_CD%>';
			setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=JOB_WORK&s_c_etc_4='+$("#s_job_kind").val()+'&s_c_etc_5='+encodeURIComponent($(this).val())+'&group_cd='+SS_GROUP_CD+'&dept_cd='+SS_DEPT_CD+'&f_opt='+encodeURIComponent('::업무그룹::'),$('#s_job_work').val() );
			$("#s_job_work").trigger('change');
		});
		$("#s_data_center").unbind('change').change(function() {
			setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=CTM_JOB_WORK&s_c_etc_5='+encodeURIComponent($(this).val())+'&f_opt='+encodeURIComponent('::업무그룹::'),$('#s_job_work').val() );
			$("#s_job_work").trigger('change');
		});
		$("#s_order_ymd_s,#s_order_ymd_e,#s_job_work").change(function() {
			//if($('#s_job_kind').val()=='CTM') setSelectItemList_1('<%=sContextPath %>/common.do?c=cData_ctm&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=ACT&s_data_center='+$('#s_data_center').val()+'&s_job_work='+encodeURIComponent($('#s_job_work').val())+'&s_order_ymd_s='+$('#s_order_ymd_s').val()+'&s_order_ymd_e='+$('#s_order_ymd_e').val(),$('#s_job_grp').val() );
			//else setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=ACT&s_job_kind='+$('#s_job_kind').val()+'&s_svr_grp='+$('#s_svr_grp').val()+'&s_job_work='+encodeURIComponent($('#s_job_work').val())+'&s_order_ymd_s='+$('#s_order_ymd_s').val()+'&s_order_ymd_e='+$('#s_order_ymd_e').val(),$('#s_job_grp').val() );
			if($('#s_job_kind').val()=='CTM') setSelectItemList_1('<%=sContextPath %>/common.do?c=cData_ctm&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_data_center='+$('#s_data_center').val()+'&s_job_work='+encodeURIComponent($('#s_job_work').val()),$('#s_job_grp').val() );
			else setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_job_kind='+$('#s_job_kind').val()+'&s_svr_grp='+$('#s_svr_grp').val()+'&s_job_work='+encodeURIComponent($('#s_job_work').val()),$('#s_job_grp').val() );
		});
		$("#s_job_kind").trigger('change');
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getActJobAlarmList();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getActJobAlarmList();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$("[name='auto_reload']").on('change', function(){
			autoReload();
		});
		$('#icon_searchMenu_r').button({icons:{primary:'ui-icon-play'},text:false}).click(function(e){
			$( "#ly_searchMenu_r" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			
			if($('#dl_errAct').data('dialog') !=null && !$(e.target).is('#ly_act')
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_errAct *, .ui-autocomplete *')){
				try{dlClose('dl_errAct');}catch(e){}
			}
		}).contextmenu(function(e){
			if($('#dl_errAct').data('dialog') !=null && !$(e.target).is('#ly_act') 
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_errAct *, .ui-autocomplete *')){
				try{dlClose('dl_errAct');}catch(e){}
			}
		});
		
		$('#'+gridObj.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			if(eg_type=='CTM'){
				var data_center = getCellValue(gridObj,cell.row,'data_center');
				var order_ymd = getCellValue(gridObj,cell.row,'order_ymd');
				var order_id = getCellValue(gridObj,cell.row,'order_id');
				
				$('#f_tmp',top.document).empty();
				$('#f_tmp',top.document).append("<input type='hidden' id='s_data_center' name='s_data_center'  />");
				$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd'  />");
				$('#f_tmp',top.document).append("<input type='hidden' id='s_order_id' name='s_order_id'  />");
				
				$('#s_data_center',top.document).val(data_center);
				$('#s_order_ymd',top.document).val(order_ymd);
				$('#s_order_id',top.document).val(order_id);
				
				top.popActJobV_ctm();
				
			}else{
				var order_ymd = getCellValue(gridObj,cell.row,'order_ymd');
				var job_id = getCellValue(gridObj,cell.row,'job_id');
				var run_cnt = getCellValue(gridObj,cell.row,'run_cnt');
				var udt_gb = getCellValue(gridObj,cell.row,'udt_gb');
				
				$('#f_tmp',top.document).empty();
				$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd'  />");
				$('#f_tmp',top.document).append("<input type='hidden' id='job_id' name='job_id'  />");
				$('#f_tmp',top.document).append("<input type='hidden' id='run_cnt' name='run_cnt'  />");
				
				$('#s_order_ymd',top.document).val(order_ymd);
				$('#job_id',top.document).val(job_id);
				$('#run_cnt',top.document).val(run_cnt);
				
				if(udt_gb=='H') top.popActJobHisS();
				else {
					$('#f_tmp',top.document).append("<input type='hidden' id='s_job_kind' name='s_job_kind' />");
					$('#s_job_kind',top.document).val('<%=s_job_kind %>');
					top.popActJobS(); 
				}
			}
			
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
			
			var data_center = getCellValue(gridObj,cell.row,'data_center');
			var order_id = getCellValue(gridObj,cell.row,'order_id');
			var act_yn = getCellValue(gridObj,cell.row,'act_yn');
			var cpu_id = getCellValue(gridObj,cell.row,'cpu_id');
			
			var udt_gb = getCellValue(gridObj,cell.row,'udt_gb');
			
			$('#f_tmp',top.document).empty();
			
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj);
			});
			
			$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
				if(eg_type=='CTM'){
					$('#f_tmp',top.document).empty();
					$('#f_tmp',top.document).append("<input type='hidden' id='s_data_center' name='s_data_center'  />");
					$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd'  />");
					$('#f_tmp',top.document).append("<input type='hidden' id='s_order_id' name='s_order_id'  />");
					
					$('#s_data_center',top.document).val(data_center);
					$('#s_order_ymd',top.document).val(order_ymd);
					$('#s_order_id',top.document).val(order_id);
					
					top.popActJobV_ctm();
				}else{
					$('#f_tmp',top.document).empty();
					$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd'  />");
					$('#f_tmp',top.document).append("<input type='hidden' id='job_id' name='job_id'  />");
					$('#f_tmp',top.document).append("<input type='hidden' id='run_cnt' name='run_cnt'  />");
					
					$('#s_order_ymd',top.document).val(order_ymd);
					$('#job_id',top.document).val(job_id);
					$('#run_cnt',top.document).val(run_cnt);
					
					if(udt_gb=='H') top.popActJobHisS();
					else {
						$('#f_tmp',top.document).append("<input type='hidden' id='s_job_kind' name='s_job_kind' />");
						$('#s_job_kind',top.document).val('<%=s_job_kind %>');
						top.popActJobS(); 
					}
				}
				
			});
			$('#contextMenu_01_03').removeClass('ui-state-disabled').unbind('click').click(function(){
				if(eg_type=='CTM'){
					top.popActJobLog_ctm(data_center,order_ymd,order_id,job_id);
				}else{
					top.popActJobLog(order_ymd,job_id);
				}
				
			});
			$('#contextMenu_01_04').removeClass('ui-state-disabled').unbind('click').click(function(){
				if(eg_type=='CTM'){
					top.popActJobHis_ctm(data_center,job_id);
				}else{
					top.popActJobHis(job_id);
				}
				
			});
			$('#contextMenu_01_05').removeClass('ui-state-disabled').unbind('click').click(function(){
				if(eg_type=='CTM'){
					top.popActJobSysout_ctm(act_yn,data_center,order_ymd,order_id,run_cnt,cpu_id,job_id);
				}else{
					top.popActJobSysout(order_ymd,job_id,run_cnt,job_gb,cmd_node);
				}
				
			});
			
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
		});	
		
		$("#f_s :input").change(function() {
			$( "#btn_excel" ).hide();
		});
		
		initIme();
		
		getActJobAlarmList();
	});
	
	//검색구분 전체일때 업무그룹&작업그룹 비활성화
// 	$(function(){
// 		$('#s_job_kind').change(function(){
// 			if($("#s_job_kind").val() == "")
// 			{
// 				$("#s_job_grp").attr("disabled", true);
// 				$("#s_job_work").attr("disabled", true);
// 				/* $("#s_value").val(''); 
// 				$("#s_value").attr("disabled", true); */
// 			}
// 		else
// 			{
// 				$("#s_job_grp").removeAttr("disabled");
// 				$("#s_job_work").removeAttr("disabled");
// 				/* $("#s_value").removeAttr("disabled"); */
// 			}
// 		})
// 	})
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goExcel(){
		var f_s = document.f_s;
		
		f_s.target = "_blank";
		if($("#s_job_kind").val()=='CTM') f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_ctm_excel";
		else f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_excel"; 
		f_s.submit();
	}
	
	var eg_type = '';
	var rowsObj_t = new Array();
	var dayCnt = 0;
	function getActJobAlarmList(n){
		
		var order_ymd_s = parseInt($('#s_order_ymd_s').val(),10);
		var order_ymd_e = parseInt($('#s_order_ymd_e').val(),10);
		
		if(order_ymd_s>order_ymd_e){
			alert('시작일이 종료일보다 큽니다.');
			return false;
		}
		
		if(n==null){
			dayCnt = 0;
			
			try{viewProgBar(true);}catch(e){}
			$('#ly_total_cnt').html('');
			$( "#btn_excel" ).hide();
			rowsObj_t.length=0;
		}else{
			dayCnt = n;
			
			if(order_ymd_s>parseInt(getDateAddYMD($('#s_order_ymd_e').val(),0,0,(-1)*dayCnt),10)){
				
				if(rowsObj_t.length>0 && rowsObj_t.length<=100000) $( "#btn_excel" ).show(); 
				
				gridObj.rows = rowsObj_t;
				setGridRows(gridObj);
				$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj_t.length)+' ]');
				//컬럼 자동 조정 기능 
				$('body').resizeAllColumns(); 
				
				try{audio.pause();}catch(e){}
				$.each(rowsObj_t,function(idx,data){
					var err_act = rowsObj_t[idx].err_act;
					
					if(err_act==''){
						try{audio.play();}catch(e){}
						return false;
					}
				});
				
				try{viewProgBar(false);}catch(e){}
				autoReload();
				return;
			}
		}
		$('#s_order_ymd').val(getDateAddYMD($('#s_order_ymd_e').val(),0,0,(-1)*dayCnt));
		
		var url = null;
		if($("#s_job_kind").val()=='CTM'){
			eg_type = 'CTM';
			url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=actJobAlarmList';
		}else{
			eg_type = '';
			url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobAlarmList';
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
						
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
							
							$.each(rowsObj,function(idx,data){
								rowsObj[idx].grid_idx = rowsObj_t.length+1;
								rowsObj[idx].row_num = rowsObj_t.length+1;
								
								rowsObj_t.push(rowsObj[idx]);
							});
						}
						
					});
					
					getActJobAlarmList(++dayCnt);
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function popErrAct(gb, row){
		var data_center = getCellValue(gridObj,row,'data_center');
		var order_id = getCellValue(gridObj,row,'order_id');
		var order_ymd = getCellValue(gridObj,row,'order_ymd');
		var job_id = getCellValue(gridObj,row,'job_id');
		var log_seq = getCellValue(gridObj,row,'log_seq');
		var err_act = getCellValue(gridObj,row,'err_act');
		
		var err_gb = getCellValue(gridObj,row,'err_gb');
		var err_cd = getCellValue(gridObj,row,'err_cd');
		var err_nm = getCellValue(gridObj,row,'err_nm');
		var err_content = getCellValue(gridObj,row,'err_content');
		var err_pgm = getCellValue(gridObj,row,'err_pgm');
		var err_ymd = getCellValue(gridObj,row,'err_ymd');
		var err_time_h = getCellValue(gridObj,row,'err_time_h');
		var err_time_m = getCellValue(gridObj,row,'err_time_m');
		var err_new_yn = getCellValue(gridObj,row,'err_new_yn');
		var err_user_cd = getCellValue(gridObj,row,'err_user_cd');
		var err_user_nm = getCellValue(gridObj,row,'err_user_nm');
		
		if(err_ymd=='') err_ymd = '<%=CommonUtil.getCurDate("YMD") %>';
		
		$("#f_2 [name='order_ymd']").val(order_ymd);
		$("#f_2 [name='job_id']").val(job_id);
		$("#f_2 [name='log_seq']").val(log_seq);
		
		$("#f_2 [name='data_center']").val(data_center);
		$("#f_2 [name='order_id']").val(order_id);
		$("#f_2 [name='job_name']").val(job_id);
		
		var headerObj = new Array();
		var hTmp1 = "";
		var hTmp2 = "";
		hTmp1 += "<div class='cellTitle_1' >조치일시</div>";
		hTmp2 += "<div class='cellContent_1' ><input type='text' id='err_ymd' name='err_ymd' style='width:60px;' class='err_d' /> <select id='err_time_h' name='err_time_h' class='err_d' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='err_time_m' name='err_time_m' class='err_d' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>";
		hTmp1 += "<div class='cellTitle_1' >신규여부</div>";
		hTmp2 += "<div class='cellContent_1'><div class='gridInput_area' ><select id='err_new_yn' name='err_new_yn' class='err_d' ><option value='N'>N</option><option value='Y'>Y</option></select></div></div>";
		hTmp1 += "<div class='cellTitle_1' >처리자</div>";
		hTmp2 += "<div class='cellContent_1' ><div class='gridInput_area' ><input type='hidden' id='err_user_cd' name='err_user_cd' /><input type='text' id='err_user_nm' name='err_user_nm' style='width:101%;' class='err_r' /></div></div>";
		hTmp1 += "<div class='cellTitle_1' style='height:40px;'>분 류</div>";
		hTmp2 += "<div class='cellContent_1' style='height:40px;'><div id='ly_err_nm' ><select id='err_gb' name='err_gb' style='width:100%;' class='err_d'  ><option value=''>--</option><%aGb = CommonUtil.getMessage("JOB.ALARM.ERR.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.ALARM.ERR.GB."+aGb[i]+"")+"</option>");}%></select><div ><select id='err_cd' name='err_cd' style='width:100%;' class='err_d'  ></select></div></div></div>";
		hTmp1 += "<div class='cellTitle_1' style='height:68px;'>상세내용</div>";
		hTmp2 += "<div class='cellContent_1' style='height:68px;'><textarea id='err_content' name='err_content' wrap='off' style='height:60px;width:100%;' class='err_r' ></textarea></div></div>";
		hTmp1 += "<div class='cellTitle_1' style='height:68px;'>연관프로그램</div>";
		hTmp2 += "<div class='cellContent_1' style='height:68px;'><textarea id='err_pgm' name='err_pgm' wrap='off' style='height:60px;width:100%;' class='err_r' ></textarea></div></div>";
		hTmp1 += "<div class='cellTitle_1' style='height:68px;'>오류조치</div>";
		hTmp2 += "<div class='cellContent_1' style='height:68px;'><textarea id='err_act' name='err_act' wrap='off' style='height:60px;width:100%;' class='err_r' ></textarea></div></div>";
		
		headerObj.push({name:hTmp1,id_s:'gb',id_e:'gb'});
		headerObj.push({name:hTmp2,id_s:'v',id_e:'v'});
		var gridObj_s = {
			id : "g_errAct"
			,colModel:[
				{formatter:gridCellNoneFormatter,field:'gb',id:'gb',name:'구 분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'v',id:'v',name:'내 용',width:300,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				
				,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			]
			,rows:[]
			,headerRowHeight:500
			,colspan:headerObj
			,vscroll:false
		};
		
		$('#'+gridObj_s.id).width(400);
		viewGrid_1(gridObj_s,'ly_'+gridObj_s.id,{enableColumnReorder:true},'AUTO');  
		
		$("#err_ymd").val(err_ymd).unbind('click').click(function() {
			dpCal(this.id,'yymmdd');
		});
		setSelectedValue(document.getElementById('err_time_h'),err_time_h);
		setSelectedValue(document.getElementById('err_time_m'),err_time_m);
		
		setSelectedValue(document.getElementById('err_new_yn'),err_new_yn);
		
		$('#err_user_cd').val(err_user_cd);
		$('#err_user_nm').val(err_user_nm);
		
		$('#err_user_nm').unbind('keypress').keypress(function(e){
			if(e.keyCode==13 && trim($(this).val())!=''){
				getUserList($(this).val());
			}
		}).unbind('keyup').keyup(function(e){
			if($('#err_user_cd').val()!='' && $(this).data('sel_v') != $(this).val()){
				$('#err_user_cd').val('');
				$(this).removeClass('input_complete');
			}
		});
		
		$('#err_content').val(toHtmlV(err_content));
		$('#err_pgm').val(toHtmlV(err_pgm));
		$('#err_act').val(toHtmlV(err_act));
		$( '#btn_udt' ).show();
		
		if(gb!='M'){
			$('.err_r').addClass('ime_readonly');
			$(".err_d").prop('disabled',true);
			
			$('#ly_err_nm').html(err_nm.replace('] ',']<br/>')).attr('title',err_nm);
			
			$('#btn_udt').hide();
		}else{
			setSelectedValue(document.getElementById('err_gb'),err_gb);
			$("#err_gb").unbind('change').change(function() {
				$("#err_cd").html("<option value=''>--</option>");
				if($(this).val()!='') setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=err_cd&itemGb=customCodeList&s_use_yn=Y&s_c_gb=ERR_CD&s_c_etc_4='+$(this).val()+'&f_opt='+encodeURIComponent('--'),err_cd );
			}).trigger('change');
		}
		
		initIme();
		
		dlPop01('dl_errAct',"["+order_ymd+"] "+job_id+"",400,410,false);
		
		$( "#btn_udt" ).button().unbind('click').click(function(){
			var f = document.f_2;
			
			if( isNullInput($("#err_gb"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[분류]","") %>') ) return false;
			if( isNullInput($("#err_time_h"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[조치일시]","") %>') ) return false;
			if( isNullInput($("#err_time_m"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[조치일시]","") %>') ) return false;
			if( isNullInput($("#err_act"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[오류조치]","") %>') ) return false;
			
			if( $('#err_user_cd').val()=='' ){
				alert('[처리자] <%=CommonUtil.getMessage("ERROR.11") %>');
				$('#err_user_nm').focus();
				return false;
			}
			
			try{viewProgBar(true);}catch(e){}
			f.target = prcFrameId;
			if(eg_type=='CTM') f.action = "<%=sContextPath %>/works.do?c=c1505_ctm_p&flag=udt";
			else f.action = "<%=sContextPath %>/works.do?c=c1505_p&flag=udt";	
			 
			f.submit();
		});
	
	}
	

	function getUserList(user_nm){
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userList&s_user_nm='+encodeURIComponent(user_nm);
		
		var xhr = new XHRHandler( url, frm
			,function(){
				var xmlDoc = this.req.responseXML;
				
				$(xmlDoc).find('doc').each(function(){
					
					var items = $(this).find('items');
						
					var aTags = new Array();
					if(items.attr('cnt')=='0'){
					}else{
						items.find('item').each(function(i){
							aTags.push({value: $(this).find('user_nm').text()
										,label:'['+$(this).find('dept_nm').text()+'] '+$(this).find('user_nm').text()
										,user_cd:$(this).find('user_cd').text()
										,dept_nm:$(this).find('dept_nm').text()
										});
						});
					}
					
					try{$( "#err_user_nm" ).autocomplete( "destroy" );}catch(e){};
					$( "#err_user_nm" ).autocomplete({
						source: aTags
						,autoFocus: false
						,focus: function( event, ui ) {
									
								}
						,select: function( event, ui ) {
									$(this).val(ui.item.value);
									$("#err_user_cd").val(ui.item.user_cd);
									
									$(this).data('sel_v',$(this).val());
									$(this).removeClass('input_complete').addClass('input_complete');
								}
						,disabled: false
						,create: function( event, ui ) {
									$(this).autocomplete('search',$(this).val()); 
								}
						,open : function(evt,ui){
									$(this).autocomplete('widget').css('z-index', 2999);
								}
						,close: function( event, ui ) {
									$(this).autocomplete( "destroy" );
									$(this).blur();
								}
						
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
	
	var audio = null;
	try{
		audio = new Audio("<%=sContextPath %>/imgs/sound/pizzicato.mp3");
		audio.loop= true;
	}catch(e){}
</script>

