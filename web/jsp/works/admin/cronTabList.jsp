<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	String aGb_name[] = null;
	
	String auto_reload = CommonUtil.isNull(paramMap.get("auto_reload"));
	
	String s_svr_cg = CommonUtil.isNull(paramMap.get("s_svr_cg"));
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String s_svr_grp_s = CommonUtil.isNull(paramMap.get("s_svr_grp_s"));
	
	String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	
	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
	
	
	String s_job_work_opt = CommonUtil.isNull(paramMap.get("s_job_work_opt"));
	String s_job_grp_opt = CommonUtil.isNull(paramMap.get("s_job_grp_opt"));
	
	String jobWorkOpt = "<option value=''>:: 업무그룹 ::</option>";
	String jobGrpOpt = "<option value=''>:: 작업그룹 ::</option>";
	String s_job_kind_nm	= "";
	
	Map<String,CommonBean> mWork = CommonUtil.toMapCustomCodeList(CommonUtil.getCustomCodeAndList("JOB_WORK", new String[]{"s_c_etc_4","s_c_etc_5"}, new String[]{"CHK_L",s_svr_grp}));
	
	if(!"".equals(s_job_work_opt)){
		String aTmp[] = s_job_work_opt.split(",");
		for(int i=0;i<aTmp.length;i++){
			jobWorkOpt+="<option value='"+aTmp[i]+"'>["+aTmp[i]+"] "+mWork.get(aTmp[i]).getC_nm()+"</option>";
		}
	}
	if(!"".equals(s_job_grp_opt)){
		String aTmp[] = s_job_grp_opt.split(",");
		for(int i=0;i<aTmp.length;i++){
			jobGrpOpt+="<option value='"+aTmp[i]+"'>"+aTmp[i]+"</option>";
		}
	}
	
	String os_gb 	 = CommonUtil.isNull(paramMap.get("os_gb"));
	String cmd_node  = CommonUtil.isNull(paramMap.get("cmd_node"));
	String cmd_owner = CommonUtil.isNull(paramMap.get("cmd_owner"));
	String host 	 = CommonUtil.isNull(paramMap.get("host"));
	String port 	 = CommonUtil.isNull(paramMap.get("port"));
	String adm 	 	 = CommonUtil.isNull(paramMap.get("adm"));
	
	String s_job_kind 	= CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_job_gb 	= CommonUtil.isNull(paramMap.get("s_job_gb"));
	String s_job_status = CommonUtil.isNull(paramMap.get("s_job_status"));
	String s_cmd_owner  = CommonUtil.isNull(paramMap.get("s_cmd_owner"));
	
	
	s_job_kind = "NORMAL";
	//업무그룹 
	List<CommonBean> wList 	= CommonUtil.getCustomCodeAndList("JOB_WORK", new String[]{"s_use_yn","s_c_etc_4","s_c_etc_5","group_cd","ss_user_gb"}, new String[]{"Y",s_job_kind,s_svr_grp,SS_GROUP_CD,SS_USER_GB});
	
	List<CommonBean> cmdNodeList = null;
	List<CommonBean> cmdOwnerList = null;
	
