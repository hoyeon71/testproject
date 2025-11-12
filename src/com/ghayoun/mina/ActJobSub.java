package com.ghayoun.mina;

import java.sql.*;
import java.io.*;
import java.util.*;
import java.text.*;
import java.util.concurrent.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import com.google.gson.*;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.common.util.*;
import com.ghayoun.my.MyInfo;
import com.ghayoun.works.domain.*;
import com.ghayoun.works.service.CommonService;
import com.ibatis.sqlmap.client.SqlMapClient;
import com.ibatis.sqlmap.client.SqlMapSession;

public class ActJobSub {
	private static final ActJobSub actJobSub = new ActJobSub();
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private static final ExecutorService ES = Executors.newFixedThreadPool(50);
	
	public static final Set<String> SUB_JOBS = new HashSet<String>();
	private static final ExecutorService ES_TS = Executors.newFixedThreadPool(50);
	
	private ActJobSub(){
		
	}
	
	public static ActJobSub getInstance(){
		return actJobSub;
	}

	public void startActJobSubs(List<JobBean> subJobList){
		try{
			List<String> classList  = CommonUtil.toArrayList(new String[]{"S","A","B"});
			for(int n=0;n<classList.size();n++){
				for(int i=0;i<subJobList.size();i++){
					JobBean bean = subJobList.get(i);
					if( !classList.get(n).equals(CommonUtil.isNull(bean.getJob_class())) ) continue;
					
					String key = bean.getOrder_ymd()+bean.getJob_id();
					
					logger.debug("startActJobSubs bean.getJob_id() : " + bean.getJob_id());
					
					if(SUB_JOBS.contains(key)) continue;
					
					logger.debug("key : " + key);
					
					ES.submit(new ActJobSubRun(key,bean));
				}
			}
			for(int i=0;i<subJobList.size();i++){
				JobBean bean = subJobList.get(i);
				if( classList.contains(CommonUtil.isNull(bean.getJob_class())) ) continue;
				
				String key = bean.getOrder_ymd()+bean.getJob_id();
				
				if(SUB_JOBS.contains(key)) continue;
				ES.submit(new ActJobSubRun(key,bean));
			}
			
			if("Y".equals(CommonUtil.getMessage("Q_JOB_SUB_LOG_YN"))){
				logger.info("[SUB_JOBS]:" + SUB_JOBS);
			}
			
		}catch (Exception e) {
			logger.error("startActJobSubs:" + e);
		}
	}
	
	
	
	class ActJobSubRun implements Callable<Integer> {
		
		
		
		private String key = "";
		private JobBean jobBean = null;
		
		private ActJobWorks actjobWorks = null;
		public ActJobSubRun(String key, JobBean jobBean) {
			
			this.key = key;
			SUB_JOBS.add(key);
			this.jobBean = jobBean;
			
			this.actjobWorks = ActJobWorks.getInstance();
		}
		
