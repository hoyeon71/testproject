<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>
<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String layout_gb = CommonUtil.isNull(paramMap.get("layout_gb"));
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String adm = CommonUtil.isNull(paramMap.get("adm"));
%>

항목을 선택하세요...

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' name='c' value='<%=c  %>' />
	<input type='hidden' name='layout_gb' value='<%=layout_gb  %>' />
	
	<input type='hidden' name='s_job_kind' value='<%=s_job_kind  %>' />
	
	<input type='hidden' id='adm'  name='adm' value='<%=adm %>' />
	<input type='hidden' id='SS_USER_GB'  name='SS_USER_GB' value='<%=SS_USER_GB %>' />
</form>


<script>

function goSearch(){
	var f_s = document.f_s;
	
	f_s.target = "_self";
	f_s.action = "<%=sContextPath %>/works.do"; 
	f_s.submit();
}

</script>