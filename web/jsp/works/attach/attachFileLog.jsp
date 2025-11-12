<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
/*
c2003_p controller
proc : FILEDEL, FILEDELALL, TRANS_UPDATE, TRANS_RESERVE, TRANS_RESERVE_DEL
*/
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String c 			= CommonUtil.isNull(paramMap.get("c"));
// 	String user_cd 		= CommonUtil.isNull(paramMap.get("USER_CD"));
	String file_seq 	= CommonUtil.isNull(paramMap.get("FILE_SEQ"));
	String id 			= CommonUtil.isNull(paramMap.get("id"));

	String user_ip 		= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_IP"));
	String s_user_cd 	= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_CD"));
	String s_user_gb 	= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_GB"));
	
	String gridId_1 	= "g_"+c+"_1";
	String gridId_2 	= "g_"+c+"_2";
	String gridId_3 	= "g_"+c+"_3";
	String gridId_4 	= "g_"+c+"_4";
	String gridId_5 	= "g_"+c+"_5";
	
	String search_type 	= CommonUtil.isNull(paramMap.get("search_type"));
	String search_word 	= CommonUtil.isNull(paramMap.get("search_word"));
	String target 		= CommonUtil.isNull(paramMap.get("target"));
	
	String pageLog = String.format("<<<<<<<< attachSerTransfer : c[%s], file_seq[%s], search_type[%s], search_word[%s], target[%s] >>>>>>>>>>>",c,file_seq,search_type,search_word,target);
	System.out.println(pageLog);
	
	pageContext.setAttribute("search_type", search_type);
	pageContext.setAttribute("search_word", search_word);
	pageContext.setAttribute("target", target);
	
	String ft_max_size 	= CommonUtil.getCustomCodeSV("FT_MAX_SIZE");
	
	// 권한 선택을 위해 기본 설정된 권한 값을 가져옴
	String ft_permission = CommonUtil.getCustomCodeSV("FT_CHMOD");
	char[] ft_permission_array = ft_permission.toCharArray();
	String ft_permission_re = "";
	if(!"".equals(ft_permission)){
		for(int i=0; i < ft_permission_array.length; i++){
			System.out.println("ft_permission_array[i] : " + ft_permission_array[i]);
			int per 		= Integer.parseInt(String.valueOf(ft_permission_array[i]));
			String strPer 	= Integer.toBinaryString(per);
			strPer 			= String.format("%03d", Integer.parseInt(strPer));
			
			ft_permission_re += strPer.substring(0,1).equals("1")?"r":"-";
			ft_permission_re += strPer.substring(1,2).equals("1")?"w":"-";
			ft_permission_re += strPer.substring(2).equals("1")?"x":"-";
		}
	}
	
	/*결재선 최소 갯수 비교 변수*/
	int user_approval_count = Integer.parseInt(CommonUtil.getCustomCodeSV("USER_APPROVAL_COUNT"));
	
	//유저 파일 삭제 권한 체크
	List<UserBean> userDetailList = (List)request.getAttribute("UserDetailList");
	String s_remote_remove_yn	= "";
	for(int i = 0; userDetailList != null & i < userDetailList.size(); i++) {
		UserBean userDetailBean = userDetailList.get(i);
		
		String detail_user_cd 		= CommonUtil.isNull(userDetailBean.getUser_cd());
		String remote_remove_yn		= CommonUtil.isNull(userDetailBean.getRemote_remove_yn());
		if(s_user_cd.equals(detail_user_cd)){
			s_remote_remove_yn = remote_remove_yn;
		}
	}
	
	//그룹 파일 삭제 권한 체크
	List<UserBean> userGroupDetailList = (List)request.getAttribute("UserGroupDetailList");
	String group_remote_remove_yn	= "";
	for(int i = 0; userGroupDetailList != null & i < userGroupDetailList.size(); i++) {
		UserBean userGroupDetailListBean = userGroupDetailList.get(i);
		
		String detail_user_cd 		= CommonUtil.isNull(userGroupDetailListBean.getUser_cd());
		String remote_remove_yn		= CommonUtil.isNull(userGroupDetailListBean.getRemote_remove_yn());
		if(s_user_cd.equals(detail_user_cd)){
			group_remote_remove_yn = remote_remove_yn;
		}
	}
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type="hidden" name="host" 			id="host"/>
	<input type="hidden" name="user_id" 		id="user_id"/>
	<input type="hidden" name="user_pw" 		id="user_pw"/>
	<input type="hidden" name="port" 			id="port"/>
	<input type="hidden" name="ser_dir" 		id="ser_dir"/>
	<input type="hidden" name="send_cd" 		id="send_cd"/>
	<input type="hidden" name="recevie_cd" 		id="recevie_cd"/>
	<input type="hidden" name="search_type" 	id="search_type"/>
	<input type="hidden" name="search_word" 	id="search_word"/>
	<input type="hidden" name="file_seq" 		id="file_seq"/>
	<input type="hidden" name="ser_trans_gb" 	id="ser_trans_gb"/>
	<input type="hidden" name="USER_CD" 		id="USER_CD" value="${SS_USER_CD}"/>
</form>
<c:set var="gb_cd" value="${fn:split(GB_CD,',')}"/>
<c:set var="gb_nm" value="${fn:split(GB_NM,',')}"/>
<!--
<c:out value='${GB_CD}'/>
<br>
<c:out value='${GB_NM}'/>
<c:out value='${search_type}'/>
<c:out value='${search_word}'/>
<c:out value='${target}'/>
-->
<div style='width:100%;height:5%;display:none;' >
<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td align="left" style='vertical-align:top;' colspan="2">
			<table style="width:100%;border:none;">
				<tr>
					<td width="2%">제&nbsp;&nbsp;목&nbsp;&nbsp;:&nbsp;</td>
					<td align="left" width="98%">
						<input type="text" name="target" id="target" value="<%=target%>"/>
						<input type="text" name="TITLE" id="TITLE" style="width:45%;height:21px"/>
					</td>
					<td width="2"></td>
				</tr>
			</table>
		</td>
	</tr>
</table>
</div>
<div style='width:0%;height:0%;float:left; display:none;'>

	<table id="send_01" style='width:0%;height:0%;border:none;'>
		<tr style='height:0%;'>
			<td style='vertical-align:top;height:0px;'>
				<h4 class="ui-widget-header ui-corner-all" style="height:0px;">
					<form id="send01" name="send01" method="post" onsubmit="return false;" >
						<div style="float:left;width:0%;">
							&nbsp;
							<input type="text" name="ser_nm" id="ser_nm" style="width:0%;height:0px" readOnly/>
							<input type="hidden" name="host" 			id="host"/>
							<input type="hidden" name="user_id" 		id="user_id"/>
							<input type="hidden" name="user_pwd" 		id="user_pwd"/>
							<input type="hidden" name="port" 			id="port"/>
							<input type="hidden" name="send_cd" 		id="send_cd"/>
							<input type="hidden" name="send_ip" 		id="send_ip"/>
							<input type="hidden" name="ser_trans_gb" 	id="ser_trans_gb"/>
							<input type="hidden" name="ser_os" 			id="ser_os"/>
							<input type="hidden" name="file_type" 		id="file_type"/>
							<input type="hidden" name="file_permission" id="file_permission"/>
							<input type="hidden" name="ser_nm_ori" 		id="ser_nm_ori"/>
							<!-- 서버선택버튼 -->
<!-- 							<span id="popServer1">서버선택</span>&nbsp;&nbsp;&nbsp; -->
							
						</div>
						
						<!-- 서버접속버튼 -->
						<div id="btn_connect1" style="float:left;width:0px;display:none;">서버접속</div>
															
<!-- 						<input type="hidden" name="ser_dir" id="ser_dir" style="width:15%;height:21px" readOnly> -->
<!-- 						<input type="text" name="remote_dir1" id="remote_dir1" style="width:20%;height:21px" onKeyPress="if(event.keyCode==13) $('#btn_move').click();" /> -->
<!-- 						<span id="btn_move">이동</span>&nbsp;&nbsp;&nbsp; -->
<!-- 						<input type="text" name="fileSearch1" id="fileSearch1" style="width:20%;height:21px" onKeyPress="if(event.keyCode==13) $('#btn_file_search1').click();"/> -->
<!-- 						<span id="btn_file_search1">검색</span> -->
					</form>	
				</h4>
			</td>
		</tr>
		<tr >
			<td id='ly_<%=gridId_1 %>' style='vertical-align:top;' >
				<div id="<%=gridId_1%>" class="ui-widget-header ui-corner-all"></div>
			</td>
		</tr>
		
	</table>
	<table id="send_00" style='width:100%;height:100%;border:none;'>
		<tr style='height:10%;'>
			<td style='vertical-align:top;height:0px;'>
				<h4 class="ui-widget-header ui-corner-all" style="height:45px;" >
					<form name="send00" id="send00" method="post" onsubmit="return false;" enctype="multipart/form-data">
						<div style="float:left;width:90%;">
							<input type="file" 		name="files" 			id="files" multiple style="width:80%;"/>
							<input type="file" 		name="files_hid" 		id="files_hid" style="display:none;" multiple style="width:80%;"/>
							<input type="file" 		name="files_folder" 	id="files_folder" webkitdirectory multiple style="width:80%;"/>
							<input type="checkbox" 	name="folder_check" 	id="folder_check"/>폴더검색
							<input type="hidden" 	name="send_cd" 			id="send_cd" value="<%=s_user_cd%>"/>
							<input type="hidden" 	name="file_seq" 		id="file_seq" value="<%=file_seq%>"/>
							<input type="hidden" 	name="send_ip" 			id="send_ip" value="<%=user_ip%>"/>
							<input type="hidden" 	name="remote_dir2" 		id="remote_dir2"/>
							<input type="hidden" 	name="recevie_cd" 		id="recevie_cd"/>
							<input type="hidden" 	name="recevie_ip" 		id="recevie_ip"/>
							<input type="hidden" 	name="send_def_dir" 	id="send_def_dir"/>
							<input type="hidden" 	name="recevie_def_dir" 	id="recevie_def_dir"/>
							<input type="hidden" 	name="title" 			id="title"/>
							<input type="hidden" 	name="target" 			id="target"/>
							<input type="hidden" 	name="PROC" 			id="PROC"/>
							<input type="hidden" 	name="file_info" 		id="file_info"/>
							<input type="hidden" 	name="recevie_owner" 	id="recevie_owner"/>
							<input type="hidden" 	name="file_permission" id="file_permission"/>
							<input type="hidden"	name="ser_nm_ori" 		id="ser_nm_ori"/>
						</div>	
						<div style="float:right;width:130px;"></div>								
					</form>	
				</h4>
			</td>
		</tr>
		<tr >
			<td id='ly_<%=gridId_5 %>' style='vertical-align:top;' >
				<div id="<%=gridId_5%>" class="ui-widget-header ui-corner-all"></div>
			</td>
		</tr>
		
	</table>
</div>
<div style='width:100%;height:90%;float:left;'>
	<table id="recevie_01" style='width:100%;height:100%;border:none;'>
		<tr style='height:10%;'>
			<td style='vertical-align:top;height:0px;'>
				<h4 class="ui-widget-header ui-corner-all"  style="height:45px;">
				
					<form id="recevie01" name="recevie01" method="post" onsubmit="return false;" >
						<div style="float:left;width:100%;vertical-align:top;margin-top:10px">
							&nbsp;
							<input type="text" name="ser_nm" id="ser_nm" style="width:20%;height:21px" readOnly/>
							<input type="hidden" name="host" 			id="host"/>
							<input type="hidden" name="user_id" 		id="user_id"/>
							<input type="hidden" name="user_pwd" 		id="user_pwd"/>
							<input type="hidden" name="port" 			id="port"/>
							<!-- <input type="hidden" name="remote_dir2" 	id="remote_dir2"/> -->
							<input type="hidden" name="recevie_cd" 		id="recevie_cd"/>
							<input type="hidden" name="recevie_ip" 		id="recevie_ip"/>
							<input type="hidden" name="ser_trans_gb" 	id="ser_trans_gb"/>
							<input type="hidden" name="ser_os" 			id="ser_os"/>
							<input type="hidden" name="file_type" 		id="file_type"/>
							<input type="hidden" name="ser_nm_ori" 		id="ser_nm_ori"/>
							
							<input type="hidden" name="send_cd" 		id="send_cd"/>
							<input type="hidden" name="send_ip" 		id="send_ip"/>
							<input type="hidden" name="file_permission" id="file_permission"/>
							<input type="hidden" name="agt_home" 		id="agt_home"/>
							
							&nbsp;<img src="/imgs/icon_j/icon_sgnb3.png"  title="서버선택" id="popServer2" style="vertical-align:top;" />
<!--버튼형식 → 아이콘으로 변경		<span id="popServer2" style="width:35%">서버선택</span>&nbsp;&nbsp;&nbsp; -->
							
						
							<div id="btn_connect2" style="float:left;width:80px;display:none;">서버접속</div>
							
							&nbsp;&nbsp;<input type="hidden" name="ser_dir" id="ser_dir" style="width:15%;height:21px" readOnly>
							<input type="text" name="remote_dir2" id="remote_dir2" style="width:20%;height:21px" onKeyPress="if(event.keyCode==13) $('#btn_target_move').click();"/>
							&nbsp;<img src="/imgs/icon_j/sta7.png" title="이동" id="btn_target_move" style="vertical-align:middle;" />&nbsp;&nbsp;&nbsp;
<!-- 버튼형식 → 아이콘으로 변경	<span id="btn_target_move" style="width:7%">이동</span>&nbsp;&nbsp;&nbsp; -->
							<input type="text" name="fileSearch2" id="fileSearch2" style="width:20%;height:21px" onKeyPress="if(event.keyCode==13) $('#btn_file_search2').click();"/>
							&nbsp;<img src="/imgs/icon_j/icon_sgnb1.png" title="검색" id="btn_file_search2" style="vertical-align:middle;" />
<!-- 버튼형식 → 아이콘으로 변경	<span id="btn_file_search2" style="width:7%">검색</span> -->
							
						</div>
					</form>		
				</h4>
			</td>
		</tr>
		<tr >
			<td id='ly_<%=gridId_2 %>' style='vertical-align:top;' >
				<div id="<%=gridId_2%>" class="ui-widget-header ui-corner-all"></div>
			</td>
		</tr>
		
	</table>
	<table id="recevie_00" style='width:100%;height:100%;border:none;'>
		<tr style='height:10%;'>
			<td style='vertical-align:top;height:0px;'>
				<h4 class="ui-widget-header ui-corner-all" style="height:45px;" >
					<form name="recevie00" id="recevie00" method="post" onsubmit="return false;" enctype="multipart/form-data">
						<div style="float:left;width:90%;">
							<input type="hidden" name="recevie_cd" 		id="recevie_cd"/>
							<input type="hidden" name="recevie_ip" 		id="recevie_ip"/>
							<input type="hidden" name="recevie_dir2" 	id="recevie_dir2"/>
						</div>	
						<div style="float:right;width:130px;"></div>								
						사용자명&nbsp;:&nbsp;
						<input type="text" name="recevie_nm" id="recevie_nm" style="width:86%;height:21px" readonly/>
					</form>	
				</h4>
			</td>
		</tr>
		<tr >
			<td id='ly_<%=gridId_4 %>' style='vertical-align:top;' >
			<input type="hidden" name="recevie_nm" id="recevie_nm" />
				<div id="<%=gridId_4%>" class="ui-widget-header ui-corner-all"></div>
			</td>
		</tr>
		
	</table>
</div>
<!-- <table style='width:100%;height:5%;border:none;'> -->
<!-- 	<tr style='height:10px;'> -->
<!-- 		<td> -->
<!-- 			<h4  class="ui-widget-header ui-corner-all"> -->
<!-- 				<div align='right' class='btn_area'> -->
<!-- 					<span id="btn_reserve" style="float:left;">예약전송설정</span> -->
<!-- 					<span id='btn_write'>전송추가</span> -->
<!-- 				</div> -->
<!-- 			</h4> -->
<!-- 		</td> -->
<!-- 	</tr> -->
<!-- </table> -->
<table style='width:100%;height:30%;  border:none; display:none;'>
	<tr style='vertical-align:top;'>
		<td  style='width:100%;vertical-align:top;' colspan="2">
			<table style='width:0%;height:0%;border:none;'>
				<tr>
					<td id='ly_<%=gridId_3%>' style='width:0%;vertical-align:top;'>
						<div id="<%=gridId_3%>" class="ui-widget-header ui-corner-all"></div>
					</td>
				</tr>
			</table>
		</td>
	</tr>
</table>
<!-- <h4  class="ui-widget-header ui-corner-all"> -->
<!-- <table style='width:100%;height:5%;border:none;'> -->
<!-- 	<tr> -->
<!-- 		<td style='vertical-align:top;' colspan="2"> -->
<!-- 			<div align='right' class='btn_area'> -->
<!-- 				<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div> -->
<!-- 					<span id='btn_alldel'>파일삭제</span>&nbsp;&nbsp;<span id='btn_approval'>결재요청</span> -->
<!-- 			</div> -->
<!-- 		</td> -->
<!-- 	</tr> -->
<!-- </table> -->
<!-- </h4> -->

<form name="writeform" id="writeForm" method="post">
	<input type="hidden" name="file_seq" 		id="file_seq"/>
	<input type="hidden" name="remote_dir1" 	id="remote_dir1"/>
	<input type="hidden" name="remote_dir2" 	id="remote_dir2"/>
	<input type="hidden" name="file_name" 		id="file_name"/>
	<input type="hidden" name="dir_yn" 			id="dir_yn"/>
	<input type="hidden" name="PROC" 			id="PROC"/>
	<input type="hidden" name="title" 			id="title"/>
	<input type="hidden" name="file_size" 		id="file_size"/>
	<input type="hidden" name="send_cd" 		id="send_cd"/>
	<input type="hidden" name="recevie_cd" 		id="recevie_cd"/>
	<input type="hidden" name="target" 			id="target"/>
	<input type="hidden" name="host" 			id="host"/>
	<input type="hidden" name="user_id" 		id="user_id"/>
	<input type="hidden" name="user_pw"		 	id="user_pw"/>
	<input type="hidden" name="port" 			id="port"/>
	<input type="hidden" name="send_ip" 		id="send_ip"/>
	<input type="hidden" name="recevie_ip" 		id="recevie_ip"/>
	<input type="hidden" name="send_def_dir" 	id="send_def_dir"/>
	<input type="hidden" name="recevie_def_dir" id="recevie_def_dir"/>
	<input type="hidden" name="ser_trans_gb" 	id="ser_trans_gb"/>
	<input type="hidden" name="recevie_owner" 	id="recevie_owner"/>
	<input type="hidden" name="file_permission" id="file_permission"/>
</form>
<form name="delFrom" id="delForm" method="post">
	<input type="hidden" name="FILE_SEQ" 	id="FILE_SEQ"/>
	<input type="hidden" name="FILE_SORT" 	id="FILE_SORT"/>
	<input type="hidden" name="PROC" 		id="PROC"/>
</form>
<form name="approvalForm" id="approvalForm" method="post">
	<input type="hidden" name="FILE_SEQ" 	id="FILE_SEQ"/>
	<input type="hidden" name="FILE_TITLE" 	id="FILE_TITLE"/>
	<input type="hidden" name="TRANS_GB" 	id="TRANS_GB"/>
	<input type="hidden" name="PROC" 		id="PROC"/>
	<input type="hidden" name="TOT_CNT" 	id="TOT_CNT"/>
</form>
<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<!-- <li id='contextMenu_01_01' ><a href="#">파일 추가</a></li> -->
	<li id='contextMenu_01_02' ><a href="#">파일 삭제</a></li>
</ul>
<ul id="ly_ContextMenu_02" style='position:absolute;z-index:2999;display:none;'>
<!-- 	<li id='contextMenu_02_01' ><a href="#">소유자 변경</a></li> -->
<!-- 	<li id='contextMenu_02_02' ><a href="#">권한 변경</a></li> -->
<!-- 	<li id='contextMenu_02_05' ><a href="#">파일 이름 변경</a></li> -->
	<li id='contextMenu_02_03' ><a href="#">파일 조회(범위지정)</a></li>
	<li id='contextMenu_02_04' ><a href="#">파일 조회(끝부터)</a></li>
	<li id='contextMenu_03_01' ><a href="#">파일 조회(문자열검색)</a></li>
