<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb[] = null;
	String sTmp = "";
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	
	String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
	
	List<CommonBean> wList = CommonUtil.getCustomCodeAndList("JOB_WORK"
																,new String[]{"s_use_yn","s_c_etc_4"}
																,new String[]{"Y",s_job_kind}
																);
%>


<div style='padding:3px;'>

<div id="leftTree_C22_<%=s_job_kind %>" >
<ul  >
	<li id='tree_cg' class='cg folder'>전체<ul>  
<%
	for(int n=0;n<aGrp.length;n++){
		if("DR".equals(s_job_kind) && !aGrp[n].startsWith("DR-")) continue;
%>
	<li id='tree_<%=aGrp[n] %>' ><span><a href='#' ><span onclick="postHref('<%=sContextPath%>/works.do?c=c2201&s_job_kind=<%=s_job_kind %>&s_svr_grp='+encodeURIComponent('<%=aGrp[n] %>'),'_self');" > <%=CommonUtil.getMessage("SVR.SYS.GB."+aGrp[n]+"") %></span></a></span></li>
<%
	}
%>
	</ul></li>

</ul>
</div>

</div>

<script type='text/javascript'>

var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_C22_<%=s_job_kind %> > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_C22_<%=s_job_kind %>').data('init')!='Y'){
			$('#leftTree_C22_<%=s_job_kind %>').data('init','Y');
			
			var tree = $('#leftTree_C22_<%=s_job_kind %>').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};

$('#leftTree_C22_<%=s_job_kind %> > ul').height(2000).css('overflowX','hidden');
$("#leftTree_C22_<%=s_job_kind %>").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_C22_<%=s_job_kind %>"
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