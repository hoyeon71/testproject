<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	
	String s_order_ids = CommonUtil.isNull(paramMap.get("s_order_ids"));
	
	String s_order_id = CommonUtil.isNull(paramMap.get("s_order_id"));
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_data_center' name='s_data_center' value='<%=s_data_center %>' />
	<input type='hidden' id='s_order_ymd' name='s_order_ymd' value='<%=s_order_ymd %>' />
	
	<textarea id='s_order_ids' name='s_order_ids' style='display:none;' ><%=s_order_ids %></textarea>
	
	<input type='hidden' id='s_order_id' name='s_order_id' value='<%=s_order_id %>' />
</form>

<form id="f_1" name="f_1" method="post" onsubmit="return false;" style='width:100%;height:100%;'>

<table style='width:100%;height:100%;border:none;' >
	<tr>
		<td style='vertical-align:top;width:200px;' >

<table class='sub_table' style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;' >
			<h4  class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
					<%=CommonUtil.getMessage("CTM."+s_data_center+".NM")  %>-<%=s_order_ymd %>
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_g_m' style='vertical-align:top;' >
			<div id="g_m" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
					
				</div>
			</h4>
		</td>
	</tr>
</table>
		
		</td>
		<td id='td_detail' style='vertical-align:top;' >
			<div id='ly_detail' style='overflow-y:scroll;overflow-x:hidden;'>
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
		<td id='ly_g_01' style='vertical-align:top;height:420px;' >
			<div id="g_01" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;' >
			<h4  class="ui-widget-header ui-corner-all"  >
				<div id='t_03' class='title_area' >
					선후행
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td style='vertical-align:top;' >
			<table style='width:100%;border:none;'>
			<tr>
				<td id='ly_g_03_1' style='vertical-align:top;width:50%;height:110px;' >
					<div id="g_03_1" class="ui-widget-header ui-corner-all" ></div>
				</td>
				<td id='ly_g_03_2' style='vertical-align:top;width:50%;height:110px;' >
					<div id="g_03_2" class="ui-widget-header ui-corner-all" ></div>
				</td>
			</tr>
			</table>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;' >
			<h4  class="ui-widget-header ui-corner-all"  >
				<div id='t_04' class='title_area' >
					변수
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_g_04' style='vertical-align:top;height:90px;' >
			<div id="g_04" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
</table>
		</div>
		</td>
	</tr>
	
	<tr style='height:2px;'><td colspan='2'></td></tr>
</table>

</form>

