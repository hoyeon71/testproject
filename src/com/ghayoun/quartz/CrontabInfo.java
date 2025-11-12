package com.ghayoun.quartz;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.quartz.JobExecutionContext;
import org.quartz.JobExecutionException;
import org.quartz.StatefulJob;
import org.springframework.scheduling.quartz.QuartzJobBean;
import org.springframework.web.context.ContextLoader;
import org.springframework.web.context.WebApplicationContext;

import com.ghayoun.common.util.CommonUtil;
import com.ghayoun.common.util.DbUtil;
import com.ghayoun.common.util.DefaultServiceException;
import com.ghayoun.mina.ActJobWorks;
import com.ghayoun.works.component.FileTransComp;
import com.ghayoun.works.domain.CommonBean;
import com.ghayoun.works.service.AttachService;
import com.ghayoun.works.service.JobService;

public class CrontabInfo extends QuartzJobBean implements StatefulJob{
	
	private static final CrontabInfo crontabinfo = new CrontabInfo();
	
	protected final Log logger = LogFactory.getLog(getClass());
	private static final Lock QLOCK = new ReentrantLock();
	
	@Override
	protected void executeInternal(JobExecutionContext arg0) throws JobExecutionException {
		if( com.ghayoun.my.MyInfo.getInstance().isQ() ){
			try {
				cronTabCall();
			} catch (Exception e) {
				e.printStackTrace();
			}
		}
	}
	
