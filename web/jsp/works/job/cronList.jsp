<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	
	CommonBean nodeBean = CommonUtil.getCustomCodeDetail("CMD_NODE",s_cmd_node);
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					
					<input type='hidden' id='s_cmd_node' name='s_cmd_node' value='<%=s_cmd_node %>' />
					
					<div  id='t_<%=gridId %>' class='title_area' >
						<span>
							[<%=nodeBean.getC_cd()  %>] <%=nodeBean.getC_nm() %>
						</span>
					</div>
				</form>	
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<input type='hidden' id='cmd_node' name='cmd_node' value='<%=s_cmd_node %>' />
				
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
					<div id='ly_conn' style='padding-top:5px;float:left;'></div>
					
					
					<%
					if( "99".equals(SS_USER_GB)
							//|| SS_USER_CD.equals(nodeBean.getC_user_cd())
							//|| SS_USER_CD.equals(nodeBean.getC_user_cd_1())
							//|| SS_USER_CD.equals(nodeBean.getC_user_cd_2())
							//|| SS_USER_CD.equals(nodeBean.getC_user_cd_3())
							){ 
					%>
					
					<span id='btn_ins' style='display:none'>등록</span>
					
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>수정</span>
					<span id='btn_del' style='display:none'>삭제</span>
					<%} %>
				</div>
			</h4>
		</td>
	</tr>
