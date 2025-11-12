<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb[] = null;
	String sTmp = "";
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String s_order_ymd = CommonUtil.getCurOrderYmd(new_day_h);
%>


<div style='padding:3px;'>

<div id="leftTree_A22" >
<ul  >
<%
	aGb = CommonUtil.getMessage("ADMIN.CATEGORY.GB.22.GB").split(",");
	for(int i=0;i<aGb.length;i++){
		String url = sContextPath+"/works.do?c=a"+aGb[i];
		
		out.println("<li id='tree_"+aGb[i]+"'><span><a href='#' ><span onclick=\"postHref('"+url+"','_self');\" >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.22.GB."+aGb[i])+"</span></a></span></li>");
		
	}
	
%>
</ul>
</div>

</div>


<script type='text/javascript'>
var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_A22 > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_A22').data('init')!='Y'){
			$('#leftTree_A22').data('init','Y');
			
			var tree = $('#leftTree_A22').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};
$('#leftTree_A22 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_A22").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_A22"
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
