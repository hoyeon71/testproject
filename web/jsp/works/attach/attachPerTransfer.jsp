<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));

	String gridId_1 = "g_"+c+"_1";
	String user_cd = CommonUtil.isNull(paramMap.get("USER_CD"));
	String file_seq = CommonUtil.isNull(paramMap.get("FILE_SEQ"));
	
	String title = "";
	if(!file_seq.equals("")){
		List<AttachBean> attach_info = CommonUtil.getAttachDetail(file_seq);
		if(attach_info.size() > 0){
			title = attach_info.get(0).getTitle();
		}
	}
%>
<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type="hidden" name="host" id="host"/>
	<input type="hidden" name="user_id" id="user_id"/>
	<input type="hidden" name="user_pw" id="user_pw"/>
	<input type="hidden" name="port" id="port"/>
	<input type="hidden" name="send_cd" id="send_cd"/>
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='title_area'>
					<span><%=CommonUtil.getMessage("FILE.STATE.01") %></span>
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td style='vertical-align:top;'>
			<table style='width:100%;border:none;'>
				
				<tr style='height:10px;'>
					<td style='vertical-align:top;' colspan="2">
						<h4  class="ui-widget-header ui-corner-all"  >
							&nbsp;&nbsp;대상선택
							<select name="target">
								<option value="00">사용자->서버</option>
								<option value="02">사용자->사용자</option>
							</select>
						</h4>
					</td>
				</tr>
				<tr style='height:10px;'><td colspan="2"></td></tr>
				<tr><td colspan="2"><input type="text" name="title" id="title"/></td></tr>
				<tr style='height:10px;'><td colspan="2"></td></tr>
				<tr>
					<td style='vertical-align:top;width:48%;'>
						<h4  class="ui-widget-header ui-corner-all">
							<form name="form1" id="form1" method="post" onsubmit="return false;" enctype="multipart/form-data">
								<input type="hidden" name="remote_dir1" id="remote_dir1"/>
								<input type="hidden" name="remote_dir2" id="remote_dir2"/>
								<input type="hidden" name="user_cd" id="user_cd" value="<%=user_cd%>"/>
								<input type="hidden" name="file_seq" id="file_seq" value="<%=file_seq%>"/>
								<input type="hidden" name="title" id="title" value="<%=title%>"/>
								<input type="hidden" name="target" id="target"/>
								<input type="hidden" name="PROC" id="PROC"/>
								
								파일&nbsp;:&nbsp;<input type="file" name="files" id="files" style="width:70%" multiple/>
								<br>
							</form>
						</h4>
						 <div class="progress">
					        <div class="bar"></div >
					        <div class="percent">0%</div >
					    </div>
					    
					    <div id="status"></div>
					</td>
					<td id='ly_<%=gridId_1%>' style='vertical-align:top;width:48%;height:300px;border:none;'>
						<form name="form2" id="form2" method="post">
							<input type="hidden" name="host" id="host"/>
							<input type="hidden" name="user_id" id="user_id"/>
							<input type="hidden" name="user_pwd" id="user_pwd"/>
							<input type="hidden" name="port" id="port"/>
							<input type="hidden" name="send_cd" id="send_cd"/>
							<h4  class="ui-widget-header ui-corner-all">
							<div style="float:left;">
								&nbsp;&nbsp;서버명&nbsp;:&nbsp;<input type="text" name="ser_nm" id="ser_nm" readOnly/>&nbsp;&nbsp;
								<span id="btn_connect1">접속</span>
							</div>
							<div id="popServer1" style="float:right;width:50px;">서버</div>
							</h4>
							<br><br><br>
							리모트사이트&nbsp;:&nbsp;<input type="text" name="remote_dir1" id="remote_dir1" style="width:48%;" readOnly/>
							<br><br>
							<div id="<%=gridId_1%>" class="ui-widget-header ui-corner-all"></div>
						</form>
						
					</td>
				</tr>
				<tr style="height:20%">
					<td  style='width:100%;height:20%;vertical-align:top;' colspan="2">
						<table style='width:100%;height:100%;border:none;'>
							<tr>
								<td id='ly_main2' style='vertical-align:top;width:48%;height:250px;'>
									여기는 전송내역
									<form id="form5" name="form5" method="post" onsubmit="return false;" >
										<input type="hidden" name="FILE_SEQ" id="FILE_SEQ"/>
										<input type="hidden" name="FILE_SORT" id="FILE_SORT"/>
										<input type="hidden" name="PROC" id="PROC"/>
										
									<div id="main2" class="ui-widget-header ui-corner-all" >
									</div>
									</form>
								</td>
							</tr>
						</table>
					</td>
				</tr>
				<tr style='height:10px;'>
					<td style='vertical-align:top;' colspan="2">
						<h4  class="ui-widget-header ui-corner-all">
							<div align='right' class='btn_area'>
								<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
								<span id='btn_upload' >저장</span>	
							</div>
						</h4>
					</td>
				</tr>
			</table>
		</td>
	</tr>
