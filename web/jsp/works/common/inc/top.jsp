<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb[] = null;

	List<CommonBean> subMenuList = (List)request.getAttribute("SubMenuList");
	
	String theme = CommonUtil.isNull(paramMap.get("theme"));
	if(!"T".equals(theme)) return;
	
	List<String> lGrp = CommonUtil.toArrayList(CommonUtil.getMessage("CATEGORY.GRP").split(","));
	List<String> lGrpGb = null;
	List<Integer> chkList = new ArrayList<Integer>();
	
	for(int i = 0; subMenuList != null & i < subMenuList.size(); i++) {
		CommonBean subMenuBean = subMenuList.get(i);
		
		String menuId 	= CommonUtil.isNull(subMenuBean.getMenu_id());
		String sort 	= CommonUtil.isNull(subMenuBean.getSort());
		String id		= menuId + "0" + sort;
		
		out.println("<div id='dl_" + id + "' style='overflow:hidden;display:none;padding:0;'>");
		out.println("<iframe id='if_" + id + "' name='if_" + id + "' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder='0'  ></iframe>");
		out.println("</div>");
		out.println("");
	}
%>

<div id='ly_menu_dashboard' style='position:absolute;z-index:12999;display:none;' >
	<table width='228' border='0' cellpadding='0' cellspacing='0'>
		<tr>
			<td height='50' ><table width='228' border='0' cellpadding='0' cellspacing='0'>
				<tr>
					<td width='128' height='50' class='popup_t_top' >&nbsp;</td>
					<td height='50' class='popup_t_top1' >&nbsp;</td>
					<td width='24' height='50' class='popup_t_top2'>&nbsp;</td>
				</tr>
			</table></td>
		</tr>
		<tr>
			<td height='34'><table width='228' border='0' cellpadding='0' cellspacing='0' >
				<tr>
					<td width='24' height='34' class='popup_t_top_1'>&nbsp;</td>
					<td width='180' height='34' class='popup_t_top1_1' style='vertical-align:bottom;'>
						<div style='text-align:left;margin:0px 0px 7px 3px;color:#FFF; font-size:15px;font-weight:bold;'>DashBoard</div>
					</td>
					<td width='24' height='34' class='popup_t_top2_1'>&nbsp;</td>
				</tr>
			</table></td>
		</tr>
		<tr>
			<td style='vertical-align:top;'>
				<table width='228' border='0' cellpadding='0' cellspacing='0' >
					
					<%
					String aKindDash[] = CommonUtil.getMessage("JOB.KIND.DASH").split(",");
					for(int i=0;i<aKindDash.length;i++){
					%>
					<tr><td width='24' height='20' class='popup_t_middle'>&nbsp;</td>
						<td width='180' class='popup_t_middle1'>
						<a href='#' onclick="postHref('<%=sContextPath %>/common.do?c=c00&a=dashboard.<%=aKindDash[i] %>','_blank');" >
						<div style='padding-top:12px;height:18px;'>[DashBoard] <%=CommonUtil.getMessage("JOB.KIND."+aKindDash[i]) %></div></a>
						</td>
					<td width='24' class='popup_t_middle2'>&nbsp;</td></tr>
					
					<%}%>
					
				</table>
    		</td>
		</tr>
		<tr>
			<td height='59'><table width='228' border='0' cellpadding='0' cellspacing='0' >
				<tr>
					<td width='24' height='59' class='popup_t_bottom'>&nbsp;</td>
					<td width='180' height='59' class='popup_t_bottom1'>&nbsp;</td>
					<td width='24' height='59' class='popup_t_bottom2'>&nbsp;</td>
				</tr>
			</table></td>
		</tr>
	</table>
</div>

<div style='text-align:center;white-space: nowrap;' >
	<div class="header">
		<div class="top_logo">
			<img src="/imgs/top/bnk_logo.png" alt="" title="" id="btn_logo">
		</div>
		<div  class="top_worklist">
			<li class="view_work">
				<a class="worklist_link" href="#"><img src="/imgs/top/work_history.png" alt="작업창" title="작업창">
					<span>작업창</span>
					</a>
				<div class="arrow_box">
					<div class="worklist_popup">
						<!-- <div class="worklist_title">작업화면</div> -->
					</div>
				</div>
			 </li>
		</div>
