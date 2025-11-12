package com.ghayoun.site.hana;

import java.sql.*;
import java.io.*;
import java.util.*;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;
import java.text.*;
import java.net.*;

import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.common.util.*;
import com.ghayoun.ctm.CtmExe;
import com.ghayoun.works.domain.*;
import com.ghayoun.works.service.*;

import com.ghayoun.mina.*;

public class Hana {
	private static final Hana hana = new Hana();
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private Hana(){
		
	}
	
	public static Hana getInstance(){
		return hana;
	}
	
	public void syncInsa(Map<String, Object> rMap){
		Connection conn = null;
		Connection connW = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			String[] syncDepts = CommonUtil.getMessage("HANA.INSA.DEPT").split(",");
				
			MetaDbBean metaDbBean = CommonUtil.getMetaDbDetail("INSA");
			conn = DbUtil.getConnection(
					metaDbBean.getDb_gb()
					, metaDbBean.getDb_url()
					, Integer.parseInt(metaDbBean.getDb_port())
					, metaDbBean.getDb_inst()
					, metaDbBean.getDb_user_id()
					, metaDbBean.getDb_user_pw()
					, metaDbBean.getDb_charset()
					);
			
			connW = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			connW.setAutoCommit(false);
			
			//dept
			sql.setLength(0);
			sql.append( "\n update ws_dept  ");
			sql.append( "\n set del_yn = 'Y' ");
			sql.append( "\n where 1=1 ");
			sql.append( "\n and dept_cd <> '00' and length(dept_cd) <> 14 ");
			ps = connW.prepareStatement(sql.toString());
			ps.executeUpdate();
			ps.close();ps = null;
			
			sql.setLength(0);
			sql.append( "\n select distinct ");
			sql.append( "\n dept_code as dept_cd ");
			sql.append( "\n ,dept_name as dept_nm ");
			sql.append( "\n from dbo.insa_user ");
			sql.append( "\n where 1=1 ");
			sql.append( "\n and work_dt = convert(varchar, getdate(), 112) ");
			sql.append( "\n and user_status = 1 ");
			sql.append( "\n and dept_code in ( ");
			for(int i=0;i<syncDepts.length;i++){
				if(i>0) sql.append( ",");
				sql.append( "?");
			}
			sql.append( "\n ) ");
			
			ps = conn.prepareStatement(sql.toString());
			for(int i=0;i<syncDepts.length;i++){
				ps.setString(i+1, CommonUtil.isNull(syncDepts[i]));
			}
			rs = ps.executeQuery();
			List<Map<String,String>> deptList = new ArrayList<Map<String,String>>(); 
			while(rs.next()){
				Map<String,String> mTmp = new HashMap<String,String>();
				mTmp.put("dept_cd", CommonUtil.isNull(rs.getString("dept_cd")));
				mTmp.put("dept_nm", CommonUtil.isNull(rs.getString("dept_nm")));
				deptList.add(mTmp);
			}
			ps.close();ps = null;
			rs.close();rs=null;
			
			for(int i=0;i<deptList.size();i++){
				String dept_cd = deptList.get(i).get("dept_cd");
				String dept_nm = deptList.get(i).get("dept_nm");
				boolean bChk = false;
				
				sql.setLength(0);
				sql.append( "\n select count(1) as cnt from ws_dept ");
				sql.append( "\n where dept_cd = '"+dept_cd+"' ");
				ps = connW.prepareStatement(sql.toString());
				rs = ps.executeQuery();
				if(rs.next() && rs.getInt("cnt")>0) bChk = true;
				ps.close();ps = null;
				rs.close();rs=null;
				
				if(bChk){
					sql.setLength(0);
					sql.append( "\n update ws_dept ");
					sql.append( "\n set dept_nm = '"+dept_nm+"' ");
					sql.append( "\n ,del_yn = 'N' ");
					sql.append( "\n ,udt_date = current_timestamp ");
					sql.append( "\n ,udt_user_cd = 'SYSTEM' ");
					sql.append( "\n ,udt_user_ip = '0.0.0.0' ");
					sql.append( "\n where dept_cd = '"+dept_cd+"' ");
				}else{
					sql.setLength(0);
					sql.append( "\n insert into ws_dept( ");
					sql.append( "\n dept_cd,dept_nm,ins_date,ins_user_cd,ins_user_ip ");
					sql.append( "\n )values( '"+dept_cd+"','"+dept_nm+"',current_timestamp,'SYSTEM','0.0.0.0') ");
				}
				ps = connW.prepareStatement(sql.toString());
				ps.executeUpdate();
				ps.close();ps = null;
			}
			logger.info("syncInsa Dept Complete >> "+deptList.size());
			
			//duty
			sql.setLength(0);
			sql.append( "\n update ws_duty  ");
			sql.append( "\n set del_yn = 'Y' ");
			sql.append( "\n where 1=1 ");
			sql.append( "\n and duty_cd <> '00' and length(duty_cd) <> 14 ");
			ps = connW.prepareStatement(sql.toString());
			ps.executeUpdate();
			ps.close();ps = null;
			
			sql.setLength(0);
			sql.append( "\n select   ");
			sql.append( "\n position_id as duty_cd ");
			sql.append( "\n ,position_name as duty_nm ");
			sql.append( "\n from dbo.insa_position ");
			sql.append( "\n where 1=1 ");
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			List<Map<String,String>> dutyList = new ArrayList<Map<String,String>>(); 
			while(rs.next()){
				Map<String,String> mTmp = new HashMap<String,String>();
				mTmp.put("duty_cd", CommonUtil.isNull(rs.getString("duty_cd")));
				mTmp.put("duty_nm", CommonUtil.isNull(rs.getString("duty_nm")));
				
				dutyList.add(mTmp);
			}
			ps.close();ps = null;
			rs.close();rs=null;
			
			for(int i=0;i<dutyList.size();i++){
				String duty_cd = dutyList.get(i).get("duty_cd");
				String duty_nm = dutyList.get(i).get("duty_nm");
				boolean bChk = false;
				
				sql.setLength(0);
				sql.append( "\n select count(1) as cnt from ws_duty ");
				sql.append( "\n where duty_cd = '"+duty_cd+"' ");
				ps = connW.prepareStatement(sql.toString());
				rs = ps.executeQuery();
				if(rs.next() && rs.getInt("cnt")>0) bChk = true;
				ps.close();ps = null;
				rs.close();rs=null;
				
				if(bChk){
					sql.setLength(0);
					sql.append( "\n update ws_duty ");
					sql.append( "\n set duty_nm = '"+duty_nm+"' ");
					sql.append( "\n ,del_yn = 'N' ");
					sql.append( "\n ,udt_date = current_timestamp ");
					sql.append( "\n ,udt_user_cd = 'SYSTEM' ");
					sql.append( "\n ,udt_user_ip = '0.0.0.0' ");
					sql.append( "\n where duty_cd = '"+duty_cd+"' ");
				}else{
					sql.setLength(0);
					sql.append( "\n insert into ws_duty( ");
					sql.append( "\n duty_cd,duty_nm,ins_date,ins_user_cd,ins_user_ip ");
					sql.append( "\n )values( '"+duty_cd+"','"+duty_nm+"',current_timestamp,'SYSTEM','0.0.0.0') ");
				}
				ps = connW.prepareStatement(sql.toString());
				ps.executeUpdate();
				ps.close();ps = null;
			}
			logger.info("syncInsa Duty Complete >> "+dutyList.size());
			
			
			//user
			//sql.setLength(0);
			//sql.append( "\n update ws_user  ";
			//sql.append( "\n set del_yn = 'Y' ";
			//sql.append( "\n where 1=1 ";
			//sql.append( "\n and user_id = user_cd ";
			//sql.append( "\n and user_cd not in ('SYSTEM','API') ";
			//ps = connW.prepareStatement(sql);
			//ps.executeUpdate();
			//ps.close();ps = null;
			
			sql.setLength(0);
			sql.append( "\n select   ");
			sql.append( "\n t1.emp_no as user_id ");
			sql.append( "\n ,t1.emp_name as user_nm ");
			sql.append( "\n ,t1.dept_code as dept_cd ");
			sql.append( "\n ,t2.position_id as duty_cd ");
			sql.append( "\n ,t1.hp_no as user_hp ");
			sql.append( "\n ,t1.email as user_email ");
			sql.append( "\n from dbo.insa_user t1, dbo.insa_position t2 ");
			sql.append( "\n where 1=1 ");
			sql.append( "\n and t1.emp_no not in ('SYSTEM','API') ");
			sql.append( "\n and t1.work_dt = convert(varchar, getdate(), 112) ");
			sql.append( "\n and t1.user_status = 1 ");
			sql.append( "\n and t1.position_name = t2.position_name ");
			sql.append( "\n and t1.dept_code in ( ");
			for(int i=0;i<syncDepts.length;i++){
				if(i>0) sql.append( ",");
				sql.append( "?");
			}
			sql.append( "\n ) ");
			
			ps = conn.prepareStatement(sql.toString());
			for(int i=0;i<syncDepts.length;i++){
				ps.setString(i+1, CommonUtil.isNull(syncDepts[i]));
			}
			rs = ps.executeQuery();
			List<Map<String,String>> userList = new ArrayList<Map<String,String>>(); 
			while(rs.next()){
				Map<String,String> mTmp = new HashMap<String,String>();
				mTmp.put("user_id", CommonUtil.isNull(rs.getString("user_id")));
				mTmp.put("user_nm", CommonUtil.isNull(rs.getString("user_nm")));
				mTmp.put("dept_cd", CommonUtil.isNull(rs.getString("dept_cd")));
				mTmp.put("duty_cd", CommonUtil.isNull(rs.getString("duty_cd")));
				mTmp.put("user_hp", CommonUtil.getOnlyNum(rs.getString("user_hp")));
				mTmp.put("user_email", CommonUtil.isNull(rs.getString("user_email")));
				
				userList.add(mTmp);
			}
			ps.close();ps = null;
			rs.close();rs=null;
			
			for(int i=0;i<userList.size();i++){
				String user_id = userList.get(i).get("user_id");
				String user_nm = userList.get(i).get("user_nm");
				String dept_cd = userList.get(i).get("dept_cd");
				String duty_cd = userList.get(i).get("duty_cd");
				String user_hp = userList.get(i).get("user_hp");
				String user_email = userList.get(i).get("user_email");
				boolean bChk = false;
				
				sql.setLength(0);
				sql.append( "\n select count(1) as cnt from ws_user ");
				sql.append( "\n where del_yn='N' and user_id<>user_cd and user_id = '"+user_id+"' ");
				ps = connW.prepareStatement(sql.toString());
				rs = ps.executeQuery();
				if(rs.next() && rs.getInt("cnt")>0) bChk = true;
				ps.close();ps = null;
				rs.close();rs=null;
				if(bChk) continue;
				
				sql.setLength(0);
				sql.append( "\n select count(1) as cnt from ws_user ");
				sql.append( "\n where user_cd = '"+user_id+"' ");
				ps = connW.prepareStatement(sql.toString());
				rs = ps.executeQuery();
				if(rs.next() && rs.getInt("cnt")>0) bChk = true;
				ps.close();ps = null;
				rs.close();rs=null;
				
				if(bChk){
					sql.setLength(0);
					sql.append( "\n update ws_user ");
					sql.append( "\n set user_nm = '"+user_nm+"' ");
					sql.append( "\n ,dept_cd = '"+dept_cd+"' ");
					sql.append( "\n ,duty_cd = '"+duty_cd+"' ");
					sql.append( "\n ,user_hp = '"+CommonUtil.toCrypEnc(user_hp)+"' ");
					sql.append( "\n ,user_email = '"+CommonUtil.toCrypEnc(user_email)+"' ");
					sql.append( "\n ,del_yn = 'N' ");
					sql.append( "\n ,udt_date = current_timestamp ");
					sql.append( "\n ,udt_user_cd = 'SYSTEM' ");
					sql.append( "\n ,udt_user_ip = '0.0.0.0' ");
					sql.append( "\n where user_cd = '"+user_id+"' ");
				}else{
					sql.setLength(0);
					sql.append( "\n insert into ws_user( ");
					sql.append( "\n user_cd, user_id, user_pw, user_nm ");
					sql.append( "\n ,dept_cd, duty_cd ");
					sql.append( "\n ,user_hp,user_email ");
					sql.append( "\n ,user_gb, ins_date,ins_user_cd,ins_user_ip ");
					sql.append( "\n )values(  ");
					sql.append( "\n '"+user_id+"', '"+user_id+"','"+CommonUtil.toSha256(user_id,"")+"','"+user_nm+"' ");
					sql.append( "\n ,'"+dept_cd+"','"+duty_cd+"' ");
					sql.append( "\n ,'"+CommonUtil.toCrypEnc(user_hp)+"','"+CommonUtil.toCrypEnc(user_email)+"' ");
					sql.append( "\n ,'01',current_timestamp,'SYSTEM','0.0.0.0' ");
					sql.append( "\n ) ");
				}
				ps = connW.prepareStatement(sql.toString());
				ps.executeUpdate();
				ps.close();ps = null;
			}
			logger.info("syncInsa User Complete >> "+userList.size());
			
			connW.commit();
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
		}catch(Exception e){
			try{if(connW!=null) connW.rollback();}catch(Exception ee){}
			logger.error("syncInsa Exception] : " + e);
			
			rMap.put("r_code", "-1");
			rMap.put("r_msgcode", "ERROR.01");
			rMap.put("r_msg",e.getMessage());
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
			try{if(connW!=null) connW.close();connW=null;}catch(Exception e){}
		}
	}
	
	public void sendSMS(String user_hp, String msg) throws Exception{
		Connection conn = null;
		PreparedStatement ps = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			MetaDbBean metaDbBean = CommonUtil.getMetaDbDetail("SMS");
			conn = DbUtil.getConnection(
					metaDbBean.getDb_gb()
					, metaDbBean.getDb_url()
					, Integer.parseInt(metaDbBean.getDb_port())
					, metaDbBean.getDb_inst()
					, metaDbBean.getDb_user_id()
					, metaDbBean.getDb_user_pw()
					, metaDbBean.getDb_charset()
					);
			
			sql.setLength(0);
			sql.append( "\n insert into SC_TRAN( ");
			sql.append( "\n TR_NUM, TR_SENDDATE, TR_SENDSTAT, TR_MSGTYPE ");
			sql.append( "\n ,TR_PHONE, TR_CALLBACK, TR_MSG");
			sql.append( "\n )values(  ");
			sql.append( "\n SC_TRAN_SEQ.nextval, sysdate,'0','0' ");
			sql.append( "\n ,?, ?, ? ");
			sql.append( "\n ) ");
			ps = conn.prepareStatement(sql.toString());
			ps.setString(1, user_hp);
			ps.setString(2, CommonUtil.getMessage("SITE.PHONE"));
			ps.setString(3, msg);
			ps.executeUpdate();
			
		}catch(Exception e){
			logger.error("sendSMS Exception] : " + e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
	}
	
	public void sendEmail(String user_email, String msg) throws Exception{
		try{
			
		}catch(Exception e){
			logger.error("sendEmail Exception] : " + e);
		}
	}

	public void sendMsg(String user_id, String msg) throws Exception{
		
		Socket 				sk	= 	null;
		OutputStream 		os		=	null;
		String sMsg = "";
		try{
			sMsg = "09"; //하나세상인지 오피스인지 구분
			
			sk = new Socket();
			sk.connect(new InetSocketAddress(CommonUtil.getMessage("SITE.MSG.IP")
					,Integer.parseInt(CommonUtil.getMessage("SITE.MSG.PORT")))
			,10000);
			
			os = sk.getOutputStream();
			BufferedWriter bw = new BufferedWriter(new OutputStreamWriter(os,"EUC-KR"));
			bw.write(sMsg);
			bw.flush();
			bw.close();
			
		}catch(Exception e){
			logger.error("sendMsg Exception] : " + e);
		}finally{
			try {if(os!=null){os.close();os=null;} }catch(Exception e) {} 
			try {if(sk!=null){sk.close();sk=null;} }catch(Exception e) {} 
		}
	}
	
}
