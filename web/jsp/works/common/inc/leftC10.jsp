<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb[] = null;
	String sTmp = "";
	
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
	
	String s_job_gb = CommonUtil.isNull(paramMap.get("s_job_gb"));
	String addParam = "";
	if(s_job_kind.equals("CHK_L")) {
		addParam = "&s_job_gb=" + s_job_gb;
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
%>


<div style='padding:3px;'>

<div id="leftTree_C10_<%=s_job_kind %>" >
<ul  >
	
<%-- 
	<li id='tree_cg' class='cg folder'>시스템별수행현황<ul>  
<%
	for(int n=0;n<aGrp.length;n++){
		if("DR".equals(s_job_kind) && !aGrp[n].startsWith("DR-")) continue;
		
		String nm = "";
		String s_sys = "";
		if("CTM".equals(s_job_kind)){
			nm = CommonUtil.getMessage("CTM."+aGrp[n]+".NM");
			s_sys = "s_data_center";
		}else{
			nm = CommonUtil.getMessage("SVR.SYS.GB."+aGrp[n]+"");
			s_sys = "s_svr_grp";
		}
%>
	<li id='tree_<%=aGrp[n] %>' ><span>
		<div style='float:left;width:80px;'>
		<a href='#' ><span onclick="postHref('<%=sContextPath%>/works.do?c=c1201<%=addUrl %>&s_del_yn=N&s_graph_group=Y&s_job_kind=<%=s_job_kind %><%=addParam %>&s_user_cd=<%=SS_USER_CD %>&<%=s_sys %>='+encodeURIComponent('<%=aGrp[n] %>'),'_self');" > <%=nm %></span></a>
		</div>
		<%if("CTM".equals(s_job_kind)||"NORMAL".equals(s_job_kind)){ %>
			 [ <a href='#' ><span style='color:#368AFF;font-size:13px;' onclick="postHref('<%=sContextPath%>/works.do?c=c1201<%=addUrl %>&s_del_yn=N&s_graph_group=Y&s_job_kind=<%=s_job_kind %><%=addParam %>&s_op_yn=Y&<%=s_sys %>='+encodeURIComponent('<%=aGrp[n] %>'),'_self');" >OP조회</span></a> ]
		<%} %>
		<div style='clear:both;'>
	</span></li>
<%
	}
%>
	</ul></li> 
--%>
	
	<%-- <li class='expanded folder'><span><a href='#' ><span onclick="postHref('<%=sContextPath%>/works.do?c=c1510<%=addUrl %>&s_del_yn=N&s_job_kind=<%=s_job_kind %><%=addParam %>&s_user_cd=<%=SS_USER_CD %>','_self');" >시스템구분</span></a></span><ul> --%>
	<li class='expanded folder'><span>시스템구분</span><ul>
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
		<%-- <li id='tree_grp_<%=aGrp[n] %>' class='grp folder'><%=nm %><ul> --%>
		<li id='tree_grp_<%=sGI[n] %>' class='grp folder' ><span>
		<!-- <div style='float:left;width:80px;'> -->
			<%-- <a href='#' ><span onclick="postHref('<%=sContextPath%>/works.do?c=c1510<%=addUrl %>&s_del_yn=N&s_job_kind=<%=s_job_kind %><%=addParam %>&s_user_cd=<%=SS_USER_CD %>&<%=s_sys %>='+encodeURIComponent('<%=aGrp[n] %>'),'_self');" > <%=nm %></span></a> --%>
			<span><%=sGN[n] %></span>
		<!-- 	</div> -->
			<%-- <%if("CTM".equals(s_job_kind)||"NORMAL".equals(s_job_kind)){ %>
				 [ <a href='#' ><span style='color:#368AFF;font-size:13px;' onclick="postHref('<%=sContextPath%>/works.do?c=c1201<%=addUrl %>&s_user_cd=<%=SS_USER_CD %>&s_del_yn=N&s_job_kind=<%=s_job_kind %><%=addParam %>&s_op_yn=Y&<%=s_sys %>='+encodeURIComponent('<%=aGrp[n] %>'),'_self');" >OP조회</span></a> ]
			<%} %> --%>
			<!-- <div style='clear:both;'> -->
		</span><ul>
		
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
%>
			<%-- <li id='tree_grps_<%= aGrp_s.get(j)%>' class='grps folder'><%= aGrp_s.get(j)%><ul> --%>
			<li id='tree_grps_<%= aGrp_s.get(j)%>' class='grps folder'><span><a href='#' ><span onclick="postHref('<%=sContextPath%>/works.do?c=c1510<%=addUrl %>&s_user_cd=<%=SS_USER_CD %>&category=<%=aGrp_s.get(j)%>&s_del_yn=N&s_job_kind=<%=s_job_kind %><%=addParam %>&<%=s_sys %>='+encodeURIComponent('<%=sGI[n] %>'),'_self');" ><%= aGrp_s.get(j)%></span></a></span><ul>
			
<%					
			for(int i=0;i<wList.size();i++){
				CommonBean bean = wList.get(i);
				String job_work = CommonUtil.isNull(bean.getC_cd());
				String job_work_nm = CommonUtil.isNull(bean.getC_nm());
				String svr_grp = CommonUtil.isNull(bean.getC_etc_5());
				String work_grp = CommonUtil.isNull(bean.getC_etc_6());
				if(!svr_grp.equals(sGI[n])) continue;
				if(!work_grp.equals(aGrp_s.get(j))) continue;
%>			
			<li id='tree_grps_<%=sGI[n] %>_<%=job_work %>' ><span><a href='#' ><span onclick="postHref('<%=sContextPath%>/works.do?c=c1510<%=addUrl %>&s_graph_group=Y&s_user_cd=<%=SS_USER_CD %>&s_del_yn=N&s_job_kind=<%=s_job_kind %><%=addParam %>&s_job_work=<%=job_work %>&<%=s_sys %>='+encodeURIComponent('<%=sGI[n] %>'),'_self');" > <%=job_work_nm %></span></a></span></li>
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
			<li id='tree_grp_<%=sGI[n] %>_<%=job_work %>' ><span><a href='#' ><span onclick="postHref('<%=sContextPath%>/works.do?c=c1510<%=addUrl %>&s_user_cd=<%=SS_USER_CD %>&s_graph_group=Y&s_del_yn=N&s_job_kind=<%=s_job_kind %><%=addParam %>&s_job_work=<%=job_work %>&<%=s_sys %>='+encodeURIComponent('<%=sGI[n] %>'),'_self');" > <%=job_work_nm %></span></a></span></li>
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
HashSet<String> dupliStr2 = new HashSet<String>();
for(int n=0;n<sGI.length;n++){
	boolean bChk = false;
	for(int i=0;i<wList.size();i++){
		CommonBean bean = wList.get(i);
		String svr_grp = CommonUtil.isNull(bean.getC_etc_5());
		String work_grp = CommonUtil.isNull(bean.getC_etc_6());
		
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
			if(!("DR".equals(s_job_kind) && !sGI[n].startsWith("DR-"))){
				dupliStr.add(svr_grp);
			}
			if( !"".equals(work_grp) ) {
				dupliStr2.add(work_grp);
			}
			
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

String menu = "";
if(dupliStr.size() == 1){
	Iterator<String> it = dupliStr.iterator();
	menu = it.next();
	out.println("$('#tree_grp_"+ menu +"').attr('class','expanded folder');");
}

if(dupliStr.size() == 1 && dupliStr2.size() == 1){
	Iterator<String> it2 = dupliStr2.iterator();
	String category = it2.next();
	out.println("$('#tree_grps_"+ category +"').attr('class','expanded folder');");
}
%>
$('.grps.folder').each(function(){
	if($(this).find('li').length<1) $(this).remove();
});

var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_C10_<%=s_job_kind %> > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_C10_<%=s_job_kind %>').data('init')!='Y'){
			$('#leftTree_C10_<%=s_job_kind %>').data('init','Y');
			
			var tree = $('#leftTree_C10_<%=s_job_kind %>').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};

$('#leftTree_C10_<%=s_job_kind %> > ul').height(2000).css('overflowX','hidden');
$("#leftTree_C10_<%=s_job_kind %>").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_C10_<%=s_job_kind %>"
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
