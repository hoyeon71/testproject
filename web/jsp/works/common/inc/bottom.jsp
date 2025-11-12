<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb[] = null;
	
	String theme = CommonUtil.isNull(paramMap.get("theme"));
	if(!"B".equals(theme)) return;
	
	List<String> lGrp = CommonUtil.toArrayList(CommonUtil.getMessage("CATEGORY.GRP").split(","));
	List<String> lGrpGb = null;
	List<Integer> chkList = new ArrayList<Integer>();
	
%>
<div id='ly_menu_dashboard' style='position:absolute;z-index:12999;display:none;' >
	<table width='228' border='0' cellpadding='0' cellspacing='0'>
		<tr>
			<td height='59'>
				<table width='228' border='0' cellpadding='0' cellspacing='0' >
					<tr>
						<td width='24' height='59' class='popup_top'>&nbsp;</td>
						<td width='180' height='59' class='popup_top1'>
							<div style='text-align:left;margin:7px 0px 0px 3px;color:#FFF; font-size:15px;font-weight:bold;'>DashBoard</div>
						</td>
						<td width='24' height='59' class='popup_top2'>&nbsp;</td>
					</tr>
    			</table>
			</td>
		</tr>
		<tr>
			<td style='vertical-align:top;'>
				<table width='228' border='0' cellpadding='0' cellspacing='0'>
					
					<%
					String aKindDash[] = CommonUtil.getMessage("JOB.KIND.DASH").split(",");
					for(int i=0;i<aKindDash.length;i++){
					%>
					<tr><td width='24' height='20' class='popup_middle'>&nbsp;</td>
						<td width='180' class='popup_middle1'>
						<a href='#' onclick="postHref('<%=sContextPath %>/common.do?c=c00&a=dashboard.<%=aKindDash[i] %>','_blank');" >
						<div style='padding-top:12px;height:18px;'>[DashBoard] <%=CommonUtil.getMessage("JOB.KIND."+aKindDash[i]) %></div></a>
						</td>
					<td width='24' class='popup_middle2'>&nbsp;</td></tr>
					
					<%}%>
					
				</table>
    		</td>
		</tr>
		<tr>
			<td height='50'>
				<table width='228' border='0' cellpadding='0' cellspacing='0'>
					<tr>
						<td width='128' height='50' class='popup_bottom'>&nbsp;</td>
						<td height='50' class='popup_bottom1'>&nbsp;</td>
						<td width='24' height='50' class='popup_bottom2'>&nbsp;</td>
					</tr>
				</table>
			</td>
		</tr>
	</table>
</div>


<div id='ly_menu_win' style='position:absolute;z-index:12999;display:none;' >
	<table width='278' border='0' cellpadding='0' cellspacing='0'>
		<tr>
			<td height='59'>
				<table width='278' border='0' cellpadding='0' cellspacing='0' >
					<tr>
						<td width='24' height='59' class='popup_top'>&nbsp;</td>
						<td width='230' height='59' class='popup_top1'>
							<div style='float:left;margin:7px 0px 0px 3px;color:#FFF; font-size:15px;font-weight:bold;'>작업창</div>
							<div style='float:right;border:1px solid #fff;width:7px;height:20px;margin-top:7px;cursor:pointer;' onclick='javascript:dlWinMinimizeAll();'></div>
							<div style='clear:both;' />
						</td>
						<td width='24' height='59' class='popup_top2'>&nbsp;</td>
					</tr>
    			</table>
			</td>
		</tr>
		<tr>
			<td style='vertical-align:top;'>
				<table id='tb_win' width='278' border='0' cellpadding='0' cellspacing='0'>
				</table>
    		</td>
		</tr>
		<tr>
			<td height='50'>
				<table width='278' border='0' cellpadding='0' cellspacing='0'>
					<tr>
						<td width='128' height='50' class='popup_bottom'>&nbsp;</td>
						<td height='50' class='popup_bottom1'>&nbsp;</td>
						<td width='24' height='50' class='popup_bottom2'>&nbsp;</td>
					</tr>
				</table>
			</td>
		</tr>
	</table>
