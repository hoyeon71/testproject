<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap 	= CommonUtil.collectParameters(request);
	/* Map rMap = (Map)request.getAttribute("rMap"); */
	
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId 		= "g_"+c;
	
	String aGb[] 		= null;
	String r_code 		= "";
	String r_msg 		= "";
	
	/*
	String user_ip 		= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_IP"));
	String s_user_cd 	= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_CD"));
	String s_user_gb 	= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_GB"));
	*/
	
	String file_name 	= CommonUtil.isNull(paramMap.get("file_name"));
	String ser_dir		= CommonUtil.isNull(paramMap.get("ser_dir"));
	String remote_dir2	= CommonUtil.isNull(paramMap.get("remote_dir2"));
	String host			= CommonUtil.isNull(paramMap.get("host"));
	String port			= CommonUtil.isNull(paramMap.get("port"));
	String ser_os		= CommonUtil.isNull(paramMap.get("ser_os"));
	String tail			= CommonUtil.isNull(paramMap.get("tail"));
	
	String max_file_line	= CommonUtil.getCustomCodeSV("MAX_FILE_LINE");
	
	String auto_reload = CommonUtil.isNull(paramMap.get("auto_reload"));
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type="hidden" name="host" 			id="host" 			value="<%=host%>"/>
	<input type="hidden" name="port" 			id="port" 			value="<%=port%>"/>
	<input type="hidden" name="ser_dir" 		id="ser_dir" 		value="<%=ser_dir%>"/>
	<input type="hidden" name="file_name" 		id="file_name" 		value="<%=file_name%>"/>
	<input type="hidden" name="remote_dir2" 	id="remote_dir2" 	value="<%=remote_dir2%>"/>
	<input type="hidden" name="USER_CD" 		id="USER_CD" 		value="<%=SS_USER_CD%>"/>
	<input type="hidden" name="ser_os" 			id="ser_os" 		value="<%=ser_os%>"/>
	<input type="hidden" name="tail" 			id="tail" 			value="<%=tail%>"/>
	
<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<ul id='ly_searchMenu_r' style='position:absolute;z-index:2999;display:none;'>
					<li id='searchMenu_r' style='width:190px;text-align:center;' >
							<div style='padding-bottom:2px;'>Auto Reload (Sec,<span id='ly_reload_time'></span>)</div>
							<div class='cl_radio' >
								<input type='radio' name='auto_reload' id='auto_reload_a' value='' checked /><label for='auto_reload_a'>Stop</label>
								<%
									aGb = "5,10".split(","); //,20,30,60,90
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='auto_reload' id='auto_reload_"+i+"' value='"+aGb[i]+"' "+( (auto_reload.equals(aGb[i]))?" checked ":"" )+" /><label for='auto_reload_"+i+"'> "+aGb[i]+"</label>");
										out.print("  ");
								}%>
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
			<!--<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				 <div id='hid_inputs' style='display:none;'></div> -->
				<textarea name='r_out' id='r_out' class='ime_readonly' style='position:absolute; width:100%; height:85%;' ></textarea>
			<!-- </form> -->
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
				getfileViewCall();
			},parseInt(sec,10)*1000);
			
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-pause'} ).button('refresh');
		}else{
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-play'} ).button('refresh');
			
		}
	}
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		
		var icons = null;
		
		icons = "<div style='float:left;padding-left:3px;'>";
		icons += "파일의 마지막 <%=max_file_line%>줄을 출력"
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:left;padding-left:3px;'>";
		icons += "<input id='keyword' name='keyword' style='width:200px;'></input>"
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:left;padding-left:3px;'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_r' title='Auto Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		initIme();
		
		getfileViewCall();
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			if($("#keyword").val() != ''){
				if(confirm("검색어가 존재할 경우 범위 제한이 없어집니다. 진행하시겠습니다?")){
					getfileViewCall("chk_fvc");
				}
			}else{
				getfileViewCall("chk_fvc");
			}
		});
		
		$("[name='auto_reload']").on('change', function(){
			autoReload();
		});
		
		$('#icon_searchMenu_r').button({icons:{primary:'ui-icon-play'},text:false}).click(function(e){
			$( "#ly_searchMenu_r" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$("#keyword").unbind('keypress').keypress(function(e){ 
			if(e.keyCode==13 ){  
				if($("#keyword").val() != ''){
					if(confirm("검색어가 존재할 경우 범위 제한이 없어집니다. 진행하시겠습니다?")){
						getfileViewCall("chk_fvc");
					}
				}else{
					getfileViewCall("chk_fvc");
				}
			}
		});
		
		$( document ).click(function(e){
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			
		}).contextmenu(function(e){
			
		});
		
		/* 
		var resizeBody = function(){
			$('#r_out').height(0).width(0);
			setTimeout(function(){
				$('#r_out').height($('#ly_r_out').height()+140).width($('#ly_r_out').width()-22);
				$('#r_out').css({padding:'10px'});
			}, 350);
		};
		
		$(window).bind('resizestop',resizeBody); 
		resizeBody.call();resizeBody.call();*/
		
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function getfileViewCall(fvc){
		
		var fvc = fvc;
		
		try{viewProgBar(true);}catch(e){}

		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=fileView';
		
		var xhr = new XHRHandler( url, f_s
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
						//alert('접속에러');
						return false;
					}
					if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
						goCommonError('<%=sContextPath %>','_self',$(xmlDoc).find('msg_code').text());
						return false;
					}
					$(xmlDoc).find('doc').each(function(){
						
						var items = $(this).find('items');
						
						items.find('item').each(function(i){
 							var r_out = $(this).find('r_out').text();
 							
 							r_out = replaceAll(r_out, "&lt;", "<");
 							r_out = replaceAll(r_out, "&gt;", ">");

 							$('#r_out').val(r_out);

 							/* setTimeout(function(){
 								$('#r_out').scrollTop($('#r_out')[0].scrollHeight);
 							},100); */
						});
						
					});
					try{viewProgBar(false);}catch(e){}
					
					// TEXTAREA 스크롤바 맨 아래로 이동
					document.getElementById("r_out").scrollTop = document.getElementById("r_out").scrollHeight;
					
					autoReload();
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>
