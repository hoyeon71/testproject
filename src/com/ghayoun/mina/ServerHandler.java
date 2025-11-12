package com.ghayoun.mina;

import java.io.File;
import java.net.*;
import java.util.*;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.sql.*;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import org.apache.mina.core.service.*;
import org.apache.mina.core.session.*;
import org.apache.mina.core.buffer.CachedBufferAllocator;
import org.apache.mina.core.buffer.IoBuffer;
import org.apache.mina.core.future.*;

import com.google.gson.*;
import net.sf.json.JSONObject;

import com.ghayoun.common.util.*;
import com.ghayoun.mina.*;
import com.ghayoun.my.MyInfo;
import com.ghayoun.quartz.CrontabInfo;
import com.ghayoun.works.repository.*;
import com.ghayoun.works.service.CommonService;
import com.ghayoun.works.domain.*;

public class ServerHandler extends IoHandlerAdapter {
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private final int IDLE_TIME = 180;//sec
	public static Set<IoSession> sessions = Collections.synchronizedSet(new HashSet<IoSession>());  
	
	private static final ExecutorService ES = Executors.newFixedThreadPool(100);

	public ServerHandler(){
		IoBuffer.setUseDirectBuffer(false);
		IoBuffer.setAllocator(new CachedBufferAllocator());
	}
	
	public void sessionCreated(IoSession sess) {
		String remoteAddr = ((InetSocketAddress) sess.getRemoteAddress()).getAddress().getHostAddress();  
		
		sessions.add(sess);
		logger.debug("["+remoteAddr+"] connected. sessCnt:"+sessions.size());  
	}   
	public void sessionClosed(IoSession sess) throws Exception {
		sessions.remove(sess);
		logger.debug(" disconnected. sessCnt:"+sessions.size());
	}
	
	public void sessionOpened(IoSession sess) throws Exception {
		String remoteAddr = ((InetSocketAddress) sess.getRemoteAddress()).getAddress().getHostAddress();  
		logger.debug("["+remoteAddr+"] session opened.");  

		sess.getConfig().setIdleTime(IdleStatus.BOTH_IDLE, IDLE_TIME);
		//sess.getConfig().setUseReadOperation(true);
	}
	public void sessionIdle(IoSession sess, IdleStatus status) throws Exception {
		String remoteAddr = ((InetSocketAddress) sess.getRemoteAddress()).getAddress().getHostAddress();
		logger.debug("["+remoteAddr+"] Idle closing:"+sess.getIdleCount(status));

		if(sess!=null) sess.close(true);
	}
	public void exceptionCaught(IoSession sess, Throwable cause) throws Exception {
		if(sess!=null) sess.close(true);
    	logger.error(" Error:" , cause);
    }
	
	public void messageSent(IoSession sess, Object message) throws Exception {
		//String remoteAddr = ((InetSocketAddress) sess.getRemoteAddress()).getAddress().getHostAddress();
		//logger.debug("["+remoteAddr+"] Send Msg:"+message);  
	}
	public void messageReceived(IoSession sess, Object message) throws Exception {
		if(sess==null) return;
		
		String msg = CommonUtil.isNull(message);
		String remoteAddr = "";
		try{
			remoteAddr = ((InetSocketAddress) sess.getRemoteAddress()).getAddress().getHostAddress();
			logger.debug("["+remoteAddr+"] Recv Msg:"+msg);  
			
			JSONObject jObj = JSONObject.fromObject(msg);
			
			String req_gb = CommonUtil.isNull(jObj.get("req_gb"));
			
			logger.debug(" req_gb:"+req_gb);  
			
			ES.submit(new MsgRun(sess,jObj));
			
		}catch(Exception e){
			try{
				WriteFuture future = sess.write("-1");
				
				future.awaitUninterruptibly(1000);
			}catch(Exception ee){}
			
			if(sess!=null) sess.close(true);
			
			logger.error("["+remoteAddr+"] messageReceived error :"+e);  
		}
			
	}
	
	class MsgRun implements Runnable {
		
