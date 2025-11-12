<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String auto_reload = CommonUtil.isNull(paramMap.get("auto_reload"));
	
	String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
	String s_ver_seq = CommonUtil.isNull(paramMap.get("s_ver_seq"));
	
	CtmJobBean bean = CtmWorks.getInstance().getCtmJobInfoVer(s_data_center,s_job_id,s_ver_seq);
	
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_data_center' name='s_data_center' value='<%=s_data_center %>' />
					<input type='hidden' id='s_job_id' name='s_job_id' value='<%=s_job_id %>' />
					<input type='hidden' id='s_ver_seq' name='s_ver_seq' value='<%=s_ver_seq %>' />
								
					<div  id='t_<%=gridId %>' class='title_area' >
						<span>[<%=s_data_center %>] <%=s_job_id %> (v-<%=s_ver_seq %>)</span>
					</div>
				</form>
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_r_out' style='vertical-align:top;height:100px;' >
			<textarea name='r_out' id='r_out' wrap='off' ><%=bean.getApply_err() %></textarea>
		</td>
	</tr>
	<tr >
		<td id='ly_r_xml' style='vertical-align:top;' >
			<textarea name='r_xml' id='r_xml' wrap='off' ><%=bean.getApply_xml() %></textarea>
		</td>
	</tr>
</table>

<script>
	
	$(document).ready(function(){
		
		initIme();
		
		var resizeBody = function(){
			$('#r_out').height(0).width(0);
			setTimeout(function(){
				$('#r_out').height($('#ly_r_out').height()-23).width($('#ly_r_out').width()-22);
				$('#r_out').css({padding:'10px'});
				
				$('#r_xml').height(0).width(0);
				setTimeout(function(){
					$('#r_xml').height($('#ly_r_xml').height()-23).width($('#ly_r_xml').width()-22);
					$('#r_xml').css({padding:'10px'});
				}, 350);
			}, 350);
		};
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();
		
		$( document ).click(function(e){
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			
		}).contextmenu(function(e){
			
		});
		
	});
	
	
</script>