	public static CrontabInfo getInstance(){
		return crontabinfo;
	}
	
	
	//에이전트 기동시 크론탭정보 수집.
	public void CollectCronTab(String ag_info) {
		
		logger.debug("#CollectCronTab Start");
		
		Map<String,String> rMap 	= new HashMap<String,String>();
		Map<String, Object> pMap 	= new HashMap<String, Object>();
		String[] arrExpression;
		
		String r_code = "";
		
		try{
			
			JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");

			com.google.gson.JsonObject jObj = new com.google.gson.JsonParser().parse(ag_info).getAsJsonObject();
			
			FileTransComp ftc 			= new FileTransComp();
			
			System.out.println("jObj : " + jObj);

			// AGENT 정보 수집
			pMap.put("host_name", 			CommonUtil.isNull(jObj.get("HOSTNAME")).replaceAll("\"", ""));
			pMap.put("os_name", 			CommonUtil.isNull(jObj.get("OS_NAME")).replaceAll("\"", ""));
			pMap.put("agt_ip", 				CommonUtil.isNull(jObj.get("AGT_IP")).replaceAll("\"", ""));
			pMap.put("agt_port", 			CommonUtil.isNull(jObj.get("AGT_PORT")).replaceAll("\"", ""));
			pMap.put("agt_user_all", 		CommonUtil.isNull(jObj.get("AGT_USER_ALL")).replaceAll("\"", ""));
			pMap.put("ss_user_cd", 			"SYSTEM");
			pMap.put("ss_user_ip", 			"0.0.0.0");
			
			String host_name = CommonUtil.isNull(jObj.get("HOSTNAME")).replaceAll("\"", "");
			String os_name = CommonUtil.isNull(jObj.get("OS_NAME")).replaceAll("\"", "");
			String agt_user_all = CommonUtil.isNull(jObj.get("AGT_USER_ALL")).replaceAll("\"", "");
			String[] cmd_owner = agt_user_all.split(",");
			
			//재기동된 에이전트의 계정들 크론탭정보 먼저 삭제처리. 
			try {
				deleteCrontabInfo(host_name);
			} catch (Exception e1) {
				e1.printStackTrace();
			}
			
			
			for ( int i = 0; i < cmd_owner.length; i++ ) {
				
				
				pMap.put("agent_addr", 	CommonUtil.isNull(jObj.get("AGT_IP")).replaceAll("\"", "")); 
				pMap.put("agent_port", 	CommonUtil.isNull(jObj.get("AGT_PORT_FT")).replaceAll("\"", ""));
				pMap.put("cmd_owner", 	cmd_owner[i]);
				pMap.put("fvc", 		"fvc");
				
				if(os_name.equals("LINUX") || os_name.equals("linux")){
					pMap.put("use_cmd", 		"crontab -l -u" + " " + cmd_owner[i]);
				}else{
					pMap.put("use_cmd", 		"crontab -l" + " " + cmd_owner[i]);
				}
				
				
				String sResult = "";
				try {
					System.out.println("pMap :::: " + pMap);
					sResult = ftc.excuteCm(pMap);
				} catch (Exception e1) {
				}
				
				System.out.println("sResult : " + sResult);
				
//				if(sResult.contains("recognized")) continue;
				if(sResult.contains("no crontab")) continue;
//				if(sResult.contains("unknown")) continue;
//				if(sResult.contains("invalid")) continue;
//				if(sResult.contains("not authorized")) continue;
//				if(sResult.contains("0481-109")) continue;
//				if(sResult.contains("0481-103")) continue;
//				if(sResult.contains("no longer valid")) continue;
//				if(sResult.contains("crontab: can't open")) continue;
				
				StringBuilder sb = new StringBuilder();
				
				//크론탭 조회결과 null 체크
				if(!sResult.trim().isEmpty()){
					
					String[] cronTabCnt = sResult.split("\\n");
						
					ArrayList cronTabRows = new ArrayList();
						
					//'#'으로 시작하는 라인, 공백으로 구성된 라인 제거 
					for (int k = 0; k < cronTabCnt.length; k++) {
						int j = 0;
						if(!cronTabCnt[k].trim().startsWith("#") && !cronTabCnt[k].isEmpty()){      
							cronTabRows.add(j, cronTabCnt[k]); 
							j++; 
						} 
					}
						
					//작업서버의 계정 크론탭 행 단위로 INSERT
					for (int y = 0; y < cronTabRows.size(); y++) {
						Map<String, Object> cronMap = new HashMap<String, Object>();
						
						boolean isLinuxCrontab = false;
						
						String strCommand = "";
						
						isLinuxCrontab = CommonUtil.isLinuxCrontab(cronTabRows.get(y).toString());
	
						arrExpression = cronTabRows.get(y).toString().split("\\s+");
						
						strCommand = CommonUtil.isNull(cronTabRows.get(y));
						strCommand = strCommand.substring(strCommand.indexOf(CommonUtil.isNull(arrExpression[5])));
						
						if(!isLinuxCrontab) {
//							cronMap.put("SYSTEM_GB_NM", system_gb_nm);
//							cronMap.put("SYSTEM_GB_ID", system_gb_id);
							cronMap.put("HOST_NAME", host_name);
							cronMap.put("OS", os_name);
							cronMap.put("IP", CommonUtil.isNull(jObj.get("AGT_IP")).replaceAll("\"", ""));
							cronMap.put("OWNER", cmd_owner[i]);
							cronMap.put("MINUTES", "-");
							cronMap.put("HOURS", "-");
							cronMap.put("MONTHS", "-");
							cronMap.put("DAYS", "-");
							cronMap.put("DAYOFWEEK", "-");
							cronMap.put("COMMAND", sResult);
						}else {
//							cronMap.put("SYSTEM_GB_NM", system_gb_nm);
//							cronMap.put("SYSTEM_GB_ID", system_gb_id);
							cronMap.put("HOST_NAME", host_name);
							cronMap.put("OS", os_name);
							cronMap.put("IP", CommonUtil.isNull(jObj.get("AGT_IP")).replaceAll("\"", ""));
							cronMap.put("OWNER", cmd_owner[i]);
							cronMap.put("MINUTES", arrExpression[0]);
							cronMap.put("HOURS", arrExpression[1]);
							cronMap.put("MONTHS", arrExpression[3]);
							cronMap.put("DAYS", arrExpression[2]);
							cronMap.put("DAYOFWEEK", arrExpression[4]);
							cronMap.put("COMMAND", strCommand);
						}
						
						try {
							insertCrontabInfo(cronMap);
						} catch (Exception e1) {
							// TODO Auto-generated catch block
							e1.printStackTrace();
						}
					}
					cronTabRows.clear();
				}
			}
		}catch(Exception e){
			
		}
		
		logger.debug("#CollectCronTab End");
	}
	