<!-- 	<li id='contextMenu_02_06' ><a href="#">파일 복사</a></li> -->
<%-- 	<%if(s_remote_remove_yn.equals("Y") || group_remote_remove_yn.equals("Y") || s_user_gb.equals("99")){%>  --%>
<!-- 		<li id='contextMenu_02_07' ><a href="#">NULL Copy</a></li> -->
<!-- 		<li id='contextMenu_02_08' ><a href="#">폴더or파일 삭제</a></li> -->
<%-- 	<%}%> --%>
<!-- 	<li id='contextMenu_02_09' ><a href="#">결재요청[서버 → PC]</a></li> -->
</ul>
<script type="text/javascript">

	// 파일 리스트 번호
	var fileIndex = 0;
	// 등록할 전체 파일 사이즈
	var totalFileSize = 0;
	// 파일 리스트
	var fileList = new Array();
	// 파일 사이즈 리스트
	var fileSizeList = new Array();
	// 등록 가능한 파일 사이즈 MB
	var uploadSize = 50;
	// 등록 가능한 총 파일 사이즈 MB
	var maxUploadSize = 500;
	
	//소유자 변경을 위한 해당 서버 소유자 목록을 위한 변수
	var arr_owners = new Array();
	var ser_ip_select ;
	
	//전송추가 2곳 이상의 서버 체크를 위한 변수
	var recevie_nm_0 = "";
	
	$(function() {
		// 파일 드롭 다운
		fileDropDown();
	});

	// 파일 드롭 다운
	function fileDropDown() {
		var dropZone = $("#ly_<%=gridId_5%>");
		//Drag기능 
		dropZone.on('dragenter', function(e) {
			e.stopPropagation();
			e.preventDefault();
			// 드롭다운 영역 css
			dropZone.css('background-color', '#E3F2FC');
		});
		dropZone.on('dragleave', function(e) {
			e.stopPropagation();
			e.preventDefault();
			// 드롭다운 영역 css
			dropZone.css('background-color', '#FFFFFF');
		});
		dropZone.on('dragover', function(e) {
			e.stopPropagation();
			e.preventDefault();
			// 드롭다운 영역 css
			dropZone.css('background-color', '#E3F2FC');
		});
		dropZone.on('drop', function(e) {
			e.stopPropagation();
			e.preventDefault();
			// 드롭다운 영역 css
			dropZone.css('background-color', '#FFFFFF');

			var files = e.originalEvent.dataTransfer.files;
			
			if (files != null) {
				if (files.length < 1) {
					/* alert("폴더 업로드 불가"); */
					console.log("폴더 업로드 불가");
					return;
				} else {
					
					//$('#files').prop('files', files);
					setGridFiles(files);
				}
			} else {
				alert("ERROR");
			}
		});
	}

	function setGridFiles(fileObj){
		var ex_file_property = "${ex_file_property}";
		var rowsObj = new Array();
		
		var cnt = 0;
		
		var strArray = $("#files").val().split(",");
		for(var i=0;i<fileObj.length;i++){
			var ext = fileObj[i].name.slice(fileObj[i].name.lastIndexOf(".")).toLowerCase();
			var str_ex_file_property = ex_file_property.split(",");
			for(var j=0;j<str_ex_file_property.length;j++){
				if(ext == str_ex_file_property[j]){
					++cnt;
				}
			}				
		}
		if(cnt > 0){
			alert("업로드 불가 파일이 있습니다.\n("+ex_file_property+") 파일은 업로드 불가합니다.");
			/* $("#files").val("");
			$('#files_hid').val('');
			fileObj.val(""); */
			return;
		}else{
			
			if($('#files')[0].files.length == 0){
				$('#files').prop('files', fileObj);
			}else{
				$('#files').prop('files', fileListItems($('#files')[0].files, fileObj));
			}
			//$("#files_hid").prop('files', fileListItems(fileObj, $('#files_hid')[0].files));
			
			var folderObj = fileObj;
			var gridFileObj;
			
			for(var i=0; i<fileObj.length; i++){
				
				// vidtem 파일관련 정보를 모두 가지고 있다.
				var files = fileObj[i];
				
				/* rowsObj.push({
					'grid_idx':(i+1)
					,'FILE_NAME':files.name
					,'FILE_SIZE':files.size
					,'FILE_TYPE':files.type
					,'FILE_LAST_ACCESS':files.lastModified
					,'FILE_PATH':files.webkitRelativePath
				}); */
				
				if(files.size == 0){
					alert("파일이 정상적으로 첨부되지 않았습니다. 다시 시도해주세요.\n(파일찾기 > BNK클라우드 > 드래그 앤 드랍은 지원 하지 않습니다.)");
					$('#files').prop('files', $('#files_hid')[0].files);
					clearGridSelected(gridObj_5);
					return;
				}
				
				setGridSelectedRowsAll(gridObj_5);
				var aSelRow = new Array;
				aSelRow = $('#'+gridObj_5.id).data('grid').getSelectedRows();
				for(var j=0; j<aSelRow.length; j++){
					if(getCellValue(gridObj_5, aSelRow[j], 'FILE_NAME') == files.name){
						alert("중복되는 파일이 존재합니다.");
						$('#files').prop('files', $('#files_hid')[0].files);
						clearGridSelected(gridObj_5);
						//$('#files').prop('files', $('#files_hid')[0].files);
						return;
					}
				}
				
				//toISOString timezone 맞춰주기 위한 변수
				var file_last_access = files.lastModifiedDate;
				var timezoneOffset = new Date().getTimezoneOffset() * 60000; 
				var timezoneDate = new Date(file_last_access - timezoneOffset);

				addGridRow(gridObj_5,{
											'grid_idx':(aSelRow.length+1)
											,'FILE_NAME':files.name
											,'FILE_SIZE':Math.ceil((parseInt(files.size))/1024)
											,'FILE_TYPE':files.type
											,'FILE_LAST_ACCESS':timezoneDate.toISOString().replace("T", " ").replace(/\..*/, '').substr(0,16)
//날짜 출력 형식 변경								,'FILE_LAST_ACCESS':files.lastModifiedDate.toLocaleDateString('ko-kr', {
//toLocaleDateString → toISOString				year:'numeric',
// 												month: '2-digit',
// 												day: '2-digit',
// 												weekday: 'long',
// 												hour: '2-digit',
// 												minute: '2-digit',
// 												second: '2-digit'
// 											})
											,'FILE_PATH':files.webkitRelativePath
											
										});
			}
			//gridObj_5.rows = rowsObj;
			//setGridRows(gridObj_5);
			//$('#files').prop('files', fileObj);
			$("#files_hid").prop('files', fileListItems(folderObj, $('#files_hid')[0].files));
			clearGridSelected(gridObj_5);
		}
		
		
	}
	