<script>
	var job_user_title_0 = '<%=CommonUtil.getMessage("JOB.USER.TITLE.0") %>';
	var job_user_title_1 = '<%=CommonUtil.getMessage("JOB.USER.TITLE.1") %>';
	var job_user_title_2 = '<%=CommonUtil.getMessage("JOB.USER.TITLE.2") %>';
	var job_user_title_3 = '<%=CommonUtil.getMessage("JOB.USER.TITLE.3") %>';
	
	var grid_id = '<%=gridId %>';
	
	var int_seq_idx_no = -1;
	var spec_times_idx_no = -1;
	
	var select_no = -1;
	var check_no = -1;
	var input_no = -1;
	
	var select_name_array = [
							'task_type'
							,'sched_table'
							,'appl_name'
							,'group_name'
							,'node_id'
							,'owner'
							,'mem_lib'
							,'from_time'
							,'to_time'
							,'late_sub'
							,'late_time'
							,'priority'
							,'job_class'
							,'cyclic_type'
							,'cyclic_ind'
							,'cyclic_interval_type'
							,'days_cal'
							,'days_and_or'
							,'weeks_cal'
							,'aft_account'
	];
	
	var check_name_array = [
							'w_day_str'
							,'month_total'
	];
	
	var month_type_name_array = [
							'month_1'
							,'month_2'
							,'month_3'
							,'month_4'
							,'month_5'
							,'month_6'
							,'month_7'
							,'month_8'
							,'month_9'
							,'month_10'
							,'month_11'
							,'month_12'
	];
	
	var g_m = {
		id : 'g_m'
		,colModel:[
			{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'순번',width:40,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'job_name',id:'job_name',name:'작업ID',width:130,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'order_id',id:'order_id',name:'order_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
		
		,grid_idx:0
		,selectedIdx:-1
		
	};
	
	var headerObj01 = new Array();
	var hTmp1_g = "";
	var hTmp1_v = "";
	var hTmp2_g = "";
	var hTmp2_v = "";
	var hTmp3_g = "";
	var hTmp3_v = "";
	hTmp1_g += '<div class="cellTitle_1" >작업ID</div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="job_name" id="job_name" class="ime_disabled" style="width:100%;"></div>';
	hTmp2_g += '<div class="cellTitle_1" >작업명</div>';
	hTmp2_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="description" id="description" style="width:100%;"></div>';
	hTmp3_g += '<div class="cellTitle_1" >작업타입</div>';
	hTmp3_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'"></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >스케줄테이블</div>';
	hTmp1_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'"></div>';
	hTmp2_g += '<div class="cellTitle_1" >업무그룹</div>';
	hTmp2_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'"></div>';
	hTmp3_g += '<div class="cellTitle_1" >작업그룹</div>';
	hTmp3_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'"></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >서버</div>';
	hTmp1_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'"></div>';
	hTmp2_g += '<div class="cellTitle_1" >계정</div>';
	hTmp2_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'"></div>';
	hTmp3_g += '<div class="cellTitle_1" >Confirm</div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="checkbox" id="chk_confirm_flag" /><input type="hidden" id="confirm_flag" name="confirm_flag" value="0" /></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >실행쉘경로 <span id="aster_mem_lib" style="color:red;">*</span></div>';
	//hTmp1_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="mem_lib" id="mem_lib" class="ime_disabled" style="width:100%;"></div>';
	hTmp1_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'"></div>';
	hTmp2_g += '<div class="cellTitle_1" >실행쉘이름 <span id="aster_memname" style="color:red;">*</span></div>';
	hTmp2_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="memname" id="memname" class="ime_disabled" style="width:100%;"></div>';
	hTmp3_g += '<div class="cellTitle_1" >실행명령어 <span id="aster_cmd_line" style="color:red; display:none;">*</span></div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="cmd_line" id="cmd_line" class="ime_disabled" style="width:100%;"></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >시작시간</div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" title="'+select_name_array[++select_no]+'"></div><div class="cellContent_1 gridInput_area" title="'+select_name_array[++select_no]+'" style="display:none;"><input type="hidden" name="to_time" id="to_time" /></div>';
	hTmp2_g += '<div class="cellTitle_1" >시작한계시간</div></div><div class="cellTitle_1" style="display:none;">종료시간</div>';
	hTmp2_v += '<div class="cellContent_1 gridInput_area" title="'+select_name_array[++select_no]+'"></div>';
	hTmp3_g += '<div class="cellTitle_1" >종료한계시간</div><div class="cellTitle_1" style="display:none;">수행한계시간(분)</div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" title="'+select_name_array[++select_no]+'"></div><div class="cellContent_1 gridInput_area" style="display:none;"><input type="text" id="imsi_late_exec" name="imsi_late_exec" class="ime_disabled_num" maxlength="3" style="width:100%;"" /></div>';
	
	hTmp1_g += '<div class="cellTitle_1" style="display:none;">Critical</div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" style="display:none;"><input type="checkbox" id="chk_critical" /><input type="hidden" id="critical" name="critical" value="0" /></div>';
	hTmp2_g += '<div class="cellTitle_1" style="display:none;">우선순위</div>';
	hTmp2_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'" style="display:none;"></div>';
	hTmp3_g += '<div class="cellTitle_1" style="display:none;">등급</div>';
	hTmp3_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'" style="display:none;"></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >최대대기일</div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="max_wait" id="max_wait" class="ime_disabled_num" maxlength="2" style="width:100%;" value="7"></div>';
	hTmp2_g += '<div class="cellTitle_1" >반복작업종류</div>';
	hTmp2_v += '<div class="cellContent_1 gridInput_area" title="'+select_name_array[++select_no]+'"></div>';
	hTmp3_g += '<div class="cellTitle_1" >반복기준 <span id="aster_cyclic_type" style="color:red; display:none;">*</span></div>';
	hTmp3_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'"></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >최대반복횟수</div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="cyclic_max_rerun" id="cyclic_max_rerun" class="ime_disabled_num" maxlength="2" style="width:100%;" value="0"></div>';
	hTmp2_g += '<div class="cellTitle_1" style="height:93px;">반복주기</br>(불규칙)</br></br><span><a href="#" class="icon_03_add" action="cyclic_int_seq_add" title="추가" style="height:15px;"></a><a href="#" class="icon_03_del" action="cyclic_int_seq_del" title="제외" style="height:15px;"></a></span></div>';
	hTmp2_v += '<div class="cellContent_1" style="height:93px;"><tr><td id="ly_'+grid_id+'_interval_sequence" style="vertical-align:top;"><div id="'+grid_id+'_interval_sequence" class="ui-widget-header ui-corner-all" ></div></td></tr></div>';
	hTmp3_g += '<div class="cellTitle_1" style="height:93px;">반복주기</br>(시간지정)</br></br><span><a href="#" class="icon_03_add" action="cyclic_spec_times_add" title="추가" style="height:15px;"></a><a href="#" class="icon_03_del" action="cyclic_spec_times_del" title="제외" style="height:15px;"></a></span></div>';
	hTmp3_v += '<div class="cellContent_1" style="height:93px;"><tr><td id="ly_'+grid_id+'_specific_times" style="vertical-align:top;"><div id="'+grid_id+'_specific_times" class="ui-widget-header ui-corner-all" ></div></td></tr></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >반복작업</div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" ><input type="checkbox" id="chk_cyclic" /><input type="hidden" id="cyclic" name="cyclic" value="0" /></div>';
	//hTmp2_g += '<div class="cellTitle_1" ></div>';
	///hTmp2_v += '<div class="cellTitle_1" ></div>';
	//hTmp3_g += '<div class="cellTitle_1" ></div>';
	//hTmp3_v += '<div class="cellTitle_1" ></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >반복주기 <span id="aster_cyclic_interval_keyin" style="color:red; display:none;">*</span></div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="cyclic_interval_keyin" id="cyclic_interval_keyin" class="ime_disabled_num" maxlength="2" style="width:60%;"><input type="hidden" id="cyclic_interval" name="cyclic_interval" />&nbsp;<select title="'+select_name_array[++select_no]+'" id="'+select_name_array[select_no]+'" name="'+select_name_array[select_no]+'"></select></div>';
	//hTmp2_g += '<div class="cellTitle_1" ></div>';
	//hTmp2_v += '<div class="cellTitle_1" ></div>';
	//hTmp3_g += '<div class="cellTitle_1" ></div>';
	//hTmp3_v += '<div class="cellTitle_1" ></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >허용오차(분) <span id="aster_cyclic_tolerance" style="color:red; display:none;">*</span></div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="cyclic_tolerance" id="cyclic_tolerance" class="ime_disabled_num" maxlength="4" style="width:100%;" value="0"></div>';
	//hTmp2_g += '<div class="cellTitle_1" ></div>';
	//hTmp2_v += '<div class="cellTitle_1" ></div>';
	//hTmp3_g += '<div class="cellTitle_1" ></div>';
	//hTmp3_v += '<div class="cellTitle_1" ></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >Hold</div>';
	hTmp1_v += '<div class="cellContent_1" ><span id="ly_hold"><input type="checkbox" id="hold_yn" /></span></div>';
	hTmp2_g += '<div class="cellTitle_1" >RunCnt</div>';
	hTmp2_v += '<div class="cellContent_1" ><span id="ly_run_cnt"></span></div>';
	hTmp3_g += '<div class="cellTitle_1" >상태</div>';
	hTmp3_v += '<div class="cellContent_1" ><span id="ly_status"></span></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >시작일시</div>';
	hTmp1_v += '<div class="cellContent_1" ><span id="ly_start_date"></span></div>';
	hTmp2_g += '<div class="cellTitle_1" >종료일시</div>';
	hTmp2_v += '<div class="cellContent_1" ><span id="ly_end_date"></span></div>';
	hTmp3_g += '<div class="cellTitle_1" >경과시간</div>';
	hTmp3_v += '<div class="cellContent_1" ><span id="ly_elapsed_time"></span></div>';
	
	hTmp1_g += '<div class="cellTitle_1" 	style="height:100px;" >작업상세</div>';
	hTmp1_v += '<div class="cellContent_1" 	style="height:100px;"><textarea style="height:90%;width:95%;resize:none;" id="job_desc" name="job_desc" /></div>';
	hTmp2_g += '<div class="cellTitle_1" 	style="height:100px;">오류상세</div>';
	hTmp2_v += '<div class="cellContent_1" 	style="height:100px;"><textarea style="height:90%;width:95%;resize:none;" id="err_desc" name="err_desc" /></div>';
	/*
	hTmp3_g += '<div class="cellTitle_1" 	>담당자 <span style="color:red;">*</span></div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="text" id="user_nm" name="user_nm" style="width:40%;" value="'+ss_user_nm+'" /><span class="user_sub_info">SMS:<input type="checkbox" id="chk_sms_yn" checked /> 메일:<input type="checkbox" id="chk_email_yn" checked /> 메신저:<input type="checkbox" id="chk_msg_yn" checked /><a href="#" class="icon_03_del" action="user_nm" title="제외" style="height:15px;"></a></span></div>';
	hTmp3_g += '<div class="cellTitle_1" 	>부담당자_1</div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="text" id="user_nm_1" name="user_nm_1" style="width:40%;" /><span class="user_sub_info">SMS:<input type="checkbox" id="chk_sms_yn_1" /> 메일:<input type="checkbox" id="chk_email_yn_1" /> 메신저:<input type="checkbox" id="chk_msg_yn_1" /><a href="#" class="icon_03_del" action="user_nm_1" title="제외" style="height:15px;"></a></span></div>';
	hTmp3_g += '<div class="cellTitle_1" 	>부담당자_2</div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="text" id="user_nm_2" name="user_nm_2" style="width:40%;" /><span class="user_sub_info">SMS:<input type="checkbox" id="chk_sms_yn_2" /> 메일:<input type="checkbox" id="chk_email_yn_2" /> 메신저:<input type="checkbox" id="chk_msg_yn_2" /><a href="#" class="icon_03_del" action="user_nm_2" title="제외" style="height:15px;"></a></span></div>';
	hTmp3_g += '<div class="cellTitle_1" 	>부담당자_3</div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="text" id="user_nm_3" name="user_nm_3" style="width:40%;" /><span class="user_sub_info">SMS:<input type="checkbox" id="chk_sms_yn_3" /> 메일:<input type="checkbox" id="chk_email_yn_3" /> 메신저:<input type="checkbox" id="chk_msg_yn_3" /><a href="#" class="icon_03_del" action="user_nm_3" title="제외" style="height:15px;"></a></span></div>';
	*/
	
	hTmp3_g += '<div class="cellTitle_1" 	>'+job_user_title_0+' <span style="color:red;">*</span></div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="text" id="user_nm" name="user_nm" style="width:70%;" /><input type="hidden" name="user_cd" /><span class="user_sub_info" style="display:none;">SMS:<input type="checkbox" id="chk_sms_yn" checked /> 메일:<input type="checkbox" id="chk_email_yn" checked /> 메신저:<input type="checkbox" id="chk_msg_yn" checked /></span><a href="#" class="icon_03_del" action="user_nm" title="제외" style="height:15px;float:right;"></a></div>';
	hTmp3_g += '<div class="cellTitle_1" 	>'+job_user_title_1+'</div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="text" id="user_nm_1" name="user_nm_1" style="width:70%;" /><input type="hidden" name="user_cd_1" /><span class="user_sub_info" style="display:none;">SMS:<input type="checkbox" id="chk_sms_yn_1" /> 메일:<input type="checkbox" id="chk_email_yn_1" /> 메신저:<input type="checkbox" id="chk_msg_yn_1" /></span><a href="#" class="icon_03_del" action="user_nm_1" title="제외" style="height:15px;float:right;"></a></div>';
	hTmp3_g += '<div class="cellTitle_1" 	>'+job_user_title_2+'</div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="text" id="user_nm_2" name="user_nm_2" style="width:70%;" /><input type="hidden" name="user_cd_2" /><span class="user_sub_info" style="display:none;">SMS:<input type="checkbox" id="chk_sms_yn_2" /> 메일:<input type="checkbox" id="chk_email_yn_2" /> 메신저:<input type="checkbox" id="chk_msg_yn_1" /></span><a href="#" class="icon_03_del" action="user_nm_2" title="제외" style="height:15px;float:right;"></a></div>';
	hTmp3_g += '<div class="cellTitle_1" 	>'+job_user_title_3+'</div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="text" id="user_nm_3" name="user_nm_3" style="width:70%;" /><input type="hidden" name="user_cd_3" /><span class="user_sub_info" style="display:none;">SMS:<input type="checkbox" id="chk_sms_yn_3" /> 메일:<input type="checkbox" id="chk_email_yn_3" /> 메신저:<input type="checkbox" id="chk_msg_yn_1" /></span><a href="#" class="icon_03_del" action="user_nm_3" title="제외" style="height:15px;float:right;"></a></div>';
	
	hTmp3_g += '<div class="cellTitle_1" 	></div>';
	hTmp3_v += '<div class="cellTitle_1"	></div>';
	hTmp3_g += '<div class="cellTitle_1" 	></div>';
	hTmp3_v += '<div class="cellTitle_1" 	></div>';
	hTmp3_g += '<div class="cellTitle_1" 	></div>';
	hTmp3_v += '<div class="cellTitle_1" 	></div>';
	hTmp3_g += '<div class="cellTitle_1" 	></div>';
	hTmp3_v += '<div class="cellTitle_1" 	></div>';
	
	headerObj01.push({name:hTmp1_g,id_s:'c1_g',id_e:'c1_g'});
	headerObj01.push({name:hTmp1_v,id_s:'c1_v',id_e:'c1_v'});
	headerObj01.push({name:hTmp2_g,id_s:'c2_g',id_e:'c2_g'});
	headerObj01.push({name:hTmp2_v,id_s:'c2_v',id_e:'c2_v'});
	headerObj01.push({name:hTmp3_g,id_s:'c3_g',id_e:'c3_g'});
	headerObj01.push({name:hTmp3_v,id_s:'c3_v',id_e:'c3_v'});
	var g_01 = {
		id : "g_01"
		,colModel:[
	  		 {formatter:gridCellNoneFormatter,field:'c1_g',id:'c1_g',name:'구 분',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'c1_v',id:'c1_v',name:'내 용',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			,{formatter:gridCellNoneFormatter,field:'c2_g',id:'c2_g',name:'구 분',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'c2_v',id:'c2_v',name:'내 용',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			,{formatter:gridCellNoneFormatter,field:'c3_g',id:'c3_g',name:'구 분',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'c3_c',id:'c3_v',name:'내 용',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   	
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,headerRowHeight:500
		,colspan:headerObj01
		,vscroll:false
	};
	
	var g_03_1 = {
			id : "g_03_1"
			,colModel:[
		  		 {formatter:gridCellNoneFormatter,field:'cond_name',id:'cond_name',name:'선행(Condition)',width:180,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				,{formatter:gridCellNoneFormatter,field:'odate',id:'odate',name:'Odate',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'and_or',id:'and_or',name:'AndOr',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
			,vscroll:false
		};
	var g_03_2 = {
			id : "g_03_2"
			,colModel:[
		  		 {formatter:gridCellNoneFormatter,field:'cond_name',id:'cond_name',name:'후행(Condition)',width:180,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				,{formatter:gridCellNoneFormatter,field:'odate',id:'odate',name:'Odate',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'sign',id:'sign',name:'Sign',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
			,vscroll:false
		};
	
	var g_04 = {
			id : "g_04"
			,colModel:[
		  		 {formatter:gridCellNoneFormatter,field:'var_name',id:'var_name',name:'Name',width:140,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'var_value',id:'var_value',name:'Value',width:600,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
			,vscroll:false
		};
	
	var intSeqGridObj = {
			id : grid_id + '_interval_sequence'
			,vscroll: false
			,colModel:[
			  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'내 용',width:160,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			]
			,rows:[]
	};
	
	var specTimesGridObj = {
			id : grid_id + '_specific_times'
			,vscroll: false
			,colModel:[
			  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'내 용',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			]
			,rows:[]
	};
	
	var resizeBody = function(){
		$('#ly_detail').height(0);
		//$('#ly_detail').width(0);
		setTimeout(function(){
			//$('#ly_detail').width($('#td_detail').width());
			$('#ly_detail').height($('#td_detail').height());
		}, 10);
	};
	
	var widthSet_1 = function() {
		setInterval(function() {
			if($('#'+grid_id+'_interval_sequence').width() != 0) {
				return clearInterval(widthSet_1);
			} else {
				$('#'+grid_id+'_interval_sequence').width('100%');
				$('#'+grid_id+'_interval_sequence').height('100%');
			}
		}, 500);
	};
	
	var widthSet_2 = function() {
		setInterval(function() {
			if($('#'+grid_id+'_specific_times').width() != 0) {
				return clearInterval(widthSet_2);
			} else {
				$('#'+grid_id+'_specific_times').width('100%');
				$('#'+grid_id+'_specific_times').height('100%');
			}
		}, 500);
	};
	
	$(document).ready(function(){
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();
		
		viewGrid_1(g_m,'ly_'+g_m.id);
		setGridOptions(g_m,{multiSelect:false});
		
		viewGrid_1(g_01,'ly_'+g_01.id);
		viewGrid_1(g_03_1,'ly_'+g_03_1.id);
		viewGrid_1(g_03_2,'ly_'+g_03_2.id);
		viewGrid_1(g_04,'ly_'+g_04.id);
		viewGrid_1(intSeqGridObj,"ly_"+intSeqGridObj.id);
		viewGrid_1(specTimesGridObj,"ly_"+specTimesGridObj.id);
		
		setCellValueRowsEnd(intSeqGridObj);
		setCellValueRowsEnd(specTimesGridObj);
		
		widthSet_1();
		widthSet_2();
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		$('#'+g_m.id).data('grid').onSelectedRowsChanged.subscribe(function (e, args) {
			
			var order_id='';
			
			var grid_idx='';
			var aSelRow = new Array;
			aSelRow = $('#'+g_m.id).data('grid').getSelectedRows();
			
			if(aSelRow.length>0){
				grid_idx = getCellValue(g_m,aSelRow[0],'grid_idx');
				
				if(g_m.selectedIdx==aSelRow[0]) return false;
				g_m.selectedIdx = aSelRow[0];
				
				order_id = getCellValue(g_m,aSelRow[0],'order_id');
				
				$('.gridInput_area').find('input').not('input[type=checkbox]').css('display', 'none');
				$('.cellContent_1').find('textarea').css('display', 'none');
				$('input[type=checkbox]').attr('checked', false);
				$('a[action^=cyclic]').each(function(i) {
					$(this).removeClass('imsi_hide');
				});
				
				$('span[class=imsi_text]').remove();
				
				getActJobDetail(order_id);
				getActJobCondInList(order_id);
				getActJobCondOutList(order_id);
				getActJobSetVarList(order_id);
				
				//$('#ver_seq').val(ver_seq);
				$('input[type=checkbox]').attr('disabled', true);
				$('select').hide();
				$('.icon_03_add').hide();
				$('.icon_03_del').hide();
				$('#btn_ins').hide();
				$('#btn_udt').hide();
				$('#btn_cancel').hide();
				$('#btn_modify').show();
				$('#btn_del').show();
				$('span[id^=aster_]').hide();
			}
			
		});
		
		getActJobList();
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function cyclicIntSeqRowAddDel(intSeqGridObj, action, cyclic_type, cyclic_type_text, value, value_type) {
		
		if(action.indexOf('add') > -1) {
			
			var selected_m = '';
			var selected_h = '';
			var selected_d = '';
			var int_seq_type = '';
			var display_html = '';
			var text = '';
			
			if(value != '' && value != undefined && value_type != '' && value_type != undefined) {
				if(value_type == 'M') {
					selected_m = 'selected';
					value_type = '분';
				} else if(value_type == 'H') {
					selected_h = 'selected';
					value_type = '시간';
				} else if(value_type == 'D') {
					selected_d = 'selected';
					value_type = '일';
				}
				display_html = 'display:none;';
				
			} else {
				value = '';
				value_type = '';
			}
			
			text = '<spna class="imsi_text">' + value + value_type + '</span>';
			
			var select_html = '<select name="cyclic_interval_sequence_type" style="'+display_html+'">' +
								'<option value="M" '+selected_m+'>분</option>' +
								'<option value="H" '+selected_h+'>시간</option>' +
								//'<option value="D" '+selected_d+'>일</option>' +
							'</select>';
			var input_name = 'cyclic_' + cyclic_type + '_keyin';
			
			var row = {
						grid_idx : ++int_seq_idx_no
						,grid_title : cyclic_type
						//,c_1 : cyclic_type_text
						,c_1 : '<div class="gridInput_area" >' + 
									'<input type="text" name="'+input_name+'" class="ime_disabled_num" maxlength="4" style="width:68%;'+display_html+'" value="'+value+'">' +
									'&nbsp;' +
									select_html + text +
								'</div>'
			};
			
			addGridRow(intSeqGridObj, row);
			
		} else if(action.indexOf('del') > -1) {
			
			var grid_idxs = new Array();
			var is_equal_cyclic_type = false;
			var grid_title = '';
			var aSelRow = $('#'+intSeqGridObj.id).data('grid').getSelectedRows();
			
			for(var i=0; i<aSelRow.length; i++) {
				grid_title = getCellValue(intSeqGridObj, aSelRow[i], 'grid_title');
				
				if(grid_title == cyclic_type) {	// 불규칙일때는 불규칙만 삭제/ 시간지정일때는 시간지정만 삭제
					grid_idxs.push(getCellValue(intSeqGridObj, aSelRow[i], 'grid_idx'));
				}
			}
			
			for(var i=0; i<grid_idxs.length; i++) {
				delGridRowNoInvGridIdx(intSeqGridObj, grid_idxs[i]);
			}
		}
		
		//ime_disabled_num();
	}
	
	function cyclicSpecTimesRowAddDel(specTimesGridObj, action, cyclic_type, cyclic_type_text, value) {
		
		if(action.indexOf('add') > -1) {
			
			var display_html = '';
			var text = '';
			var select_html = '';
			var value_hh = '';
			var value_mm = '';
			var selected_html = '';
			
			if(value != '' && value != undefined && value.length == 4 && Number(value) < 2360 ) {
				display_html = 'display:none;';
				value_hh = value.substring(0,2);
				value_mm = value.substring(2);
			} else {
				value = '';
			}
			
			text = '<span class="imsi_text">' + value + '</span>';
			
			select_html  = '<select id="'+cyclic_type+'_'+(spec_times_idx_no+1)+'_hh" style="'+display_html+'">' +
						'<option value="">--</option>';
			for(var j=0; j<24; j++) {
				if(strPad(2, String(j), '0', 'L') == value_hh) {
					selected_html = 'selected';
				} else {
					selected_html = '';
				}
				select_html += '<option value="'+strPad(2, String(j), '0', 'L')+'" '+selected_html+'>'+strPad(2, String(j), '0', 'L')+'</option>';
			}
			select_html += '</select> : ';
			select_html  += '<select id="'+cyclic_type+'_'+(spec_times_idx_no+1)+'_mm" style="'+display_html+'">' +
						'<option value="">--</option>';
						
			for(var j=0; j<60; j++) {
				if(strPad(2, String(j), '0', 'L') == value_mm) {
					selected_html = 'selected';
				} else {
					selected_html = '';
				}
				select_html += '<option value="'+strPad(2, String(j), '0', 'L')+'" '+selected_html+'>'+strPad(2, String(j), '0', 'L')+'</option>';
			}
			select_html += '</select>';
			
			var row = {
						grid_idx : ++spec_times_idx_no
						,grid_title : cyclic_type
						//,c_1 : cyclic_type_text
						,c_1 : '<div title="cyclic_'+cyclic_type+'" >' + 
									select_html +
									'<input type="hidden" id="'+cyclic_type+'_'+(spec_times_idx_no)+'" name="'+cyclic_type+'_'+(spec_times_idx_no)+'" value="'+value+'" />' +
									text +
								'</div>'
			};
			
			addGridRow(specTimesGridObj, row);
			
		} else if(action.indexOf('del') > -1) {
			
			var grid_idxs = new Array();
			var is_equal_cyclic_type = false;
			var grid_title = '';
			var aSelRow = $('#'+specTimesGridObj.id).data('grid').getSelectedRows();
			
			for(var i=0; i<aSelRow.length; i++) {
				grid_title = getCellValue(specTimesGridObj, aSelRow[i], 'grid_title');
				
				if(grid_title == cyclic_type) {	// 불규칙일때는 불규칙만 삭제/ 시간지정일때는 시간지정만 삭제
					grid_idxs.push(getCellValue(specTimesGridObj, aSelRow[i], 'grid_idx'));
				}
			}
			
			for(var i=0; i<grid_idxs.length; i++) {
				delGridRowNoInvGridIdx(specTimesGridObj, grid_idxs[i]);
			}
		}
		
		//ime_disabled_num();
	}
	
	function strPad(length, ori_str, add_str, type) {	// 최종문자열수, 원문자, add할문자, add할 방향(R/L)
		
		var temp = '';
	
		for(var i=ori_str.length; i<length; i++) {
			temp += add_str;
		}
		
		if(type == 'R') {
			ori_str = ori_str + temp;
		} else if(type == 'L') {
			ori_str = temp + ori_str;
		}
		return ori_str;
	}
	
	function getActJobList(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=actJobList';
		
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
					
					g_m.rows = rowsObj;
					setGridRows(g_m);
					$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
					
					if(rowsObj.length>0) setGridSelectedRow(g_m,0);
					
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	

	function getActJobDetail(order_id){
		//try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=actJobList&s_data_center=<%=s_data_center %>&s_order_ymd=<%=s_order_ymd %>&s_order_id='+order_id;
		
		var xhr = new XHRHandler( url, null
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
						
						var s_html = '<span class="imsi_text">';
						var e_html = '</span>';
						var priority = '';
						var cyclic_type = '';
						var cyclic_ind = '';
						var str_cyclic_interval = '';
						var str_cyclic_interval_type = '';
						var str_cyclic_interval_type_text = '';
						var spl_cyclic_specific_times = '';
						var days_and_or = '';
						
						var spl_cyclic_interval_sequence = null;
						var obj_ = null;
						
						//$('span[class=imsi_text]').remove();
						$('span[class=colon]').hide();
						
						if(rowsObj[0].priority == '99') {
							priority = '상';
						} else if(rowsObj[0].priority == 'SA') {
							priority = '중';
						} else if(rowsObj[0].priority == 'AA') {
							priority = '하';
						} else {
							priority = '';
						}
						
						if(rowsObj[0].confirm_yn == 'Y') {
							$('#chk_confirm_flag').attr('checked', true).trigger('change');
						}
						if(rowsObj[0].critical_yn == 'Y') {
							$('#chk_critical').attr('checked', true).trigger('change');
						}
						if(rowsObj[0].cyclic_yn == 'Y') {
							$('#chk_cyclic').attr('checked', true).trigger('change');
						}
						
						if(rowsObj[0].w_day_str != '' && rowsObj[0].w_day_str != undefined) {
							var w_day_str = rowsObj[0].w_day_str.split(',');
							
							$('#w_day_str').val('');
							for(var i=0; i<w_day_str.length; i++) {
								$('#chk_w_day_str_'+w_day_str[i]).attr('checked', true).trigger('change');
							}
						}
						
						obj_ = rowsObj[0];
						for(var i=1; i<13; i++) {
							if(obj_['month_'+i] == '1') {
								$('#chk_month_'+i).attr('checked', true).trigger('change');
							} else {
								$('#chk_month_'+i).attr('checked', false).trigger('change');
							}
						}
						
						for(var i=0; i<4; i++) {
							var _count = '';
							
							if(i!=0) {
								_count = '_'+i;
							}
							
							$('#user_nm'+_count).parent().prepend(s_html + obj_['user_nm'+_count] + e_html);
							$('#user_nm'+_count).val(obj_['user_nm'+_count]);
							
							if(obj_['sms_yn'+_count] == 'Y') {
								$('#chk_sms_yn'+_count).attr('checked', true).trigger('change');
							}
							if(obj_['email_yn'+_count] == 'Y') {
								$('#chk_email_yn'+_count).attr('checked', true).trigger('change');
							}
							if(obj_['msg_yn'+_count] == 'Y') {
								$('#chk_msg_yn'+_count).attr('checked', true).trigger('change');
							}
						}
						
						if(rowsObj[0].cyclic_type == 'C') {
							//cyclic_type = 'INTERVAL';
							cyclic_type = '반복주기';
						} else if(rowsObj[0].cyclic_type == 'V') {
							//cyclic_type = 'INTERVAL SEQUENCE';
							cyclic_type = '반복주기(불규칙)';
						} else if(rowsObj[0].priority == 'S') {
							//cyclic_type = 'SPECIFIC TIMES';
							cyclic_type = '반복주기(시간지정)';
						} else {
							cyclic_type = '';
						}
						
						if(rowsObj[0].cyclic_ind == 'S') {
							cyclic_ind = 'START';
						} else if(rowsObj[0].cyclic_ind == 'E') {
							cyclic_ind = 'END';
						} else if(rowsObj[0].cyclic_ind == 'T') {
							cyclic_ind = 'TARGET';
						} else {
							cyclic_ind = '';
						}
						
						str_cyclic_interval = rowsObj[0].cyclic_interval.substring(0, rowsObj[0].cyclic_interval.length-1);
						str_cyclic_interval_type = rowsObj[0].cyclic_interval.substring(rowsObj[0].cyclic_interval.length-1);
						
						if(str_cyclic_interval_type == 'M') {
							str_cyclic_interval_type_text = '분';
						} else if(str_cyclic_interval_type == 'H') {
							str_cyclic_interval_type_text = '시간';
						} else if(str_cyclic_interval_type == 'D') {
							str_cyclic_interval_type_text = '일';
						} else {
							str_cyclic_interval_type_text = '';
						}
						
						spl_cyclic_interval_sequence = rowsObj[0].cyclic_interval_sequence.split(',');
						
						if(spl_cyclic_interval_sequence != '' && spl_cyclic_interval_sequence != undefined) {
							for(var i=0; i<spl_cyclic_interval_sequence.length; i++) {
								var interval_sequence = spl_cyclic_interval_sequence[i].substring(0, spl_cyclic_interval_sequence[i].length-1);
								var interval_sequence_type = spl_cyclic_interval_sequence[i].substring(spl_cyclic_interval_sequence[i].length-1);
								
								//cyclicIntSeqConvertGrid(interval_sequence, interval_sequence_type);
								cyclicIntSeqRowAddDel(intSeqGridObj, 'cyclic_int_seq_add', 'interval_sequence', '반복주기(불규칙)', interval_sequence, interval_sequence_type);
							}
						}
						
						spl_cyclic_specific_times = rowsObj[0].cyclic_specific_times.split(',');
						
						if(spl_cyclic_specific_times != '' && spl_cyclic_specific_times != undefined) {
							for(var i=0; i<spl_cyclic_specific_times.length; i++) {
								
								cyclicSpecTimesRowAddDel(specTimesGridObj, 'cyclic_spec_times_add', 'specific_times', '반복주기(시간지정)', spl_cyclic_specific_times[i]);
							}
						}
						
						if(rowsObj[0].cyclic_tolerance == '') {
							rowsObj[0].cyclic_tolerance = '0';
						}
						
						/* view set */
						$('#job_name').parent().append(s_html + rowsObj[0].job_name + e_html);
						$('#description').parent().append(s_html + rowsObj[0].description + e_html);
						$('div[title=task_type]').append(s_html + rowsObj[0].task_type + ' / ' + rowsObj[0].appl_form + e_html);
						$('div[title=sched_table]').append(s_html + rowsObj[0].sched_table + e_html);
						$('div[title=appl_name]').append(s_html + rowsObj[0].appl_name + e_html);
						$('div[title=group_name]').append(s_html + rowsObj[0].group_name + e_html);
						$('div[title=node_id]').append(s_html + rowsObj[0].node_id + e_html);
						$('div[title=owner]').append(s_html + rowsObj[0].owner + e_html);
						$('div[title=priority]').append(s_html + priority + e_html);
						$('div[title=job_class]').append(s_html + rowsObj[0].job_class + e_html);
						$('#mem_lib').parent().append(s_html + rowsObj[0].mem_lib + e_html);
						$('#memname').parent().append(s_html + rowsObj[0].memname + e_html);
						$('#cmd_line').parent().append(s_html + rowsObj[0].cmd_line + e_html);
						$('#job_desc').parent().append(s_html + rowsObj[0].job_desc + e_html);
						$('#err_desc').parent().append(s_html + rowsObj[0].err_desc + e_html);
						
						$('div[title=from_time]').append(s_html + rowsObj[0].sched_time + e_html);
						$('div[title=to_time]').append(s_html + rowsObj[0].sched_time_to + e_html);
						$('div[title=days_cal]').append(s_html + rowsObj[0].days_cal + e_html);
						$('div[title=weeks_cal]').append(s_html + rowsObj[0].weeks_cal + e_html);
						$('div[title=days_and_or]').append(s_html + rowsObj[0].days_and_or_ao + e_html);
						
						$('#day_str').parent().append(s_html + rowsObj[0].day_str + e_html);
						$('#dates_str').parent().append(s_html + rowsObj[0].dates_str + e_html);
						$('#active_from').parent().append(s_html + rowsObj[0].active_from + e_html);
						$('#active_till').parent().append(s_html + rowsObj[0].active_till + e_html);
						
						$('div[title=late_sub]').append(s_html + rowsObj[0].crs_time + e_html);
						$('div[title=late_time]').append(s_html + rowsObj[0].cri_time + e_html);
						$('#imsi_late_exec').parent().append(s_html + rowsObj[0].max_time_min + e_html);
						
						$('#max_wait').parent().append(s_html + rowsObj[0].max_wait + e_html);
						$('#cyclic_max_rerun').parent().append(s_html + rowsObj[0].cyclic_max_rerun + e_html);
						$('div[title=cyclic_type]').append(s_html + cyclic_type + e_html);
						$('div[title=cyclic_ind]').append(s_html + cyclic_ind + e_html);
						$('#cyclic_tolerance').parent().append(s_html + rowsObj[0].cyclic_tolerance + e_html);
						$('#cyclic_interval_keyin').parent().append(s_html + str_cyclic_interval + str_cyclic_interval_type_text + e_html);
						//$('#cyclic_interval_sequance').parent().append(s_html + rowsObj[0].cyclic_interval_sequance + e_html);
						//$('#cyclic_specific_times').parent().append(s_html + rowsObj[0].cyclic_specific_times + e_html);
						
						$('#ly_start_date').html( rowsObj[0].start_date ).attr('title',rowsObj[0].start_date);
						$('#ly_end_date').html( rowsObj[0].end_date ).attr('title',rowsObj[0].end_date);
						$('#ly_elapsed_time').html( rowsObj[0].elapsed_time ).attr('title',rowsObj[0].elapsed_time);
						
						//$('#ly_hold').html( rowsObj[0].hold_yn ).attr('title',rowsObj[0].hold_yn);
						$('#ly_hold').attr('title',rowsObj[0].hold_yn);
						if(rowsObj[0].hold_yn == 'Y') {
							$('#hold_yn').attr('checked', true);
						}
						$('#ly_run_cnt').html( rowsObj[0].run_cnt ).attr('title',rowsObj[0].run_cnt);
						$('#ly_status').html( rowsObj[0].job_status_nm_c ).attr('title',rowsObj[0].job_status_nm);
						
						$('a[action^=cyclic]').each(function(i) {
							if($(this).css('display') != 'none') {
								$(this).addClass('imsi_hide');
							}
						});
					}
					
					
				}
		, null );
		
		xhr.sendRequest();
	}

	function getActJobCondInList(order_id){
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=actJobCondInList&s_data_center=<%=s_data_center %>&s_order_ymd=<%=s_order_ymd %>&s_order_id='+order_id;
		
		var xhr = new XHRHandler( url, null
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
					
					g_03_1.rows = rowsObj;
					setGridRows(g_03_1);
					
					
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getActJobCondOutList(order_id){
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=actJobCondOutList&s_data_center=<%=s_data_center %>&s_order_ymd=<%=s_order_ymd %>&s_order_id='+order_id;
		
		var xhr = new XHRHandler( url, null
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
					
					g_03_2.rows = rowsObj;
					setGridRows(g_03_2);
					
					
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getActJobSetVarList(order_id){
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=actJobSetVarList&s_data_center=<%=s_data_center %>&s_order_ymd=<%=s_order_ymd %>&s_order_id='+order_id;
		
		var xhr = new XHRHandler( url, null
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
					var rowsObjTmp = new Array();
					var count = 0;
					if(json.length=='0'){
					}else{
						rowsObj = json;
					}
					
					for(var i=0; i<rowsObj.length; i++) {
						if(rowsObj[i].var_name.indexOf('%%FTP-') == -1) {
							rowsObjTmp.push(rowsObj[i]);
						}
					}
					
					g_04.rows = rowsObjTmp;
					setGridRows(g_04);
					
					
				}
		, null );
		
		xhr.sendRequest();
	}

</script>

