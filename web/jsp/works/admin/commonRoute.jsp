<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c 		= CommonUtil.isNull(paramMap.get("c")); // 21.06.25 (jsc) c = a0303
	String gridId 	= "g_"+c; // 21.06.25 (jsc) gridId = g_a0303
	
	String aGb[] 	= null;
	
%>
<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	
</form>
	
<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
					<span>공통접근경로</span>
				</div>
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
<!-- 				<input type='hidden' id='flag' 			name='flag' 			value='' /> --> 
				<input type='hidden' id='c_cd' 			name='c_cd' 			value='' />
				
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>
			<form id="f_2" name="f_2" method="post" onsubmit="return false;">
				<div id='hid_inputs' style='display:none;'></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<span id='btn_add' 		style='display:none'>	저장	</span>
					<span id='btn_del' 		style='display:none'>	삭제	</span>
					<span id='btn_udt' 		style='display:none'>	수정	</span>
					<span id='btn_cancel' 	style='display:none'>	취소	</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<script>
	var headerObj = new Array();
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_dir_nm' name='dir_nm' style='width:100%;' class='cl_ins' placeholder='저장시 경로 마지막에 \*가(이) 자동으로 붙습니다.' ></div>",id_s:'dir_nm',id_e:'dir_nm'});
	
	var gridObj = { 
		id : "<%=gridId %>"
		,colModel:[
	   		{formatter:gridCellNoneFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'} 
	   		,{formatter:gridCellNoneFormatter,field:'dir_nm',id:'dir_nm',name:'공통경로',width:400,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   	 
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'dir_common_cd',id:'dir_common_cd',name:'dir_common_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll : false
		,colspan:headerObj
	};
	
	$(document).ready(function(){
		$( "#btn_add" ).show();
		$( "#btn_del" ).show();

		/* viewGridChk_1(gridObj,"ly_"+gridObj.id,{enableColumnReorder:true},'AUTO'); */
		viewGrid_1(gridObj,"ly_"+gridObj.id,{enableColumnReorder:true},'AUTO');
		
		getDirList();
		
		//저장버튼
		$( "#btn_add" ).button().unbind('click').click(function(){
			var input_dir = i_dir_nm.value;
			
			if( isNullInput($('#i_dir_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[경로]","") %>') ) return false;
			
			var last_check = input_dir.charAt(input_dir.length-1);
			
			if("*" == last_check){
				goPrc('ins');
			}else{
				i_dir_nm.value += "*";
				goPrc('ins');
			}
		});
		
		//삭제버튼
		$( "#btn_del" ).button().unbind('click').click(function(){
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			
			if(aSelRow.length>0){
				
				var aHtml = [];
				for(var i=0;i<aSelRow.length;i++){
					var sTmp = ""; 
						
					aHtml.push("<input type='hidden' name='dir_nm' 			value='"+getCellValue(gridObj,aSelRow[i],'dir_nm')+"'  />");
					aHtml.push("<input type='hidden' name='dir_common_cd' 	value='"+getCellValue(gridObj,aSelRow[i],'dir_common_cd')+"'  />");
				}
				$('#hid_inputs').html(aHtml.join(''));
				
				if(confirm('<%=CommonUtil.getMessage("DEBUG.07") %>')) goPrc('del');
				
			}else{
				alert('<%=CommonUtil.getMessage("ERROR.25") %>');
				return false;
			}
			
		});
		
		// 더블클릭으로 수정
		$('#'+gridObj.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			if(gridObj.udtIdx==cell.row) return false;
			
			clearGridSelected(gridObj);
			setGridSelectedRow(gridObj,cell.row);
			
			gridObj.udtIdx 		= cell.row;
			gridObj.udt_row_org = $.extend(true,{},gridObj.rows[gridObj.udtIdx]);
			
			var grid_idx 		= getCellValue(gridObj,gridObj.udtIdx,'grid_idx');
			var dir_common_cd 	= getCellValue(gridObj,gridObj.udtIdx,'dir_common_cd');
			var dir_nm 			= getCellValue(gridObj,gridObj.udtIdx,'dir_nm');
			
			setCellValue(gridObj,gridObj.udtIdx,'dir_common_cd',"<div class='gridInput_area' ><input type='text' id='dir_common_cd"+grid_idx+"' name='dir_common_cd' class='ime_disabled' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'dir_nm',"<div class='gridInput_area' ><input type='text' id='dir_nm"+grid_idx+"' name='dir_nm' class='ime_disabled' style='width:100%;' /></div>");
			
			setCellValueRowEnd(gridObj,gridObj.udtIdx);
			
			$('#dir_common_cd'+grid_idx).val(dir_common_cd);
			$('#dir_nm'+grid_idx).val(dir_nm);
			
			console.log(grid_idx);
			
			$('.cl_ins').prop('disabled',true);
			initIme();
			
			$( "#btn_del" ).hide();
			$( "#btn_add" ).hide();
			$( "#btn_cancel" ).show();
			$( "#btn_udt" ).show();
			
			gridObj.sortOff='Y';

			//수정버튼
			$( "#btn_udt" ).button().unbind('click').click(function(){
				$('#hid_inputs').empty();
				
				var input_dir = $('#dir_nm'+grid_idx).val();
				var last_check = input_dir.charAt(input_dir.length-1);
				
				if( isNullInput($('#dir_nm'+grid_idx),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[경로]","") %>') ) return false;
				
				if("*" == last_check){
					goPrc('udt');
				}else{
					input_dir += "*";
					$('#dir_nm'+grid_idx).val(input_dir);
					goPrc('udt');
				}
			});
		});
		
		//취소버튼
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			clearModify();
		});
		
		
		$('.cl_ins').focusin(function(e){
			clearGridSelected(gridObj);
			
			initBtn();
		});
		
		$('#'+gridObj.id).data('grid').onSelectedRowsChanged.subscribe(function (e, args) {
			if(gridObj.udtIdx > -1){
				var aSelRow = new Array;
				aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
				for(var i=0;i<aSelRow.length;i++){
					if(gridObj.udtIdx!=aSelRow[i]){
						clearModify();
						return false;
					}
				}
			}
		});
		
	});
	
	function clearModify(){
		var idx = gridObj.udtIdx;
		if(idx>-1){
			gridObj.rows[idx] = $.extend(true,{},gridObj.udt_row_org);
			setGridRow(gridObj,idx,gridObj.rows[idx]);
		}
		
		initBtn();
	}
	
	function initBtn(){
		gridObj.udtIdx = -1;
		gridObj.udt_row_org = {};
		
		$( "#btn_add" ).show();
		$( "#btn_del" ).show();
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		
		$('.cl_ins').prop('disabled',false);
		
		gridObj.sortOff='N';
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=a0304&layout_gb=A02"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		var f = null;
		if('ins'==flag||'udt'==flag){
			f = document.f_1;
		}else{
			f = document.f_2;
		}
		
		try{viewProgBar(true);}catch(e){}

		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=a0304_p&flag="+flag;   
		f.submit();
	}
	
	function getDirList(){
		
		<%-- var url = '<%=sContextPath %>/common.do?c=cData&itemGb=ownerList'; --%>
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=dirList';
		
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
								var dir_nm 			= $(this).find('dir_nm').text();
								var dir_common_cd 	= $(this).find('dir_common_cd').text();
								
								rowsObj.push({
									'grid_idx'	:i
									,'row_num'	:i+1
									,'dir_nm'	:dir_nm
									,'dir_common_cd' : dir_common_cd
								});
							});
						}
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						
					});
					
					$( "#btn_add" ).show();
				}
		, null );
		
		xhr.sendRequest();
	}
</script>

