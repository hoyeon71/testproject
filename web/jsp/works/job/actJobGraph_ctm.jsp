<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	
	String aGb[] = null;
	
	String chk_del = CommonUtil.isNull(paramMap.get("chk_del"));
	
	String auto_reload = CommonUtil.isNull(paramMap.get("auto_reload"));
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	
	CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(s_data_center);
	
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"),ctmInfo.getCur_order_ymd());
	
	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	
	String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
	
	CommonBean wBean = null;
	if(!"".equals(s_job_work)) wBean = CommonUtil.getCustomCodeDetail("CTM_JOB_WORK",s_job_work);
	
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
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td colspan='2' style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<form id="f_s_1" name="f_s_1" method="post" onsubmit="return false;">
					<input type='hidden' id='s_job_conds' name='s_job_conds' />
				</form>
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='lk_sort_yn' name='lk_sort_yn' value='Y' />
					<input type='hidden' id='s_newday_time' name='s_newday_time' value='<%=ctmInfo.getNewday_time() %>' />
				
					<input type='hidden' id='s_job_kind' name='s_job_kind' value='<%=s_job_kind %>' />
					<input type='hidden' id='s_data_center' name='s_data_center' value='<%=s_data_center %>' />
					<input type='hidden' id='s_job_work' name='s_job_work' value='<%=s_job_work %>' />
					
					<input type='hidden' id='s_cmd_node_opt' name='s_cmd_node_opt' value='<%=s_cmd_node_opt %>' />
					<input type='hidden' id='s_job_grp_opt' name='s_job_grp_opt' value='<%=s_job_grp_opt %>' />
					
				
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:230px;'>
							<div style='float:left;padding-top:3px;width:60px;'>작업ID</div>
								<input type='text' id='g_job_id' name='g_job_id' value='<%=CommonUtil.isNull(paramMap.get("g_job_id")) %>' class='ime_disabled' style='width:160px;' />
							<div style='clear:both;' />
							
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>그래프내 검색</span>
							</div>
						</li>
					</ul>
					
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
					
					<div id='ly_title' class='title_area' >
						<%if(wBean==null){ %>
							<%if("M".equals(s_job_class)){ %>
							[<%=CommonUtil.getMessage("CTM."+s_data_center+".NM")  %>] <%=CommonUtil.getMessage("JOB.MAIN.NM") %>
							<%} %>
						<%}else{ %>
							[<%=CommonUtil.getMessage("CTM."+s_data_center+".NM")  %>] <%=wBean.getC_nm() %>
						<%} %>
					</div>
				</form>
			</h4>
		</td>
	</tr>
	<tr>
		<td colspan='2' class='ui-works-border' style='vertical-align:top;' >
			<div id='ly_svg_wrap' style='overflow:scroll'>
				<svg xmlns='http://www.w3.org/2000/svg' id='ly_svg' >
					<g transform="translate(20,20)"></g>
					
					<style>
						.clusters rect {
						  fill: #ffffff;
						  stroke: #999;
						  stroke-width: 2.0px;
						}
						.clusters tspan {
						  font-family:맑은 고딕;font-size:18px;font-weight:bold;fill:#4374D9;
						}
						
						text {font-family:맑은 고딕;font-size:11px;}
						 
						.rect_warn {stroke:#DE4F4F; stroke-width:2px;}
						.rect_default {stroke:#999; stroke-width:2px;}
						.rect_sel {stroke:#4374D9; stroke-width:3px;}
						
						.edge_default {stroke:#999; stroke-width:1.5px;}
						.edge_dash_default {stroke:#999; stroke-width:1.5px; stroke-dasharray:5,5}
						.marker_default {fill:#999;}
						
						.edge_default_e {stroke:#DE4F4F; stroke-width:1.5px; stroke-dasharray:5,5}
						.marker_default_e {fill:#DE4F4F;}
						.edge_default_s {stroke:#469840; stroke-width:1.5px;}
						.marker_default_s {fill:#469840;}
						
						.edge_cond {stroke:#4374D9; stroke-width:1.9px;}
						.edge_dash_cond {stroke:#4374D9; stroke-width:1.9px; stroke-dasharray:5,5}
						.marker_cond {fill:#4374D9;}
						
						.edge_none {stroke:#fff;fill-opacity:0;stroke-opacity:0;}
						.marker_none {fill:#fff;fill-opacity:0;stroke-opacity:0;}
						
					</style>
				</svg>
			</div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div style='padding-top:5px;float:left;'>
						[---]Hold,[--▶]선행미종료,[-S-]Success,[-E-]Error,[-A-]All,[-C-]CTMCond,[S]시작,[E]종료,[X]예측
					</div>
					
					<span id='btn_pdf' style='display:none'>Image Export</span>
				</div>
			</h4>
		</td>
	</tr>
		
</table>

<div style="padding-top:3px;position:absolute;bottom:70px;right:40px;width:155px;height:210px;border:1px solid #000;z-index:1997;background:#ffffff;background:rgba(255,255,255,0.7);">
	<%
	aGb = CommonUtil.getMessage("JOB.STATUS.GB_CTM.TO").split(",");
	for(int i=0;i<aGb.length;i++){
		out.println("<div style='padding:0px 3px 3px 3px;float:left;width:10px;' >");
		out.println("<span style='background:"+CommonUtil.getMessage("JOB.STATUS.GB."+aGb[i]+".COLOR")+";' >&nbsp;&nbsp;</span>");
		out.println("</div>");
		out.println("<div style='padding:0px 3px 3px 3px;float:left;width:90px;' >");
		out.println("<span >"+CommonUtil.getMessage("JOB.STATUS.GB."+aGb[i])+"</span>");
		out.println("</div><span id='node_cnt_"+aGb[i]+"' class='cl_node_cnt' >0</span>");
		out.println("<div style='clear:both;' />");
	}
	out.println("<div style='padding:0px 3px 3px 3px;float:left;width:10px;' >");
	out.println("<span style='border:1px dotted #000;' >&nbsp;&nbsp;</span>");
	out.println("</div>");
	out.println("<div style='padding:0px 3px 3px 3px;float:left;width:100px;' >");
	out.println("<span >No Jobs Found.</span>");
	out.println("</div>");
	out.println("<div style='clear:both;' />");
	%>
</div>

<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
	<div id='hid_inputs' style='display:none;'></div>
</form>

<ul id='ly_node_desc' style='width:300px;position:absolute;z-index:2999;display:none;'>
	<li id='node_desc' style='padding:5px 10px 5px 10px;' ></li>
</ul>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">선후행추적</a></li>
	<li id='contextMenu_01_02' ><a href="#">선행추적</a></li>
	<li id='contextMenu_01_03' ><a href="#">후행추적</a></li>
	
	<!-- li id='contextMenu_01_04' ><a href="#">작업정보/편집</a></li-->
	<li id='contextMenu_01_04' ><a href="#">작업정보</a></li>
	<li id='contextMenu_01_05' ><a href="#">작업 [Log]</a></li>
	<li id='contextMenu_01_07' ><a href="#">작업 [Sysout]</a></li>
	<li id='contextMenu_01_09' ><a href="#">작업 [Why]</a></li>
	<li id='contextMenu_01_06' ><a href="#">작업 [History]</a></li>
	
	<li class='ui-state-disabled'> ============== </li>
	
	<li id='contextMenu_01_11' ><a href="#">작업 [Confirm]</a></li>
	<li id='contextMenu_01_12' ><a href="#">작업 [Hold]</a></li>
	<li id='contextMenu_01_13' ><a href="#">작업 [Free]</a></li>
	<li id='contextMenu_01_15' ><a href="#">작업 [ForceOK]</a></li>
	<!-- li id='contextMenu_01_16' ><a href="#">작업 [ByPass]</a></li-->
	<li id='contextMenu_01_17' ><a href="#">작업 [ReRun]</a></li>
	<li id='contextMenu_01_14' ><a href="#">작업 [Delete]</a></li>
	
	<li id='contextMenu_01_18' ><a href="#">작업 [Kill]</a></li>
	<!-- li id='contextMenu_01_19' ><a href="#">작업 [RunOK]</a></li-->
	
</ul>

<div id="dl_act" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_act' style='vertical-align:top;' >
			<div id="g_act" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_act' >작업결재</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<script>

	var g = null;
	var render = null;
	var svg = null;
	var svg_g = null;
	var zoom = null;
	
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
		
		var resizeBody = function(){
			$('#ly_svg_wrap').width(0);
			$('#ly_svg_wrap').height(0);
			setTimeout(function(){
				$('#ly_svg_wrap').width($('#ly_svg_wrap').parent().width());
				$('#ly_svg_wrap').height($('#ly_svg_wrap').parent().height());
				
				if(svg!=null){
					var box = svg.node().getBBox();
					var svg_w = $('#ly_svg_wrap').width();
					var svg_h = $('#ly_svg_wrap').height();
					if(svg_w<box.width) svg_w = box.width;
					if(svg_h<box.height) svg_h = box.height;
					$('#ly_svg').attr('width',(svg_w+box.x+20)+'px').attr('height',(svg_h+box.y+20)+'px');
				}
			}, 350);
		};
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_minus' title='축소' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_plus' title='확대' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		$('#icon_plus').button({icons:{primary:'ui-icon-plus'},text:false}).click(function(e){
			zoom.scale(zoom.scale()*1.05).event(svg);
		});
		$('#icon_minus').button({icons:{primary:'ui-icon-minus'},text:false}).click(function(e){
			zoom.scale(zoom.scale()*0.95).event(svg);
		});
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_r' title='Auto Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "(삭제<input type='checkbox' id='chk_del' name='chk_del' value='Y' style='vertical-align:top;' />)"
		icons += "</div>";
		$('#ly_title').append(icons);
		
		<%if(!"".equals(chk_del)){ %>
		$('#chk_del').trigger('click');
		<%}%>
		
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
			//icons += "<option value='<%=aGb[i] %>'><%=aGb[i] %></option>";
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
		icons += "기준일 : <input type='text' id='s_order_ymd' name='s_order_ymd' style='width:70px;' value='<%=s_order_ymd %>' /><input type='text' id='chk_sm_text' style='width:70px;display:none;' disabled value='Simulation' />"
		icons += "</div>";
		$('#ly_title').append(icons);
		
		$("#s_order_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCal(this.id,'yymmdd');
		});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getActJobList();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				
				searchNode($('#g_job_id').val(),'0');
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$("[name='auto_reload']").on('change', function(){
			autoReload();
		});
		$('#icon_searchMenu_r').button({icons:{primary:'ui-icon-play'},text:false}).click(function(e){
			$( "#ly_searchMenu_r" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			if(!$(e.target).is('#ly_node_desc *')) $('#ly_node_desc').hide();
			
			if($('#dl_act').data('dialog') !=null 
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_act *')){
				try{dlClose('dl_act');}catch(e){}
			}
		}).contextmenu(function(e){
			if($('#dl_act').data('dialog') !=null 
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_act *')){
				try{dlClose('dl_act');}catch(e){}
			}
		});
		
		g = new dagreD3.graphlib.Graph({compound:true}).setGraph({
			nodesep: 40
			,ranksep: 20
			,rankdir: 'TB'
			
			,marginx: 20
			,marginy: 20
		}).setDefaultEdgeLabel(function() { return {}; });
		
		render = new dagreD3.render();
		
		svg = d3.select("#ly_svg");
		svg_g = svg.select("g");
		
		setNodesTagColor(svg);
		
		zoom = d3.behavior.zoom().scaleExtent([.4, 1.6]).on("zoom", function() {
			//if(d3.event.sourceEvent.shiftKey) return false;
			
			var translates = [0,0];
			translates[0] = d3.event.translate[0];
			translates[1] = d3.event.translate[1];
			if(translates[0]<18){
				$('#ly_svg_wrap').scrollLeft($('#ly_svg_wrap').scrollLeft()+Math.abs(translates[0]));
				translates[0] = 20;
			}
			if(translates[1]<18){
				$('#ly_svg_wrap').scrollTop($('#ly_svg_wrap').scrollTop()+Math.abs(translates[1]));
				translates[1] = 20;
			}
			
			svg_g.attr("transform", "translate(" + translates + ")"+"scale(" + d3.event.scale + ")");
			
			var box = svg.node().getBBox();
			var svg_w = $('#ly_svg_wrap').width();
			var svg_h = $('#ly_svg_wrap').height();
			if(svg_w<box.width) svg_w = box.width;
			if(svg_h<box.height) svg_h = box.height;
			$('#ly_svg').attr('width',(svg_w+box.x+20)+'px').attr('height',(svg_h+box.y+20)+'px');
			
		});
		svg.call(zoom).on("dblclick.zoom",null).on("wheel.zoom",null).on("mousewheel.zoom",null);
		
		/*
		$('#ly_svg_wrap').bind('mousewheel',function(e){
			if(e.shiftKey){
				var delta = e.originalEvent.wheelDelta*(-1);
				$(this).scrollTop($(this).scrollTop()+delta);
			}
		});
		*/
		
		setTimeout(function(){
			getActJobList();
		},400);
		
		$( "#btn_pdf" ).button().unbind('click').click(function(){
			goPDF();
		});
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPDF(){
		exportDataSvg($('#ly_svg_wrap').html(),'actJobGraph');
	}
	
	function goJobAct(flag){
		
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c1201_ctm_act&flag="+flag; 
		f.submit();
	}
	
	//svg
	function setNodesTagColor(svg){
		var defs = svg.append('svg:defs');
		
		var job_status = new Array();
		<%
		aGb = CommonUtil.getMessage("JOB.STATUS.GB_CTM.TO").split(",");
		for(int i=0;i<aGb.length;i++){
			out.println("job_status.push({'id':'"+aGb[i]+"','c':'"+CommonUtil.getMessage("JOB.STATUS.GB."+aGb[i]+".COLOR")+"'});");
		}
		out.println("job_status.push({'id':'NONE','c':'#ffffff'});");
		%>
			
		for(var i=0;i<job_status.length;i++){
			defs.append("svg:pattern").attr("id", "tag_"+job_status[i].id).attr("width", '100%').attr("height", '100%').attr("x", 0).attr("y", 0).attr("patternUnits", "objectBoundingBox")
		    .append("svg:rect").attr("fill", job_status[i].c).attr("width", 15).attr("height", '100%').attr("x", 0).attr("y", 0);
		}
	}	
	
	
	/////////////////
	/*
	function gRemoveAll(){
		g.edges().forEach(function(v) {
			g.removeEdge(v);
		});
		g.nodes().forEach(function(v) {
			g.removeNode(v);
		});
	}
	*/
	
	/*
	linear - piecewise linear segments, as in a polyline.
	linear-closed - close the linear segments to form a polygon.
	step - alternate between horizontal and vertical segments, as in a step function.
	step-before - alternate between vertical and horizontal segments, as in a step function.
	step-after - alternate between horizontal and vertical segments, as in a step function.
	basis - a B-spline, with control point duplication on the ends.
	basis-open - an open B-spline; may not intersect the start or end.
	basis-closed - a closed B-spline, as in a loop.
	bundle - equivalent to basis, except the tension parameter is used to straighten the spline.
	cardinal - a Cardinal spline, with control point duplication on the ends.
	cardinal-open - an open Cardinal spline; may not intersect the start or end, but will intersect other control points.
	cardinal-closed - a closed Cardinal spline, as in a loop.
	monotone - cubic interpolation that preserves monotonicity in y.
	*/
	function translateEdge(e, dx, dy) {
	    e.points.forEach(function (p) {
	        p.x = p.x + dx;
	        p.y = p.y + dy;
	    });
	}
	function calcPoints(e) {
		 var edge = g.edge(e),
	      tail = g.node(e.v),
	      head = g.node(e.w),
	      points = edge.points.slice(1, edge.points.length - 1);
		  points.unshift(intersectRect(tail, points[0]));
		  points.push(intersectRect(head, points[points.length - 1]));
	    
	    return d3.svg.line()
	    .x(function(d) { return d.x; })
	    .y(function(d) { return d.y; }).interpolate("basis")(points);
	}
	function intersectRect(node, point) {
		var x = node.x;
		  var y = node.y;

		  // Rectangle intersection algorithm from:
		  var dx = point.x - x;
		  var dy = point.y - y;
		  var w = node.width / 1.7;
		  var h = node.height / 1.5;

		  var sx, sy;
		  if (Math.abs(dy) * w > Math.abs(dx) * h) {
		    // Intersection is top or bottom of rect.
		    if (dy < 0) {
		      h = -h;
		    }
		    sx = dy === 0 ? 0 : h * dx / dy;
		    sy = h;
		  } else {
		    // Intersection is left or right of rect.
		    if (dx < 0) {
		      w = -w;
		    }
		    sx = w;
		    sy = dx === 0 ? 0 : w * dy / dx;
		  }

		  return {x: x + sx, y: y + sy};
	}
	function dragEvent(){
		
		var nodeDrag = d3.behavior.drag()
		.on("dragstart", function(d){
			d3.event.sourceEvent.stopPropagation();
		})
		.on("drag", function(d){
			var node = d3.select(this);
	        var selectedNode = g.node(d);
			var prevX = selectedNode.x;
			var prevY = selectedNode.y;
			
			if( selectedNode.id.indexOf('__g')==0 ) return false;
			//$('#'+escapeSel(selectedNode.id)).data('drag','Y');
			
		    selectedNode.x += d3.event.dx;
		    selectedNode.y += d3.event.dy;
			node.attr('transform', 'translate(' + selectedNode.x + ',' + selectedNode.y + ')');
	
			var dx = selectedNode.x - prevX;
			var dy = selectedNode.y - prevY;
			
			var arrows = render.arrows();
			g.edges().forEach(function (e) {
				if (e.v == d || e.w == d) {
					var edge = g.edge(e.v, e.w);
					translateEdge(edge, dx, dy);
					$('#' + escapeSel(edge.id)).find('path').attr('d', calcPoints(e));
					
					var label = $('#L_' + escapeSel(edge.id));
					var xforms = label.attr('transform');
					if (xforms != "") {  
						var parts  = /translate\(\s*([^\s,)]+)[ ,]?([^\s,)]+)?/.exec(xforms);
						var X = parseInt(parts[1])+dx, Y = parseInt(parts[2])+dy;
						if (isNaN(Y)) Y = dy;
						label.attr('transform','translate('+X+','+Y+')');
					}            
					
					var cl_path = $('#' + escapeSel(edge.id)).find('path').attr('class');
					var cl_marker = $('#' + escapeSel(edge.id)).find('marker').attr('class');
					
					d3.select('#' + escapeSel(edge.id) + ' defs *').remove();
					arrowhead = arrows[edge.arrowhead];
					arrowhead(d3.select('#' + escapeSel(edge.id) + ' defs'), edge.arrowheadId, edge, "arrowhead");
					
					$('#' + escapeSel(edge.id)).find('path').attr('class',cl_path);
					$('#' + escapeSel(edge.id)).find('marker').attr('class',cl_marker);
				}
			});
			
		})
		.on("dragend",function(d){
			var selectedNode = g.node(d);
			setTimeout(function(){
				$('#'+escapeSel(selectedNode.id)).data('drag','N');
			},300);
			
		});
		
		nodeDrag.call(svg.selectAll("g.node"));
	}
	

	function g_hasNode(k){
		return mNode.containsKey(k);
	}
	function g_hasEdge(s,t){
		return mEdge.containsKey(s+'-'+t);
	}
	function g_setParent(k,v){
		mParent.put(k,v);
	}
	function g_setNode(k,o){
		mNode.put(k,o);
	}
	function g_setEdge(s,t,l){
		if(mEdge.containsKey(s+'-'+t)) l = mEdge.get(s+'-'+t).label+'\n'+l;
		mEdge.put( s+'-'+t, { id:s+'-'+t,label: l, lineInterpolate:'basis',s:s,t:t } );
	}
	function g_sets(){
		g.edges().forEach(function(v) {
			if(!mEdge.containsKey(g.edge(v).id)) g.removeEdge(v);
		});
		g.nodes().forEach(function(v) {
			if(!mNode.containsKey(g.node(v).id)) g.removeNode(v);
		});
		
		var nodes = mNode.keys();
		for(var i=0;i<nodes.length;i++){
			g.setNode(nodes[i], mNode.get(nodes[i]));
		}
		var parents = mParent.keys();
		for(var i=0;i<parents.length;i++){
			g.setParent(parents[i], mParent.get(parents[i]));
		}
		var edges = mEdge.keys();
		for(var i=0;i<edges.length;i++){
			g.setEdge( mEdge.get(edges[i]).s, mEdge.get(edges[i]).t, mEdge.get(edges[i]) );
		}
		
	}
	
	function gRender(){
		
		g_sets();
		
		$( "#btn_pdf" ).hide();
		$('#ly_svg g').empty();
		
		g.nodes().forEach(function(v) {
			var node = g.node(v);
			node.rx = node.ry = 5;
			
			$('#ly_svg').data(node.id,node);
			
			if($('#node_cnt_'+node.job_status_to).length>0 ) $('#node_cnt_'+node.job_status_to).html(parseInt($('#node_cnt_'+node.job_status_to).html(),10)+1);
		});
		g.edges().forEach(function(v) {
			var edge = g.edge(v);
			
			$('#ly_svg').data(edge.id,edge);
		});
		render(svg_g, g);
		
		svg.selectAll("g.edgeLabel g").attr("id", function (e) {
			return 'L_'+e.v + "-" + e.w;
		});
		dragEvent();
		
		var box = svg.node().getBBox();
		var svg_w = $('#ly_svg_wrap').width();
		var svg_h = $('#ly_svg_wrap').height();
		if(svg_w<box.width) svg_w = box.width;
		if(svg_h<box.height) svg_h = box.height;
		$('#ly_svg').attr('width',(svg_w+box.x+20)+'px').attr('height',(svg_h+box.y+20)+'px');
		
		
		initNodeStyle();
		initEdgeStyle();
		initEvt();
		
		if($('#g_job_id').val()!='') searchNode($('#g_job_id').val(),$('#g_job_id').data('key'));
		
		if(g.nodes().length>0) $( "#btn_pdf" ).show();
		
	}
	
	
	function initNodeStyle(){
		$('g.node').each(function(i){
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			nodeObj.find('rect').attr('class','rect_default');
			nodeObj.find('rect').css({'fill':'url(#tag_'+node.job_status_to+')'});
			
			if(node.job_status=='NONE'){
				nodeObj.find('rect').css({'stroke-dasharray':'7,5'});
				nodeObj.data("node_desc","No Jobs Found.");
				
				if(node.is_ctmcond_yn !=null && node.is_ctmcond_yn=='Y') nodeObj.find('rect').css({'stroke-dasharray':'none'});
				
				return true;
			}
			
			if(node.hold_yn=='Y') nodeObj.find('rect').css({'stroke-dasharray':'7,5'});
			
			if( node.time_over=='Y' ){
				nodeObj.find('rect').attr('class','rect_warn');
			}
			
			var node_desc = "";
			node_desc += "<div style='font-weight:bold;' >[ "+node.job_id+" ] "+node.job_nm+"</div>";
			node_desc += "<div style='margin:5px 0px 3px 0px;height:0px;border-top:2px solid #FFA873;' ></div>";
			
			node_desc += "<div id='node_desc_m' style='display:none;'><textarea id='job_memo_t' wrap='off' class='ime_readonly' ></textarea></div>";
			node_desc += "<div id='node_desc_i' >";
			node_desc += "<div style='float:left;width:80px;' >상태";
			if(node.hold_yn=='Y') node_desc += " [ <span style='color:#DE4F4F;'>Hold</span> ] ";
			node_desc += "</div>";
			node_desc += "<div style='float:left;width:110px;' >"+node.job_status_nm_c+"</div>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >작업그룹</div>";
			node_desc += "<span >"+node.job_grp+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >등급</div>";
			node_desc += "<span >"+node.job_class+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >작업구분</div>";
			node_desc += "<span >"+node.job_gb_nm+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >작업서버</div>";
			node_desc += "<span >"+node.cmd_node+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >실행계정</div>";
			node_desc += "<span >"+node.owner+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >실행명령어</div>";
			node_desc += "<span >"+node.cmd+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >Cyclic</div>";
			node_desc += "<span >"+( (node.cyclic_yn!='')? node.cyclic_yn:'N' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			//node_desc += "<div style='float:left;width:80px;' >Critical</div>";
			//node_desc += "<span >"+( (node.critical_yn!='')? node.critical_yn:'N' )+"</span>";
			//node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >선행작업수</div>";
			node_desc += "<span >"+node.in_job_cnt+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >시작시간</div>";
			node_desc += "<span >"+( (node.sched_time!='')? node.sched_time:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			//node_desc += "<div style='float:left;width:80px;' >시작제한시간</div>";
			//node_desc += "<span >"+( (node.sched_time_to!='')? node.sched_time_to:'--' )+"</span>";
			//node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >시작한계시간</div>";
			node_desc += "<span >"+( (node.crs_time!='')? node.crs_time:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >종료한계시간</div>";
			node_desc += "<span >"+( (node.cri_time!='')? node.cri_time:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			//node_desc += "<div style='float:left;width:80px;' >수행한계시간</div>";
			//node_desc += "<span >"+( (node.max_time!='')? node.max_time:'--' )+"</span>";
			//node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >RunCnt</div>";
			node_desc += "<span >"+node.run_cnt+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >평균수행</div>";
			node_desc += "<span >"+( (node.avg_sec_nm!='')? node.avg_sec_nm:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >시작일시</div>";
			node_desc += "<span >"+( (node.start_date!='')? node.start_date:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >종료일시</div>";
			node_desc += "<span >"+( (node.end_date!='')? node.end_date:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >경과시간</div>";
			node_desc += "<span >"+( (node.elapsed_time!='')? node.elapsed_time:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >담당자</div>";
			node_desc += "<span >"+node.user_nm+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "</div>";
			
			node_desc += "<div style='margin:10px 0px 3px 0px;height:0px;border-top:2px solid #CFCFCF;' ></div>";
			node_desc += "<div style='font-weight:bold;text-align:right;color:#E1E1E1;' ><div style='float:left'><a href='#' id='icon_memo' title='Memo' ><img src='<%=sContextPath %>/imgs/icon_j/icon_lnb11.png' style='width:22px;height:16px;' ></img></a></div>"+node.job_work_nm+"</div>";
			
			node_desc += "</div>";
			nodeObj.data("node_desc",node_desc);
		});
		
	}	
	function initEdgeStyle(){
		$('g.edgePath').each(function(){
			var edgeObj = $(this);
			var edgeId = edgeObj.attr('id');
			var edge = $('#ly_svg').data(edgeId);
			
			edgeObj.find('path').attr('class','edge_default');
			edgeObj.find('marker').attr('class','marker_default');
			
			var node = $('#ly_svg').data(edge.s);
			if(node.job_status == '03'){
				edgeObj.find('path').attr('class','edge_default_e');
				edgeObj.find('marker').attr('class','marker_default_e');
			}else if(node.job_status == '04'){
				edgeObj.find('path').attr('class','edge_default_s');
				edgeObj.find('marker').attr('class','marker_default_s');
			}else{
				edgeObj.find('path').attr('class','edge_dash_default');
			}
			
			if(edge.label==''){
				edgeObj.find('path').attr('class','edge_none');
				edgeObj.find('marker').attr('class','marker_none');
			}
			
			if(edge.label !=null && edge.label.length>2 ){
				if( edge.label.substring(0,3) == '[Y]' ){
					edgeObj.find('path').attr('class','edge_default_s');
					edgeObj.find('marker').attr('class','marker_default_s');
				}else if( edge.label.substring(0,3) == '[N]' ){
					edgeObj.find('path').attr('class','edge_dash_default');
				}
			}
			
		});
		
		
	}	
	
	function initEvt(){
		$('g.node').unbind('click').bind("click",function(e){
			if ($(this).data('drag')=='Y') return false;
			
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			if(node.job_status=='NONE') return false;
			
			//initNodeStyle();
			//nodeObj.find('rect').attr('class','rect_sel');
			
			$('#g_job_id').val(node.job_id).data('key',nodeId);
			searchNode($('#g_job_id').val(),$('#g_job_id').data('key'));
			
			setTimeout(function(){
				$( "#node_desc" ).html(nodeObj.data('node_desc'));
				
				if(e.pageX > $('#ly_svg_wrap').width()-200){
					$( "#ly_node_desc" ).css({ opacity: 0.9 }).menu({disabled:true}).show().position({my: "left+10px top+10px",at: "left top",of: $('#ly_svg_wrap'),collision: "fit" });
				}else{
					$( "#ly_node_desc" ).css({ opacity: 0.9 }).menu({disabled:true}).show().position({my: "right-25px top+10px",at: "right top",of: $('#ly_svg_wrap'),collision: "fit" });
				}
				
				initIme();
				$("#icon_memo").unbind('click').click(function() {
					if( $('#node_desc_i').is(":visible") ){
						$('#job_memo_t').height($('#node_desc_i').height()-4).width($('#node_desc_i').width()-5);
						$('#node_desc_m').show();
						$('#node_desc_i').hide();
						
						var xhr = new XHRHandler('<%=sContextPath %>/common.do?c=cData&itemGb=jobMemoCtm&data_center=<%=s_data_center %>&job_id='+node.job_id, null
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
										
										var job_memo = '';
										if(items.attr('cnt')=='0'){
										}else{
											items.find('item').each(function(i){
												job_memo = $(this).find('job_memo').text();
											});
										}
										
										$('#job_memo_t').val(toHtmlV(job_memo));
									});
									
								}
						, null ).sendRequest();
						
						var bChk = true;
						<%
						if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=node.user_cd && '"+SS_USER_CD+"'!=node.user_cd_1 && '"+SS_USER_CD+"'!=node.user_cd_2 && '"+SS_USER_CD+"'!=node.user_cd_3 && '"+SS_USER_CD+"'!= node.job_work_user_cd && '"+SS_USER_CD+"'!= node.job_work_user_cd_1 && '"+SS_USER_CD+"'!= node.job_work_user_cd_2 && '"+SS_USER_CD+"'!= node.job_work_user_cd_3 ) bChk = false;");
						%>
						if(bChk){
							$("#job_memo_t").removeClass('ime_readonly').attr("readonly",false).unbind('keydown').unbind('blur').blur(function() {
								$('#hid_inputs').empty();
								$('#hid_inputs').append("<input type='hidden' name='data_center' value='"+node.data_center+"' />");
								$('#hid_inputs').append("<input type='hidden' name='job_name' value='"+node.job_id+"' />");
								$('#hid_inputs').append("<input type='hidden' id='job_memo' name='job_memo'  />");
								$('#job_memo').val($('#job_memo_t').val());
								
								var f = document.f_1;
								
								f.target = prcFrameId;
								f.action = "<%=sContextPath %>/works.do?c=c1101_ctm_memo&flag=udt_info"; 
								f.submit();
							});
						}
						
					}else{
						$('#node_desc_m').hide();
						$('#node_desc_i').show();
					}
				});
			},50);
			
		});
		
		$('g.node').unbind('dblclick').bind("dblclick",function(e){
			e.preventDefault();
			
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			if(node.job_status=='NONE') return false;
			
			$('#f_tmp',top.document).empty();
			$('#f_tmp',top.document).append("<input type='hidden' id='s_data_center' name='s_data_center'  />");
			$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd'  />");
			$('#f_tmp',top.document).append("<input type='hidden' id='s_order_id' name='s_order_id'  />");
			
			$('#s_data_center',top.document).val(node.data_center);
			$('#s_order_ymd',top.document).val(node.order_ymd);
			$('#s_order_id',top.document).val(node.order_id);
			
			top.popActJobV_ctm();
			
		});
		$('g.node').unbind('contextmenu').bind("contextmenu",function(e){
			e.preventDefault();
			if ($(this).data('drag')=='Y') return false;
			
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			if(node.job_status=='NONE') return false;
			
			if( nodeObj.find('rect').attr('class')!= 'rect_sel' ) return false;
			
			$('#f_tmp',top.document).empty();
			
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				initEdgeStyle();
				viewInCondEdge(node.id);
				viewOutCondEdge(node.id);
			});
			$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
				initEdgeStyle();
				viewInCondEdge(node.id);
			});
			$('#contextMenu_01_03').removeClass('ui-state-disabled').unbind('click').click(function(){
				initEdgeStyle();
				viewOutCondEdge(node.id);
			});
			
			$('#contextMenu_01_04').removeClass('ui-state-disabled').unbind('click').click(function(){
				$('#f_tmp',top.document).empty();
				$('#f_tmp',top.document).append("<input type='hidden' id='s_data_center' name='s_data_center'  />");
				$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd'  />");
				$('#f_tmp',top.document).append("<input type='hidden' id='s_order_id' name='s_order_id'  />");
				
				$('#s_data_center',top.document).val(node.data_center);
				$('#s_order_ymd',top.document).val(node.order_ymd);
				$('#s_order_id',top.document).val(node.order_id);
				
				top.popActJobV_ctm();
			});
			
			$('#contextMenu_01_05').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popActJobLog_ctm(node.data_center,node.order_ymd,node.order_id,node.job_id);
			});
			$('#contextMenu_01_06').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popActJobHis_ctm(node.data_center,node.job_id);
			});
			$('#contextMenu_01_07').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popActJobSysout_ctm(node.act_yn,node.data_center,node.order_ymd,node.order_id,node.run_cnt,node.cpu_id,node.job_id);
			});
			$('#contextMenu_01_09').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popActJobWhy_ctm(node.act_yn,node.data_center,node.order_ymd,node.order_id,node.job_id);
			});
			
			//act
			var bChk = true;
			$('#contextMenu_01_11,#contextMenu_01_12,#contextMenu_01_13,#contextMenu_01_14,#contextMenu_01_15,#contextMenu_01_16,#contextMenu_01_17,#contextMenu_01_18,#contextMenu_01_19').addClass('ui-state-disabled').unbind('click');
			<%
				if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=node.user_cd && '"+SS_USER_CD+"'!=node.user_cd_1 && '"+SS_USER_CD+"'!=node.user_cd_2 && '"+SS_USER_CD+"'!=node.user_cd_3 && '"+SS_USER_CD+"'!= node.job_work_user_cd && '"+SS_USER_CD+"'!= node.job_work_user_cd_1 && '"+SS_USER_CD+"'!= node.job_work_user_cd_2 && '"+SS_USER_CD+"'!= node.job_work_user_cd_3  ) bChk = false;");
				//if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=node.user_cd && '"+SS_USER_CD+"'!=node.user_cd_1 && '"+SS_USER_CD+"'!=node.user_cd_2 && '"+SS_USER_CD+"'!=node.user_cd_3 ) bChk = false;");
			%>
			
			if( node.act_yn != 'Y' || node.job_status == '99' 
					//|| node.job_work!='<%=s_job_work %>' 
					) bChk = false;
			
			if(bChk){
					
				if(node.confirm_yn=='Y'){
					$('#contextMenu_01_11').removeClass('ui-state-disabled').unbind('click').click(function(){
						$('#hid_inputs').empty();
						$('#hid_inputs').append("<input type='text' name='s_data_center' value='"+node.data_center+"' />");
						$('#hid_inputs').append("<input type='text' name='s_order_ids' value='"+node.order_id+"' />");
						
						if(confirm('[Confirm] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_confirm');
					});
				}
				if(node.hold_yn!='Y' ){
					$('#contextMenu_01_12').removeClass('ui-state-disabled').unbind('click').click(function(){
						$('#hid_inputs').empty();
						$('#hid_inputs').append("<input type='text' name='s_data_center' value='"+node.data_center+"' />");
						$('#hid_inputs').append("<input type='text' name='s_order_ids' value='"+node.order_id+"' />");
						
						if(confirm('[Hold] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_hold');
					});
				}
				if(node.hold_yn=='Y' ){
					$('#contextMenu_01_13').removeClass('ui-state-disabled').unbind('click').click(function(){
						$('#hid_inputs').empty();
						$('#hid_inputs').append("<input type='text' name='s_data_center' value='"+node.data_center+"' />");
						$('#hid_inputs').append("<input type='text' name='s_order_ids' value='"+node.order_id+"' />");
						
						if(confirm('[Free] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_free');
					});
				}
				if(node.hold_yn=='Y' 
						//&& (node.job_status=="01"||node.job_status=="03") 
						){
					$('#contextMenu_01_15').removeClass('ui-state-disabled').unbind('click').click(function(){
						$('#hid_inputs').empty();
						$('#hid_inputs').append("<input type='text' name='s_data_center' value='"+node.data_center+"' />");
						$('#hid_inputs').append("<input type='text' name='s_order_ids' value='"+node.order_id+"' />");
						
						<%if( !("99".equals(SS_USER_GB) && "Y".equals(CommonUtil.getMessage("CTM.A.ACT_YN"))) 
								&& "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ACT_YN")) ){%>
						popJobAct('job_fok', 'ForceOK', node.order_ymd);
						<%}else{%>
						if(confirm('[ForceOK] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_fok');
						<%}%>
						
					});
				}
				if(node.hold_yn=='Y' && !(node.job_status=="02") ){
					$('#contextMenu_01_14').removeClass('ui-state-disabled').unbind('click').click(function(){
						$('#hid_inputs').empty();
						$('#hid_inputs').append("<input type='text' name='s_data_center' value='"+node.data_center+"' />");
						$('#hid_inputs').append("<input type='text' name='s_order_ids' value='"+node.order_id+"' />");
						
						<%if( !("99".equals(SS_USER_GB) && "Y".equals(CommonUtil.getMessage("CTM.A.ACT_YN"))) 
								&& "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ACT_YN")) ){%>
						popJobAct('job_del', 'Delete', node.order_ymd);
						<%}else{%>
						if(confirm('[Delete] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_del');
						<%}%>
					});
				}
				
				if(node.job_status=='03'||node.job_status=='04' ){
					$('#contextMenu_01_17').removeClass('ui-state-disabled').unbind('click').click(function(){
						$('#hid_inputs').empty();
						$('#hid_inputs').append("<input type='text' name='s_data_center' value='"+node.data_center+"' />");
						$('#hid_inputs').append("<input type='text' name='s_order_ids' value='"+node.order_id+"' />");
						
						<%if( !("99".equals(SS_USER_GB) && "Y".equals(CommonUtil.getMessage("CTM.A.ACT_YN"))) 
								&& "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ACT_YN")) ){%>
						popJobAct('job_rerun', 'ReRun', node.order_ymd);
						<%}else{%>
						if(confirm('[ReRun] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_rerun');
						<%}%>
						
					});
				}
				if( node.job_status=='02' ){
					$('#contextMenu_01_18').removeClass('ui-state-disabled').unbind('click').click(function(){
						$('#hid_inputs').empty();
						$('#hid_inputs').append("<input type='text' name='s_data_center' value='"+node.data_center+"' />");
						$('#hid_inputs').append("<input type='text' name='s_order_ids' value='"+node.order_id+"' />");
						
						if(confirm('[Kill] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_kill');
					});
				}
			}
			
			$('#ly_node_desc').hide();
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
			
	}
	

	function searchNode(job_id,gb){
		var iChk = 0;
		
		var key = job_id;
		if(gb!=null && gb!='' && gb!='0') key = gb;
		$('g.node').each(function(i){
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			if(node.job_status=='NONE') return true;
			
			if( node.id == key || (gb!=null && gb=='0' && node.job_id==key) ){
				initNodeStyle();
				nodeObj.find('rect').attr('class','rect_sel');
				
				//initEdgeStyle();
				//viewInCondEdge(node.id);
				//viewOutCondEdge(node.id);
				
				iChk++;
				
				if(gb!=null && gb=='0'){
					var box = svg.node().getBBox();
					if($('#ly_svg_wrap').width()<(node.x+box.x)){
						$('#ly_svg_wrap').animate({scrollLeft:(node.x*zoom.scale())-($('#ly_svg_wrap').width()*($('#ly_svg_wrap').width()/(box.width+box.x)))-(180*zoom.scale())+box.x}, '500');
					}
					if($('#ly_svg_wrap').height()<(node.y+box.y)){
						$('#ly_svg_wrap').animate({scrollTop:(node.y*zoom.scale())-($('#ly_svg_wrap').height()*($('#ly_svg_wrap').height()/(box.height+box.y)))+(70*zoom.scale())+box.y}, '500');
					}
				}
				
				return false;
			}
		});
		
		//if(iChk==0) alert("해당 [작업ID] 그래프에 존재하지 않습니다.[작업ID]을 확인하세요.");
	}	
	
	function viewInCondEdge(job_id){
		$('g.edgePath').each(function(i){
			var edgeObj = $(this);
			var edgeId = edgeObj.attr('id');
			var edge = $('#ly_svg').data(edgeId);
			
			var node = $('#ly_svg').data(edge.s);
			
			if(edge.label=='') return true;
			
			if( edgeObj.find('marker').attr('class')!='marker_cond' ){
				if( edge.t==job_id){
					edgeObj.find('path').attr('class','edge_cond');
					edgeObj.find('marker').attr('class','marker_cond');
					
					if(node.job_status != '04'){
						edgeObj.find('path').attr('class','edge_dash_cond');
					}
					
					viewInCondEdge(edge.s);
				}
			}
		});
	}	
	function viewOutCondEdge(job_id){
		$('g.edgePath').each(function(i){
			var edgeObj = $(this);
			var edgeId = edgeObj.attr('id');
			var edge = $('#ly_svg').data(edgeId);
			
			var node = $('#ly_svg').data(edge.s);
			
			if(edge.label=='') return true;
			
			if( edgeObj.find('marker').attr('class')!='marker_cond' ){
				if( edge.s==job_id){
					edgeObj.find('path').attr('class','edge_cond');
					edgeObj.find('marker').attr('class','marker_cond');
					
					if(node.job_status != '04'){
						edgeObj.find('path').attr('class','edge_dash_cond');
					}
					
					viewOutCondEdge(edge.t);
				}
			}
		});
	}	
	
	var mParent = new Map();
	var mNode = new Map();
	var mEdge = new Map();
	
	var mCond = new Map();
	var mCondKeys = new Map();
	function getActJobList(){
		try{viewProgBar(true);}catch(e){}
		
		$('.cl_node_cnt').each(function(){ $(this).html(0); });
		
		mParent.clear();
		mNode.clear();
		mEdge.clear();
		//gRemoveAll();
		mCond.clear();
		mCondKeys.clear();
		$('#s_job_conds').val('');
		
		_getActJobList();
		
	}
	
	var aCmdNode = [];
	var aJobGrp = [];
	function _getActJobList(){
		//aCmdNode.length=0;
		//aJobGrp.length=0;
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=actJobList';
		
		if(!$('#chk_del').is(":checked")) url += '&s_del_yn=N';
		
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
						
						var _rowsObj = new Array();
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							_rowsObj = $.parseJSON($(this).find('json').text());
							
						}
						
						$.each(_rowsObj,function(idx,data){
							if(_rowsObj[idx].out_job_cnt=='0') rowsObj.push(_rowsObj[idx]);
						});
						$.each(_rowsObj,function(idx,data){
							if(_rowsObj[idx].out_job_cnt!='0') rowsObj.push(_rowsObj[idx]);
						});
						
						$.each(rowsObj,function(idx,data){
							var key = rowsObj[idx].key_id;
							
							var job_id = rowsObj[idx].job_id;
							var job_nm = toHtmlV(rowsObj[idx].job_nm);
							
							var cmd_node = rowsObj[idx].cmd_node;
							var job_work = rowsObj[idx].job_work;
							var job_grp = rowsObj[idx].job_grp;
							
							var start_date = rowsObj[idx].start_date;
							var end_date = rowsObj[idx].end_date;
							var expect_date = rowsObj[idx].expect_date;
							var elapsed_time = rowsObj[idx].elapsed_time;
							
							
							rowsObj[idx].id=key;
							<%if( wBean!=null ){%>
							rowsObj[idx].label='['+job_grp+']'+' '+cmd_node+'\n'+job_id+'\n'+job_nm;
							<%}else{%>
							rowsObj[idx].label='['+job_work+']'+'['+job_grp+'] '+cmd_node+'\n'+job_id+'\n'+job_nm;
							<%}%>
							
							rowsObj[idx].width=180;
							rowsObj[idx].height=70;
							rowsObj[idx].align='left';
							rowsObj[idx].pad_l=50;
							rowsObj[idx].valign='top';
							
							var sTmp = '\n──────────────\n';
							if(end_date != '' ) sTmp += '[E] '+end_date+' ['+elapsed_time+']';
							else if(start_date != '' ) sTmp += '[S] '+start_date+' ['+elapsed_time+']';
							else if(expect_date != '' ) sTmp += '[X] '+expect_date;
							else sTmp += '[X] Unknown Time';
							rowsObj[idx].label = rowsObj[idx].label+sTmp;
							
							g_setNode(key,rowsObj[idx]);	
							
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
					
					getActJobCondOutList();
				}
		, null );
		
		xhr.sendRequest();
	}

	function getActJobCondOutList(){
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=actJobCondOutList';
		
		if(!$('#chk_del').is(":checked")) url += '&s_del_yn=N';
		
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
							var key = rowsObj[idx].key;
							
							var cond_name = rowsObj[idx].cond_name;
							var odate = rowsObj[idx].iodate
							var sign = rowsObj[idx].sign;
							
							if(g_hasNode(key)){
								if(!mCondKeys.containsKey(cond_name)) mCondKeys.put(cond_name,[]);
								
								if(mCondKeys.get(cond_name).indexOf(key)<0) mCondKeys.get(cond_name).push(key);
							}
						});
						
					});
					
					getActJobCondInList();
				}
		, null );
		
		xhr.sendRequest();
	}

	function getActJobCondInList(){
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=actJobCondInList&chk_ctmcond_yn=Y';
		
		if(!$('#chk_del').is(":checked")) url += '&s_del_yn=N';
		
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
							var key = rowsObj[idx].key;
							
							var cond_name = rowsObj[idx].cond_name;
							var odate = rowsObj[idx].iodate
							var and_or = rowsObj[idx].and_or;
							var parentheses = rowsObj[idx].parentheses;
							var isn_ = rowsObj[idx].isn_;
							
							var in_ret = cond_name;
							var in_opt = and_or;
							var in_order = isn_;
							
							var is_ctmcond_yn = rowsObj[idx].is_ctmcond_yn;
							
							if(mCondKeys.containsKey(cond_name)){
								var keys = mCondKeys.get(cond_name);
								for(var i=0;i<keys.length;i++){
									g_setEdge(keys[i], key, '['+is_ctmcond_yn+']['+in_ret+'] '+in_opt+'-'+in_order+'');
								}
								
							}else{
								mCond.put(cond_name,{key:key,desc:'['+is_ctmcond_yn+']['+in_ret+'] '+in_opt+'-'+in_order+'',yn:'N'});
							}
							
						});
						
					});
					
					if( mCond.size()>0){
						getActJobList_1();
					}else{
						gRender();
						try{viewProgBar(false);}catch(e){}
					}
				}
		, null );
		
		xhr.sendRequest();
	}
	

	function getActJobList_1(){
		
		var keys = mCond.keys();
		for(var i=0;i<keys.length;i++){
			$('#s_job_conds').val($('#s_job_conds').val()+'\n'+keys[i]);
		}
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=actJobList&s_data_center=<%=s_data_center %>&s_order_ymd='+$('#s_order_ymd').val();
		
		var xhr = new XHRHandler( url, f_s_1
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
							var key = rowsObj[idx].key_id;
							
							var job_id = rowsObj[idx].job_id;
							var job_nm = toHtmlV(rowsObj[idx].job_nm);
							
							var cmd_node = rowsObj[idx].cmd_node;
							var job_work = rowsObj[idx].job_work;
							var job_grp = rowsObj[idx].job_grp;
							
							var start_date = rowsObj[idx].start_date;
							var end_date = rowsObj[idx].end_date;
							var expect_date = rowsObj[idx].expect_date;
							var elapsed_time = rowsObj[idx].elapsed_time;
							
							var cond_name = rowsObj[idx].cond_name;
							
							rowsObj[idx].id=key;
							if('<%=s_job_work %>'==job_work){
								rowsObj[idx].label='['+job_grp+']'+' '+cmd_node+'\n'+job_id+'\n'+job_nm;
							}else{
								rowsObj[idx].label='['+job_work+']'+'['+job_grp+'] '+cmd_node+'\n'+job_id+'\n'+job_nm;
							}
							rowsObj[idx].width=180;
							rowsObj[idx].height=70;
							rowsObj[idx].align='left';
							rowsObj[idx].pad_l=50;
							rowsObj[idx].valign='top';
							
							var sTmp = '\n──────────────\n';
							if(end_date != '' ) sTmp += '[E] '+end_date+' ['+elapsed_time+']';
							else if(start_date != '' ) sTmp += '[S] '+start_date+' ['+elapsed_time+']';
							else if(expect_date != '' ) sTmp += '[X] '+expect_date;
							else sTmp += '[X] Unknown Time';
							rowsObj[idx].label = rowsObj[idx].label+sTmp;
							
							if(mCond.containsKey(cond_name)){
								if(!g_hasNode(key)){
									g_setNode(key,rowsObj[idx]);	
									
									if(!mCondKeys.containsKey(cond_name)) mCondKeys.put(cond_name,[]);
									if(mCondKeys.get(cond_name).indexOf(key)<0) mCondKeys.get(cond_name).push(key);
								}
								
								g_setEdge(key, mCond.get(cond_name).key, mCond.get(cond_name).desc);
								mCond.get(cond_name).yn='Y';
							}
						});
						
					});
					
					getActJobList_end();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getActJobList_end(){
		var keys = mCond.keys();
		for(var i=0;i<keys.length;i++){
			var key = keys[i];
			var obj = mCond.get(key);
			if(obj.yn=='Y') continue;
			
			var jObj = {};
					
			jObj.job_status = "NONE";
			jObj.job_status_to = "NONE";
			jObj.id='__ctmcond_'+key;
			jObj.label=key;
			jObj.width=180;
			jObj.height=20;
			
			if(!g_hasNode(jObj.id)){
				g_setNode(jObj.id,jObj);
			}
			
			g_setEdge(jObj.id, obj.key, obj.desc);
		}
		
		gRender();
		try{viewProgBar(false);}catch(e){}
	}
	
	function popJobAct(flag, act_gb, order_ymd){
		var headerObj = new Array();
		var hTmp1 = "";
		var hTmp2 = "";
		hTmp1 += "<div class='cellTitle_1' >결재선</div>";
		hTmp2 += "<div class='cellContent_1' ><select id='pop_approval_line_cd' name='pop_approval_line_cd' style='height:17px;' ></select></div>";
		hTmp1 += "<div class='cellTitle_1' >제 목</div>";
		hTmp2 += "<div class='cellContent_1'><div class='gridInput_area' ><input type='text' name='pop_doc_title' id='pop_doc_title' style='width:100%;border:0px none;'></div></div>";
		hTmp1 += "<div class='cellTitle_1' style='height:80px;'>내 용</div>";
		hTmp2 += "<div class='cellContent_1' style='height:80px;'><div class='gridInput_area' ><textarea name='pop_doc_content' id='pop_doc_content' wrap='off' style='width:100%;height:75px;'></textarea></div></div>";
		headerObj.push({name:hTmp1,id_s:'c_1',id_e:'c_1'});
		headerObj.push({name:hTmp2,id_s:'c_2',id_e:'c_2'});
		var gridObj_s = {
			id : "g_act"
			,colModel:[
		  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구 분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내 용',width:395,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			   	
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
			,headerRowHeight:240
			,colspan:headerObj
			,vscroll:false
		};
		
		$('#'+gridObj_s.id).width(500);
		viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
		
		setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=pop_approval_line_cd&itemGb=approvalLineConfList&s_approval_cnt_yn=Y&s_user_cd=<%=SS_USER_CD %>');
		
		initIme();
		
		dlPop01('dl_act','작업 ['+act_gb+']',480,220,false);
		
		$( "#btn_act" ).button().unbind('click').click(function(){
			
			if( isNullInput($('#pop_approval_line_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[결재선]","") %>') ) return false;
			if( isNullInput($('#pop_doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
			if( isNullInput($('#pop_doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
			
			var aHtml = [];
			aHtml.push("<input type='hidden' name='doc_gb' value='21'  />");
			aHtml.push("<input type='hidden' name='doc_state' value='01'  />");
			aHtml.push("<input type='hidden' name='doc_etc_1' value='"+order_ymd+"'  />");
			aHtml.push("<input type='hidden' name='doc_etc_2' value='"+act_gb+"'  />");
			aHtml.push("<input type='hidden' name='doc_etc_3' value='<%=s_job_kind %>'  />");
			aHtml.push("<input type='hidden' name='doc_etc_4' value='<%=s_data_center %>'  />");
			aHtml.push("<input type='hidden' name='doc_title' value=''  />");
			aHtml.push("<input type='hidden' name='doc_content' value=''  />");
			aHtml.push("<input type='hidden' name='approval_line_cd' value='"+$('#pop_approval_line_cd').val()+"'  />");
			$('#hid_inputs').append(aHtml.join(''));
			
			$("#hid_inputs [name='doc_title']").val($('#pop_doc_title').val());
			$("#hid_inputs [name='doc_content']").val($('#pop_doc_content').val());
			
			if(confirm('['+act_gb+'] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct(flag);
			
		});
	}
	
</script>

