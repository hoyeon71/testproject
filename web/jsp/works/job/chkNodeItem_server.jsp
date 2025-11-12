<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	
	String aGb[] = null;
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_svr_cg = CommonUtil.isNull(paramMap.get("s_svr_cg"));
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String s_svr_grp_s = CommonUtil.isNull(paramMap.get("s_svr_grp_s"));
	
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"),curOrderYmd);
	
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	
	CommonBean nodebean = CommonUtil.getCustomCodeDetail("CMD_NODE",s_cmd_node);
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;' colspan='3'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_job_kind' name='s_job_kind' value='<%=s_job_kind %>' />
					<input type='hidden' id='s_svr_cg' name='s_svr_cg' value='<%=s_svr_cg %>' />
					<input type='hidden' id='s_svr_grp' name='s_svr_grp' value='<%=s_svr_grp %>' />
					<input type='hidden' id='s_svr_grp_s' name='s_svr_grp_s' value='<%=s_svr_grp_s %>' />
					
					<input type='hidden' id='s_newday_h' name='s_newday_h' value='<%=new_day_h %>' />
					<input type='hidden' id='s_cmd_node' name='s_cmd_node' value='<%=s_cmd_node %>' />
					
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=nodebean.getC_cd() %></span>
					</div>
				</form>	
			</h4>
		</td>
	</tr>
	<tr >
		<td style='vertical-align:top;'>

<table class='sub_table'  style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<div id='t_sysout' class='title_area' >
					
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_r_out' style='vertical-align:top;' >
			<textarea id='r_out' wrap='off' class='ime_readonly' ></textarea>
		</td>
	</tr>
</table>		
		
		</td>
		<td style='vertical-align:top;width:2px;' >
			
		</td>
		<td style='vertical-align:top;width:450px;' >

<table class='sub_table' style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
					점검항목
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<div id='hid_inputs' style='display:none;'></div>
				
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
</table>		
		
		</td>
	</tr>
	<tr style='height:70px;'>
		<td id='ly_g_01' style='vertical-align:top;' colspan='3'>
			<form id="f_2" name="f_2" method="post" onsubmit="return false;" >
				<input type='hidden' name='order_ymd' />
				<input type='hidden' name='job_id' />
				<input type='hidden' name='ver_seq' />
				<input type='hidden' name='run_cnt' />
				
				<input type='hidden' name='chk_yn' />
				<input type='hidden' name='chk_content' />
				
				<div id="g_01" class="ui-widget-header ui-corner-all"  ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;' colspan='3'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					
					<span id='btn_udt' style='display:none;' >저장</span>
				</div>
			</h4>
		</td>
	</tr>
</table>


<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<!-- li id='contextMenu_01_02' ><a href="#">Selected : 작업정보/편집</a></li-->
	<li id='contextMenu_01_02' ><a href="#">Selected : 작업정보</a></li>
	<li id='contextMenu_01_03' ><a href="#">Selected : 작업 [Log]</a></li>
	<li id='contextMenu_01_05' ><a href="#">Selected : 작업 [Sysout]</a></li>
	<li id='contextMenu_01_04' ><a href="#">Selected : 작업 [History]</a></li>
</ul>

