<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));

	String gridId 	= "g_"+c; 
	
	String new_day_h 	= CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd 	= CommonUtil.getCurOrderYmd(new_day_h);
	
	String s_job_kind 	= CommonUtil.isNull(paramMap.get("s_job_kind"));
	
	String excelData 	= CommonUtil.isNull(paramMap.get("excelData"));
	excelData 			= CommonUtil.toHtmlDec(excelData);
	String aGb[] = null;
%>
<style>
	.t_diff{color:red}
	
	.textarea_org{
		height:80px;width:100%;border:0px none;
	}
	.textarea_max{
		position:fixed;width:100% !important;height:100% !important;border:0px none;top:0px;left:0px;
	}
</style>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_job_kind'	name='s_job_kind'	value='<%=s_job_kind %>' />
	<input type='hidden' id='excelData'		name='excelData'	value='<%=excelData %>' />
<%-- 	<input type='hidden' id='s_svr_grp' name='s_svr_grp' value='<%=s_svr_grp %>' /> --%>
</form>

<form id="f_1" name="f_1" method="post" onsubmit="return false;" style='width:100%;height:100%;'>
	<input type='hidden' name='job_kind' value='<%=s_job_kind %>' />
	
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
					<td id='ly_<%=gridId %>' style='vertical-align:top;' >
						<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
					</td>
				</tr>
			</table>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td colspan='2' style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div style='float:left;'>
						<span style='color:red;'> 1. 실행경로는 절대경로 입력 | 2. 스케줄(비정기이외) 캘린더 선택시 특정일은 무시.</span>
					</div>
<!-- 					<span id='btn_cancel' style='display:none'>취소</span> -->
					<span id='btn_ins' style='display:none'>수정</span>
				</div>
			</h4>
		</td>
	</tr>
	<tr style='height:2px;'><td colspan='2'></td></tr>
</table>

</form>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
<!-- 	<li id='contextMenu_01_01' ><a href="#">등록복사</a></li> -->
<!-- 	<li id='contextMenu_01_02' ><a href="#">파일보기</a></li> -->
</ul>

