<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;

	String aGb[] = null;
	
	List<CommonBean> deptList		= (List)request.getAttribute("deptList");
	List<CommonBean> dutyList		= (List)request.getAttribute("dutyList");
	List<CommonBean> groupList		= (List)request.getAttribute("groupList");
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	
</form>


<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
					<span><%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.01.GB.0108") %></span>
				</div>
			</h4>		
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<input type='hidden' name='flag' id='flag' />
		
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>			
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div style='float:left;'>
						<span id='btn_insa_sync' style='display:none' >인사동기화</span>
					</div>
				
					<span id='btn_ins' >저장</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<div id="dl_group" style="overflow:hidden;display:none;padding:0;">
  <div style="width:100%;height:350px;">
    <div id="ly_g_groupList" style="width:100%;height:100%;">
      <div id="g_groupList" class="ui-widget-header ui-corner-all" style="width:100%;height:100%;"></div>
    </div>
  </div>

  <h5 class="ui-widget-header ui-corner-all">
    <div align="right" class="btn_area_s">
      <button type="button" id="btn_group_ok" class="btn-dark-gray">선택</button>
      <button type="button" id="btn_group_cancel" class="btn-light-gray">취소</button>
    </div>
  </h5>
</div>

<script>
	
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
	   		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내용',width:200,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll : false
	};
	
	$(document).ready(function(){
		
		viewGrid_1(gridObj,"ly_"+gridObj.id);
		initGridEdit(gridObj);
		
		$( "#btn_ins" ).button().unbind('click').click(function(){
			
			if( isNullInput($('#user_id'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[아이디]","") %>') ) return false;
			if( isNullInput($('#user_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[이름]","") %>') ) return false;
			//if( isNullInput($('#user_email'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[이메일]","") %>') ) return false;
			//if( isNullInput($('#user_hp'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[핸드폰]","") %>') ) return false;
			//if( isNullInput($('#user_phone'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내선번호]","") %>') ) return false;
			
			if( isNullInput($('#user_pw'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[비밀번호]","") %>') ) return false;
			
			// 패스워드 정책 일단 제거
			/*
			if(!isPw($('#user_pw').val())){
				alert('<%=CommonUtil.getMessage("ERROR.09") %>');
				return false;
			}		
			*/
			$('#user_pw').val(toSha256($('#user_pw').val(),trim($('#user_id').val())));
			
			
			$('#user_id').val( trim($('#user_id').val()) );
			
			goPrc('ins');
			$('#user_pw').val('');
		});
		
		<%if("Y".equals(CommonUtil.getMessage("SITE.SYNC.USER.YN"))){%>
		$( "#btn_insa_sync" ).show().button().unbind('click').click(function(){
			if(confirm('인사동기화를 실행합니다. 실행하시겠습니까?')) goPrc('insa_sync');
		});
		<%}%>
	});
	
	function initGridEdit(gridObj){
		var sTmp = "";
		
		var rowsObj = new Array();
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"아이디 <span style='color:red;'>*</span>",'c_2':"<div class='gridInput_area' ><input type='text' name='user_id' id='user_id' class='ime_disabled' style='width:100%;'></div>"	
		});
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"비밀번호 <span style='color:red;'>*</span>",'c_2':"<div class='gridInput_area' ><input type='password' name='user_pw' id='user_pw' style='width:100%;'></div>"	
		});
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"이 름 <span style='color:red;'>*</span>",'c_2':"<div class='gridInput_area' ><input type='text' name='user_nm' id='user_nm' style='width:100%;'></div>"	
		});
		sTmp = "";
		sTmp += "<div ><select name='user_gb' id='user_gb' style='width:100%;'>";
		<%
			aGb = CommonUtil.getMessage("USER.GB").split(",");
			for(int i=0;i<aGb.length;i++){
				out.println("sTmp += \"<option value='"+aGb[i]+"'>"+CommonUtil.getMessage("USER.GB."+aGb[i])+"</option>\"");
			}
		%>
		sTmp += "</select></div>";
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"구 분 <span style='color:red;'>*</span>",'c_2':sTmp	
		});
		
		sTmp = "";
		sTmp += "<div  ><select name='dept_cd' id='dept_cd' style='width:100%;'>";
		<%
			for(int i=0;i<deptList.size();i++){
				CommonBean bean = deptList.get(i);
				out.println("sTmp += \"<option value='"+CommonUtil.isNull(bean.getDept_cd())+"'>"+CommonUtil.isNull(bean.getDept_nm())+"</option>\"");
			}
		%>
		sTmp += "</select></div>";
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"부 서 <span style='color:red;'>*</span>",'c_2':sTmp	
		});
		sTmp = "";
		sTmp += "<div  ><select name='duty_cd' id='duty_cd' style='width:100%;'>";
		<%
			for(int i=0;i<dutyList.size();i++){
				CommonBean bean = dutyList.get(i);
				out.println("sTmp += \"<option value='"+CommonUtil.isNull(bean.getDuty_cd())+"'>"+CommonUtil.isNull(bean.getDuty_nm())+"</option>\"");
			}
		%>
		sTmp += "</select></div>";
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"직 책 <span style='color:red;'>*</span>",'c_2':sTmp
		});
		
// 		sTmp = "";
// 		sTmp += "<div  ><select name='group_cd' id='group_cd' style='width:100%;'>";
// 		sTmp += "<option value=''>선택</option>";
<%-- 		<% --%>
// 			for(int i=0;i<groupList.size();i++){
// 				CommonBean bean = groupList.get(i);
// 				out.println("sTmp += \"<option value='"+CommonUtil.isNull(bean.getGroup_cd())+"'>"+CommonUtil.isNull(bean.getGroup_nm())+"</option>\"");
// 			}
<%-- 		%> --%>
// 		sTmp += "</select></div>";
// 		rowsObj.push({'grid_idx':rowsObj.length
// 			,'c_1':" 그룹 <span style=''></span>",'c_2':sTmp	
// 		});
		
		sTmp = "";
		sTmp += '<div style="display:flex; align-items:center;">';
		sTmp += '<input type="text" id="groupDisplay" readonly style="width:85%; background:#f9f9f9;" placeholder="선택된 그룹 표시" />';
		sTmp += '<input type="hidden" name="group_cd" id="group_cd" />';
		sTmp += '<button type="button" id="btn_group_select" class="btn-dark-gray">선택</button>';
		sTmp += '</div>';
		
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':" 그룹 <span style=''></span>",'c_2':sTmp	
		});
		
		
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"이메일",'c_2':"<div class='gridInput_area' ><input type='text' name='user_email' id='user_email' class='ime_disabled' style='width:100%;'></div>"	
		});
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"핸드폰",'c_2':"<div class='gridInput_area' ><input type='text' name='user_hp' id='user_hp' class='ime_disabled_num' style='width:100%;'></div>"	
		});
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"내선번호",'c_2':"<div class='gridInput_area' ><input type='text' name='user_phone' id='user_phone' class='ime_disabled' style='width:100%;'></div>"	
		});
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"허용아이피",'c_2':"<div class='gridInput_area' ><input type='text' name='allow_user_ip' id='allow_user_ip' class='ime_disabled' style='width:100%;'></div>"	
		});

		gridObj.rows = rowsObj;
		setGridRows(gridObj);
		
		initIme();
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
	
	$(document).off('click', '#btn_group_select').on('click', '#btn_group_select', function () {

	    dlPop01('dl_group', '그룹 선택', 400, 450, false);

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
	
</script>

