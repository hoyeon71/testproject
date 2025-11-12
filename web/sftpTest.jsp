<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@page import="net.schmizz.sshj.*"%>
<%@page import="net.schmizz.sshj.sftp.*"%>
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
SFTPClient sftp = null;
try{
	ssh.addHostKeyVerifier(new PromiscuousVerifier());
	ssh.connect("192.168.10.91",22);
	ssh.authPassword("ezra","ezra123!");
	sftp = ssh.newSFTPClient();
	
	//sftp.put("D:/결재샘플.png","/users/ezra/결재샘플.png");
	
	//sftp.get("/users/ezra/결재샘플.png","E:/결재샘플.png");
	
	List<RemoteResourceInfo> kk = sftp.ls("/users/ezra/");
	for(int i=0;i<kk.size();i++){
		RemoteResourceInfo f = kk.get(i);
		System.out.println(f.getName());
	}
	
}catch(Exception e){
	out.println(e);
}finally{
	try{if(sftp!=null) sftp.close();}catch(Exception e){}
	try{if(ssh!=null && ssh.isConnected()) ssh.disconnect();}catch(Exception e){}
}
%>
