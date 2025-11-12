<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String sTmp = "";
	
	String cg = "WORK";
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	
	String[] aGrp = null;
	String addUrl = "";
	List<CommonBean> wList = null;
	if("CTM".equals(s_job_kind)){
		aGrp = CommonUtil.getMessage("CTM.GB").split(",");
		addUrl = "_ctm";
		
		wList = CommonUtil.getCustomCodeAndList("CTM_JOB_WORK"
				,new String[]{"s_use_yn"}
				,new String[]{"Y"}
				);
	}else{
// 		aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
		
		wList = CommonUtil.getCustomCodeAndList("JOB_WORK"
				,new String[]{"s_use_yn","s_c_etc_4","group_cd","dept_cd","ss_user_gb"}
				,new String[]{"Y",s_job_kind,SS_GROUP_CD,SS_DEPT_CD,SS_USER_GB}
				);
	}
	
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
	
	/*서브 타이틀 변수 */
	String menuBNm = CommonUtil.isNull(paramMap.get("menuBNm"));
%>


<div style='padding:3px;'>

<div id="leftTree_C19_<%=s_job_kind %>" >
<ul  >
	<li id='tree_cg' class='cg folder'>시스템별수행현황<ul>  <%-- <%=CommonUtil.getMessage("CATEGORY.GB.19.GB.1902") %> --%>
<%
	for(int n=0;n<sGI.length;n++){
		if("DR".equals(s_job_kind) && !sGI[n].startsWith("DR-")) continue;
		
		String nm = "";
		String s_sys = "";
		if("CTM".equals(s_job_kind)){
			nm = CommonUtil.getMessage("CTM."+aGrp[n]+".NM");
			s_sys = "s_data_center";
		}else{
// 			nm = CommonUtil.getMessage("SVR.SYS.GB."+aGrp[n]+"");
			s_sys = "s_svr_grp";
		}
%>
	<li id='tree_<%=sGI[n] %>' ><span><a href='#' ><span onclick="postHref('<%=sContextPath%>/works.do?c=c1902<%=addUrl %>&s_svr_cg=<%=cg %>&s_job_kind=<%=s_job_kind %>&<%=s_sys %>='+encodeURIComponent('<%=sGI[n] %>'),'_self');" > <%=sGN[n] %></span></a></span></li>
<%
	}
%>
	</ul></li>
<%	
	out.println("<li class='folder'><span>시스템구분</span><ul>");
	for(int n=0;n<sGI.length;n++){
		if("DR".equals(s_job_kind) && !sGI[n].startsWith("DR-")) continue;
		
		String nm = "";
		String s_sys = "";
		if("CTM".equals(s_job_kind)){
			nm = CommonUtil.getMessage("CTM."+aGrp[n]+".NM");
			s_sys = "s_data_center";
		}else{
// 			nm = CommonUtil.getMessage("SVR.SYS.GB."+aGrp[n]+"");
			s_sys = "s_svr_grp";
		}
%>
		<li id='tree_grp_<%=sGI[n] %>' class='grp folder'><%=sGN[n] %><ul>
<%-- 	핵심배치 숨김 처리	
		<%if(!"IPL".equals(s_job_kind)){ %>
			<li id='tree_M_<%=sGI[n] %>_M' ><span><a href='#' ><span style='color:#368AFF;font-size:13px;' onclick="postHref('<%=sContextPath%>/works.do?c=c1901<%=addUrl %>&s_job_kind=<%=s_job_kind %>&s_job_class=M&<%=s_sys %>='+encodeURIComponent('<%=sGI[n] %>'),'_self');" > <%=CommonUtil.getMessage("JOB.MAIN.NM") %></span></a></span></li>
		<%} %> --%>
<%
		List<String> aGrp_s = new ArrayList<String>();
		for(int i=0;i<wList.size();i++){
			CommonBean bean = wList.get(i);
			String svr_grp = CommonUtil.isNull(bean.getC_etc_5());
			String work_grp = CommonUtil.isNull(bean.getC_etc_6());
			if(!svr_grp.equals(sGI[n])) continue;
			if(!"".equals(work_grp) && !aGrp_s.contains(work_grp)) aGrp_s.add(work_grp);
		}
		for(int j=0;j<aGrp_s.size();j++){
			out.println("<li id='tree_grps_"+aGrp_s.get(j)+"' class='grps folder'>"+aGrp_s.get(j)+"<ul>");
			for(int i=0;i<wList.size();i++){
				CommonBean bean = wList.get(i);
				String job_work = CommonUtil.isNull(bean.getC_cd());
				String job_work_nm = CommonUtil.isNull(bean.getC_nm());
				String svr_grp = CommonUtil.isNull(bean.getC_etc_5());
				String work_grp = CommonUtil.isNull(bean.getC_etc_6());
				if(!svr_grp.equals(sGI[n])) continue;
				if(!work_grp.equals(aGrp_s.get(j))) continue;
		%>			
			<li id='tree_grps_<%=sGI[n] %>_<%=job_work %>' ><span><a href='#' ><span onclick="postHref('<%=sContextPath%>/works.do?c=c1901<%=addUrl %>&s_job_kind=<%=s_job_kind %>&s_job_work=<%=job_work %>&<%=s_sys %>='+encodeURIComponent('<%=sGI[n] %>'),'_self');" > <%=job_work_nm %></span></a></span></li>
		<%				
			}
			out.println("</ul></li>");
		}
		for(int i=0;i<wList.size();i++){
			CommonBean bean = wList.get(i);
			String job_work = CommonUtil.isNull(bean.getC_cd());
			String job_work_nm = CommonUtil.isNull(bean.getC_nm());
			String svr_grp = CommonUtil.isNull(bean.getC_etc_5());
			if(!svr_grp.equals(sGI[n])) continue;
			
			String work_grp = CommonUtil.isNull(bean.getC_etc_6());
			if(aGrp_s.contains(work_grp)) continue;
%>			
			<li id='tree_grp_<%=sGI[n] %>_<%=job_work %>' ><span><a href='#' ><span onclick="postHref('<%=sContextPath%>/works.do?c=c1901<%=addUrl %>&s_job_kind=<%=s_job_kind %>&s_job_work=<%=job_work %>&<%=s_sys %>='+encodeURIComponent('<%=sGI[n] %>'),'_self');" > <%=job_work_nm %></span></a></span></li>
<%
		} 
%>			
		</ul></li>
<%} 
	out.println("</ul></li>");
