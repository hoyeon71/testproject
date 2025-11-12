<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String auto_reload = CommonUtil.isNull(paramMap.get("auto_reload"));
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	
	String s_job_kind = "CHK_C";
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	
	String sl_cmd_node_1 = CommonUtil.isNull(paramMap.get("sl_cmd_node_1"));
	
	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
	String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
	String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
	String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
	String sl_job_nm = CommonUtil.isNull(paramMap.get("sl_job_nm"));
	
	String s_user_nm = CommonUtil.isNull(paramMap.get("s_user_nm"));
	
	//시스템구분 목록
	List<CommonBean> systemMenuList = (List)request.getAttribute("systemMenuList");
	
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
		
// 		if(s_svr_grp.equals(system_gb_id)) s_svr_grp_nm = system_gb_nm;
	}
	
	String[] sGN = system_gb_nm_array.split(",");
	String[] aGrp = system_gb_id_array.split(",");  // (servlet.xml → DB)
	
%>

<style>

</style>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td colspan='3' style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_job_kind' name='s_job_kind' value='<%=s_job_kind %>' />
					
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
							
							<div style='float:left;padding-top:3px;width:70px;'>작업서버</div>
								<input type='text' id='sl_cmd_node_1' name='sl_cmd_node_1' value='<%=sl_cmd_node_1 %>' style='width:160px;' />
							<div style='clear:both;' />
							<%-- 
							<div style='float:left;padding-top:3px;width:70px;'>담당자(%)</div>
								<input type='text' id='s_user_nm' name='s_user_nm' value='<%=s_user_nm %>' style='width:160px;' />
							<div style='clear:both;' />
							 --%>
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
					
					<div id='t_title' class='title_area' >
						<%=CommonUtil.getMessage("CATEGORY.GB.15.GB.1510") %>
					</div>
				</form>
				<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
					<div id='hid_inputs' style='display:none;'></div>
				</form>
			</h4>
		</td>
	</tr>
	<tr>
		<td style='vertical-align:top;width:800px;' >

		<table class='sub_table'  style='width:100%;border:none;'>
			<tr>
				<td id='ly_g_1' style='vertical-align:top;' >
					<div id="g_1" class="ui-widget-header ui-corner-all" ></div>
				</td>
			</tr>
			<tr style='height:10px;'>
				<td style='vertical-align:top;'>
					<h4  class="ui-widget-header ui-corner-all" >
						<div align='right' class='btn_area_s' >
							<div id='ly_total_cnt_1' style='padding-top:5px;float:left;'></div>
							
							<span id='btn_order' >비교실행</span>
						</div>
					</h4>
				</td>
			</tr>	
		</table>		
		
		</td>
		<td style='vertical-align:top;width:1px;' ></td>
		<td style='vertical-align:top;' >

<table class='sub_table' style='width:100%;border:none;'>
	<tr>
		<td id='ly_g_2' style='vertical-align:top;' >
			<div id="g_2" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<div id='ly_total_cnt_2' style='padding-top:5px;float:left;'></div>
					
				</div>
			</h4>
		</td>
	</tr>	
</table>		
		
		</td>
	</tr>
</table>

