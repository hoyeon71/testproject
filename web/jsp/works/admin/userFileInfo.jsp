<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId_1 = "g_"+c+"_1";
	String gridId_2 = "g_"+c+"_2";
	
	String aGb[] = null;
	
	List<CommonBean> deptList = CommonUtil.getDeptList();
%>

<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td style='vertical-align:top;width:350px;' >

<table class='sub_table'  style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					
					<div id='t_<%=gridId_1 %>' class='title_area' >
						<span>사용자 파일용량</span>
					</div>
				</form>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId_1 %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<div id="<%=gridId_1 %>" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>저장</span>
				</div>
			</h4>
		</td>
	</tr>	
</table>		
		
		</td>
		<td style='vertical-align:top;width:5px;' >
			
		</td>
		<td style='vertical-align:top;' >

<table class='sub_table' style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<div id='t_<%=gridId_2 %>' class='title_area' >
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId_2 %>' style='vertical-align:top;' >
			<form id="f_2" name="f_2" method="post" onsubmit="return false;" >
				<input type='hidden' id='file_nms' name='file_nms' value='' />
				
				<div id="<%=gridId_2 %>" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt_2' style='padding-top:5px;float:left;'></div>
				
					<span id='btn_del' style='display:none'>삭제</span>
				</div>
			</h4>
		</td>
	</tr>	
</table>		
		
		</td>
	</tr>
</table>

<form id="f_down" name="f_down" method="post" onsubmit="return false;" >
	<input type="hidden" id="file_path" name="file_path"  />
	<input type="hidden" id="file_nm" name="file_nm"  />
</form>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">전체선택</a></li>
	<li id='contextMenu_01_02' ><a href="#">경로복사</a></li>
</ul>

