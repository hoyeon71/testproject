<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb = "";
	String sTmp = "";
	
	String s_c_gb = CommonUtil.isNull(paramMap.get("s_c_gb"));
%>


<div style='padding:3px;'>

<div id="leftTree_A10" >
<ul  >
<%
	String aTmp = "0302";
	/* for(int n=0;n<aTmp.length;n++){ */
		out.println("<li id='tree_"+aTmp+"' class='folder' >"+"인사동기화"); //+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp))
		out.println("<ul>");
		/* aGb = CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp+".TYPE")+".GB").split(","); */
		aGb = "Q_SYNC_USER_YN";
		/* for(int i=0;i<aGb.length;i++){ */
		out.println("<li id='tree_"+aTmp+"_"+aGb+"'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aTmp+"&layout_gb=A15&s_c_gb="+aGb+"','_self');\" >"+CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp+".TYPE")+".GB."+aGb)+"</span></a></span>");
		/* out.println("<li id='tree_"+aTmp+"_"+aGb[i]+"'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0301&s_c_gb=JOB_WORK','_self');\" >"+CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp+".TYPE")+".GB."+aGb[i])+"</span></a></span>"); */
		/* } */
		out.println("</ul>");
		out.println("</li>");
	/*}  */
%>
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
		$('#leftTree_A10 > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_A10').data('init')!='Y'){
			$('#leftTree_A10').data('init','Y');
			
			var tree = $('#leftTree_A10').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};
$('#leftTree_A10 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_A10").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_A10"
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
