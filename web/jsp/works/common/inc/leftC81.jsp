<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb[] = null;
	
	String id 			= CommonUtil.isNull(paramMap.get("id"));
%>

<div style='padding:3px;'>
<div id="leftTree_C81" >

<ul>
<%
	out.println("<li id='doc_2002' class='expanded folder' >"+CommonUtil.getMessage("CATEGORY.GB.20.GB.2002")+"");
	aGb = CommonUtil.getMessage("FILE.STATE").split(",");
	out.println("<ul>");
	for(int i=0;i<aGb.length;i++){
		if(aGb[i].equals("04")){
			out.println("<li><span><a href='#'><span onclick=\"postHref('"+sContextPath+"/works.do?c=popFileManage&target="+aGb[i]+"&USER_CD="+SS_USER_CD+"&id="+id+"','_self');\" >"+CommonUtil.getMessage("FILE.STATE."+aGb[i])+"</span></a></span>");
		}else{
			out.println("<li><span><a href='#'><span onclick=\"postHref('"+sContextPath+"/works.do?c=popFileTrans&target="+aGb[i]+"&USER_CD="+SS_USER_CD+"&id="+id+"','_self');\" >"+CommonUtil.getMessage("FILE.STATE."+aGb[i])+"</span></a></span>");
		}
	}
	out.println("</ul>");
	out.println("</li>");
%>
</ul>

</div>
</div>

<script type='text/javascript'>
var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_C81 > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_C81').data('init')!='Y'){
			$('#leftTree_C81').data('init','Y');
			
			var tree = $('#leftTree_C81').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};

$('#leftTree_C81 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_C81").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_C81"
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