		IoSession sess = null;
		JSONObject jObj = null;
		String req_gb = "";
		MsgRun(IoSession sess, JSONObject jObj){
			this.sess = sess;
			this.jObj = jObj;
			
			this.req_gb = CommonUtil.isNull(this.jObj.get("req_gb"));
		}
		public void run(){
			String remoteAddr = "";
			try{
				remoteAddr = ((InetSocketAddress) this.sess.getRemoteAddress()).getAddress().getHostAddress();
				
				String rMsg = "-1";
				if("Q".equals(this.req_gb)) {
					rMsg = "1";
				}else if("LIVE".equals(this.req_gb)) {
					String cmd_node = CommonUtil.isNull(this.jObj.get("cmd_node"));
					CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",cmd_node);
					String host = CommonUtil.isNull(bean.getC_etc_1());
					String port = CommonUtil.isNull(bean.getC_etc_2(),"0");
					
					JsonObject _jObj = new JsonObject();
					_jObj.addProperty("req_gb",this.req_gb);
					try{
						Map<String,String> rMap = new AgentHandler(host,Integer.parseInt(port),this.req_gb).sendMsg(_jObj.toString());
						String r_code = CommonUtil.isNull(rMap.get("r_code"));
						if( "1".equals(r_code) ) rMsg = "1";
						else rMsg = "-1";
					}catch(Exception e){
						rMsg = "-1";
					}
					
					// WS_AGENT_PREVIEW 상태 업데이트
					CommonService commonService = (CommonService) CommonUtil.getSpringBean("commonService");
					Map<String, Object> aMap = new HashMap<String, Object>();
					aMap.put("flag", "status_update");
					aMap.put("host_name", CommonUtil.isNull(bean.getC_etc_91()));
					aMap.put("agt_ip", CommonUtil.isNull(bean.getC_etc_92()));
					aMap.put("mgr_status", "01");
					aMap.put("agt_status", rMsg.equals("1") ? "01" : "02");
//					aMap.put("agt_ft_status", "02");
					aMap.put("ss_user_ip","0:0:0:0:0:0:0:1");
					aMap.put("ss_user_cd", "SYSTEM");
					commonService.dPrcAgentPreview(aMap);
					// WS_AGENT_PREVIEW 상태 업데이트
					
				}else if("CLI".equals(this.req_gb)) {
					String host = CommonUtil.isNull(this.jObj.get("host"));
					String act_gb = CommonUtil.toCrypDec(CommonUtil.isNull(this.jObj.get("act_gb")));
					String order_ymd = CommonUtil.toCrypDec(CommonUtil.isNull(this.jObj.get("order_ymd")));
					String job_id = CommonUtil.toCrypDec(CommonUtil.isNull(this.jObj.get("job_id")));
					
					if("".equals(host) || "".equals(act_gb) || "".equals(order_ymd) || "".equals(job_id) ){
						rMsg = "[host:"+host+"][act:"+act_gb+"][order_ymd:"+order_ymd+"][job_id:"+job_id+"] One or more of the items is incorrect.";
					}else{
						rMsg = ActJobWorks.getInstance().prcActJobCLI(host, act_gb, order_ymd, job_id);
					}
					
				}else if("GETAG".equals(this.req_gb)) {
					String host = CommonUtil.isNull(this.jObj.get("host"));
					
					CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE", host);
					
					if( bean==null ){
						rMsg = "AG host is null.";
					}else{
						rMsg = CommonUtil.isNull(bean.getC_etc_1())+","+CommonUtil.isNull(bean.getC_etc_2());
					}
					
				// AGENT 수집 정보 저장
				} else if ("AG_INFO_PREVIEW".equals(this.req_gb) ) {

					rMsg = ActJobWorks.getInstance().prcAgInfoPreview(this.jObj.toString());
					
				}else{
					//if( !"DR".equals(CommonUtil.getMessage("SYSTEM.GB"))
					//	|| ("DR".equals(CommonUtil.getMessage("SYSTEM.GB")) && MyInfo.getInstance().isQ() ) ){
						
						String order_ymd = CommonUtil.isNull(this.jObj.get("order_ymd"));
						String job_id = CommonUtil.isNull(this.jObj.get("job_id"));
						String run_cnt = CommonUtil.isNull(this.jObj.get("run_cnt"));
						String job_status = CommonUtil.isNull(this.jObj.get("job_status"));
						String start_date = CommonUtil.isNull(this.jObj.get("start_date"));
						String end_date = CommonUtil.isNull(this.jObj.get("end_date"));
						
						String system_tag = CommonUtil.isNull(this.jObj.get("system_tag"));
						if("DR".equals(CommonUtil.getMessage("SYSTEM.GB"))
								&& "Y".equals(CommonUtil.getMessage("Q_JOB_NDR_YN"))
								&& MyInfo.getInstance().isQ()){
							system_tag = "";
							
						}
						if( "".equals(system_tag) || system_tag.equals(CommonUtil.getMessage("SYSTEM.TAG")) ){
							boolean bChk = ActJobWorks.getInstance().prcActJob("job_ret", order_ymd, job_id, run_cnt, job_status, start_date, end_date);
							if(bChk) rMsg = "1";
						}else{
							rMsg = "-1";
						}
					//}
					
				}
				
				if(!"".equals(rMsg)){
					WriteFuture future = this.sess.write(rMsg);
					
					// Wait until the message is completely written out to the O/S buffer.
					future.awaitUninterruptibly(1000);
					//if( !future.isWritten() ){
					//	logger.error("["+remoteAddr+"]["+this.req_gb+"] future.isWritten(2000) : "+future.isWritten());  
					//}
				}
			}catch(Exception e){
				try{
					WriteFuture future = this.sess.write("-1");
					
					future.awaitUninterruptibly(1000);
				}catch(Exception ee){}
				
			}finally{
				if(this.sess!=null) this.sess.close(true);
				
				if ("AG_INFO_PREVIEW".equals(this.req_gb) ) {
					
					try {
						
						// AGENT 수집 정보 저장 후 AGENT 상태 체크
						ActJobWorks.getInstance().prcAgStatusPreview(this.jObj.toString());
						
						//CronTab 수집 정보 저장
						CrontabInfo.getInstance().CollectCronTab(this.jObj.toString());
					} catch (Exception e) {
						e.printStackTrace();
					}
				}
			}
			
	    }
	}
}