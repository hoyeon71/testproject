<%@page import="org.apache.log4j.Logger"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,java.util.*,java.io.*,java.text.*,java.net.*" %>
<%@ page import="javax.servlet.http.HttpServletRequest" %>
<%@ page import="javax.servlet.http.HttpServletResponse" %>
<%@ page import="javax.servlet.jsp.*" %>
<%@ page import="com.google.gson.*" %>
<%@ page import="net.sf.json.*" %>
<%@ page import="com.ghayoun.common.util.*" %>
<%@ page import="com.ghayoun.works.domain.*" %>
<%@ page import="com.ghayoun.works.service.*" %>
<%@ page import="com.ghayoun.mina.*" %>
<%@ page import="com.ghayoun.ctm.*" %>
<%@ page import="com.ghayoun.ctm.bean.*" %>
<%@ page import="com.ghayoun.my.*" %>
<script type="text/javascript" >


<%

System.out.println("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^");

try {
JSONObject jsonObject = new JSONObject();
//URL url = new URL("10.100.13.50");
InetAddress addr;
addr = InetAddress.getLocalHost();

String fUrl = addr.getHostAddress()+"/madw/requestUserInfo";
System.out.println(fUrl);
URL url = new URL("http",fUrl,38080,"");
//38080
//38443
HttpURLConnection conn = (HttpURLConnection) url.openConnection();
conn.setDoOutput(true);
conn.setRequestMethod("POST");
conn.setRequestProperty("Accept-Language", "ko-kr,ko;q=0.8,en-us;q=0.5;en;q=0.3");

System.out.println("###################################");

jsonObject.put("USERID","s1213188");
jsonObject.put("IP","10.110.51.226");
jsonObject.put("MAC","6C-62-6D-3A-5F-BB");
jsonObject.put("PCTYPE","AD");
jsonObject.put("LAT","20180522142947992");
//String param = "{\"USERID\":\"test_1\",\"IP\":\"10.110.51.226\",\"MAC\":\"8C-89-A5-E2-6A-80\",\"PCTYPE\":\"AD\",\"LAT\":\"20180522142947992\"}";
String param = jsonObject.toString();
OutputStreamWriter osw = new OutputStreamWriter(conn.getOutputStream());

System.out.println("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%");


	
	osw.write(param);
	osw.flush();
	
	BufferedReader br = null;
	br = new BufferedReader(new InputStreamReader(conn.getInputStream(), "UTF-8"));
	
	System.out.println("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
	
	String line = null;
	
	while ((line = br.readLine()) != null) {
		System.out.println("line : " + line);		
	}
	
	System.out.println("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
	
	osw.close();
	br.close();
	
} catch (IOException e) {
	e.printStackTrace();
}

%>