<script>
	function gridCellCustomFormatter_1(row,cell,value,columnDef,dataContext){
		var ret = value;
		var dept_nm = getCellValue(gridObj_1,row,'dept_nm');
		var user_nm = getCellValue(gridObj_1,row,'user_nm');
		var user_cd = getCellValue(gridObj_1,row,'user_cd');
		var user_info = '['+dept_nm+'] '+user_nm;
		ret = "<a href='#' onclick=\"goSearch_2('"+user_cd+"','"+user_info+"');\" />"+value+"</a>";
		
		return ret;
	}
	var gridObj_1 = {
		id : "<%=gridId_1 %>"
		,colModel:[
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'dept_nm',id:'dept_nm',name:'부서',width:120,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellCustomFormatter_1,field:'user_nm',id:'user_nm',name:'사용자',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'file_max_mb',id:'file_max_mb',name:'용량(MB)',width:70,headerCssClass:'cellCenter',cssClass:'cellRight',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,udt_row_org:{}
		,udtIdx:-1
	};
	
	function gridCellCustomFormatter_2(row,cell,value,columnDef,dataContext){
		var ret = value;
		var file_nm = getCellValue(gridObj_2,row,'file_nm');
		
		ret = "<a href='#' onclick=\"fileDown('/users/"+gridObj_2.user_cd+"','"+file_nm+"');\" />"+value+"</a>";
		
		return ret;
	}
	var gridObj_2 = {
		id : "<%=gridId_2 %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter_2,field:'file_nm',id:'file_nm',name:'파일명',width:160,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'file_size_mb',id:'file_size_mb',name:'용량(MB)',width:70,headerCssClass:'cellCenter',cssClass:'cellRight',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'file_size',id:'file_size',name:'file_size',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,user_cd:''
	};
	
	$(document).ready(function(){
		
		viewGrid_1(gridObj_1,"ly_"+gridObj_1.id);
		viewGrid_1(gridObj_2,"ly_"+gridObj_2.id);
		
		var icons = null;
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_dept_cd' name='s_dept_cd' ><option value=''>:: 부서전체 ::</option>";
		<%
		for(int i=0;i<deptList.size();i++){
		%>
		icons += "<option value='<%=deptList.get(i).getDept_cd() %>' ><%=CommonUtil.isNull(deptList.get(i).getDept_nm()) %></option>";	
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#t_'+gridObj_1.id).append(icons);
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
		}).contextmenu(function(e){
			
		});
		
		$('#'+gridObj_2.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj_2);
			});
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj_2.id).data('grid').getSelectedRows();
			if(aSelRow.length==1){
				var file_nm = getCellValue(gridObj_2,aSelRow[0],'file_nm');
					
				$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					var full_path = '\"<%=CommonUtil.getDefaultFilePathUsers() %>/'+gridObj_2.user_cd+'/'+file_nm+'\"';
					
					if (window.clipboardData) {
						window.clipboardData.clearData("Text");
						window.clipboardData.setData("Text", full_path);
					}else{
						window.prompt("Copy to clipboard: Ctrl+C, Enter",full_path);
					}
				});
				
			}else{
				$('#contextMenu_01_02').addClass('ui-state-disabled').unbind('click');
			}
			
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$("#s_dept_cd").unbind('change').change(function() {
			goSearch_1();
		});
		
		$('#'+gridObj_1.id).data('grid').onSelectedRowsChanged.subscribe(function (e, args) {
			
			if(gridObj_1.udtIdx > -1){
				var aSelRow = new Array;
				aSelRow = $('#'+gridObj_1.id).data('grid').getSelectedRows();
				for(var i=0;i<aSelRow.length;i++){
					if(gridObj_1.udtIdx!=aSelRow[i]){
						clearModify();
						return false;
					}
				}
			}
			
		});
		$('#'+gridObj_1.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj_1.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			if(gridObj_1.udtIdx==cell.row) return false;
			
			clearGridSelected(gridObj_1);
			setGridSelectedRow(gridObj_1,cell.row);
			
			gridObj_1.udtIdx = cell.row;
			gridObj_1.udt_row_org = $.extend(true,{},gridObj_1.rows[gridObj_1.udtIdx]);
			
			var grid_idx = getCellValue(gridObj_1,gridObj_1.udtIdx,'grid_idx');
			
			var user_cd = getCellValue(gridObj_1,gridObj_1.udtIdx,'user_cd');
			var file_max_mb = getCellValue(gridObj_1,gridObj_1.udtIdx,'file_max_mb');
			
			setCellValue(gridObj_1,gridObj_1.udtIdx,'file_max_mb',"<div class='gridInput_area' ><input type='hidden' id='user_cd"+grid_idx+"' name='user_cd' /><input type='text' id='file_max_mb"+grid_idx+"' name='file_max_mb' maxlength=4 class='ime_disabled_num' style='width:100%;' /></div>");
			
			setCellValueRowEnd(gridObj_1,gridObj_1.udtIdx);
			
			initIme();
			
			$('#user_cd'+grid_idx).val(user_cd);
			$('#file_max_mb'+grid_idx).val(file_max_mb);
			
			$( "#btn_cancel" ).show();
			$( "#btn_udt" ).show();
			
			gridObj_1.sortOff='Y';
		});
		
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			clearModify();
		});
		
		$( "#btn_udt" ).button().unbind('click').click(function(){
			
			if( isNullInput($("#f_1 [name='file_max_mb']"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[용량(MB)]","") %>') ) return false;
			
			var f = document.f_1;
				
			try{viewProgBar(true);}catch(e){}
			f.target = prcFrameId;
			f.action = "<%=sContextPath %>/works.do?c=a0104_p&flag=udt_file_mb"; 
			f.submit();
			
		});
		
		$( "#btn_del" ).button().unbind('click').click(function(){
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj_2.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				
				var sTmp = ""; 
				for(var i=0;i<aSelRow.length;i++){
					if(sTmp!='') sTmp+=',';
					sTmp+=getCellValue(gridObj_2,aSelRow[i],'file_nm');
				}
				$('#file_nms').val(sTmp);
				if(confirm('<%=CommonUtil.getMessage("DEBUG.07") %>')){
					var f = document.f_2;
					
					try{viewProgBar(true);}catch(e){}
					f.target = prcFrameId;
					f.action = "<%=sContextPath %>/works.do?c=a0104_p&flag=del_files&user_cd="+gridObj_2.user_cd; 
					f.submit();
				};
			}else{
				alert('<%=CommonUtil.getMessage("ERROR.25") %>');
				return false;
			}
		});
		
		goSearch_1();
	});
	
	function fileDown(file_path,file_nm){
		var f = document.f_down;
		
		f.file_path.value = file_path;
		f.file_nm.value = file_nm;
		
		f.target = "_blank";
		f.action = "<%=sContextPath %>/common.do?c=c00&a=works.common.fileDown"; 
		f.submit();
	}
	
	function clearModify(){
		var idx = gridObj_1.udtIdx;
		if(idx>-1){
			gridObj_1.rows[idx] = $.extend(true,{},gridObj_1.udt_row_org);
			setGridRow(gridObj_1,idx,gridObj_1.rows[idx]);
			
			gridObj_1.udtIdx = -1;
			gridObj_1.udt_row_org = {};
			
		}
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		
		gridObj_1.sortOff='N';
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goSearch_1(){
		
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		gridObj_1.udtIdx = -1;
		gridObj_1.udt_row_org = {};
		gridObj_1.sortOff='N';
		
		getDeptUserList();
	}
	
	function goSearch_2(user_cd, user_info){
		$('#t_'+gridObj_2.id).html(user_info);
		
		getUserFileList(user_cd);
	}
	
	function getDeptUserList(){
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=deptUserList&s_use_yn=Y';
		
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
						gridObj_1.rows = rowsObj;
						setGridRows(gridObj_1);
						
					});
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getUserFileList(user_cd){
		$( "#btn_del" ).hide();
		$('#ly_total_cnt_2').html('');
		
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userFileList&user_cd='+user_cd;
		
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
						
						var file_max_mb = items.attr('file_max_mb');
						var file_total_size_mb = '0';
						
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
							
							file_total_size_mb = $(this).find('file_total_size_mb').text();
							
							$( "#btn_del" ).show();
							
						}
						$('#ly_total_cnt_2').html(file_total_size_mb+'/'+file_max_mb+'(MB)');
						
						gridObj_2.user_cd = user_cd;
						
						gridObj_2.rows = rowsObj;
						setGridRows(gridObj_2);
						
					});
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>

