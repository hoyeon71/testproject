<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	
	String aGb[] = null;
	
	String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	String job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
	
	String ctm_table_id = CommonUtil.isNull(paramMap.get("s_ctm_table_id"));
	String ctm_job_id = CommonUtil.isNull(paramMap.get("s_ctm_job_id"));
	
	String order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	String order_id = CommonUtil.isNull(paramMap.get("s_order_id"));
	
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' name='apply_gb' value='CTM' />
	<input type='hidden' name='s_data_center' value='<%=data_center %>' />
	<input type='hidden' name='s_job_id' value='<%=job_id %>' />
	
	<input type='hidden' name='s_ctm_table_id' value='<%=ctm_table_id %>' />
	<input type='hidden' name='s_ctm_job_id' value='<%=ctm_job_id %>' />
	
	<input type='hidden' name='s_order_ymd' value='<%=order_ymd %>' />
	<input type='hidden' name='s_order_id' value='<%=order_id %>' />
</form>

<form id="f_in" name="f_in" method="post" onsubmit="return false;">
	<input type='hidden' name='apply_gb' value='CTM' />
	<input type='hidden' name='s_data_center' value='<%=data_center %>' />
	
	<input type='hidden' name='s_ctm_table_id' value='<%=ctm_table_id %>' />
	<input type='hidden' name='s_ctm_job_id' value='<%=ctm_job_id %>' />
	
	<input type='hidden' name='s_order_ymd' value='<%=order_ymd %>' />
	<input type='hidden' name='s_order_id' value='<%=order_id %>' />
</form>

<form id="f_out" name="f_out" method="post" onsubmit="return false;">
	<input type='hidden' name='apply_gb' value='CTM' />
	<input type='hidden' name='s_data_center' value='<%=data_center %>' />
	
	<input type='hidden' name='s_ctm_table_id' value='<%=ctm_table_id %>' />
	<input type='hidden' name='s_ctm_job_id' value='<%=ctm_job_id %>' />
	
	<input type='hidden' name='s_order_ymd' value='<%=order_ymd %>' />
	<input type='hidden' name='s_order_id' value='<%=order_id %>' />
</form>

<form id="f_in_j" name="f_in_j" method="post" onsubmit="return false;">
	<input type='hidden' name='apply_gb' value='CTM' />
	<input type='hidden' name='s_data_center' value='<%=data_center %>' />
	
	<input type='hidden' id='s_job_conds' name='s_job_conds' />
	
	<input type='hidden' name='s_order_ymd' value='<%=order_ymd %>' />
</form>

<form id="f_out_j" name="f_out_j" method="post" onsubmit="return false;">
	<input type='hidden' name='apply_gb' value='CTM' />
	<input type='hidden' name='s_data_center' value='<%=data_center %>' />
	
	<input type='hidden' id='s_job_conds_in' name='s_job_conds_in' />
	
	<input type='hidden' name='s_order_ymd' value='<%=order_ymd %>' />
</form>


