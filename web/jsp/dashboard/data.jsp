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
	String svr_grp = CommonUtil.isNull(paramMap.get("svr_grp"));
	
	String gb = CommonUtil.isNull(paramMap.get("gb"));
	
	String job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	
	String curOrderYmd = CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H"));
	
	//curOrderYmd = "20170919";
	
	
	String SS_USER_CD 		= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_CD"));
	String SS_USER_GB 		= CommonUtil.isNull(request.getSession().getAttribute("SS_USER_GB"));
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
	
if("NORMAL".equals(job_kind) || "DR".equals(job_kind) || job_kind.startsWith("IPL")  || "CHK_L".equals(job_kind) ){
	if("FAIL".equals(gb)){
		
		sql.setLength(0);
		dataList.clear();
		
		sql.append("\n select ");
		sql.append("\n 		t1.order_ymd ");
		sql.append("\n 		,t1.job_id ");
		sql.append("\n 		,t1.cmd_node ");
		sql.append("\n 		,t1.job_status ");
		sql.append("\n 		,to_char(t1.start_date,'yyyymmddhh24miss') as start_date ");
		sql.append("\n 		,to_char(t1.end_date,'yyyymmddhh24miss') as end_date ");
		
		sql.append("\n from ws_act_job t1 ");
		sql.append("\n 		left outer join ws_job_info t2 on t1.job_id = t2.job_id and t1.ver_seq = t2.ver_seq ");
		sql.append("\n 		left outer join ws_user u4 on u4.user_cd = '" + SS_USER_CD + "' ");
		sql.append("\n where 1=1 ");
		sql.append("\n and t1.order_ymd = '"+curOrderYmd+"' ");
		sql.append("\n and t1.job_status <> '99' ");
		sql.append("\n and t2.job_kind = '"+job_kind+"' ");
		sql.append("\n and (case when t1.cyclic_yn='Y' and t1.cyclic_stop_ret='S' ");
		sql.append("\n 			then getCyclicStatus(t1.job_status,t1.cyclic_stop_ret,t1.cyclic_cnt,t1.cyclic_rerun_cnt)  ");
		sql.append("\n 			else t1.job_status end) = '03' ");
		
		if(!"".equals(job_work)){
			sql.append("\n and t2.job_work = '"+job_work+"' ");
		} else {
			if( !"99".equals(SS_USER_GB) && !"98".equals(SS_USER_GB) ) {
				job_work = "("
						+	"select c_cd "
						+	"from ws_custom_code "
						+	"where 1=1 "
						+	"and c_gb = 'JOB_WORK' "
						+	"and (group_cd = u4.group_cd or dept_cd = u4.dept_cd) "
						+	")";
				
				sql.append("\n and t2.job_work in "+job_work+" ");	
			}
		}
		sql.append("\n order by t1.end_date desc ");
		
		//System.out.println(sql);
		ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
		rs = ps.executeQuery();	
		
		//Fail Job List 목록제한갯수
		int limit_cnt = 10;
		int cnt = 0;
		while(rs.next()){
			cnt++;
			if(limit_cnt<cnt) break;
			
			Map<String,String> m = new HashMap<String,String>();
			m.put("order_ymd",CommonUtil.isNull(rs.getString("order_ymd")));
			m.put("job_id",CommonUtil.isNull(rs.getString("job_id")));
			m.put("cmd_node",CommonUtil.isNull(rs.getString("cmd_node")));
			m.put("job_status",CommonUtil.isNull(rs.getString("job_status")));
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
		sql.append("\n 		t1.order_ymd ");
		sql.append("\n 		,t1.job_id ");
		sql.append("\n 		,t1.cmd_node ");
		sql.append("\n 		,t1.job_status ");
		sql.append("\n 		,to_char(t1.start_date,'yyyymmddhh24miss') as start_date ");
		sql.append("\n 		,to_char(t1.end_date,'yyyymmddhh24miss') as end_date ");
		sql.append("\n from ws_act_job t1 ");
		sql.append("\n 		left outer join ws_job_info t2 on t1.job_id = t2.job_id and t1.ver_seq = t2.ver_seq ");
		sql.append("\n 		left outer join ws_user u4 on u4.user_cd = '" + SS_USER_CD + "' ");
		sql.append("\n where 1=1 ");
		sql.append("\n and t1.order_ymd = '"+curOrderYmd+"' ");
		sql.append("\n and t1.job_status <> '99' ");
		sql.append("\n and t1.start_date is not null ");
		sql.append("\n and t2.job_kind = '"+job_kind+"' ");
		
		if(!"".equals(job_work)){
			sql.append("\n and t2.job_work = '"+job_work+"' ");
		} else {
			if( !"99".equals(SS_USER_GB) && !"98".equals(SS_USER_GB) ) {
				job_work = "("
						+	"select c_cd "
						+	"from ws_custom_code "
						+	"where 1=1 "
						+	"and c_gb = 'JOB_WORK' "
						+	"and (group_cd = u4.group_cd or dept_cd = u4.dept_cd) "
						+	")";
				
				sql.append("\n and t2.job_work in "+job_work+" ");	
			}
		}
		sql.append("\n order by t1.end_date desc, t1.start_date desc ");
		
		System.out.println(sql);
		ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
		rs = ps.executeQuery();	
		
		//Processing Job List 목록제한갯수
		int limit_cnt = 20;
		int cnt = 0;
		while(rs.next()){
			cnt++;
			if(limit_cnt<cnt) break;
			
			Map<String,String> m = new HashMap<String,String>();
			m.put("order_ymd",CommonUtil.isNull(rs.getString("order_ymd")));
			m.put("job_id",CommonUtil.isNull(rs.getString("job_id")));
			m.put("cmd_node",CommonUtil.isNull(rs.getString("cmd_node")));
			m.put("job_status",CommonUtil.isNull(rs.getString("job_status")));
			m.put("start_date",CommonUtil.getDateFormat(1,rs.getString("start_date")));
			m.put("end_date",CommonUtil.getDateFormat(1,rs.getString("end_date")));
			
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
		sql.append("\n 		,nvl(sum (case when t1.job_status = '01' then 1 else 0 end),0) as cnt_wait ");
		sql.append("\n 		,nvl(sum (case when (case when t1.cyclic_yn='Y' then getCyclicStatus(t1.job_status,t1.cyclic_stop_ret,t1.cyclic_cnt,t1.cyclic_rerun_cnt) else t1.job_status end) in ('SB','02','KL','RO') then 1 else 0 end),0) as cnt_running ");
		sql.append("\n 		,nvl(sum (case when (case when t1.cyclic_yn='Y' then getCyclicStatus(t1.job_status,t1.cyclic_stop_ret,t1.cyclic_cnt,t1.cyclic_rerun_cnt) else t1.job_status end) = '03' then 1 else 0 end),0) as cnt_error ");
		sql.append("\n 		,nvl(sum (case when (case when t1.cyclic_yn='Y' then getCyclicStatus(t1.job_status,t1.cyclic_stop_ret,t1.cyclic_cnt,t1.cyclic_rerun_cnt) else t1.job_status end) = '04' then 1 else 0 end),0) as cnt_success ");
		sql.append("\n 		,to_char(min(start_date),'yyyymmddhh24miss') as start_date ");
		sql.append("\n 		,case when sum(1) = sum (case when t1.job_status in ('03','04') then 1 else 0 end) then to_char(max(end_date),'yyyymmddhh24miss') else null end as end_date ");
		
		sql.append("\n 		,count(distinct t2.job_work) as grp_cnt ");
		sql.append("\n 		,count(distinct  (case when t1.job_status not in ('03','04') then t2.job_work else null end) ) as grp_cnt_w ");
		
		sql.append("\n from ws_act_job t1 ");
		sql.append("\n 		left outer join ws_job_info t2 on t1.job_id = t2.job_id and t1.ver_seq = t2.ver_seq ");
		sql.append("\n 		left outer join ws_custom_code cc1 on cc1.c_gb='JOB_WORK' and t2.job_work = cc1.c_cd ");
		sql.append("\n 		left outer join ws_user u4 on u4.user_cd = '" + SS_USER_CD + "' ");
		sql.append("\n where 1=1 ");
		sql.append("\n and t1.order_ymd = '"+curOrderYmd+"' ");
		sql.append("\n and t1.job_status <> '99' ");
		sql.append("\n and t2.job_kind = '"+job_kind+"' ");
		
		if(!"".equals(job_work)){
			sql.append("\n and t2.job_work = '"+job_work+"' ");
		} else {
			if( !"99".equals(SS_USER_GB) && !"98".equals(SS_USER_GB) ) {
				job_work = "("
						+	"select c_cd "
						+	"from ws_custom_code "
						+	"where 1=1 "
						+	"and c_gb = 'JOB_WORK' "
						+	"and (group_cd = u4.group_cd or dept_cd = u4.dept_cd) "
						+	")";
				
				sql.append("\n and t2.job_work in "+job_work+" ");	
			}
		}
		
		if(!"".equals(svr_grp)){
			sql.append("\n and cc1.c_etc_5 = '"+svr_grp+"' ");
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
		sql.append("\n 		cc.c_etc_5 as svr_grp, cc.c_cd as work_grp, cc.c_nm as work_grp_nm");
		sql.append("\n 		,nvl(sum(1),0) as cnt_total ");
		sql.append("\n 		,nvl(sum (case when t1.job_status = '01' then 1 else 0 end),0) as cnt_wait ");
		sql.append("\n 		,nvl(sum (case when (case when t1.cyclic_yn='Y' then getCyclicStatus(t1.job_status,t1.cyclic_stop_ret,t1.cyclic_cnt,t1.cyclic_rerun_cnt) else t1.job_status end) in ('SB','02','KL','RO') then 1 else 0 end),0) as cnt_running ");
		sql.append("\n 		,nvl(sum (case when (case when t1.cyclic_yn='Y' then getCyclicStatus(t1.job_status,t1.cyclic_stop_ret,t1.cyclic_cnt,t1.cyclic_rerun_cnt) else t1.job_status end) = '03' then 1 else 0 end),0) as cnt_error ");
		sql.append("\n 		,nvl(sum (case when (case when t1.cyclic_yn='Y' then getCyclicStatus(t1.job_status,t1.cyclic_stop_ret,t1.cyclic_cnt,t1.cyclic_rerun_cnt) else t1.job_status end) = '04' then 1 else 0 end),0) as cnt_success ");
		sql.append("\n from ws_act_job t1 ");
		sql.append("\n 		left outer join ws_job_info t2 on t1.job_id = t2.job_id and t1.ver_seq = t2.ver_seq ");
		sql.append("\n 		left outer join ws_custom_code cc on cc.c_gb='JOB_WORK' and t2.job_work = cc.c_cd ");
		sql.append("\n 		left outer join ws_user u4 on u4.user_cd = '" + SS_USER_CD + "' ");
		sql.append("\n where 1=1 ");
		sql.append("\n and t1.order_ymd = '"+curOrderYmd+"' ");
		sql.append("\n and t1.job_status <> '99' ");
		sql.append("\n and t2.job_kind = '"+job_kind+"' ");
		
		if(!"".equals(job_work)){
			sql.append("\n and t2.job_work = '"+job_work+"' ");
		} else {
			if( !"99".equals(SS_USER_GB) && !"98".equals(SS_USER_GB) ) {
				job_work = "("
						+	"select c_cd "
						+	"from ws_custom_code "
						+	"where 1=1 "
						+	"and c_gb = 'JOB_WORK' "
						+	"and (group_cd = u4.group_cd or dept_cd = u4.dept_cd) "
						+	")";
				
				sql.append("\n and t2.job_work in "+job_work+" ");	
			}
		}
		
		sql.append("\n group by cc.c_etc_5, cc.c_cd, cc.c_nm ");
		sql.append("\n order by cc.c_etc_5 ");
		
		//System.out.println("sqlsqlsqlsqlsqlsqlsqlsqlsqlsqlsqlsql : " + sql);
		
		ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
		rs = ps.executeQuery();	
		
		while(rs.next()){
			Map<String,String> m = new HashMap<String,String>();
			m.put("svr_grp",CommonUtil.isNull(rs.getString("svr_grp")));
			m.put("work_grp",CommonUtil.isNull(rs.getString("work_grp")));
			m.put("work_grp_nm",CommonUtil.isNull(rs.getString("work_grp_nm")));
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