<script>
	var t_sysout = '작업을 선택하세요.';
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellNoneFormatter,field:'sched_time',id:'sched_time',name:'시작시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		//,{formatter:gridCellNoneFormatter,field:'sched_time_to',id:'sched_time_to',name:'시작제한시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'chk_yn',id:'chk_yn',name:'점검',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'job_nm',id:'job_nm',name:'작업명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
// 	   		,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'담당자',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'group_nm',id:'group_nm',name:'그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_gb',id:'job_gb',name:'job_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'run_cnt',id:'run_cnt',name:'run_cnt',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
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
	   		
	   		,{formatter:gridCellNoneFormatter,field:'job_status',id:'job_status',name:'job_status',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_status_nm_c',id:'job_status_nm_c',name:'job_status_nm_c',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'end_date',id:'end_date',name:'end_date',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'chk_content',id:'chk_content',chk_content:'chk_yn',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'udt_date',id:'udt_date',name:'udt_date',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'udt_user_nm',id:'udt_user_nm',name:'udt_user_nm',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'sysout',id:'sysout',name:'sysout',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
		,selectedIdx:-1
	};
	
	var g_01 = {
			id : "g_01"
			,colModel:[
				
		   		{formatter:gridCellNoneFormatter,field:'job_status_nm_c',id:'job_status_nm_c',name:'상태',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   			,{formatter:gridCellNoneFormatter,field:'end_date',id:'end_date',name:'점검일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'chk_content',id:'chk_content',name:'점검내용',width:400,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   		,{formatter:gridCellNoneFormatter,field:'chk_yn',id:'chk_yn',name:'점검',width:60,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   			,{formatter:gridCellNoneFormatter,field:'udt_user_nm',id:'udt_user_nm',name:'점검자',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   		,{formatter:gridCellNoneFormatter,field:'udt_date',id:'udt_date',name:'변경일시',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'job_status',id:'job_status',name:'job_status',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		
		   	]
			,rows:[]
		};
	
	$(document).ready(function(){
		viewGrid_1(gridObj,'ly_'+gridObj.id);
		setGridOptions(gridObj,{multiSelect:false});
		
		viewGrid_1(g_01,'ly_'+g_01.id);
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "기준일 : <input type='text' id='s_order_ymd' name='s_order_ymd' style='width:70px;' value='<%=s_order_ymd %>'  />"
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		$("#s_order_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','<%=curOrderYmd %>');
		});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			var job_id = '';
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				job_id = getCellValue(gridObj,aSelRow[0],'job_id');	
			}
			
			getChkNodeItemList(job_id);
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		
		$('#'+gridObj.id).data('grid').onSelectedRowsChanged.subscribe(function (e, args) {
			var order_ymd='';
			var job_id='';
			var ver_seq='';
			var run_cnt='';
			var cmd_node='';
			var job_gb='';
			
			var max_cnt='0';
			var read_gb='T';
			
			var user_cd = '';
			var user_cd_1 = '';
			var user_cd_2 = '';
			var user_cd_3 = '';
			var cmd_node_user_cd = '';
			
			var job_work_user_cd = '';
			var job_work_user_cd_1 = '';
			var job_work_user_cd_2 = '';
			var job_work_user_cd_3 = '';
			
			var job_nm='';
			var job_status = '';
			var job_status_nm_c = '';
			var end_date = '';
			var chk_yn = '';
			var chk_content = '';
			var udt_date = '';
			var udt_user_nm = '';
			
			var sysout = '';
			
			var group_nm = '';
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				for(var i=0;i<aSelRow.length;i++){
					if(gridObj.selectedIdx==aSelRow[i]) return false;
					
					gridObj.selectedIdx = aSelRow[i];
					
					order_ymd = getCellValue(gridObj,aSelRow[i],'order_ymd');
					job_id = getCellValue(gridObj,aSelRow[i],'job_id');
					ver_seq = getCellValue(gridObj,aSelRow[i],'ver_seq');
					run_cnt = getCellValue(gridObj,aSelRow[i],'run_cnt');
					cmd_node = getCellValue(gridObj,aSelRow[i],'cmd_node');
					job_gb = getCellValue(gridObj,aSelRow[i],'job_gb');
					
// 					user_cd = getCellValue(gridObj,aSelRow[i],'user_cd');
// 					user_cd_1 = getCellValue(gridObj,aSelRow[i],'user_cd_1');
// 					user_cd_2 = getCellValue(gridObj,aSelRow[i],'user_cd_2');
// 					user_cd_3 = getCellValue(gridObj,aSelRow[i],'user_cd_3');
					cmd_node_user_cd = getCellValue(gridObj,aSelRow[i],'cmd_node_user_cd');
					
// 					job_work_user_cd = getCellValue(gridObj,aSelRow[i],'job_work_user_cd');
// 					job_work_user_cd_1 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_1');
// 					job_work_user_cd_2 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_2');
// 					job_work_user_cd_3 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_3');
					
					group_nm = getCellValue(gridObj,aSelRow[i],'group_nm');
					
					job_nm = getCellValue(gridObj,aSelRow[i],'job_nm');
					job_status = getCellValue(gridObj,aSelRow[i],'job_status');
					job_status_nm_c = getCellValue(gridObj,aSelRow[i],'job_status_nm_c');
					end_date = getCellValue(gridObj,aSelRow[i],'end_date');
					chk_yn = getCellValue(gridObj,aSelRow[i],'chk_yn');
					chk_content = getCellValue(gridObj,aSelRow[i],'chk_content');
					udt_date = getCellValue(gridObj,aSelRow[i],'udt_date');
					udt_user_nm = getCellValue(gridObj,aSelRow[i],'udt_user_nm');
					
					sysout = getCellValue(gridObj,aSelRow[i],'sysout');
					
					break;
				}
				
				$('#hid_inputs').empty();
				$('#hid_inputs').append("<input type='text' name='s_order_ymd' value='"+order_ymd+"' />");
				$('#hid_inputs').append("<input type='text' name='s_job_id' value='"+job_id+"' />");
				$('#hid_inputs').append("<input type='text' name='s_run_cnt' value='"+run_cnt+"' />");
				$('#hid_inputs').append("<input type='text' name='s_cmd_node' value='"+cmd_node+"' />");
				$('#hid_inputs').append("<input type='text' name='s_job_gb' value='"+job_gb+"' />");
				$('#hid_inputs').append("<input type='text' name='s_max_cnt' value='"+max_cnt+"' />");
				$('#hid_inputs').append("<input type='text' name='s_read_gb' value='"+read_gb+"' />");
				
				$('#t_sysout').html(''+job_id+' - '+job_nm);
				
				g_01.rows = [{grid_idx:0
					,job_status:job_status
					,job_status_nm_c:job_status_nm_c
					,end_date:end_date
					,chk_yn:chk_yn
					,chk_content:chk_content
					,udt_date:udt_date
					,udt_user_nm:udt_user_nm
				}];
				setGridRows(g_01);
				$('#btn_udt').hide();
				$('#r_out').val('');
				
				if(job_status!='03' && job_status!='04') return false;
				//getActJobSysout();
				$('#r_out').val(sysout);
				
				<%
// 				if(!"99".equals(SS_USER_GB) && !"98".equals(SS_USER_GB) ) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 && '"+SS_USER_CD+"'!=job_work_user_cd && '"+SS_USER_CD+"'!=job_work_user_cd_1 && '"+SS_USER_CD+"'!=job_work_user_cd_2 && '"+SS_USER_CD+"'!=job_work_user_cd_3 ) return false;");
				if(!"99".equals(SS_USER_GB) && !"98".equals(SS_USER_GB) ) out.println("if( '"+SS_GROUP_CD+"'!=group_cd ) return false;");
				%>
				
				setCellValue(g_01,0,'chk_yn',"<div class='gridInput_area' ><select id='chk_yn0' style='width:100%;'><option value='N'>N</option><option value='Y'>Y</option></select></div>");
				setCellValue(g_01,0,'chk_content',"<div class='gridInput_area' ><input type='text' id='chk_content0' style='width:100%;'></div>");
				setCellValueRowEnd(g_01,0);
				
				setSelectedValue(document.getElementById('chk_yn0'),chk_yn);
				$('#chk_content0').val(chk_content);
				
				$( "#btn_udt" ).show().button().unbind('click').click(function(){
					$("#f_2 [name='order_ymd']").val(order_ymd);
					$("#f_2 [name='job_id']").val(job_id);
					$("#f_2 [name='ver_seq']").val(ver_seq);
					$("#f_2 [name='run_cnt']").val(run_cnt);
					
					$("#f_2 [name='chk_yn']").val($('#chk_yn0').val());
					$("#f_2 [name='chk_content']").val($('#chk_content0').val());
					
					var f = document.f_2;
					
					try{viewProgBar(true);}catch(e){}
					f.target = prcFrameId;
					f.action = "<%=sContextPath %>/works.do?c=c1701_p&flag=udt"; 
					f.submit();
				});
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
			
			$('#f_tmp',top.document).empty();
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				var order_ymd = getCellValue(gridObj,aSelRow[0],'order_ymd');
				var job_id = getCellValue(gridObj,aSelRow[0],'job_id');
				var ver_seq = getCellValue(gridObj,aSelRow[0],'ver_seq');
				var run_cnt = getCellValue(gridObj,aSelRow[0],'run_cnt');
				var job_gb = getCellValue(gridObj,aSelRow[0],'job_gb');
				var cmd_node = getCellValue(gridObj,aSelRow[0],'cmd_node');
				
				$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					$('#f_tmp',top.document).empty();
					$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd' style='display:none;' />");
					$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
					
					$('#s_order_ymd',top.document).val(order_ymd);
					$('#s_job_ids',top.document).val(job_id);
					
					top.popActJobM();
				});
				$('#contextMenu_01_03').removeClass('ui-state-disabled').unbind('click').click(function(){
					top.popActJobLog(order_ymd,job_id);
				});
				$('#contextMenu_01_04').removeClass('ui-state-disabled').unbind('click').click(function(){
					top.popActJobHis(job_id);
				});
				$('#contextMenu_01_05').removeClass('ui-state-disabled').unbind('click').click(function(){
					top.popActJobSysout(order_ymd,job_id,run_cnt,job_gb,cmd_node);
				});
				
				$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
			}
			
		});
		
		getChkNodeItemList();
		
		var resizeBody = function(){
			$('#r_out').height(0).width(0);
			setTimeout(function(){
				$('#r_out').height($('#ly_r_out').height()-24).width($('#ly_r_out').width()-22);
				$('#r_out').css({padding:'10px'});
			}, 350);
		};
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();
		
		
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function getChkNodeItemList(job_id){
		$('#t_sysout').html(t_sysout);
		clearGridSelected(gridObj);
		g_01.rows = [];
		setGridRows(g_01);
		$('#r_out').val('');
		$('#btn_udt').hide();
		
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=chkNodeItemList';
		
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
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						
						if(job_id!=null){
							var len = $('#'+gridObj.id).data('dataView').getLength();
							for(var i=0;i<len;i++){
								if(job_id==getCellValue(gridObj,i,'job_id')){
									setGridSelectedRow(gridObj,i);
									break;
								}
							}
						}
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getActJobSysout(){
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobSysout&view_gb=O';
		
		var xhr = new XHRHandler( url, f_1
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
						
						items.find('item').each(function(i){
							var r_out = $(this).find('r_out').text();
							
							$('#r_out').val(r_out);
						});
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>