<script>
	
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			{formatter:gridCellRowNumFormatter,field:'row_num',			id:'row_num',			name:'순번',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'job_work',			id:'job_work',			name:'<span id="t_job_work">업무그룹</span> <span style="color:red;">*</span>',width:150,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'job_grp',			id:'job_grp',			name:'<span id="t_job_grp">작업그룹</span> <span style="color:red;">*</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'job_id',			id:'job_id',			name:'작업ID <span style="color:red;">*</span>',width:200,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellLeft'} 
			,{formatter:gridCellNoneFormatter,field:'job_nm',			id:'job_nm',			name:'<span id="t_job_nm">작업명</span> <span style="color:red;">*</span>',width:200,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			,{formatter:gridCellNoneFormatter,field:'job_class',		id:'job_class',			name:'<span id="t_job_class">등급</span> <span style="color:red;">*</span>',width:60,minWidth:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'confirm_yn',		id:'confirm_yn',		name:'<span id="t_confirm_yn">Confirm</span> <span style="color:red;">*</span>',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'job_gb_nm',		id:'job_gb_nm',			name:'<span id="t_job_gb">작업구분</span> <span style="color:red;">*</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
			,{formatter:gridCellNoneFormatter,field:'cmd_node',			id:'cmd_node',			name:'<span id="t_cmd_node">작업서버</span> <span style="color:red;">*</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'} 
	   		,{formatter:gridCellNoneFormatter,field:'cmd_owner',		id:'cmd_owner',			name:'<span id="t_cmd_owner">실행계정</span> <span style="color:red;">*</span>',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_path',			id:'cmd_path',			name:'<span id="t_cmd_path">실행경로</span>',width:150,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'cmd',				id:'cmd',				name:'<span id="t_cmd">실행명령어 (KM-*:KMScript)</span> <span style="color:red;">*</span>',width:250,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_param',		id:'cmd_param',			name:'<span id="t_cmd_param">실행인수</span>',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'str_input',		id:'str_input',			name:'<span id="t_str_input">Input String</span>',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'str_suc',			id:'str_suc',			name:'<span id="t_str_suc">Success String</span>',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'str_err',			id:'str_err',			name:'<span id="t_str_err">Error String</span>',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_info',		id:'cyclic_info',		name:'<span id="t_cyclic_info">Cyclic(YN,시작기준,분,횟수,종료)</span>',width:450,minWidth:450,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'job_desc',			id:'job_desc',			name:'<span id="t_job_desc">작업상세</span>',width:220,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'err_desc',			id:'err_desc',			name:'<span id="t_err_desc">오류상세</span>',width:220,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'in_job_ids',		id:'in_job_ids',		name:'선행작업 (ex : TEST001,TEST002|O|S) 작업명|A,O(And,Or)|S,E,A,C(Success,Error,All,CTM) - 옵션생략시 And,Success',width:750,minWidth:750,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cal_cd',			id:'cal_cd',			name:'<span id="t_cal_cd">스케줄</span> <span style="color:red;">*</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_ymd',		id:'sched_ymd',			name:'<span id="t_sched_ymd">특정일</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
// 	   		,{formatter:gridCellNoneFormatter,field:'sched_time',		id:'sched_time',		name:'<span id="t_sched_time">시작시간</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_time_h',		id:'sched_time_h',		name:'시작시간(시)',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_time_m',		id:'sched_time_m',		name:'시작시간(분)',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
// 	   		,{formatter:gridCellNoneFormatter,field:'sched_time_to',	id:'sched_time_to',		name:'<span id="t_sched_time_to">시작제한시간</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_time_to_h',	id:'sched_time_to_h',	name:'시작제한시간(시)',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_time_to_m',	id:'sched_time_to_m',	name:'시작제한시간(분)',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
// 	   		,{formatter:gridCellNoneFormatter,field:'crs_time',			id:'crs_time',			name:'<span id="t_crs_time">시작한계시간</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'crs_time_h',		id:'crs_time_h',		name:'시작한계시간(시)',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'crs_time_m',		id:'crs_time_m',		name:'시작한계시간(분)',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
// 	   		,{formatter:gridCellNoneFormatter,field:'cri_time',			id:'cri_time',			name:'<span id="t_cri_time">종료한계시간</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'cri_time_h',		id:'cri_time_h',		name:'종료한계시간(시)',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'cri_time_m',		id:'cri_time_m',		name:'종료한계시간(분)',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
// 	   		,{formatter:gridCellNoneFormatter,field:'max_time',			id:'max_time',			name:'<span id="t_max_time">수행한계시간</span>',width:150,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'max_time_h',		id:'max_time_h',		name:'수행한계시간(시)',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'max_time_m',		id:'max_time_m',		name:'수행한계시간(분)',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'max_time_s',		id:'max_time_s',		name:'수행한계시간(초)',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'max_wait',			id:'max_wait',			name:'<span id="t_max_wait">Max Wait</span>',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'success_sms_yn',	id:'success_sms_yn',	name:'작업성공시 SMS수신여부',width:160,headrCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'group_nm',			id:'group_nm',			name:'그룹 <span style="color:red;">*</span>',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		<%if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(s_job_kind) ){%>
	   		,{formatter:gridCellNoneFormatter,field:'ctm_cond_nm',		id:'ctm_cond_nm',		name:'<span id="t_max_wait">CTMCond</span>',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		<%}%>
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',			id:'grid_idx',			name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'num',				id:'num',				name:'num',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'svr_grp',			id:'svr_grp',			name:'svr_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_kind',			id:'job_kind',			name:'job_kind',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_gb',			id:'job_gb',			name:'job_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_yn',		id:'cyclic_yn',			name:'cyclic_yn',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_start_gb',	id:'cyclic_start_gb',	name:'cyclic_start_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_min',		id:'cyclic_min',		name:'cyclic_min',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_cnt',		id:'cyclic_cnt',		name:'cyclic_cnt',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_stop_ret',	id:'cyclic_stop_ret',	name:'cyclic_stop_ret',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'in_job_id',		id:'in_job_id',			name:'in_job_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'in_opt',			id:'in_opt',			name:'in_opt',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'in_ret',			id:'in_ret',			name:'in_ret',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'max_time_sec',		id:'max_time_sec',		name:'max_time_sec',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,grid_idx:0
		,vscroll:false
		,job_kind:"<%=s_job_kind %>"
	};
	
	var s_t_02 = "작업을 선택하세요.";
	$(document).ready(function(){
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');     
		setGridOptions(gridObj,{multiSelect:false});
		
		$(":input[name*='_ymd']").addClass("ime_disabled").addClass("mask-pint").attr("maxlength","8").keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;});
		$(":input[name*='_ymd']").unbind('click').click(function() {
			dpCalMin(this.id,'yymmdd','<%=CommonUtil.getDateAddYMD(curOrderYmd,0,0,1) %>');
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			e.preventDefault();
		});
		
		$( "#btn_ins" ).show().button().unbind('click').click(function(){
			if($("[name='job_id']:enabled").length<1){
				try{viewProgBar(false);}catch(e){}
				alert("<%=CommonUtil.getMessage("ERROR.16") %>");
				return false;
			}
			
			let jobIds	= "";
			let msg		= "";
			$("[name='job_id']:enabled").each(function(i){
				let jobId = $("[name='job_id']:enabled").eq(i).val();
				
				if(jobId == "") {
					msg += (i+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[작업ID]","") %>\n';
				}
				
				if(jobIds != "") {
					jobIds += ",";
				}
				jobIds += jobId;
			});
			if(msg == "") {
				isDefJobId(jobIds);
			} else {
				alert(msg);
			}
		});
		
		<%-- 
		// IPL서버 작업_ID 자동포맷
		<%if("IPL".equals(s_job_kind) ){ %>
			$(document).on('propertychange change keyup paste input', '#i_job_id, input[id^=job_id]', function(e){ 
				// job_id 변경 
// 				jobIdDefine();     
			});
			
			$(document).on('change', '#i_cmd_node, select[id^=cmd_node]', function(e){
				// job_id 변경
				jobIdDefine();  
			});
		<%} %>
		 --%>
		getExcelDefJobList('<%=excelData%>');
	});
	
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		
		var ss_user_cd 	= '<%=SS_USER_CD%>';
		var ss_user_gb 	= '<%=SS_USER_GB%>';
		
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = "prcFrameP01-<%=s_job_kind%>";
		f.action = "<%=sContextPath %>/works.do?c=c1101_p&win_gb=E&flag="+flag;   
		f.submit();
	}
	
	var aExcelJob = [];
	function initExcelJob(){
		aExcelJob.length = 0;
	}
	
	function getExcelDefJobList(s){
		var aExcelJob = $.parseJSON(s);
		if(aExcelJob.length>0) insExcelJob(aExcelJob);
	}
	
	function insExcelJob(excelJob){
		
		var obj = $('#'+ gridObj.id).data('gridObj');
		
		var rowsObj = new Array();
		for(let i = 0; i < excelJob.length; i++) {
			let jObj = excelJob[i];
			
			rowsObj.push({
					num : jObj.num
				,	job_work		: "<div class='gridInput_area' ><input type='text' id='job_work"+i+"'			name='job_work'			style='width:100%;' value='" + jObj.job_work + "'			/></div>"
				,	job_grp			: "<div class='gridInput_area' ><input type='text' id='job_grp"+i+"'			name='job_grp'			style='width:100%;' value='" + jObj.job_grp + "'			/></div>"
				,	job_id			: "<div class='gridInput_area' ><input type='text' id='job_id"+i+"'				name='job_id'			style='width:100%;' value='" + jObj.job_id + "'				/></div>"
				,	job_nm			: "<div class='gridInput_area' ><input type='text' id='job_nm"+i+"'				name='job_nm'			style='width:100%;' value='" + jObj.job_nm + "'				/></div>"
				,	job_class		: "<div class='gridInput_area' ><input type='text' id='job_class"+i+"'			name='job_class'		style='width:100%;' value='" + jObj.job_class + "'			/></div>"
				,	confirm_yn		: "<div class='gridInput_area' ><input type='text' id='confirm_yn"+i+"'			name='confirm_yn'		style='width:100%;' value='" + jObj.confirm_yn + "'			/></div>"
				,	job_gb_nm		: "<div class='gridInput_area' ><input type='text' id='job_gb_nm"+i+"'			name='job_gb_nm'		style='width:100%;' value='" + jObj.job_gb_nm + "'			/></div>"
				,	cmd_node		: "<div class='gridInput_area' ><input type='text' id='cmd_node"+i+"'			name='cmd_node'			style='width:100%;' value='" + jObj.cmd_node + "'			/></div>"
				,	cmd_owner		: "<div class='gridInput_area' ><input type='text' id='cmd_owner"+i+"'			name='cmd_owner'		style='width:100%;' value='" + jObj.cmd_owner + "'			/></div>"
				,	cmd_path		: "<div class='gridInput_area' ><input type='text' id='cmd_path"+i+"'			name='cmd_path'			style='width:100%;' value='" + jObj.cmd_path + "'			/></div>"
				,	cmd				: "<div class='gridInput_area' ><input type='text' id='cmd"+i+"'				name='cmd'				style='width:100%;' value='" + jObj.cmd + "'				/></div>"
				,	cmd_param		: "<div class='gridInput_area' ><input type='text' id='cmd_param"+i+"'			name='cmd_param'		style='width:100%;' value='" + jObj.cmd_param + "'			/></div>"
				,	str_input		: "<div class='gridInput_area' ><input type='text' id='str_input"+i+"'			name='str_input'		style='width:100%;' value='" + jObj.str_input + "'			/></div>"
				,	str_suc			: "<div class='gridInput_area' ><input type='text' id='str_suc"+i+"'			name='str_suc'			style='width:100%;' value='" + jObj.str_suc + "'			/></div>"
				,	str_err			: "<div class='gridInput_area' ><input type='text' id='str_err"+i+"'			name='str_err'			style='width:100%;' value='" + jObj.str_err + "'			/></div>"
				,	cyclic_info		: "<div class='gridInput_area' ><input type='text' id='cyclic_info"+i+"'		name='cyclic_info'		style='width:100%;' value='" + jObj.cyclic_info + "'		/></div>"
				,	job_desc		: "<div class='gridInput_area' ><input type='text' id='job_desc"+i+"'			name='job_desc'			style='width:100%;' value='" + jObj.job_desc + "'			/></div>"
				,	err_desc		: "<div class='gridInput_area' ><input type='text' id='err_desc"+i+"'			name='err_desc'			style='width:100%;' value='" + jObj.err_desc + "'			/></div>"
				,	in_job_ids		: "<div class='gridInput_area' ><input type='text' id='in_job_ids"+i+"'			name='in_job_ids'		style='width:100%;' value='" + jObj.in_job_ids + "'			/></div>"
				,	cal_cd			: "<div class='gridInput_area' ><input type='text' id='cal_cd"+i+"'				name='cal_cd'			style='width:100%;' value='" + jObj.cal_cd + "'				/></div>"
				,	sched_ymd		: "<div class='gridInput_area' ><input type='text' id='sched_ymd"+i+"'			name='sched_ymd'		style='width:100%;' value='" + jObj.sched_ymd + "'			/></div>"
				,	sched_time_h	: "<div class='gridInput_area' ><input type='text' id='sched_time_h"+i+"'		name='sched_time_h'		style='width:100%;' value='" + jObj.sched_time_h + "'		/></div>"
				,	sched_time_m	: "<div class='gridInput_area' ><input type='text' id='sched_time_m"+i+"'		name='sched_time_m'		style='width:100%;' value='" + jObj.sched_time_m + "'		/></div>"
				,	sched_time_to_h	: "<div class='gridInput_area' ><input type='text' id='sched_time_to_h"+i+"'	name='sched_time_to_h'	style='width:100%;' value='" + jObj.sched_time_to_h + "'	/></div>"
				,	sched_time_to_m	: "<div class='gridInput_area' ><input type='text' id='sched_time_to_m"+i+"'	name='sched_time_to_m'	style='width:100%;' value='" + jObj.sched_time_to_m + "'	/></div>"
				,	crs_time_h		: "<div class='gridInput_area' ><input type='text' id='crs_time_h"+i+"'			name='crs_time_h'		style='width:100%;' value='" + jObj.crs_time_h + "'			/></div>"
				,	crs_time_m		: "<div class='gridInput_area' ><input type='text' id='crs_time_m"+i+"'			name='crs_time_m'		style='width:100%;' value='" + jObj.crs_time_m + "'			/></div>"
				,	cri_time_h		: "<div class='gridInput_area' ><input type='text' id='cri_time_h"+i+"'			name='cri_time_h'		style='width:100%;' value='" + jObj.cri_time_h + "'			/></div>"
				,	cri_time_m		: "<div class='gridInput_area' ><input type='text' id='cri_time_m"+i+"'			name='cri_time_m'		style='width:100%;' value='" + jObj.cri_time_m + "'			/></div>"
				,	max_time_h		: "<div class='gridInput_area' ><input type='text' id='max_time_h"+i+"'			name='max_time_h'		style='width:100%;' value='" + jObj.max_time_h + "'			/></div>"
				,	max_time_m		: "<div class='gridInput_area' ><input type='text' id='max_time_m"+i+"'			name='max_time_m'		style='width:100%;' value='" + jObj.max_time_m + "'			/></div>"
				,	max_time_s		: "<div class='gridInput_area' ><input type='text' id='max_time_s"+i+"'			name='max_time_s'		style='width:100%;' value='" + jObj.max_time_s + "'			/></div>"
				,	max_wait		: "<div class='gridInput_area' ><input type='text' id='max_wait"+i+"'			name='max_wait'			style='width:100%;' value='" + jObj.max_wait + "'			/></div>"
				,	success_sms_yn	: "<div class='gridInput_area' ><input type='text' id='success_sms_yn"+i+"'		name='success_sms_yn'	style='width:100%;' value='" + jObj.success_sms_yn + "'		/></div>"
				,	group_nm		: "<div class='gridInput_area' ><input type='text' id='group_nm"+i+"'			name='group_nm'			style='width:100%;' value='<%=SS_GROUP_CD%>'				/></div>"
				,	ctm_cond_nm		: "<div class='gridInput_area' ><input type='text' id='ctm_cond_nm"+i+"'		name='ctm_cond_nm'		style='width:100%;' value='" + jObj.ctm_cond_nm + "'		/></div>"
				
				,	job_gb			: "<div class='gridInput_area' ><input type='hidden' id='job_gb"+i+"'			name='job_gb'			value='" + jObj.job_gb + "'	/></div>"
				
				,	cyclic_yn		: "<div class='gridInput_area' ><input type='hidden' id='cyclic_yn"+i+"'		name='cyclic_yn'		value=''					/></div>"
				,	cyclic_start_gb	: "<div class='gridInput_area' ><input type='hidden' id='cyclic_start_gb"+i+"'	name='cyclic_start_gb'	value=''					/></div>"
				,	cyclic_min		: "<div class='gridInput_area' ><input type='hidden' id='cyclic_min"+i+"'		name='cyclic_min'		value=''					/></div>"
				,	cyclic_cnt		: "<div class='gridInput_area' ><input type='hidden' id='cyclic_cnt"+i+"'		name='cyclic_cnt'		value=''					/></div>"
				,	cyclic_stop_ret	: "<div class='gridInput_area' ><input type='hidden' id='cyclic_stop_ret"+i+"'	name='cyclic_stop_ret'	value=''					/></div>"
				
				,	in_job_id		: "<div id='in_job_id_div"+i+"'></div>" 
				,	in_opt			: "<div id='in_opt_div"+i+"'></div>"
				,	in_ret			: "<div id='in_ret_div"+i+"'></div>"
				
				,	max_time_sec	: "<div class='gridInput_area' ><input type='hidden' id='max_time_sec"+i+"'		name='max_time_sec'		value=''					/></div>"
				
				,	grid_idx		: obj.grid_idx++
			});
		}
		
		gridObj.rows = rowsObj;
		setGridRows(gridObj);
		
		$("[name='job_gb_nm']").unbind('keyup').keyup(function(e){
			let thisId	= $(this).attr("id");
			let thisIdx	= thisId.replace($(this).attr("name"),"");
			
			$("#job_gb" + thisIdx).val('');
			
			let aGb		= "<%=CommonUtil.getMessage("JOB.GB."+s_job_kind)%>".split(",");
			let aGbNm	= "<%=CommonUtil.getMessage("JOB.GB.E."+s_job_kind)%>".split(",");
			for(let i = 0; i < aGb.length; i++) {
				if(aGbNm[i] == $(this).val()) {
					$("#job_gb" + thisIdx).val(aGb[i]);
				}
			}
			
// 			if(e.keyCode==13 && $('#i_cmd_node').val()!='' ){
// 				var sCmd = trim($(this).val());
// 				if(sCmd.length>3 && sCmd.substring(0,3)=='KM-' && trim(sCmd.substring(3,4))!=''){
// 					getAutoKMList(this,sCmd.substring(3),$('#i_cmd_node').val());
// 				}
// 			}
		});
	}
	
