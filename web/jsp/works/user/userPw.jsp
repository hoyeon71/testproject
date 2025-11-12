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

<form id="f_p" name="f_p" method="post" onsubmit="return false;">
	<input type='hidden' name='flag' id='flag' />
	<input type='hidden' name='user_cd' id='user_cd' value='<%=SS_USER_CD %>' />
	<input type='hidden' name='user_pw_org' id='user_pw_org' />
	<input type='hidden' name='user_pw' id='user_pw' />
	<input type='hidden' name='user_pw_rsa' id='user_pw_rsa' />
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
					<span><%=CommonUtil.getMessage("CATEGORY.GB.01.GB.0102") %></span>
				</div>
			</h4>		
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>		
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div style='padding-top:5px;float:left;color:red;'>* 8자리이상 (영문,숫자,특수문자 조합)</div>
					
					<span id='btn_udt'>저장</span>
				</div>
			</h4>		
		</td>
	</tr>
</table>


	
	
<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colNames:['비밀번호','비밀번호확인']
    	,colModel:[
			{formatter:gridCellNoneFormatter,field:'user_pw_org_',id:'user_pw_org_',name:'기존비밀번호',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'user_pw_',id:'user_pw_',name:'비밀번호',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'user_pw__',id:'user_pw__',name:'비밀번호확인',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			   		
			,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		]
		,rows:[
	    		{grid_idx:0
	    			,user_pw_org_:"<div class='gridInput_area' ><input type='password' id='user_pw_org_' name='user_pw_org_' style='width:100%' /></div>"
					,user_pw_:"<div class='gridInput_area' ><input type='password' id='user_pw_' name='user_pw_' style='width:100%' /></div>"
					,user_pw__:"<div class='gridInput_area' ><input type='password' id='user_pw__' name='user_pw__' style='width:100%' /></div>"
					}
	    ]
		,vscroll : false
	};
	
	$(document).ready(function(){
		
		viewGrid_1(gridObj,"ly_"+gridObj.id);
		
		$( "#btn_udt" ).button().unbind('click').click(function(){
			if( isNullInput($('#user_pw_org_'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[기존비밀번호]","") %>') ) return false;
			if( isNullInput($('#user_pw_'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[비밀번호]","") %>') ) return false;
			if( isNullInput($('#user_pw__'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[비밀번호_확인]","") %>') ) return false;
				
			if($('#user_pw_').val()!=$('#user_pw__').val()){
				alert('비밀번호와 확인번호가 맞지 않습니다.');
				return false;
			}else{
				if(!isPw($('#user_pw_').val())){
					alert('<%=CommonUtil.getMessage("ERROR.09") %>');
					return false;
				}
				
				var rsa = new RSAKey();
				rsa.setPublic("<%=SS_PUBKEY_MOD %>", "<%=SS_PUBKEY_EXP %>");
				
				$('#user_pw_rsa').val(rsa.encrypt($('#user_pw_').val()));
				
				$('#user_pw').val(toSha256($('#user_pw_').val(),'<%=SS_USER_ID %>'));
				$('#user_pw_org').val(toSha256($('#user_pw_org_').val(),'<%=SS_USER_ID %>'));
				
			}
			
			goPrc('udt_pw');
		});
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		
		var f_p = document.f_p;
		
		f_p.flag.value = flag;
		
		try{viewProgBar(true);}catch(e){}
		f_p.target = prcFrameId;
		f_p.action = "<%=sContextPath %>/works.do?c=c0102_p"; 
		f_p.submit();
	}
	
</script>

