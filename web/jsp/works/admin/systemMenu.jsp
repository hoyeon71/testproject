<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	String layout_gb = CommonUtil.isNull(paramMap.get("layout_gb"));
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='layout_gb' name='layout_gb' value='<%=layout_gb %>' />
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='title_area' > 
					<span><%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.08.GB.0803") %></span>
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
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


<div id="dl_addCode" style='overflow:hidden;display:none;padding:0;'>
	<form id="f_2" name="f_2" method="post" onsubmit="return false;">
		<div id="g_addCode" class="ui-widget-header ui-corner-all" style='width:600px;height:104px;'></div>
			
		<h5 class="ui-widget-header ui-corner-all" >
			<div align='right' class='btn_area_s' >
				<span id='btn_ins' >저장</span>
			</div>
		</h5>
	</form>
</div>


<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
	   		{formatter:gridCellNoneFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'system_gb_id_udt',id:'system_gb_id_udt',name:'아이디',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'system_gb_nm',id:'system_gb_nm',name:'시스템명',width:200,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'sort',id:'sort',name:'정렬',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'use_yn_nm',id:'use_yn_nm',name:'사용',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'system_gb_cd',id:'system_gb_cd',name:'system_gb_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'use_yn',id:'use_yn',name:'use_yn',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'system_gb_id',id:'system_gb_id',name:'system_gb_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll:false
	};
	
	$(document).ready(function(){
		$( "#btn_add" ).show();
		$( "#btn_modify" ).hide();
		$( "#btn_del" ).hide();
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		
		viewGrid_1(gridObj,"ly_"+gridObj.id);
		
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
		
		getCodeList();
		
		
		$( "#btn_del" ).button().unbind('click').click(function(){
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				
				$('#hid_inputs').empty();
				for(var i=0;i<aSelRow.length;i++){
					var sTmp = ""; 
						
					sTmp ="<input type='hidden' name='system_gb_cd' value='"+getCellValue(gridObj,aSelRow[i],'system_gb_cd')+"'  />";
					$('#hid_inputs').append(sTmp);
					
					sTmp ="<input type='hidden' name='system_gb_nm' value='"+getCellValue(gridObj,aSelRow[i],'system_gb_nm')+"'  />";
					$('#hid_inputs').append(sTmp);
					
					sTmp ="<input type='hidden' name='system_gb_id' value='"+getCellValue(gridObj,aSelRow[i],'system_gb_id')+"'  />";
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
				
				sTmp = "<input type='hidden' id='system_gb_cd"+i+"' name='system_gb_cd' value='"+getCellValue(gridObj,i,'system_gb_cd')+"'  />";
				$('#hid_inputs').append(sTmp);
				
				sTmp = "<input type='hidden' id='system_gb_id"+i+"' name='system_gb_id' value='"+getCellValue(gridObj,i,'system_gb_id')+"'  />";
				$('#hid_inputs').append(sTmp);
				
				sTmp = "";
				
				sTmp = getCellValue(gridObj,i,'system_gb_id_udt');
				setCellValue(gridObj,i,'system_gb_id_udt',"<div class='gridInput_area' ><input type='text' name='system_gb_id_udt' value='"+sTmp+"' style='width:100%;' /></div>");
				
				sTmp = getCellValue(gridObj,i,'system_gb_nm');
				setCellValue(gridObj,i,'system_gb_nm',"<div class='gridInput_area' ><input type='text' name='system_gb_nm' value='"+sTmp+"' style='width:100%;' /></div>");
				
				sTmp = getCellValue(gridObj,i,'sort');
				setCellValue(gridObj,i,'sort',"<div class='gridInput_area' ><input type='text' name='sort' value='"+sTmp+"' class='ime_disabled_num' maxlength='3' style='width:100%;' /></div>");
				
				sTmp = "";
				sTmp += "<div ><select name='use_yn' id='use_yn"+i+"' style='width:100%;'><option value='N'>N</option><option value='Y'>Y</option></select></div>";
				setCellValue(gridObj,i,'use_yn_nm',sTmp);
				
				setCellValueRowEnd(gridObj,i);
// 				setSelectedValue(document.getElementById('menu_id'+i),getCellValue(gridObj,i,'menu_id'));
				setSelectedValue(document.getElementById('use_yn'+i),getCellValue(gridObj,i,'use_yn'));
			}
			
			initIme();
			
		});
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			getCodeList();
		});
		
		$( "#btn_udt" ).button().unbind('click').click(function(){
			var bErr = false;
			$("#f_1 [name='system_gb_nm']").each(function(i){
				if( isNullInput($("#f_1 [name='system_gb_nm']").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시스템명]","") %>') ){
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
				id : "g_addCode"
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'system_gb_id',id:'system_gb_id',name:'아이디',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'system_gb_nm',id:'system_gb_nm',name:'시스템명',width:200,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'sort',id:'sort',name:'정렬',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'use_yn_nm',id:'use_yn_nm',name:'사용',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}

					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				]
				,rows:[]
			};
			
			viewGrid_1(gridObj_s,null);
			
			var rowsObj = new Array();
			rowsObj.push({
				grid_idx:0
				
				,system_gb_id:"<div class='gridInput_area' ><input type='text' id='system_gb_id' name='system_gb_id' style='width:100%' /></div>"
				,system_gb_nm:"<div class='gridInput_area' ><input type='text' id='system_gb_nm' name='system_gb_nm' style='width:100%' /></div>"
				,sort:"<div class='gridInput_area' ><input type='text' id='sort' name='sort' class='ime_disabled_num' maxlength='3' value='1' style='width:100%' /></div>"
				,use_yn_nm:"<div ><select name='use_yn' id='use_yn' style='width:100%;'><option value='Y'>Y</option><option value='N'>N</option></select></div>"
				
			});
			gridObj_s.rows = rowsObj;
			setGridRows(gridObj_s);
			
			initIme();
			
			dlPop01('dl_addCode','시스템구분메뉴생성',600,150,false);
			
			$( "#btn_ins" ).button().unbind('click').click(function(){
				
				if( isNullInput($('#f_2 #system_gb_id'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[아이디]","") %>') ) return false;
				if( isNullInput($('#f_2 #system_gb_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시스템명]","") %>') ) return false;
				if( isNullInput($('#f_2 #sort'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[정렬]","") %>') ) return false;
				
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
		f.action = "<%=sContextPath %>/works.do?c=a0803_p&flag="+flag; 
		f.submit();
	}
	
	
	function getCodeList(){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=systemMenuList';
		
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
								var row_num 		= $(this).find('row_num').text();
								var system_gb_cd 	= $(this).find('system_gb_cd').text();
								var system_gb_nm 	= $(this).find('system_gb_nm').text();
								var system_gb_id 	= $(this).find('system_gb_id').text();
								var sort 			= $(this).find('sort').text();
								var use_yn 			= $(this).find('use_yn').text();
								
								rowsObj.push({
									'grid_idx':i
									,'row_num':row_num
									,'system_gb_cd':system_gb_cd
									,'system_gb_nm':system_gb_nm
									,'system_gb_id':system_gb_id
									,'system_gb_id_udt':system_gb_id
									,'sort':sort
									,'use_yn':use_yn
									,'use_yn_nm':use_yn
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

