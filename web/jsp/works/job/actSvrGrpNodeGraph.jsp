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
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_svr_cg = CommonUtil.isNull(paramMap.get("s_svr_cg"));
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String s_svr_grp_s = CommonUtil.isNull(paramMap.get("s_svr_grp_s"));
	
	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	
	List<CommonBean> svrGrpList = CommonUtil.getSvrGrpCntList("","",s_svr_cg,s_svr_grp,"");
	
	List<CommonBean> wList = CommonUtil.getCustomCodeAndList("JOB_WORK"
																,new String[]{"s_use_yn","s_c_etc_4","s_c_etc_5"}
																,new String[]{"Y",s_job_kind,s_svr_grp}
															);
	// 그래프 조회 시 필요. (s_graph_group 이 Y 이면 업무별(서버별) 그래프로 이동)
	String s_graph_group = CommonUtil.isNull(paramMap.get("s_graph_group"));
	
	/* 카테고리로 분류 시 사용 */
	String category = CommonUtil.isNull(paramMap.get("category"));
	/* 카테고리로 분류 시 사용 */
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td colspan='2' style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_job_kind' 	name='s_job_kind' 	value='<%=s_job_kind %>' />
					<input type='hidden' id='s_svr_cg'	 	name='s_svr_cg' 	value='<%=s_svr_cg %>'   />
					<input type='hidden' id='s_svr_grp' 	name='s_svr_grp' 	value='<%=s_svr_grp %>'  />
					<input type='hidden' id='category' 		name='category' 	value='<%=category %>' 	 />
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:230px;'>
							<div style='float:left;padding-top:3px;width:60px;'>그룹/서버</div>
								<input type='text' id='g_search' style='width:160px;' />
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
									aGb = "20,30,60,90".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='auto_reload' id='auto_reload_"+i+"' value='"+aGb[i]+"' "+( (auto_reload.equals(aGb[i]))?" checked ":"" )+" /><label for='auto_reload_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
							</div>
						</li>
					</ul>
					
					<div id='ly_title' class='title_area' >
						<%=CommonUtil.getMessage("CATEGORY.GB.13.GB.1302") %> - <%=CommonUtil.getMessage("SVR.SYS.GB."+s_svr_grp+"") %>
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
						  stroke-width: 1.5px;
						}
						
						text {font-family:맑은 고딕;font-size:11px;}
						
						.rect_warn {stroke:#DE4F4F; stroke-width:2px;} 
						.rect_default {stroke:#999; stroke-width:2px;}
						.rect_sel {stroke:#4374D9; stroke-width:3px;}
						
						.edge_default {stroke:#999; stroke-width:1.5px;}
						.edge_dash_default {stroke:#999; stroke-width:1.5px; stroke-dasharray:5,5}
						.marker_default {fill:#999;}
						
						.edge_cond {stroke:#F15F5F; stroke-width:1.9px;}
						.edge_dash_cond {stroke:#F15F5F; stroke-width:1.9px; stroke-dasharray:5,5}
						.marker_cond {fill:#F15F5F;}
						
						.edge_none {stroke:#fff; stroke-width:0px;}
						.marker_none {fill:#fff;}
						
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
					
					</div>
					
					<span id='btn_pdf' style='display:none'>Image Export</span>
					
				</div>
			</h4>
		</td>
	</tr>
		
</table>

<!-- div style="padding-top:3px;position:absolute;bottom:70px;right:40px;width:145px;height:58px;border:1px solid #000;z-index:1997;background:#ffffff;background:rgba(255,255,255,0.7);">
	<%
	/*
	String[] aTmp1 = {"서버그룹","서버 (Connected) ","서버 (DisConnected)"};
	String[] aTmp2 = {"#FFBA85","#1294AB","#FF6C6C"};
	for(int i=0;i<aTmp1.length;i++){
		out.println("<div style='padding:0px 3px 3px 3px;float:left;width:10px;' >");
		out.println("<span style='background:"+aTmp2[i]+";' >&nbsp;&nbsp;</span>");
		out.println("</div>");
		out.println("<div style='padding:0px 3px 3px 3px;float:left;width:120px;' >");
		out.println("<span >"+aTmp1[i]+"</span>");
		out.println("</div>");
		out.println("<div style='clear:both;' />");
	}
	*/
	%>
</div-->
<div style="padding-top:3px;position:absolute;bottom:70px;right:40px;width:95px;height:38px;border:1px solid #000;z-index:1997;background:#ffffff;background:rgba(255,255,255,0.7);">
	<%
	String[] aTmp1 = {"서버그룹","서버"};
	String[] aTmp2 = {"#FFBA85","#1294AB"};
	for(int i=0;i<aTmp1.length;i++){
		out.println("<div style='padding:0px 3px 3px 3px;float:left;width:10px;' >");
		out.println("<span style='background:"+aTmp2[i]+";' >&nbsp;&nbsp;</span>");
		out.println("</div>");
		out.println("<div style='padding:0px 3px 3px 3px;float:left;width:70px;' >");
		out.println("<span >"+aTmp1[i]+"</span>");
		out.println("</div>");
		out.println("<div style='clear:both;' />");
	}
	%>
</div>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">그룹 및 서버 연결보기</a></li>
	
</ul>

<script>

	var g = null;
	var render = null;
	var svg = null;
	var svg_g = null;
	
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
				getActSvrGrpCntList();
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
		
		/* 표 전환버튼 */
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_list' title='List' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		/* 표 전환버튼 */
		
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
		icons += "<select id='s_job_work' name='s_job_work' style='width:200px;'><option value=''  >:: 업무그룹 ::</option>";
<%
		for(int i=0;i<wList.size();i++){
%>
		icons += "<option value='<%=CommonUtil.isNull(wList.get(i).getC_cd()) %>' >[<%=CommonUtil.isNull(wList.get(i).getC_cd()) %>] <%=CommonUtil.isNull(wList.get(i).getC_nm()) %></option>";	
<%
		}	
%>
		icons += "</select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		setSelectedValue(document.getElementById('s_job_work'),'<%=s_job_work %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_svr_grp_s' name='s_svr_grp_s' >";
		icons += "<option value='' >:: 서버그룹 ::</option>";	
		<%
		for(int i=0;i<svrGrpList.size();i++){
		%>
		icons += "<option value='<%=svrGrpList.get(i).getSvr_grp_s() %>' ><%=svrGrpList.get(i).getSvr_grp_s() %></option>";	
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		setSelectedValue(document.getElementById('s_svr_grp_s'),'<%=s_svr_grp_s %>');

		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "기준일 : <input type='text' id='s_order_ymd' name='s_order_ymd' style='width:70px;' value='<%=s_order_ymd %>'  />"
		icons += "</div>";
		$('#ly_title').append(icons);
		
		setDpCalOrderYmds('<%=sContextPath %>','s_order_ymd','<%=s_job_kind %>','<%=s_svr_grp %>','<%=s_job_work %>','N');
		$("#s_order_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCal(this.id,'yymmdd');
		});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getActSvrGrpCntList();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				
				searchNode($('#g_search').val());
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$("[name='auto_reload']").on('change', function(){
			autoReload();
		});
		$('#icon_searchMenu_r').button({icons:{primary:'ui-icon-play'},text:false}).click(function(e){
			$( "#ly_searchMenu_r" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		/* 표 전환버튼 */
		$('#icon_list').button({icons:{primary:'ui-icon-list'},text:false}).click(function(e){
			goList();
		});
		/* 표 전환버튼 */
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		g = new dagreD3.graphlib.Graph({compound:true}).setGraph({
			nodesep: 15
			,ranksep: 15
			,rankdir: 'LR'
			
			,marginx: 20
			,marginy: 20
		}).setDefaultEdgeLabel(function() { return {}; });
		
		render = new dagreD3.render();
		
		svg = d3.select("#ly_svg");
		svg_g = svg.select("g");
		
		setNodesTagColor(svg);
		
		var zoom = d3.behavior.zoom().scaleExtent([.4, 1.6]).on("zoom", function() {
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
			getActSvrGrpCntList();
		},400);
		
		$( "#btn_pdf" ).button().unbind('click').click(function(){
			exportDataSvg($('#ly_svg_wrap').html(),'actSvrGrpNodeGraph');
		});
		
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
		
		f_s.action = "<%=sContextPath %>/works.do?c=c1201&s_graph_group=Y&s_user_cd=00";  /* &s_svr_grp=COMM&s_job_kind=NORMAL */
		f_s.submit();
	}
	/* 표 전환 작업 */
	
	//svg
	function setNodesTagColor(svg){
		var defs = svg.append('svg:defs');
		
		var node_gb = new Array();
		node_gb.push({'id':'G','c':'#FFBA85'});
		node_gb.push({'id':'S','c':'#1294AB'});
		
		for(var i=0;i<node_gb.length;i++){
			defs.append("svg:pattern").attr("id", "tag_"+node_gb[i].id).attr("width", '100%').attr("height", '100%').attr("x", 0).attr("y", 0).attr("patternUnits", "objectBoundingBox")
		    .append("svg:rect").attr("fill", node_gb[i].c).attr("width", "100%").attr("height", '25').attr("x", 0).attr("y", 0);
		}
		
		defs.append("svg:pattern").attr("id", "tag_E").attr("width", '100%').attr("height", '100%').attr("x", 0).attr("y", 0).attr("patternUnits", "objectBoundingBox")
	    .append("svg:rect").attr("fill","#FF6C6C").attr("width", "100%").attr("height", '25').attr("x", 0).attr("y", 0);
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
		mEdge.put( s+'-'+t, { id:s+'-'+t,label: l, lineInterpolate:'linear',s:s,t:t } );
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
		});
		g.edges().forEach(function(v) {
			var edge = g.edge(v);
			
			$('#ly_svg').data(edge.id,edge);
		});
		
		render(svg_g, g);
		
		var box = svg.node().getBBox();
		var svg_w = $('#ly_svg_wrap').width();
		var svg_h = $('#ly_svg_wrap').height();
		if(svg_w<box.width) svg_w = box.width;
		if(svg_h<box.height) svg_h = box.height;
		$('#ly_svg').attr('width',(svg_w+box.x+20)+'px').attr('height',(svg_h+box.y+20)+'px');
		
		
		initNodeStyle();
		initEdgeStyle();
		initEvt();
		
		if(g.nodes().length>0) $( "#btn_pdf" ).show();
	}
	
	function initNodeStyle(){
		$('g.node').each(function(i){
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			nodeObj.find('rect').attr('class','rect_default');
			nodeObj.find('rect').css({'fill':'url(#tag_'+node.node_gb+')'});
			
		});
		
	}	
	function initEdgeStyle(){
		$('g.edgePath').each(function(){
			var edgeObj = $(this);
			var edgeId = edgeObj.attr('id');
			var edge = $('#ly_svg').data(edgeId);
			
			edgeObj.find('path').attr('class','edge_default');
			edgeObj.find('marker').attr('class','marker_default');
			
			//edgeObj.find('path').removeAttr('marker-end');
		});
		d3.selectAll('marker').attr('markerWidth','0').attr('markerHeight','0');
	}	
	
	function initEvt(){
		$('g.node').unbind('click').bind("click",function(e){
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			initNodeStyle();
			
			nodeObj.find('rect').attr('class','rect_sel');
			
		});
		
		$('g.node').unbind('contextmenu').bind("contextmenu",function(e){
			e.preventDefault();
			
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			if( nodeObj.find('rect').attr('class')!= 'rect_sel' ) return false;
			
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				initEdgeStyle();
				viewInCondEdge(node.id);
				viewOutCondEdge(node.id);
			});
			
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
			
	}
	

	function searchNode(str){
		var iChk = 0;
		$('g.node').each(function(i){
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			if(node.id == ('G'+str) || node.id == ('S'+str) ){
				initNodeStyle();
				nodeObj.find('rect').attr('class','rect_sel');
				
				initEdgeStyle();
				viewInCondEdge(node.id);
				viewOutCondEdge(node.id);
				
				iChk++;
				return false;
			}
		});
		
		if(iChk==0) alert("해당 그룹 또는 서버는 그래프에 존재하지 않습니다.");
	}	
	
	function viewInCondEdge(node_id){
		$('g.edgePath').each(function(i){
			var edgeObj = $(this);
			var edgeId = edgeObj.attr('id');
			var edge = $('#ly_svg').data(edgeId);
			
			var node = $('#ly_svg').data(edge.s);
			
			if( edgeObj.find('marker').attr('class')!='marker_cond' ){
				if( edge.t==node_id){
					edgeObj.find('path').attr('class','edge_cond');
					edgeObj.find('marker').attr('class','marker_cond');
					
					viewInCondEdge(edge.s);
				}
			}
		});
	}	
	function viewOutCondEdge(node_id){
		$('g.edgePath').each(function(i){
			var edgeObj = $(this);
			var edgeId = edgeObj.attr('id');
			var edge = $('#ly_svg').data(edgeId);
			
			var node = $('#ly_svg').data(edge.s);
			
			if( edgeObj.find('marker').attr('class')!='marker_cond' ){
				if( edge.s==node_id){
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
	function getActSvrGrpCntList(){
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actSvrGrpCntList';
		
		mParent.clear();
		mNode.clear();
		mEdge.clear();
		//gRemoveAll();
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
							var svr_grp = rowsObj[idx].svr_grp;
							var svr_grp_s = rowsObj[idx].svr_grp_s;
							
							var id='';
							if(svr_grp_s!='') id = svr_grp_s;
							else id = svr_grp;
							
							rowsObj[idx].node_gb = 'G';
							rowsObj[idx].id = 'G'+id;
							rowsObj[idx].nm = id;
							rowsObj[idx].cd = id;
							rowsObj[idx].title = id;
							rowsObj[idx].width=170;
							rowsObj[idx].height=160;
							rowsObj[idx].valign='top';
							
							var label = '';
							label += 'Total 　 　 ' + rowsObj[idx].cnt_total;
							label += '\n──────────────';
							label += '\nWait　　　 ' + rowsObj[idx].cnt_wait;
							label += '\nRun　 　　 ' + rowsObj[idx].cnt_running;
							label += '\nError　　　 ' + rowsObj[idx].cnt_error;
							label += '\nSuccess　　' + rowsObj[idx].cnt_success;
							label += '\n──────────────';
							label += '\nStart　　　 ' + rowsObj[idx].start_date;
							label += '\nEnd　 　　 ' + rowsObj[idx].end_date;
							label += '\nElapsed　　' + rowsObj[idx].elapsed_time;
							rowsObj[idx].label = label;
							
							g_setNode(rowsObj[idx].id,rowsObj[idx]);	
							
						});
						
					});
					
					getActJobNodeCntList();
				}
		, null );
		
		xhr.sendRequest();
	}

	function getActJobNodeCntList(){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobNodeCntList';
		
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
							var cmd_node = rowsObj[idx].cmd_node;
							var cmd_node_nm = rowsObj[idx].cmd_node_nm;
							
							rowsObj[idx].node_gb = 'S';
							rowsObj[idx].id = 'S'+cmd_node;
							rowsObj[idx].nm = "";
							rowsObj[idx].cd = cmd_node;
							rowsObj[idx].title = '['+cmd_node+'] '+cmd_node_nm;
							rowsObj[idx].width=170;
							rowsObj[idx].height=190;
							rowsObj[idx].valign='top';
							
							var label = '';
							label += 'Total 　 　 ' + rowsObj[idx].cnt_total;
							label += '\n──────────────';
							label += '\nWait　　　 ' + rowsObj[idx].cnt_wait;
							label += '\nRun　 　　 ' + rowsObj[idx].cnt_running;
							label += '\nError　　　 ' + rowsObj[idx].cnt_error;
							label += '\nSuccess　　' + rowsObj[idx].cnt_success;
							label += '\n──────────────';
							label += '\nStart　　　 ' + rowsObj[idx].start_date;
							label += '\nEnd　 　　 ' + rowsObj[idx].end_date;
							label += '\nElapsed　　' + rowsObj[idx].elapsed_time;
							label += '\n──────────────';
							label += '\n담당자　　 ' + rowsObj[idx].cmd_node_user_nm;
							rowsObj[idx].label = label;
							
							g_setNode(rowsObj[idx].id,rowsObj[idx]);	
							
						});
						
					});
					
					getActSvrGrpNodeLkList();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getActSvrGrpNodeLkList(){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actSvrGrpNodeLkList';
		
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
						
						var mStep = new Map();
						var stepCnt = 3;
						$.each(rowsObj,function(idx,data){
							var svr_grp = rowsObj[idx].svr_grp;
							var svr_grp_s = rowsObj[idx].svr_grp_s;
							
							var id='';
							if(svr_grp_s!='') id = svr_grp_s;
							else id = svr_grp;
							
							var cmd_node = rowsObj[idx].cmd_node;
							
							if(cmd_node!=''){
								if(!mStep.containsKey('G'+id)){
									mStep.put('G'+id,[]);
									mStep.put('G_IDX'+id,0);
									
									for(var i=0;i<stepCnt;i++) mStep.get('G'+id).push('');
								}
								
								if(mStep.get('G'+id)[mStep.get('G_IDX'+id)]==''){
									g_setEdge('G'+id,'S'+cmd_node,'');
								}else{
									g_setEdge(mStep.get('G'+id)[mStep.get('G_IDX'+id)],'S'+cmd_node,'');
								}
								mStep.get('G'+id)[mStep.get('G_IDX'+id)]='S'+cmd_node;
								mStep.put('G_IDX'+id, mStep.get('G_IDX'+id)+1);
								if(mStep.get('G_IDX'+id)==stepCnt) mStep.put('G_IDX'+id,0);
							}
							
						});
						
					});
					
					gRender();
					
					try{viewProgBar(false);}catch(e){}
					autoReload();
					
					//g.nodes().forEach(function(v) {
					//	var node = g.node(v);
						
					//	if(node.node_gb == 'S') getAgentConnTest(node.id,node.cmd_node);
					//});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getAgentConnTest(node_id, c_cd){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=agentConnTest&c_cd='+c_cd;
		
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
							
							if(conn_yn!='Y'){
								
								var node = $('#ly_svg').data(node_id);
								node.node_gb = "E";
								
								initNodeStyle();
							}
						});
						
					});
						
				}
		, null );
		
		xhr.sendRequest();
	}
</script>

