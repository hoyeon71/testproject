<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>
<%@ page import="com.ghayoun.works.service.*" %>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
	String s_run_cnt = CommonUtil.isNull(paramMap.get("s_run_cnt"));
	
	String s_order_ymd_diff = CommonUtil.isNull(paramMap.get("s_order_ymd_diff"));
	String s_run_cnt_diff = CommonUtil.isNull(paramMap.get("s_run_cnt_diff"));
	
	String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
	
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	String edit_gb = "shell";
	if("WINDOWS".equals(CommonUtil.getCustomCodeDetail("CMD_NODE",s_cmd_node).getC_etc_4())){
		edit_gb = "powershell";
	}
	
	Map<String, String> pMap = new HashMap<String, String>();
	List<String> diffOrderYmd = new ArrayList<String>();
	String s_diffOrderYmd = "";
	
	pMap.put("job_id", s_job_id);
	
	JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
	
	List<JobBean> beanList = jobService.dGetDiffOrderYmdList(pMap);
	
	for( int i=0; i<beanList.size(); i++ ){
		JobBean bean = beanList.get(i);
		diffOrderYmd.add(i, CommonUtil.isNull(bean.getOrder_ymd()));
	}
	
	for( int i=0; i<diffOrderYmd.size(); i++ ){
		if(i>0){
			s_diffOrderYmd += ',';  
		}
		s_diffOrderYmd += diffOrderYmd.get(i);
	}
	
%>

<link href="<%=request.getContextPath() %>/js/codemirror-5.24.2/lib/codemirror.css" rel="stylesheet" type="text/css" />
<link href="<%=request.getContextPath() %>/js/codemirror-5.24.2/addon/merge/merge.css" rel="stylesheet" type="text/css" />

<style type="text/css">
</style>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/codemirror-5.24.2/lib/codemirror.js"></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/codemirror-5.24.2/mode/shell/shell.js"></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/codemirror-5.24.2/mode/powershell/powershell.js"></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/diff_match_patch.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/codemirror-5.24.2/addon/merge/merge.js"></script>


<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_cmd_node' name='s_cmd_node' value='<%=s_cmd_node %>' />
	
	<input type='hidden' id='s_order_ymd' name='s_order_ymd' value='<%=s_order_ymd %>' />
	<input type='hidden' id='s_job_id' name='s_job_id' value='<%=s_job_id %>' />
	<input type='hidden' id='s_run_cnt' name='s_run_cnt' value='<%=s_run_cnt %>' />
	
	<input type='hidden' id='s_order_ymd_diff' name='s_order_ymd_diff' value='<%=s_order_ymd_diff %>' />
	<input type='hidden' id='s_run_cnt_diff' name='s_run_cnt_diff' value='<%=s_run_cnt_diff %>' />
	
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:60px;'> 
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div  id='t_title'  style='box-sizing:border-box;height:60px;padding:4px 8px;background:#f5f5f5;' > 
					<div>[<%=s_job_id %>]</div>   
					<div>   
						<span> 
								<div style='float:left; width:55%;padding:10px 0px 0px 0px;'>   
									<select id='order_ymd_diff' 	name='order_ymd_diff' 	  style='height:20px;' ></select>
									<select id='diff_cnt' 			name='diff_cnt' 		  style='height:20px;' ></select>
								</div>
								<div style='float:left; padding:10px 0px 0px 0px;'>
				   					<select id='order_ymd' 			name='order_ymd' 	  	  style='height:20px;' ></select>
									<select id='cnt' 				name='cnt' 	              style='height:20px;' ></select>
								</div>   
						</span>
						<span id='btn_comp' style='float:right;' >비교</span>
					</div>
				</div>
			</h4>
		</td>
	</tr>
	<tr >
		<td id='td_view' style='vertical-align:top;' >
			<div id='ly_view' style='width:1200px;'></div>  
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
		
		var s_order_ymd      = '<%=s_order_ymd %>';
		var s_run_cnt_diff 	 = '<%=s_run_cnt_diff %>';
		var s_diff_order_ymd = '<%=s_diffOrderYmd %>';
		var s_cyclic_yn 	 = '<%=s_cyclic_yn %>';
		var diff_order_ymd	 = '';
		var arr_diff_order_ymd;
		
		arr_diff_order_ymd = s_diff_order_ymd.split(',');
		
		//기준일 set.
		if(arr_diff_order_ymd.length > 0){
			for(var i=0;i<arr_diff_order_ymd.length;i++){
				if(i==arr_diff_order_ymd.length-1){
// 					$('#order_ymd_diff').append("<option value='"+arr_diff_order_ymd[i]+"' selected=selected>"+arr_diff_order_ymd[i]+"</option>");
// 					$('#order_ymd').append("<option value='"+arr_diff_order_ymd[i]+"' selected=selected>"+arr_diff_order_ymd[i]+"</option>");
					$('#order_ymd_diff').append("<option value='"+arr_diff_order_ymd[i]+ "'>"+arr_diff_order_ymd[i]+"</option>");
					$('#order_ymd').append("<option value='"+arr_diff_order_ymd[i]+"' >"+arr_diff_order_ymd[i]+"</option>");
					getHisRunCount(arr_diff_order_ymd[i], '<%=s_job_id%>', 'ALL', '<%=s_run_cnt_diff %>', s_cyclic_yn);	
				}else{
					$('#order_ymd_diff').append("<option value='"+arr_diff_order_ymd[i]+"'>"+arr_diff_order_ymd[i]+"</option>");	
					$('#order_ymd').append("<option value='"+arr_diff_order_ymd[i]+"'>"+arr_diff_order_ymd[i]+"</option>");
				}
			}
			
			$("#order_ymd").val(s_order_ymd).prop("selected", true);
			
			//수행된 기준일이 2일 이상이어야 가능.
			if(arr_diff_order_ymd.length > 1 && s_cyclic_yn == 'N'){
				diff_order_ymd = arr_diff_order_ymd[arr_diff_order_ymd.indexOf(s_order_ymd) - 1];
				$("#order_ymd_diff").val(diff_order_ymd).prop("selected", true);  
			}else if(arr_diff_order_ymd.length > 1 && s_cyclic_yn == 'Y'){
				diff_order_ymd = arr_diff_order_ymd[arr_diff_order_ymd.indexOf(s_order_ymd)];
				$("#order_ymd_diff").val(diff_order_ymd).prop("selected", true);
			} 
		}
		