%>	
</ul>
</div>

</div>

<script type='text/javascript'>
<%
for(int n=0;n<sGI.length;n++){
	boolean bChk = false;
	for(int i=0;i<wList.size();i++){
		CommonBean bean = wList.get(i);
		String svr_grp = CommonUtil.isNull(bean.getC_etc_5());
		
		if(!svr_grp.equals(sGI[n])) continue;
		
		if(!"99".equals(SS_USER_GB) && !"98".equals(SS_USER_GB) ){
			List<String> chkUserGbs = CommonUtil.toArrayList(CommonUtil.isNull(bean.getC_etc_1()).split(","));
			String group_cd 		= CommonUtil.isNull(bean.getGroup_cd(), "-1");
			String group_dept_cd 	= CommonUtil.isNull(bean.getGroup_dept_cd(), "-1");
			
			if( !group_cd.equals(SS_GROUP_CD) && !group_dept_cd.equals(SS_DEPT_CD) ){
				out.println("$('#tree_grp_"+sGI[n]+"_"+bean.getC_cd()+",#tree_grps_"+sGI[n]+"_"+bean.getC_cd()+"').remove();");
				continue;
			}
			if(chkUserGbs.contains(SS_USER_GB)){
				out.println("$('#tree_grp_"+sGI[n]+"_"+bean.getC_cd()+",#tree_grps_"+sGI[n]+"_"+bean.getC_cd()+"').remove();");
				continue;
			}
		}
		
		if(svr_grp.equals(sGI[n])) bChk = true;
	}
	if(!bChk){
		out.println("$('#tree_c_"+sGI[n]+"').remove();");
		out.println("$('#tree_u_"+sGI[n]+"').remove();");
		out.println("$('#tree_"+sGI[n]+"').remove();");
		out.println("$('#tree_grp_"+sGI[n]+"').remove();");
	}
}
%>
$('.grps.folder').each(function(){
	if($(this).find('li').length<1) $(this).remove();
});

var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_C19_<%=s_job_kind %> > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_C19_<%=s_job_kind %>').data('init')!='Y'){
			$('#leftTree_C19_<%=s_job_kind %>').data('init','Y');
			
			var tree = $('#leftTree_C19_<%=s_job_kind %>').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};

$('#leftTree_C19_<%=s_job_kind %> > ul').height(2000).css('overflowX','hidden');
$("#leftTree_C19_<%=s_job_kind %>").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_C14_<%=s_job_kind %>"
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