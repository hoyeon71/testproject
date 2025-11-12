package com.ghayoun.ctm;

import java.sql.*;
import java.io.*;
import java.util.*;
import java.util.concurrent.*;
import java.text.*;

import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.common.util.*;
import com.ghayoun.ctm.bean.CtmJobBean;
import com.ghayoun.works.domain.*;
import com.ibatis.sqlmap.client.*;

public class CtmDb {
	private static final CtmDb ctmDb = new CtmDb();
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private CtmDb(){
		
	}
	
	public static CtmDb getInstance(){
		return ctmDb;
	}
	
	private Connection getConnetion(String data_center){
		Connection conn = null;
		try {
			MetaDbBean metaDbBean = CommonUtil.getMetaDbDetail("CTM_"+data_center);
			conn = DbUtil.getConnection(
					metaDbBean.getDb_gb()
					, metaDbBean.getDb_url()
					, Integer.parseInt(metaDbBean.getDb_port())
					, metaDbBean.getDb_inst()
					, metaDbBean.getDb_user_id()
					, metaDbBean.getDb_user_pw()
					, metaDbBean.getDb_charset()
					);
		}catch(Exception e){
			logger.error("[getConnetion]["+data_center+"] : ", e);
		}
		return conn;
	}
	
	public int getSysoutSize(String data_center, String orderno, String run_cnt){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			String tb_sc = CommonUtil.getMessage("CTM."+data_center+".TB_SC");
			
			conn = this.getConnetion(data_center);
			
			sql.setLength(0);
			sql.append("\n 	select sysoutsize ");
			sql.append("\n 	from "+tb_sc+".cmr_jobinf ");
			sql.append("\n 	where 1=1 ");
			sql.append("\n 	and orderno = "+orderno+" ");
			sql.append("\n 	and runcount = "+run_cnt+" ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			if(rs.next()){
				return rs.getInt("sysoutsize");
			}
			
		}catch(Exception e){
			logger.error("[getSysoutSize]["+data_center+"] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return -1;
	}

	
	public List<Map<String,String>> getActJobLogList(String data_center, String keystmp){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<Map<String,String>> retList = new ArrayList<Map<String,String>>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM."+data_center+".TB_SC");
			
			conn = this.getConnetion(data_center);
			
			sql.setLength(0);
			sql.append("\n select t.* from (   ");
			sql.append("\n select   ");
			sql.append("\n 	logdate ");
			sql.append("\n 	,logtime ");
			sql.append("\n 	,keystmp ");
			sql.append("\n 	,(case when t.jobname is not null and length(t.jobname)>0 then t.jobname else t.memname end) as jobname ");
			sql.append("\n 	,memname ");
			sql.append("\n 	,orderno ");
			sql.append("\n 	,odate ");
			sql.append("\n 	,message ");
			sql.append("\n 	,nodeid ");
			sql.append("\n from "+tb_sc+".cmr_ioalog t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and orderno > 0 ");
			sql.append("\n and keystmp not like '% ' ");
			sql.append("\n and (keystmp like '1%' or keystmp like '2%' or keystmp like '3%' or keystmp like '4%') ");
			sql.append("\n and keystmp > '"+keystmp+"' ");
			sql.append("\n ) t where 1=1 ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				Map<String,String> mTmp = new HashMap<String,String>();
				mTmp.put("logdate", CommonUtil.isNull(rs.getString("logdate")));
				mTmp.put("logtime", CommonUtil.isNull(rs.getString("logtime")));
				mTmp.put("keystmp", CommonUtil.isNull(rs.getString("keystmp")));
				mTmp.put("jobname", CommonUtil.isNull(rs.getString("jobname")));
				mTmp.put("orderno", CommonUtil.isNull(rs.getString("orderno")));
				mTmp.put("odate", CommonUtil.isNull(rs.getString("odate")));
				mTmp.put("message", CommonUtil.isNull(rs.getString("message")));
				mTmp.put("nodeid", CommonUtil.isNull(rs.getString("nodeid")));
				
				retList.add(mTmp);
			}
			
		}catch(Exception e){
			logger.error("[getActJobLogList]["+data_center+"] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		return retList;
	}
	
	public List<Map<String,String>> getActJobOrderTimeList(String data_center, String order_time){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<Map<String,String>> retList = new ArrayList<Map<String,String>>();
		try{
			String tb_sc = CommonUtil.getMessage("CTM."+data_center+".TB_SC");
			
			conn = this.getConnetion(data_center);
			
			sql.setLength(0);
			sql.append("\n select distinct  ");
			sql.append("\n 	order_time ");
			sql.append("\n 	,(case when t.jobname is not null and length(t.jobname)>0 then t.jobname else t.memname end) as jobname ");
			sql.append("\n 	,memname ");
			sql.append("\n from "+tb_sc+".cmr_ajf t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and order_time >= '"+order_time+"' ");
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				Map<String,String> mTmp = new HashMap<String,String>();
				
				mTmp.put("order_time", CommonUtil.isNull(rs.getString("order_time")));
				mTmp.put("jobname", CommonUtil.isNull(rs.getString("jobname")));
				
				retList.add(mTmp);
			}
			
		}catch(Exception e){
			logger.error("[getActJobOrderTimeList]["+data_center+"] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		return retList;
	}
	
	public boolean isCond(String data_center, String cond_name, String order_ymd){
		boolean bChk = false;
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			String tb_sc = CommonUtil.getMessage("CTM."+data_center+".TB_SC");
			if(!tb_sc.equals("")) {
				tb_sc += ".";
			}
			String dbId = "";
			String condNm = cond_name;
			if(cond_name.indexOf(",") > 0) {
				dbId 	= cond_name.split(",")[0];
				condNm 	= cond_name.split(",")[1];
				conn = this.getConnetion(dbId);
			} else {
				conn = this.getConnetion(data_center);
			}
			sql.setLength(0);
			sql.append("\n select count(1) as cnt from ( ");
			sql.append("\n 	select trim(conddate) as conddate ");
			sql.append("\n 	from "+tb_sc+"cmr_contab ");
			sql.append("\n 	where 1=1 ");
			sql.append("\n 	and condname = '"+condNm.replaceAll("'", "''")+"' ");
			sql.append("\n ) t where conddate = '"+order_ymd.substring(4)+"' ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			if(rs.next()){
				if(rs.getInt("cnt")>0) bChk = true;
			}
			
		}catch(Exception e){
			logger.error("[isCond]["+data_center+"] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return bChk;
	}

	public List<String> condList(String data_center, String order_ymd){
		List<String> condList = new ArrayList<String>();
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			String tb_sc = CommonUtil.getMessage("CTM."+data_center+".TB_SC");
			
			conn = this.getConnetion(data_center);
			
			sql.setLength(0);
			sql.append("\n select condname from ( ");
			sql.append("\n 	select condname, trim(conddate) as conddate ");
			sql.append("\n 	from "+tb_sc+".cmr_contab ");
			sql.append("\n 	where 1=1 ");
			sql.append("\n ) t where conddate = '"+order_ymd.substring(4)+"' ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				condList.add(CommonUtil.isNull(rs.getString("condname")));
			}
			
		}catch(Exception e){
			logger.error("[condList]["+data_center+"] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return condList;
	}
	
	// 후행 작업으로 설정되어 있는 Control-M 작업 조회 (2020.09.10 강명준)
	public List<String> outCondList(String data_center, String order_ymd, String ctm_cond_nm, String rowtype) {
		
		List<String> condList = new ArrayList<String>();
		
		Connection conn 		= null;
		PreparedStatement ps 	= null;
		ResultSet rs 			= null;

		StringBuffer sql = new StringBuffer();
		
		try{
			String tb_sc = CommonUtil.getMessage("CTM."+data_center+".TB_SC");
			if(!tb_sc.equals("")) {
				tb_sc += ".";
			}
			String dbId = "";
			String condNm = ctm_cond_nm;
			if(ctm_cond_nm.indexOf(",") > 0) {
				dbId 	= ctm_cond_nm.split(",")[0];
				condNm 	= ctm_cond_nm.split(",")[1];
				conn = this.getConnetion(dbId);
			} else {
				conn = this.getConnetion(data_center);
			}
			
			sql.setLength(0);
			sql.append("\n select jobname AS job_id 												");
			sql.append("\n 		  , ( CASE WHEN state = '4' THEN '02'								");
			sql.append("\n 		  		   WHEN state = '8' AND status = 'Y' THEN '04'				");
			sql.append("\n 		  		   WHEN state = '8' AND status = 'N' THEN '03'				");
			sql.append("\n 		           ELSE '01' END ) AS status								");
			sql.append("\n   from "+tb_sc+"cmr_ajf  												");
			sql.append("\n  where 1=1		 														");
			sql.append("\n  and holdflag <> 'D'														");
			sql.append("\n  and orderno in ( 														");
			sql.append("\n 						select orderno from "+tb_sc+"cmr_con_j  			");
			sql.append("\n 	 					 where rowtype = '"+rowtype+"'						");
			sql.append("\n     					   and dateref = '"+order_ymd.substring(4)+"' 		");
			sql.append("\n     					   and condname = '"+condNm+"' 						");
			sql.append("\n     				 ) 														");
			
			logger.debug(sql.toString());
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			
			while(rs.next()){
				condList.add(CommonUtil.isNull(rs.getString("job_id")) + "," + CommonUtil.isNull(rs.getString("status")));
			}
			
		}catch(Exception e){
			logger.error("[condList]["+data_center+"] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return condList;
	}
	
	// 후행 작업으로 설정되어 있는 Control-M DEFINE 작업 조회 (2020.09.13 강명준)
	public List<String> outCondDefList(String data_center, String ctm_cond_nm) {
		
		List<String> condList = new ArrayList<String>();
		
		Connection conn 		= null;
		PreparedStatement ps 	= null;
		ResultSet rs 			= null;

		StringBuffer sql = new StringBuffer();
		
		try{
			String tb_sc = CommonUtil.getMessage("CTM."+data_center+".TB_SC");
			if(!tb_sc.equals("")) {
				tb_sc += ".";
			}
			String dbId = "";
			String condNm = ctm_cond_nm;
			if(ctm_cond_nm.indexOf(",") > 0) {
				dbId 	= ctm_cond_nm.split(",")[0];
				condNm 	= ctm_cond_nm.split(",")[1];
				conn = this.getConnetion(dbId);
			} else {
				conn = this.getConnetion(data_center);
			}
			
			sql.setLength(0);
			sql.append("\n select jobname AS job_id 											");			
			sql.append("\n from "+tb_sc+"cms_jobdef  											");
			sql.append("\n where jobno in ( 													");
			sql.append("\n 						select jobno from "+tb_sc+"cms_con_j  			");
			sql.append("\n 	 					 where rowtype = 'I' 							");
			sql.append("\n     					   and condname = '"+condNm+"' 					");
			sql.append("\n     				 ) 													");
			
			logger.debug(sql.toString());
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			
			while(rs.next()){
				condList.add(CommonUtil.isNull(rs.getString("job_id")));
			}
			
		}catch(Exception e){
			logger.error("[condList]["+data_center+"] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return condList;
	}
}
