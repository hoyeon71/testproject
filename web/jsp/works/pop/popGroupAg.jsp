<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/plugins/slick.checkboxselectcolumn2.js" ></script>
<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String group_cd 		= CommonUtil.isNull(paramMap.get("group_cd"));
	String s_group_cd 		= CommonUtil.isNull(paramMap.get("s_group_cd"));
	String user_cd	 		= CommonUtil.isNull(paramMap.get("user_cd")); 
	String group_nm	 		= CommonUtil.isNull(paramMap.get("group_nm"));
	String group_desc 		= CommonUtil.isNull(paramMap.get("group_desc"));
	String s_combo 			= CommonUtil.isNull(paramMap.get("s_combo"));
	String s_value 			= CommonUtil.isNull(paramMap.get("s_value"));
	
	String readonly			= CommonUtil.isNull(paramMap.get("readonly"));
	
	String gridId2 = "g_popGroupServerList";

	String i_user_cd		= user_cd;
	String i_group_cd 		= s_group_cd;
	
	request.setAttribute("group_nm", group_nm);
	request.setAttribute("s_group_cd", s_group_cd);
%> 

<div style='width:54%;height:100%;float:left;'>
<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_3" name="f_3" method="post" onsubmit="return false;">
					<input type='hidden' id='c_cd' 			name='c_cd' 			value='' />
					<input type='hidden' id='c_nm' 			name='c_nm' 			value='' />
					<input type='hidden' id='group_cd' 		name='group_cd' 		value='<%=i_group_cd %>' />
					<input type='hidden' id='s_group_cd' 	name='s_group_cd' 		value='<%=s_group_cd %>' />
					<input type='hidden' id='agent_name' 	name='agent_name' 		value='' />
					<input type='hidden' id='user_cd' 		name='user_cd'	 		value='<%=i_user_cd %>' />  
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:240px;'>
						</li>
					</ul>
					
					<ul id='ly_searchMenu_r' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_r' style='width:230px;text-align:center;' >
						</li>
					</ul>
					
					<div  id='t_<%=gridId2 %>' class='title_area' >
<%-- 						<span><%=CommonUtil.getMessage("CATEGORY.GB.18.GB.1802") %> - <%=CommonUtil.getMessage("SVR.SYS.GB."+s_svr_grp+"") %></span> --%>
					</div>
				</form>	
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_<%=gridId2 %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<div id='hid_inputs' style='display:none;'></div>
				
				<div id="<%=gridId2 %>" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt2' style='padding-top:5px;float:left;'></div>
					<% if(readonly.equals("")){%>
<!-- 						<span id='btn_add2' style='display:show'>서버 추가</span> -->
						<span id='btn_add2' style='display:show'>추가 >></span>
					<%} %>
				</div>
			</h4>
		</td>
	</tr>
</table>
</div>

<div style='width:46%;height:100%;float:right;'>
<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='group_cd' 	 name='group_cd' 		value='<%=s_group_cd %>' />
					<input type='hidden' id='group_nm'   name='group_nm' 		value='<%=group_nm %>' /> 
					<input type='hidden' id='s_group_cd' name='s_group_cd' 		value='<%=s_group_cd %>' /> 
					<input type='hidden' id='user_cd' 	 name='user_cd' 		value='<%=user_cd %>' /> 

					<input type='hidden' id='agent_name' name='agent_name' 		value='' />
