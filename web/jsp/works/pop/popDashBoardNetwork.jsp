<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*, java.lang.*, java.text.*" %>
<%@ page import="com.ghayoun.common.util.*" %>

<%@ taglib prefix="tiles" uri="http://tiles.apache.org/tags-tiles" %>
<%
  response.setHeader("Cache-Control","no-store"); //HTTP 1.1
  response.setHeader("Pragma","no-cache"); //HTTP 1.0
  response.setDateHeader ("Expires", 0);
%>


<!DOCTYPE html>
<html>
<head><title><%=CommonUtil.getMessage("HOME.TITLE") %></title>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
<meta http-equiv="X-UA-Compatible" content="IE=Edge">

<link href="<%=request.getContextPath() %>/css/common.css" rel="stylesheet" type="text/css" />
<link href="<%=request.getContextPath() %>/css/custom-theme/jquery-ui.custom.css" rel="stylesheet" type="text/css" />
<link href="<%=request.getContextPath() %>/css/custom-theme/jquery-ui.works.css" rel="stylesheet" type="text/css" />

<link href="<%=request.getContextPath() %>/css/layout-default.css" rel="stylesheet" type="text/css" />
<link href="<%=request.getContextPath() %>/css/ftree/ui.fancytree.css" rel="stylesheet" type="text/css" />

<link href="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/slick.grid.css" rel="stylesheet" type="text/css" />
<link href="<%=request.getContextPath() %>/css/slick-default-theme.css" rel="stylesheet" type="text/css" />

<link href="<%=request.getContextPath() %>/js/poshytip-1.2/tip.css" rel="stylesheet" type="text/css" />

<style type="text/css">
<!--
	
//-->
</style>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/common.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/cookie.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/popup.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/xhrHandler.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.min.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery-ui.custom.min.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.resizeEnd.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.corner.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.cookie.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery-sha256.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.placeholder.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.blockUI.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.event.drag-2.2.js" ></script>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.dialogextend.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.layout.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.layout.slideOff.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.fancytree-all.js" ></script>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/slick.core.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/plugins/slick.autotooltips.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/plugins/slick.checkboxselectcolumn.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/plugins/slick.rowselectionmodel.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/slick.dataview.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/slick.grid.js" ></script>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/poshytip-1.2/jquery.poshytip.js" ></script>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/base64.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/d3/d3.min.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/d3/graphlib-dot.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/d3/dagre-d3.js" ></script>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/works_common.js" ></script>
<script type="text/javascript">
<!--

//-->
</script>
</head>

<body leftmargin="0" topmargin="0" style='visibility:hidden;' >

<div id='ly_body'   style='width:100%;height:100%;display: inline-block'>












<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String a = CommonUtil.isNull(paramMap.get("a"));
	
	String aGb[] = null;
	
	String auto_reload = CommonUtil.isNull(paramMap.get("auto_reload"));
	
	List<CommonBean> wList = CommonUtil.getCustomCodeAndList("JOB_WORK"
			,new String[]{"s_use_yn","s_c_cd"}
			,new String[]{"Y","CHK_NETWORK_LIS"}
	);

	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	
%>