// 	if(SS_USER_GB.equals("99")){
// 		cmdNodeList	= CommonUtil.getCustomCodeAndListForCron("CMD_NODE",new String[]{"s_use_yn","s_c_etc_5"},new String[]{"Y",s_svr_grp}, "Y");
// 	}else{
// 		cmdNodeList	= CommonUtil.getCmdServerList2(SS_USER_CD, SS_GROUP_CD, "Y");
// 	}
	
	if(SS_USER_GB.equals("99")){
		cmdNodeList	= CommonUtil.getCustomCodeAndList("CMD_NODE",new String[]{"s_use_yn","s_c_etc_5"},new String[]{"Y",s_svr_grp});
	}else{
		cmdNodeList	= CommonUtil.getCmdServerList2(SS_USER_CD, SS_GROUP_CD, "Y"); 
	}
	
	List<CommonBean> calList 		= CommonUtil.getCustomCodeList("CAL_CD");
	
	String new_day_h 	= CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd 	= CommonUtil.getCurOrderYmd(new_day_h);
	String curYear		= curOrderYmd.substring(0, 4);
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_svr_cg' name='s_svr_cg' value='<%=s_svr_cg %>' />
					<input type='hidden' id='s_svr_grp' name='s_svr_grp' value='<%=s_svr_grp %>' />
					
					<input type='hidden' id='s_type' name='s_type' value='IF' />
					<input type='hidden' id='s_report_type' name='s_report_type' /> 
					<input type='hidden' id='s_cmd_nodes' name='s_cmd_nodes' />
					
					<input type='hidden' id='s_job_work_opt' name='s_job_work_opt' value='<%=s_job_work_opt %>' />
					<input type='hidden' id='s_job_grp_opt'  name='s_job_grp_opt'  value='<%=s_job_grp_opt %>' />
					
					<input type='hidden' id='s_c_cd'    	name='s_c_cd' 	    value='<%=cmd_node %>' />
					<input type='hidden' id='s_cmd_owner' 	name='s_cmd_owner' 	value='<%=cmd_owner %>' />  
					<input type='hidden' id='host' 			name='host' 		value='<%=host %>' /> 
					<input type='hidden' id='port' 			name='port' 		value='<%=port %>' />
					<input type='hidden' id='os_gb' 		name='os_gb' 		value='<%=os_gb %>' />
					<input type='hidden' id='adm' 			name='adm' 			value='<%=adm %>' />
					<input type='hidden' id='s_c_gb' 		name='s_c_gb' 		value='CMD_NODE' />
					
					<input type='hidden' id='ss_group_cd' 	name='ss_group_cd' 	value='<%=SS_GROUP_CD %>' />  
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:240px;'>
							
							<!-- div style='float:left;padding-top:3px;width:70px;'>작업서버</div>
								<input type='text' id='s_cmd_node' name='s_cmd_node' value='<%=s_cmd_node %>' style='width:160px;' />
							<div style='clear:both;' /-->
							<div style='float:left;padding-top:3px;width:70px;'>작업서버(%)</div>
								<input type='text' id='sl_cmd_node' name='sl_cmd_node' value='<%=sl_cmd_node %>' style='width:160px;' />
							<div style='clear:both;' />
							
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
						</li>
					</ul>
					
					<ul id='ly_searchMenu_r' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_r' style='width:230px;text-align:center;' >
							<div style='padding-bottom:2px;'>Auto Reload (Sec,<span id='ly_reload_time'></span>)</div>
							<div class='cl_radio' >
								<input type='radio' name='auto_reload' id='auto_reload_a' value='' checked /><label for='auto_reload_a'>Stop</label>
								<%
									aGb = "20,30,60,90".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='auto_reload' id='auto_reload_"+i+"' value='"+aGb[i]+"' "+( (auto_reload.equals(aGb[i]))?" checked ":"" )+" /><label for='auto_reload_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
							</div>
						</li>
					</ul>
					
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.14.GB.1401") %></span>
					</div>
				</form>	
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<input type='hidden' id='flag' name='flag' value='' />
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
					<span id='btn_udt' 	 style='display:none'>편집</span>
					<span id='btn_excel' style='display:none'>Excel Export</span>
					<span id='btn_crontab' style='display:none'>수집</span> 
				</div>
			</h4>
		</td>
	</tr>
</table>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_02' ><a href="#">작업정보/편집</a></li>
</ul>

