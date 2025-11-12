<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>
<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String c 				= CommonUtil.isNull(paramMap.get("c"));	
	String gridId 			= "g_"+c;
	
	String send_strt_date 	= CommonUtil.isNull(request.getAttribute("send_strt_date"));
	String send_end_date 	= CommonUtil.isNull(request.getAttribute("send_end_date"));
	
	// 세션
	String strSessUserCd	= SS_USER_CD;
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type="hidden" name="send_strt_date" 	id="send_strt_date" value="<%=send_strt_date%>"/>
	<input type="hidden" name="send_end_date" 	id="send_end_date" 	value="<%=send_end_date%>"/>
	<input type="hidden" name="send_user_nm" 	id="send_user_nm" />
	<input type="hidden" name="recevie_user_nm" id="recevie_user_nm" />
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div id='t_<%=gridId %>' class='title_area'>
					<span><%=CommonUtil.getMessage("CATEGORY.GB.20.GB.2008") %></span>
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId%>' style='vertical-align:top;'>
			<div id="<%=gridId%>" class="ui-widget-header ui-corner-all"></div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all">
				<div align='right' class='btn_area'>
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
				</div>
			</h4>
		</td>
	</tr>
</table>

<script>

	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext) {
		
		var ret 		= '';
		var file_seq	= getCellValue(gridObj,row,'FILE_SEQ');
		
		if( columnDef.id == 'FILE_COUNT' ){
			ret = "<div><b><a href='#' onclick=\"getDownFileList('"+file_seq+"');\" />"+value+"</a></b></div>";
		}
		 /*
		if( columnDef.id == 'CHOICE' ){
			ret = "<a href='#' onDblclick=\"allFileDownload('"+file_seq+"', 'N');\" />"+value+"</a>";
		} */
		
		return ret;
	}
	
	var gridObj = {
		id : "<%=gridId%>"
		,colModel:[
		           
			{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'번호',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			/* ,{formatter:gridCellNoneFormatter,field:'DOC_CD',id:'DOC_CD',name:'문서번호',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'} */
			/* ,{formatter:gridCellCustomFormatter,field:'DOC_TITLE',id:'DOC_TITLE',name:'제목',width:350,headerCssClass:'cellCenter',cssClass:'cellLeft'} */
			,{formatter:gridCellNoneFormatter,field:'DOC_TITLE',id:'DOC_TITLE',name:'제목',width:350,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		/* ,{formatter:gridCellNoneFormatter,field:'DOC_STATE',id:'DOC_STATE',name:'결재상태',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}	
	   		,{formatter:gridCellNoneFormatter,field:'REPORT_DATE',id:'REPORT_DATE',name:'결재일시',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter,field:'CHOICE',id:'CHOICE',name:'다운로드',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'} */
	   		,{formatter:gridCellNoneFormatter,field:'SEND_USER_NM',id:'SEND_USER_NM',name:'보내는 대상',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}	
	   		,{formatter:gridCellNoneFormatter,field:'RECEVIE_USER_NM',id:'RECEVIE_USER_NM',name:'받는 대상',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		/* ,{formatter:gridCellCustomFormatter,field:'FT_FB_WORD_NUM',id:'FT_FB_WORD_NUM',name:'금지어 수',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'} */
	   		,{formatter:gridCellNoneFormatter,field:'REPORT_DATE',id:'REPORT_DATE',name:'결재일시',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'INS_DATE',id:'INS_DATE',name:'기안일시',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter,field:'FILE_COUNT',id:'FILE_COUNT',name:'파일 갯수',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'FILE_SEQ',id:'FILE_SEQ',name:'FILE_SEQ',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll:true
	};
	
	$(document).ready(function() {
		
		viewGrid_1(gridObj,"ly_"+gridObj.id);
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='검색' style='height:15px;' ></a>";
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<input type='text' id='s_value' name='s_value' style='width:100px;' />";
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";	
		icons += "<select id='s_combo' name='s_combo' ><option value='total'>:: 선택 ::</option>";
		icons += "<option value='send_user_nm' > 보내는 대상 </option>";
		icons += "<option value='recevie_user_nm' > 받는 대상 </option>";
		icons += "</select>"; 
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		//검색구분 선택일때 텍스트박스 비활성화
		if($("#s_combo").val() == "total")
		{
			$("#s_value").attr("disabled", true); 
		}
		
		$(function(){
			$('#s_combo').change(function(){
				if($("#s_combo").val() == "total")
				{
					$("#s_value").val(''); 
					$("#s_value").attr("disabled", true);
				}
			else
				{
					$("#s_value").removeAttr("disabled");
				}
			})
		})
		
 		icons = "<div style='float:right;padding-right:3px;'>결재일시 &nbsp;&nbsp;";
 		icons += "<input type='text' id='s_send_strt_date' name='s_send_strt_date' value='<%=send_strt_date%> 'style='width:70px;'/>&nbsp;~&nbsp;"
 		icons += "<input type='text' id='s_send_end_date' name='s_send_end_date' value='<%=send_end_date%> 'style='width:70px;'/>&nbsp;&nbsp;&nbsp;&nbsp;"
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		getAttachApprovalList();
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$("#send_strt_date").val($("#s_send_strt_date").val());
			$("#send_end_date").val($("#s_send_end_date").val());
			
			if($("#s_combo").val() == "send_user_nm"){
				$("#send_user_nm").val($("#s_value").val());
				$("#recevie_user_nm").val("");
			}else if($("#s_combo").val() == "recevie_user_nm"){
				$("#recevie_user_nm").val($("#s_value").val());
				$("#send_user_nm").val("");
			}
			
			getAttachApprovalList();
		});
		
		$('#s_combo, #s_value').bind('keypress',function(e){
			if(e.keyCode==13) {
				$("#send_strt_date").val($("#s_send_strt_date").val());
				$("#send_end_date").val($("#s_send_end_date").val());
				
				if($("#s_combo").val() == "send_user_nm"){
					$("#send_user_nm").val($("#s_value").val());
					$("#recevie_user_nm").val("");
				}else if($("#s_combo").val() == "recevie_user_nm"){
					$("#recevie_user_nm").val($("#s_value").val());
					$("#send_user_nm").val("");
				}
				
				getAttachApprovalList();
			}
		});
		
		$("#s_send_strt_date").addClass("ime_readonly").unbind('click').click(function() {
			dpCal(this.id,'yymmdd','<%=CommonUtil.getCurDate("YMD") %>');
		});
		
		$("#s_send_end_date").addClass("ime_readonly").unbind('click').click(function() {
			dpCal(this.id,'yymmdd','<%=CommonUtil.getCurDate("YMD") %>'); 
		});  
	});		
	
	// 새로고침버튼(최상단)
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	// 다운로드 문서 목록 조회.
	function getAttachApprovalList() {
		
		var s_user_cd = "<%=strSessUserCd%>";
		
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=attachApprovalList';
		
		var xhr = new XHRHandler( url, f_s
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
						alert('접속에러');
						return false;
					}
					
					if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
						goCommonError(sContextPath,'_self',$(xmlDoc).find('msg_code').text());
						return false;
					}
					
					$(xmlDoc).find('doc').each(function(){
						
						var items 	= $(this).find('items');
						var rowsObj = new Array();
								
						if(items.attr('cnt')=='0'){
						}else{
							items.find('item').each(function(i) {
								
								var doc_cd 			= $(this).find('DOC_CD').text();
								var file_seq		= $(this).find('FILE_SEQ').text();
								var doc_title 		= $(this).find('DOC_TITLE').text();
								var doc_content 	= $(this).find('DOC_CONTENT').text();
								var doc_state 		= $(this).find('DOC_STATE').text();
								var report_date 	= $(this).find('REPORT_DATE').text();
								var ins_date 		= $(this).find('INS_DATE').text();
								var file_count 		= $(this).find('FILE_COUNT').text();
								var send_user_nm	= $(this).find('SEND_USER_NM').text();
								var recevie_user_nm	= $(this).find('RECEVIE_USER_NM').text();
													
								rowsObj.push({'grid_idx':i+1
									,'DOC_CD':doc_cd
									,'FILE_SEQ':file_seq
									/* ,'DOC_TITLE':"<div><b>"+doc_title+"</b></div>" */
									,'DOC_TITLE':doc_title
									,'DOC_STATE':doc_state
									,'REPORT_DATE':report_date
									,'INS_DATE':ins_date
									,'CHOICE':"<div><font color='red'>[다운로드]</font></div>"
									,'SEND_USER_NM':send_user_nm
									,'RECEVIE_USER_NM':recevie_user_nm
									,'FILE_COUNT':file_count
								});
							});
						}
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						$('#ly_total_cnt').html('[ TOTAL : '+items.attr('cnt')+' ]');
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	
	// 다운로드 문서 안의 파일 목록 조회.
	function getDownFileList(file_seq) {
		
		var sHtml="<div id='dl_downFileList' style='overflow:hidden;display:none;padding:0;border-top:1px solid blue;border-bottom:1px solid blue;border-left:1px solid blue;border-right:1px solid blue;'>";
		sHtml+="<form id='roleForm' name='roleForm' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' name='flag' id='flag'/>";	
		sHtml+="<input type='hidden' name='role_cd' id='role_cd'/>";	
		sHtml+="<input type='hidden' name='role_nm' id='role_nm'/>";
		sHtml+="<input type='hidden' name='no_auth' id='no_auth'/>";
		sHtml+="</form>";
		sHtml+="<table style='width:100%;height:600px;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;height:90%;width:510px;' >";
		
		sHtml+="<table style='width:100%;height:80%;border:none;'>";
		sHtml+="<tr><td id='ly_g_downFileList' style='vertical-align:top;'>";
		sHtml+="<div id='g_downFileList' class='ui-widget-header ui-corner-all'></div>";
		sHtml+="</td></tr>";
		sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
		sHtml+="<div align='right' class='btn_area_s'>";
// 		sHtml+="<span id='btn_ins'>저장</span>";
		sHtml+="</div>";
		sHtml+="</h5></td></tr></table>";
		
		sHtml+="</td></tr></table>";
		
		$('#dl_downFileList').remove();
		$('body').append(sHtml);
		
		var gridObj_downFileList = {
			id : "g_downFileList"
			,colModel:[
			         
				{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'번호',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'FILE_NM',id:'FILE_NM',name:'파일명',width:180,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				,{formatter:gridCellNoneFormatter,field:'SEND_DEF_DIR',id:'SEND_DEF_DIR',name:'서버파일경로',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				,{formatter:gridCellNoneFormatter,field:'FILE_SIZE',id:'FILE_SIZE',name:'크기(KB)',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   		,{formatter:gridCellNoneFormatter,field:'SEND_CD',id:'SEND_CD',name:'보낸서버',width:130,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		/* ,{formatter:gridCellNoneFormatter,field:'FILE_CHOICE',id:'FILE_CHOICE',name:'다운로드',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'} */
		   		
		   		,{formatter:gridCellNoneFormatter,field:'FILE_SEQ',id:'FILE_SEQ',name:'FILE_SEQ',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'FILE_SORT',id:'FILE_SORT',name:'FILE_SORT',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
			,vscroll:false
		};
		
		viewGrid_1(gridObj_downFileList,'ly_'+gridObj_downFileList.id);
		
		dlPop01('dl_downFileList', "파일목록", 800, 400, false);
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=downFileList&file_seq='+file_seq;
		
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
						
						var rowsObj = new Array();
						
						if(items.attr('cnt')=='0'){
						}else{
							
							items.find('item').each(function(i){
								
								var file_seq		= $(this).find('FILE_SEQ').text();
								var file_sort		= $(this).find('FILE_SORT').text();
								var file_nm			= $(this).find('FILE_NM').text();
								var file_size		= $(this).find('FILE_SIZE').text();
								var send_cd			= $(this).find('SEND_CD').text();
								var send_def_dir	= $(this).find('SEND_DEF_DIR').text();
								
								if(file_size == ""){
									var file_size_kb 	= " ";								
								}else{
									var file_size_kb	= Math.ceil((parseInt(file_size))/1024);
								}
								
								rowsObj.push({'grid_idx':i+1
									,'FILE_SEQ':file_seq
									,'FILE_SORT':file_sort
									,'FILE_NM':file_nm
									,'FILE_SIZE':file_size_kb
									,'SEND_CD':send_cd
									,'SEND_DEF_DIR':send_def_dir
									,'FILE_CHOICE':"<div style=\"cursor:pointer;\" onDblclick=\"fileDownload('"+file_seq+"', '"+file_sort+"', 'N');\"><font color='red'>[다운로드]</font></div>"
								});
							});
						}
						
						gridObj_downFileList.rows = rowsObj;
						setGridRows(gridObj_downFileList);
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function fileDownload(file_seq, file_sort, del_yn) {
		
		if(del_yn == "Y"){
			alert("다운로드 만기가 되어 삭제된 파일입니다.");
			return;
		}else{
			location.href="<%=sContextPath %>/works.do?c=fileDownload&zip_yn=N&file_seq="+file_seq+"&file_sort="+file_sort;
		}
	}
	
	function allFileDownload(file_seq, del_yn) {
		
		if(del_yn == "Y"){
			alert("다운로드 만기가 되어 삭제된 파일입니다.");
			return;
		}else{
			location.href="<%=sContextPath %>/works.do?c=allFileDownload&zip_yn=Y&file_seq="+file_seq;
		}
	}
	
</script>