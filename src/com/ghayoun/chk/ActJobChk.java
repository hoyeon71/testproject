package com.ghayoun.chk;

import java.sql.*;
import java.io.*;
import java.util.*;
import java.text.*;
import java.util.concurrent.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.common.util.*;
import com.ghayoun.works.domain.*;
import com.ghayoun.works.repository.*;
import com.ibatis.sqlmap.client.*;

import name.fraser.neil.plaintext.diff_match_patch;
import name.fraser.neil.plaintext.diff_match_patch.*;

public class ActJobChk {
	private static final ActJobChk actJobChk = new ActJobChk();
	protected final Logger logger = LoggerFactory.getLogger(getClass()); 
	
	private ActJobChk(){
		
	}
	
	public static ActJobChk getInstance(){
		return actJobChk;
	}
	

	public void diffChkCompareJob(String order_ymd, String job_id, String sysout_1, String sysout_2, String compare_start, String compare_end){
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		String compare_diff_yn = "N";
		try{
			diff_match_patch dmp = new diff_match_patch();
			LinkedList<Diff> diffs = dmp.diff_main(sysout_1,sysout_2,true);
			int iDiff = dmp.diff_levenshtein(diffs);
			if(iDiff>0) compare_diff_yn = "Y";
			
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			sql.setLength(0);
			sql.append( 	"\n update ws_act_job set ");
			if(compare_start.equals("Y")) {
				sql.append( "\n		compare_diff_yn = '"+compare_diff_yn+"' ");
			} else {
				sql.append( "\n		compare_diff_yn = compare_diff_yn || ',' || '"+compare_diff_yn+"' ");
			}
			if(compare_end.equals("Y")) {
				sql.append( "\n 	, compare_date = current_timestamp ");
			}
			sql.append( 	"\n where 1=1 ");
			sql.append( 	"\n and order_ymd = '"+order_ymd+"' ");
			sql.append( 	"\n and job_id = '"+job_id+"'	");
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			ps.executeUpdate();
			
			//alarm
			if("Y".equals(CommonUtil.getMessage("SITE.ALERT.DIFF.YN"))){
				if("Y".equals(compare_diff_yn)){
					com.ghayoun.site.Site.getInstance().jobDiffAlert(order_ymd,job_id);
				}
			}
			
		}catch(Exception e){
			logger.error("[diffChkCompareJob][Exception] : " + e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}
	
	
	public void rerunChkCompareJob(String order_ymd, String job_id, String cmd_node_1, String cmd_node_2){
		
		Connection conn = null;
		PreparedStatement ps = null;
		SqlMapSession smss = null;
		StringBuffer sql = new StringBuffer();
		try{
			SqlMapClient smc = (SqlMapClient)CommonUtil.getSpringBean("sqlMapClient_works");
			
			conn = smc.getDataSource().getConnection();
			conn.setAutoCommit(false);
			smss = smc.openSession(conn);
			
			//sql.setLength(0);
			//sql.append( 	"\n update ws_act_job set ");
			//sql.append( 	"\n 	cmd_node_r = '"+cmd_node_2+"'	");
			//sql.append( 	"\n where order_ymd = '"+order_ymd+"' and job_id = '"+job_id+"'	");
			//logger.debug(sql);
			//ps = conn.prepareStatement(sql);
			//ps.executeUpdate();
			//ps.close();ps=null;
			
			Map<String, Object> rMap = new HashMap<String, Object>();
			rMap.put("flag", "job_rerun");
			rMap.put("order_ymd", order_ymd);
			rMap.put("job_id", job_id);
			
			rMap.put("ss_user_cd", "SYSTEM");
			rMap.put("ss_user_ip", "0.0.0.0");
			smss.queryForObject("WORKS_PRC.spActJobActPrc",rMap);
			
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			
			conn.commit();
		}catch(DefaultServiceException e){
			logger.error("[rerunChkCompareJob][DefaultServiceException] : " + e);
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			logger.error("[rerunChkCompareJob][Exception] : " + e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(smss!=null) smss.close();smss=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}
	
	public void orderChkCompareJob(String job_id, String cmd_node, String user_cd, String user_ip){
		
		Connection conn = null;
		PreparedStatement ps = null;
		SqlMapSession smss = null;
		StringBuffer sql = new StringBuffer();
		try{
			SqlMapClient smc = (SqlMapClient)CommonUtil.getSpringBean("sqlMapClient_works");
			
			conn = smc.getDataSource().getConnection();
			conn.setAutoCommit(false);
			smss = smc.openSession(conn);
			
			String order_ymd = CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H"));
				
			CommonBean cBean = CommonUtil.getCustomCodeDetail("CMD_NODE", cmd_node);
			String cmd_node_2 = CommonUtil.isNull(cBean.getC_etc_8());
				
			if( !"".equals(cmd_node_2) && this.initChkCompareJob(order_ymd,job_id)){
					
				Map<String, Object> rMap = new HashMap<String, Object>();
				rMap.put("ss_user_cd", user_cd);
				rMap.put("ss_user_ip", user_ip);
				
				rMap.put("flag", "job_order");
				rMap.put("order_ymd", order_ymd);
				rMap.put("job_id", job_id);
				smss.queryForObject("WORKS_PRC.spDefJobOrderPrc",rMap);
				
				String r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( "1".equals(r_code) ){
					sql.setLength(0);
					sql.append( 	"\n update ws_act_job set ");
					sql.append( 	"\n 	cmd_node_1 = '"+cmd_node+"'	");
					sql.append( 	"\n 	,cmd_node_2 = '"+cmd_node_2+"'	");
					sql.append( 	"\n where order_ymd = '"+order_ymd+"' and job_id = '"+job_id+"'	");
					logger.debug(sql.toString());
					ps = conn.prepareStatement(sql.toString());
					ps.executeUpdate();
					ps.close();ps=null;
				}
			}
			
			conn.commit();
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			logger.error("[orderChkCompareJob][Exception] : " + e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(smss!=null) smss.close();smss=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}

	private boolean initChkCompareJob(String order_ymd, String job_id) throws Exception{
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		boolean bChk = false;
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			conn.setAutoCommit(false);
			
			String job_status = "";
			String run_cnt = "";
			
			sql.setLength(0);
			sql.append( "\n 	select 	");
			sql.append( "\n 		run_cnt, job_status 	");
			sql.append( "\n  from ws_act_job 	");
			sql.append( "\n  where 1=1 	");
			sql.append( "\n  and order_ymd = '"+order_ymd+"' 	");
			sql.append( "\n  and job_id = '"+job_id+"' 	");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			
			if(rs.next()){
				run_cnt = rs.getString("run_cnt");
				job_status = rs.getString("job_status");
			}else{
				bChk = true;
			}
			ps.close();ps=null;
			
			String[] sqls = {
				//act
				"delete from ws_act_job_his 	where 1=1 and order_ymd = '"+order_ymd+"' and job_id = '"+job_id+"'	"
				,"delete from ws_act_job_sysout where 1=1 and order_ymd = '"+order_ymd+"' and job_id = '"+job_id+"'	"
				,"delete from ws_act_job_alarm 	where 1=1 and order_ymd = '"+order_ymd+"' and job_id = '"+job_id+"'	"
				//,"delete from ws_act_job_log 	where 1=1 and order_ymd = '"+order_ymd+"' and job_id = '"+job_id+"'	"
				,"delete from ws_act_job_lk 	where 1=1 and order_ymd = '"+order_ymd+"' and job_id = '"+job_id+"'	"
				,"delete from ws_act_job 		where 1=1 and order_ymd = '"+order_ymd+"' and job_id = '"+job_id+"'	"
				
			};
			
			if( ("2".equals(run_cnt) && ("03".equals(job_status)||"04".equals(job_status))) 
					||"99".equals(job_status)){
				for(int i=0;i<sqls.length;i++){
					ps = conn.prepareStatement(sqls[i]);
					ps.executeUpdate();
					ps.close();ps=null;
				}
				bChk = true;
			}
			
			conn.commit();
			
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			
			throw e;
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		return bChk;
	}
	
}