<script>
	function gridCellCustomFormatter_1(row,cell,value,columnDef,dataContext){
		var ret = '';
		var doc_cd = getCellValue(gridObj_1,row,'doc_cd');
		if(columnDef.id=='doc_state_nm'){
			<%if("99".equals(SS_USER_GB)){%>
			ret = "<a href='#' onclick=\"popDocView('AA','<%=sContextPath %>','"+doc_cd+"', '<%=SS_USER_CD %>');\" />"+value+"</a>";
			<%}else{%>
			ret = "<a href='#' onclick=\"popDocView('V','<%=sContextPath %>','"+doc_cd+"', '');\" />"+value+"</a>";
			<%}%>
		}
		return ret;
	}
	var gridObj_1 = {
		id : "g_1"
		,colModel:[
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter_1,field:'doc_state_nm',id:'doc_state_nm',name:'결재',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'job_nm',id:'job_nm',name:'작업명',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'서버',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node_2',id:'cmd_node_2',name:'비교서버',width:200,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd_1',id:'user_cd_1',name:'user_cd_1',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd_2',id:'user_cd_2',name:'user_cd_2',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd_3',id:'user_cd_3',name:'user_cd_3',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node_user_cd',id:'cmd_node_user_cd',name:'cmd_node_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'job_work',id:'job_work',name:'job_work',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd',id:'job_work_user_cd',name:'job_work_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_1',id:'job_work_user_cd_1',name:'job_work_user_cd_1',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_2',id:'job_work_user_cd_2',name:'job_work_user_cd_2',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_3',id:'job_work_user_cd_3',name:'job_work_user_cd_3',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'doc_cd',id:'doc_cd',name:'doc_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'doc_state',id:'doc_state',name:'doc_state',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
	};
	
	function gridCellCustomFormatter_2(row,cell,value,columnDef,dataContext){
		var ret = value;
		var order_ymd	= getCellValue(gridObj_2,row,'order_ymd');
		var job_id		= getCellValue(gridObj_2,row,'job_id');
		var job_gb		= getCellValue(gridObj_2,row,'job_gb');
		var cmd_node_1	= getCellValue(gridObj_2,row,'cmd_node_1');
		
		var job_status_1 = getCellValue(gridObj_2,row,'job_status_1');
		var job_status_2 = getCellValue(gridObj_2,row,'job_status_2');
		
		if( columnDef.id=='compare_diff' ) {
			
			var obj = $("#g_2").data('gridObj');
			var cmd			= obj.rows[row].cmd;
			var cmd_nodes	= getCellValue(gridObj_2,row,'cmd_nodes');
// 			ret = "<a href='#' onclick=\"top.popActJobCompare('"+order_ymd+"','"+job_id+"','"+job_gb+"','"+cmd_node_1+"','"+cmd_node_2+"');\" />"+value+"</a>";
			ret = "<a href='#' onclick=\"top.popActJobCompareAll('"+order_ymd+"','"+job_id+"','"+job_gb+"','"+cmd_node_1+"','"+cmd_nodes+"','"+cmd+"');\" />"+value+"</a>";
		
		} else if( columnDef.id.indexOf('compare_diff_') > -1 && value != undefined ) {
			
			var cnt = columnDef.id.replace('compare_diff_', '');
			var cmd_node = getCellValue(gridObj_2,row,'cmd_node_' + cnt);
			ret = "<a href='#' onclick=\"top.popActJobCompare('"+order_ymd+"','"+job_id+"','"+job_gb+"','"+cmd_node_1+"','"+cmd_node+"','"+cnt+"');\" />"+value+"</a>";
		
		} else if( columnDef.id.indexOf('job_status_nm_c_') > -1 && (job_status_1=='03'||job_status_1=='04') && value != undefined ){
			
			var cnt = columnDef.id.replace('job_status_nm_c_', '');
			var cmd_node = getCellValue(gridObj_2,row,'cmd_node_' + cnt);
			ret = "<a href='#' onclick=\"top.popActJobSysout('"+order_ymd+"','"+job_id+"','"+cnt+"','"+job_gb+"','"+cmd_node+"','N');\" />"+value+"</a>";
		}
		
		return ret;
	}
	
	var gridObj_2 = {
		id : "g_2"
		,colModel:[
	   		{formatter:gridCellCustomFormatter_2,field:'compare_diff',id:'compare_diff',name:'총 비교결과',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'compare_date',id:'compare_date',name:'비교일시',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	  		,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node_1',id:'cmd_node_1',name:'서버',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter_2,field:'job_status_nm_c_1',id:'job_status_nm_c_1',name:'진행상태',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node_2',id:'cmd_node_2',name:'비교서버1',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter_2,field:'job_status_nm_c_2',id:'job_status_nm_c_2',name:'진행상태',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter_2,field:'compare_diff_2',id:'compare_diff_2',name:'비교결과1',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   			
	  		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	  		
	  		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'run_cnt',id:'run_cnt',name:'run_cnt',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_gb',id:'job_gb',name:'job_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_status',id:'job_status',name:'job_status',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_status_nm_c',id:'job_status_nm_c',name:'job_status_nm_c',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'job_status_1',id:'job_status_1',name:'job_status_1',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_status_2',id:'job_status_2',name:'job_status_2',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'compare_diff_yn',id:'compare_diff_yn',name:'compare_diff_yn',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
		,add_idx_s:8
		,add_idx_cnt:0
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
				getDefJobList();
			},parseInt(sec,10)*1000);
			
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-pause'} ).button('refresh');
		}else{
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-play'} ).button('refresh');
			
		}
	}
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		
		viewGrid_1(gridObj_1,'ly_'+gridObj_1.id,{enableColumnReorder:true},'AUTO');
		viewGrid_1(gridObj_2,'ly_'+gridObj_2.id,{enableColumnReorder:true},'AUTO');
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_r' title='Auto Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_title').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_title').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_title').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_grp' name='s_job_grp' style='width:120px;'></select>";
		icons += "</div>";
		$('#t_title').append(icons);
		setSelectedValue_1(document.getElementById('s_job_grp'),'<%=s_job_grp %>','<%=s_job_grp %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_work' name='s_job_work' style='width:200px;' ><option value=''>::업무그룹::</option></select>";
		icons += "</div>";
		$('#t_title').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_svr_grp' name='s_svr_grp' >";
		<%
// 		String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
		for(int i=0;i<aGrp.length;i++){
		%>
		icons += "<option value='<%=aGrp[i] %>' ><%=sGN[i] %></option>";	
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#t_title').append(icons);
		setSelectedValue(document.getElementById('s_svr_grp'),'<%=s_svr_grp %>');
		
		$("#s_svr_grp").unbind('change').change(function() {
			setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=JOB_WORK&s_c_etc_4=<%=s_job_kind %>&s_c_etc_5='+encodeURIComponent($(this).val())+'&f_opt='+encodeURIComponent('::업무그룹::') );
			$("#s_job_work").trigger('change');
		});
		$("#s_job_work").unbind('change').change(function() {
			setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_job_kind='+$('#s_job_kind').val()+'&s_svr_grp='+$('#s_svr_grp').val()+'&s_job_work='+encodeURIComponent($(this).val()),$('#s_job_grp').val() );
		});
		$("#s_svr_grp").trigger('change');
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getDefJobList();
		});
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
		}).contextmenu(function(e){
			
		});
		
		$('#'+gridObj_1.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj_1.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var job_id = getCellValue(gridObj_1,cell.row,'job_id');
			
			$('#f_tmp',top.document).empty();
			
			//$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
			//$('#s_job_ids',top.document).val(job_id);
			//top.popDefJobM('<%=s_job_kind %>','<%=CommonUtil.getMessage("JOB.KIND."+s_job_kind) %>','<%=s_svr_grp %>','<%=s_job_work %>');
			
			$('#f_tmp',top.document).append("<input type='hidden' id='s_job_id' name='s_job_id' />");
			$('#s_job_id',top.document).val(job_id);
			
			$('#f_tmp',top.document).append("<input type='hidden' id='s_job_kind' name='s_job_kind' />");
			$('#s_job_kind',top.document).val('<%=s_job_kind %>');
			top.popDefJobS();
			
		});	
		

		$('#'+gridObj_2.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj_2.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var order_ymd = getCellValue(gridObj_2,cell.row,'order_ymd');
			var job_id = getCellValue(gridObj_2,cell.row,'job_id');
			
			$('#f_tmp',top.document).empty();
			$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd'  />");
			$('#f_tmp',top.document).append("<input type='hidden' id='job_id' name='job_id'  />");
			
			$('#s_order_ymd',top.document).val(order_ymd);
			$('#job_id',top.document).val(job_id);
			
			$('#f_tmp',top.document).append("<input type='hidden' id='s_job_kind' name='s_job_kind' />");
			$('#s_job_kind',top.document).val('<%=s_job_kind %>');
			top.popActJobS();
			
		});	
		
		$( "#btn_order" ).button().unbind('click').click(function(){
			var aHtml = [];
			aSelRow = $('#'+gridObj_1.id).data('grid').getSelectedRows();
			for(var i=0;i<aSelRow.length;i++){
				var job_id				= getCellValue(gridObj_1,aSelRow[i],'job_id');
				var cmd_node			= getCellValue(gridObj_1,aSelRow[i],'cmd_node');
				var cmd_node_user_cd 	= getCellValue(gridObj_1,aSelRow[i],'cmd_node_user_cd');
				var group_cd 			= getCellValue(gridObj_1,aSelRow[i],'group_cd');
				<%
				if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_GROUP_CD+"'!=group_cd ) continue;");
				%>
				
				var doc_state = getCellValue(gridObj_1,aSelRow[i],'doc_state');
				<%
				if("Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.CHK_C")) && !"99".equals(SS_USER_GB)
					){
					out.println("if(doc_state!='02') continue;");
				}
				%>
				
				aHtml.push("<input type='text' name='job_id' value='"+job_id+"' />");
				aHtml.push("<input type='text' name='cmd_node' value='"+cmd_node+"' />");
			}
			$('#hid_inputs').html(aHtml.join(''));
			
			if(aHtml.length<1){
				alert('<%=CommonUtil.getMessage("ERROR.45") %>');
				return false;
			}
			
			if(confirm('선택된 작업중 권한이 있는 작업만 [Order] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) goPrc();
		});
		
		getDefJobList();
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrc(){
		
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c1510_p"; 
		f.submit();
	}
	
	var defJobs = [];
	function getDefJobList(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt_1').html('');
		
		defJobs.length=0;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobList';
		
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
					
					var cmd_node_cnt = 0;
					$(xmlDoc).find('doc').each(function(){
						
						var items = $(this).find('items');
						
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
						}
						
						$.each(rowsObj,function(idx,data){
							var cmd_node_2 = rowsObj[idx].cmd_node_2;
							var cmd_node_2_len  = cmd_node_2.split(",").length;
							if(cmd_node_cnt < cmd_node_2_len) {
								cmd_node_cnt = cmd_node_2_len;
							}
							
							defJobs.push(rowsObj[idx].job_id);
						});
						
						gridObj_1.rows = rowsObj;
						setGridRows(gridObj_1);
						$('#ly_total_cnt_1').html('[ TOTAL : '+toComma(items.attr('cnt'))+' ]');
						
					});
					
					if(cmd_node_cnt > 1){
						gridObj_2.colModel.splice(gridObj_2.add_idx_s, gridObj_2.add_idx_cnt);
						for(var i = 0; i < cmd_node_cnt-1; i++) {
							var num = i*3;
							gridObj_2.colModel.splice(gridObj_2.add_idx_s + num			, 0, {formatter:gridCellNoneFormatter,field:'cmd_node_' + (i + 3)*1,id:'cmd_node_' + (i + 3)*1,name:'비교서버' + ( i + 2)*1,width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter'});
							gridObj_2.colModel.splice(gridObj_2.add_idx_s + (num + 1)*1	, 0, {formatter:gridCellCustomFormatter_2,field:'job_status_nm_c_' + (i + 3)*1,id:'job_status_nm_c_' + (i + 3)*1,name:'진행상태',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'});
							gridObj_2.colModel.splice(gridObj_2.add_idx_s + (num + 2)*1	, 0, {formatter:gridCellCustomFormatter_2,field:'compare_diff_' + (i + 3)*1,id:'compare_diff_' + (i + 3)*1,name:'비교결과' + ( i + 2)*1,width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter'});
						}
						gridObj_2.add_idx_cnt = cmd_node_cnt*3;
						
						var grid = $('#'+gridObj_2.id).data('grid');
						grid.setColumns(gridObj_2.colModel);
					}
					
					getActJobList(cmd_node_cnt);
				}
		, null );
		
		xhr.sendRequest();
	}
	
	var mJobs = new Map();
	function getActJobList(cmd_node_cnt){
		$('#ly_total_cnt_2').html('');
		mJobs.clear();
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobList&s_del_yn=N';
		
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
						
						$.each(rowsObj,function(idx,data){
							var job_id = rowsObj[idx].job_id;
							var order_ymd = rowsObj[idx].order_ymd;
							
							if(defJobs.indexOf(job_id)<0) return true;
							
							rowsObj[idx]['cmd_nodes'] = rowsObj[idx].cmd_node_2;
							if(cmd_node_cnt > 1) {
								var cmd_node_2 = rowsObj[idx].cmd_node_2.split(",");
								for(var i = 0; i < cmd_node_2.length; i++) {
									rowsObj[idx]['cmd_node_' + (i + 2)*1] = cmd_node_2[i];
								}
							}
							
							var job = mJobs.get(job_id);
							if( job == undefined || ( job != undefined && job.order_ymd < rowsObj[idx].order_ymd) ) {
								mJobs.put(job_id,rowsObj[idx]);
							}
							
						});
						
						$('#ly_total_cnt_2').html('[ TOTAL : '+toComma(mJobs.size())+' ]');
						
					});
					
					getActJobHisList(1, cmd_node_cnt);
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getActJobHisList(rc, cmd_node_cnt){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobHisList&run_cnt='+rc;
		
		if(rc==2){
			$('#s_svr_grp').prop('disabled',true);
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
						}
						
						$.each(rowsObj,function(idx,data){
							var job_id = rowsObj[idx].job_id;
							
							var run_cnt = rowsObj[idx].run_cnt;
							var job_status = rowsObj[idx].job_status;
							var job_status_nm_c = rowsObj[idx].job_status_nm_c;
							
							if( mJobs.containsKey(job_id) && mJobs.get(job_id)['job_status_'+run_cnt] == undefined ){
								mJobs.get(job_id)['job_status_'+run_cnt] = job_status;
								mJobs.get(job_id)['job_status_nm_c_'+run_cnt] = job_status_nm_c;
							}
							
						});
						
					});
					
					if(cmd_node_cnt + 1 != rc){
						getActJobHisList(rc + 1, cmd_node_cnt);
					}else{
						gridObj_2.rows.length = 0;
						
						var keys = mJobs.keys();
						for(var i=0;i<keys.length;i++){
							var jObj = mJobs.get(keys[i]);
							
							var compare_date = jObj['compare_date'];
							var compare_diff_yn = jObj['compare_diff_yn'];
							
// 							왜 하는지 모르겠음
// 							var job_status = jObj['job_status'];
// 							var run_cnt = parseInt(jObj['run_cnt'],10);
// 							if(job_status=='01') run_cnt++;
							
// 							jObj['job_status_'+run_cnt] = jObj['job_status']; 
// 							jObj['job_status_nm_c_'+run_cnt] = jObj['job_status_nm_c'];
// 							왜 하는지 모르겠음
							
							if(compare_date!=''){
								if(compare_diff_yn.indexOf(",") > -1 ) {
									var compare_diff_yn_arr = compare_diff_yn.split(",");
									for(var j = 0; j < compare_diff_yn_arr.length; j++) {
										if(compare_diff_yn_arr[j]=='Y') jObj['compare_diff_' + (2 + j)*1] = "<img src='<%=sContextPath %>/imgs/icon_s/chk-12.png' style='margin-top:2px;' />";
										else jObj['compare_diff_' + (2 + j)*1] = "<img src='<%=sContextPath %>/imgs/icon_s/chk-04.png' style='margin-top:2px;' />";
									}
									if(compare_diff_yn_arr.includes("Y")) {
										compare_diff_yn = "Y";
									}
								}
								if(compare_diff_yn=='Y') jObj['compare_diff'] = "<img src='<%=sContextPath %>/imgs/icon_s/chk-12.png' style='margin-top:2px;' />";
								else jObj['compare_diff'] = "<img src='<%=sContextPath %>/imgs/icon_s/chk-04.png' style='margin-top:2px;' />";
							}
							gridObj_2.rows.push(jObj);
						}
						
						setGridRows(gridObj_2);
						//컬럼 자동 조정 기능 
						$('body').resizeAllColumns();
						try{viewProgBar(false);}catch(e){}
						autoReload();
					}
				}
		, null );
		
		if(rc==2){
			$('#s_svr_grp').prop('disabled',false);
		}
		
		xhr.sendRequest();
	}
</script>

