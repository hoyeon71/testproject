<%@ page language="java" contentType="application/xml; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,java.util.*,java.io.*,java.text.*,java.net.*" %>
<%@ page import="com.google.gson.*" %>
<%@ page import="com.ghayoun.common.util.*" %>
<%@ page import="com.ghayoun.works.domain.*" %>

<%
  response.setHeader("Cache-Control","no-store"); //HTTP 1.1
  response.setHeader("Pragma","no-cache"); //HTTP 1.0
  response.setDateHeader ("Expires", 0);
%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);

	List<CommonBean> nodeList = CommonUtil.getCustomCodeList("CMD_WORK");
	Map<String,String> mIpHost = new HashMap<String,String>();
	for(int i=0;i<nodeList.size();i++){
		nodeList.get(i).getC_cd();
		mIpHost.put(nodeList.get(i).getC_etc_1().trim(),nodeList.get(i).getC_cd());
	}
%>

<doc>

<%
Connection conn 		= null;

PreparedStatement ps 	= null;
ResultSet rs 			= null;
StringBuilder sql = new StringBuilder();
String sqlLimit = "";

List<Map<String,String>> dataList = new ArrayList<Map<String,String>>();
try{
	
	conn = CommonUtil.getDataSourceWorksJndi5().getConnection();
	
	sql.setLength(0);
	dataList.clear();
	
	/*
	sql.append("\n select 	");
	sql.append("\n 	'SVR_1' as cmd_node	");
	sql.append("\n 	,'AP' as c_etc_6	");
	sql.append("\n 	,'{PORT:\"8080,5432\",IP:\"10.10.10.101:8080,10.10.10.102:5432\"}' as chk_content	");
	
	sql.append("\n 	union all select	");
	sql.append("\n 	'SVR_2' as cmd_node	");
	sql.append("\n 	,'AP' as c_etc_6	");
	sql.append("\n 	,'{PORT:\"8080,5432,4444,6666\",IP:\"10.10.10.101:8080,10.10.10.102:5432,10.10.10.103:4444\"}' as chk_content	");
	sql.append("\n 	union all select	");
	sql.append("\n 	'SVR_3' as cmd_node	");
	sql.append("\n 	,'AP' as c_etc_6	");
	sql.append("\n 	,'{PORT:\"8081,25432,4444,6666\",IP:\"10.10.10.102:4444,10.10.10.110:6666,10.10.10.110:25432,10.10.10.111:8081,10.10.10.112,10.10.10.113:4444\"}' as chk_content	");
	*/
	
	sql.append("\n select 	");
	sql.append("\n 	t2.cmd_node	");
	sql.append("\n 	,cc.c_etc_6	");
	sql.append("\n 	,t1.chk_content	");
	sql.append("\n from ws_chk_node_sys t1	");
	sql.append("\n 	left outer join ws_act_job t2 on t1.order_ymd=t2.order_ymd and t1.job_id=t2.job_id and t1.run_cnt=t2.run_cnt	");
	sql.append("\n 	left outer join ws_job_info t3 on t2.job_id = t3.job_id and t2.ver_seq = t3.ver_seq	");
	sql.append("\n 	left outer join ws_custom_code cc on cc.c_gb='CMD_NODE' and t2.cmd_node = cc.c_cd	");
	sql.append("\n where 1=1	");
	sql.append("\n and t3.job_work = 'CHK_NETWORK_LIS'	");
	sql.append("\n order by t2.cmd_node  ");
	
	
	System.out.println(sql);
	
	ps = conn.prepareStatement(sql.toString());
	rs = ps.executeQuery();	
	
	int cnt = 0;
	while(rs.next()){
		Map<String,String> m = new HashMap<String,String>();
		m.put("host",CommonUtil.isNull(rs.getString("cmd_node")));
		m.put("grp",CommonUtil.isNull(rs.getString("c_etc_6")));
		
		m.put("port_cnt","0");
		m.put("ip_cnt","0");
		m.put("ports","");
		m.put("ippts","");
		m.put("ips","");
		
		m.put("grid_idx",(++cnt)+"");
		
		String chk_content = CommonUtil.isNull(rs.getString("chk_content"));
		net.sf.json.JSONObject jObj = net.sf.json.JSONObject.fromObject(chk_content);
			
		List<String> portList = new ArrayList<String>();
		List<String> ipList = new ArrayList<String>();
		
		String[] ports = jObj.getString("PORT").split(",");
		for(int i=0;i<ports.length;i++){
			String port = CommonUtil.isNull(ports[i]);
			if(!"".equals(port)){
				portList.add(port);
				if(!"".equals(m.get("ports"))) m.put("ports",m.get("ports")+","); 
				m.put("ports",m.get("ports")+port); 
			}
		}
		String[] ippts = jObj.getString("IP").split(",");
		for(int i=0;i<ippts.length;i++){
			String ippt = CommonUtil.isNull(ippts[i]);
			if(!"".equals(ippt) && ippt.indexOf(":")>-1 ){
				String ip = ippt.split(":")[0];
				String port = ippt.split(":")[1];
				
				if(mIpHost.containsKey(ip)) ip = mIpHost.get(ip);
				
				if(!"".equals(m.get("ippts"))) m.put("ippts",m.get("ippts")+","); 
				m.put("ippts",m.get("ippts")+ip+":"+port);
				
				if(!ipList.contains(ip)) ipList.add(ip);
			}
		}
		for(int i=0;i<ipList.size();i++){
			String ip = CommonUtil.isNull(ipList.get(i));
			if(!"".equals(ip)){
				if(!"".equals(m.get("ips"))) m.put("ips",m.get("ips")+","); 
				m.put("ips",m.get("ips")+ip);
			}
		}
		
		m.put("port_cnt",""+portList.size());
		m.put("ip_cnt",""+ipList.size());
			
		dataList.add(m);
	}
		
	if( !(null!=dataList && 0<dataList.size()) ){
		out.println("<items cnt='0' msg='"+CommonUtil.getMessage("DEBUG.06")+"' ></items>");
	}else{
		out.println("<items cnt='"+dataList.size()+"' >");
		
		JsonArray jObjs = new JsonArray();
		for( int i=0; i<dataList.size(); i++ ){
			Map<String,String> m = dataList.get(i);
			
			JsonObject jObj = new JsonObject();
			List<String> keys = CommonUtil.getKeys(m.keySet());
			for(int j=0;j<keys.size();j++){
				String k = keys.get(j);
				jObj.addProperty(k,m.get(k));
			}
			jObjs.add(jObj);
		}
		out.println("<json ><![CDATA["+jObjs.toString()+"]]></json>");
		
		out.println("</items>");
	}
	
}catch (Exception e) {
	System.out.print("[dashboard data]"+e);
	out.print("<error><![CDATA["+e.getMessage()+"]]></error>");
}finally {
	try {if(rs!=null) rs.close();}catch(Exception e){}
	try {if(ps!=null) ps.close();}catch(Exception e){}
	try {if(conn!=null) conn.close();}catch(Exception e){}
}

%>
</doc>

