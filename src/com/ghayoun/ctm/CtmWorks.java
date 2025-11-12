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
import com.ghayoun.ctm.bean.CtmInfoBean;
import com.ghayoun.ctm.bean.CtmJobBean;
import com.ghayoun.ctm.bean.CtmJobCondInBean;
import com.ghayoun.ctm.bean.CtmJobCondOutBean;
import com.ghayoun.ctm.bean.CtmJobOnDoBean;
import com.ghayoun.ctm.bean.CtmJobResQBean;
import com.ghayoun.ctm.bean.CtmJobSetVarBean;
import com.ghayoun.ctm.bean.CtmJobShoutBean;
import com.ghayoun.works.domain.*;
import com.ibatis.sqlmap.client.*;

public class CtmWorks {
	private static final CtmWorks ctmWorks = new CtmWorks();
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private CtmWorks(){
		
	}
	
	public static CtmWorks getInstance(){
		return ctmWorks;
	}
	
	private Connection getConnetion(){
		Connection conn = null;
		try {
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
		}catch(Exception e){
			logger.error("[getConnetion] : ", e);
		}
		return conn;
	}
	
	
	public String toOrderNo(String order_id){
		return Long.valueOf(order_id,36).toString();
	}
	public String toOrderId(String order_no){
		return CommonUtil.lpad(Long.toString(Long.parseLong(order_no), 36),5,"0");
	}
	
