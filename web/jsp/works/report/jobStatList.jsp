<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String all_yn = CommonUtil.isNull(paramMap.get("all_yn"),"N");
	
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));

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
	
	String start_login_ymd = CommonUtil.isNull(paramMap.get("start_login_ymd"), CommonUtil.getCurDate("YMD"));
	String end_login_ymd = CommonUtil.isNull(paramMap.get("end_login_ymd"), CommonUtil.getCurDate("YMD"));
%>

<form id="f_checkShellContents" name="f_checkShellContents" method="post" onsubmit="return false;">
	<input type='hidden' id='checkShellContents_result' name='checkShellContents_result' />
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
			
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:230px;'>
							
							
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
						</li>
					</ul>
				
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.13.GB.1308") %></span>
					</div>
				
				</form>
				
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>	
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
					<span id='btn_excel' style='display:none'>Excel Export</span>
				</div>
			</h4>
		</td>
	</tr>
</table>



<script>
	function verCellMergedFormatter(row, cell, value, columnDef, dataContext) {
		var grid =  $('#'+gridObj.id).data('grid');
		var dataView = "";
		if(row == 0) return value;
		
		var items = $('#'+gridObj.id).data('dataView').getItem();
		
		var isValuesEquals = true;
		var columns = grid.getColumns();
		
		for(var i = 0 ; i <= cell ; i++){
			var fielddName = columns[i].field;
			if(getCellValue(gridObj, row, 'month') != getCellValue(gridObj, (row-1), 'month')){
				isValuesEquals = false;
				break;
			}
		}
	
		if(isValuesEquals) return "";
		else               return value;
	} 
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
				{formatter:verCellMergedFormatter,field:'month',id:'month',name:'월',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'job_kind',id:'job_kind',name:'구분',width:110,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		   		,{formatter:gridCellNoneFormatter,field:'cnt_01',id:'cnt_01',name:'작업 등록',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'cnt_02',id:'cnt_02',name:'작업 삭제',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'cnt_03',id:'cnt_03',name:'작업 수정',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'cnt_11',id:'cnt_11',name:'작업 수행(비정기)',width:130,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'cnt_31',id:'cnt_31',name:'작업 수행(업무권한)',width:140,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'cnt_51',id:'cnt_51',name:'파일 전송',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		
		$('#t_<%=gridId %>').append(icons);
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "종료일자 : <input type='text' id='end_login_ymd' name='end_login_ymd' style='width:70px;' value='<%=end_login_ymd %>' />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "시작일자 : <input type='text' id='start_login_ymd' name='start_login_ymd' style='width:70px;' value='<%=start_login_ymd %>' />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		<%-- icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_svr_grp' name='s_svr_grp' style='width:100px;' ><option value=''>::시스템구분::</option>";
		<%
		for(int i=0;i<aGrp.length;i++){
		%>
		icons += "<option value='<%=aGrp[i] %>' ><%=sGN[i] %></option>";
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_svr_grp'),'<%=s_svr_grp %>'); --%>
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getJobStatList();
		});
		
		$('#ly_searchMenu_01').bind('keypress',function(e){
			if(e.keyCode==13) {
				$('#ly_searchMenu_01').hide();
				getJobStatList();
			}
		});
		
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getJobStatList();
			});
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		//getJobStatList();
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			alert('최종 협의 후 기능 개발 예정');
			return;
			goExcel();
		});
		
		$("#start_login_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCal(this.id, 'yymmdd', '<%=CommonUtil.getCurDate("YMD") %>');
		})
		$("#end_login_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCal(this.id, 'yymmdd', '<%=CommonUtil.getCurDate("YMD") %>');
		})
		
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
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_excel"; 
		f_s.submit();
	}
	
	function getJobStatList(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
// 		$( "#btn_excel" ).hide();
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=jobStatList';
		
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
<%-- 							if(<%=SS_USER_GB.equals("99")%> && $('#s_approval_state').val() == '02') { --%>
								$( "#btn_excel" ).show();
// 							}
						}
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(items.attr('cnt'))+' ]');
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>

