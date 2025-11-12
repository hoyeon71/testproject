<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	
	String aGb[] = null;
	
	String s_job_kind 	= CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_order_ymd 	= CommonUtil.isNull(paramMap.get("s_order_ymd"));
	String job_id 		= CommonUtil.isNull(paramMap.get("job_id"));
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_newday_h' name='s_newday_h' value='<%=CommonUtil.getCustomCodeSV("NEW_DAY_H") %>' />
	<input type='hidden' id='s_order_ymd' name='s_order_ymd' value='<%=s_order_ymd %>' />
	<input type='hidden' id='job_id' name='job_id' value='<%=job_id %>' />
</form>

<form id="f_2" name="f_2" method="post" onsubmit="return false;">
	<div id='hid_inputs' style='display:none;'></div>
</form>

<form id="f_1" name="f_1" method="post" onsubmit="return false;" style='width:100%;height:100%;'>

<table style='width:100%;height:100%;border:none;' >
	<tr>
		<td style='vertical-align:top;' >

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
		<td style='vertical-align:top;width:320px;' >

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
			<div id='g_03' class='ui-widget-header ui-corner-all'  ></div>
		</td>
	</tr>
</table>		

		</td>
	</tr>
	<tr style='height:160px;'>
		<td style='vertical-align:top;' >

<table class='sub_table' style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;' >
			<h4  class="ui-widget-header ui-corner-all"  >
				<div id='t_02' class='title_area' >
					<span>실행인수 및 작업상세</span>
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
		<td style='vertical-align:top;' >

<table class='sub_table' style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;' >
			<h4  class="ui-widget-header ui-corner-all"  >
				<div id='t_04' class='title_area' >
					그룹
				</div>
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_g_04' style='vertical-align:top;' >
			<div id='g_04' class='ui-widget-header ui-corner-all'  ></div>
		</td>
	</tr>
</table>		

		</td>
	</tr>
	
	<tr style='height:10px;'>
		<td colspan='2' style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<!-- div style='padding-top:5px;float:left;'>
						[Hold]상태의 작업만 수정가능.
					</div-->
				</div>
			</h4>
		</td>
	</tr>
	
	<tr style='height:2px;'><td colspan='2'></td></tr>
</table>

</form>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_02' ><a href="#">파일보기</a></li>
</ul>

