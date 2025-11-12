<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	
	String s_cmd_node   = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	System.out.println("s_cmd_node : " + s_cmd_node);  
	
%>
<style>
	.textarea_org{
		height:80px;width:100%;border:0px none;
	}
	.textarea_max{
		position:fixed;width:100% !important;height:100% !important;border:0px none;top:0px;left:0px;
	}
	
</style>
<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_cmd_node' name='s_cmd_node' value='<%=s_cmd_node %>' />
</form>

<form id="f_1" name="f_1" method="post" onsubmit="return false;" style='width:100%;height:100%;'>
	
<table style='width:100%;height:100%;border:none;' >
	<tr>
		<td colspan='2' style='vertical-align:top;' >
			<table class='sub_table' style='width:100%;border:none;'>
				<tr style='height:10px;'>
					<td style='vertical-align:top;' >
						<h4  class="ui-widget-header ui-corner-all"  >
							<div id='t_01' class='title_area' >
								기본정보
							</div>
						</h4>
					</td>
				</tr>
				<tr>
					<td id='ly_g_01' style='vertical-align:top;' >
						<div id="g_01" class="ui-widget-header ui-corner-all" ></div>
					</td>
				</tr>
			</table>
		</td>
	</tr>
</table>

</form>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">등록복사</a></li>
	<li id='contextMenu_01_02' ><a href="#">파일보기</a></li>
</ul>

