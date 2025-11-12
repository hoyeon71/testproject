<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String s_c_gb = CommonUtil.isNull(paramMap.get("s_c_gb"));
	
	String[] aTmp 	= {"0301"};
	String cGb 		= "CMD_NODE";
// 	String[] aGrp 	= CommonUtil.getMessage("SVR.SYS.GB").split(",");
	String[] aGb 	= CommonUtil.getMessage("SVR.OS.GB").split(",");
	
	//관리자 페이지 확인 값
	String adm = CommonUtil.isNull(paramMap.get("adm"));
	String admYn = "";
	if(adm.equals("Y")) admYn = "&adm=Y";
	
	//시스템구분 목록
	List<CommonBean> systemMenuList = (List)request.getAttribute("systemMenuList");
	
	String system_gb_nm_array = "";
	String system_gb_id_array = ""; 		
	for(int i = 0; systemMenuList != null & i < systemMenuList.size(); i++) {
		CommonBean systemMenuBean = systemMenuList.get(i);
		
		String system_gb_nm 	= CommonUtil.isNull(systemMenuBean.getSystem_gb_nm());
		String system_gb_id		= CommonUtil.isNull(systemMenuBean.getSystem_gb_id());
		String use_yn			= CommonUtil.isNull(systemMenuBean.getUse_yn());
		
		if( "Y".equals(use_yn)){
			if(!system_gb_nm_array.equals("")) system_gb_nm_array += ","; 
			system_gb_nm_array += system_gb_nm;
			if(!system_gb_id_array.equals("")) system_gb_id_array += ","; 
			system_gb_id_array += system_gb_id;
		}
	}
	
	String[] sGN = system_gb_nm_array.split(",");
	String[] sGI = system_gb_id_array.split(",");  // aGrp → sGI 변경 (servlet.xml → DB)
%>


<div style='padding:3px;'>

<div id="leftTree_A16" >
<ul  >
<%

// 	out.println("<li id='tree_"+aTmp+"' class='folder' >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp));
// 	out.println("<ul>");
// 	out.println("<li id='tree_"+aTmp+"_"+aGb+"'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aTmp+"&layout_gb=A16&s_c_gb="+cGb+"','_self');\" >"+CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp+".TYPE")+".GB."+aGb)+"</span></a></span>");
// 	out.println("</ul></li>");
	
	
	for(int i=0;i<aTmp.length;i++){
		out.println("<li id='tree_01_cg' class='expanded folder'>시스템구분<ul>"); // 펼쳐진 트리구조를 위해 cg foldef → expanded folder 변경
		
		out.println("<li id='tree_01_all' ><span><a href='#' ><span onclick=\"postHref('" + sContextPath + "/works.do?c=a" + aTmp[i] + "&layout_gb=A16&s_c_gb="+cGb+admYn+"','_self');\" >전체</span></a></span></li>");
	 	for(int n=0;n<sGI.length;n++){
	 		out.println("<li id='tree_01_" + sGI[n] + "' ><span><a href='#' ><span onclick=\"postHref('" + sContextPath + "/works.do?c=a" + aTmp[i] + "&layout_gb=A16&s_c_gb="+cGb+"&s_svr_grp="+ sGI[n] + admYn+"','_self');\" > " + sGN[n] + "</span></a></span></li>");
	 	}
	 	out.println("</ul></li>");
	 	
	 	out.println("<li id='tree_02_cg' class='cg folder'>OS구분<ul>");
	 	
	 	out.println("<li id='tree_02_all' ><span><a href='#' ><span onclick=\"postHref('" + sContextPath + "/works.do?c=a" + aTmp[i] + "&layout_gb=A16&s_c_gb="+cGb+admYn+"','_self');\" >전체</span></a></span></li>");
	 	for(int n=0;n<aGb.length;n++){
	 		out.println("<li id='tree_02_" + aGb[n] + "' ><span><a href='#' ><span onclick=\"postHref('" + sContextPath + "/works.do?c=a" + aTmp[i] + "&layout_gb=A16&s_c_gb="+cGb+"&s_job_kind=" + aGb[n] + admYn+"','_self');\" > " + CommonUtil.getMessage("SVR.OS.GB."+aGb[n]+".NM") + "</span></a></span></li>");
	 	}
	 	out.println("</ul></li>");
	}
	
	
%>
<%-- UI 퍼블리싱 작업전 원본 소스
<%

	String[] aTmp = CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB").split(",");
	for(int n=0;n<aTmp.length;n++){
		out.println("<li id='tree_"+aTmp[n]+"' class='folder' >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp[n]));
		out.println("<ul>");
		aGb = CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp[n]+".TYPE")+".GB").split(",");
		for(int i=0;i<aGb.length;i++){
			out.println("<li id='tree_"+aTmp[n]+"_"+aGb[i]+"'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aTmp[n]+"&s_c_gb="+aGb[i]+"','_self');\" >"+aGb[i]+CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp[n]+".TYPE")+".GB."+aGb[i])+"</span></a></span>");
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
		$('#leftTree_A16 > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_A16').data('init')!='Y'){
			$('#leftTree_A16').data('init','Y');
			
			var tree = $('#leftTree_A16').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};
$('#leftTree_A16 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_A16").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_A16"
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
