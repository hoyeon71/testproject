package com.ghayoun.my;

import java.sql.*;
import java.io.*;
import java.util.*;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;
import java.text.*;

import javax.servlet.http.HttpServletRequest;

import net.schmizz.sshj.SSHClient;
import net.schmizz.sshj.common.*;
import net.schmizz.sshj.connection.channel.direct.Session;
import net.schmizz.sshj.connection.channel.direct.Session.Command;
import net.schmizz.sshj.transport.verification.PromiscuousVerifier;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.google.gson.*;

import com.ghayoun.common.util.*;
import com.ghayoun.ctm.CtmExe;
import com.ghayoun.works.domain.*;
import com.ghayoun.works.service.*;

public class MyInfo {
	private static final MyInfo myInfo = new MyInfo();
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private MyInfo(){
		
	}
	
	public static MyInfo getInstance(){
		return myInfo;
	}
	
	public void prcQhost(){
		Connection conn = null;
		PreparedStatement ps = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			sql.setLength(0);
			sql.append( "\n update ws_custom_code set c_etc_1 = '"+CommonUtil.getMessage("init.host")+"' ");
			sql.append( "\n where 1=1 ");
			sql.append( "\n and c_gb='S_CD' ");
			if("DR".equals(CommonUtil.getMessage("SYSTEM.GB"))){
				sql.append( "\n and c_cd='Q_HOST_DR' ");
			}else{
				sql.append( "\n and c_cd='Q_HOST' ");
			}
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			ps.executeUpdate();
			
		}catch(Exception e){
			logger.error("[prcQhost Exception] : " + e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
	}
	
	public boolean isQ(){
		boolean bChk = false;
			
		String q_job_yn = CommonUtil.getMessage("Q_JOB_YN");
		
		if( "Y".equals(q_job_yn) ){
			
			String cur_host = CommonUtil.getMessage("init.host");
			
			
			String q_host = "";
			if("DR".equals(CommonUtil.getMessage("SYSTEM.GB"))){
				q_host = CommonUtil.getCustomCodeSV("Q_HOST_DR");
			}else{
				q_host = CommonUtil.getCustomCodeSV("Q_HOST");
			}
			
			if(!"".equals(cur_host) && !"".equals(q_host) && cur_host.equals(q_host) ) bChk = true;
			//bChk = true; 
		}
		
		return bChk;
	}
	
	public boolean isAgLive(String cmd_node){
		boolean bChk = false;
		
		try{
			bChk = MyExe.getInstance().getAgstat(cmd_node);
		}catch(Exception e){
			logger.error("[isAgLive Exception]["+cmd_node+"] : " + e);
		}
		
		return bChk;
	}
	
	public String getSysout(String view_gb, String job_gb, String order_ymd, String job_id, String run_cnt){
		String output = "";
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			String sysout = "";
			String sysout_yn = "";
			String cmd_node_r = "";
			String cmd_node_r_h = "";
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
				
			sql.setLength(0);
			sql.append( "\n select  ");
			sql.append( "\n 	t1.cmd_node_r as cmd_node_r, t2.cmd_node_r as cmd_node_r_h ");
			sql.append( "\n 	,t2.sysout_yn, t3.sysout ");
			sql.append( "\n from ws_act_job t1 ");
			sql.append( "\n left outer join ws_act_job_his t2 on t1.order_ymd=t2.order_ymd and t1.job_id=t2.job_id and t2.run_cnt="+run_cnt+" ");
			sql.append( "\n left outer join ws_act_job_sysout t3 on t3.order_ymd=t2.order_ymd and t3.job_id=t2.job_id and t3.run_cnt=t2.run_cnt ");
			sql.append( "\n where 1=1 ");
			sql.append( "\n and t1.order_ymd = '"+order_ymd+"' ");
			sql.append( "\n and t1.job_id = '"+job_id+"' ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			if(rs.next()){
				cmd_node_r = CommonUtil.isNull(rs.getString("cmd_node_r"));
				cmd_node_r_h = CommonUtil.isNull(rs.getString("cmd_node_r_h"));
				sysout_yn = CommonUtil.isNull(rs.getString("sysout_yn"));
				sysout = CommonUtil.isNull(rs.getString("sysout"));
				InputStream is = new ByteArrayInputStream(sysout.getBytes());

				// read it with BufferedReader
				BufferedReader br = new BufferedReader(new InputStreamReader(is));
				StringBuffer sb = new StringBuffer();
				String line = null;
				while((line = br.readLine())!=null)
				{	
					
					line = CommonUtil.isNull(CommonUtil.toCharsetMatchDec(line, "UTF-8"));
					if(line.indexOf("stty") > -1 || line.indexOf("Permisson denied") > -1) {
					}else {
						sb.append(line+"\n");
					}
					
				}
				
				sysout = sb.toString().trim();
			}
			
			if("Y".equals(sysout_yn)){
				if("".equals(sysout)) output = "Sysout is empty or Sysout cleared as limited day";
				else output = sysout;
				
				if("O".equals(view_gb)){
					output = CommonUtil.getSysoutOnly(output);
				}else{
					output = "##==== ["+cmd_node_r_h+"] Sysout From Sync ====##\n\n"+output;
				}
			}else if(!"".equals(cmd_node_r_h)){
				output = MyExe.getInstance().getSysout(job_gb, cmd_node_r_h, order_ymd, job_id, run_cnt);
				
				if("O".equals(view_gb)){
					output = CommonUtil.getSysoutOnly(output);
				}else{
					output = "##==== ["+cmd_node_r_h+"] Sysout From Util ====##\n\n"+output;
				}
			}else if(!"".equals(cmd_node_r)){
				output = MyExe.getInstance().getSysout(job_gb, cmd_node_r, order_ymd, job_id, run_cnt);
				
				if("O".equals(view_gb)){
					output = CommonUtil.getSysoutOnly(output);
				}else{
					output = "##==== ["+cmd_node_r+"] Sysout From Util ====##\n\n"+output;
				}
			}
			
		}catch(Exception e){
			output = e.getMessage();
			logger.error("[getSysout Exception] : " + e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return output;
	}

	public Map<String,String> getWorkout(String gb, String order_ymd, String job_id, String run_cnt){
		Map<String,String> mOut = new HashMap<String,String>();
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			String file_path = "";
			String file_nm = "";
			
			String cmd_node_r = "";
			String cmd_node_r_h = "";
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			
			JobBean jobBean = new JobBean();
			
			if(!"".equals(order_ymd)){
				sql.setLength(0);
				sql.append( "\n select  ");
				sql.append( "\n 	t1.cmd_node_r as cmd_node_r, t2.cmd_node_r as cmd_node_r_h ");
				sql.append( "\n 	,t1.cmd_path as cmd_path, t1.cmd as cmd ");
				sql.append( "\n 	,t.job_work,t1.job_id, t1.order_ymd, t1.run_cnt,t1.start_date ");
				sql.append( "\n from ws_act_job t1 ");
				sql.append( "\n left outer join ws_job_info t on t1.job_id = t.job_id and t1.ver_seq = t.ver_seq ");
				sql.append( "\n left outer join ws_act_job_his t2 on t1.order_ymd=t2.order_ymd and t1.job_id=t2.job_id and t2.run_cnt="+run_cnt+" ");
				sql.append( "\n where 1=1 ");
				sql.append( "\n and t1.order_ymd = '"+order_ymd.replaceAll("'", "''")+"' ");
				sql.append( "\n and t1.job_id = '"+job_id.replaceAll("'", "''")+"' ");
			}else{
				sql.setLength(0);
				sql.append( "\n select  ");
				sql.append( "\n 	t1.cmd_node as cmd_node_r, t1.cmd_node as cmd_node_r_h ");
				sql.append( "\n 	,t1.cmd_path as cmd_path, t1.cmd as cmd ");
				sql.append( "\n 	,t.job_work,t1.job_id, null as order_ymd, null as run_cnt, null as start_date ");
				sql.append( "\n from ws_def_job t1 ");
				sql.append( "\n left outer join ws_job_info t on t1.job_id = t.job_id and t1.ver_seq = t.ver_seq ");
				sql.append( "\n where 1=1 ");
				sql.append( "\n and t1.job_id = '"+job_id.replaceAll("'", "''")+"' ");
			}
				
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			rs = ps.executeQuery();
			if(rs.next()){
				cmd_node_r = CommonUtil.isNull(rs.getString("cmd_node_r"));
				cmd_node_r_h = CommonUtil.isNull(rs.getString("cmd_node_r_h"));
				
				file_path = CommonUtil.isNull(rs.getString("cmd_path"));
				file_nm = CommonUtil.isNull(rs.getString("cmd")).split(" ")[0];
				
				jobBean.setJob_work(CommonUtil.isNull(rs.getString("job_work")));
				jobBean.setJob_id(CommonUtil.isNull(rs.getString("job_id")));
				jobBean.setOrder_ymd(CommonUtil.isNull(rs.getString("order_ymd")));
				jobBean.setRun_cnt(CommonUtil.isNull(rs.getString("run_cnt")));
				jobBean.setStart_date(CommonUtil.isNull(rs.getString("start_date")));
			}else{
				throw new Exception("job["+job_id+"] is null");
			}
			
			if("WORKOUT".equals(gb)){
				String work_path = CommonUtil.toBindVar(CommonUtil.getCustomCodeDetail("JOB_WORK",jobBean.getJob_work()).getC_etc_2(),jobBean);
				file_path = org.apache.commons.io.FilenameUtils.getFullPath(work_path);
				file_nm = org.apache.commons.io.FilenameUtils.getName(work_path);
			}
			
			mOut.put("file_node",cmd_node_r);
			mOut.put("file_path",file_path);
			mOut.put("file_nm",file_nm);
			if("SH".equals(gb) && file_nm.startsWith("KM-")){
				mOut.put("output", CommonUtil.getKMScriptCmd(file_nm));
			}else if(!"".equals(cmd_node_r_h)){
				mOut.put("output", MyExe.getInstance().getWorkout(gb,cmd_node_r_h, file_path, file_nm));
				mOut.put("file_node",cmd_node_r_h);
			}else if(!"".equals(cmd_node_r)){
				mOut.put("output", MyExe.getInstance().getWorkout(gb,cmd_node_r, file_path, file_nm));
			}
			
		}catch(Exception e){
			mOut.put("output", e.getMessage());
			logger.error("[getWorkout Exception] : " + e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return mOut;
	}
	
	public String getAgMsg(String req_gb, String cmd_node){
		String output = "";
		
		try{
			output = MyExe.getInstance().getAgMsg(req_gb, cmd_node);
		}catch(Exception e){
			logger.error("[getAgMsg Exception] : " + e);
		}
		
		return output;
	}
	
	public String getAgPreviewMsg(String req_gb, String host_name, String agt_ip, String agt_port, String agt_port_ft){
		String output = "";
		try{
			output = MyExe.getInstance().getAgPreViewMsg(req_gb, host_name, agt_ip, agt_port, agt_port_ft);
		}catch(Exception e){
			logger.error("[getAgPreviewMsg Exception] : " + e);
			output = e.toString();
		}
		
		return output;
	}
	

	public List<String> getOrderYmds(String job_kind,String svr_grp,String job_work,String del_yn){
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		List<String> orderYmds = new ArrayList<String>();
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
				
			sql.setLength(0);
			sql.append( "\n select  distinct t1.order_ymd ");
			sql.append( "\n from ws_act_job t1 ");
			sql.append( "\n left outer join ws_job_info t2 on t1.job_id = t2.job_id and t1.ver_seq = t2.ver_seq ");
			sql.append( "\n left outer join ws_custom_code cc1 on cc1.c_gb='JOB_WORK' and t2.job_work = cc1.c_cd ");
			sql.append( "\n where 1=1 ");
			if(job_kind!=null && !"".equals(job_kind)){
				sql.append( "\n and t2.job_kind = '"+job_kind+"' ");
			}
			if(job_work!=null && !"".equals(job_work)){
				sql.append( "\n and t2.job_work = '"+job_work+"' ");
			}
			if(svr_grp!=null && !"".equals(svr_grp)){
				sql.append( "\n and cc1.c_etc_5 = '"+svr_grp+"' ");
			}
			if(del_yn!=null && "N".equals(del_yn)){
				sql.append( "\n and t1.job_status <> '99' ");
			}
			sql.append( "\n order by t1.order_ymd ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(),ResultSet.TYPE_FORWARD_ONLY,ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				orderYmds.add(CommonUtil.isNull(rs.getString("order_ymd")));
			}
			
		}catch(Exception e){
			logger.error("[getOrderYmds Exception] : " + e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return orderYmds;
	}
	
	public List<String> getOrderYmds2(String job_kind,String svr_grp,String job_work,String del_yn, String group_cd, String dept_cd){
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		List<String> orderYmds = new ArrayList<String>();
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
				
			sql.setLength(0);
			sql.append( "\n select  distinct t1.order_ymd ");
			sql.append( "\n from ws_act_job t1 ");
			sql.append( "\n left outer join ws_job_info t2 on t1.job_id = t2.job_id and t1.ver_seq = t2.ver_seq ");
			sql.append( "\n left outer join ws_custom_code cc1 on cc1.c_gb='JOB_WORK' and t2.job_work = cc1.c_cd ");
			sql.append( "\n where 1=1 ");
			if(job_kind!=null && !"".equals(job_kind)){
				sql.append( "\n and t2.job_kind = '"+job_kind+"' ");
			}
			if(job_work!=null && !"".equals(job_work)){
				sql.append( "\n and t2.job_work = '"+job_work+"' ");
			}
			if(svr_grp!=null && !"".equals(svr_grp)){
				sql.append( "\n and cc1.c_etc_5 = '"+svr_grp+"' ");
			}
			if(del_yn!=null && "N".equals(del_yn)){
				sql.append( "\n and t1.job_status <> '99' ");
			}
			if(job_work.equals("")) {
				if((group_cd!=null && !"".equals(group_cd)) || dept_cd!=null && !"".equals(dept_cd)){
					sql.append( "\n and (");
					if(group_cd!=null && !"".equals(group_cd)){
						sql.append( "\n cc1.group_cd = '"+group_cd+"' ");
					}
					if(dept_cd!=null && !"".equals(dept_cd)){
						sql.append( "\n or cc1.group_cd = '"+dept_cd+"' ");
					}
					sql.append( "\n )");
				}
			}
			sql.append( "\n order by t1.order_ymd ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(),ResultSet.TYPE_FORWARD_ONLY,ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				orderYmds.add(CommonUtil.isNull(rs.getString("order_ymd")));
			}
			
		}catch(Exception e){
			logger.error("[getOrderYmds Exception] : " + e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return orderYmds;
	}


	public List<String> getJobGrpList(String gb, String job_kind, String svr_grp
											,String job_work,String order_ymd,String order_ymd_s,String order_ymd_e){
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		List<String> jobGrps = new ArrayList<String>();
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
				
			sql.setLength(0);
			sql.append( "\n select  distinct t2.job_grp ");
			if("ACT".equals(gb)){
				sql.append( "\n from ws_act_job t1 ");
			}else{
				sql.append( "\n from ws_def_job t1 ");
			}
			sql.append( "\n left outer join ws_job_info t2 on t1.job_id = t2.job_id and t1.ver_seq = t2.ver_seq ");
			sql.append( "\n left outer join ws_custom_code cc1 on cc1.c_gb='JOB_WORK' and t2.job_work = cc1.c_cd ");
			sql.append( "\n where 1=1 ");
			if(job_kind!=null && !"".equals(job_kind)){
				sql.append( "\n and t2.job_kind = '"+job_kind+"' ");
			}
			if(svr_grp!=null && !"".equals(svr_grp)){
				sql.append( "\n and cc1.c_etc_5 = '"+svr_grp+"' ");
			}
			if(job_work!=null && !"".equals(job_work)){
				sql.append( "\n and t2.job_work = '"+job_work.replaceAll("'", "''")+"' ");
			}
			if("ACT".equals(gb) && order_ymd!=null && !"".equals(order_ymd)
									&& !(order_ymd_s!=null && !"".equals(order_ymd_s))
									&& !(order_ymd_e!=null && !"".equals(order_ymd_e))
									){
				sql.append( "\n and t1.order_ymd = '"+order_ymd+"' ");
			}
			if("ACT".equals(gb) && order_ymd_s!=null && !"".equals(order_ymd_s)){
				sql.append( "\n and t1.order_ymd >= '"+order_ymd_s+"' ");
			}
			if("ACT".equals(gb) && order_ymd_e!=null && !"".equals(order_ymd_e)){
				sql.append( "\n and t1.order_ymd <= '"+order_ymd_e+"' ");
			}
			sql.append( "\n order by t2.job_grp ");
			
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

	
	public List<String> getUserLoginYmds(){
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		List<String> ymds = new ArrayList<String>();
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
				
			sql.setLength(0);
			sql.append( "\n select  distinct t1.login_ymd ");
			sql.append( "\n from ws_user_login t1 ");
			sql.append( "\n where 1=1 ");
			sql.append( "\n order by t1.login_ymd ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(),ResultSet.TYPE_FORWARD_ONLY,ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				ymds.add(CommonUtil.isNull(rs.getString("login_ymd")));
			}
			
		}catch(Exception e){
			logger.error("[getUserLoginYmds Exception] : " + e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return ymds;
	}

	public List<String> getUserMsgYmds(String user_cd){
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		List<String> ymds = new ArrayList<String>();
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
				
			sql.setLength(0);
			sql.append( "\n select  distinct t1.user_msg_ymd ");
			sql.append( "\n from ws_user_msg t1 ");
			sql.append( "\n where 1=1 ");
			sql.append( "\n and t1.user_cd = '"+user_cd+"' ");
			sql.append( "\n order by t1.user_msg_ymd ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(),ResultSet.TYPE_FORWARD_ONLY,ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				ymds.add(CommonUtil.isNull(rs.getString("user_msg_ymd")));
			}
			
		}catch(Exception e){
			logger.error("[getUserMsgYmds Exception] : " + e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return ymds;
	}

	public Map<String,Map<String,Map<String,String>>> getSshOwner(String cmd_node){
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		Map<String,Map<String,Map<String,String>>> mNodeOwner = new HashMap<String,Map<String,Map<String,String>>>();
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
				
			sql.setLength(0);
			sql.append( "\n select  cmd_node, cmd_owner, cmd_owner_pw, to_char(ins_date,'YYYYMMDDHH24MI') as ins_date ");
			sql.append( "\n from WS_SSH_OWNER ");
			sql.append( "\n where 1=1 ");
			if(cmd_node!=null && !"".equals(cmd_node)){
				sql.append( "\n and cmd_node = '"+cmd_node+"' ");
			}
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString(),ResultSet.TYPE_FORWARD_ONLY,ResultSet.CONCUR_READ_ONLY);
			rs = ps.executeQuery();
			while(rs.next()){
				String _cmd_node = CommonUtil.isNull(rs.getString("cmd_node"));
				if(!mNodeOwner.containsKey(_cmd_node)) mNodeOwner.put(_cmd_node, new HashMap<String,Map<String,String>>());
				
				String _cmd_owner = CommonUtil.isNull(rs.getString("cmd_owner"));
				if(!mNodeOwner.get(_cmd_node).containsKey(_cmd_owner)) mNodeOwner.get(_cmd_node).put(_cmd_owner,new HashMap<String,String>());
				
				mNodeOwner.get(_cmd_node).get(_cmd_owner).put("CMD_OWNER_PW_E", CommonUtil.isNull(rs.getString("cmd_owner_pw")));
				mNodeOwner.get(_cmd_node).get(_cmd_owner).put("CMD_OWNER_PW_D", CommonUtil.toCrypDec(rs.getString("cmd_owner_pw")));
				mNodeOwner.get(_cmd_node).get(_cmd_owner).put("INS_DATE", CommonUtil.isNull(rs.getString("ins_date")));
			}
			
		}catch(Exception e){
			logger.error("[getOrderYmds Exception] : " + e);
		}finally{
			try{if(rs!=null) rs.close();rs=null;}catch(Exception e){}
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return mNodeOwner;
	}
	
	public Map<String,String> isSshLogin(String cmd_node, String cmd_owner,String cmd_owner_pw){
		Map<String,String> rMap = new HashMap<String,String>();
		rMap.put("r_code", "-1");
		rMap.put("r_msg", "");
		
		final SSHClient ssh = new SSHClient();
		Session sess = null;
		
		String host = "";
		int port = 0;
		try{
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",cmd_node);
			host = CommonUtil.isNull(bean.getC_etc_1());
			port = Integer.parseInt(CommonUtil.isNull(bean.getC_etc_2(),"0"));
			
			String owner_pw = CommonUtil.isNull(cmd_owner_pw);
			if("".equals(CommonUtil.isNull(owner_pw))){
				Map<String,Map<String,Map<String,String>>> mNodeOwner = MyInfo.getInstance().getSshOwner(cmd_node);
				
				owner_pw = mNodeOwner.get(cmd_node).get(cmd_owner).get("CMD_OWNER_PW_D");
			}
			
			if("".equals(owner_pw)) throw new Exception("Password is null.");
			
			ssh.setConnectTimeout(3*1000);
			ssh.addHostKeyVerifier(new PromiscuousVerifier());
			ssh.connect(host,port);
			ssh.authPassword(cmd_owner,owner_pw);
			sess = ssh.startSession();
			if(!sess.isOpen()) throw new Exception("Could Not Open Session.");
			else{
				rMap.put("r_code", "1");
			}
			
		}catch(Exception e){
			rMap.put("r_msg", "["+host+"]["+port+"]["+cmd_owner+"] :"+e);
		}finally{
			try{if(sess!=null) sess.close();}catch(Exception e){}
			try{if(ssh!=null && ssh.isConnected()) ssh.disconnect();}catch(Exception e){}
		}
		
		return rMap;
	}
	
	public void prcApprovalAlarm(String doc_cd, String approval_seq){
		Connection conn = null;
		PreparedStatement ps = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
				
			sql.setLength(0);
			sql.append( "\n update ws_doc_approval set alarm_yn = 'Y' ");
			sql.append( "\n where 1=1 ");
			sql.append( "\n and doc_cd='"+doc_cd+"' ");
			sql.append( "\n and approval_seq="+approval_seq+" ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			ps.executeUpdate();
			
		}catch(Exception e){
			logger.error("[prcApprovalAlarm Exception] : " + e);
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}
	
	public void prcUserMsg(String user_msg, String user_cd
									, String ss_user_cd, String ss_user_ip ){
		Map<String, String> rMap = new HashMap<String, String>();
		String r_code = "";
		try{
			UserService userService = (UserService)CommonUtil.getSpringBean("userService");
			
			Map<String, Object> pMap = new HashMap<String, Object>();
			pMap.put("flag", "ins");
			pMap.put("user_msg", CommonUtil.toHtmlEnc(user_msg));
			pMap.put("user_cd", user_cd);
			pMap.put("ss_user_cd", ss_user_cd);
			pMap.put("ss_user_ip", ss_user_ip);
			
			rMap = userService.dPrcUserMsgPrc(pMap);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			
		}catch(DefaultServiceException e){
			logger.error("[prcUserMsg][DefaultServiceException] : " + e);
		}catch(Exception e){
			logger.error("[prcUserMsg][Exception] : " + e);
		}
		
	}

}
