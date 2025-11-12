package com.ghayoun.my;

import java.net.InetAddress;
import java.net.Socket;
import java.util.*;

import com.google.gson.*;

import org.apache.commons.collections.map.HashedMap;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.common.util.*;
import com.ghayoun.works.domain.*;

import com.ghayoun.mina.*;

public class MyExe {
	private static final MyExe myExe = new MyExe();
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private MyExe(){
		
	}
	
	public static MyExe getInstance(){
		return myExe;
	}
	
	public String getSysout(String job_gb, String cmd_node, String order_ymd, String job_id, String run_cnt) throws Exception{
		String output = "";
		
		try{
			
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",cmd_node);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(),"0");
			
			String req_gb = "SYSOUT";
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb",req_gb);
			jObj.addProperty("order_ymd",order_ymd);
			jObj.addProperty("job_id",job_id);
			jObj.addProperty("run_cnt",run_cnt);
			jObj.addProperty("max_byte",CommonUtil.getMessage("SYSOUT.MAX_BYTE"));
			
			Map<String,String> rMap = new AgentHandler(host,Integer.parseInt(port),req_gb).sendMsg(jObj.toString());
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( "1".equals(r_code) ){
				output = CommonUtil.isNull(rMap.get("r_msg"));
			}else{
				throw new Exception(CommonUtil.isNull(rMap.get("r_msg")));
			}
		}catch(Exception e){
			throw e;
		}
		
		return output;
	}

	public String getWorkout(String gb, String cmd_node, String file_path, String file_nm) throws Exception{
		String output = "";
		
		try{
			
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",cmd_node);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(),"0");
			
			if("SSH".equals(CommonUtil.isNull(bean.getC_etc_3()))) return "SSH MODE is Not Supperted.";
			
			String req_gb = "WORKOUT";
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb",req_gb);
			jObj.addProperty("file_path",CommonUtil.toHtmlDec(file_path));
			jObj.addProperty("file_nm",CommonUtil.toHtmlDec(file_nm));
			jObj.addProperty("max_byte",CommonUtil.getMessage(gb+".MAX_BYTE"));
			
			Map<String,String> rMap = new AgentHandler(host,Integer.parseInt(port),req_gb).sendMsg(jObj.toString());
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( "1".equals(r_code) ){
				output = CommonUtil.isNull(rMap.get("r_msg"));
			}else{
				throw new Exception(CommonUtil.isNull(rMap.get("r_msg")));
			}
		}catch(Exception e){
			throw e;
		}
		
		return output;
	}
	
	public boolean getAgstat(String cmd_node) throws Exception{
		boolean bChk = false;
		
		try{
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",cmd_node);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(),"0");
			
			String req_gb = "LIVE";
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb",req_gb);
			
			Map<String,String> rMap = new AgentHandler(host,Integer.parseInt(port),req_gb).sendMsg(jObj.toString());
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( "1".equals(r_code) ) bChk = true;
		}catch(Exception e){
			throw e;
		}
		
		return bChk;
	}

	public String getAgMsg(String req_gb, String cmd_node) throws Exception{
		String r_msg = "";
		try{
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",cmd_node);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(),"0");
			
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb",req_gb);
			
			Map<String,String> rMap = new AgentHandler(host,Integer.parseInt(port),req_gb).sendMsg(jObj.toString());
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( "1".equals(r_code) ){
				r_msg = CommonUtil.isNull(rMap.get("r_msg"));
			}else{
				throw new Exception(CommonUtil.isNull(rMap.get("r_msg")));
			}
		}catch(Exception e){
			throw e;
		}
		
		return r_msg;
	}
	