<%
		out.println("<nav id='nav'>");
		out.println("<ul class='top-nav'>");
		
		String beforeMenuM = "";
		for(int i = 0; subMenuList != null & i < subMenuList.size(); i++) {
			CommonBean subMenuBean = subMenuList.get(i);
			
			String menuMCd 		= CommonUtil.isNull(subMenuBean.getMenu_m_cd());
			String menuMNm 		= CommonUtil.isNull(subMenuBean.getMenu_m_nm());
			String menuId 		= CommonUtil.isNull(subMenuBean.getMenu_id());
			
			String menuBCd 		= CommonUtil.isNull(subMenuBean.getMenu_b_cd());
			String menuBNm 		= CommonUtil.isNull(subMenuBean.getMenu_b_nm());
			String menuLink		= CommonUtil.isNull(subMenuBean.getMenu_link());
			
			String menuMAuth	= CommonUtil.isNull(subMenuBean.getMenu_m_auth());
			String menuBAuth	= CommonUtil.isNull(subMenuBean.getMenu_b_auth());
			
			String sort 	= CommonUtil.isNull(subMenuBean.getSort());
			String adminYn 	= CommonUtil.isNull(subMenuBean.getAdmin_yn());
			
			if(menuMAuth.equals("1") || menuBAuth.equals("1")) continue;
	
			String menuWidth 	= "1500";
			String menuHeight 	= "750";
	
			String[] aLink = menuLink.split(","); 
			if(aLink.length == 3) {
				menuLink 	= aLink[0];
				menuWidth 	= aLink[1];
				menuHeight 	= aLink[2];
			}
			
			String id		= menuId + "0" + sort;
			
			if( !"N".equals(adminYn) && !"99".equals(SS_USER_GB) ) {
				continue;
			}
			
			if(!beforeMenuM.equals(menuMCd)) {
				
				String subFirst = "";
				if(i != 0) {
					//끝에 닫는 처리
					out.println("</ul>");
					out.println("</li>");
				} else {
					// 첫번째 메뉴도 가운데 정렬 (2021.09.03)
					//subFirst = "sub-first";
				}
				
				beforeMenuM = menuMCd;
				//대메뉴
				out.println("<li class='nav-item'>");
				out.println("<a class='menuLink' href='javascript:;'>");
				/* out.println("<img class=" + menuId + " src='/imgs/top/" + menuId + ".png' alt='" + menuMNm + "' title='" + menuMNm + "' >" + menuMNm + "</a>"); */
				out.println("<span class ="+menuId+"></span>" + menuMNm + "</a>");
				out.println("<ul class='submenu sub-" + menuId + " " + subFirst + "'>");
				
			}
			
			// 서브메뉴
			out.println("<li class='submenuLink'><a href='#' id='btn_" +id + "'>" + menuBNm + "</a></li>");
			
			out.println("<script type='text/javascript'>");
			out.println("$('#btn_" + id + "').css('cursor','pointer').unbind('click').click(function() {");
			if(menuLink.equals("미구현")) {
				out.println("alert('" + menuLink + "');");
			} else {
				out.println("if(dlMap.containsKey('dl_" + id + "')) {");
				out.println("	dlFrontView('dl_" + id + "');");
				out.println("} else {");
				out.println("	$('#if_" + id + "').width(" + menuWidth + ").height(" + menuHeight + ");");
				out.println("	dlPopIframe01('dl_" + id + "', '" + menuMNm + " > " + menuBNm + "', $('#if_" + id + "').width(), $('#if_" + id + "').height(), true, true, true, true);");
				out.println("	setTimeout(function(){");
				
				// 팝업을 닫을 때 id 가 필요해서 최초 팝업 열때 전달 파라미터에 id 추가 (2021.09.04 강명준)
				out.println("		$('#if_" + id + "').attr('src','" + sContextPath + menuLink +"&menuBNm='+encodeURIComponent('"+menuBNm+"')+'&id="+id+"');");
				out.println("	}, 300);");
				out.println("}");
			}
			out.println("});");
			out.println("</script>");
			
		}
		
		//마지막에 닫는 처리
		out.println("</ul>");
		out.println("</li>"); 
		
		//첫 ul 처리
		out.println("</ul>");
		//nav 끝
