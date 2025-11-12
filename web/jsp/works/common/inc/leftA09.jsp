<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb[] = null;
	String sTmp = "";
	
%>


<div style='padding:3px;'>

<div id="leftTree_A09" >
<ul  >
<%
	out.println("<li id='tree_sol2' class='folder'><span>메뉴권한</span><ul>");
	aGb = CommonUtil.getMessage("USER.GB").split(",");
	for(int i=0;i<aGb.length;i++){
		if("99".equals(aGb[i])) continue;
		out.println("<li id='tree_"+aGb[i]+"'><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0902&s_user_gb="+aGb[i]+"','_self');\" > "+CommonUtil.getMessage("USER.GB."+aGb[i])+"</span></a></span></li>");
	}
	out.println("</ul></li>");
	
	aGb = CommonUtil.getMessage("ADMIN.CATEGORY.GB.09.GB").split(",");
	for(int i=0;i<aGb.length;i++){
		out.println("<li id='tree_"+aGb[i]+"' ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aGb[i]+"','_self');\" >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.09.GB."+aGb[i])+"</span></a></span></li>");
	}
%>
</ul>
</div>

</div>

<script type='text/javascript'>
var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_A09 > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_A09').data('init')!='Y'){
			$('#leftTree_A09').data('init','Y');
			
			var tree = $('#leftTree_A09').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};
$('#leftTree_A09 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_A09").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_A09"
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
