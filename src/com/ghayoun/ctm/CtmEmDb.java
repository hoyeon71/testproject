package com.ghayoun.ctm;

import java.sql.*;
import java.io.*;
import java.util.*;
import java.util.Date;
import java.util.concurrent.*;
import java.text.*;

import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.common.util.*;
import com.ghayoun.ctm.bean.*;
import com.ghayoun.works.domain.CommonBean;
import com.ibatis.sqlmap.client.*;

public class CtmEmDb {
	private static final CtmEmDb ctmEmDb = new CtmEmDb();
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private CtmEmDb(){
		
	}
	
	public static CtmEmDb getInstance(){
		return ctmEmDb;
	}
	
	private Connection getConnetion(){
		Connection conn = null;
		try {
			conn = DbUtil.getConnection(CommonUtil.getDataSourceCtm());
		}catch(Exception e){
			logger.error("[getConnetion] : ", e);
		}
		return conn;
	}
	
	public CtmInfoBean getCtmInfo(String data_center) throws Exception{
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		CtmInfoBean ctmInfo = new CtmInfoBean();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select   ");
			sql.append("\n 	data_center ");
			sql.append("\n 	,active_net_name ");
			sql.append("\n 	,platform ");
			sql.append("\n 	,ctm_daily_time ");
			sql.append("\n 	,ctm_odate ");
			sql.append("\n 	,(case when definition_sync_mode='TwoWay' then 'Y' else 'N' end) as auto_sync_yn ");
			sql.append("\n 	,'N' as mf_yn ");
			sql.append("\n 	,ctm_host_name as host_name ");
			sql.append("\n 	,gtw_host_name ");
			sql.append("\n from "+tb_sc+".comm t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and data_center = ? ");
			
			logger.debug(sql.toString());
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			ps.setString(1, data_center);
			rs = ps.executeQuery();
			if(rs.next()){
				ctmInfo.setData_center(CommonUtil.isNull(rs.getString("data_center")));
				ctmInfo.setPlatform(CommonUtil.isNull(rs.getString("platform")));
				ctmInfo.setAct_net_nm(CommonUtil.isNull(rs.getString("active_net_name")));
				ctmInfo.setNewday_time(CommonUtil.isNull(rs.getString("ctm_daily_time")).substring(1));
				ctmInfo.setCur_order_ymd(CommonUtil.isNull(rs.getString("ctm_odate")));
				
				ctmInfo.setAuto_sync_yn(CommonUtil.isNull(rs.getString("auto_sync_yn")));
				ctmInfo.setMf_yn(CommonUtil.isNull(rs.getString("mf_yn")));
				
				ctmInfo.setHost_name(CommonUtil.isNull(rs.getString("host_name")));
				ctmInfo.setGtw_host_name(CommonUtil.isNull(rs.getString("gtw_host_name")));
			}else{
				throw new Exception("data_center is null.");
			}
			
		}catch(Exception e){
			logger.error("[getCtmInfo]["+data_center+"] : ", e);
			throw e;
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return ctmInfo;
	}
	

	public List<Map<String,String>> getEmAlarmList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<Map<String,String>> beanList = new ArrayList<Map<String,String>>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
			String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_host_ymd_s = CommonUtil.isNull(paramMap.get("s_host_ymd_s"));
			String s_host_ymd_e = CommonUtil.isNull(paramMap.get("s_host_ymd_e"));
			
			List<String> s_severitys = CommonUtil.getParamList(paramMap, "s_severitys");
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name ");
			sql.append("\n 	,(case when t.node_id is not null and length(t.node_id)>0 and t.node_id<>' ' then t.node_id else t.data_center end) as node_id ");
			sql.append("\n 	,t.data_center ");
			sql.append("\n 	,t.application as appl_name ");
			sql.append("\n 	,t.group_name ");
			sql.append("\n 	,t.order_id ");
			sql.append("\n 	,t.run_counter as run_cnt ");
			sql.append("\n 	,t.serial ");
			sql.append("\n 	,to_char(t.host_time,'yyyymmddhh24miss') as host_time ");
			sql.append("\n 	,t.severity ");
			sql.append("\n 	,t.message ");
			sql.append("\n 	,t.notes ");
			sql.append("\n from "+tb_sc+".alarm t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t.data_center = '"+s_data_center+"' ");
			
			if(s_severitys.size()>0){
				sql.append("\n and t.severity in ( ");
				for(int i=0;i<s_severitys.size();i++){
					if(i>0) sql.append(",");
					sql.append("'"+s_severitys.get(i)+"'");
				}
				sql.append("\n )");
			}
			
			if(!"".equals(s_job_work)) sql.append("\n and t.application = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t.group_name = ? ");
			
