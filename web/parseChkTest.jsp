<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	response.setHeader("Cache-Control","no-store"); //HTTP 1.1
	response.setHeader("Pragma","no-cache"); //HTTP 1.0
	response.setDateHeader ("Expires", 0);
	
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String aGb[] = null;
	
%>

<%

Connection conn = null;
PreparedStatement ps = null;
ResultSet rs = null;

String sql = "";
try{
	conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
	
	String job_gb = "63";
	String order_ymd = "20160108";
	String job_id = "ezchkdbsvr0163";
	String run_cnt = "1";
	
	sql = 	"\n select sysout from ws_act_job_sysout " ;
	sql += 	"\n where order_ymd = '"+order_ymd+"' and job_id = '"+job_id+"' and run_cnt = "+run_cnt+" ";
	System.out.println("[sql] : \n" + sql );
	ps = conn.prepareStatement(sql);
	rs = ps.executeQuery();
	
	String sysout = "";
	if(rs.next()){
		sysout = CommonUtil.isNull(rs.getString("sysout"));
	}
	
	String chk_status = "";
	if(!"".equals(sysout)){
		System.out.println("[sysout org] : \n" + sysout );
		
		sysout = sysout.replaceAll("\r\n","\n").replaceAll("\t"," ").replaceAll("[ ]+"," ");
		String[] aLine = sysout.split("\n");
		List<List<String>> items = new ArrayList<List<String>>();
		if("61".equals(job_gb)){
			for(int i=0;i<aLine.length;i++){
				System.out.println(i+":"+aLine[i]);
				items.add(CommonUtil.toArrayList(aLine[i].split(" ")));
			}
			
			String us = "";
			String sy = "";
			for(int i=0;i<items.size();i++){
				List<String> item = items.get(i);
				for(int j=0;j<item.size();j++){
					String sTmp = item.get(j);
					if("us".equals(sTmp)) us = items.get(i+1).get(j);
					else if("sy".equals(sTmp)) sy = items.get(i+1).get(j);
				}
			}
			System.out.println("us:"+us);
			System.out.println("sy:"+sy);
		}else if("63".equals(job_gb)){
			for(int i=0;i<aLine.length;i++){
				System.out.println(i+":"+aLine[i]);
				items.add(CommonUtil.toArrayList(aLine[i].split(" ")));
			}
			
			String use = "";
			int idx = -1;
			for(int i=0;i<items.size();i++){
				List<String> item = items.get(i);
				
				if(idx>-1){
					use = item.get(idx);
					System.out.println("use:"+use);
				}else{
					for(int j=0;j<item.size();j++){
						String sTmp = item.get(j);
						if("Use%".equals(sTmp) || "Capacity".equals(sTmp) ){
							idx = j;
							break;
						}
					}
				}
			}
			
		}
	}
	
}catch(Exception e){
	System.out.println("[Exception] : \n" + e);
}finally{
	try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
	try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
	try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
}
%>
