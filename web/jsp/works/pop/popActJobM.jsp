<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	
	String aGb[] = null;
	
	List<CommonBean> cmdNodeList = CommonUtil.getCustomCodeList("CMD_NODE");
	
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
	
	String s_job_kind 	= CommonUtil.isNull(paramMap.get("s_job_kind"));
	
	String udt_all = "Y";
	if("Y".equals(CommonUtil.getMessage("JOB.APPROVAL_UDT_YN")) && !"99".equals(SS_USER_GB)) udt_all = "N";
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_newday_h' name='s_newday_h' value='<%=CommonUtil.getCustomCodeSV("NEW_DAY_H") %>' />
	<input type='hidden' id='s_order_ymd' name='s_order_ymd' value='<%=s_order_ymd %>' />
	<textarea id='s_job_ids' name='s_job_ids' style='display:none;' ><%=s_job_ids %></textarea>
</form>

<form id="f_2" name="f_2" method="post" onsubmit="return false;">
	<div id='hid_inputs' style='display:none;'></div>
</form>

<form id="f_1" name="f_1" method="post" onsubmit="return false;" style='width:100%;height:100%;'>
<input type='hidden' id='udt_all' name='udt_all' value='<%=udt_all %>' />

<table style='width:100%;height:100%;border:none;' >
	<tr>
		<td colspan='2' style='vertical-align:top;' >

<table class='sub_table' style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;' >
			<h4  class="ui-widget-header ui-corner-all"  >
				<div id='t_01' class='title_area' >
					기본정보 - [기준일:<%=s_order_ymd %>]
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
		<td style='vertical-align:top;' >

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
		<td style='vertical-align:top;width:550px;' >

<table class='sub_table' style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;' >
			<h4  class="ui-widget-header ui-corner-all"  >
				<div id='t_03' class='title_area' >
					선행작업
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_g_03' style='vertical-align:top;' >
			<div id='g_03' class='ui-widget-header ui-corner-all' style='width:550px;height:120px;' ></div>
		</td>
	</tr>
</table>		

		</td>
	</tr>
	
	<tr style='height:10px;'>
		<td colspan='2' style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div style='padding-top:5px;float:left;'>
						[Hold]상태의 작업만 수정가능.
					</div>
					
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>수정</span>
				</div>
			</h4>
		</td>
	</tr>
	<tr style='height:2px;'><td colspan='2'></td></tr>
</table>

</form>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_02' ><a href="#">Selected : 작업 [파일보기]</a></li>
	<li id='contextMenu_01_03' ><a href="#">Selected : 작업 [Log]</a></li>
	<li id='contextMenu_01_05' ><a href="#">Selected : 작업 [Sysout]</a></li>
	<li id='contextMenu_01_04' ><a href="#">Selected : 작업 [History]</a></li>
	
	<!-- li id='contextMenu_01_11' ><a href="#">Selected : 작업 [Confirm]</a></li-->
	<li id='contextMenu_01_12' ><a href="#">Selected : 작업 [Hold]</a></li>
	<li id='contextMenu_01_13' ><a href="#">Selected : 작업 [Free]</a></li>
	<!-- li id='contextMenu_01_15' ><a href="#">Selected : 작업 [ForceOK]</a></li-->
	<!-- li id='contextMenu_01_16' ><a href="#">Selected : 작업 [ByPass]</a></li-->
	<!-- li id='contextMenu_01_17' ><a href="#">Selected : 작업 [ReRun]</a></li-->
	<!-- li id='contextMenu_01_14' ><a href="#">Selected : 작업 [Delete]</a></li-->
	
	<!-- li id='contextMenu_01_18' ><a href="#">Selected : 작업 [Kill]</a></li-->
	<!-- li id='contextMenu_01_19' ><a href="#">Selected : 작업 [RunOK]</a></li-->
	
</ul>

