<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>
<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));	
	String gridId = "g_"+c;		
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">	
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div id='t_<%=gridId %>' class='title_area'>
					<span><%=CommonUtil.getMessage("CATEGORY.GB.21.GB.2103") %></span>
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

	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		console.log("<<<<<<<<<<< attachPopDownList : gridCellCustomFormatter >>>>>>>>>>>");
		var ret = '';
		var file_seq = getCellValue(gridObj,row,'FILE_SEQ');
		var file_sort = getCellValue(gridObj,row,'FILE_SORT');
		var recevie_ip = getCellValue(gridObj,row,'RECEVIE_IP');
		var del_yn = getCellValue(gridObj,row,'DEL_YN');
		
		if(columnDef.id == 'FILE_NM' || columnDef.id == 'CHOICE' ){
			ret = "<a href='#' onDblclick=\"attachFileDown('"+file_seq+"','"+file_sort+"','"+recevie_ip+"','"+del_yn+"','N');\" />"+value+"</a>";
		}
				
		return ret;
	}

	var gridObj = {
		id : "<%=gridId%>"
		,colModel:[
				
			{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'번호',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellCustomFormatter,field:'FILE_NM',id:'FILE_NM',name:'파일명',width:180,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			,{formatter:gridCellNoneFormatter,field:'FILE_SIZE',id:'FILE_SIZE',name:'크기',width:90,headerCssClass:'cellCenter',cssClass:'cellRight'}
	   		,{formatter:gridCellNoneFormatter,field:'RECEVIE_NM',id:'RECEVIE_NM',name:'받는곳',width:120,headerCssClass:'cellCenter',cssClass:'cellLeft'}	
	   		,{formatter:gridCellNoneFormatter,field:'RECEVIE_DIR',id:'RECEVIE_DIR',name:'받는곳경로',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'CUSINFO_CNT',id:'CUSINFO_CNT',name:'금지어',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'VIRUS_CNT',id:'VIRUS_CNT',name:'바이러스',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter,field:'CHOICE',id:'CHOICE',name:'다운로드',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'FILE_SEQ',id:'FILE_SEQ',name:'FILE_SEQ',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_SORT',id:'FILE_SORT',name:'FILE_SORT',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'DEL_YN',id:'DEL_YN',name:'DEL_YN',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'RECEVIE_IP',id:'RECEVIE_IP',name:'RECEVIE_IP',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll:false
	};
	
	$(document).ready(function(){
		console.log("<<<<<<<<<<< attachPopDownList : ready >>>>>>>>>>>");
		viewGrid_1(gridObj,"ly_"+gridObj.id);
		getAttachListApp('${DOC_CD}');
				
	});		
	
	function getAttachListApp(doc_cd){
		console.log("<<<<<<<<<<< attachPopDownList : getAttachListApp >>>>>>>>>>>");
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=attachListApp&DOC_CD='+doc_cd+'&CD=downList';
		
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
								var file_seq = $(this).find('FILE_SEQ').text();
								var file_sort = $(this).find('FILE_SORT').text();
								var file_nm = $(this).find('FILE_NM').text();
								var file_size = $(this).find('FILE_SIZE').text();
								var recevie_dir = $(this).find('RECEVIE_DIR').text();
								var send_nm = $(this).find('SEND_NM').text();
								var send_nm2 = $(this).find('SEND_NM2').text();
								var recevie_ip = $(this).find('RECEVIE_IP').text();
								var recevie_nm = $(this).find('RECEVIE_NM2').text();
								var del_yn = $(this).find('DEL_YN').text();
								var trans_gb = $(this).find("TRANS_GB").text();
								var cusinfo_cnt = $(this).find("CUSINFO_CNT").text();
								var virus_cnt = $(this).find("VIRUS_CNT").text();
								var v_recevie_nm = ""
									
								if(trans_gb == "00" || trans_gb == "01"){
									v_recevie_nm = recevie_nm+'['+recevie_ip+']';
								}else{
									v_recevie_nm = recevie_nm;
								}
																
								rowsObj.push({'grid_idx':i+1
									,'FILE_NM':'<font color=red>'+file_nm+'</font>'
									,'RECEVIE_DIR':recevie_dir
									,'FILE_SIZE':file_size
									,'RECEVIE_NM':v_recevie_nm
									,'CHOICE':"<div><font color='red'>[다운로드]</font></div>"
									,'FILE_SEQ':file_seq
									,'FILE_SORT':file_sort
									,'DEL_YN':del_yn
									,'RECEVIE_IP':recevie_ip
									,'CUSINFO_CNT':cusinfo_cnt
									,'VIRUS_CNT':virus_cnt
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
	
	function attachFileDown(seq, sort, ip, del_yn, down_gb){
		console.log("<<<<<<<<<<< attachPopDownList : attachFileDown >>>>>>>>>>>");
		if(del_yn == "Y"){
			alert("다운로드 만기가 되어 삭제된 파일입니다.");
			return;
		}else{			
			location.href="<%=sContextPath %>/works.do?c=fileDownload&ZIP_YN=N&GUBUN=Y&FILE_SEQ="+seq+"&FILE_SORT="+sort;
		}
	}
	
</script>