</table>

	
<script>
	
	var headerObj = new Array();
	headerObj.push({name:"",id_s:'row_num',id_e:'row_num'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_sched' name='sched' style='width:100%;' class='ime_disabled cl_s' ></div>",id_s:'S',id_e:'S'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_owner' name='owner' style='width:100%;' class='ime_disabled cl_s' ></div>",id_s:'U',id_e:'U'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_cmd' name='cmd' style='width:100%;' class='ime_disabled cl_s' ></div>",id_s:'C',id_e:'C'});
	
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'U',id:'U',name:'Owner',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'C',id:'C',name:'실행명령어',width:350,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'S',id:'S',name:'스케줄',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
		<%
		if( "99".equals(SS_USER_GB)
				//|| SS_USER_CD.equals(nodeBean.getC_user_cd())
				//|| SS_USER_CD.equals(nodeBean.getC_user_cd_1())
				//|| SS_USER_CD.equals(nodeBean.getC_user_cd_2())
				//|| SS_USER_CD.equals(nodeBean.getC_user_cd_3())
				){ 
		%>
		,headerRowHeight:27
		,colspan:headerObj
		<%}%>
		,grid_idx:0
		,udt_row_org:{}
		,udtIdx:-1
		,selectedIdx:-1
	};
	
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		
		viewGrid_1(gridObj,'ly_'+gridObj.id);
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getCronList();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getCronList();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		$('.cl_s').focusin(function(e){
			clearModify();
			
			initIme();
		});
		
		$('#'+gridObj.id).data('grid').onSelectedRowsChanged.subscribe(function (e, args) {
			
			var job_id='';
			var grid_idx='';
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			
			if(aSelRow.length>0){
				grid_idx = getCellValue(gridObj,aSelRow[0],'grid_idx');
				
				if(gridObj.selectedIdx==aSelRow[0]) return false;
				
				gridObj.selectedIdx = aSelRow[0];
				clearModify();
				
				initIme();
			}
			
			initIme();
		});
		<%
		if( "99".equals(SS_USER_GB)
				//|| SS_USER_CD.equals(nodeBean.getC_user_cd())
				//|| SS_USER_CD.equals(nodeBean.getC_user_cd_1())
				//|| SS_USER_CD.equals(nodeBean.getC_user_cd_2())
				//|| SS_USER_CD.equals(nodeBean.getC_user_cd_3())
				){ 
		%>
		$('#'+gridObj.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			if(gridObj.udtIdx==cell.row) return false;
			
			gridObj.udtIdx = cell.row;
			gridObj.udt_row_org = $.extend(true,{},gridObj.rows[gridObj.udtIdx]);
			
			var grid_idx = getCellValue(gridObj,gridObj.udtIdx,'grid_idx');
			
			var sched = getCellValue(gridObj,gridObj.udtIdx,'S');
			var owner = getCellValue(gridObj,gridObj.udtIdx,'U');
			var cmd = getCellValue(gridObj,gridObj.udtIdx,'C');
			
			setCellValue(gridObj,gridObj.udtIdx,'S',"<div class='gridInput_area' ><input type='hidden' id='sched_org' name='sched_org' ><input type='text' id='sched' name='sched' style='width:100%;' class='ime_disabled' ></div>");
			setCellValue(gridObj,gridObj.udtIdx,'U',"<div class='gridInput_area' ><input type='text' id='owner' name='owner' style='width:100%;' class='ime_readonly' ></div>");
			setCellValue(gridObj,gridObj.udtIdx,'C',"<div class='gridInput_area' ><input type='text' id='cmd' name='cmd' style='width:100%;' class='ime_readonly' ></div>");
			
			setCellValueRowEnd(gridObj,gridObj.udtIdx);
			
			$('#sched_org').val(sched);
			$('#sched').val(sched);
			$('#owner').val(owner);
			$('#cmd').val(cmd);
			
			$('.cl_s').prop('disabled',true);
			initIme();
			
			$( "#btn_cancel,#btn_udt,#btn_del" ).show();
			$( "#btn_ins" ).hide();
			
			gridObj.sortOff='Y';
		});	
		
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			gridObj.selectedIdx = -1;
			setGridSelectedRow(gridObj,aSelRow[0]);
		});
		$( "#btn_udt" ).button().unbind('click').click(function(){
			goPrc('U');
		});
		$( "#btn_del" ).button().unbind('click').click(function(){
			goPrc('D');
		});
		$( "#btn_ins" ).button().unbind('click').click(function(){
			goPrc('C');
		});
		
		<%}%>
		
		getCronList();
		
	});
	
	function clearModify(){
		var idx = gridObj.udtIdx;
		if(idx>-1){
			gridObj.rows[idx] = $.extend(true,{},gridObj.udt_row_org);
			setGridRow(gridObj,idx,gridObj.rows[idx]);
			
			gridObj.udtIdx = -1;
			gridObj.udt_row_org = {};
			
		}
		
		$( "#btn_cancel,#btn_udt,#btn_del" ).hide();
		$( "#btn_ins" ).show();
		$('.cl_s').prop('disabled',false);
		
		gridObj.sortOff='N';
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=cronUpdate&flag='+flag;
				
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
						
						var rowsObj = new Array();
						items.find('item').each(function(i){
							var ret = $(this).find('ret').text();
							
							if(trim(ret)!='1'){
								alert('err:'+ret);
								return false;
							}
						});
					});
					
					try{viewProgBar(false);}catch(e){}
					getCronList();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getCronList(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		$('#ly_conn').html('');
		clearModify();
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=cronList';
				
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
						items.find('item').each(function(i){
							var json = $(this).find('json').text();
							var err = $(this).find('error').text();
							
							if(err!=null && trim(err)!=''){
								alert('err_e:'+err);
								return false;
							}
							try{
								rowsObj = $.parseJSON(json);
								
								for(var i=0;i<rowsObj.length;i++){
									rowsObj[i].grid_idx=i;
								}
								
							}catch(e){
								alert('err_m:'+json);
								return false;
							}
						});
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
						
					});
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getAgentConnTest(cmd_node){
		$('#ly_conn').html("[ AGENT : <img src='<%=sContextPath %>/imgs/loading.gif' valign='top' /> ]");
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=agentConnTest&c_cd='+cmd_node;
		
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
						
						items.find('item').each(function(i){
							var conn_yn = $(this).find('conn_yn').text();
							
							if(conn_yn=='Y'){
								$('#ly_conn').html("[ AGENT : Online ]");
							}else{
								$('#ly_conn').html("[ AGENT : <span style='color:red'>Not Responding</span> ]");
							}
							
						});
						
					});
					
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>

