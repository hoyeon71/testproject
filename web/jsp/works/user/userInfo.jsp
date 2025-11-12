<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;


	String aGb[] = null;
	
	UserBean userDetail		= (UserBean)request.getAttribute("userDetail");
	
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
					<span><%=CommonUtil.getMessage("CATEGORY.GB.01.GB.0101") %></span>
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
		<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
			<input type='hidden' name='flag' id='flag' />
			<input type='hidden' name='user_cd' id='user_cd' value='<%=userDetail.getUser_cd() %>' />
			<input type='hidden' name='user_gb' id='user_gb' value='<%=userDetail.getUser_gb() %>' />
			<input type='hidden' name='group_cd' id='group_cd' value='<%=userDetail.getGroup_cd() %>' />
			
			<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
		</form>			
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<span id='btn_modify'  style='display:none'>편집</span>
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>저장</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
		  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구 분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내 용 ',width:200,headerCssClass:'cellCenter'}
		   		
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		]
		,rows:[
	    		{grid_idx:0,c_1:'아이디 <span style="color:red;">*</span>',c_2:'<%=CommonUtil.isNull(userDetail.getUser_id()) %>'}
	    		,{grid_idx:1,c_1:'이 름 <span style="color:red;">*</span>',c_2:'<%=CommonUtil.isNull(userDetail.getUser_nm()) %>'}
	    		,{grid_idx:2,c_1:'구 분 <span style="color:red;">*</span>',c_2:'<%=CommonUtil.getMessage("USER.GB."+userDetail.getUser_gb()) %>'}
	    		,{grid_idx:3,c_1:'부 서 <span style="color:red;">*</span>',c_2:'<%=CommonUtil.isNull(userDetail.getDept_nm()) %>'}
	    		,{grid_idx:4,c_1:'직 책 <span style="color:red;">*</span>',c_2:'<%=CommonUtil.isNull(userDetail.getDuty_nm()) %>'}
	    		,{grid_idx:5,c_1:'그 룹 <span style=""></span>',c_2:'<%=CommonUtil.isNull(userDetail.getGroup_nm()) %>'} 
	    		,{grid_idx:6,c_1:'이메일',c_2:'<%=CommonUtil.isNull(userDetail.getUser_email()) %>'}
	    		,{grid_idx:7,c_1:'핸드폰',c_2:'<%=CommonUtil.isNull(userDetail.getUser_hp()) %>'}
	    		,{grid_idx:8,c_1:'내선번호',c_2:'<%=CommonUtil.isNull(userDetail.getUser_phone()) %>'}
	    		,{grid_idx:9,c_1:'허용아이피',c_2:'<%=CommonUtil.isNull(userDetail.getAllow_user_ip()) %>'}
	    		
	    ]
	};
	
	$(document).ready(function(){
		$( "#btn_modify" ).show();
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		
		viewGrid_1(gridObj,"ly_"+gridObj.id);
		
		$( "#btn_modify" ).button().unbind('click').click(function(){
			$(this).hide();
			$( "#btn_cancel" ).show();
			$( "#btn_udt" ).show();
			
			var sTmp = "";
			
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
			
			setCellValue(gridObj,6,'c_2',"<div class='gridInput_area' ><input type='text' name='user_email' id='user_email' class='ime_disabled' style='width: 100%;'></div>");
			setCellValue(gridObj,7,'c_2',"<div class='gridInput_area' ><input type='text' name='user_hp' id='user_hp' class='ime_disabled_num' style='width: 100%;'></div>");
			setCellValue(gridObj,8,'c_2',"<div class='gridInput_area' ><input type='text' name='user_phone' id='user_phone' class='ime_disabled' style='width: 100%;'></div>");
			
			setCellValueRowsEnd(gridObj);
			
			setSelectedValue(document.getElementById('dept_cd'),'<%=CommonUtil.isNull(userDetail.getDept_cd()) %>');
			setSelectedValue(document.getElementById('duty_cd'),'<%=CommonUtil.isNull(userDetail.getDuty_cd()) %>');
			$('#user_email').val('<%=CommonUtil.isNull(userDetail.getUser_email()) %>');
			$('#user_hp').val('<%=CommonUtil.isNull(userDetail.getUser_hp()) %>');
			$('#user_phone').val('<%=CommonUtil.isNull(userDetail.getUser_phone()) %>');
			
			initIme();
		});
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			goSearch();
		});
		
		$( "#btn_udt" ).button().unbind('click').click(function(){
			
			//if( isNullInput($('#user_email'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[이메일]","") %>') ) return false;
			//if( isNullInput($('#user_hp'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[핸드폰]","") %>') ) return false;
			//if( isNullInput($('#user_phone'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내선번호]","") %>') ) return false;
			
			goPrc('udt');
		});
		
		
	});
	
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
		f_1.action = "<%=sContextPath %>/works.do?c=c0101_p"; 
		f_1.submit();
	}
	
</script>

