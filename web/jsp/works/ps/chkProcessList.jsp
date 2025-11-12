<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	String s_ps_chk_cd = CommonUtil.isNull(paramMap.get("s_ps_chk_cd"));
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_svr_cg = CommonUtil.isNull(paramMap.get("s_svr_cg"));
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String s_svr_grp_s = CommonUtil.isNull(paramMap.get("s_svr_grp_s"));
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
	String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
	String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
	String s_plan = CommonUtil.isNull(paramMap.get("s_plan"));
	String s_user_nm = CommonUtil.isNull(paramMap.get("s_user_nm"));
	String s_approval_yn = CommonUtil.isNull(paramMap.get("s_approval_yn"));
	String auto_reload = CommonUtil.isNull(paramMap.get("auto_reload"));
	
	
%>


<div id="dl_week_time"
	style='overflow: hidden; display: none; padding: 0;'>
	<div id="g_addApprovalLineConf" class="ui-widget-header ui-corner-all"
		style='width: 330px; height: 20px;padding: 10px;'>
		<select id='week_s_h' name='week_s_h' class='cl_ins'>
			<option value=''>--</option>
			<%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%>
		</select> : <select id='week_s_m' name='week_s_m' class='cl_ins'>
			<option value=''>--</option>
			<%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%>
		</select> ~ <select id='week_e_h' name='week_e_h' class='cl_ins'>
			<option value=''>--</option>
			<%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%>
		</select> : <select id='week_e_m' name='week_e_m' class='cl_ins'>
			<option value=''>--</option>
			<%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%>
		</select> 
		<div style="float: right; right: 16px; position: relative; top: -3px;">
		<span id="btn_setTime"
			class="ui-button ui-widget ui-state-default ui-corner-all ui-button-text-only"
			role="button" aria-disabled="false"><span
			class="ui-button-text">저장</span></span> <span id="btn_delTime"
			class="ui-button ui-widget ui-state-default ui-corner-all ui-button-text-only"
			role="button" aria-disabled="false"><span
			class="ui-button-text">삭제</span></span>
		</div>
	</div>
</div>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_00' ><a href="#">전체선택</a></li>
	<li id='contextMenu_01_01' ><a href="#">Selected : 작업 [삭제]</a></li>
</ul>

<div id="dl_import" style='overflow: hidden; display: none; padding: 0;'>
	<table style='width: 100%; height: 100%; border: none;'>
		<tr>
			<td id='ly_g_import' style='vertical-align: top;'>
				<form id="f_import" name="f_import" method="post"
					onsubmit="return false;" enctype="multipart/form-data">

					<div id="g_import" class="ui-widget-header ui-corner-all"></div>
				</form>
			</td>
		</tr>
		<tr style='height: 10px;'>
			<td style='vertical-align: top; height: 0px;'>
				<h5 class="ui-widget-header ui-corner-all">
					<div align='right' class='btn_area_s'>
						<div style='float: left;'>
							<span id='btn_excel_sample'>Excel Sample</span>
						</div>
						<span id='btn_import'>Import</span>
					</div>
				</h5>
			</td>
		</tr>
	</table>
