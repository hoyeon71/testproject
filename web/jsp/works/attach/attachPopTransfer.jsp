<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String user_cd = CommonUtil.isNull(paramMap.get("USER_CD"));
	String file_seq = CommonUtil.isNull(paramMap.get("FILE_SEQ"));

	String user_ip = CommonUtil.isNull(request.getSession().getAttribute("SS_USER_IP"));
	String gridId_1 = "g_"+c+"_1";
	String gridId_2 = "g_"+c+"_2";
	String gridId_3 = "g_"+c+"_3";
	String gridId_4 = "g_"+c+"_4";
	String gridId_5 = "g_"+c+"_5";
	
	String search_type = CommonUtil.isNull(paramMap.get("search_type"));
	String search_word = CommonUtil.isNull(paramMap.get("search_word"));
	String target = CommonUtil.isNull(paramMap.get("target"));
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type="hidden" name="host" id="host"/>
	<input type="hidden" name="user_id" id="user_id"/>
	<input type="hidden" name="user_pw" id="user_pw"/>
	<input type="hidden" name="port" id="port"/>
	<input type="hidden" name="ser_dir" id="ser_dir"/>
	<input type="hidden" name="send_cd" id="send_cd"/>
	<input type="hidden" name="recevie_cd" id="recevie_cd"/>
	<input type="hidden" name="search_type" id="search_type"/>
	<input type="hidden" name="search_word" id="search_word"/>
	<input type="hidden" name="file_seq" id="file_seq"/>
	<input type="hidden" name="ser_trans_gb" id="ser_trans_gb"/>
	<input type="hidden" name="USER_CD" id="USER_CD" value="${SS_USER_CD}"/>
</form>
<c:set var="gb_cd" value="${fn:split(GB_CD,',')}"/>
<c:set var="gb_nm" value="${fn:split(GB_NM,',')}"/>

<table style='width:100%;height:100%;border:none;'>
<tr>
	<td>
		<table style='width:100%;border:none;'>
			<tr>
				<td style='vertical-align:top;' colspan="2">
					<h4 class="ui-widget-header ui-corner-all"  >
						<div class='title_area'>
							<span>파일전송[<%=CommonUtil.getMessage("FILE.STATE."+target) %>]</span>
						</div>
					</h4>
				</td>
			</tr>
		</table>
	</td>
</tr>
<tr style="height:60%">
	<td style='vertical-align:top;'>
		<h4  class="ui-widget-header ui-corner-all">
		<table style='width:100%;height:100%;border:none;'>
			<input type="hidden" name="target" id="target" value="<%=target%>"/>
			<input type="hidden" name="TITLE" id="TITLE" value="${DOC_CD}" style="width:100%;"/>
			<tr>
				<td align="left" style='width:45%;vertical-align:top;'>
					<table id="send_01" style='height:300px;width:100%;border:none;display:none;'>
						<tr>
							<td id='ly_<%=gridId_1%>' style='height:300px;width:100%;vertical-align:top;'>
								<form id="send01" name="send01" method="post" onsubmit="return false;" >
									<div style="float:left;">
										서버명&nbsp;:&nbsp;<input type="text" name="ser_nm" id="ser_nm" readOnly/>&nbsp;&nbsp;
										<input type="hidden" name="host" id="host"/>
										<input type="hidden" name="user_id" id="user_id"/>
										<input type="hidden" name="user_pwd" id="user_pwd"/>
										<input type="hidden" name="port" id="port"/>
										<input type="hidden" name="send_cd" id="send_cd"/>
										<input type="hidden" name="send_ip" id="send_ip"/>
										<input type="hidden" name="ser_trans_gb" id="ser_trans_gb"/>
										<span id="btn_connect1">서버접속</span>
									</div>
									<div id="popServer1" style="float:right;width:80px;">서버선택</div>
									<br><br>
									위&nbsp;&nbsp;&nbsp;치&nbsp;:&nbsp;<input type="text" name="ser_dir" id="ser_dir" style="width:20%;" readOnly>&nbsp;<input type="text" name="remote_dir1" id="remote_dir1" style="width:66%;" readOnly/>
									<br><br>
									<div id="<%=gridId_1%>" class="ui-widget-header ui-corner-all"></div>
								</form>	
							</td>
						</tr>
					</table>
					<table id="send_00" style='height:300px;width:100%;border:none;display:none;'>
						<tr><td></td></tr>
						<tr>
							<td id='ly_<%=gridId_5%>' style='height:300px;width:48%;vertical-align:top;'>
								<form name="send00" id="send00" method="post" onsubmit="return false;" enctype="multipart/form-data">
									<div style="float:left;">
										<input type="hidden" name="send_cd" id="send_cd" value="${SS_USER_CD}"/>
										<input type="hidden" name="file_seq" id="file_seq" value="${FILE_SEQ}"/>
										<input type="hidden" name="send_ip" id="send_ip" value="<%=user_ip%>"/>
										<input type="hidden" name="remote_dir2" id="remote_dir2"/>
										<input type="hidden" name="recevie_cd" id="recevie_cd"/>
										<input type="hidden" name="recevie_ip" id="recevie_ip"/>
										<input type="hidden" name="send_def_dir" id="send_def_dir"/>
										<input type="hidden" name="recevie_def_dir" id="recevie_def_dir"/>
										<input type="hidden" name="title" id="title"/>
										<input type="hidden" name="target" id="target"/>
										<input type="hidden" name="PROC" id="PROC"/>
										<input type="hidden" name="doc_cd" id="doc_cd" value="${DOC_CD}"/>
									</div>	
									<div style="float:right;width:50px;"></div>								
									<br><br>
									&nbsp;
									<br><br>
									<div id="<%=gridId_5%>" class="ui-widget-header ui-corner-all"></div>
								</form>
							</td>
						</tr>
					</table>
				</td>
				<td style='width:45%;vertical-align:top;'>
					<table id ='recevie_01' style='height:300px;width:100%;border:none;display:none;'>
						<tr>
							<td id='ly_<%=gridId_2%>' style='height:300px;width:100%;vertical-align:top;'>
								<form id="recevie01" name="recevie01" method="post" onsubmit="return false;" >
									<div style="float:left;">
										서버명&nbsp;:&nbsp;<input type="text" name="ser_nm" id="ser_nm" readOnly/>&nbsp;&nbsp;
										<input type="hidden" name="host" id="host"/>
										<input type="hidden" name="user_id" id="user_id"/>
										<input type="hidden" name="user_pwd" id="user_pwd"/>
										<input type="hidden" name="port" id="port"/>
										<input type="hidden" name="remote_dir2" id="remote_dir2"/>
										<input type="hidden" name="recevie_cd" id="recevie_cd"/>
										<input type="hidden" name="recevie_ip" id="recevie_ip"/>
										<input type="hidden" name="ser_trans_gb" id="ser_trans_gb"/>
										<span id="btn_connect2">서버접속</span>
									</div>
									<div id="popServer2" style="float:right;width:80px;">서버선택</div>
									
									<br><br>
									위&nbsp;&nbsp;&nbsp;치&nbsp;:&nbsp;<input type="text" name="ser_dir" id="ser_dir" style="width:20%;" readOnly>&nbsp;<input type="text" name="remote_dir2" id="remote_dir2" style="width:66%;" readOnly/>
									<br><br>
									<div id="<%=gridId_2%>" class="ui-widget-header ui-corner-all"></div>
								</form>	
							</td>
						</tr>
					</table>
					<table id ='recevie_00' style='height:300px;width:100%;border:none;display:none;'>
						<tr>
							<td id='ly_<%=gridId_4 %>' style='height:300px;width:100%;vertical-align:top;'>
								<form id="recevie00" name="recevie00" method="post" onsubmit="return false;" >
									<input type="hidden" name="recevie_cd" id="recevie_cd"/>
									<input type="hidden" name="recevie_ip" id="recevie_ip"/>
									<input type="hidden" name="recevie_dir2" id="recevie_dir2"/>
									
									<div style="float:left;"></div>
									<div style="float:right;width:50px;"></div>
									
									<br><br>
									사용자&nbsp;:&nbsp;<input type="text" name="recevie_nm" id="recevie_nm" style="width:86%;" readonly/>
									<br><br>
									<div id="<%=gridId_4 %>" class="ui-widget-header ui-corner-all"></div>
								</form>
							</td>
						</tr>
					</table>
				</td>
			</tr>
		</table>
		</h4>
	</td>
</tr>
<tr>
	<td>
		<h4  class="ui-widget-header ui-corner-all">
			<div align='right' class='btn_area'>
				<!--<span id="btn_reserve" style="float:left;">예약전송설정</span>--><span id='btn_write'>전송추가</span>
			</div>
		</h4>
	</td>