<script>

	var g_01 = {
		id : 'g_01'
		,colModel:[
			{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'순번',width:40,headerCssClass:'cellCenter',cssClass:'cellCenter'} 
			//,{formatter:gridCellNoneFormatter,field:'doc_state_nm',id:'doc_state_nm',name:'결재',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'c_etc_4_jk',id:'c_etc_4_jk',name:'<span id="t_c_etc_4_jk">구분</span> <span style="color:red;">*</span>',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'job_work_nm',id:'job_work_nm',name:'<span id="t_job_work_nm">업무그룹</span> <span style="color:red;">*</span>',width:150,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'job_grp_nm',id:'job_grp_nm',name:'<span id="t_job_grp_nm">작업그룹</span> <span style="color:red;">*</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID <span style="color:red;">*</span>',width:200,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellLeft'} 
			,{formatter:gridCellNoneFormatter,field:'job_nm',id:'job_nm',name:'<span id="t_job_nm">작업명</span> <span style="color:red;">*</span>',width:200,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			,{formatter:gridCellNoneFormatter,field:'job_class',id:'job_class',name:'<span id="t_job_class">등급</span> <span style="color:red;">*</span>',width:60,minWidth:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'confirm_yn',id:'confirm_yn',name:'<span id="t_confirm_yn">Confirm</span> <span style="color:red;">*</span>',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'job_gb_nm',id:'job_gb_nm',name:'<span id="t_job_gb_nm">작업구분</span> <span style="color:red;">*</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
			,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'<span id="t_cmd_node">작업서버</span> <span style="color:red;">*</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'} 
	   		,{formatter:gridCellNoneFormatter,field:'cmd_owner',id:'cmd_owner',name:'<span id="t_cmd_owner">실행계정</span> <span style="color:red;">*</span>',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_path',id:'cmd_path',name:'<span id="t_cmd_path">실행경로</span>',width:150,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'<span id="t_cmd">실행명령어 (KM-*:KMScript)</span> <span style="color:red;">*</span>',width:250,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'str_input',id:'str_input',name:'<span id="t_str_input">Input String</span>',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'str_suc',id:'str_suc',name:'<span id="t_str_suc">Success String</span>',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'str_err',id:'str_err',name:'<span id="t_str_err">Error String</span>',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_info',id:'cyclic_info',name:'<span id="t_cyclic_info">Cyclic(YN,시작기준,분,횟수,종료)</span>',width:450,minWidth:450,headerCssClass:'cellCenter',cssClass:'cellCenter'}      
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cal_nm',id:'cal_nm',name:'<span id="t_cal_nm">스케줄</span> <span style="color:red;">*</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_ymd_nm',id:'sched_ymd_nm',name:'<span id="t_sched_ymd_nm">특정일</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_time',id:'sched_time',name:'<span id="t_sched_time">시작시간</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_time_to',id:'sched_time_to',name:'<span id="t_sched_time_to">시작제한시간</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'crs_time',id:'crs_time',name:'<span id="t_crs_time">시작한계시간</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'cri_time',id:'cri_time',name:'<span id="t_cri_time">종료한계시간</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'max_time',id:'max_time',name:'<span id="t_max_time">수행한계시간</span>',width:150,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'max_wait',id:'max_wait',name:'<span id="t_max_wait">Max Wait</span>',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'group_nm',id:'group_nm',name:'그룹 <span style="color:red;">*</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'success_sms_yn',id:'success_sms_yn',name:'<span id="t_success_sms_yn">작업성공시 SMS수신여부</span>',width:160,headrCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_grp',id:'job_grp',name:'job_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'} 
	   		,{formatter:gridCellNoneFormatter,field:'job_gb',id:'job_gb',name:'job_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cal_cd',id:'cal_cd',name:'cal_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_time_h',id:'sched_time_h',name:'sched_time_h',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_time_m',id:'sched_time_m',name:'sched_time_m',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_time_to_h',id:'sched_time_to_h',name:'sched_time_to_h',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_time_to_m',id:'sched_time_to_m',name:'sched_time_to_m',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'crs_time_h',id:'crs_time_h',name:'crs_time_h',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'crs_time_m',id:'crs_time_m',name:'crs_time_m',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cri_time_h',id:'cri_time_h',name:'cri_time_h',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cri_time_m',id:'cri_time_m',name:'cri_time_m',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'max_time_h',id:'max_time_h',name:'max_time_h',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'max_time_m',id:'max_time_m',name:'max_time_m',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'max_time_s',id:'max_time_s',name:'max_time_s',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   			   		
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_yn',id:'cyclic_yn',name:'cyclic_yn',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_start_gb',id:'cyclic_start_gb',name:'cyclic_start_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_min',id:'cyclic_min',name:'cyclic_min',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_cnt',id:'cyclic_cnt',name:'cyclic_cnt',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_stop_ret',id:'cyclic_stop_ret',name:'cyclic_stop_ret',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node_user_cd',id:'cmd_node_user_cd',name:'cmd_node_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'svr_grp',id:'svr_grp',name:'svr_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_kind',id:'job_kind',name:'job_kind',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_work',id:'job_work',name:'job_work',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'business_group_cd',id:'business_group_cd',name:'business_group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_group_cd',id:'user_group_cd',name:'user_group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'doc_cd',id:'doc_cd',name:'doc_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'udt_job_id',id:'udt_job_id',name:'udt_job_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'doc_state',id:'doc_state',name:'doc_state',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'doc_gb',id:'doc_gb',name:'doc_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
		,grid_idx:0
		,udt_row_org:{}
		,udtIdx:-1
		,selectedIdx:-1
	};
	
	
	var s_t_02 = "작업을 선택하세요.";
	
	$(document).ready(function(){
		
		viewGrid_1(g_01,'ly_'+g_01.id,{enableColumnReorder:true},'AUTO');     
		setGridOptions(g_01,{multiSelect:false});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01,#ly_ContextMenu_02').hide();
			
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			e.preventDefault();
		});
		
		$('#'+g_01.id).data('grid').onSelectedRowsChanged.subscribe(function (e, args) {
			
			var job_id='';
			var grid_idx='';
			var aSelRow = new Array;
			aSelRow = $('#'+g_01.id).data('grid').getSelectedRows();
			
			if(aSelRow.length>0){
				job_id = getCellValue(g_01,aSelRow[0],'job_id');
				grid_idx = getCellValue(g_01,aSelRow[0],'grid_idx');
				
				if(g_01.selectedIdx==aSelRow[0]) return false;
				
				g_01.selectedIdx = aSelRow[0];
				clearModify();
				
				initIme();
			}
			initIme();
		});
		getDefJob();
	});
	
	
	function clearModify(){
		var idx = g_01.udtIdx;
		if(idx>-1){
			g_01.rows[idx] = $.extend(true,{},g_01.udt_row_org);
			setGridRow(g_01,idx,g_01.rows[idx]);
			
			g_01.udtIdx = -1;
			g_01.udt_row_org = {};
			
		}
		
		$('#icon_03_del,#icon_03_add').hide();
		$( "#btn_cancel,#btn_udt,#btn_del" ).hide();
		
		$('.cl_ins').prop('disabled',false);
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function initG01(){
		aJob.length = 0;
		g_01.rows.length = 0;
		g_01.grid_idx = 0;
		g_01.udt_row_org = {};
		g_01.udtIdx = -1;
		clearGridSelected(g_01);
		setGridRows(g_01);
		$($('#'+g_01.id).data('grid').getContainerNode()).off();
	}
	
	function getDefJob(gb,job_id,doc_etc_1,udt_job_id){
		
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
							
							g_01.rows = rowsObj;
							setGridRows(g_01);
							
							//컬럼 자동 조정 기능  
							$('body').resizeAllColumns();   
							
							$($('#'+g_01.id).data('grid').getContainerNode()).off(); 
							$('.cl_ins').focusin(function(e){
								clearGridSelected(g_01);
								
								initG03();
								$('#g_03').hide();
								
								$('#t_02 span').html(s_t_02);
								$('#t_02').data('job_id',null);
								
								
								initIme();
							});
						}
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>

 