<script>

	var g_01 = {
		id : 'g_01'
		,colModel:[
			{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'순번',width:40,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'job_work_nm',id:'job_work_nm',name:'업무그룹',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'job_grp_nm',id:'job_grp_nm',name:'작업그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			,{formatter:gridCellNoneFormatter,field:'job_nm',id:'job_nm',name:'작업명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			,{formatter:gridCellNoneFormatter,field:'job_class',id:'job_class',name:'등급',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'job_gb_nm',id:'job_gb_nm',name:'작업구분',width:80,minWidth:0,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'sched_time',id:'sched_time',name:'시작시간',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_time_to',id:'sched_time_to',name:'시작제한시간',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'crs_time',id:'crs_time',name:'시작한계시간',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'cri_time',id:'cri_time',name:'종료한계시간',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'max_time',id:'max_time',name:'수행한계시간',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_info',id:'cyclic_info',name:'Cyclic',width:200,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'run_cnt',id:'run_cnt',name:'RunCnt',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'hold_yn',id:'hold_yn',name:'Hold',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'job_status_nm_c',id:'job_status_nm_c',name:'상태',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'avg_sec_nm',id:'avg_sec_nm',name:'평균수행',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'start_date',id:'start_date',name:'시작일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'end_date',id:'end_date',name:'종료일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'elapsed_time',id:'elapsed_time',name:'경과시간',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_owner',id:'cmd_owner',name:'실행계정',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_path',id:'cmd_path',name:'실행경로',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'실행명령어',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'str_input',id:'str_input',name:'Input String',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'str_suc',id:'str_suc',name:'Success String',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'str_err',id:'str_err',name:'Error String',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'max_wait',id:'max_wait',name:'Max Wait',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		<%if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(s_job_kind) ){%>
	   		,{formatter:gridCellNoneFormatter,field:'ctm_cond_nm',id:'ctm_cond_nm',name:'CTMCond',width:160,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		<%}%>
	   		
	   		
// 	   		,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'담당자',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'group_nm',id:'group_nm',name:'그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'udt_date',id:'udt_date',name:'변경일시',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_grp',id:'job_grp',name:'job_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_gb',id:'job_gb',name:'job_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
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
	   		,{formatter:gridCellNoneFormatter,field:'job_status',id:'job_status',name:'job_status',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'confirm_yn',id:'confirm_yn',name:'confirm_yn',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'job_kind',id:'job_kind',name:'job_kind',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd_1',id:'user_cd_1',name:'user_cd_1',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd_2',id:'user_cd_2',name:'user_cd_2',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'user_cd_3',id:'user_cd_3',name:'user_cd_3',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node_user_cd',id:'cmd_node_user_cd',name:'cmd_node_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'job_work',id:'job_work',name:'job_work',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd',id:'job_work_user_cd',name:'job_work_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_1',id:'job_work_user_cd_1',name:'job_work_user_cd_1',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_2',id:'job_work_user_cd_2',name:'job_work_user_cd_2',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_3',id:'job_work_user_cd_3',name:'job_work_user_cd_3',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
		
		,grid_idx:0
		,udt_row_org:{}
		,udtIdx:-1
		,selectedIdx:-1
		
		,job_kind:''
		,job_work:''
	};
	
	var headerObj_2 = new Array();
	headerObj_2.push({name:"<div class='cellContent_1' id='ly_cmd_param' style='height:100px;' ></div>",id_s:'cmd_param',id_e:'cmd_param'});
	headerObj_2.push({name:"<div class='cellContent_1' id='ly_job_desc' style='height:100px;' ></div>",id_s:'job_desc',id_e:'job_desc'});
	headerObj_2.push({name:"<div class='cellContent_1' id='ly_err_desc' style='height:100px;' ></div>",id_s:'err_desc',id_e:'err_desc'});
	var g_02 = {
			id : 'g_02'
			,colModel:[
				{formatter:gridCellNoneFormatter,field:'cmd_param',id:'cmd_param',name:'실행인수',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				,{formatter:gridCellNoneFormatter,field:'job_desc',id:'job_desc',name:'작업상세',width:220,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   		,{formatter:gridCellNoneFormatter,field:'err_desc',id:'err_desc',name:'오류상세',width:220,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   		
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
			{formatter:gridCellNoneFormatter,field:'in_job_id_nm',id:'in_job_id_nm',name:'작업ID',width:350,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'in_opt_nm',id:'in_opt_nm',name:'구분',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'in_ret_nm',id:'in_ret_nm',name:'조건',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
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
		viewGrid_1(g_01,'ly_'+g_01.id);
		setGridOptions(g_01,{multiSelect:false});
		
		viewGrid_1(g_02,'ly_'+g_02.id);
		$('#ly_cmd_param').append("<textarea id='cmd_param' name='cmd_param' wrap='off' class='ime_readonly' style='height:80px;width:100%;border:0px none;' ></textarea>");
		$('#ly_job_desc').append("<textarea id='job_desc' name='job_desc' wrap='off' class='ime_readonly' style='height:80px;width:100%;border:0px none;' ></textarea>");
		$('#ly_err_desc').append("<textarea id='err_desc' name='err_desc' wrap='off' class='ime_readonly' style='height:80px;width:100%;border:0px none;' ></textarea>");
		
		viewGrid_1(g_03,null);
		
		$('#t_02 span').html(s_t_02);
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='btn_bind_v' title=\"<%=CommonUtil.getBindVarTitle() %>\" style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_02').append(icons);
		$('#btn_bind_v').button({icons:{primary:'ui-icon-help'},text:false});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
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
				
				$('#cmd_param').show().val(toHtmlV(g_01.rows[g_01.selectedIdx].cmd_param)).addClass('ime_readonly').prop('disabled',false);
				$('#job_desc').show().val(toHtmlV(g_01.rows[g_01.selectedIdx].job_desc)).addClass('ime_readonly').prop('disabled',false);
				$('#err_desc').show().val(toHtmlV(g_01.rows[g_01.selectedIdx].err_desc)).addClass('ime_readonly').prop('disabled',false);
				$('#t_02 span').html(job_id);
				$('#t_02').data('job_id',job_id);
				
				viewG03(job_id);
				
				$('#icon_03_del,#icon_03_add').hide();//lk_udt
				
				initIme();
			}
			
			initIme();
		});
		
		$('#'+g_01.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+g_01.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var hold_yn = getCellValue(g_01,cell.row,'hold_yn');
			var job_status = getCellValue(g_01,cell.row,'job_status');
			
			if( !(hold_yn=='Y' && !(job_status=="RO"||job_status=="KL"||job_status=="SB"||job_status=="02")) ) return false;
			
// 			var user_cd = getCellValue(g_01,cell.row,'user_cd');
// 			var user_cd_1 = getCellValue(g_01,cell.row,'user_cd_1');
// 			var user_cd_2 = getCellValue(g_01,cell.row,'user_cd_2');
// 			var user_cd_3 = getCellValue(g_01,cell.row,'user_cd_3');
// 			var job_work_user_cd = getCellValue(g_01,cell.row,'job_work_user_cd');
// 			var job_work_user_cd_1 = getCellValue(g_01,cell.row,'job_work_user_cd_1');
// 			var job_work_user_cd_2 = getCellValue(g_01,cell.row,'job_work_user_cd_2');
// 			var job_work_user_cd_3 = getCellValue(g_01,cell.row,'job_work_user_cd_3');
			
			var group_cd 			= getCellValue(g_01,cell.row,'group_cd');
			<%
// 				if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 && '"+SS_USER_CD+"'!=job_work_user_cd && '"+SS_USER_CD+"'!=job_work_user_cd_1 && '"+SS_USER_CD+"'!=job_work_user_cd_2 && '"+SS_USER_CD+"'!=job_work_user_cd_3 ) return false;");
				//if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 ) return false;");
				if( !"99".equals(SS_USER_GB) ) out.println("if( '"+SS_GROUP_CD+"'!=group_cd ) return false;");
			%>
			
			if(g_01.udtIdx==cell.row) return false;
			
			$('#hid_inputs').empty();
			
			g_01.udtIdx = cell.row;
			g_01.udt_row_org = $.extend(true,{},g_01.rows[g_01.udtIdx]);
			g_01.job_kind = getCellValue(g_01,g_01.udtIdx,'job_kind');
			g_01.job_work = getCellValue(g_01,g_01.udtIdx,'job_work');
			
			var grid_idx = getCellValue(g_01,g_01.udtIdx,'grid_idx');
			
			var order_ymd = getCellValue(g_01,g_01.udtIdx,'order_ymd');
			var job_id = getCellValue(g_01,g_01.udtIdx,'job_id');
			var ver_seq = getCellValue(g_01,g_01.udtIdx,'ver_seq');
			var job_nm = getCellValue(g_01,g_01.udtIdx,'job_nm');
			var job_grp = getCellValue(g_01,g_01.udtIdx,'job_grp');
			var job_gb = getCellValue(g_01,g_01.udtIdx,'job_gb');
			
			var cal_cd = getCellValue(g_01,g_01.udtIdx,'cal_cd');
			var sched_ymd = getCellValue(g_01,g_01.udtIdx,'sched_ymd');
			var sched_time_h = getCellValue(g_01,g_01.udtIdx,'sched_time_h');
			var sched_time_m = getCellValue(g_01,g_01.udtIdx,'sched_time_m');
			var sched_time_to_h = getCellValue(g_01,g_01.udtIdx,'sched_time_to_h');
			var sched_time_to_m = getCellValue(g_01,g_01.udtIdx,'sched_time_to_m');
			var crs_time_h = getCellValue(g_01,g_01.udtIdx,'crs_time_h');
			var crs_time_m = getCellValue(g_01,g_01.udtIdx,'crs_time_m');
			var cri_time_h = getCellValue(g_01,g_01.udtIdx,'cri_time_h');
			var cri_time_m = getCellValue(g_01,g_01.udtIdx,'cri_time_m');
			var max_time_h = getCellValue(g_01,g_01.udtIdx,'max_time_h');
			var max_time_m = getCellValue(g_01,g_01.udtIdx,'max_time_m');
			var max_time_s = getCellValue(g_01,g_01.udtIdx,'max_time_s');
			
			var confirm_yn = getCellValue(g_01,g_01.udtIdx,'confirm_yn');
			
			var cmd_node = getCellValue(g_01,g_01.udtIdx,'cmd_node');
			var cmd_owner = getCellValue(g_01,g_01.udtIdx,'cmd_owner');
			var cmd = getCellValue(g_01,g_01.udtIdx,'cmd');
			var cmd_path = getCellValue(g_01,g_01.udtIdx,'cmd_path');
			
			var str_input = getCellValue(g_01,g_01.udtIdx,'str_input');
			var str_suc = getCellValue(g_01,g_01.udtIdx,'str_suc');
			var str_err = getCellValue(g_01,g_01.udtIdx,'str_err');
			
			var cyclic_yn = getCellValue(g_01,g_01.udtIdx,'cyclic_yn');
			var cyclic_start_gb = getCellValue(g_01,g_01.udtIdx,'cyclic_start_gb');
			var cyclic_min = getCellValue(g_01,g_01.udtIdx,'cyclic_min');
			var cyclic_cnt = getCellValue(g_01,g_01.udtIdx,'cyclic_cnt');
			var cyclic_stop_ret = getCellValue(g_01,g_01.udtIdx,'cyclic_stop_ret');
			
			setCellValue(g_01,g_01.udtIdx,'job_nm',job_nm+"<input type='hidden' id='order_ymd"+grid_idx+"' name='order_ymd' ><input type='hidden' id='job_id"+grid_idx+"' name='job_id' ><input type='hidden' id='ver_seq"+grid_idx+"' name='ver_seq' >");
			
			if($('#udt_all').val()=='Y'){
				setCellValue(g_01,g_01.udtIdx,'cmd',"<div class='gridInput_area' ><input type='hidden' id='job_gb"+grid_idx+"' name='job_gb' ><input type='text' id='cmd"+grid_idx+"' name='cmd' style='width:100%;'></div>");
				setCellValue(g_01,g_01.udtIdx,'cmd_path',"<div class='gridInput_area' ><input type='text' id='cmd_path"+grid_idx+"' name='cmd_path' style='width:100%;'></div>");
				//setCellValue(g_01,g_01.udtIdx,'cmd_node',"<div class='gridInput_area' ><select id='cmd_node"+grid_idx+"' name='cmd_node' style='width:100%;' onchange=\"setSelectNodeOwner('"+grid_idx+"',this.value);\" ><option value=''>--</option><%for(int i=0;i<cmdNodeList.size();i++){out.print("<option value='"+cmdNodeList.get(i).getC_cd()+"' >"+cmdNodeList.get(i).getC_cd()+"</option>");}%></select></div>");
				setCellValue(g_01,g_01.udtIdx,'cmd_owner',"<div class='gridInput_area' ><select id='cmd_owner"+grid_idx+"' name='cmd_owner' style='width:100%;'><option value=''>--</option></select></div>");
				
				setCellValue(g_01,g_01.udtIdx,'str_input',"<div class='gridInput_area' ><input type='text' id='str_input"+grid_idx+"' name='str_input' style='width:100%;'></div>");
				setCellValue(g_01,g_01.udtIdx,'str_suc',"<div class='gridInput_area' ><input type='text' id='str_suc"+grid_idx+"' name='str_suc' style='width:100%;'></div>");
				setCellValue(g_01,g_01.udtIdx,'str_err',"<div class='gridInput_area' ><input type='text' id='str_err"+grid_idx+"' name='str_err' style='width:100%;'></div>");
				
				var cyclic_i = '';
				cyclic_i+="<select id='cyclic_yn"+grid_idx+"' name='cyclic_yn' ><%aGb = "N,Y".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>";
				cyclic_i+="<select id='cyclic_start_gb"+grid_idx+"' name='cyclic_start_gb' ><%aGb = "E,S,F".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>";
				cyclic_i+=", <input type='text' id='cyclic_min"+grid_idx+"' name='cyclic_min' maxlength=3 style='width:22px' class='ime_disabled_num' >m";
				cyclic_i+=", <input type='text' id='cyclic_cnt"+grid_idx+"' name='cyclic_cnt' maxlength=4 style='width:30px' class='ime_disabled_num' >n";
				cyclic_i+=", <select id='cyclic_stop_ret"+grid_idx+"' name='cyclic_stop_ret' ><option value=''>--</option><%aGb = CommonUtil.getMessage("CYCLIC.STOP_RET").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>";
				setCellValue(g_01,g_01.udtIdx,'cyclic_info',"<div class='gridInput_area' >"+cyclic_i+"</div>");
				
				<%if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(s_job_kind) ){%>
				var ctm_cond_nm = getCellValue(g_01,g_01.udtIdx,'ctm_cond_nm');
				//setCellValue(g_01,g_01.udtIdx,'ctm_cond_nm',"<div class='gridInput_area' ><input type='text' id='ctm_cond_nm"+grid_idx+"' name='ctm_cond_nm' style='width:100%;' class='ime_disabled' ></div>");
				<%}%>
			}
			
			setCellValue(g_01,g_01.udtIdx,'sched_time',"<div class='gridInput_area' ><select id='sched_time_h"+grid_idx+"' name='sched_time_h' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='sched_time_m"+grid_idx+"' name='sched_time_m' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			setCellValue(g_01,g_01.udtIdx,'sched_time_to',"<div class='gridInput_area' ><select id='sched_time_to_h"+grid_idx+"' name='sched_time_to_h' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='sched_time_to_m"+grid_idx+"' name='sched_time_to_m' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			setCellValue(g_01,g_01.udtIdx,'crs_time',"<div class='gridInput_area' ><select id='crs_time_h"+grid_idx+"' name='crs_time_h' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='crs_time_m"+grid_idx+"' name='crs_time_m' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			setCellValue(g_01,g_01.udtIdx,'cri_time',"<div class='gridInput_area' ><select id='cri_time_h"+grid_idx+"' name='cri_time_h' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='cri_time_m"+grid_idx+"' name='cri_time_m' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			setCellValue(g_01,g_01.udtIdx,'max_time',"<div class='gridInput_area' ><input type='hidden' id='max_time_sec"+grid_idx+"' name='max_time_sec' /><select id='max_time_h"+grid_idx+"' name='max_time_h' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='max_time_m"+grid_idx+"' name='max_time_m' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='max_time_s"+grid_idx+"' name='max_time_s' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			
			setCellValueRowEnd(g_01,g_01.udtIdx);
			
			
			$('#order_ymd'+grid_idx).val(order_ymd);
			$('#job_id'+grid_idx).val(job_id);
			$('#ver_seq'+grid_idx).val(ver_seq);
			
			setSelectedValue(document.getElementById('sched_time_h'+grid_idx),sched_time_h);
			setSelectedValue(document.getElementById('sched_time_m'+grid_idx),sched_time_m);
			setSelectedValue(document.getElementById('sched_time_to_h'+grid_idx),sched_time_to_h);
			setSelectedValue(document.getElementById('sched_time_to_m'+grid_idx),sched_time_to_m);
			setSelectedValue(document.getElementById('crs_time_h'+grid_idx),crs_time_h);
			setSelectedValue(document.getElementById('crs_time_m'+grid_idx),crs_time_m);
			setSelectedValue(document.getElementById('cri_time_h'+grid_idx),cri_time_h);
			setSelectedValue(document.getElementById('cri_time_m'+grid_idx),cri_time_m);
			setSelectedValue(document.getElementById('max_time_h'+grid_idx),max_time_h);
			setSelectedValue(document.getElementById('max_time_m'+grid_idx),max_time_m);
			setSelectedValue(document.getElementById('max_time_s'+grid_idx),max_time_s);
			
			if($('#udt_all').val()=='Y'){
				$('#job_gb'+grid_idx).val(job_gb);
				
				//$('#cmd_node'+grid_idx).val(cmd_node);
				
				$('#cmd_owner'+grid_idx).data('org_v',cmd_owner);
				setSelectedValue(document.getElementById('cmd_node'+grid_idx),cmd_node);
				setSelectNodeOwner(grid_idx+'',cmd_node);
				
				$('#cmd'+grid_idx).val(cmd);
				$('#cmd_path'+grid_idx).val(cmd_path);
				
				$('#str_input'+grid_idx).val(str_input);
				$('#str_suc'+grid_idx).val(str_suc);
				$('#str_err'+grid_idx).val(str_err);
				
				setSelectedValue(document.getElementById('cyclic_yn'+grid_idx),cyclic_yn);
				setSelectedValue(document.getElementById('cyclic_start_gb'+grid_idx),cyclic_start_gb);
				$('#cyclic_min'+grid_idx).val(cyclic_min);
				$('#cyclic_cnt'+grid_idx).val(cyclic_cnt);
				setSelectedValue(document.getElementById('cyclic_stop_ret'+grid_idx),cyclic_stop_ret);
				
				<%if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(s_job_kind) ){%>
				//$('#ctm_cond_nm'+grid_idx).val(ctm_cond_nm);
				<%}%>
				
				$('#cmd_param').removeClass('ime_readonly').attr("readonly",false).unbind('keydown');
				//$('#job_desc').removeClass('ime_readonly').attr("readonly",false).unbind('keydown');
				//$('#err_desc').removeClass('ime_readonly').attr("readonly",false).unbind('keydown');
			}
			
			$('#icon_03_del,#icon_03_add').show();//lk_udt
			$( "#btn_cancel,#btn_udt" ).show();
			
			///*lk_udt
			var len = $('#'+g_03.id).data('dataView').getLength();
			for(var i=0;i<len;i++){
				var grid_idx = getCellValue(g_03,i,'grid_idx');
				
				var in_job_id = getCellValue(g_03,i,'in_job_id');
				var in_opt = getCellValue(g_03,i,'in_opt');
				var in_ret = getCellValue(g_03,i,'in_ret');
				
				setCellValue(g_03,i,'in_job_id_nm',"<div class='gridInput_area' ><input type='text' id='"+job_id+"__in_job_id"+grid_idx+"' name='"+job_id+"__in_job_id' class='ime_disabled' style='width:100%;'></div>");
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
						getAutoActJobList(this);
					}
				});
			}
			//*/
			
			initIme();
		});	
		
		$('#'+g_01.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			var grid = $('#'+g_01.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var aSelRow = new Array;
			aSelRow = $('#'+g_01.id).data('grid').getSelectedRows();
			if(g_01.udtIdx<0 && aSelRow.length>0){
				var order_ymd 	= getCellValue(g_01,aSelRow[0],'order_ymd');
				var job_id 		= getCellValue(g_01,aSelRow[0],'job_id');
				var ver_seq 	= getCellValue(g_01,aSelRow[0],'ver_seq');
				var run_cnt 	= getCellValue(g_01,aSelRow[0],'run_cnt');
				var job_gb 		= getCellValue(g_01,aSelRow[0],'job_gb');
				
				var cmd_node 	= getCellValue(g_01,aSelRow[0],'cmd_node');
				
				var job_status 	= getCellValue(g_01,aSelRow[0],'job_status');
				var hold_yn 	= getCellValue(g_01,aSelRow[0],'hold_yn');
				var confirm_yn 	= getCellValue(g_01,aSelRow[0],'confirm_yn');
				
// 				var user_cd = getCellValue(g_01,aSelRow[0],'user_cd');
// 				var user_cd_1 = getCellValue(g_01,aSelRow[0],'user_cd_1');
// 				var user_cd_2 = getCellValue(g_01,aSelRow[0],'user_cd_2');
// 				var user_cd_3 = getCellValue(g_01,aSelRow[0],'user_cd_3');
// 				var job_work_user_cd = getCellValue(g_01,aSelRow[0],'job_work_user_cd');
// 				var job_work_user_cd_1 = getCellValue(g_01,aSelRow[0],'job_work_user_cd_1');
// 				var job_work_user_cd_2 = getCellValue(g_01,aSelRow[0],'job_work_user_cd_2');
// 				var job_work_user_cd_3 = getCellValue(g_01,aSelRow[0],'job_work_user_cd_3');

				var group_cd = getCellValue(g_01,aSelRow[0],'group_cd');
				
				$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					top.popJobFileout(job_id,order_ymd,run_cnt,cmd_node,getCellValue(g_01,aSelRow[0],'cmd_path'),getCellValue(g_01,aSelRow[0],'cmd'));
				});
				
				<%
// 					if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 && '"+SS_USER_CD+"'!=job_work_user_cd && '"+SS_USER_CD+"'!=job_work_user_cd_1 && '"+SS_USER_CD+"'!=job_work_user_cd_2 && '"+SS_USER_CD+"'!=job_work_user_cd_3 ) $('#contextMenu_01_02').addClass('ui-state-disabled').unbind('click');");
					if( !"99".equals(SS_USER_GB) ) out.println("if( '"+SS_GROUP_CD+"'!=group_cd ) $('#contextMenu_01_02').addClass('ui-state-disabled').unbind('click');");
				%>
				
				$('#contextMenu_01_03').removeClass('ui-state-disabled').unbind('click').click(function(){
					top.popActJobLog(order_ymd,job_id);
				});
				$('#contextMenu_01_04').removeClass('ui-state-disabled').unbind('click').click(function(){
					top.popActJobHis(job_id);
				});
				$('#contextMenu_01_05').removeClass('ui-state-disabled').unbind('click').click(function(){
					top.popActJobSysout(order_ymd,job_id,run_cnt,job_gb,cmd_node);
				});
				
				//act
				var bChk = true;
				$('#contextMenu_01_11,#contextMenu_01_12,#contextMenu_01_13,#contextMenu_01_14,#contextMenu_01_15,#contextMenu_01_16,#contextMenu_01_17,#contextMenu_01_18,#contextMenu_01_19').addClass('ui-state-disabled').unbind('click');
				<%
// 					if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 && '"+SS_USER_CD+"'!=job_work_user_cd && '"+SS_USER_CD+"'!=job_work_user_cd_1 && '"+SS_USER_CD+"'!=job_work_user_cd_2 && '"+SS_USER_CD+"'!=job_work_user_cd_3 ) bChk = false;");
					//if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 ) bChk = false;");
					if( !"99".equals(SS_USER_GB) ) out.println("if( '"+SS_GROUP_CD+"'!=group_cd ) bChk = false;");
				%>
				if(job_status == '99') bChk = false;
				
				if(bChk){
						
					if(confirm_yn=='Y'){
						$('#contextMenu_01_11').removeClass('ui-state-disabled').unbind('click').click(function(){
							$('#hid_inputs').empty();
							$('#hid_inputs').append("<input type='text' name='order_ymd' value='"+order_ymd+"' />");
							$('#hid_inputs').append("<input type='text' name='job_id' value='"+job_id+"' />");
							
							if(confirm('[Confirm] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_confirm');
						});
					}
					if(hold_yn!='Y' ){
						$('#contextMenu_01_12').removeClass('ui-state-disabled').unbind('click').click(function(){
							$('#hid_inputs').empty();
							$('#hid_inputs').append("<input type='text' name='order_ymd' value='"+order_ymd+"' />");
							$('#hid_inputs').append("<input type='text' name='job_id' value='"+job_id+"' />");
							
							if(confirm('[Hold] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_hold');
						});
					}
					if(hold_yn=='Y' ){
						$('#contextMenu_01_13').removeClass('ui-state-disabled').unbind('click').click(function(){
							$('#hid_inputs').empty();
							$('#hid_inputs').append("<input type='text' name='order_ymd' value='"+order_ymd+"' />");
							$('#hid_inputs').append("<input type='text' name='job_id' value='"+job_id+"' />");
							
							if(confirm('[Free] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_free');
						});
					}
					if(hold_yn=='Y' && (job_status=="01"||job_status=="03") ){
						$('#contextMenu_01_15').removeClass('ui-state-disabled').unbind('click').click(function(){
							$('#hid_inputs').empty();
							$('#hid_inputs').append("<input type='text' name='order_ymd' value='"+order_ymd+"' />");
							$('#hid_inputs').append("<input type='text' name='job_id' value='"+job_id+"' />");
							
							if(confirm('[ForceOK] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_fok');
						});
					}
					if(hold_yn=='Y' && !(job_status=="RO"||job_status=="KL"||job_status=="SB"||job_status=="02") ){
						$('#contextMenu_01_14').removeClass('ui-state-disabled').unbind('click').click(function(){
							$('#hid_inputs').empty();
							$('#hid_inputs').append("<input type='text' name='order_ymd' value='"+order_ymd+"' />");
							$('#hid_inputs').append("<input type='text' name='job_id' value='"+job_id+"' />");
							
							if(confirm('[Delete] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_del');
						});
					}
					if(confirm_yn!='Y' && job_status=='01' ){
						$('#contextMenu_01_16').removeClass('ui-state-disabled').unbind('click').click(function(){
							$('#hid_inputs').empty();
							$('#hid_inputs').append("<input type='text' name='order_ymd' value='"+order_ymd+"' />");
							$('#hid_inputs').append("<input type='text' name='job_id' value='"+job_id+"' />");
							
							if(confirm('[ByPass] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_bypass');
						});
					}
					if(job_status=='03'||job_status=='04' ){
						$('#contextMenu_01_17').removeClass('ui-state-disabled').unbind('click').click(function(){
							$('#hid_inputs').empty();
							$('#hid_inputs').append("<input type='text' name='order_ymd' value='"+order_ymd+"' />");
							$('#hid_inputs').append("<input type='text' name='job_id' value='"+job_id+"' />");
							
							if(confirm('[ReRun] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_rerun');
						});
					}
					if(job_status=='SB'||job_status=='02' ){
						$('#contextMenu_01_18').removeClass('ui-state-disabled').unbind('click').click(function(){
							$('#hid_inputs').empty();
							$('#hid_inputs').append("<input type='text' name='order_ymd' value='"+order_ymd+"' />");
							$('#hid_inputs').append("<input type='text' name='job_id' value='"+job_id+"' />");
							
							if(confirm('[Kill] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_kill');
						});
						$('#contextMenu_01_19').removeClass('ui-state-disabled').unbind('click').click(function(){
							$('#hid_inputs').empty();
							$('#hid_inputs').append("<input type='text' name='order_ymd' value='"+order_ymd+"' />");
							$('#hid_inputs').append("<input type='text' name='job_id' value='"+job_id+"' />");
							
							if(confirm('[RunOK] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_rok');
						});
					}
				}
				
			}else{
				$('#contextMenu_01_02,#contextMenu_01_03,#contextMenu_01_04,#contextMenu_01_05').addClass('ui-state-disabled').unbind('click');
				
				$('#contextMenu_01_11,#contextMenu_01_12,#contextMenu_01_13,#contextMenu_01_14,#contextMenu_01_15,#contextMenu_01_16,#contextMenu_01_17,#contextMenu_01_18,#contextMenu_01_19').addClass('ui-state-disabled').unbind('click');
				
			}
			
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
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
			
			g_03.grid_idx++;
			
			var row = {
					in_job_id:"<div class='gridInput_area' ><input type='text' id='"+job_id+"__in_job_id"+g_03.grid_idx+"' name='"+job_id+"__in_job_id' class='ime_disabled' style='width:100%;'></div>"
					,in_opt_nm:"<div class='gridInput_area' ><select name='"+job_id+"__in_opt' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.IN_OPT").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.IN_OPT."+aGb[i])+"</option>");}%></select></div>"
					,in_ret_nm:"<div class='gridInput_area' ><select name='"+job_id+"__in_ret' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.IN_RET").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.IN_RET."+aGb[i])+"</option>");}%></select></div>"
					,grid_idx:g_03.grid_idx
			};
			
			addGridRow(g_03,row);
			
			$('#'+job_id+'__in_job_id'+g_03.grid_idx).unbind('keypress').keypress(function(e){
				if(e.keyCode==13 && trim($(this).val())!=''){
					getAutoActJobList(this);
				}
			});
			
			initIme();
		});
		$('#icon_03_del').button({icons:{primary:'ui-icon-minus'},text:false}).click(function(e){
			var job_id=$('#t_02').data('job_id');
			
			var grid_idxs = [];
			var aSelRow = $('#'+g_03.id).data('grid').getSelectedRows();
			for(var i=0;i<aSelRow.length;i++){
				grid_idxs.push(getCellValue(g_03,aSelRow[i],'grid_idx'));
			}
			for(var i=0;i<grid_idxs.length;i++){
				delGridRowNoInvGridIdx(g_03,grid_idxs[i]);
			}
			
		});
		
		$( "#btn_udt" ).button().unbind('click').click(function(){
			
			if($("[name='job_id']:enabled").length<1){
				try{viewProgBar(false);}catch(e){}
				alert("<%=CommonUtil.getMessage("ERROR.16") %>");
				return false;
			}
			
			var bErr = false;
			$("[name='job_id']:enabled").each(function(i){
				
				if("CHK_C"==g_01.job_kind || "CHK_N"==g_01.job_kind || "CHK_L"==g_01.job_kind){
					if($("[name='in_job_id']:enabled").length>0){
						alert("해당 카테고리의 작업은 선행작업을 입력할수 없습니다.");
						bErr = true;
						return false;
					}
				}
				
				/*
				if("CHK_C"==g_01.job_kind){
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
				
				if("CHK_N"==g_01.job_kind || "CHK_L"==g_01.job_kind){
					if( isNullInput($("[name='sched_time_h']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시작시간]","") %>') ){
						bErr = true;
						return false;
					}
				}
				
				//if( isNullInput($("[name='cmd_node']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[작업서버]","") %>') ){
				//	bErr = true;
				//	return false;
				//}
				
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
			});
			
			if(!bErr){
				goPrc('udt');
			}else{
				try{viewProgBar(false);}catch(e){}
			}
		});
		
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			var aSelRow = new Array;
			aSelRow = $('#'+g_01.id).data('grid').getSelectedRows();
			g_01.selectedIdx = -1;
			setGridSelectedRow(g_01,aSelRow[0]);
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
			
			let cellVal = '';
			if($(this).val() == 'C') {
				cellVal	= "<div class='gridInput_area' >";
				cellVal	+= "<select id='"+job_id+"in_data_center"+this_idx+"' name='__in_data_center' style='width:30%;' class='cl_ins'>";
				cellVal += "<option value=''>--</option>";
				cellVal += "<%aGb = CommonUtil.getMessage("CTM.DATA_CENTER").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("CTM.DATA_CENTER.NM").split(",")[i]+"</option>");}%>";
				cellVal += "</select>";
				cellVal += "<input type='text' id='"+job_id+"in_job_ctm"+this_idx+"' name='__in_job_ctm' class='ime_disabled_u' style='width:70%;'>";
				cellVal += "<input type='hidden' id='"+job_id+"in_job_id"+this_idx+"' name='"+job_id+"in_job_id'>";
				cellVal += "</div>";
			} else {
				cellVal = "<div class='gridInput_area' >";
				cellVal += "<input type='text' id='"+job_id+"in_job_id"+this_idx+"' name='"+job_id+"in_job_id' class='ime_disabled_u' style='width:100%;'>";
				cellVal += "</div>";
			}
			
			if(job_id == '') {
				setCellValue(g_03_ins,this_idx-1,'in_job_id_nm', cellVal);
				setCellValueRowEnd(g_03_ins,this_idx-1);
// 				$('#in_opt'+this_idx).val(in_opt);
// 				$('#in_ret'+this_idx).val(in_ret);
			} else {
				setCellValue(g_03,this_idx-1,'in_job_id_nm', cellVal);
				setCellValueRowEnd(g_03,this_idx-1);
			}
			$('#'+job_id+'in_opt'+this_idx).val(in_opt);
			$('#'+job_id+'in_ret'+this_idx).val(in_ret);
			
			initIme();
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
		
		getActJobList();
	});
	
	function clearModify(){
		var idx = g_01.udtIdx;
		if(idx>-1){
			g_01.rows[idx] = $.extend(true,{},g_01.udt_row_org);
			setGridRow(g_01,idx,g_01.rows[idx]);
			
			g_01.udtIdx = -1;
			g_01.udt_row_org = {};
			
		}
		
		$('#icon_03_del,#icon_03_add').hide();//lk_udt
		$( "#btn_cancel,#btn_udt" ).hide();
		
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c1201_p&win_gb=M&flag="+flag; 
		f.submit();
	}
	
	function goJobAct(flag){
		
		var f = document.f_2;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c1201_act&win_gb=M&flag="+flag; 
		f.submit();
	}
	
	function initG03(){
		g_03.rows.length = 0;
		g_03.grid_idx = 0;
		clearGridSelected(g_03);
		setGridRows(g_03);
	}
	
	function viewG03(job_id){
		
		initG03();
		var g_rows = $('#ly_g_03').data('g_rows'+job_id);
		copyArrObjs(g_rows,g_03.rows);
		for(var i=0;i<g_03.rows.length;i++){
			g_03.grid_idx++;
			g_03.rows[i].grid_idx = g_03.grid_idx;
		} 
		setGridRows(g_03);
		$('#g_03').show();
	}
	
	function initG01(){
		aJob.length = 0;
		g_01.rows.length = 0;
		g_01.grid_idx = 0;
		g_01.udt_row_org = {};
		g_01.udtIdx = -1;
		clearGridSelected(g_01);
		setGridRows(g_01);
		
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
	
	function getUdtActJob(job_id){
		getActJob('udt',job_id);
	}

	function getActActJob(job_id){
		getActJob('act',job_id);
	}
	
	var aJob = [];
	function getActJobList(){
		try{viewProgBar(true);}catch(e){}
		
		initG01();
		initG03();
		
		$('#g_03').hide();
		
		var s_job_ids = $('#s_job_ids').val();
		if(s_job_ids != ''){
			var aTmp = s_job_ids.split('\n');
			for(var i=0;i<aTmp.length;i++){
				var job_id = aTmp[i].trim();
				if(job_id!=''){
					aJob.push(job_id);
				}
			}
		}
		
		if(aJob.length>0){
			getActJob('init',aJob[0]);
		}else{
			try{viewProgBar(false);}catch(e){}
		}
	}
	
	function getActJob(gb,job_id){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobList&job_id='+job_id;
		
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
							delSearchJob(job_id);
							
							if('init'==gb){
								aJob.splice(aJob.indexOf(job_id),1);
								if(aJob.length>0){
									getActJob(gb,aJob[0]);
									return false;
								}
							}
							
							try{viewProgBar(false);}catch(e){}
							
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
							var jObj = rowsObj[0];
							
							if('udt'==gb){
								var idx = g_01.udtIdx;
								jObj.grid_idx = g_01.rows[idx].grid_idx;
								
								setGridRow(g_01,idx,jObj);
								g_01.udtIdx = -1;
								g_01.udt_row_org = {};
								
								$('#icon_03_del,#icon_03_add').hide();//lk_udt
								$( "#btn_cancel,#btn_udt" ).hide();
								
							}else if('act'==gb){
								var idx = g_01.selectedIdx;
								jObj.grid_idx = g_01.rows[idx].grid_idx;
								
								setGridRow(g_01,idx,jObj);
							}else{
								jObj.grid_idx = ++g_01.grid_idx;
								addGridRow(g_01,jObj);
							}
							
							getActJobLkList(gb,job_id);
						}
						
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getActJobLkList(gb,job_id){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobLkList&s_job_id='+job_id;
		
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
						
						$('#ly_g_03').data('g_rows'+job_id,rowsObj);
					});
					
					if('udt'==gb){
						viewG03(job_id);
					}else{
						setGridScrollRowToTop(g_01,$('#'+g_01.id).data('dataView').getLength()-1);
					}
					
					if('init'==gb){
						aJob.splice(aJob.indexOf(job_id),1);
						if(aJob.length>0){
							getActJob(gb,aJob[0]);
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
	
	function insBind(obj){
		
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
	

	function getAutoActJobList(obj){
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobList&s_del_yn=N&s_order_ymd=<%=s_order_ymd %>&s_job_work='+job_work+'&sl_job_id='+encodeURIComponent($(obj).val())+'&s_job_kind='+g_01.job_kind+'&s_job_work='+g_01.job_work;
		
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
	}
</script>