</tr>
<tr style="height:40%;">
	<td style='vertical-align:top;'>
		<h4  class="ui-widget-header ui-corner-all">
		<table style='width:100%;border:none;'>
			<tr style='vertical-align:top;'>
				<td  style='width:100%;vertical-align:top;' colspan="2">
					<table style='width:100%;height:210px;border:none;'>
						<tr>
							<td id='ly_<%=gridId_3%>' style='width:48%;vertical-align:top;'>
								<div id="<%=gridId_3%>" class="ui-widget-header ui-corner-all"></div>
							</td>
						</tr>
					</table>
				</td>
			</tr>
		</table>
		</h4>
		<h4  class="ui-widget-header ui-corner-all">
		<table style='width:100%;border:none;'>
			<tr>
				<td style='vertical-align:top;' colspan="2">
					<div align='right' class='btn_area'>
						<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
							<span id='btn_alldel'>파일삭제</span>&nbsp;&nbsp;<span id='btn_approval'>파일저장</span>
					</div>
				</td>
			</tr>
		</table>
		</h4>
	</td>
</tr>
</table>
<form name="writeform" id="writeForm" method="post">
	<input type="hidden" name="file_seq" id="file_seq"/>
	<input type="hidden" name="remote_dir1" id="remote_dir1"/>
	<input type="hidden" name="remote_dir2" id="remote_dir2"/>
	<input type="hidden" name="file_name" id="file_name"/>
	<input type="hidden" name="dir_yn" id="dir_yn"/>
	<input type="hidden" name="PROC" id="PROC"/>
	<input type="hidden" name="title" id="title"/>
	<input type="hidden" name="file_size" id="file_size"/>
	<input type="hidden" name="send_cd" id="send_cd"/>
	<input type="hidden" name="recevie_cd" id="recevie_cd"/>
	<input type="hidden" name="target" id="target"/>
	<input type="hidden" name="host" id="host"/>
	<input type="hidden" name="user_id" id="user_id"/>
	<input type="hidden" name="user_pw" id="user_pw"/>
	<input type="hidden" name="port" id="port"/>
	<input type="hidden" name="send_ip" id="send_ip"/>
	<input type="hidden" name="recevie_ip" id="recevie_ip"/>
	<input type="hidden" name="send_def_dir" id="send_def_dir"/>
	<input type="hidden" name="recevie_def_dir" id="recevie_def_dir"/>
	<input type="hidden" name="ser_trans_gb" id="ser_trans_gb"/>
	<input type="hidden" name="doc_cd" id="doc_cd" value="${DOC_CD}"/>
</form>
<form name="delFrom" id="delForm" method="post">
	<input type="hidden" name="FILE_SEQ" id="FILE_SEQ"/>
	<input type="hidden" name="FILE_SORT" id="FILE_SORT"/>
	<input type="hidden" name="PROC" id="PROC"/>
</form>
<form name="approvalForm" id="approvalForm" method="post">
	<input type="hidden" name="FILE_SEQ" id="FILE_SEQ"/>
	<input type="hidden" name="FILE_TITLE" id="FILE_TITLE"/>
	<input type="hidden" name="TRANS_GB" id="TRANS_GB"/>
	<input type="hidden" name="PROC" id="PROC"/>
	<input type="hidden" name="TOT_CNT" id="TOT_CNT"/>
