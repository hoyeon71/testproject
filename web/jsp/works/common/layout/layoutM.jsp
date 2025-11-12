<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*, java.lang.*, java.text.*" %>
<%@ page import="com.ghayoun.common.util.*" %>

<%@ taglib prefix="tiles" uri="http://tiles.apache.org/tags-tiles" %>

<%
  response.setHeader("Cache-Control","no-store"); //HTTP 1.1
  response.setHeader("Pragma","no-cache"); //HTTP 1.0
  response.setDateHeader ("Expires", 0);
%>
<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));

	String aGb[] = null;
	
	String theme = CommonUtil.isNull(paramMap.get("theme"));
	
	String menuHeight = CommonUtil.getMessage("MAIN.BOTTOM.H");
	if("T".equals(theme)) menuHeight = CommonUtil.getMessage("MAIN.TOP.H");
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


	html,body { 
/* 		overflow-x:scroll; */
/* 		overflow-y:hidden; */
  		height:0px;  /* 220314 추가 */
	} 
	
	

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
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.backstretch.min.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.placeholder.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.blockUI.js" ></script>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.dialogextend.js" ></script>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.event.drag-2.2.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.layout.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.layout.slideOff.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/slick.core.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/plugins/slick.autotooltips.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/plugins/slick.checkboxselectcolumn.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/plugins/slick.rowselectionmodel.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/slick.dataview.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/slick.grid.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/slick.groupitemmetadataprovider.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/plugins/slick.autocolumnsize.js" ></script>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/slick.editors.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/slick.formatters.js" ></script>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/poshytip-1.2/jquery.poshytip.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/circles/circles.js" ></script>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/progressbar.js" ></script>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/works_common.js" ></script>

<script type="text/javascript" src="<%=request.getContextPath () %> /js/chart/Chart.min.2.9.3.js "></script>

<script type="text/javascript">
<!--
	
//-->
</script>
</head>

<body id='body_M' leftmargin="0" topmargin="0"  style='visibility:hidden;'>
	
	<div id='ly_top' style="width:100%;">
		<tiles:insertAttribute name="top" />
	</div>
	
	<div id='ly_body' style='width:100%;'>
		<tiles:insertAttribute name="body" />
	</div>

	<div id='ly_bottom' style="width:100%; ">
		<tiles:insertAttribute name="bottom" />
	</div>

<iframe name="prcFrameM" id="prcFrameM" src="" style='width:0px;height:0px;border:none;' ></iframe>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.keyfilter-1.7.min.js" ></script>


<script type="text/javascript">
<!--
<%-- 	$.backstretch("<%=request.getContextPath() %>/imgs/back/back_main.jpg"); --%>
	
	var prcFrameId = "prcFrameM"; 
	$(window).load(function(){
		$('body').css({'visibility':'visible'});
	});
	
	$(window).resize(function(){
		setTimeout(function(){
			$('#ly_body').height($('body').height()-<%=menuHeight %>);
		}, 10); 
		
	}).trigger('resize');
	
	$("#ly_bottom *").poshytip({
		className: 'tip-darkgray'
		,bgImageFrameSize:8
		,showTimeout: 50
		,hideTimeout:0
		,liveEvents:false
		,allowTipHover: false
		,followCursor:false
		,showOn:'hover' // 'hover', 'focus', 'none'
		,alignTo: 'target' // 'cursor', 'target'
		,alignX: 'inner-left' // 'right', 'center', 'left', 'inner-left', 'inner-right'
		,alignY:'bottom'
		,offsetY: -20
		,offsetX: 25
	});
	
	$("#ly_top #btn_win").poshytip({
		className: 'tip-darkgray'
		,bgImageFrameSize:8
		,showTimeout: 50
		,hideTimeout:0
		,liveEvents:false
		,allowTipHover: false
		,followCursor:false
		,showOn:'hover' // 'hover', 'focus', 'none'
		,alignTo: 'target' // 'cursor', 'target'
		,alignX: 'right' // 'right', 'center', 'left', 'inner-left', 'inner-right'
		,alignY:'bottom'
		,offsetY: -33
		,offsetX: 5
	});
	
	$("#ly_top #btn_logout").poshytip({
		className: 'tip-darkgray'
		,bgImageFrameSize:8
		,showTimeout: 50
		,hideTimeout:0
		,liveEvents:false
		,allowTipHover: false
		,followCursor:false
		,showOn:'hover' // 'hover', 'focus', 'none'
		,alignTo: 'target' // 'cursor', 'target'
		,alignX: 'left' // 'right', 'center', 'left', 'inner-left', 'inner-right'
		,alignY:'bottom'
		,offsetY: -33
		,offsetX: 3
	});
	
	$('#body_M').data('theme','<%=theme %>');
	$('#body_M').data('menuHeight','<%=menuHeight %>');
	try{localStorage.setItem('ezjTheme','<%=theme %>'); }catch(e){}
//-->
</script>

</body>
</html>