		public Integer call() {
				
			Connection conn = null;
			SqlMapSession smss = null;
			
			logger.debug("this.jobBean.getJob_id() : " + this.jobBean.getJob_id());
			logger.debug("this.jobBean.getJob_gb() : " + this.jobBean.getJob_gb());
			logger.debug("this.jobBean.getJob_status() : " + this.jobBean.getJob_status());
			
			String cmd_node = "";
			
			try{
				if( "WA".equals(this.jobBean.getJob_gb()) || ( "SM".equals(this.jobBean.getJob_gb())&&"".equals(this.jobBean.getCmd_owner()) ) ){
					
					CommonBean nodeBean = this.getMyHost();
					if(nodeBean==null) throw new Exception("[MY.AG.KEYS] ERROR : hosts is null");
					
					if("WA".equals(this.jobBean.getJob_gb())) this.jobBean.setCmd(CommonUtil.getMessage("MY.AG.REBOOT_WAT.CMD"));
					this.jobBean.setCmd_param(this.jobBean.getCmd_node());
					
					this.jobBean.setCmd_path(CommonUtil.getMessage("MY.AG."+nodeBean.getC_cd()+".HOME"));
					this.jobBean.setCmd_node(nodeBean.getC_cd());
					this.jobBean.setCmd_owner(nodeBean.getC_etc_3());
				}
				
				SqlMapClient smc = (SqlMapClient)CommonUtil.getSpringBean("sqlMapClient_works");
				
				conn = smc.getDataSource().getConnection();
				conn.setAutoCommit(false);
				smss = smc.openSession(conn);
				
				if("DU".equals(this.jobBean.getJob_gb())){ //dummy
					String r_out = this.actjobWorks.prcActJob(smss,"job_req",this.jobBean.getOrder_ymd(),this.jobBean.getJob_id(),null, "SB", "", "", "" );
					
					if("1".equals(r_out)){
						String run_cnt = (Integer.parseInt(this.jobBean.getRun_cnt())+1)+"";
						
						String start_date = CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS");
						this.actjobWorks.prcActJob(smss,"job_ret",this.jobBean.getOrder_ymd(),this.jobBean.getJob_id(),run_cnt, "02", start_date, "", "" );
						
						String end_date = CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS");
						this.actjobWorks.prcActJob(smss,"job_ret",this.jobBean.getOrder_ymd(),this.jobBean.getJob_id(),run_cnt, "04", start_date, end_date, "" );
					}
				}else if("RO".equals(this.jobBean.getJob_status())){
					CommonBean nodeBean = CommonUtil.getCustomCodeDetail("CMD_NODE",this.jobBean.getCmd_node_r());
					String ag_host = cmd_node = CommonUtil.isNull(nodeBean.getC_etc_1());
					int ag_port = Integer.parseInt(CommonUtil.isNull(nodeBean.getC_etc_2(),"0"));
					
					String req_gb = "RUNOK";
					String run_cnt = this.jobBean.getRun_cnt();
					
					JsonObject jObj = new JsonObject();
					jObj.addProperty("order_ymd",this.jobBean.getOrder_ymd());
					jObj.addProperty("job_id",this.jobBean.getJob_id());
					jObj.addProperty("run_cnt",run_cnt);
					
					jObj.addProperty("req_gb",req_gb);
					jObj.addProperty("cmd_owner",CommonUtil.isNull(this.jobBean.getCmd_owner()));
					
					String r_out = this.actjobWorks.prcActJob(smss,"job_req",this.jobBean.getOrder_ymd(),this.jobBean.getJob_id(),null, "RO", "", "", "" );
					if("1".equals(r_out)){
						try{
							Map<String,String> rMap = new AgentHandler(ag_host,ag_port,req_gb).sendMsg(jObj.toString());
							String r_code = CommonUtil.isNull(rMap.get("r_code"));
							if( !"1".equals(r_code) ){
								throw new Exception("Agent [RUNOK]["+nodeBean.getC_cd()+"] : "+ag_host+":"+ag_port+" - "+rMap);
							}
						}catch(Exception e){
							throw e;
						}
					}
				}else if("KL".equals(this.jobBean.getJob_status())){
					CommonBean nodeBean = CommonUtil.getCustomCodeDetail("CMD_NODE",this.jobBean.getCmd_node_r());
					String ag_host = cmd_node = CommonUtil.isNull(nodeBean.getC_etc_1());
					int ag_port = Integer.parseInt(CommonUtil.isNull(nodeBean.getC_etc_2(),"0"));
					
					String req_gb = "KILL";
					String run_cnt = this.jobBean.getRun_cnt();
					
					JsonObject jObj = new JsonObject();
					jObj.addProperty("order_ymd",this.jobBean.getOrder_ymd());
					jObj.addProperty("job_id",this.jobBean.getJob_id());
					jObj.addProperty("run_cnt",run_cnt);
					
					jObj.addProperty("req_gb",req_gb);
					jObj.addProperty("cmd_owner",CommonUtil.isNull(this.jobBean.getCmd_owner()));
					
					String r_out = this.actjobWorks.prcActJob(smss,"job_req",this.jobBean.getOrder_ymd(),this.jobBean.getJob_id(),null, "KL", "", "", "" );
					if("1".equals(r_out)){
						try{
							Map<String,String> rMap = new AgentHandler(ag_host,ag_port,req_gb).sendMsg(jObj.toString());
							String r_code = CommonUtil.isNull(rMap.get("r_code"));
							if( !"1".equals(r_code) ){
								throw new Exception("Agent [KILL]["+nodeBean.getC_cd()+"] : "+ag_host+":"+ag_port+" - "+rMap);
							}
						}catch(Exception e){
							throw e;
						}
					}
				}else{
					cmd_node = this.jobBean.getCmd_node();
					if("CHK_C".equals(this.jobBean.getJob_kind())) {
						if(!"0".equals(this.jobBean.getRun_cnt())) {
							String cmd_node_2 = this.jobBean.getCmd_node_2();
							if(cmd_node_2.indexOf(",") > 0 ) {
								String[] cmd_node_arr = cmd_node_2.split(",");
								int run_cnt = Integer.parseInt(this.jobBean.getRun_cnt());
								if( cmd_node_arr.length >= run_cnt ) {
									cmd_node = cmd_node_arr[Integer.parseInt(this.jobBean.getRun_cnt()) - 1];
								}
							} else {
								cmd_node = this.jobBean.getCmd_node_2();
							}
						}
					}
					
					CommonBean nodeBean = null;
					nodeBean = CommonUtil.getCustomCodeDetail("CMD_NODE", cmd_node);
					
					if(nodeBean==null) throw new Exception("["+cmd_node+"] : hosts is null");
					
					if("SSH".equals(CommonUtil.isNull(nodeBean.getC_etc_3()))){
						//[Usage] 1:ip | 2:port | 3:owner | 4:cmd_path | 5:cmd | 6:owner_pw_e
						String _ip = CommonUtil.isNull(nodeBean.getC_etc_1());
						String _port = CommonUtil.isNull(nodeBean.getC_etc_2());
						String _owner = CommonUtil.isNull(this.jobBean.getCmd_owner());
						
						String owner_pw_e = "_";
						
						Map<String,Map<String,Map<String,String>>> mNodeOwner = MyInfo.getInstance().getSshOwner(cmd_node);
						
						if(mNodeOwner.containsKey(cmd_node) && !"".equals(mNodeOwner.get(cmd_node).get(_owner).get("CMD_OWNER_PW_E")) ){
							owner_pw_e = mNodeOwner.get(cmd_node).get(_owner).get("CMD_OWNER_PW_E");
						}
						
						String _cmd_path = CommonUtil.isNull(this.jobBean.getCmd_path());
						if("".equals(_cmd_path)) _cmd_path = "_";
						String _cmd = CommonUtil.isNull(this.jobBean.getCmd());
						if( (_cmd.split(" ")[0]).startsWith("KM-") && (_cmd.split(" ")[0]).endsWith("DUMMY") ){
							_cmd = "echo DUMMY";
						}else{
							if( !"".equals(CommonUtil.isNull(this.jobBean.getCmd_param())) ) _cmd = _cmd+" "+CommonUtil.isNull(this.jobBean.getCmd_param());
						}
						
						this.jobBean.setCmd_param(" '"+_ip+"' '"+_port+"' '"+_owner+"' '"+_cmd_path.replaceAll("'", "'\"'\"'")+"' '"+_cmd.replaceAll("'", "'\"'\"'")+"' '"+owner_pw_e+"' ");
						
						this.jobBean.setCmd(CommonUtil.getMessage("MY.AG.SSH.CMD"));
						
						nodeBean = this.getMyHost();
						if(nodeBean==null) throw new Exception("[MY.AG.KEYS] ERROR : hosts is null");
						
						this.jobBean.setCmd_path(CommonUtil.getMessage("MY.AG."+nodeBean.getC_cd()+".HOME"));
						this.jobBean.setCmd_node(nodeBean.getC_cd());
						this.jobBean.setCmd_owner(nodeBean.getC_etc_3());
						
					}else{
						nodeBean = getRROnineNode(this.jobBean.getJob_kind(),this.jobBean.getJob_gb()
													,cmd_node
													,CommonUtil.isNull(this.jobBean.getCmd_node_r()));
					}
					
					if(nodeBean==null) throw new Exception("hosts is null (check hosts)");
					
					String cmd_node_r = cmd_node = nodeBean.getC_cd();
					
					String ag_host = CommonUtil.isNull(nodeBean.getC_etc_1());
					int ag_port = Integer.parseInt(CommonUtil.isNull(nodeBean.getC_etc_2(),"0"));
					
					String req_gb = "SUB";
					
					JsonObject jObj = new JsonObject();
					jObj.addProperty("order_ymd",this.jobBean.getOrder_ymd());
					jObj.addProperty("job_id",this.jobBean.getJob_id());
					jObj.addProperty("run_cnt",this.jobBean.getRun_cnt());
					
					jObj.addProperty("req_gb",req_gb);
					jObj.addProperty("job_kind",CommonUtil.isNull(this.jobBean.getJob_kind()));
					jObj.addProperty("job_gb",CommonUtil.isNull(this.jobBean.getJob_gb()));
					jObj.addProperty("cmd_owner",CommonUtil.isNull(this.jobBean.getCmd_owner()));
					jObj.addProperty("cmd_path",CommonUtil.toBindVar(CommonUtil.toHtmlDec(this.jobBean.getCmd_path()),this.jobBean));
					
					String str_input = CommonUtil.isNull(this.jobBean.getStr_input());
					if(!"".equals(str_input) && !"".equals((str_input.replaceAll("@", "").replaceAll(",", ""))) ) jObj.addProperty("input_yn","Y");
					else jObj.addProperty("input_yn","N");
					if(str_input.startsWith("@")) jObj.addProperty("str_input",CommonUtil.toCrypEnc(CommonUtil.toHtmlDec(str_input.substring(1))));
					jObj.addProperty("str_suc",CommonUtil.toBindVar(CommonUtil.toHtmlDec(this.jobBean.getStr_suc()),this.jobBean));
					jObj.addProperty("str_err",CommonUtil.toBindVar(CommonUtil.toHtmlDec(this.jobBean.getStr_err()),this.jobBean));
					
					String cmd = CommonUtil.isNull(CommonUtil.toBindVar(CommonUtil.toHtmlDec(this.jobBean.getCmd()),this.jobBean));
					String cmd_param = CommonUtil.isNull(CommonUtil.toBindVar(CommonUtil.toHtmlDec(this.jobBean.getCmd_param()),this.jobBean).replaceAll("\r\n", "\n").replaceAll("\n", " "));
					if(cmd.length()>3 && "KM-".equals(cmd.substring(0,3)) && !"".equals(cmd.substring(3,4).trim())){
						String aCmd[] = cmd.substring(3).split(" ",2);
						jObj.addProperty("km", CommonUtil.toCrypEnc(CommonUtil.toKMScriptBv(CommonUtil.getKMScript(aCmd[0]),aCmd[0])) );
						
						if(aCmd.length>1 && !"".equals(CommonUtil.isNull(aCmd[1]))){
							cmd_param = CommonUtil.isNull(aCmd[1])+" "+cmd_param;
						}
					}
					jObj.addProperty("cmd",CommonUtil.toCrypEnc(cmd));
					jObj.addProperty("cmd_param",CommonUtil.toCrypEnc(cmd_param));
					
					String r_out = this.actjobWorks.prcActJob(smss,"job_req",this.jobBean.getOrder_ymd(),this.jobBean.getJob_id(),null, "SB", "", "", cmd_node_r );
					if("1".equals(r_out)){
						try{
							jObj.addProperty("system_tag", CommonUtil.getMessage("SYSTEM.TAG"));
							Map<String,String> rMap = new AgentHandler(ag_host,ag_port,req_gb).sendMsg(jObj.toString());
							String r_code = CommonUtil.isNull(rMap.get("r_code"));
							String r_msg = CommonUtil.isNull(rMap.get("r_msg"));
							if( !"1".equals(r_code) ){
								if( "-2".equals(r_msg) ) throw new Exception("Agent [SUB]["+nodeBean.getC_cd()+"] : "+ag_host+":"+ag_port+" - MaxResource ");
								throw new Exception("Agent [SUB]["+nodeBean.getC_cd()+"] : "+ag_host+":"+ag_port+" - "+rMap);
							}
						}catch(Exception e){
							throw e;
						}
					}
				}
				
				conn.commit();
				
				if(SUB_JOBS.contains(this.key)) {
					try{
						ES_TS.submit(new TimeSyncRun(this.key));
					}catch(Exception e){
						SUB_JOBS.remove(this.key);
					}
				}
				
			}catch(Exception e){
				try{if(conn!=null) conn.rollback();}catch(Exception ee){}
				
				boolean bLog = true;
				try{
					String eMsg = e.getMessage();
					if( eMsg.indexOf("MaxResource")>-1 ){
						this.actjobWorks.prcActJob("job_ag_wait_r", this.jobBean.getOrder_ymd(), this.jobBean.getJob_id(), "", "", "", "");
						bLog = false;
					}else if( eMsg.indexOf("Not Connected")>-1 || eMsg.indexOf("DisConnect")>-1 || eMsg.indexOf("hosts is null")>-1 ){
						this.actjobWorks.prcActJob("job_ag_wait", this.jobBean.getOrder_ymd(), this.jobBean.getJob_id(), "", "", "", "");
						bLog = false;
						
						// WS_AGENT_PREVIEW 상태 업데이트
//						output = MyInfo.getInstance().getAgPreviewMsg("GETCONFS", host_name, agt_ip, agt_port, agt_port_ft);
						CommonService commonService = (CommonService) CommonUtil.getSpringBean("commonService");
						
						CommonBean nodeBean = CommonUtil.getCustomCodeDetail("CMD_NODE", cmd_node);
						String host_name	= CommonUtil.isNull(nodeBean.getC_etc_91());
						String agt_ip		= CommonUtil.isNull(nodeBean.getC_etc_92());
						
						Map<String, Object> aMap = new HashMap<String, Object>();
						aMap.put("flag", "status_update");
						aMap.put("host_name", host_name);
						aMap.put("agt_ip", agt_ip);
						aMap.put("mgr_status", "02");
						aMap.put("agt_status", "02");
						aMap.put("agt_ft_status", "02");
						aMap.put("ss_user_ip","0:0:0:0:0:0:0:1");
						aMap.put("ss_user_cd", "SYSTEM");
						commonService.dPrcAgentPreview(aMap);
						// WS_AGENT_PREVIEW 상태 업데이트
					}
					if("R".equals(CommonUtil.getMessage("Q_JOB_SUB_LOG_YN"))) bLog = true;
				}catch(Exception ee){}
				
				if(bLog) logger.error("["+this.jobBean.getOrder_ymd()+"]["+this.jobBean.getJob_id()+"] : " + e );
				
				if(SUB_JOBS.contains(this.key)) {
					try{
						ES_TS.submit(new TimeSyncRun(this.key));
					}catch(Exception ee){
						SUB_JOBS.remove(this.key);
					}
				}
				
			}finally{
				try{if(smss!=null) smss.close();smss=null;}catch(Exception e){}
				try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
				if(SUB_JOBS.contains(this.key)) {
					try{
						ES_TS.submit(new TimeSyncRun(this.key));
					}catch(Exception e){
						SUB_JOBS.remove(this.key);
					}
				}
			}
			
			return 1;
		}
		
