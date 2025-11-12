<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String s_order_ymd	= CommonUtil.isNull(paramMap.get("s_order_ymd"));
	String s_job_id		= CommonUtil.isNull(paramMap.get("s_job_id"));
	String s_cmd_node_1	= CommonUtil.isNull(paramMap.get("s_cmd_node_1"));
	String s_cmd_node_2	= CommonUtil.isNull(paramMap.get("s_cmd_node_2"));
	String s_job_gb		= CommonUtil.isNull(paramMap.get("s_job_gb"));
	String s_run_cnt	= CommonUtil.isNull(paramMap.get("s_run_cnt"));
	
	String edit_gb = "shell";
	if("WINDOWS".equals(CommonUtil.getCustomCodeDetail("CMD_NODE",s_cmd_node_1).getC_etc_4())){
		edit_gb = "powershell";
	}
%>

<link href="<%=request.getContextPath() %>/js/codemirror-5.24.2/lib/codemirror.css" rel="stylesheet" type="text/css" />
<link href="<%=request.getContextPath() %>/js/codemirror-5.24.2/addon/merge/merge.css" rel="stylesheet" type="text/css" />

<style type="text/css">
<!--

//-->
</style>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/codemirror-5.24.2/lib/codemirror.js"></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/codemirror-5.24.2/mode/shell/shell.js"></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/codemirror-5.24.2/mode/powershell/powershell.js"></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/diff_match_patch.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/codemirror-5.24.2/addon/merge/merge.js"></script>


<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='view_gb' name='view_gb' value='O' />
	
	<input type='hidden' id='s_order_ymd' name='s_order_ymd' value='<%=s_order_ymd %>' />
	<input type='hidden' id='s_job_id' name='s_job_id' value='<%=s_job_id %>' />
	<input type='hidden' id='s_cmd_node_1' name='s_cmd_node_1' value='<%=s_cmd_node_1 %>' />
	<input type='hidden' id='s_cmd_node_2' name='s_cmd_node_2' value='<%=s_cmd_node_2 %>' />
	<input type='hidden' id='s_job_gb' name='s_job_gb' value='<%=s_job_gb %>' />
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div  id='t_title' class='title_area' >
					<span>[<%=s_job_id %>] <%=s_cmd_node_1 %> - <%=s_cmd_node_2 %></span>
				</div>
			</h4>
		</td>
	</tr>
	<tr >
		<td id='td_view' style='vertical-align:top;' >
			<div id='ly_view' ></div>
		</td>
	</tr>
	<!-- tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
					
				</div>
			</h4>
		</td>
	</tr-->
</table>

<script>
	var resizeBody = function(){
		$('#ly_view').height(0);
		setTimeout(function(){
			$('#ly_view').height($('#td_view').height());
			
			if(mergeView!=null){
				var height = $('#ly_view').height();
				mergeView.editor().setSize(null, height);
				mergeView.rightOriginal().setSize(null, height);
				mergeView.wrap.style.height = height + "px";
				mergeView.resizeConn();
			}
		}, 350);
	};
	$(document).ready(function(){
		
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();
		
		getActJobSysout(1);
		
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	var mergeView = null;
	var s_1 = '';
	var s_2 = '';
	function initUI(){
		var target = document.getElementById("ly_view");
		target.innerHTML = "";
		mergeView = CodeMirror.MergeView(target, {
			value: s_1
			,origLeft: null
			,orig: s_2
			,lineNumbers: true
			,lineWrapping: false
			,mode: "<%=edit_gb %>"
			,revertButtons: false
			,readOnly: true
			,highlightDifferences: true
			,connect: null
			,collapseIdentical: false
		});
		
	}
	
	function getActJobSysout(run_cnt){
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobSysout&s_run_cnt='+run_cnt;
		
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
							if(run_cnt==1) s_1 = toHtmlV($(this).find('r_out').text());
							else s_2 = toHtmlV($(this).find('r_out').text());
						});
						
					});
					if(run_cnt==1) getActJobSysout(<%=s_run_cnt%>);
					else{
						initUI();
						$(window).trigger('resize');
						
						try{viewProgBar(false);}catch(e){}
					}
				}
		, null );
		
		xhr.sendRequest();
	}
</script>

