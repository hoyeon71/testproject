<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap 	= CommonUtil.collectParameters(request);
	Map rMap = (Map)request.getAttribute("rMap");
	
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	/*
	String user_ip 		= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_IP"));
	String s_user_cd 	= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_CD"));
	String s_user_gb 	= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_GB"));
	*/
	
	String r_msg 			= CommonUtil.isNull(rMap.get("r_msg"));   
	String r_code 			= CommonUtil.isNull(rMap.get("r_code"));
	String hostname 		= CommonUtil.isNull(rMap.get("hostname"));
	String cmd_owner		= CommonUtil.isNull(rMap.get("cmd_owner")); 
	
	
	String host				= CommonUtil.isNull(paramMap.get("host"));
	String port				= CommonUtil.isNull(paramMap.get("port"));
	String os_gb			= CommonUtil.isNull(paramMap.get("os_gb"));
	String fvc				= CommonUtil.isNull(paramMap.get("fvc"));
	String adm				= CommonUtil.isNull(paramMap.get("adm"));
	
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type="hidden" name="USER_CD" 		id="USER_CD" 				value="<%=SS_USER_CD%>"/>
	<input type="hidden" name=cmd_owner 		id="cmd_owner"				value="<%=cmd_owner%>"/>
	<input type="hidden" name=host 				id="host" 					value="<%=host%>"/> 
	<input type="hidden" name=port 				id="port" 					value="<%=port%>"/>
	<input type="hidden" name=os_gb 			id="os_gb" 					value="<%=os_gb%>"/>
	<input type="hidden" name=r_msg 			id="r_msg" 					value="<%=r_msg%>"/>
	<input type="hidden" name=hostname 			id="hostname" 				value="<%=hostname%>"/>
	<input type="hidden" name=adm 				id="adm" 					value="<%=adm%>"/>  

	
<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<ul id='ly_searchMenu_r' style='position:absolute;z-index:2999;display:none;'>
					<li id='searchMenu_r' style='width:290px;text-align:center;' >
						<div style='padding-bottom:2px;'>Auto Reload (Sec,<span id='ly_reload_time'></span>)</div>
						<div class='cl_radio' >
							<input type='radio' name='auto_reload' id='auto_reload_a' value='' checked /><label for='auto_reload_a'>Stop</label>
						</div>
					</li>
				</ul>
				<div  id='t_<%=gridId %>' class='title_area' >
					<span></span>
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_r_out' style='vertical-align:top;' >   
				<textarea name='r_out' id='r_out' class='' style='position:absolute; width:100%; height:85%;' ><%=r_msg%></textarea>           
<%-- 					<p style="white-space:pre-line;"><textarea name='r_out' id='r_out' class='' style='position:absolute; width:100%; height:85%;' ><%=r_msg%></textarea></p>    --%>
		</td>
	</tr> 
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" > 
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
					<span id='btn_udt' 	 style='display:none'>편집</span>
					<span id='btn_excel' style='display:none'>Excel Export</span> 
				</div>
			</h4>
		</td>
	</tr>
</table>
</form>

<script>
	var v_auto_reload = null;
	function autoReload(){
		if(v_auto_reload!=null){
			clearTimeout(v_auto_reload);
			v_auto_reload = null;
		}
		var sec = $("[name='auto_reload']:checked").val();
		if(sec!=null && sec!=''){
			v_auto_reload = setTimeout(function(){
				$('#ly_reload_time').html((new Date()).format('yyyy/MM/dd HH:mm:ss'));
				getActJobSysout();
			},parseInt(sec,10)*1000);
			
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-pause'} ).button('refresh');
		}else{
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-play'} ).button('refresh');
			
		}
	}
	$(document).ready(function(){
		
		$("#f_s .cl_radio").buttonset();
		
		var icons = null;
		 
		icons = "<div style='float:right'>";  
		icons += "<span id='btn_udt' style='display:none'>편집</span>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		initIme();
		
		$( "#btn_udt" ).show(); 
		
		$( "#btn_udt" ).button().unbind('click').click(function(){ 
			
			if( !confirm("해당내용으로 수정하시겠습니까?") ) return;  
			
			try{viewProgBar(true);}catch(e){}
			f_s.target = "_self";
			f_s.action = "<%=sContextPath %>/works.do?c=cronTabView_udt";
			f_s.submit();
		});
		
		$('#icon_searchMenu_r').button({icons:{primary:'ui-icon-play'},text:false}).click(function(e){
			$( "#ly_searchMenu_r" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			
		}).contextmenu(function(e){
			
		});

	});
	
	

	
</script>
