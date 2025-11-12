<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	
	String s_c_gb = CommonUtil.isNull(paramMap.get("s_c_gb"));
	String layout_gb = CommonUtil.isNull(paramMap.get("layout_gb"));
	
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_c_gb' name='s_c_gb' value='<%=s_c_gb %>' />
	
	<input type='hidden' id='itemEtc' name='itemEtc' value='<%=s_c_gb %>' />
	<input type='hidden' id='layout_gb' name='layout_gb' value='<%=layout_gb %>' />
</form>
	
<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
					<span>[<%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB.0302") %>] <%=CommonUtil.getMessage("CUSTOM.PROP.GB."+s_c_gb) %></span>
				</div>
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
					<span id='btn_modify' style='display:none'>편집</span>
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>저장</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
	   		{formatter:gridCellNoneFormatter,field:'prop_nm',id:'prop_nm',name:'Code',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'_prop_v',id:'_prop_v',name:'Code Value',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'prop_k',id:'prop_k',name:'prop_k',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'prop_v',id:'prop_v',name:'prop_v',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll : false
	};
	
	$(document).ready(function(){
		$( "#btn_modify" ).hide();
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		
		viewGrid_1(gridObj,"ly_"+gridObj.id);
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
		}).contextmenu(function(e){
			
		});
		
		getPropDetail();
		
		$( "#btn_modify" ).button().unbind('click').click(function(){
			
			$(this).hide();
			$( "#btn_cancel" ).show();
			$( "#btn_udt" ).show();
			
			var len = $('#'+gridObj.id).data('dataView').getLength();
			
			$('#hid_inputs').empty();
			for(var i=0;i<len;i++){
				var sTmp = ""; 
				
				var prop_k = getCellValue(gridObj,i,'prop_k');
				
				sTmp = "<input type='hidden' id='prop_k"+i+"' name='prop_k' value='"+prop_k+"'  />";
				$('#hid_inputs').append(sTmp);
				
				if(prop_k=='Q_JOB_YN'){
					setCellValue(gridObj,i,'_prop_v',"<div ><select id='prop_v"+i+"' name='prop_v' style='width:100%;' /><option value='N'>N</option><option value='Y'>Y</option></select></div>");
				}else if(prop_k=='Q_JOB_NDR_YN'){
					setCellValue(gridObj,i,'_prop_v',"<div ><select id='prop_v"+i+"' name='prop_v' style='width:100%;' /><option value='N'>N</option><option value='Y'>Y</option></select></div>");
				}else if(prop_k=='SS_EXPIRE_YN'){
					setCellValue(gridObj,i,'_prop_v',"<div ><select id='prop_v"+i+"' name='prop_v' style='width:100%;' /><option value='N'>N</option><option value='Y'>Y</option></select></div>");
				}else if(prop_k=='Q_SYNC_USER_YN'){
					setCellValue(gridObj,i,'_prop_v',"<div ><select id='prop_v"+i+"' name='prop_v' style='width:100%;' /><option value='N'>N</option><option value='Y'>Y</option></select></div>");
				}else if(prop_k=='Q_JOB_SUB_LOG_YN'){
					setCellValue(gridObj,i,'_prop_v',"<div ><select id='prop_v"+i+"' name='prop_v' style='width:100%;' /><option value='N'>N</option><option value='Y'>Y</option><option value='R'>R</option></select></div>");
				}
				
				setCellValueRowEnd(gridObj,i);
				$("#prop_v"+i).val(getCellValue(gridObj,i,'prop_v'));
				
			}
			initIme();
			
		});
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			getPropDetail();
		});
		
		$( "#btn_udt" ).button().unbind('click').click(function(){
			var bErr = false;
			$("#f_1 [name='prop_v']").each(function(i){
				if( isNullInput($("#f_1 [name='prop_v']").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Code Value]","") %>') ){
					bErr = true;
					return false;
				}
			});
			
			if(!bErr) goPrc('udt');
			
		});
		
		//행 더블클릭시 편집모드
		$('#'+gridObj.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			$(this).hide();
			$( "#btn_cancel" ).show();
			$( "#btn_udt" ).show();
			$( "#btn_modify" ).hide(); 
			
			var len = $('#'+gridObj.id).data('dataView').getLength();
			
			$('#hid_inputs').empty();
			for(var i=0;i<len;i++){
				var sTmp = ""; 
				
				var prop_k = getCellValue(gridObj,i,'prop_k');
				
				sTmp = "<input type='hidden' id='prop_k"+i+"' name='prop_k' value='"+prop_k+"'  />";
				$('#hid_inputs').append(sTmp);
				
				if(prop_k=='Q_JOB_YN'){
					setCellValue(gridObj,i,'_prop_v',"<div ><select id='prop_v"+i+"' name='prop_v' style='width:100%;' /><option value='N'>N</option><option value='Y'>Y</option></select></div>");
				}else if(prop_k=='Q_JOB_NDR_YN'){
					setCellValue(gridObj,i,'_prop_v',"<div ><select id='prop_v"+i+"' name='prop_v' style='width:100%;' /><option value='N'>N</option><option value='Y'>Y</option></select></div>");
				}else if(prop_k=='SS_EXPIRE_YN'){
					setCellValue(gridObj,i,'_prop_v',"<div ><select id='prop_v"+i+"' name='prop_v' style='width:100%;' /><option value='N'>N</option><option value='Y'>Y</option></select></div>");
				}else if(prop_k=='Q_SYNC_USER_YN'){
					setCellValue(gridObj,i,'_prop_v',"<div ><select id='prop_v"+i+"' name='prop_v' style='width:100%;' /><option value='N'>N</option><option value='Y'>Y</option></select></div>");
				}else if(prop_k=='Q_JOB_SUB_LOG_YN'){
					setCellValue(gridObj,i,'_prop_v',"<div ><select id='prop_v"+i+"' name='prop_v' style='width:100%;' /><option value='N'>N</option><option value='Y'>Y</option><option value='R'>R</option></select></div>");
				}
				
				setCellValueRowEnd(gridObj,i);
				$("#prop_v"+i).val(getCellValue(gridObj,i,'prop_v'));
				
			}
			initIme();
			
		});
		
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=a0302_p&flag="+flag; 
		f.submit();
	}
	
	
	function getPropDetail(){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=propConfDetail';
		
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
							items.find('item').each(function(i){
								var prop_nm = $(this).find('prop_nm').text();
								var prop_k = $(this).find('prop_k').text();
								var prop_v = $(this).find('prop_v').text();
								
								var _prop_v = prop_v;
								
								if(prop_k=='Q_JOB_YN'){
									<%if("DR".equals(CommonUtil.getMessage("SYSTEM.GB"))){%>
									_prop_v += ' [ <%=CommonUtil.getCustomCodeSV("Q_HOST_DR") %> ]';
									<%}else{%>
									_prop_v += ' [ <%=CommonUtil.getCustomCodeSV("Q_HOST") %> ]';
									<%}%>
									
								}
								
								rowsObj.push({
									'grid_idx':i
									
									,'prop_nm':prop_nm
									,'_prop_v':_prop_v
									
									,'prop_k':prop_k
									,'prop_v':prop_v
									
								});
							});
						
						}
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						
					});
					
					$( "#btn_modify" ).hide();
					$( "#btn_cancel" ).hide();
					$( "#btn_udt" ).hide();
					if($('#'+gridObj.id).data('dataView').getLength()>0){
						$( "#btn_modify" ).show();
					}
				}
		, null );
		
		xhr.sendRequest();
	}
</script>

