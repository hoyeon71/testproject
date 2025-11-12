<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	
	String aGb[] = null;
	
	String order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	String job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
	
	// 기존에는 parameter로 넘겼지만, 작업명을 기준으로 CTM_COND_NM을 다시 가져온다. (2020.09.13 강명준)
	//String ctm_cond_nm 	= CommonUtil.isNull(paramMap.get("s_ctm_cond_nm"));
	String ctm_cond_nm 	= CommonUtil.isNull(request.getAttribute("s_ctm_cond_nm"));
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' name='s_order_ymd' value='<%=order_ymd %>' />
	<input type='hidden' name='s_job_id' value='<%=job_id %>' />
</form>

<form id="f_out" name="f_out" method="post" onsubmit="return false;">
	<input type='hidden' name='s_order_ymd' value='<%=order_ymd %>' />
	<input type='hidden' name='s_in_job_id' value='<%=job_id %>' />
	<input type='hidden' name='s_ctm_cond_nm' 	value='<%=ctm_cond_nm %>' />
</form>

<table style='width:100%;height:100%;border:none;' >
	<tr style='height:10px;'>
		<td style='vertical-align:top;' colspan='2'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
					<%
					if(!"".equals(order_ymd)) out.print("["+order_ymd+"]");
					%>
					<%=job_id %>
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td style='vertical-align:top;' >

<table class='sub_table' style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;' >
			<h4  class="ui-widget-header ui-corner-all"  >
				<div id='t_in' class='title_area' >
					선행작업
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_g_in' style='vertical-align:top;' >
			<div id="g_in" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
</table>
		
		</td>
		<td style='vertical-align:top;width:400px;' >

<table class='sub_table' style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;' >
			<h4  class="ui-widget-header ui-corner-all"  >
				<div id='t_out' class='title_area' >
					후행작업
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_g_out' style='vertical-align:top;' >
			<div id='g_out' class='ui-widget-header ui-corner-all'  ></div>
		</td>
	</tr>
</table>		

		</td>
	</tr>
	
	<tr style='height:10px;'>
		<td colspan='2' style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					
				</div>
			</h4>
		</td>
	</tr>
	
	<tr style='height:2px;'><td colspan='2'></td></tr>
</table>

<script>

	var g_in = {
		id : 'g_in'
		,colModel:[
			{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			<%if(!"".equals(order_ymd)){%>
	   		,{formatter:gridCellNoneFormatter,field:'in_job_status_nm_c',id:'in_job_status_nm_c',name:'상태',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		<%}%>
			,{formatter:gridCellNoneFormatter,field:'in_job_id_nm',id:'in_job_id_nm',name:'작업ID',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'in_opt_nm',id:'in_opt_nm',name:'구분',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'in_ret_nm',id:'in_ret_nm',name:'조건',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'in_job_id',id:'in_job_id',name:'in_job_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'in_opt',id:'in_opt',name:'in_opt',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'in_ret',id:'in_ret',name:'in_ret',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	var g_out = {
			id : 'g_out'
			,colModel:[
				{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   		
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
		};
	
	$(document).ready(function(){
		viewGrid_1(g_in,'ly_'+g_in.id);
		viewGrid_1(g_out,'ly_'+g_out.id);
		
		var icons = null;
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		initIme();
		
		getInJob();
		getOutJob();
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function getInJob(){
		try{viewProgBar(true);}catch(e){}
		
		var url = null;
		if('<%=order_ymd %>'=='') url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobLkList&chk_ctmcond_yn=Y';
		else url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobLkList&chk_ctmcond_yn=Y';
		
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
							
							g_in.rows = rowsObj;
							setGridRows(g_in);
						}
						
					});
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	

	function getOutJob(){
		try{viewProgBar(true);}catch(e){}
		
		var url = null;
		if('<%=order_ymd %>'=='') url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobLkList&chk_ctmcond_yn=Y';
		else url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobLkList&chk_ctmcond_yn=Y';
		
		var xhr = new XHRHandler( url, f_out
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
							
							g_out.rows = rowsObj;
							setGridRows(g_out);
						}
						
					});
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	
</script>

