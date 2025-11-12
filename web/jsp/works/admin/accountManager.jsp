<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c 		= CommonUtil.isNull(paramMap.get("c")); 
	String gridId 	= "g_"+c; 
	
	String aGb[] 	= null;
	
%>
<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	
</form>
	
<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
					<span>수집제외계정</span>
				</div>
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<input type='hidden' id='flag' 			name='flag' 			value='' />
				<input type='hidden' id='c_cd' 			name='c_cd' 			value='' />
				
				<div id='hid_inputs' style='display:none;'></div>
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<span id='btn_add' style='display:none'>저장</span>  
				</div>
			</h4>
		</td>
	</tr>
</table>

<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
	   		{formatter:gridCellNoneFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'} 
	   		,{formatter:gridCellNoneFormatter,field:'owner',id:'owner',name:'계정명',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   	 
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll : false
	};
	
	$(document).ready(function(){
		$( "#btn_add" ).show();

		/* viewGridChk_1(gridObj,"ly_"+gridObj.id); */
		viewGridChk_1(gridObj,"ly_"+gridObj.id,{enableColumnReorder:true},'AUTO');
		
		getOwnerList();
		
		
		$( "#btn_add" ).button().unbind('click').click(function(){
			
			goPrc('add_owner');
			
		});
		
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=a0303&layout_gb=A02"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		var f 		= document.f_1;
		var aSelRow = new Array;
		aSelRow 	= $('#'+gridObj.id).data('grid').getSelectedRows();
		
		var owners 	= "";
		if(aSelRow.length>0){
			
			for(var j=0;j<aSelRow.length;j++){						
				owners += getCellValue(gridObj,aSelRow[j],'owner');
				owners += ",";		
			}
		}
 
		f.c_cd.value = owners;
		
		if ( owners == '' ) {
			f.flag.value = 'delete_owner';
		} else {
			f.flag.value = flag;
		}
		
		try{viewProgBar(true);}catch(e){}
		
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=a0303_p";  
		f.submit();
	}
	
	function getOwnerList(){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=ownerList';
		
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
								var owner 		= $(this).find('owner').text();
								var row_num 	= $(this).find('row_num').text();
								var ch_owner 	= $(this).find('ch_owner').text();
								
								rowsObj.push({
									'grid_idx'	:i
									,'row_num'	:row_num
									,'owner'	:owner 
									,'ch_owner'	:ch_owner 
								});
							});
						}
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						
						<%-- 21.07.01(jsc) 체크박스 체크상태로 보여주는 로직 추가 --%>
						var len = $('#'+gridObj.id).data('dataView').getLength();
						
						var rowIdxs = []; 
						for(var i=0;i<len;i++){
							var chk_ch_owner 	= getCellValue(gridObj,i,'ch_owner'); 
							var chk_owner 		= getCellValue(gridObj,i,'owner'); 
							
							if(chk_ch_owner == chk_owner){
								rowIdxs.push(i);
							} 
						}
						setGridSelectedRows(gridObj,rowIdxs);
						<%-- 21.07.01(jsc) 체크박스 체크상태로 보여주는 로직 추가 --%>
					});
					
					$( "#btn_add" ).show();
				}
		, null );
		
		xhr.sendRequest();
	}
</script>

