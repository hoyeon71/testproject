<%@page import="com.ghayoun.mina.AgentHandler"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	response.setHeader("Cache-Control","no-store"); //HTTP 1.1
	response.setHeader("Pragma","no-cache"); //HTTP 1.0
	response.setDateHeader ("Expires", 0);
	
	String host_name = "";
	if(CommonUtil.isWindows()){
		host_name = CommonUtil.isNull(System.getenv("COMPUTERNAME")).toUpperCase();
	}else{
		host_name = CommonUtil.isNull(System.getenv("HOSTNAME")).toUpperCase();
	}
	if("".equals(host_name)) host_name = CommonUtil.isNull(InetAddress.getLocalHost().getHostName());
	
	out.println("Host Name : "+host_name+"<br/>");
	
	//System.out.println(org.apache.commons.lang.StringEscapeUtils.escapeXml("한글"));
	  
	  //System.out.println(Long.valueOf("1344u", 36).toString());
		//System.out.println(Long.toString(4545,36));
	  
		//System.out.println("20151112".substring(4));
	
	//System.out.println("1%1".indexOf("%"));
	//System.out.println("1%1".replaceAll("%",""));
	
	//(new com.ghayoun.quartz.ctm.JobCtmSyncAvgForecast()).executeMain() ;
	//(new com.ghayoun.quartz.ctm.JobCtmSyncLog()).executeMain() ;
	//(new com.ghayoun.quartz.ctm.JobCtmSyncDoc()).executeMain() ;
	//(new com.ghayoun.quartz.ctm.JobCtmSyncSysout()).executeMain() ;
	//System.out.println(com.ghayoun.ctm.CtmExe.getInstance().prcAddCond("postsvr01","aaaaaa1","20190418"));
	
	
%>

<%