<table style='width:100%;height:100%;' >
	<tr>
		<td style='vertical-align:top;' >
			<table class='sub_table' style='width:100%;height:100%;border:none;'>
			<tr style='height:10px;' >
				<td style='vertical-align:top;height:0px;' >
					<h4 class="ui-widget-header ui-corner-all"  >
						<div id='ly_ttt' class='title_area' >
							<span>네트워크 서비스 관계도</span>
						</div>
					</h4>
				</td>
			</tr>
			<tr >
				<td class='ui-works-border' style='vertical-align:top;'>
					<div id='ly_svg_wrap' style='overflow:hidden'>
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
								
								.link {
								    fill: none;
								    stroke: #666;
								    stroke-width: 1.5px;
								}
								
								.link_text{
									font-size:9px;
								}
								
								.node text.host {
								    pointer-events: none;
								    font-size:17px;
								    stroke-width: 1px;
								    stroke-opacity: 1;
								}
								.node text.guest{
								    stroke: #666666;
								    font-size:11px;
								    stroke-width: 0.5px;
									stroke-opacity: .8;
								    fill: #666666;
								}
								.node .guest {
								    stroke: #333;
								    stroke-width: 1.5px;
								    fill: #fff;
								}
								.node .host {
								    stroke: #333;
								    stroke-width: 1.5px;
								    fill: #469840;
								}
								
								.node .__sel{
									fill: #DE4F4F !important;
								}
								
								.node text.__sel{
									stroke: #DE4F4F !important;
								}
								
								.link.__sel {
								    stroke: #DE4F4F !important;
								}
								
								.marker{
								    fill: #000;
								}
								
								.marker_sel{
								    fill: #DE4F4F !important;
								}
								
							</style>
						</svg>
					</div>
				</td>
			</tr>
			</table>
		</td>
		<td style='vertical-align:top;width:340px;'>
			<table class='sub_table' style='width:100%;height:100%;border:none;'>
			<tr style='height:10px;' >
				<td style='vertical-align:top;height:0px;' >
					<h4 class="ui-widget-header ui-corner-all"  >
						<form id="f_s" name="f_s" method="post" onsubmit="return false;">
							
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
							
							<div  id='t_title' class='title_area' >
								<span>서버목록</span>
							</div>
						</form>	
						
					</h4>
				</td>
			</tr>
			<tr >
				<td id='ly_g_svr' >
					<div id="g_svr" class="ui-widget-header ui-corner-all" ></div>
				</td>	
			</tr>
			</table>
		</td>
	</tr>
	<tr style='height:240px;'>
		<td style='vertical-align:top;height:200px;' colspan=2>
			<table class='sub_table' style='width:100%;height:100%;border:none;'>
			<tr style='height:10px;' >
				<td style='vertical-align:top;height:0px;' >
					<h4 class="ui-widget-header ui-corner-all"  >
						<div class='title_area' >
							[<span id='ly_host' ></span>] 포트별 접속현황
						</div>
					</h4>
				</td>
			</tr>
			<tr >
				<td id='ly_g_port' >
					<div id="g_port" class="ui-widget-header ui-corner-all" ></div>
				</td>
			</tr>
			</table>
		</td>
	</tr>
</table>

<script>
	var gridObj_svr = {
		id : "g_svr"
		,colModel:[
			{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'host',id:'host',name:'Host',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'port_cnt',id:'port_cnt',name:'Listen Port',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'ip_cnt',id:'ip_cnt',name:'Connet IP',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'ports',id:'ports',name:'ports',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'ippts',id:'ippts',name:'ippts',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'ips',id:'ips',name:'ips',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'grp',id:'grp',name:'grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	
		,grid_idx:0
		,selectedIdx:-1
	};
	
	var gridObj_port = {
			id : "g_port"
			,colModel:[
				{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'host',id:'host',name:'Host',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
			,add_idx_s:2
			,add_idx_cnt:0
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
				$('#ly_reload_time').html((new Date()).format('yyyy/MM/dd HH:mm:ss'));
				getDataList();
			},parseInt(sec,10)*1000);
			
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-pause'} ).button('refresh');
		}else{
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-play'} ).button('refresh');
			
		}
	}
	
	var g = null;
	var render = null;
	var svg = null;
	var svg_g = null;
	var zoom = null;
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		
		viewGrid_1(gridObj_svr,'ly_'+gridObj_svr.id);
		viewGrid_1(gridObj_port,'ly_'+gridObj_port.id);
		
		setGridOptions(gridObj_svr,{multiSelect:false});
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_minus' title='축소' style='height:15px;' ></a>";
		icons += "</div>";
		//$('#ly_ttt').append(icons);
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_plus' title='확대' style='height:15px;' ></a>";
		icons += "</div>";
		//$('#ly_ttt').append(icons);
		$('#icon_plus').button({icons:{primary:'ui-icon-plus'},text:false}).click(function(e){
			zoom.scale(zoom.scale()*1.05).event(svg);
		});
		$('#icon_minus').button({icons:{primary:'ui-icon-minus'},text:false}).click(function(e){
			zoom.scale(zoom.scale()*0.95).event(svg);
		});
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_r' title='Auto Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_title').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_title').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_work' name='s_job_work' style='width:160px;'><option value=''  >:: 업무그룹 ::</option>";
<%
		for(int i=0;i<wList.size();i++){
%>
		icons += "<option value='<%=CommonUtil.isNull(wList.get(i).getC_cd()) %>' ><%=CommonUtil.isNull(wList.get(i).getC_nm()) %></option>";	
<%
		}	
