<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	
	String aGb[] = null;
	
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	
	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	
	String s_approval_yn = CommonUtil.isNull(paramMap.get("s_approval_yn"));
	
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
	
	CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(s_data_center);
	String curOrderYmd = ctmInfo.getCur_order_ymd();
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
					
					<style >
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
						-[S]- : Success, -[E]- : Error, -[A]- : All, -[C]- : CTMCond, [O] : 최종오더일시
					</div>
					
					<span id='btn_pdf' style='display:none'>Image Export</span>
				</div>
			</h4>
		</td>
	</tr>
		
</table>

<div style="padding-top:3px;position:absolute;bottom:70px;right:40px;width:130px;height:58px;border:1px solid #000;z-index:1997;background:#ffffff;background:rgba(255,255,255,0.7);">
	<%
	out.println("<div style='padding:0px 3px 3px 3px;float:left;width:10px;' >");
	out.println("<span style='background:"+CommonUtil.getMessage("JOB.STATUS.GB.01.COLOR")+";' >&nbsp;&nbsp;</span>");
	out.println("</div>");
	out.println("<div style='padding:0px 3px 3px 3px;float:left;width:60px;' >");
	out.println("<span >등록</span>");
	out.println("</div><span id='node_cnt_01' class='cl_node_cnt' >0</span>");
	out.println("<div style='clear:both;' />");
	out.println("<div style='padding:0px 3px 3px 3px;float:left;width:10px;' >");
	out.println("<span style='background:"+CommonUtil.getMessage("JOB.STATUS.GB.03.COLOR")+";' >&nbsp;&nbsp;</span>");
	out.println("</div>");
	out.println("<div style='padding:0px 3px 3px 3px;float:left;width:60px;' >");
	out.println("<span >미등록</span>");
	out.println("</div><span id='node_cnt_03' class='cl_node_cnt' >0</span>");
	out.println("<div style='clear:both;' />");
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

<ul id='ly_node_desc' style='width:300px;position:absolute;z-index:1;display:none;'>
	<li id='node_desc' style='padding:5px 10px 5px 10px;' ></li>
</ul>

<div id="dl_order" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_order' style='vertical-align:top;' >
			<div id="g_order" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_order' >작업오더</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_04' ><a href="#">작업정보</a></li>
	
	<li id='contextMenu_01_01' ><a href="#">선후행추적</a></li>
	<li id='contextMenu_01_02' ><a href="#">선행추적</a></li>
	<li id='contextMenu_01_03' ><a href="#">후행추적</a></li>
	
	<li id='contextMenu_01_51' ><a href="#">작업 [Forecast]</a></li>
	<li id='contextMenu_01_21' ><a href="#">결재문서</a></li>
	
	<%if( ("99".equals(SS_USER_GB) && "Y".equals(CommonUtil.getMessage("CTM.A.ORDER_YN"))) 
			|| !"Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.U")) ){ %>
	<!-- li id='contextMenu_01_11' ><a href="#">작업 [Order]</a></li-->
	
	<li class='ui-state-disabled'> ============== </li>
	
	<li id='contextMenu_01_13' ><a href="#">작업 [Order]</a></li>
	<%} %>
	
</ul>

