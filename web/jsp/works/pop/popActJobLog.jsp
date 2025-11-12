<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
	
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_order_ymd' name='s_order_ymd' value='<%=s_order_ymd %>' />
	<input type='hidden' id='s_job_id' name='s_job_id' value='<%=s_job_id %>' />
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div  id='t_<%=gridId %>' class='title_area' >
					<span>[<%=s_order_ymd %>] <%=s_job_id %></span>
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
	<!-- tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
					
				</div>
			</h4>
		</td>
	</tr-->
</table>

<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'순번',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'ins_date',id:'ins_date',name:'Log Date',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'log_gb_nm',id:'log_gb_nm',name:'Log',width:340,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'run_cnt',id:'run_cnt',name:'RunCnt',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'User',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'ins_user_ip',id:'ins_user_ip',name:'IP',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'log_gb',id:'log_gb',name:'log_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
// 		viewGrid_1(gridObj,'ly_'+gridObj.id);
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');
		
		getActJobLogList();
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function getActJobLogList(){
		try{viewProgBar(true);}catch(e){}
		//$('#ly_total_cnt').html('');
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobLogList';
		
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
						
						$.each(rowsObj,function(idx,data){
							var log_gb = rowsObj[idx].log_gb;
							if(log_gb=='14'){
								rowsObj[idx].log_gb_nm = "<span style='color:<%=CommonUtil.getMessage("JOB.STATUS.GB.03.COLOR") %>'>"+rowsObj[idx].log_gb_nm+"</span>";
							}else if(log_gb=='13'){
								rowsObj[idx].log_gb_nm = "<span style='color:<%=CommonUtil.getMessage("JOB.STATUS.GB.04.COLOR") %>'>"+rowsObj[idx].log_gb_nm+"</span>";
							}
						});
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						//$('#ly_total_cnt').html('[ TOTAL : '+toComma(items.attr('cnt'))+' ]');
						
						//컬럼 자동 조정 기능
						$('body').resizeAllColumns();
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	
</script>

