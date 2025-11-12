<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String sTmp = "";
	
	String cg = "WORK";
	
	String aGb[] = CommonUtil.getMessage("CATEGORY.GB.18.GB").split(",");
// 	String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	List<CommonBean> wList = CommonUtil.getCustomCodeAndList("JOB_WORK"
								,new String[]{"s_use_yn","s_c_etc_4","group_cd","dept_cd","ss_user_gb"}
								,new String[]{"Y",s_job_kind,SS_GROUP_CD,SS_DEPT_CD,SS_USER_GB}
	);
	
	String removeTree = "";
	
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
<div id="leftTree_C18" >
<%
	out.println("<ul>"); // ul 1
	//aGLb = ARR CATEGORY LEFT GB / aGLbNm = ARR CATEGORY LEFT GB NM			
	String aGLb[] = CommonUtil.getMessage("CATEGORY.LEFT.0203").split(",");
	String aGLbNm[] = CommonUtil.getMessage("CATEGORY.LEFT.0203.NM").split(",");
	//대메뉴
	for(int i = 0; i < aGLb.length; i++) {
		out.println("<li id='tree_" + aGLb[i] + "' class='expanded folder'>" + aGLbNm[i] + ""); // li 1
		out.println("<ul>"); // ul 2
		
		//소메뉴
		//aGLSb = ARR CATEGORY LEFT SUB GB / aGLSbNm = ARR CATEGORY LEFT SUB GB NM
		String[] aGLSb = CommonUtil.getMessage("CATEGORY.LEFT.0203." + aGLb[i]).split(",");
		String[] aLink = CommonUtil.getMessage("CATEGORY.LEFT.0203." + aGLb[i] + ".LINK").split(",");
		for(int j = 0; j < aGLSb.length; j++){
			if(aGLSb[j].equals("SVR.SYS.GB")) {
				removeTree += aGLb[i] + "_" + aLink[j] + ",";
// 				String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
				for(int jj = 0; jj < sGI.length; jj++){
					if("DR".equals(s_job_kind) && !sGI[jj].startsWith("DR-")) continue;
					// li 1 /li 1
					out.println("<li id='tree_" + aGLb[i] + "_" + aLink[j] + "_" + sGI[jj] + "' ><span><a href='#' ><span onclick=\"postHref('" + sContextPath + "/works.do?c=c" + aLink[j] + "&s_job_kind=" + s_job_kind + "&menuBNm='+encodeURIComponent('"+menuBNm+"')+'&s_svr_cg=" + cg + "&s_svr_grp='+encodeURIComponent('" + sGI[jj] + "'),'_self');\" >" +  sGN[jj] +  "</span></a></span></li>");
				}
				out.println("</ul></li>"); // /ul 2 /li 1
			}
			
			if(aGLSb[j].equals("SVR.SYS.GB_W")) {
				removeTree += aGLb[i] + "_" + aLink[j] + ",";
// 				String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
				for(int jj = 0; jj < sGI.length; jj++){
					if("DR".equals(s_job_kind) && !sGI[jj].startsWith("DR-")) continue;
					// li 1 /li 1
// 					out.println("<li id='tree_" + aGLb[i] + "_" + aLink[j] + "_" + aGrp[jj] + "' class='grp folder' ><span><a href='#' ><span onclick=\"postHref('" + sContextPath + "/works.do?c=c" + aLink[j] + "&s_svr_cg=" + cg + "&s_svr_grp='+encodeURIComponent('" + aGrp[jj] + "'),'_self');\" >" + CommonUtil.getMessage("SVR.SYS.GB." + aGrp[jj] + "") + "</span></a></span><ul></ul></li>");
					out.println("<li id='tree_" + aGLb[i] + "_" + aLink[j] + "_" + sGI[jj] + "' class='grp folder' >" + sGN[jj] + "<ul></ul></li>");
				}
				
				out.println("</ul></li>"); // /ul 2 /li 1
				
				String work_grp_before = "";
				String addUrl = "";
				String s_sys = "";
				out.println("<script type='text/javascript'>");
				for(int jj2 = 0; jj2 < wList.size(); jj2++){
					CommonBean bean = wList.get(jj2);
					String job_work = CommonUtil.isNull(bean.getC_cd());
					String job_work_nm = CommonUtil.isNull(bean.getC_nm());
					String svr_grp = CommonUtil.isNull(bean.getC_etc_5());
					String work_grp = CommonUtil.isNull(bean.getC_etc_6());
	//			 		if(!svr_grp.equals(aGrp[n])) continue;
					
					if( !"".equals(work_grp) ) {
						
						if(!work_grp.equals(work_grp_before)) {
							work_grp_before = work_grp;
							sTmp = "<li id='tree_" + aGLb[i] + "_" + aLink[j] + "_" + svr_grp + "_" + work_grp + "' class='grps folder'>" + work_grp + "<ul>";
							
					 		sTmp += "<li id='tree_" + aGLb[i] + "_" + aGLSb[j] + "_" + svr_grp + "_" + work_grp + job_work + "' ><span><a href='#' >"
					 			+ "<span onclick=\\\"postHref('" + sContextPath + "/works.do?c=c" + aLink[j] +"&s_job_kind=" + s_job_kind +  "&s_category='+encodeURIComponent('"+work_grp+"')+'&s_svr_cg="
								+ cg  + "&s_job_work=" + job_work + "&menuBNm='+encodeURIComponent('"+menuBNm+"')+'&s_svr_grp='+encodeURIComponent('" + svr_grp + "'),'_self');\\\" >" + job_work_nm
								+ "</span></a></span></li>";
								
							sTmp += "</ul></li>";
							
							out.println("$('#tree_" + aGLb[i] + "_" + aLink[j] + "_" + svr_grp + "').children('ul:eq(0)').append(\""+sTmp+"\");");
						} else {
							sTmp = "<li id='tree_" + aGLb[i] + "_" + aLink[j] + "_" + svr_grp + "_" + work_grp + job_work + "' ><span><a href='#' >"
								+ "<span onclick=\\\"postHref('" + sContextPath + "/works.do?c=c" + aLink[j] +"&s_job_kind=" + s_job_kind + "&s_category='+encodeURIComponent('"+work_grp+"')+'&s_svr_cg="
								+ cg  + "&s_job_work=" + job_work + "&menuBNm='+encodeURIComponent('"+menuBNm+"')+'&s_svr_grp='+encodeURIComponent('" + svr_grp + "'),'_self');\\\" >" + job_work_nm
								+ "</span></a></span></li>";
							
							out.println("$('#tree_" + aGLb[i] + "_" + aLink[j] + "_" + svr_grp + "_" + work_grp + "').children('ul:eq(0)').append(\""+sTmp+"\");");
						}
							
					} else {
						
						sTmp = "<li id='tree_" + aGLb[i] + "_" + aLink[j] + "_" + svr_grp + "_" + job_work + "' ><span><a href='#' >"
							+"<span onclick=\\\"postHref('" + sContextPath + "/works.do?c=c" + aLink[j] +"&s_job_kind=" + s_job_kind + "&s_category='+encodeURIComponent('"+work_grp+"')+'&s_svr_cg="
							+ cg + "&s_job_work=" + job_work + "&menuBNm='+encodeURIComponent('"+menuBNm+"')+'&s_svr_grp='+encodeURIComponent('" + svr_grp + "'),'_self');\\\" >" + job_work_nm  + "</span></a></span></li>";

							out.println("$('#tree_" + aGLb[i] + "_" + aLink[j] + "_" + svr_grp + "').children('ul:eq(0)').append(\""+sTmp+"\");");
					}
					
				}
				out.println("</script>");
			}
			
		}
	}
	out.println("</ul>"); // /ul 1
