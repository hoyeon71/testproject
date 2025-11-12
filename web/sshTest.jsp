<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@page import="net.schmizz.sshj.*"%>
<%@page import="net.schmizz.sshj.common.*"%>
<%@page import="net.schmizz.sshj.transport.verification.*"%>
<%@page import="net.schmizz.sshj.connection.channel.direct.*"%>
<%@page import="net.schmizz.sshj.connection.channel.direct.Session.*"%>

<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	response.setHeader("Cache-Control","no-store"); //HTTP 1.1
	response.setHeader("Pragma","no-cache"); //HTTP 1.0
	response.setDateHeader ("Expires", 0);
	
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String aGb[] = null;
	
	
%>
<%

final SSHClient ssh = new SSHClient();
Session sess = null;
try{
	ssh.addHostKeyVerifier(new PromiscuousVerifier());
	ssh.connect("192.168.10.91",22);
	ssh.authPassword("ezra","ezra123!");
	sess = ssh.startSession();
	if(!sess.isOpen()) throw new Exception("Could Not Open Session.");
	
	Command cmd = sess.exec("sleep 3600 & ls -altr   ");
	
	InputStream is = cmd.getInputStream();
	
	BufferedReader br = new BufferedReader(new InputStreamReader(is,"UTF8"));
	
	String line = null;
	while((line = br.readLine())!=null)
	{
		System.out.println(line);
	}
	
	is.close();
	System.out.println("aa");
}catch(Exception e){
	out.println(e);
}finally{
	try{if(sess!=null) sess.close();}catch(Exception e){}
	try{if(ssh!=null && ssh.isConnected()) ssh.disconnect();}catch(Exception e){}
}
%>