// 		out.println("</nav>");
%>
		<ul class="nav-right">
			<li>
				<div class="top-right ezraLogo">
					<img src="/imgs/top/ezra_logo.png" alt="EzRA 로고" title="EzRA 로고">
				</div>
				
					<div class="top-right menu-right sitemap">
							<div id="contents">
							<img src="/imgs/top/sitemap.png" alt="사이트맵">
								<div id="layerPopup">
									<%@include file="sitemap.jsp" %>
								</div>
							</div>
						<div id="sitemap_title">
							<img src="/imgs/top/sitemap_title2.png" alt="사이트맵 이름 이미지">
						</div>
				</div>
				
				
				<div class="top-right menu-right mypage" id="c01">
					<img src="/imgs/top/user_icon.png" alt="내정보" >						
					<div id="mypage_title">
						<img src="/imgs/top/my_info_title.png" alt="내정보 이름 이미지">
					</div>
				</div>					
				
				<div class="top-right menu-right logout" id="btn_logout">
					<img src="/imgs/top/logout.png" alt="로그아웃" >
					<div id="logout_title">
						<img src="/imgs/top/logout_title2.png" alt="로그아웃 이름 이미지">
					</div>
				</div>
				
			</li>
		</ul>
		</nav>
		
		<div class="submenu_back"></div>
	</div>
</div>

<script type='text/javascript'>

$(document).ready(function() {	

	$("#layerPopup").hide();
	$("#sitemap_title").hide();
	$("#mypage_title").hide();
	$("#logout_title").hide();
	$(".sitemap").click(function(){
		$(".sitemap").blur();
	    $("#layerPopup").focus().show();
	    return false;
	});
	
	$("#layerPopup a").keydown(function(e){
		  
		if(e.shiftKey && e.keyCode == 9){ // Shift + Tab 키를 의미합니다.
	    	$(".sitemap").focus();
	      	$("#layerPopup").hide();
	      	return false;
	    }
	});
	  
	$(".btn_fullmenu_close").click(function(){
		$(".sitemap").focus();
		$("#layerPopup").hide();
		return false;
	});
	
	$(".sitemap").mouseover(function(){
		$('#sitemap_title').show();
	});
	$(".sitemap").mouseout(function(){
		$('#sitemap_title').hide();
	})
	$(".mypage").mouseover(function(){
		$('#mypage_title').show();
	});
	$(".mypage").mouseout(function(){
		$('#mypage_title').hide();
	});
	$(".logout").mouseover(function(){
		$("#logout_title").show();
	});
	$('.logout').mouseout(function(){
		$('#logout_title').hide();
	})
	  
});

$(function(){
	 $('.nav-item').click(function(){
		 $('.nav-item').removeClass('nav-on');
		 $(this).addClass('nav-on');
		 $('.submenu').hide();
		 $(this).children('.submenu').css("display","flex");
		 $('.submenu_back').show();
		 $('.main_login_table').css('padding-top','20px'); //210901_추가
	})
})

//작업창 마우스 오버 시 창 띄우기
$('.view_work').mouseover(function(){
	$('.arrow_box').show();
});

//작업창 영역 벗어날 경우 창 사라지기 
$('.view_work').mouseout(function(){
	$('.arrow_box').hide();
});

$('#btn_win').html("<a href='#'><img src='<%=request.getContextPath() %>/imgs/icon_j/icon_lnb11.png' style='width:auto;height:25px;' onmouseover=\"changeImg(this,'<%=request.getContextPath() %>/imgs/icon_j/icon_lnb11b.png');\" onmouseout=\"changeImg(this,'<%=request.getContextPath() %>/imgs/icon_j/icon_lnb11.png');\" /></a>");