	public String getAgPreViewMsg(String req_gb, String host_name, String agt_ip, String agt_port, String agt_port_ft) throws Exception{

		if(req_gb.equals("CONNCHK")) {
			String r_msg 	= "";
			//01 : 정상 02 : 통신 실패
			//에이전트 결과 값
			String result	= "";
			//에이전트 포트 체크
			String result1	= "";
			//에이전트 파일 포트 체크
			String result2	= "";
			
			try{
				String m_host_name = "";
				if(CommonUtil.isWindows()){
					m_host_name = CommonUtil.isNull(System.getenv("COMPUTERNAME"));
				}else{
					m_host_name = CommonUtil.isNull(System.getenv("HOSTNAME"));
				}
				if("".equals(m_host_name)) m_host_name = CommonUtil.isNull(InetAddress.getLocalHost().getHostName());
				m_host_name = m_host_name.toLowerCase();
				
				Map<String,String> rMap = new HashedMap();
				try{
					JsonObject jObj = new JsonObject();
					jObj.addProperty("req_gb",req_gb);
					jObj.addProperty("server_port",CommonUtil.getMessage(CommonUtil.getMessage("host.prop."+m_host_name) + ".mina.svr.port"));
					rMap = new AgentHandler(agt_ip,Integer.parseInt(agt_port),req_gb).sendMsg(jObj.toString());
					
					String r_code = CommonUtil.isNull(rMap.get("r_code"));
					result1 = r_code.equals("1")?"01":"02";
				}catch(Exception e){
					result1 	= "02";
				}
				
				com.google.gson.JsonObject jObj = new com.google.gson.JsonObject();
				result = CommonUtil.isNull(rMap.get("r_msg"), "-1");
				if(!result.equals("-1")) {
					jObj = new com.google.gson.JsonParser().parse(result).getAsJsonObject();
				} else {
					jObj.addProperty("MGR_STATUS", "02");
					jObj.addProperty("AGT_STATUS", result1);
				}
				
				Socket conn = null;
				try{
					conn = new Socket(agt_ip,Integer.parseInt(agt_port_ft));
					result2 = conn.isConnected()?"01":"02";
				}catch(Exception e){
					result2 	= "02";
				}finally{
					try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
				}
				jObj.addProperty("AGT_FT_STATUS", result2);
				
				r_msg = jObj.toString();
//				r_msg = result1 + result2 + jObj.toString();
				
			}catch(Exception e){
				throw e;
			}
			
			return r_msg;
			
		} else if(req_gb.equals("GETCONFS")) {
			String r_msg 	= "";
			String r_msg1 	= "";
			String r_msg2 	= "";
			
			try{
				JsonObject jObj = new JsonObject();
				jObj.addProperty("req_gb",req_gb);
				Map<String,String> rMap = new HashedMap();
				try{
					rMap = new AgentHandler(agt_ip,Integer.parseInt(agt_port),req_gb).sendMsg(jObj.toString());
				}catch(Exception e){
					r_msg 	= "0";
				}
				String r_code = CommonUtil.isNull(rMap.get("r_code"));
				r_msg2 = CommonUtil.isNull(rMap.get("r_msg"));
				try{
					rMap = new AgentHandler(agt_ip,Integer.parseInt(agt_port_ft),req_gb).sendMsg(jObj.toString());
				}catch(Exception e){
					r_msg1 	= "0";
				}
				String r_code2 = CommonUtil.isNull(rMap.get("r_code"));
//				r_msg2 = CommonUtil.isNull(rMap.get("r_msg"));
				
				if(!r_msg.startsWith("0")) {
					if(!r_code.equals("1")) {
						r_msg = "1";
					} else {
						r_msg = "2";
					}
				}
				
				if(!r_msg1.startsWith("0")) {
					if(!r_code2.equals("1")) {
						r_msg1 = "1";
					} else {
						r_msg1 = "2";
					}
				}
				
				r_msg += r_msg1 + r_msg2;
				
			}catch(Exception e){
				throw e;
			}
			
			return r_msg;
		} else {
			return "";
		}
	}
	
	public boolean getAgtStatusCheck(String host, String port) throws Exception {
		
		boolean bChk = false;
		
		try{
			
			String req_gb = "LIVE";
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb",req_gb);
			
			logger.info("host : " + host);
			logger.info("port : " + Integer.parseInt(port));
			logger.info("req_gb : " + req_gb);
			logger.info("jObj.toString() : " + jObj.toString());
			
			Map<String,String> rMap = new AgentHandler(host,Integer.parseInt(port),req_gb).sendMsg(jObj.toString());
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			
			logger.info("r_code : " + r_code);
			
			if( "1".equals(r_code) ) bChk = true;
		}catch(Exception e){
			throw e;
		}
		
		return bChk;
	}
	
}
