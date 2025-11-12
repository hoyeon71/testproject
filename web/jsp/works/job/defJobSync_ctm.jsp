<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	
	String aGb[] = null;
	
	String layout = CommonUtil.isNull(paramMap.get("layout"));
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_user_cd = CommonUtil.isNull(paramMap.get("s_user_cd"),SS_USER_CD);
	
	String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
	String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
	
	String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	
	CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(s_data_center);
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='layout' name='layout' value='<%=layout %>' />

	<input type='hidden' id='s_job_kind' name='s_job_kind' value='<%=s_job_kind %>' />
	
	<input type='hidden' id='s_data_center' name='s_data_center' value='<%=s_data_center %>' />
	
</form>

<table style='width:100%;height:100%;border:none;' >
	<tr>
		<td style='vertical-align:top;width:430px;' >

<table class='sub_table' style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;' >
			<h4  class="ui-widget-header ui-corner-all"  >
				<div class='title_area' id='t_t'>
					[<%=s_data_center %>] <%=CommonUtil.getMessage("CTM."+s_data_center+".NM")  %>
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_g_t' style='vertical-align:top;' >
			<div id="g_t" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt_t' style='padding-top:5px;float:left;'></div>
					<div id='ly_EM_conn' style='padding-top:5px;float:left;'></div>
					<div id='ly_CTM_conn' style='padding-top:5px;float:left;'></div>
					
					
					<%//if(!"Y".equals(ctmInfo.getAuto_sync_yn())){ %>
						<span id='btn_table_upload'>테이블업로드</span>
					<%//} %>
				</div>
			</h4>
		</td>
	</tr>
</table>
		
		</td>
		<td style='vertical-align:top;' >
			
<table class='sub_table' style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;' >
			<h4  class="ui-widget-header ui-corner-all"  >
				<form id="f_s_j" name="f_s_j" method="post" onsubmit="return false;" >
					<input type='hidden' name='s_data_center' value='<%=s_data_center %>' />
					<input type='hidden' id='s_sched_table' name='s_sched_table'  />
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						
						<div style='float:left;padding-top:3px;width:70px;'>작업ID(%)</div>
							<input type='text' id='sl_job_id' name='sl_job_id' value='<%=sl_job_id %>' class='ime_disabled' style='width:160px;' />
						<div style='clear:both;' />
							
						<div style='float:left;padding-top:3px;width:70px;'>작업IDs</div>
							<textarea id='s_job_ids' name='s_job_ids' class='ime_disabled' style='width:160px;height:70px;' ><%=s_job_ids %></textarea>
						<div style='clear:both;' />
						
						<li id='searchMenu_01_01' style='width:240px;'>
							<div style='float:left;padding-top:3px;width:70px;'>승인여부</div>
								<div class='cl_radio'>
								<input type='radio' name='s_approval_yn' id='s_approval_yn_a' value='' checked /><label for='s_approval_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_approval_yn' id='s_approval_yn_"+i+"' value='"+aGb[i]+"' /><label for='s_approval_yn_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
								</div>
							<div style='clear:both;' />
							
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
						</li>
					</ul>
					
					<div id='t_j' class='title_area' >
						<%=CommonUtil.getMessage("CATEGORY.GB.11.GB.1191") %> - [<span id='ly_t_j' ></span>]
					</div>
				
				</form>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_g_j' style='vertical-align:top;' >
			<div id="g_j" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt_j' style='padding-top:5px;float:left;'></div>
					
					<span id='btn_ctm_write'>작업등록</span>
					
					<span id='btn_ctm_report'>결재요청</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

		</td>
	</tr>
	
	<tr style='height:2px;'><td colspan='2'></td></tr>
</table>