			sql.append("\n ) t where 1=1 ");
			if(!"".equals(s_job_id)) sql.append("\n and job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and job_name in ( "+sTmp+" )");
			}
			
			if(!"".equals(s_host_ymd_s)) sql.append("\n and host_time >= '"+s_host_ymd_s+"000000' ");
			if(!"".equals(s_host_ymd_e)) sql.append("\n and host_time <= '"+s_host_ymd_e+"235959' ");
			
			sql.append("\n order by serial desc ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_job_work)) 	ps.setString(++ps_n, s_job_work);
			if(!"".equals(s_job_grp)) 	ps.setString(++ps_n, s_job_grp);
			if(!"".equals(s_job_id)) 	ps.setString(++ps_n, s_job_id);
			if(!"".equals(sl_job_id)) 	ps.setString(++ps_n, sl_job_id);
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					ps.setString(++ps_n, aTmp[i].trim());
				}
			}
			
			rs = ps.executeQuery();
			while(rs.next()){
				Map<String,String> bean = new HashMap<String,String>();
				
				bean.put("job_name", CommonUtil.isNull(rs.getString("job_name")));
				bean.put("node_id", CommonUtil.isNull(rs.getString("node_id")));
				bean.put("data_center", CommonUtil.isNull(rs.getString("data_center")));
				bean.put("appl_name", CommonUtil.isNull(rs.getString("appl_name")));
				bean.put("group_name", CommonUtil.isNull(rs.getString("group_name")));
				bean.put("order_id", CommonUtil.isNull(rs.getString("order_id")));
				bean.put("run_cnt", CommonUtil.isNull(rs.getString("run_cnt")));
				bean.put("serial", CommonUtil.isNull(rs.getString("serial")));
				bean.put("host_time", CommonUtil.isNull(rs.getString("host_time")));
				bean.put("severity", CommonUtil.isNull(rs.getString("severity")));
				bean.put("message", CommonUtil.isNull(rs.getString("message")));
				bean.put("notes", CommonUtil.isNull(rs.getString("notes")));
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getEmAlarmList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}


	public List<String> getJobGrpList(String gb,String data_center,String job_work,String order_ymd,String order_ymd_s,String order_ymd_e){
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		List<String> jobGrps = new ArrayList<String>();
		StringBuffer sql = new StringBuffer();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(data_center);
			
			conn = this.getConnetion();
				
			sql.setLength(0);
			sql.append( "\n select  distinct t1.group_name as job_grp ");
			if("ACT".equals(gb)){
				sql.append( "\n from "+tb_sc+".A"+ctmInfo.getAct_net_nm()+"JOB t1 ");
				sql.append("\n where 1=1 ");
			}else{
				sql.append("\n from "+tb_sc+".def_tables_and_jobs t1 ");
				sql.append("\n where 1=1 ");
				sql.append("\n and t1.is_current_version = 'Y' ");
				sql.append("\n and t1.data_center = '"+data_center+"' ");
			}
			
			if(job_work!=null && !"".equals(job_work)){
				sql.append( "\n and t1.application = '"+job_work.replaceAll("'", "''")+"' ");
			}
			if("ACT".equals(gb) && order_ymd!=null && !"".equals(order_ymd)
									&& !(order_ymd_s!=null && !"".equals(order_ymd_s))
									&& !(order_ymd_e!=null && !"".equals(order_ymd_e))
									){
				sql.append( "\n and t1.odate = '"+order_ymd.substring(2)+"' ");
			}
			if("ACT".equals(gb) && order_ymd_s!=null && !"".equals(order_ymd_s)){
				sql.append( "\n and t1.odate >= '"+order_ymd_s.substring(2)+"' ");
			}
			if("ACT".equals(gb) && order_ymd_e!=null && !"".equals(order_ymd_e)){
				sql.append( "\n and t1.odate <= '"+order_ymd_e.substring(2)+"' ");
			}
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(),ResultSet.TYPE_FORWARD_ONLY,ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				jobGrps.add(CommonUtil.isNull(rs.getString("job_grp")));
			}
			
			if("ACT".equals(gb)){
				List<String> tmps = CtmWorks.getInstance().getJobGrpList(data_center, job_work, order_ymd, order_ymd_s, order_ymd_e);
				for(int i=0;i<tmps.size();i++){
					if(!jobGrps.contains(tmps.get(i))) jobGrps.add(tmps.get(i));
				}
			}
			
			Collections.sort(jobGrps);
		}catch(Exception e){
			logger.error("[CtmEmDb - getJobGrpList Exception] : " + e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return jobGrps;
	}
	
	public List<Map<String,String>> getActJobAvgList(String data_center, String max_time){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		String curYmd = CommonUtil.getCurDate("YMD");
		
		List<Map<String,String>> retList = new ArrayList<Map<String,String>>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select  ");
			sql.append("\n 	t.job_mem_name ");
			sql.append("\n 	,t.avg_run_time ");
			sql.append("\n 	,to_char(t.last_updated,'yyyymmddhh24miss') as avg_date ");
			sql.append("\n from "+tb_sc+".avg_run_info t, (select job_mem_name, max(last_updated) as last_updated from "+tb_sc+".avg_run_info where data_center = '"+data_center+"' group by job_mem_name) m ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t.job_mem_name=m.job_mem_name ");
			sql.append("\n and t.last_updated=m.last_updated ");
			sql.append("\n and data_center = '"+data_center+"' ");
			sql.append("\n ) t where 1=1  ");
			sql.append("\n and  avg_date >= '"+max_time+"' ");
			sql.append("\n order by avg_date ");
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				Map<String,String> mTmp = new HashMap<String,String>();
				
				mTmp.put("job_name", CommonUtil.isNull(rs.getString("job_mem_name")));
				mTmp.put("avg_run_time", CommonUtil.isNull(rs.getString("avg_run_time")));
				mTmp.put("avg_date", CommonUtil.isNull(rs.getString("avg_date")));
				
				retList.add(mTmp);
			}
			
		}catch(Exception e){
			logger.error("[getActJobAvgList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		return retList;
	}
	
	public List<String> getCalList(String data_center){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<String> calList = new ArrayList<String>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	calendar ");
			sql.append("\n 	,(case when calendar='"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' then 1 else 2 end) pre_sort ");
//			sql.append("\n from "+tb_sc+".df_calendar t ");
			sql.append("\n from df_calendar t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and cal_def_type = 'CAL' ");
			sql.append("\n and cal_status = 'Integrate' ");
			sql.append("\n and data_center = '"+data_center+"' ");
			sql.append("\n ) t ");
			sql.append("\n order by pre_sort, calendar ");
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				calList.add(CommonUtil.isNull(rs.getString("calendar")));
			}
			
		}catch(Exception e){
			logger.error("[getCalList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return calList;
	}
	
	public List<Map<String,String>> getCalYList(String data_center){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<Map<String,String>> calList = new ArrayList<Map<String,String>>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	calendar as cal_cd ");
			sql.append("\n 	,year as cal_y ");
			sql.append("\n 	,(case when calendar='"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' then 1 else 2 end) pre_sort ");
			sql.append("\n from "+tb_sc+".df_years t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and cal_def_type = 'CAL' ");
			sql.append("\n and cal_status = 'Integrate' ");
			sql.append("\n and data_center = '"+data_center+"' ");
			sql.append("\n ) t ");
			sql.append("\n order by pre_sort, cal_cd, cal_y");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				Map<String,String> m = new HashMap<String,String>();
				m.put("cal_cd", CommonUtil.isNull(rs.getString("cal_cd")));
				m.put("cal_y", CommonUtil.isNull(rs.getString("cal_y")));
				
				calList.add(m);
			}
			
		}catch(Exception e){
			logger.error("[getCalYList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return calList;
	}
	
	public List<String> getCalDateList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<String> calList = new ArrayList<String>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			String s_cal_cd = CommonUtil.isNull(paramMap.get("s_cal_cd"));
			String s_year = CommonUtil.isNull(paramMap.get("s_year"));
			
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select   ");
			sql.append("\n 	days_1||days_2 as days ");
//			sql.append("\n from "+tb_sc+".df_years t ");
			sql.append("\n from df_years t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and cal_def_type = 'CAL' ");
			sql.append("\n and cal_status = 'Integrate' ");
			sql.append("\n and data_center = '"+s_data_center+"' ");
			sql.append("\n and calendar = '"+s_cal_cd+"' ");
			sql.append("\n and year = '"+s_year+"' ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			if(rs.next()){
				char[] days = CommonUtil.isNull(rs.getString("days")).toCharArray();
				
				for(int i=0;i<days.length;i++){
					//System.out.print(days[i]);
					if(days[i]=='Y') calList.add(CommonUtil.getDateAddYMD(s_year+"0101", 0, 0, i));
				}
			}
			
		}catch(Exception e){
			logger.error("[getCalDateList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return calList;
	}

	public List<CtmTableBean> getSchedTableList(String data_center, String sched_table){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmTableBean> beanList = new ArrayList<CtmTableBean>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select   ");
			sql.append("\n 	data_center ");
			sql.append("\n 	,sched_table ");
			sql.append("\n 	,modified ");
			sql.append("\n 	,to_char(last_upload,'yyyymmddhh24miss') as last_upload ");
			sql.append("\n 	,user_daily ");
			sql.append("\n from "+tb_sc+".def_tables t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and data_center = '"+data_center+"' ");
			if(!"".equals(sched_table)) sql.append("\n and sched_table = '"+sched_table+"' ");
			sql.append("\n order by sched_table ");
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				CtmTableBean bean = new CtmTableBean();
				
				bean.setData_center(CommonUtil.isNull(rs.getString("data_center")));
				bean.setSched_table(CommonUtil.isNull(rs.getString("sched_table")));
				bean.setModified(CommonUtil.isNull(rs.getString("modified")));
				bean.setLast_upload(CommonUtil.isNull(rs.getString("last_upload")));
				bean.setUser_daily(CommonUtil.isNull(rs.getString("user_daily")));
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getSchedTableList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}
	

	public boolean isExistDefJob(String data_center, String sched_table, String job_name) throws Exception{
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		this.getCtmInfo(data_center);
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select count(1) as cnt from (  ");
			sql.append("\n select (case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name  ");
			sql.append("\n from "+tb_sc+".def_tables_and_jobs t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t.is_current_version = 'Y' ");
			sql.append("\n and t.data_center = '"+data_center+"' ");
			if(!"".equals(sched_table)) sql.append("\n and t.sched_table is not null and t.sched_table = '"+sched_table+"' ");
			sql.append("\n ) t where 1=1 ");
			
			sql.append("\n and job_name = '"+job_name.replaceAll("'", "''")+"' ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			if(rs.next()){
				if(rs.getInt("cnt")>0) return true;
			}
			
		}catch(Exception e){
			logger.error("[isExistDefJob] : ", e);
			throw e;
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		return false;
	}
	
	
	public List<String> getDefJobNameList(String data_center){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<String> beanList = new ArrayList<String>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select distinct job_name from ( ");
			sql.append("\n select ");
			sql.append("\n 	(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name ");
			sql.append("\n from "+tb_sc+".def_tables_and_jobs t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t.is_current_version = 'Y' ");
			sql.append("\n and t.data_center = ? ");
			sql.append("\n ) t where 1=1 ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			ps.setString(1, data_center);
			rs = ps.executeQuery();
			
			while(rs.next()){
				String job_name = CommonUtil.isNull(rs.getString("job_name"));
				
				if(!beanList.contains(job_name)) beanList.add(job_name);
			}
			
		}catch(Exception e){
			logger.error("[getDefJobNameList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}

	public Map<String,Long> getDefNodeJobCnt(Map<String, Object> paramMap) {
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
		String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
		String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
		
		Map<String,Long> m = new HashMap<String,Long>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select node_id, count(1) as cnt from (  ");
			sql.append("\n select   ");
			sql.append("\n 	(case when t.node_id is not null and length(t.node_id)>0 and t.node_id<>' ' then t.node_id else t.data_center end) as node_id ");
			sql.append("\n 	,1 ");
			sql.append("\n from "+tb_sc+".def_tables_and_jobs t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t.is_current_version = 'Y' ");
			sql.append("\n and t.data_center = '"+s_data_center+"' ");
			if(!"".equals(s_job_work)) sql.append("\n and t.application = '"+s_job_work.replaceAll("'", "''")+"' ");
			if(!"".equals(s_job_grp)) sql.append("\n and t.group_name = '"+s_job_grp.replaceAll("'", "''")+"' ");
			sql.append("\n ) t where 1=1 ");
			sql.append("\n group by node_id ");
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				m.put(CommonUtil.isNull(rs.getString("node_id")), (long)rs.getInt("cnt"));
			}
			
		}catch(Exception e){
			logger.error("[getNodeJobCnt]["+s_data_center+"] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return m;
	}

	public List<CtmJobBean> getDefJobList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobBean> beanList = new ArrayList<CtmJobBean>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			String lk_sort_yn = CommonUtil.isNull(paramMap.get("lk_sort_yn"));
			
			String s_newday_time = CommonUtil.isNull(paramMap.get("s_newday_time"));
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
			String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
			String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
			String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
			String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
			String s_critical_yn = CommonUtil.isNull(paramMap.get("s_critical_yn"));
			String s_cal_yn = CommonUtil.isNull(paramMap.get("s_cal_yn"));
			
			String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
			String sl_job_nm = CommonUtil.isNull(paramMap.get("sl_job_nm"));
			
			String s_user_nm = CommonUtil.isNull(paramMap.get("s_user_nm"));
			String s_user_cd = CommonUtil.isNull(paramMap.get("s_user_cd"));
			String sw_user_cd = CommonUtil.isNull(paramMap.get("sw_user_cd"));
			
			String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
			String s_ctm_table_id = CommonUtil.isNull(paramMap.get("s_ctm_table_id"));
			String s_ctm_job_id = CommonUtil.isNull(paramMap.get("s_ctm_job_id"));
			
			String s_job_conds = CommonUtil.isNull(paramMap.get("s_job_conds"));
			
			String s_job_conds_in = CommonUtil.isNull(paramMap.get("s_job_conds_in"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	t.data_center ");
			sql.append("\n 	,t.sched_table ");
			sql.append("\n 	,t.application as appl_name ");
			sql.append("\n 	,t.group_name ");
			sql.append("\n 	,(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name ");
			sql.append("\n 	,t.description ");
			
			sql.append("\n 	,t.appl_type ");
			sql.append("\n 	,t.appl_form ");
			sql.append("\n 	,t.task_type ");
			sql.append("\n 	,t.memname ");
			sql.append("\n 	,t.mem_lib ");
			sql.append("\n 	,t.cmd_line ");
			sql.append("\n 	,t.author ");
			sql.append("\n 	,t.owner ");
			sql.append("\n 	,t.priority ");
			sql.append("\n 	,t.critical ");
			sql.append("\n 	,t.confirm_flag ");
			sql.append("\n 	,t.cyclic ");
			sql.append("\n 	,t.cyclic_type ");
			sql.append("\n 	,t.ind_cyclic as cyclic_ind ");
			sql.append("\n 	,t.tolerance as cyclic_tolerance ");
			sql.append("\n 	,t.interval as cyclic_interval ");
			sql.append("\n 	,t.interval_sequence as cyclic_interval_sequence ");
			sql.append("\n 	,t.specific_times as cyclic_specific_times ");
			sql.append("\n 	,t.max_rerun as cyclic_max_rerun ");
			sql.append("\n 	,(case when t.node_id is not null and length(t.node_id)>0 and t.node_id<>' ' then t.node_id else t.data_center end) as node_id ");
			sql.append("\n 	,t.days_and_or ");
			sql.append("\n 	,t.days_cal ");
			sql.append("\n 	,t.weeks_cal ");
			sql.append("\n 	,t.day_str ");
			sql.append("\n 	,t.w_day_str ");
			sql.append("\n 	,t.max_wait ");
			sql.append("\n 	,t.from_time ");
			sql.append("\n 	,t.to_time ");
			
			if(!"".equals(s_newday_time)){
				sql.append("\n 	,( case when t.from_time is not null and length(t.from_time)>0 then case when t.from_time >= '"+s_newday_time+"' then '0'|| t.from_time else '1'|| t.from_time end else null end ) as sched_sort ");
			}else{
				sql.append("\n 	,( case when t.from_time is not null and length(t.from_time)>0 then t.from_time else null end ) as sched_sort ");
			}
			
			sql.append("\n 	,t.month_1 ");
			sql.append("\n 	,t.month_2 ");
			sql.append("\n 	,t.month_3 ");
			sql.append("\n 	,t.month_4 ");
			sql.append("\n 	,t.month_5 ");
			sql.append("\n 	,t.month_6 ");
			sql.append("\n 	,t.month_7 ");
			sql.append("\n 	,t.month_8 ");
			sql.append("\n 	,t.month_9 ");
			sql.append("\n 	,t.month_10 ");
			sql.append("\n 	,t.month_11 ");
			sql.append("\n 	,t.month_12 ");
			sql.append("\n 	,t.dates_str ");
			sql.append("\n 	,t.active_from ");
			sql.append("\n 	,t.active_till ");
			
			sql.append("\n 	,t.creation_date||substr(creation_time,1,4) as ins_date ");
			sql.append("\n 	,t.change_date||substr(change_time,1,4) as udt_date ");
			
			sql.append("\n 	,t.table_id ");
			sql.append("\n 	,t.job_id ");
			sql.append("\n 	,nvl(t1.in_job_cnt,0) as in_job_cnt ");
			sql.append("\n 	,incondition as in_key_info ");
			
			
			sql.append("\n 	,(case when st.crs_time='9999' then null else st.crs_time end) as crs_time ");
			sql.append("\n 	,(case when st.cri_time='9999' then null else st.cri_time end) as cri_time ");
			sql.append("\n 	,(case when st.max_time_min='9999' then null else cast(st.max_time_min as numeric) end) as max_time_min ");
			
			if(!"".equals(s_job_conds)){
				sql.append("\n 	,c_o.condition as cond_name ");
			}else if(!"".equals(s_job_conds_in)){
				sql.append("\n 	,c_i.condition as cond_name ");
			}
			
			sql.append("\n from "+tb_sc+".def_tables_and_jobs t ");
			sql.append("\n  				left outer join (select	table_id, job_id, LISTAGG(condition, ',') WITHIN GROUP(ORDER BY isn_) AS incondition, count(1) as in_job_cnt from "+tb_sc+".def_lnki_p where is_current_version='Y' group by table_id, job_id) t1 on t.table_id=t1.table_id and t.job_id=t1.job_id ");
			
			sql.append("\n  				left outer join ( select table_id, job_id ");
			sql.append("\n  										,min(case when when_cond='LATESUB' then shout_time else '9999' end) as crs_time ");
			sql.append("\n  										,min(case when when_cond='LATETIME' then shout_time else '9999' end) as cri_time ");
			sql.append("\n  										,min(case when when_cond='EXECTIME' then substr(shout_time,2) else '9999' end) as max_time_min ");
			sql.append("\n  									from "+tb_sc+".def_shout where is_current_version='Y'  ");
			sql.append("\n  									group by table_id, job_id ) st on t.table_id=st.table_id and t.job_id=st.job_id ");
			
			if(!"".equals(s_job_conds)){
				sql.append("\n  				left outer join "+tb_sc+".def_lnko_p c_o on c_o.is_current_version='Y' and t.table_id=c_o.table_id and t.job_id=c_o.job_id ");
			}else if(!"".equals(s_job_conds_in)){
				sql.append("\n  				left outer join "+tb_sc+".def_lnki_p c_i on c_i.is_current_version='Y' and t.table_id=c_i.table_id and t.job_id=c_i.job_id ");
			}
			
			sql.append("\n where 1=1 ");
			sql.append("\n and t.is_current_version = 'Y' ");
			sql.append("\n and t.data_center = '"+s_data_center+"' ");
			
			if(!"".equals(s_job_conds)){
				String[] aTmp = s_job_conds.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="'"+aTmp[i].trim()+"'";
				}
				sql.append("\n and c_o.condition in ( "+sTmp+" )");
			}else if(!"".equals(s_job_conds_in)){
				String[] aTmp = s_job_conds_in.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="'"+aTmp[i].trim()+"'";
				}
				sql.append("\n and c_i.condition in ( "+sTmp+" )");
			}
			
			if(!"".equals(s_ctm_table_id)) sql.append("\n and t.table_id = "+s_ctm_table_id+" ");
			if(!"".equals(s_ctm_job_id)) sql.append("\n and t.job_id = "+s_ctm_job_id+" ");
			
			if("N".equals(s_confirm_yn)) sql.append("\n and t.confirm_flag = '0' ");
			if("Y".equals(s_confirm_yn)) sql.append("\n and t.confirm_flag = '1' ");
			if("N".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '0' ");
			if("Y".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '1' ");
			if("N".equals(s_critical_yn)) sql.append("\n and t.critical = '0' ");
			if("Y".equals(s_critical_yn)) sql.append("\n and t.critical = '1' ");
			if("N".equals(s_cal_yn)) sql.append("\n and not(t.days_cal is not null and length(t.days_cal)>0 and t.days_cal<>' ' and t.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ) ");
			if("Y".equals(s_cal_yn)) sql.append("\n and t.days_cal is not null and length(t.days_cal)>0 and t.days_cal<>' ' and t.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ");
			
			if(!"".equals(s_job_work)) sql.append("\n and t.application = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t.group_name = ? ");
			
			sql.append("\n ) t where 1=1 ");
			if(!"".equals(s_job_id)) sql.append("\n and job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and job_name in ( "+sTmp+" )");
			}
			
			
			if(!"".equals(s_cmd_node)) sql.append("\n and node_id = ? ");
			if(!"".equals(sl_cmd_node)) sql.append("\n and node_id like ''||?||'%' ");
			sql.append("\n order by appl_name, node_id, group_name, sched_sort NULLS FIRST, job_name ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_job_work)) 	ps.setString(++ps_n, s_job_work);
			if(!"".equals(s_job_grp)) 	ps.setString(++ps_n, s_job_grp);
			if(!"".equals(s_job_id)) 	ps.setString(++ps_n, s_job_id);
			if(!"".equals(sl_job_id)) 	ps.setString(++ps_n, sl_job_id);
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					ps.setString(++ps_n, aTmp[i].trim());
				}
			}
			if(!"".equals(s_cmd_node)) 	ps.setString(++ps_n, s_cmd_node);
			if(!"".equals(sl_cmd_node)) ps.setString(++ps_n, sl_cmd_node);
			rs = ps.executeQuery();
			
			Set<String> forecastJobs =  null;
			if(!"".equals(s_order_ymd)) forecastJobs = CtmWorks.getInstance().getCtmJobForecastList(s_data_center,s_order_ymd);
			
			Map<String,CommonBean> mWorkInfo= CommonUtil.toMapCustomCodeList(CommonUtil.getCustomCodeList("CTM_JOB_WORK"));
			Map<String,CtmJobBean> mJobInfo = CtmWorks.getInstance().getCtmJobInfo(paramMap,"CTM");
			
			Map<String,Set<String>> mJobMain = null;
			if( s_job_class.startsWith("M") ){
				mJobMain = CtmWorks.getInstance().getJobMain(s_data_center,s_job_class.replaceAll("M", ""));
			}
			
			while(rs.next()){
				CtmJobBean bean = new CtmJobBean();
				
				bean.setKey_info(CommonUtil.isNull(rs.getString("data_center"))+"_"+CommonUtil.isNull(rs.getString("job_name")));
				bean.setKey_id("__ctm_"+CommonUtil.isNull(rs.getString("table_id"))+"_"+CommonUtil.isNull(rs.getString("job_id")));
				
				bean.setData_center(CommonUtil.isNull(rs.getString("data_center")));
				bean.setSched_table(CommonUtil.isNull(rs.getString("sched_table")));
				bean.setAppl_name(CommonUtil.isNull(rs.getString("appl_name")));
				bean.setGroup_name(CommonUtil.isNull(rs.getString("group_name")));
				bean.setJob_name(CommonUtil.isNull(rs.getString("job_name")));
				bean.setDescription(CommonUtil.isNull(rs.getString("description")));
				
				bean.setJob_id(bean.getJob_name());
				bean.setJob_nm(bean.getDescription());
				
				bean.setAppl_type(CommonUtil.isNull(rs.getString("appl_type")));
				bean.setAppl_form(CommonUtil.isNull(rs.getString("appl_form")));
				bean.setTask_type(CommonUtil.isNull(rs.getString("task_type")));
				bean.setMemname(CommonUtil.isNull(rs.getString("memname")));
				bean.setMem_lib(CommonUtil.isNull(rs.getString("mem_lib")));
				bean.setCmd_line(CommonUtil.isNull(rs.getString("cmd_line")));
				bean.setAuthor(CommonUtil.isNull(rs.getString("author")));
				bean.setOwner(CommonUtil.isNull(rs.getString("owner")));
				bean.setPriority(CommonUtil.isNull(rs.getString("priority")));
				bean.setCritical(CommonUtil.isNull(rs.getString("critical")));
				bean.setConfirm_flag(CommonUtil.isNull(rs.getString("confirm_flag")));
				
				bean.setCyclic(CommonUtil.isNull(rs.getString("cyclic")));
				bean.setCyclic_type(CommonUtil.isNull(rs.getString("cyclic_type")));
				bean.setCyclic_ind(CommonUtil.isNull(rs.getString("cyclic_ind")));
				bean.setCyclic_tolerance(CommonUtil.isNull(rs.getString("cyclic_tolerance")));
				bean.setCyclic_interval(CommonUtil.isNull(rs.getString("cyclic_interval")));
				bean.setCyclic_interval_sequence(CommonUtil.isNull(rs.getString("cyclic_interval_sequence")));
				bean.setCyclic_specific_times(CommonUtil.isNull(rs.getString("cyclic_specific_times")));
				bean.setCyclic_max_rerun(CommonUtil.isNull(rs.getString("cyclic_max_rerun")));
				
				bean.setNode_id(CommonUtil.isNull(rs.getString("node_id")));
				bean.setDays_and_or(CommonUtil.isNull(rs.getString("days_and_or")));
				bean.setDays_cal(CommonUtil.isNull(rs.getString("days_cal")));
				bean.setWeeks_cal(CommonUtil.isNull(rs.getString("weeks_cal")));
				bean.setDay_str(CommonUtil.isNull(rs.getString("day_str")));
				bean.setW_day_str(CommonUtil.isNull(rs.getString("w_day_str")));
				bean.setMax_wait(CommonUtil.isNull(rs.getString("max_wait")));
				bean.setFrom_time(CommonUtil.isNull(rs.getString("from_time")));
				bean.setTo_time(CommonUtil.isNull(rs.getString("to_time")));
				
				if(bean.getFrom_time().length()==4){
					bean.setFrom_time_h(bean.getFrom_time().substring(0,2));
					bean.setFrom_time_m(bean.getFrom_time().substring(2,4));
				}
				if(bean.getTo_time().length()==4){
					bean.setTo_time_h(bean.getTo_time().substring(0,2));
					bean.setTo_time_m(bean.getTo_time().substring(2,4));
				}
				
				bean.setMonth_1(CommonUtil.isNull(rs.getString("month_1")));
				bean.setMonth_2(CommonUtil.isNull(rs.getString("month_2")));
				bean.setMonth_3(CommonUtil.isNull(rs.getString("month_3")));
				bean.setMonth_4(CommonUtil.isNull(rs.getString("month_4")));
				bean.setMonth_5(CommonUtil.isNull(rs.getString("month_5")));
				bean.setMonth_6(CommonUtil.isNull(rs.getString("month_6")));
				bean.setMonth_7(CommonUtil.isNull(rs.getString("month_7")));
				bean.setMonth_8(CommonUtil.isNull(rs.getString("month_8")));
				bean.setMonth_9(CommonUtil.isNull(rs.getString("month_9")));
				bean.setMonth_10(CommonUtil.isNull(rs.getString("month_10")));
				bean.setMonth_11(CommonUtil.isNull(rs.getString("month_11")));
				bean.setMonth_12(CommonUtil.isNull(rs.getString("month_12")));
				bean.setDates_str(CommonUtil.isNull(rs.getString("dates_str")));
				bean.setActive_from(CommonUtil.isNull(rs.getString("active_from")));
				bean.setActive_till(CommonUtil.isNull(rs.getString("active_till")));
				
				bean.setIns_date(CommonUtil.isNull(rs.getString("ins_date")));
				bean.setUdt_date(CommonUtil.isNull(rs.getString("udt_date")));
				
				bean.setCtm_table_id(CommonUtil.isNull(rs.getString("table_id")));
				bean.setCtm_job_id(CommonUtil.isNull(rs.getString("job_id")));
				
				bean.setIn_job_cnt(CommonUtil.isNull(rs.getString("in_job_cnt")));
				bean.setIn_key_info(CommonUtil.isNull(rs.getString("in_key_info")));
				
				String crs_time = CommonUtil.isNull(rs.getString("crs_time"));
				String cri_time = CommonUtil.isNull(rs.getString("cri_time"));
				String max_time_min = CommonUtil.isNull(rs.getString("max_time_min"));
				
				if(crs_time.length()==4){
					bean.setCrs_time_h(crs_time.substring(0,2));
					bean.setCrs_time_m(crs_time.substring(2,4));
				}
				if(cri_time.length()==4){
					bean.setCri_time_h(cri_time.substring(0,2));
					bean.setCri_time_m(cri_time.substring(2,4));
				}
				bean.setMax_time_min(max_time_min);
				
				if(!"".equals(s_job_conds) || !"".equals(s_job_conds_in)){
					bean.setCond_name(CommonUtil.isNull(rs.getString("cond_name")));
					bean.setIn_ret(bean.getCond_name());
				}
				
				//job info
				if(mJobInfo.containsKey(bean.getKey_info())){
					CtmJobBean _bean = mJobInfo.get(bean.getKey_info());
					
					bean.setVer_seq(_bean.getVer_seq());
					bean.setJob_desc(_bean.getJob_desc());
					bean.setErr_desc(_bean.getErr_desc());
					bean.setJob_class(_bean.getJob_class());
					
					if(!"".equals(_bean.getJob_nm())) bean.setJob_nm(_bean.getJob_nm());
					
					bean.setOrder_date(_bean.getOrder_date());
					bean.setAvg_sec(_bean.getAvg_sec());
					
					bean.setUser_cd(_bean.getUser_cd());
					bean.setUser_nm(_bean.getUser_nm());
					bean.setDept_nm(_bean.getDept_nm());
					bean.setDuty_nm(_bean.getDuty_nm());
					bean.setSms_yn(_bean.getSms_yn());
					bean.setEmail_yn(_bean.getEmail_yn());
					bean.setMsg_yn(_bean.getMsg_yn());
					
					bean.setUser_cd_1(_bean.getUser_cd_1());
					bean.setUser_nm_1(_bean.getUser_nm_1());
					bean.setDept_nm_1(_bean.getDept_nm_1());
					bean.setDuty_nm_1(_bean.getDuty_nm_1());
					bean.setSms_yn_1(_bean.getSms_yn_1());
					bean.setEmail_yn_1(_bean.getEmail_yn_1());
					bean.setMsg_yn_1(_bean.getMsg_yn_1());
					
					bean.setUser_cd_2(_bean.getUser_cd_2());
					bean.setUser_nm_2(_bean.getUser_nm_2());
					bean.setDept_nm_2(_bean.getDept_nm_2());
					bean.setDuty_nm_2(_bean.getDuty_nm_2());
					bean.setSms_yn_2(_bean.getSms_yn_2());
					bean.setEmail_yn_2(_bean.getEmail_yn_2());
					bean.setMsg_yn_2(_bean.getMsg_yn_2());
					
					bean.setUser_cd_3(_bean.getUser_cd_3());
					bean.setUser_nm_3(_bean.getUser_nm_3());
					bean.setDept_nm_3(_bean.getDept_nm_3());
					bean.setDuty_nm_3(_bean.getDuty_nm_3());
					bean.setSms_yn_3(_bean.getSms_yn_3());
					bean.setEmail_yn_3(_bean.getEmail_yn_3());
					bean.setMsg_yn_3(_bean.getMsg_yn_3());
				}
				//work info
				if(mWorkInfo.containsKey(bean.getAppl_name())){
					bean.setJob_work_user_cd(mWorkInfo.get(bean.getAppl_name()).getC_user_cd());
					bean.setJob_work_user_cd_1(mWorkInfo.get(bean.getAppl_name()).getC_user_cd_1());
					bean.setJob_work_user_cd_2(mWorkInfo.get(bean.getAppl_name()).getC_user_cd_2());
					bean.setJob_work_user_cd_3(mWorkInfo.get(bean.getAppl_name()).getC_user_cd_3());
				}
				
				if( !"".equals(s_job_class) ){
					if(s_job_class.startsWith("M")){
						if(!mJobMain.get("APPLC").contains(bean.getAppl_name()) 
								&& !mJobMain.get("GROUP").contains(bean.getGroup_name())
								&& !mJobMain.get("JOB").contains(bean.getJob_id())
								) continue; 
					}else{
						if( !s_job_class.equals(bean.getJob_class()) ) continue;
					}
					
				}
				
				if(!"".equals(sl_job_nm)){
					if( CommonUtil.isNull(bean.getJob_nm()).indexOf(sl_job_nm)<0 ) continue;
				}
				
				if( ( !"".equals(s_user_nm) || !"".equals(s_user_cd) )
						&& !mJobInfo.containsKey(bean.getKey_info()) ) continue;
				
				if( !"".equals(sw_user_cd) 
						&& ( !sw_user_cd.equals(bean.getUser_cd()) || !sw_user_cd.equals(bean.getUser_cd_1()) || !sw_user_cd.equals(bean.getUser_cd_2()) || !sw_user_cd.equals(bean.getUser_cd_3())
								|| !sw_user_cd.equals(bean.getJob_work_user_cd()) || !sw_user_cd.equals(bean.getJob_work_user_cd_1()) || !sw_user_cd.equals(bean.getJob_work_user_cd_2()) || !sw_user_cd.equals(bean.getJob_work_user_cd_3())
										) ) continue;
				
				if(!"".equals(s_order_ymd) && !forecastJobs.contains(bean.getJob_name())) continue;
				
				
				beanList.add(bean);
			}
			
			if("Y".equals(lk_sort_yn)){
				return CommonUtil.toCtmJobLkSort(beanList, this.getDefJobLkList(paramMap));
			}
			
		}catch(Exception e){
			logger.error("[getDefJobList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}
	public List<CtmJobBean> getDefJobLkAllList(Map<String, Object> paramMap){

		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobBean> beanList = new ArrayList<CtmJobBean>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			Map<String, Object> condMap = new HashMap<String, Object>();
			
			List<String> in_job_chk = new ArrayList<String>();
			
			conn = this.getConnetion();
			while(true) {
				
				sql.setLength(0);
				sql.append("\n select * from (  ");
				sql.append("\n select   ");
				sql.append("\n 	t.data_center ");
				sql.append("\n 	,t.sched_table ");
				sql.append("\n 	,t.application as appl_name ");
				sql.append("\n 	,t.group_name ");
				sql.append("\n 	,(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name ");
				sql.append("\n 	,t.description ");
				sql.append("\n 	,t.appl_type ");
				sql.append("\n 	,t.appl_form ");
				sql.append("\n 	,t.task_type ");
				sql.append("\n 	,t.memname ");
				sql.append("\n 	,t.mem_lib ");
				sql.append("\n 	,t.cmd_line ");
				sql.append("\n 	,t.owner ");
				sql.append("\n 	,t.priority ");
				sql.append("\n 	,t.confirm_flag ");
				sql.append("\n 	,t.cyclic ");
//				sql.append("\n 	,t.cyclic_type ");
//				sql.append("\n 	,t.ind_cyclic as cyclic_ind ");
//				sql.append("\n 	,t.tolerance as cyclic_tolerance ");
//				sql.append("\n 	,t.interval as cyclic_interval ");
//				sql.append("\n 	,t.interval_sequence as cyclic_interval_sequence ");
//				sql.append("\n 	,t.specific_times as cyclic_specific_times ");
//				sql.append("\n 	,t.max_rerun as cyclic_max_rerun ");
				sql.append("\n 	,(case when t.node_id is not null and length(t.node_id)>0 and t.node_id<>' ' then t.node_id else t.data_center end) as node_id ");
//				sql.append("\n 	,t.days_and_or ");
				sql.append("\n 	,t.days_cal ");
//				sql.append("\n 	,t.weeks_cal ");
//				sql.append("\n 	,t.day_str ");
//				sql.append("\n 	,t.w_day_str ");
//				sql.append("\n 	,t.max_wait ");
				sql.append("\n 	,t.from_time ");
				sql.append("\n 	,t.to_time ");
//				sql.append("\n 	,t.month_1 ");
//				sql.append("\n 	,t.month_2 ");
//				sql.append("\n 	,t.month_3 ");
//				sql.append("\n 	,t.month_4 ");
//				sql.append("\n 	,t.month_5 ");
//				sql.append("\n 	,t.month_6 ");
//				sql.append("\n 	,t.month_7 ");
//				sql.append("\n 	,t.month_8 ");
//				sql.append("\n 	,t.month_9 ");
//				sql.append("\n 	,t.month_10 ");
//				sql.append("\n 	,t.month_11 ");
//				sql.append("\n 	,t.month_12 ");
//				sql.append("\n 	,t.dates_str ");
//				sql.append("\n 	,t.active_from ");
//				sql.append("\n 	,t.active_till ");
				sql.append("\n 	,t.creation_date||substr(creation_time,1,4) as ins_date ");
				sql.append("\n 	,t.change_date||substr(change_time,1,4) as udt_date ");
				sql.append("\n 	,t.table_id ");
				sql.append("\n 	,t.job_id ");
				sql.append("\n 	,nvl(t1.in_job_cnt,0) as in_job_cnt ");
				sql.append("\n 	,incondition as in_key_info ");
				
				sql.append("\n 	,(case when st.crs_time='9999' then null else st.crs_time end) as crs_time ");
				sql.append("\n 	,(case when st.cri_time='9999' then null else st.cri_time end) as cri_time ");
				sql.append("\n 	,(case when st.max_time_min='9999' then null else cast(st.max_time_min as numeric) end) as max_time_min ");
				
				
				sql.append("\n from "+tb_sc+".def_tables_and_jobs t ");
				
				sql.append("\n  				left outer join (	select	table_id, job_id, LISTAGG(condition, ',') WITHIN GROUP(ORDER BY isn_) AS incondition, count(1) as in_job_cnt "); 
				sql.append("\n  									from "+tb_sc+".def_lnki_p where is_current_version='Y' group by table_id, job_id ");
				sql.append("\n  								) t1 on t.table_id=t1.table_id and t.job_id=t1.job_id ");

				sql.append("\n  				left outer join (	select table_id, job_id ");
				sql.append("\n  										,min(case when when_cond='LATESUB' then shout_time else '9999' end) as crs_time ");
				sql.append("\n  										,min(case when when_cond='LATETIME' then shout_time else '9999' end) as cri_time ");
				sql.append("\n  										,min(case when when_cond='EXECTIME' then substr(shout_time,2) else '9999' end) as max_time_min ");
				sql.append("\n  									from "+tb_sc+".def_shout where is_current_version='Y'  ");
				sql.append("\n  									group by table_id, job_id ) st on t.table_id=st.table_id and t.job_id=st.job_id ");
				
				sql.append("\n where 1=1 ");
				sql.append("\n and t.is_current_version = 'Y' ");
				sql.append("\n and t.data_center = '"+s_data_center+"' ");

				
				sql.append("\n ) t where 1=1 ");
				if(!"".equals(s_job_ids)){
					String[] aTmp = s_job_ids.split(",");
					String sTmp = "";
					for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
						if(!"".equals(sTmp)) sTmp+=",";
						sTmp+="?";
					}
					sql.append("\n and job_name in ( "+sTmp+" )");
				} else {
					sql.append("\n and 1=2");
				}
				
				sql.append("\n order by appl_name, node_id, group_name, job_name ");
				
				logger.debug(sql.toString());
				ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
				
				int ps_n = 0;
				
				if(!"".equals(s_job_ids)){
					String[] aTmp = s_job_ids.split(",");
					for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
						ps.setString(++ps_n, aTmp[i].trim());
					}
				}
				
				
				rs = ps.executeQuery();
				
				if(!rs.isBeforeFirst() || s_job_ids.equals("")) {
					break;
				}
				
				Map<String, Object> condMapCopy = new HashMap<String, Object>(condMap);
				condMap.clear();
				
//				String out_job_find_before = out_job_find;
//				s_out_job	= s_job_ids;
				s_job_ids	= "";
				while(rs.next()){
					CtmJobBean bean = new CtmJobBean();
					
					bean.setKey_info(CommonUtil.isNull(rs.getString("data_center"))+"_"+CommonUtil.isNull(rs.getString("job_name")));
					bean.setKey_id("__ctm_"+CommonUtil.isNull(rs.getString("table_id"))+"_"+CommonUtil.isNull(rs.getString("job_id")));
					
					bean.setData_center(CommonUtil.isNull(rs.getString("data_center")));
					bean.setSched_table(CommonUtil.isNull(rs.getString("sched_table")));
					bean.setAppl_name(CommonUtil.isNull(rs.getString("appl_name")));
					bean.setGroup_name(CommonUtil.isNull(rs.getString("group_name")));
					
					String job_name		= CommonUtil.isNull(rs.getString("job_name"));
					bean.setJob_name(job_name);
					bean.setJob_id(job_name);
					
					String description	= CommonUtil.isNull(rs.getString("description"));
					bean.setDescription(description);
					bean.setJob_nm(description);
					
					bean.setAppl_type(CommonUtil.isNull(rs.getString("appl_type")));
					bean.setAppl_form(CommonUtil.isNull(rs.getString("appl_form")));
					bean.setTask_type(CommonUtil.isNull(rs.getString("task_type")));
					bean.setMemname(CommonUtil.isNull(rs.getString("memname")));
					bean.setMem_lib(CommonUtil.isNull(rs.getString("mem_lib")));
					bean.setCmd_line(CommonUtil.isNull(rs.getString("cmd_line")));
					bean.setOwner(CommonUtil.isNull(rs.getString("owner")));
					bean.setPriority(CommonUtil.isNull(rs.getString("priority")));
					bean.setConfirm_flag(CommonUtil.isNull(rs.getString("confirm_flag")));
					bean.setCyclic(CommonUtil.isNull(rs.getString("cyclic")));
//					bean.setCyclic_type(CommonUtil.isNull(rs.getString("cyclic_type")));
//					bean.setCyclic_ind(CommonUtil.isNull(rs.getString("cyclic_ind")));
//					bean.setCyclic_tolerance(CommonUtil.isNull(rs.getString("cyclic_tolerance")));
//					bean.setCyclic_interval(CommonUtil.isNull(rs.getString("cyclic_interval")));
//					bean.setCyclic_interval_sequence(CommonUtil.isNull(rs.getString("cyclic_interval_sequence")));
//					bean.setCyclic_specific_times(CommonUtil.isNull(rs.getString("cyclic_specific_times")));
//					bean.setCyclic_max_rerun(CommonUtil.isNull(rs.getString("cyclic_max_rerun")));
					bean.setNode_id(CommonUtil.isNull(rs.getString("node_id")));
//					bean.setDays_and_or(CommonUtil.isNull(rs.getString("days_and_or")));
					bean.setDays_cal(CommonUtil.isNull(rs.getString("days_cal")));
//					bean.setWeeks_cal(CommonUtil.isNull(rs.getString("weeks_cal")));
//					bean.setDay_str(CommonUtil.isNull(rs.getString("day_str")));
//					bean.setW_day_str(CommonUtil.isNull(rs.getString("w_day_str")));
//					bean.setMax_wait(CommonUtil.isNull(rs.getString("max_wait")));
					bean.setFrom_time(CommonUtil.isNull(rs.getString("from_time")));
					bean.setTo_time(CommonUtil.isNull(rs.getString("to_time")));
					if(bean.getFrom_time().length()==4){
						bean.setFrom_time_h(bean.getFrom_time().substring(0,2));
						bean.setFrom_time_m(bean.getFrom_time().substring(2,4));
					}
					if(bean.getTo_time().length()==4){
						bean.setTo_time_h(bean.getTo_time().substring(0,2));
						bean.setTo_time_m(bean.getTo_time().substring(2,4));
					}
//					bean.setMonth_1(CommonUtil.isNull(rs.getString("month_1")));
//					bean.setMonth_2(CommonUtil.isNull(rs.getString("month_2")));
//					bean.setMonth_3(CommonUtil.isNull(rs.getString("month_3")));
//					bean.setMonth_4(CommonUtil.isNull(rs.getString("month_4")));
//					bean.setMonth_5(CommonUtil.isNull(rs.getString("month_5")));
//					bean.setMonth_6(CommonUtil.isNull(rs.getString("month_6")));
//					bean.setMonth_7(CommonUtil.isNull(rs.getString("month_7")));
//					bean.setMonth_8(CommonUtil.isNull(rs.getString("month_8")));
//					bean.setMonth_9(CommonUtil.isNull(rs.getString("month_9")));
//					bean.setMonth_10(CommonUtil.isNull(rs.getString("month_10")));
//					bean.setMonth_11(CommonUtil.isNull(rs.getString("month_11")));
//					bean.setMonth_12(CommonUtil.isNull(rs.getString("month_12")));
//					bean.setDates_str(CommonUtil.isNull(rs.getString("dates_str")));
//					bean.setActive_from(CommonUtil.isNull(rs.getString("active_from")));
//					bean.setActive_till(CommonUtil.isNull(rs.getString("active_till")));
					
					bean.setIns_date(CommonUtil.isNull(rs.getString("ins_date")));
					bean.setUdt_date(CommonUtil.isNull(rs.getString("udt_date")));
					
					bean.setCtm_table_id(CommonUtil.isNull(rs.getString("table_id")));
					bean.setCtm_job_id(CommonUtil.isNull(rs.getString("job_id")));
					
					bean.setIn_job_cnt(CommonUtil.isNull(rs.getString("in_job_cnt")));
					
					String in_jobs = CommonUtil.isNull(rs.getString("in_key_info")).replace(CommonUtil.getMessage("CTM.COND.POSTFIX"), "");
					bean.setIn_key_info(in_jobs);
					
					String crs_time = CommonUtil.isNull(rs.getString("crs_time"));
					String cri_time = CommonUtil.isNull(rs.getString("cri_time"));
					String max_time_min = CommonUtil.isNull(rs.getString("max_time_min"));
					
					if(crs_time.length()==4){
						bean.setCrs_time_h(crs_time.substring(0,2));
						bean.setCrs_time_m(crs_time.substring(2,4));
					}
					if(cri_time.length()==4){
						bean.setCri_time_h(cri_time.substring(0,2));
						bean.setCri_time_m(cri_time.substring(2,4));
					}
					bean.setMax_time_min(max_time_min);

					String cond_name = "";
					
					cond_name = CommonUtil.isNull(condMapCopy.get(job_name));
					bean.setCond_name(cond_name);
					if(in_job_chk.contains(job_name)) {
						in_job_chk.remove(job_name);
					}
//					for(Map.Entry<String, Object> entry : condMapCopy.entrySet()){
//						if(CommonUtil.isNull(entry.getKey()).contains(job_name)) {
//							cond_name = CommonUtil.isNull(entry.getValue());
//							if(in_job_chk.contains(job_name)) {
//								in_job_chk.remove(job_name);
//							}
//							break;
//						}
//					 }
					
					String[] in_jobs_arr = in_jobs.split(",");
					for(int i = 0; i < in_jobs_arr.length; i++) {
						condMap.put(in_jobs_arr[i], job_name);
					}
					
					beanList.add(bean);
					
					in_job_chk.addAll(CommonUtil.toArrayList(in_jobs.split(",")));
					
					s_job_ids += !s_job_ids.equals("")?",":"";
					s_job_ids += in_jobs;
				}
				
				if(!condMapCopy.isEmpty()) {
					for(int i = 0; i < in_job_chk.size(); i++) {
						
						if(in_job_chk.get(i).trim().equals("")) continue;
						
						CtmJobBean beanTemp = new CtmJobBean();
						
						String in_job = in_job_chk.get(i);
						beanTemp.setJob_id(in_job);
						beanTemp.setJob_name(in_job);
						beanTemp.setCond_name(CommonUtil.isNull(condMapCopy.get(in_job)));
						beanTemp.setAct_yn("N");
						
						beanList.add(beanTemp);
					}
				}
				
//				s_out_job = s_job_ids;
			}
			
		}catch(Exception e){
			logger.error("[getDefJobList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}
	public List<CtmJobBean> getActJobLkAllList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobBean> beanList = new ArrayList<CtmJobBean>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String act_net_nm = CommonUtil.isNull(paramMap.get("act_net_nm"));
			
			String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
			
			Map<String, Object> condMap = new HashMap<String, Object>();
			
			List<String> in_job_chk = new ArrayList<String>();
			
			conn = this.getConnetion();
			while(true) {
				
				sql.setLength(0);
				sql.append("\n select * from (  ");
				sql.append("\n select   ");
				sql.append("\n 	'20'||t.odate as order_ymd ");
				sql.append("\n 	,t.order_id ");
				sql.append("\n 	,t.rerun_counter as run_cnt ");
				sql.append("\n 	,t.cpu_id ");
				sql.append("\n 	,(case when t.DELETE_FLAG='1' then 'Deleted' else t.state end) as state  ");
				sql.append("\n 	,t.status ");
				sql.append("\n 	,t.start_time ");
				sql.append("\n 	,t.end_time ");
				sql.append("\n 	,t.order_time ");
				sql.append("\n 	,(case when t.status = 'Wait User'  then '1' else '0' end) as confirm_flag  ");
				sql.append("\n 	,(case when t.state like 'Held%' then '1' else '0' end) as hold_flag  ");
				sql.append("\n 	,t.order_table as sched_table ");
				sql.append("\n 	,t.application as appl_name ");
				sql.append("\n 	,t.group_name ");
				sql.append("\n 	,(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name ");
				sql.append("\n 	,t.description ");
				sql.append("\n 	,t.appl_type ");
				sql.append("\n 	,t.appl_form ");
				sql.append("\n 	,t.task_type ");
				sql.append("\n 	,t.memname ");
				sql.append("\n 	,t.mem_lib ");
				sql.append("\n 	,t.cmd_line ");
				sql.append("\n 	,t.owner ");
				sql.append("\n 	,t.priority ");
				sql.append("\n 	,t.cyclic ");
//				sql.append("\n 	,t.cyclic_type ");
//				sql.append("\n 	,t.ind_cyclic as cyclic_ind ");
//				sql.append("\n 	,t.tolerance as cyclic_tolerance ");
//				sql.append("\n 	,t.interval as cyclic_interval ");
//				sql.append("\n 	,t.interval_sequence as cyclic_interval_sequence ");
//				sql.append("\n 	,t.specific_times as cyclic_specific_times ");
//				sql.append("\n 	,t.max_rerun as cyclic_max_rerun ");
				sql.append("\n 	,(case when t.nodegroup is not null and length(t.nodegroup)>0 and t.nodegroup<>' ' then t.nodegroup else '"+s_data_center+"' end) as node_id ");
				sql.append("\n 	,t.max_wait ");
				sql.append("\n 	,t.from_time ");
				sql.append("\n 	,t.to_time ");
				sql.append("\n 	,nvl(t1.in_job_cnt,0) as in_job_cnt ");
				sql.append("\n 	,incondition as in_key_info ");
				
				sql.append("\n 	,(case when st.crs_time='9999' then null else st.crs_time end) as crs_time ");
				sql.append("\n 	,(case when st.cri_time='9999' then null else st.cri_time end) as cri_time ");
				sql.append("\n 	,(case when st.max_time_min='9999' then null else cast(st.max_time_min as numeric) end) as max_time_min ");

				
				sql.append("\n from "+tb_sc+".A"+act_net_nm+"job t ");
				
				sql.append("\n  				left outer join (	select	order_id, LISTAGG(condition, ',') WITHIN GROUP(ORDER BY isn_) AS incondition, count(1) as in_job_cnt ");
				sql.append("\n  									from "+tb_sc+".A"+act_net_nm+"lnki_p where 1=1 group by order_id ");
				sql.append("\n  								) t1 on t.order_id=t1.order_id ");

				sql.append("\n  				left outer join ( select order_id ");
				sql.append("\n  										,min(case when when_cond='LATESUB' then shout_time else '9999' end) as crs_time ");
				sql.append("\n  										,min(case when when_cond='LATETIME' then shout_time else '9999' end) as cri_time ");
				sql.append("\n  										,min(case when when_cond='EXECTIME' then substr(shout_time,2) else '9999' end) as max_time_min ");
				sql.append("\n  									from "+tb_sc+".A"+act_net_nm+"shout where 1=1  ");
				sql.append("\n  									group by order_id ) st on t.order_id=st.order_id ");

				
				sql.append("\n where 1=1 ");
				if(!"".equals(s_order_ymd)) sql.append("\n and t.odate = '"+s_order_ymd.replaceAll("'", "''").substring(2)+"' ");
				
				sql.append("\n ) t where 1=1 ");
				if(!"".equals(s_job_ids)){
					String[] aTmp = s_job_ids.split(",");
					String sTmp = "";
					for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
						if(!"".equals(sTmp)) sTmp+=",";
						sTmp+="?";
					}
					sql.append("\n and job_name in ( "+sTmp+" )");
				} else {
					sql.append("\n and 1=2");
				}
				
				sql.append("\n order by appl_name, node_id, group_name, job_name ");
				
				logger.debug(sql.toString());
				ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
				
				int ps_n = 0;
				
				if(!"".equals(s_job_ids)){
					String[] aTmp = s_job_ids.split(",");
					for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
						ps.setString(++ps_n, aTmp[i].trim());
					}
				}
				
				
				rs = ps.executeQuery();
				
				if(!rs.isBeforeFirst() || s_job_ids.equals("")) {
					break;
				}
				
				Map<String, Object> condMapCopy = new HashMap<String, Object>(condMap);
				condMap.clear();
				
				s_job_ids	= "";
				while(rs.next()){
					CtmJobBean bean = new CtmJobBean();
					
					String key = CommonUtil.isNull(rs.getString("order_ymd"))+"_"+CommonUtil.isNull(rs.getString("order_id"));
					
					bean.setAct_yn("Y");
					bean.setData_center(s_data_center);
					
					bean.setKey_info(bean.getData_center()+"_"+CommonUtil.isNull(rs.getString("job_name")));
					bean.setKey_id("__ctm_"+key);
					
					bean.setOrder_ymd(CommonUtil.isNull(rs.getString("order_ymd")));
					bean.setOrder_id(CommonUtil.isNull(rs.getString("order_id")));
					bean.setRun_cnt(CommonUtil.isNull(rs.getString("run_cnt")));
					bean.setCpu_id(CommonUtil.isNull(rs.getString("cpu_id")));
					bean.setState(CommonUtil.isNull(rs.getString("state")));
					bean.setStatus(CommonUtil.isNull(rs.getString("status")));
					bean.setStart_time(CommonUtil.isNull(rs.getString("start_time")));
					bean.setEnd_time(CommonUtil.isNull(rs.getString("end_time")));
					bean.setOrder_time(CommonUtil.isNull(rs.getString("order_time")));
					bean.setHold_flag(CommonUtil.isNull(rs.getString("hold_flag")));
					
					bean.setSched_table(CommonUtil.isNull(rs.getString("sched_table")));
					bean.setAppl_name(CommonUtil.isNull(rs.getString("appl_name")));
					bean.setGroup_name(CommonUtil.isNull(rs.getString("group_name")));
					
					String job_name		= CommonUtil.isNull(rs.getString("job_name"));
					bean.setJob_name(job_name);
					bean.setJob_id(job_name);
					
					String description	= CommonUtil.isNull(rs.getString("description"));
					bean.setDescription(description);
					bean.setJob_nm(description);
					
					bean.setAppl_type(CommonUtil.isNull(rs.getString("appl_type")));
					bean.setAppl_form(CommonUtil.isNull(rs.getString("appl_form")));
					bean.setTask_type(CommonUtil.isNull(rs.getString("task_type")));
					bean.setMemname(CommonUtil.isNull(rs.getString("memname")));
					bean.setMem_lib(CommonUtil.isNull(rs.getString("mem_lib")));
					bean.setCmd_line(CommonUtil.isNull(rs.getString("cmd_line")));
					bean.setOwner(CommonUtil.isNull(rs.getString("owner")));
					bean.setPriority(CommonUtil.isNull(rs.getString("priority")));
					bean.setConfirm_flag(CommonUtil.isNull(rs.getString("confirm_flag")));
					bean.setCyclic(CommonUtil.isNull(rs.getString("cyclic")));
//					bean.setCyclic_type(CommonUtil.isNull(rs.getString("cyclic_type")));
//					bean.setCyclic_ind(CommonUtil.isNull(rs.getString("cyclic_ind")));
//					bean.setCyclic_tolerance(CommonUtil.isNull(rs.getString("cyclic_tolerance")));
//					bean.setCyclic_interval(CommonUtil.isNull(rs.getString("cyclic_interval")));
//					bean.setCyclic_interval_sequence(CommonUtil.isNull(rs.getString("cyclic_interval_sequence")));
//					bean.setCyclic_specific_times(CommonUtil.isNull(rs.getString("cyclic_specific_times")));
//					bean.setCyclic_max_rerun(CommonUtil.isNull(rs.getString("cyclic_max_rerun")));
					bean.setNode_id(CommonUtil.isNull(rs.getString("node_id")));
					bean.setMax_wait(CommonUtil.isNull(rs.getString("max_wait")));
					bean.setFrom_time(CommonUtil.isNull(rs.getString("from_time")));
					bean.setTo_time(CommonUtil.isNull(rs.getString("to_time")));
					if(bean.getFrom_time().length()==4){
						bean.setFrom_time_h(bean.getFrom_time().substring(0,2));
						bean.setFrom_time_m(bean.getFrom_time().substring(2,4));
					}
					if(bean.getTo_time().length()==4){
						bean.setTo_time_h(bean.getTo_time().substring(0,2));
						bean.setTo_time_m(bean.getTo_time().substring(2,4));
					}
					
//					bean.setIns_date(CommonUtil.isNull(rs.getString("ins_date")));
//					bean.setUdt_date(CommonUtil.isNull(rs.getString("udt_date")));
					
					bean.setOrder_id(CommonUtil.isNull(rs.getString("order_id")));
					
					bean.setIn_job_cnt(CommonUtil.isNull(rs.getString("in_job_cnt")));
					
					String in_jobs = CommonUtil.isNull(rs.getString("in_key_info")).replace(CommonUtil.getMessage("CTM.COND.POSTFIX"), "");
					bean.setIn_key_info(in_jobs);
					
					String crs_time = CommonUtil.isNull(rs.getString("crs_time"));
					String cri_time = CommonUtil.isNull(rs.getString("cri_time"));
					String max_time_min = CommonUtil.isNull(rs.getString("max_time_min"));
					
					if(crs_time.length()==4){
						bean.setCrs_time_h(crs_time.substring(0,2));
						bean.setCrs_time_m(crs_time.substring(2,4));
					}
					if(cri_time.length()==4){
						bean.setCri_time_h(cri_time.substring(0,2));
						bean.setCri_time_m(cri_time.substring(2,4));
					}
					bean.setMax_time_min(max_time_min);

					String cond_name = "";
					
					cond_name = CommonUtil.isNull(condMapCopy.get(job_name));
					bean.setCond_name(cond_name);
					if(in_job_chk.contains(job_name)) {
						in_job_chk.remove(job_name);
					}
					
					String[] in_jobs_arr = in_jobs.split(",");
					for(int i = 0; i < in_jobs_arr.length; i++) {
						condMap.put(in_jobs_arr[i], job_name);
					}
					
					beanList.add(bean);
					
					in_job_chk.addAll(CommonUtil.toArrayList(in_jobs.split(",")));
					
					s_job_ids += !s_job_ids.equals("")?",":"";
					s_job_ids += in_jobs;
				}
				
				if(!condMapCopy.isEmpty()) {
					for(int i = 0; i < in_job_chk.size(); i++) {
						
						if(in_job_chk.get(i).trim().equals("")) continue;
						
						CtmJobBean beanTemp = new CtmJobBean();
						
						String in_job = in_job_chk.get(i);
						beanTemp.setJob_id(in_job);
						beanTemp.setJob_name(in_job);
						beanTemp.setCond_name(CommonUtil.isNull(condMapCopy.get(in_job)));
						beanTemp.setAct_yn("N");
						
						beanList.add(beanTemp);
					}
				}
				
			}
			
		}catch(Exception e){
			logger.error("[getDefJobList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}

	public List<CtmJobBean> getDefJobLkList(Map<String, Object> paramMap){
		List<CtmJobBean> beanList = new ArrayList<CtmJobBean>();
		
		List<CtmJobCondOutBean> outList = this.getDefJobCondOutList(paramMap);
		List<CtmJobCondInBean> inList = this.getDefJobCondInList(paramMap);
		
		Map<String,List<CtmJobCondOutBean>> mOuts = new HashMap<String,List<CtmJobCondOutBean>>();
		for(int i=0;i<outList.size();i++){
			String cond_nm = outList.get(i).getCond_name();
			if(!mOuts.containsKey(cond_nm)) mOuts.put(cond_nm, new ArrayList<CtmJobCondOutBean>());
			
			mOuts.get(cond_nm).add(outList.get(i));
		}
		
		for(int i=0;i<inList.size();i++){
			CtmJobCondInBean inBean = inList.get(i);
			
			String cond_nm = inBean.getCond_name();
			if( mOuts.containsKey(cond_nm) ){
				List<CtmJobCondOutBean> outBeanList = mOuts.get(cond_nm);
				
				for(int n=0;n<outBeanList.size();n++){
					CtmJobCondOutBean outBean = outBeanList.get(n);
					
					CtmJobBean bean = new CtmJobBean();
					bean.setKey_id(inBean.getKey());
					
					bean.setIn_opt(inBean.getAnd_or());
					bean.setIn_order(inBean.getIsn_());
					bean.setIn_ret(inBean.getCond_name());
					
					bean.setIn_key_id(outBean.getKey());
					
					beanList.add(bean);
				}
			/*}else{
				CtmJobBean bean = new CtmJobBean();
				bean.setKey_id(inBean.getKey());
				
				bean.setIn_opt(inBean.getAnd_or());
				bean.setIn_order(inBean.getIsn_());
				bean.setIn_ret(inBean.getCond_name());
				
				bean.setIn_key_id("");
				
				beanList.add(bean);*/
			}
		}
		
		return beanList;
	}
	
	public List<CtmJobCondOutBean> getDefJobCondOutList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobCondOutBean> beanList = new ArrayList<CtmJobCondOutBean>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
			String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
			String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
			String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
			String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
			String s_critical_yn = CommonUtil.isNull(paramMap.get("s_critical_yn"));
			String s_cal_yn = CommonUtil.isNull(paramMap.get("s_cal_yn"));
			
			String s_ctm_table_id = CommonUtil.isNull(paramMap.get("s_ctm_table_id"));
			String s_ctm_job_id = CommonUtil.isNull(paramMap.get("s_ctm_job_id"));
			
			String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
			
			//info
			String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	t.application as appl_name,t.group_name ");
			sql.append("\n 	,(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name ");
			sql.append("\n 	,t.table_id ");
			sql.append("\n 	,t.job_id ");
			sql.append("\n 	,t1.condition as cond_name ");
			sql.append("\n 	,t1.odate ");
			sql.append("\n 	,t1.sign ");
			sql.append("\n 	,t1.isn_ ");
			sql.append("\n 	,(case when t.node_id is not null and length(t.node_id)>0 and t.node_id<>' ' then t.node_id else t.data_center end) as node_id ");
			sql.append("\n from "+tb_sc+".def_tables_and_jobs t ");
			sql.append("\n  				left outer join "+tb_sc+".def_lnko_p t1 on t1.is_current_version='Y' and t.table_id=t1.table_id and t.job_id=t1.job_id ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t.is_current_version = 'Y' ");
			sql.append("\n and t1.job_id is not null ");
			sql.append("\n and t.data_center = '"+s_data_center+"' ");
			if(!"".equals(s_ctm_table_id)) sql.append("\n and t.table_id = "+s_ctm_table_id+" ");
			if(!"".equals(s_ctm_job_id)) sql.append("\n and t.job_id = "+s_ctm_job_id+" ");
			
			if("N".equals(s_confirm_yn)) sql.append("\n and t.confirm_flag = '0' ");
			if("Y".equals(s_confirm_yn)) sql.append("\n and t.confirm_flag = '1' ");
			if("N".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '0' ");
			if("Y".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '1' ");
			if("N".equals(s_critical_yn)) sql.append("\n and t.critical = '0' ");
			if("Y".equals(s_critical_yn)) sql.append("\n and t.critical = '1' ");
			if("N".equals(s_cal_yn)) sql.append("\n and not(t.days_cal is not null and length(t.days_cal)>0 and t.days_cal<>' ' and t.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ) ");
			if("Y".equals(s_cal_yn)) sql.append("\n and t.days_cal is not null and length(t.days_cal)>0 and t.days_cal<>' ' and t.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ");
			
			if(!"".equals(s_job_work)) sql.append("\n and t.application = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t.group_name = ? ");
			
			sql.append("\n ) t where 1=1 ");
			if(!"".equals(s_job_id)) sql.append("\n and job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and job_name in ( "+sTmp+" )");
			}
			
			if(!"".equals(s_cmd_node)) sql.append("\n and node_id = ? ");
			if(!"".equals(sl_cmd_node)) sql.append("\n and node_id like ''||?||'%' ");
			sql.append("\n order by table_id, job_id, isn_ ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_job_work)) 	ps.setString(++ps_n, s_job_work);
			if(!"".equals(s_job_grp)) 	ps.setString(++ps_n, s_job_grp);
			if(!"".equals(s_job_id)) 	ps.setString(++ps_n, s_job_id);
			if(!"".equals(sl_job_id)) 	ps.setString(++ps_n, sl_job_id);
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					ps.setString(++ps_n, aTmp[i].trim());
				}
			}
			if(!"".equals(s_cmd_node)) 	ps.setString(++ps_n, s_cmd_node);
			if(!"".equals(sl_cmd_node)) ps.setString(++ps_n, sl_cmd_node);
			rs = ps.executeQuery();
			
			Set<String> forecastJobs =  null;
			if(!"".equals(s_order_ymd)) forecastJobs = CtmWorks.getInstance().getCtmJobForecastList(s_data_center,s_order_ymd);
			
			Map<String,CtmJobBean> mJobInfo = null;
			Map<String,Set<String>> mJobMain = null;
			if(!"".equals(s_job_class)){
				mJobInfo = CtmWorks.getInstance().getCtmJobInfo(paramMap,"CTM");
				
				if( s_job_class.startsWith("M") ){
					mJobMain = CtmWorks.getInstance().getJobMain(s_data_center,s_job_class.replaceAll("M", ""));
				}
			}
			
			while(rs.next()){
				CtmJobCondOutBean bean = new CtmJobCondOutBean();
				
				String key = CommonUtil.isNull(rs.getString("table_id"))+"_"+CommonUtil.isNull(rs.getString("job_id"));
				bean.setKey("__ctm_"+key);
				
				bean.setCond_name(CommonUtil.isNull(rs.getString("cond_name")));
				bean.setOdate(CommonUtil.isNull(rs.getString("odate")));
				bean.setSign(CommonUtil.isNull(rs.getString("sign")));
				
				bean.setIsn_(CommonUtil.isNull(rs.getString("isn_")));
				
				String appl_name = CommonUtil.isNull(rs.getString("appl_name"));
				String group_name = CommonUtil.isNull(rs.getString("group_name"));
				String job_name = CommonUtil.isNull(rs.getString("job_name"));
				String job_class = "";
				String key_info = s_data_center+"_"+CommonUtil.isNull(rs.getString("job_name"));
				if(mJobInfo !=null && mJobInfo.containsKey(key_info)){
					job_class = mJobInfo.get(key_info).getJob_class();
				}
				if( mJobMain !=null && !"".equals(s_job_class) ){
					if(s_job_class.startsWith("M")){
						if(!mJobMain.get("APPLC").contains(appl_name) 
								&& !mJobMain.get("GROUP").contains(group_name)
								&& !mJobMain.get("JOB").contains(job_name)
								) continue; 
					}else{
						if( !s_job_class.equals(job_class) ) continue;
					}
				}
				
				if(!"".equals(s_order_ymd) && !forecastJobs.contains(job_name)) continue;
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getDefJobCondOutList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}

	public List<CtmJobCondInBean> getDefJobCondInList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobCondInBean> beanList = new ArrayList<CtmJobCondInBean>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
			String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
			String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
			String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
			String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
			String s_critical_yn = CommonUtil.isNull(paramMap.get("s_critical_yn"));
			String s_cal_yn = CommonUtil.isNull(paramMap.get("s_cal_yn"));
			
			String s_ctm_table_id = CommonUtil.isNull(paramMap.get("s_ctm_table_id"));
			String s_ctm_job_id = CommonUtil.isNull(paramMap.get("s_ctm_job_id"));
			
			String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
			
			//info
			String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	t.application as appl_name,t.group_name ");
			sql.append("\n 	,(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name ");
			sql.append("\n 	,t.table_id ");
			sql.append("\n 	,t.job_id ");
			sql.append("\n 	,t1.condition as cond_name ");
			sql.append("\n 	,t1.odate ");
			sql.append("\n 	,t1.and_or ");
			sql.append("\n 	,t1.parentheses ");
			sql.append("\n 	,t1.isn_ ");
			sql.append("\n 	,(case when t.node_id is not null and length(t.node_id)>0 and t.node_id<>' ' then t.node_id else t.data_center end) as node_id ");
			sql.append("\n from "+tb_sc+".def_tables_and_jobs t ");
			sql.append("\n  				left outer join "+tb_sc+".def_lnki_p t1 on t1.is_current_version='Y' and t.table_id=t1.table_id and t.job_id=t1.job_id ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t.is_current_version = 'Y' ");
			sql.append("\n and t1.job_id is not null ");
			sql.append("\n and t.data_center = '"+s_data_center+"' ");
			if(!"".equals(s_ctm_table_id)) sql.append("\n and t.table_id = "+s_ctm_table_id+" ");
			if(!"".equals(s_ctm_job_id)) sql.append("\n and t.job_id = "+s_ctm_job_id+" ");
			
			if("N".equals(s_confirm_yn)) sql.append("\n and t.confirm_flag = '0' ");
			if("Y".equals(s_confirm_yn)) sql.append("\n and t.confirm_flag = '1' ");
			if("N".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '0' ");
			if("Y".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '1' ");
			if("N".equals(s_critical_yn)) sql.append("\n and t.critical = '0' ");
			if("Y".equals(s_critical_yn)) sql.append("\n and t.critical = '1' ");
			if("N".equals(s_cal_yn)) sql.append("\n and not(t.days_cal is not null and length(t.days_cal)>0 and t.days_cal<>' ' and t.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ) ");
			if("Y".equals(s_cal_yn)) sql.append("\n and t.days_cal is not null and length(t.days_cal)>0 and t.days_cal<>' ' and t.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ");
			
			if(!"".equals(s_job_work)) sql.append("\n and t.application = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t.group_name = ? ");
			
			sql.append("\n ) t where 1=1 ");
			if(!"".equals(s_job_id)) sql.append("\n and job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and job_name in ( "+sTmp+" )");
			}
			
			if(!"".equals(s_cmd_node)) sql.append("\n and node_id = ? ");
			if(!"".equals(sl_cmd_node)) sql.append("\n and node_id like ''||?||'%' ");
			sql.append("\n order by table_id, job_id, isn_ ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_job_work)) 	ps.setString(++ps_n, s_job_work);
			if(!"".equals(s_job_grp)) 	ps.setString(++ps_n, s_job_grp);
			if(!"".equals(s_job_id)) 	ps.setString(++ps_n, s_job_id);
			if(!"".equals(sl_job_id)) 	ps.setString(++ps_n, sl_job_id);
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					ps.setString(++ps_n, aTmp[i].trim());
				}
			}
			if(!"".equals(s_cmd_node)) 	ps.setString(++ps_n, s_cmd_node);
			if(!"".equals(sl_cmd_node)) ps.setString(++ps_n, sl_cmd_node);
			rs = ps.executeQuery();
			
			Set<String> forecastJobs =  null;
			if(!"".equals(s_order_ymd)) forecastJobs = CtmWorks.getInstance().getCtmJobForecastList(s_data_center,s_order_ymd);
			
			
			Map<String,CtmJobBean> mJobInfo = null;
			Map<String,Set<String>> mJobMain = null;
			if(!"".equals(s_job_class)){
				mJobInfo = CtmWorks.getInstance().getCtmJobInfo(paramMap,"CTM");
				
				if( s_job_class.startsWith("M") ){
					mJobMain = CtmWorks.getInstance().getJobMain(s_data_center,s_job_class.replaceAll("M", ""));
				}
			}
			
			while(rs.next()){
				CtmJobCondInBean bean = new CtmJobCondInBean();
				
				String key = CommonUtil.isNull(rs.getString("table_id"))+"_"+CommonUtil.isNull(rs.getString("job_id"));
				bean.setKey("__ctm_"+key);
				
				bean.setCond_name(CommonUtil.isNull(rs.getString("cond_name")));
				bean.setOdate(CommonUtil.isNull(rs.getString("odate")));
				bean.setAnd_or(CommonUtil.isNull(rs.getString("and_or")));
				bean.setParentheses(CommonUtil.isNull(rs.getString("parentheses")));
				
				bean.setIsn_(CommonUtil.isNull(rs.getString("isn_")));
				
				
				String appl_name = CommonUtil.isNull(rs.getString("appl_name"));
				String group_name = CommonUtil.isNull(rs.getString("group_name"));
				String job_name = CommonUtil.isNull(rs.getString("job_name"));
				
				bean.setAppl_name(appl_name);
				bean.setGroup_name(group_name);
				bean.setJob_name(job_name);
				
				String job_class = "";
				String key_info = s_data_center+"_"+CommonUtil.isNull(rs.getString("job_name"));
				if(mJobInfo !=null && mJobInfo.containsKey(key_info)){
					job_class = mJobInfo.get(key_info).getJob_class();
				}
				if( mJobMain !=null && !"".equals(s_job_class) ){
					if(s_job_class.startsWith("M")){
						if(!mJobMain.get("APPLC").contains(appl_name) 
								&& !mJobMain.get("GROUP").contains(group_name)
								&& !mJobMain.get("JOB").contains(job_name)
								) continue; 
					}else{
						if( !s_job_class.equals(job_class) ) continue;
					}
				}
				
				if(!"".equals(s_order_ymd) && !forecastJobs.contains(job_name)) continue;
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getDefJobCondInList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}

	public List<CtmJobResQBean> getDefJobResQList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobResQBean> beanList = new ArrayList<CtmJobResQBean>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
			String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
			String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
			String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
			String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
			String s_critical_yn = CommonUtil.isNull(paramMap.get("s_critical_yn"));
			String s_cal_yn = CommonUtil.isNull(paramMap.get("s_cal_yn"));
			
			String s_ctm_table_id = CommonUtil.isNull(paramMap.get("s_ctm_table_id"));
			String s_ctm_job_id = CommonUtil.isNull(paramMap.get("s_ctm_job_id"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name ");
			sql.append("\n 	,t.table_id ");
			sql.append("\n 	,t.job_id ");
			sql.append("\n 	,t1.resource_ as res_name ");
			sql.append("\n 	,t1.quant ");
			sql.append("\n 	,t1.isn_ ");
			sql.append("\n 	,(case when t.node_id is not null and length(t.node_id)>0 and t.node_id<>' ' then t.node_id else t.data_center end) as node_id ");
			sql.append("\n from "+tb_sc+".def_tables_and_jobs t ");
			sql.append("\n  				left outer join "+tb_sc+".def_lnki_q t1 on t1.is_current_version='Y' and t.table_id=t1.table_id and t.job_id=t1.job_id ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t.is_current_version = 'Y' ");
			sql.append("\n and t1.job_id is not null ");
			sql.append("\n and t.data_center = '"+s_data_center+"' ");
			if(!"".equals(s_ctm_table_id)) sql.append("\n and t.table_id = "+s_ctm_table_id+" ");
			if(!"".equals(s_ctm_job_id)) sql.append("\n and t.job_id = "+s_ctm_job_id+" ");
			
			if("N".equals(s_confirm_yn)) sql.append("\n and t.confirm_flag = '0' ");
			if("Y".equals(s_confirm_yn)) sql.append("\n and t.confirm_flag = '1' ");
			if("N".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '0' ");
			if("Y".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '1' ");
			if("N".equals(s_critical_yn)) sql.append("\n and t.critical = '0' ");
			if("Y".equals(s_critical_yn)) sql.append("\n and t.critical = '1' ");
			if("N".equals(s_cal_yn)) sql.append("\n and not(t.days_cal is not null and length(t.days_cal)>0 and t.days_cal<>' ' and t.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ) ");
			if("Y".equals(s_cal_yn)) sql.append("\n and t.days_cal is not null and length(t.days_cal)>0 and t.days_cal<>' ' and t.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ");
			
			if(!"".equals(s_job_work)) sql.append("\n and t.application = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t.group_name = ? ");
			
			sql.append("\n ) t where 1=1 ");
			if(!"".equals(s_job_id)) sql.append("\n and job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and job_name in ( "+sTmp+" )");
			}
			
			if(!"".equals(s_cmd_node)) sql.append("\n and node_id = ? ");
			if(!"".equals(sl_cmd_node)) sql.append("\n and node_id like ''||?||'%' ");
			sql.append("\n order by table_id, job_id, isn_ ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_job_work)) 	ps.setString(++ps_n, s_job_work);
			if(!"".equals(s_job_grp)) 	ps.setString(++ps_n, s_job_grp);
			if(!"".equals(s_job_id)) 	ps.setString(++ps_n, s_job_id);
			if(!"".equals(sl_job_id)) 	ps.setString(++ps_n, sl_job_id);
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					ps.setString(++ps_n, aTmp[i].trim());
				}
			}
			if(!"".equals(s_cmd_node)) 	ps.setString(++ps_n, s_cmd_node);
			if(!"".equals(sl_cmd_node)) ps.setString(++ps_n, sl_cmd_node);
			rs = ps.executeQuery();
			while(rs.next()){
				CtmJobResQBean bean = new CtmJobResQBean();
				
				String key = CommonUtil.isNull(rs.getString("table_id"))+"_"+CommonUtil.isNull(rs.getString("job_id"));
				bean.setKey("__ctm_"+key);
				
				bean.setRes_name(CommonUtil.isNull(rs.getString("res_name")));
				bean.setQuant(CommonUtil.isNull(rs.getString("quant")));
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getDefJobResQList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}

	public List<CtmJobSetVarBean> getDefJobSetVarList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobSetVarBean> beanList = new ArrayList<CtmJobSetVarBean>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
			String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
			String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
			String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
			String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
			String s_critical_yn = CommonUtil.isNull(paramMap.get("s_critical_yn"));
			String s_cal_yn = CommonUtil.isNull(paramMap.get("s_cal_yn"));
			
			String s_ctm_table_id = CommonUtil.isNull(paramMap.get("s_ctm_table_id"));
			String s_ctm_job_id = CommonUtil.isNull(paramMap.get("s_ctm_job_id"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name ");
			sql.append("\n 	,t.table_id ");
			sql.append("\n 	,t.job_id ");
			sql.append("\n 	,t1.name as var_name ");
			sql.append("\n 	,t1.value as var_value ");
			sql.append("\n 	,t1.isn_ ");
			sql.append("\n 	,(case when t.node_id is not null and length(t.node_id)>0 and t.node_id<>' ' then t.node_id else t.data_center end) as node_id ");
			sql.append("\n from "+tb_sc+".def_tables_and_jobs t ");
			sql.append("\n  				left outer join "+tb_sc+".def_setvar t1 on t1.is_current_version='Y' and t.table_id=t1.table_id and t.job_id=t1.job_id ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t.is_current_version = 'Y' ");
			sql.append("\n and t1.job_id is not null ");
			sql.append("\n and t.data_center = '"+s_data_center+"' ");
			if(!"".equals(s_ctm_table_id)) sql.append("\n and t.table_id = "+s_ctm_table_id+" ");
			if(!"".equals(s_ctm_job_id)) sql.append("\n and t.job_id = "+s_ctm_job_id+" ");
			
			if("N".equals(s_confirm_yn)) sql.append("\n and t.confirm_flag = '0' ");
			if("Y".equals(s_confirm_yn)) sql.append("\n and t.confirm_flag = '1' ");
			if("N".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '0' ");
			if("Y".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '1' ");
			if("N".equals(s_critical_yn)) sql.append("\n and t.critical = '0' ");
			if("Y".equals(s_critical_yn)) sql.append("\n and t.critical = '1' ");
			if("N".equals(s_cal_yn)) sql.append("\n and not(t.days_cal is not null and length(t.days_cal)>0 and t.days_cal<>' ' and t.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ) ");
			if("Y".equals(s_cal_yn)) sql.append("\n and t.days_cal is not null and length(t.days_cal)>0 and t.days_cal<>' ' and t.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ");
			
			if(!"".equals(s_job_work)) sql.append("\n and t.application = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t.group_name = ? ");
			
			sql.append("\n ) t where 1=1 ");
			if(!"".equals(s_job_id)) sql.append("\n and job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and job_name in ( "+sTmp+" )");
			}
			
			if(!"".equals(s_cmd_node)) sql.append("\n and node_id = ? ");
			if(!"".equals(sl_cmd_node)) sql.append("\n and node_id like ''||?||'%' ");
			sql.append("\n order by table_id, job_id, isn_ ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_job_work)) 	ps.setString(++ps_n, s_job_work);
			if(!"".equals(s_job_grp)) 	ps.setString(++ps_n, s_job_grp);
			if(!"".equals(s_job_id)) 	ps.setString(++ps_n, s_job_id);
			if(!"".equals(sl_job_id)) 	ps.setString(++ps_n, sl_job_id);
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					ps.setString(++ps_n, aTmp[i].trim());
				}
			}
			if(!"".equals(s_cmd_node)) 	ps.setString(++ps_n, s_cmd_node);
			if(!"".equals(sl_cmd_node)) ps.setString(++ps_n, sl_cmd_node);
			rs = ps.executeQuery();
			while(rs.next()){
				CtmJobSetVarBean bean = new CtmJobSetVarBean();
				
				String key = CommonUtil.isNull(rs.getString("table_id"))+"_"+CommonUtil.isNull(rs.getString("job_id"));
				bean.setKey("__ctm_"+key);
				
				bean.setVar_name(CommonUtil.isNull(rs.getString("var_name")));
				bean.setVar_value(CommonUtil.isNull(rs.getString("var_value")));
				
				bean.setIsn_(CommonUtil.isNull(rs.getString("isn_")));
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getDefJobSetVarList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}

	public List<CtmJobShoutBean> getDefJobShoutList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobShoutBean> beanList = new ArrayList<CtmJobShoutBean>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
			String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
			String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
			String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
			String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
			String s_critical_yn = CommonUtil.isNull(paramMap.get("s_critical_yn"));
			String s_cal_yn = CommonUtil.isNull(paramMap.get("s_cal_yn"));
			
			String s_ctm_table_id = CommonUtil.isNull(paramMap.get("s_ctm_table_id"));
			String s_ctm_job_id = CommonUtil.isNull(paramMap.get("s_ctm_job_id"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name ");
			sql.append("\n 	,t.table_id ");
			sql.append("\n 	,t.job_id ");
			sql.append("\n 	,t1.when_cond ");
			sql.append("\n 	,t1.shout_time ");
			sql.append("\n 	,t1.urgency ");
			sql.append("\n 	,t1.message ");
			sql.append("\n 	,t1.destination as shout_dest ");
			sql.append("\n 	,t1.isn_ ");
			sql.append("\n 	,(case when t.node_id is not null and length(t.node_id)>0 and t.node_id<>' ' then t.node_id else t.data_center end) as node_id ");
			sql.append("\n from "+tb_sc+".def_tables_and_jobs t ");
			sql.append("\n  				left outer join "+tb_sc+".def_shout t1 on t1.is_current_version='Y' and t.table_id=t1.table_id and t.job_id=t1.job_id ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t.is_current_version = 'Y' ");
			sql.append("\n and t1.job_id is not null ");
			sql.append("\n and t.data_center = '"+s_data_center+"' ");
			if(!"".equals(s_ctm_table_id)) sql.append("\n and t.table_id = "+s_ctm_table_id+" ");
			if(!"".equals(s_ctm_job_id)) sql.append("\n and t.job_id = "+s_ctm_job_id+" ");
			
			if("N".equals(s_confirm_yn)) sql.append("\n and t.confirm_flag = '0' ");
			if("Y".equals(s_confirm_yn)) sql.append("\n and t.confirm_flag = '1' ");
			if("N".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '0' ");
			if("Y".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '1' ");
			if("N".equals(s_critical_yn)) sql.append("\n and t.critical = '0' ");
			if("Y".equals(s_critical_yn)) sql.append("\n and t.critical = '1' ");
			if("N".equals(s_cal_yn)) sql.append("\n and not(t.days_cal is not null and length(t.days_cal)>0 and t.days_cal<>' ' and t.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ) ");
			if("Y".equals(s_cal_yn)) sql.append("\n and t.days_cal is not null and length(t.days_cal)>0 and t.days_cal<>' ' and t.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ");
			
			if(!"".equals(s_job_work)) sql.append("\n and t.application = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t.group_name = ? ");
			
			sql.append("\n ) t where 1=1 ");
			if(!"".equals(s_job_id)) sql.append("\n and job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and job_name in ( "+sTmp+" )");
			}
			
			if(!"".equals(s_cmd_node)) sql.append("\n and node_id = ? ");
			if(!"".equals(sl_cmd_node)) sql.append("\n and node_id like ''||?||'%' ");
			sql.append("\n order by table_id, job_id, isn_ ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_job_work)) 	ps.setString(++ps_n, s_job_work);
			if(!"".equals(s_job_grp)) 	ps.setString(++ps_n, s_job_grp);
			if(!"".equals(s_job_id)) 	ps.setString(++ps_n, s_job_id);
			if(!"".equals(sl_job_id)) 	ps.setString(++ps_n, sl_job_id);
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					ps.setString(++ps_n, aTmp[i].trim());
				}
			}
			if(!"".equals(s_cmd_node)) 	ps.setString(++ps_n, s_cmd_node);
			if(!"".equals(sl_cmd_node)) ps.setString(++ps_n, sl_cmd_node);
			rs = ps.executeQuery();
			while(rs.next()){
				CtmJobShoutBean bean = new CtmJobShoutBean();
				
				String key = CommonUtil.isNull(rs.getString("table_id"))+"_"+CommonUtil.isNull(rs.getString("job_id"));
				bean.setKey("__ctm_"+key);
				
				bean.setWhen_cond(CommonUtil.isNull(rs.getString("when_cond")));
				bean.setShout_time(CommonUtil.isNull(rs.getString("shout_time")));
				bean.setUrgency(CommonUtil.isNull(rs.getString("urgency")));
				bean.setMessage(CommonUtil.isNull(rs.getString("message")));
				bean.setShout_dest(CommonUtil.isNull(rs.getString("shout_dest")));
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getDefJobShoutList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}

	public List<CtmJobOnDoBean> getDefJobOnDoList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobOnDoBean> beanList = new ArrayList<CtmJobOnDoBean>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
			String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
			String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
			String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
			String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
			String s_critical_yn = CommonUtil.isNull(paramMap.get("s_critical_yn"));
			String s_cal_yn = CommonUtil.isNull(paramMap.get("s_cal_yn"));
			
			String s_ctm_table_id = CommonUtil.isNull(paramMap.get("s_ctm_table_id"));
			String s_ctm_job_id = CommonUtil.isNull(paramMap.get("s_ctm_job_id"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from ( ");
			sql.append("\n select ");
			sql.append("\n 	(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name ");
			sql.append("\n 	,t.table_id ");
			sql.append("\n 	,t.job_id ");

			sql.append("\n 	,t1.ondo_type, t1.if_no, t1.on_no, t1.do_no, t1.isn_ ");
			
			sql.append("\n 	,t1.stmt as on_stmt ");
			sql.append("\n 	,t1.code as on_code ");
						
			sql.append("\n 	,t1.do_act ");

			sql.append("\n 	,t1.shout_dest ");
			sql.append("\n 	,t1.shout_urgency ");
			sql.append("\n 	,t1.shout_message ");

			sql.append("\n 	,t1.cond_name ");
			sql.append("\n 	,t1.cond_odate ");
			sql.append("\n 	,t1.cond_sign	 ");

			sql.append("\n 	,t1.var_name ");
			sql.append("\n 	,t1.var_value ");

			sql.append("\n 	,t1.force_table ");
			sql.append("\n 	,t1.force_job ");
			sql.append("\n 	,t1.force_odate ");
			
			sql.append("\n 	,t1.output_opt ");
			sql.append("\n 	,t1.output_parm ");

			sql.append("\n 	,t1.mail_urgency ");
			sql.append("\n 	,t1.mail_dest ");
			sql.append("\n 	,t1.mail_dest_cc ");
			sql.append("\n 	,t1.mail_subject ");
			sql.append("\n 	,t1.mail_message ");
			
			sql.append("\n 	,(case when t.node_id is not null and length(t.node_id)>0 and t.node_id<>' ' then t.node_id else t.data_center end) as node_id ");
			sql.append("\n 	from "+tb_sc+".def_tables_and_jobs t  ");
			sql.append("\n 			left outer join (  ");
			sql.append("\n 				select table_id, job_id, 'ON' as ondo_type, if_no, 0 as on_no, 0 as do_no, 0 as isn_, stmt, code  ");
			sql.append("\n 					,'' as do_act   ");
			sql.append("\n 					,'' as shout_dest, '' as shout_urgency, '' as shout_message  ");
			sql.append("\n 					,'' as cond_name, '' as cond_odate, '' as cond_sign  ");
			sql.append("\n 					,'' as var_name, '' as var_value  ");
			sql.append("\n 					,'' as force_table, '' as force_job, '' as  force_odate ");
			sql.append("\n 					,'' as output_opt, '' as output_parm ");
			sql.append("\n 					,'' as mail_urgency, '' as mail_dest, '' as mail_dest_cc, '' as mail_subject, '' as mail_message ");
			sql.append("\n 				from "+tb_sc+".def_on where is_current_version='Y'  ");
			sql.append("\n 				union all   ");
			sql.append("\n 				select table_id, job_id, 'DO' as ondo_type, if_no, 1 as on_no, do_no, isn_, '', ''  ");
			sql.append("\n 					,action as do_act   ");
			sql.append("\n 					,'' as shout_dest, '' as shout_urgency, '' as shout_message  ");
			sql.append("\n 					,'' as cond_name, '' as cond_odate, '' as cond_sign  ");
			sql.append("\n 					,'' as var_name, '' as var_value  ");
			sql.append("\n 					,'' as force_table, '' as force_job, '' as  force_odate ");
			sql.append("\n 					,'' as output_opt, '' as output_parm ");
			sql.append("\n 					,'' as mail_urgency, '' as mail_dest, '' as mail_dest_cc, '' as mail_subject, '' as mail_message ");
			sql.append("\n 				from "+tb_sc+".def_do where is_current_version='Y'  ");
			sql.append("\n 				union all   ");
			sql.append("\n 				select table_id, job_id, 'DOSHOUT' as ondo_type, if_no, 1 as on_no, do_no, isn_, '', ''  ");
			sql.append("\n 					,'' as do_act   ");
			sql.append("\n 					,destination as shout_dest, urgency as shout_urgency, message as shout_message  ");
			sql.append("\n 					,'' as cond_name, '' as cond_odate, '' as cond_sign  ");
			sql.append("\n 					,'' as var_name, '' as var_value  ");
			sql.append("\n 					,'' as force_table, '' as force_job, '' as  force_odate ");
			sql.append("\n 					,'' as output_opt, '' as output_parm ");
			sql.append("\n 					,'' as mail_urgency, '' as mail_dest, '' as mail_dest_cc, '' as mail_subject, '' as mail_message ");
			sql.append("\n 				from "+tb_sc+".def_do_shout where is_current_version='Y'  ");
			sql.append("\n 				union all   ");
			sql.append("\n 				select table_id, job_id, 'DOCOND' as ondo_type, if_no, 1 as on_no, do_no, isn_, '', ''  ");
			sql.append("\n 					,'' as do_act   ");
			sql.append("\n 					,'' as shout_dest, '' as shout_urgency, '' as shout_message  ");
			sql.append("\n 					,condition as cond_name, odate as cond_odate, sign as cond_sign  ");
			sql.append("\n 					,'' as var_name, '' as var_value  ");
			sql.append("\n 					,'' as force_table, '' as force_job, '' as  force_odate ");
			sql.append("\n 					,'' as output_opt, '' as output_parm ");
			sql.append("\n 					,'' as mail_urgency, '' as mail_dest, '' as mail_dest_cc, '' as mail_subject, '' as mail_message ");
			sql.append("\n 				from "+tb_sc+".def_do_cond where is_current_version='Y'  ");
			sql.append("\n 				union all   ");
			sql.append("\n 				select table_id, job_id, 'DOVARIABLE' as ondo_type, if_no, 1 as on_no, do_no, isn_, '', ''  ");
			sql.append("\n 					,'' as do_act   ");
			sql.append("\n 					,'' as shout_dest, '' as shout_urgency, '' as shout_message  ");
			sql.append("\n 					,'' as cond_name, '' as cond_odate, '' as cond_sign  ");
			sql.append("\n 					,name as var_name, value as var_value  ");
			sql.append("\n 					,'' as force_table, '' as force_job, '' as  force_odate ");
			sql.append("\n 					,'' as output_opt, '' as output_parm ");
			sql.append("\n 					,'' as mail_urgency, '' as mail_dest, '' as mail_dest_cc, '' as mail_subject, '' as mail_message ");
			sql.append("\n 				from "+tb_sc+".def_do_setvar where is_current_version='Y'  ");
			sql.append("\n 				union all   ");
			sql.append("\n 				select table_id, job_id, 'DOFORCEJOB' as ondo_type, if_no, 1 as on_no, do_no, isn_, '', ''  ");
			sql.append("\n 					,'' as do_act   ");
			sql.append("\n 					,'' as shout_dest, '' as shout_urgency, '' as shout_message  ");
			sql.append("\n 					,'' as cond_name, '' as cond_odate, '' as cond_sign  ");
			sql.append("\n 					,'' as var_name, '' as var_value  ");
			sql.append("\n 					,sched_table as force_table, job as force_job, odate as  force_odate ");
			sql.append("\n 					,'' as output_opt, '' as output_parm ");
			sql.append("\n 					,'' as mail_urgency, '' as mail_dest, '' as mail_dest_cc, '' as mail_subject, '' as mail_message ");
			sql.append("\n 				from "+tb_sc+".def_do_forcej where is_current_version='Y'  ");
			sql.append("\n 				union all   ");
			sql.append("\n 				select table_id, job_id, 'DOOUTPUT' as ondo_type, if_no, 1 as on_no, do_no, isn_, '', ''  ");
			sql.append("\n 					,'' as do_act   ");
			sql.append("\n 					,'' as shout_dest, '' as shout_urgency, '' as shout_message  ");
			sql.append("\n 					,'' as cond_name, '' as cond_odate, '' as cond_sign  ");
			sql.append("\n 					,'' as var_name, '' as var_value  ");
			sql.append("\n 					,'' as force_table, '' as force_job, '' as  force_odate ");
			sql.append("\n 					,sysopt as output_opt, parm as output_parm ");
			sql.append("\n 					,'' as mail_urgency, '' as mail_dest, '' as mail_dest_cc, '' as mail_subject, '' as mail_message ");
			sql.append("\n 				from "+tb_sc+".def_do_sysout where is_current_version='Y'  ");
			sql.append("\n 				union all   ");
			sql.append("\n 				select table_id, job_id, 'DOMAIL' as ondo_type, if_no, 1 as on_no, do_no, isn_, '', ''  ");
			sql.append("\n 					,'' as do_act   ");
			sql.append("\n 					,'' as shout_dest, '' as shout_urgency, '' as shout_message  ");
			sql.append("\n 					,'' as cond_name, '' as cond_odate, '' as cond_sign  ");
			sql.append("\n 					,'' as var_name, '' as var_value  ");
			sql.append("\n 					,'' as force_table, '' as force_job, '' as  force_odate ");
			sql.append("\n 					,'' as output_opt, '' as output_parm ");
			sql.append("\n 					,urgency as mail_urgency, destination as mail_dest, cc_destination as mail_dest_cc, subject_line as mail_subject, message as mail_message ");
			sql.append("\n 				from "+tb_sc+".def_do_mail where is_current_version='Y'  ");
			sql.append("\n 			) t1 on t.table_id=t1.table_id and t.job_id=t1.job_id ");
			sql.append("\n 	where 1=1  ");
			sql.append("\n 	and t.is_current_version = 'Y'  ");
			sql.append("\n and t1.job_id is not null ");
			sql.append("\n and t.data_center = '"+s_data_center+"' ");
			if(!"".equals(s_ctm_table_id)) sql.append("\n and t.table_id = "+s_ctm_table_id+" ");
			if(!"".equals(s_ctm_job_id)) sql.append("\n and t.job_id = "+s_ctm_job_id+" ");
			
			if("N".equals(s_confirm_yn)) sql.append("\n and t.confirm_flag = '0' ");
			if("Y".equals(s_confirm_yn)) sql.append("\n and t.confirm_flag = '1' ");
			if("N".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '0' ");
			if("Y".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '1' ");
			if("N".equals(s_critical_yn)) sql.append("\n and t.critical = '0' ");
			if("Y".equals(s_critical_yn)) sql.append("\n and t.critical = '1' ");
			if("N".equals(s_cal_yn)) sql.append("\n and not(t.days_cal is not null and length(t.days_cal)>0 and t.days_cal<>' ' and t.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ) ");
			if("Y".equals(s_cal_yn)) sql.append("\n and t.days_cal is not null and length(t.days_cal)>0 and t.days_cal<>' ' and t.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ");
			
			if(!"".equals(s_job_work)) sql.append("\n and t.application = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t.group_name = ? ");
			
			sql.append("\n ) t where 1=1 ");
			if(!"".equals(s_job_id)) sql.append("\n and job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and job_name in ( "+sTmp+" )");
			}
			
			if(!"".equals(s_cmd_node)) sql.append("\n and node_id = ? ");
			if(!"".equals(sl_cmd_node)) sql.append("\n and node_id like ''||?||'%' ");
			sql.append("\n order by table_id, job_id, if_no, on_no, do_no, isn_  ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_job_work)) 	ps.setString(++ps_n, s_job_work);
			if(!"".equals(s_job_grp)) 	ps.setString(++ps_n, s_job_grp);
			if(!"".equals(s_job_id)) 	ps.setString(++ps_n, s_job_id);
			if(!"".equals(sl_job_id)) 	ps.setString(++ps_n, sl_job_id);
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					ps.setString(++ps_n, aTmp[i].trim());
				}
			}
			if(!"".equals(s_cmd_node)) 	ps.setString(++ps_n, s_cmd_node);
			if(!"".equals(sl_cmd_node)) ps.setString(++ps_n, sl_cmd_node);
			rs = ps.executeQuery();
			
			while(rs.next()){
				CtmJobOnDoBean bean = new CtmJobOnDoBean();
				
				String key = CommonUtil.isNull(rs.getString("table_id"))+"_"+CommonUtil.isNull(rs.getString("job_id"));
				bean.setKey("__ctm_"+key);
				
				//-ON,DO,DOSHOUT,DOCOND,DOVARIABLE,DOFORCEJOB,DOOUTPUT,DOMAIL
				
				bean.setOndo_type(CommonUtil.isNull(rs.getString("ondo_type")));
				
				bean.setIf_no(CommonUtil.isNull(rs.getString("if_no")));
				
				bean.setOn_stmt(CommonUtil.isNull(rs.getString("on_stmt")));
				bean.setOn_code(CommonUtil.isNull(rs.getString("on_code")));
				
				bean.setDo_act(CommonUtil.isNull(rs.getString("do_act")));
				
				bean.setShout_dest(CommonUtil.isNull(rs.getString("shout_dest")));
				bean.setShout_urgency(CommonUtil.isNull(rs.getString("shout_urgency")));
				bean.setShout_message(CommonUtil.isNull(rs.getString("shout_message")));
				
				bean.setCond_name(CommonUtil.isNull(rs.getString("cond_name")));
				bean.setCond_odate(CommonUtil.isNull(rs.getString("cond_odate")));
				bean.setCond_sign(CommonUtil.isNull(rs.getString("cond_sign")));
				
				bean.setVar_name(CommonUtil.isNull(rs.getString("var_name")));
				bean.setVar_value(CommonUtil.isNull(rs.getString("var_value")));
				
				bean.setForce_table(CommonUtil.isNull(rs.getString("force_table")));
				bean.setForce_job(CommonUtil.isNull(rs.getString("force_job")));
				bean.setForce_odate(CommonUtil.isNull(rs.getString("force_odate")));
				
				bean.setOutput_opt(CommonUtil.isNull(rs.getString("output_opt")));
				bean.setOutput_parm(CommonUtil.isNull(rs.getString("output_parm")));
				
				bean.setMail_urgency(CommonUtil.isNull(rs.getString("mail_urgency")));
				bean.setMail_dest(CommonUtil.isNull(rs.getString("mail_dest")));
				bean.setMail_dest_cc(CommonUtil.isNull(rs.getString("mail_dest_cc")));
				bean.setMail_subject(CommonUtil.isNull(rs.getString("mail_subject")));
				bean.setMail_message(CommonUtil.isNull(rs.getString("mail_message")));
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getDefJobOnDoList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}

/////////////////////////////////////act
	

	public List<Map<String,String>> getAlarmList(String data_center, String ins_date){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<Map<String,String>> retList = new ArrayList<Map<String,String>>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(data_center);
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n 		select  ");
			sql.append("\n 			t1.data_center  ");
			sql.append("\n 			,t1.order_id  ");
			sql.append("\n 			,t1.serial as log_seq  ");
			sql.append("\n 			,t1.run_counter as run_cnt  ");
			
			sql.append("\n 			,(case when t1.message in ("+CommonUtil.getMessage("CTM.ALARM.LOG.01")+") then '01'   ");
			sql.append("\n 				when t1.message in ("+CommonUtil.getMessage("CTM.ALARM.LOG.SS")+") then 'SS'   ");
			sql.append("\n 				when t1.message in ("+CommonUtil.getMessage("CTM.ALARM.LOG.02")+") then '02'   ");
			sql.append("\n 				when t1.message in ("+CommonUtil.getMessage("CTM.ALARM.LOG.03")+") then '03'  ");
			sql.append("\n 				when t1.message in ("+CommonUtil.getMessage("CTM.ALARM.LOG.04")+") then '04' else ' ' end) as log_gb  ");
			sql.append("\n 			,t1.message as log_msg  ");
			sql.append("\n 			,to_char(t1.host_time,'yyyymmddhh24miss') as ins_date  ");
			sql.append("\n 			,t1.node_id as cpu_id  ");
						
			sql.append("\n 			,'20'||t.odate as  order_ymd  ");
			sql.append("\n 			,(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name  ");
			sql.append("\n 			,t.description  ");
			sql.append("\n 			,(case when t2.order_id is null then t.status else t2.ended_status end) as status  ");
			sql.append("\n 			,(case when t2.order_id is null then t.start_time else t2.start_time end) as start_time  ");
			sql.append("\n 			,(case when t2.order_id is null then t.end_time else t2.end_time end) as end_time  ");
			
			sql.append("\n 		from "+tb_sc+".alarm t1  ");
			sql.append("\n 			left outer join "+tb_sc+".A"+ctmInfo.getAct_net_nm()+"JOB t on t1.order_id=t.order_id  ");
			sql.append("\n 			left outer join "+tb_sc+".A"+ctmInfo.getAct_net_nm()+"net_runinfo t2 on t1.order_id=t2.order_id and t1.run_counter=t2.rerun_counter  ");
			sql.append("\n 		where 1=1  ");
			sql.append("\n 		and t.order_id is not null   ");
			sql.append("\n 		and t1.data_center = '"+data_center+"'  ");
			sql.append("\n 		and t1.message in (  ");
			sql.append("\n 					"+CommonUtil.getMessage("CTM.ALARM.LOG.01")+"		  ");
			sql.append("\n 					,"+CommonUtil.getMessage("CTM.ALARM.LOG.02")+"		  ");
			sql.append("\n 					,"+CommonUtil.getMessage("CTM.ALARM.LOG.03")+"		  ");
			sql.append("\n 					,"+CommonUtil.getMessage("CTM.ALARM.LOG.04")+"		  ");
			sql.append("\n 					,"+CommonUtil.getMessage("CTM.ALARM.LOG.SS")+"		  ");
			sql.append("\n 							)  ");
			sql.append("\n 		) t where 1=1  ");
			sql.append("\n 		and  ins_date >= '"+ins_date+"' ");
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				Map<String,String> mTmp = new HashMap<String,String>();
				mTmp.put("data_center", CommonUtil.isNull(rs.getString("data_center")));
				mTmp.put("order_id", CommonUtil.isNull(rs.getString("order_id")));
				mTmp.put("log_seq", CommonUtil.isNull(rs.getString("log_seq")));
				mTmp.put("run_cnt", CommonUtil.isNull(rs.getString("run_cnt")));
				mTmp.put("cpu_id", CommonUtil.isNull(rs.getString("cpu_id")));
				
				mTmp.put("status", CommonUtil.isNull(rs.getString("status")));
				mTmp.put("start_time", CommonUtil.isNull(rs.getString("start_time")));
				mTmp.put("end_time", CommonUtil.isNull(rs.getString("end_time")));
				
				mTmp.put("log_gb", CommonUtil.isNull(rs.getString("log_gb")));
				mTmp.put("log_msg", CommonUtil.isNull(rs.getString("log_msg")));
				mTmp.put("ins_date", CommonUtil.isNull(rs.getString("ins_date")));
				
				mTmp.put("order_ymd", CommonUtil.isNull(rs.getString("order_ymd")));
				mTmp.put("job_name", CommonUtil.isNull(rs.getString("job_name")));
				mTmp.put("description", CommonUtil.isNull(rs.getString("description")));
				
				if("".equals(mTmp.get("log_gb"))) continue;
				
				retList.add(mTmp);
			}
			
		}catch(Exception e){
			logger.error("[getAlarmList]["+data_center+"] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		return retList;
	}
	
	public List<Map<String,String>> getRunInfoList(String data_center, String max_time){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<Map<String,String>> retList = new ArrayList<Map<String,String>>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n 		select  ");
			sql.append("\n 			t1.data_center  ");
			sql.append("\n 			,t1.order_date as order_ymd  ");
			sql.append("\n 			,t1.order_id  ");
			sql.append("\n 			,t1.rerun_counter as run_cnt  ");
			
			sql.append("\n 			,t1.node_id as cpu_id  ");
			sql.append("\n 			,(case when t1.ended_status=32 then 'Ended Not OK' else 'Ended OK' end) as status  ");
			sql.append("\n 			,to_char(t1.start_time,'yyyymmddhh24miss') as start_time  ");
			sql.append("\n 			,to_char(t1.end_time,'yyyymmddhh24miss') as end_time  ");
			
			sql.append("\n 			,t1.job_mem_name  ");
			
			sql.append("\n 		from "+tb_sc+".runinfo_history t1  ");
			sql.append("\n 		where 1=1  ");
			sql.append("\n 		) t where 1=1  ");
			sql.append("\n 		and  end_time >= '"+max_time+"' ");
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				Map<String,String> mTmp = new HashMap<String,String>();
				mTmp.put("data_center", CommonUtil.isNull(rs.getString("data_center")));
				mTmp.put("order_ymd", CommonUtil.isNull(rs.getString("order_ymd")));
				mTmp.put("order_id", CommonUtil.isNull(rs.getString("order_id")));
				mTmp.put("run_cnt", CommonUtil.isNull(rs.getString("run_cnt")));
				
				mTmp.put("cpu_id", CommonUtil.isNull(rs.getString("cpu_id")));
				mTmp.put("status", CommonUtil.isNull(rs.getString("status")));
				mTmp.put("start_time", CommonUtil.isNull(rs.getString("start_time")));
				mTmp.put("end_time", CommonUtil.isNull(rs.getString("end_time")));
				
				mTmp.put("job_name", CommonUtil.isNull(rs.getString("job_mem_name")));
				
				if("".equals(mTmp.get("end_time"))) continue;
				
				retList.add(mTmp);
			}
			
		}catch(Exception e){
			logger.error("[getRunInfoList]["+data_center+"] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		return retList;
	}
	
	
	public boolean isExistActJob(CtmInfoBean ctmInfo, String order_ymd, String job_name) throws Exception{
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select count(1) as cnt from (  ");
			sql.append("\n select (case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name  ");
			sql.append("\n from "+tb_sc+".A"+ctmInfo.getAct_net_nm()+"JOB t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t.odate = '"+order_ymd.substring(2)+"' ");
			sql.append("\n and t.delete_flag <> '1' ");
			sql.append("\n ) t where 1=1 ");
			sql.append("\n and job_name = '"+job_name.replaceAll("'", "''")+"' ");
			
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			if(rs.next()){
				if(rs.getInt("cnt")>0) return true;
			}
			
		}catch(Exception e){
			logger.error("[isExistActJob] : ", e);
			throw e;
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		return false;
	}
	
	public Map<String,CtmJobBean> getActJobList(Map<String, Object> paramMap, String act_net_nm){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		Map<String,CtmJobBean> m = new LinkedHashMap<String,CtmJobBean>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			String lk_sort_yn = CommonUtil.isNull(paramMap.get("lk_sort_yn"));
			String s_newday_time = CommonUtil.isNull(paramMap.get("s_newday_time"));
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
			String s_order_id = CommonUtil.isNull(paramMap.get("s_order_id"));
			String s_order_ids = CommonUtil.isNull(paramMap.get("s_order_ids"));
			
			String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
			String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
			String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
			String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_job_status = CommonUtil.isNull(paramMap.get("s_job_status"));
			List<String> s_job_statuses = CommonUtil.getParamList(paramMap, "s_job_statuses");
			
			String s_hold_yn = CommonUtil.isNull(paramMap.get("s_hold_yn"));
			String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
			String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
			String s_critical_yn = CommonUtil.isNull(paramMap.get("s_critical_yn"));
			String s_del_yn = CommonUtil.isNull(paramMap.get("s_del_yn"));
			
			String s_job_conds = CommonUtil.isNull(paramMap.get("s_job_conds"));
			
			String s_job_conds_in = CommonUtil.isNull(paramMap.get("s_job_conds_in"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	'20'||t.odate as order_ymd ");
			sql.append("\n 	,t.order_id ");
			sql.append("\n 	,t.rerun_counter as run_cnt ");
			sql.append("\n 	,t.cpu_id ");
			sql.append("\n 	,(case when t.DELETE_FLAG='1' then 'Deleted' else t.state end) as state  ");
			sql.append("\n 	,t.status ");
			sql.append("\n 	,t.start_time ");
			sql.append("\n 	,t.end_time ");
			sql.append("\n 	,t.order_time ");
			sql.append("\n 	,(case when t.status = 'Wait User'  then '1' else '0' end) as confirm_flag  ");
			sql.append("\n 	,(case when t.state like 'Held%' then '1' else '0' end) as hold_flag  ");
			sql.append("\n 	,(case when t.status='Ended Not OK' then 1 when t.status='Executing' then 2 when t.status like 'Wait%' then 3 else 4 end) as pre_sort ");
			
			if(!"".equals(s_newday_time)){
				sql.append("\n 	,( case when t.from_time is not null and length(t.from_time)>0 then case when t.from_time >= '"+s_newday_time+"' then '0'|| t.from_time else '1'|| t.from_time end else null end ) as sched_sort ");
			}else{
				sql.append("\n 	,( case when t.from_time is not null and length(t.from_time)>0 then t.from_time else null end ) as sched_sort ");
			}
			
			sql.append("\n 	,t.order_table as sched_table ");
			sql.append("\n 	,t.application as appl_name ");
			sql.append("\n 	,t.group_name ");
			sql.append("\n 	,(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name ");
			sql.append("\n 	,t.description ");
			
			sql.append("\n 	,t.appl_type ");
			sql.append("\n 	,t.appl_form ");
			sql.append("\n 	,t.task_type ");
			sql.append("\n 	,t.memname ");
			sql.append("\n 	,t.mem_lib ");
			sql.append("\n 	,t.cmd_line ");
			sql.append("\n 	,t.owner ");
			sql.append("\n 	,t.priority ");
			sql.append("\n 	,t.critical ");
			sql.append("\n 	,t.cyclic ");
			sql.append("\n 	,t.cyclic_type ");
			sql.append("\n 	,t.ind_cyclic as cyclic_ind ");
			sql.append("\n 	,t.tolerance as cyclic_tolerance ");
			sql.append("\n 	,t.interval as cyclic_interval ");
			sql.append("\n 	,t.interval_sequence as cyclic_interval_sequence ");
			sql.append("\n 	,t.specific_times as cyclic_specific_times ");
			sql.append("\n 	,t.max_rerun as cyclic_max_rerun ");
			sql.append("\n 	,(case when t.nodegroup is not null and length(t.nodegroup)>0 and t.nodegroup<>' ' then t.nodegroup else '"+s_data_center+"' end) as node_id ");
			sql.append("\n 	,t.max_wait ");
			sql.append("\n 	,t.from_time ");
			sql.append("\n 	,t.to_time ");
			
			sql.append("\n 	,nvl(t1.in_job_cnt,0) as in_job_cnt ");
			sql.append("\n 	,incondition as in_key_info ");
			
			sql.append("\n 	,(case when st.crs_time='9999' then null else st.crs_time end) as crs_time ");
			sql.append("\n 	,(case when st.cri_time='9999' then null else st.cri_time end) as cri_time ");
			sql.append("\n 	,(case when st.max_time_min='9999' then null else cast(st.max_time_min as numeric) end) as max_time_min ");
			
			if(!"".equals(s_job_conds)){
				sql.append("\n 	,c_o.condition as cond_name ");
			}else if(!"".equals(s_job_conds_in)){
				sql.append("\n 	,c_i.condition as cond_name ");
			}
			
			sql.append("\n from "+tb_sc+".A"+act_net_nm+"job t ");
			sql.append("\n  				left outer join (select	order_id, LISTAGG(condition, ',') WITHIN GROUP(ORDER BY isn_) AS incondition, count(1) as in_job_cnt from "+tb_sc+".A"+act_net_nm+"lnki_p where 1=1 group by order_id) t1 on t.order_id=t1.order_id ");
			
			sql.append("\n  				left outer join ( select order_id ");
			sql.append("\n  										,min(case when when_cond='LATESUB' then shout_time else '9999' end) as crs_time ");
			sql.append("\n  										,min(case when when_cond='LATETIME' then shout_time else '9999' end) as cri_time ");
			sql.append("\n  										,min(case when when_cond='EXECTIME' then substr(shout_time,2) else '9999' end) as max_time_min ");
			sql.append("\n  									from "+tb_sc+".A"+act_net_nm+"shout where 1=1  ");
			sql.append("\n  									group by order_id ) st on t.order_id=st.order_id ");
			
			if(!"".equals(s_job_conds)){
				sql.append("\n  				left outer join "+tb_sc+".A"+act_net_nm+"lnko_p c_o on t.order_id=c_o.order_id ");
			}else if(!"".equals(s_job_conds_in)){
				sql.append("\n  				left outer join "+tb_sc+".A"+act_net_nm+"lnki_p c_i on t.order_id=c_i.order_id ");
			}
			
			sql.append("\n where 1=1 ");
			
			if(!"".equals(s_job_conds)){
				String[] aTmp = s_job_conds.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="'"+aTmp[i].trim()+"'";
				}
				sql.append("\n and c_o.condition in ( "+sTmp+" )");
			}else if(!"".equals(s_job_conds_in)){
				String[] aTmp = s_job_conds_in.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="'"+aTmp[i].trim()+"'";
				}
				sql.append("\n and c_i.condition in ( "+sTmp+" )");
			}
			
			if(!"".equals(s_order_ymd)) sql.append("\n and t.odate = '"+s_order_ymd.replaceAll("'", "''").substring(2)+"' ");
			if(!"".equals(s_order_id)) sql.append("\n and t.order_id = '"+s_order_id.replaceAll("'", "''")+"' ");
			
			if("N".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '0' ");
			if("Y".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '1' ");
			if("N".equals(s_critical_yn)) sql.append("\n and t.critical = '0' ");
			if("Y".equals(s_critical_yn)) sql.append("\n and t.critical = '1' ");
			
			if(!"".equals(s_job_work)) sql.append("\n and t.application = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t.group_name = ? ");
			
			if(!"".equals(s_order_ids)){
				String[] aTmp = s_order_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and t.order_id in ( "+sTmp+" )");
			}
			
			sql.append("\n ) t where 1=1 ");
			if(!"".equals(s_job_id)) sql.append("\n and job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and job_name in ( "+sTmp+" )");
			}
			
			if(!"".equals(s_cmd_node)) sql.append("\n and node_id = ? ");
			if(!"".equals(sl_cmd_node)) sql.append("\n and node_id like ''||?||'%' ");
			if("N".equals(s_confirm_yn)) sql.append("\n and confirm_flag = '0' ");
			if("Y".equals(s_confirm_yn)) sql.append("\n and confirm_flag = '1' ");
			if("N".equals(s_hold_yn)) sql.append("\n and hold_flag = '0' ");
			if("Y".equals(s_hold_yn)) sql.append("\n and hold_flag = '1' ");
			if("N".equals(s_del_yn)) sql.append("\n and not(state is not null and state = 'Deleted') ");
			if("Y".equals(s_del_yn)) sql.append("\n and state is not null and state = 'Deleted' ");
			if(!"".equals(s_job_status)){
				if("01".equals(s_job_status)) sql.append("\n and status like 'Wait%' ");
				else if("02".equals(s_job_status)) sql.append("\n and status = 'Executing' ");
				else if("03".equals(s_job_status)) sql.append("\n and status = 'Ended Not OK' ");
				else if("04".equals(s_job_status)) sql.append("\n and status = 'Ended OK' ");
				else if("91".equals(s_job_status)) sql.append("\n and (status = 'Unknown' or status = 'Not in AJF') ");
			}
			if(s_job_statuses.size()>0){
				sql.append("\n and ( ");
				for(int i=0;i<s_job_statuses.size();i++){
					if(i>0) sql.append("or");
					if("01".equals(s_job_statuses.get(i))) sql.append("\n status like 'Wait%' ");
					else if("02".equals(s_job_statuses.get(i))) sql.append("\n status = 'Executing' ");
					else if("03".equals(s_job_statuses.get(i))) sql.append("\n status = 'Ended Not OK' ");
					else if("04".equals(s_job_statuses.get(i))) sql.append("\n status = 'Ended OK' ");
					else if("91".equals(s_job_statuses.get(i))) sql.append("\n (status = 'Unknown' or status = 'Not in AJF') ");
				}
				sql.append("\n )");
			}
			
			if("Y".equals(lk_sort_yn)){
				sql.append("\n order by appl_name, node_id, group_name, sched_sort NULLS FIRST, job_name ");
			}else{
				sql.append("\n order by pre_sort, start_time NULLS LAST, appl_name, node_id, group_name, sched_sort NULLS FIRST, job_name ");
			}
			
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_job_work)) 	ps.setString(++ps_n, s_job_work);
			if(!"".equals(s_job_grp)) 	ps.setString(++ps_n, s_job_grp);
			
			if(!"".equals(s_order_ids)){
				String[] aTmp = s_order_ids.split("\n");
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					ps.setString(++ps_n, aTmp[i].trim());
				}
			}
			
			if(!"".equals(s_job_id)) 	ps.setString(++ps_n, s_job_id);
			if(!"".equals(sl_job_id)) 	ps.setString(++ps_n, sl_job_id);
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					ps.setString(++ps_n, aTmp[i].trim());
				}
			}
			
			if(!"".equals(s_cmd_node)) 	ps.setString(++ps_n, s_cmd_node);
			if(!"".equals(sl_cmd_node)) ps.setString(++ps_n, sl_cmd_node);
			rs = ps.executeQuery();
			
			
			while(rs.next()){
				CtmJobBean bean = new CtmJobBean();
				
				String key = CommonUtil.isNull(rs.getString("order_ymd"))+"_"+CommonUtil.isNull(rs.getString("order_id"));
				
				bean.setAct_yn("Y");
				bean.setData_center(s_data_center);
				
				bean.setKey_info(bean.getData_center()+"_"+CommonUtil.isNull(rs.getString("job_name")));
				bean.setKey_id("__ctm_"+key);
				
				bean.setOrder_ymd(CommonUtil.isNull(rs.getString("order_ymd")));
				bean.setOrder_id(CommonUtil.isNull(rs.getString("order_id")));
				bean.setRun_cnt(CommonUtil.isNull(rs.getString("run_cnt")));
				bean.setCpu_id(CommonUtil.isNull(rs.getString("cpu_id")));
				bean.setState(CommonUtil.isNull(rs.getString("state")));
				bean.setStatus(CommonUtil.isNull(rs.getString("status")));
				bean.setStart_time(CommonUtil.isNull(rs.getString("start_time")));
				bean.setEnd_time(CommonUtil.isNull(rs.getString("end_time")));
				bean.setOrder_time(CommonUtil.isNull(rs.getString("order_time")));
				bean.setHold_flag(CommonUtil.isNull(rs.getString("hold_flag")));
				
				bean.setSched_table(CommonUtil.isNull(rs.getString("sched_table")));
				bean.setAppl_name(CommonUtil.isNull(rs.getString("appl_name")));
				bean.setGroup_name(CommonUtil.isNull(rs.getString("group_name")));
				bean.setJob_name(CommonUtil.isNull(rs.getString("job_name")));
				bean.setDescription(CommonUtil.isNull(rs.getString("description")));
				
				bean.setJob_id(bean.getJob_name());
				bean.setJob_nm(bean.getDescription());
				
				bean.setAppl_type(CommonUtil.isNull(rs.getString("appl_type")));
				bean.setAppl_form(CommonUtil.isNull(rs.getString("appl_form")));
				bean.setTask_type(CommonUtil.isNull(rs.getString("task_type")));
				bean.setMemname(CommonUtil.isNull(rs.getString("memname")));
				bean.setMem_lib(CommonUtil.isNull(rs.getString("mem_lib")));
				bean.setCmd_line(CommonUtil.isNull(rs.getString("cmd_line")));
				bean.setOwner(CommonUtil.isNull(rs.getString("owner")));
				bean.setPriority(CommonUtil.isNull(rs.getString("priority")));
				bean.setCritical(CommonUtil.isNull(rs.getString("critical")));
				bean.setConfirm_flag(CommonUtil.isNull(rs.getString("confirm_flag")));
				
				bean.setCyclic(CommonUtil.isNull(rs.getString("cyclic")));
				bean.setCyclic_type(CommonUtil.isNull(rs.getString("cyclic_type")));
				bean.setCyclic_ind(CommonUtil.isNull(rs.getString("cyclic_ind")));
				bean.setCyclic_tolerance(CommonUtil.isNull(rs.getString("cyclic_tolerance")));
				bean.setCyclic_interval(CommonUtil.isNull(rs.getString("cyclic_interval")));
				bean.setCyclic_interval_sequence(CommonUtil.isNull(rs.getString("cyclic_interval_sequence")));
				bean.setCyclic_specific_times(CommonUtil.isNull(rs.getString("cyclic_specific_times")));
				bean.setCyclic_max_rerun(CommonUtil.isNull(rs.getString("cyclic_max_rerun")));
				
				bean.setNode_id(CommonUtil.isNull(rs.getString("node_id")));
				bean.setMax_wait(CommonUtil.isNull(rs.getString("max_wait")));
				
				bean.setFrom_time(CommonUtil.isNull(rs.getString("from_time")));
				bean.setTo_time(CommonUtil.isNull(rs.getString("to_time")));
				
				if(bean.getFrom_time().length()==4){
					bean.setFrom_time_h(bean.getFrom_time().substring(0,2));
					bean.setFrom_time_m(bean.getFrom_time().substring(2,4));
				}
				if(bean.getTo_time().length()==4){
					bean.setTo_time_h(bean.getTo_time().substring(0,2));
					bean.setTo_time_m(bean.getTo_time().substring(2,4));
				}
				
				bean.setIn_job_cnt(CommonUtil.isNull(rs.getString("in_job_cnt")));
				
				String in_jobs = CommonUtil.isNull(rs.getString("in_key_info")).replace(CommonUtil.getMessage("CTM.COND.POSTFIX"), "");
				bean.setIn_key_info(in_jobs);
				
				String crs_time = CommonUtil.isNull(rs.getString("crs_time"));
				String cri_time = CommonUtil.isNull(rs.getString("cri_time"));
				String max_time_min = CommonUtil.isNull(rs.getString("max_time_min"));
				
				if(crs_time.length()==4){
					bean.setCrs_time_h(crs_time.substring(0,2));
					bean.setCrs_time_m(crs_time.substring(2,4));
				}
				if(cri_time.length()==4){
					bean.setCri_time_h(cri_time.substring(0,2));
					bean.setCri_time_m(cri_time.substring(2,4));
				}
				bean.setMax_time_min(max_time_min);
				
				if(!"".equals(s_job_conds)||!"".equals(s_job_conds_in)){
					bean.setCond_name(CommonUtil.isNull(rs.getString("cond_name")));
					bean.setIn_ret(bean.getCond_name());
				}
				
				
				m.put(key, bean);
			}
			
		}catch(Exception e){
			logger.error("[getActJobList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return m;
	}

	public Map<String,List<CtmJobCondOutBean>> getActJobCondOutList(Map<String, Object> paramMap, String act_net_nm){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		Map<String,List<CtmJobCondOutBean>> m = new HashMap<String,List<CtmJobCondOutBean>>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
			String s_order_id = CommonUtil.isNull(paramMap.get("s_order_id"));
			String s_order_ids = CommonUtil.isNull(paramMap.get("s_order_ids"));
			
			String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
			String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
			String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
			String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_job_status = CommonUtil.isNull(paramMap.get("s_job_status"));
			List<String> s_job_statuses = CommonUtil.getParamList(paramMap, "s_job_statuses");
			
			String s_hold_yn = CommonUtil.isNull(paramMap.get("s_hold_yn"));
			String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
			String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
			String s_critical_yn = CommonUtil.isNull(paramMap.get("s_critical_yn"));
			String s_del_yn = CommonUtil.isNull(paramMap.get("s_del_yn"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	'20'||t.odate as order_ymd ");
			sql.append("\n 	,t.order_id ");
			sql.append("\n 	,t1.condition as cond_name ");
			sql.append("\n 	,t1.odate ");
			sql.append("\n 	,t1.sign ");
			sql.append("\n 	,t1.isn_ ");
			sql.append("\n 	,t.application as appl_name,t.group_name ");
			sql.append("\n 	,(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name ");
			sql.append("\n 	,(case when t.nodegroup is not null and length(t.nodegroup)>0 and t.nodegroup<>' ' then t.nodegroup else '"+s_data_center+"' end) as node_id ");
			sql.append("\n from "+tb_sc+".A"+act_net_nm+"job t ");
			sql.append("\n  				left outer join "+tb_sc+".A"+act_net_nm+"lnko_p t1 on t.order_id=t1.order_id ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t1.order_id is not null ");
			
			if(!"".equals(s_order_ymd)) sql.append("\n and t.odate = '"+s_order_ymd.replaceAll("'", "''").substring(2)+"' ");
			if(!"".equals(s_order_id)) sql.append("\n and t.order_id = '"+s_order_id.replaceAll("'", "''")+"' ");
			
			if("N".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '0' ");
			if("Y".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '1' ");
			if("N".equals(s_critical_yn)) sql.append("\n and t.critical = '0' ");
			if("Y".equals(s_critical_yn)) sql.append("\n and t.critical = '1' ");
			
			if(!"".equals(s_job_work)) sql.append("\n and t.application = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t.group_name = ? ");
			
			if("N".equals(s_confirm_yn)) sql.append("\n and not(t.status = 'Wait User) ");
			if("Y".equals(s_confirm_yn)) sql.append("\n and t.status = 'Wait User' ");
			if("N".equals(s_hold_yn)) sql.append("\n and not(t.state is not null and t.state like 'Held%') ");
			if("Y".equals(s_hold_yn)) sql.append("\n and t.state is not null and t.state like 'Held%' ");
			if("N".equals(s_del_yn)) sql.append("\n and not(t.DELETE_FLAG='1') ");
			if("Y".equals(s_del_yn)) sql.append("\n and t.DELETE_FLAG='1' ");
			if(!"".equals(s_job_status)){
				if("01".equals(s_job_status)) sql.append("\n and t.status like 'Wait%' ");
				else if("02".equals(s_job_status)) sql.append("\n and t.status = 'Executing' ");
				else if("03".equals(s_job_status)) sql.append("\n and t.status = 'Ended Not OK' ");
				else if("04".equals(s_job_status)) sql.append("\n and t.status = 'Ended OK' ");
				else if("91".equals(s_job_status)) sql.append("\n and (t.status = 'Unknown' or t.status = 'Not in AJF') ");
			}
			if(s_job_statuses.size()>0){
				sql.append("\n and ( ");
				for(int i=0;i<s_job_statuses.size();i++){
					if(i>0) sql.append("or");
					if("01".equals(s_job_statuses.get(i))) sql.append("\n t.status like 'Wait%' ");
					else if("02".equals(s_job_statuses.get(i))) sql.append("\n t.status = 'Executing' ");
					else if("03".equals(s_job_statuses.get(i))) sql.append("\n t.status = 'Ended Not OK' ");
					else if("04".equals(s_job_statuses.get(i))) sql.append("\n t.status = 'Ended OK' ");
					else if("91".equals(s_job_statuses.get(i))) sql.append("\n (t.status = 'Unknown' or t.status = 'Not in AJF') ");
				}
				sql.append("\n )");
			}
			
			if(!"".equals(s_order_ids)){
				String[] aTmp = s_order_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and t.order_id in ( "+sTmp+" )");
			}
			
			sql.append("\n ) t where 1=1 ");
			if(!"".equals(s_job_id)) sql.append("\n and job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and job_name in ( "+sTmp+" )");
			}
			
			if(!"".equals(s_cmd_node)) sql.append("\n and node_id = ? ");
			if(!"".equals(sl_cmd_node)) sql.append("\n and node_id like ''||?||'%' ");
			
			sql.append("\n order by order_id, isn_ ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_job_work)) 	ps.setString(++ps_n, s_job_work);
			if(!"".equals(s_job_grp)) 	ps.setString(++ps_n, s_job_grp);
			
			if(!"".equals(s_order_ids)){
				String[] aTmp = s_order_ids.split("\n");
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					ps.setString(++ps_n, aTmp[i].trim());
				}
			}
			
			if(!"".equals(s_job_id)) 	ps.setString(++ps_n, s_job_id);
			if(!"".equals(sl_job_id)) 	ps.setString(++ps_n, sl_job_id);
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					ps.setString(++ps_n, aTmp[i].trim());
				}
			}
			
			if(!"".equals(s_cmd_node)) 	ps.setString(++ps_n, s_cmd_node);
			if(!"".equals(sl_cmd_node)) ps.setString(++ps_n, sl_cmd_node);
			rs = ps.executeQuery();
			
			while(rs.next()){
				CtmJobCondOutBean bean = new CtmJobCondOutBean();
				
				String key = CommonUtil.isNull(rs.getString("order_ymd"))+"_"+CommonUtil.isNull(rs.getString("order_id"));
				
				if(!m.containsKey(key)) m.put(key, new ArrayList<CtmJobCondOutBean>());
				
				bean.setKey("__ctm_"+key);
				
				bean.setCond_name(CommonUtil.isNull(rs.getString("cond_name")));
				bean.setOdate(CommonUtil.isNull(rs.getString("odate")));
				bean.setSign(CommonUtil.isNull(rs.getString("sign")));
				
				bean.setIsn_(CommonUtil.isNull(rs.getString("isn_")));
				
				bean.setAppl_name(CommonUtil.isNull(rs.getString("appl_name")));
				bean.setGroup_name(CommonUtil.isNull(rs.getString("group_name")));
				bean.setJob_name(CommonUtil.isNull(rs.getString("job_name")));
				
				m.get(key).add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getActJobCondOutList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return m;
	}

	public Map<String,List<CtmJobCondInBean>> getActJobCondInList(Map<String, Object> paramMap, String act_net_nm){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		Map<String,List<CtmJobCondInBean>> m = new HashMap<String,List<CtmJobCondInBean>>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
			String s_order_id = CommonUtil.isNull(paramMap.get("s_order_id"));
			String s_order_ids = CommonUtil.isNull(paramMap.get("s_order_ids"));
			
			String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
			String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
			String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
			String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_job_status = CommonUtil.isNull(paramMap.get("s_job_status"));
			List<String> s_job_statuses = CommonUtil.getParamList(paramMap, "s_job_statuses");
			
			String s_hold_yn = CommonUtil.isNull(paramMap.get("s_hold_yn"));
			String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
			String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
			String s_critical_yn = CommonUtil.isNull(paramMap.get("s_critical_yn"));
			String s_del_yn = CommonUtil.isNull(paramMap.get("s_del_yn"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	'20'||t.odate as order_ymd ");
			sql.append("\n 	,t.order_id ");
			sql.append("\n 	,t1.condition as cond_name ");
			sql.append("\n 	,t1.odate ");
			sql.append("\n 	,t1.and_or ");
			sql.append("\n 	,t1.parentheses ");
			sql.append("\n 	,t1.order_ as isn_ ");
			sql.append("\n 	,t.application as appl_name,t.group_name ");
			sql.append("\n 	,(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name ");
			sql.append("\n 	,(case when t.nodegroup is not null and length(t.nodegroup)>0 and t.nodegroup<>' ' then t.nodegroup else '"+s_data_center+"' end) as node_id ");
			sql.append("\n from "+tb_sc+".A"+act_net_nm+"job t ");
			sql.append("\n  				left outer join "+tb_sc+".A"+act_net_nm+"lnki_p t1 on t.order_id=t1.order_id ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t1.order_id is not null ");
			
			if(!"".equals(s_order_ymd)) sql.append("\n and t.odate = '"+s_order_ymd.replaceAll("'", "''").substring(2)+"' ");
			if(!"".equals(s_order_id)) sql.append("\n and t.order_id = '"+s_order_id.replaceAll("'", "''")+"' ");
			
			if("N".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '0' ");
			if("Y".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '1' ");
			if("N".equals(s_critical_yn)) sql.append("\n and t.critical = '0' ");
			if("Y".equals(s_critical_yn)) sql.append("\n and t.critical = '1' ");
			
			if(!"".equals(s_job_work)) sql.append("\n and t.application = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t.group_name = ? ");
			
			if("N".equals(s_confirm_yn)) sql.append("\n and not(t.status = 'Wait User) ");
			if("Y".equals(s_confirm_yn)) sql.append("\n and t.status = 'Wait User' ");
			if("N".equals(s_hold_yn)) sql.append("\n and not(t.state is not null and t.state like 'Held%') ");
			if("Y".equals(s_hold_yn)) sql.append("\n and t.state is not null and t.state like 'Held%' ");
			if("N".equals(s_del_yn)) sql.append("\n and not(t.DELETE_FLAG='1') ");
			if("Y".equals(s_del_yn)) sql.append("\n and t.DELETE_FLAG='1' ");
			if(!"".equals(s_job_status)){
				if("01".equals(s_job_status)) sql.append("\n and t.status like 'Wait%' ");
				else if("02".equals(s_job_status)) sql.append("\n and t.status = 'Executing' ");
				else if("03".equals(s_job_status)) sql.append("\n and t.status = 'Ended Not OK' ");
				else if("04".equals(s_job_status)) sql.append("\n and t.status = 'Ended OK' ");
				else if("91".equals(s_job_status)) sql.append("\n and (t.status = 'Unknown' or t.status = 'Not in AJF') ");
			}
			if(s_job_statuses.size()>0){
				sql.append("\n and ( ");
				for(int i=0;i<s_job_statuses.size();i++){
					if(i>0) sql.append("or");
					if("01".equals(s_job_statuses.get(i))) sql.append("\n t.status like 'Wait%' ");
					else if("02".equals(s_job_statuses.get(i))) sql.append("\n t.status = 'Executing' ");
					else if("03".equals(s_job_statuses.get(i))) sql.append("\n t.status = 'Ended Not OK' ");
					else if("04".equals(s_job_statuses.get(i))) sql.append("\n t.status = 'Ended OK' ");
					else if("91".equals(s_job_statuses.get(i))) sql.append("\n (t.status = 'Unknown' or t.status = 'Not in AJF') ");
				}
				sql.append("\n )");
			}
			
			if(!"".equals(s_order_ids)){
				String[] aTmp = s_order_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and t.order_id in ( "+sTmp+" )");
			}
			
			
			sql.append("\n ) t where 1=1 ");
			if(!"".equals(s_job_id)) sql.append("\n and job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and job_name in ( "+sTmp+" )");
			}
			
			if(!"".equals(s_cmd_node)) sql.append("\n and node_id = ? ");
			if(!"".equals(sl_cmd_node)) sql.append("\n and node_id like ''||?||'%' ");
			
			sql.append("\n order by order_id, isn_ ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_job_work)) 	ps.setString(++ps_n, s_job_work);
			if(!"".equals(s_job_grp)) 	ps.setString(++ps_n, s_job_grp);
			
			if(!"".equals(s_order_ids)){
				String[] aTmp = s_order_ids.split("\n");
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					ps.setString(++ps_n, aTmp[i].trim());
				}
			}
			
			if(!"".equals(s_job_id)) 	ps.setString(++ps_n, s_job_id);
			if(!"".equals(sl_job_id)) 	ps.setString(++ps_n, sl_job_id);
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					ps.setString(++ps_n, aTmp[i].trim());
				}
			}
			
			if(!"".equals(s_cmd_node)) 	ps.setString(++ps_n, s_cmd_node);
			if(!"".equals(sl_cmd_node)) ps.setString(++ps_n, sl_cmd_node);
			rs = ps.executeQuery();
			
			while(rs.next()){
				CtmJobCondInBean bean = new CtmJobCondInBean();
				
				String key = CommonUtil.isNull(rs.getString("order_ymd"))+"_"+CommonUtil.isNull(rs.getString("order_id"));
				
				if(!m.containsKey(key)) m.put(key, new ArrayList<CtmJobCondInBean>());
				
				bean.setKey("__ctm_"+key);
				
				bean.setCond_name(CommonUtil.isNull(rs.getString("cond_name")));
				bean.setOdate(CommonUtil.isNull(rs.getString("odate")));
				bean.setAnd_or(CommonUtil.isNull(rs.getString("and_or")));
				bean.setParentheses(CommonUtil.isNull(rs.getString("parentheses")));
				
				bean.setIsn_(CommonUtil.isNull(rs.getString("isn_")));
				
				bean.setAppl_name(CommonUtil.isNull(rs.getString("appl_name")));
				bean.setGroup_name(CommonUtil.isNull(rs.getString("group_name")));
				bean.setJob_name(CommonUtil.isNull(rs.getString("job_name")));
				
				m.get(key).add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getActJobCondInList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return m;
	}

	public Map<String,List<CtmJobSetVarBean>> getActJobSetVarList(Map<String, Object> paramMap, String act_net_nm){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		Map<String,List<CtmJobSetVarBean>> m = new HashMap<String,List<CtmJobSetVarBean>>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
			String s_order_id = CommonUtil.isNull(paramMap.get("s_order_id"));
			String s_order_ids = CommonUtil.isNull(paramMap.get("s_order_ids"));
			
			String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
			String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
			String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
			String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_job_status = CommonUtil.isNull(paramMap.get("s_job_status"));
			List<String> s_job_statuses = CommonUtil.getParamList(paramMap, "s_job_statuses");
			
			String s_hold_yn = CommonUtil.isNull(paramMap.get("s_hold_yn"));
			String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
			String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
			String s_critical_yn = CommonUtil.isNull(paramMap.get("s_critical_yn"));
			String s_del_yn = CommonUtil.isNull(paramMap.get("s_del_yn"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	'20'||t.odate as order_ymd ");
			sql.append("\n 	,t.order_id ");
			sql.append("\n 	,t1.name as var_name ");
			sql.append("\n 	,t1.value as var_value ");
			sql.append("\n 	,t1.order_ as isn_ ");
			sql.append("\n 	,(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name ");
			sql.append("\n 	,(case when t.nodegroup is not null and length(t.nodegroup)>0 and t.nodegroup<>' ' then t.nodegroup else '"+s_data_center+"' end) as node_id ");
			sql.append("\n from "+tb_sc+".A"+act_net_nm+"job t ");
			sql.append("\n  				left outer join "+tb_sc+".A"+act_net_nm+"setvar t1 on t.order_id=t1.order_id ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t1.order_id is not null ");
			
			if(!"".equals(s_order_ymd)) sql.append("\n and t.odate = '"+s_order_ymd.replaceAll("'", "''").substring(2)+"' ");
			if(!"".equals(s_order_id)) sql.append("\n and t.order_id = '"+s_order_id.replaceAll("'", "''")+"' ");
			
			if("N".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '0' ");
			if("Y".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '1' ");
			if("N".equals(s_critical_yn)) sql.append("\n and t.critical = '0' ");
			if("Y".equals(s_critical_yn)) sql.append("\n and t.critical = '1' ");
			
			if(!"".equals(s_job_work)) sql.append("\n and t.application = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t.group_name = ? ");
			
			if("N".equals(s_confirm_yn)) sql.append("\n and not(t.status = 'Wait User) ");
			if("Y".equals(s_confirm_yn)) sql.append("\n and t.status = 'Wait User' ");
			if("N".equals(s_hold_yn)) sql.append("\n and not(t.state is not null and t.state like 'Held%') ");
			if("Y".equals(s_hold_yn)) sql.append("\n and t.state is not null and t.state like 'Held%' ");
			if("N".equals(s_del_yn)) sql.append("\n and not(t.DELETE_FLAG='1') ");
			if("Y".equals(s_del_yn)) sql.append("\n and t.DELETE_FLAG='1' ");
			if(!"".equals(s_job_status)){
				if("01".equals(s_job_status)) sql.append("\n and t.status like 'Wait%' ");
				else if("02".equals(s_job_status)) sql.append("\n and t.status = 'Executing' ");
				else if("03".equals(s_job_status)) sql.append("\n and t.status = 'Ended Not OK' ");
				else if("04".equals(s_job_status)) sql.append("\n and t.status = 'Ended OK' ");
				else if("91".equals(s_job_status)) sql.append("\n and (t.status = 'Unknown' or t.status = 'Not in AJF') ");
			}
			if(s_job_statuses.size()>0){
				sql.append("\n and ( ");
				for(int i=0;i<s_job_statuses.size();i++){
					if(i>0) sql.append("or");
					if("01".equals(s_job_statuses.get(i))) sql.append("\n t.status like 'Wait%' ");
					else if("02".equals(s_job_statuses.get(i))) sql.append("\n t.status = 'Executing' ");
					else if("03".equals(s_job_statuses.get(i))) sql.append("\n t.status = 'Ended Not OK' ");
					else if("04".equals(s_job_statuses.get(i))) sql.append("\n t.status = 'Ended OK' ");
					else if("91".equals(s_job_statuses.get(i))) sql.append("\n (t.status = 'Unknown' or t.status = 'Not in AJF') ");
				}
				sql.append("\n )");
			}
			
			if(!"".equals(s_order_ids)){
				String[] aTmp = s_order_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and t.order_id in ( "+sTmp+" )");
			}
			
			
			sql.append("\n ) t where 1=1 ");
			if(!"".equals(s_job_id)) sql.append("\n and job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and job_name in ( "+sTmp+" )");
			}
			
			if(!"".equals(s_cmd_node)) sql.append("\n and node_id = ? ");
			if(!"".equals(sl_cmd_node)) sql.append("\n and node_id like ''||?||'%' ");
			
			sql.append("\n order by order_id, isn_ ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_job_work)) 	ps.setString(++ps_n, s_job_work);
			if(!"".equals(s_job_grp)) 	ps.setString(++ps_n, s_job_grp);
			
			if(!"".equals(s_order_ids)){
				String[] aTmp = s_order_ids.split("\n");
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					ps.setString(++ps_n, aTmp[i].trim());
				}
			}
			
			if(!"".equals(s_job_id)) 	ps.setString(++ps_n, s_job_id);
			if(!"".equals(sl_job_id)) 	ps.setString(++ps_n, sl_job_id);
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					ps.setString(++ps_n, aTmp[i].trim());
				}
			}
			
			if(!"".equals(s_cmd_node)) 	ps.setString(++ps_n, s_cmd_node);
			if(!"".equals(sl_cmd_node)) ps.setString(++ps_n, sl_cmd_node);
			rs = ps.executeQuery();
			
			while(rs.next()){
				CtmJobSetVarBean bean = new CtmJobSetVarBean();
				
				String key = CommonUtil.isNull(rs.getString("order_ymd"))+"_"+CommonUtil.isNull(rs.getString("order_id"));
				
				if(!m.containsKey(key)) m.put(key, new ArrayList<CtmJobSetVarBean>());
				
				bean.setKey("__ctm_"+key);
				
				bean.setVar_name(CommonUtil.isNull(rs.getString("var_name")));
				bean.setVar_value(CommonUtil.isNull(rs.getString("var_value")));
				
				bean.setIsn_(CommonUtil.isNull(rs.getString("isn_")));
				
				m.get(key).add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getActJobSetVarList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return m;
	}
	
	//his--------------------------------

	public List<String> getNetNameList(String data_center) throws Exception{
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<String> netNameList = new ArrayList<String>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			conn = this.getConnetion();
			
			String ymd = CommonUtil.getDateAddYMD(CommonUtil.getCurDate("YMD"), 0, 0, -5);
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	net_name ");
			sql.append("\n 	,to_char(net_date,'yyyymmdd') as net_ymd ");
			sql.append("\n from "+tb_sc+".net_report t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and data_center = '"+data_center+"' ");
			sql.append("\n ) t where 1=1 ");
			sql.append("\n and net_ymd >= '"+ymd+"' ");
			
			sql.append("\n order by net_name ");
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				netNameList.add(CommonUtil.isNull(rs.getString("net_name")));
			}
			
		}catch(Exception e){
			logger.error("[getNetNameList]["+data_center+"] : ", e);
			throw e;
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return netNameList;
	}

	public List<CtmJobBean> getActJobHisList(String act_net_nm, String max_time){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobBean> beanList = new ArrayList<CtmJobBean>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select   ");
			sql.append("\n 	'20'||t.odate as order_ymd ");
			sql.append("\n 	,t.order_id ");
			sql.append("\n 	,t.rerun_counter as run_cnt ");
			sql.append("\n 	,t.cpu_id ");
			sql.append("\n 	,(case when t.DELETE_FLAG='1' then 'Deleted' else t.state end) as state  ");
			sql.append("\n 	,t.status ");
			sql.append("\n 	,t.start_time ");
			sql.append("\n 	,t.end_time ");
			sql.append("\n 	,t.order_time ");
			sql.append("\n 	,(case when t.status = 'Wait User'  then '1' else '0' end) as confirm_flag  ");
			sql.append("\n 	,(case when t.state like 'Held%' then '1' else '0' end) as hold_flag  ");
			
			sql.append("\n 	,t.order_table as sched_table ");
			sql.append("\n 	,t.application as appl_name ");
			sql.append("\n 	,t.group_name ");
			sql.append("\n 	,(case when t.job_name is not null and length(t.job_name)>0 then t.job_name else t.memname end) as job_name ");
			sql.append("\n 	,t.description ");
			
			sql.append("\n 	,t.appl_type ");
			sql.append("\n 	,t.appl_form ");
			sql.append("\n 	,t.task_type ");
			sql.append("\n 	,t.memname ");
			sql.append("\n 	,t.mem_lib ");
			sql.append("\n 	,t.cmd_line ");
			sql.append("\n 	,t.owner ");
			sql.append("\n 	,t.priority ");
			sql.append("\n 	,t.critical ");
			sql.append("\n 	,t.cyclic ");
			sql.append("\n 	,t.cyclic_type ");
			sql.append("\n 	,t.ind_cyclic as cyclic_ind ");
			sql.append("\n 	,t.tolerance as cyclic_tolerance ");
			sql.append("\n 	,t.interval as cyclic_interval ");
			sql.append("\n 	,t.interval_sequence as cyclic_interval_sequence ");
			sql.append("\n 	,t.specific_times as cyclic_specific_times ");
			sql.append("\n 	,t.max_rerun as cyclic_max_rerun ");
			sql.append("\n 	,t.nodegroup as node_id ");
			sql.append("\n 	,t.max_wait ");
			sql.append("\n 	,t.from_time ");
			sql.append("\n 	,t.to_time ");
			
			sql.append("\n from "+tb_sc+".A"+act_net_nm+"job t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t.end_time is not null and length(t.end_time)>0 and t.end_time<>' ' and t.end_time >= '"+max_time+"' ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			
			while(rs.next()){
				CtmJobBean bean = new CtmJobBean();
				
				bean.setOrder_ymd(CommonUtil.isNull(rs.getString("order_ymd")));
				bean.setOrder_id(CommonUtil.isNull(rs.getString("order_id")));
				bean.setRun_cnt(CommonUtil.isNull(rs.getString("run_cnt"),"0"));
				bean.setCpu_id(CommonUtil.isNull(rs.getString("cpu_id")));
				bean.setState(CommonUtil.isNull(rs.getString("state")));
				bean.setStatus(CommonUtil.isNull(rs.getString("status")));
				bean.setStart_time(CommonUtil.isNull(rs.getString("start_time")));
				bean.setEnd_time(CommonUtil.isNull(rs.getString("end_time")));
				bean.setOrder_time(CommonUtil.isNull(rs.getString("order_time")));
				bean.setHold_flag(CommonUtil.isNull(rs.getString("hold_flag")));
				
				bean.setSched_table(CommonUtil.isNull(rs.getString("sched_table")));
				bean.setAppl_name(CommonUtil.isNull(rs.getString("appl_name")));
				bean.setGroup_name(CommonUtil.isNull(rs.getString("group_name")));
				bean.setJob_name(CommonUtil.isNull(rs.getString("job_name")));
				bean.setDescription(CommonUtil.isNull(rs.getString("description")));
				
				bean.setAppl_type(CommonUtil.isNull(rs.getString("appl_type")));
				bean.setAppl_form(CommonUtil.isNull(rs.getString("appl_form")));
				bean.setTask_type(CommonUtil.isNull(rs.getString("task_type")));
				bean.setMemname(CommonUtil.isNull(rs.getString("memname")));
				bean.setMem_lib(CommonUtil.isNull(rs.getString("mem_lib")));
				bean.setCmd_line(CommonUtil.isNull(rs.getString("cmd_line")));
				bean.setOwner(CommonUtil.isNull(rs.getString("owner")));
				bean.setPriority(CommonUtil.isNull(rs.getString("priority")));
				bean.setCritical(CommonUtil.isNull(rs.getString("critical")));
				bean.setConfirm_flag(CommonUtil.isNull(rs.getString("confirm_flag")));
				
				bean.setCyclic(CommonUtil.isNull(rs.getString("cyclic")));
				bean.setCyclic_type(CommonUtil.isNull(rs.getString("cyclic_type")));
				bean.setCyclic_ind(CommonUtil.isNull(rs.getString("cyclic_ind")));
				bean.setCyclic_tolerance(CommonUtil.isNull(rs.getString("cyclic_tolerance"),"0"));
				bean.setCyclic_interval(CommonUtil.isNull(rs.getString("cyclic_interval")));
				bean.setCyclic_interval_sequence(CommonUtil.isNull(rs.getString("cyclic_interval_sequence")));
				bean.setCyclic_specific_times(CommonUtil.isNull(rs.getString("cyclic_specific_times")));
				bean.setCyclic_max_rerun(CommonUtil.isNull(rs.getString("cyclic_max_rerun"),"0"));
				
				bean.setNode_id(CommonUtil.isNull(rs.getString("node_id")));
				bean.setMax_wait(CommonUtil.isNull(rs.getString("max_wait"),"0"));
				
				bean.setFrom_time(CommonUtil.isNull(rs.getString("from_time")));
				bean.setTo_time(CommonUtil.isNull(rs.getString("to_time")));
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getActJobHisList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}

	public List<CtmJobCondOutBean> getActJobHisOutList(String act_net_nm, String max_time){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobCondOutBean> beanList = new ArrayList<CtmJobCondOutBean>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select   ");
			sql.append("\n 	'20'||t.odate as order_ymd ");
			sql.append("\n 	,t.order_id ");
			
			sql.append("\n 	,t1.isn_ ");
			sql.append("\n 	,t1.condition as cond_name ");
			sql.append("\n 	,t1.odate ");
			sql.append("\n 	,t1.sign ");
			
			sql.append("\n from "+tb_sc+".A"+act_net_nm+"lnko_p t1 ");
			sql.append("\n 			left outer join "+tb_sc+".A"+act_net_nm+"job t on t1.order_id=t.order_id ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t.end_time is not null and length(t.end_time)>0 and t.end_time<>' ' and t.end_time >= '"+max_time+"' ");
			
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			
			while(rs.next()){
				CtmJobCondOutBean bean = new CtmJobCondOutBean();
				
				bean.setOrder_ymd(CommonUtil.isNull(rs.getString("order_ymd")));
				bean.setOrder_id(CommonUtil.isNull(rs.getString("order_id")));
				
				bean.setIsn_(CommonUtil.isNull(rs.getString("isn_")));
				bean.setCond_name(CommonUtil.isNull(rs.getString("cond_name")));
				bean.setOdate(CommonUtil.isNull(rs.getString("odate")));
				bean.setSign(CommonUtil.isNull(rs.getString("sign")));
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getActJobHisOutList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}

	public List<CtmJobCondInBean> getActJobHisInList(String act_net_nm, String max_time){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobCondInBean> beanList = new ArrayList<CtmJobCondInBean>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select   ");
			sql.append("\n 	'20'||t.odate as order_ymd ");
			sql.append("\n 	,t.order_id ");
			
			sql.append("\n 	,t1.order_ as isn_ ");
			sql.append("\n 	,t1.condition as cond_name ");
			sql.append("\n 	,t1.odate ");
			sql.append("\n 	,t1.and_or ");
			sql.append("\n 	,t1.parentheses ");
			
			sql.append("\n from "+tb_sc+".A"+act_net_nm+"lnki_p t1 ");
			sql.append("\n 			left outer join "+tb_sc+".A"+act_net_nm+"job t on t1.order_id=t.order_id ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t.end_time is not null and length(t.end_time)>0 and t.end_time<>' ' and t.end_time >= '"+max_time+"' ");
			
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			
			while(rs.next()){
				CtmJobCondInBean bean = new CtmJobCondInBean();
				
				bean.setOrder_ymd(CommonUtil.isNull(rs.getString("order_ymd")));
				bean.setOrder_id(CommonUtil.isNull(rs.getString("order_id")));
				
				bean.setIsn_(CommonUtil.isNull(rs.getString("isn_")));
				bean.setCond_name(CommonUtil.isNull(rs.getString("cond_name")));
				bean.setOdate(CommonUtil.isNull(rs.getString("odate")));
				bean.setAnd_or(CommonUtil.isNull(rs.getString("and_or")));
				bean.setParentheses(CommonUtil.isNull(rs.getString("parentheses")));
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getActJobHisInList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}

	public List<CtmJobSetVarBean> getActJobHisSetVarList(String act_net_nm, String max_time){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobSetVarBean> beanList = new ArrayList<CtmJobSetVarBean>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select   ");
			sql.append("\n 	'20'||t.odate as order_ymd ");
			sql.append("\n 	,t.order_id ");
			
			sql.append("\n 	,t1.order_ as isn_ ");
			sql.append("\n 	,t1.name as var_name ");
			sql.append("\n 	,t1.value as var_value ");
			
			sql.append("\n from "+tb_sc+".A"+act_net_nm+"setvar t1 ");
			sql.append("\n 			left outer join "+tb_sc+".A"+act_net_nm+"job t on t1.order_id=t.order_id ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t.end_time is not null and length(t.end_time)>0 and t.end_time<>' ' and t.end_time >= '"+max_time+"' ");
			
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			
			while(rs.next()){
				CtmJobSetVarBean bean = new CtmJobSetVarBean();
				
				bean.setOrder_ymd(CommonUtil.isNull(rs.getString("order_ymd")));
				bean.setOrder_id(CommonUtil.isNull(rs.getString("order_id")));
				
				bean.setIsn_(CommonUtil.isNull(rs.getString("isn_")));
				bean.setVar_name(CommonUtil.isNull(rs.getString("var_name")));
				bean.setVar_value(CommonUtil.isNull(rs.getString("var_value")));
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getActJobHisSetVarList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}

	public List<CtmJobShoutBean> getActJobHisShoutList(String act_net_nm, String max_time){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobShoutBean> beanList = new ArrayList<CtmJobShoutBean>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select   ");
			sql.append("\n 	'20'||t.odate as order_ymd ");
			sql.append("\n 	,t.order_id ");
			
			sql.append("\n 	,t1.isn_ ");
			sql.append("\n 	,t1.when_cond ");
			sql.append("\n 	,t1.shout_time ");
			sql.append("\n 	,t1.destination as shout_dest ");
			sql.append("\n 	,t1.urgency ");
			sql.append("\n 	,t1.message ");
			
			sql.append("\n from "+tb_sc+".A"+act_net_nm+"shout t1 ");
			sql.append("\n 			left outer join "+tb_sc+".A"+act_net_nm+"job t on t1.order_id=t.order_id ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t.end_time is not null and length(t.end_time)>0 and t.end_time<>' ' and t.end_time >= '"+max_time+"' ");
			
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			
			while(rs.next()){
				CtmJobShoutBean bean = new CtmJobShoutBean();
				
				bean.setOrder_ymd(CommonUtil.isNull(rs.getString("order_ymd")));
				bean.setOrder_id(CommonUtil.isNull(rs.getString("order_id")));
				
				bean.setIsn_(CommonUtil.isNull(rs.getString("isn_")));
				bean.setWhen_cond(CommonUtil.isNull(rs.getString("when_cond")));
				bean.setShout_time(CommonUtil.isNull(rs.getString("shout_time")));
				bean.setShout_dest(CommonUtil.isNull(rs.getString("shout_dest")));
				bean.setUrgency(CommonUtil.isNull(rs.getString("urgency")));
				bean.setMessage(CommonUtil.isNull(rs.getString("message")));
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getActJobHisShoutList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}
	
	public List<String> getDataCenterList(){
	      
	      Connection conn = null;
	      PreparedStatement ps = null;
	      ResultSet rs = null;
	      StringBuffer sql = new StringBuffer();
	      
	      List<String> dataCenterList = new ArrayList<String>();
	      try{
	         String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
	         
	         conn = this.getConnetion();
	         
	         sql.setLength(0);
	         sql.append("\n select a.data_center  ");
	         sql.append("\n from df_calendar a");
	         sql.append("\n where 1=1 ");
	         sql.append("\n and not data_center = 'All' ");
	         sql.append("\n group by data_center ");
	         
	         logger.debug(sql.toString());
	         ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
	         rs = ps.executeQuery();
	         while(rs.next()){
	            dataCenterList.add(CommonUtil.isNull(rs.getString("DATA_CENTER")));
	         }
	         
	      }catch(Exception e){
	         logger.error("[getCalDateList] : ", e);
	      }finally{
	         try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
	         try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
	         try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
	      }
	      
	      return dataCenterList;
	}
	
	public List<Map<String,String>> getCalYListCtm(String data_center){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<Map<String,String>> calList = new ArrayList<Map<String,String>>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	calendar as cal_cd ");
			sql.append("\n 	,year as cal_y ");
			sql.append("\n 	,data_center ");
			sql.append("\n from df_years t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and cal_def_type = 'CAL' ");
			sql.append("\n and cal_status = 'Integrate' ");
			sql.append("\n and data_center = '"+data_center+"' ");
			sql.append("\n ) t ");
			sql.append("\n order by cal_y, cal_cd ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				Map<String,String> m = new HashMap<String,String>();
				String cal_cd = CommonUtil.isNull(rs.getString("cal_cd"));
				String cal_y = CommonUtil.isNull(rs.getString("cal_y"));
				String ezra_yn = "N";
				
				SimpleDateFormat sdf1 = new SimpleDateFormat("yyyy");
		 
		        Date now = new Date();
		 
		        String nowTime1 = sdf1.format(now);
				
		        if(Integer.parseInt(nowTime1) <= Integer.parseInt(cal_y) ) {
			        
					m.put("cal_cd", cal_cd);
					m.put("cal_y", cal_y);
					
					// 하나씩 EZRA 캘린더 조회
					List<CommonBean> cmdNodeList = CommonUtil.getCalYList();
					for(int i = 0; i<cmdNodeList.size();i++) {
						// 파라미터1 : cal_cd, 파라미터2 : cal_y
						if(cal_cd.equals(cmdNodeList.get(i).getC_cd()) && cal_y.equals(cmdNodeList.get(i).getCal_y())){
							ezra_yn = "Y";
						}
					}
	
					// EZRA 존재하면 m.put("ezra_yn", "Y");
					m.put("ezra_yn", ezra_yn);

					calList.add(m);
		        }
			}
			
		}catch(Exception e){
			logger.error("[getCalYList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return calList;
	}
	
	public List<String> getCalDateList2(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<String> calList = new ArrayList<String>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM.EM.TB_SC");
			
			String s_data_center = CommonUtil.getMessage("CTM.DATA_CENTER").split(",")[0];
			String s_cal_cd = CommonUtil.isNull(paramMap.get("cal_cd"));
			String s_year = CommonUtil.isNull(paramMap.get("cal_y"));
			
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select   ");
			sql.append("\n 	days_1||days_2 as days ");
			sql.append("\n from df_years t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and cal_def_type = 'CAL' ");
			sql.append("\n and cal_status = 'Integrate' ");
			sql.append("\n and data_center = '"+s_data_center+"' ");
			sql.append("\n and calendar = '"+s_cal_cd+"' ");
			sql.append("\n and year = '"+s_year+"' ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			if(rs.next()){
				char[] days = CommonUtil.isNull(rs.getString("days")).toCharArray();
				
				for(int i=0;i<days.length;i++){
					//System.out.print(days[i]);
					if(days[i]=='Y') calList.add(CommonUtil.getDateAddYMD(s_year+"0101", 0, 0, i));
				}
			}
			
		}catch(Exception e){
			logger.error("[getCalDateList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return calList;
	}
	
}
