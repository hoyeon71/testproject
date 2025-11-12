<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ghayoun.works.repository.WorksDao" %>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<style>
/* 그룹 선택 팝업 버튼 영역 */
#dl_group .btn_area_s {
  text-align: right;               /* 오른쪽 정렬 */
  padding: 4px 8px !important;     /* 여백 축소 */
}

/* 버튼 크기 조정 */
#dl_group .btn_area_s button {
  height: 26px !important;         /* 살짝 낮게 */
  font-size: 12px !important;      /* 폰트 크기 축소 */
  padding: 2px 12px !important;    /* 내부 여백 축소 */
  margin-left: 4px !important;     /* 버튼 간격 */
  border-radius: 0 !important;     /* 라운드 제거 */
  box-shadow: none !important;     /* 그림자 제거 */
  min-width: 60px;
}
</style>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;


	String aGb[] = null;
	
	String s_dept_cd = CommonUtil.isNull(paramMap.get("s_dept_cd"));
	
	UserBean userDetail		= (UserBean)request.getAttribute("userDetail");
	
	List<CommonBean> deptList		= (List)request.getAttribute("deptList");
	List<CommonBean> dutyList		= (List)request.getAttribute("dutyList");
	List<CommonBean> groupList		= (List)request.getAttribute("groupList");
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' name='s_dept_cd' id='s_dept_cd' value='<%=s_dept_cd %>' />
	
	<input type='hidden' name='s_user_cd' id='s_user_cd' value='<%=userDetail.getUser_cd() %>' />
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div id='ly_title' class='title_area' >
					<span><%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.01.GB.0103") %></span>
				</div>
			</h4>		
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<input type='hidden' name='flag' id='flag' />
				<input type='hidden' name='user_cd' id='user_cd' value='<%=userDetail.getUser_cd() %>' />
				<input type='hidden' name='user_pw' id='user_pw' />
				<input type='hidden' name='user_pw_rsa' id='user_pw_rsa' />
			
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<span id='btn_modify_pw' style='display:none'>비밀번호변경</span>
					<span id='btn_modify' style='display:none'>편집</span>
					<span id='btn_del' style='display:none'>삭제</span>
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>저장</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<div id="dl_pw" style='overflow:hidden;display:none;padding:0;'>
	<div id="g_pw" class="ui-widget-header ui-corner-all" style='width:300px;height:104px;'></div>
			
	<h5 class="ui-widget-header ui-corner-all" >
		<div align='right' class='btn_area_s' >
			<div style='padding-top:5px;float:left;color:red;'>* 8자리이상 (영문,숫자,특수문자 조합)</div>
			<span id='btn_pw' >변경</span>
		</div>
	</h5>
</div>

<div id="dl_group" style="overflow:hidden;display:none;padding:0;">
  <div style="width:100%;height:350px;">
    <div id="ly_g_groupList" style="width:100%;height:100%;">
      <div id="g_groupList" class="ui-widget-header ui-corner-all" style="width:100%;height:100%;"></div>
    </div>
  </div>

  <div class="ui-widget-header ui-corner-all" style="margin-top:0;padding:4px 6px;">
    <div align="right" class="btn_area_s">
      <button type="button" id="btn_group_ok" class="ui-button ui-widget ui-state-default ui-corner-all ui-button-text-only">선택</button>
      <button type="button" id="btn_group_cancel" class="ui-button ui-widget ui-state-default ui-corner-all ui-button-text-only">취소</button>
    </div>
  </div> 
</div>