</script>
<script>

	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		console.log("<<<<<<<<<<< attachSerTransfer : gridCellCustomFormatter >>>>>>>>>>>");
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
		console.log("<<<<<<<<<<< attachSerTransfer : gridCellCustomFormatter2 >>>>>>>>>>>"); 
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
		console.log("<<<<<<<<<<< attachSerTransfer : gridCellCustomFormatter4 >>>>>>>>>>>");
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
	
	// SOURCE 서버
	var gridObj_1 = {
		id : "<%=gridId_1%>"
		,colModel:[
			
	   		{formatter:gridCellNoneFormatter,field:'FILE_NAME',id:'FILE_NAME',name:'파일명',width:250,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_SIZE',id:'FILE_SIZE',name:'크기(KB)',width:100,headerCssClass:'cellCenter',cssClass:'cellRight',sortable:true}
	   		//,{formatter:gridCellNoneFormatter,field:'FILE_TYPE',id:'FILE_TYPE',name:'파일유형',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_LAST_ACCESS',id:'FILE_LAST_ACCESS',name:'최종수정',width:170,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_PERMISSION',id:'FILE_PERMISSION',name:'권한',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_OWNER',id:'FILE_OWNER',name:'소유자',width:160,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'DIR_YN',id:'DIR_YN',name:'DIR_YN',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	// TARGET 서버
	var gridObj_2 = {
		id : "<%=gridId_2%>"
		,colModel:[
			 //{formatter:gridCellNoneFormatter,field:'CHK',id:'CHK',name:'',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}             
	   		{formatter:gridCellNoneFormatter,field:'FILE_NAME',id:'FILE_NAME',name:'파일명',width:250,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_SIZE',id:'FILE_SIZE',name:'크기(KB)',width:100,headerCssClass:'cellCenter',cssClass:'cellRight',sortable:true}
	   		//,{formatter:gridCellNoneFormatter,field:'FILE_TYPE',id:'FILE_TYPE',name:'파일유형',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_LAST_ACCESS',id:'FILE_LAST_ACCESS',name:'최종수정',width:170,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_PERMISSION',id:'FILE_PERMISSION',name:'권한',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_OWNER',id:'FILE_OWNER',name:'소유자',width:160,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'DIR_YN',id:'DIR_YN',name:'DIR_YN',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	// 하단 전송 파일 목록
	var gridObj_3 = {
		id : "<%=gridId_3%>"
		,colModel:[
			{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'RECEVIE_NM',id:'RECEVIE_NM',name:'서버명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_NM',id:'FILE_NM',name:'파일명',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_SIZE',id:'FILE_SIZE',name:'파일크기(KB)',width:100,headerCssClass:'cellCenter',cssClass:'cellRight'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_DIR',id:'FILE_DIR',name:'위치',width:300,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		<%if(!"03".equals(target)){%>
	   		,{formatter:gridCellNoneFormatter,field:'FILE_PERMISSION',id:'FILE_PERMISSION',name:'권한',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'RECEVIE_OWNER',id:'RECEVIE_OWNER',name:'소유자',width:160,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		<%}%>
	   		//,{formatter:gridCellNoneFormatter,field:'PROC',id:'PROC',name:'처리',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'TITLE',id:'TITLE',name:'TITLE',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_SEQ',id:'FILE_SEQ',name:'FILE_SEQ',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_SORT',id:'FILE_SORT',name:'FILE_SORT',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	// 사용자 목록
	var gridObj_4 = {
		id : "<%=gridId_4%>"
		,colModel:[
	   		{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'번호',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'USER_NM',id:'USER_NM',name:'사용자명',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'DUTY_NM',id:'DUTY_NM',name:'직급',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'DEPT_NM',id:'DEPT_NM',name:'부서명',width:130,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'USER_ID',id:'USER_ID',name:'USER_ID',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'USER_CD',id:'USER_CD',name:'USER_CD',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'USER_IP',id:'USER_IP',name:'USER_IP',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	// SOURCE 로컬 PC
	var gridObj_5 = {
		id : "<%=gridId_5%>"
		,colModel:[
			{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'번호',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'FILE_NAME',id:'FILE_NAME',name:'파일명',width:250,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_SIZE',id:'FILE_SIZE',name:'크기(KB)',width:100,headerCssClass:'cellCenter',cssClass:'cellRight'}
	   		//,{formatter:gridCellNoneFormatter,field:'FILE_TYPE',id:'FILE_TYPE',name:'파일유형',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_LAST_ACCESS',id:'FILE_LAST_ACCESS',name:'최종수정',width:200,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'FILE_PATH',id:'FILE_PATH',name:'경로',width:250,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   	]
		,rows:[]
	};
	
	var rowsObj = new Array();
	
	$(document).ready(function() {
		
		console.log("<<<<<<<<<<< attachSerTransfer : ready begin >>>>>>>>>>>");
		//마우스 우클릭 메뉴
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			$('#ly_ContextMenu_02').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			if(!$(e.target).is('#ly_searchMenu_02 *,#icon_searchMenu_02 *')) $('#ly_searchMenu_02').hide();
		}).contextmenu(function(e){
			
		});
		
		var target = $("#target").val();
		var file_seq = '<%=file_seq%>';
		
		console.log("target["+target+"], file_seq["+file_seq+"]");
		
		if(file_seq != ""){
			//$("#popServer1").hide();
			//$("#popServer2").hide();
			$("#btn_search").hide();
			$("#btn_alldel").show();
			
			$("#TITLE").val('${TITLE}');
			
		}else{
			//$("#btn_alldel").hide();
		}
		
		if(target == "00"){			// pc -> server
			
			var chk = $("#folder_check").is(":checked");
	        if(chk){
	        	$("#files_folder").show();
	        	$("#files").hide();
	        }
	        else{
	        	$("#files_folder").hide();
	        	$("#files").show();
	        }
	        
			$("#send_00").show();
			$("#send_01").hide();
			$("#recevie_00").hide();
			$("#recevie_01").show();
			//$("#btn_reserve").show();
			
			viewGrid_1(gridObj_5,"ly_"+gridObj_5.id);		
			viewGrid_1(gridObj_2,"ly_"+gridObj_2.id);		//recevie_01
			viewGridChk_1(gridObj_3,"ly_"+gridObj_3.id);		//전송내역
			////////////// vidtem fileupload ///////////
			getFileUpload();
			////////////////////////////////////////////
			
			if(file_seq != ""){
				$("#recevie01").find("input[name='ser_nm']").val('${RECEVIE_NM}');
				$("#recevie01").find("input[name='host']").val('${RECEVIE_IP}');
				$("#recevie01").find("input[name='user_id']").val('${RECEVIE_ID}');
				$("#recevie01").find("input[name='user_pwd']").val('${RECEVIE_PW}');
				$("#recevie01").find("input[name='port']").val('${RECEVIE_PORT}');
				$("#recevie01").find("input[name='ser_dir']").val('${RECEVIE_SER_DIR}');
				$("#recevie01").find("input[name='recevie_cd']").val('${RECEVIE_CD}');
				$("#recevie01").find("input[name='recevie_ip']").val('${RECEVIE_IP}');
				
				getAttachList('<%=file_seq%>');
			}
			
		}
		else if(target == "01"){	// server -> server
			$("#send_00").hide();
			$("#send_01").show();
			$("#recevie_00").hide();
			$("#recevie_01").show();
			//$("#btn_reserve").show();
			
			viewGrid_1(gridObj_1,"ly_"+gridObj_1.id);		//send_01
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
				
				getAttachList('<%=file_seq%>');
			}
		}
		else if(target == "02"){	// pc -> pc
			$("#send_00").show();
			$("#send_01").hide();
			$("#recevie_00").show();
			$("#recevie_01").hide();
			//$("#btn_reserve").hide();
			
			viewGrid_1(gridObj_5,"ly_"+gridObj_5.id);		
			viewGrid_1(gridObj_4,"ly_"+gridObj_4.id);		//사용자내역
			viewGridChk_1(gridObj_3,"ly_"+gridObj_3.id);		//전송내역
			
			getFileUpload();
			userList();
			
			if(file_seq != ""){
				$("#recevie00").find("input[name='recevie_nm']").val('${RECEVIE_NM}');
				$("#recevie00").find("input[name='recevie_cd']").val('${RECEVIE_CD}');
				$("#recevie00").find("input[name='recevie_ip']").val('${RECEVIE_IP}');
				
				getAttachList('<%=file_seq%>');
			}
		}
		else if(target == "03"){	// server -> pc
			$("#send_00").hide();
			$("#send_01").show();
			$("#recevie_00").show();
			$("#recevie_01").hide();
			//$("#btn_reserve").hide();
			
			viewGrid_1(gridObj_1,"ly_"+gridObj_1.id);		//send_01
			viewGrid_1(gridObj_4,"ly_"+gridObj_4.id);		//사용자내역
			viewGridChk_1(gridObj_3,"ly_"+gridObj_3.id);		//전송내역
			
			//userList();
			myUserInfo();
						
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
				
				getAttachList('<%=file_seq%>');
			}
		}
		
		var prev_target = target;
		$("#btn_connect1").button().unbind('click').click(function(){
			if(isNullInput($('#send01 #ser_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[서버]","") %>') ) return false;
			if(isNullInput($('#send01 #send_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[서버]","") %>') ) return false;
			
			$("#send01").find("input[name='remote_dir1']").val("");
			$("input[name='remote_dir1']").val("");
			formSet("g1");
			getRemoteFileList('','g1','');
			
		});
		
		$("#btn_connect2").button().unbind('click').click(function(){
			
			if(isNullInput($('#recevie01 #ser_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[서버]","") %>') ) return false;
			if(isNullInput($('#recevie01 #recevie_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[서버]","") %>') ) return false;

			$("#recevie01").find("input[name='remote_dir2']").val("");
			$("input[name='remote_dir2']").val("");
			formSet("g2");
			getRemoteFileList('','g2','');
		});
		
		$("#btn_move").button().unbind('click').click(function(){
            
	         var remote_dir1 = $("#send01").find("input[name='remote_dir1']").val();
	         var remot_os1 	= $("#send01").find("input[name='ser_os']").val();
	         
	         if((remot_os1 == "WINDOWS")&&((remote_dir1.indexOf("C:") > -1) || (remote_dir1.indexOf("c:") > -1))){
		        	alert("보안상 C드라이브 접근이 불가합니다.");
		        	return
		     }
	         
	         formSet("g1");
	         getRemoteFileList(remote_dir1,'g1','');
	   	});
		
		$("#btn_target_move").button().unbind('click').click(function(){
            
	        var remote_dir2 = $("#recevie01").find("input[name='remote_dir2']").val();
	        var remot_os2 	= $("#recevie01").find("input[name='ser_os']").val();
	        
	        if((remot_os2 == "WINDOWS")&&((remote_dir2.indexOf("C:") > -1) || (remote_dir2.indexOf("c:") > -1))){
	        	alert("보안상 C드라이브 접근이 불가합니다.");
	        	return
	        }
	        
	        formSet("g2");
	        getRemoteFileList(remote_dir2,'g2','');
	   	});
		
		$("#btn_file_search1").button().unbind('click').click(function(){
            
	        var remote_dir1 = $("#send01").find("input[name='remote_dir1']").val();
	        var fileSearch1 = $("#send01").find("input[name='fileSearch1']").val();
	        formSet("g1");
	        getRemoteFileList(remote_dir1,'g1',fileSearch1);
	         
	   	});
		
		$("#btn_file_search2").button().unbind('click').click(function(){
			
	        var remote_dir2 = $("#recevie01").find("input[name='remote_dir2']").val();
			var fileSearch2 = $("#recevie01").find("input[name='fileSearch2']").val();
	        formSet("g2");
	        getRemoteFileList(remote_dir2,'g2',fileSearch2);
	         
	   	});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getRemoteFileList('','g2','');
		});
		
		$("#btn_write").button().unbind("click").click(function(){
			
			// 전송 추가
			var file_name 			= ""; 
			var file_size 			= "";
			var dir_yn 				= "";
			var hashcode			= "";
			var remote_dir1 		= $("#remote_dir1").val();			
			var target 				= '03';			
			var chk_name 			= "";			
			var tot_cnt 			= 0;
			var dir_cnt 			= 0;
			var max_file_size 		= "<%=ft_max_size%>";
			var tot_max_file_size 	= "<%=ft_max_size%>";
			var max_file_cnt 		= "${max_file_cnt}";
			var vmax_file_size 		= 0;
			var vtot_max_file_size 	= 0;
			var vmax_file_cnt 		= 0
			var recevie_owner		= $("#recevie01").find("input[name='user_id']").val();
			var file_permission 	= "";	
			var ft_permission_re    = "<%=ft_permission_re%>";
			
			if(target == "01" || target == "03"){ //server to server 이거나 server to pc
							
				var aSelRow = new Array;
				aSelRow = $('#'+gridObj_2.id).data('grid').getSelectedRows();
				
				if(aSelRow.length>0){
					for(var i=0;i<aSelRow.length;i++){
						
						var file_nm = getCellValue(gridObj_2,aSelRow[i],'FILE_NAME');
						if(file_nm != ".."){
							var v_file_size = "";
								
							if(i>0) 
								file_name += "|";
							file_name += getCellValue(gridObj_2,aSelRow[i],'FILE_NAME'); //vidtem 선택된 파일명을 구분자 '|' 로 저장한다.
							
							if(i>0)
								file_size += "|";
							file_size += getCellValue(gridObj_2,aSelRow[i],'FILE_SIZE'); //vidtem 선택된 파일크기를 구분자 '|' 로 저장한다.
							
							if(i>0) 
								file_permission += "|";
							file_permission += getCellValue(gridObj_2,aSelRow[i],'FILE_PERMISSION'); //vidtem 선택된 파일권한을 구분자 '|' 로 저장한다.
							
							if(i>0)
								dir_yn += "|";
							dir_yn += getCellValue(gridObj_2,aSelRow[i],'DIR_YN'); //vidtem 선택된 파일 디렉토리를 구분자 '|' 로 저장한다.
							
							if(i>0)
								hashcode += "|";
							hashcode += getCellValue(gridObj_2,aSelRow[i],'FILE_HASH_CODE');
							
							if(getCellValue(gridObj_2,aSelRow[i],'DIR_YN') == "true"){
								++dir_cnt;
							}
							
							if(getCellValue(gridObj_2,aSelRow[i],'FILE_NAME') != ".."){
								++tot_cnt;
							}
							
							v_file_size = getCellValue(gridObj_2,aSelRow[i],'FILE_SIZE');
							v_file_size = v_file_size.replace(/\,/g, "");
							
							if(parseInt(v_file_size) > parseInt(max_file_size)){
								++vmax_file_size;
							}
							
							vtot_max_file_size += parseInt(v_file_size);
							vmax_file_size += parseInt(v_file_size);
						}
					}
					
					vmax_file_cnt = tot_cnt;
				}
				else{
					alert("전송될 파일을 선택해 주세요.");
					return;
				}
			}
			
			//if(isNullInput($('#TITLE'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
			
			if(target == "00"){		// pc -> server
				
				// PC에서 가져온 파일도 그리드 정보를 활용해서 체크 로직 진행 (2021.09.26 강명준)
				setGridSelectedRowsAll(gridObj_5);
				
				var gridObj_5_aSelRow = new Array;
				gridObj_5_aSelRow = $('#'+gridObj_5.id).data('grid').getSelectedRows();
				
				/*
		        if($("#folder_check").is(":checked")){
		        	console.log("folder checked");
					if(isNullInput($('#send00 #files_folder'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[파일]","") %>') ) return false;
		        }
		        else{
		        	console.log("files checked");
					if(isNullInput($('#send00 #files'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[파일]","") %>') ) return false;
		        }
				*/
				
				if ( gridObj_5_aSelRow.length == 0 ) {
					alert("전송할 파일을 선택해 주세요.");
					return;
				}
		        
				if(isNullInput($('#send00 #send_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
				if(isNullInput($('#send00 #send_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
				
				//if(isNullInput($('#recevie01 #remote_dir2'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받는곳]","") %>') ) return false;
				if(isNullInput($('#recevie01 #recevie_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[서버명]","") %>') ) return false;
				if(isNullInput($('#recevie01 #recevie_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[서버명]","") %>') ) return false;
			}
			else if(target == "01"){	// server -> server
				
				//if(isNullInput($('#send01 #remote_dir1'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
				if(isNullInput($('#send01 #send_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
				if(isNullInput($('#send01 #send_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
				
				//if(isNullInput($('#recevie01 #remote_dir2'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받는곳]","") %>') ) return false;
				if(isNullInput($('#recevie01 #recevie_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[서버명]","") %>') ) return false;
				if(isNullInput($('#recevie01 #recevie_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[서버명]","") %>') ) return false;
			}
			else if(target == "02"){	// pc -> pc
				if(isNullInput($('#send00 #files'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[파일]","") %>') ) return false;
				if(isNullInput($('#send00 #send_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
				if(isNullInput($('#send00 #send_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
				if(isNullInput($('#recevie00 #recevie_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받을대상]","") %>') ) return false;
				if(isNullInput($('#recevie00 #recevie_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받을대상]","") %>') ) return false;
				if(isNullInput($('#recevie00 #recevie_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받을대상]","") %>') ) return false;
			}
			else if(target == "03"){	//server -> pc
				
				//if(isNullInput($('#send01 #remote_dir1'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
				if(isNullInput($('#recevie01 #send_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
				if(isNullInput($('#recevie01 #send_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
				//if(isNullInput($('#recevie00 #recevie_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받을대상]","") %>') ) return false;
				if(isNullInput($('#recevie01 #recevie_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받을대상]","") %>') ) return false;
				if(isNullInput($('#recevie01 #recevie_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받을대상]","") %>') ) return false;
			}
			
			if(target == "00" || target == "02"){	//pc->server, pc->pc
				
				var f = document.send00;
				
				//var target = $("select[name='target']").val();
				var title 			= $("#TITLE").val();
				var send_def_dir 	= "";
				var recevie_def_dir = "";
				
				if(target == "00"){
					var remote_dir = $("#recevie01").find("input[name='ser_dir']").val()+$("#recevie01").find("input[name='remote_dir2']").val();
					var recevie_cd = $("#recevie01").find("input[name='recevie_cd']").val();
					var recevie_ip = $("#recevie01").find("input[name='recevie_ip']").val();
					recevie_def_dir = $("#recevie01").find("input[name='ser_dir']").val();
					send_def_dir =  "/";
				}
				else if(target == "02"){
					var remote_dir = $("#recevie00").find("input[name='remote_dir2']").val();
					var recevie_cd = $("#recevie00").find("input[name='recevie_cd']").val();
					var recevie_ip = $("#recevie00").find("input[name='recevie_ip']").val();	
				}
				
				var file_seq = document.f_s.file_seq.value;
				if(file_seq != ""){
					f.file_seq.value = file_seq;
				}
				
				var file_cnt = 0;
				var vtot_max_file_size = 0;
				if($("#folder_check").is(":checked")){
					file_cnt = $("#files_folder")[0].files.length;
					for(var i=0;i<file_cnt;i++){
						var items = $("#files_folder")[0].files[i].size;
						if(parseInt(items) > parseInt(max_file_size)){
							++vmax_file_size;
						}
						vtot_max_file_size += parseInt(items);
					}
				}
				else{
					file_cnt = $("#files")[0].files.length;
					for(var i=0;i<file_cnt;i++){
						var items = $("#files")[0].files[i].size;
						if(parseInt(items) > parseInt(max_file_size)){
							++vmax_file_size;
						}
						vtot_max_file_size += parseInt(items);
					}
				}
				
				/*		
				if(vmax_file_size > 0){
					alert("전송할 단일 파일 용량이 기준값보다 초과 되었습니다.\n확인 후 다시 올려 주세요.\nMAX SIZE : " + max_file_size + "bytes  CURRENT SIZE : " + vtot_max_file_size);
					return;
				}
				*/
				
				if(vtot_max_file_size > parseInt(tot_max_file_size)){
					alert("전송할 전체 파일 용량이 기준값보다 초과 되었습니다.\n확인 후 다시 올려 주세요.\nMAX SIZE : " + max_file_size + " bytes  CURRENT SIZE : " + vtot_max_file_size + " bytes");
					return;
				}
				
				$("#send00").find("input[name='target']").val(target);
				$("#send00").find("input[name='title']").val(title);
				$("#send00").find("input[name='remote_dir2']").val(remote_dir);
				$("#send00").find("input[name='PROC']").val("INS");
				$("#send00").find("input[name='recevie_cd']").val(recevie_cd);
				$("#send00").find("input[name='recevie_ip']").val(recevie_ip);
				$("#send00").find("input[name='send_def_dir']").val(send_def_dir);
				$("#send00").find("input[name='recevie_def_dir']").val(recevie_def_dir);
				$("#send00").find("input[name='recevie_owner']").val(recevie_owner);
				$("#send00").find("input[name='file_permission']").val(ft_permission_re);

				if(recevie_nm_0 == null || recevie_nm_0 == '' || recevie_nm_0 == undefined){
					recevie_nm_0 = recevie_cd; 
				}
				
				if(recevie_cd != recevie_nm_0){
					alert("파일 전송은 한번에 하나의 서버로 전송 가능합니다.");
					return;
				} 

				// 전송 추가 후 그리드 내용 삭제
				for(var i=0;i<gridObj_5_aSelRow.length;i++) {
					delGridRow(gridObj_5, 0);
				}
								
				try{viewProgBar(true);}catch(e){}
				
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=c2002_p";
				f.submit();
				
				$("#send00").find("input[name='files']").val("");			//파일등록항목 클리어
				$("#send00").find("input[name='files_folder']").val("");	//파일등록항목 클리어

				if(target == "00"){
					clearGridSelected(gridObj_1);
				}
				
				f.files.select();
				document.selection.clear();
			}
			else if(target == "01" || target == "03"){		//server->server, server->pc
								
				if(vmax_file_cnt > parseInt(max_file_cnt)){
					alert("전송할 파일 개수가 기준갑보다 초과 되었습니다.\n확인 후 다시 올려 주세요.");
					return;
				}
				
				if(vmax_file_size > parseInt(max_file_size)){
					alert("전송할 단일 파일 용량이 기준값보다 초과 되었습니다.\n확인 후 다시 올려 주세요.");
					return;
				}
				
				if(vtot_max_file_size > parseInt(tot_max_file_size)){
					alert("전송할 전체 파일 용량이 기준값보다 초과 되었습니다.\n확인 후 다시 올려 주세요.");
					return;
				}
				
				var host 			= $("#recevie01").find("input[name='host']").val();
				var id 				= $("#recevie01").find("input[name='user_id']").val();
				var pwd 			= $("#recevie01").find("input[name='user_pwd']").val();
				var port 			= $("#recevie01").find("input[name='port']").val();
				var ser_trans_gb 	= $("#recevie01").find("input[name='ser_trans_gb']").val();
				var send_def_dir 	= "";
				var recevie_def_dir = "";
				var recevie_cd = "";
				
				$("#writeForm").find("input[name='host']").val(host);
				$("#writeForm").find("input[name='user_id']").val(id);
				$("#writeForm").find("input[name='user_pw']").val(pwd);
				$("#writeForm").find("input[name='port']").val(port);
				$("#writeForm").find("input[name='ser_trans_gb']").val(ser_trans_gb);
				$("#writeForm").find("input[name='recevie_owner']").val(recevie_owner);
								
				if(target == "01" || target == "03"){
					$("#writeForm").find("input[name='remote_dir1']").val($("#recevie01").find("input[name='ser_dir']").val()+$("#recevie01").find("input[name='remote_dir2']").val());
					$("#writeForm").find("input[name='send_ip']").val($("#send01").find("input[name='host']").val());
					$("#writeForm").find("input[name='send_cd']").val($("#send01").find("input[name='send_cd']").val());
					
					if(target == "03"){
						$("#writeForm").find("input[name='recevie_cd']").val($("#recevie00").find("input[name='recevie_cd']").val());
						$("#writeForm").find("input[name='recevie_ip']").val($("#recevie00").find("input[name='recevie_ip']").val());
						$("#writeForm").find("input[name='remote_dir2']").val("/");
						send_def_dir = $("#recevie01").find("input[name='remote_dir1']").val();
						recevie_cd =$("#writeForm").find("input[name='recevie_cd']").val();
					}else if(target == "01"){
						$("#writeForm").find("input[name='recevie_cd']").val($("#recevie01").find("input[name='recevie_cd']").val());
						$("#writeForm").find("input[name='recevie_ip']").val($("#recevie01").find("input[name='recevie_ip']").val());
						$("#writeForm").find("input[name='remote_dir2']").val($("#recevie01").find("input[name='ser_dir']").val()+$("#recevie01").find("input[name='remote_dir2']").val());
						send_def_dir = $("#send01").find("input[name='remote_dir1']").val();
						recevie_def_dir = $("#recevie01").find("input[name='ser_dir']").val();
						recevie_cd =$("#writeForm").find("input[name='recevie_cd']").val();
					}
				}
				//alert("remote_dir1:::"+$("#writeForm").find("input[name='remote_dir1']").val());
				$("#writeForm").find("input[name='file_name']").val(file_name); //vidtem 선택된 파일명 셋팅
				$("#writeForm").find("input[name='file_size']").val(file_size);
				$("#writeForm").find("input[name='dir_yn']").val(dir_yn);
				$("#writeForm").find("input[name='hashcode']").val(hashcode);
				$("#writeForm").find("input[name='target']").val($("#target").val());
				$("#writeForm").find("input[name='title']").val($("#TITLE").val());
				$("#writeForm").find("input[name='send_def_dir']").val(send_def_dir);
				$("#writeForm").find("input[name='recevie_def_dir']").val(recevie_def_dir);
				
				var isTrans = "N";
				
//				if(dir_cnt > 0){
//					if(tot_cnt > dir_cnt){
//						if(confirm("디렉토리 전송은 할수 없습니다.\n디렉토리를 제외한 파일을 전송하시겠습니까?")){
//							isTrans = "Y";	
//						}
//					}else{
//						alert("디렉토리 전송은 할수 없습니다.");
//						return;
//					}
//				}else{
//					isTrans = "Y";	
//				}

				if(dir_cnt > 1){
					alert("디렉토리는 2개 이상 전송은 할수 없습니다.");
					return;
				}
				isTrans = "Y";
				
				
				if(recevie_nm_0 == null || recevie_nm_0 == '' || recevie_nm_0 == undefined){
					recevie_nm_0 = recevie_cd; 
				}
				
				if(recevie_cd != recevie_nm_0){
					alert("파일 전송은 한번에 하나의 서버로 전송 가능합니다.");
					return;
				} 
				
				if("03" != target){
					if(confirm("파일 권한을 유지하시겠습니까?")){
						$("#writeForm").find("input[name='file_permission']").val(file_permission);
					}else{
						$("#writeForm").find("input[name='file_permission']").val(ft_permission_re);
					}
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
		
		/*//파일 용량 체크
		$("#files").change(function(){
			var file_cnt = this.files.length;
			for(var i=0;i<file_cnt;i++){
				alert(this.files[i].size);
			}
		});*/
		
		/*라인 전체 더블 클릭으로 폴더 이동*/
		if(target == '01' ||target == '03'){
			$('#'+gridObj_1.id).data('grid').onDblClick.subscribe(function (e, args) {
				e.preventDefault();
				var grid = $('#'+gridObj_1.id).data('grid');
				var cell = grid.getCellFromEvent(e);
				var aSelRow = $('#'+gridObj_1.id).data('grid').getSelectedRows();
	 			var dir_nm = getCellValue(gridObj_1,aSelRow[0],'FILE_NAME');
				var dir_yn = getCellValue(gridObj_1,aSelRow[0],'DIR_YN');
				if(dir_yn == "true" || dir_yn == "root"){
					
					move_directory(dir_nm, 'g1');
				}
			});	
		}
		
		if(target != '03'){
			$('#'+gridObj_2.id).data('grid').onDblClick.subscribe(function (e, args) {
				e.preventDefault();
				var grid = $('#'+gridObj_2.id).data('grid');
// 				var cell = grid.getCellFromEvent(e);
				var aSelRow = $('#'+gridObj_2.id).data('grid').getSelectedRows();
	 			var dir_nm = getCellValue(gridObj_2,aSelRow[0],'FILE_NAME');
				var dir_yn = getCellValue(gridObj_2,aSelRow[0],'DIR_YN');
				if(dir_yn == "true" || dir_yn == "root"){
					move_directory(dir_nm, 'g2');
				}
			});	
		}
			
		/*라인 전체 더블 클릭으로 폴더 이동*/
		
		
		$("#popServer1").button().unbind("click").click(function(){
			popServerList("1");
			//getUserServerList("1");
		});
		$("#popServer2").button().unbind("click").click(function(){
			popServerList("2");
			//getUserServerList("2");
		});
		
		/*
		$('#btn_search').button().unbind("click").click(function(){
			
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
		});
		*/
		
		//결재요청
		$("#btn_approval").button().unbind("click").click(function(){
			
			console.log("<<<<<<< attachSerTransfer : 결재요청 >>>>>>>");
			
			var tot_cnt = $("#approvalForm").find("input[name='TOT_CNT']").val();
			if(tot_cnt > 0){
				if(confirm("결재요청을 하시겠습니까?\n결재요청을 하면 파일내용을 수정하실 수 없습니다.")){
					try{viewProgBar(true);}catch(e){}
					
					//$("#btn_write").hide();		//파일추가 버튼
					//$("#btn_approval").hide();
					//$("#btn_alldel").hide();
					//var target = $("select[name='target']").val();
					var target = $("#target").val();
					
					//$("#approvalForm").find("input[name='FILE_SEQ']").val();
					$("#approvalForm").find("input[name='TRANS_GB']").val(target);
					$("#approvalForm").find("input[name='PROC']").val("TRANS_UPDATE"); // vidtem test
					$("#approvalForm").attr("target", prcFrameId);
					$("#approvalForm").attr("action", "<%=sContextPath %>/works.do?c=c2003_p");
					$("#approvalForm").submit();
				}
			}else{
				alert("요청하실 파일을 추가해 주세요.");
				return;
			}
		});
		
		//예약전송설정
		/*$("#btn_reserve").button().unbind("click").click(function(){
			if($("#btn_write").is(":hidden")){
				alert("결재진행 또는 완료처리 된 내용은 삭제하실 수 없습니다.");
				return;
			}else{
				popSchd();
			}
		});*/
		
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
		
		// PC 그리드 영역만 gridObj_5 존재
		if(target == "00") {
			$('#'+gridObj_5.id).data('grid').onContextMenu.subscribe(function (e) {
				e.preventDefault();
				
				var grid = $('#'+gridObj_5.id).data('grid');
				var cell = grid.getCellFromEvent(e);
				var gridArray = [];
				
				var aSelRow = new Array;
				aSelRow = $('#'+gridObj_5.id).data('grid').getSelectedRows();
				
				if( aSelRow.length>0){
					
					$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
						for(var i=0; i<aSelRow.length; i++){
							var grid_idx = getCellValue(gridObj_5, aSelRow[i], 'grid_idx');
							
							gridArray.push(grid_idx);
							
						}
						gridDelete(gridArray);
					});
					
				}else{
					$('#contextMenu_01_02').addClass('ui-state-disabled').unbind('click');
				}
				
				$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
			});
			
			$('#'+gridObj_2.id).data('grid').onContextMenu.subscribe(function (e) {
				e.preventDefault();
				
				var grid = $('#'+gridObj_2.id).data('grid');
				var cell = grid.getCellFromEvent(e);
				var gridArray = [];
				var file_type = getCellValue(gridObj_2,cell.row,'FILE_TYPE');
				var file_name = getCellValue(gridObj_2,cell.row,'FILE_NAME');

				var aSelRow = new Array;
				aSelRow = $('#'+gridObj_2.id).data('grid').getSelectedRows();
				
				if( aSelRow.length>0){
					if(file_type == "디렉토리"){
						$('#contextMenu_02_01,#contextMenu_02_02,#contextMenu_02_03,#contextMenu_02_04,#contextMenu_02_06,#contextMenu_02_07,#contextMenu_02_09,#contextMenu_03_01').addClass('ui-state-disabled').unbind('click');
						
						$('#contextMenu_02_05').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_rename(target, gridObj_2, aSelRow, file_name, file_type);
						});
						$('#contextMenu_02_08').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_remove(target, gridObj_2, aSelRow);
						});
					}else{
						$('#contextMenu_02_01').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_chown(target, gridObj_2, aSelRow);
						});
						$('#contextMenu_02_02').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_chmod(target, gridObj_2, aSelRow);
						});
						$('#contextMenu_02_03').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_fileView(target, gridObj_2, aSelRow);
						});
						$('#contextMenu_02_04').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_fileView_tail(target, gridObj_2, aSelRow);
						});
						$('#contextMenu_02_05').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_rename(target, gridObj_2, aSelRow, file_name, file_type);
						});
						$('#contextMenu_02_06').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_copy(target, gridObj_2, aSelRow, file_name);
						});
						$('#contextMenu_02_07').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_nullCopy(target, gridObj_2, aSelRow, file_name);
						});
						$('#contextMenu_02_08').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_remove(target, gridObj_2, aSelRow);
						});
						$('#contextMenu_02_09').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_approval(target, gridObj_2, aSelRow, file_name);
						});
						$('#contextMenu_03_01').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_fileView_log(target, gridObj_2, aSelRow);
						});
					}
				}else{
					$('#contextMenu_02_01,#contextMenu_02_02,#contextMenu_02_03,#contextMenu_02_04,#contextMenu_02_05,#contextMenu_02_09,#contextMenu_03_01').addClass('ui-state-disabled').unbind('click');
				}
				
				$( "#ly_ContextMenu_02" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
			});
		}
		
		if(target == "01") {
			
			$('#'+gridObj_1.id).data('grid').onContextMenu.subscribe(function (e) {
				e.preventDefault();
				
				var grid = $('#'+gridObj_1.id).data('grid');
				var cell = grid.getCellFromEvent(e);
				var gridArray = [];
				var file_type = getCellValue(gridObj_1,cell.row,'FILE_TYPE');
				var file_name = getCellValue(gridObj_1,cell.row,'FILE_NAME');
				
				var aSelRow = new Array;
				aSelRow = $('#'+gridObj_1.id).data('grid').getSelectedRows();
				
				if( aSelRow.length>0){
					if(file_type == "디렉토리"){
						$('#contextMenu_02_01,#contextMenu_02_02,#contextMenu_02_03,#contextMenu_02_04,#contextMenu_02_05,#contextMenu_02_06,#contextMenu_02_07,#contextMenu_02_09,#contextMenu_03_01').addClass('ui-state-disabled').unbind('click');
						
						$('#contextMenu_02_08').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_remove(target, gridObj_1, aSelRow);
						});
					}else{
						//source 서버 소유자 권한 메뉴 비활성화 start
						$('#contextMenu_02_01,#contextMenu_02_02,#contextMenu_02_05').addClass('ui-state-disabled').unbind('click');
						/* $('#contextMenu_02_01').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_chown(target, gridObj_1, aSelRow);
						});
						$('#contextMenu_02_02').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_chmod(target, gridObj_1, aSelRow);
						}); */
						//source 서버 소유자 권한 메뉴 비활성화 end (2021.10.25 이기준)
						$('#contextMenu_02_03').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_fileView(target, gridObj_1, aSelRow);
						});
						$('#contextMenu_02_04').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_fileView_tail(target, gridObj_1, aSelRow);
						});
// 						$('#contextMenu_02_05').removeClass('ui-state-disabled').unbind('click').click(function(){
// 							fn_rename(target, gridObj_1, aSelRow);
// 						});
						$('#contextMenu_02_06').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_copy(target, gridObj_1, aSelRow, file_name);
						});
						$('#contextMenu_02_07').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_nullCopy(target, gridObj_2, aSelRow, file_name);
						});
						$('#contextMenu_02_08').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_remove(target, gridObj_1, aSelRow);
						});
						$('#contextMenu_02_09').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_approval(target, gridObj_2, aSelRow, file_name);
						});
						$('#contextMenu_03_01').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_fileView_log(target, gridObj_2, aSelRow);
						});
					}
				}else{
					$('#contextMenu_02_01,#contextMenu_02_02,#contextMenu_02_03,#contextMenu_02_04,#contextMenu_02_05,#contextMenu_02_09,#contextMenu_03_01').addClass('ui-state-disabled').unbind('click');
				}
				
				$( "#ly_ContextMenu_02" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
			});
			
			$('#'+gridObj_2.id).data('grid').onContextMenu.subscribe(function (e) {
				e.preventDefault();
				
				var grid = $('#'+gridObj_2.id).data('grid');
				var cell = grid.getCellFromEvent(e);
				var gridArray = [];
				var file_type = getCellValue(gridObj_2,cell.row,'FILE_TYPE');
				var file_name = getCellValue(gridObj_2,cell.row,'FILE_NAME');
				
				var aSelRow = new Array;
				aSelRow = $('#'+gridObj_2.id).data('grid').getSelectedRows();
				
				if( aSelRow.length>0){
					if(file_type == "디렉토리"){
						$('#contextMenu_02_01,#contextMenu_02_02,#contextMenu_02_03,#contextMenu_02_04,#contextMenu_02_06,#contextMenu_02_07,#contextMenu_02_09,#contextMenu_03_01').addClass('ui-state-disabled').unbind('click');
						
						$('#contextMenu_02_05').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_rename(target, gridObj_2, aSelRow, file_name, file_type);
						});
						$('#contextMenu_02_08').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_remove(target, gridObj_2, aSelRow);
						});
					}else{
						$('#contextMenu_02_01').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_chown(target, gridObj_2, aSelRow);
						});
						$('#contextMenu_02_02').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_chmod(target, gridObj_2, aSelRow);
						});
						$('#contextMenu_02_03').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_fileView(target, gridObj_2, aSelRow);
						});
						$('#contextMenu_02_04').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_fileView_tail(target, gridObj_2, aSelRow);
						});
						$('#contextMenu_02_05').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_rename(target, gridObj_2, aSelRow, file_name, file_type);
						});
						$('#contextMenu_02_06').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_copy(target, gridObj_2, aSelRow, file_name);
						});
						$('#contextMenu_02_07').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_nullCopy(target, gridObj_2, aSelRow, file_name);
						});
						$('#contextMenu_02_08').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_remove(target, gridObj_2, aSelRow);
						});
						$('#contextMenu_02_09').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_approval(target, gridObj_2, aSelRow, file_name);
						});
						$('#contextMenu_03_01').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_fileView_log(target, gridObj_2, aSelRow);
						});
					}
				}else{
					$('#contextMenu_02_01,#contextMenu_02_02,#contextMenu_02_03,#contextMenu_02_04,#contextMenu_02_05,#contextMenu_02_09,#contextMenu_03_01').addClass('ui-state-disabled').unbind('click');
				}
				
				$( "#ly_ContextMenu_02" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
			});
		}
		
		if(target == "03") {
			
			$('#'+gridObj_1.id).data('grid').onContextMenu.subscribe(function (e) {
				e.preventDefault();
				
				var grid = $('#'+gridObj_1.id).data('grid');
				var cell = grid.getCellFromEvent(e);
				var gridArray = [];
				var file_type = getCellValue(gridObj_1,cell.row,'FILE_TYPE');
				var file_name = getCellValue(gridObj_1,cell.row,'FILE_NAME');

				var aSelRow = new Array;
				aSelRow = $('#'+gridObj_1.id).data('grid').getSelectedRows();
				
				if( aSelRow.length>0){
					if(file_type == "디렉토리"){
						$('#contextMenu_02_01,#contextMenu_02_02,#contextMenu_02_03,#contextMenu_02_04,#contextMenu_02_05,#contextMenu_02_06,#contextMenu_02_07,#contextMenu_02_09').addClass('ui-state-disabled').unbind('click');
						
						$('#contextMenu_02_08').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_remove(target, gridObj_1, aSelRow);
						});
					}else{
						//source 서버 소유자 권한 메뉴 비활성화 start
						$('#contextMenu_02_01,#contextMenu_02_02,#contextMenu_02_05').addClass('ui-state-disabled').unbind('click');
						/* $('#contextMenu_02_01').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_chown(target, gridObj_1, aSelRow);
						});
						$('#contextMenu_02_02').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_chmod(target, gridObj_1, aSelRow);
						}); */
						//source 서버 소유자 권한 메뉴 비활성화 end (2021.10.25 이기준)
						$('#contextMenu_02_03').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_fileView(target, gridObj_1, aSelRow);
						});
						$('#contextMenu_02_04').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_fileView_tail(target, gridObj_1, aSelRow);
						});