$('#btn_win').attr("tabindex", -1).focusin(function() {
	$('#ly_menu_win').fadeIn(500).position({
		of:$('#btn_win')		
		,my: "center bottom"
		,at: "left-39 bottom"
	});
}).focusout(function() {
	setTimeout(function(){
		$('#ly_menu_win').hide();
	}, 300);
	
});

//메뉴 개수에 따라 화면 최소 크기 조정 
var length =$(".nav-item").length;
console.log(length);
if(length=="15"){
	$("#body_M").css("min-width","1920px");
}else if(length=="14"){
	$("#body_M").css("min-width","1820px");
}else if(length=="13"){
	$("#body_M").css("min-width","1720px");
}else if(length=="12"){
	$("#body_M").css("min-width","1620px");
}else if(length=="11"){
	$("#body_M").css("min-width","1540px");
}else if(length=="10"){
	$("#body_M").css("min-width","1460px");
}else if(length=="9"){
	$("#body_M").css("min-width","1380px");
}else if(length=="8"){
	$("#body_M").css("min-width","1300px");
}else if(length=="7"){
	$("#body_M").css("min-width","1220px");
}else if(length=="6"){
	$("#body_M").css("min-width","1140px");
}else if(length=="5"){
	$("#body_M").css("min-width","1060px");
}else {
	$("#body_M").css("min-width","980px");
}

<%-- <% if("99".equals(SS_USER_GB)){ %>
	$('#btn_admin').html("<a href='#'>관리자</a>");
	
	$('#btn_admin').attr("tabindex", -1).focusin(function() {
		$('#ly_menu_admin').fadeIn(500).position({
			of:$('#btn_admin')		
			,my: "center bottom-7"
			,at: "right bottom"
		});
	}).focusout(function(){
		setTimeout(function(){
			$('#ly_menu_admin').hide();
		}, 300);
		
	});
<%}%> --%>