<!-- 					<input type='hidden' id='agent_names' name='agent_names' 	value='' /> -->
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:240px;'>
						</li>
					</ul>
					
					<ul id='ly_searchMenu_r' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_r' style='width:230px;text-align:center;' >
						</li>
					</ul>
					<div  id='t_<%=gridId %>' class='title_area' >
					<% if (user_cd == null || "".equals(CommonUtil.isNull(user_cd))) { %>
						<select name="groupList" id="groupList" class="basic-info">
						  <c:if test="${not empty group_nm and not empty s_group_cd}">
						    <c:set var="names" value="${fn:split(group_nm, ',')}" />
						    <c:set var="codes" value="${fn:split(s_group_cd, ',')}" />
						    <c:set var="isFirst" value="true" />
						    <c:forEach var="g" items="${names}" varStatus="st">
						      <c:set var="trimmedNm" value="${fn:trim(g)}" />
						      <c:set var="trimmedCd" value="${fn:trim(codes[st.index])}" />
						      <c:if test="${not empty trimmedNm}">
						        <option value="${trimmedCd}" <c:if test="${isFirst}">selected</c:if>>
						          ${trimmedNm}
						        </option>
						        <c:set var="isFirst" value="false" />
						      </c:if>
						    </c:forEach>
						  </c:if>
						</select>
					<% } %>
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
						<% if(readonly.equals("")){%>   
							<!-- <span id='btn_add' style='display:none'>서버 추가</span> -->
<!-- 							<span id='btn_del' style='display:show'>삭제</span> -->
							<span id='btn_del' style='display:show'><< 제거</span>			
						<%} %>
				</div>
			</h4>
		</td>
	</tr>
</table>
</div>

<div id="dl_p00" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p00' name='if_p00' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>

