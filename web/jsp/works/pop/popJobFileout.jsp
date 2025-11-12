<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>
<%@ page import="org.apache.commons.io.FilenameUtils" %>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
	String s_run_cnt = CommonUtil.isNull(paramMap.get("s_run_cnt"));
	
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	String s_cmd_path = CommonUtil.isNull(paramMap.get("s_cmd_path"));
	String s_cmd = CommonUtil.isNull(paramMap.get("s_cmd"));
	
	String file_path = s_cmd_path;
	String file_nm = s_cmd.split(" ")[0];
%>

<form id="f_2" name="f_2" method="post" onsubmit="return false;">
	<input type='hidden' id='s_order_ymd' name='s_order_ymd' value='<%=s_order_ymd %>' />
	<input type='hidden' id='s_job_id' name='s_job_id' value='<%=s_job_id %>' />
	<input type='hidden' id='s_run_cnt' name='s_run_cnt' value='<%=s_run_cnt %>' />
					
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_cmd_node' name='s_cmd_node' value='<%=s_cmd_node %>' />
					<input type='hidden' id='s_cmd_path' name='s_cmd_path' value='<%=s_cmd_path %>' />
					<input type='hidden' id='s_cmd' name='s_cmd' value='<%=s_cmd %>' />
					
					<div  id='t_<%=gridId %>' class='title_area' >
						<span>[<%=s_cmd_node %>] <%=file_path %><%=file_nm %></span>
					</div>
				</form>
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_r_out' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<div id='hid_inputs' style='display:none;'></div>
				
				<textarea id='r_out' wrap='off' class='ime_readonly' ></textarea>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					
				</div>
			</h4>
		</td>
	</tr>
</table>

<script>
	$(document).ready(function(){
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		initIme();
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getJobFileout();
		});
		
		getJobFileout();
		
		var resizeBody = function(){
			$('#r_out').height(0).width(0);
			setTimeout(function(){
				$('#r_out').height($('#ly_r_out').height()-23).width($('#ly_r_out').width()-22);
				$('#r_out').css({padding:'10px'});
			}, 350);
		};
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();resizeBody.call();
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function getJobFileout(){
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=nodeFileout';
		
		var xhr = new XHRHandler( url, f_2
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
							
							$('#r_out').val(toHtmlV(r_out));
						});
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	
</script>

