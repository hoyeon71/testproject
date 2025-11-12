<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String user_cd = CommonUtil.isNull(paramMap.get("USER_CD"));
	String gridId = "g_"+c;
	
	String strt_dt = CommonUtil.isNull(request.getAttribute("STRT_DT"));
	String end_dt = CommonUtil.isNull(request.getAttribute("END_DT"));
	String file_seq = CommonUtil.isNull(request.getAttribute("FILE_SEQ"));
	String trans_gb = CommonUtil.isNull(paramMap.get("trans_gb"));
	String approval_state = CommonUtil.isNull(paramMap.get("approval_state"));
	
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type="hidden" name="STRT_DT" id="STRT_DT" value="<%=strt_dt%>"/>
	<input type="hidden" name="END_DT" id="END_DT" value="<%=end_dt%>"/>
	<input type="hidden" name="APPROVAL_STATE" id="APPROVAL_STATE" value="<%=approval_state%>"/>
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div id='t_<%=gridId %>' class='title_area'>
					<span>파일내역[<%=CommonUtil.getMessage("FILE.STATE."+trans_gb) %>]</span>
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId%>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<input type="hidden" name="FILE_SEQ" id="FILE_SEQ"/>
				<input type="hidden" name="PROC" id="PROC"/>
				<div id='hid_inputs' style='display:none;'></div>
			
				<div id="<%=gridId%>" class="ui-widget-header ui-corner-all"></div>
			</form>	
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all">
				<div align='right' class='btn_area'>
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
					<!--<span id="btn_copy" style='display:none;'>파일목록복사</span>-->
				</div>
			</h4>
		</td>
	</tr>
</table>
<form name="editForm" id="editForm" method="post">
	<input type="hidden" name="FILE_SEQ" id="FILE_SEQ"/>
	<input type="hidden" name="PROC" id="PROC"/>
	
	<input type="hidden" name="host" id="host" value=""/>
	<input type="hidden" name="user_id" id="user_id" value=""/>
	<input type="hidden" name="user_pw" id="user_pw" value=""/>
	<input type="hidden" name="port" id="port" value=""/>
