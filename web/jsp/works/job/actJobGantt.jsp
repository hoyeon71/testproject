<%@page import="java.awt.Color"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	
	String aGb[] = null;
	
	String auto_reload = CommonUtil.isNull(paramMap.get("auto_reload"));
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"),curOrderYmd);
	String t_order_ymd = CommonUtil.isNull(paramMap.get("t_order_ymd"));
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	
	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	
	String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
	
	CommonBean wBean = null;
	List<CommonBean> wBeanList = null;
	if(!"".equals(s_job_work)) wBean = CommonUtil.getCustomCodeDetail("JOB_WORK",s_job_work);
	else wBeanList = CommonUtil.getCustomCodeList("JOB_WORK","");
	
	String s_cmd_node_opt = CommonUtil.isNull(paramMap.get("s_cmd_node_opt"));
	String s_job_grp_opt = CommonUtil.isNull(paramMap.get("s_job_grp_opt"));
	
	String cmdNodeOpt = "<option value=''>:: 서버전체 ::</option>";
	String jobGrpOpt = "<option value=''>:: 그룹전체 ::</option>";
	
	if(!"".equals(s_cmd_node_opt)){
		String aTmp[] = s_cmd_node_opt.split(",");
		for(int i=0;i<aTmp.length;i++){
			cmdNodeOpt+="<option value='"+aTmp[i]+"'>"+aTmp[i]+"</option>";
		}
	}
	if(!"".equals(s_job_grp_opt)){
		String aTmp[] = s_job_grp_opt.split(",");
		for(int i=0;i<aTmp.length;i++){
			jobGrpOpt+="<option value='"+aTmp[i]+"'>"+aTmp[i]+"</option>";
		}
	}
	
	/*시스템구분 목록*/
	List<CommonBean> systemMenuList = (List)request.getAttribute("systemMenuList");
	String s_svr_grp_nm = "";
	String system_gb_nm_array = "";
	String system_gb_id_array = ""; 		
	for(int i = 0; systemMenuList != null & i < systemMenuList.size(); i++) {
		CommonBean systemMenuBean = systemMenuList.get(i);
		
		String system_gb_nm 	= CommonUtil.isNull(systemMenuBean.getSystem_gb_nm());
		String system_gb_id		= CommonUtil.isNull(systemMenuBean.getSystem_gb_id());
		String use_yn			= CommonUtil.isNull(systemMenuBean.getUse_yn());
		
		if( "Y".equals(use_yn)){
			if(!system_gb_nm_array.equals("")) system_gb_nm_array += ","; 
			system_gb_nm_array += system_gb_nm;
			if(!system_gb_id_array.equals("")) system_gb_id_array += ","; 
			system_gb_id_array += system_gb_id;
		}
		
		if(s_svr_grp.equals(system_gb_id)){
			s_svr_grp_nm = system_gb_nm;
		}
	}
	
	String[] sGN = system_gb_nm_array.split(",");
	String[] aGrp = system_gb_id_array.split(",");  // (servlet.xml → DB)
%>

<style>

<%
	aGb = CommonUtil.getMessage("JOB.STATUS.GB.TO").split(",");
	for(int i=0;i<aGb.length;i++){
		String taskColor = CommonUtil.getMessage("JOB.STATUS.GB."+aGb[i]+".COLOR");
		java.awt.Color color = java.awt.Color.decode(taskColor);
		String sColor = color.getRed()+","+color.getGreen()+","+color.getBlue();
		out.println(".task_class"+aGb[i]+" {border:1px solid "+taskColor+";background:rgba("+sColor+",0.5);}");
		//out.println(".task_class"+aGb[i]+" .gantt_task_progress{background:rgba("+sColor+",1.0);}");
	}
%>

.baseline {
			position: absolute;
			border-radius: 1px;
			margin-top: -8px;
			height: 5px;
			background: #ffd180;
		}
		
.deadline {
			position: absolute;
			border-radius: 12px;
			border: 2px solid #DE4F4F;
			-moz-box-sizing: border-box;
			box-sizing: border-box;

			width: 22px;
			height: 22px;
			margin-left: -11px;
			margin-top: 4px;
			z-index: 1;
			background: url("<%=sContextPath %>/imgs/icon_s/deadline_icon.png") center no-repeat;
		}

.overdue-indicator {
			width: 24px;
			margin-top: 5px;
			height: 24px;
			-moz-box-sizing: border-box;
			box-sizing: border-box;
			border-radius: 17px;
			color: white;
			background: #DE4F4F;
			line-height: 25px;
			text-align: center;
			font-size: 24px;
		}
		
