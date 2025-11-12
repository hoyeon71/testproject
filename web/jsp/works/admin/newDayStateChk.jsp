<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	
</form>
	
<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
					<span><%=CommonUtil.getMessage("CATEGORY.GB.15.GB.1515") %></span>
				</div>
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<input type='hidden' id='flag' name='flag' value='' />
				<div id='hid_inputs' style='display:none;'></div>
			
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<span id='btn_manual_run' style='display:none'>수동실행</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
	   		{formatter:gridCellNoneFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'cal_ymd',id:'cal_ymd',name:'날짜',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'ins_date',id:'ins_date',name:'종료시간',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
// 	   		,{formatter:gridCellNoneFormatter,field:'success_yn',id:'success_yn',name:'성공여부',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'log_view',id:'log_view',name:'로그조회',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   	
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll : false
	};
	
	$(document).ready(function(){
		
		viewGrid_1(gridObj,"ly_"+gridObj.id);

		getNewDayYnList();
		
		var ss_user_gb = "<%=SS_USER_GB%>";
		
		// 관리자에게 권한 부여.
		if ( ss_user_gb == "99" ) {
			$( "#btn_manual_run" ).show();
		}
		
		$( "#btn_manual_run" ).button().unbind('click').click(function(){
			
			var f = document.f_1;
			
			if(!confirm("수동실행 하시겠습니까?")){
				return;
			}
			
			f.flag.value	= "newday";

			try{viewProgBar(true);}catch(e){}
			
			f.target 		= prcFrameId;
			f.action 		= "<%=sContextPath %>/works.do?c=a0901_p"; 
			f.submit();
		});
		
	});
	
	function fileView(fileName) {
		
		var sHtml = "";
		
		sHtml	+= "<div id='dl_tmp' style='overflow:hidden;display:none;padding:0;'> ";
		sHtml	+= "<table style='width:100%;height:100%;border:none;'> ";
		sHtml	+= "	<tr > ";
		sHtml	+= "		<td id='ly_contents' style='vertical-align:top;' > ";
		sHtml	+= "			<div id='hid_inputs' style='display:none;'></div> ";
		sHtml	+= "			<textarea name='contents' id='contents' wrap='off' class='ime_readonly' readOnly ></textarea> ";
		sHtml	+= "		</td> ";
		sHtml	+= "</table> ";
		sHtml	+= "</div>";
		
		$('#dl_tmp').remove();
		
		$('body').append(sHtml);
		
		dlPopModal02('dl_tmp', "로그보기", 900, 600, true, function(){});
		
		getFileView(fileName);
		
		var resizeBody = function(){
			$('#contents').height(0).width(0);
			setTimeout(function(){
				$('#contents').height($('#ly_contents').height()-23).width($('#ly_contents').width()-22);
				$('#contents').css({padding:'10px'});
			}, 350);
		};
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();resizeBody.call();
	}        
	
	function getFileView(fileName){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=logFileView&fileName=' + fileName;
		
		var xhr = new XHRHandler( url, null
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
// 						alert('접속에러');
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
						 	for(var j = 0; j < rowsObj.length; j++) {
						 		$("#dl_tmp [id='contents']").text(toHtmlV(rowsObj[j].contents));
							}
						}
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getNewDayYnList(){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=newDayYnList';
		
		var xhr = new XHRHandler( url, null
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
// 						alert('접속에러');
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
						 	for(var j = 0; j < rowsObj.length; j++) {
						 		var fileName = "JobNewDay_" + rowsObj[j].cal_ymd.replace(/\//g,'') + ".log";
						 		rowsObj[j].log_view 	= "<a href='#' onclick=\"fileView('" + fileName + "')\" > [로그보기] </a>";
							}
						}
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
</script>