	public boolean isCtmWorksLock(String data_center, String newday_time){
		boolean b = false;
		try{
			String newday_date = CommonUtil.getCurDate("YMD")+newday_time+"00";
			
			long cur_date = Long.parseLong(CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS"));
			int lock_min = Integer.parseInt(CommonUtil.isNull(CommonUtil.getMessage("CTM."+data_center+".LOCK_MIN"),"30"));
			int lock_min_s = Integer.parseInt(CommonUtil.isNull(CommonUtil.getMessage("CTM."+data_center+".LOCK_MIN.S"),"10"));
			long lockDate_s = Long.parseLong(CommonUtil.getDateAddSec(newday_date, -(60*lock_min_s)));
			long lockDate_e = Long.parseLong(CommonUtil.getDateAddSec(newday_date, +(60*lock_min)));
			
			if(lockDate_s<cur_date && cur_date<lockDate_e) b = true;
			
		}catch(Exception e){
			logger.error("[isCtmWorksLock]["+data_center+"] : ", e);
		}
		return b;
	}
	

	public Map<String,Set<String>> getJobMain(String data_center, String main_gb){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		Map<String,Set<String>> mJobMain = new HashMap<String,Set<String>>();
		try{
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select   ");
			sql.append("\n 	c_etc_6, c_nm ");
			sql.append("\n from ws_custom_code t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and del_yn = 'N' ");
			sql.append("\n and use_yn = 'Y' ");
			sql.append("\n and c_gb = 'CTM_JOB_MAIN"+main_gb+"' ");
			sql.append("\n and c_etc_4 = 'CTM' ");
			sql.append("\n and c_etc_5 = '"+data_center+"' ");
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			
			mJobMain.put("APPLC", new HashSet<String>());
			mJobMain.put("GROUP", new HashSet<String>());
			mJobMain.put("JOB", new HashSet<String>());
			while(rs.next()){
				String gb = CommonUtil.isNull(rs.getString("c_etc_6"));
				String v = CommonUtil.isNull(rs.getString("c_nm"));
				
				if(!mJobMain.get(gb).contains(v)) mJobMain.get(gb).add(v);
			}
			
		}catch(Exception e){
			logger.error("[getJobMain] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return mJobMain;
	}
	

	public List<String> getJobGrpList(String data_center,String job_work,String order_ymd,String order_ymd_s,String order_ymd_e){
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		List<String> jobGrps = new ArrayList<String>();
		StringBuffer sql = new StringBuffer();
		try{
			conn = this.getConnetion();
				
			sql.setLength(0);
			sql.append("\n select  distinct t1.group_name as job_grp ");
			sql.append("\n from ctm_job_act t1 ");
			sql.append("\n where 1=1 ");
			
			if(job_work!=null && !"".equals(job_work)){
				sql.append( "\n and t1.appl_name = '"+job_work.replaceAll("'", "''")+"' ");
			}
			if(order_ymd!=null && !"".equals(order_ymd)
									&& !(order_ymd_s!=null && !"".equals(order_ymd_s))
									&& !(order_ymd_e!=null && !"".equals(order_ymd_e))
									){
				sql.append( "\n and t1.order_ymd = '"+order_ymd+"' ");
			}
			if(order_ymd_s!=null && !"".equals(order_ymd_s)){
				sql.append( "\n and t1.order_ymd >= '"+order_ymd_s+"' ");
			}
			if(order_ymd_e!=null && !"".equals(order_ymd_e)){
				sql.append( "\n and t1.order_ymd <= '"+order_ymd_e+"' ");
			}
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(),ResultSet.TYPE_FORWARD_ONLY,ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				jobGrps.add(CommonUtil.isNull(rs.getString("job_grp")));
			}
			
		}catch(Exception e){
			logger.error("[getJobGrpList Exception] : " + e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return jobGrps;
	}
	
	
	public Set<String> getCtmJobForecastList(String data_center, String order_ymd){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		Set<String> m = new HashSet<String>();
		try{
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select   ");
			sql.append("\n 	t.job_name ");
			sql.append("\n from ctm_job_forecast t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and data_center = ? ");
			sql.append("\n and order_ymd = ? ");
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			ps.setString(1, data_center);
			ps.setString(2, order_ymd);
			rs = ps.executeQuery();
			while(rs.next()){
				m.add(CommonUtil.isNull(rs.getString("job_name")));
			}
			
		}catch(Exception e){
			logger.error("[getCtmJobForecastList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return m;
	}
	
	public boolean isExistAlarm(String data_center, String order_ymd, String order_id, String log_seq){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		boolean bChk  = false;
		try{
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select   ");
			sql.append("\n 	count(1) as cnt ");
			sql.append("\n from CTM_ACT_JOB_ALARM t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and data_center = ? 	");
			sql.append("\n and order_ymd = ? 	");
			sql.append("\n and order_id = ? 	");
			sql.append("\n and log_seq = ? 		");
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			ps.setString(1, data_center);
			ps.setString(2, order_ymd);
			ps.setString(3, order_id);
			ps.setInt(4, Integer.parseInt(log_seq));
			rs = ps.executeQuery();
			if(rs.next() && rs.getInt("cnt")>0) return true;
			
		}catch(Exception e){
			logger.error("[isExistAlarm] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return bChk;
	}

	public boolean isExistRunInfo(String data_center, String order_ymd, String order_id, String run_cnt){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		boolean bChk  = false;
		try{
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select   ");
			sql.append("\n 	count(1) as cnt ");
			sql.append("\n from CTM_JOB_ACT_RUNINFO t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and data_center = ? 	");
			sql.append("\n and order_ymd = ? 	");
			sql.append("\n and order_id = ? 	");
			sql.append("\n and run_cnt = ? 		");
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int n = 0;
			ps.setString(++n, data_center);
			ps.setString(++n, order_ymd);
			ps.setString(++n, order_id);
			ps.setInt(++n, Integer.parseInt(run_cnt));
			rs = ps.executeQuery();
			if(rs.next() && rs.getInt("cnt")>0) return true;
			
		}catch(Exception e){
			logger.error("[isExistRunInfo] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return bChk;
	}

	public boolean isExistApply(String data_center, String job_name, String ver_seq){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		boolean bChk  = false;
		try{
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select   ");
			sql.append("\n 	count(1) as cnt ");
			sql.append("\n from CTM_JOB_INFO_VER t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and data_center = ? ");
			sql.append("\n and job_name = ? ");
			sql.append("\n and ver_seq = ? ");
			sql.append("\n and apply_date is not null ");
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int n = 0;
			ps.setString(++n, data_center);
			ps.setString(++n, job_name);
			ps.setInt(++n, Integer.parseInt(ver_seq));
			rs = ps.executeQuery();
			if(rs.next() && rs.getInt("cnt")>0) return true;
			
		}catch(Exception e){
			logger.error("[isExistApply] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return bChk;
	}

	public boolean isExistJobInfo(String data_center, String job_name){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		boolean bChk  = false;
		try{
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select   ");
			sql.append("\n 	count(1) as cnt ");
			sql.append("\n from CTM_JOB_INFO t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and data_center = ? ");
			sql.append("\n and job_name = ? ");
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int n = 0;
			ps.setString(++n, data_center);
			ps.setString(++n, job_name);
			rs = ps.executeQuery();
			if(rs.next() && rs.getInt("cnt")>0) return true;
			
		}catch(Exception e){
			logger.error("[isExistJobInfo] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return bChk;
	}

	public CtmJobBean getCtmJobInfoVer(String data_center, String job_name, String ver_seq) throws Exception{
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		CtmJobBean bean = new CtmJobBean();
		try{
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select   ");
			sql.append("\n 	data_center ");
			sql.append("\n 	,job_name ");
			sql.append("\n 	,ver_seq ");
			sql.append("\n 	,doc_cd ");
			sql.append("\n 	,apply_reason ");
			sql.append("\n 	,apply_err ");
			sql.append("\n 	,apply_xml ");
			sql.append("\n from CTM_JOB_INFO_VER t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and data_center = ? 	");
			sql.append("\n and job_name = ? 	");
			sql.append("\n and ver_seq = ? 		");
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int n = 0;
			ps.setString(++n, data_center);
			ps.setString(++n, job_name);
			ps.setInt(++n, Integer.parseInt(ver_seq));
			rs = ps.executeQuery();
			if(rs.next()){
				bean.setData_center(CommonUtil.isNull(rs.getString("data_center")));
				bean.setJob_name(CommonUtil.isNull(rs.getString("job_name")));
				bean.setVer_seq(CommonUtil.isNull(rs.getString("ver_seq")));
				bean.setDoc_cd(CommonUtil.isNull(rs.getString("doc_cd")));
				bean.setApply_reason(CommonUtil.isNull(rs.getString("apply_reason")));
				bean.setApply_err(CommonUtil.isNull(rs.getString("apply_err")));
				bean.setApply_xml(CommonUtil.isNull(rs.getString("apply_xml")));
			}
			
		}catch(Exception e){
			logger.error("[CtmEmDb][getCtmJobInfoVer]["+data_center+"] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return bean;
	}

	public synchronized String prcDocJobDef(String doc_gb, CtmJobBean jobBean){
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		
		String sched_table = "";
		try{
			String data_center = jobBean.getData_center();
			String job_name = jobBean.getJob_name();
			String ver_seq = jobBean.getVer_seq();
			
			if(!this.isExistApply(data_center, job_name, ver_seq)){
				
				Map<String, Object> rMap = CtmExe.getInstance().prcJobDef(doc_gb, jobBean);
				String r_code = CommonUtil.isNull(rMap.get("r_code"));
				
				sched_table = CommonUtil.isNull(rMap.get("sched_table"));
				String apply_reason = CommonUtil.isNull(rMap.get("apply_reason"));
				String apply_xml = CommonUtil.isNull(rMap.get("apply_xml"));
				String apply_err = CommonUtil.isNull(rMap.get("r_msg"));
				
				conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
				conn.setAutoCommit(false);
				if("1".equals(r_code)){
					sql.setLength(0);
					sql.append( "\n update CTM_JOB_INFO_VER set 	");
					sql.append( "\n 	apply_date = current_timestamp 	");
					sql.append( "\n 	,apply_reason = '"+apply_reason.replaceAll("'", "''")+"' 	");
					sql.append( "\n 	,apply_xml = null 	");
					sql.append( "\n 	,apply_err = null 	");
					sql.append( "\n where 1=1 	");
					sql.append( "\n and data_center = '"+data_center+"' 	");
					sql.append( "\n and job_name = '"+job_name.replaceAll("'", "''")+"' 	");
					sql.append( "\n and ver_seq = "+ver_seq+" 	");
					
					ps = conn.prepareStatement(sql.toString());
					ps.executeUpdate();
					ps.close();ps=null;
					
					if(this.isExistJobInfo(data_center, job_name)){
						sql.setLength(0);
						sql.append( "\n update ctm_job_info set ver_seq = "+ver_seq+"	");
						sql.append("\n 		,doc_cd='"+jobBean.getDoc_cd()+"' ");
						sql.append("\n 		,job_nm='"+jobBean.getDescription().replaceAll("'", "''")+"' ");
						sql.append("\n 		,job_desc='"+jobBean.getJob_desc().replaceAll("'", "''")+"' ");
						sql.append("\n 		,err_desc='"+jobBean.getErr_desc().replaceAll("'", "''")+"' ");
						sql.append("\n 		,job_class='"+jobBean.getJob_class()+"' ");
						//sql.append( "\n 	,user_cd='"+jobBean.getUser_cd()+"',sms_yn='"+CommonUtil.isNull(jobBean.getSms_yn(),"N")+"',email_yn='"+CommonUtil.isNull(jobBean.getEmail_yn(),"N")+"',msg_yn='"+CommonUtil.isNull(jobBean.getMsg_yn(),"N")+"' 	");
						//sql.append( "\n 	,user_cd_1='"+jobBean.getUser_cd_1()+"',sms_yn_1='"+CommonUtil.isNull(jobBean.getSms_yn_1(),"N")+"',email_yn_1='"+CommonUtil.isNull(jobBean.getEmail_yn_1(),"N")+"',msg_yn_1='"+CommonUtil.isNull(jobBean.getMsg_yn_1(),"N")+"' 	");
						//sql.append( "\n 	,user_cd_2='"+jobBean.getUser_cd_2()+"',sms_yn_2='"+CommonUtil.isNull(jobBean.getSms_yn_2(),"N")+"',email_yn_2='"+CommonUtil.isNull(jobBean.getEmail_yn_2(),"N")+"',msg_yn_2='"+CommonUtil.isNull(jobBean.getMsg_yn_2(),"N")+"' 	");
						//sql.append( "\n 	,user_cd_3='"+jobBean.getUser_cd_3()+"',sms_yn_3='"+CommonUtil.isNull(jobBean.getSms_yn_3(),"N")+"',email_yn_3='"+CommonUtil.isNull(jobBean.getEmail_yn_3(),"N")+"',msg_yn_3='"+CommonUtil.isNull(jobBean.getMsg_yn_3(),"N")+"' 	");
						sql.append( "\n 	,udt_date=current_timestamp,udt_user_cd='"+jobBean.getDoc_user_cd()+"',udt_user_ip='0.0.0.0' 	");
						sql.append( "\n where 1=1 	");
						sql.append( "\n and data_center = '"+data_center+"' 	");
						sql.append( "\n and job_name = '"+job_name.replaceAll("'", "''")+"' 	");
						
						ps = conn.prepareStatement(sql.toString());
						ps.executeUpdate();
					}else{
						sql.setLength(0);
						sql.append( "\n insert into ctm_job_info(data_center,job_name,ver_seq 	");
						sql.append( "\n ,doc_cd,job_nm,job_desc,err_desc,job_class 	");
						sql.append( "\n ,user_cd,sms_yn,email_yn,msg_yn 	");
						//sql.append( "\n ,user_cd_1,sms_yn_1,email_yn_1,msg_yn_1 	");
						//sql.append( "\n ,user_cd_2,sms_yn_2,email_yn_2,msg_yn_2 	");
						//sql.append( "\n ,user_cd_3,sms_yn_3,email_yn_3,msg_yn_3 	");
						sql.append( "\n ,ins_date,ins_user_cd,ins_user_ip 	");
						sql.append( "\n )values( '"+data_center+"','"+job_name.replaceAll("'", "''")+"',"+ver_seq+" ");
						sql.append( "\n ,'"+jobBean.getDoc_cd()+"','"+jobBean.getDescription().replaceAll("'", "''")+"','"+jobBean.getJob_desc().replaceAll("'", "''")+"','"+jobBean.getErr_desc().replaceAll("'", "''")+"','"+jobBean.getJob_class()+"' 	");
						sql.append( "\n ,'"+jobBean.getUser_cd()+"','"+CommonUtil.isNull(jobBean.getSms_yn(),"N")+"','"+CommonUtil.isNull(jobBean.getEmail_yn(),"N")+"','"+CommonUtil.isNull(jobBean.getMsg_yn(),"N")+"' 	");
						//sql.append( "\n ,'"+jobBean.getUser_cd_1()+"','"+CommonUtil.isNull(jobBean.getSms_yn_1(),"N")+"','"+CommonUtil.isNull(jobBean.getEmail_yn_1(),"N")+"','"+CommonUtil.isNull(jobBean.getMsg_yn_1(),"N")+"' 	");
						//sql.append( "\n ,'"+jobBean.getUser_cd_2()+"','"+CommonUtil.isNull(jobBean.getSms_yn_2(),"N")+"','"+CommonUtil.isNull(jobBean.getEmail_yn_2(),"N")+"','"+CommonUtil.isNull(jobBean.getMsg_yn_2(),"N")+"' 	");
						//sql.append( "\n ,'"+jobBean.getUser_cd_3()+"','"+CommonUtil.isNull(jobBean.getSms_yn_3(),"N")+"','"+CommonUtil.isNull(jobBean.getEmail_yn_3(),"N")+"','"+CommonUtil.isNull(jobBean.getMsg_yn_3(),"N")+"' 	");
						sql.append( "\n ,current_timestamp,'"+jobBean.getDoc_user_cd()+"','0.0.0.0' ) 	");
						
						ps = conn.prepareStatement(sql.toString());
						ps.executeUpdate();
					}
					
				}else{
					sql.setLength(0);
					sql.append( "\n update CTM_JOB_INFO_VER set 	");
					sql.append( "\n 	apply_xml = '"+apply_xml.replaceAll("'", "''")+"' 	");
					sql.append( "\n 	,apply_err = '"+apply_err.replaceAll("'", "''")+"' 	");
					sql.append( "\n where 1=1 	");
					sql.append( "\n and data_center = '"+data_center+"' 	");
					sql.append( "\n and job_name = '"+job_name.replaceAll("'", "''")+"' 	");
					sql.append( "\n and ver_seq = "+ver_seq+" 	");
					
					ps = conn.prepareStatement(sql.toString());
					ps.executeUpdate();
				}
				
				conn.commit();
			}
			
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			
			logger.error("[prcDocJobDef]["+doc_gb+"] : ", e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return sched_table;
	}

	public synchronized void prcDocJob(String doc_gb, CtmJobBean jobBean){
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		
		try{
			String data_center = jobBean.getData_center();
			String order_ymd = jobBean.getOrder_ymd();
			String job_name = jobBean.getJob_name();
			String doc_cd = jobBean.getDoc_cd();
			String doc_user_cd = jobBean.getDoc_user_cd();
			
			String act_flag = jobBean.getAct_flag();
			
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			sql.setLength(0);
			sql.append( "\n update CTM_DOC_JOB set 	");
			sql.append( "\n 	apply_date = current_timestamp 	");
			sql.append( "\n where 1=1 	");
			sql.append( "\n and doc_cd = '"+doc_cd+"' 	");
			sql.append( "\n and job_name = '"+job_name.replaceAll("'", "''")+"' 	");
			
			ps = conn.prepareStatement(sql.toString());
			ps.executeUpdate();
			ps.close();ps=null;
			
			try{
				CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(data_center);
				Map<String, Object> pMap = new HashMap<String, Object>();
				pMap.put("s_data_center", data_center);
				pMap.put("s_order_ymd", order_ymd);
				pMap.put("s_job_id", job_name);
				pMap.put("s_del_yn", "N");
				Map<String,CtmJobBean> mCtmJobs = CtmEmDb.getInstance().getActJobList(pMap, ctmInfo.getAct_net_nm());
				
				if(mCtmJobs.size()==0) throw new Exception("not exist job["+data_center+"]["+order_ymd+"]["+job_name+"]");
				if(mCtmJobs.size()>1) throw new Exception("exist more jobs["+data_center+"]["+order_ymd+"]["+job_name+"]["+mCtmJobs.size()+"]");
				
				CtmJobBean actBean = mCtmJobs.get(CommonUtil.getKeys(mCtmJobs.keySet()).get(0));
				
				if("12".equals(doc_gb)){
					try{
						CtmExe.getInstance().agJobAct(data_center, actBean.getOrder_id(), "HOLD", ""
											,actBean.getOrder_ymd(), actBean.getJob_id(), doc_user_cd);
					}catch(Exception e){}
					try{
						CtmExe.getInstance().agJobAct(data_center, actBean.getOrder_id(), "DELETE", ""
											,actBean.getOrder_ymd(), actBean.getJob_id(), doc_user_cd);
					}catch(Exception e){
						throw e;
					}
				}else if("13".equals(doc_gb)){
					try{
						StringBuffer parms = new StringBuffer();
						pMap.clear();
						pMap.put("s_doc_cd", doc_cd);
						pMap.put("s_job_id", job_name);
						Map<String,CtmJobBean> udtJobs = this.getDocJobUdtList(pMap);
						
						CtmJobBean udtBean = udtJobs.get(CommonUtil.getKeys(udtJobs.keySet()).get(0));
						
						List<CtmJobCondInBean> udtCondInList = this.getDocJobUdtCondInList(pMap);
						List<CtmJobSetVarBean> udtSetVarList = this.getDocJobUdtSetVarList(pMap);
						
						if(!"".equals(udtBean.getMemname())) parms.append(" -FILE_NAME " + "\"" + CommonUtil.toHtmlDec(udtBean.getMemname()) + "\" ");
						if(!"".equals(udtBean.getMem_lib())) parms.append(" -FILE_PATH " + "\"" + CommonUtil.toHtmlDec(udtBean.getMem_lib()) + "\" ");
						if(!"".equals(udtBean.getCmd_line())) parms.append(" -CMDLINE " + "\"" + CommonUtil.toHtmlDec(udtBean.getCmd_line()) + "\" ");
						if(!"".equals(udtBean.getOwner())) parms.append(" -RUN_AS " + "\"" + CommonUtil.toHtmlDec(udtBean.getOwner()) + "\" ");
						if(!"".equals(udtBean.getFrom_time())) parms.append(" -TIMEFROM " + "\"" + CommonUtil.toHtmlDec(udtBean.getFrom_time()) + "\" ");
						if(!"".equals(udtBean.getTo_time())) parms.append(" -TIMEUNTIL " + "\"" + CommonUtil.toHtmlDec(udtBean.getTo_time()) + "\" ");
						
						for(int i=0;i<udtCondInList.size();i++){
							parms.append(" -INCOND " + "\"" + udtCondInList.get(i).getCond_name() + "\" \"" + udtCondInList.get(i).getOdate() + "\" \"" + ( ("O".equals(udtCondInList.get(i).getAnd_or()))?"OR":"AND" ) + "\" ");
						}
						for(int i=0;i<udtSetVarList.size();i++){
							parms.append(" -VARIABLE " + "\"" +  CommonUtil.toHtmlDec(udtSetVarList.get(i).getVar_name()) + "\" \"" +  CommonUtil.toHtmlDec(udtSetVarList.get(i).getVar_value()) + "\" ");
						}
						
						CtmExe.getInstance().agJobAct(data_center, actBean.getOrder_id(), "UDT", parms.toString()
														,actBean.getOrder_ymd(), actBean.getJob_id(), doc_user_cd);
					}catch(Exception e){
						throw e;
					}
				}else if("21".equals(doc_gb)){
					Map<String, Object> m = new HashMap<String, Object>();
					m.put("s_data_center", data_center);
					m.put("s_order_ymd", order_ymd);
					m.put("s_order_ids", actBean.getOrder_id());
					
					Map rMap = CtmExe.getInstance().prcJobActs(m,act_flag,doc_user_cd);
					String r_code = CommonUtil.isNull(rMap.get("r_code"));
					if(!"1".equals(r_code)) throw new Exception(CommonUtil.isNull(rMap.get("r_msg")));
				}
				
			}catch(Exception e){
				sql.setLength(0);
				sql.append( "\n update CTM_DOC_JOB set 	");
				sql.append( "\n 	apply_err = '"+e.getMessage().replaceAll("'", "''")+"' 	");
				sql.append( "\n where 1=1 	");
				sql.append( "\n and doc_cd = '"+doc_cd+"' 	");
				sql.append( "\n and job_name = '"+job_name.replaceAll("'", "''")+"' 	");
				
				ps = conn.prepareStatement(sql.toString());
				ps.executeUpdate();
			}
			
		}catch(Exception e){
			logger.error("[prcDocJob]["+doc_gb+"] : ", e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}

	private List<CtmInfoBean> toSvrGrpCntList(Map<String, Object> paramMap
														, Map<String,Long> mNodeCnt
														, Map<String,Long> mNodeCnt_w
														, Map<String,Long> mNodeCnt_r
														, Map<String,Long> mNodeCnt_e
														, Map<String,Long> mNodeCnt_s
														, Map<String,Long> mNodeCnt_time_s
														, Map<String,Long> mNodeCnt_time_e
														){
		String s_svr_cg = CommonUtil.isNull(paramMap.get("s_svr_cg"));
		String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
		String s_svr_grp_s = CommonUtil.isNull(paramMap.get("s_svr_grp_s"));
		
		List<CommonBean> nodeList = CommonUtil.getCustomCodeAndList("CTM_CMD_NODE"
										,new String[]{"s_use_yn","s_c_etc_5","s_svr_cg","s_svr_grp_s"}
										,new String[]{"Y",s_data_center,s_svr_cg,s_svr_grp_s}
									);
		Map<String,Long> m = new LinkedHashMap<String,Long>();
		Map<String,Long> m_t = new LinkedHashMap<String,Long>();
		Map<String,Long> m_w = new LinkedHashMap<String,Long>();
		Map<String,Long> m_r = new LinkedHashMap<String,Long>();
		Map<String,Long> m_e = new LinkedHashMap<String,Long>();
		Map<String,Long> m_s = new LinkedHashMap<String,Long>();
		Map<String,Long> m_time_s = new LinkedHashMap<String,Long>();
		Map<String,Long> m_time_e = new LinkedHashMap<String,Long>();
		for(int i=0;i<nodeList.size();i++){
			String svr_grp_s = "";
			if("WORK".equals(s_svr_cg)) svr_grp_s = nodeList.get(i).getC_etc_6();
			else if("OS".equals(s_svr_cg)) svr_grp_s = nodeList.get(i).getC_etc_4();
			
			String node_id = CommonUtil.isNull(nodeList.get(i).getC_cd());
			if(mNodeCnt==null){
				if(!m.containsKey(svr_grp_s)){
					m.put(svr_grp_s, (long)0);
					m_t.put(svr_grp_s, (long)0);
				}
				m.put(svr_grp_s, m.get(svr_grp_s)+1);
				
			}else{
				if(mNodeCnt.containsKey(node_id)){
					if(!m.containsKey(svr_grp_s)){
						m.put(svr_grp_s, (long)0);
						
						m_t.put(svr_grp_s, (long)0);
						m_w.put(svr_grp_s, (long)0);
						m_r.put(svr_grp_s, (long)0);
						m_e.put(svr_grp_s, (long)0);
						m_s.put(svr_grp_s, (long)0);
						m_time_s.put(svr_grp_s, (long)0);
						m_time_e.put(svr_grp_s, (long)0);
					}
					m.put(svr_grp_s, m.get(svr_grp_s)+1);
					
					m_t.put(svr_grp_s, m_t.get(svr_grp_s)+mNodeCnt.get(node_id));
					if(mNodeCnt_w!=null ) m_w.put(svr_grp_s, m_w.get(svr_grp_s)+mNodeCnt_w.get(node_id));
					if(mNodeCnt_r!=null ) m_r.put(svr_grp_s, m_r.get(svr_grp_s)+mNodeCnt_r.get(node_id));
					if(mNodeCnt_e!=null ) m_e.put(svr_grp_s, m_e.get(svr_grp_s)+mNodeCnt_e.get(node_id));
					if(mNodeCnt_s!=null ) m_s.put(svr_grp_s, m_s.get(svr_grp_s)+mNodeCnt_s.get(node_id));
					
					if( mNodeCnt_time_s !=null  ){
						if( mNodeCnt_time_s.get(node_id)>0 ){
							if( m_time_s.get(svr_grp_s)==0 || m_time_s.get(svr_grp_s)>mNodeCnt_time_s.get(node_id) ){
								m_time_s.put(svr_grp_s,mNodeCnt_time_s.get(node_id) );
							}
						}
					}
					if( mNodeCnt_time_e !=null  ){
						if( mNodeCnt_time_e.get(node_id)>0 && m_time_e.get(svr_grp_s)<mNodeCnt_time_e.get(node_id) ){
							m_time_e.put(svr_grp_s,mNodeCnt_time_e.get(node_id) );
						}
					}
				}
			}
		}
		
		List<CtmInfoBean> beanList = new ArrayList<CtmInfoBean>();
		
		List<String> keys = CommonUtil.getKeys(m.keySet());
		
		for(int i=0;i<keys.size();i++){
			CtmInfoBean bean = new CtmInfoBean();
			
			bean.setSvr_grp(s_data_center);
			bean.setSvr_grp_s(keys.get(i));
			bean.setCnt_svr(m.get(keys.get(i))+"");
			
			if(m_t.containsKey(keys.get(i))) bean.setCnt_total(m_t.get(keys.get(i))+"");
			if(m_w.containsKey(keys.get(i))) bean.setCnt_wait(m_w.get(keys.get(i))+"");
			if(m_r.containsKey(keys.get(i))) bean.setCnt_running(m_r.get(keys.get(i))+"");
			if(m_e.containsKey(keys.get(i))) bean.setCnt_error(m_e.get(keys.get(i))+"");
			if(m_s.containsKey(keys.get(i))) bean.setCnt_success(m_s.get(keys.get(i))+"");
			
			if(m_time_s.containsKey(keys.get(i))) bean.setStart_date(m_time_s.get(keys.get(i))+"");
			if(m_time_e.containsKey(keys.get(i))) bean.setEnd_date(m_time_e.get(keys.get(i))+"");
			
			beanList.add(bean);
		}
		
		return beanList;
	}


	private List<CtmInfoBean> toSvrCntList(Map<String, Object> paramMap, Map<String,Long> mNodeCnt){
		String s_svr_cg = CommonUtil.isNull(paramMap.get("s_svr_cg"));
		String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
		String s_svr_grp_s = CommonUtil.isNull(paramMap.get("s_svr_grp_s"));
		
		List<CtmInfoBean> beanList = new ArrayList<CtmInfoBean>();
		
		List<CommonBean> nodeList = CommonUtil.getCustomCodeAndList("CTM_CMD_NODE"
										,new String[]{"s_use_yn","s_c_etc_5","s_svr_cg","s_svr_grp_s"}
										,new String[]{"Y",s_data_center,s_svr_cg,s_svr_grp_s}
									);
		Map<String,Integer> m = new HashMap<String,Integer>();
		for(int i=0;i<nodeList.size();i++){
			String node_id = CommonUtil.isNull(nodeList.get(i).getC_cd());
			
			if(mNodeCnt.containsKey(node_id)){
				CtmInfoBean bean = new CtmInfoBean();
				
				bean.setSvr_grp(nodeList.get(i).getC_etc_5());
				if("WORK".equals(s_svr_cg)) bean.setSvr_grp_s(nodeList.get(i).getC_etc_6());
				else if("OS".equals(s_svr_cg)) bean.setSvr_grp_s(nodeList.get(i).getC_etc_4());
				
				bean.setCmd_node(node_id);
				bean.setCmd_node_nm(nodeList.get(i).getC_nm());
				bean.setCmd_node_user_nm(nodeList.get(i).getC_user_nm());
				
				bean.setCnt_total(mNodeCnt.get(bean.getCmd_node())+"");
				
				beanList.add(bean);
			}
		}
		
		return beanList;
	}
	
	private Map<String,Map<String,Long>> getActNodeJobCnt(String gb,Map<String, Object> paramMap) {
		
		Map<String,Map<String,Long>> mNodeCnt =  new HashMap<String,Map<String,Long>>();
		mNodeCnt.put("total", new HashMap<String,Long>());
		mNodeCnt.put("wait", new HashMap<String,Long>());
		mNodeCnt.put("run", new HashMap<String,Long>());
		mNodeCnt.put("err", new HashMap<String,Long>());
		mNodeCnt.put("succ", new HashMap<String,Long>());
		mNodeCnt.put("start_time", new HashMap<String,Long>());
		mNodeCnt.put("end_time", new HashMap<String,Long>());
		List<CtmJobBean> actList = this.getActJobList(paramMap);
		for(int i=0;i<actList.size();i++){
			CtmJobBean bean = actList.get(i);
			String key = "";
			if("NODE".equals(gb)){
				key = bean.getNode_id();
			}else if("NODE_GRP".equals(gb)){
				if( "".equals(bean.getGroup_name()) ) continue;
				key = bean.getNode_id()+"|"+bean.getGroup_name();
			}else if("APPL_NODE_GRP".equals(gb)){
				if( "".equals(bean.getAppl_name()) || "".equals(bean.getGroup_name()) ) continue;
				key = bean.getAppl_name()+"|"+bean.getNode_id()+"|"+bean.getGroup_name();
			}else if("APPL_GRP_NODE".equals(gb)){
				if( "".equals(bean.getAppl_name()) || "".equals(bean.getGroup_name()) ) continue;
				key = bean.getAppl_name()+"|"+bean.getGroup_name()+"|"+bean.getNode_id();
			}else{
				break;
			}
			
			if(!mNodeCnt.get("total").containsKey(key)) mNodeCnt.get("total").put(key, (long)0);
			if(!mNodeCnt.get("wait").containsKey(key)) mNodeCnt.get("wait").put(key, (long)0);
			if(!mNodeCnt.get("run").containsKey(key)) mNodeCnt.get("run").put(key, (long)0);
			if(!mNodeCnt.get("err").containsKey(key)) mNodeCnt.get("err").put(key, (long)0);
			if(!mNodeCnt.get("succ").containsKey(key)) mNodeCnt.get("succ").put(key, (long)0);
			
			if(!mNodeCnt.get("start_time").containsKey(key)) mNodeCnt.get("start_time").put(key, (long)0);
			if(!mNodeCnt.get("end_time").containsKey(key)) mNodeCnt.get("end_time").put(key, (long)0);
			
			if(bean.getStatus().startsWith("Wait")){
				mNodeCnt.get("wait").put(key,mNodeCnt.get("wait").get(key)+1);
			}else if("Executing".equals(bean.getStatus())){
				mNodeCnt.get("run").put(key,mNodeCnt.get("run").get(key)+1);
			}else if("Ended Not OK".equals(bean.getStatus())){
				mNodeCnt.get("err").put(key,mNodeCnt.get("err").get(key)+1);
			}else if("Ended OK".equals(bean.getStatus())){
				mNodeCnt.get("succ").put(key,mNodeCnt.get("succ").get(key)+1);
			}else{
				continue;
			}
			
			if( "Ended Not OK".equals(bean.getStatus()) || "Ended OK".equals(bean.getStatus()) ){
				if( bean.getStart_time().length()==14 ){
					if( mNodeCnt.get("start_time").get(key)==0 || mNodeCnt.get("start_time").get(key)>Long.parseLong(bean.getStart_time())){
						mNodeCnt.get("start_time").put( key,Long.parseLong(bean.getStart_time()) );
					}
				}
				if( bean.getEnd_time().length()==14 && mNodeCnt.get("end_time").get(key)<Long.parseLong(bean.getEnd_time()) ){
					mNodeCnt.get("end_time").put( key,Long.parseLong(bean.getEnd_time()) );
				}
			}
			
			mNodeCnt.get("total").put(key,mNodeCnt.get("total").get(key)+1);
		}
		logger.debug(mNodeCnt.get("total")+"");
		
		return mNodeCnt;
	}
	private List<CtmInfoBean> getActGroupbyCntList(String gb, String v_gb, Map<String,CtmInfoBean> m){
		List<CtmInfoBean> beanList = new ArrayList<CtmInfoBean>();
		
		List<String> keys = CommonUtil.getKeys(m.keySet());
		Collections.sort(keys);
		
		int cnt_total = 0;
		int cnt_w = 0;
		int cnt_r = 0;
		int cnt_e = 0;
		int cnt_s = 0;
		
		long start_date = 0;
		long end_date = 0;
		for(int i=0;i<keys.size();i++){
			String k = keys.get(i);
			CtmInfoBean bean = new CtmInfoBean();
			
			bean.setSvr_grp(m.get(k).getSvr_grp());
			bean.setSvr_grp_s(m.get(k).getSvr_grp_s());
			
			bean.setAppl_name(m.get(k).getAppl_name());
			bean.setGroup_name(m.get(k).getGroup_name());
			
			bean.setCmd_node(m.get(k).getCmd_node());
			bean.setCmd_node_nm(m.get(k).getCmd_node_nm());
			bean.setCmd_node_user_nm(m.get(k).getCmd_node_user_nm());
			
			bean.setCnt_total(m.get(k).getCnt_total());
			bean.setCnt_wait(m.get(k).getCnt_wait());
			bean.setCnt_running(m.get(k).getCnt_running());
			bean.setCnt_error(m.get(k).getCnt_error());
			bean.setCnt_success(m.get(k).getCnt_success());
			
			bean.setStart_date(m.get(k).getStart_date());
			bean.setEnd_date(m.get(k).getEnd_date());
			
			cnt_total += Integer.parseInt(bean.getCnt_total());
			cnt_w += Integer.parseInt(bean.getCnt_wait());
			cnt_r += Integer.parseInt(bean.getCnt_running());
			cnt_e += Integer.parseInt(bean.getCnt_error());
			cnt_s += Integer.parseInt(bean.getCnt_success());
			
			if(!"0".equals(bean.getStart_date()) ){
				if(start_date==0 || start_date>Long.parseLong(bean.getStart_date())){
					start_date = Long.parseLong(bean.getStart_date());
				}
			}
			if (!"0".equals(bean.getEnd_date()) && end_date<Long.parseLong(bean.getEnd_date()) ){
				end_date = Long.parseLong(bean.getEnd_date());
			}
			
			if("0".equals(bean.getStart_date())) bean.setStart_date("");
			if("0".equals(bean.getEnd_date())) bean.setEnd_date("");
			if(!"0".equals(bean.getCnt_wait())||!"0".equals(bean.getCnt_running())) bean.setEnd_date("");
			
			beanList.add(bean);
			
		}
		
		if("TOTAL".equals(v_gb) && beanList.size()>0){
			CtmInfoBean bean = new CtmInfoBean();
			
			bean.setCnt_total(cnt_total+"");
			bean.setCnt_wait(cnt_w+"");
			bean.setCnt_running(cnt_r+"");
			bean.setCnt_error(cnt_e+"");
			bean.setCnt_success(cnt_s+"");
			
			if(start_date>0) bean.setStart_date(start_date+"");
			if(end_date>0) bean.setEnd_date(end_date+"");
			if(!"0".equals(bean.getCnt_wait())||!"0".equals(bean.getCnt_running())) bean.setEnd_date("");
			
			beanList.add(bean);
		}
		
		return beanList;
	}
	
	public List<CtmInfoBean> getSvrGrpCntList(String gb, Map<String, Object> paramMap){
		Map<String,Long> m = null;
		if("ACT".equals(gb)){
			m = this.getActNodeJobCnt("NODE",paramMap).get("total");
		}else if("DEF".equals(gb)){
			m = CtmEmDb.getInstance().getDefNodeJobCnt(paramMap);
		}
		
		return this.toSvrGrpCntList(paramMap, m, null, null, null, null, null, null);
	}

	public List<CtmInfoBean> getDefSvrGrpCntList(Map<String, Object> paramMap){
		String v_gb = CommonUtil.isNull(paramMap.get("v_gb"));
		
		List<CtmInfoBean> ctmList = this.toSvrGrpCntList(paramMap, CtmEmDb.getInstance().getDefNodeJobCnt(paramMap), null, null, null, null, null, null);
		List<CtmInfoBean> raList = this.toSvrGrpCntList(paramMap, this.getNodeJobInsCnt(paramMap), null, null, null, null, null, null);
		
		Map<String,CtmInfoBean> m = new LinkedHashMap<String,CtmInfoBean>();
		for(int i=0;i<ctmList.size();i++){
			String svr_grp_s = ctmList.get(i).getSvr_grp_s();
			if(!m.containsKey(svr_grp_s)) m.put(svr_grp_s, new CtmInfoBean());
			
			m.get(svr_grp_s).setSvr_grp(ctmList.get(i).getSvr_grp());
			m.get(svr_grp_s).setSvr_grp_s(ctmList.get(i).getSvr_grp_s());
			m.get(svr_grp_s).setCnt_total(ctmList.get(i).getCnt_total());
			
			m.get(svr_grp_s).setCnt_approval_y(ctmList.get(i).getCnt_total());
			m.get(svr_grp_s).setCnt_approval_n("0");
		}
		
		for(int i=0;i<raList.size();i++){
			String svr_grp_s = raList.get(i).getSvr_grp_s();
			if(m.containsKey(svr_grp_s)){
				m.get(svr_grp_s).setCnt_total( (Integer.parseInt(m.get(svr_grp_s).getCnt_total())+Integer.parseInt(raList.get(i).getCnt_total()))+"" );
				m.get(svr_grp_s).setCnt_approval_n( raList.get(i).getCnt_total() );
			}else{
				m.put(svr_grp_s, new CtmInfoBean());
				
				m.get(svr_grp_s).setSvr_grp(raList.get(i).getSvr_grp());
				m.get(svr_grp_s).setSvr_grp_s(raList.get(i).getSvr_grp_s());
				
				m.get(svr_grp_s).setCnt_total( raList.get(i).getCnt_total() );
				m.get(svr_grp_s).setCnt_approval_y("0");
				m.get(svr_grp_s).setCnt_approval_n(raList.get(i).getCnt_total());
			}
		}
		
		List<CtmInfoBean> beanList = new ArrayList<CtmInfoBean>();
		
		List<String> keys = CommonUtil.getKeys(m.keySet());
		
		int cnt_total = 0;
		int cnt_approval_y = 0;
		int cnt_approval_n = 0;
		for(int i=0;i<keys.size();i++){
			String k = keys.get(i);
			CtmInfoBean bean = new CtmInfoBean();
			
			bean.setSvr_grp(m.get(k).getSvr_grp());
			bean.setSvr_grp_s(m.get(k).getSvr_grp_s());
			
			bean.setCnt_total(m.get(k).getCnt_total());
			bean.setCnt_approval_y(m.get(k).getCnt_approval_y());
			bean.setCnt_approval_n(m.get(k).getCnt_approval_n());
			
			beanList.add(bean);
			
			cnt_total += Integer.parseInt(bean.getCnt_total());
			cnt_approval_y += Integer.parseInt(bean.getCnt_approval_y());
			cnt_approval_n += Integer.parseInt(bean.getCnt_approval_n());
		}
		
		if("TOTAL".equals(v_gb) && beanList.size()>0){
			CtmInfoBean bean = new CtmInfoBean();
			
			bean.setCnt_total(cnt_total+"");
			bean.setCnt_approval_y(cnt_approval_y+"");
			bean.setCnt_approval_n(cnt_approval_n+"");
			
			beanList.add(bean);
		}
		
		return beanList;
	}
	
	public List<CtmInfoBean> getDefJobNodeCntList(Map<String, Object> paramMap){
		String v_gb = CommonUtil.isNull(paramMap.get("v_gb"));
		
		List<CtmInfoBean> ctmList = this.toSvrCntList(paramMap, CtmEmDb.getInstance().getDefNodeJobCnt(paramMap));
		List<CtmInfoBean> raList = this.toSvrCntList(paramMap, this.getNodeJobInsCnt(paramMap));
		
		Map<String,CtmInfoBean> m = new LinkedHashMap<String,CtmInfoBean>();
		for(int i=0;i<ctmList.size();i++){
			String cmd_node = ctmList.get(i).getCmd_node();
			if(!m.containsKey(cmd_node)) m.put(cmd_node, new CtmInfoBean());
			
			m.get(cmd_node).setSvr_grp(ctmList.get(i).getSvr_grp());
			m.get(cmd_node).setSvr_grp_s(ctmList.get(i).getSvr_grp_s());
			
			m.get(cmd_node).setCmd_node(ctmList.get(i).getCmd_node());
			m.get(cmd_node).setCmd_node_nm(ctmList.get(i).getCmd_node_nm());
			m.get(cmd_node).setCmd_node_user_nm(ctmList.get(i).getCmd_node_user_nm());
			
			m.get(cmd_node).setCnt_total(ctmList.get(i).getCnt_total());
			
			m.get(cmd_node).setCnt_approval_y(ctmList.get(i).getCnt_total());
			m.get(cmd_node).setCnt_approval_n("0");
		}
		
		for(int i=0;i<raList.size();i++){
			String cmd_node = raList.get(i).getCmd_node();
			if(m.containsKey(cmd_node)){
				m.get(cmd_node).setCnt_total( (Integer.parseInt(m.get(cmd_node).getCnt_total())+Integer.parseInt(raList.get(i).getCnt_total()))+"" );
				m.get(cmd_node).setCnt_approval_n( raList.get(i).getCnt_total() );
			}else{
				m.put(cmd_node, new CtmInfoBean());
				
				m.get(cmd_node).setSvr_grp(raList.get(i).getSvr_grp());
				m.get(cmd_node).setSvr_grp_s(raList.get(i).getSvr_grp_s());
				
				m.get(cmd_node).setCmd_node(raList.get(i).getCmd_node());
				m.get(cmd_node).setCmd_node_nm(raList.get(i).getCmd_node_nm());
				m.get(cmd_node).setCmd_node_user_nm(raList.get(i).getCmd_node_user_nm());
				
				m.get(cmd_node).setCnt_total( raList.get(i).getCnt_total() );
				m.get(cmd_node).setCnt_approval_y("0");
				m.get(cmd_node).setCnt_approval_n(raList.get(i).getCnt_total());
			}
		}
		
		List<CtmInfoBean> beanList = new ArrayList<CtmInfoBean>();
		
		List<String> keys = CommonUtil.getKeys(m.keySet());
		
		int cnt_total = 0;
		int cnt_approval_y = 0;
		int cnt_approval_n = 0;
		for(int i=0;i<keys.size();i++){
			String k = keys.get(i);
			CtmInfoBean bean = new CtmInfoBean();
			
			bean.setSvr_grp(m.get(k).getSvr_grp());
			bean.setSvr_grp_s(m.get(k).getSvr_grp_s());
			
			bean.setCmd_node(m.get(k).getCmd_node());
			bean.setCmd_node_nm(m.get(k).getCmd_node_nm());
			bean.setCmd_node_user_nm(m.get(k).getCmd_node_user_nm());
			
			bean.setCnt_total(m.get(k).getCnt_total());
			bean.setCnt_approval_y(m.get(k).getCnt_approval_y());
			bean.setCnt_approval_n(m.get(k).getCnt_approval_n());
			
			beanList.add(bean);
			
			cnt_total += Integer.parseInt(bean.getCnt_total());
			cnt_approval_y += Integer.parseInt(bean.getCnt_approval_y());
			cnt_approval_n += Integer.parseInt(bean.getCnt_approval_n());
		}
		
		if("TOTAL".equals(v_gb) && beanList.size()>0){
			CtmInfoBean bean = new CtmInfoBean();
			
			bean.setCnt_total(cnt_total+"");
			bean.setCnt_approval_y(cnt_approval_y+"");
			bean.setCnt_approval_n(cnt_approval_n+"");
			
			beanList.add(bean);
		}
		
		return beanList;
	}

	public List<CtmInfoBean> getActSvrGrpCntList(Map<String, Object> paramMap){
		String v_gb = CommonUtil.isNull(paramMap.get("v_gb"));
		
		String g_by = "NODE";
		
		Map<String,Map<String,Long>> mNodeCnt = this.getActNodeJobCnt(g_by,paramMap);
		
		List<CtmInfoBean> ctmList = this.toSvrGrpCntList(paramMap
													, mNodeCnt.get("total")
													, mNodeCnt.get("wait")
													, mNodeCnt.get("run")
													, mNodeCnt.get("err")
													, mNodeCnt.get("succ")
													, mNodeCnt.get("start_time")
													, mNodeCnt.get("end_time")
													);
		
		Map<String,CtmInfoBean> m = new LinkedHashMap<String,CtmInfoBean>();
		for(int i=0;i<ctmList.size();i++){
			String svr_grp_s = ctmList.get(i).getSvr_grp_s();
			if(!m.containsKey(svr_grp_s)) m.put(svr_grp_s, new CtmInfoBean());
			
			m.get(svr_grp_s).setSvr_grp(ctmList.get(i).getSvr_grp());
			m.get(svr_grp_s).setSvr_grp_s(ctmList.get(i).getSvr_grp_s());
			
			m.get(svr_grp_s).setCnt_total(ctmList.get(i).getCnt_total());
			m.get(svr_grp_s).setCnt_wait(ctmList.get(i).getCnt_wait());
			m.get(svr_grp_s).setCnt_running(ctmList.get(i).getCnt_running());
			m.get(svr_grp_s).setCnt_error(ctmList.get(i).getCnt_error());
			m.get(svr_grp_s).setCnt_success(ctmList.get(i).getCnt_success());
			
			m.get(svr_grp_s).setStart_date(ctmList.get(i).getStart_date());
			m.get(svr_grp_s).setEnd_date(ctmList.get(i).getEnd_date());
		}
		
		return this.getActGroupbyCntList(g_by, v_gb, m);
	}

	public List<CtmInfoBean> getActJobNodeCntList(Map<String, Object> paramMap){
		String v_gb = CommonUtil.isNull(paramMap.get("v_gb"));
		
		String g_by = "NODE";
		
		Map<String,Map<String,Long>> mNodeCnt = this.getActNodeJobCnt(g_by,paramMap);
		
		List<CtmInfoBean> ctmList = this.toSvrCntList(paramMap, mNodeCnt.get("total"));
		
		Map<String,CtmInfoBean> m = new LinkedHashMap<String,CtmInfoBean>();
		for(int i=0;i<ctmList.size();i++){
			String cmd_node = ctmList.get(i).getCmd_node();
			if(!m.containsKey(cmd_node)) m.put(cmd_node, new CtmInfoBean());
			
			m.get(cmd_node).setSvr_grp(ctmList.get(i).getSvr_grp());
			m.get(cmd_node).setSvr_grp_s(ctmList.get(i).getSvr_grp_s());
			
			m.get(cmd_node).setCmd_node(ctmList.get(i).getCmd_node());
			m.get(cmd_node).setCmd_node_nm(ctmList.get(i).getCmd_node_nm());
			m.get(cmd_node).setCmd_node_user_nm(ctmList.get(i).getCmd_node_user_nm());
			
			m.get(cmd_node).setCnt_total(mNodeCnt.get("total").get(cmd_node)+"");
			m.get(cmd_node).setCnt_wait(mNodeCnt.get("wait").get(cmd_node)+"");
			m.get(cmd_node).setCnt_running(mNodeCnt.get("run").get(cmd_node)+"");
			m.get(cmd_node).setCnt_error(mNodeCnt.get("err").get(cmd_node)+"");
			m.get(cmd_node).setCnt_success(mNodeCnt.get("succ").get(cmd_node)+"");
			
			m.get(cmd_node).setStart_date(mNodeCnt.get("start_time").get(cmd_node)+"");
			m.get(cmd_node).setEnd_date(mNodeCnt.get("end_time").get(cmd_node)+"");
		}
		
		return this.getActGroupbyCntList(g_by, v_gb, m);
	}

	public List<CtmInfoBean> getActJobNodeGrpCntList(Map<String, Object> paramMap){
		String v_gb = CommonUtil.isNull(paramMap.get("v_gb"));
		
		String g_by = "NODE_GRP";
		
		Map<String,Map<String,Long>> mNodeCnt = this.getActNodeJobCnt("NODE_GRP",paramMap);
		
		Map<String,Long> mNodeCnt_t = new HashMap<String,Long>();
		Map<String,List<String>> mNodeGrp = new HashMap<String,List<String>>();
		List<String> nodegrps = CommonUtil.getKeys(mNodeCnt.get("total").keySet());
		for(int i=0;i<nodegrps.size();i++){
			String nodegrp[] = nodegrps.get(i).split("[|]");
			String node = nodegrp[0];
			String grp = nodegrp[1];
			if(!mNodeGrp.containsKey(node)){
				mNodeGrp.put(node, new ArrayList<String>());
				mNodeCnt_t.put(node, (long)0);
			}
			if(!mNodeGrp.get(node).contains(grp)) mNodeGrp.get(node).add(grp);
			mNodeCnt_t.put(node,mNodeCnt_t.get(node)+mNodeCnt.get("total").get(nodegrps.get(i)));
		}
		
		List<CtmInfoBean> ctmList = this.toSvrCntList(paramMap, mNodeCnt_t);
		
		Map<String,CtmInfoBean> m = new LinkedHashMap<String,CtmInfoBean>();
		for(int i=0;i<ctmList.size();i++){
			String cmd_node = ctmList.get(i).getCmd_node();
			
			List<String> grps = mNodeGrp.get(cmd_node);
			for(int n=0;n<grps.size();n++){
				String key = cmd_node+"|"+grps.get(n);
				
				if(!m.containsKey(key)) m.put(key, new CtmInfoBean());
				
				m.get(key).setGroup_name(grps.get(n));
				
				m.get(key).setCmd_node(ctmList.get(i).getCmd_node());
				m.get(key).setCmd_node_nm(ctmList.get(i).getCmd_node_nm());
				m.get(key).setCmd_node_user_nm(ctmList.get(i).getCmd_node_user_nm());
				
				m.get(key).setCnt_total(mNodeCnt.get("total").get(key)+"");
				m.get(key).setCnt_wait(mNodeCnt.get("wait").get(key)+"");
				m.get(key).setCnt_running(mNodeCnt.get("run").get(key)+"");
				m.get(key).setCnt_error(mNodeCnt.get("err").get(key)+"");
				m.get(key).setCnt_success(mNodeCnt.get("succ").get(key)+"");
				
				m.get(key).setStart_date(mNodeCnt.get("start_time").get(key)+"");
				m.get(key).setEnd_date(mNodeCnt.get("end_time").get(key)+"");
			}
		}
		
		return this.getActGroupbyCntList(g_by, v_gb, m);
	}

	public List<CtmInfoBean> getActSvrGrpNodeGrpCntList(Map<String, Object> paramMap){
		String v_gb = CommonUtil.isNull(paramMap.get("v_gb"));
		
		String g_by = CommonUtil.isNull(paramMap.get("g_by"));
		if("NODE".equals(g_by)) g_by = "APPL_GRP_NODE";
		else g_by = "APPL_NODE_GRP";
		
		Map<String,Map<String,Long>> mNodeCnt = this.getActNodeJobCnt(g_by,paramMap);
		
		Map<String,Long> mNodeCnt_t = new HashMap<String,Long>();
		Map<String,List<String>> mNodeKeys = new HashMap<String,List<String>>();
		List<String> grps = CommonUtil.getKeys(mNodeCnt.get("total").keySet());
		for(int i=0;i<grps.size();i++){
			String key = grps.get(i);
			String aKey[] = key.split("[|]");
			
			String appl = aKey[0];
			String node = aKey[1];
			String grp = aKey[2];
			if("APPL_GRP_NODE".equals(g_by)){
				grp = aKey[1];
				node = aKey[2];
			}
			
			if(!mNodeKeys.containsKey(node)){
				mNodeKeys.put(node, new ArrayList<String>());
				mNodeCnt_t.put(node, (long)0);
			}
			if(!mNodeKeys.get(node).contains(key)) mNodeKeys.get(node).add(key);
			mNodeCnt_t.put(node,mNodeCnt_t.get(node)+mNodeCnt.get("total").get(key));
		}
		
		List<CtmInfoBean> ctmList = this.toSvrCntList(paramMap, mNodeCnt_t);
		
		Map<String,CtmInfoBean> m = new LinkedHashMap<String,CtmInfoBean>();
		for(int i=0;i<ctmList.size();i++){
			String cmd_node = ctmList.get(i).getCmd_node();
			
			List<String> keys = mNodeKeys.get(cmd_node);
			for(int n=0;n<keys.size();n++){
				String key = keys.get(n);
				
				String aKey[] = key.split("[|]");
				String appl = aKey[0];
				
				String node = aKey[1];
				String grp = aKey[2];
				if("APPL_GRP_NODE".equals(g_by)){
					grp = aKey[1];
					node = aKey[2];
				}
				
				if(!m.containsKey(key)) m.put(key, new CtmInfoBean());
				
				m.get(key).setAppl_name(appl);
				
				m.get(key).setCmd_node(ctmList.get(i).getCmd_node());
				m.get(key).setCmd_node_nm(ctmList.get(i).getCmd_node_nm());
				m.get(key).setCmd_node_user_nm(ctmList.get(i).getCmd_node_user_nm());
				
				m.get(key).setGroup_name(grp);
				
				m.get(key).setCnt_total(mNodeCnt.get("total").get(key)+"");
				m.get(key).setCnt_wait(mNodeCnt.get("wait").get(key)+"");
				m.get(key).setCnt_running(mNodeCnt.get("run").get(key)+"");
				m.get(key).setCnt_error(mNodeCnt.get("err").get(key)+"");
				m.get(key).setCnt_success(mNodeCnt.get("succ").get(key)+"");
				
				m.get(key).setStart_date(mNodeCnt.get("start_time").get(key)+"");
				m.get(key).setEnd_date(mNodeCnt.get("end_time").get(key)+"");
			}
		}
		
		return this.getActGroupbyCntList(g_by, v_gb, m);
	}

	public Map<String,Long> getNodeJobInsCnt(Map<String, Object> paramMap) {
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
		String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
		String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
		
		Map<String,Long> m = new HashMap<String,Long>();
		try{
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select node_id, count(1) as cnt from (  ");
			sql.append("\n select distinct  ");
			sql.append("\n 	t1.node_id ");
			sql.append("\n 	,t.job_name ");
			sql.append("\n from ctm_job_info_ver t ");
			sql.append("\n 				left outer join ws_doc d on d.del_yn='N' and t.doc_cd = d.doc_cd ");
			sql.append("\n  				left outer join ctm_job_def t1 on t.data_center=t1.data_center and t.job_name=t1.job_name and t.ver_seq=t1.ver_seq ");
			sql.append("\n where 1=1 ");
			sql.append("\n and t.apply_date is null ");
			sql.append("\n and ( d.doc_cd is null or (d.doc_cd is not null and d.doc_gb='01' and d.doc_state<>'04') ) ");
			sql.append("\n and t.data_center = '"+s_data_center+"' ");
			if(!"".equals(s_job_work)) sql.append("\n and t1.appl_name = '"+s_job_work.replaceAll("'", "''")+"' ");
			if(!"".equals(s_job_grp)) sql.append("\n and t1.group_name = '"+s_job_grp.replaceAll("'", "''")+"' ");
			sql.append("\n ) t where 1=1 ");
			sql.append("\n group by node_id ");
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				m.put(CommonUtil.isNull(rs.getString("node_id")), (long)rs.getInt("cnt"));
			}
			
		}catch(Exception e){
			logger.error("[getNodeJobInsCnt]["+s_data_center+"] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return m;
	}

	public Set<String> getCtmJobInfoNameList(String data_center){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		Set<String> m = new HashSet<String>();
		try{
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select distinct ");
			sql.append("\n 	t.job_name ");
			sql.append("\n from ctm_job_info t ");
			sql.append("\n where 1=1 ");
			sql.append("\n and data_center = '"+data_center+"' ");
			
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				m.add(CommonUtil.isNull(rs.getString("job_name")));
			}
			
		}catch(Exception e){
			logger.error("[getCtmJobInfoNameList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return m;
	}
	
	public Map<String,CtmJobBean> getCtmJobInfo(Map<String, Object> paramMap, String apply_gb){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		Map<String,CtmJobBean> m = new HashMap<String,CtmJobBean>();
		try{
			
			String s_approval_yn = CommonUtil.isNull(paramMap.get("s_approval_yn"));
			
			String s_apply_ymd_m = CommonUtil.isNull(paramMap.get("s_apply_ymd_m"));
			
			String s_doc_cd = CommonUtil.isNull(paramMap.get("s_doc_cd"));
			String s_doc_gb = CommonUtil.isNull(paramMap.get("s_doc_gb"));
			String s_doc_state = CommonUtil.isNull(paramMap.get("s_doc_state"));
			
			String s_ver_seq = CommonUtil.isNull(paramMap.get("s_ver_seq"));
			
			String s_job_id_seqs = CommonUtil.isNull(paramMap.get("s_job_id_seqs"));
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
			if(s_job_class.startsWith("M")) s_job_class = "";
			String s_user_nm = CommonUtil.isNull(paramMap.get("s_user_nm"));
			String s_user_cd = CommonUtil.isNull(paramMap.get("s_user_cd"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	t.data_center ");
			sql.append("\n 	,t.job_name ");
			sql.append("\n 	,t.ver_seq ");
			sql.append("\n 	,t.job_desc ");
			sql.append("\n 	,t.err_desc ");
			sql.append("\n 	,t.job_class ");
			
			sql.append("\n 	,t.job_name||t.ver_seq as job_id_seq  ");
			
			if("CTM".equals(apply_gb)){
			sql.append("\n 	,t.job_nm ");
			sql.append("\n 	,to_char(t.order_date,'yyyymmddhh24mi') as order_date ");
			sql.append("\n 	,t.avg_sec ");
			}
			
			sql.append("\n 	,u.user_cd as user_cd ");
			sql.append("\n 	,u.user_nm as user_nm ");
			sql.append("\n 	,u.dept_nm as dept_nm ");
			sql.append("\n 	,u.duty_nm as duty_nm ");
			sql.append("\n 	,(case when t.sms_yn='Y' then 'Y' else null end) as sms_yn ");
			sql.append("\n 	,(case when t.email_yn='Y' then 'Y' else null end) as email_yn ");
			sql.append("\n 	,(case when t.msg_yn='Y' then 'Y' else null end) as msg_yn ");
			
			sql.append("\n 	,u1.user_cd as user_cd_1 ");
			sql.append("\n 	,u1.user_nm as user_nm_1 ");
			sql.append("\n 	,u1.dept_nm as dept_nm_1 ");
			sql.append("\n 	,u1.duty_nm as duty_nm_1 ");
			sql.append("\n 	,(case when t.sms_yn_1='Y' then 'Y' else null end) as sms_yn_1 ");
			sql.append("\n 	,(case when t.email_yn_1='Y' then 'Y' else null end) as email_yn_1 ");
			sql.append("\n 	,(case when t.msg_yn_1='Y' then 'Y' else null end) as msg_yn_1 ");
			
			sql.append("\n 	,u2.user_cd as user_cd_2 ");
			sql.append("\n 	,u2.user_nm as user_nm_2 ");
			sql.append("\n 	,u2.dept_nm as dept_nm_2 ");
			sql.append("\n 	,u2.duty_nm as duty_nm_2 ");
			sql.append("\n 	,(case when t.sms_yn_2='Y' then 'Y' else null end) as sms_yn_2 ");
			sql.append("\n 	,(case when t.email_yn_2='Y' then 'Y' else null end) as email_yn_2 ");
			sql.append("\n 	,(case when t.msg_yn_2='Y' then 'Y' else null end) as msg_yn_2 ");
			
			sql.append("\n 	,u3.user_cd as user_cd_3 ");
			sql.append("\n 	,u3.user_nm as user_nm_3 ");
			sql.append("\n 	,u3.dept_nm as dept_nm_3 ");
			sql.append("\n 	,u3.duty_nm as duty_nm_3 ");
			sql.append("\n 	,(case when t.sms_yn_3='Y' then 'Y' else null end) as sms_yn_3 ");
			sql.append("\n 	,(case when t.email_yn_3='Y' then 'Y' else null end) as email_yn_3 ");
			sql.append("\n 	,(case when t.msg_yn_3='Y' then 'Y' else null end) as msg_yn_3 ");
			
			if("CTM".equals(apply_gb)){
			sql.append("\n from CTM_JOB_INFO t ");
			}else{
			sql.append("\n 	,to_char(t.apply_date,'yyyymmdd') as apply_ymd ");
			sql.append("\n 	,to_char(t.apply_date,'yyyymmddhh24miss') as apply_date ");
			sql.append("\n 	,t.apply_reason ");
			sql.append("\n 	,(case when t.apply_date is null and t.apply_err is not null then 'Y' else 'N' end) apply_err_yn ");
				
			sql.append("\n 	,d.doc_cd ");
			sql.append("\n 	,d.doc_state ");
			sql.append("\n 	,(case when d.doc_cd is null then '01' else d.doc_gb end) as doc_gb ");
			sql.append("\n 	,to_char(d.report_date,'yyyymmddhh24mi') as report_date ");
			sql.append("\n 	,(case when d.doc_cd is null then u.user_cd else d.user_cd end) as doc_user_cd ");
			sql.append("\n 	,(case when d.doc_cd is null then u.user_nm else getUserNm(d.user_cd) end) as doc_user_nm ");
			sql.append("\n 	,(case when d.doc_cd is null then u.dept_nm else d.dept_nm end) as doc_dept_nm ");
			sql.append("\n 	,(case when d.doc_cd is null then u.duty_nm else d.duty_nm end) as doc_duty_nm ");
			sql.append("\n from CTM_JOB_INFO_VER t ");	
			sql.append("\n 				left outer join ws_doc d on d.del_yn='N' and t.doc_cd = d.doc_cd ");
			}
			sql.append("\n 				left outer join wsv_user u on u.user_cd = t.user_cd ");
			sql.append("\n 				left outer join wsv_user u1 on u1.user_cd = t.user_cd_1 ");
			sql.append("\n 				left outer join wsv_user u2 on u2.user_cd = t.user_cd_2 ");
			sql.append("\n 				left outer join wsv_user u3 on u3.user_cd = t.user_cd_3 ");
			
			sql.append("\n where 1=1 ");
				
			sql.append("\n and t.data_center = '"+s_data_center+"' ");
			if(!"".equals(s_ver_seq)) sql.append("\n and t.ver_seq = "+s_ver_seq+" ");
			
			if(!"".equals(s_job_id)) sql.append("\n and t.job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and t.job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and t.job_name in ( "+sTmp+" )");
			}
			
			if( "NEW".equals(apply_gb) ){
				sql.append("\n and t.apply_date is null ");
				sql.append("\n and ( d.doc_cd is null or (d.doc_cd is not null and d.doc_gb='01' and d.doc_state<>'04') ) ");
			}else if( "DOC_EMPTY".equals(apply_gb) ){
				sql.append("\n and t.apply_date is null ");
				sql.append("\n and ( d.doc_cd is null or (d.doc_cd is not null and d.doc_gb='01' and d.doc_state='00') ) ");
			}else if( "AY".equals(apply_gb) ){
				sql.append("\n and t.apply_date is not null ");
			}else if( "AN".equals(apply_gb) ){
				sql.append("\n and t.apply_date is null ");
				sql.append("\n and ( d.doc_cd is null or (d.doc_cd is not null and d.doc_state<>'04') ) ");
			}else if( "AN_04".equals(apply_gb) ){
				sql.append("\n and t.apply_date is null ");
				sql.append("\n and d.doc_cd is not null and d.doc_state='04' ");
			}
			
			if("Y".equals(s_approval_yn)){
				sql.append("\n and d.doc_cd is not null and d.doc_state = '02' ");
			}else if("N".equals(s_approval_yn)){
				sql.append("\n and not(d.doc_cd is not null and d.doc_state = '02')  ");
			}
			
			if(!"".equals(s_doc_cd)) sql.append("\n and d.doc_cd is not null and d.doc_cd = '"+s_doc_cd+"' ");
			if(!"".equals(s_doc_state)) sql.append("\n and d.doc_cd is not null and d.doc_state = '"+s_doc_state+"' ");
			
			sql.append("\n ) t where 1=1 ");
			if(!"".equals(s_doc_gb)) sql.append("\n and doc_gb = '"+s_doc_gb+"' ");
			
			if(!"".equals(s_job_id_seqs)){
				String[] aTmp = s_job_id_seqs.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="'"+aTmp[i]+"'";
				}
				sql.append("\n and job_id_seq in ( "+sTmp+" )");
			}
			
			if( "AY".equals(apply_gb) && !"".equals(s_apply_ymd_m) ){
				sql.append("\n and apply_ymd is not null and apply_ymd >= '"+s_apply_ymd_m+"' ");
			}
			
			if(!"".equals(s_job_class)) sql.append("\n and job_class = ? ");
			if(!"".equals(s_user_nm)) sql.append("\n and ( user_nm like ''||?||'%' or user_nm_1 like ''||?||'%' or user_nm_2 like ''||?||'%' or user_nm_3 like ''||?||'%' )");
			if(!"".equals(s_user_cd)) sql.append("\n and ( user_cd = ? or user_cd_1 = ? or user_cd_2 = ? or user_cd_3 = ? "+((!"CTM".equals(apply_gb))?" or doc_user_cd = ? ":"")+" )");
			
			logger.debug(sql.toString().toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_job_id)) 	ps.setString(++ps_n, s_job_id);
			if(!"".equals(sl_job_id)) 	ps.setString(++ps_n, sl_job_id);
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					ps.setString(++ps_n, aTmp[i].trim());
				}
			}
			if(!"".equals(s_job_class)) 	ps.setString(++ps_n, s_job_class);
			if(!"".equals(s_user_nm)){
				ps.setString(++ps_n, s_user_nm);
				ps.setString(++ps_n, s_user_nm);
				ps.setString(++ps_n, s_user_nm);
				ps.setString(++ps_n, s_user_nm);
			}
			if(!"".equals(s_user_cd)){
				ps.setString(++ps_n, s_user_cd);
				ps.setString(++ps_n, s_user_cd);
				ps.setString(++ps_n, s_user_cd);
				ps.setString(++ps_n, s_user_cd);
				if(!"CTM".equals(apply_gb)) ps.setString(++ps_n, s_user_cd);
			}
			
			rs = ps.executeQuery();
			while(rs.next()){
				CtmJobBean bean = new CtmJobBean();
				
				String key = CommonUtil.isNull(rs.getString("data_center"))+"_"+CommonUtil.isNull(rs.getString("job_name"));
				
				if(!"CTM".equals(apply_gb)) key+="_"+CommonUtil.isNull(rs.getString("ver_seq"));
				
				bean.setData_center(CommonUtil.isNull(rs.getString("data_center")));
				bean.setJob_name(CommonUtil.isNull(rs.getString("job_name")));
				bean.setJob_id(bean.getJob_name());
				
				bean.setVer_seq(CommonUtil.isNull(rs.getString("ver_seq")));
				bean.setJob_desc(CommonUtil.isNull(rs.getString("job_desc")));
				bean.setErr_desc(CommonUtil.isNull(rs.getString("err_desc")));
				bean.setJob_class(CommonUtil.isNull(rs.getString("job_class")));
				
				if("CTM".equals(apply_gb)){
				bean.setJob_nm(CommonUtil.isNull(rs.getString("job_nm")));
				bean.setOrder_date(CommonUtil.isNull(rs.getString("order_date")));
				bean.setAvg_sec(CommonUtil.isNull(rs.getString("avg_sec")));
				}
				
				bean.setUser_cd(CommonUtil.isNull(rs.getString("user_cd")));
				bean.setUser_nm(CommonUtil.isNull(rs.getString("user_nm")));
				bean.setDept_nm(CommonUtil.isNull(rs.getString("dept_nm")));
				bean.setDuty_nm(CommonUtil.isNull(rs.getString("duty_nm")));
				bean.setSms_yn(CommonUtil.isNull(rs.getString("sms_yn")));
				bean.setEmail_yn(CommonUtil.isNull(rs.getString("email_yn")));
				bean.setMsg_yn(CommonUtil.isNull(rs.getString("msg_yn")));
				
				bean.setUser_cd_1(CommonUtil.isNull(rs.getString("user_cd_1")));
				bean.setUser_nm_1(CommonUtil.isNull(rs.getString("user_nm_1")));
				bean.setDept_nm_1(CommonUtil.isNull(rs.getString("dept_nm_1")));
				bean.setDuty_nm_1(CommonUtil.isNull(rs.getString("duty_nm_1")));
				bean.setSms_yn_1(CommonUtil.isNull(rs.getString("sms_yn_1")));
				bean.setEmail_yn_1(CommonUtil.isNull(rs.getString("email_yn_1")));
				bean.setMsg_yn_1(CommonUtil.isNull(rs.getString("msg_yn_1")));
				
				bean.setUser_cd_2(CommonUtil.isNull(rs.getString("user_cd_2")));
				bean.setUser_nm_2(CommonUtil.isNull(rs.getString("user_nm_2")));
				bean.setDept_nm_2(CommonUtil.isNull(rs.getString("dept_nm_2")));
				bean.setDuty_nm_2(CommonUtil.isNull(rs.getString("duty_nm_2")));
				bean.setSms_yn_2(CommonUtil.isNull(rs.getString("sms_yn_2")));
				bean.setEmail_yn_2(CommonUtil.isNull(rs.getString("email_yn_2")));
				bean.setMsg_yn_2(CommonUtil.isNull(rs.getString("msg_yn_2")));
				
				bean.setUser_cd_3(CommonUtil.isNull(rs.getString("user_cd_3")));
				bean.setUser_nm_3(CommonUtil.isNull(rs.getString("user_nm_3")));
				bean.setDept_nm_3(CommonUtil.isNull(rs.getString("dept_nm_3")));
				bean.setDuty_nm_3(CommonUtil.isNull(rs.getString("duty_nm_3")));
				bean.setSms_yn_3(CommonUtil.isNull(rs.getString("sms_yn_3")));
				bean.setEmail_yn_3(CommonUtil.isNull(rs.getString("email_yn_3")));
				bean.setMsg_yn_3(CommonUtil.isNull(rs.getString("msg_yn_3")));
				
				if(!"CTM".equals(apply_gb)){
					bean.setApply_date(CommonUtil.isNull(rs.getString("apply_date")));
					bean.setApply_reason(CommonUtil.isNull(rs.getString("apply_reason")));
					bean.setApply_err_yn(CommonUtil.isNull(rs.getString("apply_err_yn")));
					bean.setDoc_cd(CommonUtil.isNull(rs.getString("doc_cd")));
					bean.setDoc_gb(CommonUtil.isNull(rs.getString("doc_gb")));
					bean.setDoc_state(CommonUtil.isNull(rs.getString("doc_state")));
					
					bean.setReport_date(CommonUtil.isNull(rs.getString("report_date")));
					bean.setDoc_user_cd(CommonUtil.isNull(rs.getString("doc_user_cd")));
					bean.setDoc_user_nm(CommonUtil.isNull(rs.getString("doc_user_nm")));
					bean.setDoc_dept_nm(CommonUtil.isNull(rs.getString("doc_dept_nm")));
					bean.setDoc_duty_nm(CommonUtil.isNull(rs.getString("doc_duty_nm")));
				}
				
				
				m.put(key, bean);
			}
			
		}catch(Exception e){
			logger.error("[getCtmJobInfo] : ", e);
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
			String s_doc_cd = CommonUtil.isNull(paramMap.get("s_doc_cd"));
			String s_doc_gb = CommonUtil.isNull(paramMap.get("s_doc_gb"));
			String s_doc_state = CommonUtil.isNull(paramMap.get("s_doc_state"));
			
			String s_approval_yn = CommonUtil.isNull(paramMap.get("s_approval_yn"));
			
			String s_apply_ymd_m = CommonUtil.isNull(paramMap.get("s_apply_ymd_m"));
			
			String apply_gb = CommonUtil.isNull(paramMap.get("apply_gb"));
			String s_ver_seq = CommonUtil.isNull(paramMap.get("s_ver_seq"));
			String s_job_id_seqs = CommonUtil.isNull(paramMap.get("s_job_id_seqs"));
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
			String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
			String s_sched_table = CommonUtil.isNull(paramMap.get("s_sched_table"));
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
			
			String s_job_conds = CommonUtil.isNull(paramMap.get("s_job_conds"));
			
			String s_job_conds_in = CommonUtil.isNull(paramMap.get("s_job_conds_in"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	t.data_center ");
			sql.append("\n 	,t.job_name ");
			sql.append("\n 	,t.ver_seq ");
			
			sql.append("\n 	,t.job_name||t.ver_seq as job_id_seq  ");
			
			sql.append("\n 	,t1.sched_table ");
			sql.append("\n 	,t1.appl_name ");
			sql.append("\n 	,t1.group_name ");
			sql.append("\n 	,t1.description ");
			
			sql.append("\n 	,t1.appl_type ");
			sql.append("\n 	,t1.appl_form ");
			sql.append("\n 	,t1.task_type ");
			sql.append("\n 	,t1.memname ");
			sql.append("\n 	,t1.mem_lib ");
			sql.append("\n 	,t1.cmd_line ");
			sql.append("\n 	,t1.author ");
			sql.append("\n 	,t1.owner ");
			sql.append("\n 	,t1.priority ");
			sql.append("\n 	,t1.critical ");
			sql.append("\n 	,t1.confirm_flag ");
			sql.append("\n 	,t1.cyclic ");
			sql.append("\n 	,t1.cyclic_type ");
			sql.append("\n 	,t1.cyclic_ind ");
			sql.append("\n 	,t1.cyclic_tolerance ");
			sql.append("\n 	,t1.cyclic_interval ");
			sql.append("\n 	,t1.cyclic_interval_sequence ");
			sql.append("\n 	,t1.cyclic_specific_times ");
			sql.append("\n 	,t1.cyclic_max_rerun ");
			sql.append("\n 	,t1.node_id ");
			sql.append("\n 	,t1.days_and_or ");
			sql.append("\n 	,t1.days_cal ");
			sql.append("\n 	,t1.weeks_cal ");
			sql.append("\n 	,t1.day_str ");
			sql.append("\n 	,t1.w_day_str ");
			sql.append("\n 	,t1.max_wait ");
			sql.append("\n 	,t1.from_time ");
			sql.append("\n 	,t1.to_time ");
			sql.append("\n 	,t1.month_1 ");
			sql.append("\n 	,t1.month_2 ");
			sql.append("\n 	,t1.month_3 ");
			sql.append("\n 	,t1.month_4 ");
			sql.append("\n 	,t1.month_5 ");
			sql.append("\n 	,t1.month_6 ");
			sql.append("\n 	,t1.month_7 ");
			sql.append("\n 	,t1.month_8 ");
			sql.append("\n 	,t1.month_9 ");
			sql.append("\n 	,t1.month_10 ");
			sql.append("\n 	,t1.month_11 ");
			sql.append("\n 	,t1.month_12 ");
			sql.append("\n 	,t1.dates_str ");
			sql.append("\n 	,t1.active_from ");
			sql.append("\n 	,t1.active_till ");
			
			sql.append("\n 	,to_char(t.ins_date,'yyyymmddhh24mi') as ins_date ");
			sql.append("\n 	,to_char(t.udt_date,'yyyymmddhh24mi') as udt_date ");
			
			sql.append("\n 	,nvl(t2.in_job_cnt,0) as in_job_cnt ");
			
			sql.append("\n 	,(case when st.crs_time='9999' then null else st.crs_time end) as crs_time ");
			sql.append("\n 	,(case when st.cri_time='9999' then null else st.cri_time end) as cri_time ");
			sql.append("\n 	,(case when st.max_time_min='9999' then null else cast(st.max_time_min as numeric) end) as max_time_min ");
			
			if(!"".equals(s_job_conds)){
				sql.append("\n 	,c_o.cond_name ");
			}else if(!"".equals(s_job_conds_in)){
				sql.append("\n 	,c_i.cond_name ");
			}
			
			sql.append("\n 	,to_char(t.apply_date,'yyyymmdd') as apply_ymd ");
			sql.append("\n 	,to_char(t.apply_date,'yyyymmddhh24miss') as apply_date ");
			sql.append("\n 	,(case when d.doc_cd is null then '01' else d.doc_gb end) as doc_gb ");
			sql.append("\n 	,d.doc_cd ");
			sql.append("\n from ctm_job_info_ver t ");
			sql.append("\n 				left outer join ws_doc d on d.del_yn='N' and t.doc_cd = d.doc_cd ");
			sql.append("\n  				left outer join ctm_job_def t1 on t.data_center=t1.data_center and t.job_name=t1.job_name and t.ver_seq=t1.ver_seq ");
			sql.append("\n  				left outer join (select	data_center, job_name, ver_seq, count(1) as in_job_cnt from ctm_job_def_cond_i group by data_center,job_name,ver_seq) t2 on t.data_center=t2.data_center and t.job_name=t2.job_name and t.ver_seq=t2.ver_seq ");
			
			sql.append("\n  				left outer join ( select data_center, job_name, ver_seq ");
			sql.append("\n  										,min(case when when_cond='LATESUB' then shout_time else '9999' end) as crs_time ");
			sql.append("\n  										,min(case when when_cond='LATETIME' then shout_time else '9999' end) as cri_time ");
			sql.append("\n  										,min(case when when_cond='EXECTIME' then substr(shout_time,2) else '9999' end) as max_time_min ");
			sql.append("\n  									from ctm_job_def_shout  ");
			sql.append("\n  									group by data_center,job_name,ver_seq ) st on t.data_center=st.data_center and t.job_name=st.job_name and t.ver_seq=st.ver_seq ");
			
			
			if(!"".equals(s_job_conds)){
				sql.append("\n  				left outer join ctm_job_def_cond_o c_o on t.data_center=c_o.data_center and t.job_name=c_o.job_name and t.ver_seq=c_o.ver_seq ");
			}else if(!"".equals(s_job_conds_in)){
				sql.append("\n  				left outer join ctm_job_def_cond_i c_i on t.data_center=c_i.data_center and t.job_name=c_i.job_name and t.ver_seq=c_i.ver_seq ");
			}
			
			sql.append("\n where 1=1 ");
			
			if(!"".equals(s_ver_seq)) sql.append("\n and t.ver_seq = "+s_ver_seq+" ");
			sql.append("\n and t.data_center = '"+s_data_center+"' ");
			
			if(!"".equals(s_job_conds)){
				String[] aTmp = s_job_conds.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="'"+aTmp[i].trim()+"'";
				}
				sql.append("\n and c_o.cond_name in ( "+sTmp+" )");
			}else if(!"".equals(s_job_conds_in)){
				String[] aTmp = s_job_conds_in.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="'"+aTmp[i].trim()+"'";
				}
				sql.append("\n and c_i.cond_name in ( "+sTmp+" )");
			}
			
			if("N".equals(s_confirm_yn)) sql.append("\n and t1.confirm_flag = '0' ");
			if("Y".equals(s_confirm_yn)) sql.append("\n and t1.confirm_flag = '1' ");
			if("N".equals(s_cyclic_yn)) sql.append("\n and t1.cyclic = '0' ");
			if("Y".equals(s_cyclic_yn)) sql.append("\n and t1.cyclic = '1' ");
			if("N".equals(s_critical_yn)) sql.append("\n and t1.critical = '0' ");
			if("Y".equals(s_critical_yn)) sql.append("\n and t1.critical = '1' ");
			if("N".equals(s_cal_yn)) sql.append("\n and not(t1.days_cal is not null and length(t1.days_cal)>0 and t1.days_cal<>' ' and t1.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ) ");
			if("Y".equals(s_cal_yn)) sql.append("\n and t1.days_cal is not null and length(t1.days_cal)>0 and t1.days_cal<>' ' and t1.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ");
			
			if(!"".equals(s_cmd_node)) sql.append("\n and t1.node_id = ? ");
			if(!"".equals(sl_cmd_node)) sql.append("\n and t1.node_id like ''||?||'%' ");
			if(!"".equals(s_sched_table)) sql.append("\n and t1.sched_table = ? ");
			if(!"".equals(s_job_work)) sql.append("\n and t1.appl_name = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t1.group_name = ? ");
			if(!"".equals(s_job_id)) sql.append("\n and t1.job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and t1.job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and t1.job_name in ( "+sTmp+" )");
			}
			
			if( "NEW".equals(apply_gb) ){
				sql.append("\n and t.apply_date is null ");
				sql.append("\n and ( d.doc_cd is null or (d.doc_cd is not null and d.doc_gb='01' and d.doc_state<>'04') ) ");
			}else if( "DOC_EMPTY".equals(apply_gb) ){
				sql.append("\n and t.apply_date is null ");
				sql.append("\n and ( d.doc_cd is null or (d.doc_cd is not null and d.doc_gb='01' and d.doc_state='00') ) ");
			}else if( "AY".equals(apply_gb) ){
				sql.append("\n and t.apply_date is not null ");
			}else if( "AN".equals(apply_gb) ){
				sql.append("\n and t.apply_date is null ");
				sql.append("\n and ( d.doc_cd is null or (d.doc_cd is not null and d.doc_state<>'04') ) ");
			}else if( "AN_04".equals(apply_gb) ){
				sql.append("\n and t.apply_date is null ");
				sql.append("\n and d.doc_cd is not null and d.doc_state='04' ");
			}
			
			if("Y".equals(s_approval_yn)){
				sql.append("\n and d.doc_cd is not null and d.doc_state = '02' ");
			}else if("N".equals(s_approval_yn)){
				sql.append("\n and not(d.doc_cd is not null and d.doc_state = '02')  ");
			}
			
			if(!"".equals(s_doc_cd)) sql.append("\n and d.doc_cd is not null and d.doc_cd = '"+s_doc_cd+"' ");
			if(!"".equals(s_doc_state)) sql.append("\n and d.doc_cd is not null and d.doc_state = '"+s_doc_state+"' ");
			
			sql.append("\n ) t where 1=1 ");
			if(!"".equals(s_doc_gb)) sql.append("\n and doc_gb = '"+s_doc_gb+"' ");
			
			if(!"".equals(s_job_id_seqs)){
				String[] aTmp = s_job_id_seqs.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="'"+aTmp[i]+"'";
				}
				sql.append("\n and job_id_seq in ( "+sTmp+" )");
			}
			
			if( "AY".equals(apply_gb) && !"".equals(s_apply_ymd_m) ){
				sql.append("\n and apply_ymd is not null and apply_ymd >= '"+s_apply_ymd_m+"' ");
				
				sql.append("\n order by apply_date desc, appl_name, group_name, job_name ");
			}else if( apply_gb.startsWith("AN") ){
				sql.append("\n order by doc_cd desc, appl_name, group_name, job_name ");
			}else{
				sql.append("\n order by appl_name, group_name, job_name ");
			}
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_cmd_node)) 	ps.setString(++ps_n, s_cmd_node);
			if(!"".equals(sl_cmd_node)) ps.setString(++ps_n, sl_cmd_node);
			if(!"".equals(s_sched_table)) 	ps.setString(++ps_n, s_sched_table);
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
			
			Map<String,CommonBean> mWorkInfo= CommonUtil.toMapCustomCodeList(CommonUtil.getCustomCodeList("CTM_JOB_WORK"));
			Map<String,CtmJobBean> mJobInfo = CtmWorks.getInstance().getCtmJobInfo(paramMap,apply_gb);
			
			Map<String,Set<String>> mJobMain = null;
			if( s_job_class.startsWith("M") ){
				mJobMain = CtmWorks.getInstance().getJobMain(s_data_center,s_job_class.replaceAll("M", ""));
			}
			
			while(rs.next()){
				CtmJobBean bean = new CtmJobBean();
				
				bean.setKey_info(CommonUtil.isNull(rs.getString("data_center"))+"_"+CommonUtil.isNull(rs.getString("job_name"))+"_"+CommonUtil.isNull(rs.getString("ver_seq")));
				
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
				
				bean.setIn_job_cnt(CommonUtil.isNull(rs.getString("in_job_cnt")));
				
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
					
					bean.setApply_date(_bean.getApply_date());
					bean.setApply_reason(_bean.getApply_reason());
					bean.setApply_err_yn(_bean.getApply_err_yn());
					bean.setDoc_cd(_bean.getDoc_cd());
					bean.setDoc_gb(_bean.getDoc_gb());
					bean.setDoc_state(_bean.getDoc_state());
					
					bean.setReport_date(_bean.getReport_date());
					bean.setDoc_user_cd(_bean.getDoc_user_cd());
					bean.setDoc_user_nm(_bean.getDoc_user_nm());
					bean.setDoc_dept_nm(_bean.getDoc_dept_nm());
					bean.setDoc_duty_nm(_bean.getDoc_duty_nm());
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
				
				
				beanList.add(bean);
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
					bean.setKey_info(inBean.getKey());
					
					bean.setIn_opt(inBean.getAnd_or());
					bean.setIn_order(inBean.getIsn_());
					bean.setIn_ret(inBean.getCond_name());
					
					bean.setIn_key_info(outBean.getKey());
					
					beanList.add(bean);
				}
			/*}else{
				CtmJobBean bean = new CtmJobBean();
				bean.setKey_info(inBean.getKey());
				
				bean.setIn_opt(inBean.getAnd_or());
				bean.setIn_order(inBean.getIsn_());
				bean.setIn_ret(inBean.getCond_name());
				
				bean.setIn_key_info("");
				
				beanList.add(bean);*/
			}
		}
		
		return beanList;
	}
	

	public List<CtmJobBean> getActJobLkList(Map<String, Object> paramMap){
		List<CtmJobBean> beanList = new ArrayList<CtmJobBean>();
		
		List<CtmJobCondOutBean> outList = this.getActJobCondOutList(paramMap);
		List<CtmJobCondInBean> inList = this.getActJobCondInList(paramMap);
		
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
			String apply_gb = CommonUtil.isNull(paramMap.get("apply_gb"));
			String s_ver_seq = CommonUtil.isNull(paramMap.get("s_ver_seq"));
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
			String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
			String s_sched_table = CommonUtil.isNull(paramMap.get("s_sched_table"));
			String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
			String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
			String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
			String s_critical_yn = CommonUtil.isNull(paramMap.get("s_critical_yn"));
			String s_cal_yn = CommonUtil.isNull(paramMap.get("s_cal_yn"));
			
			
			//info
			String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	t.data_center ");
			sql.append("\n 	,t.job_name ");
			sql.append("\n 	,t.ver_seq ");
			sql.append("\n 	,t1.appl_name,t1.group_name ");
			
			sql.append("\n 	,t2.cond_name ");
			sql.append("\n 	,t2.odate ");
			sql.append("\n 	,t2.sign ");
			sql.append("\n 	,t2.isn_ ");
			sql.append("\n from ctm_job_info_ver t ");
			sql.append("\n 				left outer join ws_doc d on d.del_yn='N' and t.doc_cd = d.doc_cd ");
			sql.append("\n  				left outer join ctm_job_def t1 on t.data_center=t1.data_center and t.job_name=t1.job_name and t.ver_seq=t1.ver_seq ");
			sql.append("\n  				left outer join CTM_JOB_DEF_COND_O t2 on t.data_center=t2.data_center and t.job_name=t2.job_name and t.ver_seq=t2.ver_seq ");
			sql.append("\n where 1=1 ");
			
			if(!"".equals(s_ver_seq)) sql.append("\n and t.ver_seq = "+s_ver_seq+" ");
			sql.append("\n and t2.job_name is not null ");
			sql.append("\n and t.data_center = '"+s_data_center+"' ");
			
			if("N".equals(s_confirm_yn)) sql.append("\n and t1.confirm_flag = '0' ");
			if("Y".equals(s_confirm_yn)) sql.append("\n and t1.confirm_flag = '1' ");
			if("N".equals(s_cyclic_yn)) sql.append("\n and t1.cyclic = '0' ");
			if("Y".equals(s_cyclic_yn)) sql.append("\n and t1.cyclic = '1' ");
			if("N".equals(s_critical_yn)) sql.append("\n and t1.critical = '0' ");
			if("Y".equals(s_critical_yn)) sql.append("\n and t1.critical = '1' ");
			if("N".equals(s_cal_yn)) sql.append("\n and not(t1.days_cal is not null and length(t1.days_cal)>0 and t1.days_cal<>' ' and t1.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ) ");
			if("Y".equals(s_cal_yn)) sql.append("\n and t1.days_cal is not null and length(t1.days_cal)>0 and t1.days_cal<>' ' and t1.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ");
			
			if(!"".equals(s_cmd_node)) sql.append("\n and t1.node_id = ? ");
			if(!"".equals(sl_cmd_node)) sql.append("\n and t1.node_id like ''||?||'%' ");
			if(!"".equals(s_sched_table)) sql.append("\n and t1.sched_table = ? ");
			if(!"".equals(s_job_work)) sql.append("\n and t1.appl_name = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t1.group_name = ? ");
			if(!"".equals(s_job_id)) sql.append("\n and t1.job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and t1.job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and t1.job_name in ( "+sTmp+" )");
			}
			
			if( "NEW".equals(apply_gb) ){
				sql.append("\n and t.apply_date is null ");
				sql.append("\n and ( d.doc_cd is null or (d.doc_cd is not null and d.doc_gb='01' and d.doc_state<>'04') ) ");
			}
			
			sql.append("\n ) t where 1=1 ");
			
			sql.append("\n order by job_name, isn_ ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_cmd_node)) 	ps.setString(++ps_n, s_cmd_node);
			if(!"".equals(sl_cmd_node)) ps.setString(++ps_n, sl_cmd_node);
			if(!"".equals(s_sched_table)) 	ps.setString(++ps_n, s_sched_table);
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
				
				bean.setKey(CommonUtil.isNull(rs.getString("data_center"))+"_"+CommonUtil.isNull(rs.getString("job_name"))+"_"+CommonUtil.isNull(rs.getString("ver_seq")));
				
				bean.setCond_name(CommonUtil.isNull(rs.getString("cond_name")));
				bean.setOdate(CommonUtil.isNull(rs.getString("odate")));
				bean.setSign(CommonUtil.isNull(rs.getString("sign")));
				
				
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
			String apply_gb = CommonUtil.isNull(paramMap.get("apply_gb"));
			String s_ver_seq = CommonUtil.isNull(paramMap.get("s_ver_seq"));
			
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
			String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
			String s_sched_table = CommonUtil.isNull(paramMap.get("s_sched_table"));
			String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
			String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
			String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
			String s_critical_yn = CommonUtil.isNull(paramMap.get("s_critical_yn"));
			String s_cal_yn = CommonUtil.isNull(paramMap.get("s_cal_yn"));
			
			
			//info
			String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	t.data_center ");
			sql.append("\n 	,t.job_name ");
			sql.append("\n 	,t.ver_seq ");
			sql.append("\n 	,t1.appl_name,t1.group_name ");
			
			sql.append("\n 	,t2.cond_name ");
			sql.append("\n 	,t2.odate ");
			sql.append("\n 	,t2.and_or ");
			sql.append("\n 	,t2.parentheses ");
			sql.append("\n 	,t2.isn_ ");
			sql.append("\n from ctm_job_info_ver t ");
			sql.append("\n 				left outer join ws_doc d on d.del_yn='N' and t.doc_cd = d.doc_cd ");
			sql.append("\n  				left outer join ctm_job_def t1 on t.data_center=t1.data_center and t.job_name=t1.job_name and t.ver_seq=t1.ver_seq ");
			sql.append("\n  				left outer join CTM_JOB_DEF_COND_I t2 on t.data_center=t2.data_center and t.job_name=t2.job_name and t.ver_seq=t2.ver_seq ");
			sql.append("\n where 1=1 ");
			
			if(!"".equals(s_ver_seq)) sql.append("\n and t.ver_seq = "+s_ver_seq+" ");
			sql.append("\n and t2.job_name is not null ");
			sql.append("\n and t.data_center = '"+s_data_center+"' ");
			
			if("N".equals(s_confirm_yn)) sql.append("\n and t1.confirm_flag = '0' ");
			if("Y".equals(s_confirm_yn)) sql.append("\n and t1.confirm_flag = '1' ");
			if("N".equals(s_cyclic_yn)) sql.append("\n and t1.cyclic = '0' ");
			if("Y".equals(s_cyclic_yn)) sql.append("\n and t1.cyclic = '1' ");
			if("N".equals(s_critical_yn)) sql.append("\n and t1.critical = '0' ");
			if("Y".equals(s_critical_yn)) sql.append("\n and t1.critical = '1' ");
			if("N".equals(s_cal_yn)) sql.append("\n and not(t1.days_cal is not null and length(t1.days_cal)>0 and t1.days_cal<>' ' and t1.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ) ");
			if("Y".equals(s_cal_yn)) sql.append("\n and t1.days_cal is not null and length(t1.days_cal)>0 and t1.days_cal<>' ' and t1.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ");
			
			if(!"".equals(s_cmd_node)) sql.append("\n and t1.node_id = ? ");
			if(!"".equals(sl_cmd_node)) sql.append("\n and t1.node_id like ''||?||'%' ");
			if(!"".equals(s_sched_table)) sql.append("\n and t1.sched_table = ? ");
			if(!"".equals(s_job_work)) sql.append("\n and t1.appl_name = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t1.group_name = ? ");
			if(!"".equals(s_job_id)) sql.append("\n and t1.job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and t1.job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and t1.job_name in ( "+sTmp+" )");
			}
			
			if( "NEW".equals(apply_gb) ){
				sql.append("\n and t.apply_date is null ");
				sql.append("\n and ( d.doc_cd is null or (d.doc_cd is not null and d.doc_gb='01' and d.doc_state<>'04') ) ");
			}
			
			sql.append("\n ) t where 1=1 ");
			
			sql.append("\n order by job_name, isn_ ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_cmd_node)) 	ps.setString(++ps_n, s_cmd_node);
			if(!"".equals(sl_cmd_node)) ps.setString(++ps_n, sl_cmd_node);
			if(!"".equals(s_sched_table)) 	ps.setString(++ps_n, s_sched_table);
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
				
				bean.setKey(CommonUtil.isNull(rs.getString("data_center"))+"_"+CommonUtil.isNull(rs.getString("job_name"))+"_"+CommonUtil.isNull(rs.getString("ver_seq")));
				
				bean.setCond_name(CommonUtil.isNull(rs.getString("cond_name")));
				bean.setOdate(CommonUtil.isNull(rs.getString("odate")));
				bean.setAnd_or(CommonUtil.isNull(rs.getString("and_or")));
				bean.setParentheses(CommonUtil.isNull(rs.getString("parentheses")));
				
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
			String s_ver_seq = CommonUtil.isNull(paramMap.get("s_ver_seq"));
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
			String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
			String s_sched_table = CommonUtil.isNull(paramMap.get("s_sched_table"));
			String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
			String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
			String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
			String s_critical_yn = CommonUtil.isNull(paramMap.get("s_critical_yn"));
			String s_cal_yn = CommonUtil.isNull(paramMap.get("s_cal_yn"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	t.data_center ");
			sql.append("\n 	,t.job_name ");
			sql.append("\n 	,t.ver_seq ");
			sql.append("\n 	,t2.res_name ");
			sql.append("\n 	,t2.quant ");
			sql.append("\n 	,t2.isn_ ");
			sql.append("\n from ctm_job_info_ver t ");
			sql.append("\n  				left outer join ctm_job_def t1 on t.data_center=t1.data_center and t.job_name=t1.job_name and t.ver_seq=t1.ver_seq ");
			sql.append("\n  				left outer join CTM_JOB_DEF_RES_Q t2 on t.data_center=t2.data_center and t.job_name=t2.job_name and t.ver_seq=t2.ver_seq ");
			sql.append("\n where 1=1 ");
			
			if(!"".equals(s_ver_seq)) sql.append("\n and t.ver_seq = "+s_ver_seq+" ");
			sql.append("\n and t2.job_name is not null ");
			sql.append("\n and t.data_center = '"+s_data_center+"' ");
			
			if("N".equals(s_confirm_yn)) sql.append("\n and t1.confirm_flag = '0' ");
			if("Y".equals(s_confirm_yn)) sql.append("\n and t1.confirm_flag = '1' ");
			if("N".equals(s_cyclic_yn)) sql.append("\n and t1.cyclic = '0' ");
			if("Y".equals(s_cyclic_yn)) sql.append("\n and t1.cyclic = '1' ");
			if("N".equals(s_critical_yn)) sql.append("\n and t1.critical = '0' ");
			if("Y".equals(s_critical_yn)) sql.append("\n and t1.critical = '1' ");
			if("N".equals(s_cal_yn)) sql.append("\n and not(t1.days_cal is not null and length(t1.days_cal)>0 and t1.days_cal<>' ' and t1.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ) ");
			if("Y".equals(s_cal_yn)) sql.append("\n and t1.days_cal is not null and length(t1.days_cal)>0 and t1.days_cal<>' ' and t1.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ");
			
			if(!"".equals(s_cmd_node)) sql.append("\n and t1.node_id = ? ");
			if(!"".equals(sl_cmd_node)) sql.append("\n and t1.node_id like ''||?||'%' ");
			if(!"".equals(s_sched_table)) sql.append("\n and t1.sched_table = ? ");
			if(!"".equals(s_job_work)) sql.append("\n and t1.appl_name = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t1.group_name = ? ");
			if(!"".equals(s_job_id)) sql.append("\n and t1.job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and t1.job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and t1.job_name in ( "+sTmp+" )");
			}
			
			sql.append("\n ) t where 1=1 ");
			
			sql.append("\n order by job_name, isn_ ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_cmd_node)) 	ps.setString(++ps_n, s_cmd_node);
			if(!"".equals(sl_cmd_node)) ps.setString(++ps_n, sl_cmd_node);
			if(!"".equals(s_sched_table)) 	ps.setString(++ps_n, s_sched_table);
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
				CtmJobResQBean bean = new CtmJobResQBean();
				
				bean.setKey(CommonUtil.isNull(rs.getString("data_center"))+"_"+CommonUtil.isNull(rs.getString("job_name"))+"_"+CommonUtil.isNull(rs.getString("ver_seq")));
				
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
			String apply_gb = CommonUtil.isNull(paramMap.get("apply_gb"));
			String s_ver_seq = CommonUtil.isNull(paramMap.get("s_ver_seq"));
			
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
			String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
			String s_sched_table = CommonUtil.isNull(paramMap.get("s_sched_table"));
			String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
			String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
			String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
			String s_critical_yn = CommonUtil.isNull(paramMap.get("s_critical_yn"));
			String s_cal_yn = CommonUtil.isNull(paramMap.get("s_cal_yn"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	t.data_center ");
			sql.append("\n 	,t.job_name ");
			sql.append("\n 	,t.ver_seq ");
			sql.append("\n 	,t2.var_name ");
			sql.append("\n 	,t2.var_value ");
			sql.append("\n 	,t2.isn_ ");
			sql.append("\n from ctm_job_info_ver t ");
			sql.append("\n  				left outer join ctm_job_def t1 on t.data_center=t1.data_center and t.job_name=t1.job_name and t.ver_seq=t1.ver_seq ");
			sql.append("\n  				left outer join CTM_JOB_DEF_SETVAR t2 on t.data_center=t2.data_center and t.job_name=t2.job_name and t.ver_seq=t2.ver_seq ");
			sql.append("\n where 1=1 ");
			
			if(!"".equals(s_ver_seq)) sql.append("\n and t.ver_seq = "+s_ver_seq+" ");
			sql.append("\n and t2.job_name is not null ");
			sql.append("\n and t.data_center = '"+s_data_center+"' ");
			
			if("N".equals(s_confirm_yn)) sql.append("\n and t1.confirm_flag = '0' ");
			if("Y".equals(s_confirm_yn)) sql.append("\n and t1.confirm_flag = '1' ");
			if("N".equals(s_cyclic_yn)) sql.append("\n and t1.cyclic = '0' ");
			if("Y".equals(s_cyclic_yn)) sql.append("\n and t1.cyclic = '1' ");
			if("N".equals(s_critical_yn)) sql.append("\n and t1.critical = '0' ");
			if("Y".equals(s_critical_yn)) sql.append("\n and t1.critical = '1' ");
			if("N".equals(s_cal_yn)) sql.append("\n and not(t1.days_cal is not null and length(t1.days_cal)>0 and t1.days_cal<>' ' and t1.t1.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ) ");
			if("Y".equals(s_cal_yn)) sql.append("\n and t1.days_cal is not null and length(t1.days_cal)>0 and t1.days_cal<>' ' and t1.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ");
			
			if(!"".equals(s_cmd_node)) sql.append("\n and t1.node_id = ? ");
			if(!"".equals(sl_cmd_node)) sql.append("\n and t1.node_id like ''||?||'%' ");
			if(!"".equals(s_sched_table)) sql.append("\n and t1.sched_table = ? ");
			if(!"".equals(s_job_work)) sql.append("\n and t1.appl_name = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t1.group_name = ? ");
			if(!"".equals(s_job_id)) sql.append("\n and t1.job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and t1.job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and t1.job_name in ( "+sTmp+" )");
			}
			
			sql.append("\n ) t where 1=1 ");
			
			sql.append("\n order by job_name, isn_ ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_cmd_node)) 	ps.setString(++ps_n, s_cmd_node);
			if(!"".equals(sl_cmd_node)) ps.setString(++ps_n, sl_cmd_node);
			if(!"".equals(s_sched_table)) 	ps.setString(++ps_n, s_sched_table);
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
				CtmJobSetVarBean bean = new CtmJobSetVarBean();
				
				bean.setKey(CommonUtil.isNull(rs.getString("data_center"))+"_"+CommonUtil.isNull(rs.getString("job_name"))+"_"+CommonUtil.isNull(rs.getString("ver_seq")));
				
				bean.setVar_name(CommonUtil.isNull(rs.getString("var_name")));
				bean.setVar_value(CommonUtil.isNull(rs.getString("var_value")));
				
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
			String apply_gb = CommonUtil.isNull(paramMap.get("apply_gb"));
			String s_ver_seq = CommonUtil.isNull(paramMap.get("s_ver_seq"));
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
			String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
			String s_sched_table = CommonUtil.isNull(paramMap.get("s_sched_table"));
			String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
			String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
			String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
			String s_critical_yn = CommonUtil.isNull(paramMap.get("s_critical_yn"));
			String s_cal_yn = CommonUtil.isNull(paramMap.get("s_cal_yn"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	t.data_center ");
			sql.append("\n 	,t.job_name ");
			sql.append("\n 	,t.ver_seq ");
			sql.append("\n 	,t2.when_cond ");
			sql.append("\n 	,t2.shout_time ");
			sql.append("\n 	,t2.urgency ");
			sql.append("\n 	,t2.message ");
			sql.append("\n 	,t2.shout_dest ");
			sql.append("\n 	,t2.isn_ ");
			sql.append("\n from ctm_job_info_ver t ");
			sql.append("\n  				left outer join ctm_job_def t1 on t.data_center=t1.data_center and t.job_name=t1.job_name and t.ver_seq=t1.ver_seq ");
			sql.append("\n  				left outer join CTM_JOB_DEF_SHOUT t2 on t.data_center=t2.data_center and t.job_name=t2.job_name and t.ver_seq=t2.ver_seq ");
			sql.append("\n where 1=1 ");
			
			if(!"".equals(s_ver_seq)) sql.append("\n and t.ver_seq = "+s_ver_seq+" ");
			sql.append("\n and t2.job_name is not null ");
			sql.append("\n and t.data_center = '"+s_data_center+"' ");
			
			if("N".equals(s_confirm_yn)) sql.append("\n and t1.confirm_flag = '0' ");
			if("Y".equals(s_confirm_yn)) sql.append("\n and t1.confirm_flag = '1' ");
			if("N".equals(s_cyclic_yn)) sql.append("\n and t1.cyclic = '0' ");
			if("Y".equals(s_cyclic_yn)) sql.append("\n and t1.cyclic = '1' ");
			if("N".equals(s_critical_yn)) sql.append("\n and t1.critical = '0' ");
			if("Y".equals(s_critical_yn)) sql.append("\n and t1.critical = '1' ");
			if("N".equals(s_cal_yn)) sql.append("\n and not(t1.days_cal is not null and length(t1.days_cal)>0 and t1.days_cal<>' ' and t1.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ) ");
			if("Y".equals(s_cal_yn)) sql.append("\n and t1.days_cal is not null and length(t1.days_cal)>0 and t1.days_cal<>' ' and t1.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ");
			
			if(!"".equals(s_cmd_node)) sql.append("\n and t1.node_id = ? ");
			if(!"".equals(sl_cmd_node)) sql.append("\n and t1.node_id like ''||?||'%' ");
			if(!"".equals(s_sched_table)) sql.append("\n and t1.sched_table = ? ");
			if(!"".equals(s_job_work)) sql.append("\n and t1.appl_name = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t1.group_name = ? ");
			if(!"".equals(s_job_id)) sql.append("\n and t1.job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and t1.job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and t1.job_name in ( "+sTmp+" )");
			}
			
			sql.append("\n ) t where 1=1 ");
			
			sql.append("\n order by job_name, isn_ ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_cmd_node)) 	ps.setString(++ps_n, s_cmd_node);
			if(!"".equals(sl_cmd_node)) ps.setString(++ps_n, sl_cmd_node);
			if(!"".equals(s_sched_table)) 	ps.setString(++ps_n, s_sched_table);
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
				CtmJobShoutBean bean = new CtmJobShoutBean();
				
				bean.setKey(CommonUtil.isNull(rs.getString("data_center"))+"_"+CommonUtil.isNull(rs.getString("job_name"))+"_"+CommonUtil.isNull(rs.getString("ver_seq")));
				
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
			String apply_gb = CommonUtil.isNull(paramMap.get("apply_gb"));
			String s_ver_seq = CommonUtil.isNull(paramMap.get("s_ver_seq"));
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
			String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
			String s_sched_table = CommonUtil.isNull(paramMap.get("s_sched_table"));
			String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
			String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
			String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
			String s_critical_yn = CommonUtil.isNull(paramMap.get("s_critical_yn"));
			String s_cal_yn = CommonUtil.isNull(paramMap.get("s_cal_yn"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from ( ");
			sql.append("\n select ");
			sql.append("\n 	t.data_center ");
			sql.append("\n 	,t.job_name ");
			sql.append("\n 	,t.ver_seq ");

			sql.append("\n 	,t2.if_no ");
			sql.append("\n 	,t2.on_stmt ");
			sql.append("\n 	,t2.on_code ");
						
			sql.append("\n 	,t2.isn_ ");
			
			sql.append("\n 	,t2.ondo_type ");
			
			sql.append("\n 	,t2.do_act ");

			sql.append("\n 	,t2.shout_dest ");
			sql.append("\n 	,t2.shout_urgency ");
			sql.append("\n 	,t2.shout_message ");

			sql.append("\n 	,t2.cond_name ");
			sql.append("\n 	,t2.cond_odate ");
			sql.append("\n 	,t2.cond_sign	 ");

			sql.append("\n 	,t2.var_name ");
			sql.append("\n 	,t2.var_value ");

			sql.append("\n 	,t2.force_table ");
			sql.append("\n 	,t2.force_job ");
			sql.append("\n 	,t2.force_odate ");
			
			sql.append("\n 	,t2.output_opt ");
			sql.append("\n 	,t2.output_parm ");

			sql.append("\n 	,t2.mail_urgency ");
			sql.append("\n 	,t2.mail_dest ");
			sql.append("\n 	,t2.mail_dest_cc ");
			sql.append("\n 	,t2.mail_subject ");
			sql.append("\n 	,t2.mail_message ");
			
			sql.append("\n from ctm_job_info_ver t ");
			sql.append("\n  				left outer join ctm_job_def t1 on t.data_center=t1.data_center and t.job_name=t1.job_name and t.ver_seq=t1.ver_seq ");
			sql.append("\n 			left outer join CTM_JOB_DEF_ONDO t2 on t.data_center=t2.data_center and t.job_name=t2.job_name and t.ver_seq=t2.ver_seq  ");
			sql.append("\n 	where 1=1  ");
			
			if(!"".equals(s_ver_seq)) sql.append("\n and t.ver_seq = "+s_ver_seq+" ");
			sql.append("\n and t2.job_name is not null ");
			sql.append("\n and t.data_center = '"+s_data_center+"' ");
			
			if("N".equals(s_confirm_yn)) sql.append("\n and t1.confirm_flag = '0' ");
			if("Y".equals(s_confirm_yn)) sql.append("\n and t1.confirm_flag = '1' ");
			if("N".equals(s_cyclic_yn)) sql.append("\n and t1.cyclic = '0' ");
			if("Y".equals(s_cyclic_yn)) sql.append("\n and t1.cyclic = '1' ");
			if("N".equals(s_critical_yn)) sql.append("\n and t1.critical = '0' ");
			if("Y".equals(s_critical_yn)) sql.append("\n and t1.critical = '1' ");
			if("N".equals(s_cal_yn)) sql.append("\n and not(t1.days_cal is not null and length(t1.days_cal)>0 and t1.days_cal<>' ' and t1.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ) ");
			if("Y".equals(s_cal_yn)) sql.append("\n and t1.days_cal is not null and length(t1.days_cal)>0 and t1.days_cal<>' ' and t1.days_cal<>'"+CommonUtil.isNull(CommonUtil.getMessage("CTM.EM.EMPTY_CAL")," ")+"' ");
			
			if(!"".equals(s_cmd_node)) sql.append("\n and t1.node_id = ? ");
			if(!"".equals(sl_cmd_node)) sql.append("\n and t1.node_id like ''||?||'%' ");
			if(!"".equals(s_sched_table)) sql.append("\n and t1.sched_table = ? ");
			if(!"".equals(s_job_work)) sql.append("\n and t1.appl_name = ? ");
			if(!"".equals(s_job_grp)) sql.append("\n and t1.group_name = ? ");
			if(!"".equals(s_job_id)) sql.append("\n and t1.job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and t1.job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and t1.job_name in ( "+sTmp+" )");
			}
			
			sql.append("\n ) t where 1=1 ");
			
			sql.append("\n order by job_name, if_no, isn_ ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			if(!"".equals(s_cmd_node)) 	ps.setString(++ps_n, s_cmd_node);
			if(!"".equals(sl_cmd_node)) ps.setString(++ps_n, sl_cmd_node);
			if(!"".equals(s_sched_table)) 	ps.setString(++ps_n, s_sched_table);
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
			String _if_no = "";
			while(rs.next()){
				CtmJobOnDoBean bean = new CtmJobOnDoBean();
				
				bean.setKey(CommonUtil.isNull(rs.getString("data_center"))+"_"+CommonUtil.isNull(rs.getString("job_name"))+"_"+CommonUtil.isNull(rs.getString("ver_seq")));
				
				
				//-ON,DO,DOSHOUT,DOCOND,DOVARIABLE,DOFORCEJOB,DOOUTPUT,DOMAIL
				
				bean.setOndo_type(CommonUtil.isNull(rs.getString("ondo_type")));
				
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
	
	//act

	public String getJobWhy(String act_yn, String data_center, String order_id){
		String output = "";
		try{
			if( "Y".equals(act_yn) ){
				output = CtmExe.getInstance().agJobWhy(data_center, order_id);
			}else {
				output = "No Active Job.";
			}
			
		}catch(Exception e){
			logger.error("[getJobWhy] : ", e);
		}
		return output;
	}

	public String getJobSysout(String act_yn, String data_center, String order_ymd, String order_id, String run_cnt, String cpu_id){
		String sysout = "";
		try{
			Map<String,Object> pMap = new HashMap<String,Object>();
			pMap.put("s_data_center", data_center);
			pMap.put("s_order_ymd", order_ymd);
			pMap.put("s_order_id", order_id);
			pMap.put("s_run_cnt", run_cnt);
			List<CtmJobBean> beanList = this.getActJobRunInfoList(pMap);
			if( "Y".equals(act_yn) ){
				sysout = "##==== ["+cpu_id+"] Sysout From Util ====##\n\n"+CtmExe.getInstance().agJobSysout(data_center, order_id, run_cnt);
			}else if(beanList.size()>0 && "Y".equals(beanList.get(0).getSysout_yn() )){
				sysout = "##==== ["+beanList.get(0).getCpu_id()+"] Sysout From Sync ====##\n\n"+beanList.get(0).getSysout();
			}else{
				sysout = "##==== ["+beanList.get(0).getCpu_id()+"] Sysout From Sync ====##\n\n"+"Sysout is null. (Can be viewed from file system.)";
			}
			
		}catch(Exception e){
			logger.error("[getJobSysout] : ", e);
		}
		return sysout;
	}

	public List<CtmJobBean> getActJobLogList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobBean> beanList = new ArrayList<CtmJobBean>();
		try{
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
			String s_order_id = CommonUtil.isNull(paramMap.get("s_order_id"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select t.*  ");
			sql.append("\n 		,t.logdate||t.logtime as ins_date ");
			sql.append("\n 		,(case when t.user_cd <> 'SYSTEM' then getUserNm(t.user_cd) else 'SYSTEM' end) as user_nm ");
			sql.append("\n 		,(case when t.user_cd <> 'SYSTEM' then getUserDeptNm(t.user_cd) else '' end) as dept_nm ");
			sql.append("\n 		,(case when t.user_cd <> 'SYSTEM' then getUserDutyNm(t.user_cd) else '' end) as duty_nm ");
			sql.append("\n from ( select   ");
			sql.append("\n 	data_center,logdate,logtime,keystmp ");
			sql.append("\n 	,job_name,order_id,order_ymd,message,cpu_id, 'SYSTEM' as user_cd ");
			sql.append("\n from ctm_job_act_log ");
			sql.append("\n where 1=1 ");
			sql.append("\n and data_center = '"+s_data_center+"' ");
			sql.append("\n and order_ymd = '"+s_order_ymd+"' ");
			sql.append("\n and order_id = '"+s_order_id+"' ");
			sql.append("\n union all select   ");
			sql.append("\n 	data_center,logdate,logtime,keystmp ");
			sql.append("\n 	,job_name,order_id,order_ymd,message,'' as cpu_id,user_cd ");
			sql.append("\n from ctm_job_act_log_user ");
			sql.append("\n where 1=1 ");
			sql.append("\n and data_center = '"+s_data_center+"' ");
			sql.append("\n and order_ymd = '"+s_order_ymd+"' ");
			sql.append("\n and order_id = '"+s_order_id+"' ");
			sql.append("\n ) t  ");
			sql.append("\n where 1=1 ");
			sql.append("\n order by t.keystmp ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			
			while(rs.next()){
				CtmJobBean bean = new CtmJobBean();
				
				bean.setData_center(CommonUtil.isNull(rs.getString("data_center")));
				bean.setOrder_ymd(CommonUtil.isNull(rs.getString("order_ymd")));
				bean.setOrder_id(CommonUtil.isNull(rs.getString("order_id")));
				bean.setJob_name(CommonUtil.isNull(rs.getString("job_name")));
				
				bean.setLog_msg(CommonUtil.isNull(rs.getString("message")));
				
				bean.setCpu_id(CommonUtil.isNull(rs.getString("cpu_id")));
				bean.setUser_nm(CommonUtil.isNull(rs.getString("user_nm")));
				bean.setIns_date(CommonUtil.isNull(rs.getString("ins_date")));
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getActJobLogList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}
	
	public List<CtmJobBean> getActJobRunInfoList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobBean> beanList = new ArrayList<CtmJobBean>();
		try{
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
			String s_order_id = CommonUtil.isNull(paramMap.get("s_order_id"));
			String s_run_cnt = CommonUtil.isNull(paramMap.get("s_run_cnt"));
			
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String s_year = CommonUtil.isNull(paramMap.get("s_year"));
			String s_month = CommonUtil.isNull(paramMap.get("s_month"));
			
			String s_sysout_yn = CommonUtil.isNull(paramMap.get("s_sysout_yn"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	r.data_center ");
			sql.append("\n 	,r.order_ymd ");
			sql.append("\n 	,r.order_id ");
			sql.append("\n 	,r.run_cnt ");
			
			sql.append("\n 	,r.cpu_id ");
			sql.append("\n 	,r.status ");
			sql.append("\n 	,r.start_time ");
			sql.append("\n 	,r.end_time ");
			
			sql.append("\n 	,r.job_name ");
			sql.append("\n 	,r.sysout_yn ");
			
			if( !"".equals(s_order_ymd) && !"".equals(s_order_id) && !"".equals(s_run_cnt)){
				sql.append("\n 	,s.sysout ");
			}
			
			sql.append("\n from ctm_job_act_runinfo r ");
			
			if( !"".equals(s_order_ymd) && !"".equals(s_order_id) && !"".equals(s_run_cnt)){
			sql.append("\n  	left outer join ctm_job_act_sysout s on r.data_center=s.data_center and r.order_ymd=s.order_ymd and r.order_id=s.order_id and r.run_cnt=s.run_cnt ");
			}
			
			sql.append("\n where 1=1 ");
			sql.append("\n and r.data_center = '"+s_data_center+"' ");
			if( !"".equals(s_order_ymd)) sql.append("\n and r.order_ymd = '"+s_order_ymd+"' ");
			
			if( !"".equals(s_order_ymd) && !"".equals(s_order_id) && !"".equals(s_run_cnt)){
				sql.append("\n and r.order_id = '"+s_order_id+"' ");
				sql.append("\n and r.run_cnt = "+s_run_cnt+" ");
			}
			if(!"".equals(s_job_id) && !"".equals(s_year) && !"".equals(s_month) ){
				sql.append("\n and r.job_name = '"+s_job_id.replaceAll("'","''")+"' ");
				sql.append("\n and r.order_ymd like '"+s_year+s_month+"%' ");
			}
			
			
			if( "N".equals(s_sysout_yn) ){
				sql.append("\n and r.sysout_yn = 'N'  ");
			}
			
			sql.append("\n ) t where 1=1 ");
			sql.append("\n order by order_ymd desc, order_id desc, run_cnt desc ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			
			while(rs.next()){
				CtmJobBean bean = new CtmJobBean();
				
				bean.setData_center(CommonUtil.isNull(rs.getString("data_center")));
				bean.setOrder_ymd(CommonUtil.isNull(rs.getString("order_ymd")));
				bean.setOrder_id(CommonUtil.isNull(rs.getString("order_id")));

				bean.setRun_cnt(CommonUtil.isNull(rs.getString("run_cnt")));
				bean.setCpu_id(CommonUtil.isNull(rs.getString("cpu_id")));
				bean.setStatus(CommonUtil.isNull(rs.getString("status")));
				bean.setStart_time(CommonUtil.isNull(rs.getString("start_time")));
				bean.setEnd_time(CommonUtil.isNull(rs.getString("end_time")));
				
				bean.setJob_name(CommonUtil.isNull(rs.getString("job_name")));
				bean.setSysout_yn(CommonUtil.isNull(rs.getString("sysout_yn")));
				
				if( !"".equals(s_order_ymd) && !"".equals(s_order_id) && !"".equals(s_run_cnt)){
					bean.setSysout(CommonUtil.isNull(rs.getString("sysout")));
				}
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getActJobRunInfoList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}
	
	
	public List<CtmJobBean> getActJobAlarmList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobBean> beanList = new ArrayList<CtmJobBean>();
		try{
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			
			String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
			String s_order_id = CommonUtil.isNull(paramMap.get("s_order_id"));
			String s_order_ids = CommonUtil.isNull(paramMap.get("s_order_ids"));
			
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
			String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
			
			String s_log_gb = CommonUtil.isNull(paramMap.get("s_log_gb"));
			String s_log_gbs = CommonUtil.isNull(paramMap.get("s_log_gbs"));
			String s_err_act_yn = CommonUtil.isNull(paramMap.get("s_err_act_yn"));
			String s_order_id_seqs = CommonUtil.isNull(paramMap.get("s_order_id_seqs"));
			String s_report_yn = CommonUtil.isNull(paramMap.get("s_report_yn"));
			String s_approval_yn = CommonUtil.isNull(paramMap.get("s_approval_yn"));
			
			String s_doc_cd = CommonUtil.isNull(paramMap.get("s_doc_cd"));
			
			String s_alert_yn = CommonUtil.isNull(paramMap.get("s_alert_yn"));
			String s_alert_max = CommonUtil.isNull(paramMap.get("s_alert_max"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			
			sql.append("\n 	a.data_center  ");
			sql.append("\n 	,a.order_ymd  ");
			sql.append("\n 	,a.order_id  ");
			sql.append("\n 	,a.log_seq  ");
			sql.append("\n 	,a.order_id||a.log_seq as order_id_seq  ");
			
			sql.append("\n 	,a.cpu_id  ");
			sql.append("\n 	,a.run_cnt  ");
			sql.append("\n 	,a.status ");
			sql.append("\n 	,a.start_time ");
			sql.append("\n 	,a.end_time ");
			
			sql.append("\n 	,a.log_gb  ");
			sql.append("\n 	,a.log_msg  ");
			sql.append("\n 	,a.err_act  ");
			
			sql.append("\n 	,a.err_gb  ");
			sql.append("\n 	,a.err_cd  ");
			sql.append("\n 	,e.c_nm as err_nm  ");
			sql.append("\n 	,a.err_content  ");
			sql.append("\n 	,a.err_pgm  ");
			sql.append("\n 	,a.err_ymd  ");
			sql.append("\n 	,a.err_time_h  ");
			sql.append("\n 	,a.err_time_m  ");
			sql.append("\n 	,a.err_new_yn  ");
			sql.append("\n 	,a.err_user_cd  ");
			sql.append("\n 	,u.user_nm as err_user_nm  ");
			sql.append("\n 	,u.dept_nm as err_dept_nm  ");
			sql.append("\n 	,u.duty_nm as err_duty_nm  ");
			
			sql.append("\n 	,to_char(a.ins_date,'yyyymmddhh24miss') as ins_date  ");
			sql.append("\n 	,to_char(a.udt_date,'yyyymmddhh24mi') as udt_date  ");
			sql.append("\n 	,to_char(a.alarm_date,'yyyymmddhh24mi') as alarm_date  ");
			
			sql.append("\n 	,d.doc_cd  ");
			sql.append("\n 	,d.doc_state  ");
			
			sql.append("\n 	from ctm_act_job_alarm a ");
			sql.append("\n 		left outer join ws_doc d on d.del_yn='N' and a.doc_cd = d.doc_cd ");
			sql.append("\n 		left outer join ws_custom_code e on e.c_gb='ERR_CD' and a.err_cd = e.c_cd ");
			sql.append("\n 		left outer join wsv_user u on u.user_cd = a.err_user_cd ");
			sql.append("\n where 1=1 ");
			sql.append("\n and a.data_center = '"+s_data_center.replaceAll("'", "''")+"' ");
			
			if(!"".equals(s_order_ymd)) sql.append("\n and a.order_ymd = '"+s_order_ymd.replaceAll("'", "''")+"' ");
			if(!"".equals(s_order_id)) sql.append("\n and a.order_id = '"+s_order_id.replaceAll("'", "''")+"' ");
			
			if("N".equals(s_err_act_yn)) sql.append("\n and not(a.err_act is not null and length(a.err_act)>0) ");
			if("Y".equals(s_err_act_yn)) sql.append("\n and a.err_act is not null and length(a.err_act)>0 ");
			
			if("N".equals(s_report_yn)) sql.append("\n and not(d.doc_cd is not null and d.doc_state not in ('00','04')) ");
			if("Y".equals(s_report_yn)) sql.append("\n and d.doc_cd is not null and d.doc_state not in ('00','04') ");
			
			if("N".equals(s_approval_yn)) sql.append("\n and not(d.doc_cd is not null and d.doc_state = '02') ");
			if("Y".equals(s_approval_yn)) sql.append("\n and d.doc_cd is not null and d.doc_state = '02' ");
			
			if("N".equals(s_alert_yn)) sql.append("\n and a.alarm_date is null ");
			if("Y".equals(s_alert_yn)) sql.append("\n and a.alarm_date is not null ");
			
			if(!"".equals(s_doc_cd)) sql.append("\n and d.doc_cd = '"+s_doc_cd+"' ");
			
			if(!"".equals(s_log_gb)) sql.append("\n and a.log_gb = '"+s_log_gb+"' ");
			if(!"".equals(s_log_gbs)){
				String[] aTmp = s_log_gbs.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="'"+aTmp[i]+"'";
				}
				sql.append("\n and a.log_gb in ( "+sTmp+" )");
			}
			
			if(!"".equals(s_order_ids)){
				String[] aTmp = s_order_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and a.order_id in ( "+sTmp+" )");
			}
			
			if(!"".equals(s_job_id)) sql.append("\n and a.job_name = ? ");
			if(!"".equals(sl_job_id)) sql.append("\n and a.job_name like ''||?||'%' ");
			if(!"".equals(s_job_ids)){
				String[] aTmp = s_job_ids.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="?";
				}
				sql.append("\n and a.job_name in ( "+sTmp+" )");
			}
			
			sql.append("\n ) t where 1=1 ");
			
			if(!"".equals(s_order_id_seqs)){
				String[] aTmp = s_order_id_seqs.split("\n");
				String sTmp = "";
				for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
					if(!"".equals(sTmp)) sTmp+=",";
					sTmp+="'"+aTmp[i]+"'";
				}
				sql.append("\n and order_id_seq in ( "+sTmp+" )");
			}
			
			if(!"".equals(s_alert_max)) sql.append("\n and ins_date >= '"+s_alert_max+"' ");
			
			sql.append("\n order by order_ymd desc, ins_date desc ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			int ps_n = 0;
			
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
			rs = ps.executeQuery();
			
			Map<String, CtmJobBean> mAct = new HashMap<String, CtmJobBean>();
			
			if(!"".equals(s_order_ymd)){
				List<CtmJobBean> acts = this.getActJobList(paramMap);
				for(int i=0;i<acts.size();i++){
					String key = acts.get(i).getOrder_ymd()+"_"+acts.get(i).getOrder_id();
					mAct.put(key, acts.get(i));
				}
			}
			
			while(rs.next()){
				String key = CommonUtil.isNull(rs.getString("order_ymd"))+"_"+CommonUtil.isNull(rs.getString("order_id"));
				
				if(!"".equals(s_order_ymd) && !mAct.containsKey(key)) continue;
				
				CtmJobBean bean = new CtmJobBean();
				
				bean.setData_center(CommonUtil.isNull(rs.getString("data_center")));
				bean.setOrder_ymd(CommonUtil.isNull(rs.getString("order_ymd")));
				bean.setOrder_id(CommonUtil.isNull(rs.getString("order_id")));
				bean.setLog_seq(CommonUtil.isNull(rs.getString("log_seq")));
				bean.setOrder_id_seq(CommonUtil.isNull(rs.getString("order_id_seq")));
				
				bean.setCpu_id(CommonUtil.isNull(rs.getString("cpu_id")));
				bean.setRun_cnt(CommonUtil.isNull(rs.getString("run_cnt")));
				bean.setStatus(CommonUtil.isNull(rs.getString("status")));
				bean.setStart_time(CommonUtil.isNull(rs.getString("start_time")));
				bean.setEnd_time(CommonUtil.isNull(rs.getString("end_time")));
				
				bean.setLog_gb(CommonUtil.isNull(rs.getString("log_gb")));
				bean.setLog_msg(CommonUtil.isNull(rs.getString("log_msg")));
				bean.setErr_act(CommonUtil.isNull(rs.getString("err_act")));
				
				bean.setErr_gb(CommonUtil.isNull(rs.getString("err_gb")));
				bean.setErr_cd(CommonUtil.isNull(rs.getString("err_cd")));
				bean.setErr_nm(CommonUtil.isNull(rs.getString("err_nm")));
				bean.setErr_content(CommonUtil.isNull(rs.getString("err_content")));
				bean.setErr_pgm(CommonUtil.isNull(rs.getString("err_pgm")));
				bean.setErr_ymd(CommonUtil.isNull(rs.getString("err_ymd")));
				bean.setErr_time_h(CommonUtil.isNull(rs.getString("err_time_h")));
				bean.setErr_time_m(CommonUtil.isNull(rs.getString("err_time_m")));
				bean.setErr_new_yn(CommonUtil.isNull(rs.getString("err_new_yn")));
				bean.setErr_user_cd(CommonUtil.isNull(rs.getString("err_user_cd")));
				bean.setErr_user_nm(CommonUtil.isNull(rs.getString("err_user_nm")));
				bean.setErr_dept_nm(CommonUtil.isNull(rs.getString("err_dept_nm")));
				bean.setErr_duty_nm(CommonUtil.isNull(rs.getString("err_duty_nm")));
				
				bean.setIns_date(CommonUtil.isNull(rs.getString("ins_date")));
				bean.setUdt_date(CommonUtil.isNull(rs.getString("udt_date")));
				bean.setAlarm_date(CommonUtil.isNull(rs.getString("alarm_date")));
				
				bean.setDoc_cd(CommonUtil.isNull(rs.getString("doc_cd")));
				bean.setDoc_state(CommonUtil.isNull(rs.getString("doc_state")));
				
				//act
				if(mAct.containsKey(key)){
					bean.setAct_yn(mAct.get(key).getAct_yn());
					
					bean.setOrder_time(mAct.get(key).getOrder_time());
					bean.setHold_flag(mAct.get(key).getHold_flag());
					bean.setState(mAct.get(key).getState());
					
					bean.setSched_table(mAct.get(key).getSched_table());
					bean.setAppl_name(mAct.get(key).getAppl_name());
					bean.setGroup_name(mAct.get(key).getGroup_name());
					bean.setJob_name(mAct.get(key).getJob_name());
					bean.setDescription(mAct.get(key).getDescription());
					
					bean.setJob_id(mAct.get(key).getJob_id());
					bean.setJob_nm(mAct.get(key).getJob_nm());
					
					bean.setAppl_type(mAct.get(key).getAppl_type());
					bean.setAppl_form(mAct.get(key).getAppl_form());
					bean.setTask_type(mAct.get(key).getTask_type());
					bean.setMemname(mAct.get(key).getMemname());
					bean.setMem_lib(mAct.get(key).getMem_lib());
					bean.setCmd_line(mAct.get(key).getCmd_line());
					bean.setOwner(mAct.get(key).getOwner());
					bean.setPriority(mAct.get(key).getPriority());
					bean.setCritical(mAct.get(key).getCritical());
					bean.setConfirm_flag(mAct.get(key).getConfirm_flag());
					
					bean.setCyclic(mAct.get(key).getCyclic());
					bean.setCyclic_type(mAct.get(key).getCyclic_type());
					bean.setCyclic_ind(mAct.get(key).getCyclic_ind());
					bean.setCyclic_tolerance(mAct.get(key).getCyclic_tolerance());
					bean.setCyclic_interval(mAct.get(key).getCyclic_interval());
					bean.setCyclic_interval_sequence(mAct.get(key).getCyclic_interval_sequence());
					bean.setCyclic_specific_times(mAct.get(key).getCyclic_specific_times());
					bean.setCyclic_max_rerun(mAct.get(key).getCyclic_max_rerun());
					
					bean.setNode_id(mAct.get(key).getNode_id());
					
					bean.setFrom_time(mAct.get(key).getFrom_time());
					bean.setTo_time(mAct.get(key).getTo_time());
					
					bean.setFrom_time_h(mAct.get(key).getFrom_time_h());
					bean.setFrom_time_m(mAct.get(key).getFrom_time_m());
					
					bean.setTo_time_h(mAct.get(key).getTo_time_h());
					bean.setTo_time_m(mAct.get(key).getTo_time_m());
					
					bean.setCrs_time_h(mAct.get(key).getCrs_time_h());
					bean.setCrs_time_m(mAct.get(key).getCrs_time_m());
					bean.setCri_time_h(mAct.get(key).getCri_time_h());
					bean.setCri_time_m(mAct.get(key).getCri_time_m());
					bean.setMax_time_min(mAct.get(key).getMax_time_min());
					
					bean.setAvg_sec(mAct.get(key).getAvg_sec());
					
					//job info
					bean.setJob_desc(mAct.get(key).getJob_desc());
					bean.setErr_desc(mAct.get(key).getErr_desc());
					bean.setJob_class(mAct.get(key).getJob_class());
					
					//bean.setAvg_sec(mAct.get(key).getAvg_sec());
					
					bean.setUser_cd(mAct.get(key).getUser_cd());
					bean.setUser_nm(mAct.get(key).getUser_nm());
					bean.setDept_nm(mAct.get(key).getDept_nm());
					bean.setDuty_nm(mAct.get(key).getDuty_nm());
					bean.setSms_yn(mAct.get(key).getSms_yn());
					bean.setEmail_yn(mAct.get(key).getEmail_yn());
					bean.setMsg_yn(mAct.get(key).getMsg_yn());
					
					bean.setUser_cd_1(mAct.get(key).getUser_cd_1());
					bean.setUser_nm_1(mAct.get(key).getUser_nm_1());
					bean.setDept_nm_1(mAct.get(key).getDept_nm_1());
					bean.setDuty_nm_1(mAct.get(key).getDuty_nm_1());
					bean.setSms_yn_1(mAct.get(key).getSms_yn_1());
					bean.setEmail_yn_1(mAct.get(key).getEmail_yn_1());
					bean.setMsg_yn_1(mAct.get(key).getMsg_yn_1());
					
					bean.setUser_cd_2(mAct.get(key).getUser_cd_2());
					bean.setUser_nm_2(mAct.get(key).getUser_nm_2());
					bean.setDept_nm_2(mAct.get(key).getDept_nm_2());
					bean.setDuty_nm_2(mAct.get(key).getDuty_nm_2());
					bean.setSms_yn_2(mAct.get(key).getSms_yn_2());
					bean.setEmail_yn_2(mAct.get(key).getEmail_yn_2());
					bean.setMsg_yn_2(mAct.get(key).getMsg_yn_2());
					
					bean.setUser_cd_3(mAct.get(key).getUser_cd_3());
					bean.setUser_nm_3(mAct.get(key).getUser_nm_3());
					bean.setDept_nm_3(mAct.get(key).getDept_nm_3());
					bean.setDuty_nm_3(mAct.get(key).getDuty_nm_3());
					bean.setSms_yn_3(mAct.get(key).getSms_yn_3());
					bean.setEmail_yn_3(mAct.get(key).getEmail_yn_3());
					bean.setMsg_yn_3(mAct.get(key).getMsg_yn_3());
					
					bean.setJob_work_user_cd(mAct.get(key).getJob_work_user_cd());
					bean.setJob_work_user_cd_1(mAct.get(key).getJob_work_user_cd_1());
					bean.setJob_work_user_cd_2(mAct.get(key).getJob_work_user_cd_2());
					bean.setJob_work_user_cd_3(mAct.get(key).getJob_work_user_cd_3());
				}
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getActJobAlarmList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}
		
	public List<CtmJobBean> getActJobList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobBean> beanList = new ArrayList<CtmJobBean>();
		try{
			String s_act_yn = CommonUtil.isNull(paramMap.get("s_act_yn"));
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(s_data_center);
			
			Map<String,CtmJobBean> mJobAct = CtmEmDb.getInstance().getActJobList(paramMap, ctmInfo.getAct_net_nm());
			List<String> keys = CommonUtil.getKeys(mJobAct.keySet());
			for(int i=0;i<keys.size();i++) beanList.add(mJobAct.get(keys.get(i)));
			
			String lk_sort_yn = CommonUtil.isNull(paramMap.get("lk_sort_yn"));
			
			String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
			String sl_job_nm = CommonUtil.isNull(paramMap.get("sl_job_nm"));
			
			String s_user_nm = CommonUtil.isNull(paramMap.get("s_user_nm"));
			String s_user_cd = CommonUtil.isNull(paramMap.get("s_user_cd"));
			String sw_user_cd = CommonUtil.isNull(paramMap.get("sw_user_cd"));
			if(!"Y".equals(s_act_yn)){
				String s_newday_time = CommonUtil.isNull(paramMap.get("s_newday_time"));
				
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
				sql.append("\n 	t.order_ymd ");
				sql.append("\n 	,t.order_id ");
				sql.append("\n 	,t.run_cnt ");
				sql.append("\n 	,t.cpu_id ");
				sql.append("\n 	,t.state  ");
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
				
				sql.append("\n 	,t.sched_table ");
				sql.append("\n 	,t.appl_name ");
				sql.append("\n 	,t.group_name ");
				sql.append("\n 	,t.job_name ");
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
				sql.append("\n 	,t.cyclic_ind ");
				sql.append("\n 	,t.cyclic_tolerance ");
				sql.append("\n 	,t.cyclic_interval ");
				sql.append("\n 	,t.cyclic_interval_sequence ");
				sql.append("\n 	,t.cyclic_specific_times ");
				sql.append("\n 	,t.cyclic_max_rerun ");
				sql.append("\n 	,t.node_id ");
				sql.append("\n 	,t.from_time ");
				sql.append("\n 	,t.to_time ");
				sql.append("\n 	,t.avg_sec ");
				
				sql.append("\n 	,nvl(t1.in_job_cnt,0) as in_job_cnt ");
				
				sql.append("\n 	,(case when st.crs_time='9999' then null else st.crs_time end) as crs_time ");
				sql.append("\n 	,(case when st.cri_time='9999' then null else st.cri_time end) as cri_time ");
				sql.append("\n 	,(case when st.max_time_min='9999' then null else cast(st.max_time_min as numeric) end) as max_time_min ");
				
				if(!"".equals(s_job_conds)){
					sql.append("\n 	,c_o.cond_name ");
				}else if(!"".equals(s_job_conds_in)){
					sql.append("\n 	,c_i.cond_name ");
				}
				
				sql.append("\n from ctm_job_act t ");
				sql.append("\n  				left outer join (select	data_center,order_ymd, order_id, count(1) as in_job_cnt from ctm_job_act_cond_i where 1=1 group by data_center,order_ymd, order_id) t1 on t.data_center=t1.data_center and t.order_ymd=t1.order_ymd and t.order_id=t1.order_id ");
				
				sql.append("\n  				left outer join ( select data_center,order_ymd, order_id ");
				sql.append("\n  										,min(case when when_cond='LATESUB' then shout_time else '9999' end) as crs_time ");
				sql.append("\n  										,min(case when when_cond='LATETIME' then shout_time else '9999' end) as cri_time ");
				sql.append("\n  										,min(case when when_cond='EXECTIME' then substr(shout_time,2) else '9999' end) as max_time_min ");
				sql.append("\n  									from ctm_job_act_shout where 1=1  ");
				sql.append("\n  									group by data_center,order_ymd, order_id ) st on t.data_center=st.data_center and t.order_ymd=st.order_ymd and t.order_id=st.order_id ");
				
				if(!"".equals(s_job_conds)){
					sql.append("\n  				left outer join ctm_job_act_cond_o c_o on 1=1 and t.data_center=c_o.data_center and t.order_ymd=c_o.order_ymd and t.order_id=c_o.order_id ");
				}else if(!"".equals(s_job_conds_in)){
					sql.append("\n  				left outer join ctm_job_act_cond_i c_i on 1=1 and t.data_center=c_i.data_center and t.order_ymd=c_i.order_ymd and t.order_id=c_i.order_id ");
				}
				
				sql.append("\n where 1=1 ");
				sql.append("\n and t.data_center = '"+s_data_center+"' ");
				
				if(!"".equals(s_job_conds)){
					String[] aTmp = s_job_conds.split("\n");
					String sTmp = "";
					for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
						if(!"".equals(sTmp)) sTmp+=",";
						sTmp+="'"+aTmp[i].trim()+"'";
					}
					sql.append("\n and c_o.cond_name in ( "+sTmp+" )");
				}else if(!"".equals(s_job_conds_in)){
					String[] aTmp = s_job_conds_in.split("\n");
					String sTmp = "";
					for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
						if(!"".equals(sTmp)) sTmp+=",";
						sTmp+="'"+aTmp[i].trim()+"'";
					}
					sql.append("\n and c_i.cond_name in ( "+sTmp+" )");
				}
				
				if(!"".equals(s_order_ymd)) sql.append("\n and t.order_ymd = '"+s_order_ymd.replaceAll("'", "''")+"' ");
				if(!"".equals(s_order_id)) sql.append("\n and t.order_id = '"+s_order_id.replaceAll("'", "''")+"' ");
				
				if("N".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '0' ");
				if("Y".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '1' ");
				if("N".equals(s_critical_yn)) sql.append("\n and t.critical = '0' ");
				if("Y".equals(s_critical_yn)) sql.append("\n and t.critical = '1' ");
				
				if(!"".equals(s_job_work)) sql.append("\n and t.appl_name = ? ");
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
				
				if(!"".equals(s_job_id)) sql.append("\n and t.job_name = ? ");
				if(!"".equals(sl_job_id)) sql.append("\n and t.job_name like ''||?||'%' ");
				if(!"".equals(s_job_ids)){
					String[] aTmp = s_job_ids.split("\n");
					String sTmp = "";
					for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
						if(!"".equals(sTmp)) sTmp+=",";
						sTmp+="?";
					}
					sql.append("\n and t.job_name in ( "+sTmp+" )");
				}
				
				sql.append("\n ) t where 1=1 ");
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
					String key = CommonUtil.isNull(rs.getString("order_ymd"))+"_"+CommonUtil.isNull(rs.getString("order_id"));
					
					if(mJobAct.containsKey(key)){
						mJobAct.get(key).setAvg_sec(CommonUtil.isNull(rs.getString("avg_sec")));
						continue;
					}
					
					CtmJobBean bean = new CtmJobBean();
					
					bean.setAct_yn("N");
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
					
					bean.setNode_id(CommonUtil.isNull(rs.getString("node_id"),bean.getData_center()));
					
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
					
					bean.setAvg_sec(CommonUtil.isNull(rs.getString("avg_sec")));
					
					beanList.add(bean);
				}
			}
			
			Map<String,CommonBean> mWorkInfo= CommonUtil.toMapCustomCodeList(CommonUtil.getCustomCodeList("CTM_JOB_WORK"));
			Map<String,CtmJobBean> mJobInfo = CtmWorks.getInstance().getCtmJobInfo(paramMap,"CTM");
			
			Map<String,Set<String>> mJobMain = null;
			if( s_job_class.startsWith("M") ){
				mJobMain = CtmWorks.getInstance().getJobMain(s_data_center,s_job_class.replaceAll("M", ""));
			}
			
			for(int i=0;i<beanList.size();i++){
				CtmJobBean bean = beanList.get(i);
				
				//job info
				if(mJobInfo.containsKey(bean.getKey_info())){
					CtmJobBean _bean = mJobInfo.get(bean.getKey_info());
					
					bean.setJob_desc(_bean.getJob_desc());
					bean.setErr_desc(_bean.getErr_desc());
					bean.setJob_class(_bean.getJob_class());
					
					if(!"".equals(_bean.getJob_nm())) bean.setJob_nm(_bean.getJob_nm());
					
					bean.setOrder_date(_bean.getOrder_date());
					//bean.setAvg_sec(_bean.getAvg_sec());
					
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
								){
							beanList.remove(i);i--;continue;
						}
					}else{
						if( !s_job_class.equals(bean.getJob_class()) ){
							beanList.remove(i);i--;continue;
						}
					}
					
				}
				
				if(!"".equals(sl_job_nm)){
					if( CommonUtil.isNull(bean.getJob_nm()).indexOf(sl_job_nm)<0 ){
						beanList.remove(i);i--;continue;
					}
				}
				
				if( ( !"".equals(s_user_nm) || !"".equals(s_user_cd) )
						&& !mJobInfo.containsKey(bean.getKey_info()) ){
					beanList.remove(i);i--;continue;
				}
				
				if( !"".equals(sw_user_cd) 
						&& ( !sw_user_cd.equals(bean.getUser_cd()) || !sw_user_cd.equals(bean.getUser_cd_1()) || !sw_user_cd.equals(bean.getUser_cd_2()) || !sw_user_cd.equals(bean.getUser_cd_3())
								|| !sw_user_cd.equals(bean.getJob_work_user_cd()) || !sw_user_cd.equals(bean.getJob_work_user_cd_1()) || !sw_user_cd.equals(bean.getJob_work_user_cd_2()) || !sw_user_cd.equals(bean.getJob_work_user_cd_3())
										) ){
					beanList.remove(i);i--;continue;
				}
			}
			
			if("Y".equals(lk_sort_yn)){
				return CommonUtil.toCtmJobLkSort(beanList, this.getActJobLkList(paramMap));
			}
			
		}catch(Exception e){
			logger.error("[getActJobList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}

	public List<CtmJobCondOutBean> getActJobCondOutList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobCondOutBean> beanList = new ArrayList<CtmJobCondOutBean>();
		try{
			String s_act_yn = CommonUtil.isNull(paramMap.get("s_act_yn"));
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(s_data_center);
			
			Map<String,List<CtmJobCondOutBean>> mJobAct = CtmEmDb.getInstance().getActJobCondOutList(paramMap, ctmInfo.getAct_net_nm());
			List<String> keys = CommonUtil.getKeys(mJobAct.keySet());
			for(int i=0;i<keys.size();i++) beanList.addAll(mJobAct.get(keys.get(i)));
			
			//info
			String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
			
			if(!"Y".equals(s_act_yn)){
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
				sql.append("\n 	t.order_ymd ");
				sql.append("\n 	,t.order_id ");
				sql.append("\n 	,t1.cond_name ");
				sql.append("\n 	,t1.odate ");
				sql.append("\n 	,t1.sign ");
				sql.append("\n 	,t1.isn_ ");
				sql.append("\n 	,t.appl_name,t.group_name,t.job_name ");
				sql.append("\n 	,(case when t.node_id is not null and length(t.node_id)>0 and t.node_id<>' ' then t.node_id else t.data_center end) as node_id ");
				sql.append("\n from ctm_job_act t ");
				sql.append("\n  				left outer join ctm_job_act_cond_o t1 on 1=1 and t.data_center=t1.data_center and t.order_ymd=t1.order_ymd and t.order_id=t1.order_id ");
				
				sql.append("\n where 1=1 ");
				sql.append("\n and t1.order_id is not null ");
				sql.append("\n and t.data_center = '"+s_data_center+"' ");
				
				if(!"".equals(s_order_ymd)) sql.append("\n and t.order_ymd = '"+s_order_ymd.replaceAll("'", "''")+"' ");
				if(!"".equals(s_order_id)) sql.append("\n and t.order_id = '"+s_order_id.replaceAll("'", "''")+"' ");
				
				if("N".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '0' ");
				if("Y".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '1' ");
				if("N".equals(s_critical_yn)) sql.append("\n and t.critical = '0' ");
				if("Y".equals(s_critical_yn)) sql.append("\n and t.critical = '1' ");
				
				if(!"".equals(s_job_work)) sql.append("\n and t.appl_name = ? ");
				if(!"".equals(s_job_grp)) sql.append("\n and t.group_name = ? ");
				
				if("N".equals(s_confirm_yn)) sql.append("\n and not(t.status = 'Wait User) ");
				if("Y".equals(s_confirm_yn)) sql.append("\n and t.status = 'Wait User' ");
				if("N".equals(s_hold_yn)) sql.append("\n and not(t.state is not null and t.state like 'Held%') ");
				if("Y".equals(s_hold_yn)) sql.append("\n and t.state is not null and t.state like 'Held%' ");
				if("N".equals(s_del_yn)) sql.append("\n and not(t.state is not null and t.state = 'Deleted') ");
				if("Y".equals(s_del_yn)) sql.append("\n and t.state is not null and t.state = 'Deleted' ");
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
				
				if(!"".equals(s_job_id)) sql.append("\n and t.job_name = ? ");
				if(!"".equals(sl_job_id)) sql.append("\n and t.job_name like ''||?||'%' ");
				if(!"".equals(s_job_ids)){
					String[] aTmp = s_job_ids.split("\n");
					String sTmp = "";
					for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
						if(!"".equals(sTmp)) sTmp+=",";
						sTmp+="?";
					}
					sql.append("\n and t.job_name in ( "+sTmp+" )");
				}
				
				sql.append("\n ) t where 1=1 ");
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
					String key = CommonUtil.isNull(rs.getString("order_ymd"))+"_"+CommonUtil.isNull(rs.getString("order_id"));
					
					if(mJobAct.containsKey(key)) continue;
					
					CtmJobCondOutBean bean = new CtmJobCondOutBean();
					
					bean.setKey("__ctm_"+key);
					
					bean.setCond_name(CommonUtil.isNull(rs.getString("cond_name")));
					bean.setOdate(CommonUtil.isNull(rs.getString("odate")));
					bean.setSign(CommonUtil.isNull(rs.getString("sign")));
					
					bean.setIsn_(CommonUtil.isNull(rs.getString("isn_")));
					
					bean.setAppl_name(CommonUtil.isNull(rs.getString("appl_name")));
					bean.setGroup_name(CommonUtil.isNull(rs.getString("group_name")));
					bean.setJob_name(CommonUtil.isNull(rs.getString("job_name")));
					
					beanList.add(bean);
				}
			}
			
			Map<String,CtmJobBean> mJobInfo = null;
			Map<String,Set<String>> mJobMain = null;
			if(!"".equals(s_job_class)){
				mJobInfo = CtmWorks.getInstance().getCtmJobInfo(paramMap,"CTM");
				
				if( s_job_class.startsWith("M") ){
					mJobMain = CtmWorks.getInstance().getJobMain(s_data_center,s_job_class.replaceAll("M", ""));
				}
			}
			for(int i=0;i<beanList.size();i++){
				CtmJobCondOutBean bean = beanList.get(i);
				
				String job_class = "";
				String key_info = s_data_center+"_"+bean.getJob_name();
				if(mJobInfo !=null && mJobInfo.containsKey(key_info)){
					job_class = mJobInfo.get(key_info).getJob_class();
				}
				
				if( mJobMain!=null && !"".equals(s_job_class) ){
					if(s_job_class.startsWith("M")){
						if(!mJobMain.get("APPLC").contains(bean.getAppl_name()) 
								&& !mJobMain.get("GROUP").contains(bean.getGroup_name())
								&& !mJobMain.get("JOB").contains(bean.getJob_name())
								){
							beanList.remove(i);i--;continue;
						}
					}else{
						if( !s_job_class.equals(job_class) ){
							beanList.remove(i);i--;continue;
						}
					}
					
				}
			}
			
			
		}catch(Exception e){
			logger.error("[getActJobCondOutList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}

	public List<CtmJobCondInBean> getActJobCondInList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobCondInBean> beanList = new ArrayList<CtmJobCondInBean>();
		try{
			String s_act_yn = CommonUtil.isNull(paramMap.get("s_act_yn"));
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(s_data_center);
			
			Map<String,List<CtmJobCondInBean>> mJobAct = CtmEmDb.getInstance().getActJobCondInList(paramMap, ctmInfo.getAct_net_nm());
			List<String> keys = CommonUtil.getKeys(mJobAct.keySet());
			for(int i=0;i<keys.size();i++) beanList.addAll(mJobAct.get(keys.get(i)));
			
			//info
			String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
			
			if(!"Y".equals(s_act_yn)){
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
				sql.append("\n 	t.order_ymd ");
				sql.append("\n 	,t.order_id ");
				sql.append("\n 	,t1.cond_name ");
				sql.append("\n 	,t1.odate ");
				sql.append("\n 	,t1.and_or ");
				sql.append("\n 	,t1.parentheses ");
				sql.append("\n 	,t1.isn_ ");
				sql.append("\n 	,t.appl_name,t.group_name,t.job_name ");
				sql.append("\n 	,(case when t.node_id is not null and length(t.node_id)>0 and t.node_id<>' ' then t.node_id else t.data_center end) as node_id ");
				sql.append("\n from ctm_job_act t ");
				sql.append("\n  				left outer join ctm_job_act_cond_i t1 on 1=1 and t.data_center=t1.data_center and t.order_ymd=t1.order_ymd and t.order_id=t1.order_id ");
				
				sql.append("\n where 1=1 ");
				sql.append("\n and t1.order_id is not null ");
				sql.append("\n and t.data_center = '"+s_data_center+"' ");
				
				if(!"".equals(s_order_ymd)) sql.append("\n and t.order_ymd = '"+s_order_ymd.replaceAll("'", "''")+"' ");
				if(!"".equals(s_order_id)) sql.append("\n and t.order_id = '"+s_order_id.replaceAll("'", "''")+"' ");
				
				if("N".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '0' ");
				if("Y".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '1' ");
				if("N".equals(s_critical_yn)) sql.append("\n and t.critical = '0' ");
				if("Y".equals(s_critical_yn)) sql.append("\n and t.critical = '1' ");
				
				if(!"".equals(s_job_work)) sql.append("\n and t.appl_name = ? ");
				if(!"".equals(s_job_grp)) sql.append("\n and t.group_name = ? ");
				
				if("N".equals(s_confirm_yn)) sql.append("\n and not(t.status = 'Wait User) ");
				if("Y".equals(s_confirm_yn)) sql.append("\n and t.status = 'Wait User' ");
				if("N".equals(s_hold_yn)) sql.append("\n and not(t.state is not null and t.state like 'Held%') ");
				if("Y".equals(s_hold_yn)) sql.append("\n and t.state is not null and t.state like 'Held%' ");
				if("N".equals(s_del_yn)) sql.append("\n and not(t.state is not null and t.state = 'Deleted') ");
				if("Y".equals(s_del_yn)) sql.append("\n and t.state is not null and t.state = 'Deleted' ");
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
				
				if(!"".equals(s_job_id)) sql.append("\n and t.job_name = ? ");
				if(!"".equals(sl_job_id)) sql.append("\n and t.job_name like ''||?||'%' ");
				if(!"".equals(s_job_ids)){
					String[] aTmp = s_job_ids.split("\n");
					String sTmp = "";
					for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
						if(!"".equals(sTmp)) sTmp+=",";
						sTmp+="?";
					}
					sql.append("\n and t.job_name in ( "+sTmp+" )");
				}
				
				sql.append("\n ) t where 1=1 ");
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
					String key = CommonUtil.isNull(rs.getString("order_ymd"))+"_"+CommonUtil.isNull(rs.getString("order_id"));
					
					if(mJobAct.containsKey(key)) continue;
					
					CtmJobCondInBean bean = new CtmJobCondInBean();
					
					bean.setKey("__ctm_"+key);
					
					bean.setCond_name(CommonUtil.isNull(rs.getString("cond_name")));
					bean.setOdate(CommonUtil.isNull(rs.getString("odate")));
					bean.setAnd_or(CommonUtil.isNull(rs.getString("and_or")));
					bean.setParentheses(CommonUtil.isNull(rs.getString("parentheses")));
					
					bean.setIsn_(CommonUtil.isNull(rs.getString("isn_")));
					
					bean.setAppl_name(CommonUtil.isNull(rs.getString("appl_name")));
					bean.setGroup_name(CommonUtil.isNull(rs.getString("group_name")));
					bean.setJob_name(CommonUtil.isNull(rs.getString("job_name")));
					
					beanList.add(bean);
				}
			}
			
			Map<String,CtmJobBean> mJobInfo = null;
			Map<String,Set<String>> mJobMain = null;
			if(!"".equals(s_job_class)){
				mJobInfo = CtmWorks.getInstance().getCtmJobInfo(paramMap,"CTM");
				
				if( s_job_class.startsWith("M") ){
					mJobMain = CtmWorks.getInstance().getJobMain(s_data_center,s_job_class.replaceAll("M", ""));
				}
			}
			for(int i=0;i<beanList.size();i++){
				CtmJobCondInBean bean = beanList.get(i);
				
				String job_class = "";
				String key_info = s_data_center+"_"+bean.getJob_name();
				if(mJobInfo !=null && mJobInfo.containsKey(key_info)){
					job_class = mJobInfo.get(key_info).getJob_class();
				}
				
				if( mJobMain!=null && !"".equals(s_job_class) ){
					if(s_job_class.startsWith("M")){
						if(!mJobMain.get("APPLC").contains(bean.getAppl_name()) 
								&& !mJobMain.get("GROUP").contains(bean.getGroup_name())
								&& !mJobMain.get("JOB").contains(bean.getJob_name())
								){
							beanList.remove(i);i--;continue;
						}
					}else{
						if( !s_job_class.equals(job_class) ){
							beanList.remove(i);i--;continue;
						}
					}
					
				}
			}
			
		}catch(Exception e){
			logger.error("[getActJobCondInList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}

	public List<CtmJobSetVarBean> getActJobSetVarList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobSetVarBean> beanList = new ArrayList<CtmJobSetVarBean>();
		try{
			String s_act_yn = CommonUtil.isNull(paramMap.get("s_act_yn"));
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(s_data_center);
			
			Map<String,List<CtmJobSetVarBean>> mJobAct = CtmEmDb.getInstance().getActJobSetVarList(paramMap, ctmInfo.getAct_net_nm());
			List<String> keys = CommonUtil.getKeys(mJobAct.keySet());
			for(int i=0;i<keys.size();i++) beanList.addAll(mJobAct.get(keys.get(i)));
			
			if(!"Y".equals(s_act_yn)){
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
				sql.append("\n 	t.order_ymd ");
				sql.append("\n 	,t.order_id ");
				sql.append("\n 	,t1.var_name ");
				sql.append("\n 	,t1.var_value ");
				sql.append("\n 	,t1.isn_ ");
				sql.append("\n 	,(case when t.node_id is not null and length(t.node_id)>0 and t.node_id<>' ' then t.node_id else t.data_center end) as node_id ");
				sql.append("\n from ctm_job_act t ");
				sql.append("\n  				left outer join ctm_job_act_setvar t1 on 1=1 and t.data_center=t1.data_center and t.order_ymd=t1.order_ymd and t.order_id=t1.order_id ");
				
				sql.append("\n where 1=1 ");
				sql.append("\n and t1.order_id is not null ");
				sql.append("\n and t.data_center = '"+s_data_center+"' ");
				
				if(!"".equals(s_order_ymd)) sql.append("\n and t.order_ymd = '"+s_order_ymd.replaceAll("'", "''")+"' ");
				if(!"".equals(s_order_id)) sql.append("\n and t.order_id = '"+s_order_id.replaceAll("'", "''")+"' ");
				
				if("N".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '0' ");
				if("Y".equals(s_cyclic_yn)) sql.append("\n and t.cyclic = '1' ");
				if("N".equals(s_critical_yn)) sql.append("\n and t.critical = '0' ");
				if("Y".equals(s_critical_yn)) sql.append("\n and t.critical = '1' ");
				
				if(!"".equals(s_job_work)) sql.append("\n and t.appl_name = ? ");
				if(!"".equals(s_job_grp)) sql.append("\n and t.group_name = ? ");
				
				if("N".equals(s_confirm_yn)) sql.append("\n and not(t.status = 'Wait User) ");
				if("Y".equals(s_confirm_yn)) sql.append("\n and t.status = 'Wait User' ");
				if("N".equals(s_hold_yn)) sql.append("\n and not(t.state is not null and t.state like 'Held%') ");
				if("Y".equals(s_hold_yn)) sql.append("\n and t.state is not null and t.state like 'Held%' ");
				if("N".equals(s_del_yn)) sql.append("\n and not(t.state is not null and t.state = 'Deleted') ");
				if("Y".equals(s_del_yn)) sql.append("\n and t.state is not null and t.state = 'Deleted' ");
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
				
				if(!"".equals(s_job_id)) sql.append("\n and t.job_name = ? ");
				if(!"".equals(sl_job_id)) sql.append("\n and t.job_name like ''||?||'%' ");
				if(!"".equals(s_job_ids)){
					String[] aTmp = s_job_ids.split("\n");
					String sTmp = "";
					for(int i=0;i<aTmp.length && !"".equals(CommonUtil.isNull(aTmp[i]));i++){
						if(!"".equals(sTmp)) sTmp+=",";
						sTmp+="?";
					}
					sql.append("\n and t.job_name in ( "+sTmp+" )");
				}
				
				sql.append("\n ) t where 1=1 ");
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
					String key = CommonUtil.isNull(rs.getString("order_ymd"))+"_"+CommonUtil.isNull(rs.getString("order_id"));
					
					if(mJobAct.containsKey(key)) continue;
					
					CtmJobSetVarBean bean = new CtmJobSetVarBean();
					
					bean.setKey("__ctm_"+key);
					
					bean.setVar_name(CommonUtil.isNull(rs.getString("var_name")));
					bean.setVar_value(CommonUtil.isNull(rs.getString("var_value")));
					
					bean.setIsn_(CommonUtil.isNull(rs.getString("isn_")));
					
					beanList.add(bean);
				}
			}
			
		}catch(Exception e){
			logger.error("[getActJobSetVarList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}
	
	
	public List<CtmJobBean> getDocJobErrList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobBean> beanList = new ArrayList<CtmJobBean>();
		try{
			String s_doc_cd = CommonUtil.isNull(paramMap.get("s_doc_cd"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	m.doc_cd ");
			sql.append("\n 	,m.order_ymd ");
			sql.append("\n 	,m.order_id ");
			sql.append("\n 	,m.log_seq ");
			sql.append("\n 	,a.log_gb  ");
			sql.append("\n 	,a.log_msg ");
			sql.append("\n 	,a.err_act ");
			sql.append("\n 	,a.job_name ");
			sql.append("\n 	,a.description ");
			sql.append("\n 	,i.job_nm ");
			sql.append("\n 	,a.run_cnt  ");
			sql.append("\n 	,d.doc_etc_4 as data_center  ");
			sql.append("\n from ctm_doc_job_err m ");
			sql.append("\n  				left outer join ws_doc d on d.del_yn='N' and m.doc_cd=d.doc_cd ");
			sql.append("\n  				left outer join ctm_act_job_alarm a on d.doc_etc_4=a.data_center and m.order_ymd = a.order_ymd and m.order_id = a.order_id and m.log_seq = a.log_seq ");
			sql.append("\n  				left outer join ctm_job_info i on a.data_center=i.data_center and a.job_name = i.job_name ");
			
			sql.append("\n where 1=1 ");
			sql.append("\n and d.doc_cd is not null ");
			sql.append("\n and m.doc_cd = ? ");
			sql.append("\n ) t where 1=1 ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			ps.setString(1, s_doc_cd);
			rs = ps.executeQuery();
			
			while(rs.next()){
				CtmJobBean bean = new CtmJobBean();
				
				bean.setDoc_cd(CommonUtil.isNull(rs.getString("doc_cd")));
				bean.setData_center(CommonUtil.isNull(rs.getString("data_center")));
				bean.setOrder_ymd(CommonUtil.isNull(rs.getString("order_ymd")));
				bean.setOrder_id(CommonUtil.isNull(rs.getString("order_id")));
				bean.setLog_seq(CommonUtil.isNull(rs.getString("log_seq")));
				
				bean.setLog_gb(CommonUtil.isNull(rs.getString("log_gb")));
				bean.setLog_msg(CommonUtil.isNull(rs.getString("log_msg")));
				bean.setErr_act(CommonUtil.isNull(rs.getString("err_act")));
				bean.setRun_cnt(CommonUtil.isNull(rs.getString("run_cnt")));
				
				bean.setJob_name(CommonUtil.isNull(rs.getString("job_name")));
				bean.setDescription(CommonUtil.isNull(rs.getString("description")));
				
				bean.setJob_id(bean.getJob_name());
				bean.setJob_nm(bean.getDescription());
				if(!"".equals(CommonUtil.isNull(rs.getString("job_nm")))) bean.setJob_nm(CommonUtil.isNull(rs.getString("job_nm")));
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getDocJobErrList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}

	public List<CtmJobBean> getDocJobList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobBean> beanList = new ArrayList<CtmJobBean>();
		try{
			String s_doc_cd = CommonUtil.isNull(paramMap.get("s_doc_cd"));
			
			String s_doc_gb = CommonUtil.isNull(paramMap.get("s_doc_gb"));
			String s_approval_yn = CommonUtil.isNull(paramMap.get("s_approval_yn"));
			String apply_gb = CommonUtil.isNull(paramMap.get("apply_gb"));
			
			String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	m.doc_cd ");
			sql.append("\n 	,m.job_name ");
			sql.append("\n 	,m.description ");
			sql.append("\n 	,i.job_nm ");
			sql.append("\n 	,m.sched_table ");
			sql.append("\n 	,d.doc_etc_4 as data_center  ");
			sql.append("\n 	,d.doc_etc_1 as order_ymd  ");
			sql.append("\n 	,d.doc_etc_2 as act_flag  ");
			sql.append("\n 	,d.user_cd as doc_user_cd  ");
			sql.append("\n from ctm_doc_job m ");
			sql.append("\n  				left outer join ws_doc d on d.del_yn='N' and m.doc_cd=d.doc_cd ");
			sql.append("\n  				left outer join ctm_job_info i on d.doc_etc_4=i.data_center and m.job_name = i.job_name ");
			
			sql.append("\n where 1=1 ");
			if(!"".equals(s_doc_cd)) sql.append("\n and m.doc_cd = ? ");
			if(!"".equals(s_doc_gb)) sql.append("\n and d.doc_cd is not null and d.doc_gb ='"+s_doc_gb+"' ");
			
			if(!"".equals(s_data_center)) sql.append("\n and d.doc_etc_4 = '"+s_data_center+"' ");
			if(!"".equals(s_order_ymd)) sql.append("\n and d.doc_etc_1 = '"+s_order_ymd+"' ");
			
			if("N".equals(s_approval_yn)) sql.append("\n and not(d.doc_cd is not null and d.doc_state = '02') ");
			if("Y".equals(s_approval_yn)) sql.append("\n and d.doc_cd is not null and d.doc_state = '02' ");
			if("AY".equals(apply_gb) ) sql.append("\n and m.apply_date is not null ");
			if("AN".equals(apply_gb) ) sql.append("\n and m.apply_date is null ");
			
			sql.append("\n ) t where 1=1 ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			if(!"".equals(s_doc_cd)) ps.setString(1, s_doc_cd);
			rs = ps.executeQuery();
			
			while(rs.next()){
				CtmJobBean bean = new CtmJobBean();
				
				bean.setDoc_cd(CommonUtil.isNull(rs.getString("doc_cd")));
				bean.setSched_table(CommonUtil.isNull(rs.getString("sched_table")));
				
				bean.setVer_seq("");
				bean.setJob_name(CommonUtil.isNull(rs.getString("job_name")));
				bean.setDescription(CommonUtil.isNull(rs.getString("description")));
				
				bean.setJob_id(bean.getJob_name());
				bean.setJob_nm(bean.getDescription());
				if(!"".equals(CommonUtil.isNull(rs.getString("job_nm")))) bean.setJob_nm(CommonUtil.isNull(rs.getString("job_nm")));
				
				bean.setData_center(CommonUtil.isNull(rs.getString("data_center")));
				bean.setOrder_ymd(CommonUtil.isNull(rs.getString("order_ymd")));
				bean.setAct_flag(CommonUtil.isNull(rs.getString("act_flag")));
				bean.setDoc_user_cd(CommonUtil.isNull(rs.getString("doc_user_cd")));
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getDocJobList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}

	public Map<String,CtmJobBean> getDocJobUdtList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		Map<String,CtmJobBean> mBean = new LinkedHashMap<String,CtmJobBean>();
		try{
			String s_doc_cd = CommonUtil.isNull(paramMap.get("s_doc_cd"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	m.doc_cd ");
			sql.append("\n 	,m.job_name ");
			sql.append("\n 	,m.memname ");
			sql.append("\n 	,m.mem_lib ");
			sql.append("\n 	,m.cmd_line ");
			sql.append("\n 	,m.owner ");
			sql.append("\n 	,m.from_time ");
			sql.append("\n 	,m.to_time ");
			sql.append("\n 	,d.doc_etc_4 as data_center  ");
			sql.append("\n from ctm_doc_udt m ");
			sql.append("\n  				left outer join ws_doc d on m.doc_cd=d.doc_cd ");
			
			sql.append("\n where 1=1 ");
			sql.append("\n and m.doc_cd = ? ");
			if(!"".equals(s_job_id)) sql.append("\n and m.job_name = '"+s_job_id.replaceAll("'", "''")+"' ");
			sql.append("\n ) t where 1=1 ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			ps.setString(1, s_doc_cd);
			rs = ps.executeQuery();
			
			while(rs.next()){
				CtmJobBean bean = new CtmJobBean();
				
				bean.setDoc_cd(CommonUtil.isNull(rs.getString("doc_cd")));
				bean.setData_center(CommonUtil.isNull(rs.getString("data_center")));
				bean.setJob_name(CommonUtil.isNull(rs.getString("job_name")));
				
				bean.setMemname(CommonUtil.isNull(rs.getString("memname")));
				bean.setMem_lib(CommonUtil.isNull(rs.getString("mem_lib")));
				bean.setCmd_line(CommonUtil.isNull(rs.getString("cmd_line")));
				bean.setOwner(CommonUtil.isNull(rs.getString("owner")));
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
				
				mBean.put(bean.getJob_name(), bean);
			}
			
		}catch(Exception e){
			logger.error("[getDocJobUdtList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return mBean;
	}

	public List<CtmJobCondInBean> getDocJobUdtCondInList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobCondInBean> beanList = new ArrayList<CtmJobCondInBean>();
		try{
			String s_doc_cd = CommonUtil.isNull(paramMap.get("s_doc_cd"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	m.isn_ ");
			sql.append("\n 	,m.cond_name ");
			sql.append("\n 	,m.odate ");
			sql.append("\n 	,m.and_or ");
			sql.append("\n from ctm_doc_udt_cond_i m ");
			sql.append("\n where 1=1 ");
			sql.append("\n and m.doc_cd = ? ");
			if(!"".equals(s_job_id)) sql.append("\n and m.job_name = '"+s_job_id.replaceAll("'", "''")+"' ");
			sql.append("\n ) t where 1=1 ");
			sql.append("\n order by isn_ ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			ps.setString(1, s_doc_cd);
			rs = ps.executeQuery();
			
			while(rs.next()){
				CtmJobCondInBean bean = new CtmJobCondInBean();
				
				bean.setCond_name(CommonUtil.isNull(rs.getString("cond_name")));
				bean.setOdate(CommonUtil.isNull(rs.getString("odate")));
				bean.setAnd_or(CommonUtil.isNull(rs.getString("and_or")));
				
				bean.setIsn_(CommonUtil.isNull(rs.getString("isn_")));
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getDocJobUdtCondInList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}

	public List<CtmJobSetVarBean> getDocJobUdtSetVarList(Map<String, Object> paramMap){
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		StringBuffer sql = new StringBuffer();
		
		List<CtmJobSetVarBean> beanList = new ArrayList<CtmJobSetVarBean>();
		try{
			String s_doc_cd = CommonUtil.isNull(paramMap.get("s_doc_cd"));
			String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
			
			conn = this.getConnetion();
			
			sql.setLength(0);
			sql.append("\n select * from (  ");
			sql.append("\n select   ");
			sql.append("\n 	m.isn_ ");
			sql.append("\n 	,m.var_name ");
			sql.append("\n 	,m.var_value ");
			sql.append("\n from ctm_doc_udt_setvar m ");
			sql.append("\n where 1=1 ");
			sql.append("\n and m.doc_cd = ? ");
			if(!"".equals(s_job_id)) sql.append("\n and m.job_name = '"+s_job_id.replaceAll("'", "''")+"' ");
			sql.append("\n ) t where 1=1 ");
			sql.append("\n order by isn_ ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(), ResultSet.TYPE_FORWARD_ONLY, ResultSet.CONCUR_READ_ONLY);
			ps.setString(1, s_doc_cd);
			rs = ps.executeQuery();
			
			while(rs.next()){
				CtmJobSetVarBean bean = new CtmJobSetVarBean();
				
				bean.setVar_name(CommonUtil.isNull(rs.getString("var_name")));
				bean.setVar_value(CommonUtil.isNull(rs.getString("var_value")));
				bean.setIsn_(CommonUtil.isNull(rs.getString("isn_")));
				
				beanList.add(bean);
			}
			
		}catch(Exception e){
			logger.error("[getDocJobUdtSetVarList] : ", e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return beanList;
	}
	
	public void prcActJobLogUser(String logdate,String logtime,String keystmp
									,String data_center, String order_ymd, String order_id, String log_gb, String job_name, String user_cd
									 ){
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
				
			sql.setLength(0);
			sql.append("\n insert into ctm_job_act_log_user (data_center,logdate,logtime,keystmp,order_id ,order_ymd,message,job_name,user_cd)	");
			sql.append("\n values(	?,?,?,?,? ,?,?,?,? ) ");
			ps = conn.prepareStatement(sql.toString());
			int n = 0;
			
			ps.setString(++n,data_center );
			ps.setString(++n,logdate );
			ps.setString(++n,logtime );
			ps.setString(++n,keystmp );
			ps.setString(++n,order_id );
			
			ps.setString(++n,order_ymd );
			ps.setString(++n,CommonUtil.getMessage("JOB.LOG.GB."+log_gb) );
			ps.setString(++n,job_name );
			ps.setString(++n,user_cd );
				
			ps.executeUpdate();
			
		}catch(Exception e){
			logger.error("[prcActJobLogUser] : ", e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}
}
