<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb[] = null;
	String sTmp = "";
	
%>


<div style='padding:3px;'>

<div id="leftTree_A21" >
<ul  >
<%
	out.println("<li class='expanded folder'><span>OS구분</span><ul>");
	aGb = CommonUtil.getMessage("KM.SVR.OS.GB").split(",");
	for(int i=0;i<aGb.length;i++){
		out.println("<li id='tree_"+aGb[i]+"' ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a2101&s_os_gb="+aGb[i]+"','_self');\" >"+CommonUtil.getMessage("SVR.OS.GB."+aGb[i]+".NM")+"</span></a></span></li>");
	}
	out.println("</ul></li>");
%>
</ul>
</div>

</div>

<script type='text/javascript'>
var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_A21 > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_A21').data('init')!='Y'){
			$('#leftTree_A21').data('init','Y');
			
			var tree = $('#leftTree_A21').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};
$('#leftTree_A21 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_A21").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_A21"
		,store: "cookie" 
	}
	,clickFolderMode:2
	,selectMode:1
	,init:function(e,d){
		$(window).unbind('resizestop').bind('resizestop',resizeLeft);
		resizeLeft.call();
	}
});
</script>
