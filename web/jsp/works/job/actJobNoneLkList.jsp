<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	
	String aGb[] = null;
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"),"NORMAL");
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"),curOrderYmd);
	
	String s_ctmcond_yn = CommonUtil.isNull(paramMap.get("s_ctmcond_yn"));
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("CATEGORY.GB.15.GB.1502") %></span>
					</div>
				</form>	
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
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
					
					<span style='color:red'>*등록된 작업수에 따라 분석시간이 다소 지연될수 있습니다.</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">전체선택</a></li>
	<li id='contextMenu_01_03' ><a href="#">작업 [Log]</a></li>
	<li id='contextMenu_01_04' ><a href="#">작업 [History]</a></li>
	<!-- li id='contextMenu_01_02' ><a href="#">Selected : 작업정보/편집</a></li-->
	<li id='contextMenu_01_02' ><a href="#">Selected : 작업정보</a></li>
	
</ul>

	
<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'job_work_nm',id:'job_work_nm',name:'업무그룹',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_grp_nm',id:'job_grp_nm',name:'작업그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'job_gb_nm',id:'job_gb_nm',name:'작업구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'job_nm',id:'job_nm',name:'작업명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'hold_yn',id:'hold_yn',name:'Hold',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'job_status_nm_c',id:'job_status_nm_c',name:'상태',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'in_job_ids',id:'in_job_ids',name:'불일치선행작업',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'담당자',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'udt_date',id:'udt_date',name:'변경일시',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_gb',id:'job_gb',name:'job_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_status',id:'job_status',name:'job_status',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'in_job_cnt',id:'in_job_cnt',name:'in_job_cnt',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		
		viewGrid_1(gridObj,'ly_'+gridObj.id);
		
		var icons = null;
		
		//icons = "<div style='float:right'>";
		//icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		//icons += "</div>";
		//$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_work' name='s_job_work' style='width:200px;' ><option value=''>::업무그룹::</option></select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_svr_grp' name='s_svr_grp' >";
		<%
		String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
		for(int i=0;i<aGrp.length;i++){
		%>
		icons += "<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("SVR.SYS.GB."+aGrp[i]+"") %></option>";	
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_svr_grp'),'<%=s_svr_grp %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_kind' name='s_job_kind' >";
<%
		String aKind[] = CommonUtil.getMessage("JOB.KIND").split(",");
		for(int i=0;i<aKind.length;i++){
			if( "CTM".equals(aKind[i]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
			
			if( !("NORMAL".equals(aKind[i]) || aKind[i].startsWith("IPL") || "DR".equals(aKind[i])) ) continue;
%>
		icons += "<option value='<%=aKind[i] %>' ><%=CommonUtil.getMessage("JOB.KIND."+aKind[i]) %></option>";	
<%
		}	
%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_job_kind'),'<%=s_job_kind %>');
		
		$("#s_job_kind").unbind('change').change(function() {
			if($(this).val()=='DR'){
				$('#s_svr_grp option').prop('disabled',true);
				$('#s_svr_grp option[value=""]').prop('disabled',false);
				$('#s_svr_grp option[value*=DR]').prop('disabled',false);
				$('#s_svr_grp option:enabled:first').prop('selected',true);
			}else{
				$('#s_svr_grp option').prop('disabled',false);
			}
			$("#s_svr_grp").trigger('change');
		});
		$("#s_svr_grp").unbind('change').change(function() {
			setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=JOB_WORK&s_c_etc_4='+$("#s_job_kind").val()+'&s_c_etc_5='+encodeURIComponent($(this).val())+'&f_opt='+encodeURIComponent('::업무그룹::') );
		});
		$("#s_job_kind").trigger('change');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "기준일 : <input type='text' id='s_order_ymd' name='s_order_ymd' style='width:70px;' value='<%=s_order_ymd %>'  />"
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		$("#s_order_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCal(this.id,'yymmdd');
		});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getActJobList();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getActJobList();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		$('#'+gridObj.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var order_ymd = getCellValue(gridObj,cell.row,'order_ymd');
			var job_id = getCellValue(gridObj,cell.row,'job_id');
			
			$('#f_tmp',top.document).empty();
			$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd'  />");
			$('#f_tmp',top.document).append("<input type='hidden' id='job_id' name='job_id'  />");
			
			$('#s_order_ymd',top.document).val(order_ymd);
			$('#job_id',top.document).val(job_id);
			
			$('#f_tmp',top.document).append("<input type='hidden' id='s_job_kind' name='s_job_kind' />");
			$('#s_job_kind',top.document).val('<%=s_job_kind %>');
			top.popActJobS();
			
		});	
		$('#'+gridObj.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			var order_ymd = getCellValue(gridObj,cell.row,'order_ymd');
			var job_id = getCellValue(gridObj,cell.row,'job_id');
			var ver_seq = getCellValue(gridObj,cell.row,'ver_seq');
			
			$('#f_tmp',top.document).empty();
			
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj);
			});
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					$('#f_tmp',top.document).empty();
					$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd' style='display:none;' />");
					$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
					var sTmp = '';
					for(var i=0;i<aSelRow.length;i++){
						sTmp += "\n"+getCellValue(gridObj,aSelRow[i],'job_id');	
						$('#s_job_ids',top.document).val(sTmp);
					}
					$('#s_order_ymd',top.document).val($('#s_order_ymd').val());
					
					top.popActJobM();
				});
			}else{
				$('#contextMenu_01_02').addClass('ui-state-disabled').unbind('click');
			}
			
			$('#contextMenu_01_03').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popActJobLog(order_ymd,job_id);
			});
			$('#contextMenu_01_04').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popActJobHis(job_id);
			});
			
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		getActJobList();
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	var mJob = new Map();
	var mJobChk = new Map();
	function getActJobList(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		mJobChk.clear();
		mJob.clear();
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemType=json&itemGb=actJobList&s_del_yn=N';
		
		var xhr = new XHRHandler( url, f_s
				,function(){
						var json = null;
						try{
							json = $.parseJSON(this.req.responseText);
						}catch(e){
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
						}
						
						var rowsObj = new Array();
						if(json.length=='0'){
						}else{
							rowsObj = json;
						}
						
						$.each(rowsObj,function(idx,data){
							rowsObj[idx].in_job_ids = '';
							
							var job_id = rowsObj[idx].job_id;
							
							mJobChk.put(job_id,'');
							
							var in_job_cnt = parseInt(rowsObj[idx].in_job_cnt,10);
							if(in_job_cnt>0) mJob.put(job_id,rowsObj[idx]);
						});
						
						getActJobLkList();
				}
		, null );
		
		xhr.sendRequest();
	}
	

	function getActJobLkList(){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobLkList&s_del_yn=N';
		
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
							var job_id = rowsObj[idx].job_id;
							var in_job_id = rowsObj[idx].in_job_id;
							
							var in_ret = rowsObj[idx].in_ret;
							if(in_ret=='C') return true;
							
							if(!mJobChk.containsKey(in_job_id)){
								mJobChk.put(job_id, (mJobChk.get(job_id)=='')? in_job_id:mJobChk.get(job_id)+','+in_job_id );
							}
						});
					});
					
					var rowsObj = new Array();
					var keys = mJob.keys();
					for(var i=0;i<keys.length;i++){
						var key = keys[i];
						
						var jObj = mJob.get(key);
						
						jObj.in_job_ids = mJobChk.get(jObj.job_id);
						if( jObj.in_job_ids != '' ) rowsObj.push(jObj);
					}
					
					gridObj.rows = rowsObj;
					setGridRows(gridObj);
					$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	
</script>