// 						$('#contextMenu_02_05').removeClass('ui-state-disabled').unbind('click').click(function(){
// 							fn_rename(target, gridObj_1, aSelRow);
// 						});
						$('#contextMenu_02_06').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_copy(target, gridObj_1, aSelRow, file_name);
						});
						$('#contextMenu_02_07').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_nullCopy(target, gridObj_2, aSelRow, file_name);
						});
						$('#contextMenu_02_08').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_remove(target, gridObj_1, aSelRow);
						});
						$('#contextMenu_02_09').removeClass('ui-state-disabled').unbind('click').click(function(){
							fn_approval(target, gridObj_2, aSelRow, file_name);
						});
					}
				}else{
					$('#contextMenu_02_01,#contextMenu_02_02,#contextMenu_02_03,#contextMenu_02_04,#contextMenu_02_05,#contextMenu_02_09').addClass('ui-state-disabled').unbind('click');
				}
				
				$( "#ly_ContextMenu_02" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
			});
		}
		
		console.log("<<<<<<<<<<< attachSerTransfer : ready end >>>>>>>>>>>");
	});
	//vidtem end document ready function
	
	//vidtem 원격서버 ftp 파일리스트를 grid 적재
	function getRemoteFileList(location, cd, fileSearch) {
		
		console.log("<<<<<<< attachSerTransfer : getRemoteFileList >>>>>>>");
	
		if(cd == "g1"){
			clearGridSelected(gridObj_1);
		}
		else if(cd == "g2"){
			clearGridSelected(gridObj_2);
		}
		
		/*
		if ( location == "" ) {
			
			if ( $("#send01").find("input[name='remote_dir1']").val() == "" ) {
					
				if ( $("#send01").find("input[name='ser_os']").val() == "WINDOWS" ) {
					
					$("#send01").find("input[name='remote_dir1']").val("C:\\");
					location = "C:\\";
				} else {
				
					$("#send01").find("input[name='remote_dir1']").val("/");
					location = "/";
				}
			}
			
			if ( $("#recevie01").find("input[name='remote_dir2']").val() == "" ) {
				
				if ( $("#recevie01").find("input[name='ser_os']").val() == "WINDOWS" ) {
					$("#recevie01").find("input[name='remote_dir2']").val("C:\\");
					location = "C:\\";
				} else {
					$("#recevie01").find("input[name='remote_dir2']").val("/");
					location = "/";
				}
			}
		}
		*/
		
		
		if (cd == "g1") {
			
			var remote_dir 	= $("#send01").find("input[name='remote_dir1']").val();
			var ser_os 		= $("#send01").find("input[name='ser_os']").val();
			var ser_nm 		= $("#send01").find("input[name='ser_nm_ori']").val();

			if ( $("#send01").find("input[name='ser_os']").val() == "WINDOWS" ) {
				remote_dir		= replaceAll(remote_dir,"/", "\\");
				remote_dir	 	= replaceAll(remote_dir,"\\\\", "\\");
				$("#send01").find("input[name='remote_dir1']").val(remote_dir);
			} else {
				remote_dir	 	= replaceAll(remote_dir,"//", "/");
				$("#send01").find("input[name='remote_dir1']").val(remote_dir);
			}
			
			if ( location == "" ) {
				
				if ( $("#send01").find("input[name='remote_dir1']").val() == "" ) {
						
					if ( $("#send01").find("input[name='ser_os']").val() == "WINDOWS" ) {
						
						$("#send01").find("input[name='remote_dir1']").val("D:\\");
						location = "D:\\";
					} else {
					
						$("#send01").find("input[name='remote_dir1']").val("/");
						location = "/";
					}
				}
			}			
			
		} else if (cd == "g2") {
			
			var remote_dir 	= $("#recevie01").find("input[name='remote_dir2']").val();
			var ser_os 		= $("#recevie01").find("input[name='ser_os']").val();
			var ser_nm 		= $("#recevie01").find("input[name='ser_nm_ori']").val();

			if ( $("#recevie01").find("input[name='ser_os']").val() == "WINDOWS" ) {
				remote_dir 		= replaceAll(remote_dir,"/", "\\");
				remote_dir	 	= replaceAll(remote_dir,"\\\\", "\\");
				$("#recevie01").find("input[name='remote_dir2']").val(remote_dir);
			} else {
				remote_dir	 	= replaceAll(remote_dir,"//", "/");
				$("#recevie01").find("input[name='remote_dir2']").val(remote_dir);
			}
			
			if ( location == "" ) {
				
				if ( $("#recevie01").find("input[name='remote_dir2']").val() == "" ) {
					
					if ( $("#recevie01").find("input[name='ser_os']").val() == "WINDOWS" ) {
						$("#recevie01").find("input[name='remote_dir2']").val("D:\\");
						location = "D:\\";
					} else {
						$("#recevie01").find("input[name='remote_dir2']").val("/");
						location = "/";
					}
				}
			}
		}
		
		try{viewProgBar(true);}catch(e){}
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=remoteFileList&ser_os='+ser_os+'&ser_nm='+ser_nm+'&location='+encodeURIComponent(location);
	
		var xhr = new XHRHandler( url, f_s
				,function(){
					var xmlDoc = this.req.responseXML;
					
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
						alert('접속에러');
						return false;
					}
					
					if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
						//goCommonError('<%=sContextPath %>','_self',$(xmlDoc).find('msg_code').text());
						//return false;
						alert("원격서버에 접근할 수 없습니다.\n접속 정보를 확인해 주세요.");
						try{viewProgBar(false);}catch(e){}
					}
					$(xmlDoc).find('doc').each(function(){
						
						var items = $(this).find('items');
						
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
							alert("원격서버에 접근할 수 없습니다.\n관리자에게 문의해 주세요.");
						}
						else{
							
							items.find('item').each(function(i){
							
								var file_name 			= $(this).find("FILE_NAME").text();
								var file_size 			= $(this).find("FILE_SIZE").text();
								var file_type 			= $(this).find("FILE_TYPE").text();
								var file_last_access 	= $(this).find("FILE_LAST_ACCESS").text();
								var file_permission 	= $(this).find("FILE_PERMISSION").text();
								var file_owner 			= $(this).find("FILE_OWNER").text();
								var file_group 			= $(this).find("FILE_GROUP").text();
								var dir_yn 				= $(this).find("DIR_YN").text();
								var hashcode 			= $(this).find("FILE_HASH_CODE").text();
								var agent_home_dir 		= $(this).find("AGENT_HOME_DIR").text();
								var chkbox 				= "";
								if(file_size == ""){
									var file_size_kb 	= " ";								
								}else{
									var file_size_kb	= Math.ceil((parseInt(file_size))/1024);
								}
								/* Math.round(Inter.parseInt(file_siz)/1024); */
								
								if ( cd == "g1" ) {
									$("#send01").find("input[name='ser_dir']").val(agent_home_dir);									
								} else if ( cd == "g2" ) {
									$("#recevie01").find("input[name='ser_dir']").val(agent_home_dir);
								}
							
								if(file_type == "regular"){
									file_name = "<img src='<%=sContextPath %>/imgs/treeview/file.gif'/>"+file_name;
									file_type = "파일";
								}
								else if(file_type == "directory"){
									file_name = "<img src='<%=sContextPath %>/imgs/treeview/folder.gif'/>"+file_name;
									file_type = "디렉토리";
									//file_size = "";
								}

								if((fileSearch == "")||(i == "0")){
									rowsObj.push({'grid_idx':i+1
										//,'CHK':chkbox
										,'FILE_NAME':file_name
										,'FILE_SIZE':file_size_kb
										,'FILE_TYPE':file_type
										,'FILE_LAST_ACCESS':file_last_access
										,'FILE_PERMISSION':file_permission
										,'FILE_OWNER':file_owner
										,'FILE_HASH_CODE':hashcode
										,'DIR_YN':dir_yn
									});
								}else{
									if((file_type == "디렉토리") && (file_name.substring(38).indexOf(fileSearch) > -1)){
										rowsObj.push({'grid_idx':i+1
											//,'CHK':chkbox
											,'FILE_NAME':file_name
											,'FILE_SIZE':file_size_kb
											,'FILE_TYPE':file_type
											,'FILE_LAST_ACCESS':file_last_access
											,'FILE_PERMISSION':file_permission
											,'FILE_OWNER':file_owner
											,'FILE_HASH_CODE':hashcode
											,'DIR_YN':dir_yn
										});
									}else if((file_type == "파일") && (file_name.substring(36).indexOf(fileSearch) > -1)){
										rowsObj.push({'grid_idx':i+1
											//,'CHK':chkbox
											,'FILE_NAME':file_name
											,'FILE_SIZE':file_size_kb
											,'FILE_TYPE':file_type
											,'FILE_LAST_ACCESS':file_last_access
											,'FILE_PERMISSION':file_permission
											,'FILE_OWNER':file_owner
											,'FILE_HASH_CODE':hashcode
											,'DIR_YN':dir_yn
										});
									}
								}
								
							});
						}
						
						//vidtem => g1: 왼쪽그리드, g2:오른쪽그리드
						if(cd == "g1"){
							$('#contextMenu_02_01').hide();
							$('#contextMenu_02_02').hide();
							$('#contextMenu_02_05').hide();
							if($("#send01 #ser_os").val() == "WINDOWS"){
								$('#contextMenu_02_06').hide();
								$('#contextMenu_02_07').hide();
								$('#contextMenu_02_08').hide();
							}else{
								$('#contextMenu_02_06').show();
								$('#contextMenu_02_07').show();
								$('#contextMenu_02_08').show();
							}
							gridObj_1.rows = rowsObj;
							setGridRows(gridObj_1);
						}else if(cd == "g2"){
							if($("#recevie01 #ser_os").val() == "WINDOWS"){
								$('#contextMenu_02_01').hide();
								$('#contextMenu_02_02').hide();
								$('#contextMenu_02_05').hide();
								$('#contextMenu_02_06').hide();
								$('#contextMenu_02_07').hide();
								$('#contextMenu_02_08').hide();
							}else{
								$('#contextMenu_02_01').show();
								$('#contextMenu_02_02').show();
								$('#contextMenu_02_05').show();
								$('#contextMenu_02_06').show();
								$('#contextMenu_02_07').show();
								$('#contextMenu_02_08').show();
							}
							gridObj_2.rows = rowsObj;
							setGridRows(gridObj_2);
						}
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function move_directory(location, cd) {
		
		console.log("<<<<<<< attachSerTransfer : move_directory >>>>>>>");
		
		var remote_dir 	= "";
		var split_gubun = "";
		var ser_os		= "";
		
		if(cd == "g1"){
			remote_dir 	= $("#send01").find("input[name='remote_dir1']").val();
			ser_os		= $("#send01").find("input[name='ser_os']").val();
			
			if ( $("#send01").find("input[name='ser_os']").val() == "WINDOWS" ) {
				split_gubun = "\\";
			} else {
				split_gubun = "/";
			}
			
		}else if(cd == "g2"){
			
			remote_dir 	= $("#recevie01").find("input[name='remote_dir2']").val();
			ser_os		= $("#recevie01").find("input[name='ser_os']").val();
			
			if ( $("#recevie01").find("input[name='ser_os']").val() == "WINDOWS" ) {
				split_gubun = "\\";
			} else {
				split_gubun = "/";
			}
		}
		
		
		
		/* if (cd == "g1") {
			if ( $("#send01").find("input[name='ser_os']").val() == "WINDOWS" ) {
				var remote_dir 	= $("#send01").find("input[name='remote_dir1']").val().replaceAll("/", "\\");
				remote_dir	 	= remote_dir.replaceAll("\\\\", "\\");
				$("#send01").find("input[name='remote_dir1']").val(remote_dir);
			}
		} else if (cd == "g2") {
			if ( $("#recevie01").find("input[name='ser_os']").val() == "WINDOWS" ) {
				var remote_dir 	= $("#recevie01").find("input[name='remote_dir2']").val().replaceAll("/", "\\");
				remote_dir	 	= remote_dir.replaceAll("\\\\", "\\");
				$("#recevie01").find("input[name='remote_dir2']").val(remote_dir);
			}
		} */
		
		
		
		if(location == ".."){
			var arr = remote_dir.split(split_gubun);
			var len = arr.length-1;
			var dir = "";
			for(var i=0;i<len;i++){
				if(i==0){
				
					if ( ser_os == "WINDOWS" ) {
						dir = dir + arr[i] + split_gubun;
					} else {
						dir = dir + arr[i];
					}
					
				}else{
					dir = dir + split_gubun + arr[i];
				}
			}
			remote_dir = dir;
		}else{
			
			if ( remote_dir == "/" ) {
				remote_dir = "";
			}
			
			remote_dir = remote_dir + "/" +location;
		}
		
		if(cd == "g1"){
			formSet("g1");
			$("#send01").find("input[name='remote_dir1']").val(remote_dir);
		}else if(cd == "g2"){
			formSet("g2");
			$("#recevie01").find("input[name='remote_dir2']").val(remote_dir);
		}
		getRemoteFileList(remote_dir, cd,'');
	}
	
	function formSet(cd){
		console.log("<<<<<<< attachSerTransfer : formSet >>>>>>>");
		if(cd == "g1"){
			var host = $("#send01").find("input[name='host']").val();
			var id = $("#send01").find("input[name='user_id']").val();
			var pwd = $("#send01").find("input[name='user_pwd']").val();
			var port = $("#send01").find("input[name='port']").val();
			var ser_dir = $("#send01").find("input[name='ser_dir']").val();
			var ser_trans_gb = $("#send01").find("input[name='ser_trans_gb']").val();
			var ser_nm = $("#send01").find("input[name='ser_nm']").val();
			
			$("#f_s").find("input[name='host']").val(host);
			$("#f_s").find("input[name='user_id']").val(id);
			$("#f_s").find("input[name='user_pw']").val(pwd);
			$("#f_s").find("input[name='port']").val(port);
			$("#f_s").find("input[name='ser_dir']").val(ser_dir);
			$("#f_s").find("input[name='ser_trans_gb']").val(ser_trans_gb);
			$("#f_s").find("input[name='ser_nm']").val(ser_nm);
		}else if(cd == "g2"){
			var host = $("#recevie01").find("input[name='host']").val();
			var id = $("#recevie01").find("input[name='user_id']").val();
			var pwd = $("#recevie01").find("input[name='user_pwd']").val();
			var port = $("#recevie01").find("input[name='port']").val();
			var ser_dir = $("#recevie01").find("input[name='ser_dir']").val();
			var ser_trans_gb = $("#recevie01").find("input[name='ser_trans_gb']").val();
			var ser_os = $("#recevie01").find("input[name='ser_os']").val();
			var ser_nm = $("#recevie01").find("input[name='ser_nm']").val();
			$("#f_s").find("input[name='ser_nm']").val(ser_nm);
			
			$("#f_s").find("input[name='host']").val(host);
			$("#f_s").find("input[name='user_id']").val(id);
			$("#f_s").find("input[name='user_pw']").val(pwd);
			$("#f_s").find("input[name='port']").val(port);
			$("#f_s").find("input[name='ser_dir']").val(ser_dir);
			$("#f_s").find("input[name='ser_trans_gb']").val(ser_trans_gb);
			$("#f_s").find("input[name='ser_os']").val(ser_os);
		}
	}
	
	function formReset(){
		console.log("<<<<<<< attachSerTransfer : formReset >>>>>>>");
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
		console.log("<<<<<<< attachSerTransfer : popServerList >>>>>>>");
		var sHtml="<div id='dl_tmp' style='overflow:hidden;display:none;padding:0;'>";
		sHtml+="<form id='formpop' name='formpop' method='post' onsubmit='return false;'>";
		sHtml+="<table style='width:100%;height:500px;;border:none;'>";
		sHtml+="<tr><td style='text-align:right'>";
		sHtml+="서버명 : <input type='text' id='s_value' name='s_value' style='width:150px;' value='' class='ime_disabled' onKeyUp='JavaScript:getUserServerList("+cd+", this.value);' />";
		sHtml+="</td></tr>";
		sHtml+="<tr><td style='vertical-align:top;height:100%;width:600px;'>";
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
		
		dlPop01('dl_tmp', "사용자서버내역", 550, 510, false);
		
		var gridObj = {
			id : "g_tmp"
			,colModel:[
				
				{formatter:gridCellNoneFormatter,field:'SER_NM',id:'SER_NM',name:'서버명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}				
				,{formatter:gridCellNoneFormatter,field:'SER_IP',id:'SER_IP',name:'아이피',width:100,minWidth:0,headerCssClass:'cellCenter',cssClass:'cellLeft'}				
				,{formatter:gridCellNoneFormatter,field:'SER_USER_ID',id:'SER_USER_ID',name:'계정명',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				,{formatter:gridCellNoneFormatter,field:'SER_OS',id:'SER_OS',name:'OS',width:70,minWidth:0,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				//,{formatter:gridCellNoneFormatter,field:'SER_DIR',id:'SER_DIR',name:'기본경로',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				//,{formatter:gridCellNoneFormatter,field:'SER_TRANS_GB',id:'user_nm',name:'구분',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'CHOICE',id:'CHOICE',name:'선택',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				
		   		,{formatter:gridCellNoneFormatter,field:'SER_SEQ',id:'SER_SEQ',name:'SER_SEQ',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'SER_USER_PW',id:'SER_USER_PW',name:'SER_USER_PW',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}		   		
		   		,{formatter:gridCellNoneFormatter,field:'SER_GB',id:'SER_GB',name:'SER_GB',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'SER_PORT',id:'SER_PORT',name:'포트',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
		};
		
		viewGrid_1(gridObj,'ly_'+gridObj.id);
		
		getUserServerList(cd, $("#formpop").find("input[name='s_value']").val());
		
	}
	
	function getUserServerList(cd, ser_nm) {
		arr_owners = new Array();
		console.log("<<<<<<< attachSerTransfer : getUserServerList >>>>>>>");
		
		try{viewProgBar(true);}catch(e){}
		
		$('#ly_total_cnt2').html('');
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userMapServerList2&s_combo=c_cd&s_value='+ser_nm+'&user_cd=<%=!s_user_gb.equals("99") ? s_user_cd : ""%>';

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
								
								var user_cd		= $(this).find('user_cd').text();
								var c_cd 		= $(this).find('c_cd').text();
								var c_nm 		= $(this).find('c_nm').text();
								var c_etc_1 	= $(this).find('c_etc_1').text();
								var c_etc_2 	= $(this).find('c_etc_2').text();
								var c_etc_3 	= $(this).find('c_etc_3').text();
								var c_etc_4 	= $(this).find('c_etc_4').text();
								var c_etc_5 	= $(this).find('c_etc_5').text();
								var c_etc_6 	= $(this).find('c_etc_6').text();
								var c_etc_7 	= $(this).find('c_etc_7').text();
								var agt_port_ft	= $(this).find('agt_port_ft').text();
								var agt_home	= $(this).find('agt_home').text();
								
								var ser_seq 		= c_cd;
								var ser_nm 			= c_cd;
								var ser_ip 			= c_etc_1;
								//var ser_dir 		= '/root';
								var ser_port 		= c_etc_2;
								var ser_user_id 	= c_etc_3;
								var ser_os 			= c_etc_4;
								
								if(ser_ip_select == c_etc_1){
									if (arr_owners.indexOf() === -1) arr_owners.push(c_etc_3);
								}
								
								var ser_user_pw 	= '';
								var ser_trans_gb 	= '';
								//var ser_gb 			= '';
								
								//ser_ip = '192.168.10.85';
								//agt_port_ft = '10001';
								
								rowsObj.push({'grid_idx':i+1
									,'SER_NM':ser_nm
									,'SER_IP':ser_ip
									//,'SER_DIR':ser_dir
									,'SER_USER_ID':ser_user_id
									,'SER_TRANS_GB':ser_trans_gb
									,'SER_USER_PW':ser_user_pw
									,'SER_SEQ':ser_seq
									,'SER_PORT':agt_port_ft
									,'SER_OS':ser_os
									//,'CHOICE':"<div><a href=\"javascript:goSelect('"+cd+"','"+ser_ip+"','"+ser_user_id+"','"+ser_user_pw+"','"+agt_port_ft+"','"+ser_seq+"','"+ser_nm+"','"+ser_dir+"','"+ser_gb+"');\"><font color='red'>[선택]</font></a></div>"
									,'CHOICE':"<div><a href=\"javascript:goSelect('"+cd+"','"+ser_ip+"','"+ser_user_id+"','"+ser_user_pw+"','"+agt_port_ft+"','"+ser_seq+"','"+ser_nm+"','"+ser_os+"','"+agt_home+"');\"><font color='red'>[선택]</font></a></div>"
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
	
	/*
	function goSelect(cd,ip,id,pw,port,seq,name,dir,ser_gb){
		console.log("<<<<<<< attachSerTransfer : goSelect >>>>>>>");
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
	*/
	function goSelect(cd, ip, id, pw, port, seq, name, os, agt_home) {
		
		console.log("<<<<<<< attachSerTransfer : goSelect >>>>>>>");
		
		//alert(cd+"-"+ip+"-"+id+"-"+pw+"-"+port+"-"+seq+"-"+name);
		
		if(cd == "1"){
			$("#send01").find("input[name='host']").val(ip);
			$("#send01").find("input[name='user_id']").val(id);
			$("#send01").find("input[name='user_pwd']").val(pw);
			$("#send01").find("input[name='port']").val(port);
			$("#send01").find("input[name='send_cd']").val(seq);
			$("#send01").find("input[name='send_ip']").val(ip);
			$("#send01").find("input[name='ser_nm']").val(name + " (" + id + ")");
			$("#send01").find("input[name='ser_os']").val(os);
			$("#send01").find("input[name='ser_nm_ori']").val(name);
			//$("#send01").find("input[name='ser_dir']").val("/");
			//$("#send01").find("input[name='ser_trans_gb']").val(ser_gb);
			
			ser_ip_select = ip;
			getUserServerList("fn_chown"," ");
			
			dlClose('dl_tmp');
			
			// 사용자서버내역에서 선택 시 서버접속 바로 실행
			$('#btn_connect1').click();
			
		}else if(cd == "2"){
			$("#recevie01").find("input[name='host']").val(ip);
			$("#recevie01").find("input[name='user_id']").val(id);
			$("#recevie01").find("input[name='user_pwd']").val(pw);
			$("#recevie01").find("input[name='port']").val(port);
			$("#recevie01").find("input[name='recevie_cd']").val(seq);
			$("#recevie01").find("input[name='recevie_ip']").val(ip);
			$("#recevie01").find("input[name='ser_nm']").val(name + " (" + id + ")");
			$("#recevie01").find("input[name='ser_os']").val(os);
			$("#recevie01").find("input[name='ser_nm_ori']").val(name);
			$("#recevie01").find("input[name='send_cd']").val(seq);
			$("#recevie01").find("input[name='send_ip']").val(ip);
			$("#recevie01").find("input[name='agt_home']").val(agt_home);
			
			//$("#recevie01").find("input[name='ser_dir']").val(".");
			//$("#recevie01").find("input[name='ser_trans_gb']").val(ser_gb);
			
			ser_ip_select = ip;
			getUserServerList("fn_chown"," ");
			
			dlClose('dl_tmp');
			
			// 사용자서버내역에서 선택 시 서버접속 바로 실행
			$('#btn_connect2').click();
			
		}
	}
	
	//전송파일내역
	function getAttachList(seq){
		console.log("<<<<<<< attachSerTransfer : getAttachList >>>>>>>");
		//try{viewProgBar(true);}catch(e){}
		
		$('#ly_total_cnt').html('');
		if(seq != ""){
			$("#writeForm").find("input[name='file_seq']").val(seq);
			$("#approvalForm").find("input[name='FILE_SEQ']").val(seq);
		}

		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=attachFileList&FILE_SEQ='+seq;
		console.log(url);
	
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
								var recevie_owner = $(this).find("RECEVIE_OWNER").text();
								var file_permission = $(this).find("FILE_PERMISSION").text();
								
								if(file_size == ""){
									var file_size_kb 	= " ";								
								}else{
									var file_size_kb	= Math.ceil((parseInt(file_size))/1024);
								}
								
								rowsObj.push({'grid_idx':i+1
									,'FILE_SORT':file_sort
									,'FILE_NM':file_nm
									,'FILE_SIZE':file_size_kb
									,'FILE_DIR':file_dir
									,'TITLE':title
									,'RECEVIE_NM':recevie_nm
									,'FILE_SEQ':seq
									,'RECEVIE_OWNER':recevie_owner
									,'FILE_PERMISSION':file_permission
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
		
		getApproval();
	}
	
	//첨부파일 삭제
	function attachFileDelete(seq, sort){
		console.log("<<<<<<< attachSerTransfer : attachFileDelete >>>>>>>");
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
	
	function userList() {
		
		console.log("<<<<<<< attachSerTransfer : userList >>>>>>>");
		try{viewProgBar(true);}catch(e){}
		
		var v_user_cd = "";
		var v_user_nm = "";
		var v_dept_nm = "";
		var v_user_ip = "";
		
		// WS_USER, WS_USER_IP join
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userTerIpList';
		console.log(url);
		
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
						}
						else{
							items.find('item').each(function(i){
						
								var user_nm 		= $(this).find('USER_NM').text();
								var user_id 		= $(this).find('USER_ID').text();
								var user_cd 		= $(this).find('USER_CD').text();
								var dept_nm 		= $(this).find('DEPT_NM').text();
								var duty_nm			= $(this).find('DUTY_NM').text();
								var ter_gb 			= $(this).find('TER_GB').text();
								var user_ip 		= $(this).find('USER_IP').text();
								dept_nm 			= dept_nm;
								var ter_nm 			= "";
								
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
									,'DUTY_NM':duty_nm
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
	
	/* 새로고침 */
	function goSearch(){
		var f_s = document.f_s;
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>&target=<%=target%>&USER_CD=<%=s_user_cd%>"; 
		f_s.submit();
	}
	
	function myUserInfo() {
		
		var rowsObj = new Array();
		
		rowsObj.push({
			'grid_idx':1
			,'USER_NM':"<%=SS_USER_NM%>"
			,'DEPT_NM':"<%=SS_DEPT_NM%>"
			,'DUTY_NM':"<%=SS_DUTY_NM%>"
			,'USER_ID':"<%=SS_USER_ID%>"
			,'USER_CD':"<%=SS_USER_CD%>"
			,'USER_IP':"<%=SS_USER_IP%>"
		});
		
		gridObj_4.rows = rowsObj;
		setGridRows(gridObj_4);
		
		getSelectUser("<%=SS_USER_CD%>", "<%=SS_USER_NM%>", "<%=SS_DEPT_NM%>", "<%=SS_USER_IP%>")
	}
	
	function getSelectUser(user_cd, user_nm, dept_nm, user_ip) {
		
		console.log("<<<<<<< attachSerTransfer : getSelectUser >>>>>>>");
		
		var file_seq 	= $("#writeForm").find("input[name='file_seq']").val();
		var target 		= $("#target").val();
		
		if(file_seq == "" && (target != "02" || target != "03")){
			//var user_nm = "["+dept_nm+"] "+user_nm;
			
			
			$("#recevie00").find("input[name='recevie_cd']").val(user_cd);
			$("#recevie00").find("input[name='recevie_nm']").val(user_nm);
			$("#recevie00").find("input[name='recevie_ip']").val(user_ip);
		}else{
			alert("기 선택된 사용자는 변경할 수 없습니다.");
			return;
		}
	}
	
	function attachTransStatus(file_seq, finish){
		console.log("<<<<<<< attachSerTransfer : attachTransStatus >>>>>>>");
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
	
	//기안
	function popDocWrite() {
		console.log("<<<<<<< attachSerTransfer : popDocWrite >>>>>>>");
		
		var file_seq = $("#approvalForm").find("input[name='FILE_SEQ']").val();
		var file_title =  $("#TITLE").val();
		//var target = $("select[name='target']").val();
		var target = '03';
	
		//if(confirm("결재요청서를 작성 하시겠습니까?")){
			
			var sHtml="<div id='dl_tmp' style='overflow:hidden;display:none;padding:0;'>";
			sHtml+="<form id='f_2' name='f_2' method='post' onsubmit='return false;'>";
			sHtml+="<input type='hidden' id='doc_state' name='doc_state' />";
			sHtml+="<input type='hidden' id='file_seq' name='file_seq' />";
			sHtml+="<input type='hidden' id='duty_cd' name='duty_cd' />";
			
			// 해당 팝업 닫을 떄 하드코딩이 아닌, 최초 띄워준 id 값으로 닫기 위해 추가 (2021.09.04 강명준)
			sHtml+="<input type='hidden' id='id' name='id' value=\"<%=id%>\"/>";
			
			sHtml+="<table style='width:100%;height:585px;;border:none;'><tr><td style='vertical-align:top;height:100%;width:65%;' >";
			
			sHtml+="<table style='width:100%;height:100%;border:none;'><tr style='height:10px;'><td style='vertical-align:top;'><h4  class='ui-widget-header ui-corner-all'  ><div class='title_area' >";
			if(target == "00"){
				sHtml+="요청서(PC → 서버)";
			}else if(target == "01"){
				sHtml+="요청서(서버 → 서버)";
			}else{
				sHtml+="요청서(서버 → PC)";
			}
			sHtml+="</div></h4></td></tr>";
			sHtml+="<tr><td id='ly_g_tmp1' style='vertical-align:top;' >";
			sHtml+="<div id='g_tmp1' class='ui-widget-header ui-corner-all' ></div>";
			sHtml+="</td></tr>";
			sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
			sHtml+="<div align='right' class='btn_area_s' >";
			sHtml+="<span id='btn_admin' style='display:none;' >관리자즉시결재</span>";
			sHtml+="<span id='btn_ins' >저장</span>";
			sHtml+="</div>";
			sHtml+="</h5></td></tr></table>";
			
			sHtml+="</td><td style='vertical-align:top;width:2px;height:100%;' ></td><td style='vertical-align:top;height:100%;width:35%;' >";
			
			sHtml+="<table style='width:100%;height:100%;border:none;'><tr style='height:10px;'><td style='vertical-align:top;'><h4  class='ui-widget-header ui-corner-all'  ><div id='t_g_tmp2' class='title_area' >";
			sHtml+="<select id='approval_line_cd' name='approval_line_cd' style='height:17px' ></select>";
			sHtml+="</div></h4></td></tr>";
			sHtml+="<tr><td id='ly_g_tmp2' style='vertical-align:top;' >";
			sHtml+="<div id='g_tmp2' class='ui-widget-header ui-corner-all' ></div>";
			sHtml+="</td></tr>";
			sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
			sHtml+="<div align='right' class='btn_area_s' >";
			sHtml+="<span id='btn_report' >결재</span>";
			sHtml+="</div>";
			sHtml+="</h5></td></tr></table>";
			
			sHtml+="</td></tr></table>";
			
			sHtml+="</form>";
			
			$('#dl_tmp').remove();
			$('body').append(sHtml);
			
			var headerObj = new Array();
			var hTmp1 = "";
			var hTmp2 = "";
			//hTmp1 += "<div class='cellTitle_1' >문서번호</div>";
			//hTmp2 += "<div class='cellContent_1' ></div>";
			hTmp1 += "<div class='cellTitle_1' >기안자</div>";
			hTmp2 += "<div class='cellContent_1' >[<%=SS_DEPT_NM %>][<%=SS_DUTY_NM %>] <%=SS_USER_NM %></div>";
			hTmp1 += "<div class='cellTitle_1' >제 목</div>";
			hTmp2 += "<div class='cellContent_1'><div class='gridInput_area' ><input type='text' name='doc_title' id='doc_title' style='width:100%;border:0px none;'></div></div>";
			hTmp1 += "<div class='cellTitle_1' style='height:180px;'>내 용</div>";
			hTmp2 += "<div class='cellContent_1' style='height:180px;'><div class='gridInput_area' ><textarea name='doc_content' id='doc_content' wrap='off' style='width:100%;height:145px;border:0px none;'></textarea></div></div>";
			//hTmp1 += "<div class='cellTitle_2' >첨부파일</div>";
			//hTmp2 += "<div class='cellContent_2'><div class='gridInput_area'><input type='hidden' name='file_nm' id='file_nm'/><input type='text' name='file_title' id='file_title' style='width:80%;border:0px none;' readOnly></div></div>";
			
			hTmp1 += "<div class='cellTitle_1' style='height:210px;'>파일</div>";
			hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
			
			
			//<input type='hidden' name='prj_d_cd' id='prj_d_cd' value='' /><input type='text' name='prj_nm' id='prj_nm' style='width:100%;border:0px none;'>
			
			headerObj.push({name:hTmp1,id_s:'c_1',id_e:'c_1'});
			headerObj.push({name:hTmp2,id_s:'c_2',id_e:'c_2'});
			var gridObj_s = {
				id : "g_tmp1"
				,colModel:[
			  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구 분',width:95,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내 용',width:720,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				   	
			   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   	]
				,rows:[]
				,headerRowHeight:500
				,colspan:headerObj
				,vscroll:false
			};
			
			viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
			
			var gridObj_s_2 = {
				id : "g_tmp2"
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'approval_order',id:'approval_order',name:'결재순서',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'approval_gb_nm',id:'approval_gb_nm',name:'결재구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'approval_user_nm',id:'approval_user_nm',name:'결재자',width:233,headerCssClass:'cellCenter',cssClass:'cellLeft'}
					
			   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					
			   	]
				,rows:[]
			};
			
			viewGrid_1(gridObj_s_2,"ly_"+gridObj_s_2.id);
			
			var gridObj_s_3 = {
				id : "g_jobs"
				,colModel:[

					{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:40,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'file_nm',id:'file_nm',name:'파일명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
					,{formatter:gridCellNoneFormatter,field:'recevie_dir',id:'recevie_dir',name:'위치',width:220,headerCssClass:'cellCenter',cssClass:'cellLeft'}
					,{formatter:gridCellNoneFormatter,field:'source_svr',id:'source_svr',name:'시작서버명',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
					,{formatter:gridCellNoneFormatter,field:'receive_svr',id:'receive_svr',name:'도착서버명',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   	]
				,rows:[]
				,grid_idx:0
			};
			
			viewGrid_1(gridObj_s_3,"ly_"+gridObj_s_3.id);
			
			getDocJobList_file('<%=sContextPath %>', file_seq);
			
			//$("#file_seq").val(file_seq);
			$("#f_2").find("input[name='file_seq']").val(file_seq);
			$("#file_nm").val(file_seq);
			$("#file_title").val(file_title);
			$("#doc_title").val(file_title);
			
			setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=approval_line_cd&itemGb=approvalLineConfList&s_user_cd=<%=SS_USER_CD %>');
			getApprovalLineConfUserList('${approval_line_cd}');
			
			$('#approval_line_cd').change(function(){
				getApprovalLineConfUserList($(this).val());
			});
			
			<%if("99".equals(SS_USER_GB)){ %>
			$( "#btn_admin" ).show().button().unbind('click').click(function(){
				
				if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
				if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
				if( isNullInput($('#f_2 #file_seq'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.02","[첨부파일]","") %>') ) return false;
				
				if(confirm('[결재요청,결재]과정을 생략하고 작업을 승인합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')){
					$('#f_2 #doc_state').val('02');
					goPrc('ins');
				}
				
			});
			<%}%>
			
			$("#btn_ins").button().unbind('click').click(function(){
				
				if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
				if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
				if( isNullInput($('#f_2 #file_seq'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.02","[첨부파일]","") %>') ) return false;
				$('#f_2 #doc_state').val('00');
				goPrc('ins');
			});
			
			$("#btn_report").button().unbind('click').click(function(){
				
				//환경설정 > 기본설정의 최소 결재자 수 비교
				var approval_count = $('#'+gridObj_s_2.id).data('dataView').getLength();

				if(parseInt(approval_count) < <%=user_approval_count%>){
					alert("최소 결재 수보다 적습니다. 최소 결재 수 : "+<%=user_approval_count%>+"명");
					return false;
				}
	
				if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
				if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
				if( isNullInput($('#f_2 #file_seq'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.02","[첨부파일]","") %>') ) return false;
				if( isNullInput($('#f_2 #approval_line_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[결재선]","") %>') ) return false;
	
				if($('#'+gridObj_s_2.id).data('dataView').getLength()==0){
					alert('<%=CommonUtil.getMessage("ERROR.30") %>');
		 			return false;
				}	
				
				var tot_cnt = $('#'+gridObj_s_2.id).data('dataView').getLength();
	 			var cnt = 0;
	 			
	 			for(var j=0;j<tot_cnt;++j){
	 				var approval_user_nm = getCellValue(gridObj_s_2,j,'approval_user_nm');
	 				var approval_duty_cd = getCellValue(gridObj_s_2,j,'approval_duty_cd');
	 				
	 				if(approval_duty_cd == '${max_duty_cd}'){
	 					++cnt;
	 				}
	 			}
	 			
	 			// 운영일 경우에만 부장 결재자 카운트 체크 (2025.09.16 강명준)
	 			<%if("P".equals(CommonUtil.getMessage("SYSTEM.GB"))){%>
		 			// 부장 결재자 카운트
					var cnt = checkHeadApprovalCntSync($('#approval_line_cd').val());
		 			
					if (cnt !== null) {
						if (cnt != 1) {
							alert("부장 결재선을 확인 해주세요.");
							return;
						}
					}
				<%}%>
	 			
	 			
	 			//결재요청 후 하단 그리드 내용 삭제
	 			setGridSelectedRowsAll(gridObj_3);
				var gridObj_3_aSelRow = new Array;
				gridObj_3_aSelRow = $('#'+gridObj_3.id).data('grid').getSelectedRows();
				for(var i=0;i<gridObj_3_aSelRow.length;i++) {
					delGridRow(gridObj_3, 0);
				}  
				 
	 			//if(cnt > 0){
	 				$('#f_2 #doc_state').val('01');
					goPrc('ins');
	 			/*}else{
	 				alert("해당부서장의 결재선이 필요합니다.");
	 				return;
	 			}*/
	 			
			});
			
			dlPop01('dl_tmp',"결재요청서",1300,600,false);
			
			setTimeout(function(){
				if($('#approval_line_cd option').size() == 1){
					alert('<%=CommonUtil.getMessage("ERROR.55") %>');
					postHref('<%=sContextPath %>/works.do?c=c0201', '_self');    
					
				}else{
					$('#approval_line_cd').trigger('change');	
				}
			}, 1000);
			
		//}
	}
	
	//결재선
	function getApprovalLineConfUserList(approval_line_cd){
		
		console.log("<<<<<<< attachSerTransfer : getApprovalLineConfUserList >>>>>>>");
		
		// a_approval_line_cd 은 관리자가 지정한 결재선이고, 파일전송은 A5 를 사용한다. (2025.4.21 강명준)
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=approvalLineConfUserList&a_approval_line_cd=A5&s_approval_line_cd='+approval_line_cd;
		console.log(url);
		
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
						}
						else{

							items.find('item').each(function(i){
								var approval_line_cd = $(this).find('approval_line_cd').text();
								var approval_seq = $(this).find('approval_seq').text();
								
								var approval_user_cd = $(this).find('approval_user_cd').text();
								var approval_user_nm = $(this).find('approval_user_nm').text();
								var approval_dept_nm = $(this).find('approval_dept_nm').text();
								var approval_duty_nm = $(this).find('approval_duty_nm').text();
								
								var approval_order = $(this).find('approval_order').text();
								var approval_gb = $(this).find('approval_gb').text();
								var approval_gb_nm = $(this).find('approval_gb_nm').text();
								var approval_duty_cd = $(this).find('approval_duty_cd').text();
								
								rowsObj.push({'grid_idx':i
												,'approval_line_cd':approval_line_cd
												,'approval_seq':approval_seq
												
												,'approval_user_cd':approval_user_cd
												,'approval_user_nm':'['+approval_dept_nm+']'+'['+approval_duty_nm+'] '+approval_user_nm
												
												,'approval_order':approval_order
												,'approval_gb':approval_gb
												,'approval_gb_nm':approval_gb_nm
												,'approval_duty_cd':approval_duty_cd
												
								});
								
							});
						
						}
						var obj = $("#g_tmp2").data('gridObj');
						obj.rows = rowsObj;
						setGridRows(obj);
						
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	//기안내용 저장
	function goPrc(flag){
		console.log("<<<<<<< attachSerTransfer : goPrc >>>>>>>");
		var f = document.f_2;
		//var target = $("select[name='target']").val();
		var target = '03';
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c2003_p&PROC=APPROVAL&TRANS_GB="+target+"&flag="+flag; 
		f.submit();
	}
	//등록 완료 후 해당 구분 메뉴 리스트로 이동
	function goMenu(trans_gb){
		console.log("<<<<<<< attachSerTransfer : goMenu >>>>>>>");
		var url = '<%=sContextPath %>/works.do?c=c2001&trans_gb='+trans_gb+'&USER_CD=<%=s_user_cd%>';
		postHref('<%=sContextPath %>/works.do?c=c2001&trans_gb='+trans_gb+'&USER_CD=<%=s_user_cd%>','_self');
		console.log(url);
	}
	function popMessage(trans_gb){
		console.log("<<<<<<< attachSerTransfer : popMessage >>>>>>>");
		alert("결재 요청이 필요 없는 파일 입니다.");
		goMenu(trans_gb);
	}
	function popSchd(){
		console.log("<<<<<<< attachSerTransfer : popSchd >>>>>>>");
		var file_seq = $("#writeForm").find("input[name='file_seq']").val();
		var schd_ymd = "";
		var schd_time_h = "";
		var schd_time_m = "";
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=fileTransReserveList&FILE_SEQ='+file_seq;
		console.log(url);
		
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
		console.log("<<<<<<< attachSerTransfer : schdForm >>>>>>>");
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
		console.log("<<<<<<< attachSerTransfer : selectFiles >>>>>>>");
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
			/* $("#files").val("");
			$('#files_hid').val('');
			setGridRows(gridObj_5); */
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
		console.log("<<<<<<< attachSerTransfer : getFileUpload >>>>>>>");
		var ex_file_property = "${ex_file_property}";
		
		//var b = new ClipboardEvent("").clipboardData || new DataTransfer()
		
		//////////// vidtem pc 파일 검색///////////////
		//var file_nm = "<div class='gridInput_area'><input type='file' name='files' id='files' multiple style='width:100%;'/></div>";
		//var folder_nm = "<div class='gridInput_area'><input type='file' name='folder' id='folder' webkitdirectory multiple style='width:100%;'/></div>";
		
		//rowsObj.push({
		//	'grid_idx': ''
		//	,'FILE_NM':file_nm
		//	,'FOLDER_NM':folder_nm
		//});
		
		//gridObj_5.rows = rowsObj;
		//setGridRows(gridObj_5);
		////////////////////////////////////////////
				
		$("#files").change(function(){
			console.log('chage files');
			$("#files_folder").val("");
			
			var rowsObj = new Array();
			gridObj_5.rows = rowsObj;
			//setGridRows(gridObj_5);
			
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
				/* $("#files").val("");
				$('#files_hid').val('');
				setGridRows(gridObj_5); */
				$("#files").prop('files', $("#files_hid")[0].files);
				return;
			}else{
				//var rowsObj = new Array();
				var folderObj = $("#files")[0].files;
				
				//$("#files_hid").prop('files', folderObj);
				
				
				
				console.log(folderObj);
				var file_cnt = 0;
				file_cnt = $("#files")[0].files.length;
				console.log("file_cnt:"+file_cnt);
				
				for(var i=0; i<file_cnt; i++){
					// vidtem 파일관련 정보를 모두 가지고 있다.
					var fileObj = $("#files")[0].files[i];
					
					/* rowsObj.push({
						'grid_idx':i+1
						,'FILE_NAME':fileObj.name
						,'FILE_SIZE':fileObj.size
						,'FILE_TYPE':fileObj.type
						,'FILE_LAST_ACCESS':fileObj.lastModifiedDate.toLocaleDateString('ko-kr', {
							year:'numeric',
							month: '2-digit',
							day: '2-digit',
							weekday: 'long',
							hour: '2-digit',
							minute: '2-digit',
							second: '2-digit'
						})
						,'FILE_PATH':fileObj.webkitRelativePath
					});  */
					
					setGridSelectedRowsAll(gridObj_5);
					var aSelRow = new Array;
					aSelRow = $('#'+gridObj_5.id).data('grid').getSelectedRows();
					
					for(var j=0; j<aSelRow.length; j++){
						if(getCellValue(gridObj_5, aSelRow[j], 'FILE_NAME') == fileObj.name){
							alert("중복되는 파일이 존재합니다.");
							//$("#files").val("");
							$('#files').prop('files', $('#files_hid')[0].files);
							clearGridSelected(gridObj_5);
							return;
						}
					}
					
					//toISOString timezone 맞춰주기 위한 변수
					var file_last_access = fileObj.lastModifiedDate;
					var timezoneOffset = new Date().getTimezoneOffset() * 60000; 
					var timezoneDate = new Date(file_last_access - timezoneOffset);
					
					addGridRow(gridObj_5,{
						'grid_idx':(aSelRow.length+1)
						,'FILE_NAME':fileObj.name
						/* ,'FILE_SIZE':fileObj.size */
						,'FILE_SIZE': Math.ceil((parseInt(fileObj.size))/1024)
						,'FILE_TYPE':fileObj.type
						,'FILE_LAST_ACCESS':timezoneDate.toISOString().replace("T", " ").replace(/\..*/, '').substr(0,16)
// 						,'FILE_LAST_ACCESS':fileObj.lastModifiedDate.toLocaleDateString('ko-kr', {
// 							year:'numeric',
// 							month: '2-digit',
// 							day: '2-digit',
// 							weekday: 'long',
// 							hour: '2-digit',
// 							minute: '2-digit',
// 							second: '2-digit'
// 						}) 
						,'FILE_PATH':fileObj.webkitRelativePath
					});
					
					//gridObj_5.rows = rowsObj;
				}
				$("#files_hid").prop('files', fileListItems(folderObj, $('#files_hid')[0].files));
				$('#files').prop('files', $('#files_hid')[0].files);
				
				//setGridRows(gridObj_5);
				clearGridSelected(gridObj_5);
			}
		});
		
		$("#files_folder").change(function(){
			console.log("change folder");
			$("#files").val("");
			var rowsObj = new Array();
			gridObj_5.rows = rowsObj;
			setGridRows(gridObj_5);
			
			var cnt = 0;
			var strArray = $("#files_folder").val().split(",");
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
				$("#files_folder").val("");
				return;
			}
			
			var folderObj = $("#files_folder")[0].files;
			//console.log(folderObj);
			var file_cnt = 0;
			file_cnt = $("#files_folder")[0].files.length;
			//console.log("file_cnt:"+file_cnt);
			var fileArray = new Array();
			
			for(var i=0; i<file_cnt; i++){
				// vidtem 파일관련 정보를 모두 가지고 있다.
				var fileObj = $("#files_folder")[0].files[i];
				//console.log(fileObj);
				rowsObj.push({
					'grid_idx':i+1
					,'FILE_NAME':fileObj.name
					,'FILE_SIZE':fileObj.size
					,'FILE_TYPE':fileObj.type
					,'FILE_LAST_ACCESS':fileObj.lastModifiedDate.toLocaleDateString('ko-kr', {
						year:'numeric',
						month: '2-digit',
						day: '2-digit',
						weekday: 'long',
						hour: '2-digit',
						minute: '2-digit',
						second: '2-digit'
					})
					,'FILE_PATH':fileObj.webkitRelativePath
				});
				
				gridObj_5.rows = rowsObj;
				
				var data = new Object();
				data.fileSequ = i
				data.fileName = fileObj.name;
				data.fileSize = fileObj.size;
				data.filePath = fileObj.webkitRelativePath;
				
				var file_size_kb	= Math.ceil((parseInt(file_size))/1024);
				
				fileArray.push(data);
			}
			setGridRows(gridObj_5);
			
			var fileInfo = new Object();
			fileInfo.arrName = fileArray;
			
			var jsonData = JSON.stringify(fileInfo) ;
			$("#file_info").val(jsonData);
			console.log(jsonData);
			
		});
		
		$("#folder_check").change(function(){
			var rowsDefault = new Array();
			gridObj_5.rows = rowsDefault;
			setGridRows(gridObj_5);
			$("#files").val("");
			$("#files_folder").val("");
			var chk = $("#folder_check").is(":checked");
	        if(chk){
	        	$("#files_folder").show();
	        	$("#files").hide();
	        }
	        else{
	        	$("#files_folder").hide();
	        	$("#files").show();
	        }
		});
	}
	
	function fileListItems (files1, files2) {
		var b = new ClipboardEvent("").clipboardData || new DataTransfer()
		for (var i = 0, len = files1.length; i<len; i++) b.items.add(files1[i])
		for (var i = 0, len = files2.length; i<len; i++) b.items.add(files2[i])
		return b.files
	}
	
	function gridDelete(gridArray) {
		
		for(var i=0; i<gridArray.length; i++){
			delGridRowNoInvGridIdx(gridObj_5, gridArray[i]);
		}
		
		setGridSelectedRowsAll(gridObj_5);
		
		var rowsObj = new Array();
		var aSelRow = new Array;
		aSelRow = $('#'+gridObj_5.id).data('grid').getSelectedRows();
		for(var j=0; j<aSelRow.length; j++){
			
			
				
			rowsObj.push({'grid_idx':j+1
				//,'CHK':chkbox
				,'FILE_NAME':getCellValue(gridObj_5, aSelRow[j], 'FILE_NAME')
				,'FILE_SIZE':getCellValue(gridObj_5, aSelRow[j], 'FILE_SIZE')
				,'FILE_TYPE':getCellValue(gridObj_5, aSelRow[j], 'FILE_TYPE')
				,'FILE_LAST_ACCESS':getCellValue(gridObj_5, aSelRow[j], 'FILE_LAST_ACCESS')
				,'FILE_PATH':getCellValue(gridObj_5, aSelRow[j], 'FILE_PATH')
			});
			
			gridObj_5.rows = rowsObj;
		}
		
		setGridRows(gridObj_5);
		
		setGridSelectedRowsAll(gridObj_5);
		aSelRow = $('#'+gridObj_5.id).data('grid').getSelectedRows();
		
		var file_cnt = 0;
		file_cnt = $("#files")[0].files.length;
		var b = new ClipboardEvent("").clipboardData || new DataTransfer();
		
		for(var i=0; i<aSelRow.length; i++){
			var fileName = getCellValue(gridObj_5, aSelRow[i], 'FILE_NAME');
			for(var j=0; j<file_cnt; j++){
				var fileObj = $('#files')[0].files[j];
				if(fileName == fileObj.name){
					b.items.add(fileObj);
				}
			}
		}
		$('#files').prop('files', b.files);
		$('#files_hid').prop('files', b.files);
		
		clearGridSelected(gridObj_5);
	}
	
	
	function fn_chown(target, gridObj, aSelRow) {
		var sHtml="<div id='dl_tmp1' style='overflow:hidden;display:none;padding:0;'>";
		sHtml+="<form id='f_5' name='f_5' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' name='file_name' 	id='file_name'/>";
		sHtml+="<input type='hidden' name='ser_dir' 	id='ser_dir'/>";
		sHtml+="<input type='hidden' name='remote_dir2' id='remote_dir2'/>";
		sHtml+="<input type='hidden' name='host' 		id='host'/>";
		sHtml+="<input type='hidden' name='port' 		id='port'/>";
		sHtml+="<table style='width:100%;height:90px;;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;height:100%;width:100%;'>";
		sHtml+="<table style='width:100%;height:100%;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;'>";
		/* sHtml+="소유자&nbsp;:&nbsp;<input type='text' name='chown_owner' id='chown_owner' placeholder='소유자명'/>&nbsp;&nbsp;"; */
		sHtml+="소유자&nbsp;:&nbsp;<select name='chown_owner' id='chown_owner' placeholder='소유자명' style='width:30%;'><option value=''>---</option>"

		for(var i= 0; i < arr_owners.length; i++){
			var option = $("<option value='" + arr_owners[i] + "'>"+arr_owners[i]+"</option>");
			sHtml+= "<option value='" + arr_owners[i] + "'>"+arr_owners[i]+"</option>";
			sHtml+= $("#chown_owner").append(option);
		}
		
		sHtml+="</select>&nbsp;&nbsp;";
		sHtml+="그룹&nbsp;:&nbsp;<input type='text' name='chown_group' id='chown_group' placeholder='그룹명'/>&nbsp;&nbsp;";
		sHtml+="<span id='btn_chown_exec'>실행</span>";
		sHtml+="</td></tr>";
		sHtml+="</table>";
		
		sHtml+="</td></tr></table>";
		
		sHtml+="</form>";
		
		$('#dl_tmp1').remove();
		$('body').append(sHtml);
		dlPop01('dl_tmp1',"소유자 변경",470,50,false);
		
		$("#btn_chown_exec").button().unbind("click").click(function() {
			
			var f = document.f_5;
			
			var file_name = "";
			
			for(var j=0; j<aSelRow.length; j++){
				file_name += "|";
				file_name += getCellValue(gridObj,aSelRow[j],'FILE_NAME');
			}
			
			if ( file_name != "" && file_name.substring(0, 1) == "|" ) {
				file_name = file_name.substring(1, file_name.length);
			}
			
			f.file_name.value 	= file_name;

			if ( target == "00" ) {
				f.ser_dir.value 	= $("#recevie01").find("input[name='ser_dir']").val();
				f.remote_dir2.value = $("#recevie01").find("input[name='remote_dir2']").val();
				f.host.value 		= $("#recevie01").find("input[name='host']").val();
				f.port.value 		= $("#recevie01").find("input[name='port']").val();
				
			} else if ( target == "01" ) {
				
				// 서버 -> 서버에서는 gridObj 가 두개 (1:send, 2:receive)
				if ( gridObj.id.indexOf("1") > 0 ) {
					f.ser_dir.value 	= $("#send01").find("input[name='ser_dir']").val();
					f.remote_dir2.value = $("#send01").find("input[name='remote_dir1']").val();
					f.host.value 		= $("#send01").find("input[name='host']").val();
					f.port.value 		= $("#send01").find("input[name='port']").val();
				} else if ( gridObj.id.indexOf("2") > 0 ) {
					f.ser_dir.value 	= $("#recevie01").find("input[name='ser_dir']").val();
					f.remote_dir2.value = $("#recevie01").find("input[name='remote_dir2']").val();
					f.host.value 		= $("#recevie01").find("input[name='host']").val();
					f.port.value 		= $("#recevie01").find("input[name='port']").val();
				}
				
			} else if ( target == "03" ) {
				f.ser_dir.value 	= $("#send_01").find("input[name='ser_dir']").val();
				f.remote_dir2.value = $("#send_01").find("input[name='remote_dir1']").val();
				f.host.value 		= $("#send_01").find("input[name='host']").val();
				f.port.value 		= $("#send_01").find("input[name='port']").val();
			}
			
			if(confirm("소유자를 변경하시겠습니까?")){
				try{viewProgBar(true);}catch(e){}
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=chownCall";
				f.submit();
			}
			
			clearGridSelected(gridObj);
			$('#dl_tmp1').remove();
		});
	}
	
	function fn_chmod(target, gridObj, aSelRow) {
		
		var sHtml="<div id='dl_tmp2' style='overflow:hidden;display:none;padding:0;'>";
		sHtml+="<form id='f_6' name='f_6' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' name='file_name' 	id='file_name'/>";
		sHtml+="<input type='hidden' name='ser_dir' 	id='ser_dir'/>";
		sHtml+="<input type='hidden' name='remote_dir2' id='remote_dir2'/>";
		sHtml+="<input type='hidden' name='host' 		id='host'/>";
		sHtml+="<input type='hidden' name='port' 		id='port'/>";
		sHtml+="<table style='width:100%;height:90px;;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;height:100%;width:100%;'>";
		sHtml+="<table style='width:100%;height:100%;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;'>";
		sHtml+="권한&nbsp;:&nbsp;<input type='text' name='chmod_auth' id='chmod_auth' placeholder='ex)644'/>&nbsp;&nbsp;";
		sHtml+="<span id='btn_chmod_exec'>실행</span>";
		sHtml+="</td></tr>";
		sHtml+="</table>";
		
		sHtml+="</td></tr></table>";
		
		sHtml+="</form>";
		
		$('#dl_tmp2').remove();
		$('body').append(sHtml);
		dlPop01('dl_tmp2',"권한 변경",310,50,false);
		
		$("#btn_chmod_exec").button().unbind("click").click(function(){
		
			var f = document.f_6;
			
			var file_name = "";
			
			for(var j=0; j<aSelRow.length; j++){
				file_name += "|";
				file_name += getCellValue(gridObj,aSelRow[j],'FILE_NAME');
			}
			
			if ( file_name != "" && file_name.substring(0, 1) == "|" ) {
				file_name = file_name.substring(1, file_name.length);
			}
			
			f.file_name.value 	= file_name;

			if ( target == "00" ) {
				f.ser_dir.value 	= $("#recevie01").find("input[name='ser_dir']").val();
				f.remote_dir2.value = $("#recevie01").find("input[name='remote_dir2']").val();
				f.host.value 		= $("#recevie01").find("input[name='host']").val();
				f.port.value 		= $("#recevie01").find("input[name='port']").val();
				
			} else if ( target == "01" ) {
				
				// 서버 -> 서버에서는 gridObj 가 두개 (1:send, 2:receive)
				if ( gridObj.id.indexOf("1") > 0 ) {
					f.ser_dir.value 	= $("#send01").find("input[name='ser_dir']").val();
					f.remote_dir2.value = $("#send01").find("input[name='remote_dir1']").val();
					f.host.value 		= $("#send01").find("input[name='host']").val();
					f.port.value 		= $("#send01").find("input[name='port']").val();
				} else if ( gridObj.id.indexOf("2") > 0 ) {
					f.ser_dir.value 	= $("#recevie01").find("input[name='ser_dir']").val();
					f.remote_dir2.value = $("#recevie01").find("input[name='remote_dir2']").val();
					f.host.value 		= $("#recevie01").find("input[name='host']").val();
					f.port.value 		= $("#recevie01").find("input[name='port']").val();
				}
				
			} else if ( target == "03" ) {
				f.ser_dir.value 	= $("#send_01").find("input[name='ser_dir']").val();
				f.remote_dir2.value = $("#send_01").find("input[name='remote_dir1']").val();
				f.host.value 		= $("#send_01").find("input[name='host']").val();
				f.port.value 		= $("#send_01").find("input[name='port']").val();
			}
			
			if(confirm("권한을 변경하시겠습니까?")){				
				try{viewProgBar(true);}catch(e){}
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=chmodCall";
				f.submit();
			}
			
			clearGridSelected(gridObj);
			$('#dl_tmp2').remove();
		});
	}
	
	function fn_fileView(target, gridObj, aSelRow) {
		var sHtml="<div id='dl_tmp3' style='overflow:hidden;display:none;padding:0;'>";
		sHtml+="<form id='f_7' name='f_7' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' name='file_name' 	id='file_name'/>";
		sHtml+="<input type='hidden' name='ser_dir' 	id='ser_dir'/>";
		sHtml+="<input type='hidden' name='remote_dir2' id='remote_dir2'/>";
		sHtml+="<input type='hidden' name='host' 		id='host'/>";
		sHtml+="<input type='hidden' name='port' 		id='port'/>";
		sHtml+="<input type='hidden' name='ser_os' 		id='ser_os'/>";
		sHtml+="<table style='width:100%;height:90px;;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;height:100%;width:100%;'>";
		sHtml+="<table style='width:100%;height:100%;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;'>";
		sHtml+="ㅁㅁㅁㅁㅁㅁㅁㅁㅁ";
		sHtml+="</td></tr>";
		sHtml+="</table>";
		
		sHtml+="</td></tr></table>";
		
		sHtml+="</form>";
		
		$('#dl_tmp3').remove();
		$('body').append(sHtml);
		//dlPop01('dl_tmp3',"파일 조회",700,700,false);
		
		var f = document.f_7;
		
		var file_name = "";
		
		if(aSelRow.length > 1){
			alert("조회할 파일을 1개만 선택하십시오.");
			return
		}
		for(var j=0; j<aSelRow.length; j++){
			file_name += "|";
			file_name += getCellValue(gridObj,aSelRow[j],'FILE_NAME');
		}
		
		if ( file_name != "" && file_name.substring(0, 1) == "|" ) {
			file_name = file_name.substring(1, file_name.length);
		}
		
		f.file_name.value 	= file_name;
		
		if ( target == "00" ) {
			f.ser_dir.value 	= $("#recevie01").find("input[name='ser_dir']").val();
			f.remote_dir2.value = $("#recevie01").find("input[name='remote_dir2']").val();
			f.host.value 		= $("#recevie01").find("input[name='host']").val();
			f.port.value 		= $("#recevie01").find("input[name='port']").val();
			f.ser_os.value		= $("#recevie01").find("input[name='ser_os']").val();
			
		} else if ( target == "01" ) {
			
			// 서버 -> 서버에서는 gridObj 가 두개 (1:send, 2:receive)
			if ( gridObj.id.indexOf("1") > 0 ) {
				f.ser_dir.value 	= $("#send01").find("input[name='ser_dir']").val();
				f.remote_dir2.value = $("#send01").find("input[name='remote_dir1']").val();
				f.host.value 		= $("#send01").find("input[name='host']").val();
				f.port.value 		= $("#send01").find("input[name='port']").val();
				f.ser_os.value		= $("#send01").find("input[name='ser_os']").val();
			} else if ( gridObj.id.indexOf("2") > 0 ) {
				f.ser_dir.value 	= $("#recevie01").find("input[name='ser_dir']").val();
				f.remote_dir2.value = $("#recevie01").find("input[name='remote_dir2']").val();
				f.host.value 		= $("#recevie01").find("input[name='host']").val();
				f.port.value 		= $("#recevie01").find("input[name='port']").val();
				f.ser_os.value		= $("#recevie01").find("input[name='ser_os']").val();
			}
			
		} else if ( target == "03" ) {
			f.ser_dir.value 	= $("#send_01").find("input[name='ser_dir']").val();
			f.remote_dir2.value = $("#send_01").find("input[name='remote_dir1']").val();
			f.host.value 		= $("#send_01").find("input[name='host']").val();
			f.port.value 		= $("#send_01").find("input[name='port']").val();
			f.ser_os.value		= $("#send_01").find("input[name='ser_os']").val();
		}

		top.popAttachSerTransfer(f.file_name.value, f.ser_dir.value, f.remote_dir2.value, f.host.value, f.port.value, " " , f.ser_os.value);
		<%--
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=fileViewCall";
 		f.submit(); 
 		--%>

		//clearGridSelected(gridObj);
		//$('#dl_tmp3').remove();
	}
	
	function fn_fileView_tail(target, gridObj, aSelRow) {
		
		var sHtml="<div id='dl_tmp3' style='overflow:hidden;display:none;padding:0;'>";
		sHtml+="<form id='f_7' name='f_7' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' name='file_name' 		id='file_name'/>";
		sHtml+="<input type='hidden' name='ser_dir' 		id='ser_dir'/>";
		sHtml+="<input type='hidden' name='remote_dir2' 	id='remote_dir2'/>";
		sHtml+="<input type='hidden' name='host' 			id='host'/>";
		sHtml+="<input type='hidden' name='port' 			id='port'/>";
		sHtml+="<input type='hidden' name='tail' 			id='tail'/>";
		sHtml+="<input type='hidden' name='ser_os' 			id='ser_os'/>";
		sHtml+="<table style='width:100%;height:90px;;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;height:100%;width:100%;'>";
		sHtml+="<table style='width:100%;height:100%;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;'>";
		sHtml+="</td></tr>";
		sHtml+="</table>";
		
		sHtml+="</td></tr></table>";
		
		sHtml+="</form>";
		
		$('#dl_tmp3').remove();
		$('body').append(sHtml);
		//dlPop01('dl_tmp3',"파일 조회",700,700,false);
		
		var f = document.f_7;
		
		var file_name = "";
		
		if(aSelRow.length > 1){
			alert("조회할 파일을 1개만 선택하십시오.");
			return
		}
		for(var j=0; j<aSelRow.length; j++){ 
			file_name += "|";
			file_name += getCellValue(gridObj,aSelRow[j],'FILE_NAME');
		}
		
		if ( file_name != "" && file_name.substring(0, 1) == "|" ) {
			file_name = file_name.substring(1, file_name.length);
		}
		
		f.file_name.value 	= file_name;
		f.tail.value		= "true";

		if ( target == "00" ) {
			f.ser_dir.value 	= $("#recevie01").find("input[name='ser_dir']").val();
			f.remote_dir2.value = $("#recevie01").find("input[name='remote_dir2']").val();
			f.host.value 		= $("#recevie01").find("input[name='host']").val();
			f.port.value 		= $("#recevie01").find("input[name='port']").val();
			f.ser_os.value		= $("#recevie01").find("input[name='ser_os']").val();
			
		} else if ( target == "01" ) {
			
			// 서버 -> 서버에서는 gridObj 가 두개 (1:send, 2:receive)
			if ( gridObj.id.indexOf("1") > 0 ) {
				f.ser_dir.value 	= $("#send01").find("input[name='ser_dir']").val();
				f.remote_dir2.value = $("#send01").find("input[name='remote_dir1']").val();
				f.host.value 		= $("#send01").find("input[name='host']").val();
				f.port.value 		= $("#send01").find("input[name='port']").val();
				f.ser_os.value		= $("#send01").find("input[name='ser_os']").val();
			} else if ( gridObj.id.indexOf("2") > 0 ) {
				f.ser_dir.value 	= $("#recevie01").find("input[name='ser_dir']").val();
				f.remote_dir2.value = $("#recevie01").find("input[name='remote_dir2']").val();
				f.host.value 		= $("#recevie01").find("input[name='host']").val();
				f.port.value 		= $("#recevie01").find("input[name='port']").val();
				f.ser_os.value		= $("#recevie01").find("input[name='ser_os']").val();
			}
			
		} else if ( target == "03" ) {
			f.ser_dir.value 	= $("#send_01").find("input[name='ser_dir']").val();
			f.remote_dir2.value = $("#send_01").find("input[name='remote_dir1']").val();
			f.host.value 		= $("#send_01").find("input[name='host']").val();
			f.port.value 		= $("#send_01").find("input[name='port']").val();
			f.ser_os.value		= $("#send_01").find("input[name='ser_os']").val();
		}

		top.popAttachSerTransfer(f.file_name.value, f.ser_dir.value, f.remote_dir2.value, f.host.value, f.port.value, f.tail.value, f.ser_os.value);
		<%--
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=fileViewCall";
 		f.submit(); 
 		--%>

		//clearGridSelected(gridObj);
		//$('#dl_tmp3').remove();
	}
	
	function getDocJobList_file(sContextPath, file_seq) {
		
		try{viewProgBar(true);}catch(e){}
		
		var frm = null;
		
		var url = sContextPath+'/common.do?c=cData&itemGb=attachFileList&FILE_SEQ='+file_seq;
		
		var xhr = new XHRHandler( url, frm
			,function(){
				var xmlDoc = this.req.responseXML;
				if(xmlDoc==null){
					try{viewProgBar(false);}catch(e){}
					//alert('접속에러');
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
						
						items.find('item').each(function(i) {
							
							var file_nm 	= $(this).find('FILE_NM').text();
							var file_dir 	= $(this).find('FILE_DIR').text();
							var recevie_nm 	= $(this).find("RECEVIE_NM").text();
							var source_nm 	= $(this).find("SEND_CD").text();
							
							rowsObj.push({'grid_idx':i+1
								,'file_nm':file_nm
								,'recevie_dir':file_dir
								,'receive_svr' :recevie_nm
								,'source_svr' :source_nm
							});
						});
					}
					
					var obj = $('#g_jobs').data('gridObj');
					obj.rows = rowsObj;
					setGridRows(obj);
				});
				
				try{viewProgBar(false);}catch(e){}
			}
		, null );
		
		xhr.sendRequest();
	}
	
	function fn_rename(target, gridObj, aSelRow, file_name, file_type) {
		var sHtml="<div id='dl_tmp4' style='overflow:hidden;display:none;padding:0;'>";
		sHtml+="<form id='f_8' name='f_8' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' name='file_name' 	id='file_name'/>";
		sHtml+="<input type='hidden' name='ser_dir' 	id='ser_dir'/>";
		sHtml+="<input type='hidden' name='remote_dir2' id='remote_dir2'/>";
		sHtml+="<input type='hidden' name='host' 		id='host'/>";
		sHtml+="<input type='hidden' name='port' 		id='port'/>";
		sHtml+="<table style='width:100%;height:90px;;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;height:100%;width:100%;'>";
		sHtml+="<table style='width:100%;height:100%;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;'>";
		if(file_type == "디렉토리"){
			sHtml+="폴더명&nbsp;:&nbsp;<input type='text' name='rename' id='rename' value= '"+file_name+"'/>&nbsp;&nbsp;";
		}else{
			sHtml+="파일명&nbsp;:&nbsp;<input type='text' name='rename' id='rename' value= '"+file_name+"'/>&nbsp;&nbsp;";
		}
		sHtml+="<span id='btn_chmod_exec'>실행</span>";
		sHtml+="</td></tr>";
		sHtml+="</table>";
		
		sHtml+="</td></tr></table>";
		
		sHtml+="</form>";
		
		$('#dl_tmp4').remove();
		$('body').append(sHtml);
		
		if(file_type == "디렉토리"){
			dlPop01('dl_tmp4',"폴더 이름 변경",310,50,false);
		}else{
			dlPop01('dl_tmp4',"파일 이름 변경",310,50,false);
		}
		
		
		$("#btn_chmod_exec").button().unbind("click").click(function(){
		
			var f = document.f_8;
			
			var file_name = "";
			
			for(var j=0; j<aSelRow.length; j++){
				file_name += "|";
				file_name += getCellValue(gridObj,aSelRow[j],'FILE_NAME');
			}
			
			if ( file_name != "" && file_name.substring(0, 1) == "|" ) {
				file_name = file_name.substring(1, file_name.length);
			}
			
			f.file_name.value 	= file_name;

			if ( target == "00" ) {
				f.ser_dir.value 	= $("#recevie01").find("input[name='ser_dir']").val();
				f.remote_dir2.value = $("#recevie01").find("input[name='remote_dir2']").val();
				f.host.value 		= $("#recevie01").find("input[name='host']").val();
				f.port.value 		= $("#recevie01").find("input[name='port']").val();
				
			} else if ( target == "01" ) {
				
				// 서버 -> 서버에서는 gridObj 가 두개 (1:send, 2:receive)
				if ( gridObj.id.indexOf("1") > 0 ) {
					f.ser_dir.value 	= $("#send01").find("input[name='ser_dir']").val();
					f.remote_dir2.value = $("#send01").find("input[name='remote_dir1']").val();
					f.host.value 		= $("#send01").find("input[name='host']").val();
					f.port.value 		= $("#send01").find("input[name='port']").val();
				} else if ( gridObj.id.indexOf("2") > 0 ) {
					f.ser_dir.value 	= $("#recevie01").find("input[name='ser_dir']").val();
					f.remote_dir2.value = $("#recevie01").find("input[name='remote_dir2']").val();
					f.host.value 		= $("#recevie01").find("input[name='host']").val();
					f.port.value 		= $("#recevie01").find("input[name='port']").val();
				}
				
			} else if ( target == "03" ) {
				f.ser_dir.value 	= $("#send_01").find("input[name='ser_dir']").val();
				f.remote_dir2.value = $("#send_01").find("input[name='remote_dir1']").val();
				f.host.value 		= $("#send_01").find("input[name='host']").val();
				f.port.value 		= $("#send_01").find("input[name='port']").val();
			}
			
			if(confirm("파일 이름을 변경하시겠습니까?")){
				try{viewProgBar(true);}catch(e){}
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=renameCall";
				f.submit();
			}
			
			clearGridSelected(gridObj);
			$('#dl_tmp4').remove();
		});
	}
	
	function fn_remove(target, gridObj, aSelRow) {

		var sHtml="<div id='dl_tmp5' style='overflow:hidden;display:none;padding:0;'>";
		sHtml+="<form id='f_9' name='f_9' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' name='file_name' 		id='file_name'/>";
		sHtml+="<input type='hidden' name='ser_dir' 		id='ser_dir'/>";
		sHtml+="<input type='hidden' name='remote_dir1' 	id='remote_dir1'/>";
		sHtml+="<input type='hidden' name='remote_dir2' 	id='remote_dir2'/>";
		sHtml+="<input type='hidden' name='host' 			id='host'/>";
		sHtml+="<input type='hidden' name='port' 			id='port'/>";
		sHtml+="<input type='hidden' name='remote_target' 	id='remote_target'/>";
		
		sHtml+="</form>";
		
		$('#dl_tmp5').remove();
		$('body').append(sHtml);
		
		var f = document.f_9;
		
		// 다중 선택 시 선택한 sel별로 파일 이름 모으기
		var file_name = "";
		for(var j=0; j<aSelRow.length; j++){
			file_name += "|";
			file_name += getCellValue(gridObj,aSelRow[j],'FILE_NAME');
		}
		if ( file_name != "" && file_name.substring(0, 1) == "|" ) {
			file_name = file_name.substring(1, file_name.length);
		}
		f.file_name.value 		= file_name;

		if ( target == "00" ) {
			f.ser_dir.value 		= $("#recevie01").find("input[name='ser_dir']").val();
			f.remote_dir2.value  	= $("#recevie01").find("input[name='remote_dir2']").val();
			f.host.value 			= $("#recevie01").find("input[name='host']").val();
			f.port.value 			= $("#recevie01").find("input[name='port']").val();
			f.remote_target.value 	= "right";
		} else if ( target == "01" ) {
			
			// 서버 -> 서버에서는 gridObj 가 두개 (1:send, 2:receive)
			if ( gridObj.id.indexOf("1") > 0 ) {
				f.ser_dir.value 		= $("#send01").find("input[name='ser_dir']").val();
				f.remote_dir1.value  	= $("#send01").find("input[name='remote_dir1']").val();
				f.host.value 			= $("#send01").find("input[name='host']").val();
				f.port.value 			= $("#send01").find("input[name='port']").val();
				f.remote_target.value 	= "left";
			} else if ( gridObj.id.indexOf("2") > 0 ) {
				f.ser_dir.value 		= $("#recevie01").find("input[name='ser_dir']").val();
				f.remote_dir2.value  	= $("#recevie01").find("input[name='remote_dir2']").val();
				f.host.value 			= $("#recevie01").find("input[name='host']").val();
				f.port.value 			= $("#recevie01").find("input[name='port']").val();
				f.remote_target.value 	= "right";
			}
			
		} else if ( target == "03" ) {
			f.ser_dir.value 		= $("#send_01").find("input[name='ser_dir']").val();
			f.remote_dir1.value  	= $("#send_01").find("input[name='remote_dir1']").val();
			f.host.value 			= $("#send_01").find("input[name='host']").val();
			f.port.value 			= $("#send_01").find("input[name='port']").val();
			f.remote_target.value 	= "left";
		}
		
		if(confirm("폴더or파일(을/를) 삭제하시겠습니까?")){
			try{viewProgBar(true);}catch(e){}
			f.target = prcFrameId;
			f.action = "<%=sContextPath %>/works.do?c=removeCall";
			f.submit();
		}
		
		clearGridSelected(gridObj);
	}
	
	function fn_copy(target, gridObj, aSelRow, file_name) {
		var sHtml="<div id='dl_tmp5' style='overflow:hidden;display:none;padding:0;'>";
		sHtml+="<form id='f_10' name='f_10' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' name='file_name' 		id='file_name'/>";
		sHtml+="<input type='hidden' name='ser_dir' 		id='ser_dir'/>";
		sHtml+="<input type='hidden' name='remote_dir1' 	id='remote_dir1'/>";
		sHtml+="<input type='hidden' name='remote_dir2' 	id='remote_dir2'/>";
		sHtml+="<input type='hidden' name='host' 			id='host'/>";
		sHtml+="<input type='hidden' name='port' 			id='port'/>";
		sHtml+="<input type='hidden' name='remote_target' 	id='remote_target'/>";
		sHtml+="<table style='width:100%;height:90px;;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;height:100%;width:100%;'>";
		sHtml+="<table style='width:100%;height:100%;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;'>";
// 		if(file_type == "디렉토리"){
// 			sHtml+="폴더명&nbsp;:&nbsp;<input type='text' name='rename' id='rename' value= '"+file_name+"'/>&nbsp;&nbsp;";
// 		}else{
			sHtml+="파일명&nbsp;:&nbsp;<input type='text' name='rename' id='rename' value= '"+file_name+"'/>&nbsp;&nbsp;";
// 		}
		sHtml+="<span id='btn_copy_exec'>실행</span>";
		sHtml+="</td></tr>";
		sHtml+="</table>";
		
		sHtml+="</td></tr></table>";
		
		sHtml+="</form>";
		
		$('#dl_tmp5').remove();
		$('body').append(sHtml);
		
// 		if(file_type == "디렉토리"){
// 			dlPop01('dl_tmp5',"폴더 복사",310,50,false);
// 		}else{
			dlPop01('dl_tmp5',"파일 복사",310,50,false);
// 		}
		
		$("#btn_copy_exec").button().unbind("click").click(function(){
		
			var f = document.f_10;
			
			var file_name = "";
			
			for(var j=0; j<aSelRow.length; j++){
				file_name += "|";
				file_name += getCellValue(gridObj,aSelRow[j],'FILE_NAME');
			}
			
			if ( file_name != "" && file_name.substring(0, 1) == "|" ) {
				file_name = file_name.substring(1, file_name.length);
			}
			
			f.file_name.value 	= file_name;

			if ( target == "00" ) {
				f.ser_dir.value 	= $("#recevie01").find("input[name='ser_dir']").val();
				f.remote_dir2.value = $("#recevie01").find("input[name='remote_dir2']").val();
				f.host.value 		= $("#recevie01").find("input[name='host']").val();
				f.port.value 		= $("#recevie01").find("input[name='port']").val();
				f.remote_target.value 	= "right";
				
			} else if ( target == "01" ) {
				
				// 서버 -> 서버에서는 gridObj 가 두개 (1:send, 2:receive)
				if ( gridObj.id.indexOf("1") > 0 ) {
					f.ser_dir.value 	= $("#send01").find("input[name='ser_dir']").val();
					f.remote_dir1.value = $("#send01").find("input[name='remote_dir1']").val();
					f.host.value 		= $("#send01").find("input[name='host']").val();
					f.port.value 		= $("#send01").find("input[name='port']").val();
					f.remote_target.value 	= "left";
				} else if ( gridObj.id.indexOf("2") > 0 ) {
					f.ser_dir.value 	= $("#recevie01").find("input[name='ser_dir']").val();
					f.remote_dir2.value = $("#recevie01").find("input[name='remote_dir2']").val();
					f.host.value 		= $("#recevie01").find("input[name='host']").val();
					f.port.value 		= $("#recevie01").find("input[name='port']").val();
					f.remote_target.value 	= "right";
				}
				
			} else if ( target == "03" ) {
				f.ser_dir.value 	= $("#send_01").find("input[name='ser_dir']").val();
				f.remote_dir1.value = $("#send_01").find("input[name='remote_dir1']").val();
				f.host.value 		= $("#send_01").find("input[name='host']").val();
				f.port.value 		= $("#send_01").find("input[name='port']").val();
				f.remote_target.value 	= "left";
			}
			
			if(confirm("파일 복사를 진행하시겠습니까?")){
				try{viewProgBar(true);}catch(e){}
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=copyCall";
				f.submit();
			}
			
			clearGridSelected(gridObj);
			$('#dl_tmp5').remove();
		});
	}
	
	function fn_nullCopy(target, gridObj, aSelRow, file_name) {
		var sHtml="<div id='dl_tmp5' style='overflow:hidden;display:none;padding:0;'>";
		sHtml+="<form id='f_11' name='f_11' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' name='file_name' 		id='file_name'/>";
		sHtml+="<input type='hidden' name='ser_dir' 		id='ser_dir'/>";
		sHtml+="<input type='hidden' name='remote_dir1' 	id='remote_dir1'/>";
		sHtml+="<input type='hidden' name='remote_dir2' 	id='remote_dir2'/>";
		sHtml+="<input type='hidden' name='host' 			id='host'/>";
		sHtml+="<input type='hidden' name='port' 			id='port'/>";
		sHtml+="<input type='hidden' name='remote_target' 	id='remote_target'/>";
// 		sHtml+="<table style='width:100%;height:90px;;border:none;'>";
// 		sHtml+="<tr><td style='vertical-align:top;height:100%;width:100%;'>";
// 		sHtml+="<table style='width:100%;height:100%;border:none;'>";
// 		sHtml+="<tr><td style='vertical-align:top;'>";
// 		sHtml+="파일명&nbsp;:&nbsp;<input type='text' name='rename' id='rename' value= '"+file_name+"'/>&nbsp;&nbsp;";
// 		sHtml+="<span id='btn_copy_exec'>실행</span>";
// 		sHtml+="</td></tr>";
// 		sHtml+="</table>";
		
// 		sHtml+="</td></tr></table>";
		
		sHtml+="</form>";
		
		$('#dl_tmp5').remove();
		$('body').append(sHtml);
		
// 		if(file_type == "디렉토리"){
// 			dlPop01('dl_tmp5',"폴더 복사",310,50,false);
// 		}else{
// 			dlPop01('dl_tmp5',"파일 복사",310,50,false);
// 		}
		
// 		$("#btn_copy_exec").button().unbind("click").click(function(){
		
			var f = document.f_11;
			
			var file_name = "";
			
			for(var j=0; j<aSelRow.length; j++){
				file_name += "|";
				file_name += getCellValue(gridObj,aSelRow[j],'FILE_NAME');
			}
			
			if ( file_name != "" && file_name.substring(0, 1) == "|" ) {
				file_name = file_name.substring(1, file_name.length);
			}
			
			f.file_name.value 	= file_name;

			if ( target == "00" ) {
				f.ser_dir.value 	= $("#recevie01").find("input[name='ser_dir']").val();
				f.remote_dir2.value = $("#recevie01").find("input[name='remote_dir2']").val();
				f.host.value 		= $("#recevie01").find("input[name='host']").val();
				f.port.value 		= $("#recevie01").find("input[name='port']").val();
				f.remote_target.value 	= "right";
				
			} else if ( target == "01" ) {
				
				// 서버 -> 서버에서는 gridObj 가 두개 (1:send, 2:receive)
				if ( gridObj.id.indexOf("1") > 0 ) {
					f.ser_dir.value 	= $("#send01").find("input[name='ser_dir']").val();
					f.remote_dir1.value = $("#send01").find("input[name='remote_dir1']").val();
					f.host.value 		= $("#send01").find("input[name='host']").val();
					f.port.value 		= $("#send01").find("input[name='port']").val();
					f.remote_target.value 	= "left";
				} else if ( gridObj.id.indexOf("2") > 0 ) {
					f.ser_dir.value 	= $("#recevie01").find("input[name='ser_dir']").val();
					f.remote_dir2.value = $("#recevie01").find("input[name='remote_dir2']").val();
					f.host.value 		= $("#recevie01").find("input[name='host']").val();
					f.port.value 		= $("#recevie01").find("input[name='port']").val();
					f.remote_target.value 	= "right";
				}
				
			} else if ( target == "03" ) {
				f.ser_dir.value 	= $("#send_01").find("input[name='ser_dir']").val();
				f.remote_dir1.value = $("#send_01").find("input[name='remote_dir1']").val();
				f.host.value 		= $("#send_01").find("input[name='host']").val();
				f.port.value 		= $("#send_01").find("input[name='port']").val();
				f.remote_target.value 	= "left";
			}
			
			if(confirm("NULL Copy(을/를) 진행하시겠습니까?\n(모든 내용이 삭제됩니다.)")){
				try{viewProgBar(true);}catch(e){}
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=nullCopyCall";
				f.submit();
			}
			
			clearGridSelected(gridObj);
			$('#dl_tmp5').remove();
// 		});
	}
	
	
	function fn_approval(target, gridObj, aSelRow, file_name) {
		
		// 전송 추가
		var file_name 			= ""; 
		var file_size 			= "";
		var dir_yn 				= "";
		var hashcode			= "";
		var remote_dir1 		= $("#remote_dir1").val();			
		var target 				= '03';			
		var chk_name 			= "";			
		var tot_cnt 			= 0;
		var dir_cnt 			= 0;
		var max_file_size 		= "<%=ft_max_size%>";
		var tot_max_file_size 	= "<%=ft_max_size%>";
		var max_file_cnt 		= "${max_file_cnt}";
		var vmax_file_size 		= 0;
		var vtot_max_file_size 	= 0;
		var vmax_file_cnt 		= 0
		var recevie_owner		= $("#recevie01").find("input[name='user_id']").val();
		var file_permission 	= "";	
		var ft_permission_re    = "<%=ft_permission_re%>";
		
		if(target == "01" || target == "03"){ //server to server 이거나 server to pc
						
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj_2.id).data('grid').getSelectedRows();
			
			if(aSelRow.length>0){
				for(var i=0;i<aSelRow.length;i++){
					
					var file_nm = getCellValue(gridObj_2,aSelRow[i],'FILE_NAME');
					if(file_nm != ".."){
						var v_file_size = "";
							
						if(i>0) 
							file_name += "|";
						file_name += getCellValue(gridObj_2,aSelRow[i],'FILE_NAME'); //vidtem 선택된 파일명을 구분자 '|' 로 저장한다.
						
						if(i>0)
							file_size += "|";
						file_size += getCellValue(gridObj_2,aSelRow[i],'FILE_SIZE'); //vidtem 선택된 파일크기를 구분자 '|' 로 저장한다.
						
						if(i>0) 
							file_permission += "|";
						file_permission += getCellValue(gridObj_2,aSelRow[i],'FILE_PERMISSION'); //vidtem 선택된 파일권한을 구분자 '|' 로 저장한다.
						
						if(i>0)
							dir_yn += "|";
						dir_yn += getCellValue(gridObj_2,aSelRow[i],'DIR_YN'); //vidtem 선택된 파일 디렉토리를 구분자 '|' 로 저장한다.
						
						if(i>0)
							hashcode += "|";
						hashcode += getCellValue(gridObj_2,aSelRow[i],'FILE_HASH_CODE');
						
						if(getCellValue(gridObj_2,aSelRow[i],'DIR_YN') == "true"){
							++dir_cnt;
						}
						
						if(getCellValue(gridObj_2,aSelRow[i],'FILE_NAME') != ".."){
							++tot_cnt;
						}
						
						v_file_size = getCellValue(gridObj_2,aSelRow[i],'FILE_SIZE');
						v_file_size = v_file_size.replace(/\,/g, "");
						
						if(parseInt(v_file_size) > parseInt(max_file_size)){
							++vmax_file_size;
						}
						
						vtot_max_file_size += parseInt(v_file_size);
						vmax_file_size += parseInt(v_file_size);
					}
				}
				
				vmax_file_cnt = tot_cnt;
			}
			else{
				alert("전송될 파일을 선택해 주세요.");
				return;
			}
		}
		
		//if(isNullInput($('#TITLE'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
		
		if(target == "00"){		// pc -> server
			
			// PC에서 가져온 파일도 그리드 정보를 활용해서 체크 로직 진행 (2021.09.26 강명준)
			setGridSelectedRowsAll(gridObj_5);
			
			var gridObj_5_aSelRow = new Array;
			gridObj_5_aSelRow = $('#'+gridObj_5.id).data('grid').getSelectedRows();
			
			/*
	        if($("#folder_check").is(":checked")){
	        	console.log("folder checked");
				if(isNullInput($('#send00 #files_folder'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[파일]","") %>') ) return false;
	        }
	        else{
	        	console.log("files checked");
				if(isNullInput($('#send00 #files'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[파일]","") %>') ) return false;
	        }
			*/
			
			if ( gridObj_5_aSelRow.length == 0 ) {
				alert("전송할 파일을 선택해 주세요.");
				return;
			}
	        
			if(isNullInput($('#send00 #send_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
			if(isNullInput($('#send00 #send_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
			
			//if(isNullInput($('#recevie01 #remote_dir2'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받는곳]","") %>') ) return false;
			if(isNullInput($('#recevie01 #recevie_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[서버명]","") %>') ) return false;
			if(isNullInput($('#recevie01 #recevie_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[서버명]","") %>') ) return false;
		}
		else if(target == "01"){	// server -> server
			
			//if(isNullInput($('#send01 #remote_dir1'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
			if(isNullInput($('#send01 #send_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
			if(isNullInput($('#send01 #send_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
			
			//if(isNullInput($('#recevie01 #remote_dir2'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받는곳]","") %>') ) return false;
			if(isNullInput($('#recevie01 #recevie_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[서버명]","") %>') ) return false;
			if(isNullInput($('#recevie01 #recevie_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[서버명]","") %>') ) return false;
		}
		else if(target == "02"){	// pc -> pc
			if(isNullInput($('#send00 #files'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[파일]","") %>') ) return false;
			if(isNullInput($('#send00 #send_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
			if(isNullInput($('#send00 #send_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
			if(isNullInput($('#recevie00 #recevie_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받을대상]","") %>') ) return false;
			if(isNullInput($('#recevie00 #recevie_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받을대상]","") %>') ) return false;
			if(isNullInput($('#recevie00 #recevie_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받을대상]","") %>') ) return false;
		}
		else if(target == "03"){	//server -> pc
			
			//if(isNullInput($('#send01 #remote_dir1'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
			if(isNullInput($('#recevie01 #send_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
			if(isNullInput($('#recevie01 #send_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[보내는곳]","") %>') ) return false;
			//if(isNullInput($('#recevie00 #recevie_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받을대상]","") %>') ) return false;
			if(isNullInput($('#recevie01 #recevie_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받을대상]","") %>') ) return false;
			if(isNullInput($('#recevie01 #recevie_ip'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[받을대상]","") %>') ) return false;
		}
		
		if(target == "00" || target == "02"){	//pc->server, pc->pc
			
			var f = document.send00;
			
			//var target = $("select[name='target']").val();
			var title 			= $("#TITLE").val();
			var send_def_dir 	= "";
			var recevie_def_dir = "";
			
			if(target == "00"){
				var remote_dir = $("#recevie01").find("input[name='ser_dir']").val()+$("#recevie01").find("input[name='remote_dir2']").val();
				var recevie_cd = $("#recevie01").find("input[name='recevie_cd']").val();
				var recevie_ip = $("#recevie01").find("input[name='recevie_ip']").val();
				recevie_def_dir = $("#recevie01").find("input[name='ser_dir']").val();
				send_def_dir =  "/";
			}
			else if(target == "02"){
				var remote_dir = $("#recevie00").find("input[name='remote_dir2']").val();
				var recevie_cd = $("#recevie00").find("input[name='recevie_cd']").val();
				var recevie_ip = $("#recevie00").find("input[name='recevie_ip']").val();	
			}
			
			var file_seq = document.f_s.file_seq.value;
			if(file_seq != ""){
				f.file_seq.value = file_seq;
			}
			
			var file_cnt = 0;
			var vtot_max_file_size = 0;
			if($("#folder_check").is(":checked")){
				file_cnt = $("#files_folder")[0].files.length;
				for(var i=0;i<file_cnt;i++){
					var items = $("#files_folder")[0].files[i].size;
					if(parseInt(items) > parseInt(max_file_size)){
						++vmax_file_size;
					}
					vtot_max_file_size += parseInt(items);
				}
			}
			else{
				file_cnt = $("#files")[0].files.length;
				for(var i=0;i<file_cnt;i++){
					var items = $("#files")[0].files[i].size;
					if(parseInt(items) > parseInt(max_file_size)){
						++vmax_file_size;
					}
					vtot_max_file_size += parseInt(items);
				}
			}
			
			/*		
			if(vmax_file_size > 0){
				alert("전송할 단일 파일 용량이 기준값보다 초과 되었습니다.\n확인 후 다시 올려 주세요.\nMAX SIZE : " + max_file_size + "bytes  CURRENT SIZE : " + vtot_max_file_size);
				return;
			}
			*/
			
			if(vtot_max_file_size > parseInt(tot_max_file_size)){
				alert("전송할 전체 파일 용량이 기준값보다 초과 되었습니다.\n확인 후 다시 올려 주세요.\nMAX SIZE : " + max_file_size + " bytes  CURRENT SIZE : " + vtot_max_file_size + " bytes");
				return;
			}
			
			$("#send00").find("input[name='target']").val(target);
			$("#send00").find("input[name='title']").val(title);
			$("#send00").find("input[name='remote_dir2']").val(remote_dir);
			$("#send00").find("input[name='PROC']").val("INS");
			$("#send00").find("input[name='recevie_cd']").val(recevie_cd);
			$("#send00").find("input[name='recevie_ip']").val(recevie_ip);
			$("#send00").find("input[name='send_def_dir']").val(send_def_dir);
			$("#send00").find("input[name='recevie_def_dir']").val(recevie_def_dir);
			$("#send00").find("input[name='recevie_owner']").val(recevie_owner);
			$("#send00").find("input[name='file_permission']").val(ft_permission_re);

			if(recevie_nm_0 == null || recevie_nm_0 == '' || recevie_nm_0 == undefined){
				recevie_nm_0 = recevie_cd; 
			}
			
			if(recevie_cd != recevie_nm_0){
				alert("파일 전송은 한번에 하나의 서버로 전송 가능합니다.");
				return;
			} 

			// 전송 추가 후 그리드 내용 삭제
			for(var i=0;i<gridObj_5_aSelRow.length;i++) {
				delGridRow(gridObj_5, 0);
			}
							
			try{viewProgBar(true);}catch(e){}
			
			f.target = prcFrameId;
			f.action = "<%=sContextPath %>/works.do?c=c2002_p";
			f.submit();
			
			$("#send00").find("input[name='files']").val("");			//파일등록항목 클리어
			$("#send00").find("input[name='files_folder']").val("");	//파일등록항목 클리어

			if(target == "00"){
				clearGridSelected(gridObj_1);
			}
			
			f.files.select();
			document.selection.clear();
		}
		else if(target == "01" || target == "03"){		//server->server, server->pc
							
			if(vmax_file_cnt > parseInt(max_file_cnt)){
				alert("전송할 파일 개수가 기준갑보다 초과 되었습니다.\n확인 후 다시 올려 주세요.");
				return;
			}
			
			if(vmax_file_size > parseInt(max_file_size)){
				alert("전송할 단일 파일 용량이 기준값보다 초과 되었습니다.\n확인 후 다시 올려 주세요.");
				return;
			}
			
			if(vtot_max_file_size > parseInt(tot_max_file_size)){
				alert("전송할 전체 파일 용량이 기준값보다 초과 되었습니다.\n확인 후 다시 올려 주세요.");
				return;
			}
			
			var host 			= $("#recevie01").find("input[name='host']").val();
			var id 				= $("#recevie01").find("input[name='user_id']").val();
			var pwd 			= $("#recevie01").find("input[name='user_pwd']").val();
			var port 			= $("#recevie01").find("input[name='port']").val();
			var ser_trans_gb 	= $("#recevie01").find("input[name='ser_trans_gb']").val();
			var send_def_dir 	= "";
			var recevie_def_dir = "";
			var recevie_cd = "";
			
			$("#writeForm").find("input[name='host']").val(host);
			$("#writeForm").find("input[name='user_id']").val(id);
			$("#writeForm").find("input[name='user_pw']").val(pwd);
			$("#writeForm").find("input[name='port']").val(port);
			$("#writeForm").find("input[name='ser_trans_gb']").val(ser_trans_gb);
			$("#writeForm").find("input[name='recevie_owner']").val(recevie_owner);
							
			if(target == "01" || target == "03"){
				$("#writeForm").find("input[name='remote_dir1']").val($("#recevie01").find("input[name='ser_dir']").val()+$("#recevie01").find("input[name='remote_dir2']").val());
				$("#writeForm").find("input[name='send_ip']").val($("#recevie01").find("input[name='host']").val());
				$("#writeForm").find("input[name='send_cd']").val($("#recevie01").find("input[name='send_cd']").val());
				
				if(target == "03"){
				
					$("#writeForm").find("input[name='recevie_cd']").val('<%=s_user_cd%>');
					$("#writeForm").find("input[name='recevie_ip']").val($("#recevie01").find("input[name='recevie_ip']").val());
					$("#writeForm").find("input[name='remote_dir2']").val("/");
					send_def_dir = $("#recevie01").find("input[name='remote_dir2']").val();
					recevie_cd =$("#writeForm").find("input[name='recevie_cd']").val();
				}else if(target == "01"){
					$("#writeForm").find("input[name='recevie_cd']").val($("#recevie01").find("input[name='recevie_cd']").val());
					$("#writeForm").find("input[name='recevie_ip']").val($("#recevie01").find("input[name='recevie_ip']").val());
					$("#writeForm").find("input[name='remote_dir2']").val($("#recevie01").find("input[name='ser_dir']").val()+$("#recevie01").find("input[name='remote_dir2']").val());
					send_def_dir = $("#recevie01").find("input[name='remote_dir2']").val();
					recevie_def_dir = $("#recevie01").find("input[name='ser_dir']").val();
					recevie_cd =$("#writeForm").find("input[name='recevie_cd']").val();
				}
			}
			//alert("remote_dir1:::"+$("#writeForm").find("input[name='remote_dir1']").val());
			$("#writeForm").find("input[name='file_name']").val(file_name); //vidtem 선택된 파일명 셋팅
			$("#writeForm").find("input[name='file_size']").val(file_size);
			$("#writeForm").find("input[name='dir_yn']").val(dir_yn);
			$("#writeForm").find("input[name='hashcode']").val(hashcode);
			$("#writeForm").find("input[name='target']").val(target);
			$("#writeForm").find("input[name='title']").val($("#TITLE").val());
			$("#writeForm").find("input[name='send_def_dir']").val(send_def_dir);
			$("#writeForm").find("input[name='recevie_def_dir']").val(recevie_def_dir);
			
			var isTrans = "N";
			
//			if(dir_cnt > 0){
//				if(tot_cnt > dir_cnt){
//					if(confirm("디렉토리 전송은 할수 없습니다.\n디렉토리를 제외한 파일을 전송하시겠습니까?")){
//						isTrans = "Y";	
//					}
//				}else{
//					alert("디렉토리 전송은 할수 없습니다.");
//					return;
//				}
//			}else{
//				isTrans = "Y";	
//			}

			if(dir_cnt > 1){
				alert("디렉토리는 2개 이상 전송은 할수 없습니다.");
				return;
			}
			isTrans = "Y";
			
			
			if(recevie_nm_0 == null || recevie_nm_0 == '' || recevie_nm_0 == undefined){
				recevie_nm_0 = recevie_cd; 
			}
			
			if(recevie_cd != recevie_nm_0){
				alert("파일 전송은 한번에 하나의 서버로 전송 가능합니다.");
				return;
			} 
			
			if("03" != target){
				if(confirm("파일 권한을 유지하시겠습니까?")){
					$("#writeForm").find("input[name='file_permission']").val(file_permission);
				}else{
					$("#writeForm").find("input[name='file_permission']").val(ft_permission_re);
				}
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
		
	}
	function getApproval(){
		
		console.log("<<<<<<< attachSerTransfer : 결재요청 >>>>>>>");
		
		//var tot_cnt = $("#approvalForm").find("input[name='TOT_CNT']").val();
		//alert(tot_cnt);
		//if(tot_cnt > 0){
			if(confirm("결재요청을 하시겠습니까?\n결재요청을 하면 파일내용을 수정하실 수 없습니다.")){
				try{viewProgBar(true);}catch(e){}
				
				//$("#btn_write").hide();		//파일추가 버튼
				//$("#btn_approval").hide();
				//$("#btn_alldel").hide();
				//var target = $("select[name='target']").val();
				var target = '03';
				
				//$("#approvalForm").find("input[name='FILE_SEQ']").val();
				$("#approvalForm").find("input[name='TRANS_GB']").val(target);
				$("#approvalForm").find("input[name='PROC']").val("TRANS_UPDATE"); // vidtem test
				$("#approvalForm").attr("target", prcFrameId);
				$("#approvalForm").attr("action", "<%=sContextPath %>/works.do?c=c2003_p");
				$("#approvalForm").submit();
			}
		//}else{
		//	alert("요청하실 파일을 추가해 주세요.");
		//	return;
		//}
	}
	
	function fn_fileView_log(target, gridObj, aSelRow) {
		
		var sHtml="<div id='dl_tmp3' style='overflow:hidden;display:none;padding:0;'>";
		sHtml+="<form id='f_7' name='f_7' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' name='file_name' 		id='file_name'/>";
		sHtml+="<input type='hidden' name='ser_dir' 		id='ser_dir'/>";
		sHtml+="<input type='hidden' name='remote_dir2' 	id='remote_dir2'/>";
		sHtml+="<input type='hidden' name='host' 			id='host'/>";
		sHtml+="<input type='hidden' name='port' 			id='port'/>";
		sHtml+="<input type='hidden' name='tail' 			id='tail'/>";
		sHtml+="<input type='hidden' name='ser_os' 			id='ser_os'/>";
		sHtml+="<input type='hidden' name='agt_home' 		id='agt_home'/>";
		sHtml+="<table style='width:100%;height:90px;;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;height:100%;width:100%;'>";
		sHtml+="<table style='width:100%;height:100%;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;'>";
		sHtml+="</td></tr>";
		sHtml+="</table>";
		
		sHtml+="</td></tr></table>";
		
		sHtml+="</form>";
		
		$('#dl_tmp3').remove();
		$('body').append(sHtml);
		//dlPop01('dl_tmp3',"파일 조회(문자열검색)",700,700,false);
		
		var f = document.f_7;
		
		var file_name = "";
		
		if(aSelRow.length > 1){
			alert("조회할 파일을 1개만 선택하십시오.");
			return
		}
		for(var j=0; j<aSelRow.length; j++){ 
			file_name += "|";
			file_name += getCellValue(gridObj,aSelRow[j],'FILE_NAME');
		}
		
		if ( file_name != "" && file_name.substring(0, 1) == "|" ) {
			file_name = file_name.substring(1, file_name.length);
		}
		
		f.file_name.value 	= file_name;
		f.tail.value		= "true";

		if ( target == "00" ) {
			f.ser_dir.value 	= $("#recevie01").find("input[name='ser_dir']").val();
			f.remote_dir2.value = $("#recevie01").find("input[name='remote_dir2']").val();
			f.host.value 		= $("#recevie01").find("input[name='host']").val();
			f.port.value 		= $("#recevie01").find("input[name='port']").val();
			f.ser_os.value		= $("#recevie01").find("input[name='ser_os']").val();
			f.agt_home.value	= $("#recevie01").find("input[name='agt_home']").val();
			
		} else if ( target == "01" ) {
			
			// 서버 -> 서버에서는 gridObj 가 두개 (1:send, 2:receive)
			if ( gridObj.id.indexOf("1") > 0 ) {
				f.ser_dir.value 	= $("#send01").find("input[name='ser_dir']").val();
				f.remote_dir2.value = $("#send01").find("input[name='remote_dir1']").val();
				f.host.value 		= $("#send01").find("input[name='host']").val();
				f.port.value 		= $("#send01").find("input[name='port']").val();
				f.ser_os.value		= $("#send01").find("input[name='ser_os']").val();
			} else if ( gridObj.id.indexOf("2") > 0 ) {
				f.ser_dir.value 	= $("#recevie01").find("input[name='ser_dir']").val();
				f.remote_dir2.value = $("#recevie01").find("input[name='remote_dir2']").val();
				f.host.value 		= $("#recevie01").find("input[name='host']").val();
				f.port.value 		= $("#recevie01").find("input[name='port']").val();
				f.ser_os.value		= $("#recevie01").find("input[name='ser_os']").val();
				f.agt_home.value	= $("#recevie01").find("input[name='agt_home']").val();
			}
			
		} else if ( target == "03" ) {
			f.ser_dir.value 	= $("#send_01").find("input[name='ser_dir']").val();
			f.remote_dir2.value = $("#send_01").find("input[name='remote_dir1']").val();
			f.host.value 		= $("#send_01").find("input[name='host']").val();
			f.port.value 		= $("#send_01").find("input[name='port']").val();
			f.ser_os.value		= $("#send_01").find("input[name='ser_os']").val();
		}

		top.popAttachSerTransfer_log(f.file_name.value, f.ser_dir.value, f.remote_dir2.value, f.host.value, f.port.value, f.tail.value, f.ser_os.value, f.agt_home.value);

	}
	
</script>
