<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
  response.setHeader("Cache-Control","no-store"); //HTTP 1.1
  response.setHeader("Pragma","no-cache"); //HTTP 1.0
  response.setDateHeader ("Expires", 0);
%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String file_path = CommonUtil.getDefaultFilePath()+CommonUtil.isNull(paramMap.get("file_path"));
	
	String file_nm = CommonUtil.isNull(paramMap.get("file_nm"));
	
	String down_nm = CommonUtil.isNull(paramMap.get("down_nm"));
	
	String r_out = CommonUtil.toHtmlDec(CommonUtil.isNull(paramMap.get("r_out")));
%>

<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
</head>
<%
	String up_filepath 	= file_path;
	String up_filename = file_nm;

	InputStream in	   = null;
	OutputStream os	   = null;
	File file	   = null;

  try{
	  	if(!"".equals(r_out)){
	  		file = File.createTempFile(file_nm,null);
	  		BufferedWriter bw = new BufferedWriter(new FileWriter(file));
    	    bw.write(r_out);
    	    bw.close();
    	    if(file_nm.indexOf(".")>-1) up_filename = file_nm;
    	    else up_filename = file_nm+".txt";
    	    
	  	}else{
	  		file  = new File(up_filepath, up_filename);
	  		if( !file.getCanonicalPath().startsWith(new File(CommonUtil.getDefaultFilePath()).getCanonicalPath()) ){
	  			throw new Exception("path error!");
	  		}
	  	}
		in    = new FileInputStream(file);
		
		response.reset() ;
		response.setHeader("Content-Description", "JSP Generated Data");
		
		response.setHeader("Content-Type", "application/octet-stream; charset=UTF-8");
		
		if( !"".equals(down_nm) ) up_filename = down_nm;
		
		
		String user_agent =request.getHeader("User-Agent");
		if( user_agent.contains("Trident") || user_agent.contains("Edge") || user_agent.contains("Chrome")  ) {
        	up_filename = java.net.URLEncoder.encode(up_filename,"UTF-8").replaceAll("\\+","%20");
    	}else{
    		up_filename = new String(up_filename.getBytes("UTF-8"), "ISO-8859-1");
        }
		response.setHeader("Content-Disposition", "attachment; filename=\""+up_filename+"\"");
		
		response.setHeader ("Content-Length", ""+file.length() );
		os				= response.getOutputStream();
		byte b[]	= new byte[2048];
		int leng	= 0;

		while( (leng = in.read(b)) > 0 ){
			os.write(b,0,leng);
		}
		os.flush();
		
		out.clear(); 
		out=pageContext.pushBody();
	
	}catch(Exception e) {
		response.setContentType("text/html;charset=UTF-8");
		
		out.println("<script>");
		out.println("   alert('[다운로드 에러] 파일이 존재하지 않습니다.'); ");
		out.println("</script>");
		
		System.out.println("fileDown Error : "+e);
	}finally{
		if(os!=null) os.close();
		if(in!=null) in.close();
		
	}
%>

</head>
<body>
</body>
</html>