// 		var num = $('#order_ymd_diff option').length;
// 		if(num > 2){ 
// 			num = num -2;
// 			$("#order_ymd_diff option:eq("+num+")").prop("selected", true);	
// 		}
		
		getActJobSysout(1); 
		
	});
	
	$( "#btn_comp" ).show().button().unbind('click').click(function(){ 
		getActJobSysout(1);
	});
	
	//수행횟수 set.
	$("#order_ymd_diff").change(function() {
		
		var job_id 	  = '<%=s_job_id %>';
		var order_ymd = '';
		order_ymd = $("#order_ymd_diff option:selected").val();
		
		getHisRunCount(order_ymd, job_id, 'LEFT');
	});
	$("#order_ymd").change(function() {
		
		var job_id 	  = '<%=s_job_id %>';
		var order_ymd = '';
		order_ymd = $("#order_ymd option:selected").val();
		
		getHisRunCount(order_ymd, job_id, 'RIGHT');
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
	
	function getActJobSysout(cnt){
		try{viewProgBar(true);}catch(e){}
		
		var job_id 		= '<%=s_job_id %>';
		
		//과거 데이터
		var order_ymd 	= $("#order_ymd_diff option:selected").val();
		var run_cnt 	= $("#diff_cnt option:selected").val();
		
		//현재 데이터
		if(cnt==2){
			order_ymd 	= $("#order_ymd option:selected").val();
			run_cnt 	= $("#cnt option:selected").val();
		}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobSysout&view_gb=O&s_order_ymd='+order_ymd+'&s_job_id='+job_id+'&s_run_cnt='+run_cnt;
		
		var xhr = new XHRHandler( url, null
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
							if(cnt==1) s_1 = toHtmlV($(this).find('r_out').text());
							else s_2 = toHtmlV($(this).find('r_out').text());
						});
						
					});
					if(cnt==1) getActJobSysout(2);
					else{
						initUI();
						$(window).trigger('resize');
						
						try{viewProgBar(false);}catch(e){}
					}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getHisRunCount(order_ymd, job_id, direction, cnt_diff, cyclic_yn){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=getHisRunCount&s_order_ymd='+order_ymd+'&s_job_id='+job_id;
		
		var xhr = new XHRHandler( url, null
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
					
					if(direction == 'LEFT'){
						$('#diff_cnt option').remove();	
					}else if (direction == 'RIGHT'){
						$('#cnt option').remove();	
					}
					
					$(xmlDoc).find('doc').each(function(){
						
						var items = $(this).find('items');
						 
						items.find('item').each(function(i){
							var run_cnt = $(this).find('RUN_CNT').text();
							
							//RunCount
					 		if(run_cnt > 0){ 
					 			for(var i=1;i<=run_cnt;i++){
					 				if(direction == 'ALL'){
// 					 					$('#diff_cnt').append("<option value='"+i+"' selected=selected>"+i+"</option>");
					 					$('#cnt').append("<option value='"+i+"' selected=selected>"+i+"</option>");
					 				}
					 				else if((direction == 'LEFT')){
					 					$('#diff_cnt').append("<option value='"+i+"' selected=selected>"+i+"</option>");
					 				}
					 				else if((direction == 'RIGHT')){
					 					$('#cnt').append("<option value='"+i+"' selected=selected>"+i+"</option>");
					 				}
					 			}
					 			
					 			for(var i=1;i<=cnt_diff;i++){
					 				$('#diff_cnt').append("<option value='"+i+"' selected=selected>"+i+"</option>");
					 			}
					 			if(direction == 'ALL' && cnt_diff) $("#diff_cnt").val(cnt_diff).prop("selected", true);
					 			if(direction == 'ALL' && cyclic_yn == 'Y' && run_cnt > 1) $("#diff_cnt").val(cnt_diff-1).prop("selected", true);
					 		}
						});
					}); 
				}
		, null );
		
		xhr.sendRequestSync();
	}
</script>