/* move task lines upper */
		.gantt_task_line, .gantt_line_wrapper {
			margin-top: -3px;
		}

		.gantt_side_content {
			margin-bottom: 7px;
		}
		.gantt_task_link .gantt_link_arrow {
			margin-top: -6px
		}

		.gantt_side_content.gantt_right {
			bottom: 0;
		}		
</style>
<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_job_kind' name='s_job_kind' value='<%=s_job_kind %>' />
					<input type='hidden' id='s_svr_grp' name='s_svr_grp' value='<%=s_svr_grp %>' />
					<input type='hidden' id='s_job_work' name='s_job_work' value='<%=s_job_work %>' />
					
					<input type='hidden' id='s_cmd_node_opt' name='s_cmd_node_opt' value='<%=s_cmd_node_opt %>' />
					<input type='hidden' id='s_job_grp_opt' name='s_job_grp_opt' value='<%=s_job_grp_opt %>' />
					
					<ul id='ly_searchMenu_r' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_r' style='width:290px;text-align:center;' >
							<div style='padding-bottom:2px;'>Auto Reload (Sec,<span id='ly_reload_time'></span>)</div>
							<div class='cl_radio' >
								<input type='radio' name='auto_reload' id='auto_reload_a' value='' checked /><label for='auto_reload_a'>Stop</label>
								<%
									aGb = "5,10,20,30,60,90".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='auto_reload' id='auto_reload_"+i+"' value='"+aGb[i]+"' "+( (auto_reload.equals(aGb[i]))?" checked ":"" )+" /><label for='auto_reload_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
							</div>
						</li>
					</ul>
					
					<div  id='ly_title' class='title_area' >
						<%if(wBean==null){ %>
							<%if("M".equals(s_job_class)){ %>
<%-- 							[<%=CommonUtil.getMessage("SVR.SYS.GB."+s_svr_grp+"")  %>] <%=CommonUtil.getMessage("JOB.MAIN.NM") %> --%>
							[<%=s_svr_grp_nm %>] <%=CommonUtil.getMessage("JOB.MAIN.NM") %>
							<%} %>
						<%}else{ %>
<%-- 							[<%=CommonUtil.getMessage("SVR.SYS.GB."+s_svr_grp+"")  %>] <%=wBean.getC_nm() %> --%>
							[<%=s_svr_grp_nm %>] <%=wBean.getC_nm() %>
						<%} %>
					</div>
				</form>	
				
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_gantt_wrap' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<div id='hid_inputs' style='display:none;'></div>
				
				<div id="ly_gantt" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div style='padding-top:5px;float:left;'>
						Server Status <span style='color:red;'>[ ]</span> : 에러
					</div>
				</div>
			</h4>
		</td>
	</tr>
</table>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<!-- li id='contextMenu_01_04' ><a href="#">작업정보/편집</a></li-->
	<li id='contextMenu_01_04' ><a href="#">작업정보</a></li>
	<li id='contextMenu_01_05' ><a href="#">작업 [Log]</a></li>
	<li id='contextMenu_01_07' ><a href="#">작업 [Sysout]</a></li>
	<li id='contextMenu_01_06' ><a href="#">작업 [History]</a></li>
	
</ul>

<script>
	
	var v_auto_reload = null;
	function autoReload(){
		if(v_auto_reload!=null){
			clearTimeout(v_auto_reload);
			v_auto_reload = null;
		}
		var sec = $("[name='auto_reload']:checked").val();
		if(sec!=null && sec!=''){
			v_auto_reload = setTimeout(function(){
				$('#ly_reload_time').html((new Date()).format('yyyy/MM/dd HH:mm:ss'));
				getActJobList();
			},parseInt(sec,10)*1000);
			
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-pause'} ).button('refresh');
		}else{
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-play'} ).button('refresh');
			
		}
	}
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		
		var icons = null;
		
		/* 그래프전환버튼 */
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_map' title='Map' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		/* 그래프전환버튼 */
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_r' title='Auto Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='hour_s'><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>";
		icons += "<select id='hour_e'><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		$('#hour_s').val('<%=new_day_h %>');
