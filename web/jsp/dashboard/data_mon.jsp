<%@ page language="java" contentType="application/xml; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,java.util.*,java.io.*,java.text.*,java.net.*" %>
<%@ page import="com.google.gson.*" %>
<%@ page import="com.ghayoun.common.util.*" %>
<%@ page import="com.ghayoun.works.domain.*" %>
<%@ page import="com.ghayoun.ctm.*" %>
<%@ page import="com.ghayoun.ctm.bean.*" %>

<%
  response.setHeader("Cache-Control","no-store"); //HTTP 1.1
  response.setHeader("Pragma","no-cache"); //HTTP 1.0
  response.setDateHeader ("Expires", 0);
%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String job_kind 	= CommonUtil.isNull(paramMap.get("s_job_kind"));
	String svr_grp 		= CommonUtil.isNull(paramMap.get("svr_grp"));
	String gb 			= CommonUtil.isNull(paramMap.get("gb"));
	String job_work 	= CommonUtil.isNull(paramMap.get("s_job_work"));
	String curOrderYmd 	= CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H"));
	
	//curOrderYmd = "20170919";
%>

<doc>

<% 
Connection conn 		= null;

PreparedStatement ps 	= null;
ResultSet rs 			= null;
StringBuilder sql = new StringBuilder();

List<Map<String,String>> dataList = new ArrayList<Map<String,String>>();
try{
	
	conn = CommonUtil.getDataSourceWorksJndi5().getConnection();
	
	sql.setLength(0);
	dataList.clear();
	
	// SQL 문 시작
		sql.append("\n select ");
		sql.append("\n system_gb");
		sql.append("\n ,category");
		if("W".equals(gb)){
			sql.append("\n ,case when chk_content like '%\"W\"%' then cmd_node else '' end as cmd_node");
			sql.append("\n ,case when chk_content like '%\"W\"%' then chk_content else '{\"OS\":\"\",\"DB\":\"\",\"WAS\":\"\",\"WEB\":\"\",\"APP\":\"\",\"ETC\":\"\"}' end as chk_content ");
		}
		else if("C".equals(gb)){
			sql.append("\n ,case when chk_content like '%\"C\"%' then cmd_node else '' end as cmd_node");
			sql.append("\n ,case when chk_content like '%\"C\"%' then chk_content else '{\"OS\":\"\",\"DB\":\"\",\"WAS\":\"\",\"WEB\":\"\",\"APP\":\"\",\"ETC\":\"\"}' end as chk_content ");
		}
		else if("".equals(gb)){
			sql.append("\n ,cmd_node");
			sql.append("\n ,chk_content");
		}
		sql.append("\n ,recent_date");
		sql.append("\n ,ins_date");
		sql.append("\n ,job_status");
		sql.append("\n from ");
		sql.append("\n (select ");
		sql.append("\n d.c_etc_5 as system_gb");
		sql.append("\n ,d.c_etc_6 as category");
		sql.append("\n ,d.c_nm");
		sql.append("\n ,a.job_id");
		sql.append("\n ,to_char(a.ins_date, 'yyyymmdd') ins_date");
		sql.append("\n ,c.job_work");
		sql.append("\n ,b.cmd_node");
// 		sql.append("\n ,concat('{', substring(a.chk_content, 13)) chk_content ");
		sql.append("\n ,concat('{', substr(a.chk_content, 13)) chk_content "); 
		sql.append("\n ,row_number() over(partition by d.c_etc_5, d.c_etc_6, b.cmd_node order by a.ins_date DESC) as recent_date ");
		sql.append("\n ,b.job_status");
		sql.append("\n from ws_chk_node_sys a");
		sql.append("\n ,ws_act_job b");
		sql.append("\n ,ws_job_info c");
		sql.append("\n ,ws_custom_code d");
		sql.append("\n where 1=1");
		sql.append("\n and a.job_id = b.job_id");
		sql.append("\n and a.order_ymd = b.order_ymd");
		sql.append("\n and a.job_id = c.job_id");
		sql.append("\n and c.job_work = d.c_cd");
		sql.append("\n and a.job_id like 'MON%'");
		sql.append("\n and b.job_status in ('04', '01')");
		sql.append("\n and c.del_yn = 'N'");
		sql.append("\n )aa");
		sql.append("\n where 1=1");
		sql.append("\n and aa.recent_date = '1' ");
		
		sql.append("\n order by system_gb, category, cmd_node");
		
	System.out.println(sql);  
	
	// SQL 문 종료
	
	ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
	rs = ps.executeQuery();	
	
	while (rs.next()) {
		
		Map<String,String> m = new HashMap<String,String>();
		
		m.put("system_gb",CommonUtil.isNull(rs.getString("system_gb")));
		m.put("category",CommonUtil.isNull(rs.getString("category")));
		m.put("cmd_node",CommonUtil.isNull(rs.getString("cmd_node")));
		m.put("chk_content",CommonUtil.isNull(rs.getString("chk_content")));
		m.put("ins_date",CommonUtil.isNull(rs.getString("ins_date")));
		m.put("job_status", CommonUtil.isNull(rs.getString("job_status")));
		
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
				jObj.addProperty(k, m.get(k));
			}
			jObjs.add(jObj);
		}
		//System.out.println("111111111" + jObjs.toString());
		out.println("<json ><![CDATA["+jObjs.toString()+"]]></json>");
		
		out.println("</items>");
	}
	

}catch (Exception e) {
	System.out.print("[dashboard data]["+gb+"]"+e);
	out.print("<error><![CDATA["+e.getMessage()+"]]></error>");
}finally {
	try {if(rs!=null) rs.close();}catch(Exception e){}
	try {if(ps!=null) ps.close();}catch(Exception e){}
	try {if(conn!=null) conn.close();}catch(Exception e){}
}

%>
</doc>

