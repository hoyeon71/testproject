<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb = "JOB_WORK";
	String aTmp = "0301";
	String[] aGrp 	= CommonUtil.getMessage("SVR.SYS.GB").split(",");
	String s_c_gb = CommonUtil.isNull(paramMap.get("s_c_gb"));
	
	//관리자 페이지 확인 값
	String adm = CommonUtil.isNull(paramMap.get("adm"));
	String admYn = "";
	if(adm.equals("Y")) admYn = "&adm=Y";
	
	//시스템구분 select 목록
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
	String[] sGI = system_gb_id_array.split(",");
%>


<div style='padding:3px;'>

<div id="leftTree_A08" >
<ul  >
<%
	out.println("<li id='tree_01_cg' class='expanded folder'>시스템구분<ul>"); // 펼쳐진 트리구조를 위해 cg foldef → expanded folder 변경
	
	out.println("<li id='tree_01_all' ><span><a href='#' ><span onclick=\"postHref('" + sContextPath + "/works.do?c=a" + aTmp + "&layout_gb=A08&s_c_gb="+aGb+admYn+"','_self');\" >전체</span></a></span></li>");
	out.println("<li id='tree_01_N/A' ><span><a href='#' ><span onclick=\"postHref('" + sContextPath + "/works.do?c=a" + aTmp + "&layout_gb=A08&s_c_gb="+aGb+admYn+"+&s_svr_grp=N/A','_self');\" >N/A</span></a></span></li>");
//  	for(int n=0;n<aGrp.length;n++){
//  		out.println("<li id='tree_01_" + aGrp[n] + "' ><span><a href='#' ><span onclick=\"postHref('" + sContextPath + "/works.do?c=a" + aTmp + "&layout_gb=A08&s_c_gb="+aGb+admYn+"&s_svr_grp="+ aGrp[n] +"','_self');\" > " + CommonUtil.getMessage("SVR.SYS.GB."+aGrp[n]+"") + "</span></a></span></li>");
//  	}
 	for(int n=0;n<sGI.length;n++){
 		out.println("<li id='tree_01_" + sGI[n] + "' ><span><a href='#' ><span onclick=\"postHref('" + sContextPath + "/works.do?c=a" + aTmp + "&layout_gb=A08&s_c_gb="+aGb+admYn+"&s_svr_grp="+ sGI[n] +"','_self');\" > " + sGN[n] + "</span></a></span></li>");
 	}
 	out.println("</ul></li>");
%>

<%-- left 트리구조 변경으로 인해 주석처리
<%
	out.println("<li id='tree_"+aTmp+"' class='folder' >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp));
	out.println("<ul>");
	out.println("<li id='tree_"+aTmp+"_"+aGb+"'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aTmp+"&layout_gb=A08&s_c_gb="+aGb+admYn+"','_self');\" >"+CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp+".TYPE")+".GB."+aGb)+"</span></a></span>");
	out.println("</ul>");
	out.println("</li>");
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
		$('#leftTree_A08 > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_A08').data('init')!='Y'){
			$('#leftTree_A08').data('init','Y');
			
			var tree = $('#leftTree_A08').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};
$('#leftTree_A08 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_A08").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_A08"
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
