<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="com.ghayoun.ctm.xml.DoSysoutData"%>
<%@page import="com.ghayoun.common.util.CommonUtil"%>
<%@page import="com.ghayoun.works.domain.CommonBean"%>
<%@page import="java.util.List"%>
<%@ page import="javax.servlet.http.HttpServletRequest" %>
<%@ page import="javax.servlet.http.HttpServletResponse" %>

<%

List<CommonBean> sitemap_subMenuList = (List)request.getAttribute("SubMenuList");

for(int i = 0; sitemap_subMenuList != null & i < sitemap_subMenuList.size(); i++) {
	CommonBean sitemap_subMenuBean = sitemap_subMenuList.get(i);
	
	String sitemap_menuId 	= CommonUtil.isNull(sitemap_subMenuBean.getMenu_id());
	String sitemap_sort 	= CommonUtil.isNull(sitemap_subMenuBean.getSort());
	String sitemap_menuMnM 	= CommonUtil.isNull(sitemap_subMenuBean.getMenu_m_nm());
	String sitemap_id		= sitemap_menuId + "0" + sitemap_sort;
	
	out.println("<div id='dl_sitemap_" + sitemap_id + "' style='overflow:hidden;display:none;padding:0;'>");
	out.println("<iframe id='if_sitemap_" + sitemap_id + "' name='if_sitemap_" + sitemap_id + "' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder='0'  ></iframe>");
	out.println("</div>");
	out.println("");
}

String sitemap_sContextPath = request.getContextPath();

%>

<!-- site map -->
<div class="fullmenu" style="display: block;">
	<div class="full_btn">
    <div class="logo"><img id="logo_img" src="/imgs/top/logo_bank.png" alt="부산은행">
	</div>
    <img id="logo_img" src="/imgs/top/ezra_sitemap_logo.png" alt="EzRA(Ez Reboot Automation)">
            <a href="#" class="btn_fullmenu_close"><img src="/imgs/top/menu_close.gif" alt="닫기"></a></div>

	<div class="full_in">
<% 
	String site_beforeMenuM = "";
	//대메뉴
	for(int i = 0; sitemap_subMenuList != null & i < sitemap_subMenuList.size(); i++) {
		CommonBean site_subMenuBean = sitemap_subMenuList.get(i);
		
		String site_menuMCd 		= CommonUtil.isNull(site_subMenuBean.getMenu_m_cd());
		String site_menuMNm 		= CommonUtil.isNull(site_subMenuBean.getMenu_m_nm());
		
		String site_menuMAuth		= CommonUtil.isNull(site_subMenuBean.getMenu_m_auth());
		String site_menuBAuth		= CommonUtil.isNull(site_subMenuBean.getMenu_b_auth());
		
		if(site_menuMAuth.equals("1") || site_menuBAuth.equals("1")) continue;
		
		if( (site_menuMNm.equals("관리자") || site_menuMNm.equals("환경설정")) && !"99".equals(request.getSession().getAttribute("SS_USER_GB"))) {
			continue;
		}
		
		if(!site_beforeMenuM.equals(site_menuMCd)) {
			site_beforeMenuM = site_menuMCd;
%>
<!-- 		<div> -->
		<div style="width:15%;">
			<strong><%=site_menuMNm %></strong>
			<ul>
<% 
			//소메뉴
			for(int j = 0; sitemap_subMenuList != null & j < sitemap_subMenuList.size(); j++) {
				CommonBean site_subMenuBean_s = sitemap_subMenuList.get(j);
				
				String site_menuMCd_s 		= CommonUtil.isNull(site_subMenuBean_s.getMenu_m_cd());
				String site_menuMNm_s 		= CommonUtil.isNull(site_subMenuBean_s.getMenu_m_nm());
				String site_menuId_s		= CommonUtil.isNull(site_subMenuBean_s.getMenu_id());
				
				String site_menuBCd_s		= CommonUtil.isNull(site_subMenuBean_s.getMenu_b_cd());
				String site_menuBNm_s		= CommonUtil.isNull(site_subMenuBean_s.getMenu_b_nm());
				String site_menuLink_s		= CommonUtil.isNull(site_subMenuBean_s.getMenu_link());
				
				String site_menuMAuth_s		= CommonUtil.isNull(site_subMenuBean_s.getMenu_m_auth());
				String site_menuBAuth_s		= CommonUtil.isNull(site_subMenuBean_s.getMenu_b_auth());
				
				String site_sort_s 			= CommonUtil.isNull(site_subMenuBean_s.getSort());
				String site_id_s			= site_menuId_s + "0" + site_sort_s;
				
				String menuWidth 	= "1500";
				String menuHeight 	= "750";
				
				if(site_beforeMenuM.equals(site_menuMCd_s)){

					out.println("<li><a href='#'  class='sitemap_submenuLink' id='btn_sitemap_" +site_id_s + "'>" + site_menuBNm_s + "</a></li>");
					
					out.println("<script type='text/javascript'>");
					out.println("$('#btn_sitemap_" + site_id_s + "').css('cursor','pointer').unbind('click').click(function() {");

					if(site_menuLink_s.equals("미구현")) {
						out.println("alert('" + site_menuLink_s + "');");
					} else {
						out.println("if(dlMap.containsKey('dl_sitemap_" + site_id_s + "')) {");
						out.println("	dlFrontView('dl_sitemap_" + site_id_s + "');");
						out.println("} else {");
						out.println("	$('#if_sitemap_" + site_id_s + "').width(" + menuWidth + ").height(" + menuHeight + ");");
						out.println("	dlPopIframe01('dl_sitemap_" + site_id_s + "', '" + site_menuMNm_s + " > " + site_menuBNm_s + "', $('#if_sitemap_" + site_id_s + "').width(), $('#if_sitemap_" + site_id_s + "').height(), true, true, true, true);");
						out.println("	setTimeout(function(){");
						
						// 팝업을 닫을 때 id 가 필요해서 최초 팝업 열때 전달 파라미터에 id 추가 
						out.println("		$('#if_sitemap_" + site_id_s + "').attr('src','" + sitemap_sContextPath + site_menuLink_s + "&id="+site_id_s+"');");
						out.println("	}, 300);");
						out.println("}");
					}
					
					out.println("});");
					out.println("</script>");	
				}
			}
%>	            
			</ul>
		</div>
<%
		out.println("<script type='text/javascript'>");
			out.println("$('.sitemap_submenuLink').click(function(){");
				out.println("$('.sitemap').focus();");
				out.println("$('#layerPopup').hide();");
				out.println("return false;");
			out.println("});");
		out.println("</script>");	
		}
	}
	
%>		
	
		
	</div>
</div><!-- //.sitemap -->
