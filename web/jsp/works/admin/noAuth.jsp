<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String s_user_gb = CommonUtil.isNull(paramMap.get("s_user_gb"));
	
	String aGb[] = null;
	
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_user_gb' name='s_user_gb' value='<%=s_user_gb %>' />
	
</form>

<form id="f_1" name="f_1" method="post" onsubmit="return false;" style='height:100%'>
	<input type='hidden' name='user_gb' value='<%=s_user_gb %>' />
	<input type='hidden' name='menu_m_auth'  />
	<input type='hidden' name='menu_b_auth'  />
		
<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
<%-- 					<span>[<%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.02.GB.0201") %>] <%=CommonUtil.getMessage("USER.GB."+s_user_gb) %></span> --%>
					<span><%=CommonUtil.getMessage("USER.GB."+s_user_gb) %></span>
				</div>
			</h4>	
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<span id='btn_udt' style='display:none'>저장</span>
				</div>
			</h4>
		</td>
	</tr>
</table>
		
</form>
	
<script>
	var TaskNameFormatter = function (row, cell, value, columnDef, dataContext) {
		value = value.replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;");
		
		var dataView = $('#'+gridObj.id).data('dataView');
		
		if (dataContext["c_gb_b"] == "menuM") {
			if (!dataContext._expanded) {
				spacer = "<span class='fancytree-node fancytree-folder fancytree-has-children fancytree-exp-c fancytree-ico-cf'>";
			} else {
				spacer = "<span class='fancytree-node fancytree-expanded fancytree-folder fancytree-has-children fancytree-exp-e fancytree-ico-ef'>";
			}
			spacer += " <span class='fancytree-expander'></span>";
			spacer += " <span class='fancytree-title'>" + value + "</span>";
			spacer += " </span>"
		} else {
			var spacer = "<span style='display:inline-block;height:1px;width:30px'></span>";
			spacer += value;
		}
			
		return spacer; 
	};
	
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
		  		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:TaskNameFormatter,field:'c_gb_nm',id:'c_gb_nm',name:'메뉴',width:250,headerCssClass:'cellCenter'}
		   	
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'c_gb_m',id:'c_gb_m',name:'c_gb_m',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'c_gb_b',id:'c_gb_b',name:'c_gb_b',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		]
		,rows:[]
		,vscroll : false
	};
	
	$(document).ready(function(){
		viewGridChk_1(gridObj,'ly_'+gridObj.id);
		
		if(''!='<%=s_user_gb %>'){
			getNoAuth('<%=s_user_gb %>');
		}
	});
	
	function myFilter(item) {
		if (item.c_gb_b != "menuM") {
			var parent = gridObj.rows[item.c_gb_m_idx-1];
			if(!parent._expanded || parent._expanded == undefined) {
				return false;
			}
		}
		return true;
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	
	function goPrc(flag){
		
		var data = gridObj.rows;
		var sCatGbM = "";
		var sCatGbB = "";
		
		if(data.length>0){
			for(var i = 0; i < data.length; i++){
				if(data[i].chkBox) {
					if(data[i].c_gb_b == 'menuM') {
						sCatGbM += "," + data[i].c_gb_m;
					} else {
// 						if(sCatGbM.indexOf(data[i].c_gb_m) < 0)
							sCatGbB += "," + data[i].c_gb_b;	
					}
				}
			}
			
			if(sCatGbM != "") {
				sCatGbM = sCatGbM.substring(1);
			}
			if(sCatGbB != "") {
				sCatGbB = sCatGbB.substring(1);
			}
		}
		
		var f = document.f_1;
		
		f.menu_m_auth.value = sCatGbM;
		f.menu_b_auth.value = sCatGbB;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=a0902_p&flag="+flag; 
		f.submit();
	}
	
	function getNoAuth(user_gb){
<%-- 		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=subMenuList'; --%>
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=noAuth&s_user_gb='+user_gb;
		
		var xhr = new XHRHandler( url, null, function(){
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
				gridObj.rows = rowsObj;
//	 			setGridRows(gridObj);
				setFilterGridRows(gridObj , myFilter);
				var grid = $('#'+gridObj.id).data('grid');
				var dataView = $('#'+gridObj.id).data('dataView');
				
				//초기 선택
				var rows = [];
				for (var i = 0; i < grid.getDataLength(); i++) {
					if(grid.getDataItem(i).chkBox) {
						rows.push(i);
					}
				}
	 			clearGridSelected(gridObj);
				grid.setSelectedRows(rows);
				
				grid.onClick.subscribe(function (e, args) {
					if ( $(e.target).hasClass("fancytree-title") || $(e.target).hasClass("fancytree-expander") ) {
						clearGridSelected(gridObj);
				    	var item = grid.getDataItem(args.row);
				    	if (item) {
				      		if (!item._expanded) {
				        		item._expanded = true;
				      		} else {
				        		item._expanded = false;
				      		}
				      		dataView.updateItem(item['grid_idx'], item);
				    	}
				    	var rows = [];
						for (var i = 0; i < grid.getDataLength(); i++) {
							if(grid.getDataItem(i).chkBox) {
								rows.push(i);
							}
						}
						clearGridSelected(gridObj);
						grid.setSelectedRows(rows);
						
				    	e.stopImmediatePropagation();
					}
				});
				
				// wire up model events to drive the grid
				dataView.onRowCountChanged.subscribe(function (e, args) {
				  grid.updateRowCount();
				  grid.render();
				});
				
				dataView.onRowsChanged.subscribe(function (e, args) {
				  grid.invalidateRows(args.rows);
				  grid.render();
				});
				
	 			if(rowsObj.length > 0) {
		 			$( "#btn_udt" ).button().show().unbind('click').click(function(){
						goPrc('udt_auth');
					});
	 			}
			});
			
		}, null );
		
		xhr.sendRequest();
	}
	
</script>