</form>
<script>

	var arr_gb_cd = new Array();
	var arr_gb_nm = new Array();
	<c:forEach var="gb_cd" items="${gb_cd}" varStatus="s">
		var map_cd = {"cd":"${gb_cd}"};
		arr_gb_cd.push(map_cd);
	</c:forEach>
	<c:forEach var="gb_nm" items="${gb_nm}" varStatus="s">
		var map_nm = {"nm":"${gb_nm}"};
		arr_gb_nm.push(map_nm);
	</c:forEach>

	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = '';
		var dir_nm = getCellValue(gridObj_1,row,'FILE_NAME');
		var dir_yn = getCellValue(gridObj_1,row,'DIR_YN');
		
		if(columnDef.id == 'FILE_NAME'){
			if(dir_yn == "true" || dir_yn == "root"){
				ret = "<a href='#' onDblClick=\"move_directory('"+dir_nm+"', 'g1');\" />"+value+"</a>";
			}else{
				ret = value;
			}
		}
		
		return ret;
	}
	function gridCellCustomFormatter2(row,cell,value,columnDef,dataContext){
		var ret = '';
		var dir_nm = getCellValue(gridObj_2,row,'FILE_NAME');
		var dir_yn = getCellValue(gridObj_2,row,'DIR_YN');
		
		if(columnDef.id == 'FILE_NAME'){
			if(dir_yn == "true" || dir_yn == "root"){
				ret = "<a href='#' onDblClick=\"move_directory('"+dir_nm+"', 'g2');\" />"+value+"</a>";
			}else{
				ret = value;
			}
		}
		
		return ret;
	}
	function gridCellCustomFormatter4(row,cell,value,columnDef,dataContext){
		var ret = '';
		var user_cd = getCellValue(gridObj_4,row,'USER_CD');
		var user_nm = getCellValue(gridObj_4,row,'USER_NM');
		var dept_nm = getCellValue(gridObj_4,row,'DEPT_NM');
		var ter_gb = getCellValue(gridObj_4,row,'TER_GB');
		var user_ip = getCellValue(gridObj_4,row,'USER_IP');
				
		if(columnDef.id == 'CHOICE'){
			ret = "<a href='#' onClick=\"getSelectUser('"+user_cd+"','"+user_nm+"','"+dept_nm+"','"+user_ip+"');\" />"+value+"</a>";
		}
		
		return ret;
	}
	
	var gridObj_1 = {
		id : "<%=gridId_1%>"
		,colModel:[
			
	   		{formatter:gridCellCustomFormatter,field:'FILE_NAME',id:'FILE_NAME',name:'파일명',width:250,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_SIZE',id:'FILE_SIZE',name:'크기(Byte)',width:100,headerCssClass:'cellCenter',cssClass:'cellRight'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_TYPE',id:'FILE_TYPE',name:'파일유형',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_LAST_ACCESS',id:'FILE_LAST_ACCESS',name:'최종수정',width:170,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'DIR_YN',id:'DIR_YN',name:'DIR_YN',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	var gridObj_2 = {
		id : "<%=gridId_2%>"
		,colModel:[
			           
	   		{formatter:gridCellCustomFormatter2,field:'FILE_NAME',id:'FILE_NAME',name:'파일명',width:250,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_SIZE',id:'FILE_SIZE',name:'크기(Byte)',width:100,headerCssClass:'cellCenter',cssClass:'cellRight'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_TYPE',id:'FILE_TYPE',name:'파일유형',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_LAST_ACCESS',id:'FILE_LAST_ACCESS',name:'최종수정',width:170,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'DIR_YN',id:'DIR_YN',name:'DIR_YN',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	var gridObj_3 = {
		id : "<%=gridId_3%>"
		,colModel:[
			{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'RECEVIE_NM',id:'RECEVIE_NM',name:'받는곳',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_NM',id:'FILE_NM',name:'파일명',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_SIZE',id:'FILE_SIZE',name:'파일크기(Byte)',width:100,headerCssClass:'cellCenter',cssClass:'cellRight'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_DIR',id:'FILE_DIR',name:'위치',width:300,headerCssClass:'cellCenter',cssClass:'cellLeft'}	   		
	   		,{formatter:gridCellNoneFormatter,field:'TITLE',id:'TITLE',name:'TITLE',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_SEQ',id:'FILE_SEQ',name:'FILE_SEQ',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_SORT',id:'FILE_SORT',name:'FILE_SORT',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	var gridObj_4 = {
		id : "<%=gridId_4%>"
		,colModel:[
	   		{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'번호',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'USER_NM',id:'USER_NM',name:'사용자명',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'DUTY_LEVEL',id:'DUTY_LEVEL',name:'직급',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'DEPT_NM',id:'DEPT_NM',name:'부서명',width:130,headerCssClass:'cellCenter',cssClass:'cellCenter'}	   		
	   		,{formatter:gridCellNoneFormatter,field:'USER_ID',id:'USER_ID',name:'USER_ID',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'USER_CD',id:'USER_CD',name:'USER_CD',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'USER_IP',id:'USER_IP',name:'USER_IP',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	var gridObj_5 = {
		id : "<%=gridId_5%>"
		,colModel:[
	   		{formatter:gridCellNoneFormatter,field:'FILE_NM',id:'FILE_NM',name:'파일명',width:300,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll:false
	};
	
	var rowsObj = new Array();
	
	$(document).ready(function(){
		
		var target = $("#target").val();
		var file_seq = '${FILE_SEQ}';
		var file_trans_finish = "${FILE_TRANS_FINISH}";
		
		if(file_seq != ""){
			
			if(file_trans_finish == "01"){
				$("#btn_write").hide();
				$("#btn_alldel").hide();
				$("#btn_approval").hide();
			}else{
				$("#btn_write").show();
				$("#btn_alldel").show();
				$("#btn_approval").show();
			}		
			
			$("#TITLE").val('${TITLE}');
			
		}
		
		if(target == "00"){			// pc -> server
			$("#send_00").show();
			$("#send_01").hide();
			$("#recevie_00").hide();
			$("#recevie_01").show();
			//$("#btn_reserve").show();
			
			viewGrid_1(gridObj_5,"ly_"+gridObj_5.id);		
			viewGrid_1(gridObj_2,"ly_"+gridObj_2.id);		//recevie_01
			viewGridChk_1(gridObj_3,"ly_"+gridObj_3.id);		//전송내역
			getFileUpload();
			
			if(file_seq != ""){
				$("#recevie01").find("input[name='ser_nm']").val('${RECEVIE_NM}');
				$("#recevie01").find("input[name='host']").val('${RECEVIE_IP}');
				$("#recevie01").find("input[name='user_id']").val('${RECEVIE_ID}');
				$("#recevie01").find("input[name='user_pwd']").val('${RECEVIE_PW}');
				$("#recevie01").find("input[name='port']").val('${RECEVIE_PORT}');
				$("#recevie01").find("input[name='ser_dir']").val('${RECEVIE_SER_DIR}');
				$("#recevie01").find("input[name='recevie_cd']").val('${RECEVIE_CD}');
				$("#recevie01").find("input[name='recevie_ip']").val('${RECEVIE_IP}');
				
				getAttachList('${FILE_SEQ}');
			}
			
		}else if(target == "01"){	// server -> server
			$("#send_00").hide();
			$("#send_01").show();
			$("#recevie_00").hide();
			$("#recevie_01").show();
						
			viewGridChk_1(gridObj_1,"ly_"+gridObj_1.id);		//send_01
			viewGrid_1(gridObj_2,"ly_"+gridObj_2.id);		//recevie_01
			viewGridChk_1(gridObj_3,"ly_"+gridObj_3.id);		//전송내역
			
			if(file_seq != ""){
				$("#send01").find("input[name='ser_nm']").val('${SEND_NM}');
				$("#send01").find("input[name='host']").val('${SEND_IP}');
				$("#send01").find("input[name='user_id']").val('${SEND_ID}');
				$("#send01").find("input[name='user_pwd']").val('${SEND_PW}');
				$("#send01").find("input[name='port']").val('${SEND_PORT}');
				$("#send01").find("input[name='send_cd']").val('${SEND_CD}');
				$("#send01").find("input[name='send_ip']").val('${SEND_IP}');
				$("#send01").find("input[name='ser_dir']").val('${SEND_SER_DIR}');
				
				$("#recevie01").find("input[name='ser_nm']").val('${RECEVIE_NM}');
				$("#recevie01").find("input[name='host']").val('${RECEVIE_IP}');
				$("#recevie01").find("input[name='user_id']").val('${RECEVIE_ID}');
				$("#recevie01").find("input[name='user_pwd']").val('${RECEVIE_PW}');
				$("#recevie01").find("input[name='port']").val('${RECEVIE_PORT}');
				$("#recevie01").find("input[name='recevie_cd']").val('${RECEVIE_CD}');
				$("#recevie01").find("input[name='recevie_ip']").val('${RECEVIE_IP}');
				$("#recevie01").find("input[name='ser_dir']").val('${RECEVIE_SER_DIR}');
				
				getAttachList('${FILE_SEQ}');
			}
		}else if(target == "02"){	// pc -> pc
			$("#send_00").show();
			$("#send_01").hide();
			$("#recevie_00").show();
			$("#recevie_01").hide();
						
			viewGrid_1(gridObj_5,"ly_"+gridObj_5.id);		
			viewGrid_1(gridObj_4,"ly_"+gridObj_4.id);		//사용자내역
			viewGridChk_1(gridObj_3,"ly_"+gridObj_3.id);		//전송내역
			
			getFileUpload();
			userList();
			
			if(file_seq != ""){
				$("#recevie00").find("input[name='recevie_nm']").val('${RECEVIE_NM}');
				$("#recevie00").find("input[name='recevie_cd']").val('${RECEVIE_CD}');
				$("#recevie00").find("input[name='recevie_ip']").val('${RECEVIE_IP}');
				
				getAttachList('${FILE_SEQ}');
			}
		}else if(target == "03"){	// server -> pc
			$("#send_00").hide();
			$("#send_01").show();
			$("#recevie_00").show();
			$("#recevie_01").hide();
						
			viewGridChk_1(gridObj_1,"ly_"+gridObj_1.id);		//send_01
			viewGrid_1(gridObj_4,"ly_"+gridObj_4.id);		//사용자내역
			viewGridChk_1(gridObj_3,"ly_"+gridObj_3.id);		//전송내역
			userList();
						
			if(file_seq != ""){
				$("#send01").find("input[name='ser_nm']").val('${SEND_NM}');
				$("#send01").find("input[name='host']").val('${SEND_IP}');
				$("#send01").find("input[name='user_id']").val('${SEND_ID}');
				$("#send01").find("input[name='user_pwd']").val('${SEND_PW}');
				$("#send01").find("input[name='port']").val('${SEND_PORT}');
				$("#send01").find("input[name='send_cd']").val('${SEND_CD}');
				$("#send01").find("input[name='send_ip']").val('${SEND_IP}');
				$("#send01").find("input[name='ser_dir']").val('${SEND_SER_DIR}');
				
				$("#recevie00").find("input[name='recevie_nm']").val('${RECEVIE_NM}');
				$("#recevie00").find("input[name='recevie_cd']").val('${RECEVIE_CD}');
				$("#recevie00").find("input[name='recevie_ip']").val('${RECEVIE_IP}');
				
				getAttachList('${FILE_SEQ}');
			}
		}
		
		
		var prev_target = target;
		
		$("#btn_connect1").button().unbind('click').click(function(){
			if(isNullInput($('#send01 #ser_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[서버]","") %>') ) return false;
			if(isNullInput($('#send01 #send_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[서버]","") %>') ) return false;
			
			$("#send01").find("input[name='remote_dir1']").val("");
			$("input[name='remote_dir1']").val("");
			formSet("g1");
			getRemoteFileList('','g1');
			
		});
		
		$("#btn_connect2").button().unbind('click').click(function(){
			
			if(isNullInput($('#recevie01 #ser_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[서버]","") %>') ) return false;
			if(isNullInput($('#recevie01 #recevie_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[서버]","") %>') ) return false;
			
			$("#recevie01").find("input[name='remote_dir2']").val("");
			$("input[name='remote_dir2']").val("");
			formSet("g2");
			getRemoteFileList('','g2');
		});
		
		$("#btn_write").button().unbind("click").click(function(){
			
			var file_name = ""; 
			var file_size = "";
			var dir_yn = "";
			var hashcode = "";
			var remote_dir1 = $("#remote_dir1").val();			
			var target = $("#target").val();			
			var chk_name = "";			
			var tot_cnt = 0;
			var dir_cnt = 0;
			var max_file_size = "${max_file_size}";
			var tot_max_file_size = "${tot_max_file_size}";
			var max_file_cnt = "${max_file_cnt}";
			var vmax_file_size = 0;
			var vtot_max_file_size = 0;
			var vmax_file_cnt = 0;
						
			if(isNullInput($('#TITLE'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
			
			if(target == "00"){		// pc -> server
				if(isNullInput($('#send00 #files'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[파일]","") %>') ) return false;
				if(isNullInput($('#send00 #send_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
				if(isNullInput($('#send00 #send_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
								
				if(isNullInput($('#recevie01 #recevie_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받는곳]","") %>') ) return false;
				if(isNullInput($('#recevie01 #recevie_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받는곳]","") %>') ) return false;
			}else if(target == "01"){	// server -> server
								
				if(isNullInput($('#send01 #send_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
				if(isNullInput($('#send01 #send_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;				
				
				if(isNullInput($('#recevie01 #recevie_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받는곳]","") %>') ) return false;
				if(isNullInput($('#recevie01 #recevie_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받는곳]","") %>') ) return false;
			}else if(target == "02"){	// pc -> pc
				if(isNullInput($('#send00 #files'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[파일]","") %>') ) return false;
				if(isNullInput($('#send00 #send_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
				if(isNullInput($('#send00 #send_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
				if(isNullInput($('#recevie00 #recevie_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받을대상]","") %>') ) return false;
				if(isNullInput($('#recevie00 #recevie_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받을대상]","") %>') ) return false;
				if(isNullInput($('#recevie00 #recevie_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받을대상]","") %>') ) return false;
			}else if(target == "03"){	//server -> pc				
				
				if(isNullInput($('#send01 #send_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;				
				if(isNullInput($('#recevie00 #recevie_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받을대상]","") %>') ) return false;
				if(isNullInput($('#recevie00 #recevie_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받을대상]","") %>') ) return false;				
			}
			
				
			if(target == "00" || target == "02"){	//pc->server, pc->pc
				
				var f = document.send00;				
				var title = $("#TITLE").val();
				var send_def_dir = "";
				var recevie_def_dir = "";
				
				if(target == "00"){
					var remote_dir = $("#recevie01").find("input[name='ser_dir']").val()+$("#recevie01").find("input[name='remote_dir2']").val();
					var recevie_cd = $("#recevie01").find("input[name='recevie_cd']").val();
					var recevie_ip = $("#recevie01").find("input[name='recevie_ip']").val();
					recevie_def_dir = $("#recevie01").find("input[name='ser_dir']").val();
				}else if(target == "02"){
					var remote_dir = $("#recevie00").find("input[name='remote_dir2']").val();
					var recevie_cd = $("#recevie00").find("input[name='recevie_cd']").val();
					var recevie_ip = $("#recevie00").find("input[name='recevie_ip']").val();	
				}
				
				var file_seq = document.f_s.file_seq.value;
				if(file_seq != ""){
					f.file_seq.value = file_seq;
				}
				
				//IE 버전 체크
				var ie_version = getIEversion();
				var version = 0;
				if(ie_version != "" || ie_version != "N/A" || ie_version != "undefined"){
					version = parseInt(ie_version);
				}else{
					version = 0;
				}
				
				//파일을 선택후 전송추가를 클릭하였을때 체크
				if(version < 11){					
				}else{
					var file_cnt = $("#files")[0].files.length;
					for(var i=0;i<file_cnt;i++){
						var items = $("#files")[0].files[i].size;
						
						if(parseInt(items) > parseInt(max_file_size)){
							++vmax_file_size;
						}
						
						vtot_max_file_size += parseInt(items);
					}
													
					if(vmax_file_size > 0){
						alert("전송할 단일 파일 용량이 기준값보다 초과 되었습니다.\n확인 후 다시 올려 주세요.");
						return;
					}
					
					if(vtot_max_file_size > parseInt(tot_max_file_size)){
						alert("전송할 전체 파일 용량이 기준값보다 초과 되었습니다.\n확인 후 다시 올려 주세요.");
						return;
					}				
				}
								
				$("#send00").find("input[name='target']").val(target);
				$("#send00").find("input[name='title']").val(title);
				$("#send00").find("input[name='remote_dir2']").val(remote_dir);
				$("#send00").find("input[name='PROC']").val("INS");
				$("#send00").find("input[name='recevie_cd']").val(recevie_cd);
				$("#send00").find("input[name='recevie_ip']").val(recevie_ip);
				$("#send00").find("input[name='send_def_dir']").val(send_def_dir);
				$("#send00").find("input[name='recevie_def_dir']").val(recevie_def_dir);
								
				try{viewProgBar(true);}catch(e){}
				
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=c2002_p";
				f.submit();
				
				$("#send00").find("input[name='files']").val("");	//파일등록항목 클리어
				
				if(target == "00"){
					clearGridSelected(gridObj_1);
				}
				
				f.files.select();
				document.selection.clear();
				
			
			}else if(target == "01" || target == "03"){		//server->server, server->pc
				
				//파일을 선택 후 전송추가 버튼을 클릭하였을때 체크
				var aSelRow = new Array;
				aSelRow = $('#'+gridObj_1.id).data('grid').getSelectedRows();
				if(aSelRow.length>0){
					for(var i=0;i<aSelRow.length;i++){
						
						var file_nm = getCellValue(gridObj_1,aSelRow[i],'FILE_NAME');
						if(file_nm != ".."){
							var v_file_size = "";
								
							if(i>0) file_name += "|";
							file_name += getCellValue(gridObj_1,aSelRow[i],'FILE_NAME');
							
							if(i>0) file_size += "|";
							file_size += getCellValue(gridObj_1,aSelRow[i],'FILE_SIZE');
							
							if(i>0) dir_yn += "|";
							dir_yn += getCellValue(gridObj_1,aSelRow[i],'DIR_YN');
							
							if(i>0) hashcode += "|";
							hashcode += getCellValue(gridObj_1,aSelRow[i],'FILE_HASH_CODE');
							
							if(getCellValue(gridObj_1,aSelRow[i],'DIR_YN') == "true"){
								++dir_cnt;
							}
							
							if(getCellValue(gridObj_1,aSelRow[i],'FILE_NAME') != ".."){
								++tot_cnt;
							}
							
							v_file_size = getCellValue(gridObj_1,aSelRow[i],'FILE_SIZE');
							v_file_size = v_file_size.replace(/\,/g, "");						
							
							vtot_max_file_size += parseInt(v_file_size);
														
							if(parseInt(v_file_size) > parseInt(max_file_size)){
								++vmax_file_size;
							}
						}
					}
					
					vmax_file_cnt = tot_cnt;
				}else{
					alert("전송될 파일을 선택해 주세요.");
					return;
				}
				
				if(vmax_file_cnt > parseInt(max_file_cnt)){
					alert("전송할 파일 개수가 기준갑보다 초과 되었습니다.\n확인 후 다시 올려 주세요.");
					return;
				}
				
				if(vmax_file_size > 0){
					alert("전송할 단일 파일 용량이 기준값보다 초과 되었습니다.\n확인 후 다시 올려 주세요.");
					return;
				}
				
				if(vtot_max_file_size > parseInt(tot_max_file_size)){
					alert("전송할 전체 파일 용량이 기준값보다 초과 되었습니다.\n확인 후 다시 올려 주세요.");
					return;
				}
				
				var host = $("#send01").find("input[name='host']").val();
				var id = $("#send01").find("input[name='user_id']").val();
				var pwd = $("#send01").find("input[name='user_pwd']").val();
				var port = $("#send01").find("input[name='port']").val();
				var ser_trans_gb = $("#send01").find("input[name='ser_trans_gb']").val();
				var send_def_dir = "";
				var recevie_def_dir = "";
				
				$("#writeForm").find("input[name='host']").val(host);
				$("#writeForm").find("input[name='user_id']").val(id);
				$("#writeForm").find("input[name='user_pw']").val(pwd);
				$("#writeForm").find("input[name='port']").val(port);
				$("#writeForm").find("input[name='ser_trans_gb']").val(ser_trans_gb);
				
				if(target == "01" || target == "03"){
					$("#writeForm").find("input[name='remote_dir1']").val($("#send01").find("input[name='ser_dir']").val()+$("#send01").find("input[name='remote_dir1']").val());
					$("#writeForm").find("input[name='send_ip']").val($("#send01").find("input[name='host']").val());
					$("#writeForm").find("input[name='send_cd']").val($("#send01").find("input[name='send_cd']").val());
					
					if(target == "03"){
						$("#writeForm").find("input[name='recevie_cd']").val($("#recevie00").find("input[name='recevie_cd']").val());
						$("#writeForm").find("input[name='recevie_ip']").val($("#recevie00").find("input[name='recevie_ip']").val());
						$("#writeForm").find("input[name='remote_dir2']").val("/");
						send_def_dir = $("#send01").find("input[name='ser_dir']").val();
					}else if(target == "01"){
						$("#writeForm").find("input[name='recevie_cd']").val($("#recevie01").find("input[name='recevie_cd']").val());
						$("#writeForm").find("input[name='recevie_ip']").val($("#recevie01").find("input[name='recevie_ip']").val());
						$("#writeForm").find("input[name='remote_dir2']").val($("#recevie01").find("input[name='ser_dir']").val()+$("#recevie01").find("input[name='remote_dir2']").val());
						send_def_dir = $("#send01").find("input[name='ser_dir']").val();
						recevie_def_dir = $("#recevie01").find("input[name='ser_dir']").val();
					}
				}
				
				$("#writeForm").find("input[name='file_name']").val(file_name);
				$("#writeForm").find("input[name='file_size']").val(file_size);
				$("#writeForm").find("input[name='dir_yn']").val(dir_yn);
				$("#writeForm").find("input[name='hashcode']").val(hashcode);
				$("#writeForm").find("input[name='target']").val($("#target").val());
				$("#writeForm").find("input[name='title']").val($("#TITLE").val());
				$("#writeForm").find("input[name='send_def_dir']").val(send_def_dir);
				$("#writeForm").find("input[name='recevie_def_dir']").val(recevie_def_dir);
				
				var isTrans = "N";
				
				if(dir_cnt > 0){
					if(tot_cnt > dir_cnt){
						if(confirm("디렉토리 전송은 할수 없습니다.\n디렉토리를 제외한 파일을 전송하시겠습니까?")){
							isTrans = "Y";	
						}
					}else{
						alert("디렉토리 전송은 할수 없습니다.");
						return;
					}
				}else{
					isTrans = "Y";	
				}							
				
				if(isTrans == "Y"){
					try{viewProgBar(true);}catch(e){}
					
					$("#writeForm").find("input[name='PROC']").val("INS");
					$("#writeForm").attr("target", prcFrameId);
					$("#writeForm").attr("action", "<%=sContextPath %>/works.do?c=c2003_p");
					$("#writeForm").submit();
				
					if(target == "01"){
						clearGridSelected(gridObj_1);
					}else if(target == "03"){
						clearGridSelected(gridObj_1);
					}
				}
				
			}
			
		});
				
		$("#popServer1").button().unbind("click").click(function(){
			popServerList("1");
			//getUserServerList("1");
		});
		$("#popServer2").button().unbind("click").click(function(){
			popServerList("2");
			//getUserServerList("2");
		});
		
		/*$('#btn_search').button().unbind("click").click(function(){
			
			if(file_seq == ""){
				if( isNullInput($('#recevie00 #s_search_word'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[검색어]","") %>') ) return false;
				
				$("#search_type").val($("#s_search_type option:selected").val());
				$("#search_word").val($("#s_search_word").val());
				
				userList();
			}else{
				alert("수정시 받는곳 사용자를 변경할 수 없습니다.");
				return;
			}
		});
		$('#s_search_word').bind('keypress', function(e){
			if(file_seq == ""){
				if(e.keyCode == 13){
					
					if( isNullInput($('#recevie00 #s_search_word'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[검색어]","") %>') ) return false;
					
					$("#search_type").val($("#s_search_type option:selected").val());
					$("#search_word").val($("#s_search_word").val());
					
					userList();
				}
			}else{
				alert("수정시 받는곳 사용자를 변경할 수 없습니다.");
				return;
			}
		});*/
		
		//파일저장
		$("#btn_approval").button().unbind("click").click(function(){
			
			var max_file_size = "${max_file_size}";
			var tot_max_file_size = "${tot_max_file_size}";
			var max_file_cnt = "${max_file_cnt}";
			var tot_cnt = $("#approvalForm").find("input[name='TOT_CNT']").val();
			var file_seq = $("#writeForm").find("input[name='file_seq']").val();
			
			if(tot_cnt > 0){
				
				var result = "";
				$.ajax({
					url:"<%=sContextPath %>/works.do",
					type:"post",
					datatype:"json",
					data:{c:"getFileSizeCheck", FILE_SEQ: file_seq, TOT_CNT:max_file_cnt, MAX_SIZE:max_file_size, TOT_MAX_SIZE:tot_max_file_size},
					success:completeHandler = function(data){
						var xmlObj = data.documentElement;
						result = xmlObj.firstChild.firstChild.firstChild.nodeValue;
						
						if(result == "01"){
							alert("전송할 파일 개수가 기준값보다 초과 되었습니다.\n확인 후 다시 올려 주세요.");
							return;
						}else if(result == "02"){
							alert("전송할 단일 파일 용량이 기준값보다 초과 되었습니다.\n확인 후 다시 올려 주세요.");
							return;
						}else if(result == "03"){
							alert("전송할 전체 파일 용량이 기준값보다 초과 되었습니다.\n확인 후 다시 올려 주세요.");
							return;
						}else if(result == "99"){
							alert("오류다ㅠ.ㅠ");
							return;
						}else if(result == "00"){
							
							if(confirm("파일저장 완료를 하시겠습니까?\n\n파일저장 완료를 하면 파일내용을 수정하실 수 없습니다.")){
								try{viewProgBar(true);}catch(e){}
								
								$("#btn_write").hide();		//파일추가 버튼
								$("#btn_approval").hide();
								$("#btn_alldel").hide();
								//var target = $("select[name='target']").val();
								var target = $("#target").val();
								
								//$("#approvalForm").find("input[name='FILE_SEQ']").val();
								$("#approvalForm").find("input[name='TRANS_GB']").val(target);
								$("#approvalForm").find("input[name='PROC']").val("TRANS_UPDATE");
								$("#approvalForm").attr("target", prcFrameId);
								$("#approvalForm").attr("action", "<%=sContextPath %>/works.do?c=c2003_p");
								$("#approvalForm").submit();
							}
						}
					}
				});
							
			}else{
				alert("요청하실 파일을 추가해 주세요.");
				return;
			}
		});
				
		//전송파일삭제
		$("#btn_alldel").button().unbind("click").click(function(){
			
			var file_seq = "";
			var file_sort = "";
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj_3.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				for(var i=0;i<aSelRow.length;i++){
						
					if(i>0) file_seq += "|";
					file_seq += getCellValue(gridObj_3,aSelRow[i],'FILE_SEQ');
					
					if(i>0) file_sort += "|";
					file_sort += getCellValue(gridObj_3,aSelRow[i],'FILE_SORT');
					
				}
			}else{
				alert("삭제할 파일을 선택해 주세요.");
				return;
			}
			
			attachFileDelete(file_seq, file_sort);
			clearGridSelected(gridObj_3);
		});
		
		
		window.opener.parent.location.reload();		//보모창 리프레쉬
		
	});
	
	function getRemoteFileList(location, cd){
	
		if(cd == "g1"){
			clearGridSelected(gridObj_1);
		}else if(cd == "g2"){
			clearGridSelected(gridObj_2);
		}
		
		try{viewProgBar(true);}catch(e){}
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=sftpRemoteFileList&location='+encodeURIComponent(location);
	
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
							alert("원격서버에 접근할 수 없습니다.\n관리자에게 문의해 주세요.");
						}else{
							
							items.find('item').each(function(i){
							
								var file_name = $(this).find("FILE_NAME").text();
								var file_size = $(this).find("FILE_SIZE").text();
								var file_type = $(this).find("FILE_TYPE").text();
								var file_last_access = $(this).find("FILE_LAST_ACCESS").text();
								var file_permission = $(this).find("FILE_PERMISSION").text();
								var file_owner = $(this).find("FILE_OWNER").text();
								var file_group = $(this).find("FILE_GROUP").text();
								var dir_yn = $(this).find("DIR_YN").text();
								var hashcode = $(this).find("FILE_HASH_CODE").text();
								var chkbox = "";
								
							
								if(file_type == "regular"){
									file_name = "<img src='<%=sContextPath %>/imgs/treeview/file.gif'/>"+file_name;
									file_type = "파일";
								}else if(file_type == "directory"){
									file_name = "<img src='<%=sContextPath %>/imgs/treeview/folder.gif'/>"+file_name;
									file_type = "디렉토리";
									//file_size = "";
								}
								
								rowsObj.push({'grid_idx':i+1
									//,'CHK':chkbox
									,'FILE_NAME':file_name
									,'FILE_SIZE':file_size
									,'FILE_TYPE':file_type
									,'FILE_LAST_ACCESS':file_last_access
									,'FILE_PERMISSION':file_permission
									,'FILE_OWNER':file_owner
									,'FILE_HASH_CODE':hashcode
									,'DIR_YN':dir_yn
								});
							});
						}
						
						if(cd == "g1"){
							gridObj_1.rows = rowsObj;
							setGridRows(gridObj_1);
						}else if(cd == "g2"){
							gridObj_2.rows = rowsObj;
							setGridRows(gridObj_2);
						}
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function move_directory(location, cd){
		
		var remote_dir = "";
		if(cd == "g1"){
			remote_dir = $("#send01").find("input[name='remote_dir1']").val();
		}else if(cd == "g2"){
			remote_dir = $("#recevie01").find("input[name='remote_dir2']").val();
		}
		
		if(location == ".."){
			var arr = remote_dir.split("/");
			var len = arr.length-1;
			var dir = "";
			for(var i=0;i<len;i++){
				if(i==0){
					dir = dir + arr[i];
				}else{
					dir = dir + "/" + arr[i];
				}
			}
			remote_dir = dir;
		}else{
			remote_dir = remote_dir+"/"+location;
		}
		
		if(cd == "g1"){
			formSet("g1");
			$("#send01").find("input[name='remote_dir1']").val(remote_dir);
		}else if(cd == "g2"){
			formSet("g2");
			$("#recevie01").find("input[name='remote_dir2']").val(remote_dir);
		}
		getRemoteFileList(remote_dir, cd);
	}
	function formSet(cd){
		if(cd == "g1"){
			var host = $("#send01").find("input[name='host']").val();
			var id = $("#send01").find("input[name='user_id']").val();
			var pwd = $("#send01").find("input[name='user_pwd']").val();
			var port = $("#send01").find("input[name='port']").val();
			var ser_dir = $("#send01").find("input[name='ser_dir']").val();
			var ser_trans_gb = $("#send01").find("input[name='ser_trans_gb']").val();
			
			$("#f_s").find("input[name='host']").val(host);
			$("#f_s").find("input[name='user_id']").val(id);
			$("#f_s").find("input[name='user_pw']").val(pwd);
			$("#f_s").find("input[name='port']").val(port);
			$("#f_s").find("input[name='ser_dir']").val(ser_dir);
			$("#f_s").find("input[name='ser_trans_gb']").val(ser_trans_gb);
		}else if(cd == "g2"){
			var host = $("#recevie01").find("input[name='host']").val();
			var id = $("#recevie01").find("input[name='user_id']").val();
			var pwd = $("#recevie01").find("input[name='user_pwd']").val();
			var port = $("#recevie01").find("input[name='port']").val();
			var ser_dir = $("#recevie01").find("input[name='ser_dir']").val();
			var ser_trans_gb = $("#recevie01").find("input[name='ser_trans_gb']").val();
			
			$("#f_s").find("input[name='host']").val(host);
			$("#f_s").find("input[name='user_id']").val(id);
			$("#f_s").find("input[name='user_pw']").val(pwd);
			$("#f_s").find("input[name='port']").val(port);
			$("#f_s").find("input[name='ser_dir']").val(ser_dir);
			$("#f_s").find("input[name='ser_trans_gb']").val(ser_trans_gb);
		}
	}
	function formReset(){
		
		$("#send00").find("input[name='remote_dir2']").val("");
		$("#send00").find("input[name='recevie_cd']").val("");
		$("#send00").find("input[name='recevie_ip']").val("");
		$("#send00").find("input[name='title']").val("");
		$("#send00").find("input[name='target']").val("");
		$("#send00").find("input[name='files']").val("");
		$("#send00").find("input[name='PROC']").val("");
		
		$("#send01").find("input[name='host']").val("");
		$("#send01").find("input[name='user_id']").val("");
		$("#send01").find("input[name='user_pwd']").val("");
		$("#send01").find("input[name='port']").val("");
		$("#send01").find("input[name='remote_dir1']").val("");
		$("#send01").find("input[name='send_cd']").val("");
		$("#send01").find("input[name='send_ip']").val("");
		$("#send01").find("input[name='ser_trans_gb']").val("");
		
		$("#recevie00").find("input[name='recevie_cd']").val("");
		$("#recevie00").find("input[name='recevie_ip']").val("");
		$("#recevie00").find("input[name='recevie_dir2']").val("");
		$("#recevie00").find("input[name='recevie_nm']").val("");
		
		$("#recevie01").find("input[name='host']").val("");
		$("#recevie01").find("input[name='user_id']").val("");
		$("#recevie01").find("input[name='user_pwd']").val("");
		$("#recevie01").find("input[name='port']").val("");
		$("#recevie01").find("input[name='remote_dir2']").val("");
		$("#recevie01").find("input[name='recevie_cd']").val("");
		$("#recevie01").find("input[name='recevie_ip']").val("");
		$("#recevie01").find("input[name='ser_trans_gb']").val("");
		
		$("#f_s").find("input[name='host']").val("");
		$("#f_s").find("input[name='user_id']").val("");
		$("#f_s").find("input[name='user_pw']").val("");
		$("#f_s").find("input[name='port']").val("");
		$("#f_s").find("input[name='file_seq']").val("");
		$("#f_s").find("input[name='ser_trans_gb']").val("");
		
	}
	function popServerList(cd){
		
		var sHtml="<div id='dl_tmp' style='overflow:hidden;display:none;padding:0;'>";
		sHtml+="<form id='formpop' name='formpop' method='post' onsubmit='return false;'>";
		sHtml+="<table style='width:100%;height:320px;;border:none;'>";
		sHtml+="<tr><td style='text-align:right'>";
		sHtml+="<select name='SER_GB' id='SER_GB'>";
		sHtml+="<option value=''>전체</option>";
		for(var i=0;i<arr_gb_cd.length;i++){
			sHtml += "<option value='"+arr_gb_cd[i].cd+"'>"+arr_gb_nm[i].nm+"</option>";
		}
		sHtml+="</select>";
		sHtml+="</td></tr>";
		sHtml+="<tr><td style='vertical-align:top;height:100%;width:500px;'>";
		sHtml+="<table style='width:100%;height:100%;border:none;'>";
		sHtml+="<tr><td id='ly_g_tmp' style='vertical-align:top;' >";
		sHtml+="<div id='g_tmp' class='ui-widget-header ui-corner-all'></div>";
		sHtml+="</td></tr>";
		sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
		sHtml+="<div align='right' class='btn_area_s' >";
		sHtml+="<div id='ly_total_cnt2' style='padding-top:5px;float:left;'></div>";
		sHtml+="</div>";
		sHtml+="</h5></td></tr></table>";
		
		sHtml+="</td></tr></table>";
		
		sHtml+="</form></div>";
		
		$('#dl_tmp').remove();
		$('body').append(sHtml);
		
		dlPop01('dl_tmp',"사용자서버내역",440,330,false);
		
		var gridObj = {
			id : "g_tmp"
			,colModel:[
				
				{formatter:gridCellNoneFormatter,field:'SER_NM',id:'SER_NM',name:'서버명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				,{formatter:gridCellNoneFormatter,field:'SER_DIR',id:'SER_DIR',name:'기본경로',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				,{formatter:gridCellNoneFormatter,field:'SER_TRANS_GB',id:'user_nm',name:'구분',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'CHOICE',id:'CHOICE',name:'선택',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				
		   		,{formatter:gridCellNoneFormatter,field:'SER_SEQ',id:'SER_SEQ',name:'SER_SEQ',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'SER_USER_ID',id:'SER_USER_ID',name:'SER_USER_ID',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'SER_USER_PW',id:'SER_USER_PW',name:'SER_USER_PW',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'SER_IP',id:'SER_IP',name:'SER_IP',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'SER_PORT',id:'SER_PORT',name:'SER_PORT',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'SER_GB',id:'SER_GB',name:'SER_GB',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
		};
		
		viewGrid_1(gridObj,'ly_'+gridObj.id);
		getUserServerList(cd, "");

		$("#SER_GB").change(function(){
			getUserServerList(cd, $(this).val());
		});
		
	}
	
	function getUserServerList(cd, ser_gb){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt2').html('');
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userServerList&SER_GB='+ser_gb;
		
		var xhr = new XHRHandler( url, null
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
								
								var ser_seq = $(this).find('SER_SEQ').text();
								var ser_nm = $(this).find('SER_NM').text();
								var ser_ip = $(this).find('SER_IP').text();
								var ser_dir = $(this).find('SER_DIR').text();
								var ser_port = $(this).find('SER_PORT').text();
								var ser_user_id = $(this).find('SER_USER_ID').text();
								var ser_user_pw = $(this).find('SER_USER_PW').text();
								var ser_trans_gb = $(this).find('SER_TRANS_GB').text();
								var ser_gb = $(this).find('SER_GB').text();
								
								rowsObj.push({'grid_idx':i+1
									,'SER_NM':ser_nm
									,'SER_IP':ser_ip
									,'SER_DIR':ser_dir
									,'SER_USER_ID':ser_user_id
									,'SER_TRANS_GB':ser_trans_gb
									,'SER_USER_PW':ser_user_pw
									,'SER_SEQ':ser_seq
									,'SER_PORT':ser_port
									,'CHOICE':"<div><a href=\"javascript:goSelect('"+cd+"','"+ser_ip+"','"+ser_user_id+"','"+ser_user_pw+"','"+ser_port+"','"+ser_seq+"','"+ser_nm+"','"+ser_dir+"','"+ser_gb+"');\"><font color='red'>[선택]</font></a></div>"
								});
								
							});
							
						}
						var obj = $("#g_tmp").data('gridObj');
						obj.rows = rowsObj;
						setGridRows(obj);
						$('#ly_total_cnt2').html('[ TOTAL : '+items.attr('cnt')+' ]');
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	function goSelect(cd,ip,id,pw,port,seq,name,dir,ser_gb){
		//alert(cd+"-"+ip+"-"+id+"-"+pw+"-"+port+"-"+seq+"-"+name);
		if(cd == "1"){
			$("#send01").find("input[name='host']").val(ip);
			$("#send01").find("input[name='user_id']").val(id);
			$("#send01").find("input[name='user_pwd']").val(pw);
			$("#send01").find("input[name='port']").val(port);
			$("#send01").find("input[name='send_cd']").val(seq);
			$("#send01").find("input[name='send_ip']").val(ip);
			$("#send01").find("input[name='ser_nm']").val(name);
			$("#send01").find("input[name='ser_dir']").val(dir);
			$("#send01").find("input[name='ser_trans_gb']").val(ser_gb);
			dlClose('dl_tmp');
		}else if(cd == "2"){
			$("#recevie01").find("input[name='host']").val(ip);
			$("#recevie01").find("input[name='user_id']").val(id);
			$("#recevie01").find("input[name='user_pwd']").val(pw);
			$("#recevie01").find("input[name='port']").val(port);
			$("#recevie01").find("input[name='recevie_cd']").val(seq);
			$("#recevie01").find("input[name='recevie_ip']").val(ip);
			$("#recevie01").find("input[name='ser_nm']").val(name);
			$("#recevie01").find("input[name='ser_dir']").val(dir);
			$("#recevie01").find("input[name='ser_trans_gb']").val(ser_gb);
			dlClose('dl_tmp');
		}
	}
	
	//전송파일내역
	function getAttachList(seq){
		//try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		if(seq != ""){
			$("#writeForm").find("input[name='file_seq']").val(seq);
			$("#approvalForm").find("input[name='FILE_SEQ']").val(seq);
		}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=attachFileList&FILE_SEQ='+seq;
	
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
							$("#approvalForm").find("input[name='TOT_CNT']").val("0");
						}else{
							$("#approvalForm").find("input[name='TOT_CNT']").val("1");
							items.find('item').each(function(i){
								var file_seq = seq;
								var file_sort = $(this).find('FILE_SORT').text();
								var file_nm = $(this).find('FILE_NM').text();
								var file_dir = $(this).find('FILE_DIR').text();
								var file_size = $(this).find('FILE_SIZE').text();
								var title = $(this).find('TITLE').text();
								var recevie_nm = $(this).find("RECEVIE_NM").text();
								
								rowsObj.push({'grid_idx':i+1
									,'FILE_SORT':file_sort
									,'FILE_NM':file_nm
									,'FILE_SIZE':file_size
									,'FILE_DIR':file_dir
									,'TITLE':title
									,'RECEVIE_NM':recevie_nm
									,'FILE_SEQ':seq
									//,'PROC':"<div >[<a href=\"javascript:attachFileDelete('"+file_seq+"', '"+file_sort+"');\" >삭제</a>]</div>"
								});
							});
						}
						
						gridObj_3.rows = rowsObj;
						setGridRows(gridObj_3);
						$('#ly_total_cnt').html('[ TOTAL : '+items.attr('cnt')+' ]');
					});
					//try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	//첨부파일 삭제
	function attachFileDelete(seq, sort){
		
		if($("#btn_write").is(":hidden")){
			alert("결재진행 또는 완료처리 된 내용은 삭제하실 수 없습니다.");
			return;
		}else{
		
			if(confirm("해당 파일을 삭제하시겠습니까?")){	
				$("#delForm").find("input[name='FILE_SEQ']").val(seq);
				$("#delForm").find("input[name='FILE_SORT']").val(sort);
				$("#delForm").find("input[name='PROC']").val("FILEDELALL");
				$("#delForm").attr("target", prcFrameId);
				$("#delForm").attr("action", "<%=sContextPath %>/works.do?c=c2003_p");
				$("#delForm").submit();
			}
		}
	}
	
	function userList(){
		try{viewProgBar(true);}catch(e){}
		
		var v_user_cd = "";
		var v_user_nm = "";
		var v_dept_nm = "";
		var v_user_ip = "";
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userTerIpList';
		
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
						
								var user_nm = $(this).find('USER_NM').text();
								var user_id = $(this).find('USER_ID').text();
								var user_cd = $(this).find('USER_CD').text();
								var dept_nm = $(this).find('DEPT_NM').text();
								var duty_level = $(this).find('DUTY_LEVEL').text();
								var ter_gb = $(this).find('TER_GB').text();
								var user_ip = $(this).find('USER_IP').text();
								dept_nm = dept_nm;
								var ter_nm = "";
								
								if(ter_gb == "01"){
									ter_nm = "업무용"+"["+user_ip+"]";
								}else if(ter_gb == "02"){
									ter_nm = "중요"+"["+user_ip+"]";
								}else if(ter_gb == "03"){
									ter_nm = "가상화"+"["+user_ip+"]";
								}
								
								v_user_cd = user_cd;
								v_user_nm = user_nm;
								v_dept_nm = dept_nm;
								v_user_ip = user_ip;
								
								rowsObj.push({
									'grid_idx':i+1
									,'TER_GB':ter_gb
									,'USER_NM':user_nm
									,'DEPT_NM':dept_nm
									,'DUTY_LEVEL':duty_level
									//,'CHOICE':"<div>[선택]</div>"
									,'USER_ID':user_id
									,'USER_CD':user_cd
									,'USER_IP':user_ip
								});
							});
						
						}
						
						gridObj_4.rows = rowsObj;
						setGridRows(gridObj_4);
						
						getSelectUser(v_user_cd, v_user_nm, v_dept_nm, v_user_ip);
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
		
	}
	
	function getSelectUser(user_cd, user_nm, dept_nm, user_ip){
				
		var file_seq = $("#writeForm").find("input[name='file_seq']").val();
		var target = $("#target").val();		
		
		var user_nm = "["+dept_nm+"] "+user_nm;
		
		$("#recevie00").find("input[name='recevie_cd']").val(user_cd);
		$("#recevie00").find("input[name='recevie_nm']").val(user_nm);
		$("#recevie00").find("input[name='recevie_ip']").val(user_ip);
		
	}
	
	function attachTransStatus(file_seq, finish){
		if(finish == "등록중"){
			if(confirm("해당 내용을 완료처리 하시겠습니까?\n\n완료처리를 하면 수정이 불가능합니다.")){
				try{viewProgBar(true);}catch(e){}
				
				$("#editForm").find("input[name='FILE_SEQ']").val(file_seq);
				$("#editForm").find("input[name='PROC']").val("TRANS_UPDATE");
				$("#editForm").attr("target", prcFrameId);
				$("#editForm").attr("action", "<%=sContextPath %>/works.do?c=c2003_p");
				$("#editForm").submit();
			}
		}else{
			alert("이미 완료 처리된 내용입니다.");
			return;
		}
	}

	//기안내용 저장
	function goPrc(flag){
		
		var f = document.f_2;
		//var target = $("select[name='target']").val();
		var target = $("#target").val();
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c2003_p&PROC=APPROVAL&TRANS_GB="+target+"&flag="+flag; 
		f.submit();
	}
	//등록 완료 후 해당 구분 메뉴 리스트로 이동
	function goMenu(trans_gb){
		postHref('<%=sContextPath %>/works.do?c=c2001&trans_gb='+trans_gb+'&USER_CD=<%=user_cd%>','_self');
	}
	function popMessage(cd){
		if(cd == "00"){
			alert("정상적으로 처리 되었습니다.");
		}else if(cd == "01"){
			alert("처리중 오류가 발생하였습니다.");
		}		
	}
	function popSchd(){
		var file_seq = $("#writeForm").find("input[name='file_seq']").val();
		var schd_ymd = "";
		var schd_time_h = "";
		var schd_time_m = "";
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=fileTransReserveList&FILE_SEQ='+file_seq;
		var xhr = new XHRHandler( url, null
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
							schdForm();
						}else{
							items.find('item').each(function(i){
						
								schd_ymd = $(this).find('SCHD_YMD').text();
								schd_time_h = $(this).find('SCHD_TIME_H').text();
								schd_time_m = $(this).find('SCHD_TIME_M').text();
								
						
		
		
		var sHtml="<div id='dl_tmp1' style='overflow:hidden;display:none;padding:0;'>";
		sHtml+="<form id='f_3' name='f_3' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' id='FILE_SEQ' name='FILE_SEQ' />";
		sHtml+="<input type='hidden' id='PROC' name='PROC' />";
		sHtml+="<table style='width:100%;height:90px;;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;height:100%;width:100%;'>";
		sHtml+="<table style='width:100%;height:100%;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;'>";
		sHtml+="날짜&nbsp;:&nbsp;<input type='text' name='SCHD_YMD' id='SCHD_YMD' readOnly/>&nbsp;&nbsp;";
		sHtml+="시간&nbsp;:&nbsp;<select id='SCHD_TIME_H' name='SCHD_TIME_H'>";
		sHtml+="<option value=''>선택</option>";
		sHtml+="<option value='00'>00</option><option value='01'>01</option><option value='02'>02</option><option value='03'>03</option>";
		sHtml+="<option value='04'>04</option><option value='05'>05</option><option value='06'>06</option><option value='07'>07</option>";
		sHtml+="<option value='08'>08</option><option value='09'>09</option><option value='10'>10</option><option value='11'>11</option>";
		sHtml+="<option value='12'>12</option><option value='13'>13</option><option value='14'>14</option><option value='15'>15</option>";
		sHtml+="<option value='16'>16</option><option value='17'>17</option><option value='18'>18</option><option value='19'>19</option>";
		sHtml+="<option value='20'>20</option><option value='21'>21</option><option value='22'>22</option><option value='23'>23</option>";
		sHtml+="</select>&nbsp;&nbsp;";
		sHtml+="분&nbsp;:&nbsp;<select name='SCHD_TIME_M' id='SCHD_TIME_M'>";
		sHtml+="<option value=''>선택</option>";
		sHtml+="<option value='00'>00</option><option value='10'>10</option><option value='20'>20</option><option value='30'>30</option>";
		sHtml+="<option value='40'>40</option><option value='50'>50</option>";
		sHtml+="</select>";
		sHtml+="</td></tr>";
		sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all'>";
		sHtml+="<div align='right' class='btn_area_s'>";
		sHtml+="<span id='btn_ins'>저장</span>&nbsp;&nbsp;<span id='btn_del'>삭제</span>";
		sHtml+="</div>";
		sHtml+="</h5></td></tr></table>";
		
		sHtml+="</td></tr></table>";
		
		sHtml+="</form>";
		
		$('#dl_tmp1').remove();
		$('body').append(sHtml);
		dlPop01('dl_tmp1',"예약설정",350,100,false);
		
		document.f_3.FILE_SEQ.value = file_seq;
		$("#SCHD_YMD").val(schd_ymd);
		$("#SCHD_TIME_H option[value='"+schd_time_h+"']").attr("selected", true);
		$("#SCHD_TIME_M option[value='"+schd_time_m+"']").attr("selected", true);
		
		$("#SCHD_YMD").addClass("ime_readonly").unbind("click").click(function(){
			dpCalMax(this.id,'yymmdd','30');
		})
		$("#btn_ins").button().unbind("click").click(function(){
			var f = document.f_3;
			
			var schd_ymd = $("#SCHD_YMD").val();
			var schd_time_h = $("select[name='SCHD_TIME_H']").val();
			var schd_time_m = $("select[name='SCHD_TIME_M']").val();
			
			if(schd_ymd == ""){
				alert("예약날짜를 입력해 주세요.");
				return;
			}
			if(schd_time_h == ""){
				alert("예약시간을 선택해 주세요.");
				return;
			}
			if(schd_time_m == ""){
				alert("예약시간을 선택해 주세요.");
				return;
			}
			
			
			if(confirm("예약전송 설정을 하시겠습니까?")){
				try{viewProgBar(true);}catch(e){}
				f.PROC.value = "TRANS_RESERVE";
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=c2003_p";
				f.submit();
			}
		});
		$("#btn_del").button().unbind("click").click(function(){
			var f = document.f_3;
			
			if(confirm("예약전송 설정 내용을 삭제 하시겠습니까?")){
				try{viewProgBar(true);}catch(e){}
				f.PROC.value = "TRANS_RESERVE_DEL";
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=c2003_p";
				f.submit();
			}
		});
		
		
		
							});
						}
					});
				}
		, null );
		xhr.sendRequest();
		
	}
	function schdForm(){
		
		var file_seq = $("#writeForm").find("input[name='file_seq']").val();
		
		var sHtml="<div id='dl_tmp1' style='overflow:hidden;display:none;padding:0;'>";
		sHtml+="<form id='f_4' name='f_4' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' id='FILE_SEQ' name='FILE_SEQ' />";
		sHtml+="<input type='hidden' id='PROC' name='PROC' />";
		sHtml+="<table style='width:100%;height:90px;;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;height:100%;width:100%;'>";
		sHtml+="<table style='width:100%;height:100%;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;'>";
		sHtml+="날짜&nbsp;:&nbsp;<input type='text' name='SCHD_YMD' id='SCHD_YMD' readOnly/>&nbsp;&nbsp;";
		sHtml+="시간&nbsp;:&nbsp;<select id='SCHD_TIME_H' name='SCHD_TIME_H'>";
		sHtml+="<option value=''>선택</option>";
		sHtml+="<option value='00'>00</option><option value='01'>01</option><option value='02'>02</option><option value='03'>03</option>";
		sHtml+="<option value='04'>04</option><option value='05'>05</option><option value='06'>06</option><option value='07'>07</option>";
		sHtml+="<option value='08'>08</option><option value='09'>09</option><option value='10'>10</option><option value='11'>11</option>";
		sHtml+="<option value='12'>12</option><option value='13'>13</option><option value='14'>14</option><option value='15'>15</option>";
		sHtml+="<option value='16'>16</option><option value='17'>17</option><option value='18'>18</option><option value='19'>19</option>";
		sHtml+="<option value='20'>20</option><option value='21'>21</option><option value='22'>22</option><option value='23'>23</option>";
		sHtml+="</select>&nbsp;&nbsp;";
		sHtml+="분&nbsp;:&nbsp;<select name='SCHD_TIME_M' id='SCHD_TIME_M'>";
		sHtml+="<option value=''>선택</option>";
		sHtml+="<option value='00'>00</option><option value='10'>10</option><option value='20'>20</option><option value='30'>30</option>";
		sHtml+="<option value='40'>40</option><option value='50'>50</option>";
		sHtml+="</select>";
		sHtml+="</td></tr>";
		sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all'>";
		sHtml+="<div align='right' class='btn_area_s'>";
		sHtml+="<span id='btn_ins'>저장</span>&nbsp;&nbsp;<span id='btn_del'>삭제</span>";
		sHtml+="</div>";
		sHtml+="</h5></td></tr></table>";
		
		sHtml+="</td></tr></table>";
		
		sHtml+="</form>";
		
		$('#dl_tmp1').remove();
		$('body').append(sHtml);
		dlPop01('dl_tmp1',"예약설정",350,100,false);
		
		$("#btn_del").hide();
		//$("#FILE_SEQ").val(file_seq);
		document.f_4.FILE_SEQ.value = file_seq;
		
		$("#SCHD_YMD").addClass("ime_readonly").unbind("click").click(function(){
			dpCalMax(this.id,'yymmdd','30');
		})
		$("#btn_ins").button().unbind("click").click(function(){
			var f = document.f_4;
			
			var schd_ymd = $("#SCHD_YMD").val();
			var schd_time_h = $("select[name='SCHD_TIME_H']").val();
			var schd_time_m = $("select[name='SCHD_TIME_M']").val();
			
			if(schd_ymd == ""){
				alert("예약날짜를 입력해 주세요.");
				return;
			}
			if(schd_time_h == ""){
				alert("예약시간을 선택해 주세요.");
				return;
			}
			if(schd_time_m == ""){
				alert("예약시간을 선택해 주세요.");
				return;
			}
			
			if(confirm("예약전송 설정을 하시겠습니까?")){
				try{viewProgBar(true);}catch(e){}
				f.PROC.value = "TRANS_RESERVE";
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=c2003_p";
				f.submit();
			}
		});
		
	}
	
	function selectFiles(obj){
		clearGridSelected(gridObj_5);		
		
		var ex_file_property = "${ex_file_property}";
		var attach_file = "";
		var cnt = 0;
		var str = $("#files").val();
		var strArray = str.split(",");
		for(var i=0;i<strArray.length;i++){
			var ext = strArray[i].slice(strArray[i].lastIndexOf(".")).toLowerCase();
			var str_ex_file_property = ex_file_property.split(",");
			for(var j=0;j<str_ex_file_property.length;j++){
				if(ext == str_ex_file_property[j]){
					++cnt;
				}
			}
		}

		if(cnt > 0){
			alert("업로드 불가 파일이 있습니다.\n("+ex_file_property+") 파일은 업로드 불가합니다.");
			$("#files").val("");
			return;
		}else{
						
			var cnt = 1;
			for(var i=0;i<strArray.length;i++){
				//$("#selectFiles").append(strArray[i]+"<br>");
				cnt += i;
				rowsObj.push({
					'grid_idx':cnt+1
					,'FILE_NM':strArray[i]
				});
				
				cnt++;
			}
			
			gridObj_5.rows = rowsObj;
			setGridRows(gridObj_5);
		}
	}
	
	function getFileUpload(){
		
		var ex_file_property = "${ex_file_property}";
		var file_nm = "<div class='gridInput_area'><input type='file' name='files' id='files' multiple style='width:100%;'/></div>";
		
		rowsObj.push({
			'grid_idx': ''
			,'FILE_NM':file_nm
		});
			
		gridObj_5.rows = rowsObj;
		setGridRows(gridObj_5);
				
		$("#files").change(function(){
			
			var attach_file = "";
			var cnt = 0;
			var strArray = $("#files").val().split(",");
			//var strArray = str.split(",");
			for(var i=0;i<strArray.length;i++){
				var ext = strArray[i].slice(strArray[i].lastIndexOf(".")).toLowerCase();
				var str_ex_file_property = ex_file_property.split(",");
				for(var j=0;j<str_ex_file_property.length;j++){
					//alert(ext+"---"+str_ex_file_property[j]);
					if(ext == str_ex_file_property[j]){
						++cnt;
					}
				}				
			}
			
			if(cnt > 0){
				alert("업로드 불가 파일이 있습니다.\n("+ex_file_property+") 파일은 업로드 불가합니다.");
				$("#files").val("");
				return;
			}else{
				
				/*var dataView = $('#'+gridObj_5.id).data('dataView');
				var grid = $('#'+gridObj_5.id).data('grid');
			
				var rows = [];
				for(var i=1;i<dataView.getLength();i++){
					rows.push(i);
				}
				
				grid.setSelectedRows(rows);
				
				for(var i=0;i<strArray.length;i++){
					
					rowsObj.push({
						'grid_idx':i+1
						,'FILE_NM':strArray[i]
					});
					
					gridObj_5.rows = rowsObj;
					setGridRows(gridObj_5);
				}*/
				
			}
		});
	}		
</script>