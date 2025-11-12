<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;

	String aGb[] = null;
	
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
					<span><%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.11.GB.1101") %></span>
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
					<span id='btn_connTest' >접속테스트</span>
					<span id='btn_ins' >저장</span>
				</div>
			</h4>
		</td>
	</tr>
</table>


<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구분',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내용',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		 		
			,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		]
		,rows:[]
		,vscroll : false
	};
	
	$(document).ready(function(){
		
		viewGrid_1(gridObj,"ly_"+gridObj.id);
		initGridEdit(gridObj);
		
		$( "#btn_ins" ).button().unbind('click').click(function(){
			
			if( isNullInput($('#db_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[디비코드]","") %>') ) return false;
			if( isNullInput($('#db_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[이름]","") %>') ) return false;
			if( isNullInput($('#db_remarks'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[설명]","") %>') ) return false;
			if( isNullInput($('#db_url'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[아이피]","") %>') ) return false;
			if( isNullInput($('#db_port'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[포트]","") %>') ) return false;
			if( isNullInput($('#db_inst'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[인스턴스]","") %>') ) return false;
			if( isNullInput($('#db_user_id'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[로그인 이름]","") %>') ) return false;
			if( isNullInput($('#db_user_pw'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[비밀번호]","") %>') ) return false;
			
			var rsa = new RSAKey();
			rsa.setPublic("<%=SS_PUBKEY_MOD %>", "<%=SS_PUBKEY_EXP %>");
			var s_db_user_pw = $('#db_user_pw').val();
			$('#db_user_pw').val(rsa.encrypt(s_db_user_pw));
			
			goPrc('ins');
			$('#db_user_pw').val(s_db_user_pw);
			
		});
		
		$( "#btn_connTest" ).button().unbind('click').click(function(){
			
			if( isNullInput($('#db_url'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[아이피]","") %>') ) return false;
			if( isNullInput($('#db_port'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[포트]","") %>') ) return false;
			if( isNullInput($('#db_inst'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[인스턴스]","") %>') ) return false;
			if( isNullInput($('#db_user_id'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[로그인 이름]","") %>') ) return false;
			if( isNullInput($('#db_user_pw'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[비밀번호]","") %>') ) return false;
			
			var rsa = new RSAKey();
			rsa.setPublic("<%=SS_PUBKEY_MOD %>", "<%=SS_PUBKEY_EXP %>");
			var s_db_user_pw = $('#db_user_pw').val();
			$('#db_user_pw').val(rsa.encrypt(s_db_user_pw));
			
			goConnTest();
			$('#db_user_pw').val(s_db_user_pw);
			
		});
	});
	
	function initGridEdit(gridObj){
		var sTmp = "";
		
		var rowsObj = new Array();
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"디비코드",'c_2':"<div class='gridInput_area' ><input type='text' name='db_cd' id='db_cd' class='ime_disabled' style='width:100%;'></div>"	
		});
		
		sTmp = "";
		sTmp += "<div ><select name='db_gb' id='db_gb' style='width:100%;'>";
		<%
			aGb = CommonUtil.getMessage("DB.GB").split(",");
			for(int i=0;i<aGb.length;i++){
				out.println("sTmp += \"<option value='"+aGb[i]+"'>"+CommonUtil.getMessage("DB.GB."+aGb[i])+"</option>\"");
			}
		%>
		sTmp += "</select></div>";
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"구 분",'c_2':sTmp	
		});
		
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"이 름",'c_2':"<div class='gridInput_area' ><input type='text' name='db_nm' id='db_nm' style='width:100%;'></div>"	
		});
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"설 명",'c_2':"<div class='gridInput_area' ><input type='text' name='db_remarks' id='db_remarks' style='width:100%;'></div>"	
		});
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"아이피",'c_2':"<div class='gridInput_area' ><input type='text' name='db_url' id='db_url' class='ime_disabled' style='width:100%;'></div>"	
		});
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"포 트",'c_2':"<div class='gridInput_area' ><input type='text' name='db_port' id='db_port' class='ime_disabled_num' style='width:100%;'></div>"	
		});
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"인스턴스",'c_2':"<div class='gridInput_area' ><input type='text' name='db_inst' id='db_inst' class='ime_disabled' style='width:100%;'></div>"	
		});
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"아이디",'c_2':"<div class='gridInput_area' ><input type='text' name='db_user_id' id='db_user_id' class='ime_disabled' style='width:100%;'></div>"	
		});
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"비밀번호",'c_2':"<div class='gridInput_area' ><input type='password' name='db_user_pw' id='db_user_pw' class='ime_disabled' style='width:100%;'></div>"	
		});
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"Charset",'c_2':"<div class='gridInput_area' ><input type='text' name='db_charset' id='db_charset' class='ime_disabled' style='width:100%;'></div>"	
		});
		
		//sTmp = "";
		//sTmp += "<div ><select name='db_st_gb' id='db_st_gb' style='width:100%;'>";
		<%
		//	aGb = CommonUtil.getMessage("DB.ST.GB").split(",");
		//	for(int i=0;i<aGb.length;i++){
		//		out.println("sTmp += \"<option value='"+aGb[i]+"'>"+CommonUtil.getMessage("DB.ST.GB."+aGb[i])+"</option>\"");
		//	}
		%>
		//sTmp += "</select></div>";
		//rowsObj.push({'grid_idx':rowsObj.length
		//	,'c_1':"소스/대상",'c_2':sTmp	
		//});
		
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
		f_1.action = "<%=sContextPath %>/works.do?c=a1101_p"; 
		f_1.submit();
	}
	
	function goConnTest(){
		
		var f_1 = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f_1.target = prcFrameId;
		f_1.action = "<%=sContextPath %>/works.do?c=a1101_connTest"; 
		f_1.submit();
	}
	
</script>