<table style='width:100%;height:100%;border:none;' >
	<tr style='height:10px;'>
		<td style='vertical-align:top;' colspan='2'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
					<%
					if(!"".equals(order_ymd)) out.print("["+order_ymd+"]["+order_id+"]");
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
	   		,{formatter:gridCellNoneFormatter,field:'job_status_nm_c',id:'job_status_nm_c',name:'상태',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		<%}%>
			,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:160,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'job_grp',id:'job_grp',name:'작업그룹',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'cond_name',id:'cond_name',name:'Condition',width:160,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'odate',id:'odate',name:'Odate',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'and_or',id:'and_or',name:'And/Or',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	var g_out = {
			id : 'g_out'
			,colModel:[
				{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				<%if(!"".equals(order_ymd)){%>
		   		,{formatter:gridCellNoneFormatter,field:'job_status_nm_c',id:'job_status_nm_c',name:'상태',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		<%}%>
				,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:160,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   		,{formatter:gridCellNoneFormatter,field:'job_grp',id:'job_grp',name:'작업그룹',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'cond_name',id:'cond_name',name:'Condition',width:160,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   		,{formatter:gridCellNoneFormatter,field:'odate',id:'odate',name:'Odate',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'sign',id:'sign',name:'Sign',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		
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
		
		getInCond();
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	var inJobs = [];
	function getInCond(){
		try{viewProgBar(true);}catch(e){}
		
		inJobs.length = 0;
		
		var url = null;
		if('<%=order_ymd %>'=='') url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=defJobCondInList';
		else url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=actJobCondInList';
		
		var xhr = new XHRHandler( url, f_in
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
							
							inJobs = rowsObj;
						}
						
					});
					
					getOutCond();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	var outJobs = [];
	function getOutCond(){
		outJobs.length=0;
		
		var url = null;
		if('<%=order_ymd %>'=='') url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=defJobCondOutList';
		else url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=actJobCondOutList';
		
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
							
							outJobs = rowsObj;
						}
						
					});
					
					getInJob();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getInJob(){
		
		$('#s_job_conds').val('');
		$.each(inJobs,function(idx,data){
			var cond_name = inJobs[idx].cond_name;
			
			$('#s_job_conds').val($('#s_job_conds').val()+'\n'+cond_name);
		});
		
		var url = null;
		if('<%=order_ymd %>'=='') url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=defJobList';
		else url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=actJobList';
		
		var xhr = new XHRHandler( url, f_in_j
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
						
						var aJob = [];
						$.each(inJobs,function(idx,data){
							var cond_name = inJobs[idx].cond_name;
							
							aJob.push(inJobs[idx]);
							$.each(rowsObj,function(i){
								var _cond_name = rowsObj[i].cond_name;
								if(cond_name==_cond_name){
									var job_id = rowsObj[i].job_id;
									var job_grp = rowsObj[i].job_grp;
									
									if(aJob[aJob.length-1].job_id!=null) aJob.push({});
									
									aJob[aJob.length-1].job_id = job_id;
									aJob[aJob.length-1].job_grp = job_grp;
									
									<%if(!"".equals(order_ymd)){%>
									aJob[aJob.length-1].job_status_nm_c = rowsObj[i].job_status_nm_c;
							   		<%}%>
								}
								
							});
						});
						
						$.each(aJob,function(idx,data){
							aJob[idx].grid_idx = idx;
						});
						
						g_in.rows = aJob;
						setGridRows(g_in);
					});
					
					getOutJob();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getOutJob(){
		
		$('#s_job_conds_in').val('');
		$.each(outJobs,function(idx,data){
			var cond_name = outJobs[idx].cond_name;
			
			$('#s_job_conds_in').val($('#s_job_conds_in').val()+'\n'+cond_name);
		});
		
		var url = null;
		if('<%=order_ymd %>'=='') url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=defJobList';
		else url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=actJobList';
		
		var xhr = new XHRHandler( url, f_out_j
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
						
						var aJob = [];
						$.each(outJobs,function(idx,data){
							var cond_name = outJobs[idx].cond_name;
							
							aJob.push(outJobs[idx]);
							$.each(rowsObj,function(i){
								var _cond_name = rowsObj[i].cond_name;
								if(cond_name==_cond_name){
									var job_id = rowsObj[i].job_id;
									var job_grp = rowsObj[i].job_grp;
									
									if(aJob[aJob.length-1].job_id!=null) aJob.push({});
									
									aJob[aJob.length-1].job_id = job_id;
									aJob[aJob.length-1].job_grp = job_grp;
									
									<%if(!"".equals(order_ymd)){%>
									aJob[aJob.length-1].job_status_nm_c = rowsObj[i].job_status_nm_c;
							   		<%}%>
								}
								
							});
						});
						
						$.each(aJob,function(idx,data){
							aJob[idx].grid_idx = idx;
						});
						
						g_out.rows = aJob;
						setGridRows(g_out);
					});
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>