	public void cronTabCall() {
		
		logger.debug("#crontabinfo Start");
		
		List<CommonBean> cmdNodeList = null;
		List<CommonBean> cmdOwnerList = null;
		String s_svr_grp = "";
		String[] arrExpression;
		
		//수집할 작업서버 조회.
		cmdNodeList	= CommonUtil.getCustomCodeAndList("CMD_NODE",new String[]{"s_use_yn","s_c_etc_5"},new String[]{"Y",s_svr_grp});
		
		System.out.println("cmdNodeList : " + cmdNodeList.size());
		
		//WS_CRONTAB_INFO 테이블을 삭제 후 데이터 INSERT
		try {
			deleteCrontabInfo();
		} catch (Exception e1) {
			e1.printStackTrace();
		}
		
		//작업서버의 계정별로 크론탭정보 수집.
		for(int i=0; i<cmdNodeList.size(); i++) {
			
			System.out.println("count : " + i);
			
			CommonBean bean = cmdNodeList.get(i);
			String system_gb_nm 	= CommonUtil.isNull(bean.getSystem_gb_nm());
			String system_gb_id 	= CommonUtil.isNull(bean.getSystem_gb_id());
			String host_name 		= CommonUtil.isNull(bean.getC_cd());
			String host				= CommonUtil.isNull(bean.getC_etc_1());
			String port				= CommonUtil.isNull(bean.getAgt_port_ft());
			String os_gb			= CommonUtil.isNull(bean.getC_etc_4());
			String cmd_ownerList	= CommonUtil.isNull(bean.getC_etc_7());
			String cmd_owner[]		= cmd_ownerList.split(","); 
			
			//작업서버 접속정보 체크
			if("".equals(host_name) || "".equals(cmd_ownerList) || "".equals(host) || "".equals(port) || "".equals(os_gb)) {
				continue;
			}
			
			//윈도우서버는 크롭탭 수집제외.
			if(os_gb.equals("WINDOWS")) {
				System.out.println("os_gb.equals(\"WINDOWS\")"); 
				continue;
			} 
			
			for(int a=0; a<cmd_owner.length; a++) {
				
				Map<String, Object> rMap 	= new HashMap<String, Object>();
				Map<String, Object> reqMap 	= new HashMap<String, Object>();
					
				FileTransComp ftc 			= new FileTransComp();
				
				reqMap.put("agent_addr", 	host); 
				reqMap.put("agent_port", 	port);
				reqMap.put("cmd_owner", 	cmd_owner[a]);
				reqMap.put("fvc", 			"fvc");
				
				if(os_gb.equals("LINUX")){
					reqMap.put("use_cmd", 		"crontab -l -u" + " " + cmd_owner[a]);
				}else{
					reqMap.put("use_cmd", 		"crontab -l" + " " + cmd_owner[a]);
				}
				
				System.out.println("reqMap : " + reqMap);
				
				String sResult = "";
				try {
					sResult = ftc.excuteCm(reqMap);
				} catch (Exception e1) {
				}
				
				System.out.println("sResult : " + sResult);
				
//				if(sResult.contains("recognized")) continue;
				if(sResult.contains("no crontab")) continue;
//				if(sResult.contains("unknown")) continue;
//				if(sResult.contains("invalid")) continue;
//				if(sResult.contains("not authorized")) continue;
//				if(sResult.contains("0481-109")) continue;
//				if(sResult.contains("0481-103")) continue;
//				if(sResult.contains("no longer valid")) continue;
//				if(sResult.contains("crontab: can't open")) continue;
				
				StringBuilder sb = new StringBuilder();
			
				//크론탭 조회결과 null 체크
				if(!sResult.trim().isEmpty()){
					
				String[] cronTabCnt = sResult.split("\\n");
					
				ArrayList cronTabRows = new ArrayList();
					
				//'#'으로 시작하는 라인, 공백으로 구성된 라인 제거 
				for (int k = 0; k < cronTabCnt.length; k++) {
					int j = 0;
					if(!cronTabCnt[k].trim().startsWith("#") && !cronTabCnt[k].isEmpty()){      
						cronTabRows.add(j, cronTabCnt[k]); 
						j++; 
					} 
				}
					
				//작업서버의 계정 크론탭 행 단위로 INSERT
				for (int y = 0; y < cronTabRows.size(); y++) {
					Map<String, Object> cronMap = new HashMap<String, Object>();
					
					boolean isLinuxCrontab = false;
					
					String strCommand = "";
					
					isLinuxCrontab = CommonUtil.isLinuxCrontab(cronTabRows.get(y).toString());
					
					if(!isLinuxCrontab) {
						cronMap.put("SYSTEM_GB_NM", system_gb_nm);
						cronMap.put("SYSTEM_GB_ID", system_gb_id);
						cronMap.put("HOST_NAME", host_name);
						cronMap.put("OS", os_gb);
						cronMap.put("IP", host);
						cronMap.put("OWNER", cmd_owner[a]);
						cronMap.put("MINUTES", "-");
						cronMap.put("HOURS", "-");
						cronMap.put("MONTHS", "-");
						cronMap.put("DAYS", "-");
						cronMap.put("DAYOFWEEK", "-");
						cronMap.put("COMMAND", sResult);
					}else {
						arrExpression = cronTabRows.get(y).toString().split("\\s+");
						
						strCommand = CommonUtil.isNull(cronTabRows.get(y));
						strCommand = strCommand.substring(strCommand.indexOf(CommonUtil.isNull(arrExpression[5])));
						
						cronMap.put("SYSTEM_GB_NM", system_gb_nm);
						cronMap.put("SYSTEM_GB_ID", system_gb_id);
						cronMap.put("HOST_NAME", host_name);
						cronMap.put("OS", os_gb);
						cronMap.put("IP", host);
						cronMap.put("OWNER", cmd_owner[a]);
						cronMap.put("MINUTES", arrExpression[0]);
						cronMap.put("HOURS", arrExpression[1]);
						cronMap.put("MONTHS", arrExpression[3]);
						cronMap.put("DAYS", arrExpression[2]);
						cronMap.put("DAYOFWEEK", arrExpression[4]);
						cronMap.put("COMMAND", strCommand);
					}
					
					try {
						insertCrontabInfo(cronMap);
					} catch (Exception e1) {
						// TODO Auto-generated catch block
						e1.printStackTrace();
					}
				}
				cronTabRows.clear();
			}
		}
	}
		logger.debug("#crontabInfo End");
	}
	