<%-- 		$('#hour_e').val('<%=new_day_h %>'); --%>
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_class' name='s_job_class' ><option value=''>::등급::</option><option value='M'><%=CommonUtil.getMessage("JOB.MAIN.NM") %></option>";
		<%if( CommonUtil.toArrayList(CommonUtil.getMessage("CUSTOM.CODE.GB").split(",")).contains("JOB_MAIN_01") ){ %>
		icons += "<option value='M_01'><%=CommonUtil.getMessage("JOB.MAIN_01.NM") %></option>";
		<%} %>
		<%if( CommonUtil.toArrayList(CommonUtil.getMessage("CUSTOM.CODE.GB").split(",")).contains("JOB_MAIN_02") ){ %>
		icons += "<option value='M_02'><%=CommonUtil.getMessage("JOB.MAIN_02.NM") %></option>";
		<%} %>
		<%
		aGb = CommonUtil.getMessage("JOB.CLASS").split(",");
		for(int i=0;i<aGb.length;i++){
		%>	
			icons += "<option value='<%=aGb[i] %>'><%=aGb[i] %></option>";
		<%}%>
		icons += "</select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		setSelectedValue(document.getElementById('s_job_class'),'<%=s_job_class %>');
		<%
		if(wBean==null){
			out.println("$('#s_job_class option[value!=\""+s_job_class+"\"]').remove();");
		}
		%>
		
		icons = "<div style='float:right;padding-right:3px;'>";
		//icons += "그룹 : <input type='text' id='s_job_grp' name='s_job_grp' class='ime_disabled_u' style='width:100px;' />";
		icons += "<select id='s_job_grp' name='s_job_grp' style='width:100px;' ><%=jobGrpOpt %></select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		//$('#s_job_grp').val('<%=s_job_grp%>');
		setSelectedValue(document.getElementById('s_job_grp'),'<%=s_job_grp %>');
		
		//$("#s_job_grp").unbind('change').change(function() {
		//	getActJobList();
		//});
		
		icons = "<div style='float:right;padding-right:3px;'>";
		//icons += "서버 : <input type='text' id='s_cmd_node' name='s_cmd_node' style='width:100px;' />";
		icons += "<select id='s_cmd_node' name='s_cmd_node' style='width:100px;' ><%=cmdNodeOpt %></select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		//$('#s_cmd_node').val('<%=s_cmd_node%>');
		setSelectedValue(document.getElementById('s_cmd_node'),'<%=s_cmd_node %>');
		
		//$("#s_cmd_node").unbind('change').change(function() {
		//	getActJobList();
		//});
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "비교 : <input type='text' id='t_order_ymd' name='t_order_ymd' style='width:60px;' value='<%=t_order_ymd %>'  />"
		icons += "</div>";
		$('#ly_title').append(icons);

		$("#t_order_ymd").addClass("ime_disabled").keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;});
		$("#t_order_ymd").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','<%=CommonUtil.getDateAddYMD(curOrderYmd,0,0,-1) %>');
		});
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "기준일 : <input type='text' id='s_order_ymd' name='s_order_ymd' style='width:60px;' value='<%=s_order_ymd %>'  />"
		icons += "</div>";
		$('#ly_title').append(icons);
		
		$("#s_order_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','<%=curOrderYmd %>');
		});
		
		setDpCalOrderYmds('<%=sContextPath %>','s_order_ymd','<%=s_job_kind %>','<%=s_svr_grp %>','<%=s_job_work %>','N');
		setDpCalOrderYmds('<%=sContextPath %>','t_order_ymd','<%=s_job_kind %>','<%=s_svr_grp %>','<%=s_job_work %>','N');
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getActJobList();
		});
		
		$("[name='auto_reload']").on('change', function(){
			autoReload();
		});
		$('#icon_searchMenu_r').button({icons:{primary:'ui-icon-play'},text:false}).click(function(e){
			$( "#ly_searchMenu_r" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		/* 그래프 전환 버튼 */
		$('#icon_map').button({icons:{primary:'ui-icon-list'},text:false}).click(function(e){
			goList();
		});
		/* 그래프 전환 버튼 */
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		initGantt();
		getActJobList();
		
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	/* 표 전환 작업 */
	function goList(){
		var f_s = document.f_s;
		f_s.target = "_self";
		
		f_s.action = "<%=sContextPath %>/works.do?c=c1401"; 
		f_s.submit();
	}
	/* 표 전환 작업 */
	
	function initGantt(){
		gantt.config.readonly = true;
		gantt.config.grid_width = 600;
		gantt.config.columns=[
			{name: "overdue", label: "", width: 38, template: function (obj){
				if (obj.end_date!=null && obj.deadline!=null) {
					if (obj.end_date > obj.deadline) {
						return '<div class="overdue-indicator">!</div>';
					}
				}
				return '<div></div>';
			}}
			,{name:"desc",       label:"Group / Job",  tree:true, width:"*" }
			,{name:"time_time",       label:"Elapsed / Avg(RTO) / Per",  width:"160", align:'center' }
			,{name:"job_status_nm_c",       label:"Status",  width:"100", align:'center' }
		];
		gantt.config.scale_unit = "day";
		gantt.config.date_scale = "%Y/%m/%d";
		gantt.config.subscales = [
			{unit:"hour", step:1, date:"%H"}
		];
		gantt.config.duration_unit = "minute";
		gantt.config.scale_height = 50;
		gantt.config.task_height = 23;
		
		gantt.templates.task_class=function(start,end,task){
			if(task.job_status_to!=''){
				return "task_class"+task.job_status_to;
			}
			return "";
		};
		
		gantt.addTaskLayer(function draw_deadline(task) {
			if (task.deadline) {
				var el = document.createElement('div');
				el.className = 'deadline';
				var sizes = gantt.getTaskPosition(task, task.deadline);

				el.style.left = sizes.left + 'px';
				el.style.top = sizes.top + 'px';
				el.title = task.deadline.format('yyyy/MM/dd HH:mm:ss');
				
				return el;
			}
			return false;
		});
		gantt.addTaskLayer(function draw_planned(task) {
			if (task.planned_start && task.planned_end) {
				var sizes = gantt.getTaskPosition(task, task.planned_start, task.planned_end);
				var el = document.createElement('div');
				el.className = 'baseline';
				el.style.left = sizes.left + 'px';
				el.style.width = sizes.width + 'px';
				el.style.top = sizes.top + gantt.config.task_height  + 13 + 'px';
				
				if(sizes.width<2) el.style.width = '2px';
					
				return el;
			}
			return false;
		});
		
		
		gantt.attachEvent("onContextMenu", function(taskId, linkId, e){
			e.preventDefault();
			
			$('#f_tmp',top.document).empty();
			
			if(taskId != null){
				var task = gantt.getTask(taskId);
				
				var job_id = task.job_id;
				if(job_id == null) return false;
				
				var order_ymd = task.order_ymd;
				
				var ver_seq = task.ver_seq;
				var run_cnt = task.run_cnt;
				var job_gb = task.job_gb;
				
				var cmd_node = task.cmd_node;
				
				$('#contextMenu_01_04').removeClass('ui-state-disabled').unbind('click').click(function(){
					$('#f_tmp',top.document).empty();
					$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd'  />");
					$('#f_tmp',top.document).append("<input type='hidden' id='job_id' name='job_id'  />");
					
					$('#s_order_ymd',top.document).val(order_ymd);
					$('#job_id',top.document).val(job_id);
					
					$('#f_tmp',top.document).append("<input type='hidden' id='s_job_kind' name='s_job_kind' />");
					$('#s_job_kind',top.document).val('<%=s_job_kind %>');
					top.popActJobS();
				});
				
				$('#contextMenu_01_05').removeClass('ui-state-disabled').unbind('click').click(function(){
					top.popActJobLog(order_ymd,job_id);
				});
				$('#contextMenu_01_06').removeClass('ui-state-disabled').unbind('click').click(function(){
					top.popActJobHis(job_id);
				});
				$('#contextMenu_01_07').removeClass('ui-state-disabled').unbind('click').click(function(){
					top.popActJobSysout(order_ymd,job_id,run_cnt,job_gb,cmd_node);
				});
				
				$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
			}
		});

		
		gantt.init("ly_gantt");
		$(window).unbind('resizestop',resizeGantt).bind('resizestop',resizeGantt);
		resizeGantt.call();
	}
	var resizeGantt = function(){
		$('#ly_gantt').width(0).height(0).hide();
		setTimeout(function(){
			try{
				$('#ly_gantt').width($('#ly_gantt_wrap').width()).height($('#ly_gantt_wrap').height()).show();
				gantt.render();
				
			}catch(e){}
		}, 450);
	};
	
	
	var ganttStartDate = null;
	var ganttEndDate = null;
	
	var mWork = new Map();
	
	var aCmdNode = [];
	var aJobGrp = [];
	function getActJobList(){
		aCmdNode.length=0;
		aJobGrp.length=0;
		
		if($('#t_order_ymd').val()!=''){
			if(parseInt($('#t_order_ymd').val(),10)>=parseInt($('#s_order_ymd').val(),10) ){
				alert('비교일은 기준일보다 과거일자로 설정해야합니다.');
				return;
			}
		}
		
		mWork.clear();
		
		ganttStartDate = toDateObj($('#s_order_ymd').val());
		ganttEndDate = toDateObj($('#s_order_ymd').val());
		var hour_s = parseInt($('#hour_s').val(),10);
		var hour_e = parseInt($('#hour_e').val(),10);
		
		ganttStartDate.setHours(hour_s);ganttStartDate.setMinutes(0);
		ganttEndDate.setHours(hour_e);ganttEndDate.setMinutes(59);
		
		if(hour_s>=hour_e) ganttEndDate.setDate(ganttEndDate.getDate()+1);
		
		gantt.config.start_date = ganttStartDate;
		gantt.config.end_date = ganttEndDate;
		
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobList&s_del_yn=N&lk_sort_yn=Y';
		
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
							var job_work = rowsObj[idx].job_work;
							var job_id = rowsObj[idx].job_id;
							
							if(!mWork.containsKey(job_work)) mWork.put(job_work,new Map());
							mWork.get(job_work).put(job_id,rowsObj[idx]);
							
							var cmd_node = rowsObj[idx].cmd_node;
							var job_grp = rowsObj[idx].job_grp;
							if(aCmdNode.indexOf(cmd_node)<0) aCmdNode.push(cmd_node);
							if(aJobGrp.indexOf(job_grp)<0) aJobGrp.push(job_grp);
						});
						
						var sOpt = "";
						var sOpt_s = "";
						if($('#s_cmd_node option').length<2){
							sOpt = "<option value=''>:: 서버전체 ::</option>";
							sOpt_s = '';
							
							setArrSort(aCmdNode);
							for(var i=0;i<aCmdNode.length;i++){
								sOpt += "<option value='"+aCmdNode[i]+"'>"+aCmdNode[i]+"</option>";
								
								if(sOpt_s!='') sOpt_s+=',';
								sOpt_s+=aCmdNode[i];
							}
							$('#s_cmd_node').html(sOpt);
							$('#s_cmd_node_opt').val(sOpt_s);
						}
						if($('#s_job_grp option').length<2){
							sOpt = "<option value=''>:: 그룹전체 ::</option>";
							sOpt_s = '';
							
							setArrSort(aJobGrp);
							for(var i=0;i<aJobGrp.length;i++){
								sOpt += "<option value='"+aJobGrp[i]+"'>"+aJobGrp[i]+"</option>";
								
								if(sOpt_s!='') sOpt_s+=',';
								sOpt_s+=aJobGrp[i];
							}
							$('#s_job_grp').html(sOpt);
							$('#s_job_grp_opt').val(sOpt_s);
						}
						
					});
					
					if($('#t_order_ymd').val()!=''){
						getActJobList_1();
					}else{
						getActJobLkList();
					}
					
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getActJobList_1(){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobList&s_del_yn=N&s_order_ymd='+$('#t_order_ymd').val();
		
		$('#s_order_ymd').prop('disabled',true);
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
							var job_work = rowsObj[idx].job_work;
							var job_id = rowsObj[idx].job_id;
							var start_date = getOnlyNum(rowsObj[idx].start_date);
							var end_date = getOnlyNum(rowsObj[idx].end_date);
							
							var planned_start = null;
							var planned_end = null;
							if(start_date!='' && end_date!=''){
								var odate = $('#s_order_ymd').val();
								var tdate = $('#t_order_ymd').val();
								
								var diff = getDiffDate(tdate,start_date.substring(0,8));
								if(diff==0) start_date = odate+start_date.substring(8);
								else start_date = getDateAddYMD(odate,0,0,diff)+start_date.substring(8);
								
								diff = getDiffDate(tdate,end_date.substring(0,8));
								if(diff==0) end_date = odate+end_date.substring(8);
								else end_date = getDateAddYMD(odate,0,0,diff)+end_date.substring(8);
								
								planned_start = toDateObj(start_date);
								planned_end = toDateObj(end_date);
							}
							
							if(mWork.containsKey(job_work) && mWork.get(job_work).containsKey(job_id)){
								mWork.get(job_work).get(job_id).planned_start = planned_start;
								mWork.get(job_work).get(job_id).planned_end = planned_end;
							}
							
						});
						
					});
					
					getActJobLkList();
				}
		, null );
		$('#s_order_ymd').prop('disabled',false);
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
						
						var ganttObjs = [];
						var links = [];
						
						<%if(!"NORMAL".equals(s_job_kind)){ %>
						$.each(rowsObj,function(idx,data){
							var job_id = rowsObj[idx].job_id;
							var in_job_id = rowsObj[idx].in_job_id;
							
							links.push({ id:idx, source:in_job_id, target:job_id, type:"1"});
						});
						<%}%>
						
						var works = mWork.keys();
						for(var n=0;n<works.length;n++){
							var mJob = mWork.get(works[n]);
							var jobs = mJob.keys();
							
							var mNode = new Map();
							
							for(var i=0;i<jobs.length;i++){
								var jobObj = mJob.get(jobs[i]);
								
								var job_work = jobObj.job_work;
								var job_work_nm = jobObj.job_work_nm;
								
								var order_ymd = jobObj.order_ymd;
								var job_id = jobObj.job_id;
								var job_grp = jobObj.job_grp;
								var cmd_node = jobObj.cmd_node;
								
								var node_grp = cmd_node+job_grp;
								
								var ver_seq = jobObj.ver_seq;
								var run_cnt = jobObj.run_cnt;
								var job_gb = jobObj.job_gb;
								
								var job_nm = jobObj.job_nm;
								
								var job_status = jobObj.job_status;
								var job_status_to = jobObj.job_status_to;
								var job_status_nm_c = jobObj.job_status_nm_c;
								
								var start_date = getOnlyNum(jobObj.start_date);
								var expect_date = getOnlyNum(jobObj.expect_date);
								var end_date = getOnlyNum(jobObj.end_date);
								var deadline_date = getOnlyNum(jobObj.deadline_date);
								
								var planned_start = jobObj.planned_start;
								var planned_end = jobObj.planned_end;
								
								var elapsed_time = jobObj.elapsed_time;
								var elapsed_time_sec = jobObj.elapsed_time_sec;
								var avg_sec_nm = jobObj.avg_sec_nm;
								var avg_sec = jobObj.avg_sec;
								
								var oDateStart = null;
								var oDateEnd = null;
								var oDateCurEnd = null;
								var oDateDeadLine = null;
								if(start_date != '' ) oDateStart = toDateObj(start_date);
								else if(expect_date != '' ) oDateStart = toDateObj(expect_date);
								else{
									oDateStart = new Date(ganttEndDate.getTime());
									oDateStart.setHours(oDateStart.getHours());
								}
								
								oDateEnd = new Date(oDateStart.getTime());
								if(avg_sec != '' ) oDateEnd.setSeconds(oDateEnd.getSeconds()+parseInt(avg_sec,10));
								
								if(end_date != '' ){
									oDateCurEnd = toDateObj(end_date);
								}else if(start_date != '' ) oDateCurEnd = new Date();
								if(oDateCurEnd!=null && oDateCurEnd>oDateEnd) oDateEnd = new Date(oDateCurEnd.getTime());
								
								if(oDateStart<ganttStartDate || oDateStart>ganttEndDate) return true;
								
								if(deadline_date!='') oDateDeadLine = toDateObj(deadline_date);
								
								var progress = 0.0;
								if(oDateCurEnd != null){
									progress = (oDateCurEnd.getTime()-oDateStart.getTime())/(oDateEnd.getTime()-oDateStart.getTime());
									
								}
								
								var time_time = '';
								time_time = (elapsed_time!='')? elapsed_time:'--';
								if(avg_sec!='' && avg_sec!='' 
										&& parseInt(elapsed_time_sec,10)>parseInt(avg_sec,10)){
									time_time = "<span style='color:red;'>"+time_time+"</span>";
								}
								if(start_date!=''){
									time_time = "<span title='"+toDateFormat(start_date,'yyyy/MM/dd HH:mm:ss')+" ~ "+toDateFormat(end_date,'yyyy/MM/dd HH:mm:ss')+"'>"+time_time+"</span>";
								}
									
								time_time += ' / ';
								time_time += (avg_sec_nm!='')? avg_sec_nm:'--';
								
								if(elapsed_time_sec!='' && avg_sec !=''){
									var perTime = 0;
									if(parseInt(avg_sec,10)>0){
										perTime = Math.floor((parseInt(elapsed_time_sec,10)/parseInt(avg_sec,10))*100);
									}else{
										if(parseInt(elapsed_time_sec,10)>0){
											perTime = Math.floor((parseInt(elapsed_time_sec,10)/1)*100);
										}else{
											perTime = 100;
										}
										
									}
										
									if(perTime>100){
										time_time += " / <span style='color:red;' title='"+perTime+"%'>"+perTime+"%</span>";
									}else{
										time_time += " / "+perTime+"%";
									}
									
								//}else if(elapsed_time_sec==''){
								//	time_time += " / "+0+"%";
								}else{
									//time_time += " / "+100+"%";
									time_time += " / --%";
								}
								
								var ganttObj = {
									"id":job_id
									,"text":''
									,"start_date":oDateStart
									,"end_date":oDateEnd
									,"deadline":oDateDeadLine
									,"planned_start":planned_start
									,"planned_end":planned_end
									,"progress":progress
									,"parent":'_p'+node_grp
									
									,"desc":"<span title='["+job_id+"] "+job_nm+"'>["+job_id+"] "+job_nm+"</span>"
									,"time_time":time_time
									,"cur_end_date":oDateCurEnd
									,"order_ymd":order_ymd
									,"job_id":job_id
									,"job_grp":job_grp
									,"cmd_node":cmd_node
									,"ver_seq":ver_seq
									,"run_cnt":run_cnt
									,"job_gb":job_gb
									,"job_status":job_status
									,"job_status_to":job_status_to
									,"job_status_nm_c":job_status_nm_c
									
								};
								ganttObjs.push(ganttObj);
								
								//node
								if(!mNode.containsKey(node_grp)) mNode.put(node_grp,{
									"open":true
									,"id":'_p'+node_grp
									,"text":''
									,"start_date":null
									,"end_date":null
									,"deadline":null
									,"planned_start":null
									,"planned_end":null
									,"progress":0.0
									
									,"desc":"<span title='["+cmd_node+"] "+job_grp+"'>["+cmd_node+"] "+job_grp+"</span>"
									,"time_time":''
									,"cur_end_date":null
									,"job_status_to":''
									,"job_status_nm_c":""
									,"job_tot":0
									,"job_err":0
									,"job_end":0
									
									,"parent":"_w"+job_work
								});
								var jObj = mNode.get(node_grp);
								if(jObj.start_date==null){
									jObj.start_date = new Date(oDateStart.getTime());
								}else{
									if(jObj.start_date>oDateStart) jObj.start_date = new Date(oDateStart.getTime());
								}
								if(jObj.end_date==null){
									jObj.end_date = new Date(oDateEnd.getTime());
								}else{
									if(jObj.end_date<oDateEnd) jObj.end_date = new Date(oDateEnd.getTime());
								}
								if(jObj.cur_end_date==null){
									if(oDateCurEnd!=null) jObj.cur_end_date = new Date(oDateCurEnd.getTime());
								}else if(oDateCurEnd!=null){
									if(jObj.cur_end_date<oDateCurEnd) jObj.cur_end_date = new Date(oDateCurEnd.getTime());
								}
								
								if(jObj.planned_start==null && planned_start!=null){
									jObj.planned_start = planned_start;
								}else if(jObj.planned_start!=null && planned_start!=null){
									if(jObj.planned_start>planned_start) jObj.planned_start = planned_start;
								}
								if(jObj.planned_end==null && planned_end!=null){
									jObj.planned_end = planned_end;
								}else if(jObj.planned_end!=null && planned_end!=null){
									if(jObj.planned_end<planned_end) jObj.planned_end = planned_end;
								}
								
								jObj.job_tot++;
								if(job_status=='03' || job_status=='04') jObj.job_end++;
								if(job_status=='03') jObj.job_err++;
							}
							
							var workObj = {
									"open":true
									,"id":"_w"+job_work
									,"text":''
									,"start_date":null
									,"end_date":null
									,"deadline":null
									,"planned_start":null
									,"planned_end":null
									,"progress":0.0
									
									,"desc":"<span title='"+job_work_nm+"'>"+job_work_nm+"</span>"
									,"time_time":''
									,"cur_end_date":null
									,"job_status_to":''
									,"job_status_nm_c":""
									,"job_tot":0
									,"job_err":0
									,"job_end":0
							};
							
							keys = mNode.keys();
							for(var i=0;i<keys.length;i++){
								var jObj = mNode.get(keys[i]);
								
								jObj.job_status_nm_c = jObj.job_end+" / "+jObj.job_tot+" <span style='color:red;'>[ "+jObj.job_err+" ]</span>";
								
								if(jObj.cur_end_date!=null){
									jObj.progress = (jObj.cur_end_date.getTime()-jObj.start_date.getTime())/(jObj.end_date.getTime()-jObj.start_date.getTime());
									
									jObj.time_time = getTimeFormat( Math.floor((jObj.cur_end_date.getTime()-jObj.start_date.getTime())/1000) );
									
									if(jObj.job_end==jObj.job_tot){
										jObj.time_time = "<span title='"+jObj.start_date.format('yyyy/MM/dd HH:mm:ss')+" ~ "+jObj.end_date.format('yyyy/MM/dd HH:mm:ss')+"'>"+jObj.time_time+"</span>";
									}else{
										jObj.time_time = "<span title='"+jObj.start_date.format('yyyy/MM/dd HH:mm:ss')+" ~ '>"+jObj.time_time+"</span>";
									}
									
								}
								
								ganttObjs.push(jObj);
								
								//work
								if(workObj.start_date==null){
									workObj.start_date = jObj.start_date;
								}else{
									if(workObj.start_date>jObj.start_date) workObj.start_date = jObj.start_date;
								}
								if(workObj.end_date==null){
									workObj.end_date = jObj.end_date;
								}else{
									if(workObj.end_date<jObj.end_date) workObj.end_date = jObj.end_date;
								}
								if(workObj.cur_end_date==null){
									if(jObj.cur_end_date!=null) workObj.cur_end_date = jObj.cur_end_date;
								}else if(jObj.cur_end_date!=null){
									if(workObj.cur_end_date<jObj.cur_end_date) workObj.cur_end_date = jObj.cur_end_date;
								}
								
								if(workObj.planned_start==null && jObj.planned_start!=null){
									workObj.planned_start = jObj.planned_start;
								}else if(workObj.planned_start!=null && jObj.planned_start!=null){
									if(workObj.planned_start>jObj.planned_start) workObj.planned_start = jObj.planned_start;
								}
								if(workObj.planned_end==null && jObj.planned_end!=null){
									workObj.planned_end = jObj.planned_end;
								}else if(workObj.planned_end!=null && jObj.planned_end!=null){
									if(workObj.planned_end<jObj.planned_end) workObj.planned_end = jObj.planned_end;
								}
								
								workObj.job_tot+=jObj.job_tot;
								workObj.job_end+=jObj.job_end;
								workObj.job_err+=jObj.job_err;
							}
							
							workObj.job_status_nm_c = workObj.job_end+" / "+workObj.job_tot+" <span style='color:red;'>[ "+workObj.job_err+" ]</span>";
							
							if(workObj.cur_end_date!=null){
								
								workObj.progress = (workObj.cur_end_date.getTime()-workObj.start_date.getTime())/(workObj.end_date.getTime()-workObj.start_date.getTime());
								
								var elpSec = Math.floor((workObj.cur_end_date.getTime()-workObj.start_date.getTime())/1000);
								workObj.time_time = getTimeFormat( elpSec );
								
								if(workObj.job_end==workObj.job_tot){
									workObj.time_time = "<span title='"+workObj.start_date.format('yyyy/MM/dd HH:mm:ss')+" ~ "+workObj.end_date.format('yyyy/MM/dd HH:mm:ss')+"'>"+workObj.time_time+"</span>";
								}else{
									workObj.time_time = "<span title='"+workObj.start_date.format('yyyy/MM/dd HH:mm:ss')+" ~ '>"+workObj.time_time+"</span>";
								}
								
								var rto_time_h = '--';
								var rto_time_m = '--';
								if(mWorkObj.containsKey(job_work)){
									rto_time_h = mWorkObj.get(job_work).rto_time_h;
									rto_time_m = mWorkObj.get(job_work).rto_time_m;
								}
								
								if(rto_time_h=='--'){
									workObj.time_time += ' / -- / --%';
								}else{
									workObj.time_time += ' / '+rto_time_h+':'+rto_time_m+':00';
									
									var perTime = 0;
									var rtoSec = (parseInt(rto_time_h,10)*60*60)+(parseInt(rto_time_m,10)*60);
									if(rtoSec>0){
										perTime = Math.floor((elpSec/rtoSec)*100);
									}else{
										if(elpSec>0){
											perTime = Math.floor((elpSec/1)*100);
										}else{
											perTime = 100;
										}
									}
										
									if(perTime>100){
										workObj.time_time += " / <span style='color:red;' title='"+perTime+"%'>"+perTime+"%</span><br/>";
									}else{
										workObj.time_time += " / "+perTime+"%";
									}
									
									var rtoTime = new Date();
									rtoTime.setTime(workObj.start_date.getTime()+(rtoSec*1000));
									workObj.deadline = rtoTime;
								}
								
							}
							
							ganttObjs.push(workObj);
						}
						
						var tasks = {
								'data':ganttObjs,'links':links
						};
						gantt.clearAll();
						gantt.parse(tasks);
						
					});
					
					try{viewProgBar(false);}catch(e){}
					autoReload();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	var mWorkObj = new Map();
	<%
	if(wBean!=null){
		out.println("mWorkObj.put('"+wBean.getC_cd()+"',{rto_time_h:'"+CommonUtil.isNull(wBean.getC_etc_7(),"--")+"',rto_time_m:'"+CommonUtil.isNull(wBean.getC_etc_8(),"--")+"'});");
	}else{
		for(int i=0;i<wBeanList.size();i++){
			out.println("mWorkObj.put('"+wBeanList.get(i).getC_cd()+"',{rto_time_h:'"+CommonUtil.isNull(wBeanList.get(i).getC_etc_7(),"--")+"',rto_time_m:'"+CommonUtil.isNull(wBeanList.get(i).getC_etc_8(),"--")+"'});");
		}
	}
	%>
</script>

