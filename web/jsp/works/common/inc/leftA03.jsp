<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb[] = null;
	String sTmp = "";
	
	String s_c_gb = CommonUtil.isNull(paramMap.get("s_c_gb"));
%>


<div style='padding:3px;'>

<div id="leftTree_A03" >
<ul  >
<%

	String aTmp = "0301";
	out.println("<li id='tree_"+aTmp+"' class='folder' >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp));
	out.println("<ul>");
	aGb = CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp+".TYPE")+".GB").split(",");
	for(int i=5;i<aGb.length;i++){
		out.println("<li id='tree_"+aTmp+"_"+aGb[i]+"'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aTmp+"&layout_gb=A03&s_c_gb="+aGb[i]+"','_self');\" >"+CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp+".TYPE")+".GB."+aGb[i])+"</span></a></span>");
	}
	out.println("</ul></li>");
	out.println("<li id='tree_account'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0303','_self');\" >수집제외계정</span></a></span></li>"); //21.07.05 계정관리 페이지 추가
	out.println("<li id='tree_account'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0304','_self');\" >공통접근경로</span></a></span></li>"); //21.11.02 공통접근경로 설정 페이지 추가
%>
<%-- UI 퍼블리싱 작업전 원본 소스
<%

	String[] aTmp = CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB").split(",");
	for(int n=0;n<aTmp.length;n++){
		out.println("<li id='tree_"+aTmp[n]+"' class='folder' >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp[n]));
		out.println("<ul>");
		aGb = CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp[n]+".TYPE")+".GB").split(",");
		for(int i=0;i<aGb.length;i++){
			out.println("<li id='tree_"+aTmp[n]+"_"+aGb[i]+"'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aTmp[n]+"&s_c_gb="+aGb[i]+"','_self');\" >"+CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp[n]+".TYPE")+".GB."+aGb[i])+"</span></a></span>");
		}
		out.println("</ul>");
		out.println("</li>");
	}
	out.println("<li id='tree_account'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0303','_self');\" >수집제외계정</span></a></span></li>"); //21.07.05 계정관리 페이지 추가
%> 
--%>
<%if("Y".equals(CommonUtil.getMessage("CTM.YN"))){ %>
		<li id='tree_0301_CTM' class='folder' >CTM설정<ul>
			<!-- li id='tree_0301_CTM_SCHED_TABLE'  ><span><a href='#' ><span onclick="postHref('<%=sContextPath %>/works.do?c=a0301&s_c_gb=CTM_SCHED_TABLE','_self');" ><%=CommonUtil.getMessage("CUSTOM.CODE.GB.CTM_SCHED_TABLE") %></span></a></span-->
			<li id='tree_0301_CTM_JOB_WORK'  ><span><a href='#' ><span onclick="postHref('<%=sContextPath %>/works.do?c=a0301&s_c_gb=CTM_JOB_WORK','_self');" ><%=CommonUtil.getMessage("CUSTOM.CODE.GB.CTM_JOB_WORK") %></span></a></span>
			<li id='tree_0301_CTM_CMD_NODE'  ><span><a href='#' ><span onclick="postHref('<%=sContextPath %>/works.do?c=a0301&s_c_gb=CTM_CMD_NODE','_self');" ><%=CommonUtil.getMessage("CUSTOM.CODE.GB.CTM_CMD_NODE") %></span></a></span>
			<li id='tree_0301_CTM_JOB_MAIN'  ><span><a href='#' ><span onclick="postHref('<%=sContextPath %>/works.do?c=a0301&s_c_gb=CTM_JOB_MAIN','_self');" ><%=CommonUtil.getMessage("CUSTOM.CODE.GB.CTM_JOB_MAIN") %></span></a></span>
			<%if( CommonUtil.toArrayList(CommonUtil.getMessage("CUSTOM.CODE.GB").split(",")).contains("JOB_MAIN_01") ){ %>
			<li id='tree_0301_CTM_JOB_MAIN_01'  ><span><a href='#' ><span onclick="postHref('<%=sContextPath %>/works.do?c=a0301&s_c_gb=CTM_JOB_MAIN_01','_self');" ><%=CommonUtil.getMessage("CUSTOM.CODE.GB.CTM_JOB_MAIN_01") %></span></a></span>
			<%} %>
			<%if( CommonUtil.toArrayList(CommonUtil.getMessage("CUSTOM.CODE.GB").split(",")).contains("JOB_MAIN_02") ){ %>
			<li id='tree_0301_CTM_JOB_MAIN_02'  ><span><a href='#' ><span onclick="postHref('<%=sContextPath %>/works.do?c=a0301&s_c_gb=CTM_JOB_MAIN_02','_self');" ><%=CommonUtil.getMessage("CUSTOM.CODE.GB.CTM_JOB_MAIN_02") %></span></a></span>
			<%} %>
			<li id='tree_0301_CTM_APPL_FT'  ><span><a href='#' ><span onclick="postHref('<%=sContextPath %>/works.do?c=a0301&s_c_gb=CTM_APPL_FT','_self');" ><%=CommonUtil.getMessage("CUSTOM.CODE.GB.CTM_APPL_FT") %></span></a></span>
		</ul></li>
<%} %>

</ul>
</div>

</div>

<script type='text/javascript'>
var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_A03 > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_A03').data('init')!='Y'){
			$('#leftTree_A03').data('init','Y');
			
			var tree = $('#leftTree_A03').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};
$('#leftTree_A03 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_A03").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_A03"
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
