<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb[] = null;
	String sTmp = "";
	
	List<MetaDbBean> metaDbList = CommonUtil.getMetaDbList();
%>


<div style='padding:3px;'>

<div id="leftTree_A12" >
<ul  >
<%
	aGb = CommonUtil.getMessage("DB.GB").split(",");
	for(int i=0;i<aGb.length;i++){
		out.println("<li id='tree_"+aGb[i]+"' class='folder'>"+CommonUtil.getMessage("DB.GB."+aGb[i])+"</li>");
	}
%>
</ul>
</div>

</div>

<%
	for(int i=0;metaDbList!=null&&i<metaDbList.size();i++){
		MetaDbBean bean = metaDbList.get(i);
		
		if("".equals(CommonUtil.isNull(bean.getDb_cd()))) continue;
		
		sTmp = "<li '#tree_"+CommonUtil.isNull(bean.getDb_gb())+"_"+CommonUtil.isNull(bean.getDb_cd())+"'><span><a href='#' ><span onclick=\\\"postHref('"+sContextPath+"/works.do?c=a1201&s_db_cd="+CommonUtil.isNull(bean.getDb_cd())+"','_self');\\\" > "+CommonUtil.isNull(bean.getDb_nm())+"</span></a></span></li>";
		
		out.println("<script type='text/javascript'>");
		out.println("if($('#tree_"+CommonUtil.isNull(bean.getDb_gb())+" ul').length<1) $('#tree_"+CommonUtil.isNull(bean.getDb_gb())+"').append('<ul></ul>');");
		out.println("$('#tree_"+CommonUtil.isNull(bean.getDb_gb())+" ul').append(\""+sTmp+"\");");
		out.println("</script>");
		
	}

%>

<script type='text/javascript'>
var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_A12 > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_A12').data('init')!='Y'){
			$('#leftTree_A12').data('init','Y');
			
			var tree = $('#leftTree_A12').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};
$('#leftTree_A12 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_A12").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_A12"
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
