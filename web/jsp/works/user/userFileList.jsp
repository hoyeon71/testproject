<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c+"";
	
	String aGb[] = null;
	
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
			
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' name='user_cd' value='<%=SS_USER_CD %>' />
					
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("CATEGORY.GB.01.GB.0104") %></span>
					</div>
				
				</form>
				
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" enctype="multipart/form-data" >
				<input type='hidden' name='flag' id='flag' />
				<input type='hidden' name='user_cd' value='<%=SS_USER_CD %>' />
				<input type='hidden' id='file_nms' name='file_nms' value='' />
			
				<input type='hidden' id='file_total_size' name='file_total_size'  />
				<input type='hidden' id='file_max_mb' name='file_max_mb'  />
			
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>	
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
					
					<span id='btn_ins' style='display:none'>저장</span>
					<span id='btn_del' style='display:none'>삭제</span>
				</div>
			</h4>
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
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = value;
		var file_nm = getCellValue(gridObj,row,'file_nm');
		
		ret = "<a href='#' onclick=\"fileDown('/users/<%=SS_USER_CD %>','"+file_nm+"');\" />"+value+"</a>";
		
		return ret;
	}
	
	var headerObj = new Array();
	headerObj.push({name:"<div class='gridInput_area' ><input type='file' id='file' name='file' style='width:100%;'  ></div>",id_s:'row_num',id_e:'file_size_mb'});
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter,field:'file_nm',id:'file_nm',name:'파일명',width:160,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'file_size_mb',id:'file_size_mb',name:'용량(MB)',width:70,headerCssClass:'cellCenter',cssClass:'cellRight',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'file_size',id:'file_size',name:'file_size',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,headerRowHeight:30
		,colspan:headerObj
	};
	
	$(document).ready(function(){
		
		viewGrid_1(gridObj,"ly_"+gridObj.id);
		
		var icons = null;
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<span>Upload Max (1 File) : <%=CommonUtil.getFileUploadMaxSizeMb() %>(MB)</span>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
		}).contextmenu(function(e){
			
		});
		
		$('#'+gridObj.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj);
			});
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length==1){
				var file_nm = getCellValue(gridObj,aSelRow[0],'file_nm');
					
				$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					var full_path = '\"<%=CommonUtil.getDefaultFilePathUsers() %>/<%=SS_USER_CD %>/'+file_nm+'\"';
					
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
		
		$( "#btn_ins" ).button().unbind('click').click(function(){
			if( isNullInput($("#f_1 [name='file']"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[첨부파일]","") %>') ) return false;
			
			goPrc('up_file');
		});
		
		$( "#btn_del" ).button().unbind('click').click(function(){
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				
				var sTmp = ""; 
				for(var i=0;i<aSelRow.length;i++){
					if(sTmp!='') sTmp+=',';
					sTmp+=getCellValue(gridObj,aSelRow[i],'file_nm');
				}
				$('#file_nms').val(sTmp);
				if(confirm('<%=CommonUtil.getMessage("DEBUG.07") %>')) goPrc('del_files');
			}else{
				alert('<%=CommonUtil.getMessage("ERROR.25") %>');
				return false;
			}
		});
		
		getUserFileList();
	});
	
	function fileDown(file_path,file_nm){
		var f = document.f_down;
		
		f.file_path.value = file_path;
		f.file_nm.value = file_nm;
		
		f.target = "_blank";
		f.action = "<%=sContextPath %>/common.do?c=c00&a=works.common.fileDown"; 
		f.submit();
	}
	
	
	function goPrc(flag){
		
		var f = document.f_1;
		
		f.flag.value = flag;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c0104_p"; 
		f.submit();
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function getUserFileList(){
		$( "#file" ).val('');
		$( "#btn_ins" ).hide();
		$( "#btn_del" ).hide();
		$('#ly_total_cnt').html('');
		
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userFileList';
		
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
						
						var file_max_mb = items.attr('file_max_mb');
						var file_total_size = '0';
						var file_total_size_mb = '0';
						
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
							
							file_total_size = $(this).find('file_total_size').text();
							file_total_size_mb = $(this).find('file_total_size_mb').text();
							
							$( "#btn_del" ).show();
							
						}
						$('#ly_total_cnt').html(file_total_size_mb+'/'+file_max_mb+'(MB)');
						if(file_max_mb!='0') $( "#btn_ins" ).show();
						
						$('#file_max_mb').val(file_max_mb);
						$('#file_total_size').val(file_total_size);
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						
					});
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>

