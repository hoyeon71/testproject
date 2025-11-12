<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String job_id = CommonUtil.isNull(paramMap.get("job_id"));
	String cmd_node = CommonUtil.isNull(paramMap.get("cmd_node"));
	
	String edit_gb = "shell";
	if("WINDOWS".equals(CommonUtil.getCustomCodeDetail("CMD_NODE",cmd_node).getC_etc_4())){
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
	<input type='hidden' id='job_id' name='job_id' value='<%=job_id %>' />
	<input type='hidden' id='cmd_node' name='cmd_node' value='<%=cmd_node %>' />
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div  id='t_title' class='title_area' >
					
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
		
		getJobApprovalShChkList();
		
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
	
	function getJobApprovalShChkList(){
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=jobApprovalShChkList';
		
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
						
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
						}
						if(rowsObj.length>0){
							s_1 = rowsObj[0].sh_content_org;
							s_2 = rowsObj[0].sh_content_new;
							
							var job_id = rowsObj[0].job_id;
							var job_nm = rowsObj[0].job_nm;
							var cmd_node = rowsObj[0].cmd_node;
							var cmd_path = rowsObj[0].cmd_path;
							var file_nm = rowsObj[0].file_nm;
							
							$('#t_title').text( '['+job_id+'] '+job_nm +' -> Server='+cmd_node+' | Path='+cmd_path+' | File='+file_nm+'' );
						}
						
					});
					
					initUI();
					$(window).trigger('resize');
						
					try{viewProgBar(false);}catch(e){}
					
				}
		, null );
		
		xhr.sendRequest();
	}
</script>