</form>
<script>
	
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		console.log("<<<<<<<<<<< attachMainList : gridCellCustomFormatter >>>>>>>>>>>");
		var ret = '';
		var file_seq = getCellValue(gridObj,row,'FILE_SEQ');
		var trans_gb = getCellValue(gridObj,row,'TRANS_GB');
		var trans_status = getCellValue(gridObj,row,'TRANS_STATUS');
		var file_trans_finish = getCellValue(gridObj,row,'FILE_TRANS_FINISH');
		var file_state = getCellValue(gridObj,row,'FILE_STATE');
		var file_nm = getCellValue(gridObj,row,'FILE_NM');
		var file_size = getCellValue(gridObj, row, 'FILE_SIZE');
		var cusinfo_cnt = getCellValue(gridObj, row, 'CUSINFO_CNT');
		var doc_cd = getCellValue(gridObj, row, 'DOC_CD');
		
		if(columnDef.id == 'TITLE'){
			
			if(trans_status == '01'){
				ret = "<a href='#' onDblclick=\"attachModify('"+file_seq+"','"+trans_gb+"','"+file_trans_finish+"');\" /><font color='red'>"+value+"</font></a>";
			}else{
				ret = value;
			}
		}
		if(columnDef.id == 'FILE_TRANS_FINISH'){
			if(trans_status == '01'){
				ret = "<a href='#' onDblclick=\"attachTransStatus('"+file_seq+"','"+file_trans_finish+"');\" />"+value+"</a>";
			}else{
				ret = value;
			}
		}
		if(columnDef.id == 'PROC'){
			if(trans_status == '01'){
				ret = "<a href='#' onDblclick=\"attachDelete('"+file_seq+"','"+file_state+"');\" /><font color='red'>"+value+"</font></a>";
			}else{
				ret = value;
			}
		}
		if(columnDef.id == 'FILE_CNT'){
			ret = "<a href='#' onDblclick=\"uplodFileList('"+file_seq+"');\" /><font color='red'>"+value+"</font></a>";
		}
		
		if(columnDef.id == 'FILE_STATE'){
			if(file_state == '미결' || file_state == '완결' || file_state == '보류' || file_state == '반려'){
				ret = "<a href='#' onDblclick=\"approvalState('"+doc_cd+"');\" /><font color='red'>"+value+"</font></a>";
			}else{
				ret = value;
			}
		}
		
		return ret;
		/*
		if(columnDef.id == 'UPLOAD'){
			ret = "<a href='#' onDblclick=\"attachTrans('"+file_seq+"');\" />"+value+"</a>";
		}
		
		return ret;*/
	}

	var gridObj = {
		id : "<%=gridId%>"
		,colModel:[
				
			//{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'번호',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'번호',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellCustomFormatter,field:'TITLE',id:'TITLE',name:'제목',width:230,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'SEND_NM',id:'SEND_NM',name:'보내는대상',width:90,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'RECEVIE_NM',id:'RECEVIE_NM',name:'받는대상',width:90,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		//,{formatter:gridCellNoneFormatter,field:'TRANS_NM',id:'TRANS_NM',name:'전송구분',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter,field:'FILE_CNT',id:'FILE_CNT',name:'파일',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'CUSINFO_CHK_YN',id:'CUSINFO_CHK_YN',name:'금지어',width:65,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'VIRUS_CHK_YN',id:'VIRUS_CHK_YN',name:'바이러스',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		//,{formatter:gridCellNoneFormatter,field:'CUSINFO_CHK_NOT',id:'CUSINFO_CHK_NOT',name:'미처리건',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter,field:'FILE_STATE',id:'FILE_STATE',name:'결재상태',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'TRANS_CNT',id:'TRANS_CNT',name:'전송완료여부',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'INS_DATE',id:'INS_DATE',name:'등록일',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		//,{formatter:gridCellCustomFormatter,field:'FILE_TRANS_FINISH',id:'FILE_TRANS_FINISH',name:'결재완료대기',width:85,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter,field:'PROC',id:'PROC',name:'처리',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		//,{formatter:gridCellCustomFormatter,field:'UPLOAD',id:'UPLOAD',name:'서버로전송',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'FILE_SEQ',id:'FILE_SEQ',name:'FILE_SEQ',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'TRANS_GB',id:'TRANS_GB',name:'TRANS_GB',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'TRANS_STATUS',id:'TRANS_STATUS',name:'TRANS_STATUS',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_TRANS_FINISH',id:'FILE_TRANS_FINISH',name:'FILE_TRANS_FINISH',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'DOC_CD',id:'DOC_CD',name:'DOC_CD',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll:false
	};
	
	$(document).ready(function(){
		
		console.log("<<<<<<< attachMainList : ready >>>>>>>");
		viewGrid_1(gridObj,"ly_"+gridObj.id);
		getAttachList();
		
		var approval_state = $("select[name='approval_state']").val();
		var trans_gb = '<%=trans_gb%>';
		if(trans_gb == "01" || trans_gb == "03"){
			//$("#btn_copy").show();
		}else{
			//$("#btn_copy").hide();
		}
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='검색' style='height:15px;'></a>";
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "결재상태&nbsp;<select id='approval_state' name='approval_state'>";
		icons += "<option value=''>전체</option>";
		icons += "<option value='00'>보관</option>";
		icons += "<option value='01'>미결</option>";
		icons += "<option value='02'>완결</option>";
		icons += "<option value='03'>보류</option>";
		icons += "<option value='04'>반려</option>";
		icons += "</select>&nbsp;&nbsp;&nbsp;";
		icons += "기간&nbsp;<input type='text' name='s_strt_dt' id='s_strt_dt' size='10' value='<%=strt_dt%>' readOnly/>&nbsp;~&nbsp;";
		icons += "<input type='text' name='s_end_dt' id='s_end_dt' size='10' value='<%=end_dt%>' readOnly/>&nbsp;&nbsp;";
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$("#STRT_DT").val($("#s_strt_dt").val());
			$("#END_DT").val($("#s_end_dt").val());
			$("#APPROVAL_STATE").val($("#approval_state").val());
			getAttachList();
		});
		
		$("#s_strt_dt").addClass("ime_readonly").unbind('click').click(function() {
			dpCalMin(this.id,'yymmdd','-90');
		});
		$("#s_end_dt").addClass("ime_readonly").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','90');
		});
		
		$("#btn_write" ).button().unbind('click').click(function(){
			top.popAttachUpload('');
		});
		
		/*$("#btn_copy").button().unbind("click").click(function(){

			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				var file_seq = getCellValue(gridObj,aSelRow[0],'FILE_SEQ');
				
				if(confirm("선택한 내용을 복사하시겠습니까?")){
					$("#editForm").find("input[name='FILE_SEQ']").val(file_seq);
					$("#editForm").find("input[name='PROC']").val("FILE_COPY");
					$("#editForm").attr("target", prcFrameId);
					$("#editForm").attr("action", "<%=sContextPath %>/works.do?c=c2001_p");
					$("#editForm").submit();
				}
			}else{
				alert("복사하려는 항목을 선택해 주세요.");
				return;
			}
		});*/
	});
	
	function getAttachList(){
		console.log("<<<<<<<<<<< attachMainList : getAttachList >>>>>>>>>>>");
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=attachList&USER_CD=<%=user_cd%>&FILE_SEQ=<%=file_seq%>&TRANS_GB=<%=trans_gb%>';
		
		var xhr = new XHRHandler( url, f_s
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
						alert('접속에러');
						return false;
					}
					//console.log(xmlDoc);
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
								var file_seq = $(this).find('FILE_SEQ').text();
								var file_sort = $(this).find('FILE_SORT').text();
								var title = $(this).find('TITLE').text();
								var send_nm = $(this).find('SEND_NM').text();
								var recevie_nm = $(this).find('RECEVIE_NM').text();
								var trans_gb = $(this).find('TRANS_GB').text();
								var trans_gb_nm = $(this).find('TRANS_GB_NM').text();
								var cusinfo_chk_yn = $(this).find('CUSINFO_CHK_YN').text();
								var cusinfo_chk_not = $(this).find('CUSINFO_CHK_NOT').text();
								var virus_chk_yn = $(this).find('VIRUS_CHK_YN').text();
								var file_state = $(this).find('FILE_STATE').text();
								var ins_date = $(this).find('INS_DATE').text();
								var trans_status = $(this).find('TRANS_STATUS').text();
								var file_trans_finish = $(this).find('FILE_TRANS_FINISH').text();
								var file_cnt = $(this).find("FILE_CNT").text();
								var file_nm = $(this).find("FILE_NM").text();
								var file_size = $(this).find("FILE_SIZE").text();
								var cusinfo_cnt = $(this).find("CUSINFO_CNT").text();
								var virus_cnt = $(this).find("VIRUS_CNT").text();
								var doc_cd = $(this).find("DOC_CD").text();
								var trans_cnt = $(this).find("TRANS_CNT").text();
								var del_yn = $(this).find("DEL_YN").text();
								var del = ""
								if(del_yn == "N" || del_yn == ""){
									del = "<div >[삭제]</div>";
								}else{
									del = "";
								}
								
								rowsObj.push({'grid_idx':i+1
									,'FILE_SEQ':file_seq
									,'TITLE':title
									,'SEND_NM':send_nm
									,'RECEVIE_NM':recevie_nm
									,'TRANS_GB':trans_gb
									,'TRANS_NM':trans_gb_nm
									,'CUSINFO_CHK_YN':cusinfo_chk_yn
									,'CUSINFO_CHK_NOT':cusinfo_chk_not
									,'VIRUS_CHK_YN':virus_chk_yn
									,'FILE_CNT':file_cnt
									,'FILE_STATE':file_state
									,'TRANS_CNT':trans_cnt
									,'INS_DATE':ins_date
									,'TRANS_STATUS':trans_status
									,'FILE_TRANS_FINISH':file_trans_finish
									,'FILE_NM':file_nm
									,'FILE_SIZE':file_size
									,'CUSINFO_CNT':cusinfo_cnt
									,'VIRUS_CNT':virus_cnt
									,'DOC_CD':doc_cd
									,'PROC':del
									//,'UPLOAD':"<div>전송</div>"
								});
								

							});
							//rowsObj = $.parseJSON($(this).find('json').text());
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
	function attachModify(file_seq, trans_gb, trans_finish){
		//top.popAttachUpload(file_seq);
		console.log("<<<<<<<<<<< attachMainList : attachModify >>>>>>>>>>>");
		if(trans_finish == "완료"){
			alert("결재완료대기 처리한 내용은 수정하실 수 없습니다.");
			return;
		}else{
			$("#editForm").find("input[name='FILE_SEQ']").val(file_seq);
			
			if(trans_gb == "00" || trans_gb == "02"){ //메뉴 위치 변경으로 c0207 -> c2002로 변경
				$("#editForm").attr("action", "<%=sContextPath %>/works.do?c=c2003&USER_CD=<%=user_cd%>&target="+trans_gb);
				//$("#editForm").attr("action", "<%=sContextPath %>/works.do?c=c2101&USER_CD=<%=user_cd%>&target="+trans_gb+"&gb=trans");
			}else if(trans_gb == "01" || trans_gb == "03"){
				$("#editForm").attr("action", "<%=sContextPath %>/works.do?c=c2003&USER_CD=<%=user_cd%>&target="+trans_gb);
				//$("#editForm").attr("action", "<%=sContextPath %>/works.do?c=c2101&USER_CD=<%=user_cd%>&target="+trans_gb+"&gb=trans");
			}
			
			$("#editForm").submit();
		}
	}
	function attachDelete(file_seq, file_state){
		console.log("<<<<<<<<<<< attachMainList : attachDelete >>>>>>>>>>>");
		if(file_state != ""){
			alert("결재 진행 또는 완료된 파일은 삭제하실 수 없습니다.");
			return;
		}else{
			if(confirm("해당 내용을 삭제하시겠습니까?")){
				var f = document.f_1;
				
				try{viewProgBar(true);}catch(e){}
				
				f.FILE_SEQ.value = file_seq;
				f.PROC.value = "DEL";
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=c2001_p"; 
				f.submit();
				
				try{viewProgBar(false);}catch(e){}
			}
		}
	}
	function attachTransStatus(file_seq, finish){
		console.log("<<<<<<<<<<< attachMainList : attachTransStatus >>>>>>>>>>>");
		if(finish == "등록중"){
			if(confirm("해당 내용을 완료처리 하시겠습니까?\n\n완료처리를 하면 수정이 불가능합니다.")){
				
				$("#editForm").find("input[name='FILE_SEQ']").val(file_seq);
				$("#editForm").find("input[name='PROC']").val("TRANS_UPDATE");
				$("#editForm").attr("target", prcFrameId);
				$("#editForm").attr("action", "<%=sContextPath %>/works.do?c=c2001_p");
				$("#editForm").submit();
			}
		}else{
			alert("이미 완료 처리된 내용입니다.");
			return;
		}
	}
	function attachTrans(file_seq){
		console.log("<<<<<<<<<<< attachMainList : attachTrans >>>>>>>>>>>");
		if(confirm("해당 내용을 전송하시겠습니까?")){

			$("#editForm").find("input[name='FILE_SEQ']").val(file_seq);
			$("#editForm").find("input[name='PROC']").val("TRANS");
			$("#editForm").attr("target", prcFrameId);
			$("#editForm").attr("action", "<%=sContextPath %>/works.do?c=c2001_p");
			$("#editForm").submit();
		}
	}
	function uplodFileList(file_seq){
		console.log("<<<<<<<<<<< attachMainList : uplodFileList >>>>>>>>>>>");
		var sHtml2="<div id='dl_tmp10' style='overflow:hidden;display:none;padding:0;'>";
		sHtml2+="<form id='form2' name='form2' method='post' onsubmit='return false;'>";
		sHtml2+="<table style='width:100%;height:395px;;border:none;'><tr><td style='vertical-align:top;height:100%;width:500px;' >";
		
		sHtml2+="<table style='width:100%;height:100%;border:none;'>";
		
		sHtml2+="<tr><td id='ly_g_tmp10' style='vertical-align:top;' >";
		sHtml2+="<div id='g_tmp10' class='ui-widget-header ui-corner-all'></div>";
		sHtml2+="</td></tr>";
		sHtml2+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
		sHtml2+="<div align='right' class='btn_area_s' >";
		sHtml2+="<div id='ly_total_cnt2' style='padding-top:5px;float:left;'>";
		sHtml2+="</div>";
		sHtml2+="</h5></td></tr></table>";
		
		sHtml2+="</td></tr></table>";
		
		sHtml2+="</form>";
		
		$('#dl_tmp10').remove();
		$('body').append(sHtml2);
		
		dlPop01('dl_tmp10',"첨부파일내역",600,410,false);
		
		var gridObj10 = {
			id : "g_tmp10"
			,colModel:[
				{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'번호',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'FILE_NM',id:'FILE_NM',name:'파일명',width:160,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				,{formatter:gridCellNoneFormatter,field:'FILE_SIZE',id:'FILE_SIZE',name:'크기(Byte)',width:100,headerCssClass:'cellCenter',cssClass:'cellRight'}
//				,{formatter:gridCellNoneFormatter,field:'SEND_NM',id:'SEND_NM',name:'보내는대상',width:180,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'RECEVIE_NM',id:'RECEVIE_NM',name:'받는대상',width:180,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				,{formatter:gridCellNoneFormatter,field:'CUSINFO_CNT',id:'CUSINFO_CNT',name:'금지어',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'VIRUS_CNT',id:'VIRUS_CNT',name:'바이러스',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'RECEVIE_TRANS_STATUS',id:'RECEVIE_TRANS_STATUS',name:'전송상태',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'FILE_DOWN',id:'FILE_DOWN',name:'파일다운여부',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				
		   		,{formatter:gridCellNoneFormatter,field:'FILE_SEQ',id:'FILE_SEQ',name:'FILE_SEQ',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
		};
		
		viewGrid_1(gridObj10,'ly_'+gridObj10.id);
		getAttachListApp(file_seq);
		
	}
	
	function getAttachListApp(seq){
		console.log("<<<<<<<<<<< attachMainList : getAttachListApp >>>>>>>>>>>");
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt2').html('');
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=attachListApp&FILE_SEQ='+seq+'&CD=mainList';
		
		var xhr = new XHRHandler( url, null
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
						alert('접속에러');
						return false;
					}
					//console.log(xmlDoc);
					if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
						goCommonError(sContextPath,'_self',$(xmlDoc).find('msg_code').text());
						return false;
					}
					$(xmlDoc).find('doc').each(function(){
						
						var items = $(this).find('items');
						var rowsObj = new Array();
								
						if(items.attr('cnt')=='0'){
						}else{
							items.find('item').each(function(i){
								var file_seq = $(this).find('FILE_SEQ').text();
/* 								var file_sort = $(this).find('FILE_SORT').text(); */
								var file_nm = $(this).find('FILE_NM').text();
								var file_size = $(this).find('FILE_SIZE').text();
/* 								var file_dir = $(this).find('FILE_DIR').text(); */
/* 								var send_nm = $(this).find('SEND_NM').text(); */
 								var recevie_nm = $(this).find('RECEVIE_NM2').text();
								var cusinfo_cnt = $(this).find('CUSINFO_CNT').text();
								var virus_cnt = $(this).find('VIRUS_CNT').text();
								var recevie_trans_status = $(this).find('RECEVIE_TRANS_STATUS').text();
								var file_down = $(this).find('FILE_DOWN').text();
								
								rowsObj.push({'grid_idx':i+1
									,'FILE_NM':file_nm
									,'FILE_SIZE':file_size
/* 									,'SEND_NM':send_nm */
 									,'RECEVIE_NM':recevie_nm
									,'CUSINFO_CNT':cusinfo_cnt
									,'VIRUS_CNT':virus_cnt
/*  									,'CHOICE':"<div >[<a href=\"javascript:goFileSeqSelect('"+file_seq+"','"+file_sort+"');\" >다운로드</a>]</div>" */
									,'FILE_SEQ':file_seq
									,'RECEVIE_TRANS_STATUS':recevie_trans_status
									,'FILE_DOWN':file_down
								});
								

							});
						
						}
						var obj = $("#g_tmp10").data('gridObj');
						obj.rows = rowsObj;
						setGridRows(obj);
						$('#ly_total_cnt2').html('[ TOTAL : '+items.attr('cnt')+' ]');
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	function approvalState(doc_cd){
		console.log("<<<<<<<<<<< attachMainList : approvalState >>>>>>>>>>>");
		var sHtml2="<div id='dl_tmp11' style='overflow:hidden;display:none;padding:0;'>";
		sHtml2+="<form id='form2' name='form2' method='post' onsubmit='return false;'>";
		sHtml2+="<table style='width:100%;height:200px;;border:none;'><tr><td style='vertical-align:top;height:100%;width:500px;' >";
		
		sHtml2+="<table style='width:100%;height:100%;border:none;'>";
		
		sHtml2+="<tr><td id='ly_g_tmp11' style='vertical-align:top;' >";
		sHtml2+="<div id='g_tmp11' class='ui-widget-header ui-corner-all'></div>";
		sHtml2+="</td></tr></table>";
		
		
		sHtml2+="</td></tr></table>";
		
		sHtml2+="</form>";
		
		$('#dl_tmp11').remove();
		$('body').append(sHtml2);
		
		dlPop01('dl_tmp11',"결재진행상황",530,220,false);
		var gridObj11 = {
			id : "g_tmp11"
			,colModel:[
				{formatter:gridCellNoneFormatter,field:'approval_order',id:'approval_order',name:'결재순서',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'approval_gb_nm',id:'approval_gb_nm',name:'결재구분',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'approval_user_nm',id:'approval_user_nm',name:'결재자',width:180,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				,{formatter:gridCellNoneFormatter,field:'approval_info',id:'approval_info',name:'결 재',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'approval_date',id:'approval_date',name:'결재일',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			   	
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
		};
		
		viewGrid_1(gridObj11,'ly_'+gridObj11.id);
		gapprovalStateList(doc_cd);
	}
	
	function gapprovalStateList(doc_cd){
		console.log("<<<<<<<<<<< attachMainList : gapprovalStateList >>>>>>>>>>>");
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=approvalLineUserList&s_doc_cd='+doc_cd;
		var xhr = new XHRHandler( url, null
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
						
						var items = $(this).find('items');
						var rowsObj = new Array();
						
						if(items.attr('cnt')=='0'){
						}else{
							
							items.find('item').each(function(i){
								var doc_cd = $(this).find('doc_cd').text();
								var approval_seq = $(this).find('approval_seq').text();
								
								var approval_user_cd = $(this).find('approval_user_cd').text();
								var approval_user_nm = $(this).find('approval_user_nm').text();
								var approval_dept_nm = $(this).find('approval_dept_nm').text();
								var approval_duty_nm = $(this).find('approval_duty_nm').text();
								
								var approval_order = $(this).find('approval_order').text();
								var approval_gb = $(this).find('approval_gb').text();
								var approval_gb_nm = $(this).find('approval_gb_nm').text();
								
								var approval_state = $(this).find('approval_state').text();
								var approval_state_nm = $(this).find('approval_state_nm').text();
								var approval_date = $(this).find('approval_date').text();
								var approval_comment = $(this).find('approval_comment').text();
								var approval_date = $(this).find('approval_date').text();
								
								var approval_info = '';
								if(approval_comment!=''){
									approval_info+="<div >["+approval_state_nm+"]<span id='ly_comment' title='"+approval_comment+"'>[....]</span></div>";
								}else{
									approval_info+="<div >["+approval_state_nm+"]</div>";
								}
								if(approval_date!='') approval_info+="<div>["+approval_date+"]</div>";
								
								rowsObj.push({'grid_idx':i
												,'doc_cd':doc_cd
												,'approval_seq':approval_seq
												
												,'approval_user_cd':approval_user_cd
												,'approval_user_nm':'['+approval_dept_nm+']'+'['+approval_duty_nm+'] '+approval_user_nm
											
												,'approval_order':approval_order
												,'approval_gb':approval_gb
												,'approval_gb_nm':approval_gb_nm
												
												,'approval_info':approval_info
												,'approval_date':approval_date
								});
							});
						}
						
						var obj = $("#g_tmp11").data('gridObj');
						obj.rows = rowsObj;
						setGridRows(obj);
						
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	function serverToPcCopy(file_seq){
		console.log("<<<<<<<<<<< attachMainList : serverToPcCopy >>>>>>>>>>>");
		var sHtml="<div id='dl_tmp1' style='overflow:hidden;display:none;padding:0;'>";
		sHtml+="<form id='f_2' name='f_2' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' id='PROC' name='PROC' />";
		sHtml+="<input type='hidden' id='trans_gb' name='trans_gb' value='<%=trans_gb%>'/>";
		sHtml+="<table style='width:100%;height:300px;;border:none;'>";
		sHtml+="<tr><td>&nbsp;</td></tr>";
		sHtml+="<tr><td style='vertical-align:top;width:500px;'>";
		sHtml+="<div>제목&nbsp;:&nbsp;<input type='text' name='TITLE' id='TITLE' style='width:70%'/>";
		sHtml+="</div></td></tr>";
		sHtml+="<tr><td style='vertical-align:top;height:100%;width:500px;'>";
		sHtml+="<table style='width:100%;height:100%;border:none;'>";
		sHtml+="<tr><td id='ly_g_tmp1' style='vertical-align:top;'>";
		sHtml+="<div id='g_tmp1' class='ui-widget-header ui-corner-all'></div>";
		sHtml+="</td></tr>";
		sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all'>";
		sHtml+="<div align='right' class='btn_area_s'>";
		sHtml+="<span id='btn_modify'>전송하기</span>";
		sHtml+="</div>";
		sHtml+="</h5></td></tr></table>";
		
		sHtml+="</td></tr></table>";
		
		sHtml+="</form>";
		
		$('#dl_tmp1').remove();
		$('body').append(sHtml);
		
		$("#btn_modify").show();
		
		var gridObj_s_1 = {
			id : "g_tmp1"
			,colModel:[
				{formatter:gridCellNoneFormatter,field:'FILE_NM',id:'FILE_NM',name:'파일명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				,{formatter:gridCellNoneFormatter,field:'SEND_DIR',id:'SEND_DIR',name:'송신경로',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				,{formatter:gridCellNoneFormatter,field:'FILE_DIR',id:'FILE_DIR',name:'수신경로',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				,{formatter:gridCellNoneFormatter,field:'NEW_FILE_NM',id:'NEW_FILE_NM',name:'새파일명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				,{formatter:gridCellNoneFormatter,field:'NEW_SEND_DIR',id:'NEW_SEND_DIR',name:'새송신경로',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				,{formatter:gridCellNoneFormatter,field:'NEW_FILE_DIR',id:'NEW_FILE_DIR',name:'새수신경로',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				,{formatter:gridCellNoneFormatter,field:'FILE_SEQ',id:'FILE_SEQ',name:'FILE_SEQ',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				,{formatter:gridCellNoneFormatter,field:'FILE_SORT',id:'FILE_SORT',name:'FILE_SORT',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
			,vscroll : false
		};
		
		viewGrid_1(gridObj_s_1,"ly_"+gridObj_s_1.id);
		
		dlPop01('dl_tmp1',"복사",750,350,false);
		
		fileCopyList(file_seq)
		
		$("#btn_modify").button().unbind("click").click(function(){
			
			if(isNullInput($('#f_2 #TITLE'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
			
			var f = document.f_2;
			
			if(confirm("변경된 내용으로 파일전송을 하시겠습니까?")){
				try{viewProgBar(true);}catch(e){}
				
				f.PROC.value = "FILE_INFO_DOWN";
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=c2001_p";
				f.submit();
			}
		});
	
	}
	
	function fileCopyList(file_seq){
		console.log("<<<<<<<<<<< attachMainList : fileCopyList >>>>>>>>>>>");
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=fileCopyList&FILE_SEQ='+file_seq;
		
		var xhr = new XHRHandler( url, f_s
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
						alert('접속에러');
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
						
								var file_seq = $(this).find('FILE_SEQ').text();
								var file_sort = $(this).find('FILE_SORT').text();
								var title = $(this).find('TITLE').text();
								var send_cd = $(this).find('SEND_CD').text();
								var send_ip = $(this).find('SEND_IP').text();
								var recevie_cd = $(this).find('RECEVIE_CD').text();
								var recevie_ip = $(this).find('RECEVIE_IP').text();
								var file_nm = $(this).find('FILE_NM').text();
								var file_dir = $(this).find('FILE_DIR').text();
								var send_dir = $(this).find('SEND_DIR').text();
								
								
								rowsObj.push({
									'grid_idx':i+1
									,'FILE_NM':file_nm
									,'SEND_DIR':send_dir
									,'FILE_DIR':file_dir
									,'NEW_FILE_NM':"<div><input type='text' name='NEW_FILE_NM' id='NEW_FILE_NM' value='"+file_nm+"'/></div>"
									,'NEW_SEND_DIR':"<div><input type='hidden' name='FILE_SEQ' id='FILE_SEQ' value='"+file_seq+"'/><input type='hidden' name='SEND_CD' id='SEND_CD' value='"+send_cd+"'/><input type='text' name='NEW_SEND_DIR' id='NEW_SEND_DIR' value='"+send_dir+"'/></div>"
									,'NEW_FILE_DIR':"<div><input type='hidden' name='FILE_SORT' id='FILE_SORT' value='"+file_sort+"'/><input type='hidden' name='SEND_IP' id='SEND_IP' value='"+send_ip+"'/><input type='text' name='NEW_FILE_DIR' id='NEW_FILE_DIR' value='"+file_dir+"'/></div>"
									,'FILE_SEQ':file_seq
									,'FILE_SORT':file_sort
								});
							});
						
						}
						
						var obj = $("#g_tmp1").data('gridObj');
						obj.rows = rowsObj;
						setGridRows(obj);
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
</script>