try{
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String gb = CommonUtil.isNull(paramMap.get("gb"));
	
	if(gb.equals("login")){
		
		String user_id = CommonUtil.isNull(paramMap.get("user_id"));
		String user_pw = CommonUtil.isNull(paramMap.get("user_pw"));
		if(user_id.equals(CommonUtil.getMessage("SYSADMIN.ID")) && user_pw.equals(CommonUtil.getMessage("SYSADMIN.PW")) ){
			request.getSession().setAttribute("SS_SYSADMIN_ID",user_id);
			
			CommonUtil.setSessionRsa(request);
			SS_PUBKEY_MOD 		= CommonUtil.isNull(request.getSession().getAttribute("SS_PUBKEY_MOD"));
			SS_PUBKEY_EXP 		= CommonUtil.isNull(request.getSession().getAttribute("SS_PUBKEY_EXP"));
		}else{
			out.println("<div>로그인 실패</div>");
		}
	}else if(gb.equals("logout")){
		request.getSession().setAttribute("SS_SYSADMIN_ID",null);
	}
	

	String SS_SYSADMIN_ID 		= CommonUtil.isNull(request.getSession().getAttribute("SS_SYSADMIN_ID"));
	
%>

<!DOCTYPE html>
<html>
<head><title></title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta http-equiv="X-UA-Compatible" content="IE=Edge">

<link href="<%=request.getContextPath() %>/css/common.css" rel="stylesheet" type="text/css" />
<link href="<%=request.getContextPath() %>/css/custom-theme/jquery-ui.custom.css" rel="stylesheet" type="text/css" />
<link href="<%=request.getContextPath() %>/css/custom-theme/jquery-ui.works.css" rel="stylesheet" type="text/css" />

<script type="text/javascript" src="<%=request.getContextPath() %>/js/common.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/cookie.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/popup.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/xhrHandler.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.min.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery-ui.custom.min.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.dialogextend.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.corner.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery-sha256.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.placeholder.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.blockUI.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/works_common.js" ></script>

<script type="text/javascript" src="<%=request.getContextPath()%>/js/jsbn/jsbn.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jsbn/rsa.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jsbn/prng4.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jsbn/rng.js"></script>
<script type="text/javascript" >
<!--
	
	function login(){
		var f = document.f_1;
		
		if( isNullInput(f.user_id,"[아이디]를 입력하세요.") ) return;
		if( isNullInput(f.user_pw,"[비밀번호]를 입력하세요.") ) return;
		
		$('#user_pw').val(toSha256($('#user_pw').val(),$('#user_id').val()));
		
		f.target = "_self";
		f.action = "<%=sContextPath %>/sysadmin.jsp?gb=login";
		f.submit();
	}
	
	function logout(){
		var f = document.f_1;
		
		f.target = "_self";
		f.action = "<%=sContextPath %>/sysadmin.jsp?gb=logout";
		f.submit();
	}
	
	function goPrc(gb){
		var f = document.f_1;
		
		if(gb=='s_rsa'){
			var rsa = new RSAKey();
			rsa.setPublic("<%=SS_PUBKEY_MOD %>", "<%=SS_PUBKEY_EXP %>");
			
			$('#s_rsa').val(rsa.encrypt($('#s_rsa').val()));
		}
		
		f.target = "_self";
		f.action = "<%=sContextPath %>/sysadmin.jsp?gb="+gb;
		f.submit();
	}
	
	$(document).ready(function(){
		$(':input').live('focus',function(){
			$(this).attr('autocomplete', 'off');
		});
	});
//-->
</script>
</head>

<body topmargin="0" leftmargin="0"  style='padding:50px;'>
SysAdmin
<%if("".equals(SS_SYSADMIN_ID)){ %>
<form id="f_1" name="f_1" method="post" onsubmit="return false;">
	<div style='padding:5px;'>
		<input type="text" name="user_id" id="user_id" tabindex='1'   onkeypress="if(event.keyCode==13) login();" class='ime_disabled' style='width:200px'  />
	</div>
	<div style='padding:5px;'>
		<input type="password" name='user_pw' id="user_pw" tabindex='2' onkeypress="if(event.keyCode==13) login();"  style='width:200px'  />
	</div>
	<div style='padding:5px;'>
		<input type="button" tabindex='3' value='login' onclick='login();' />
	</div>
</form>
<%}else{ %>

<form id="f_1" name="f_1" method="post" onsubmit="return false;">
	<div style='padding:5px;'>
		login : <%=SS_SYSADMIN_ID %> <input type="button" value='logout' onclick='logout();' />
	</div>
	<table border="1" style='width:100%;'>
		<col style='width:5%;' />
		<col style='width:45%;' />
		<col style='width:5%;' />
		<col style='width:45%;' />
		<tr style='text-align:center;' >
			<td>구분</td>
			<td>입력</td>
			<td>처리</td>
			<td>결과</td>
		</tr>
		<tr style='text-align:center;' >
			<td>Sha256</td>
			<td><input type='text' id='s_sha256' name='s_sha256' style='width:95%;' /></td>
			<td><input type="button" value='보기' onclick="goPrc('s_sha256');" /></td>
			<td style='padding:10px;text-align:left'>
				<%
				String s_sha256 = CommonUtil.isNull(paramMap.get("s_sha256"));
				if("s_sha256".equals(gb)){
					out.println("<div>"+s_sha256+"</div>");
					out.println("<div>"+CommonUtil.toSha256(s_sha256,"")+"</div>");
				}
				%>
			</td>
		</tr>
		<tr style='text-align:center;' >
			<td>cypo Enc</td>
			<td><input type='text' id='s_cypo_enc' name='s_cypo_enc' style='width:95%;' /></td>
			<td><input type="button" value='보기' onclick="goPrc('s_cypo_enc');" /></td>
			<td style='padding:10px;text-align:left'>
				<%
				String s_cypo_enc = CommonUtil.isNull(paramMap.get("s_cypo_enc"));
				if("s_cypo_enc".equals(gb)){
					out.println("<div>"+s_cypo_enc+"</div>");
					out.println("<div>"+CommonUtil.toCrypEnc(s_cypo_enc)+"</div>");
				}
				%>
			</td>
		</tr>
		<tr style='text-align:center;' >
			<td>cypo Dec</td>
			<td><input type='text' id='s_cypo_dec' name='s_cypo_dec' style='width:95%;' /></td>
			<td><input type="button" value='보기' onclick="goPrc('s_cypo_dec');" /></td>
			<td style='padding:10px;text-align:left'>
				<%
				String s_cypo_dec = CommonUtil.isNull(paramMap.get("s_cypo_dec"));
				if("s_cypo_dec".equals(gb)){
					out.println("<div>"+s_cypo_dec+"</div>");
					out.println("<div>"+CommonUtil.toCrypDec(s_cypo_dec)+"</div>");
				}
				%>
			</td>
		</tr>
		
		<tr style='text-align:center;' >
			<td>rsa test</td>
			<td><input type='text' id='s_rsa' name='s_rsa' style='width:95%;' /></td>
			<td><input type="button" value='보기' onclick="goPrc('s_rsa');" /></td>
			<td style='padding:10px;text-align:left'>
				<%
				String s_rsa = CommonUtil.isNull(paramMap.get("s_rsa"));
				if("s_rsa".equals(gb)){
					out.println("<div>"+s_rsa+"</div>");
					out.println("<div>"+CommonUtil.toRsaDec(request,s_rsa)+"</div>");
				}
				%>
			</td>
		</tr>
		
		<tr style='text-align:center;' >
			<td>방화벽확인</td>
			<td>
				host:<input type='text' id='socket_ip' name='socket_ip' />
				port:<input type='text' id='socket_port' name='socket_port' />
			</td>
			<td><input type="button" value='확인' onclick="goPrc('s_socket');" /></td>
			<td style='padding:10px;text-align:left'>
				<%
				String socket_ip = CommonUtil.isNull(paramMap.get("socket_ip"));
				String socket_port = CommonUtil.isNull(paramMap.get("socket_port"));
				if("s_socket".equals(gb)){
					Socket conn = null;
					try{
						out.println("<div>"+socket_ip+":"+socket_port+"</div>");
						
						conn = new Socket(socket_ip,Integer.parseInt(socket_port));
						
						out.println("<div>"+conn.isConnected()+"</div>");
					}catch(Exception e){
						out.println("<div>"+e+"</div>");
					}finally{
						try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
					}
				}
				%>
			</td>
		</tr>
		
		<tr style='text-align:center;' >
			<td>DDL</td>
			<td>
				<select id='ddl_db' name='ddl_db' >
					<option value='PG' <%=( ("PG".equals(CommonUtil.isNull(paramMap.get("ddl_db"))))?" selected ":"" ) %> >PGSQL</option>
					<option value='OR' <%=( ("OR".equals(CommonUtil.isNull(paramMap.get("ddl_db"))))?" selected ":"" ) %> >ORACLE</option>
				</select>
				<select id='ddl_gb' name='ddl_gb' ><option value='C' >접속확인</option><option value='P' >프로시져</option><option value='T' >태이블</option><!--  option value='S' >스키마</option--></select>
			</td>
			<td><input type="button" value='실행' onclick="goPrc('s_ddl');" /></td>
			<td style='padding:10px;text-align:left'>
				<%
				String ddl_db = CommonUtil.isNull(paramMap.get("ddl_db"));
				String ddl_gb = CommonUtil.isNull(paramMap.get("ddl_gb"));
				if("s_ddl".equals(gb)){
					Connection conn = null;
					PreparedStatement ps = null;
					try{
						List<String> ddlList = new ArrayList<String>();
						
						String sql_path = CommonUtil.getDefaultFilePath()+"/sql";
						if("T".equals(ddl_gb)){
							String sTmp = FileUtil.readFile(new File(sql_path,"create.sql"));
							
							ddlList.addAll(CommonUtil.toArrayList(sTmp.split(";")));
							String sType = "TEXT";
							if("OR".equals(ddl_db)) sType = "CLOB" ;
							for(int i=0;i<ddlList.size();i++){
								ddlList.set(i,ddlList.get(i).replaceAll("TEXT-CLOB",sType));
							}
						}else if("P".equals(ddl_gb)){
							if("OR".equals(ddl_db)) sql_path = sql_path+"/oracle" ;
							else sql_path = sql_path+"/pgsql" ;
							
							File[] files = new File(sql_path).listFiles();
							for(int i=0;i<files.length;i++){
								ddlList.add(FileUtil.readFile(files[i]));
							}
						}
						
						javax.sql.DataSource ds = CommonUtil.getDataSourceWorksJndi5();
						if("C".equals(ddl_gb)){
// 							out.println("<div>Driver : "+ds.getDriverClassName()+"</div>");
// 							out.println("<div>Url : "+ds.getUrl()+"</div>");
// 							out.println("<div>User : "+ds.getUsername()+"</div>");
							out.println("<div>접속확인");
						}
						conn = DbUtil.getConnection(ds);
						
						if("C".equals(ddl_gb)){
							out.println(" : 정상 (디비구분 확인후 DDL 실행)</div>");
							
						}else if("S".equals(ddl_gb)){
							String sql = "";
							if("PG".equals(ddl_db)) sql = "create schema ezj authorization ezj";
							
							if(!"".equals(sql)){
								out.println("<div>"+sql);
								
								ps = conn.prepareStatement(sql);
								int cnt = ps.executeUpdate();
								
								out.println(" : "+cnt+"</div>");
							}
							
						}else{
							for(int i=0;i<ddlList.size();i++){
								String sql = ddlList.get(i).trim();
								if("".equals(sql)) continue;
								int idx = sql.indexOf("(");
								if(idx<0) idx = sql.indexOf("\n");
								out.println("<div>"+sql.substring(0,idx));
								
								ps = conn.prepareStatement(sql);
								
								try{
									int cnt = ps.executeUpdate();
									out.println(" : "+cnt+"</div>");
								}catch(Exception e){
									out.println(" : "+e+"</div>");
								}
								
								ps.close();
							}
						}
						
					}catch(Exception e){
						out.println(" : "+e+"</div>");
						
					}finally{
						try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
						try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
					}
				}
				%>
			</td>
		</tr>
		
	</table>
</form>
<%} %>
</body>
</html>

<%

//com.ghayoun.mina.AgentHandler ah = new com.ghayoun.mina.AgentHandler("127.0.0.1",17080); 
//System.out.println(ah.sendMsg("테스트"));

}catch(Exception e){
	e.printStackTrace();
	out.println(e.getMessage());
}
%>
