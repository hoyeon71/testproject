<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<form name="form1" id="form1" method="post">
	<input type="hidden" name="proc" id="proc" value="${proc}"/>
	<input type="hidden" name="gb" id="gb" value="${gb}"/>
	<input type="hidden" name="doc_cd" id="doc_cd" value="${doc_cd}"/>
	<input type="hidden" name="user_id" id="user_id" value="${user_id}"/>
	<input type="hidden" name="approval_state" id="approval_state" value="${approval_state}"/>
</form>
<script type='text/javascript'>
	
	$(document).ready(function(){
		console.log("<<<<<<<<<<< attachPopTransferSubmit : ready >>>>>>>>>>>");
		goTrans();
	});
	
	function goTrans(){
		console.log("<<<<<<<<<<< attachPopTransferSubmit : goTrans >>>>>>>>>>>");
		//if(confirm("파일전송을 요청하시겠습니까?")){
			alert("파일전송이 요청이 되었습니다.");
			$("#form1").attr("action", "<%=sContextPath %>/works.do?c=c2105_p");
			$("#form1").submit();
			window.close();
		//}
	}
</script>