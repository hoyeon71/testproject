<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap 	= CommonUtil.collectParameters(request);
	
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	String r_code = "";
	String r_msg = "";
	
	/*
	String user_ip 		= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_IP"));
	String s_user_cd 	= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_CD"));
	String s_user_gb 	= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_GB"));
	*/
	
	String file_nm 		= CommonUtil.isNull(paramMap.get("file_nm"));
	String file_seq		= CommonUtil.isNull(paramMap.get("file_seq"));
	String doc_cd		= CommonUtil.isNull(paramMap.get("doc_cd"));
	String tail			= CommonUtil.isNull(paramMap.get("tail"));
	String port			= CommonUtil.isNull(paramMap.get("port"));
	String host			= CommonUtil.isNull(paramMap.get("host"));
	String ser_dir		= CommonUtil.isNull(paramMap.get("ser_dir"));
	String trans_gb		= CommonUtil.isNull(paramMap.get("trans_gb"));
	String send_def_dir	= CommonUtil.isNull(paramMap.get("send_def_dir"));
	String send_cd		= CommonUtil.isNull(paramMap.get("send_cd"));
	String default_dir  = "";
	
	if(trans_gb.equals("01")){
		default_dir  = CommonUtil.getMessage("file.transfile.dir");
	}else if(trans_gb.equals("03")){
		default_dir  = CommonUtil.getMessage("file.download.dir");
	}else{
		default_dir  = CommonUtil.getMessage("file.upload.dir");
	}
	
	String max_file_line	= CommonUtil.getCustomCodeSV("MAX_FILE_LINE");
	
	//파일조회 최종 경로
	String dir = "";
	
	if(trans_gb.equals("03")){
		dir = default_dir + "/" + file_seq + "/"  + send_cd + send_def_dir;
	}else{
		dir = default_dir + "/" + file_seq + "/"  + host + ser_dir;
	}
	
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
<%-- 	<input type="hidden" name="host" 			id="host" 			value="<%=host%>"/> --%>
<%-- 	<input type="hidden" name="ser_dir" 		id="ser_dir" 		value="<%=ser_dir%>"/> --%>
	<input type="hidden" name="file_nm" 		id="file_nm" 		value="<%=file_nm%>"/>
<%-- 	<input type="hidden" name="file_seq" 		id="file_seq" 		value="<%=file_seq%>"/> --%>
	<input type="hidden" name="USER_CD" 		id="USER_CD" 		value="<%=SS_USER_CD%>"/>
	<input type="hidden" name="doc_cd" 			id="doc_cd" 		value="<%=doc_cd%>"/>
	<input type="hidden" name="dir" 			id="dir" 			value="<%=dir%>"/>
	<input type="hidden" name="tail" 			id="tail" 			value="<%=tail%>"/>
	
<table style='width:100%;height:100%;border:none;'>
	<%if(tail.equals("fail")){%>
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
	<%}%>
	<tr>
		<td id='ly_r_out' style='vertical-align:top;' >
			<!--<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<div id='hid_inputs' style='display:none;'></div> -->
				<%if(tail.equals("fail")){%>
					<textarea name='r_out' id='r_out' class='ime_readonly' style='position:absolute; width:100%; height:90%;' ></textarea>
				<%}else{%>
					<textarea name='r_out' id='r_out' class='ime_readonly' style='position:absolute; width:100%; height:100%;' ></textarea>
				<%}%>
			<!-- </form> -->
		</td>
	</tr>
</table>
</form>

<script>
	<%if(tail.equals("fail")){%>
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
	<%}%>
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		<%if(tail.equals("fail")){%>
			var icons = null;
			
			icons = "<div style='float:left;padding-left:3px;'>";
			icons += "범위 : <input id='strFileViewFrom' name='strFileViewFrom' style='width:50px;' value='1' ></input>"
			icons += " ~ <input id='strFileViewTo' name='strFileViewTo' style='width:50px;' value='"+<%=max_file_line%>+"' ></input>"
			icons += "</div>";
			$('#t_<%=gridId %>').append(icons);
			
			icons = "<div style='float:left'>";
			icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
			icons += "</div>";
			$('#t_<%=gridId %>').append(icons);
		<%}%>
		initIme();
		 
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getfileViewCall_svc();
		});
		
		$('#icon_searchMenu_r').button({icons:{primary:'ui-icon-play'},text:false}).click(function(e){
			$( "#ly_searchMenu_r" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			
		}).contextmenu(function(e){
			
		});
		<%if(tail.equals("true")){%>
			getfileViewCall_svc();
		<%}%>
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
	
	function getfileViewCall_svc(fvc){
		$('#ly_searchMenu_01').hide();
		
		var f_s = document.f_s;
		
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=fileView_svr';
		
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
					<%if(tail.equals("true")){%>
						document.getElementById("r_out").scrollTop = document.getElementById("r_out").scrollHeight;
					<%}%>
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>
