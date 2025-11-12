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
	
	String job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	
	String gb = CommonUtil.isNull(paramMap.get("gb"));
	
	String job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	
	CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(s_data_center);
	String curOrderYmd = ctmInfo.getCur_order_ymd();
	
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
	conn = DbUtil.getConnection(CommonUtil.getDataSourceCtm());
	String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
	
	if("FAIL".equals(gb)){
		
		sql.setLength(0);
		dataList.clear();
		
		sql.append("\n select ");
		sql.append("\n 		'20'||t.odate as order_ymd ");
		sql.append("\n 		,(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_id ");
		sql.append("\n 		,(case when t.nodegroup is not null and length(t.nodegroup)>0 and t.nodegroup<>' ' then t.nodegroup else '"+s_data_center+"' end) as cmd_node ");
		sql.append("\n 		,t.status ");
		sql.append("\n 		,t.start_time as start_date ");
		sql.append("\n 		,t.end_time as end_date ");
		
		sql.append("\n from "+tb_sc+".A"+ctmInfo.getAct_net_nm()+"JOB t ");
		sql.append("\n where 1=1 ");
		sql.append("\n and t.odate = '"+curOrderYmd.substring(2)+"' ");
		sql.append("\n and t.delete_flag <> '1' ");
		sql.append("\n and t.status = 'Ended Not OK' ");
		
		if(!"".equals(job_work)){
			sql.append("\n and t.application = '"+job_work+"' ");
		}
		sql.append("\n order by t.end_time desc ");
		
		//System.out.println(sql);
		ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
		rs = ps.executeQuery();	
		
		int limit_cnt = 6;
		int cnt = 0;
		while(rs.next()){
			cnt++;
			if(limit_cnt<cnt) break;
			
			Map<String,String> m = new HashMap<String,String>();
			m.put("order_ymd",CommonUtil.isNull(rs.getString("order_ymd")));
			m.put("job_id",CommonUtil.isNull(rs.getString("job_id")));
			m.put("cmd_node",CommonUtil.isNull(rs.getString("cmd_node")));
			m.put("job_status","03");
			m.put("start_date",CommonUtil.getDateFormat(1,rs.getString("start_date")));
			m.put("end_date",CommonUtil.getDateFormat(1,rs.getString("end_date")));
			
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
	}else if("RUN".equals(gb)){
		sql.setLength(0);
		dataList.clear();
		
		sql.append("\n select ");
		sql.append("\n 		'20'||t.odate as order_ymd ");
		sql.append("\n 		,(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_id ");
		sql.append("\n 		,(case when t.nodegroup is not null and length(t.nodegroup)>0 and t.nodegroup<>' ' then t.nodegroup else '"+s_data_center+"' end) as cmd_node ");
		sql.append("\n 		,t.status ");
		sql.append("\n 		,t.start_time as start_date ");
		sql.append("\n 		,t.end_time as end_date ");
		
		sql.append("\n from "+tb_sc+".A"+ctmInfo.getAct_net_nm()+"JOB t ");
		sql.append("\n where 1=1 ");
		sql.append("\n and t.odate = '"+curOrderYmd.substring(2)+"' ");
		sql.append("\n and t.delete_flag <> '1' ");
		sql.append("\n and (t.status='Executing' or t.status like 'Ended%') ");
		
		if(!"".equals(job_work)){
			sql.append("\n and t.application = '"+job_work+"' ");
		}
		sql.append("\n order by t.end_time desc, t.start_time desc ");
		
		//System.out.println(sql);
		ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
		rs = ps.executeQuery();	
		
		int limit_cnt = 10;
		int cnt = 0;
		while(rs.next()){
			cnt++;
			if(limit_cnt<cnt) break;
			
			Map<String,String> m = new HashMap<String,String>();
			m.put("order_ymd",CommonUtil.isNull(rs.getString("order_ymd")));
			m.put("job_id",CommonUtil.isNull(rs.getString("job_id")));
			m.put("cmd_node",CommonUtil.isNull(rs.getString("cmd_node")));
			
			m.put("start_date",CommonUtil.getDateFormat(1,rs.getString("start_date")));
			m.put("end_date",CommonUtil.getDateFormat(1,rs.getString("end_date")));
			
			String job_status = "";
			String status = CommonUtil.isNull(rs.getString("status"));
			if( "Executing".equals(status) ) job_status = "02";	
			else if( "Ended Not OK".equals(status) ) job_status = "03";	
			else if( "Ended OK".equals(status) ) job_status = "04";	
			
			m.put("job_status",job_status);
			String job_status_to = m.get("job_status");
			String job_status_nm = CommonUtil.getMessage("JOB.STATUS.GB."+job_status_to);
			String job_status_nm_c = "<span style='color:"+CommonUtil.getMessage("JOB.STATUS.GB."+job_status_to+".COLOR")+"'>"+job_status_nm+"</span>";
			
			m.put("job_status_nm_c",job_status_nm_c);
			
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
	}else if("TOTAL".equals(gb)){
		sql.setLength(0);
		dataList.clear();
		
		sql.append("\n select ");
		sql.append("\n 		nvl(sum(1),0) as cnt_total ");
		sql.append("\n 		,nvl(sum (case when t.status like 'Wait%' then 1 else 0 end),0) as cnt_wait ");
		sql.append("\n 		,nvl(sum (case when t.status='Executing' then 1 else 0 end),0) as cnt_running ");
		sql.append("\n 		,nvl(sum (case when t.status='Ended Not OK' then 1 else 0 end),0) as cnt_error ");
		sql.append("\n 		,nvl(sum (case when t.status='Ended OK' then 1 else 0 end),0) as cnt_success ");
		sql.append("\n 		,min((case when t.start_time is not null and length(t.start_time)>0 and t.start_time<>' ' then t.start_time else null end)) as start_date ");
		sql.append("\n 		,case when sum(1) = sum (case when t.status in ('Ended Not OK','Ended OK') then 1 else 0 end) then max(end_time) else null end as end_date ");
		
		sql.append("\n 		,count(distinct t.application) as grp_cnt ");
		sql.append("\n 		,count(distinct (case when t.status not in ('Ended Not OK','Ended OK') then t.application else null end) ) as grp_cnt_w ");
		
		sql.append("\n from "+tb_sc+".A"+ctmInfo.getAct_net_nm()+"JOB t ");
		sql.append("\n where 1=1 ");
		sql.append("\n and t.odate = '"+curOrderYmd.substring(2)+"' ");
		sql.append("\n and t.delete_flag <> '1' ");
		sql.append("\n and (t.status='Executing' or t.status like 'Ended%' or t.status like 'Wait%' ) ");
		
		if(!"".equals(job_work)){
			sql.append("\n and t.application = '"+job_work+"' ");
		}
		
		//System.out.println(sql);
		ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
		rs = ps.executeQuery();	
		
		while(rs.next()){
			Map<String,String> m = new HashMap<String,String>();
			m.put("cnt_total",CommonUtil.isNull(rs.getString("cnt_total")));
			m.put("cnt_wait",CommonUtil.isNull(rs.getString("cnt_wait")));
			m.put("cnt_running",CommonUtil.isNull(rs.getString("cnt_running")));
			m.put("cnt_error",CommonUtil.isNull(rs.getString("cnt_error")));
			m.put("cnt_success",CommonUtil.isNull(rs.getString("cnt_success")));
			m.put("start_date",CommonUtil.isNull(rs.getString("start_date")));
			m.put("end_date",CommonUtil.isNull(rs.getString("end_date"),CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS")) );
			
			m.put("elapsed_time",CommonUtil.getDiffTime(m.get("start_date"),m.get("end_date")) );
			
			m.put("grp_cnt",CommonUtil.isNull(rs.getString("grp_cnt")));
			m.put("grp_cnt_w",CommonUtil.isNull(rs.getString("grp_cnt_w")));
			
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
	}else if("SVR_WORK".equals(gb)){
		sql.setLength(0);
		dataList.clear();
		
		sql.append("\n select ");
		sql.append("\n 		t.application as work_grp ");
		sql.append("\n 		,nvl(sum(1),0) as cnt_total ");
		sql.append("\n 		,nvl(sum (case when t.status like 'Wait%' then 1 else 0 end),0) as cnt_wait ");
		sql.append("\n 		,nvl(sum (case when t.status='Executing' then 1 else 0 end),0) as cnt_running ");
		sql.append("\n 		,nvl(sum (case when t.status='Ended Not OK' then 1 else 0 end),0) as cnt_error ");
		sql.append("\n 		,nvl(sum (case when t.status='Ended OK' then 1 else 0 end),0) as cnt_success ");
		sql.append("\n from "+tb_sc+".A"+ctmInfo.getAct_net_nm()+"JOB t ");
		sql.append("\n where 1=1 ");
		sql.append("\n and t.odate = '"+curOrderYmd.substring(2)+"' ");
		sql.append("\n and t.delete_flag <> '1' ");
		sql.append("\n and (t.status='Executing' or t.status like 'Ended%' or t.status like 'Wait%' ) ");
		
		sql.append("\n group by t.application ");
		sql.append("\n order by t.application ");
		
		//System.out.println(sql);
		ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
		rs = ps.executeQuery();	
		
		while(rs.next()){
			Map<String,String> m = new HashMap<String,String>();
			m.put("svr_grp",s_data_center);
			m.put("work_grp",CommonUtil.isNull(rs.getString("work_grp")));
			m.put("cnt_total",CommonUtil.isNull(rs.getString("cnt_total")));
			m.put("cnt_total",CommonUtil.isNull(rs.getString("cnt_total")));
			m.put("cnt_wait",CommonUtil.isNull(rs.getString("cnt_wait")));
			m.put("cnt_running",CommonUtil.isNull(rs.getString("cnt_running")));
			m.put("cnt_error",CommonUtil.isNull(rs.getString("cnt_error")));
			m.put("cnt_success",CommonUtil.isNull(rs.getString("cnt_success")));
			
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