</div>

<div id='ly_menu_admin' style='position:absolute;z-index:12999;display:none;' >
	<table width='228' border='0' cellpadding='0' cellspacing='0'>
		<tr>
			<td height='59'>
				<table width='228' border='0' cellpadding='0' cellspacing='0' >
					<tr>
						<td width='24' height='59' class='popup_top'>&nbsp;</td>
						<td width='180' height='59' class='popup_top1'>
							<div style='text-align:left;margin:7px 0px 0px 3px;color:#FFF; font-size:15px;font-weight:bold;'>관리자</div>
						</td>
						<td width='24' height='59' class='popup_top2'>&nbsp;</td>
					</tr>
    			</table>
			</td>
		</tr>
		<tr>
			<td style='vertical-align:top;'>
				<table width='228' border='0' cellpadding='0' cellspacing='0'>
				<%
					aGb = CommonUtil.getMessage("ADMIN.CATEGORY.GB").split(",");
					for(int i=0;i<aGb.length;i++){
						if("12".equals(aGb[i]) && !"00".equals(SS_USER_CD)) continue;
						if( aGb[i].endsWith("-CTM") && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
						
						out.println("<tr><td width='24' height='20' class='popup_middle'>&nbsp;</td>");
						
						out.println("<td width='180' class='popup_middle1'>");
						out.println("<a href='#'><div id='btn_a"+aGb[i]+"'  style='padding-top:12px;height:18px;'>"+CommonUtil.getMessage("ADMIN.CATEGORY.GB."+aGb[i])+"</div></a>");
						out.println("</td>");
						
						out.println("<td width='24' class='popup_middle2'>&nbsp;</td></tr>");
					}
				%>
				</table>
    		</td>
		</tr>
		<tr>
			<td height='50'>
				<table width='228' border='0' cellpadding='0' cellspacing='0'>
					<tr>
						<td width='128' height='50' class='popup_bottom'>&nbsp;</td>
						<td height='50' class='popup_bottom1'>&nbsp;</td>
						<td width='24' height='50' class='popup_bottom2'>&nbsp;</td>
					</tr>
				</table>
			</td>
		</tr>
	</table>
</div>


<%
	for(int n=0;n<lGrp.size();n++){
%>		

<div id='ly_menu_<%=lGrp.get(n) %>' style='position:absolute;z-index:12999;display:none;' >
	<table width='228' border='0' cellpadding='0' cellspacing='0' >
		<tr>
			<td height='59'>
				<table width='228' border='0' cellpadding='0' cellspacing='0' >
					<tr>
						<td width='24' height='59' class='popup_top'>&nbsp;</td>
						<td width='180' height='59' class='popup_top1'>
							<div style='text-align:left;margin:7px 0px 0px 3px;color:#FFF; font-size:15px;font-weight:bold;'><%=CommonUtil.getMessage("CATEGORY.GRP."+lGrp.get(n)) %></div>
						</td>
						<td width='24' height='59' class='popup_top2'>&nbsp;</td>
					</tr>
    			</table>
			</td>
		</tr>
		<tr>
			<td style='vertical-align:top;'>
				<table width='228' border='0' cellpadding='0' cellspacing='0'>
				<%
					aGb = CommonUtil.getMessage("CATEGORY.GRP."+lGrp.get(n)+".GB").split(",");
					List<String> menuIds = new ArrayList<String>();
					for(int i=0;i<aGb.length;i++){
						
						if("11".equals(aGb[i]) || "16".equals(aGb[i])
								|| "12".equals(aGb[i]) || "13".equals(aGb[i])
								|| "14".equals(aGb[i]) || "19".equals(aGb[i])
												){
							String aKind[] = CommonUtil.getMessage("JOB.KIND").split(",");
							for(int j=0;j<aKind.length;j++){
								if(SS_NO_AUTH.indexOf(aGb[i]+"-"+aKind[j])>-1) continue;
								
								if("16".equals(aGb[i]) && !( "CTM".equals(aKind[j]) || "NORMAL".equals(aKind[j]) || aKind[j].startsWith("IPL") || "DR".equals(aKind[j]) ) ) continue;
								if("13".equals(aGb[i]) && !( "CTM".equals(aKind[j]) || "NORMAL".equals(aKind[j]) || aKind[j].startsWith("IPL") || "DR".equals(aKind[j]) ) ) continue;
								if("14".equals(aGb[i]) && !( "CTM".equals(aKind[j]) || "NORMAL".equals(aKind[j]) || aKind[j].startsWith("IPL") || "DR".equals(aKind[j]) ) ) continue;
								if("19".equals(aGb[i]) && !( "CTM".equals(aKind[j]) || "NORMAL".equals(aKind[j]) || aKind[j].startsWith("IPL") || "DR".equals(aKind[j]) ) ) continue;
								
								if( "CTM".equals(aKind[j]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
								
								/*
								out.println("<tr><td width='24' height='20' class='popup_middle'>&nbsp;</td>");
								out.println("<td width='180' class='popup_middle1'>");
								
								out.println("<a href='#'><div id='btn_c"+aGb[i]+"-"+aKind[j]+"'  style='padding-top:12px;height:18px;'>"+CommonUtil.getMessage("CATEGORY.GB."+aGb[i])+" - "+CommonUtil.getMessage("JOB.KIND."+aKind[j])+"</div></a>");
								
								out.println("</td>");
								out.println("<td width='24' class='popup_middle2'>&nbsp;</td></tr>");
								*/
								String menuId = "";
								if("11".equals(aGb[i]) || "16".equals(aGb[i])) menuId = aKind[j]+"_"+"1116";
								if("12".equals(aGb[i]) || "13".equals(aGb[i])) menuId = aKind[j]+"_"+"1213";
								if("14".equals(aGb[i]) || "19".equals(aGb[i])) menuId = aKind[j]+"_"+"1419";
								if(!menuIds.contains(menuId)){
									menuIds.add(menuId);
									
									out.println("<tr><td width='24' height='20' class='popup_middle'>&nbsp;</td>");
									out.println("<td style='width:180px;' class='popup_middle1' >");
									
									out.println("<div id='"+menuId+"' style='padding-top:12px;height:18px;'>"+CommonUtil.getMessage("JOB.KIND."+aKind[j])+"</div>");
									
									out.println("<ul id='ly_"+menuId+"' style='width:120px;margin:-5px 0px -15px 0px;position:relative;z-index:2999;left:90px;top:-20px;'></ul>");
									out.println("</td>");
									out.println("<td width='24' class='popup_middle2'>&nbsp;</td></tr>");
									
								}
								out.println("<script>$('#ly_"+menuId+"').append(\"<li ><a href='#' ><div id='btn_c"+aGb[i]+"-"+aKind[j]+"' style='color:#fff' >"+CommonUtil.getMessage("CATEGORY.GB."+aGb[i]).replaceAll("작업","")+"</div></a></li>\");</script>");
							}
							
						}else{
							if( aGb[i].endsWith("-CTM") && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
							if( CommonUtil.toArrayList(SS_NO_AUTH.split(",")).contains(aGb[i]) ) continue;
							
							out.println("<tr><td width='24' height='20' class='popup_middle'>&nbsp;</td>");
							out.println("<td width='180' class='popup_middle1'>");
							
							out.println("<a href='#'><div id='btn_c"+aGb[i]+"'  style='padding-top:12px;height:19px;'>"+CommonUtil.getMessage("CATEGORY.GB."+aGb[i])+"</div></a>");
							
							out.println("</td>");
							out.println("<td width='24' class='popup_middle2'>&nbsp;</td></tr>");
							
						}
						
					}
					for(int i=0;i<menuIds.size();i++){
						out.println("<script>$('#ly_"+menuIds.get(i)+"').css({ opacity: 0.9 }).menu().unbind('keydown');</script>");
					}
				%>
				</table>
				
    		</td>
		</tr>
		<tr>
			<td height='50'>
				<table width='228' border='0' cellpadding='0' cellspacing='0'>
					<tr>
						<td width='128' height='50' class='popup_bottom'>&nbsp;</td>
						<td height='50' class='popup_bottom1'>&nbsp;</td>
						<td width='24' height='50' class='popup_bottom2'>&nbsp;</td>
					</tr>
				</table>
			</td>
		</tr>
	</table>
</div>
<%
	}
%>

<div style='position:fixed;z-index:12000;text-align:center;bottom:0px;width:100%;'>
	
	<div style='position:absolute;text-align:center;z-index:12001;bottom:0px;width:100%;' >
		<table width="100%" border="0" cellpadding="0" cellspacing="0" style='height:55px;'   >
			<tr>
				<td width="15" ></td>
				<td width="91"  style='background: url(<%=request.getContextPath() %>/imgs/main/icon_back_l.png) bottom no-repeat;' ></td>
				<td style='background: url(<%=request.getContextPath() %>/imgs/main/icon_back_c.png) bottom repeat-x;'></td>
				<td width="91"  style='background: url(<%=request.getContextPath() %>/imgs/main/icon_back_r.png) bottom no-repeat;'></td>
				<td width="15" ></td>
			</tr>
	    </table>
	</div>
	<div style='position:absolute;text-align:center;z-index:12002;bottom:20px;width:100%;'>
		<span id='btn_win' title='작업창' style='float:left;margin-top:20px;margin-left:50px;' ></span>
	
	<%
		chkList.clear();
		aGb = CommonUtil.getMessage("CATEGORY.GB").split(",");
		for(int i=0;i<aGb.length;i++){
			boolean bGrp = false;
			for(int n=0;n<lGrp.size();n++){
				lGrpGb = CommonUtil.toArrayList(CommonUtil.getMessage("CATEGORY.GRP."+lGrp.get(n)+".GB").split(","));
				if(lGrpGb.indexOf(aGb[i])>-1){
					if(!chkList.contains(n)){
						out.println(" <span id='btn_cg"+lGrp.get(n)+"' title='"+CommonUtil.getMessage("CATEGORY.GRP."+lGrp.get(n))+"' ></span>");
						chkList.add(n);
					}
					bGrp = true;
					break;
				}
			}
							
			if(!bGrp) out.println(" <span id='btn_c"+aGb[i]+"' title='"+CommonUtil.getMessage("CATEGORY.GB."+aGb[i])+"' ></span>");
		}
	%>
			
			
	<%
		if("99".equals(SS_USER_GB)){
			if("Y".equals(CommonUtil.getMessage("BOTTOM.DASHBOARD_YN"))) out.println(" <span id='btn_dashboard' title='DashBoard' ></span>");
			out.println(" <span id='btn_admin' title='관리자' ></span>");
		}
	%>
		<div style='float:right;margin-top:20px;margin-right:50px;'>
			<span id='btn_logout' title='로그아웃' ></span>
		</div>
	</div>
</div>

<script type='text/javascript'>

$('#btn_win').html("<a href='#'><img src='<%=request.getContextPath() %>/imgs/icon/btn_win.png' width='74' height='70' onmouseover=\"changeImg(this,'<%=request.getContextPath() %>/imgs/icon/btn_win-s.png');\" onmouseout=\"changeImg(this,'<%=request.getContextPath() %>/imgs/icon/btn_win.png');\" /></a>");

$('#btn_win').attr("tabindex", -1).focusin(function() {
	$('#ly_menu_win').fadeIn(500).position({
		of:$('#btn_win')		
		,my: "center bottom+20"
		,at: "left+95 top"
	});
}).focusout(function() {
	setTimeout(function(){
		$('#ly_menu_win').hide();
	}, 300);
	
});

<% if("99".equals(SS_USER_GB)){ %>
	$('#btn_admin').html("<a href='#'><img src='<%=request.getContextPath() %>/imgs/icon/btn_admin.png' width='94' height='90' onmouseover=\"changeImg(this,'<%=request.getContextPath() %>/imgs/icon/btn_admin-s.png');\" onmouseout=\"changeImg(this,'<%=request.getContextPath() %>/imgs/icon/btn_admin.png');\" /></a>");
	
	$('#btn_admin').attr("tabindex", -1).focusin(function() {
		$('#ly_menu_admin').fadeIn(500).position({
			of:$('#btn_admin')		
			,my: "center bottom-60"
			,at: "left+65 top"
		});
	}).focusout(function(){
		setTimeout(function(){
			$('#ly_menu_admin').hide();
		}, 300);
		
	});
<%}%>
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
	$('#btn_cg<%=lGrp.get(n) %>').html("<a href='#'><img src='<%=request.getContextPath() %>/imgs/icon/btn_cg<%=lGrp.get(n) %>.png' width='94' height='90' onmouseover=\"changeImg(this,'<%=request.getContextPath() %>/imgs/icon/btn_cg<%=lGrp.get(n) %>-s.png');\" onmouseout=\"changeImg(this,'<%=request.getContextPath() %>/imgs/icon/btn_cg<%=lGrp.get(n) %>.png');\" /></a>");
	
	$('#btn_cg<%=lGrp.get(n) %>').attr("tabindex", -1).focusin(function() {
		$('#ly_menu_<%=lGrp.get(n) %>').fadeIn(500).position({
			of:$('#btn_cg<%=lGrp.get(n) %>')		
			,my: "center bottom-60"
			,at: "left+65 top"
		});
	}).focusout(function(e) {
		setTimeout(function(){
			$('#ly_menu_<%=lGrp.get(n) %>').hide();
		}, 300);
	});
<%}%>

	$('#btn_dashboard').html("<a href='#'><img src='<%=request.getContextPath() %>/imgs/icon/dashboard.png' width='94' height='90' onmouseover=\"changeImg(this,'<%=request.getContextPath() %>/imgs/icon/dashboard-s.png');\" onmouseout=\"changeImg(this,'<%=request.getContextPath() %>/imgs/icon/dashboard.png');\" /></a>");
	$('#btn_dashboard').attr("tabindex", -1).focusin(function() {
		$('#ly_menu_dashboard').fadeIn(500).position({
			of:$('#btn_dashboard')		
			,my: "center bottom-60"
			,at: "left+65 top"
		});
	}).focusout(function() {
		setTimeout(function(){
			$('#ly_menu_dashboard').hide();
		}, 300);
		
	});
	
	$('#btn_logout').html("<a href='#'><img src='<%=request.getContextPath() %>/imgs/icon/logout.png' width='74' height='70' onmouseover=\"changeImg(this,'<%=request.getContextPath() %>/imgs/icon/logout-s.png');\" onmouseout=\"changeImg(this,'<%=request.getContextPath() %>/imgs/icon/logout.png');\" /></a>");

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
			$('#btn_c<%=aGb[i]%>').html("<a href='#'><img src='<%=request.getContextPath() %>/imgs/icon/btn_c<%=aGb[i]%>.png' width='94' height='90' onmouseover=\"changeImg(this,'<%=request.getContextPath() %>/imgs/icon/btn_c<%=aGb[i]%>-s.png');\" onmouseout=\"changeImg(this,'<%=request.getContextPath() %>/imgs/icon/btn_c<%=aGb[i]%>.png');\" /></a>");
<%
		}
	}
%>
	

</script>