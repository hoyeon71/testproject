package com.ghayoun.mina;

import java.net.*;
import java.nio.charset.Charset;
import java.util.*;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import org.apache.mina.core.buffer.*;
import org.apache.mina.core.future.*;
import org.apache.mina.core.service.*;
import org.apache.mina.core.session.*;
import org.apache.mina.transport.socket.*;
import org.apache.mina.transport.socket.nio.*;
import org.apache.mina.filter.codec.*;
import org.apache.mina.filter.codec.textline.*;
import org.apache.mina.filter.codec.serialization.*;
import org.apache.mina.filter.logging.*;

import com.ghayoun.common.util.CommonUtil;
import com.google.gson.*;

public class AgentHandler extends IoHandlerAdapter {
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private final int IDLE_TIME = 180;//sec
	
	private IoConnector conn;
    private String remoteAddr = "";
    private IoSession ioSess;
    
    private String req_gb = "";
    private boolean bRecv = false;
    private int MAX_RECV = 100;
    private final int MAX_RECV_SYSOUT = 200;
    private long SLEEP = 100;
    private String rMsg = "";
    
    private String p_o = "";
    private String p_n = "";
    
    private static synchronized NioSocketConnector getNSC(){
    	return new NioSocketConnector(1);
    }
    
    public AgentHandler(String host,int port,String req_gb) throws Exception {
    	
    	try{
    		if( CommonUtil.toArrayList("SUB,WORKOUT".split(",")).contains(req_gb) ){
    			this.setAp(host, port);
    		}
    		
    		this.bRecv = false;
    		
	    	this.conn = getNSC();
	    	this.conn.setConnectTimeoutMillis(3000);
	    	
	    	CustomTextLineCodecFactory ctlCodec = new CustomTextLineCodecFactory();
	    	this.conn.getFilterChain().addLast("codec",new ProtocolCodecFilter(ctlCodec));
	        //this.conn.getFilterChain().addLast("logger", new LoggingFilter());
	        this.conn.setHandler(this);
	        
	        ConnectFuture connFuture = this.conn.connect(new InetSocketAddress(host, port));
	        connFuture.awaitUninterruptibly();
	        
	        if(!connFuture.isConnected()) throw new Exception("Not Connected. : "+host+":"+port);
	        
	        this.ioSess = connFuture.getSession();
	        
	        this.req_gb = req_gb;
	        
    	}catch(Exception e){
    		this.close();
    		throw e;
    	}
    }

    public void setRecvSleep(int max_recv,long sleep){
    	this.MAX_RECV = max_recv;
    	this.SLEEP = sleep;
    }
    
    public void sessionCreated(IoSession sess) {
		this.remoteAddr = ((InetSocketAddress) sess.getRemoteAddress()).getAddress().getHostAddress();  
		
		org.apache.mina.transport.socket.SocketSessionConfig cfg = (org.apache.mina.transport.socket.SocketSessionConfig) sess.getConfig();
		cfg.setSoLinger(0);
		
		logger.debug("["+this.remoteAddr+"] connected.");  
	}   
	public void sessionClosed(IoSession sess) throws Exception {
		this.close();
		logger.debug("["+this.remoteAddr+"] disconnected.");  
	}
	
	public void sessionOpened(IoSession sess) throws Exception {
		logger.debug("["+this.remoteAddr+"] session opened.");  
		
		sess.getConfig().setIdleTime(IdleStatus.BOTH_IDLE, IDLE_TIME);
		//sess.getConfig().setUseReadOperation(true);
	}
	public void exceptionCaught(IoSession sess, Throwable cause) throws Exception {
		this.close();
		logger.error(" Error:" , cause);
	}
	public void sessionIdle(IoSession sess, IdleStatus status) throws Exception {
		this.close();
	}
	