<script>

	var g = null;
	var render = null;
	var svg = null;
	var svg_g = null;
	var zoom = null;
	$(document).ready(function(){
		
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
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;<%if(c.indexOf("pop")>-1) out.print("display:none;"); %>'>";
		icons += "<select id='s_approval_yn' name='s_approval_yn' ><option value=''>등록여부</option><option value='Y'>등록</option></select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		setSelectedValue(document.getElementById('s_approval_yn'),'<%=s_approval_yn %>');
		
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
		//icons += "그룹 : <input type='text' id='s_job_grp' name='s_job_grp' class='ime_disabled' style='width:100px;' />";
		icons += "<select id='s_job_grp' name='s_job_grp' style='width:100px;' ><%=jobGrpOpt %></select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		//$('#s_job_grp').val('<%=s_job_grp%>');
		setSelectedValue(document.getElementById('s_job_grp'),'<%=s_job_grp %>');
		
		//$("#s_job_grp").unbind('change').change(function() {
		//	getDefJobList();
		//});
		
		icons = "<div style='float:right;padding-right:3px;'>";
		//icons += "서버 : <input type='text' id='s_cmd_node' name='s_cmd_node' style='width:100px;' />";
		icons += "<select id='s_cmd_node' name='s_cmd_node' style='width:100px;' ><%=cmdNodeOpt %></select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		//$('#s_cmd_node').val('<%=s_cmd_node%>');
		setSelectedValue(document.getElementById('s_cmd_node'),'<%=s_cmd_node %>');
		
		//$("#s_cmd_node").unbind('change').change(function() {
		//	getDefJobList();
		//});
		
		icons = "<div style='float:right;padding-right:3px;<%if(c.indexOf("pop")>-1) out.print("display:none;"); %>'>";
		icons += "Forecast : <input type='text' id='s_order_ymd' name='s_order_ymd' style='width:70px;' value='<%=s_order_ymd %>' />";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		$("#s_order_ymd").addClass("ime_disabled").addClass("mask-pint").attr("maxlength","8").keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;});
		$("#s_order_ymd").unbind('click').click(function() {
			dpCalMinMax(this.id,'yymmdd','<%=CommonUtil.getDateAddYMD(curOrderYmd,0,0,1) %>','<%=CommonUtil.getDateAddYMD(curOrderYmd,0,0,Integer.parseInt(CommonUtil.getMessage("CTM.EM.FORECAST.DAY"))) %>');
		});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getDefJobList();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				
				searchNode($('#g_job_id').val(),'0');
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			if(!$(e.target).is('#ly_node_desc *')) $('#ly_node_desc').hide();
			
			if($('#dl_order').data('dialog') !=null 
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_order *')){
				try{dlClose('dl_order');}catch(e){}
			}
		}).contextmenu(function(e){
			if($('#dl_order').data('dialog') !=null 
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_order *')){
				try{dlClose('dl_order');}catch(e){}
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
			getDefJobList();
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
		exportDataSvg($('#ly_svg_wrap').html(),'defJobGraph');
	}
	
	function goJobAct(flag){
		
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		if(flag=='job_order') f.action = "<%=sContextPath %>/works.do?c=c1601_ctm_act&data_center=<%=s_data_center %>&flag="+flag+"&order_ymd="+$('#order_ymd').val()+"&hold_yn="+$('#hold_yn').val();
		else f.action = "<%=sContextPath %>/works.do?c=c1601_ctm_act&data_center=<%=s_data_center %>&flag="+flag; 
		f.submit();
	}
	
	//svg
	function setNodesTagColor(svg){
		var defs = svg.append('svg:defs');
		
		var job_status = new Array();
		<%
		out.println("job_status.push({'id':'01','c':'"+CommonUtil.getMessage("JOB.STATUS.GB.01.COLOR")+"'});");
		out.println("job_status.push({'id':'03','c':'"+CommonUtil.getMessage("JOB.STATUS.GB.03.COLOR")+"'});");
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
					//console.log(xforms);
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
			
			if($('#node_cnt_'+node.job_status).length>0 ) $('#node_cnt_'+node.job_status).html(parseInt($('#node_cnt_'+node.job_status).html(),10)+1);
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
			nodeObj.find('rect').css({'fill':'url(#tag_'+node.job_status+')'});
			
			if(node.job_status=='NONE'){
				nodeObj.find('rect').css({'stroke-dasharray':'7,5'});
				nodeObj.data("node_desc","No Jobs Found.");
				return true;
			}
			
			if(node.confirm_yn) nodeObj.find('rect').css({'stroke-dasharray':'7,5'});
			
			var node_desc = "";
			node_desc += "<div style='font-weight:bold;' >[ "+node.job_id+" ] "+node.job_nm+"</div>";
			node_desc += "<div style='margin:5px 0px 3px 0px;height:0px;border-top:2px solid #FFA873;' ></div>";
			
			node_desc += "<div id='node_desc_m' style='display:none;'><textarea id='job_memo_t' wrap='off' class='ime_readonly' ></textarea></div>";
			node_desc += "<div id='node_desc_i' >";
			node_desc += "<div style='float:left;width:80px;' >작업그룹</div>";
			node_desc += "<span >"+node.group_name+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >등급</div>";
			node_desc += "<span >"+node.job_class+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >Confirm</div>";
			node_desc += "<span >"+( (node.confirm_yn!='')? node.confirm_yn:'N' )+"</span>";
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
			node_desc += "<div style='float:left;width:80px;' >스케줄</div>";
			node_desc += "<span >"+( (node.sched!='')? node.sched:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >평균수행</div>";
			node_desc += "<span >"+( (node.avg_sec_nm!='')? node.avg_sec_nm:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >최종오더일시</div>";
			node_desc += "<span >"+( (node.order_date!='')? node.order_date:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >등록일시</div>";
			node_desc += "<span >"+( (node.ins_date!='')? node.ins_date:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >변경일시</div>";
			node_desc += "<span >"+( (node.udt_date!='')? node.udt_date:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >담당자</div>";
			node_desc += "<span >"+node.user_nm+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "</div>";
			
			node_desc += "<div style='margin:10px 0px 3px 0px;height:0px;border-top:2px solid #CFCFCF;' ></div>";
			node_desc += "<div style='font-weight:bold;text-align:right;color:#E1E1E1;' ><div style='float:left'><a href='#' id='icon_memo' title='Memo' ><img src='<%=sContextPath %>/imgs/icon_j/icon_lnb11.png' style='width:22px;height:16px;' ></img></a></div>"+node.appl_name+"</div>";
			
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
			
			if(edge.label==''){
				edgeObj.find('path').attr('class','edge_none');
				edgeObj.find('marker').attr('class','marker_none');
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
				
				if(node.job_status=='01'){
					$("#icon_memo").show();
				}else if(node.job_status=='03'){
					$("#icon_memo").hide();
				}
				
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
			
			if(node.job_status=='01'){
				$('#f_tmp',top.document).empty();
				$('#f_tmp',top.document).append("<input type='hidden' id='s_ctm_table_id' name='s_ctm_table_id'/><input type='hidden' id='s_ctm_job_id' name='s_ctm_job_id'/>");
				
				$('#s_ctm_table_id',top.document).val(node.ctm_table_id);
				$('#s_ctm_job_id',top.document).val(node.ctm_job_id);
				
				top.popDefJobV_ctm('<%=s_job_kind %>','<%=CommonUtil.getMessage("JOB.KIND."+s_job_kind) %>','<%=s_data_center %>');
			}else{
				$('#f_tmp',top.document).empty();
				$('#f_tmp',top.document).append("<input type='hidden' id='s_job_id' name='s_job_id'/><input type='hidden' id='s_ver_seq' name='s_ver_seq'/>");
				
				$('#s_job_id',top.document).val(node.job_id);
				$('#s_ver_seq',top.document).val(node.ver_seq);
				
				top.popDefJobM_ctm('<%=s_job_kind %>','<%=CommonUtil.getMessage("JOB.KIND."+s_job_kind) %>','<%=s_data_center %>','');
			}
			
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
			
			$('#contextMenu_01_51').removeClass('ui-state-disabled').unbind('click').click(function(){
				if(node.job_status=='NONE') return false;
				
				if(node.job_status=='01'){
					$('#f_tmp',top.document).empty();
					$('#f_tmp',top.document).append("<input type='hidden' id='s_data_center' name='s_data_center' />");
					$('#f_tmp',top.document).append("<input type='hidden' id='s_sched_table' name='s_sched_table' />");
					$('#f_tmp',top.document).append("<input type='hidden' id='s_job_name' name='s_job_name' />");
					
					$('#s_data_center',top.document).val(node.data_center);
					$('#s_sched_table',top.document).val(node.sched_table);
					$('#s_job_name',top.document).val(node.job_id);
					top.popDefJobForecast_ctm();
				}
			});
			if(node.job_status!='01'){
				$('#contextMenu_01_51').addClass('ui-state-disabled').unbind('click');
			}
			
			$('#contextMenu_01_04').removeClass('ui-state-disabled').unbind('click').click(function(){
				if(node.job_status=='NONE') return false;
				
				if(node.job_status=='01'){
					$('#f_tmp',top.document).empty();
					$('#f_tmp',top.document).append("<input type='hidden' id='s_ctm_table_id' name='s_ctm_table_id'/><input type='hidden' id='s_ctm_job_id' name='s_ctm_job_id'/>");
					
					$('#s_ctm_table_id',top.document).val(node.ctm_table_id);
					$('#s_ctm_job_id',top.document).val(node.ctm_job_id);
					
					top.popDefJobV_ctm('<%=s_job_kind %>','<%=CommonUtil.getMessage("JOB.KIND."+s_job_kind) %>','<%=s_data_center %>');
				}else{
					$('#f_tmp',top.document).empty();
					$('#f_tmp',top.document).append("<input type='hidden' id='s_job_id' name='s_job_id'/><input type='hidden' id='s_ver_seq' name='s_ver_seq'/>");
					
					$('#s_job_id',top.document).val(node.job_id);
					$('#s_ver_seq',top.document).val(node.ver_seq);
					
					top.popDefJobM_ctm('<%=s_job_kind %>','<%=CommonUtil.getMessage("JOB.KIND."+s_job_kind) %>','<%=s_data_center %>','');
				}
				
			});
			
			if(node.doc_state!=''){
				$('#contextMenu_01_21').removeClass('ui-state-disabled').unbind('click').click(function(){
					popDocView('V','<%=sContextPath %>',node.doc_cd, '');
				});
			}else{
				$('#contextMenu_01_21').addClass('ui-state-disabled').unbind('click');
			}
			
			//act
			var bChk = true;
			$('#contextMenu_01_11,#contextMenu_01_13').addClass('ui-state-disabled').unbind('click');
			<%
				if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=node.user_cd && '"+SS_USER_CD+"'!=node.user_cd_1 && '"+SS_USER_CD+"'!=node.user_cd_2 && '"+SS_USER_CD+"'!=node.user_cd_3 && '"+SS_USER_CD+"'!= node.job_work_user_cd && '"+SS_USER_CD+"'!= node.job_work_user_cd_1 && '"+SS_USER_CD+"'!= node.job_work_user_cd_2 && '"+SS_USER_CD+"'!= node.job_work_user_cd_3 ) bChk = false;");
				//if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=node.user_cd && '"+SS_USER_CD+"'!=node.user_cd_1 && '"+SS_USER_CD+"'!=node.user_cd_2 && '"+SS_USER_CD+"'!=node.user_cd_3 ) bChk = false;");
			%>
			
			//if( node.job_work!='<%=s_job_work %>' ) bChk = false;
			
			if(bChk && node.job_status=='01'){
				$('#contextMenu_01_11').removeClass('ui-state-disabled').unbind('click').click(function(){
					$('#hid_inputs').empty();
					
					$('#hid_inputs').append("<input type='text' name='job_name' value='"+node.job_id+"' />");
					$('#hid_inputs').append("<input type='text' name='sched_table' value='"+node.sched_table+"' />");
					
					if(confirm('작업 [Order] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_order');
				});
					
				$('#contextMenu_01_13').removeClass('ui-state-disabled').unbind('click').click(function(){
					$('#hid_inputs').empty();
					$('#hid_inputs').append("<input type='text' name='job_name' value='"+node.job_id+"' />");
					$('#hid_inputs').append("<input type='text' name='sched_table' value='"+node.sched_table+"' />");
					
					var gridObj_s = {
						id : "g_order"
						,colModel:[
							{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'기준일',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
							,{formatter:gridCellNoneFormatter,field:'hold_yn',id:'hold_yn',name:'Hold',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
							
							,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							]
						,rows:[]
						,vscroll:false
					};
						
					$('#'+gridObj_s.id).width(300);
					viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
						
					var rowsObj = new Array();
					rowsObj.push({
						grid_idx:0
						
						,order_ymd:"<div class='gridInput_area' ><input type='text' id='order_ymd' class='ime_readonly' value='<%=curOrderYmd %>' style='width:100%;' /></div>"
						,hold_yn:"<div class='gridInput_area' ><select id='hold_yn' style='width:100%;'><option value='Y' >Y</option><option value='N' >N</option></select></div>"
					});
					gridObj_s.rows = rowsObj;
					setGridRows(gridObj_s);
						
					$("#order_ymd").unbind('click').click(function() {
						dpCal(this.id,'yymmdd');
					});
					initIme();
						
					dlPop01('dl_order','작업 [Order]',220,120,false);
						
					$( "#btn_order" ).button().unbind('click').click(function(){
						if(confirm('작업 [Order] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_order');
					});
					
				});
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
	
	function viewInCondEdge(key){
		$('g.edgePath').each(function(i){
			var edgeObj = $(this);
			var edgeId = edgeObj.attr('id');
			var edge = $('#ly_svg').data(edgeId);
			
			var node = $('#ly_svg').data(edge.s);
			
			if(edge.label=='') return true;
			
			if( edgeObj.find('marker').attr('class')!='marker_cond' ){
				if( edge.t==key){
					edgeObj.find('path').attr('class','edge_cond');
					edgeObj.find('marker').attr('class','marker_cond');
					
					viewInCondEdge(edge.s);
				}
			}
		});
	}	
	function viewOutCondEdge(key){
		$('g.edgePath').each(function(i){
			var edgeObj = $(this);
			var edgeId = edgeObj.attr('id');
			var edge = $('#ly_svg').data(edgeId);
			
			var node = $('#ly_svg').data(edge.s);
			
			if(edge.label=='') return true;
			
			if( edgeObj.find('marker').attr('class')!='marker_cond' ){
				if( edge.s==key){
					edgeObj.find('path').attr('class','edge_cond');
					edgeObj.find('marker').attr('class','marker_cond');
					
					viewOutCondEdge(edge.t);
				}
			}
		});
	}	
	
	var mParent = new Map();
	var mNode = new Map();
	var mEdge = new Map();
	
	var aCmdNode = [];
	var aJobGrp = [];
	
	var mCond = new Map();
	var mCondKeys = new Map();
	function getDefJobList(){
		try{viewProgBar(true);}catch(e){}
		
		$('.cl_node_cnt').each(function(){ $(this).html(0); });
		
		mParent.clear();
		mNode.clear();
		mEdge.clear();
		//gRemoveAll();
		mCond.clear();
		mCondKeys.clear();
		$('#s_job_conds').val('');
		//aCmdNode.length=0;
		//aJobGrp.length=0;
		_getDefJobList('CTM');
	}
	
	function _getDefJobList(apply_gb){
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=defJobList&apply_gb='+apply_gb;
		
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
							if('NEW'==apply_gb) key = rowsObj[idx].key_info;
							
							var ctm_table_id = rowsObj[idx].ctm_table_id;
							var ctm_job_id = rowsObj[idx].ctm_job_id;
							
							var job_id = rowsObj[idx].job_id;
							var job_nm = toHtmlV(rowsObj[idx].job_nm);
							
							var cmd_node = rowsObj[idx].cmd_node;
							var appl_name = rowsObj[idx].appl_name;
							var group_name = rowsObj[idx].group_name;
							
							var order_date = rowsObj[idx].order_date;
							
							rowsObj[idx].job_status='01';
							
							if('NEW'==apply_gb) rowsObj[idx].job_status='03';
							
							rowsObj[idx].id=key;
							<%if( wBean!=null ){%>
							rowsObj[idx].label='['+group_name+']'+' '+cmd_node+'\n'+job_id+'\n'+job_nm;
							<%}else{%>
							rowsObj[idx].label='['+appl_name+']'+'['+group_name+'] '+cmd_node+'\n'+job_id+'\n'+job_nm;
							<%}%>
							
							rowsObj[idx].width=180;
							rowsObj[idx].height=70;
							rowsObj[idx].align='left';
							rowsObj[idx].pad_l=50;
							rowsObj[idx].valign='top';
							
							var sTmp = '\n──────────────\n';
							if(order_date != '' ) sTmp += '[O] '+order_date;
							else sTmp += '[O] --';
							rowsObj[idx].label = rowsObj[idx].label+sTmp;
							
							if(!g_hasNode(key)){
								g_setNode(key,rowsObj[idx]);	
							}
							
							if(aCmdNode.indexOf(cmd_node)<0) aCmdNode.push(cmd_node);
							if(aJobGrp.indexOf(group_name)<0) aJobGrp.push(group_name);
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
					
					if(apply_gb=='CTM' && $('#s_order_ymd').val()==''){
						_getDefJobList('NEW');
						return;
					}
					
					getDefJobCondOutList('CTM');
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDefJobCondOutList(apply_gb){
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=defJobCondOutList&apply_gb='+apply_gb;
		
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
					
					if(apply_gb=='CTM' && $('#s_order_ymd').val()==''){
						getDefJobCondOutList('NEW');
						return;
					}
					
					getDefJobCondInList('CTM');
					
				}
		, null );
		
		xhr.sendRequest();
	}

	function getDefJobCondInList(apply_gb){
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=defJobCondInList&apply_gb='+apply_gb;
		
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
							
							if(mCondKeys.containsKey(cond_name)){
								var keys = mCondKeys.get(cond_name);
								for(var i=0;i<keys.length;i++){
									g_setEdge(keys[i], key, '['+in_ret+'] '+in_opt+'-'+in_order+'');
								}
								
							}else{
								mCond.put(cond_name,{key:key,desc:'['+in_ret+'] '+in_opt+'-'+in_order+'',yn:'N'});
							}
							
						});
						
					});
					
					if(apply_gb=='CTM' && $('#s_order_ymd').val()==''){
						getDefJobCondInList('NEW');
						return;
					}
					
					if( mCond.size()>0){
						getDefJobList_1('CTM');
					}else{
						gRender();
						try{viewProgBar(false);}catch(e){}
					}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDefJobList_1(apply_gb){
		
		var keys = mCond.keys();
		for(var i=0;i<keys.length;i++){
			$('#s_job_conds').val($('#s_job_conds').val()+'\n'+keys[i]);
		}
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=defJobList&s_data_center=<%=s_data_center %>&apply_gb='+apply_gb;
		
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
							
							if('NEW'==apply_gb) key = rowsObj[idx].key_info;
							
							var ctm_table_id = rowsObj[idx].ctm_table_id;
							var ctm_job_id = rowsObj[idx].ctm_job_id;
							var job_id = rowsObj[idx].job_id;
							var job_nm = toHtmlV(rowsObj[idx].job_nm);
							
							var cmd_node = rowsObj[idx].cmd_node;
							var appl_name = rowsObj[idx].appl_name;
							var group_name = rowsObj[idx].group_name;
							
							var order_date = rowsObj[idx].order_date;
							
							var cond_name = rowsObj[idx].cond_name;
							
							rowsObj[idx].job_status='01';
							if('NEW'==apply_gb) rowsObj[idx].job_status='03';
							
							rowsObj[idx].id=key;
							if('<%=s_job_work %>'==appl_name){
								rowsObj[idx].label='['+group_name+']'+' '+cmd_node+'\n'+job_id+'\n'+job_nm;
							}else{
								rowsObj[idx].label='['+appl_name+']'+'['+group_name+'] '+cmd_node+'\n'+job_id+'\n'+job_nm;
							}
							rowsObj[idx].width=180;
							rowsObj[idx].height=70;
							rowsObj[idx].align='left';
							rowsObj[idx].pad_l=50;
							rowsObj[idx].valign='top';
							
							var sTmp = '\n──────────────\n';
							if(order_date != '' ) sTmp += '[O] '+order_date;
							else sTmp += '[O] --';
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
					
					if(apply_gb=='CTM' && $('#s_order_ymd').val()==''){
						getDefJobList_1('NEW');
						return;
					}
					
					getDefJobList_end();
				}
		, null );
		
		xhr.sendRequest();
	}
		
	function getDefJobList_end(){
		var keys = mCond.keys();
		for(var i=0;i<keys.length;i++){
			var key = keys[i];
			var obj = mCond.get(key);
			if(obj.yn=='Y') continue;
			
			var jObj = {};
					
			jObj.job_status = "NONE";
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
	
</script>

