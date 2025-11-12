<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb[] = null;
	String sTmp 	= "";
	String sDbms 	= "";
	String sSql 	= "";
	
	List<MetaDbBean> metaDbList = CommonUtil.getMetaDbList();
%>


<div style='padding:3px;'>

<div id="leftTree_A11" >
<%-- <ul  >
<%
	out.println("<li class='fancytree-ico-add' ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a1101_n','_self');\" >DB추가</span></a></span></li>");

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
		
		sTmp = "<li id='#tree_"+CommonUtil.isNull(bean.getDb_gb())+"_"+CommonUtil.isNull(bean.getDb_cd())+"' ><span><a href='#' ><span onclick=\\\"postHref('"+sContextPath+"/works.do?c=a1101&s_db_cd="+CommonUtil.isNull(bean.getDb_cd())+"','_self');\\\" > "+CommonUtil.isNull(bean.getDb_nm())+"</span></a></span></li>";
		
		out.println("<script type='text/javascript'>");
		out.println("if($('#tree_"+CommonUtil.isNull(bean.getDb_gb())+" ul').length<1) $('#tree_"+CommonUtil.isNull(bean.getDb_gb())+"').append('<ul></ul>');");
		out.println("$('#tree_"+CommonUtil.isNull(bean.getDb_gb())+" ul').append(\""+sTmp+"\");");
		out.println("</script>");
		
	}

%> --%>
<ul>
<% 
	out.println("<li id='tree_DB' class='folder'><span>DBMS</span><ul>");
	out.println("<li class='fancytree-ico-add' ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a1101_n','_self');\" >DB추가</span></a></span></li>");

	for(int i=1; i <= 2; i++) {
		if(i==1) {
			/* 환경설정 > DB연동 > 연동정보목록 */
			out.println("<li id='tree_DB01' class='folder'><span>연동정보</span><ul>");
		} else {
			/* 환경설정 > DB연동 > SQL Query목록 */
			out.println("<li id='tree_DB02' class='folder'><span>SQL Query</span><ul>");
		}
		aGb = CommonUtil.getMessage("DB.GB").split(",");
		for(int j=0;j<aGb.length;j++){
			out.println("<li id='tree_"+aGb[j]+"_"+i+"' class='folder'>"+CommonUtil.getMessage("DB.GB."+aGb[j])+"</li>");
		}
		out.println("</ul></li>");
	}
	out.println("</ul></li>");
%>
</ul>
</div>

</div>

<%
	for(int i=0;metaDbList!=null&&i<metaDbList.size();i++){
		MetaDbBean bean = metaDbList.get(i);
		
		if("".equals(CommonUtil.isNull(bean.getDb_cd()))) continue;
		
		sDbms = "<li '#tree_"+CommonUtil.isNull(bean.getDb_gb())+"_"+CommonUtil.isNull(bean.getDb_cd())+"_1' ><span><a href='#' ><span onclick=\\\"postHref('"+sContextPath+"/works.do?c=a1101&s_db_cd="+CommonUtil.isNull(bean.getDb_cd())+"','_self');\\\" > "+CommonUtil.isNull(bean.getDb_nm())+"</span></a></span></li>";

		out.println("<script type='text/javascript'>");
		out.println("if($('#tree_"+CommonUtil.isNull(bean.getDb_gb())+"_1 ul').length<1) $('#tree_"+CommonUtil.isNull(bean.getDb_gb())+"_1').append('<ul></ul>');");
		out.println("$('#tree_"+CommonUtil.isNull(bean.getDb_gb())+"_1 ul').append(\""+sDbms+"\");");
		out.println("</script>");
		
		sSql = "<li '#tree_"+CommonUtil.isNull(bean.getDb_gb())+"_"+CommonUtil.isNull(bean.getDb_cd())+"_2'><span><a href='#' ><span onclick=\\\"postHref('"+sContextPath+"/works.do?c=a1201&s_db_cd="+CommonUtil.isNull(bean.getDb_cd())+"','_self');\\\" > "+CommonUtil.isNull(bean.getDb_nm())+"</span></a></span></li>";
		
		out.println("<script type='text/javascript'>");
		out.println("if($('#tree_"+CommonUtil.isNull(bean.getDb_gb())+"_2 ul').length<1) $('#tree_"+CommonUtil.isNull(bean.getDb_gb())+"_2').append('<ul></ul>');");
		out.println("$('#tree_"+CommonUtil.isNull(bean.getDb_gb())+"_2 ul').append(\""+sSql+"\");");
		out.println("</script>");
		
	}
%>

<script type='text/javascript'>
var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_A11 > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_A11').data('init')!='Y'){
			$('#leftTree_A11').data('init','Y');
			
			var tree = $('#leftTree_A11').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};
$('#leftTree_A11 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_A11").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_A11"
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