	public void messageSent(IoSession session, Object message) throws Exception {
		logger.debug("["+this.remoteAddr+"] Send Msg:"+message);  
		
	}
	public void messageReceived(IoSession sess, Object message) throws Exception {
		String msg = CommonUtil.isNull(message);

		logger.debug("["+this.remoteAddr+"] Recv Msg:"+msg);  
		
		this.rMsg = msg;
		
		if( !"".equals(this.rMsg) ) this.bRecv = true;
	}
	
	public Map<String,String> sendMsg(String msg){
		this.bRecv = false;

		Map<String,String> rMap = new HashMap<String,String>(); 
		rMap.put("r_code", "-1");
		rMap.put("r_msg", "-1");
		
		if( !(this.conn.isActive() && this.ioSess.isConnected()) ){
			rMap.put("r_msg", "Agent Disconnected!!");
			return rMap;
		}
		try{
			if( "Q".equals(msg) ){
				this.req_gb = "Q";
				msg = "{'req_gb':'Q'}";
				//CommonUtil.sleepRun(1000);
			}
			
			if(this.p_o.length()>0 && this.p_n.length()>0){
				JsonObject jObj = new JsonObject();
				jObj.addProperty("req_gb", this.req_gb);
				jObj.addProperty("p_o", this.p_o);
				jObj.addProperty("p_n", this.p_n);
				jObj.addProperty("p_c", CommonUtil.toCrypEnc(msg));
				
				msg = jObj.toString();
			}
			
			this.ioSess.write(msg);
			
			int iMax = this.MAX_RECV;
			if("SYSOUT".equals(this.req_gb)) iMax = this.MAX_RECV_SYSOUT;
			
			for(int i=0; i<=iMax; i++) {
				if(this.bRecv){
					if( CommonUtil.toArrayList("LIVE,SUB,KILL,RUNOK,SETCONFS,SETKMCRON".split(",")).contains(this.req_gb) ){
						if("1".equals(this.rMsg)) rMap.put("r_code", "1");
					}else{
						if(!"-1".equals(this.rMsg)) rMap.put("r_code", "1");
					}
					
					rMap.put("r_msg", this.rMsg);
					break;
				}else{
					rMap.put("r_msg", "No Response to Agent");
					CommonUtil.sleepRun(this.SLEEP);
				}
			}
		}catch(Exception e){
			logger.error(" msgSend Error:" + e);
		}finally{
			//ExecutorService es = Executors.newSingleThreadExecutor();
			//try{
			//	es.submit(new CloseRun(this.conn));
			//}catch(Exception e){}finally{
			//	es.shutdown();
			//}
			
			this.close();
		}
		return rMap;
	}
	
	private synchronized void close(){
		try{
			if(this.conn!=null){
				this.conn.dispose(false);
			}
		}catch(Exception e){
			logger.error(" Close Error:" + e);
		}
	}
	
	private void setAp(String host, int port){
		try{
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb","AP");
			Map<String,String> rMap = new AgentHandler(host,port,"AP").sendMsg(jObj.toString());
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( "1".equals(r_code) ){
				this.p_o = CommonUtil.toCrypDec(rMap.get("r_msg"));
				this.p_n = p_o.substring(p_o.length()-5,p_o.length());
				
				this.p_o = CommonUtil.isNull(CommonUtil.toCrypEnc(this.p_o));
				this.p_n = CommonUtil.isNull(CommonUtil.toCrypEnc(this.p_n));
			}
		}catch(Exception e){
			if("R".equals(CommonUtil.getMessage("Q_JOB_SUB_LOG_YN"))){
				logger.error(" setAp Error:" + e);
			}
		}
	}
	
	class CloseRun implements Runnable {
		
		private IoConnector conn = null;
		CloseRun(IoConnector conn){
			this.conn = conn;
		}
		public void run(){
			try{
				if(this.conn!=null){
					try{Thread.sleep(1000);}catch(Exception e){}
					
					this.conn.dispose(false);
				}
			}catch(Exception e){
				logger.error(" Close Error:" , e);
			}
	    }
	}
	
}