<div id="dl_errAct" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_errAct' style='vertical-align:top;' >
			<form id="f_2" name="f_2" method="post" onsubmit="return false;">
				<input type='hidden' name='data_center' />
				<input type='hidden' name='job_name' />
				<input type='hidden' name='ver_seq' />
				
				<div id="g_errAct" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<div id='ly_total_cnt_j' style='padding-top:5px;float:left;color:red;'>*미반영 사유로 반영일시만 변경.</div>
				
					<span id='btn_udt' >저장</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<script>

	var g_t = {
		id : 'g_t'
		,colModel:[
			{formatter:gridCellNoneFormatter,field:'row_num',id:'row_num',name:'순번',width:40,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'sched_table',id:'sched_table',name:'스케줄테이블',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			,{formatter:gridCellNoneFormatter,field:'user_daily',id:'user_daily',name:'User Daily',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'modified_yn',id:'modified_yn',name:'변경',width:40,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'last_upload',id:'last_upload',name:'반영일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
		
		,selectedIdx:-1
		
	};
	
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = value;
		if(columnDef.id=='doc_state_nm'){
			var doc_cd = getCellValue(g_j,row,'doc_cd');
			
			<%if("99".equals(SS_USER_GB)){%>
			ret = "<a href='#' onclick=\"popDocView('AA','<%=sContextPath %>','"+doc_cd+"', '<%=SS_USER_CD %>');\" />"+value+"</a>";
			<%}else{%>
			ret = "<a href='#' onclick=\"popDocView('V','<%=sContextPath %>','"+doc_cd+"', '');\" />"+value+"</a>";
			<%}%>
		}else if(columnDef.id=='apply_date'){
			var data_center = getCellValue(g_j,row,'data_center');
			var job_id = getCellValue(g_j,row,'job_id');
			var ver_seq = getCellValue(g_j,row,'ver_seq');
			var apply_err_yn = getCellValue(g_j,row,'apply_err_yn');
			var apply_reason = getCellValue(g_j,row,'apply_reason');
			
			if(apply_err_yn=='Y'){
				ret = "<a href='#' onclick=\"top.popCtmJobInfoVer('"+data_center+"','"+job_id+"', '"+ver_seq+"');\" /><span style='color:red;'>[ERROR]</span></a>";
				<%if("99".equals(SS_USER_GB)){%>
				ret += " <a href='#' id='ly_act' onclick=\"popErrAct('M',"+row+");\" >[반영예외]</a>";
				<%}%>
			}else{
				if(value!='' && ''!=apply_reason){
					ret = "<a href='#' id='ly_act' onclick=\"popErrAct('V',"+row+");\" ><span style='color:red;font-size:11px;'>"+value+"</span></a>";
				}
			}
		}
		return ret;
	}
	var g_j = {
		id : "g_j"
		,colModel:[
			{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'doc_gb_nm',id:'doc_gb_nm',name:'구분',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter,field:'doc_state_nm',id:'doc_state_nm',name:'결재',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			,{formatter:gridCellCustomFormatter,field:'apply_date',id:'apply_date',name:'반영일시',width:130,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
			,{formatter:gridCellNoneFormatter,field:'sched_table',id:'sched_table',name:'스케줄테이블',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
			,{formatter:gridCellNoneFormatter,field:'doc_cd',id:'doc_cd',name:'문서번호',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'report_date',id:'report_date',name:'기안일시',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'doc_user_info',id:'doc_user_info',name:'기안/등록자',width:140,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'ins_date',id:'ins_date',name:'등록일시',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'data_center',id:'data_center',name:'data_center',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'doc_state',id:'doc_state',name:'doc_state',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'doc_user_cd',id:'doc_user_cd',name:'doc_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'apply_err_yn',id:'doc_user_cd',name:'doc_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'apply_reason',id:'apply_reason',name:'apply_reason',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
		
		,selectedIdx:-1
	};
	
	$(document).ready(function(){
		$("#f_s_j .cl_radio").buttonset();
		
		viewGrid_1(g_t,'ly_'+g_t.id);
		setGridOptions(g_t,{multiSelect:false});
		
		viewGrid_1(g_j,'ly_'+g_j.id);
		setGridOptions(g_j,{multiSelect:false});
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m_t' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_t').append(icons);
		$('#icon_searchMenu_m_t').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getDefTableList();
		});
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_j').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_j').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_apply_ymd_m' name='s_apply_ymd_m' >";
		<%
		String curYmd = CommonUtil.getCurDate("YMD");
		int[] aMon = {1,3,6};
		for(int i=0;i<aMon.length;i++){
		%>
		icons += "<option value='<%=CommonUtil.getDateAddYMD(curYmd,0,-aMon[i],0) %>'><%=aMon[i] %>개월이전</option>";
		<%}%>
		icons += "</div>";
		$("#t_j").append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='apply_gb' name='apply_gb' >";
		icons += "<option value='AN' selected >미반영</option>";
		icons += "<option value='AN_04'>미반영(반려)</option>";
		icons += "<option value='AY'>반영</option>";
		icons += "</select>";
		icons += "</div>";
		$('#t_j').append(icons);
		
		$('#apply_gb').unbind('change').change(function(){
			if( $(this).val()=='AN' ){
				$("#s_apply_ymd_m").prop('disabled',true);
			}else{
				$("#s_apply_ymd_m").prop('disabled',false);
			}
		});
		$('#apply_gb').trigger('change');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_user_cd' name='s_user_cd' ><option value=''>전체</option>";
		icons += "<option value='<%=SS_USER_CD %>' >담당</option>";
		icons += "</select>";
		icons += "</div>";
		$('#t_j').append(icons);
		setSelectedValue(document.getElementById('s_user_cd'),'<%=s_user_cd %>');
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getDefJobSync();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getDefJobSync();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			
			if($('#dl_errAct').data('dialog') !=null && !$(e.target).is('#ly_act') && !$(e.target).is('#ly_act *')
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_errAct *')){
				try{dlClose('dl_errAct');}catch(e){}
			}
		}).contextmenu(function(e){
			if($('#dl_errAct').data('dialog') !=null && !$(e.target).is('#ly_act') && !$(e.target).is('#ly_act *')
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_errAct *')){
				try{dlClose('dl_errAct');}catch(e){}
			}
		});
		
		$('#'+g_t.id).data('grid').onSelectedRowsChanged.subscribe(function (e, args) {
			$( "#btn_table_upload" ).hide();
			
			var sched_table = '';
			var modified_yn = '';
			var grid_idx='';
			var aSelRow = new Array;
			aSelRow = $('#'+g_t.id).data('grid').getSelectedRows();
			
			if(aSelRow.length>0){
				grid_idx = getCellValue(g_t,aSelRow[0],'grid_idx');
				
				if(g_t.selectedIdx==aSelRow[0]) return false;
				g_t.selectedIdx = aSelRow[0];
				
				modified_yn = getCellValue(g_t,aSelRow[0],'modified_yn');
				sched_table = getCellValue(g_t,aSelRow[0],'sched_table');
				
				$('#ly_t_j').html(sched_table);
				if(sched_table=='전체') sched_table = '';
				$('#s_sched_table').val(sched_table);
				
				if(sched_table != '') {
					$("#btn_ctm_write").show();
					if(modified_yn == 'Y') $( "#btn_table_upload" ).show();
					<%if( "00".equals(SS_USER_CD) ){ %>
						$( "#btn_table_upload" ).show();
					<%}%>
				} else {
					$("#btn_ctm_write").hide();
				}
				getDefJobSync();
				
			}
			
		});
		
		$('#'+g_j.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+g_j.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var job_id = getCellValue(g_j,cell.row,'job_id');
			var ver_seq = getCellValue(g_j,cell.row,'ver_seq');
			
			$('#f_tmp',top.document).empty();
			$('#f_tmp',top.document).append("<input type='hidden' id='s_job_id' name='s_job_id'/><input type='hidden' id='s_ver_seq' name='s_ver_seq'/>");
			
			$('#s_job_id',top.document).val(job_id);
			$('#s_ver_seq',top.document).val(ver_seq);
			
			top.popDefJobM_ctm('<%=s_job_kind %>','<%=CommonUtil.getMessage("JOB.KIND."+s_job_kind) %>','<%=s_data_center %>','');
			
		});	
		
		getDefTableList();
		
		$( "#btn_ctm_write" ).button().unbind('click').click(function(){
			$('#f_tmp',top.document).empty();
			
			top.popDefJobM_ctm('<%=s_job_kind %>','<%=CommonUtil.getMessage("JOB.KIND."+s_job_kind) %>','<%=s_data_center %>', $('#s_sched_table').val());
		});
		
		$( "#btn_table_upload" ).button().unbind('click').click(function(){
			if(confirm('테이블업로드를 실행합니다. 실행하시겠습니까?')){
				var f = document.f_s_j;
				
				try{viewProgBar(true);}catch(e){}
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=c1191_p&flag=table_upload";	
				 
				f.submit();
			}
		});
		
		$( "#btn_ctm_report" ).button().unbind('click').click(function(){
			$('#btn_c02',parent.document).trigger('click');
			
			setTimeout(function(){
				$('#if_c02',parent.document).contents().find('#link_doc_state_00').trigger('click');
			},1400)
		});
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function getDefTableList(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt_t').html('');
		
		$('#ly_EM_conn').html('');
		$('#ly_CTM_conn').html('');
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=defTableList';
		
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
					
					$('#ly_total_cnt_t').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
					
					$.each(rowsObj,function(idx,data){
						rowsObj[idx].grid_idx++;
					});
					rowsObj.unshift({grid_idx:0,sched_table:'전체'});
					
					g_t.rows = rowsObj;
					setGridRows(g_t);
					
					try{viewProgBar(false);}catch(e){}
					
					if(rowsObj.length>0) setGridSelectedRow(g_t,0);
					
					getAgentConnTest('<%=CommonUtil.getMessage("CTM.EM.AG") %>','EM');
					getAgentConnTest('<%=CommonUtil.getMessage("CTM."+s_data_center+".AG") %>','CTM');
				}
		, null );
		
		xhr.sendRequest();
	}
	

	function getDefJobSync(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt_j').html('');
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=defJobList';
		
		var xhr = new XHRHandler( url, f_s_j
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
						rowsObj[idx].grid_idx++;
					});
					$('#ly_total_cnt_j').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
					
					g_j.rows = rowsObj;
					setGridRows(g_j);
					
					try{viewProgBar(false);}catch(e){}
					
				}
		, null );
		
		xhr.sendRequest();
	}
	

	function popErrAct(gb, row){
		var data_center = getCellValue(g_j,row,'data_center');
		var job_id = getCellValue(g_j,row,'job_id');
		var ver_seq = getCellValue(g_j,row,'ver_seq');
		var apply_reason = getCellValue(g_j,row,'apply_reason');
		
		
		$("#f_2 [name='data_center']").val(data_center);
		$("#f_2 [name='job_name']").val(job_id);
		$("#f_2 [name='ver_seq']").val(ver_seq);
		
		var headerObj = new Array();
		headerObj.push({name:"<div class='cellContent_1' style='height:100px;' ><textarea id='apply_reason' name='apply_reason' wrap='off' style='height:80px;width:100%;border:0px none;' ></textarea></div>",id_s:'apply_reason',id_e:'apply_reason'});
		var gridObj_s = {
			id : "g_errAct"
			,colModel:[
				{formatter:gridCellNoneFormatter,field:'apply_reason',id:'apply_reason',name:'작업미반영 사유',width:300,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				
				,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			]
			,rows:[]
			,headerRowHeight:100
			,colspan:headerObj
			,vscroll:false
		};
		
		$('#'+gridObj_s.id).width(300);
		viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
		
		$('#apply_reason').val(toHtmlV(apply_reason));
		$( '#btn_udt' ).show();
		if(gb!='M'){
			$('#apply_reason').addClass('ime_readonly');
			$('#btn_udt').hide();
		}
		
		initIme();
		
		dlPop01('dl_errAct',"["+data_center+"] "+job_id+"",300,170,false);
		
		$( "#btn_udt" ).button().unbind('click').click(function(){
			var f = document.f_2;
			
			try{viewProgBar(true);}catch(e){}
			f.target = prcFrameId;
			f.action = "<%=sContextPath %>/works.do?c=c1191_p&flag=udt_reason";	
			 
			f.submit();
		});
	
	}
	

	function getAgentConnTest(cmd_node,gb){
		$('#ly_'+gb+'_conn').html("[ "+gb+" : <img src='<%=sContextPath %>/imgs/loading.gif' valign='top' /> ]");
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=agentConnTest&c_cd='+cmd_node;
		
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
						
						items.find('item').each(function(i){
							var conn_yn = $(this).find('conn_yn').text();
							
							if(conn_yn=='Y'){
								$('#ly_'+gb+'_conn').html("[ "+gb+" : Online ]");
							}else{
								$('#ly_'+gb+'_conn').html("[ "+gb+" : <span style='color:red'>Offline</span> ]");
							}
							
						});
						
					});
					
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>