</div>
<table style='width: 100%; height: 100%; border: none;'>
	<tr style='height: 10px;'>
		<td style='vertical-align: top; height: 0px;'>
			<h4 class="ui-widget-header ui-corner-all">
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
				<input type="hidden" name="s_svr_grp" value="<%=s_svr_grp%>"/>
				<input type="hidden" name="s_svr_grp_s" value="<%=s_svr_grp_s%>"/>
				
					<ul id='ly_searchMenu_01' style='position: absolute; z-index: 2999; display: none;'>
						<li id='searchMenu_r' style='width: 230px; text-align: center;'>
							<div style='padding-bottom: 2px;'>Auto Reload (Sec)</div>
							<div class='cl_radio'>
								<input type='radio' name='auto_reload' id='auto_reload_a' value='' checked /><label for='auto_reload_a'>Stop</label>
								<%
									aGb = "20,30,60,90".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='auto_reload' id='auto_reload_"+i+"' value='"+aGb[i]+"' "+( (auto_reload.equals(aGb[i]))?" checked ":"" )+" /><label for='auto_reload_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
							</div>
						</li>
						<li id='searchMenu_01_01' style='width: 230px;padding-top: 8px;'>
							<div style='float: left; padding-top: 3px; width: 60px;'>호스트명:</div>
							<input type='text' id='s_cmd_node' name='s_cmd_node' value='<%=s_cmd_node %>' style='width: 80px;' />
							<div style='clear: both;' />

							<div style='float: left; padding-top: 3px; width: 80px;'>어플리케이션:</div>
							<br/>
							<div style='clear: both;' />
							<div class='cl_radio'>
								<input type='radio' name='s_ps_chk_gb' id='s_ps_chk_gb_a' value='' checked /><label for='s_ps_chk_gb_a'>전체</label>
								<%
									aGb = "Process,Web Check,DB Check,Command".split(","); 
									for(int i=0;i<aGb.length;i++){
// 										if (i > 0 && i % 1 == 0) {
// 											out.print("<div style='float:left;padding-top:3px;width:60px;'></div>");
											
// 										}
										out.print("<input type='radio' name='s_ps_chk_gb' id='s_ps_chk_gb_"+i+"' value='0"+(i+1)+"' "+( (s_approval_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_ps_chk_gb_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
							</div>
							<div style='clear: both;' />

							<div style='text-align: right; padding: 5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
						</li>
					</ul>

					<div id='t_<%=gridId %>' class='title_area'>
						<span> 프로세스 정보 [<%=s_svr_grp == "" ? "전체":s_svr_grp %><%=s_svr_grp_s == "" ? "" : ":" + s_svr_grp_s %><%=s_cmd_node == "" ? "" : ":" + s_cmd_node %>] </span>
					</div>
				</form>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align: top;'>
			<form id="f_1" name="f_1" method="post" onsubmit="return false;">
				<input type="hidden" id="delList" name="delList">
				<div id='hid_inputs' style='display: none;'></div>

				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all"></div>
			</form>
		</td>
	</tr>
	<tr style='height: 10px;'>
		<td style='vertical-align: top; height: 0px;'>
			<h4 class="ui-widget-header ui-corner-all">
				<div align='right' class='btn_area'>
					<div id='ly_total_cnt' style='padding-top: 5px; float: left;'></div>
					<div style='padding-top: 5px;padding-left: 15px; float: left;'>
					<img src='<%=sContextPath %>/imgs/icon_s/chk-02.png' />:사용안함
					<img src='<%=sContextPath %>/imgs/icon_s/chk-03.png' />:정상
					<img src='<%=sContextPath %>/imgs/icon_s/chk-01.png' />:체크대기중
					<img src='<%=sContextPath %>/imgs/icon_s/chk-04.png' />:체크오류
					<img src='<%=sContextPath %>/imgs/icon_s/chk-05.png' />:체크불가

					</div>
					<span id='btn_cancel' style='display: none'>취소</span>
					<span id='btn_udt' style='display: none'>저장</span>
					<span id='btn_del' style='display: none'>삭제</span>
					<span id='btn_ins' style='display: none'>등록</span>
					<span id="btn_excel" style='display: none' class="ui-button ui-widget ui-state-default ui-corner-all ui-button-text-only" role="button" aria-disabled="false">
						<span class="ui-button-text">Excel Import</span>
					</span>
					<span id="btn_excel_export" style='display: none' class="ui-button ui-widget ui-state-default ui-corner-all ui-button-text-only" role="button" aria-disabled="false">
						<span class="ui-button-text">Excel Export</span>
					</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<script>
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = '';
		var doc_cd = getCellValue(gridObj,row,'doc_cd');
		if(columnDef.id=='doc_state_nm'){
			ret = "<a href='#' onclick=\"popDocView('V','<%=sContextPath %>','"+doc_cd+"', '<%=SS_USER_CD %>');\" />"+value+"</a>";
		}
		return ret;
	}
	var headerObj = new Array();
	headerObj.push({name:"",id_s:'no',id_e:'no'});
	headerObj.push({name:"",id_s:'chk_status_v',id_e:'chk_status_v'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='cmd_node_s' name='cmd_node' style='width:100%;' class='cl_s' ></div>",id_s:'cmd_node',id_e:'cmd_node'});
// 	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='ps_grp_s' name='ps_grp' style='width:100%;' class='cl_s' ></div>",id_s:'ps_grp',id_e:'ps_grp'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='ps_grp_s' name='ps_grp' style='width:100%;' class='cl_s'><option value='Server' >Server</option></select></div>",id_s:'ps_grp',id_e:'ps_grp'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='ps_chk_gb_s' name='ps_chk_gb' style='width:100%;' class='cl_s'><option value='01' >Process</option><option value='02' >Web Check</option><option value='03' >DB Check</option><option value='04' >Command</option></select></div>",id_s:'ps_chk_gb',id_e:'ps_chk_gb'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='ps_chk_cd_s' name='ps_chk_cd' style='width:100%;' class='cl_s' ></div>",id_s:'ps_chk_cd',id_e:'ps_chk_cd'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='ps_chk_db_gb_s' name='ps_chk_db_gb' style='width:100%;display:none;' class='cl_s'><option value='01' >oracle</option><option value='02' >postgresql</option><option value='03' >mysql</option><option value='04' >mssql</option><option value='05' >sybase</option></select></div>",id_s:'ps_chk_db_gb',id_e:'ps_chk_db_gb'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='ps_chk_nm_s' name='ps_chk_nm' style='width:100%;' class='cl_s' ></div>",id_s:'ps_chk_nm',id_e:'ps_chk_nm'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='ps_chk_user_s' name='ps_chk_user' style='width:100%;' class='cl_s' ></div>",id_s:'ps_chk_user',id_e:'ps_chk_user'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='password' id='ps_chk_pwd_s' name='ps_chk_pwd' style='width:100%;' class='cl_s' ></div>",id_s:'ps_chk_pwd_nm',id_e:'ps_chk_pwd_nm'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='ps_chk_str_s' name='ps_chk_str' style='width:100%;' class='cl_s' ></div>",id_s:'ps_chk_str',id_e:'ps_chk_str'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='ps_chk_url_s' name='ps_chk_url' style='width:100%;' class='cl_s' ></div>",id_s:'ps_chk_url',id_e:'ps_chk_url'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='ps_chk_query_s' name='ps_chk_query' style='width:100%;' class='cl_s' ></div>",id_s:'ps_chk_query',id_e:'ps_chk_query'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='ps_except_str_s' name='ps_except_str' style='width:100%;' class='cl_s' ></div>",id_s:'ps_except_str',id_e:'ps_except_str'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='ps_timeout_s' name='ps_timeout' style='width:100%;' class='cl_s' ></div>",id_s:'ps_timeout',id_e:'ps_timeout'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='ps_min_cnt_s' name='ps_min_cnt' style='width:100%;' class='cl_s' ></div>",id_s:'ps_min_cnt',id_e:'ps_min_cnt'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='ps_max_cnt_s' name='ps_max_cnt' style='width:100%;' class='cl_s' ></div>",id_s:'ps_max_cnt',id_e:'ps_max_cnt'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='ps_chk_time_s' name='ps_chk_time' style='width:100%;' class='cl_s' ></div>",id_s:'ps_chk_time',id_e:'ps_chk_time'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='event_level_s' name='event_level' style='width:100%;' class='cl_s'><option value='03' >Warning</option><option value='02' >Major</option><option value='01' >Critical</option></select></div>",id_s:'event_level_nm',id_e:'event_level_nm'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='checkbox' id='week_1_s' name='week_1' value='' class='cl_s' >월  <input type='checkbox' id='week_2_s' name='week_2' value='' class='cl_s' >화  <input type='checkbox' id='week_3_s' name='week_3' value='' class='cl_s' >수  <input type='checkbox' id='week_4_s' name='week_4' value='' class='cl_s' >목  <input type='checkbox' id='week_5_s' name='week_5' value='' class='cl_s' >금  <input type='checkbox' id='week_6_s' name='week_6' value='' class='cl_s' >토  <input type='checkbox' id='week_7_s' name='week_7' value='' class='cl_s' >일</div>",id_s:'event_except_info',id_e:'event_except_info'});
	
	headerObj.push({name:"",id_s:'ps_cnt',id_e:'ps_cnt'});
	headerObj.push({name:"",id_s:'ps_date',id_e:'ps_date'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='use_yn_s' name='use_yn' style='width:100%;' class='cl_s'><option value='Y' >Y</option><option value='N' >N</option></select></div>",id_s:'use_yn',id_e:'use_yn'});
	
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			   		{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'chk_status_v',id:'chk_status_v',name:'상태',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			   		,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'호스트명',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			   		,{formatter:gridCellNoneFormatter,field:'ps_grp',id:'ps_grp',name:'메세지그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			   		,{formatter:gridCellNoneFormatter,field:'ps_chk_gb',id:'ps_chk_gb',name:'어플리케이션',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		 	   		,{formatter:gridCellNoneFormatter,field:'event_level_nm',id:'event_level_nm',name:'level',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			   		,{formatter:gridCellNoneFormatter,field:'ps_chk_cd',id:'ps_chk_cd',name:'프로세스명',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			   		,{formatter:gridCellNoneFormatter,field:'ps_chk_nm',id:'ps_chk_nm',name:'오브젝트',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			   		,{formatter:gridCellNoneFormatter,field:'ps_cnt',id:'ps_cnt',name:'프로세스 개수',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			   		,{formatter:gridCellNoneFormatter,field:'ps_chk_user',id:'ps_chk_user',name:'user',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			   		,{formatter:gridCellNoneFormatter,field:'ps_chk_str',id:'ps_chk_str',name:'검색문자',width:120,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
			   		,{formatter:gridCellNoneFormatter,field:'ps_except_str',id:'ps_except_str',name:'검색제외문자',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		 	   		,{formatter:gridCellNoneFormatter,field:'ps_min_cnt',id:'ps_min_cnt',name:'Min Count',width:80,height:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		 	   		,{formatter:gridCellNoneFormatter,field:'ps_max_cnt',id:'ps_max_cnt',name:'Max Count',width:80,height:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			   		
			   		,{formatter:gridCellNoneFormatter,field:'ps_chk_db_gb',id:'ps_chk_db_gb',name:'DB',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			   		,{formatter:gridCellNoneFormatter,field:'ps_chk_url',id:'ps_chk_url',name:'URL',width:120,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
			   		,{formatter:gridCellNoneFormatter,field:'ps_chk_pwd_nm',id:'ps_chk_pwd_nm',name:'password',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			   		,{formatter:gridCellNoneFormatter,field:'ps_chk_query',id:'ps_chk_query',name:'query',width:120,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
		 	   		,{formatter:gridCellNoneFormatter,field:'ps_timeout',id:'ps_timeout',name:'timeout(sec)',width:90,height:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			   		
		 	   		,{formatter:gridCellNoneFormatter,field:'ps_chk_time',id:'ps_chk_time',name:'check time(min)',width:110,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		 	   		,{formatter:gridCellNoneFormatter,field:'event_except_info',id:'event_except_info',name:'check 예외 설정',width:270,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
		 	   		,{formatter:gridCellNoneFormatter,field:'use_yn',id:'use_yn',name:'사용여부',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			   		,{formatter:gridCellNoneFormatter,field:'ps_chk_pwd',id:'ps_chk_pwd',name:'ps_chk_pwd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'ps_date',id:'ps_date',name:'마지막 체크일자',width:130,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			   		,{formatter:gridCellNoneFormatter,field:'ps_chk_gb_cd',id:'ps_chk_gb_cd',name:'ps_chk_gb_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'check_status',id:'check_status',name:'ps_date_temp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		
			   		,{formatter:gridCellNoneFormatter,field:'event_level',id:'event_level',name:'event_level',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'week_1',id:'week_1',name:'week_1',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'week_2',id:'week_2',name:'week_2',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'week_3',id:'week_3',name:'week_3',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'week_4',id:'week_4',name:'week_4',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'week_5',id:'week_5',name:'week_5',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'week_6',id:'week_6',name:'week_6',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'week_7',id:'week_7',name:'week_7',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		
			   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		
	   	]
		,rows:[]
		,headerRowHeight:27
		,colspan:headerObj
		,grid_idx:0
		,udt_row_org:{}
		,udtIdx:-1
		,selectedIdx:-1
	};
	
	var v_auto_reload = null;
	function autoReload(){
		if(v_auto_reload!=null){
			clearTimeout(v_auto_reload);
			v_auto_reload = null;
		}
		var sec = $("[name='auto_reload']:checked").val();
		if(sec!=null && sec!=''){
			v_auto_reload = setTimeout(function(){
				getProcessList();
			},parseInt(sec,10)*1000);
		}
	}
	
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		$('#btn_excel, #btn_excel_export').show();
		viewGrid_1(gridObj,'ly_'+gridObj.id);
		$('#ps_chk_db_gb_s').hide();
		$('#ps_chk_url_s').hide();
		$('#ps_chk_query_s').hide();
		$('#ps_timeout_s').hide();
		$('#ps_chk_pwd_s').hide();
		
		$(":input[name*='_ymd']").addClass("ime_disabled").addClass("mask-pint").attr("maxlength","8").keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;});
		$(":input[name*='_ymd']").unbind('click').click(function() {
			dpCalMin(this.id,'yymmdd','<%=CommonUtil.getCurDate("YMD") %>');
		});
		
		var targetId;
		$(document).on("click", "input[name^='week_']", function () {
				targetId = $(this).attr("id");
				if ($(this).val() == '') {
					$('#week_s_h').val('00');
					$('#week_s_m').val('00');
					$('#week_e_h').val('23');
					$('#week_e_m').val('59');
				} else {
					var time = $(this).val().split('~');
					var startTime = time[0].split(':');
					var endTime = time[1].split(':');
					$('#week_s_h').val(startTime[0]);
					$('#week_s_m').val(startTime[1]);
					$('#week_e_h').val(endTime[0]);
					$('#week_e_m').val(endTime[1]);
					
				}
				dlPop01('dl_week_time','시간설정',350,50,false);
				return false;
			
		})
		var removeRowId;
		$('#contextMenu_01_01').click(function () {
			if (removeRowId == "") {
				alert("삭제대상이 없습니다.");
			} else {
				var msg ="";
				var delList = new Array();
				for (i = 0;i<removeRowId.length;i++) {
					msg = msg + "호스트명:"+getCellValue(gridObj,removeRowId[i],'cmd_node') + ", 프로세스명:" + getCellValue(gridObj,removeRowId[i],'ps_chk_cd') + "\n";
					
					var delItem = new Object();
					delItem.cmd_node = getCellValue(gridObj,removeRowId[i],'cmd_node');
					delItem.ps_chk_cd = getCellValue(gridObj,removeRowId[i],'ps_chk_cd');
					delList.push(delItem);
// 					console.log(JSON.stringify(delList));
// 					delList = delList + getCellValue(gridObj,removeRowId[i],'cmd_node') + "," + getCellValue(gridObj,removeRowId[i],'ps_chk_cd') + "|" ;
					}
				
				}
					if (confirm("정말 삭제하시겠습니까? \n" + msg) == true){
						var f = document.f_1;
						try{viewProgBar(true);}catch(e){}
						f.target = prcFrameId;
						$('#delList').val(JSON.stringify(delList));
						f.action = "<%=sContextPath %>/works.do?c=c18ps_p&flag=delList"; 
						f.submit();
				}
		
			
		})
		$('#btn_setTime').click(function () {
			var startTime = $('#week_s_h option:selected').val() + ":" + $('#week_s_m option:selected').val();
			var endTime = $('#week_e_h option:selected').val() + ":" + $('#week_e_m option:selected').val();
			$('#' + targetId).val(startTime + "~" + endTime);
			$('#' + targetId).attr('checked', true);
			dlClose('dl_week_time');
		})
		$('#btn_delTime').click(function () {
			$('#' + targetId).val('');
			$('#' + targetId).attr('checked', false);
			dlClose('dl_week_time');
		})
		
		var icons = null;
		
		icons = "<div style='float:right'>";
// 		icons += "<a href='#' id='icon_searchMenu_01' title='상세검색' style='height:15px;' ></a>";
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right'>";
// 		icons += "<a href='#' id='icon_searchMenu_m' title='검색' style='height:15px;' ></a>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "프로세스 명 : <input type='text' id='s_ps_chk_cd' name='s_ps_chk_cd' style='width:150px;' value='<%=s_ps_chk_cd %>' />"
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		$('#ps_chk_gb_s').change(function(){
			var ps_chk_gb = $('#ps_chk_gb_s option:selected').val();
			
			if(ps_chk_gb == '01') {
				$('#ps_chk_user_s').show();
				$('#ps_chk_db_gb_s').hide();
				$('#ps_chk_pwd_s').hide();
				$('#ps_chk_str_s').show();
				$('#ps_chk_url_s').hide();
				$('#ps_chk_query_s').hide();
				$('#ps_except_str_s').show();
				$('#ps_timeout_s').hide();
				$('#ps_min_cnt_s').show();
				$('#ps_max_cnt_s').show();
			
			}else if(ps_chk_gb == '02') {
				$('#ps_chk_user_s').hide();
				$('#ps_chk_db_gb_s').hide();
				$('#ps_chk_pwd_s').hide();
				$('#ps_chk_str_s').hide();
				$('#ps_chk_url_s').show();
				$('#ps_chk_query_s').hide();
				$('#ps_except_str_s').hide();
				$('#ps_timeout_s').show();
				$('#ps_min_cnt_s').hide();
				$('#ps_max_cnt_s').hide();

			}else if(ps_chk_gb == '03') {
				$('#ps_chk_user_s').show();
				$('#ps_chk_db_gb_s').show();
				$('#ps_chk_pwd_s').show();
				$('#ps_chk_str_s').hide();
				$('#ps_chk_url_s').show();
				$('#ps_chk_query_s').show();
				$('#ps_except_str_s').hide();
				$('#ps_timeout_s').show();
				$('#ps_min_cnt_s').hide();
				$('#ps_max_cnt_s').hide();
			

			}else if(ps_chk_gb == '04') {
				$('#ps_chk_user_s').show();
				$('#ps_chk_db_gb_s').hide();
				$('#ps_chk_pwd_s').hide();
				$('#ps_chk_str_s').show();
				$('#ps_chk_url_s').show();
				$('#ps_chk_query_s').hide();
				$('#ps_except_str_s').hide();
				$('#ps_timeout_s').show();
				$('#ps_min_cnt_s').hide();
				$('#ps_max_cnt_s').hide();
				
			}
	    });
		
		
		
		
		
		$('#s_ps_chk_cd').bind('keypress',function(e){
			if(e.keyCode==13) getProcessList();
		});
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getProcessList();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getProcessList();
			});
			
			$( "#ly_searchMenu_01" ).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		$("[name='auto_reload']").on('change', function(){
			autoReload();
		});
		
		$('.cl_s').focusin(function(e){
			clearModify();
			
			initIme();
		});
		
		$('#'+gridObj.id).data('grid').onSelectedRowsChanged.subscribe(function (e, args) {
			var job_id='';
			var grid_idx='';
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			
			if(aSelRow.length>0){
				job_id = getCellValue(gridObj,aSelRow[0],'job_id');
				grid_idx = getCellValue(gridObj,aSelRow[0],'grid_idx');
				
				if(gridObj.selectedIdx==aSelRow[0]) return false;
				
				gridObj.selectedIdx = aSelRow[0];
				clearModify();
				
				initIme();
			}
			
			initIme();
			$( "#btn_ins" ).hide();
			$( "#btn_excel, #btn_excel_export" ).show();
		});
		
		$('#'+gridObj.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			var cmd_node='';
			var ps_chk_cd='';
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			
			$('#contextMenu_01_00').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj);
			});
// 			if(aSelRow.length>0){
// 				cmd_node = getCellValue(gridObj,aSelRow[0],'cmd_node');
// 				ps_chk_cd = getCellValue(gridObj,aSelRow[0],'ps_chk_cd');
				
// 				if(gridObj.selectedIdx==aSelRow[0]) return false;
				
// 				gridObj.selectedIdx = aSelRow[0];
// 				clearModify();
				
// 				initIme();
// 			}
			removeRowId = aSelRow; 
// 			var grid = $('#'+gridObj.id).data('grid');
// 			var cell = grid.getCellFromEvent(e);
// 			var cmd_node = getCellValue(gridObj,cell.row,'cmd_node');
// 			var ps_chk_cd = getCellValue(gridObj,cell.row,'ps_chk_cd');
		
// 			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
// 				setGridSelectedRowsAll(gridObj);
// 			});
			
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$('#'+gridObj.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
// 			var user_cd = getCellValue(gridObj,cell.row,'user_cd');
			var cmd_node_user_cd = getCellValue(gridObj,cell.row,'cmd_node_user_cd');
			
			if(gridObj.udtIdx==cell.row) return false;
			
			gridObj.udtIdx = cell.row;
			gridObj.udt_row_org = $.extend(true,{},gridObj.rows[gridObj.udtIdx]);
			
			var grid_idx = getCellValue(gridObj,gridObj.udtIdx,'grid_idx');
			var chk_status_v = getCellValue(gridObj,gridObj.udtIdx,'chk_status_v');
			var cmd_node = getCellValue(gridObj,gridObj.udtIdx,'cmd_node');
			var ps_grp = getCellValue(gridObj,gridObj.udtIdx,'ps_grp');
			var ps_chk_gb = getCellValue(gridObj,gridObj.udtIdx,'ps_chk_gb');
			var ps_chk_gb_cd = getCellValue(gridObj,gridObj.udtIdx,'ps_chk_gb_cd');
			var ps_chk_cd = getCellValue(gridObj,gridObj.udtIdx,'ps_chk_cd');
			var ps_chk_nm = getCellValue(gridObj,gridObj.udtIdx,'ps_chk_nm');
			var ps_chk_user = getCellValue(gridObj,gridObj.udtIdx,'ps_chk_user');
			var ps_chk_str = getCellValue(gridObj,gridObj.udtIdx,'ps_chk_str');
			var ps_chk_url = getCellValue(gridObj,gridObj.udtIdx,'ps_chk_url');
			var ps_chk_query = getCellValue(gridObj,gridObj.udtIdx,'ps_chk_query');
			var ps_except_str = getCellValue(gridObj,gridObj.udtIdx,'ps_except_str');
			var ps_timeout = getCellValue(gridObj,gridObj.udtIdx,'ps_timeout');
			var ps_min_cnt = getCellValue(gridObj,gridObj.udtIdx,'ps_min_cnt');
			var ps_max_cnt = getCellValue(gridObj,gridObj.udtIdx,'ps_max_cnt');
			var ps_chk_time = getCellValue(gridObj,gridObj.udtIdx,'ps_chk_time');
			var use_yn = getCellValue(gridObj,gridObj.udtIdx,'use_yn');
			var event_level = getCellValue(gridObj,gridObj.udtIdx,'event_level');
			
			var week_1 = getCellValue(gridObj,gridObj.udtIdx,'week_1');
			var week_2 = getCellValue(gridObj,gridObj.udtIdx,'week_2');
			var week_3 = getCellValue(gridObj,gridObj.udtIdx,'week_3');
			var week_4 = getCellValue(gridObj,gridObj.udtIdx,'week_4');
			var week_5 = getCellValue(gridObj,gridObj.udtIdx,'week_5');
			var week_6 = getCellValue(gridObj,gridObj.udtIdx,'week_6');
			var week_7 = getCellValue(gridObj,gridObj.udtIdx,'week_7');
			
			var ps_chk_db_gb = getCellValue(gridObj,gridObj.udtIdx,'ps_chk_db_gb');
			var ps_chk_db_gb_cd = getCellValue(gridObj,gridObj.udtIdx,'ps_chk_db_gb_cd');
			var ps_chk_pwd = getCellValue(gridObj,gridObj.udtIdx,'ps_chk_pwd');
			
			if (ps_chk_gb_cd == '03') {
				setCellValue(gridObj,gridObj.udtIdx,'ps_chk_db_gb',"<select id='ps_chk_db_gb' name='ps_chk_db_gb' ><%aGb = "oracle,postgresql,mysql,mssql,sybase".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='0"+(i+1)+"' >"+aGb[i]+"</option>");}%></select>");
				setCellValue(gridObj,gridObj.udtIdx,'ps_chk_pwd_nm',"<div class='gridInput_area' ><input type='password' id='ps_chk_pwd"+grid_idx+"' name='ps_chk_pwd' style='width:100%;'></div>");
				setCellValue(gridObj,gridObj.udtIdx,'ps_chk_query',"<div class='gridInput_area' ><input type='text' id='ps_chk_query"+grid_idx+"' name='ps_chk_query' style='width:100%;'></div>");
			}
			
			if (ps_chk_gb_cd == '01' || ps_chk_gb_cd == '03' || ps_chk_gb_cd == '04') {
				setCellValue(gridObj,gridObj.udtIdx,'ps_chk_user',"<div class='gridInput_area' ><input type='text' id='ps_chk_user"+grid_idx+"' name='ps_chk_user' style='width:100%;'></div>");
			}
			if (ps_chk_gb_cd == '01' || ps_chk_gb_cd == '04') {
				setCellValue(gridObj,gridObj.udtIdx,'ps_chk_str',"<div class='gridInput_area' ><input type='text' id='ps_chk_str"+grid_idx+"' name='ps_chk_str' style='width:100%;'></div>");
			}
			if (ps_chk_gb_cd == '02' || ps_chk_gb_cd == '03' || ps_chk_gb_cd == '04') {
				setCellValue(gridObj,gridObj.udtIdx,'ps_chk_url',"<div class='gridInput_area' ><input type='text' id='ps_chk_url"+grid_idx+"' name='ps_chk_url' style='width:100%;'></div>");
				setCellValue(gridObj,gridObj.udtIdx,'ps_timeout',"<div class='gridInput_area' ><input type='text' id='ps_timeout"+grid_idx+"' name='ps_timeout' style='width:100%;'></div>");
			}
			if (ps_chk_gb_cd == '01') {
				setCellValue(gridObj,gridObj.udtIdx,'ps_except_str',"<div class='gridInput_area' ><input type='text' id='ps_except_str"+grid_idx+"' name='ps_except_str' style='width:100%;'></div>");
				setCellValue(gridObj,gridObj.udtIdx,'ps_min_cnt',"<div class='gridInput_area' ><input type='text' id='ps_min_cnt"+grid_idx+"' name='ps_min_cnt' style='width:100%;'></div>");
				setCellValue(gridObj,gridObj.udtIdx,'ps_max_cnt',"<div class='gridInput_area' ><input type='text' id='ps_max_cnt"+grid_idx+"' name='ps_max_cnt' style='width:100%;'></div>");
			}
			
			setCellValue(gridObj,gridObj.udtIdx,'cmd_node',"<div class='gridInput_area' ><input type='hidden' id='cmd_node"+grid_idx+"' name='cmd_node' ><sapn id='cmd_node_v"+grid_idx+"' style='width:100%;'>/<sapn></div>");
// 			setCellValue(gridObj,gridObj.udtIdx,'ps_grp',"<div class='gridInput_area' ><input type='text' id='ps_grp"+grid_idx+"' name='ps_grp' style='width:100%;'></div>");
			setCellValue(gridObj,gridObj.udtIdx,'ps_grp',"<select id='ps_grp' name='ps_grp' ><%aGb = "Server".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='" + aGb[i] + "' >"+aGb[i]+"</option>");}%></select>");
			setCellValue(gridObj,gridObj.udtIdx,'ps_chk_gb',"<div class='gridInput_area' ><input type='hidden' id='ps_chk_gb"+grid_idx+"' name='ps_chk_gb' ><sapn id='ps_chk_gb_v"+grid_idx+"' style='width:100%;'>/<sapn></div>");
			setCellValue(gridObj,gridObj.udtIdx,'ps_chk_cd',"<div class='gridInput_area' ><input type='hidden' id='ps_chk_cd"+grid_idx+"' name='ps_chk_cd' ><sapn id='ps_chk_cd_v"+grid_idx+"' style='width:100%;'>/<sapn></div>");
			setCellValue(gridObj,gridObj.udtIdx,'ps_chk_nm',"<div class='gridInput_area' ><input type='text' id='ps_chk_nm"+grid_idx+"' name='ps_chk_nm' style='width:100%;'></div>");
			
			setCellValue(gridObj,gridObj.udtIdx,'ps_chk_time',"<div class='gridInput_area' ><input type='text' id='ps_chk_time"+grid_idx+"' name='ps_chk_time' style='width:100%;'></div>");
			setCellValue(gridObj,gridObj.udtIdx,'use_yn',"<select id='use_yn' name='use_yn' ><%aGb = "Y,N".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>");
			setCellValue(gridObj,gridObj.udtIdx,'event_level_nm',"<select id='event_level' name='event_level' ><%aGb = "Critical,Major,Warning".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='0"+ (i + 1) +"' >"+aGb[i]+"</option>");}%></select>");
			setCellValue(gridObj,gridObj.udtIdx,'event_except_info',"<div class='gridInput_area' ><input type='checkbox' id='week_1_" + grid_idx + "' name='week_1' value='' >월  <input type='checkbox' id='week_2_" + grid_idx + "' name='week_2' value='' >화  <input type='checkbox' id='week_3_" + grid_idx + "' name='week_3' value='' >수  <input type='checkbox' id='week_4_" + grid_idx + "' name='week_4' value='' >목  <input type='checkbox' id='week_5_" + grid_idx + "' name='week_5' value='' >금  <input type='checkbox' id='week_6_" + grid_idx + "' name='week_6' value='' >토  <input type='checkbox' id='week_7_" + grid_idx + "' name='week_7' value='' >일</div>");
			
			setCellValueRowEnd(gridObj,gridObj.udtIdx);
			setSelectedValue(document.getElementById('use_yn'),use_yn);
			setSelectedValue(document.getElementById('ps_grp'),ps_grp);
			setSelectedValue(document.getElementById('event_level'),event_level);
			
			if (ps_chk_gb_cd == '03') {
				setSelectedValue(document.getElementById('ps_chk_db_gb'),ps_chk_db_gb_cd);
				$('#ps_chk_pwd'+grid_idx).val(ps_chk_pwd);
			$('#ps_chk_query'+grid_idx).val(ps_chk_query);
			}
			
			if (ps_chk_gb_cd == '01' || ps_chk_gb_cd == '03' || ps_chk_gb_cd == '04') {
				$('#ps_chk_user'+grid_idx).val(ps_chk_user);
			}
			if (ps_chk_gb_cd == '01' || ps_chk_gb_cd == '04') {
				$('#ps_chk_str'+grid_idx).val(ps_chk_str);
			}
			if (ps_chk_gb_cd == '02' || ps_chk_gb_cd == '03' || ps_chk_gb_cd == '04') {
				$('#ps_chk_url'+grid_idx).val(ps_chk_url);
				$('#ps_timeout'+grid_idx).val(ps_timeout);
			}
			if (ps_chk_gb_cd == '01') {
				$('#ps_except_str'+grid_idx).val(ps_except_str);
				$('#ps_min_cnt'+grid_idx).val(ps_min_cnt);
				$('#ps_max_cnt'+grid_idx).val(ps_max_cnt);
			}
			
			
			if (ps_chk_gb_cd == '03') {
				
			}
			
			$('#week_1_' + grid_idx).val(week_1);
			$('#week_2_' + grid_idx).val(week_2);
			$('#week_3_' + grid_idx).val(week_3);
			$('#week_4_' + grid_idx).val(week_4);
			$('#week_5_' + grid_idx).val(week_5);
			$('#week_6_' + grid_idx).val(week_6);
			$('#week_7_' + grid_idx).val(week_7);
			if (week_1 != '') $('#week_1_' + grid_idx).attr('checked', true);
			if (week_2 != '') $('#week_2_' + grid_idx).attr('checked', true);
			if (week_3 != '') $('#week_3_' + grid_idx).attr('checked', true);
			if (week_4 != '') $('#week_4_' + grid_idx).attr('checked', true);
			if (week_5 != '') $('#week_5_' + grid_idx).attr('checked', true);
			if (week_6 != '') $('#week_6_' + grid_idx).attr('checked', true);
			if (week_7 != '') $('#week_7_' + grid_idx).attr('checked', true);
			

			$('#cmd_node'+grid_idx).val(cmd_node);
			$('#cmd_node_v'+grid_idx).text(cmd_node);
// 			$('#ps_grp'+grid_idx).val(ps_grp);
			$('#ps_chk_gb'+grid_idx).val(ps_chk_gb_cd);
			$('#ps_chk_gb_v'+grid_idx).text(ps_chk_gb);
			$('#ps_chk_cd'+grid_idx).val(ps_chk_cd);
			$('#ps_chk_cd_v'+grid_idx).text(ps_chk_cd);
			
			$('#ps_chk_nm'+grid_idx).val(ps_chk_nm);
			$('#ps_chk_time'+grid_idx).val(ps_chk_time);
			
			
			$('#cmd_node').unbind('keypress').keypress(function(e){
			}).unbind('keyup').keyup(function(e){
				if($('#cmd_node').val()!='' && $(this).data('sel_v') != $(this).val()){
					$('#cmd_node').val('');
					$(this).removeClass('input_complete');
				}
			});
			
			$( "#btn_cancel,#btn_udt,#btn_del" ).show();
			$( "#btn_ins,#btn_excel, #btn_excel_export" ).hide();
			
			$('.cl_s').prop('disabled',true);
			initIme();
		});	
		
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			gridObj.selectedIdx = -1;
			setGridSelectedRow(gridObj,aSelRow[0]);
			
			$('#btn_excel, #btn_excel_export').show();
		});
		
		$('#btn_excel_export').click(function() {
			var f_s = document.f_s;
			
			f_s.target = "_blank";
			f_s.action = "<%=sContextPath %>/works.do?c=c18ps_excel"; 
			f_s.submit();
		})
		
		$('#btn_excel').click(function() {
			var gridObj_s = {
					id : "g_import"
					,colModel:[
						{formatter:gridCellNoneFormatter,field:'file_excel',id:'file_excel',name:'Excel',width:380,headerCssClass:'cellCenter',cssClass:'cellLeft'}
						   	
						,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					]
					,rows:[]
				};
					
				viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
				
				var rowsObj = new Array();
				rowsObj.push({
					grid_idx:0
					
					,file_excel:"<div class='gridInput_area' ><input type='file' id='file_excel' name='file_excel' style='width:100%;'  /></div>"
				});
				//rowsObj.push({
				//	grid_idx:1
					
				//	,file_excel:"* 순서 : 스키마 | 테이블 | 대상스키마 | 대상테이블 | 컬럼 | 대상컬럼"
				//});
				gridObj_s.rows = rowsObj;
				setGridRows(gridObj_s);
				
				initIme();
				
				dlPop01('dl_import','Excel Import',400,150,false);
				
				$( "#btn_excel_sample" ).button().unbind('click').click(function(){
// 					alert("준비중...");
					var f = document.f_import;
					
					f.target = "_blank";
					f.action = "<%=sContextPath %>/works.do?c=c18ps_excel_sample"; 
					f.submit();
				});	
				
				$( "#btn_import" ).show().button().unbind('click').click(function(){
					if( !("xls" == getFileKb($('#file_excel').val()) || "xlsx" == getFileKb($('#file_excel').val())) ){
						alert("["+getFileKb($('#file_excel').val())+"] <%=CommonUtil.getMessage("ERROR.21") %>");
						return false;
					}
					
					var f = document.f_import;
					
					f.target = prcFrameId;
					f.action = "<%=sContextPath %>/works.do?c=c18ps_excel_import"; 
					f.submit();
				});
		});
		$( "#btn_del" ).button().unbind('click').click(function(){
			
			if (confirm("정말 삭제하시겠습니까?") == true){
				var f = document.f_1;
				try{viewProgBar(true);}catch(e){}
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=c18ps_p&flag=del"; 
				f.submit();
			}
			
		})
		
		$( "#btn_ins,#btn_udt" ).button().unbind('click').click(function(){

			if( isNullInput($("[name='ps_chk_gb']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[어플리케이션]","") %>') ){
				bErr = true;
				return false;
			}
			if( isNullInput($("[name='cmd_node']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[호스트명]","") %>') ){
				bErr = true;
				return false;
			}
			if( isNullInput($("[name='ps_grp']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[그룹]","") %>') ){
				bErr = true;
				return false;
			}
			if( isNullInput($("[name='ps_chk_cd']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[프로세스명]","") %>') ){
				bErr = true;
				return false;
			}
			if( isNullInput($("[name='ps_chk_time']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Check Time]","") %>') ){
				bErr = true;
				return false;
			}
			if (!isOnlyNum($("[name='ps_chk_time']:enabled").val()) || $("[name='ps_chk_time']:enabled").val() == 0) {
				$("[name='ps_chk_time']:enabled").focus();
				alert('[Check Time]은 1이상의 숫자만 가능합니다.');
				bErr = true;
				return false;
			}
			
			var app = $("[name='ps_chk_gb']:enabled").val();
			if ("01" == app) {
				if( isNullInput($("[name='ps_chk_user']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[User]","") %>') ){
					bErr = true;
					return false;
				}
				if( isNullInput($("[name='ps_chk_str']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[검색문자]","") %>') ){
					bErr = true;
					return false;
				}
				if( isNullInput($("[name='ps_min_cnt']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Min Count]","") %>') ){
					bErr = true;
					return false;
				}
				if (!isOnlyNum($("[name='ps_min_cnt']:enabled").val()) || $("[name='ps_min_cnt']:enabled").val() == 0) {
					$("[name='ps_min_cnt']:enabled").focus();
					alert('[Min Count]은 1이상의 숫자만 가능합니다.');
					bErr = true;
					return false;
				}
				if( isNullInput($("[name='ps_max_cnt']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Max Count]","") %>') ){
					$("[name='ps_max_cnt']:enabled").focus();
					bErr = true;
					return false;
				}
				if (!isOnlyNum($("[name='ps_max_cnt']:enabled").val()) || $("[name='ps_max_cnt']:enabled").val() == 0) {
					alert('[Max Count]은 1이상의 숫자만 가능합니다.');
					bErr = true;
					return false;
				}
				if (Number($("[name='ps_min_cnt']:enabled").val()) > Number($("[name='ps_max_cnt']:enabled").val())) {
					alert('[Max Count]가 [Min Count]보다 작을 수 없습니다.');
					$("[name='ps_min_cnt']:enabled").focus();
					bErr = true;
					return false;
				}
			} else if ("02" == app) {
				if( isNullInput($("[name='ps_chk_url']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Url]","") %>') ){
					bErr = true;
					return false;
				}
				if( isNullInput($("[name='ps_timeout']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Timeout]","") %>') ){
					bErr = true;
					return false;
				}
				if (!isOnlyNum($("[name='ps_timeout']:enabled").val()) || $("[name='ps_timeout']:enabled").val() == 0) {
					$("[name='ps_timeout']:enabled").focus();
					alert('[Timeout]은 1이상의 숫자만 가능합니다.');
					bErr = true;
					return false;
				}
			} else if ("03" == app) {
				if( isNullInput($("[name='ps_chk_url']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Url]","") %>') ){
					bErr = true;
					return false;
				}
				if( isNullInput($("[name='ps_timeout']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Timeout]","") %>') ){
					bErr = true;
					return false;
				}
				if (!isOnlyNum($("[name='ps_timeout']:enabled").val()) || $("[name='ps_timeout']:enabled").val() == 0) {
					$("[name='ps_timeout']:enabled").focus();
					alert('[Timeout]은 1이상의 숫자만 가능합니다.');
					bErr = true;
					return false;
				}
				if( isNullInput($("[name='ps_chk_user']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[User]","") %>') ){
					bErr = true;
					return false;
				}
				if( isNullInput($("[name='ps_chk_pwd']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[패스워드]","") %>') ){
					bErr = true;
					return false;
				}
				if( isNullInput($("[name='ps_chk_query']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Query]","") %>') ){
					bErr = true;
					return false;
				}
				
			} else if ("04" == app) {
				if( isNullInput($("[name='ps_chk_user']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[User]","") %>') ){
					bErr = true;
					return false;
				}
				if( isNullInput($("[name='ps_chk_str']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[검색문자]","") %>') ){
					bErr = true;
					return false;
				}
				if( isNullInput($("[name='ps_chk_url']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Url]","") %>') ){
					bErr = true;
					return false;
				}
				if( isNullInput($("[name='ps_timeout']:enabled"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Timeout]","") %>') ){
					bErr = true;
					return false;
				}
				if (!isOnlyNum($("[name='ps_timeout']:enabled").val()) || $("[name='ps_timeout']:enabled").val() == 0) {
					$("[name='ps_timeout']:enabled").focus();
					alert('[Timeout]은 1이상의 숫자만 가능합니다.');
					bErr = true;
					return false;
				}
			}
			

			if($(this).attr('id')=='btn_ins'){
				goPrc('ins');
			} else if($(this).attr('id')=='btn_udt'){
				goPrc('udt');
			}
			
		});
		getProcessList();
		
	});
	
	function clearModify(){
		var idx = gridObj.udtIdx;
		if(idx>-1){
			gridObj.rows[idx] = $.extend(true,{},gridObj.udt_row_org);
			setGridRow(gridObj,idx,gridObj.rows[idx]);
			
			gridObj.udtIdx = -1;
			gridObj.udt_row_org = {};
			
		}
		
		$( "#btn_cancel,#btn_udt,#btn_del" ).hide();
		$('.cl_s').prop('disabled',false);
		
		$("#btn_ins").show();
		$("#btn_excel").hide();
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c18ps_p&flag="+flag; 
		f.submit();
	}
	
	function getProcessList(){
		$('#ly_total_cnt').html('');
		clearModify();
		
		var s_ps_chk_gb = $("[name='s_ps_chk_gb']:checked").val();
		var s_cmd_node = $("[name='s_cmd_node']").val();
<%-- 		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=processList'; --%>
		var url = '<%=sContextPath %>/works.do?c=c18ps_getList';
		try{viewProgBar(true);}catch(e){}
		
		var xhr = new XHRHandler( url, f_s
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
						alert('접속에러');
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
							rowsObj[idx].chk_status_v = "<div ><img src='<%=sContextPath %>/imgs/loading.gif' /></div>";
							rowsObj[idx].chk_status_v = "<div ><img src='<%=sContextPath %>/imgs/icon_s/chk-" + rowsObj[idx].check_status + ".png' /></div>";
// 							if (rowsObj[idx].ps_chk_gb_cd == "01") {
// 							}else if (rowsObj[idx].ps_chk_gb_cd == "02") {
<%-- 								rowsObj[idx].chk_status_v = "<div ><img src='<%=sContextPath %>/imgs/icon_s/chk-" + rowsObj[idx].check_status + ".png' /></div>"; --%>
// 							}
								
						});
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						
						$('#ly_total_cnt').html('[ TOTAL : '+items.attr('cnt')+' ]');
						
						if (aExcelJob.length > 0) {
							insExcelJob(aExcelJob[0]);
						}
						
// 						getChkProcessList();
					});
					
					try{viewProgBar(false);}catch(e){}
					autoReload();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	
	function delgetDefJobList(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		clearModify();
		
		var url = '<%=sContextPath%>/common.do?c=cData&itemGb=defJobList';
		
		var xhr = new XHRHandler( url, f_s
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
						alert('접속에러');
						return false;
					}
					if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
						goCommonError('<%=sContextPath%>','_self',$(xmlDoc).find('msg_code').text());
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
						$('#ly_total_cnt').html('[ TOTAL : '+items.attr('cnt')+' ]');
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getUserList(user_nm,n){
		var frm = null;
		
		var url = '<%=sContextPath%>/common.do?c=cData&itemGb=userList&s_user_nm='+encodeURIComponent(user_nm);
		
		var xhr = new XHRHandler( url, frm
			,function(){
				var xmlDoc = this.req.responseXML;
				
				$(xmlDoc).find('doc').each(function(){
					
					var items = $(this).find('items');
						
					var aTags = new Array();
					if(items.attr('cnt')=='0'){
					}else{
						items.find('item').each(function(i){
							aTags.push({value: $(this).find('user_nm').text()
										,label:'['+$(this).find('dept_nm').text()+'] '+$(this).find('user_nm').text()
										,user_cd:$(this).find('user_cd').text()
										,dept_nm:$(this).find('dept_nm').text()
										});
						});
					}
					
					try{$( "#user_nm"+n ).autocomplete( "destroy" );}catch(e){};
					$( "#user_nm"+n ).autocomplete({
						source: aTags
						,autoFocus: false
						,focus: function( event, ui ) {
									
								}
						,select: function( event, ui ) {
									$(this).val(ui.item.value);
									$("#user_cd"+n).val(ui.item.user_cd);
									
									$(this).data('sel_v',$(this).val());
									$(this).removeClass('input_complete').addClass('input_complete');
								}
						,disabled: false
						,create: function( event, ui ) {
									$(this).autocomplete('search',$(this).val()); 
								}
						,open : function(evt,ui){
									$(this).autocomplete('widget').css('z-index', 2999);
								}
						,close: function( event, ui ) {
									$(this).autocomplete( "destroy" );
								}
						
					}).data( "autocomplete" )._renderItem = function( ul, item ) {
																return $( "<li></li>" )
																	.data( "item.autocomplete", item )
																	.append( "<a>" + item.label + "</a>" )
																	.appendTo( ul );
															};
					
				});
				
			}
		, null );
		
		xhr.sendRequest();
	}
	
	var aExcelJob = [];
	function initExcelJob(){
		aExcelJob.length = 0;
	}
	function getExcelProcessList(s){
		initExcelJob();
		
		aExcelJob = $.parseJSON(s);
		
		if(aExcelJob.length>0) insExcelJob(aExcelJob[0]);
	}
	function insExcelJob(jObj){
		
		$('#cmd_node_s').val(jObj.cmd_node);
		$('#ps_grp_s').val(jObj.ps_grp);
		var ps_chk_gb = "";
		if (jObj.ps_chk_gb == "Process") {
			ps_chk_gb = "01";
		} else if (jObj.ps_chk_gb == "Web Check") {
			ps_chk_gb = "02";
		} else if (jObj.ps_chk_gb == "DB Check") {
			ps_chk_gb = "03";
		} else if (jObj.ps_chk_gb == "Command") {
			ps_chk_gb = "04";
		}
		setSelectedValue(document.getElementById('ps_chk_gb_s'),ps_chk_gb);
		var event_level = "";
		if (jObj.event_level == "Warning") {
			event_level = "03";
		} else if (jObj.event_level == "Major") {
			event_level = "02";
		} else if (jObj.event_level == "Critical") {
			event_level = "01";
		}
		setSelectedValue(document.getElementById('event_level_s'),event_level);
		
		var ps_chk_db_gb = "";
		if (jObj.ps_chk_db_gb == "oracle") {
			ps_chk_db_gb = "01";
		} else if (jObj.ps_chk_db_gb == "postgresql") {
			ps_chk_db_gb = "02";
		} else if (jObj.ps_chk_db_gb == "mysql") {
			ps_chk_db_gb = "03";
		} else if (jObj.ps_chk_db_gb == "mssql") {
			ps_chk_db_gb = "04";
		} else if (jObj.ps_chk_db_gb == "sybase") {
			ps_chk_db_gb = "05";
		}
		setSelectedValue(document.getElementById('ps_chk_db_gb_s'),ps_chk_db_gb);
		setSelectedValue(document.getElementById('use_yn_s'),jObj.use_yn);
		$('#ps_chk_pwd_s').val(jObj.ps_chk_pwd);
		$('#ps_chk_time_s').val(jObj.ps_chk_time);
		$('#ps_except_str_s').val(jObj.ps_except_str);
		
		$('#ps_chk_cd_s').val(jObj.ps_chk_cd);
		$('#ps_chk_nm_s').val(jObj.ps_chk_nm);
		$('#ps_chk_user_s').val(jObj.ps_chk_user);
		$('#ps_chk_str_s').val(jObj.ps_chk_str);
		$('#ps_chk_url_s').val(jObj.ps_chk_url);
		$('#ps_chk_query_s').val(jObj.ps_chk_query);
		$('#ps_timeout_s').val(jObj.ps_timeout);
		$('#ps_min_cnt_s').val(jObj.ps_min_cnt);
		$('#ps_max_cnt_s').val(jObj.ps_max_cnt);
		$('#use_yn_s').val(jObj.use_yn);
		$('#week_1_s').val(jObj.week_1);
		$('#week_2_s').val(jObj.week_2);
		$('#week_3_s').val(jObj.week_3);
		$('#week_4_s').val(jObj.week_4);
		$('#week_5_s').val(jObj.week_5);
		$('#week_6_s').val(jObj.week_6);
		$('#week_7_s').val(jObj.week_7);
		if (jObj.week_1.length == 11) {
			$('#week_1_s').attr('checked', true);
		}
		if (jObj.week_2.length == 11) {
			$('#week_2_s').attr('checked', true);
		}
		if (jObj.week_3.length == 11) {
			$('#week_3_s').attr('checked', true);
		}
		if (jObj.week_4.length == 11) {
			$('#week_4_s').attr('checked', true);
		}
		if (jObj.week_5.length == 11) {
			$('#week_5_s').attr('checked', true);
		}
		if (jObj.week_6.length == 11) {
			$('#week_6_s').attr('checked', true);
		}
		if (jObj.week_7.length == 11) {
			$('#week_7_s').attr('checked', true);
		}
		
		
		
		initIme();
		
		aExcelJob.shift();
		$('#btn_ins').trigger('click');
	}
	
</script>