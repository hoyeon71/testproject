<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String job_id = CommonUtil.isNull(paramMap.get("job_id"));
	String ver_seq = CommonUtil.isNull(paramMap.get("ver_seq"));
	
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_job_id' name='s_job_id' value='<%=job_id %>' />
	<input type='hidden' id='job_id' name='job_id' value='<%=job_id %>' />
	<input type='hidden' id='ver_seq' name='ver_seq' value='<%=ver_seq %>' />
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div  id='t_<%=gridId %>' class='title_area' >
					<span><%=job_id %></span>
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
			
			{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'udt_gb_nm',id:'udt_gb_nm',name:'구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'udt_date',id:'udt_date',name:'변경일시',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			//,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			//,{formatter:gridCellNoneFormatter,field:'job_nm',id:'job_nm',name:'작업명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			//,{formatter:gridCellNoneFormatter,field:'job_grp_nm',id:'job_grp_nm',name:'작업그룹',width:120,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			,{formatter:gridCellNoneFormatter,field:'cmd_path',id:'cmd_path',name:'실행경로',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'실행명령어',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			,{formatter:gridCellNoneFormatter,field:'cmd_param',id:'cmd_param',name:'실행인수',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			,{formatter:gridCellNoneFormatter,field:'cmd_owner',id:'cmd_owner',name:'실행계정',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			
			,{formatter:gridCellNoneFormatter,field:'sched_time',id:'sched_time',name:'시작시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'sched_time_to',id:'sched_time_to',name:'시작제한시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			//,{formatter:gridCellNoneFormatter,field:'crs_time',id:'crs_time',name:'시작한계시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			//,{formatter:gridCellNoneFormatter,field:'cri_time',id:'cri_time',name:'종료한계시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			//,{formatter:gridCellNoneFormatter,field:'max_time',id:'max_time',name:'수행한계시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'sched',id:'sched',name:'스케줄',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'lk_info',id:'lk_info',name:'선행작업',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
			,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'담당자',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			
			,{formatter:gridCellNoneFormatter,field:'doc_cd',id:'doc_cd',name:'문서번호',width:110,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'doc_title',id:'doc_title',name:'제 목',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'doc_state_nm',id:'doc_state_nm',name:'문서상태',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
			,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			,{formatter:gridCellNoneFormatter,field:'his_seq',id:'his_seq',name:'his_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			
	   	]
		,rows:[]
		,grid_idx:0
	};
	
	$(document).ready(function(){
		viewGrid_1(gridObj,'ly_'+gridObj.id);
		
		getJobVerHisList();
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function getJobVerHisList(){
		try{viewProgBar(true);}catch(e){}
		//$('#ly_total_cnt').html('');
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=jobVerHisList';
		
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
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						
						gridObj.grid_idx = items.attr('cnt');
						
					});
					
					getDefJobList();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDefJobList(){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobList';
		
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
							rowsObj[idx].his_seq = '0';
							
							rowsObj[idx].grid_idx = ++gridObj.grid_idx;
							
							addGridRow(gridObj,rowsObj[idx]);
						});
						
					});
					
					getJobLkVerHisList();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	var mLkInfo = new Map();
	function getJobLkVerHisList(){
		mLkInfo.clear();
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=jobLkVerHisList';
		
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
							var his_seq = rowsObj[idx].his_seq;
							var in_job_id = rowsObj[idx].in_job_id;
							var in_ret = rowsObj[idx].in_ret;
							var in_opt = rowsObj[idx].in_opt;
							
							var lk_info = in_job_id+'|'+in_ret+'|'+in_opt;
							if(mLkInfo.containsKey(his_seq)) mLkInfo.put(his_seq,mLkInfo.get(his_seq)+','+lk_info);
							else mLkInfo.put(his_seq,lk_info);
						});
						
					});
					
					getDefJobLkList();
				}
		, null );
		
		xhr.sendRequest();
	}
	function getDefJobLkList(){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobLkList';
		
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
							var his_seq = '0';
							var in_job_id = rowsObj[idx].in_job_id;
							var in_ret = rowsObj[idx].in_ret;
							var in_opt = rowsObj[idx].in_opt;
							
							var lk_info = in_job_id+'|'+in_ret+'|'+in_opt;
							if(mLkInfo.containsKey(his_seq)) mLkInfo.put(his_seq,mLkInfo.get(his_seq)+','+lk_info);
							else mLkInfo.put(his_seq,lk_info);
						});
						
						var len = $('#'+gridObj.id).data('dataView').getLength();
						for(var i=0;i<len;i++){
							var his_seq = getCellValue(gridObj,i,'his_seq');
							var lk_info = (mLkInfo.containsKey(his_seq))? mLkInfo.get(his_seq):'';
							setCellValue(gridObj,i,'lk_info',lk_info);
						}
						setCellValueRowsEnd(gridObj);
					});
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
</script>