		class TimeSyncRun implements Runnable {
			
			private String k = null;
			TimeSyncRun(String k){
				this.k = k;
			}
			public void run(){
				try{Thread.sleep(1000);}catch(Exception e){}
				SUB_JOBS.remove(this.k);
			}
		}
		
		private CommonBean getRROnineNode(String job_kind, String job_gb, String cmd_node, String cmd_node_r) throws Exception{
			List<String> cmd_nodes = new ArrayList<String>();
			cmd_nodes.add(cmd_node);
			
			if("NORMAL".equals(job_kind) || "WA".equals(job_gb) ){
				CommonBean nodeBean = CommonUtil.getCustomCodeDetail("CMD_NODE", cmd_node);
				
				String[] aNode = CommonUtil.isNull(nodeBean.getC_etc_9()).split(",");
				for(int i=0;i<aNode.length;i++){
					if(!"".equals(CommonUtil.isNull(aNode[i]))) cmd_nodes.add(CommonUtil.isNull(aNode[i])) ;
				}
				if(cmd_nodes.size()>1 && !"".equals(cmd_node_r)){
					int idx = cmd_nodes.indexOf(cmd_node_r);
					if(idx>-1){
						List<String> _cmd_nodes = new ArrayList<String>();
						for(int i=idx;i<cmd_nodes.size();i++){
							_cmd_nodes.add(cmd_nodes.get(i));
						}
						if(_cmd_nodes.size()>0){
							cmd_nodes.removeAll(_cmd_nodes);
							cmd_nodes.addAll(0, _cmd_nodes);
							cmd_nodes.remove(cmd_node_r);
							cmd_nodes.add(cmd_node_r);
						}
					}
				}
			}
			
			String ah_err = "";
			String r_code = "";
			for(int i=0;i<cmd_nodes.size();i++){
				CommonBean nodeBean = CommonUtil.getCustomCodeDetail("CMD_NODE", cmd_nodes.get(i));
				if(nodeBean==null) continue;
				if( "Y".equals(nodeBean.getDel_yn()) || "N".equals(nodeBean.getUse_yn()) ){
					continue;
				}
				
				String ag_host = CommonUtil.isNull(nodeBean.getC_etc_1());
				int ag_port = Integer.parseInt(CommonUtil.isNull(nodeBean.getC_etc_2(),"0"));
				
				String req_gb = "GETCONFS";
				JsonObject jObj = new JsonObject();
				jObj.addProperty("req_gb",req_gb);
				
				try{
					Map<String,String> rMap = new AgentHandler(ag_host,ag_port,req_gb).sendMsg(jObj.toString());
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if("1".equals(r_code)){
						try{
							net.sf.json.JSONObject jConf = net.sf.json.JSONObject.fromObject(CommonUtil.isNull(rMap.get("r_msg")));
							int ag_max_thread = Integer.parseInt(CommonUtil.isNull(jConf.get("AG.MAX_THREAD"),"0"));
							int ag_cur_thread = Integer.parseInt(CommonUtil.isNull(jConf.get("AG.CUR_THREAD"),"0"));
							int ag_cur_sb = Integer.parseInt(CommonUtil.isNull(jConf.get("AG.CUR_SB"),"0"));
							ag_cur_thread = ag_cur_thread+ag_cur_sb;
							
							int ag_for_thread = Integer.parseInt(CommonUtil.isNull(jConf.get("AG.FOR_THREAD"),"0"));
							
							if(ag_max_thread<=ag_cur_thread){
								if( "IPL".equals(job_kind) || "IPL_D".equals(job_kind) || "DR".equals(job_kind) || "WA".equals(job_gb) ){
									if( (ag_max_thread+ag_for_thread)>ag_cur_thread ) return nodeBean;
								}
								throw new Exception("AG thread limit.(kind:"+job_kind+",max:"+ag_max_thread+",cur:"+ag_cur_thread+",for:"+ag_for_thread+")");
							}
							
							return nodeBean;
						}catch(Exception e){
							r_code = "";
							ah_err += "\n ["+nodeBean.getC_cd()+"]["+ag_host +":"+ag_port+"] MaxResource : " + e.toString();
						}
						
						
					}else{
						throw new Exception(CommonUtil.isNull(rMap.get("r_msg")));
					}
				}catch(Exception e){
					ah_err += "\n ["+nodeBean.getC_cd()+"]["+ag_host +":"+ag_port+"] DisConnect : " + e.toString();
				}
			}
			
			if(!"1".equals(r_code)){
				if("".equals(r_code) && "".equals(ah_err)) return null;
				throw new Exception(ah_err);
			}
			
			return null;
		}
		
