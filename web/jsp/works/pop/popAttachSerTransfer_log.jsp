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
	
	String file_name 	= CommonUtil.isNull(paramMap.get("file_name"));
	String ser_dir		= CommonUtil.isNull(paramMap.get("ser_dir"));
	String remote_dir2	= CommonUtil.isNull(paramMap.get("remote_dir2"));
	String host			= CommonUtil.isNull(paramMap.get("host"));
	String port			= CommonUtil.isNull(paramMap.get("port"));
	String ser_os		= CommonUtil.isNull(paramMap.get("ser_os"));
	String agt_home		= CommonUtil.isNull(paramMap.get("agt_home"));
	
	if(ser_os.equals("WINDOWS")) {
		agt_home =  URLDecoder.decode(agt_home, "UTF-8");
	}
	
	String fvc = "";
	String max_file_line	= CommonUtil.getCustomCodeSV("MAX_FILE_LINE");
	
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type="hidden" name="host" 			id="host" 			value="<%=host%>"/>
	<input type="hidden" name="port" 			id="port" 			value="<%=port%>"/>
	<input type="hidden" name="ser_dir" 		id="ser_dir" 		value="<%=ser_dir%>"/>
	<input type="hidden" name="file_name" 		id="file_name" 		value="<%=file_name%>"/>
	<input type="hidden" name="remote_dir2" 	id="remote_dir2" 	value="<%=remote_dir2%>"/>
	<input type="hidden" name="USER_CD" 		id="USER_CD" 		value="<%=SS_USER_CD%>"/>
	<input type="hidden" name="ser_os" 			id="ser_os" 		value="<%=ser_os%>"/>
	<input type="hidden" name="click_count" 	id="click_count" 	value="0"/>
	<input type="hidden" name="agt_home" 		id="agt_home" 		value="<%=agt_home%>"/>
	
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
			<!-- <textarea name='r_out' id='r_out' class='ime_readonly' style='position:absolute; width:100%; height:85%;' ></textarea> -->
			<div name='r_out' id='r_out' class='ime_readonly' style='position:absolute; width:100%; height:85%; overflow: auto;'></div>
		</td>
	</tr>
</table>
</form>

<script>
	var v_auto_reload = null;
	var click_count = 0;
	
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
		
		icons = "<div style='float:left;padding-left:3px;'>";
		icons += "위/아래 추가된 전체 라인 : ";
		icons += "<input id='strFileViewTo' name='strFileViewTo' style='width:50px;' value='"+<%=max_file_line%>+"' ></input>"
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:left;padding-left:3px;'>";
		icons += "<input id='keyword' name='keyword' style='width:200px;' oninput='fn_change(this);'></input>"
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:left'>";
		/* icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>"; */
		icons += "<input type='button' name='icon_searchMenu_m' id='icon_searchMenu_m' value='검색' >";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:left'>";
		/* icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>"; */
		icons += "<input type='button' name='icon_searchMenu_m_back' id='icon_searchMenu_m_back' value='이전검색' >";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		initIme();
		 
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			click_count ++;
			getfileViewCall(click_count);
		});
		
		$('#icon_searchMenu_r').button({icons:{primary:'ui-icon-play'},text:false}).click(function(e){
			$( "#ly_searchMenu_r" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		/* $("#keyword").unbind('keypress').keypress(function(e){ 
			if(e.keyCode==13 ){  
				click_count ++;
				getfileViewCall("chk_fvc", click_count);
			}
		}); */
		
		$('#icon_searchMenu_m_back').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			if(click_count < 2){
				alert("이전 검색이 더 없습니다.");
				return;
			}
			click_count --;
			getfileViewCall(click_count);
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
	
	function fn_change(){
		if($("[name='keyword']").val() != ''){
			click_count = 0;
		}
	}
	
	function getfileViewCall(count){
		$('#ly_searchMenu_01').hide();
		
		var f_s = document.f_s;
		f_s.click_count.value = count;

		var click_keyword = f_s.keyword.value
		
		if(click_keyword == ''){
			alert("검색어를 입력해주세요.");
			return false;
		}
		
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=fileView_log';
		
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
 							var matchLine = $(this).find('matchLine').text().trim() + ":";

 							r_out = replaceAll(r_out, "&lt;", "<");
 							r_out = replaceAll(r_out, "&gt;", ">");
 							
 							// 검색어 강조 및 라인별 div로 감싸기
 			                var highlightedROut = r_out.split('\n').map(function(line) {
 			                	// "번호: "로 시작하는 부분을 분리
 			                   	var indexOfColon = line.indexOf(':');
							    var prefix = line.substring(0, indexOfColon + 1);
							    var content = line.substring(indexOfColon + 1);
 			                   	
 			                	return '<div>' + prefix + content.replace(new RegExp(click_keyword, 'g'), function(match) {
			                        return '<strong style="color: blue;">' + match + '</strong>';
			                    }) + '</div>';
			                }).join('');
 			                
 			                $('#r_out').html(highlightedROut);
 							
 			           		// 강조된 텍스트로 스크롤 이동
 			                setTimeout(function() {
 			                	var $lines = $('#r_out div');
 			                	var $targetLine = $lines.filter(function () {
 			                		var lineText = $(this).text().trim()
 			                	    // 줄의 텍스트를 trim 처리하여 비교
 			                	    return lineText.startsWith(matchLine.trim());
 			                	});
 			                	
 		                        if ($targetLine .length > 0) {
 		                        	// 배경색을 노란색으로 변경
 		                            $targetLine.css('background-color', 'yellow');
 		                        
 		                            var targetOffset = $targetLine .first().offset().top;
 		                            var containerOffset = $('#r_out').offset().top;
 		                            var scrollTo = targetOffset - containerOffset + $('#r_out').scrollTop();
 		                            
 		                            $('#r_out').scrollTop(scrollTo - 50); // 약간의 여유 공간 추가
 		                        }
 			                }, 100);
						});
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>
