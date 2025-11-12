

<%

//권한 선택을 위해 기본 설정된 권한 값을 가져옴
String ft_permission = "755";
String[] ft_permission_array = ft_permission.split("");
String ft_permission_re = "";
if(!"".equals(ft_permission)){
	for(int i=0; i < ft_permission_array.length; i++){
		out.println("ft_permission_array : " + ft_permission_array[i]);
		out.println("<br/>");
	}
}

%>