<div id="dl_addDept" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_addDept' style='vertical-align:top;' >
			<form id="f_2" name="f_2" method="post" onsubmit="return false;"> 
				<input type='hidden' id='owner' name='owner' value='' /> 
				<input type='hidden' id='group_cd' name='group_cd' value='' />
				<input type='hidden' id='user_cd'  name='user_cd' value='' />
				<input type='hidden' id='c_cd'  name='c_cd' value='' />
				<input type='hidden' id='agent_name' name='agent_name' value='' />
				
				<div id="g_addDept" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<% if(readonly.equals("")){%>
						<span id='btn_ins' >저장</span>     
					<%} %>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<script>
	var s_group_cd = "<%=s_group_cd%>";
	var group_cd = "<%=group_cd%>";
	var user_cd  = "<%=user_cd%>";
	var readonly = '<%=readonly %>'; 
	
	var i_user_cd 	= "<%= i_user_cd%>"; 
	var i_group_cd 	= "<%= i_group_cd%>";
	
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = value;
		
		if(columnDef.id=='chk_status'){
			ret = "<img src='<%=sContextPath %>/imgs/icon_s/chk-"+value+".png' />";
		}
		
		return ret;
	}
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		 {formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'순번',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'c_cd',id:'c_cd',name:'서버',width:160,minWidth:160,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'system_nm',id:'system_nm',name:'시스템구분',width:90,minWidth:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_6',id:'c_etc_6',name:'업무구분',width:70,minWidth:70,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
// 	   		,{formatter:gridCellNoneFormatter,field:'c_etc_3',id:'c_etc_3',name:'Owner',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_1',id:'c_etc_1',name:'IP',width:110,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'accountCnt',id:'accountCnt',name:'허용계정',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_7_us',id:'c_etc_7_us',name:'Job Owners',width:190,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4_os',id:'c_etc_4_os',name:'OS',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_nm',id:'c_nm',name:'업무',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg',id:'c_etc_5_sg',name:'시스템구분',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_9',id:'c_etc_9',name:'Round Robin',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm',id:'c_user_nm',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.0") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_1',id:'c_user_nm_1',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.1") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_2',id:'c_user_nm_2',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.2") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_3',id:'c_user_nm_3',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.3") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}  
	   		
	   	]
		,add_idx_s:10
		,add_idx_cnt:0
		,rows:[]
	};
	
	var gridObj2 = {
			id : "<%=gridId2 %>"
			,colModel:[
				
		   		{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'순번',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		
		   		,{formatter:gridCellNoneFormatter,field:'c_cd',id:'c_cd',name:'서버',width:160,minWidth:160,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
		   		,{formatter:gridCellNoneFormatter,field:'system_nm',id:'system_nm',name:'시스템구분',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		   		,{formatter:gridCellNoneFormatter,field:'c_etc_6',id:'c_etc_6',name:'업무구분',width:30,minWidth:30,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		   		,{formatter:gridCellNoneFormatter,field:'c_etc_1',id:'c_etc_1',name:'IP',width:110,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
// 		   		,{formatter:gridCellNoneFormatter,field:'c_etc_2',id:'c_etc_2',name:'Port',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
// 		   		,{formatter:gridCellNoneFormatter,field:'c_etc_3',id:'c_etc_3',name:'Owner',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		   		,{formatter:gridCellNoneFormatter,field:'c_etc_7_us',id:'c_etc_7_us',name:'Job Owners',width:190,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   		,{formatter:gridCellNoneFormatter,field:'c_etc_4',id:'c_etc_4',name:'OS',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		   		
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		
		   	]
			,add_idx_s:10
			,add_idx_cnt:0
			,rows:[]
		};
	
	var v_auto_reload = null;
	function autoReload(){
		stopReload();
		var sec = $("[name='auto_reload']:checked").val();
		if(sec!=null && sec!=''){
			v_auto_reload = setTimeout(function(){
				$('#ly_reload_time').html((new Date()).format('yyyy/MM/dd HH:mm:ss'));
				getChkSysNodeItemList();
			},parseInt(sec,10)*1000);
			
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-pause'} ).button('refresh');
		}else{
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-play'} ).button('refresh');
			
		}
	}
	function stopReload(){
		if(v_auto_reload!=null){
			clearTimeout(v_auto_reload);
			v_auto_reload = null;
		}
	}
	$(document).ready(function(){
		
		$("#f_s .cl_radio").buttonset(); 
		
		if(readonly == 'Y'){
			viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');
			viewGrid_1(gridObj2,'ly_'+gridObj2.id,{enableColumnReorder:true},'AUTO');
		}else{
			viewGridChk_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');
			viewGridChk_1(gridObj2,'ly_'+gridObj2.id,{enableColumnReorder:true},'AUTO');
		}
		var icons = null; 
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<input type='text' id='s_value' name='s_value' style='width:100px;' />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";	
// 		icons += "검색구분 :  <select id='s_combo' name='s_combo' ><option value='total'>:: 전체 ::</option>";
		icons += "검색구분 :  <select id='s_combo' name='s_combo' ><option value='c_cd'> 서버 </option>";
// 		icons += "<option value='c_cd' > 서버 </option>";
// 		icons += "<option value='c_nm' > 업무 </option>";
		icons += "</select>"; 
		icons += "</div>"; 
		$('#t_<%=gridId %>').append(icons); 
		
		icons = "";
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m2' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId2 %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<input type='text' id='s_value2' name='s_value2' style='width:100px;' />";
		icons += "</div>";
		$('#t_<%=gridId2 %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";	
// 		icons += "검색구분 :  <select id='s_combo2' name='s_combo2' ><option value='total'>:: 전체 ::</option>";
		icons += "검색구분 :  <select id='s_combo2' name='s_combo2' ><option value='c_cd'> 서버 </option>";
// 		icons += "<option value='c_cd' > 서버 </option>";
		icons += "</select>"; 
		icons += "</div>"; 
		$('#t_<%=gridId2 %>').append(icons); 
		
// 		if($("#s_combo").val() == "total"){
// 			$("#s_value").attr("disabled", true); 
// 		}
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getGroupServerList();
		});
		
		$('#s_value').bind('keypress',function(e){
			if(e.keyCode==13) getGroupServerList();
		});
		
// 		if($("#s_combo2").val() == "total")	{
// 			$("#s_value2").attr("disabled", true); 
// 		}
		
		$('#icon_searchMenu_m2').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			var agent_names = "";
			
			//그리드 행 갯수
			var len = $('#'+gridObj.id).data('dataView').getLength();
			
			for(i=0; i<len; i++){
				if(i>0){
					agent_names+=",";
				}
				agent_names += " ' " + getCellValue(gridObj,i,'c_cd') + " ' ";
			}
			agent_names = replaceAll(agent_names,' ','');
			getServerInfoList(agent_names); 
		});
		
		$('#s_value2').bind('keypress',function(e){
			if(e.keyCode==13) {
				var agent_names = "";
				
				//그리드 행 갯수
				var len = $('#'+gridObj.id).data('dataView').getLength();
				
				for(i=0; i<len; i++){
					if(i>0){
						agent_names+=",";
					}
					agent_names += " ' " + getCellValue(gridObj,i,'c_cd') + " ' ";
				}
				agent_names = replaceAll(agent_names,' ','');
				getServerInfoList(agent_names); 
			}
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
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
		});
		
		$('#'+gridObj2.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			var grid = $('#'+gridObj2.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			var order_ymd = getCellValue(gridObj2,cell.row,'order_ymd');
			var job_id = getCellValue(gridObj2,cell.row,'job_id');
			var ver_seq = getCellValue(gridObj2,cell.row,'ver_seq');
			var run_cnt = getCellValue(gridObj2,cell.row,'run_cnt');
			var job_gb = getCellValue(gridObj2,cell.row,'job_gb');
			var cmd_node = getCellValue(gridObj2,cell.row,'cmd_node');
			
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
		});
		
		//서버추가
		$( "#btn_add2" ).button().unbind('click').click(function(){
			addServer();
		});
		
		//서버추가
		$( "#btn_add" ).button().unbind('click').click(function(){
			
			var agent_names = "";
			
			//그리드 행 갯수
			var len = $('#'+gridObj.id).data('dataView').getLength();
			
			 for(i=0; i<len; i++){
				 if(i>0){
					 agent_names+=",";
				 }
				 agent_names += " ' " + getCellValue(gridObj,i,'c_cd') + " ' ";
			 }
			
			popGroupAdd(agent_names, user_cd, s_group_cd);  
		});
		
		//서버삭제
		$( "#btn_del" ).button().unbind('click').click(function(){
			 
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			
			if(aSelRow.length < 1 ){      
				alert('삭제할 서버를 선택해주세요.');
				return; 
			}
			
			//그룹정보 -> 그룹서버 삭제			
			if(user_cd == null || user_cd == ''){
				goPrc('del_server');
			}else{ 
				//사용자 서버(단독삭제)
				goPrc('del_server_user'); 				 
			}
		});
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
		});
		
		$("#groupList").unbind('change').change(function() {
			var selectedGroupCd = $(this).val();
			$("#f_s #group_cd").val(selectedGroupCd);
			$("#f_3 #group_cd").val(selectedGroupCd);
			$("#f_3 #s_group_cd").val(selectedGroupCd);
			
			getGroupServerList();
		});
		
		var $groupList = $("#groupList");
	    if ($groupList.find("option").length > 0) {
	        $groupList.prop("selectedIndex", 0).trigger("change");
	    }
	    
	    if(user_cd != null || !user_cd == ''){
	    	getGroupServerList();
	    }
		
	});
	
	//검색구분 전체일때 텍스트박스 비활성화
	$(function(){
		$('#s_combo').change(function(){
			if($("#s_combo").val() == "total")
			{
				$("#s_value").val(''); 
				$("#s_value").attr("disabled", true);
			}
		else
			{
				$("#s_value").removeAttr("disabled");
			}
		})
		
		$('#s_combo2').change(function(){
			if($("#s_combo2").val() == "total")
			{
				$("#s_value2").val(''); 
				$("#s_value2").attr("disabled", true);
			}
		else
			{
				$("#s_value2").removeAttr("disabled");
			}
		})
	})
	
	function goExcel(){
		var f_s = document.f_s;
		
		f_s.target = "_blank";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_excel"; 
		f_s.submit();
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		
		var sTmp = ""; 
		var aSelRow = new Array;
		aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
		if(aSelRow.length>0){
			for(var i=0;i<aSelRow.length;i++){
				if(i>0) sTmp+=",";
				sTmp +=getCellValue(gridObj,aSelRow[i],'c_cd');
			}
		}
		
		var f = document.f_s;
		f.agent_name.value = sTmp;

		if(!confirm("허용 계정도 같이 초기화 됩니다.")) return; 
		
		if(flag == 'del_server_user'){ 
			try{viewProgBar(true);}catch(e){}
			f.target = prcFrameId;
			f.action = "<%=sContextPath %>/works.do?c=c0101_p&flag="+flag;
			f.submit();
		}else{
			try{viewProgBar(true);}catch(e){}
			f.target = prcFrameId;
			f.action = "<%=sContextPath %>/works.do?c=a0106_p&flag="+flag; 
			f.submit();
		}
	}
	
	function goPrc_account(flag, gridObj_s, c_cd, cd){ 
		
		var sTmp = ""; 
		var aSelRow = new Array;
		
		aSelRow = $('#'+gridObj_s.id).data('grid').getSelectedRows(); 
		if(aSelRow.length>0){
			for(var i=0;i<aSelRow.length;i++){
				if(i>0) sTmp+=",";
				sTmp +=getCellValue(gridObj_s,aSelRow[i],'c_etc_7'); 
			}
		}
		
		var f = document.f_2;
		f.owner.value = sTmp;
		f.agent_name.value = c_cd;
		f.group_cd.value = cd; 
		f.user_cd.value = cd; 
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId; 
		f.action = "<%=sContextPath %>/works.do?c=a0106_p&flag="+flag; 
		f.submit();
		
	}
	
	function getGroupServerList(){
		$('#ly_total_cnt').html('');
		try{viewProgBar(true);}catch(e){}
		
		if(user_cd == null || user_cd == ''){
			var url = '<%=sContextPath %>/common.do?c=cData&itemGb=GroupServerList'; 
		}else{
			var url = '<%=sContextPath %>/common.do?c=cData&itemGb=UserServerList';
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
							
							$.each(rowsObj, function(i){
	 							var accountCount = rowsObj[i].accountCnt;
	 							var c_cd = rowsObj[i].c_cd; 
	 							
	 							if(user_cd == null || user_cd == ''){   
	 								var group_cd = rowsObj[i].group_cd;
	 								var accountCnt = "<a href='#'><span style='color:orange' onclick=\"addAccount('"+c_cd+"','"+group_cd+"');\" >"+accountCount+"</span></a>";
	 								rowsObj[i].accountCnt = accountCnt;
	 							}else{
	 								var user_cd = rowsObj[i].user_cd;
	 								var accountCnt = "<a href='#'><span style='color:orange' onclick=\"addAccount('"+c_cd+"','"+user_cd+"');\" >"+accountCount+"</span></a>";
	 								rowsObj[i].accountCnt = accountCnt;
	 							}
							});
 
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
						
						}
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						clearGridSelected(gridObj);
						//컬럼 자동 조정 기능
						$('body').resizeAllColumns($('#'+gridObj.id).data('grid'));
					});
					
					try{viewProgBar(false);}catch(e){}
					var agent_names = "";
					
					//그리드 행 갯수
					var len = $('#'+gridObj.id).data('dataView').getLength();
					
					for(i=0; i<len; i++){
						if(i>0){
							agent_names+=",";
						}
						agent_names += " ' " + getCellValue(gridObj,i,'c_cd') + " ' ";
					}
					agent_names = replaceAll(agent_names,' ','');
					getServerInfoList(agent_names); 
				}
		, null );
		
		xhr.sendRequest(); 
	}
	
	//허용계정리스트 조회
	function addAccount(c_cd, group_cd){
		
		var gridObj_s = {
				id : "g_addDept"
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'c_etc_7',id:'c_etc_7',name:'계정',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				   	
					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					,{formatter:gridCellNoneFormatter,field:'c_cd',id:'c_cd',name:'c_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'} 
				]
				,rows:[]
				,vscroll:false
			};
			
			$('#'+gridObj_s.id).width(300); 
			
			if(readonly == 'Y'){  
				viewGrid_1(gridObj_s,'ly_'+gridObj_s.id,{enableColumnReorder:true},'AUTO'); 
			}else{
				viewGridChk_1(gridObj_s,'ly_'+gridObj_s.id,{enableColumnReorder:true},'AUTO');				
			}  
			
			var url = '<%=sContextPath %>/common.do?c=cData&itemGb=accountList&s_c_cd='+c_cd;  
			
			var xhr = new XHRHandler( url, f_2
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
								 
							$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
							
							}
							gridObj_s.rows = rowsObj;
							setGridRows(gridObj_s);
						});
						
						try{viewProgBar(false);}catch(e){}
						//저장된 허용계정 체크  
						if(!user_cd == null || !user_cd == ''){ 
							getAgentOwnerList_user(c_cd, user_cd, gridObj_s);
						}else{
							getAgentOwnerList_group(c_cd, group_cd, gridObj_s);	
						}	
					} 
			, null );
			
			xhr.sendRequest();
			
			initIme(); 
			
			dlPop01('dl_addDept','계정추가',300,450,false);
			
			 $( "#btn_ins" ).button().unbind('click').click(function(){
				 //사용자의 서버 허용계정추가
				 if(!user_cd == null || !user_cd == ''){
					 goPrc_account('add_user_agent_owner', gridObj_s, c_cd, user_cd);
				 }
				//그룹의 서버 허용계정추가
				 else{
					 goPrc_account('add_agent_owner', gridObj_s, c_cd, group_cd);	 
				 }
				   
			});
	}
	
	function getAgentOwnerList_group(c_cd, group_cd, gridObj_s){ 
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=agentOwnerList&s_c_cd='+c_cd+'&s_group_cd='+group_cd;  
 		
		var xhr = new XHRHandler( url, f_2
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
							
							var arr_owner = [];
							
	 						$.each(rowsObj, function(i){ 
								var owner = rowsObj[i].owner; 
								arr_owner.push(rowsObj[i].owner); 
							});   
	 						
							var len = $('#'+gridObj_s.id).data('dataView').getLength();
	   
							var rowIdxs = []; 
							var grid = $('#'+gridObj_s.id).data('grid');
							for(var i=0;i<len;i++){
								var c_etc_7 		= getCellValue(gridObj_s,i,'c_etc_7');
								for(var j=0;j<len;j++){
									var chk				= arr_owner[j];
									if(c_etc_7 == chk){ 
		 								rowIdxs.push(i);
		 								grid.getDataItem(i).chkBox = true;
		 								$(grid.getCellNode(i,grid.getColumnIndex("_checkbox_selector"))).find(':checkbox').prop('checked',true);
		 							} 
								}
							} 
	 						setGridSelectedRows(gridObj_s,rowIdxs);
						}
						$('#'+gridObj_s.id).data('grid').onClick.subscribe(function (e, args) {
							e.preventDefault(); 
							e.stopImmediatePropagation(); 
						});	  
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
		function getAgentOwnerList_user(c_cd, user_cd, gridObj_s){ 
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=agentUserOwnerList&s_c_cd='+c_cd+'&s_user_cd='+user_cd;  
 		
		var xhr = new XHRHandler( url, f_2 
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
							
							var arr_owner = [];
							
	 						$.each(rowsObj, function(i){ 
								var owner = rowsObj[i].owner; 
								arr_owner.push(rowsObj[i].owner); 
							});   
	 						
							var len = $('#'+gridObj_s.id).data('dataView').getLength();
	   
							var rowIdxs = []; 
							var grid = $('#'+gridObj_s.id).data('grid');
							for(var i=0;i<len;i++){
								var c_etc_7 		= getCellValue(gridObj_s,i,'c_etc_7');
								for(var j=0;j<len;j++){
									var chk				= arr_owner[j];
									if(c_etc_7 == chk){
		 								rowIdxs.push(i);
		 								grid.getDataItem(i).chkBox = true;
		 								$(grid.getCellNode(i,grid.getColumnIndex("_checkbox_selector"))).find(':checkbox').prop('checked',true);
		 							} 
								}
							} 
	 						setGridSelectedRows(gridObj_s,rowIdxs);
						}
						
						$('#'+gridObj_s.id).data('grid').onClick.subscribe(function (e, args) {
							e.preventDefault(); 
							e.stopImmediatePropagation(); 
						});	 
					});
				}
		, null );
		
		xhr.sendRequest();
	}
		
	function getServerInfoList(agent_names){
		
		$('#ly_total_cnt2').html('');
		try{viewProgBar(true);}catch(e){}
		
		if(user_cd == null || user_cd == ''){
			var url = '<%=sContextPath %>/common.do?c=cData&itemGb=ServerInfoList&agent_names='+encodeURIComponent(agent_names);
		}else{
			var url = '<%=sContextPath %>/common.do?c=cData&itemGb=ServerInfoList_user';
		}
		
		var xhr = new XHRHandler( url, f_3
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
						 
						$('#ly_total_cnt2').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
						
						gridObj2.rows = rowsObj;
						setGridRows(gridObj2);
						clearGridSelected(gridObj2);
						//컬럼 자동 조정 기능
						$('body').resizeAllColumns($('#'+gridObj2.id).data('grid'));
					});
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function popGroupAdd(agent_names, user_cd, s_group_cd){ 
		
		var url = '<%=sContextPath %>/works.do?pop_if=P00&c=popGroupServerList&i_user_cd='+user_cd+'&i_group_cd='+s_group_cd+'&agent_names='+encodeURIComponent(agent_names); 
		
		if(dlMap.containsKey('dl_p00')) dlClose('dl_p00');
		$('#if_p00').width(650).height(300);
		dlPopIframe01('dl_p00','추가할서버목록',$('#if_p00').width(),$('#if_p00').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p00');
			var f = document.f_s; 
			
			f.target = "if_p00";
			f.action = url; 
			f.submit();
		}, 300);
		
	}
	
	 //서버 추가
	function addServer(){
    	
		//그룹정보 -> 그룹서버 추가    	
    	if(i_user_cd == null || i_user_cd == ''){ 
    		goPrc2('add_server');     		
    	} 
    	//사용자 서버(단독추가)
    	else{ 
    		goPrc2('add_server_user');
    	}
	}  
	
	function goPrc2(flag){
		
		var sTmp = ""; 
		var aSelRow = new Array;
		aSelRow = $('#'+gridObj2.id).data('grid').getSelectedRows();
		
		if(aSelRow.length < 1){
			alert('추가할 서버를 선택해 주세요.');
			return; 
		}
		
		if(aSelRow.length>0){
			for(var i=0;i<aSelRow.length;i++){
				if(i>0) sTmp+=",";
				sTmp +=getCellValue(gridObj2,aSelRow[i],'c_cd');
			}
		}
		
		var f = document.f_3;
		f.agent_name.value = sTmp;
		
		if(flag == 'add_server_user'){
			try{viewProgBar(true);}catch(e){}
			f.target = prcFrameId;
			f.action = "<%=sContextPath %>/works.do?c=c0101_p&flag="+flag;
			f.submit();
		}else{
			try{viewProgBar(true);}catch(e){}
			f.target = prcFrameId;
			f.action = "<%=sContextPath %>/works.do?c=a0106_p&flag="+flag; 
			f.submit();	
		}
	}
</script>