//	작업ID 포맷 자동완성 
	function jobIdDefine() {
	
		var job_id = $('input[name=job_id]:enabled[type=text]').val();
		var job_grp = $('input[name=job_grp]:enabled[type=text]').val(); 
		var cmd_node = $('select[name=cmd_node]:enabled').val();
		
		var first_job_id = '';    
		var is_job_id_chk = false;
		
		if(job_id != undefined) {
// 			if(job_grp != '' && job_grp != undefined) {
				 
				first_job_id = 'I_' + cmd_node.toUpperCase() + '_';      
				
				$('input[name=job_id]:enabled').val(first_job_id); 
				
// 				if(job_id != '') { 
// 					if(job_id != job_grp.toUpperCase()+'_') {
// 						is_job_id_chk = true; 
// 					}
// 				}
// 			} 
		}
	}
	
	function isDefJobId(jobIds, idx){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobIdChk&job_ids='+jobIds;
		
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
						
						var job_ids = '';
						if(items.attr('cnt')=='0'){
						}else{
							items.find('item').each(function(i){
								job_ids = $(this).find('job_ids').text();
<%-- 								alert('작업ID ' + job_ids + ' <%=CommonUtil.getMessage("ERROR.36") %>'); --%>
							});
						}
						let prcChk = true;
						$("[name='job_id']:enabled").each(function(i){
							prcChk = defValidationChk(i, job_ids);
							if(!prcChk) {
								return false;
							}
						});
						if(prcChk) {
							goPrc('ins');
						}
					});
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function isNullInputChk(obj) {
		try{
			sValue = ( (obj.val()!=null&&obj.val()!='')? trim(obj.val()):"" );
		}catch(e){
			sValue = ( (obj.value!='')? trim(obj.value):"" );
		}
		
		if( sValue != "" ) return false;
		
		return true;
	}
	
	function defValidationChk(idx, job_ids) {
		
		if(job_ids.indexOf(getCellValue(gridObj,idx,'job_id')) > -1) {
			msg += (idx+1) + '행의 [작업ID]가 <%=CommonUtil.getMessage("ERROR.36") %>\n';
		}
		 
		var msg = "";
		
		let jobId = $("[name='job_id']:enabled").eq(idx).val();
			
		if(!isJobId(jobId)){
			try{viewProgBar(false);}catch(e){}
			msg += (idx+1) + '행의 <%=CommonUtil.getMessage("ERROR.28") %>\n';
// 			$("[name='job_id']:enabled").eq(idx).focus();
		}
	
		
		if( isNullInputChk($("[name='job_nm']:enabled").eq(idx)) ){
			msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[작업명]","") %>\n';
		}
		if( isNullInputChk($("[name='job_class']:enabled").eq(idx)) ){
			msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[등급]","") %>\n';
		}
		if( isNullInputChk($("[name='confirm_yn']:enabled").eq(idx)) ){
			msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Confirm]","") %>\n';
		}
		if( isNullInputChk($("[name='job_work']:enabled").eq(idx)) ){
			msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[업무그룹]","") %>\n';
		}
		if( isNullInputChk($("[name='job_grp']:enabled").eq(idx)) ){
			msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[작업그룹]","") %>\n';
		}
		if( isNullInputChk($("[name='job_gb_nm']:enabled").eq(idx)) ){
			msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[작업구분]","") %>\n';
		} else {
			var jog_gbs = '<%=CommonUtil.getMessage("JOB.GB."+s_job_kind)%>';
			var job_gb_arr = jog_gbs.split(",");
			if( job_gb_arr.indexOf($("[name='job_gb']:enabled").eq(idx).val()) == -1 ){
				msg += (idx+1) + '행의 [작업구분] 형식이 맞지 않습니다.\n';
			}
		}
		if( isNullInputChk($("[name='cmd_node']:enabled").eq(idx)) ){
			msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[작업서버]","") %>\n';
		}
		if( isNullInputChk($("[name='group_nm']:enabled").eq(idx)) ){
			msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[그룹]","") %>\n';
		}
		
		<%if("IPL".equals(s_job_kind) ){ %> 
			var is_job_id_chk = false;
// 			IPL_서버 작업ID 포맷체크  
			if(!$('input[name=job_id]:enabled').val().startsWith('I_' + $('[name=cmd_node]:enabled').eq(idx).val().toUpperCase() + '_')) { 
				is_job_id_chk = true;
			}
		
			if(is_job_id_chk) {
				msg += (idx+1) + '행의 [작업ID]가 [작업그룹_작업서버] 형식으로 되어있지 않습니다.\n';
			}
		<%} %>
		
		if(!isJobGrp($("[name='job_grp']:enabled").eq(idx).val())){
			msg += (idx+1) + '행의 <%=CommonUtil.getMessage("ERROR.40") %>\n';
// 			$("[name='job_grp']:enabled").eq(idx).focus();
		}
		
		if(gridObj.job_kind=="IPL" 
				//|| gridObj.job_kind=="CHK_C"
				){
			if(trim($("[name='sched_ymd']:enabled").eq(idx).val())!='' 
					|| $("[name='cal_cd']:enabled").eq(idx).val()!='ETC'){
// 				alert("해당 카테고리의 작업은 스케줄을 입력할수 없습니다.");
				msg += (idx+1) + '행의 해당 카테고리의 작업은 스케줄을 ETC로 입력해야합니다.\n';
			}
		} else {
			if( isNullInputChk($("[name='cal_cd']:enabled").eq(idx)) ){
				msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[스케줄]","") %>\n';
			}
		}
		
		if(gridObj.job_kind=="CHK_C" || gridObj.job_kind=="CHK_N" || gridObj.job_kind=="CHK_L"){
			if( $("[name='in_job_ids']:enabled").length>0 ){
// 				alert("해당 카테고리의 작업은 선행작업을 입력할수 없습니다.");
				msg += (idx+1) + '행의 해당 카테고리의 작업은 선행작업을 입력할수 없습니다.\n';
			}
		}
		
		if(gridObj.job_kind=="CHK_C" || gridObj.job_kind=="CHK_N"){
			if(trim($("[name='cyclic_yn']:enabled").eq(idx).val())=='Y'){
// 				alert("해당 카테고리의 작업은 Cyclic을 입력할수 없습니다.");
				//msg += (idx+1) + '행의 해당 카테고리의 작업은 Cyclic을 입력할수 없습니다.\n';
			}
		}
		
		if(gridObj.job_kind=="CHK_C"){
			if($("[name='sched_time_h']:enabled").eq(idx).val()!=''
				|| $("[name='sched_time_m']:enabled").eq(idx).val()!=''){
				alert("해당 카테고리의 작업은 시작시간을 입력할수 없습니다.");
				bErr = true;
				return false;
			}
			if($("[name='sched_time_to_h']:enabled").eq(idx).val()!=''
				|| $("[name='sched_time_to_m']:enabled").eq(idx).val()!=''){
				alert("해당 카테고리의 작업은 시작제한시간을 입력할수 없습니다.");
				bErr = true;
				return false;
			}
		}
		
		// popDefJobM.jsp 의 체크로직 동기화 (2023.06.11 강명준)
		//if(gridObj.job_kind=="CHK_N" || gridObj.job_kind=="CHK_L"){
		if((gridObj.job_kind=="CHK_N" || gridObj.job_kind=="CHK_L") && $("[name='cal_cd']:enabled").eq(idx).val()!='ETC'){

			if( isNullInputChk($("[name='sched_time_h']:enabled").eq(idx)) ){
				msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시작시간]","") %>\n';
			}
		}
		
		if($("[name='job_gb']:enabled").eq(idx).val()!='DU'){
			
			if($("[name='job_gb']:enabled").eq(idx).val()!='WA'){
				if( isNullInputChk($("[name='cmd_owner']:enabled").eq(idx)) ){
					msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[실행계정]","") %>\n';
				}
				if( isNullInputChk($("[name='cmd']:enabled").eq(idx)) ){
					msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[실행명령어]","") %>\n';
				}
				
				var sTmp = trim($("[name='cmd_path']:enabled").eq(idx).val());
				if(sTmp.length>0){
					sTmp = sTmp.substring(sTmp.length-1);
					//alert(sTmp);
					if(sTmp!='/' && sTmp!='\\'){
						msg += (idx+1) + '행의 <%=CommonUtil.getMessage("ERROR.39") %>\n';
					}
				}
			}
			
		}
		

		setSelectedValue(document.getElementById('i_cyclic_yn'),'N');
		$("#cyclic_yn"+idx).val('N');
		$("#cyclic_start_gb"+idx).val('');
		$("#cyclic_min"+idx).val('');
		$("#cyclic_cnt"+idx).val('');
		$("#cyclic_stop_ret"+idx).val('');
		
		var cyclic_info = $("[name='cyclic_info']:enabled").eq(idx).val();
		if(cyclic_info!=null && cyclic_info.length>0){
			if( cyclic_info.indexOf('|') >-1 ){
				var aTmp = cyclic_info.split('|');
				for(var j=0;j<aTmp.length;j++){
					var sTmp = aTmp[j];
					
					if(sTmp !=null && sTmp != ''){
						sTmp = trim(sTmp);
						
						if(j==0) $("#cyclic_yn"+idx).val(sTmp);
						if(j==1) $("#cyclic_start_gb"+idx).val(sTmp);
						if(j==2) $("#cyclic_min"+idx).val(sTmp);
						if(j==3) $("#cyclic_cnt"+idx).val(sTmp);
						if(j==4) $("#cyclic_stop_ret"+idx).val(sTmp);
					}	
				}
			} else if(cyclic_info != 'N'){
				msg += (idx+1) + '행의 [Cyclic] 형식이 맞지 않습니다.\n';
			}
		}
		
		if($("#cyclic_yn"+idx).val() == 'N') {
			$("#cyclic_start_gb"+idx).val('E');
		}
		
		if($("[name='cyclic_yn']:enabled").eq(idx).val()!='Y' && $("[name='cyclic_yn']:enabled").eq(idx).val()!='N'){
			msg += (idx+1) + '행의 [Cyclic] 형식이 맞지 않습니다. (첫번째 Y or N)\n';
		}
		
		if($("[name='cyclic_yn']:enabled").eq(idx).val()=='Y'){
			
			if( isNullInputChk($("[name='cyclic_start_gb']:enabled").eq(idx)) ){
				msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Cyclic(시작기준)]","") %>\n';
			}else{
				let cyclic_start_gb = $("[name='cyclic_start_gb']:enabled").eq(idx).val();
				if( cyclic_start_gb != 'S' && cyclic_start_gb != 'E' ){
<%-- 					alert('<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Cyclic(분)]","") %>'); --%>
					msg += (idx+1) + '행의 [Cyclic(시작기준)] 형식이 맞지 않습니다. (두번째 S or E)\n';
// 					$("[name='cyclic_min']:enabled").eq(idx).focus();
				}
			}
			
			if( isNullInputChk($("[name='cyclic_min']:enabled").eq(idx)) ){
				msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Cyclic(분)]","") %>\n';
			}else{
				let cyclic_min = $("[name='cyclic_min']:enabled").eq(idx).val();
				if( isNaN(cyclic_min) || parseInt(cyclic_min,10) < 1 ){
<%-- 					alert('<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Cyclic(분)]","") %>'); --%>
					msg += (idx+1) + '행의 [Cyclic(분)] 형식이 맞지 않습니다. (세번쨰 1이상)\n';
// 					$("[name='cyclic_min']:enabled").eq(idx).focus();
				}
			}
			
			if( isNullInputChk($("[name='cyclic_cnt']:enabled").eq(idx)) ){
				msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Cyclic(횟수)]","") %>\n';
			}else{
				let cyclic_cnt = $("[name='cyclic_cnt']:enabled").eq(idx).val();
				if( isNaN(cyclic_cnt) || parseInt(cyclic_cnt,10) < 1 ){
<%-- 					alert('<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Cyclic(횟수)]","") %>'); --%>
					msg += (idx+1) + '행의 [Cyclic(횟수)] 형식이 맞지 않습니다. (네번쨰 1이상)\n';
// 					$("[name='cyclic_cnt']:enabled").eq(idx).focus();
				}
			}
			
			let cyclic_stop_ret = $("[name='cyclic_stop_ret']:enabled").eq(idx).val();
			if( cyclic_stop_ret != 'S' && cyclic_stop_ret != 'E' && cyclic_stop_ret != '' ){
				msg += (idx+1) + '행의 [Cyclic(종료)] 형식이 맞지 않습니다. (다섯번째 S or E)\n';
			}
			
		}
		
		if($("[name='sched_time_h']:enabled").eq(idx).val()!='' || $("[name='sched_time_m']:enabled").eq(idx).val()!='' ){
			if( isNullInputChk($("[name='sched_time_h']:enabled").eq(idx)) ){
				msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시작시간(시)]","") %>\n'; 
			} else {
				let sched_time_h = $("[name='sched_time_h']:enabled").eq(idx).val();
				if( isNaN(sched_time_h) || sched_time_h.length != 2 || !( 0 <= parseInt(sched_time_h,10) && parseInt(sched_time_h,10) < 24 ) ){
					msg += (idx+1) + '행의 [시작시간(시)] 형식이 맞지 않습니다. (00 ~ 23)\n';
				}
			}
			if( isNullInputChk($("[name='sched_time_m']:enabled").eq(idx)) ){
				msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시작시간(분)]","") %>\n';
			} else {
				let sched_time_m = $("[name='sched_time_m']:enabled").eq(idx).val();
				if( isNaN(sched_time_m) || sched_time_m.length != 2 || !( 0 <= parseInt(sched_time_m,10) && parseInt(sched_time_m,10) < 60 ) ){
					msg += (idx+1) + '행의 [시작시간(분)] 형식이 맞지 않습니다. (00 ~ 59)\n';
				}
			}
		}
		
		if($("[name='sched_time_to_h']:enabled").eq(idx).val()!='' || $("[name='sched_time_to_m']:enabled").eq(idx).val()!='' ){
			if( isNullInputChk($("[name='sched_time_to_h']:enabled").eq(idx)) ){
				msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시작제한시간(시)]","") %>\n';
			} else {
				let sched_time_to_h = $("[name='sched_time_to_h']:enabled").eq(idx).val();
				if( isNaN(sched_time_to_h) || sched_time_to_h.length != 2 || !( 0 <= parseInt(sched_time_to_h,10) && parseInt(sched_time_to_h,10) < 24 ) ){
					msg += (idx+1) + '행의 [시작제한시간(시)] 형식이 맞지 않습니다. (00 ~ 23)\n';
				}
			}
			if( isNullInputChk($("[name='sched_time_to_m']:enabled").eq(idx)) ){
				msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시작제한시간(분)]","") %>\n';
			} else {
				let sched_time_to_m = $("[name='sched_time_to_m']:enabled").eq(idx).val();
				if( isNaN(sched_time_to_m) || sched_time_to_m.length != 2 || !( 0 <= parseInt(sched_time_to_m,10) && parseInt(sched_time_to_m,10) < 60 ) ){
					msg += (idx+1) + '행의 [시작제한시간(분)] 형식이 맞지 않습니다. (00 ~ 59)\n';
				}
			}
		}
		
		if($("[name='crs_time_h']:enabled").eq(idx).val()!='' || $("[name='crs_time_m']:enabled").eq(idx).val()!='' ){
			if( isNullInputChk($("[name='crs_time_h']:enabled").eq(idx)) ){
				msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시작한계시간(시)]","") %>\n';
			} else {
				let crs_time_h = $("[name='crs_time_h']:enabled").eq(idx).val();
				if( isNaN(crs_time_h) || crs_time_h.length != 2 || !( 0 <= parseInt(crs_time_h,10) && parseInt(crs_time_h,10) < 24 ) ){
					msg += (idx+1) + '행의 [시작한계시간(시)] 형식이 맞지 않습니다. (00 ~ 23)\n';
				}
			}
			if( isNullInputChk($("[name='crs_time_m']:enabled").eq(idx)) ){
				msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시작한계시간(분)]","") %>\n';
			} else {
				let crs_time_m = $("[name='crs_time_m']:enabled").eq(idx).val();
				if( isNaN(crs_time_m) || crs_time_m.length != 2 || !( 0 <= parseInt(crs_time_m,10) && parseInt(crs_time_m,10) < 60 ) ){
					msg += (idx+1) + '행의 [시작한계시간(분)] 형식이 맞지 않습니다. (00 ~ 59)\n';
				}
			}
		}
		
		if($("[name='cri_time_h']:enabled").eq(idx).val()!='' || $("[name='cri_time_m']:enabled").eq(idx).val()!='' ){
			if( isNullInputChk($("[name='cri_time_h']:enabled").eq(idx)) ){
				msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[종료한계시간(시)]","") %>\n';
			} else {
				let cri_time_h = $("[name='cri_time_h']:enabled").eq(idx).val();
				if( isNaN(cri_time_h) || cri_time_h.length != 2 || !( 0 <= parseInt(cri_time_h,10) && parseInt(cri_time_h,10) < 24 ) ){
					msg += (idx+1) + '행의 [종료한계시간(시)] 형식이 맞지 않습니다. (00 ~ 23)\n';
				}
			}
			if( isNullInputChk($("[name='cri_time_m']:enabled").eq(idx)) ){
				msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[종료한계시간(분)]","") %>\n';
			} else {
				let cri_time_m = $("[name='cri_time_m']:enabled").eq(idx).val();
				if( isNaN(cri_time_m) || cri_time_m.length != 2 || !( 0 <= parseInt(cri_time_m,10) && parseInt(cri_time_m,10) < 60 ) ){
					msg += (idx+1) + '행의 [종료한계시간(분)] 형식이 맞지 않습니다. (00 ~ 59)\n';
				}
			}
		}
		
		$("[name='max_time_sec']:enabled").eq(idx).val('');
		if($("[name='max_time_h']:enabled").eq(idx).val()!='' || $("[name='max_time_m']:enabled").eq(idx).val()!='' || $("[name='max_time_s']:enabled").eq(idx).val()!='' ){
			if( isNullInputChk($("[name='max_time_h']:enabled").eq(idx)) ){
				msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[수행한계시간(시)]","") %>\n';
			} else {
				let max_time_h = $("[name='max_time_h']:enabled").eq(idx).val();
				if( isNaN(max_time_h) || max_time_h.length != 2 || !( 0 <= parseInt(max_time_h,10) && parseInt(max_time_h,10) < 24 ) ){
					msg += (idx+1) + '행의 [수행한계시간(시)] 형식이 맞지 않습니다. (00 ~ 23)\n';
				}
			}
			if( isNullInputChk($("[name='max_time_m']:enabled").eq(idx)) ){
				msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[수행한계시간(분)]","") %>\n';
			} else {
				let max_time_m = $("[name='max_time_m']:enabled").eq(idx).val();
				if( isNaN(max_time_m) || max_time_m.length != 2 || !( 0 <= parseInt(max_time_m,10) && parseInt(max_time_m,10) < 60 ) ){
					msg += (idx+1) + '행의 [수행한계시간(분)] 형식이 맞지 않습니다. (00 ~ 59)\n';
				}
			}
			if( isNullInputChk($("[name='max_time_s']:enabled").eq(idx)) ){
				msg += (idx+1) + '행의 <%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[수행한계시간(초)]","") %>\n';
			} else {
				let max_time_s = $("[name='max_time_s']:enabled").eq(idx).val();
				if( isNaN(max_time_s) || max_time_s.length != 2 || !( 0 <= parseInt(max_time_s,10) && parseInt(max_time_s,10) < 60 ) ){
					msg += (idx+1) + '행의 [수행한계시간(초)] 형식이 맞지 않습니다. (00 ~ 59)\n';
				}
			}
			
			var iTmp = parseInt($("[name='max_time_s']:enabled").eq(idx).val(),10);
			iTmp += (parseInt($("[name='max_time_m']:enabled").eq(idx).val(),10)*60);
			iTmp += (parseInt($("[name='max_time_h']:enabled").eq(idx).val(),10)*60*60);
			if(iTmp>0) $("[name='max_time_sec']:enabled").eq(idx).val(iTmp);
		}
		
		if(gridObj.job_kind=="IPL" || gridObj.job_kind=="IPL_D" || gridObj.job_kind=="DR"){
			if( trim($("[name='max_wait']:enabled").eq(idx).val())=='' ){
				$("[name='max_wait']:enabled").eq(idx).val('1');
			}
		}
		<%if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(s_job_kind) ){%>
		
		<%}%>
		
		var in_job_ids = $("[name='in_job_ids']:enabled").eq(idx).val();
		var in_job_id_ins	= "";
		var in_opt_ins		= "";
		var in_ret_ins		= "";
		$("#in_job_id_div"+idx).html('')
		$("#in_opt_div"+idx).html('')
		$("#in_ret_div"+idx).html('')
		if(in_job_ids!=null && in_job_ids.length>0){
			var aTmp = in_job_ids.split(',');
			for(var j=0;j<aTmp.length;j++){
				var sTmp = aTmp[j];
				
				if(sTmp !=null && sTmp != ''){
					var in_job_id = '';
					var in_opt = '';
					var in_ret = '';
					if( sTmp.indexOf('|') >-1){
						var aTmp1 = sTmp.split('|');
						in_job_id = trim(aTmp1[0]);
						in_opt = trim(aTmp1[1]);
						if( in_opt!='A' && in_opt!='O' ) in_opt = 'A';
						try{
							in_ret = trim(aTmp1[2]);
							if( in_ret!='S' && in_ret!='E' && in_ret!='A' && in_ret!='C' ) in_ret = 'S';
						}catch(e){
							in_ret = 'S';
						}
					}else{
						in_job_id = trim(sTmp);
						in_opt = 'A';
						in_ret = 'S';
					}
					
					in_job_id_ins	+= "<input type='hidden' id='"+jobId+"__in_job_id"+j+"' name='"+jobId+"__in_job_id' value='" + in_job_id.toUpperCase() + "' />";
					in_opt_ins		+= "<input type='hidden' id='"+jobId+"__in_opt"+j+"' name='"+jobId+"__in_opt' value='" + in_opt + "' />";
					in_ret_ins		+= "<input type='hidden' id='"+jobId+"__in_ret"+j+"' name='"+jobId+"__in_ret' value='" + in_ret + "' />";
				}
			}
			
			$("#in_job_id_div"+idx).html(in_job_id_ins);
			$("#in_opt_div"+idx).html(in_opt_ins);
			$("#in_ret_div"+idx).html(in_ret_ins);
		}
		if(msg == ''){
			return true;
		}else{
			setGridSelectedRow(gridObj,idx);
			alert(msg);
			try{viewProgBar(false);}catch(e){}
			return false;
		}
	}
	
</script>

 