		private CommonBean getMyHost() throws Exception{
			try{
				CommonBean nodeBean = null;
				String[] my_hosts = CommonUtil.getMessage("MY.AG.KEYS").split(",");
				String ah_err = "";
				for(int i=0;i<my_hosts.length;i++){
					String my_host = CommonUtil.isNull(my_hosts[i]);
					nodeBean = CommonUtil.getCustomCodeDetail("CMD_NODE", my_host);
					
					if(nodeBean==null) continue;
					if( "Y".equals(nodeBean.getDel_yn()) || "N".equals(nodeBean.getUse_yn()) ) continue;
					try{
						Map<String,String> rMap = new AgentHandler(
													CommonUtil.isNull(nodeBean.getC_etc_1())
													,Integer.parseInt(CommonUtil.isNull(nodeBean.getC_etc_2(),"0")),"LIVE")
													.sendMsg("{'req_gb':'LIVE'}");
						if( "1".equals(CommonUtil.isNull(rMap.get("r_code"))) ) return nodeBean;
						else throw new Exception(CommonUtil.isNull(rMap.get("r_msg")));
					}catch(Exception e){
						ah_err += "-["+my_host+"] DisConnect : " + e.toString();
					}
				}
				if(!"".equals(ah_err)) throw new Exception("[MY.AG.KEYS] ERROR : "+ah_err);
			}catch(Exception e){
				throw e;
			}
			return null;
		}
		
	}
}

