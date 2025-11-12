<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb[] = null;
	String sTmp = "";
	
	String cg = "WORK";
	
	String s_job_kind = "CHK_N";
	
	String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
	
	List<CommonBean> wList = CommonUtil.getCustomCodeAndList("JOB_WORK"
																,new String[]{"s_use_yn","s_c_etc_4","group_cd","dept_cd","ss_user_gb"}
																,new String[]{"Y",s_job_kind,SS_GROUP_CD,SS_DEPT_CD,SS_USER_GB}
																);
	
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

<div id="leftTree_C17" >
<ul  >
	<%-- <li ><span><a href='#' ><span onclick="postHref('<%=sContextPath%>/works.do?c=c1702&s_job_kind=<%=s_job_kind %>','_self');" > <%=CommonUtil.getMessage("CATEGORY.GB.17.GB.1702") %></span></a></span></li> --%>	  
	<li id='tree_cg2' class='expanded folder'><span>시스템구분</span><ul>
<%	
	for(int n=0;n<sGI.length;n++){
%>
		<li id='tree_grp_<%=sGI[n] %>' class='grp folder'><%=sGN[n] %><ul>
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
			if(aGrp_s.size() == 1){
				out.println("<li id='tree_grps_"+aGrp_s.get(j)+"' class='expanded folder'>"+aGrp_s.get(j)+"<ul>");
			}else{
				out.println("<li id='tree_grps_"+aGrp_s.get(j)+"' class='grps folder'>"+aGrp_s.get(j)+"<ul>");
			}
			for(int i=0;i<wList.size();i++){
				CommonBean bean = wList.get(i);
				String job_work = CommonUtil.isNull(bean.getC_cd());
				String job_work_nm = CommonUtil.isNull(bean.getC_nm());
				String svr_grp = CommonUtil.isNull(bean.getC_etc_5());
				String work_grp = CommonUtil.isNull(bean.getC_etc_6());
				if(!svr_grp.equals(sGI[n])) continue;
				if(!work_grp.equals(aGrp_s.get(j))) continue;
		%>			
			<li id='tree_grps_<%=sGI[n] %>_<%=job_work %>' ><span><a href='#' ><span onclick="postHref('<%=sContextPath%>/works.do?c=c1701&s_job_kind=<%=s_job_kind %>&s_job_work=<%=job_work %>&s_svr_grp='+encodeURIComponent('<%=sGI[n] %>'),'_self');" > <%=job_work_nm %></span></a></span></li>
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
			<li id='tree_grp_<%=sGI[n] %>_<%=job_work %>' ><span><a href='#' ><span onclick="postHref('<%=sContextPath%>/works.do?c=c1701&s_job_kind=<%=s_job_kind %>&s_job_work=<%=job_work %>&s_svr_grp='+encodeURIComponent('<%=sGI[n] %>'),'_self');" > <%=job_work_nm %></span></a></span></li>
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
HashSet<String> dupliStr = new HashSet<String>();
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
		
		if(svr_grp.equals(sGI[n])){
			dupliStr.add(svr_grp);
			bChk = true;
		}
	}
	if(!bChk){
		out.println("$('#tree_c_"+sGI[n]+"').remove();");
		out.println("$('#tree_u_"+sGI[n]+"').remove();");
		out.println("$('#tree_"+sGI[n]+"').remove();");
		out.println("$('#tree_grp_"+sGI[n]+"').remove();");
	}
}

if(dupliStr.size() == 1){
	Iterator<String> it = dupliStr.iterator();
	out.println("$('#tree_grp_"+it.next()+"').attr('class','expanded folder');");
}
%>
$('.grps.folder').each(function(){
	if($(this).find('li').length<1) $(this).remove();
});

var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_C17 > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_C17').data('init')!='Y'){
			$('#leftTree_C17').data('init','Y');
			
			var tree = $('#leftTree_C17').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};

$('#leftTree_C17 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_C17").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_C17"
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