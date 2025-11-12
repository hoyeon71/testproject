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

<link href="<%=request.getContextPath() %>/js/codemirror-5.24.2/lib/codemirror.css" rel="stylesheet" type="text/css" />

<style type="text/css">
<!--
	.CodeMirror {border:1px solid #d9d6c4;}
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
<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/plugins/slick.autocolumnsize.js" ></script> 

<script type="text/javascript" src="<%=request.getContextPath() %>/js/poshytip-1.2/jquery.poshytip.js" ></script>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/codemirror-5.24.2/lib/codemirror.js"></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/codemirror-5.24.2/mode/shell/shell.js"></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/codemirror-5.24.2/mode/powershell/powershell.js"></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/codemirror-5.24.2/addon/edit/matchbrackets.js"></script>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/works_common.js" ></script>

<script type="text/javascript" src="<%=request.getContextPath()%>/js/jsbn/jsbn.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jsbn/rsa.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jsbn/prng4.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jsbn/rng.js"></script>

<script type="text/javascript">
<!--

//-->
</script>
</head>

<body id='body_A21' leftmargin="0" topmargin="0" style='visibility:hidden;' >
	<div id='ly_left' class="ui-layout-west" style='overflow:hidden;margin:0px;padding:0px'>
		<tiles:insertAttribute name="left" />
	</div>
	<div id='ly_body' class="ui-layout-center" style='overflow:hidden;padding:2px 7px 3px 3px;'>
		<tiles:insertAttribute name="body" />
	</div>


<%@include file="/jsp/works/common/inc/progBar.jsp"  %>
<iframe id="prcFrameA21" name="prcFrameA21" src="" style='width:0px;height:0px;border:none;' ></iframe>	

<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.keyfilter-1.7.min.js" ></script>
<script type="text/javascript" >
<!--
	var prcFrameId= "prcFrameA21";
	$(window).load(function(){
		$('body').css({'visibility':'visible'});
	});
	
	$(document).ready(function(){
		$( document ).click(function(e){
			parent.dlFrontView('dl_a21');
		});
		
		initIme();
		
		$(':input').live('focus',function(){
			$(this).attr('autocomplete', 'off');
		});
		
		var myLayout = $('#body_A21').layout({
			name:"body_A21"
			,tips: {
					Open:				""
				,	Close:				""
				,	Resize:				""
			}
			
			//	reference only - these options are NOT required because 'true' is the default
				,closable:					true	// pane can open & close
				,fxName:					"slideOffscreen"
				,fxSpeed:				300
			,	resizable:					true	// when open, pane can be resized 
			,	slidable:					true	// when closed, pane can 'slide' open over other panes - closes on mouse-out
			,	livePaneResizing:			true
			
			//	some pane-size settings
			,	west__size:				<%=com.ghayoun.common.util.CommonUtil.getMessage("A21.LEFT.W") %>
			,	west__minSize:				<%=com.ghayoun.common.util.CommonUtil.getMessage("A21.LEFT.W") %>
			,	center__minWidth:			100

			//	enable state management
			,	stateManagement__enabled:	true // automatic cookie load & save enabled by default

			,	showDebugMessages:			false // log and/or display messages from debugging & testing code
			
			,onopen_end: function () {
				$(window).trigger('resize');
			}
			,onclose_end: function () {
				$(window).trigger('resize');
			}
			,ondrag_end: function () {
				$(window).trigger('resize');
			}
			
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
