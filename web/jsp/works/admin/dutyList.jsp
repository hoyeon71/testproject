<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
					<span><%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.01.GB.0102") %></span>
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" '>
				<div id='hid_inputs' style='display:none;'></div>
				
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>	
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<span id='btn_add' style='display:none'>추가</span>
					<span id='btn_modify' style='display:none'>편집</span>
					<span id='btn_del' style='display:none'>삭제</span>
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>저장</span>
				</div>
			</h4>
		</td>
	</tr>
</table>


<ul id="ly_ContextMenu_01" style='width:100px;position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">전체선택</a></li>
</ul>


<div id="dl_addDuty" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_addDuty' style='vertical-align:top;' >
			<form id="f_2" name="f_2" method="post" onsubmit="return false;">
				
				<div id="g_addDuty" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_ins' >저장</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>


<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'duty_nm',id:'duty_nm',name:'직책명',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'sort',id:'sort',name:'정렬',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   	
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'duty_cd',id:'duty_cd',name:'duty_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll : false
	};
	
	$(document).ready(function(){
		$( "#btn_add" ).show();
		$( "#btn_modify" ).hide();
		$( "#btn_del" ).hide();
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO'); 
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
		}).contextmenu(function(e){
			
		});
		
		$('#'+gridObj.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj);
			});
			
			
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		getDutyList();
		
		
		$( "#btn_del" ).button().unbind('click').click(function(){
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				
				$('#hid_inputs').empty();
				for(var i=0;i<aSelRow.length;i++){
					var sTmp = ""; 
						
					sTmp ="<input type='hidden' name='duty_cd' value='"+getCellValue(gridObj,aSelRow[i],'duty_cd')+"'  />";
					sTmp +="<input type='hidden' name='duty_nm' value='"+getCellValue(gridObj,aSelRow[i],'duty_nm')+"'  />";
					$('#hid_inputs').append(sTmp);
					
				}
				if(confirm('<%=CommonUtil.getMessage("DEBUG.07") %>')) goPrc('del');
			}else{
				alert('<%=CommonUtil.getMessage("ERROR.25") %>');
				return false;
			}
			
			
		});
		
		$( "#btn_modify" ).button().unbind('click').click(function(){
			
			$(this).hide();
			$( "#btn_del" ).hide();
			$( "#btn_add" ).hide();
			$( "#btn_cancel" ).show();
			$( "#btn_udt" ).show();
			
			var len = $('#'+gridObj.id).data('dataView').getLength();
			
			$('#hid_inputs').empty();
			for(var i=0;i<len;i++){
				var sTmp = ""; 
				
				sTmp = "<input type='hidden' id='duty_cd"+i+"' name='duty_cd' value='"+getCellValue(gridObj,i,'duty_cd')+"'  />";
				$('#hid_inputs').append(sTmp);
				
				sTmp = getCellValue(gridObj,i,'duty_nm');
				setCellValue(gridObj,i,'duty_nm',"<div class='gridInput_area' ><input type='text' name='duty_nm' value='"+sTmp+"' style='width:100%;' /></div>");
				
				sTmp = getCellValue(gridObj,i,'sort');
				setCellValue(gridObj,i,'sort',"<div class='gridInput_area' ><input type='text' name='sort' value='"+sTmp+"' class='ime_disabled_num' maxlength='3' style='width:100%;' /></div>");
				
			}
			setCellValueRowsEnd(gridObj);
			
			initIme();
			
		});
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			getDutyList();
		});
		
		$( "#btn_udt" ).button().unbind('click').click(function(){
			var bErr = false;
			$("#f_1 [name='duty_nm']").each(function(i){
				if( isNullInput($("#f_1 [name='duty_nm']").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[직책명]","") %>') ){
					bErr = true;
					return false;
				}
				if( isNullInput($("#f_1 [name='sort']").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[정렬]","") %>') ){
					bErr = true;
					return false;
				}
			});
			
			if(!bErr) goPrc('udt');
			
		});
		
		$( "#btn_add" ).button().unbind('click').click(function(){
			var gridObj_s = {
				id : "g_addDuty"
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'duty_nm',id:'duty_nm',name:'직책명',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'sort',id:'sort',name:'정렬',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				   	
					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				]
				,rows:[]
				,vscroll:false
			};
			
			$('#'+gridObj_s.id).width(300);
			viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
			
			var rowsObj = new Array();
			rowsObj.push({
				grid_idx:0
				
				,duty_nm:"<div class='gridInput_area' ><input type='text' id='duty_nm' name='duty_nm' style='width:100%' /></div>"
				,sort:"<div class='gridInput_area' ><input type='text' id='sort' name='sort' class='ime_disabled_num' maxlength='3' value='1' style='width:100%' /></div>"	
			});
			gridObj_s.rows = rowsObj;
			setGridRows(gridObj_s);
			
			initIme();
			
			dlPop01('dl_addDuty','직책생성',300,150,false);
			
			$( "#btn_ins" ).button().unbind('click').click(function(){
				
				if( isNullInput($('#f_2 #duty_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[직책명]","") %>') ) return false;
				if( isNullInput($('#f_2 #sort'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[정렬]","") %>') ) return false;
				
				var len = $('#'+gridObj.id).data('dataView').getLength();
				
				for(var i=0;i<len;i++){
					if( getCellValue(gridObj,i,'duty_nm') == $('#f_2 #duty_nm').val() ) {
						alert("중복된 직책명 입니다."); 
						return;
					}
				}
				
				goPrc('ins');
			});
		});
		
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		
		var f = null;
		if('ins'==flag){
			f = document.f_2;
		}else{
			f = document.f_1;
		}
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=a0102_p&flag="+flag; 
		f.submit();
	}
	
	
	function getDutyList(){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=dutyList';
		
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
						
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							items.find('item').each(function(i){
								var row_num = $(this).find('row_num').text();
								var duty_cd = $(this).find('duty_cd').text();
								var duty_nm = $(this).find('duty_nm').text();
								var sort = $(this).find('sort').text();
								
								rowsObj.push({
									'grid_idx':i
									
									,'row_num':row_num
									,'duty_cd':duty_cd
									,'duty_nm':duty_nm
									,'sort':sort
								});
							});
						
						}
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						
					});
					
					$( "#btn_add" ).show();
					$( "#btn_modify" ).hide();
					$( "#btn_del" ).hide();
					$( "#btn_cancel" ).hide();
					$( "#btn_udt" ).hide();
					if($('#'+gridObj.id).data('dataView').getLength()>0){
						$( "#btn_modify" ).show();
						$( "#btn_del" ).show();
					}
				}
		, null );
		
		xhr.sendRequest();
	}
</script>

