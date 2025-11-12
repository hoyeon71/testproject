<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c+"";
	
	String aGb[] = null;
	
	String s_login_ymd = CommonUtil.isNull(paramMap.get("s_login_ymd"),CommonUtil.getCurDate("YMD"));
	String e_login_ymd = CommonUtil.isNull(paramMap.get("e_login_ymd"),CommonUtil.getCurDate("YMD"));
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
			
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.01.GB.0105") %></span>
					</div>
				
				</form>
				
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;"  >
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>	
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
					<span id='btn_excel' style='display:none' >Excel Export</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'ins_date',id:'ins_date',name:'로그인일시',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'이름',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'user_id',id:'user_id',name:'아이디',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'dept_nm',id:'dept_nm',name:'부서',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'user_gb',id:'user_gb',name:'권한',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'duty_nm',id:'duty_nm',name:'직책',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'ins_user_ip',id:'ins_user_ip',name:'IP',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'login_cd',id:'login_cd',name:'login_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
		
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');  
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "~ <input type='text' id='e_login_ymd' name='e_login_ymd' style='width:70px;' value='<%=e_login_ymd %>' />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "일자 : <input type='text' id='s_login_ymd' name='s_login_ymd' style='width:70px;' value='<%=s_login_ymd %>'  />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		setDpCalUserLoginYmds('s_login_ymd');
		$("#s_login_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','<%=CommonUtil.getCurDate("YMD") %>');
		});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getUserLoginList();
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
		}).contextmenu(function(e){
			
		});
		
		getUserLoginList();
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
		});
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goExcel(){
		var f_s = document.f_s;
		
		f_s.target = "_blank";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_excel"; 
		f_s.submit();
	}
	
	function getUserLoginList(){
		$('#ly_total_cnt').html('');
		$( "#btn_excel" ).hide();
		
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userLoginList';
		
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
							$( "#btn_excel" ).show();
						}
						
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						
						//컬럼 자동 조정 기능
						$('body').resizeAllColumns();
					});
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function setDpCalUserLoginYmds(id){
		$( "#"+id ).data('dp_disable',false);
		$( "#"+id ).data('dp_ymds',null);
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userLoginYmdList';
		
		var xhr = new XHRHandler( url, frm
			,function(){
				var xmlDoc = this.req.responseXML;
				if(xmlDoc==null){
					try{viewProgBar(false);}catch(e){}
					//alert('접속에러');
					return false;
				}
				if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
					//goCommonError(sContextPath,'_self',$(xmlDoc).find('msg_code').text());
					return false;
				}
				$(xmlDoc).find('doc').each(function(){
					
					var items = $(this).find('items');
					
					if(items.attr('cnt')=='0'){
					}else{
						$( "#"+id ).data('dp_ymds',trim($(this).find('ymds').text()).split(','));
					}
					
				});
				
			}
		, null );
		
		xhr.sendRequest();
	}
	
</script>