<script>
	var group_nm = "<%=CommonUtil.isNull(userDetail.getGroup_nm()) %>";
	if(!group_nm) group_nm = 'N/A';
	
	var initGroupCd = "<%=CommonUtil.isNull(userDetail.getGroup_cd())%>";
	var initGroupNm = "<%=CommonUtil.isNull(userDetail.getGroup_nm())%>";
	
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
		  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구 분',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'} 
		   		,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내 용 ',width:200,headerCssClass:'cellCenter'}
		   		
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		]
		,rows:[
	    		 {grid_idx:0,c_1:'아이디 <span style="color:red;">*</span>',c_2:'<%=CommonUtil.isNull(userDetail.getUser_id()) %>'}
				,{grid_idx:1,c_1:'이 름 <span style="color:red;">*</span>',c_2:'<%=CommonUtil.isNull(userDetail.getUser_nm()) %>'}
				,{grid_idx:2,c_1:'구 분 <span style="color:red;">*</span>',c_2:'<%=CommonUtil.getMessage("USER.GB."+userDetail.getUser_gb()) %>'}
				,{grid_idx:3,c_1:'부 서 <span style="color:red;">*</span>',c_2:'<%=CommonUtil.isNull(userDetail.getDept_nm()) %>'}
				,{grid_idx:4,c_1:'직 책 <span style="color:red;">*</span>',c_2:'<%=CommonUtil.isNull(userDetail.getDuty_nm()) %>'}
				,{grid_idx:5,c_1:'그 룹 <span style=""></span>',c_2:group_nm} 
				,{grid_idx:6,c_1:'결재권자',c_2:'<%=CommonUtil.isNull(userDetail.getApproval_auth_yn()) %>'}
				,{grid_idx:7,c_1:'(파일전송)삭제권한',c_2:'<%=CommonUtil.isNull(userDetail.getRemote_remove_yn()) %>'}
				,{grid_idx:8,c_1:'계정사용여부',c_2:'<%=CommonUtil.isNull(userDetail.getUse_yn()) %>'}    
				,{grid_idx:9,c_1:'이메일',c_2:'<%=CommonUtil.isNull(userDetail.getUser_email()) %>'}
				,{grid_idx:10,c_1:'핸드폰',c_2:'<%=CommonUtil.isNull(userDetail.getUser_hp()) %>'}
				,{grid_idx:11,c_1:'내선번호',c_2:'<%=CommonUtil.isNull(userDetail.getUser_phone()) %>'} 
				,{grid_idx:12,c_1:'금지어(파일전송)',c_2:'<%=CommonUtil.isNull(userDetail.getFt_fb_word()) %>'}
				,{grid_idx:13,c_1:'금지명령어(작업)',c_2:'<%=CommonUtil.isNull(userDetail.getFb_cmd()) %>'}   
				,{grid_idx:14,c_1:'허용아이피',c_2:'<%=CommonUtil.isNull(userDetail.getAllow_user_ip()) %>'}
				,{grid_idx:15,c_1:'최종로그인',c_2:'<%=CommonUtil.getDateFormat(1,userDetail.getLogin_last_date()) %>'}
	    		
	    ]
		,vscroll : false
	};
	
	$(document).ready(function(){
		$( "#btn_modify_pw" ).show();
		$( "#btn_modify" ).show();
		$( "#btn_del" ).show();
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_lock' title='잠금설정' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_approval' title='결재권자설정' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		<%if("N".equals(userDetail.getUse_yn())){%>
		$('#icon_lock').button({icons:{primary:'ui-icon-locked'},text:false}).click(function(e){
			if(confirm('해당사용자의 [잠금상태]를 해제합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) goPrc('use_y');
		});
		<%}else{%>
		$('#icon_lock').button({icons:{primary:'ui-icon-unlocked'},text:false}).click(function(e){
			if(confirm('해당사용자를 [잠금상태]로 전환합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) goPrc('use_n');
		});
		<%}%>
		
		<%if("N".equals(userDetail.getApproval_auth_yn())){%>
		$('#icon_approval').button({icons:{primary:'ui-icon-minus'},text:false}).click(function(e){
			if(confirm('해당사용자를 [결재권자]로 등록합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) goPrc('approval_auth_y');
		});
		<%}else{%>
		$('#icon_approval').button({icons:{primary:'ui-icon-person'},text:false}).click(function(e){
			if(confirm('해당사용자의 [결재권자]등록을 해제합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) goPrc('approval_auth_n');
		});
		<%}%>
		
		$( "#btn_modify" ).button().unbind('click').click(function(){
			$(this).hide();
			$( "#btn_modify_pw" ).hide();
			$( "#btn_del" ).hide();
			$( "#btn_cancel" ).show();
			$( "#btn_udt" ).show();
			
			var sTmp = "";
			
			sTmp = "";
			sTmp += "<div ><select name='user_gb' id='user_gb' style='width:100%;'>"
			<%
				aGb = CommonUtil.getMessage("USER.GB").split(",");
				for(int i=0;i<aGb.length;i++){
					out.println("sTmp += \"<option value='"+aGb[i]+"'>"+CommonUtil.getMessage("USER.GB."+aGb[i])+"</option>\"");
				}
			%>
			sTmp += "</select></div>";
			setCellValue(gridObj,2,'c_2',sTmp);  
			
			sTmp = "";
			sTmp += "<div  ><select name='dept_cd' id='dept_cd' style='width: 100%;'>"
			<%
				for(int i=0;i<deptList.size();i++){
					CommonBean bean = deptList.get(i);
					out.println("sTmp += \"<option value='"+CommonUtil.isNull(bean.getDept_cd())+"'>"+CommonUtil.isNull(bean.getDept_nm())+"</option>\"");
				}
			%>
			sTmp += "</select></div>";
			setCellValue(gridObj,3,'c_2',sTmp);
			
			sTmp = "";
			sTmp += "<div  ><select name='duty_cd' id='duty_cd' style='width: 100%;'>";
			<%
				for(int i=0;i<dutyList.size();i++){
					CommonBean bean = dutyList.get(i);
					out.println("sTmp += \"<option value='"+CommonUtil.isNull(bean.getDuty_cd())+"'>"+CommonUtil.isNull(bean.getDuty_nm())+"</option>\"");
				}
			%>
			sTmp += "</select></div>";
			setCellValue(gridObj,4,'c_2',sTmp);
			
// 			sTmp = "";
// 			sTmp += "<div  ><select name='group_cd' id='group_cd' style='width: 100%;'>";
// 			sTmp += "<option value=''>선택</option>";
<%-- 			<% --%>
// 				for(int i=0;i<groupList.size();i++){
// 					CommonBean bean = groupList.get(i);
//      				out.println("sTmp += \"<option value='"+CommonUtil.isNull(bean.getGroup_cd())+"'>"+CommonUtil.isNull(bean.getGroup_nm())+"</option>\""); 
// 				}
<%-- 			%> --%>
// 			sTmp += "</select></div>";
// 			setCellValue(gridObj,5,'c_2',sTmp);

			sTmp = "";
			sTmp += '<div style="display:flex; align-items:center;">';
			sTmp += '<input type="text" id="groupDisplay" readonly style="width:85%; background:#f9f9f9;" placeholder="선택된 그룹 표시" />';
			sTmp += '<input type="hidden" name="group_cd" id="group_cd" />';
			sTmp += '<button type="button" id="btn_group_select" class="btn-dark-gray">선택</button>';
			sTmp += '</div>';
			
			setCellValue(gridObj,5,'c_2',sTmp);
			
			sTmp = "";
			sTmp += "<div  ><select name='remote_remove_yn' id='remote_remove_yn' style='width: 100%;'>";
			sTmp += "<option value=''>선택</option>";
			sTmp += "<option value='Y'>Y</option>";
			sTmp += "<option value='N'>N</option>";
			sTmp += "</select></div>";
			setCellValue(gridObj,7,'c_2',sTmp); 
			
			setCellValue(gridObj,9,'c_2',"<div class='gridInput_area' ><input type='text' name='user_email' id='user_email' class='ime_disabled' style='width: 100%;'></div>");
			setCellValue(gridObj,10,'c_2',"<div class='gridInput_area' ><input type='text' name='user_hp' id='user_hp' class='ime_disabled_num' style='width: 100%;'></div>");
			setCellValue(gridObj,11,'c_2',"<div class='gridInput_area' ><input type='text' name='user_phone' id='user_phone' class='ime_disabled' style='width: 100%;'></div>");
			setCellValue(gridObj,12,'c_2',"<div class='gridInput_area' ><input type='text' name='ft_fb_word' id='ft_fb_word' class='ime_disabled' style='width: 100%;'></div>");
			setCellValue(gridObj,13,'c_2',"<div class='gridInput_area' ><input type='text' name='fb_cmd' id='fb_cmd' class='ime_disabled' style='width: 100%;'></div>"); 
			setCellValue(gridObj,14,'c_2',"<div class='gridInput_area' ><input type='text' name='allow_user_ip' id='allow_user_ip' class='ime_disabled' style='width: 100%;'></div>"); 
			
			setCellValueRowsEnd(gridObj);
			initIme();
			
			setSelectedValue(document.getElementById('user_gb'),'<%=CommonUtil.isNull(userDetail.getUser_gb()) %>');
			$('#user_email').val('<%=CommonUtil.isNull(userDetail.getUser_email()) %>');
			$('#user_hp').val('<%=CommonUtil.isNull(userDetail.getUser_hp()) %>');
			$('#user_phone').val('<%=CommonUtil.isNull(userDetail.getUser_phone()) %>');
			$('#ft_fb_word').val('<%=CommonUtil.isNull(userDetail.getFt_fb_word()) %>');
			$('#fb_cmd').val('<%=CommonUtil.isNull(userDetail.getFb_cmd()) %>'); 
			setSelectedValue(document.getElementById('dept_cd'),'<%=CommonUtil.isNull(userDetail.getDept_cd()) %>');
			setSelectedValue(document.getElementById('duty_cd'),'<%=CommonUtil.isNull(userDetail.getDuty_cd()) %>');
			$('#groupDisplay').val(initGroupNm);
			$('#group_cd').val(initGroupCd);
			$('#allow_user_ip').val('<%=CommonUtil.isNull(userDetail.getAllow_user_ip()) %>');
			setSelectedValue(document.getElementById('remote_remove_yn'),'<%=CommonUtil.isNull(userDetail.getRemote_remove_yn()) %>');
		});
		
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			goSearch();
		});
		
		$( "#btn_udt" ).button().unbind('click').click(function(){
			
			//if( isNullInput($('#user_email'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[이메일]","") %>') ) return false;
			//if( isNullInput($('#user_hp'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[핸드폰]","") %>') ) return false;
			//if( isNullInput($('#user_phone'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[전화번호]","") %>') ) return false;
			
			goPrc('udt');
		});
		
		$( "#btn_del" ).button().unbind('click').click(function(){
			
			if(confirm('<%=CommonUtil.getMessage("DEBUG.07") %>')) goPrc('del');
		});
		
		$( "#btn_modify_pw" ).button().unbind('click').click(function(){
			
			var gridObj_s = {
				id : "g_pw"
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'user_pw_1',id:'user_pw_1',name:'비밀번호',width:140,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'user_pw_2',id:'user_pw_2',name:'비밀번호확인',width:140,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					   	
					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				]
				,rows:[]
			};
			
			viewGrid_1(gridObj_s,null);
			
			var rowsObj = new Array();
			rowsObj.push({
				grid_idx:0
				
				,user_pw_1:"<div class='gridInput_area' ><input type='password' id='user_pw_1' name='user_pw_1' style='width:100%' /></div>"
				,user_pw_2:"<div class='gridInput_area' ><input type='password' id='user_pw_2' name='user_pw_2' style='width:100%' /></div>"	
			});
			gridObj_s.rows = rowsObj;
			setGridRows(gridObj_s);
			
			initIme();
			
			dlPop01('dl_pw','비밀번호변경',300,150,false);
			
			$( "#btn_pw" ).button().unbind('click').click(function(){
				
				if( isNullInput($('#user_pw_1'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[비밀번호]","") %>') ) return false;
				if( isNullInput($('#user_pw_2'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[비밀번호확인]","") %>') ) return false;
				
				if($('#user_pw_1').val()!=$('#user_pw_2').val()){
					alert('비밀번호와 확인번호가 맞지 않습니다.');
					return false;
				}else{
					
					// 패스워드 정책 일단 제거
					/*
					if(!isPw($('#user_pw_1').val())){
						alert('<%=CommonUtil.getMessage("ERROR.09") %>');
						return false;
					}
					*/
					
					var rsa = new RSAKey();
					rsa.setPublic("<%=SS_PUBKEY_MOD %>", "<%=SS_PUBKEY_EXP %>");
					
					$('#user_pw_rsa').val(rsa.encrypt($('#user_pw_1').val()));
					
					$('#user_pw').val(toSha256($('#user_pw_1').val(),'<%=CommonUtil.isNull(userDetail.getUser_id()) %>'));
				}
				goPrc('udt_pw');
			});
		});
		
		
		$(document).off('click', '#btn_group_select').on('click', '#btn_group_select', function () {

		    dlPop01('dl_group', '그룹 선택', 310, 250, false);

		    setTimeout(function () {
		        var gridGroup = {
		            id: "g_groupList",
		            colModel: [
		                {formatter:gridCellNoneFormatter, field:'group_nm', id:'group_nm', name:'그룹명', width:300, headerCssClass:'cellCenter', cssClass:'cellLeft'},
		                {formatter:gridCellNoneFormatter, field:'group_cd', id:'group_cd', name:'group_cd', width:0, headerCssClass:'cellHid', cssClass:'cellHid'},
		                {formatter:gridCellNoneFormatter, field:'grid_idx', id:'grid_idx', name:'grid_idx', width:0, headerCssClass:'cellHid', cssClass:'cellHid'}
		            ],
		            rows: [],
		            vscroll: false
		        };

		        $('#ly_g_groupList').css({width:'100%', height:'350px', display:'block'});
		        $('#g_groupList').css({width:'100%', height:'100%', display:'block'});

		        viewGridChk_1(gridGroup, 'ly_' + gridGroup.id);

		        // ✅ 기존 선택된 group_cd 값 읽기
		        var selectedCodes = ($('#group_cd').val() || '').split(',');
		        var groupRows = [];

		        // ✅ JSP에서 그룹 목록 생성
		        <% for (int i = 0; i < groupList.size(); i++) {
		             CommonBean bean = groupList.get(i);
		             String cd = CommonUtil.isNull(bean.getGroup_cd());
		             String nm = CommonUtil.isNull(bean.getGroup_nm());
		        %>
		            groupRows.push({
		                grid_idx: <%=i%>,
		                group_cd: "<%=cd%>",
		                group_nm: "<%=nm%>"
		            });
		        <% } %>

		        gridGroup.rows = [];
		        for (var i = 0; i < groupRows.length; i++) {
		            var row = groupRows[i];
		            var checked = (selectedCodes.indexOf(row.group_cd) !== -1);
		            var newRow = $.extend({}, row, { checked: checked });
		            gridGroup.rows.push(newRow);
		        }

		        setGridRows(gridGroup);

		        var grid = $('#'+gridGroup.id).data('grid');
		        var dataView = $('#'+gridGroup.id).data('dataView');

		        if (dataView) {
		            dataView.setItems(gridGroup.rows, 'grid_idx');
		        }

		        if (grid) {
		            var selectedIndexes = [];
		            for (var i = 0; i < gridGroup.rows.length; i++) {
		                if (gridGroup.rows[i].checked) selectedIndexes.push(i);
		            }

		            if (selectedIndexes.length > 0) {
		                grid.setSelectedRows(selectedIndexes);
		            }

		            grid.invalidateAllRows();
		            grid.render();
		            grid.resizeCanvas();
		        }
		    }, 200);
		});
		
		$(document).off('click', '#btn_group_ok').on('click', '#btn_group_ok', function() {
		    var names = [];
		    var codes = [];

		    var grid = $('#g_groupList').data('grid');
		    var dataView = $('#g_groupList').data('dataView');
		    var selectedRows = grid.getSelectedRows();
		    
		    for (var i = 0; i < selectedRows.length; i++) {
		        var idx = selectedRows[i];
		        var item = dataView.getItem(idx);
		        if (item) {
		            names.push(item.group_nm);
		            codes.push(item.group_cd);
		        }
		    }

		    $('#groupDisplay').val(names.join(', '));
		    $('#group_cd').val(codes.join(','));
		    
		    dlClose('dl_group');
		});

		$(document).off('click', '#btn_group_cancel').on('click', '#btn_group_cancel', function() {
		    dlClose('dl_group');
		});
		
		
	});
	
	function goSearch_new(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=a0103_n"; 
		f_s.submit();
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		
		var f_1 = document.f_1;
		
		f_1.flag.value = flag;
		
		try{viewProgBar(true);}catch(e){}
		f_1.target = prcFrameId;
		f_1.action = "<%=sContextPath %>/works.do?c=a0103_p"; 
		f_1.submit();
	}
	
</script>

