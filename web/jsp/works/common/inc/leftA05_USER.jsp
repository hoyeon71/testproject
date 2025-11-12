<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	  
// 	String[] aGrp 	= CommonUtil.getMessage("SVR.SYS.GB").split(",");
	String[] aGb 	= CommonUtil.getMessage("SVR.OS.GB").split(",");
	String[] aTmp 	= CommonUtil.getMessage("CATEGORY.GB.05.GB").split(","); //ADMIN.CATEGORY.GB.05.GB
	String cg = "WORK";
	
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

<div id="leftTree_A05_User" >

<ul  >
<%

	for(int i=0;i<aTmp.length;i++){
		out.println("<li id='tree_01_cg' class='expanded folder'>시스템구분<ul>"); // 펼쳐진 트리구조를 위해 cg foldef → expanded folder 변경
		
		out.println("<li id='tree_01_all' ><span><a href='#' ><span onclick=\"postHref('" + sContextPath + "/works.do?c=a0501_s','_self');\" >전체</span></a></span></li>");
		out.println("<li id='tree_01_N/A' ><span><a href='#' ><span onclick=\"postHref('" + sContextPath + "/works.do?c=a0501_s&s_svr_grp=N/A','_self');\" >N/A</span></a></span></li>");
	 	for(int n=0;n<sGI.length;n++){
	 		out.println("<li id='tree_01_" + sGI[n] + "' ><span><a href='#' ><span onclick=\"postHref('" + sContextPath + "/works.do?c=a0501_s&s_svr_grp="+ sGI[n] +"','_self');\" > " + sGN[n] + "</span></a></span></li>");
	 	}
	 	out.println("</ul></li>");
	 	
	 	out.println("<li id='tree_02_cg' class='cg folder'>OS구분<ul>");
	 	
	 	out.println("<li id='tree_02_all' ><span><a href='#' ><span onclick=\"postHref('" + sContextPath + "/works.do?c=a0501_s','_self');\" >전체</span></a></span></li>");
		out.println("<li id='tree_02_N/A' ><span><a href='#' ><span onclick=\"postHref('" + sContextPath + "/works.do?c=a0501_s&s_os_grp=N/A','_self');\" >N/A</span></a></span></li>");
	 	for(int n=0;n<aGb.length;n++){
	 		out.println("<li id='tree_02_" + aGb[n] + "' ><span><a href='#' ><span onclick=\"postHref('" + sContextPath + "/works.do?c=a0501_s&s_os_grp=" + aGb[n] + "','_self');\" > " + CommonUtil.getMessage("SVR.OS.GB."+aGb[n]+".NM") + "</span></a></span></li>");
	 	}
	 	out.println("</ul></li>");
	}
	
%>
</ul>
</div>

</div>
<%
	
%>


<script type='text/javascript'>

var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_A05_User > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_A05_User').data('init')!='Y'){
			$('#leftTree_A05_User').data('init','Y');
			
			var tree = $('#leftTree_A05_User').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};
$('#leftTree_A05_User > ul').height(2000).css('overflowX','hidden');
$("#leftTree_A05_User").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_A05_User"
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