	private void insertCrontabInfo(Map<String, Object> cronmMap) throws Exception{
		Connection conn = null;
		PreparedStatement ps = null;
		
		StringBuffer sql = new StringBuffer();
		
		String ins_system_gb_nm	= CommonUtil.isNull(cronmMap.get("SYSTEM_GB_NM"));
		String ins_system_gb_id	= CommonUtil.isNull(cronmMap.get("SYSTEM_GB_ID"));
		String ins_host_name 	= CommonUtil.isNull(cronmMap.get("HOST_NAME"));
		String ins_os 			= CommonUtil.isNull(cronmMap.get("OS"));
		String ins_ip 			= CommonUtil.isNull(cronmMap.get("IP"));
		String ins_owner 		= CommonUtil.isNull(cronmMap.get("OWNER"));
		String ins_minutes 		= CommonUtil.isNull(cronmMap.get("MINUTES"));
		String ins_hours 		= CommonUtil.isNull(cronmMap.get("HOURS"));
		String ins_days 		= CommonUtil.isNull(cronmMap.get("DAYS"));
		String ins_months 		= CommonUtil.isNull(cronmMap.get("MONTHS"));
		String ins_dayofweek 	= CommonUtil.isNull(cronmMap.get("DAYOFWEEK"));
		String ins_command 		= CommonUtil.isNull(cronmMap.get("COMMAND"));
		
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			conn.setAutoCommit(false);
			
			sql.setLength(0);
			sql.append( "\n 	INSERT INTO WS_CRONTAB_INFO (CRON_CD, SYSTEM_GB_NM, SYSTEM_GB_ID, HOST_NAME, OS, IP, OWNER, MINUTES, HOURS, DAYS, MONTHS, DAYOFWEEK, COMMAND)  ");
			sql.append( "\n 	VALUES ( (SELECT NVL(MAX(TO_NUMBER(CRON_CD)), 0)+1 CRON_CD FROM WS_CRONTAB_INFO), '"+ins_system_gb_nm+"', '"+ins_system_gb_id+"','"+ins_host_name+"','"+ins_os+"','"+ins_ip+"','"+ins_owner+"','"+ins_minutes+"','"+ins_hours+"','"+ins_days+"','"+ins_months+"','"+ins_dayofweek+"','"+ins_command+"')  ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			ps.executeUpdate();
			
			conn.commit();
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			throw e;
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
	}
	
	private void deleteCrontabInfo() throws Exception{
		Connection conn = null;
		PreparedStatement ps = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			conn.setAutoCommit(false);
			
			sql.setLength(0);
			sql.append( "\n 	delete from ws_crontab_info ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			ps.executeUpdate();
			
			conn.commit();
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			throw e;
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
	}
	
	public void deleteCrontabInfo(String host_name) throws Exception{
		Connection conn = null;
		PreparedStatement ps = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			conn.setAutoCommit(false);
			
			sql.setLength(0);
			sql.append( "\n 	delete from ws_crontab_info ");
			sql.append( "\n 	where host_name = '"+host_name+"' ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			ps.executeUpdate();
			
			conn.commit();
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			throw e;
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
	}
	
	public void deleteCrontabInfo(String host_name, String cmd_owner) throws Exception{
		Connection conn = null;
		PreparedStatement ps = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			conn.setAutoCommit(false);
			
			sql.setLength(0);
			sql.append( "\n 	delete from ws_crontab_info ");
			sql.append( "\n 	where host_name = '"+host_name+"' ");
			sql.append( "\n 	and  owner = '"+cmd_owner+"' ");
			
			logger.debug(sql.toString());
			ps = conn.prepareStatement(sql.toString());
			ps.executeUpdate();
			
			conn.commit();
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			throw e;
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
	}
	
	//크론탭 편집 후 크론탭정보 수집.
	public void udt_collectCronTab(Map<String, Object> map) {
			
			logger.debug("#CollectCronTab Start");
			
			Map<String,String> rMap 	= new HashMap<String,String>();
			Map<String, Object> pMap 	= new HashMap<String, Object>();
			String[] arrExpression;
			
			String r_code = "";
			
			try{
				
				JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");

				FileTransComp ftc 			= new FileTransComp();
				
				// AGENT 정보 수집
				pMap.put("agent_addr", 			CommonUtil.isNull(map.get("agent_addr")));
				pMap.put("agent_port", 			CommonUtil.isNull(map.get("agent_port")));
				pMap.put("cmd_owner", 			CommonUtil.isNull(map.get("cmd_owner")));
				pMap.put("os_gb", 			    CommonUtil.isNull(map.get("os_gb")));
				pMap.put("fvc",      			CommonUtil.isNull(map.get("fvc")));
				pMap.put("hostname", 			CommonUtil.isNull(map.get("hostname")));
				
				String hostname = CommonUtil.isNull(map.get("hostname"));
				String os_name = CommonUtil.isNull(map.get("os_gb"));
				String cmd_owner = CommonUtil.isNull(map.get("cmd_owner"));
				String agent_addr = CommonUtil.isNull(map.get("agent_addr"));
				
				try {
					deleteCrontabInfo(hostname, cmd_owner);
				} catch (Exception e1) {
					e1.printStackTrace();
				}
				
				if(os_name.equals("LINUX") || os_name.equals("linux")){
					pMap.put("use_cmd", 		"crontab -l -u" + " " + cmd_owner);
				}else{
					pMap.put("use_cmd", 		"crontab -l" + " " + cmd_owner);
				}
				
				String sResult = "";
				try {
					System.out.println("pMap :::: " + pMap);
					sResult = ftc.excuteCm(pMap);
				} catch (Exception e1) {
				}
				
				System.out.println("sResult : " + sResult);
				
//				if(sResult.contains("recognized")) sResult = "error";
				if(sResult.contains("no crontab")) sResult = "";
//				if(sResult.contains("unknown")) sResult = "";
//				if(sResult.contains("invalid")) sResult = "";
//				if(sResult.contains("not authorized")) sResult = "";
//				if(sResult.contains("0481-109")) sResult = "";
//				if(sResult.contains("0481-103")) sResult = "";
//				if(sResult.contains("no longer valid")) sResult = "";
//				if(sResult.contains("crontab: can't open")) sResult = "";
				
				StringBuilder sb = new StringBuilder();
				
				//크론탭 조회결과 null 체크
				if(!sResult.trim().isEmpty()){
					
					String[] cronTabCnt = sResult.split("\\n");
						
					ArrayList cronTabRows = new ArrayList();
						
					//'#'으로 시작하는 라인, 공백으로 구성된 라인 제거 
					for (int k = 0; k < cronTabCnt.length; k++) {
						int j = 0;
						if(!cronTabCnt[k].trim().startsWith("#") && !cronTabCnt[k].isEmpty()){      
							cronTabRows.add(j, cronTabCnt[k]); 
							j++; 
						} 
					}
						
					//작업서버의 계정 크론탭 행 단위로 INSERT
					for (int y = 0; y < cronTabRows.size(); y++) {
						Map<String, Object> cronMap = new HashMap<String, Object>();
						
						boolean isLinuxCrontab = false;
						
						String strCommand = "";
						
						isLinuxCrontab = CommonUtil.isLinuxCrontab(cronTabRows.get(y).toString());
	
						arrExpression = cronTabRows.get(y).toString().split("\\s+");
						
						strCommand = CommonUtil.isNull(cronTabRows.get(y));
						strCommand = strCommand.substring(strCommand.indexOf(CommonUtil.isNull(arrExpression[5])));
						
						if(!isLinuxCrontab) {
							cronMap.put("HOST_NAME", hostname);
							cronMap.put("OS", os_name);
//							cronMap.put("IP", CommonUtil.isNull(jObj.get("AGT_IP")).replaceAll("\"", ""));
							cronMap.put("IP", agent_addr);
							cronMap.put("OWNER", cmd_owner);
							cronMap.put("MINUTES", "-");
							cronMap.put("HOURS", "-");
							cronMap.put("MONTHS", "-");
							cronMap.put("DAYS", "-");
							cronMap.put("DAYOFWEEK", "-");
							cronMap.put("COMMAND", sResult);
						}else {
							cronMap.put("HOST_NAME", hostname);
							cronMap.put("OS", os_name);
//							cronMap.put("IP", CommonUtil.isNull(jObj.get("AGT_IP")).replaceAll("\"", ""));
							cronMap.put("IP", agent_addr);
							cronMap.put("OWNER", cmd_owner);
							cronMap.put("MINUTES", arrExpression[0]);
							cronMap.put("HOURS", arrExpression[1]);
							cronMap.put("MONTHS", arrExpression[3]);
							cronMap.put("DAYS", arrExpression[2]);
							cronMap.put("DAYOFWEEK", arrExpression[4]);
							cronMap.put("COMMAND", strCommand);
						}
						
						
						try {
							insertCrontabInfo(cronMap);
						} catch (Exception e1) {
							// TODO Auto-generated catch block
							e1.printStackTrace();
						}
					}
					cronTabRows.clear();
				}
			}catch(Exception e){
				logger.info(e);
			}
			
			logger.debug("#CollectCronTab End");
		}
}
	
	