</table>
<form name="delFrom" id="delForm" method="post">
	<input type="hidden" name="FILE_SEQ" id="FILE_SEQ"/>
	<input type="hidden" name="FILE_SORT" id="FILE_SORT"/>
	<input type="hidden" name="PROC" id="PROC"/>
</form>
<script>	
	function getDir(cd){
		console.log("<<<<<<<<<<< attachPerTransfer : getDir >>>>>>>>>>>");
		var target = $("select[name='target']").val();
		if(target == "00"){
			$("#remote_dir1").val(cd);
		}else if(target == "01"){
			$("#remote_dir2").val(cd);
		}
	}
	
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		console.log("<<<<<<<<<<< attachPerTransfer : gridCellCustomFormatter >>>>>>>>>>>");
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
	
	var gridObj_1 = {
		id : "<%=gridId_1%>"
		,colModel:[
			 {formatter:gridCellNoneFormatter,field:'CHK',id:'CHK',name:'',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}      
	   		,{formatter:gridCellCustomFormatter,field:'FILE_NAME',id:'FILE_NAME',name:'파일명',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_SIZE',id:'FILE_SIZE',name:'크기',width:100,headerCssClass:'cellCenter',cssClass:'cellRight'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_TYPE',id:'FILE_TYPE',name:'파일유형',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_LAST_ACCESS',id:'FILE_LAST_ACCESS',name:'최종수정',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_PERMISSION',id:'FILE_PERMISSION',name:'권한',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_OWNER',id:'FILE_OWNER',name:'소유자/그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'HASHCODE',id:'HASHCODE',name:'HASHCODE',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'DIR_YN',id:'DIR_YN',name:'DIR_YN',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll:false
	};
	
	var main2 = {
		id : "main2"
		,colModel:[
			{formatter:gridCellNoneFormatter,field:'FILE_SORT',id:'FILE_SORT',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_NM',id:'FILE_NM',name:'파일명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_DIR',id:'FILE_DIR',name:'위치',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'PROC',id:'PROC',name:'처리',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	
	$(document).ready(function(){
		console.log("<<<<<<<<<<< attachPerTransfer : ready >>>>>>>>>>>");
		viewGrid_1(gridObj_1,"ly_"+gridObj_1.id);
		viewGrid_1(main2,"ly_"+main2.id);
		getPerAttachList('<%=file_seq%>');
		
		$("#btn_upload").button().unbind('click').click(function(){
			
			var target = $("select[name='target']").val();
			var title = $("#title").val();
			
			$("#form1").find("input[name='target']").val(target);
			$("#form1").find("input[name='title']").val(title);
				
			if(target == "00"){
				$("#remote_dir").val($("#dir").val());
				
				if( isNullInput($('#form1 #title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
				if( isNullInput($('#form1 #remote_dir1'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[원격디렉토리]","") %>') ) return false;
				if( isNullInput($('#form1 #files'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[파일]","") %>') ) return false;
			}else if(target == "01"){
				if( isNullInput($('#form1 #title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
				if( isNullInput($('#form1 #remote_dir2'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[타겟 원격디렉토리]","") %>') ) return false;
			}else{
				$("#form1").find("input[name='remote_dir']").val("/");
				$("#form1").find("input[name='target']").val(target);
				
				if($("#user_nm").val() == ""){
					alert("받을 사용자를 검색해 주세요.");
					return;
				}
				if($("#USER_CD").val() == ""){
					alert("받을 사용자를 검색해 주세요.");
					return;
				}
				if( isNullInput($('#form1 #title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
				if( isNullInput($('#form1 #files'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[파일]","") %>') ) return false;
			}
			
			try{viewProgBar(true);}catch(e){}
			$("#PROC").val("");
			$("#form1").attr("target", prcFrameId);
			$("#form1").attr("action", "<%=sContextPath %>/works.do?c=c2002_p");
			$("#form1").submit();

		});
		
		$("#btn_connect1").button().unbind('click').click(function(){
			
			if(isNullInput($('#form2 #ser_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[서버]","") %>') ) return false;
			if(isNullInput($('#form2 #send_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[서버]","") %>') ) return false;
			
			formSet("g1");
			getRemoteFileList('');
			
		});
		
		$("#popServer1").button().unbind("click").click(function(){
			popServerList("1");
			getUserServerList("1");
		});
		
		$("select[name='target']").change(function(){
			
			var target = $("select[name='target']").val();
			
			if(target == "00"){
				$("#connect").show();
				$("#server").show();
				$("#file").show();
				
			}else if(target == "02"){
				$("#connect").hide();
				$("#server").hide();
				$("#file").show();
			}
		});
		
	});
	
	$('#user_nm').placeholder().unbind('keypress').keypress(function(e){
		if(e.keyCode==13 && trim($('#user_nm').val())!=''){
			getUserList($('#user_nm').val());
		}
	});
	
	$("#btn_search").button().unbind('click').click(function(){
		getUserList($('#user_nm').val());
	});
	function getUserList(user_nm){
		console.log("<<<<<<<<<<< attachPerTransfer : getUserList >>>>>>>>>>>");
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userList&s_user_id_nm='+encodeURIComponent(user_nm);
		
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
						
						var aTags = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							items.find('item').each(function(i){
								var user_cd = $(this).find('user_cd').text();
								var user_id = $(this).find('user_id').text();
								var user_nm = $(this).find('user_nm').text();
								var dept_cd = $(this).find('dept_cd').text();
								var dept_nm = $(this).find('dept_nm').text();
								var duty_nm = $(this).find('duty_nm').text();
								
								var tag_label = "["+dept_nm+"]["+duty_nm+"]["+user_id+"] "+user_nm+"";
								var tag_value = "["+user_id+"] "+user_nm+"";
								
								aTags.push({
									'value':tag_value
									,'label':tag_label
									,'user_cd':user_cd
									,'dept_cd':dept_cd
								});
							});
						}
						try{$("#user_nm" ).autocomplete("destroy" );}catch(e){};
						$('#user_nm').autocomplete({
							source:aTags
							,autoFocus:false
							,focus:function(e,ui){
								
							}
							,select:function(e,ui){
								$("#USER_CD").val(ui.item.user_cd);
							}
							,disabled:false
							,create:function(e,ui){
								$(this).autocomplete('search',$(this).val());
							}
							,close:function(e,ui){
								$(this).autocomplete('destroy');
							}
						}).data('autocomplete')._renderItem=function(ul,item){
							return $('<li></li>').data('item.autocomplete',item).append('<a>'+item.label+'</a').appendTo(ul)
						};
					});
				}
		, null );
		
		xhr.sendRequest();
	}

	$('#btn_connect1').button().unbind("click").click(function(){

		var method = "getRemoteDirList";
		var host = $("#form2").find("input[name='host']").val();
		var id = $("#form2").find("input[name='user_id']").val();
		var pwd = $("#form2").find("input[name='user_pwd']").val();
		var port = $("#form2").find("input[name='port']").val();
		
		if(isNullInput($('#form2 #host'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[호스트]","") %>') ) return false;
		if(isNullInput($('#form2 #user_id'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[계정]","") %>') ) return false;
		if(isNullInput($('#form2 #user_pwd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[비밀번호]","") %>') ) return false;
		if(isNullInput($('#form2 #port'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[포트]","") %>') ) return false;
		
        $.ajax({
            url:'<%=sContextPath %>/works.do',
            type:'post',
            data : {c: method, host: host, user_id: id, user_pw: pwd, port: port},
            success:function(data){
                $('#server').append(data);
            }
        })
    })
   
	function getPerAttachList(seq){
		console.log("<<<<<<<<<<< attachPerTransfer : getPerAttachList >>>>>>>>>>>");
	
		$('#ly_total_cnt').html('');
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
						}else{
							items.find('item').each(function(i){
								var file_seq = seq;
								var file_sort = $(this).find('FILE_SORT').text();
								var file_nm = $(this).find('FILE_NM').text();
								var file_dir = $(this).find('FILE_DIR').text();
								
								rowsObj.push({'grid_idx':i+1
									,'FILE_SORT':file_sort
									,'FILE_NM':file_nm
									,'FILE_DIR':file_dir
									,'PROC':"<div >[<a href=\"javascript:attachFileDelete('"+file_seq+"', '"+file_sort+"');\" >삭제</a>]</div>"
								});
							});
						}
						
						main2.rows = rowsObj;
						setGridRows(main2);
						
						$('#ly_total_cnt').html('[ TOTAL : '+items.attr('cnt')+' ]');
						
					});
					
				}
		, null );
		
		xhr.sendRequest();
		
	}
	
	function getRemoteFileList(location){
		console.log("<<<<<<<<<<< attachPerTransfer : getRemoteFileList >>>>>>>>>>>");
		try{viewProgBar(true);}catch(e){}
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=sftpRemoteFileList&location='+location;
	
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
							
								var file_name = $(this).find("FILE_NAME").text();
								var file_size = $(this).find("FILE_SIZE").text();
								var file_type = $(this).find("FILE_TYPE").text();
								var file_last_access = $(this).find("FILE_LAST_ACCESS").text();
								var file_permission = $(this).find("FILE_PERMISSION").text();
								var file_owner = $(this).find("FILE_OWNER").text();
								var file_group = $(this).find("FILE_GROUP").text();
								var dir_yn = $(this).find("DIR_YN").text();
								var hashcode = $(this).find("HASHCODE").text();
								var chkbox = "";
								console.log("hashcode:"+hashcode);
							
								if(file_type == "regular"){
									file_name = "<img src='<%=sContextPath %>/imgs/treeview/file.gif'/>"+file_name;
									file_type = "파일";
								}else if(file_type == "directory"){
									file_name = "<img src='<%=sContextPath %>/imgs/treeview/folder.gif'/>"+file_name;
									file_type = "디렉토리";
									file_size = "";
								}
								
								if(file_name == ".."){
									chkbox = "";
								}else{
									chkbox = "<input type='checkbox' name='chk' id='chk'/>";
								}
								
								
								rowsObj.push({'grid_idx':i+1
									,'CHK':chkbox
									,'FILE_NAME':file_name
									,'FILE_SIZE':file_size
									,'FILE_TYPE':file_type
									,'FILE_LAST_ACCESS':file_last_access
									,'FILE_PERMISSION':file_permission
									,'FILE_OWNER':file_group
									,'HASHCODE':hashcode
									,'DIR_YN':dir_yn
								});
							});
						}
						
						gridObj_1.rows = rowsObj;
						setGridRows(gridObj_1);
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function popServerList(cd){
		console.log("<<<<<<<<<<< attachPerTransfer : popServerList >>>>>>>>>>>");
		var sHtml="<div id='dl_tmp' style='overflow:hidden;display:none;padding:0;'>";
		sHtml+="<form id='formpop' name='formpop' method='post' onsubmit='return false;'>";
		sHtml+="<table style='width:100%;height:395px;;border:none;'><tr><td style='vertical-align:top;height:100%;width:500px;'>";
		sHtml+="<table style='width:100%;height:100%;border:none;'><tr style='height:10px;'><td style='vertical-align:top;'><h4  class='ui-widget-header ui-corner-all'><div class='title_area' >";
		sHtml+="사용자서버내역";
		sHtml+="</div></h4></td></tr>";
		sHtml+="<tr><td id='ly_g_tmp' style='vertical-align:top;' >";
		sHtml+="<div id='g_tmp' class='ui-widget-header ui-corner-all'></div>";
		sHtml+="</td></tr>";
		sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
		sHtml+="<div align='right' class='btn_area_s' >";
		sHtml+="<span id='btn_select'>선택</span>";
		sHtml+="</div>";
		sHtml+="</h5></td></tr></table>";
		
		sHtml+="</td></tr></table>";
		
		sHtml+="</form></div>";
		
		$('#dl_tmp').remove();
		$('body').append(sHtml);
		
		dlPop01('dl_tmp',"사용자서버내역",400,300,false);
		
		var gridObj = {
			id : "g_tmp"
			,colModel:[
				
				{formatter:gridCellNoneFormatter,field:'SER_NM',id:'SER_NM',name:'서버명',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'SER_IP',id:'SER_IP',name:'아이피',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'SER_TRANS_GB',id:'user_nm',name:'구분',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'CHOICE',id:'CHOICE',name:'선택',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				
		   		,{formatter:gridCellNoneFormatter,field:'SER_SEQ',id:'SER_SEQ',name:'SER_SEQ',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'SER_USER_ID',id:'SER_USER_ID',name:'SER_USER_ID',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'SER_USER_PW',id:'SER_USER_PW',name:'SER_USER_PW',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'SER_PORT',id:'SER_PORT',name:'SER_PORT',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
		};
		
		viewGrid_1(gridObj,'ly_'+gridObj.id);
	}
	
	function move_directory(location){
		console.log("<<<<<<<<<<< attachPerTransfer : move_directory >>>>>>>>>>>");
		var remote_dir = "";
		
		remote_dir = $("input[name='remote_dir1']").val();
		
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
		
	
		$("input[name='remote_dir1']").val(remote_dir);
		
		getRemoteFileList(remote_dir);
	}
	
	function getUserServerList(cd){
		console.log("<<<<<<<<<<< attachPerTransfer : getUserServerList >>>>>>>>>>>");
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userServerList&USER_CD=<%=user_cd%>';
		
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
								
								var ser_seq = $(this).find('SER_SEQ').text();
								var ser_nm = $(this).find('SER_NM').text();
								var ser_ip = $(this).find('SER_IP').text();
								var ser_port = $(this).find('SER_PORT').text();
								var ser_user_id = $(this).find('SER_USER_ID').text();
								var ser_user_pw = $(this).find('SER_USER_PW').text();
								var ser_trans_gb = $(this).find('SER_TRANS_GB').text();
								
								rowsObj.push({'grid_idx':i+1
									,'SER_NM':ser_nm
									,'SER_IP':ser_ip
									,'SER_USER_ID':ser_user_id
									,'SER_TRANS_GB':ser_trans_gb
									,'SER_USER_PW':ser_user_pw
									,'SER_SEQ':ser_seq
									,'SER_PORT':ser_port
									,'CHOICE':"<div>[<a href=\"javascript:goSelect('"+cd+"','"+ser_ip+"','"+ser_user_id+"','"+ser_user_pw+"','"+ser_port+"','"+ser_seq+"','"+ser_nm+"');\" >선택</a>]</div>"
								});
								
							});
							
						}
						var obj = $("#g_tmp").data('gridObj');
						obj.rows = rowsObj;
						setGridRows(obj);
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	
	//첨부파일 삭제
	function attachFileDelete(seq, sort){
		console.log("<<<<<<<<<<< attachPerTransfer : attachFileDelete >>>>>>>>>>>");
		if(confirm("해당 파일을 삭제하시겠습니까?")){	
			$("#delForm").find("input[name='FILE_SEQ']").val(seq);
			$("#delForm").find("input[name='FILE_SORT']").val(sort);
			$("#delForm").find("input[name='PROC']").val("FILEDEL");
			$("#delForm").attr("target", prcFrameId);
			$("#delForm").attr("action", "<%=sContextPath %>/works.do?c=c2002_p");
			$("#delForm").submit();
		}
	}
	
	function goSelect(cd,ip,id,pw,port,seq,name){
		console.log("<<<<<<<<<<< attachPerTransfer : goSelect >>>>>>>>>>>");
		$("#form2").find("input[name='host']").val(ip);
		$("#form2").find("input[name='user_id']").val(id);
		$("#form2").find("input[name='user_pwd']").val(pw);
		$("#form2").find("input[name='port']").val(port);
		$("#form2").find("input[name='send_cd']").val(seq);
		$("#form2").find("input[name='ser_nm']").val(name);
		dlClose('dl_tmp');
	
	}
	function formSet(cd){
		console.log("<<<<<<<<<<< attachPerTransfer : formSet >>>>>>>>>>>");
		var host = $("#form2").find("input[name='host']").val();
		var id = $("#form2").find("input[name='user_id']").val();
		var pwd = $("#form2").find("input[name='user_pwd']").val();
		var port = $("#form2").find("input[name='port']").val();
		
		$("#f_s").find("input[name='host']").val(host);
		$("#f_s").find("input[name='user_id']").val(id);
		$("#f_s").find("input[name='user_pw']").val(pwd);
		$("#f_s").find("input[name='port']").val(port);
		
	}
</script>
<script src="/js/1.7/jquery.form.js"></script>
<script>
	(function() {
	var bar = $('.bar');
	var percent = $('.percent');
	var status = $('#status');
	   
	$('form').ajaxForm({
	    beforeSend: function() {
	        status.empty();
	        var percentVal = '0%';
	        bar.width(percentVal)
	        percent.html(percentVal);
	    },
	    uploadProgress: function(event, position, total, percentComplete) {
	        var percentVal = percentComplete + '%';
	        bar.width(percentVal)
	        percent.html(percentVal);
			
	    },
	    success: function() {
	        var percentVal = '100%';
	        bar.width(percentVal)
	        percent.html(percentVal);
	    },
		complete: function(xhr) {
			status.html(xhr.responseText);
		}
	}); 

	})(); 
</script>