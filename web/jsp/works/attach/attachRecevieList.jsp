<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String user_cd = CommonUtil.isNull(request.getSession().getAttribute("SS_USER_CD"));
	String user_ip = CommonUtil.isNull(request.getSession().getAttribute("SS_USER_IP"));
	String gridId = "g_"+c;
	
	String strt_dt = CommonUtil.isNull(request.getAttribute("STRT_DT"));
	String end_dt = CommonUtil.isNull(request.getAttribute("END_DT"));
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type="hidden" name="STRT_DT" id="STRT_DT" value="<%=strt_dt%>"/>
	<input type="hidden" name="END_DT" id="END_DT" value="<%=end_dt%>"/>
	<input type="hidden" name="RECEVIE_CD" ID="RECEVIE_CD" value="${SS_USER_CD}"/>
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div id='t_<%=gridId %>' class='title_area'>
					<span><%=CommonUtil.getMessage("CATEGORY.GB.20.GB.2004") %></span>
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
				</div>
			</h4>
		</td>
	</tr>
</table>
<script>

	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		console.log("<<<<<<<<<<< attachRecevieList : gridCellCustomFormatter >>>>>>>>>>>");
		var ret = '';
		var file_seq = getCellValue(gridObj,row,'FILE_SEQ');
		var recevie_ip = getCellValue(gridObj,row,'RECEVIE_IP');
		
		if(columnDef.id == 'DOC_TITLE'){
			ret = "<a href='#' onDblclick=\"uplodFileList('"+file_seq+"');\" />"+value+"</a>";
		}
		if(columnDef.id == 'FILE_CNT'){
			ret = "<a href='#' onDblclick=\"uplodFileList('"+file_seq+"');\" />"+value+"</a>";
		}
		
		return ret;
	}
	
	var gridObj = {
		id : "<%=gridId%>"
		,colModel:[
				
			{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'번호',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'DOC_CD',id:'DOC_CD',name:'문서번호',width:110,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellCustomFormatter,field:'DOC_TITLE',id:'DOC_TITLE',name:'제 목',width:250,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		//,{formatter:gridCellCustomFormatter,field:'TITLE',id:'TITLE',name:'제목',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'TRANS_GB',id:'TRANS_GB',name:'구분',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		//,{formatter:gridCellNoneFormatter,field:'SEND_NM',id:'SEND_NM',name:'보내는대상',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		//,{formatter:gridCellNoneFormatter,field:'RECEVIE_IP',id:'RECEVIE_IP',name:'받을대상IP',width:120,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellCustomFormatter,field:'FILE_CNT',id:'FILE_CNT',name:'총파일개수',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'INS_DATE',id:'INS_DATE',name:'보낸날짜',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'FILE_SEQ',id:'FILE_SEQ',name:'FILE_SEQ',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll:false
	};
	
	$(document).ready(function(){
		console.log("<<<<<<<<<<< attachRecevieList : ready >>>>>>>>>>>");
		viewGrid_1(gridObj,"ly_"+gridObj.id);
		getUserRecevieList();
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='검색' style='height:15px;'></a>";
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "기간&nbsp;<input type='text' name='s_strt_dt' id='s_strt_dt' size='10' value='<%=strt_dt%>' readOnly/>&nbsp;~&nbsp;";
		icons += "<input type='text' name='s_end_dt' id='s_end_dt' size='10' value='<%=end_dt%>' readOnly/>&nbsp;&nbsp;";
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$("#STRT_DT").val($("#s_strt_dt").val());
			$("#END_DT").val($("#s_end_dt").val());
			getUserRecevieList();
		});
		
		$("#s_strt_dt").addClass("ime_readonly").unbind('click').click(function() {
			dpCalMin(this.id,'yymmdd','-90');
		});
		$("#s_end_dt").addClass("ime_readonly").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','0');
		});
	});
	
	
	function getUserRecevieList(){
		console.log("<<<<<<<<<<< attachRecevieList : getUserRecevieList >>>>>>>>>>>");
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userRecevieList';
		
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
								var title = $(this).find('TITLE').text();
								var doc_title = $(this).find('DOC_TITLE').text();
								var doc_cd = $(this).find('DOC_CD').text();
								var trans_gb = $(this).find('TRANS_GB').text();
								var send_nm = $(this).find('SEND_NM').text();
								var file_cnt = $(this).find('FILE_CNT').text();
								var ins_date = $(this).find('INS_DATE').text();
								var recevie_ip = $(this).find('RECEVIE_IP').text();
															
								rowsObj.push({'grid_idx':i+1
									,'FILE_SEQ':file_seq
									,'DOC_CD':doc_cd
									,'DOC_TITLE':doc_title
									//,'TITLE':title
									,'TRANS_GB':trans_gb
									,'SEND_NM':send_nm
									,'FILE_CNT':file_cnt
									,'INS_DATE':ins_date
									,'RECEVIE_IP':recevie_ip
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
	
	function uplodFileList(file_seq){
			console.log("<<<<<<<<<<< attachRecevieList : uplodFileList >>>>>>>>>>>");
			
			var sHtml2="<div id='dl_tmp10' style='overflow:hidden;display:none;padding:0;'>";
			sHtml2+="<form id='form2' name='form2' method='post' onsubmit='return false;'>";
			sHtml2+="<table style='width:100%;height:260px;;border:none;'><tr><td style='vertical-align:top;height:100%;width:500px;' >";
			
			sHtml2+="<table style='width:100%;height:100%;border:none;'>";
			
			sHtml2+="<tr><td id='ly_g_tmp10' style='vertical-align:top;' >";
			sHtml2+="<div id='g_tmp10' class='ui-widget-header ui-corner-all'></div>";
			sHtml2+="</td></tr>";
			sHtml2+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
			sHtml2+="<div align='right' class='btn_area_s' >";
			sHtml2+="<div id='ly_total_cnt2' style='padding-top:5px;float:left;'></div>";
			sHtml2+="<span id='btn_alldown'>일괄다운</span>";
			sHtml2+="</h5></td></tr></table>";
			
			sHtml2+="</td></tr></table>";
			
			sHtml2+="</form>";
			
			$('#dl_tmp10').remove();
			$('body').append(sHtml2);
			
			dlPop01('dl_tmp10',"받은파일내역",800,270,false);
			
			var gridObj10 = {
				id : "g_tmp10"
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'번호',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'FILE_NM',id:'FILE_NM',name:'파일명',width:180,headerCssClass:'cellCenter',cssClass:'cellLeft'}
					,{formatter:gridCellNoneFormatter,field:'FILE_SIZE',id:'FILE_SIZE',name:'크기',width:100,headerCssClass:'cellCenter',cssClass:'cellRight'}
					,{formatter:gridCellNoneFormatter,field:'RECEVIE_DIR',id:'FILE_SIZE',name:'디렉토리',width:240,headerCssClass:'cellCenter',cssClass:'cellLeft'}
					,{formatter:gridCellNoneFormatter,field:'SEND_NM',id:'SEND_NM',name:'보내는대상',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
					,{formatter:gridCellNoneFormatter,field:'CHOICE',id:'CHOICE',name:'다운로드',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'FILE_SEQ',id:'FILE_SEQ',name:'FILE_SEQ',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'RECEVIE_IP',id:'RECEVIE_IP',name:'RECEVIE_IP',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   	]
				,rows:[]
			};
			
			viewGrid_1(gridObj10,'ly_'+gridObj10.id);
			getAttachListApp(file_seq);
			
			$("#btn_alldown").button().unbind("click").click(function(){
				var recevie_ip = "";
				attachFileDown(file_seq,'',recevie_ip,'N','Y');
/*				
				var aSelRow = new Array;
				aSelRow = $('#'+gridObj10.id).data('grid').getSelectedRows();
				//var file_seq = "";
				var recevie_ip = "";
				if(aSelRow.length>0){
					//file_seq = getCellValue(gridObj10,aSelRow[0],'FILE_SEQ');
					recevie_ip = getCellValue(gridObj10,aSelRow[0],'RECEVIE_IP');
				}else{
					alert("한개의 파일을 선택 후 다운버튼을 클릭해 주세요.");
					return;
				}
				
				attachFileDown(file_seq,'',recevie_ip,'N','Y');
*/
			});
		}
	
	function getAttachListApp(seq){
		console.log("<<<<<<<<<<< attachRecevieList : getAttachListApp >>>>>>>>>>>");
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=attachListApp&FILE_SEQ='+seq+'&CD=downList';
		
		var xhr = new XHRHandler( url, form2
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
						}
						else{
							items.find('item').each(function(i){
								var file_seq = $(this).find('FILE_SEQ').text();
								var file_sort = $(this).find('FILE_SORT').text();
								var file_nm = $(this).find('FILE_NM').text();
								var file_size = $(this).find('FILE_SIZE').text();
								var file_dir = $(this).find('FILE_DIR').text();
								var recevie_dir = $(this).find('RECEVIE_DIR').text();
								var send_nm = $(this).find('SEND_NM2').text();
								var recevie_ip = $(this).find('RECEVIE_IP').text();
								var del_yn = $(this).find('DEL_YN').text();
								
								rowsObj.push({'grid_idx':i+1
									,'FILE_NM':file_nm
									,'FILE_SIZE':file_size
									,'RECEVIE_DIR':recevie_dir
									,'SEND_NM':send_nm
									,'CHOICE':"<div >[<a href=\"javascript:attachFileDown('"+file_seq+"','"+file_sort+"','"+recevie_ip+"','"+del_yn+"','N');\" >다운로드</a>]</div>"
									,'FILE_SEQ':file_seq
									,'RECEVIE_IP':recevie_ip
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
	

	function attachFileDown(seq, sort, ip, del_yn, down_gb){
		console.log("<<<<<<<<<<< attachRecevieList : attachFileDown >>>>>>>>>>>");
		if(del_yn == "Y"){
			alert("다운로드 만기가 되어 삭제된 파일입니다.");
			return;
		}else{
			
			if(down_gb == "Y"){
				if(confirm("파일을 다운로드 합니다.\n파일 용량이 클 경우 다운로드가 오래 걸릴 수 있습니다.")){
					location.href="<%=sContextPath %>/works.do?c=allFileDownload&FILE_SEQ="+seq;
				}
			}else{
				location.href="<%=sContextPath %>/works.do?c=fileDownload&ZIP_YN=N&GUBUN=Y&FILE_SEQ="+seq+"&FILE_SORT="+sort;
			}
			
		}
	}
	
</script>