%>
</div>
</div>

<script type='text/javascript'>
<%
// String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
HashSet<String> dupliStr = new HashSet<String>();
HashSet<String> dupliStr2 = new HashSet<String>();
String[] aRemoveTree = removeTree.split(",");
for(int n=0;n<sGI.length;n++){
	boolean bChk = false;
	for(int i=0;i<wList.size();i++){
		CommonBean bean = wList.get(i);
		String job_work = CommonUtil.isNull(bean.getC_cd());
		String svr_grp = CommonUtil.isNull(bean.getC_etc_5());
		String work_grp = CommonUtil.isNull(bean.getC_etc_6());
		if(!svr_grp.equals(sGI[n])) continue;
		
		if(!"99".equals(SS_USER_GB) && !"98".equals(SS_USER_GB) ){
			List<String> chkUserGbs = CommonUtil.toArrayList(CommonUtil.isNull(bean.getC_etc_1()).split(","));
// 			String group_cd 		= CommonUtil.isNull(bean.getGroup_cd());
// 			String group_dept_cd 	= CommonUtil.isNull(bean.getGroup_dept_cd());
			
// 			if( !group_cd.equals(SS_GROUP_CD) && !group_dept_cd.equals(SS_DEPT_CD) ){
// // 				out.println("$('#tree_grp_"+aGrp[n]+"_"+bean.getC_cd()+",#tree_grps_"+aGrp[n]+"_"+bean.getC_cd()+"').remove();");
// 				for(int j = 0; j < aRemoveTree.length; j++) {
// 					out.println("$('#tree_" + aRemoveTree[i] + "_" + svr_grp + "_" + work_grp + "_" + job_work + "').remove();");
// 					out.println("$('#tree_" + aRemoveTree[i] + "_" + svr_grp + "_" + job_work + "').remove();");
// 				}
// 				continue;
// 			}
			if(chkUserGbs.contains(SS_USER_GB)){
// 				out.println("$('#tree_grp_"+aGrp[n]+"_"+bean.getC_cd()+",#tree_grps_"+aGrp[n]+"_"+bean.getC_cd()+"').remove();");
				for(int j = 0; j < aRemoveTree.length; j++) {
					out.println("$('#tree_" + aRemoveTree[i] + "_" + svr_grp + "_" + work_grp + "_" + job_work + "').remove();");
					out.println("$('#tree_" + aRemoveTree[i] + "_" + svr_grp + "_" + job_work + "').remove();");
				}
				continue;
			}
		}
		if(svr_grp.equals(sGI[n])){
			if(!("DR".equals(s_job_kind) && !sGI[n].startsWith("DR-"))){
				dupliStr.add(svr_grp);
				
				if( !"".equals(work_grp) ) {
					dupliStr2.add(work_grp);
				}
			}
			bChk = true;
		}
	}
	if(!bChk){
		for(int i = 0; i < aRemoveTree.length; i++) {
			out.println("$('#tree_"  + aRemoveTree[i] + "_" + sGI[n] + "').remove();");
		}
	}
}
String category = "";
if(dupliStr.size() == 1){
	Iterator<String> it = dupliStr.iterator();
	category = it.next();
	
	out.println("$('#tree_0102_1802" + "_" + category +"').attr('class','expanded folder');");
}

if(dupliStr.size() == 1 && dupliStr2.size() == 1){
	Iterator<String> it2 = dupliStr2.iterator();
	String category2 = it2.next();
	out.println("$('#tree_0102_1802" + "_" + category + "_" + category2 +"').attr('class','expanded folder');");
}
%>


var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_C18 > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_C18').data('init')!='Y'){
			$('#leftTree_C18').data('init','Y');
			
			var tree = $('#leftTree_C18').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};

$('#leftTree_C18 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_C18").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_C18"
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