%>
		icons += "</select>";
		icons += "</div>";
		$('#t_title').append(icons);
		setSelectedValue(document.getElementById('s_job_work'),'<%=s_job_work %>');
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getDataList();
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
		}).contextmenu(function(e){
			
		});
		
		$('#'+gridObj_svr.id).data('grid').onSelectedRowsChanged.subscribe(function (e, args) {
			
			var host='';
			var ports=[];
			var ippts=[];
			
			var grid_idx='';
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj_svr.id).data('grid').getSelectedRows();
			
			if(aSelRow.length>0){
				grid_idx = getCellValue(gridObj_svr,aSelRow[0],'grid_idx');
				
				if(gridObj_svr.selectedIdx==aSelRow[0]) return false;
				gridObj_svr.selectedIdx = aSelRow[0];
				
				host = getCellValue(gridObj_svr,aSelRow[0],'host');
				ports = getCellValue(gridObj_svr,aSelRow[0],'ports').split(',');
				ippts = getCellValue(gridObj_svr,aSelRow[0],'ippts').split(',');
				
				$('#ly_host').html(host);
				
				gridObj_port.colModel.splice(gridObj_port.add_idx_s, gridObj_port.add_idx_cnt);
				for(var i=0;i<ports.length;i++){
					gridObj_port.colModel.splice(gridObj_port.add_idx_s+i, 0, {formatter:gridCellNoneFormatter,field:ports[i],id:ports[i],name:ports[i],width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true});
				}
				gridObj_port.add_idx_cnt = ports.length;
				
				var grid = $('#'+gridObj_port.id).data('grid');
				grid.setColumns(gridObj_port.colModel);
				
				var rowsObj = [];
				
				var m = new Map();
				
				for(var i=0;i<ippts.length;i++){
					var ippt = ippts[i];
					if(ippt.indexOf(':')>-1){
						var ip_port = ippt.split(':');
						var ip = ip_port[0];
						var port = ip_port[1];
						
						if( !m.containsKey(ip) ) m.put(ip,[]);
						m.get(ip).push(port);
					}
				}
				var keys = m.keys();
				for(var i=0;i<keys.length;i++){
					var jObj = {};
					jObj['grid_idx'] = i;
					jObj['host'] = keys[i];
					for(var n=0;n<ports.length;n++){
						if(m.get(keys[i]).indexOf(ports[n])>-1 ) jObj[ports[n]] = "<img src='<%=sContextPath %>/imgs/icon_s/chk-04.png' style='padding-top:1.2px;' />";
					}
					rowsObj.push(jObj);
				}
				
				gridObj_port.rows = rowsObj;
				setGridRows(gridObj_port);
				
				$('.__sel').each(function(i){
					var obj = $(this);
					var _class = obj.attr('class');
					obj.attr('class', _class.replace(/__sel/g,''));
				});
				$('.node .host').each(function(i){
					var obj = $(this);
					var _class = obj.attr('class');
					if(_class.indexOf(host)>-1){
						obj.attr('class', _class+' __sel');
					}
				});
				

				$('.link').each(function(i){
					var obj = $(this);
					obj.attr("marker-end", "url(#arrowhead)");
				});
				
				$('.link').each(function(i){
					var obj = $(this);
					var _class = obj.attr('class');
					if(_class.indexOf(host)>-1){
						obj.attr('class', _class+' __sel');
						obj.attr("marker-end", "url(#arrowhead_sel)");
					}
				});
				
			}
			
		});
		
		getDataList();
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/common.do?c=<%=c %>&a=<%=a %>"; 
		f_s.submit();
	}
	
	function getDataList(){
		
		var url = "<%=sContextPath %>/common.do?c=c00&a=works.pop.popDashBoardNetworkData";
		
		var xhr = new XHRHandler( url, f_s
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						return false;
					}
					if($(xmlDoc).find('doc').length == 0){
						return false;
					}
					$(xmlDoc).find('doc').each(function(){
						
						var items = $(this).find('items');
						
						if(items.find('error').length > 0){
							alert($(this).text());
							return false;
						}
						
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
							
						}
						
						gridObj_svr.rows = rowsObj;
						setGridRows(gridObj_svr);
						//if(rowsObj.length>0) setGridSelectedRow(gridObj_svr,0);
						
						$('#ly_svg_wrap').width(0);
						$('#ly_svg_wrap').height(0);
						setTimeout(function(){
							$('#ly_svg_wrap').width($('#ly_svg_wrap').parent().width());
							$('#ly_svg_wrap').height($('#ly_svg_wrap').parent().height());
							
							if(rowsObj.length>0) renderD3(rowsObj);
						}, 350);
											
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function renderD3(rowsObj){
		var mNode = new Map();
		
		var nodes = [];
		var edges = [];
		
		$.each(rowsObj,function(idx,data){
			var host = rowsObj[idx].host;
			var grp = rowsObj[idx].grp;
			
			var ports = rowsObj[idx].ports;
			var ippts = rowsObj[idx].ippts;
			var ips = rowsObj[idx].ips;
			
			//alert(idx+'=>'+host);
			//alert(idx+'=>'+grp);
			//alert(idx+'=>'+ports);
			//alert(idx+'=>'+ippts);
			//alert(idx+'=>'+ips);
			
			rowsObj[idx].id = ''+host;
			rowsObj[idx].name = host;
			rowsObj[idx].type = 'host';
			rowsObj[idx].r = 10;
			mNode.put(host,rowsObj[idx]);
			nodes.push(mNode.get(host));
		});	
		
		var keys = mNode.keys();
		for(var i=0;i<keys.length;i++){
			var obj = mNode.get(keys[i]);
			
			if(obj.ips==null) continue;
			var ips = obj.ips.split(',');
			
			for(var n=0;n<ips.length;n++){
				if(!mNode.containsKey(ips[n])){
					mNode.put(ips[n],{id:'_'+ips[n],name:ips[n],type:'guest',r:5});
					nodes.push(mNode.get(ips[n]));
				}
			}
		}
		
		keys = mNode.keys();
		for(var i=0;i<keys.length;i++){
			var obj = mNode.get(keys[i]);
			
			if(obj.ippts==null) continue;
			var ippts = obj.ippts.split(',');
			
			if(obj.ips==null) continue;
			var ips = obj.ips.split(',');
			
			var mIpPort = new Map(); 
			for(var n=0;n<ips.length;n++){
				mIpPort.put(ips[n],'　');
			}
			
			for(var n=0;n<ippts.length;n++){
				var ippt = ippts[n];
				if(ippt.indexOf(':')>-1){
					var ip_port = ippt.split(':');
					var ip = ip_port[0];
					var port = ip_port[1];
					
					mIpPort.put(ip,mIpPort.get(ip)+'　'+port);
				}
			}
			
			for(var n=0;n<ips.length;n++){
				//console.log(mNode.get(ips[n]));
				edges.push({name:mIpPort.get(ips[n]), source: mNode.get(ips[n]),target: obj, t_class:keys[i] });
			}
		}
		
		
		svg = d3.select("#ly_svg");
		svg_g = svg.select("g");
		
		var svg_w = $('#ly_svg_wrap').width();
		var svg_h = $('#ly_svg_wrap').height();
		$('#ly_svg').attr('width',svg_w+'px').attr('height',svg_h+'px');
		
		svg.append("svg:defs").append("svg:marker")
		    .attr("id", "arrowhead")
		    .attr("class", "marker")
		    .attr("viewBox", "0 -5 10 10")
		    .attr("refX", 20)
		    .attr("refY", -1.5)
		    .attr("markerWidth", 6)
		    .attr("markerHeight", 6)
		    .attr("orient", "auto")
		    .append("svg:path")
		    .attr("d", "M0,-5L10,0L0,5");
	
		svg.append("svg:defs").append("svg:marker")
	    .attr("id", "arrowhead_sel")
	    .attr("class", "marker_sel")
	    .attr("viewBox", "0 -5 10 10")
	    .attr("refX", 20)
	    .attr("refY", -1.5)
	    .attr("markerWidth", 6)
	    .attr("markerHeight", 6)
	    .attr("orient", "auto")
	    .append("svg:path")
	    .attr("d", "M0,-5L10,0L0,5");
		
		zoom = d3.behavior.zoom().scaleExtent([.4, 1.6]).on("zoom", function() {
			svg.attr("transform", "translate(" + d3.event.translate + ")"+"scale(" + d3.event.scale + ")");
		});
		svg.call(zoom).on("dblclick.zoom",null).on("wheel.zoom",null).on("mousewheel.zoom",null);;
		
		var force = d3.layout.force()
		    .linkDistance(60)
  			.charge(-400)
		    .size([svg_w, svg_h]);
		
		force.nodes(nodes)
	    .links(edges)
	    .start();
		
		var link = svg.selectAll(".link")
	    .data(edges)
	    .enter().append("path")
	    .attr("class", function (d) { return 'link '+d.t_class;})
	    .attr("marker-end", "url(#arrowhead)")
		.attr("id",function(d,i) {return 'link'+i});
		
		var node = svg.selectAll(".node")
		    .data(nodes)
		    .enter().append("g")
		    .attr("class", "node");
	
		node.append('circle')
			.attr("class", function (d) { return d.type+' '+ d.id;})
		    .attr("r", function (d) { return d.r;})
		    .call(force.drag);
	
		node.append("text")
		    .attr("x", 12)
		    .attr("y", ".31em")
		    .attr("class", function (d) { return d.type+' '+ d.id;})
		    .text(function (d) {
		    return d.name;
		});
		
		var edgelabels = svg.selectAll(".edgelabel")
	        .data(edges)
	        .enter()
	        .append('text')
	        .style("pointer-events", "none")
	        .attr("class", function (d) { return 'link_text '+ d.t_class;})
	        .attr({'id':function(d,i){return 'edgelabel'+i},
	               'dx':80,
	               'dy':0}).text(function (d) {
	       		    return d.name
	       		});
		
		edgelabels.append('textPath')
        .attr('xlink:href',function(d,i) {return '#link'+i})
        .style("pointer-events", "none")
        .text(function(d,i){return d.name});

		
		force.on("tick", function () {
		    link.attr("d", function (d) {
		        var dx = d.target.x - d.source.x,
		            dy = d.target.y - d.source.y,
		            dr = Math.sqrt(dx * dx + dy * dy);
		        return "M" + d.source.x + "," + d.source.y + "A" + dr + "," + dr + " 0 0,1 " + d.target.x + "," + d.target.y;
		    });
	
		    node.attr("transform", function (d) {
		        return "translate(" + d.x + "," + d.y + ")";
		    });
		    
		});
		
	}
	
</script>



































	
</div>

<script type="text/javascript" >
<!--
	$(window).load(function(){
		$('body').css({'visibility':'visible'});
	});
	
	$(document).ready(function(){
		
		initIme();
		
		$(':input').live('focus',function(){
			$(this).attr('autocomplete', 'off');
		});
		
		var reSubTableHeight = function(){
			$('.sub_table').each(function(){
				var sub = $(this);
				sub.height(0);
				setTimeout(function(){
					sub.height(sub.parent().height());
				},1);
				
			});
		};
		if($('.sub_table').length > 0 ){
			$(window).unbind('resizestop',reSubTableHeight).bind('resizestop',reSubTableHeight);
			reSubTableHeight.call();
		}
		
	});
	
	
//-->
</script>
</body>
</html>








