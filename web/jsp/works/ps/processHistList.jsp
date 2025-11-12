<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String s_sys_grp = CommonUtil.isNull(paramMap.get("s_sys_grp"));
	String s_work_grp = CommonUtil.isNull(paramMap.get("s_work_grp"));
	String s_event_level = CommonUtil.isNull(paramMap.get("s_event_level"));
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	
	String s_start_ymd = CommonUtil.isNull(paramMap.get("s_start_ymd"),CommonUtil.getCurOrderYmd());
	String s_end_ymd = CommonUtil.isNull(paramMap.get("s_start_ymd"),CommonUtil.getCurOrderYmd());
	
	
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
				<ul id='ly_searchMenu_01' style='position: absolute; z-index: 2999; display: none;'>
						<li id='searchMenu_r' style='width: 230px; text-align: center;'>
							<div style='padding-bottom: 2px;'>event level</div>
							<div class='cl_radio'>
								<%
									String[] levelList = CommonUtil.getMessage("CHK_P.LV").split(",");
									out.print("<input type='radio' name='s_event_level' id='s_event_level_a' value='' checked /><label for='s_event_level_a' style='width:88%;'>All</label>");
									out.print("<br/>");
									for(int i=0;i<levelList.length;i++){
										out.print("<input type='radio' name='s_event_level' id='s_event_level_"+levelList[i]+"' value='"+ levelList[i] +"' "+( (s_event_level.equals(levelList[i]))?" checked ":"" )+" /><label for='s_event_level_"+levelList[i]+"' style='width:30%;'>"+CommonUtil.getMessage("CHK_P.LV." + levelList[i])+"</label>");
									}
								%>
							</div>
						</li>
						<li id='searchMenu_01_01' style='width: 230px;padding-top: 8px;'>
							<div style='float: left; padding-top: 3px; width: 60px;'>호스트명:</div>
							<input type='text' id='s_cmd_node' name='s_cmd_node' value='<%=s_cmd_node %>' style='width: 80px;' />
							<div style='clear: both;' />

							<div style='text-align: right; padding: 5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
						</li>
					</ul>
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("CATEGORY.GB.15.GB.18ps_hist") %></span>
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
</ul>

	
<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'sys_grp',id:'sys_grp',name:'시스템',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'work_grp',id:'work_grp',name:'업무구분',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'서버',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'ps_grp',id:'ps_grp',name:'그룹',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'ps_chk_gb',id:'ps_chk_gb',name:'어플리케이션',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'event_level',id:'event_level',name:'event level',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'ps_chk_cd',id:'ps_chk_cd',name:'프로세스명',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'ps_chk_nm',id:'ps_chk_nm',name:'오브젝트',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'dupl_count',id:'dupl_count',name:'중복',width:40,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'start_date',id:'start_date',name:'발생일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'end_date',id:'end_date',name:'종료일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'msg',id:'msg',name:'메세지',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		viewGrid_1(gridObj,'ly_'+gridObj.id);
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);

		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:10px;'>";
		icons += "조회일자 : <input type='text' id='s_start_ymd' name='s_start_ymd' style='width:70px;' value='<%=s_start_ymd %>'  />";
		icons += " ~ <input type='text' id='s_end_ymd' name='s_end_ymd' style='width:70px;' value='<%=s_end_ymd %>'  />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);

		icons = "<div style='float:right;padding-right:10px;'>";
		icons += "<select id='s_work_grp' name='s_work_grp' >";
		<%
		String[] workGrp = CommonUtil.getMessage("SVR.WORK.GB").split(",");
		%>
		icons += "<option value='' >All</option>";
		<%
		for(int i=0;i<workGrp.length;i++){
		%>
		icons += "<option value='<%=workGrp[i] %>' ><%=workGrp[i] %></option>";	
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_work_grp'),'<%=s_sys_grp %>');
		
		icons = "<div style='float:right;padding-right:10px;'>";
		icons += "<select id='s_sys_grp' name='s_sys_grp' >";
		icons += "<option value='' >All</option>";
<%
		String[] sysGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
		for(int i=0;i<sysGrp.length;i++){
%>
		icons += "<option value='<%=sysGrp[i] %>' ><%=sysGrp[i] %></option>";	
<%
		}	
%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_sys_grp'),'<%=s_sys_grp %>');
		
		$("#s_start_ymd, #s_end_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','<%=CommonUtil.getCurOrderYmd() %>');
		});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getProcessHistList();
		});
		
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getProcessHistList();
			});
			
			$( "#ly_searchMenu_01" ).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		$('#'+gridObj.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			var job_id = getCellValue(gridObj,cell.row,'job_id');
			var ver_seq = getCellValue(gridObj,cell.row,'ver_seq');
		
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj);
			});
			
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
		});	
		
		getProcessHistList();
		
		
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}

	function goExcel(){
		var f_s = document.f_s;
		
		f_s.target = "_blank";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_excel&v_gb=TOTAL"; 
		f_s.submit();
	}
	
	function getProcessHistList(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		$( "#btn_excel" ).hide();
		
<%-- 		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actSvrGrpNodeCntList&v_gb=TOTAL'; --%>
		var url = '<%=sContextPath %>/works.do?c=c18ps_hist_p';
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
							
// 							rowsObj[rowsObj.length-1].row_num = '';
// 							rowsObj[rowsObj.length-1].cmd_node = "<div style='text-align:right;padding-right:10px;'>전 체</div>";
// 							items.attr('cnt',parseInt(items.attr('cnt'),10)-1);
						
// 							$( "#btn_excel" ).show();
						}
						
						var sTmp = '';
						$.each(rowsObj,function(idx,data){
							var svr_grp_s = rowsObj[idx].svr_grp_s;
							
							if(svr_grp_s==sTmp){
								rowsObj[idx].svr_grp_s = '';
							}
							
							sTmp = svr_grp_s;
						});
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						$('#ly_total_cnt').html('[ TOTAL : '+items.attr('cnt')+' ]');
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	
</script>