<script>

	var g_01 = {
		id : 'g_01'
		,colModel:[
			{formatter:gridCellNoneFormatter,field:'gb',id:'gb',name:'구 분',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'v',id:'v',name:'내 용',width:500,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			
			,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		]
		,rows:[]
		,vscroll:false
		,jObj:{}
	};
	
	var headerObj_2 = new Array();
	headerObj_2.push({name:"<div class='cellContent_1' id='ly_cmd_param' style='height:110px;' ></div>",id_s:'cmd_param',id_e:'cmd_param'});
	headerObj_2.push({name:"<div class='cellContent_1' id='ly_job_desc' style='height:110px;' ></div>",id_s:'job_desc',id_e:'job_desc'});
	headerObj_2.push({name:"<div class='cellContent_1' id='ly_err_desc' style='height:110px;' ></div>",id_s:'err_desc',id_e:'err_desc'});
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
			{formatter:gridCellNoneFormatter,field:'in_job_id_nm',id:'in_job_id_nm',name:'작업ID',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'in_opt_nm',id:'in_opt_nm',name:'구분',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'in_ret_nm',id:'in_ret_nm',name:'조건',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'in_job_id',id:'in_job_id',name:'in_job_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'in_opt',id:'in_opt',name:'in_opt',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'in_ret',id:'in_ret',name:'in_ret',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll:false
	};
	
	var g_04 = {
		id : 'g_04'
		,colModel:[
			{formatter:gridCellNoneFormatter,field:'gb',id:'gb',name:'구 분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'v',id:'v',name:'내 용',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll:false
	};
	
	$(document).ready(function(){
		viewGrid_1(g_01,'ly_'+g_01.id);
		
		viewGrid_1(g_02,'ly_'+g_02.id);
		$('#ly_cmd_param').append("<textarea id='cmd_param' name='cmd_param' wrap='off' class='ime_readonly' style='height:90px;width:100%;border:0px none;' ></textarea>");
		$('#ly_job_desc').append("<textarea id='job_desc' name='job_desc' wrap='off' class='ime_readonly' style='height:90px;width:100%;border:0px none;' ></textarea>");
		$('#ly_err_desc').append("<textarea id='err_desc' name='err_desc' wrap='off' class='ime_readonly' style='height:90px;width:100%;border:0px none;' ></textarea>");
		
		viewGrid_1(g_03,'ly_'+g_03.id);
		viewGrid_1(g_04,'ly_'+g_04.id);
		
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
		
		$('#'+g_01.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			var grid = $('#'+g_01.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var aSelRow = new Array;
			aSelRow = $('#'+g_01.id).data('grid').getSelectedRows();
			if(aSelRow.length>0 && getCellValue(g_01,aSelRow[0],'gb')=='실행명령어') {
				$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					var cmd_node = g_01.jObj.cmd_node;
					var cmd_path = toHtmlV(g_01.jObj.cmd_path);
					var cmd = toHtmlV(g_01.jObj.cmd);
					
					var job_id = g_01.jObj.job_id;
					var order_ymd = '<%=s_order_ymd %>';
					var run_cnt = g_01.jObj.run_cnt;
					
					top.popJobFileout(job_id,order_ymd,run_cnt,cmd_node,cmd_path,cmd);
				});
				
// 				var user_cd = g_01.jObj.user_cd;
// 				var user_cd_1 = g_01.jObj.user_cd_1;
// 				var user_cd_2 = g_01.jObj.user_cd_2;
// 				var user_cd_3 = g_01.jObj.user_cd_3;
// 				var job_work_user_cd = g_01.jObj.job_work_user_cd;
// 				var job_work_user_cd_1 = g_01.jObj.job_work_user_cd_1;
// 				var job_work_user_cd_2 = g_01.jObj.job_work_user_cd_2;
// 				var job_work_user_cd_3 = g_01.jObj.job_work_user_cd_3;

				var group_cd = g_01.jObj.group_cd;
				<%
					if( !"99".equals(SS_USER_GB) ) out.println("if( '"+SS_GROUP_CD+"'!=group_cd ) $('#contextMenu_01_02').addClass('ui-state-disabled').unbind('click');");
				%>
				
			}else{
				$('#contextMenu_01_02').addClass('ui-state-disabled').unbind('click');
				return false;
			}
			
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		initIme();
		
		getActJob();
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function getActJob(){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobList';
		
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
							var jObj = $.parseJSON($(this).find('json').text())[0];
							
							var grid_idx = 0;
							rowsObj.push({grid_idx:++grid_idx,gb:'작업ID',v:jObj.job_id});
							rowsObj.push({grid_idx:++grid_idx,gb:'작업명',v:jObj.job_nm});
							rowsObj.push({grid_idx:++grid_idx,gb:'업무그룹',v:jObj.job_work_nm});
							rowsObj.push({grid_idx:++grid_idx,gb:'작업그룹',v:jObj.job_grp_nm});
							rowsObj.push({grid_idx:++grid_idx,gb:'등급',v:jObj.job_class});
							rowsObj.push({grid_idx:++grid_idx,gb:'작업구분',v:jObj.job_gb_nm});
							rowsObj.push({grid_idx:++grid_idx,gb:'시작시간',v:jObj.sched_time});
							rowsObj.push({grid_idx:++grid_idx,gb:'시작제한시간',v:jObj.sched_time_to});
							rowsObj.push({grid_idx:++grid_idx,gb:'시작한계시간',v:jObj.crs_time});
							rowsObj.push({grid_idx:++grid_idx,gb:'종료한계시간',v:jObj.cri_time});
							rowsObj.push({grid_idx:++grid_idx,gb:'수행한계시간',v:jObj.max_time});
							rowsObj.push({grid_idx:++grid_idx,gb:'Cyclic',v:jObj.cyclic_info});
							rowsObj.push({grid_idx:++grid_idx,gb:'RunCnt',v:jObj.run_cnt});
							rowsObj.push({grid_idx:++grid_idx,gb:'Hold',v:jObj.hold_yn});
							rowsObj.push({grid_idx:++grid_idx,gb:'상태',v:jObj.job_status_nm_c});
							rowsObj.push({grid_idx:++grid_idx,gb:'평균수행',v:jObj.avg_sec_nm});
							rowsObj.push({grid_idx:++grid_idx,gb:'시작일시',v:jObj.start_date});
							rowsObj.push({grid_idx:++grid_idx,gb:'종료일시',v:jObj.end_date});
							rowsObj.push({grid_idx:++grid_idx,gb:'경과시간',v:jObj.elapsed_time});
							rowsObj.push({grid_idx:++grid_idx,gb:'작업서버',v:jObj.cmd_node});
							rowsObj.push({grid_idx:++grid_idx,gb:'실행계정',v:jObj.cmd_owner});
							rowsObj.push({grid_idx:++grid_idx,gb:'실행경로',v:jObj.cmd_path});
							rowsObj.push({grid_idx:++grid_idx,gb:'실행명령어',v:jObj.cmd});
							rowsObj.push({grid_idx:++grid_idx,gb:'Input String',v:jObj.str_input});
							rowsObj.push({grid_idx:++grid_idx,gb:'Success String',v:jObj.str_suc});
							rowsObj.push({grid_idx:++grid_idx,gb:'Error String',v:jObj.str_err});
							rowsObj.push({grid_idx:++grid_idx,gb:'Max Wait',v:jObj.max_wait});
<%-- 							<%if("Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN"))){%> --%>
					   		<%if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(s_job_kind) ){%>
							rowsObj.push({grid_idx:++grid_idx,gb:'CTMCond',v:jObj.ctm_cond_nm+" ("+( (jObj.ctm_cond_date!='')? jObj.ctm_cond_date:'--' )+")"});
							<%}%>
							
							$('#cmd_param').val(toHtmlV(jObj.cmd_param));
							$('#job_desc').val(toHtmlV(jObj.job_desc));
							$('#err_desc').val(toHtmlV(jObj.err_desc));
							
							g_01.jObj = jObj;
							g_01.rows = rowsObj;
							setGridRows(g_01);
							
							grid_idx = 0;
							var rowsObj_1 = [];
							var v = '';
							
							v = '';
							if(jObj.group_nm!='') {
								v = jObj.group_nm;
								rowsObj_1.push({grid_idx:++grid_idx,gb:'그룹',v:v});
							}
// 							if(jObj.user_nm!='') v= '['+jObj.dept_nm+'] ['+jObj.duty_nm+'] '+jObj.user_nm;
<%-- 							rowsObj_1.push({grid_idx:++grid_idx,gb:'<%=CommonUtil.getMessage("JOB.USER.TITLE.0") %>',v:v}); --%>
// 							v = '';
// 							if(jObj.user_nm_1!='') v= '['+jObj.dept_nm_1+'] ['+jObj.duty_nm_1+'] '+jObj.user_nm_1;
<%-- 							rowsObj_1.push({grid_idx:++grid_idx,gb:'<%=CommonUtil.getMessage("JOB.USER.TITLE.1") %>',v:v}); --%>
// 							v = '';
// 							if(jObj.user_nm_2!='') v= '['+jObj.dept_nm_2+'] ['+jObj.duty_nm_2+'] '+jObj.user_nm_2;
<%-- 							rowsObj_1.push({grid_idx:++grid_idx,gb:'<%=CommonUtil.getMessage("JOB.USER.TITLE.2") %>',v:v}); --%>
// 							v = '';
// 							if(jObj.user_nm_3!='') v= '['+jObj.dept_nm_3+'] ['+jObj.duty_nm_3+'] '+jObj.user_nm_3;
<%-- 							rowsObj_1.push({grid_idx:++grid_idx,gb:'<%=CommonUtil.getMessage("JOB.USER.TITLE.3") %>',v:v}); --%>
							
							g_04.rows = rowsObj_1;
							setGridRows(g_04);
							
						}
					});
					
					getActJobLkList();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getActJobLkList(){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobLkList&s_job_id='+$('#job_id').val();
		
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
							
							g_03.rows = rowsObj;
							setGridRows(g_03);
						}
						
						
					});
					
					
					try{viewProgBar(false);}catch(e){}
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
	
</script>