<%
	for(int n=0;n<lGrp.size();n++){
		
		lGrpGb = CommonUtil.toArrayList(CommonUtil.getMessage("CATEGORY.GRP."+lGrp.get(n)+".GB").split(","));
		boolean bGrp = false;
		for(int i=0;i<lGrpGb.size();i++){
			if("11".equals(lGrpGb.get(i)) || "16".equals(lGrpGb.get(i))
					|| "12".equals(lGrpGb.get(i)) || "13".equals(lGrpGb.get(i))
					|| "14".equals(lGrpGb.get(i)) || "19".equals(lGrpGb.get(i))
									){
				String aKind[] = CommonUtil.getMessage("JOB.KIND").split(",");
				for(int j=0;j<aKind.length;j++){
					if("16".equals(lGrpGb.get(i)) && !( "CTM".equals(aKind[j]) || "NORMAL".equals(aKind[j]) || aKind[j].startsWith("IPL") || "DR".equals(aKind[j]) ) ) continue;
					if("13".equals(lGrpGb.get(i)) && !( "CTM".equals(aKind[j]) || "NORMAL".equals(aKind[j]) || aKind[j].startsWith("IPL") || "DR".equals(aKind[j]) ) ) continue;
					if("14".equals(lGrpGb.get(i)) && !( "CTM".equals(aKind[j]) || "NORMAL".equals(aKind[j]) || aKind[j].startsWith("IPL") || "DR".equals(aKind[j]) ) ) continue;
					if("19".equals(lGrpGb.get(i)) && !( "CTM".equals(aKind[j]) || "NORMAL".equals(aKind[j]) || aKind[j].startsWith("IPL") || "DR".equals(aKind[j]) ) ) continue;
					
					if( "CTM".equals(aKind[j]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
					
					if(!(SS_NO_AUTH.indexOf(lGrpGb.get(i)+"-"+aKind[j])>-1 )) bGrp = true;
					else break;
				}
			}else{
				
				if( lGrpGb.get(i).endsWith("-CTM") && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
				if( !(CommonUtil.toArrayList(SS_NO_AUTH.split(",")).contains(lGrpGb.get(i))) ) bGrp = true;
				else continue;
			}
			
		}
		if(!bGrp) continue;
		
%>		
		$('#btn_cg<%=lGrp.get(n) %>').html("<a href='#'><%=CommonUtil.getMessage("CATEGORY.GRP."+lGrp.get(n)) %></a>");
	
		$('#btn_cg<%=lGrp.get(n) %>').attr("tabindex", -1).focusin(function() {
			$('#ly_menu_<%=lGrp.get(n) %>').fadeIn(500).position({
				of:$('#btn_cg<%=lGrp.get(n) %>')		
				,my: "center bottom-7"
				,at: "right bottom"
			});
		}).focusout(function() {
			setTimeout(function(){
				$('#ly_menu_<%=lGrp.get(n) %>').hide();
			}, 300);
			
		});
<%
	}
%>

	$('#btn_dashboard').html("<a href='#'>DashBoard</a>");
	$('#btn_dashboard').attr("tabindex", -1).focusin(function() {
		$('#ly_menu_dashboard').fadeIn(500).position({
			of:$('#btn_dashboard')		
			,my: "center bottom-7"
			,at: "right bottom"
		});
	}).focusout(function() {
		setTimeout(function(){
			$('#ly_menu_dashboard').hide();
		}, 300);
		
	});
	
	<%-- $('#btn_logout').html("<a href='#'><img src='<%=request.getContextPath() %>/imgs/icon_j/icon_lnb12.png' style='width:auto;height:25px;' onmouseover=\"changeImg(this,'<%=request.getContextPath() %>/imgs/icon_j/icon_lnb12b.png');\" onmouseout=\"changeImg(this,'<%=request.getContextPath() %>/imgs/icon_j/icon_lnb12.png');\" /></a>"); --%>

<%
	aGb = CommonUtil.getMessage("CATEGORY.GB").split(",");
	for(int i=0;i<aGb.length;i++){
		if( CommonUtil.toArrayList(SS_NO_AUTH.split(",")).contains(aGb[i]) ) continue;
		if( aGb[i].endsWith("-CTM") && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
		
		boolean bGrp = false;
		for(int n=0;n<lGrp.size();n++){
			lGrpGb = CommonUtil.toArrayList(CommonUtil.getMessage("CATEGORY.GRP."+lGrp.get(n)+".GB").split(","));
			if(lGrpGb.indexOf(aGb[i])>-1){
				bGrp = true;
				break;
			}
		}
		
		if(!bGrp){
%>		
			$('#btn_c<%=aGb[i]%>').html("<a href='#'><%=CommonUtil.getMessage("CATEGORY.GB."+aGb[i]) %></a>");
<%
		}
	}
%>

	// 로고 클릭 시 전체 리프레쉬
// 	$('#btn_logo').css("cursor","pointer").unbind('click').click(function() {
// 		window.location.reload();
// 	});
	
	// 로그 아웃 클릭
	$('#btn_logout').css("cursor","pointer").unbind('click').click(function() {
		if(confirm('로그아웃 하시겠습니까?')) postHref('<%=sContextPath %>/common.do?c=logout',prcFrameId);
	});
	
	// 내정보
	$('#c01').css("cursor","pointer").unbind('click').click(function() {
		
// 		$('#if_c01').width(600).height(450);

		if(dlMap.containsKey("dl_c01")) {
			dlFrontView('dl_c01');
		} else {
			$('#if_c01').width(1500).height(750);
			dlPopIframe01('dl_c01', '내정보', $('#if_c01').width(), $('#if_c01').height(), true, true, true, true);
			
			setTimeout(function(){
				$('#if_c01').attr('src','<%=sContextPath %>/works.do?c=c00&layout_gb=C01');
			}, 300);
		}
	});
</script>