<div id="dl_addCronTab" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='btn_area' >													
					<select id='select' name='select' ><option value=''>항목</option>
						<option value='job_work'>	업무그룹				</option>
						<option value='job_grp'>	작업그룹				</option>
						<option value='job_id'>		작업ID				</option>
						<option value='job_name'>	작업명				</option>
						<option value='job_class'>	등급					</option>
						<option value='confirm'>	Confirm				</option>
						<option value='job_gb'>		작업구분				</option>
						<option value='cmd_node'>	작업서버				</option>
						<option value='cmd_owner'>	실행계정				</option>
						<option value='cmd'>		실행명령어				</option>
					</select>
					<input type='text' id='list' name='list' />	
					<span id='btn_udt_2' >일괄 적용</span>				
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_cron_joblist' style='vertical-align:top;' >
			<form id="f_2" name="f_2" method="post" onsubmit="return false;">
				<input type='hidden' id='ss_user_gb' name='ss_user_gb' value='00' />
				<input type='hidden' id='flag' 		name='flag' 		value='' />
				<div id='hid_inputs_2' style='display:none;'></div>
				<div id="cron_joblist" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_udt_3' >일괄 작업등록</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<script>
	
	var cmd_owner = '<%=cmd_owner%>';
	
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = value;
		
		if(columnDef.id=='chk_status'){
			ret = "<img src='<%=sContextPath %>/imgs/icon_s/chk-"+value+".png' />";
		}
		
		return ret;
	}
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'순번',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		//,{formatter:gridCellCustomFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'system_gb',id:'system_gb',name:'시스템구분',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'host_name',id:'host_name',name:'HostName',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'OS',id:'OS',name:'OS',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'IP',id:'IP',name:'IP',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'owner',id:'owner',name:'계정',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} 
	   		
	   		,{formatter:gridCellNoneFormatter,field:'minutes',id:'minutes',name:'분',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} 
	   		,{formatter:gridCellNoneFormatter,field:'hours',id:'hours',name:'시',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'days',id:'days',name:'일',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} 
	   		,{formatter:gridCellNoneFormatter,field:'months',id:'months',name:'월',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} 
	   		,{formatter:gridCellNoneFormatter,field:'dayOfWeek',id:'dayOfWeek',name:'요일',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'command',id:'command',name:'명령어',width:450,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true} 
	   		
	   		,{formatter:gridCellNoneFormatter,field:'wordChk',id:'wordChk',name:'wordChk',width:0,headerCssClass:'cellHid',cssClass:'cellHid'} 
	   		,{formatter:gridCellNoneFormatter,field:'cron_cd',id:'cron_cd',name:'cron_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
		,add_idx_s:1 
		,add_idx_cnt:0
	};
	
	var gridObj_s = {
			id : "cron_joblist"
			,colModel:[
				 {formatter:gridCellNoneFormatter,	field:'row_num',			id:'row_num',			name:'순번',					width:50,	minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,	field:'job_work',			id:'job_work',			name:'업무그룹',				width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,	field:'job_grp',			id:'job_grp',			name:'작업그룹',				width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,	field:'job_id',				id:'job_id',			name:'작업ID',				width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,	field:'job_name',			id:'job_name',			name:'작업명',				width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,	field:'job_class',			id:'job_class',			name:'등급',					width:50,	minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,	field:'confirm',			id:'confirm',			name:'Confirm',				width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,	field:'job_gb',				id:'job_gb',			name:'작업구분',				width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,	field:'cmd_node',			id:'cmd_node',			name:'작업서버',				width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,	field:'cmd_owner',			id:'cmd_owner',			name:'실행계정',				width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,	field:'cmd',				id:'cmd',				name:'실행명령어',				width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,	field:'cal_cd',				id:'cal_cd',			name:'스케줄',				width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,  field:'sched_ymd_nm',       id:'sched_ymd_nm',      name:'특정일',				width:100,  minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				
				,{formatter:gridCellNoneFormatter,	field:'sched_time',			id:'sched_time',		name:'시작시간 ',				width:120,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,	field:'sched_time_to',		id:'sched_time_to',		name:'시작제한시간 ',			width:120,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,	field:'cyclic_info',		id:'cyclic_info',		name:'Cyclic(YN,시작기준,분,횟수,종료)',			width:450,	minWidth:450,headerCssClass:'cellCenter',cssClass:'cellCenter'} 
				
				,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				,{formatter:gridCellNoneFormatter,field:'cyclic_yn',id:'cyclic_yn',name:'cyclic_yn',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'cyclic_start_gb',id:'cyclic_start_gb',name:'cyclic_start_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'cyclic_min',id:'cyclic_min',name:'cyclic_min',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'cyclic_cnt',id:'cyclic_cnt',name:'cyclic_cnt',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'cyclic_stop_ret',id:'cyclic_stop_ret',name:'cyclic_stop_ret',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		
		   		,{formatter:gridCellNoneFormatter,field:'sched_time_h',id:'sched_time_h',name:'sched_time_h',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'sched_time_m',id:'sched_time_m',name:'sched_time_m',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'sched_time_to_h',id:'sched_time_to_h',name:'sched_time_to_h',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'sched_time_to_m',id:'sched_time_to_m',name:'sched_time_to_m',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			]
			,rows:[]
			,vscroll:false
		};
	
	var v_auto_reload = null;
	function autoReload(){
		stopReload();
		var sec = $("[name='auto_reload']:checked").val();
		if(sec!=null && sec!=''){
			v_auto_reload = setTimeout(function(){
				$('#ly_reload_time').html((new Date()).format('yyyy/MM/dd HH:mm:ss'));
				getChkSysNodeItemList();
			},parseInt(sec,10)*1000);
			
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-pause'} ).button('refresh');
		}else{
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-play'} ).button('refresh');
			
		}
	}
	function stopReload(){
		if(v_auto_reload!=null){
			clearTimeout(v_auto_reload);
			v_auto_reload = null;
		}
	}
	$(document).ready(function(){
		
		$("#f_s .cl_radio").buttonset();
		
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');
		
		/* 매뉴 구성 */
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
		}).contextmenu(function(e){
		});
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons); 
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			cronTabList2();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				cronTabList2();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$("[name='auto_reload']").on('change', function(){
			autoReload();
		});
		$('#icon_searchMenu_r').button({icons:{primary:'ui-icon-play'},text:false}).click(function(e){
			$( "#ly_searchMenu_r" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		
		cronTabList2();
		
		//좌측 트리구조의 계정이 선택된 상태에서는 수집불가.편집가능.
		if('<%=cmd_owner%>' == ''){
			$('#btn_udt').hide();
			$('#btn_crontab').show();
		}else{
			$('#btn_crontab').hide();
		}
		
		var s_cmd_owner = cmd_owner; 
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
		});
		
		$( "#btn_udt" ).button().unbind('click').click(function(){
			fn_crontab_edit();
		});
		
		$( "#btn_crontab" ).button().unbind('click').click(function(){
			
			var f = document.f_1;
			
			if(!confirm("Ezra에 등록된 모든 작업서버의 크론탭정보를 동기화합니다. \n\n진행하시겠습니까?")){
				return;
			}
			
			f.flag.value	= "crontab";

			try{viewProgBar(true);}catch(e){}
			
			f.target 		= prcFrameId;
			f.action 		= "<%=sContextPath %>/works.do?c=a1401_p";  
			f.submit();
		});
		
		//크론탭 작업등록.
		$('#'+gridObj.id).data('grid').onContextMenu.subscribe(function (e) {
		
			e.preventDefault();
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			
			if(aSelRow.length>0){
				// 작업정보/편집
				$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					
// 					clearModify(); 
					
					var aSelRow = new Array;
					aSelRow 	= $('#'+gridObj.id).data('grid').getSelectedRows();
					
					if(aSelRow.length<1){
						alert("한개 이상의 항목을 선택해주세요.");
						return;
					}
					
					var hostNames 	= [];
					var agtMacs 	= [];
					
					var cron_cds 	= [];
					
					if(aSelRow.length>0){
						for(var j=0;j<aSelRow.length;j++){						
							cron_cds[j] = getCellValue(gridObj,aSelRow[j],'cron_cd');
						}
					}
					
					gridObj_s.rows = [];  
					
// 					$('#'+gridObj_s.id).width(700);
					viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
					
// 					setGridRows(gridObj_s); 
// 					initIme();

				 	dlPop01('dl_addCronTab','Cron 작업등록',1500,500,true); 
				 	
				 	$('#hid_inputs_2').empty();
					var sTmp = "<input type='hidden' name='cron_cds' value='" + cron_cds + "' />";
					$('#hid_inputs_2').html(sTmp);  
				 	
				 	getcronTabList();
				 	
					/* 일괄 작업등록 */
				 	$( "#btn_udt_3" ).button().unbind('click').click(function() {
				 		$('#hid_inputs_2').empty();
						
	 					$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
	 					var sTmp = '';
						
	 					var jsonArray = new Array();
						
	 		 			for(var i=0;i<gridObj_s.rows.length;i++){
	 		 				
		 					var json = new Object();
	 		 				
	 		 				sTmp += "\n"+getCellValue(gridObj_s,i,'job_id'); 	  
	 		 				$('#s_job_ids',top.document).val(sTmp);
							
	 		 				var job_work = document.getElementsByName("job_work")[i].value;
						 	var job_grp = document.getElementsByName("job_grp")[i].value; 
							var job_id = document.getElementsByName("job_id")[i].value;
							var job_name = document.getElementsByName("job_name")[i].value;
							var job_class = document.getElementsByName("job_class")[i].value;
							var confirm = document.getElementsByName("confirm")[i].value;
							var job_gb = document.getElementsByName("job_gb")[i].value;
							var cmd_node = document.getElementsByName("cmd_node")[i].value;
							var cmd_owner = document.getElementsByName("cmd_owner")[i].value;
							var cmd = document.getElementsByName("cmd")[i].value;
							var cal_cd = document.getElementsByName("cal_cd")[i].value;
							var cyclic_yn = document.getElementsByName("cyclic_yn")[i].value;
							var cyclic_start_gb = document.getElementsByName("cyclic_start_gb")[i].value;
							var cyclic_min = document.getElementsByName("cyclic_min")[i].value;
							var cyclic_cnt = document.getElementsByName("cyclic_cnt")[i].value;
							var cyclic_stop_ret = document.getElementsByName("cyclic_stop_ret")[i].value;
							var sched_time_h = document.getElementsByName("sched_time_h")[i].value;
							var sched_time_m = document.getElementsByName("sched_time_m")[i].value;
							var sched_time_to_h = document.getElementsByName("sched_time_to_h")[i].value;
							var sched_time_to_m = document.getElementsByName("sched_time_to_m")[i].value;
							var success_sms_yn = 'N';
							var sched_ymd = document.getElementsByName("sched_ymd")[i].value;
							
							if(cyclic_yn == 'Y' && cyclic_min == ''){
								alert('EzRA에서 지원하지않는 크론식이거나 Cyclic 옵션 (분)을 확인해주세요.');
								return false;
							}
							if(cal_cd == ''){
								alert('스케줄을 확인해주세요.');
								return false;
							}
					
	 		 				json.job_work = job_work;
	 		 				json.job_grp = job_grp;
	 		 				json.job_id = job_id;
	 		 				json.job_nm = job_name;
	 		 				json.job_class = job_class;
	 		 				json.confirm_yn = confirm;
	 		 				json.job_gb = job_gb;
	 		 				json.cmd_node = cmd_node;
	 		 				json.cmd_owner = cmd_owner;
	 		 				json.cmd = cmd;  
	 		 				json.cal_cd = cal_cd;
	 		 				json.cyclic_info = cyclic_yn;
	 		 				json.cyclic_yn = cyclic_yn;
	 		 				json.cyclic_start_gb = cyclic_start_gb;
	 		 				json.cyclic_min = cyclic_min;
	 		 				json.cyclic_cnt = cyclic_cnt;
	 		 				json.cyclic_stop_ret = cyclic_stop_ret;
	 		 				json.group_nm = '<%=SS_GROUP_CD%>';
	 		 				json.sched_time_h = sched_time_h;
	 		 				json.sched_time_m = sched_time_m;
	 		 				json.sched_time_to_h = sched_time_to_h;
	 		 				json.sched_time_to_m = sched_time_to_m;
	 		 				json.success_sms_yn = success_sms_yn;
	 		 				json.sched_ymd = sched_ymd;
	 		 				
	 		 				jsonArray.push(json);
	 		 			}
			 			
	 		 			$('#f_tmp',top.document).append("<input type='hidden' id='s_job_gb' name='s_job_gb' />");
	 					var job_kind = 'NORMAL';
	 					
	 					top.popDefJobM_crontab(job_kind, jsonArray);  
					}); 
				 	/* 일괄 작업등록 */
				});
			}else{
				$('#contextMenu_01_02,').addClass('ui-state-disabled').unbind('click'); 
			}
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" }); 
		});
		
		$(":input[name*='_ymd']").addClass("ime_disabled").addClass("mask-pint").attr("maxlength","8").keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;}); 
		$(":input[name*='_ymd']").unbind('click').click(function() { 
			dpCalMin(this.id,'yymmdd','<%=CommonUtil.getDateAddYMD(curOrderYmd,0,0,1) %>');
		}); 
		
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goExcel(){
		var f_s = document.f_s;
		
		f_s.target = "_blank";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_excel"; 
		f_s.submit();
	}
	
	function cronTabList(){
		
		try{viewProgBar(true);}catch(e){}
		$( "#btn_udt" ).show(); 
		var cronChk = 'N';
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=cronTabList'; 
		 
		var xhr = new XHRHandler( url, f_s
				,function(){
					var xmlDoc = this.req.responseXML; 
					if(xmlDoc==null){
						$( "#btn_udt" ).hide();
						alert('해당 계정의 크론탭정보가 없습니다.');
						try{viewProgBar(false);}catch(e){}
						//alert('접속에러');    
						return false;
					}		
					if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
						goCommonError('<%=sContextPath %>','_self',$(xmlDoc).find('msg_code').text());
						return false; 
					}
					
					$(xmlDoc).find('doc').each(function(){
						var err_msg = '';
						var err_msg_1 = '';
						
						var items = $(this).find('items');
						
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							if(trim($(this).find('json').text()) == '[{}]') return false;
							
							rowsObj = $.parseJSON($(this).find('json').text());
							rowsObj.reverse();
							
							$( "#btn_excel" ).show();
							$( "#btn_udt" ).show();  
							 
							$.each(rowsObj, function(i){
	 							var owners = rowsObj[i].owner; 
	 							var command = rowsObj[i].command;
	 							err_msg = rowsObj[i].err_msg;
	 							err_msg_1 = rowsObj[i].err_msg_1;
	 							
	 							if(err_msg != '' && err_msg != undefined){ 
	 								cronChk = 'Y';
	 							}
	 							rowsObj[i].owner = cmd_owner;
							});    
						}
						
						if(cronChk == 'Y'){
							alert(err_msg_1);   
// 							alert('크론표현식 중 잘못된 설정이 있습니다.');  
							return false;
						}
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
						//컬럼 자동 조정 기능
						$('body').resizeAllColumns();
					}); 
					
					try{viewProgBar(false);}catch(e){}
					autoReload();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	//크론탭 데이터를 WS_CRONTAB_INFO에 수집된 데이터를 조회하여 표현. 2022.10.07 이상훈
	function cronTabList2(){
		try{viewProgBar(true);}catch(e){}
		$( "#btn_udt" ).show(); 
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=cronTabList2';
		 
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
							items.find('item').each(function(i){
								
								var cron_cd = $(this).find('CRON_CD').text();
								var system_gb = $(this).find('SYSTEM_GB').text();
								var host_name = $(this).find('HOST_NAME').text();
								var os = $(this).find('OS').text();
								var ip = $(this).find('IP').text();
								var owner = $(this).find('OWNER').text();
								var minutes = $(this).find('MINUTES').text();
								var hours = $(this).find('HOURS').text();
								var days = $(this).find('DAYS').text();
								var months = $(this).find('MONTHS').text();
								var dayOfWeek = $(this).find('DAYOFWEEK').text();
								var command = $(this).find('COMMAND').text(); 
								
								rowsObj.push({
									 'grid_idx':i
									,'row_num':i
									,'cron_cd':cron_cd
									,'system_gb':system_gb
									,'host_name':host_name
									,'OS':os
									,'IP':ip
									,'owner':owner
									,'minutes':minutes
									,'hours':hours
									,'days':days 
									,'months':months
									,'dayOfWeek':dayOfWeek
									,'command':command
								});
							});
						}
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
						//컬럼 자동 조정 기능
						$('body').resizeAllColumns();
					}); 
					
					try{viewProgBar(false);}catch(e){}
					autoReload();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function fn_crontab_edit() {
		 
		var f = document.f_s; 
		
		top.popCronTabView(f.s_c_cd.value, f.s_cmd_owner.value, f.host.value, f.port.value, f.os_gb.value, f.adm.value); 
	}
	
	/* 크론탭 사전 작업등록팝업 */
	function getcronTabList(){
		 
		var system_gb = '';
		var host_name = '';
		var os = '';
		var ip = '';
		var owner = '';
		var minutes = '';
		var hours = '';
		var days = '';
		var months = '';
		var dayOfWeek = '';
		var command = '';
		var job_grp = '';
		var job_id = '';
		var job_name = '';
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=cronTabList3&ss_group_cd=<%=SS_GROUP_CD%>';
		
		var xhr = new XHRHandler( url, f_2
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
								items.find('item').each(function(i){
									
								system_gb = $(this).find('SYSTEM_GB').text();
								host_name = $(this).find('HOST_NAME').text();
								os = $(this).find('OS').text();
								ip = $(this).find('IP').text();
								owner = $(this).find('OWNER').text();
								minutes = $(this).find('MINUTES').text();
								hours = $(this).find('HOURS').text();
								days = $(this).find('DAYS').text();
								months = $(this).find('MONTHS').text();
								dayOfWeek = $(this).find('DAYOFWEEK').text();
								command = $(this).find('COMMAND').text();
								
								var cyclic_i = ''; 
								   
								cyclic_i+="<select id='i_cyclic_yn"+i+"' name='cyclic_yn' class='cl_ins' ><%aGb = "Y,N".split(",");aGb_name = "Y (사용),N (미사용)".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb_name[i]+"</option>");}%></select>";  
								cyclic_i+="<select id='i_cyclic_start_gb"+i+"' name='cyclic_start_gb' class='cl_ins' ><%aGb = "E,S,F".split(",");aGb_name = "E (End-Time 기준),S (Start-Time 기준),F (시작시간 기준)".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb_name[i]+"</option>");}%></select>";
								
								//Ezra에서 지원하지 않은 크론식은 반복옵션 분 을 공백처리.
								if(hours != '*' || days != '*' || months != '*' || dayOfWeek != '*' || minutes.indexOf(',') != -1){
									cyclic_i+=", <input type='text' id='i_cyclic_min"+i+"' name='cyclic_min' maxlength=3 style='width:22px' class='cl_ins ime_disabled_num'> 분"; 	
								}else{
									cyclic_i+=", <input type='text' id='i_cyclic_min"+i+"' name='cyclic_min' maxlength=3 style='width:22px' class='cl_ins ime_disabled_num' value="+minutes+"> 분";
								}
								cyclic_i+=", <input type='text' id='i_cyclic_cnt"+i+"' name='cyclic_cnt' maxlength=4 style='width:35px' class='cl_ins ime_disabled_num' value='9999' > 회";  
								cyclic_i+=", <select id='i_cyclic_stop_ret"+i+"' name='cyclic_stop_ret' class='cl_ins' ><option value=''>--</option><%aGb = CommonUtil.getMessage("CYCLIC.STOP_RET").split(",");aGb_name = CommonUtil.getMessage("CYCLIC.STOP_RET_NAME").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb_name[i]+"</option>");}%></select>";
								
								//시작시간,시작제한시간 
								var sched_time = "<select id='sched_time_h"+i+"' name='sched_time_h' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='sched_time_m"+i+"' name='sched_time_m' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>";
								var sched_time_to = "<select id='sched_time_to_h"+i+"' name='sched_time_to_h' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='sched_time_to_m"+i+"' name='sched_time_to_m' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>";
								
								rowsObj.push({
									'grid_idx':i
									,'job_work':"<div class='gridInput_area' ><select id='i_job_work"+i+"' name='job_work' style='width:100%;' class='cl_ins' ><option value=''>--</option><%for(int i=0;i<wList.size();i++){out.print("<option value=" +wList.get(i).getC_cd()+">["+wList.get(i).getC_cd()+"] "+wList.get(i).getC_nm()+"</option>");}%></select></div>"  
									,'job_grp':"<div class='gridInput_area' ><input type='text'  id='i_job_grp"+i+"' name='job_grp' style='width:100%' class='cl_ins ime_disabled_u' value="+job_grp+" ></div>"   
									,'job_id':"<div class='gridInput_area' ><input type='text' id='i_job_id"+i+"' name='job_id' style='width:100%' class='cl_ins ime_disabled_u' value="+job_id+" ></div>"
									,'job_name':"<div class='gridInput_area' ><input type='text' id='i_job_name"+i+"' name='job_name' style='width:100%' value="+job_name+" ></div>"
									,'job_class':"<div class='gridInput_area' ><select id='i_job_class"+i+"' name='job_class' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.CLASS").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value="+aGb[i]+" >"+aGb[i]+"</option>");}%></select></div>"
									,'confirm':"<div class='gridInput_area' ><select id='i_confirm"+i+"' name='confirm' style='width:100%;' class='cl_ins' ><option value='N' >N</option><option value='Y' >Y</option></select></div>"
									,'job_gb':"<div class='gridInput_area' ><select id='i_job_gb"+i+"' name='job_gb' style='width:100%;' class='cl_ins' ><option value='01'>Command</option></select></div>"
									,'cmd_node':"<div class='gridInput_area' ><select id='i_cmd_node"+i+"' name='cmd_node' style='width:100%;' class='cl_ins' onchange=\'setSelectNodeOwner("+i+",this.value);\' ><option value=''>--</option><%for(int i=0;i<cmdNodeList.size();i++){out.print("<option value="+cmdNodeList.get(i).getC_cd()+" >"+cmdNodeList.get(i).getC_cd()+"</option>");}%></select></div>" 
									,'cmd_owner':"<div class='gridInput_area' ><select id='i_cmd_owner"+i+"' name='cmd_owner' style='width:100%;' class='cl_ins' ><option value=''>--</option></select></div>"
									,'cmd':"<div class='gridInput_area' ><input type='text' id='i_cmd"+i+"' name='cmd' style='width:100%' value='' ></div>" 
									,'cal_cd':"<div class='gridInput_area' ><select id='i_cal_cd"+i+"' name='cal_cd' style='width:100%;' class='cl_ins' ><option value=''>-- 선택 --</option><%for(int i=0;i<calList.size();i++){out.print("<option value="+calList.get(i).getC_cd()+" >["+calList.get(i).getC_cd()+"] "+calList.get(i).getC_nm()+"</option>");}%></select></div>"
									,'sched_ymd_nm':"<div class='gridInput_area' ><input type='text' id='i_sched_ymd"+i+"' name='sched_ymd' style='width:100%' value='' ></div>"
									,'sched_time':"<div class='gridInput_area' >"+sched_time+"</div>" 
									,'sched_time_to':"<div class='gridInput_area' >"+sched_time_to+"</div>" 
									,'cyclic_info':"<div class='gridInput_area' >"+cyclic_i+"</div>"
								});
							});
						} 
						gridObj_s.rows = rowsObj;
						setGridRows(gridObj_s); 
						
						items.find('item').each(function(j){
							host_name = $(this).find('HOST_NAME').text();
							owner = $(this).find('OWNER').text();
							minutes = $(this).find('MINUTES').text();
							hours = $(this).find('HOURS').text();
							days = $(this).find('DAYS').text();
							months = $(this).find('MONTHS').text();
							dayOfWeek = $(this).find('DAYOFWEEK').text();
							command = $(this).find('COMMAND').text();
							
							command = command.replace(/&lt;/gi, "<");
							command = command.replace(/&gt;/gi, ">");
							
							$('#i_cmd'+j).val(command);   
							setSelectedValue(document.getElementById('i_cyclic_start_gb'+j),'S');
							setSelectedValue(document.getElementById('i_cmd_node'+j),host_name); 
							setSelectNodeOwner(j,host_name);
							setSelectedValue(document.getElementById('i_cmd_owner'+j),owner);
							
							if(months.length == 1 && months != '*') months = '0'+months;
							if(days.length == 1 && days != '*') days = '0'+days;
							if(minutes.length == 1 && minutes != '*') minutes = '0'+minutes;
							if(hours.length == 1 && hours != '*') hours = '0'+hours;
							
							//일, 월, 요일 모두 '*' 일때
							if( days == '*' || months == '*' || dayOfWeek == '*'){
								//분, 시 모두 값이 존재 할 경우 시작시간 기본값 선택 후 반복옵션 'N' 처리.
								if( ( !isNaN(hours) && hours.length == 2 && ( 0 <= parseInt(hours,10) && parseInt(hours,10) < 24 ) ) 
										&& ( !isNaN(minutes) && minutes.length == 2 && ( 0 <= parseInt(minutes,10) && parseInt(minutes,10) < 60)) ) {
									setSelectedValue(document.getElementById('i_cyclic_yn'+j),"N");
									setSelectedValue(document.getElementById('i_cal_cd'+j),"ALLDAY"); 
									setSelectedValue(document.getElementById('sched_time_h'+j),hours);
									setSelectedValue(document.getElementById('sched_time_m'+j),minutes);
								//분이 '*' 이고 시간이 있을때 
								} else if ( minutes == '*' && ( !isNaN(hours) && hours.length == 2 && ( 0 <= parseInt(hours,10) && parseInt(hours,10) < 24 )) ) {
									setSelectedValue(document.getElementById('i_cyclic_yn'+j),"N");
									setSelectedValue(document.getElementById('i_cal_cd'+j),"ALLDAY"); 
									setSelectedValue(document.getElementById('sched_time_h'+j),hours);
									setSelectedValue(document.getElementById('sched_time_m'+j),"00");
									setSelectedValue(document.getElementById('sched_time_to_h'+j),hours);
									setSelectedValue(document.getElementById('sched_time_to_m'+j),"59");
								} 
								//분 */숫자, 시간 '*' 일때 
								else if(minutes.indexOf('*/') != -1 && hours == '*'){
									setSelectedValue(document.getElementById('i_cyclic_yn'+j),"Y");
									$('#i_cyclic_min'+j).val(minutes.substr(minutes.indexOf('/')+1));
								} 
								else{
									setSelectedValue(document.getElementById('i_cal_cd'+j),"");   
								}
							
							}
							//일, 월 모두 값이 있고 요일이 '*' 일때 특정일 set  
							if( days != '*' && months != '*' && dayOfWeek == '*'){ 
								
								var sched_ymd = <%=curYear%> + months + days; 
								$('#i_sched_ymd'+j).val(sched_ymd);
								setSelectedValue(document.getElementById('i_cal_cd'+j),'ETC'); 
								
								//시간, 분 모두 '*' 일때 
								if(minutes == '*' && hours == '*'){
									setSelectedValue(document.getElementById('i_cyclic_yn'+j),"Y");
									$('#i_cyclic_min'+j).val(1); 
								}
								//분 */숫자, 시간 '*' 일때 
								else if(minutes.indexOf('*/') != -1 && hours == '*'){
									setSelectedValue(document.getElementById('i_cyclic_yn'+j),"Y");
									$('#i_cyclic_min'+j).val(minutes.substr(minutes.indexOf('/')+1));
								} 
								//분, 시 모두 값이 존재 할 경우 시작시간 기본값 선택 후 반복옵션 'N' 처리.
								if( ( !isNaN(hours) && hours.length == 2 && ( 0 <= parseInt(hours,10) && parseInt(hours,10) < 24 ) ) 
										&& ( !isNaN(minutes) && minutes.length == 2 && ( 0 <= parseInt(minutes,10) && parseInt(minutes,10) < 60)) ) {
									setSelectedValue(document.getElementById('i_cyclic_yn'+j),"N");
									setSelectedValue(document.getElementById('i_cal_cd'+j),"ETC"); 
									setSelectedValue(document.getElementById('sched_time_h'+j),hours);
									setSelectedValue(document.getElementById('sched_time_m'+j),minutes);
								//분이 '*' 이고 시간이 있을때 
								} else if ( minutes == '*' && ( !isNaN(hours) && hours.length == 2 && ( 0 <= parseInt(hours,10) && parseInt(hours,10) < 24 )) ) {
									setSelectedValue(document.getElementById('i_cyclic_yn'+j),"Y");
									$('#i_cyclic_min'+j).val(1);
									setSelectedValue(document.getElementById('i_cal_cd'+j),"ETC");
									setSelectedValue(document.getElementById('sched_time_h'+j),hours);
									setSelectedValue(document.getElementById('sched_time_m'+j),"00");
									setSelectedValue(document.getElementById('sched_time_to_h'+j),hours);
									setSelectedValue(document.getElementById('sched_time_to_m'+j),"59");
								//시간이 '*' 이고 분이 있을때
								} else if ( hours == '*' && ( !isNaN(minutes) && minutes.length == 2 && ( 0 <= parseInt(minutes,10) && parseInt(minutes,10) < 24 )) ) {
									setSelectedValue(document.getElementById('i_cal_cd'+j),"ETC");
									setSelectedValue(document.getElementById('i_cyclic_yn'+j),"Y");
									$('#i_cyclic_min'+j).val(minutes);
								}
							}
						}); 
					});
				}
		, null );
		xhr.sendRequest();
	}
	/* 크론탭 사전 작업등록팝업 */
	
	/* 변경 화면에서 일괄 변경 적용 */  
	$( "#btn_udt_2" ).button().unbind('click').click(function(){
		changeList();	
	});
	
	/* 일괄 변경 적용 */
	function changeList(){
		var chgListValue = $("#list").val();
		var chgList = $("#select").val();
		
		if(chgListValue == ""){
			alert("변경하실 값을 입력바랍니다.");
			return;
		}
		for(var i=0; i<document.getElementsByName(chgList).length;i++){ 
			document.getElementsByName(chgList)[i].value = chgListValue;
		}
	}
	/* 일괄 변경 적용 */
	
	$("[name='select']").on('change', function(){
		if($("#select").val() == 'job_work'){
		}
	});
	
	var mNodeOwners = new Map();
	<%  
	for(int i=0;i<cmdNodeList.size();i++){
		String node = CommonUtil.isNull(cmdNodeList.get(i).getC_cd());
		out.println("mNodeOwners.put('"+node+"',[]);");
		String[] owners = CommonUtil.isNull(cmdNodeList.get(i).getC_etc_7()).split(",");
		for(int j=0;j<owners.length;j++){
			String owner = CommonUtil.isNull(owners[j]);
			if(!"".equals(owner)){
				out.println("mNodeOwners.get('"+node+"').push('"+owner+"');"); 
			}
		}
	}
	%>
	
	function setSelectNodeOwner(idx,node){
		
		var ss_user_cd 	= '<%=SS_USER_CD%>';
		var ss_user_gb 	= '<%=SS_USER_GB%>';
		
		// 관리자의 실행계정은 기존 로직으로 해야 정상 노출됨 (2021.10.11 강명준)
		if ( ss_user_gb == "99" ) {
			
			var id = 'i_cmd_owner'+idx;
			var org_v = $('#'+id).data('org_v');
			var aHtml = [];
			aHtml.push("<option value=''>--</option>");
			
			if(node !=''){
				var owners = mNodeOwners.get(node);
				for(var i=0;owners!=null && i<owners.length;i++){
					aHtml.push("<option value='"+owners[i]+"'>"+owners[i]+"</option>");
				}
			}
			
			$('#'+id).html(aHtml.join(''));
			
			if(node !='' && org_v !=null && org_v != '') setSelectedValue(document.getElementById(id),org_v);
			
		} else {
			
			var url = '<%=sContextPath %>/common.do?c=cData&itemGb=cmdOwnerList&user_cd='+ss_user_cd+'&node='+node;  
	 		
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
							if(items.attr('cnt')=='0'){
							}else{
								var arr_owner = [];
								
								items.find('item').each(function(i){
									
									var owners = $(this).find('OWNER').text();
									arr_owner.push(owners); 
								});
								var id = ''; 
								if(idx=='i') id = 'i_cmd_owner';
								else id = 'cmd_owner'+idx;
								
								var org_v = $('#'+id).data('org_v'); 
								var aHtml = [];
								aHtml.push("<option value=''>--</option>");
								  
								if(node !=''){ 
									for(var i=0;arr_owner!=null && i<arr_owner.length;i++){
										aHtml.push("<option value='"+arr_owner[i]+"'>"+arr_owner[i]+"</option>");
									}
								}
								
								$('#'+id).html(aHtml.join(''));  
								
								if(node !='' && org_v !=null && org_v != '') setSelectedValue(document.getElementById(id),org_v);
							}
						});
					}
			, null );
			
			xhr.sendRequest();
		}
	} 
	
</script>

