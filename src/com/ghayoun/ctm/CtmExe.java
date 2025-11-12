package com.ghayoun.ctm;

import java.sql.*;
import java.io.*;
import java.util.*;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;
import java.text.*;

import javax.servlet.http.HttpServletRequest;
import javax.xml.bind.JAXBContext;
import javax.xml.bind.JAXBElement;
import javax.xml.bind.Marshaller;
import javax.xml.bind.Unmarshaller;
import javax.xml.soap.MessageFactory;
import javax.xml.soap.SOAPBody;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.common.util.*;
import com.ghayoun.ctm.bean.*;
import com.ghayoun.ctm.xml.*;
import com.ghayoun.mina.AgentHandler;
import com.ghayoun.works.domain.*;
import com.ghayoun.works.service.*;
import com.google.gson.JsonObject;

public class CtmExe {
	private static final CtmExe ctmExe = new CtmExe();
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private CtmExe(){
		
	}
	
	public static CtmExe getInstance(){
		return ctmExe;
	}
	
	public synchronized Map<String, Object> prcAddCond(String data_center, String cond_name, String order_ymd){
		Map<String, Object> rMap = new HashMap<String, Object>();
		
		rMap.put("r_code", "1");
		rMap.put("r_msgcode", "DEBUG.01");
		try{
			
			if(!CtmDb.getInstance().isCond(data_center, cond_name, order_ymd)){
				String errMsg = "";
				try{
					this.agAddCond(data_center, cond_name, order_ymd);
				}catch(Exception e){
					errMsg = "["+order_ymd+":"+cond_name+"=>"+e.getMessage()+"]";
				}
				if(!CtmDb.getInstance().isCond(data_center, cond_name, order_ymd))  throw new Exception(errMsg);
			}
			
		}catch(Exception e){
			rMap.put("r_code", "-1");
			rMap.put("r_msgcode", "ERROR.01");
			rMap.put("r_msg", e.getMessage());
		}
		
		return rMap;
	}
	private void agAddCond(String data_center, String cond_name, String order_ymd) throws Exception{
		String output = "";
		
		try{
			String ctm_ag = CommonUtil.getMessage("CTM."+data_center+".AG");
			String cmd_owner = CommonUtil.getMessage("CTM."+data_center+".OWNER");
			
			String condNm = cond_name;
			if(cond_name.indexOf(",") > 0) {
				cmd_owner 	= cond_name.split(",")[0];
				condNm 		= cond_name.split(",")[1];
			}
			
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",ctm_ag);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(),"0");
			
			String cmd = "ctmcontb -ADD "+condNm+" "+order_ymd.substring(4)+" ";
			cmd = CommonUtil.toCrypEnc(cmd);
			
			String req_gb = "CTM_ADD_COND";
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb",req_gb);
			jObj.addProperty("cmd_owner",cmd_owner);
			jObj.addProperty("cmd",cmd);
			
			AgentHandler ah = new AgentHandler(host,Integer.parseInt(port),req_gb);
			ah.setRecvSleep(20,500);
			Map<String,String> rMap = ah.sendMsg(jObj.toString());
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( "1".equals(r_code) ){
				output = CommonUtil.isNull(rMap.get("r_msg"));
				
				if(output.startsWith("-1")) throw new Exception(output);
			}else{
				throw new Exception(CommonUtil.isNull(rMap.get("r_msg")));
			}
		}catch(Exception e){
			throw e;
		}
		
	}
	private void agDelCond(String data_center, String cond_name, String order_ymd) throws Exception{
		String output = "";
		
		try{
			String ctm_ag = CommonUtil.getMessage("CTM."+data_center+".AG");
			String cmd_owner = CommonUtil.getMessage("CTM."+data_center+".OWNER");
			
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",ctm_ag);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(),"0");
			
			String cmd = "ctmcontb -DELETE "+cond_name+" "+order_ymd.substring(4)+" ";
			cmd = CommonUtil.toCrypEnc(cmd);
			
			String req_gb = "CTM_DEL_COND";
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb",req_gb);
			jObj.addProperty("cmd_owner",cmd_owner);
			jObj.addProperty("cmd",cmd);
			
			AgentHandler ah = new AgentHandler(host,Integer.parseInt(port),req_gb);
			ah.setRecvSleep(20,500);
			Map<String,String> rMap = ah.sendMsg(jObj.toString());
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( "1".equals(r_code) ){
				output = CommonUtil.isNull(rMap.get("r_msg"));
				
				if(output.startsWith("-1")) throw new Exception(output);
			}else{
				throw new Exception(CommonUtil.isNull(rMap.get("r_msg")));
			}
		}catch(Exception e){
			throw e;
		}
		
	}


	public synchronized Map<String, Object> prcJobActs(Map<String, Object> paramMap, String flag, String user_cd) {
		Map<String, Object> rMap = new HashMap<String, Object>();
		
		rMap.put("r_code", "1");
		rMap.put("r_msgcode", "DEBUG.01");
		rMap.put("actjobs", new ArrayList<CtmJobBean>());
		try{
			String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
			String order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
			String s_order_ids = CommonUtil.isNull(paramMap.get("s_order_ids"));
			
			if("".equals(s_order_ids)) throw new Exception("order ids is null");
			
			CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(data_center);
			
			Map<String,CtmJobBean> mCtmJobs = CtmEmDb.getInstance().getActJobList(paramMap, ctmInfo.getAct_net_nm());
			
			List<String> keys = CommonUtil.getKeys(mCtmJobs.keySet());
			for(int i=0;i<keys.size();i++){
				CtmJobBean bean = mCtmJobs.get(keys.get(i));
				
				try{
					if("job_kill".equals(flag) && "Executing".equals(bean.getStatus()) ){
						this.agJobAct(data_center, bean.getOrder_id(), "KILL",""
								,bean.getOrder_ymd(), bean.getJob_id(), user_cd);
						
					}else if("job_hold".equals(flag) && !"1".equals(bean.getHold_flag()) ){
						this.agJobAct(data_center, bean.getOrder_id(), "HOLD",""
								,bean.getOrder_ymd(), bean.getJob_id(), user_cd);
						
					}else if("job_free".equals(flag) && "1".equals(bean.getHold_flag()) ){
						this.agJobAct(data_center, bean.getOrder_id(), "FREE",""
								,bean.getOrder_ymd(), bean.getJob_id(), user_cd);
						
					}else if("job_del".equals(flag) && "1".equals(bean.getHold_flag()) && !"Executing".equals(bean.getStatus()) && !"Deleted".equals(bean.getState()) ){
						this.agJobAct(data_center, bean.getOrder_id(), "DELETE",""
								,bean.getOrder_ymd(), bean.getJob_id(), user_cd);
						
					}else if("job_undel".equals(flag) && "Deleted".equals(bean.getState()) ){
						this.agJobAct(data_center, bean.getOrder_id(), "UNDELETE",""
								,bean.getOrder_ymd(), bean.getJob_id(), user_cd);
						
					}else if("job_rerun".equals(flag) && bean.getStatus().startsWith("Ended") ){
						this.agJobAct(data_center, bean.getOrder_id(), "RERUN",""
								,bean.getOrder_ymd(), bean.getJob_id(), user_cd);
						
					}else if("job_confirm".equals(flag) && "1".equals(bean.getConfirm_flag()) ){
						this.agJobAct(data_center, bean.getOrder_id(), "CONFIRM",""
								,bean.getOrder_ymd(), bean.getJob_id(), user_cd);
						
					}else if("job_fok".equals(flag) && "1".equals(bean.getHold_flag()) ){
						this.agJobAct(data_center, bean.getOrder_id(), "SETTOOK",""
								,bean.getOrder_ymd(), bean.getJob_id(), user_cd);
						
					}else throw new Exception("not support.["+flag+"]");
					
					((List<CtmJobBean>)rMap.get("actjobs")).add(bean);
					
					
				}catch(Exception e){}
				
			}
			
		}catch(Exception e){
			rMap.put("r_code", "-1");
			rMap.put("r_msgcode", "ERROR.01");
			rMap.put("r_msg", e.getMessage());
		}
		return rMap;
	}
	public void agJobAct(String data_center, String order_id, String act, String prams
											,String order_ymd, String job_name, String user_cd) throws Exception{
		String output = "";
		
		try{
			String ctm_ag = CommonUtil.getMessage("CTM."+data_center+".AG");
			String cmd_owner = CommonUtil.getMessage("CTM."+data_center+".OWNER");
			
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",ctm_ag);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(),"0");
			
			String cmd = "";
			if("KILL".equals(act)) cmd = "ctmkilljob -ORDERID "+order_id+" ";
			else if("UDT".equals(act)) cmd = "ctmpsm -FULLUPDATE "+order_id+" "+prams+" ";
			else cmd = "ctmpsm -UPDATEAJF "+order_id+" "+act+" ";
			cmd = CommonUtil.toCrypEnc(cmd);
			
			String req_gb = "CTM_JOB_ACT";
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb",req_gb);
			jObj.addProperty("cmd_owner",cmd_owner);
			jObj.addProperty("cmd",cmd);
			
			AgentHandler ah = new AgentHandler(host,Integer.parseInt(port),req_gb);
			ah.setRecvSleep(20,500);
			
			String logdate = CommonUtil.getCurDate("YMD");
			String logtime = CommonUtil.getCurTime("HHMMSS");
			String keystmp = CommonUtil.rpad(System.currentTimeMillis()+"", 22, "0");
			String log_gb = "";
			
			Map<String,String> rMap = ah.sendMsg(jObj.toString());
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( "1".equals(r_code) ){
				output = CommonUtil.isNull(rMap.get("r_msg"));
				
				if(output.startsWith("-1")) throw new Exception(output);
				
				if("KILL".equals(act)) log_gb = "23";
				else if("HOLD".equals(act)) log_gb = "08";
				else if("FREE".equals(act)) log_gb = "09";
				else if("DELETE".equals(act)) log_gb = "24";
				else if("UNDELETE".equals(act)) log_gb = "25";
				else if("RERUN".equals(act)) log_gb = "17";
				else if("CONFIRM".equals(act)) log_gb = "07";
				else if("SETTOOK".equals(act)) log_gb = "15";
				else if("UDT".equals(act)) log_gb = "06";
				else return;
				
				CtmWorks.getInstance().prcActJobLogUser(logdate, logtime, keystmp
											, data_center, order_ymd, order_id, log_gb, job_name, user_cd);
				
			}else{
				throw new Exception(CommonUtil.isNull(rMap.get("r_msg")));
			}
		}catch(Exception e){
			throw e;
		}
		
	}

	public List<String> agJobForecast(String data_center, String sched_table, String job_name, String year) throws Exception{
		
		List<String> ymds = new ArrayList<String>();
		try{
			String ctm_ag = CommonUtil.getMessage("CTM."+data_center+".AG");
			String cmd_owner = CommonUtil.getMessage("CTM."+data_center+".OWNER");
			
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",ctm_ag);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(),"0");
			
			String cmd = "ctmrpln YJ Y "+sched_table+" "+job_name+" "+year+" | perl -ne 'print if 30..45'";
			cmd = CommonUtil.toCrypEnc(cmd);
			
			String req_gb = "CTM_JOB_FORECAST";
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb",req_gb);
			jObj.addProperty("cmd_owner",cmd_owner);
			jObj.addProperty("cmd",cmd);
			
			AgentHandler ah = new AgentHandler(host,Integer.parseInt(port),req_gb);
			ah.setRecvSleep(20,500);
			Map<String,String> rMap = ah.sendMsg(jObj.toString());
			
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( "1".equals(r_code) ){
				String output = CommonUtil.isNull(rMap.get("r_msg"));
				
				if(output.startsWith("-1")) throw new Exception(output);
				
				String[] monIndex = {"JAN","FEB","MAR","APR","MAY","JUN","JUL","AUG","SEP","OCT","NOV","DEC"};
				String[] monNums = {"01","02","03","04","05","06","07","08","09","10","11","12"};
				for(int k=0; k<monIndex.length; k++){
					int idx = output.indexOf(monIndex[k])+4;
					String sTmp = output.substring(idx,idx+31);
					
					for(int i=0;i<31;i++){
						if(sTmp.charAt(i)=='*'){
							String day = (i+1)+"";
							if(day.length()==1) day="0"+day;
							
							ymds.add(year+monNums[k]+day);
						}
					}
				}
			}else{
				throw new Exception(CommonUtil.isNull(rMap.get("r_msg")));
			}
		}catch(Exception e){
			throw e;
		}
		
		return ymds;
	}

	public String agJobWhy(String data_center, String order_id) throws Exception{
		
		String output = "";
		try{
			String ctm_ag = CommonUtil.getMessage("CTM."+data_center+".AG");
			String cmd_owner = CommonUtil.getMessage("CTM."+data_center+".OWNER");
			
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",ctm_ag);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(),"0");
			
			String cmd = "ctmwhy "+order_id+" ";
			cmd = CommonUtil.toCrypEnc(cmd);
			
			String req_gb = "CTM_JOB_WHY";
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb",req_gb);
			jObj.addProperty("cmd_owner",cmd_owner);
			jObj.addProperty("cmd",cmd);
			jObj.addProperty("max_byte",CommonUtil.getMessage("SYSOUT_CTM.MAX_BYTE"));
			
			AgentHandler ah = new AgentHandler(host,Integer.parseInt(port),req_gb);
			ah.setRecvSleep(20,500);
			Map<String,String> rMap = ah.sendMsg(jObj.toString());
			
			output = CommonUtil.isNull(rMap.get("r_msg"));
			/*
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( "1".equals(r_code) ){
				output = CommonUtil.isNull(rMap.get("r_msg"));
				
				if(output.startsWith("-1\n")) throw new Exception(output);
				
			}else{
				throw new Exception(CommonUtil.isNull(rMap.get("r_msg")));
			}
			*/
		}catch(Exception e){
			throw e;
		}
		
		return output;
	}
	
	public String agJobSysout(String data_center, String order_id, String run_cnt) throws Exception{
		
		String output = "";
		try{
			String ctm_ag = CommonUtil.getMessage("CTM."+data_center+".AG");
			String cmd_owner = CommonUtil.getMessage("CTM."+data_center+".OWNER");
			
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",ctm_ag);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(),"0");
			
			String cmd = "ctmpsm -LISTOUTPUT "+order_id+" -OUTPUTNUMBER "+run_cnt;
			cmd = CommonUtil.toCrypEnc(cmd);
			
			String req_gb = "CTM_JOB_SYSOUT";
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb",req_gb);
			jObj.addProperty("cmd_owner",cmd_owner);
			jObj.addProperty("cmd",cmd);
			jObj.addProperty("max_byte",CommonUtil.getMessage("SYSOUT_CTM.MAX_BYTE"));
			
			AgentHandler ah = new AgentHandler(host,Integer.parseInt(port),req_gb);
			ah.setRecvSleep(120,1000);
			Map<String,String> rMap = ah.sendMsg(jObj.toString());
			
			output = CommonUtil.isNull(rMap.get("r_msg"));
			/*
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( "1".equals(r_code) ){
				output = CommonUtil.isNull(rMap.get("r_msg"));
				
				if(output.startsWith("-1\n")) throw new Exception(output);
				
			}else{
				throw new Exception(CommonUtil.isNull(rMap.get("r_msg")));
			}
			*/
		}catch(Exception e){
			throw e;
		}
		
		return output;
	}
	
	// em---------------------------
	
	private String getJobDefXml(String doc_gb, CtmJobBean jobBean) throws Exception{
		
		String xml = "";
		try{
			String data_center = jobBean.getData_center();
			String sched_table = jobBean.getSched_table();
			String job_name = jobBean.getJob_name();
			String ver_seq = jobBean.getVer_seq();
			if("".equals(job_name) || "".equals(ver_seq)) throw new Exception("job or ver is null.["+job_name+"]["+ver_seq+"]");
			if( "01".equals(doc_gb) ){
				Map<String,Object> pMap = new HashMap<String,Object>();
				pMap.put("s_data_center", data_center);
				pMap.put("s_job_id", job_name);
				pMap.put("s_ver_seq", ver_seq);
				
				ObjectFactory objectFactory = new ObjectFactory();
				
				DefJobData jobData 	= objectFactory.createDefJobData();
				
				jobData.setRETRO("0");
				jobData.setSYSDB("0");
				jobData.setSHIFT("Ignore Job");
				jobData.setAUTOARCH("0");
				
				jobData.setDATACENTER		(CommonUtil.toHtmlDec(data_center));
				jobData.setPARENTFOLDER		(CommonUtil.toHtmlDec(sched_table));
				jobData.setTABLENAME		(CommonUtil.toHtmlDec(sched_table));
				
				jobData.setJOBNAME			(CommonUtil.toHtmlDec(jobBean.getJob_name()));
				
				jobData.setAPPLICATION		(CommonUtil.toHtmlDec(jobBean.getAppl_name()));
				jobData.setGROUP			(CommonUtil.toHtmlDec(jobBean.getGroup_name()));
				jobData.setSUBAPPLICATION	(CommonUtil.toHtmlDec(jobBean.getGroup_name()));
				if(!"".equals(jobBean.getDescription())) jobData.setDESCRIPTION		(CommonUtil.toHtmlDec(jobBean.getDescription()));
				
				if(!"".equals(jobBean.getActive_from())) jobData.setACTIVEFROM		(CommonUtil.toHtmlDec(jobBean.getActive_from()));
				if(!"".equals(jobBean.getActive_till())) jobData.setACTIVETILL		(CommonUtil.toHtmlDec(jobBean.getActive_till()));
				
				if(!"".equals(jobBean.getAppl_type())) jobData.setAPPLTYPE		(CommonUtil.toHtmlDec(jobBean.getAppl_type()));
				if(!"".equals(jobBean.getAppl_type())) jobData.setAPPLFORM		(CommonUtil.getMessage("CTM.APPL."+jobBean.getAppl_type()+".FORM"));
				//jobData.setAPPLFORM			();
				//jobData.setAPPLVER			();
				
				jobData.setTASKTYPE			(CommonUtil.toHtmlDec(jobBean.getTask_type()));
				
				if(!"".equals(jobBean.getMemname())) 	jobData.setMEMNAME			(CommonUtil.toHtmlDec(jobBean.getMemname()));
				if(!"".equals(jobBean.getMem_lib())) 	jobData.setMEMLIB			(CommonUtil.toHtmlDec(jobBean.getMem_lib()));
				if(!"".equals(jobBean.getCmd_line())) 	jobData.setCMDLINE			(CommonUtil.toHtmlDec(jobBean.getCmd_line ()));
				if(!"".equals(jobBean.getAuthor())) 	jobData.setAUTHOR			(CommonUtil.toHtmlDec(jobBean.getAuthor()));
				if(!"".equals(jobBean.getOwner())) 		jobData.setOWNER			(CommonUtil.toHtmlDec(jobBean.getOwner()));
				if(!"".equals(jobBean.getPriority())) 	jobData.setPRIORITY			(CommonUtil.toHtmlDec(jobBean.getPriority()));
				
				jobData.setCRITICAL			(CommonUtil.toHtmlDec(jobBean.getCritical()));
				jobData.setCONFIRM			(CommonUtil.toHtmlDec(jobBean.getConfirm_flag()));
				jobData.setCYCLIC			(CommonUtil.toHtmlDec(jobBean.getCyclic()));
				
				if(!"".equals(jobBean.getCyclic_type())) 	jobData.setCYCLICTYPE		(CommonUtil.toHtmlDec(jobBean.getCyclic_type()));
				if(!"".equals(jobBean.getCyclic_ind())) 	jobData.setINDCYCLIC		(CommonUtil.toHtmlDec(jobBean.getCyclic_ind()));
				if(!"".equals(jobBean.getCyclic_tolerance())){
					jobData.setCYCLICTOLERANCE			(Integer.parseInt(jobBean.getCyclic_tolerance()));
				}
				
				if(!"".equals(jobBean.getCyclic_interval())) 			jobData.setINTERVAL					(CommonUtil.toHtmlDec(jobBean.getCyclic_interval()));
				if(!"".equals(jobBean.getCyclic_interval_sequence())) 	jobData.setCYCLICINTERVALSEQUENCE	(CommonUtil.toHtmlDec(jobBean.getCyclic_interval_sequence()));
				if(!"".equals(jobBean.getCyclic_specific_times())) 		jobData.setCYCLICTIMESSEQUENCE		(CommonUtil.toHtmlDec(jobBean.getCyclic_specific_times()));
				if(!"".equals(jobBean.getCyclic_max_rerun())){
					jobData.setMAXRERUN					(Integer.parseInt(jobBean.getCyclic_max_rerun()));
				}
				
				if(!"".equals(jobBean.getNode_id())) 		jobData.setNODEID			(CommonUtil.toHtmlDec(jobBean.getNode_id()));
				if(!"".equals(jobBean.getDays_and_or())) 	jobData.setDAYSANDOR		(CommonUtil.toHtmlDec(jobBean.getDays_and_or()));
				if(!"".equals(jobBean.getDays_cal())) 		jobData.setDAYSCAL			(CommonUtil.toHtmlDec(jobBean.getDays_cal()));
				if(!"".equals(jobBean.getWeeks_cal())) 		jobData.setWEEKSCAL			(CommonUtil.toHtmlDec(jobBean.getWeeks_cal()));
				if(!"".equals(jobBean.getDay_str())) 		jobData.setDAYS				(CommonUtil.toHtmlDec(jobBean.getDay_str()));
				if(!"".equals(jobBean.getW_day_str())) 		jobData.setWEEKDAYS			(CommonUtil.toHtmlDec(jobBean.getW_day_str()));
				if(!"".equals(jobBean.getDates_str())) 		jobData.setDATE				(CommonUtil.toHtmlDec(jobBean.getDates_str()));
				if(!"".equals(jobBean.getMax_wait())){
					jobData.setMAXWAIT					(Integer.parseInt(jobBean.getMax_wait()));
				}
				
				if(!"".equals(jobBean.getFrom_time())) 	jobData.setTIMEFROM				(CommonUtil.toHtmlDec(jobBean.getFrom_time()));
				if(!"".equals(jobBean.getTo_time())) 	jobData.setTIMETO				(CommonUtil.toHtmlDec(jobBean.getTo_time()));
				
				jobData.setJAN		(jobBean.getMonth_1());
				jobData.setFEB		(jobBean.getMonth_2());
				jobData.setMAR		(jobBean.getMonth_3());
				jobData.setAPR		(jobBean.getMonth_4());
				jobData.setMAY		(jobBean.getMonth_5());
				jobData.setJUN		(jobBean.getMonth_6());
				jobData.setJUL		(jobBean.getMonth_7());
				jobData.setAUG		(jobBean.getMonth_8());
				jobData.setSEP		(jobBean.getMonth_9());
				jobData.setOCT		(jobBean.getMonth_10());
				jobData.setNOV		(jobBean.getMonth_11());
				jobData.setDEC		(jobBean.getMonth_12());
				
				List<CtmJobCondOutBean> outList = CtmWorks.getInstance().getDefJobCondOutList(pMap);
				for(int i=0;i<outList.size();i++){
					OutConditionData addData =  objectFactory.createOutConditionData();
					
					addData.setNAME			(CommonUtil.toHtmlDec(outList.get(i).getCond_name()));
					addData.setODATE		(CommonUtil.toHtmlDec(outList.get(i).getOdate()));
					addData.setSIGN			(CommonUtil.toHtmlDec(outList.get(i).getSign()));
					
					jobData.getADDITIONALJOBDETAILSOrAUTOEDIT2OrAUTOEDIT().add(objectFactory.createJobDataOUTCOND(addData));
				}
				List<CtmJobCondInBean> inList = CtmWorks.getInstance().getDefJobCondInList(pMap);
				for(int i=0;i<inList.size();i++){
					InConditionData addData =  objectFactory.createInConditionData();
					
					addData.setNAME			(CommonUtil.toHtmlDec(inList.get(i).getCond_name()));
					addData.setODATE		(CommonUtil.toHtmlDec(inList.get(i).getOdate()));
					addData.setANDOR		(CommonUtil.toHtmlDec(inList.get(i).getAnd_or()));
					if(!"".equals(inList.get(i).getParentheses())) addData.setOP	(CommonUtil.toHtmlDec(inList.get(i).getParentheses()));
					
					jobData.getADDITIONALJOBDETAILSOrAUTOEDIT2OrAUTOEDIT().add(objectFactory.createJobDataINCOND(addData));
				}
				List<CtmJobResQBean> resQList = CtmWorks.getInstance().getDefJobResQList(pMap);
				for(int i=0;i<resQList.size();i++){
					QuantitativeResourceData addData =  objectFactory.createQuantitativeResourceData();
					
					addData.setNAME				(CommonUtil.toHtmlDec(resQList.get(i).getRes_name()));
					if(!"".equals(resQList.get(i).getQuant())){
						addData.setQUANT		(Integer.parseInt(resQList.get(i).getQuant()));
					}
					
					jobData.getADDITIONALJOBDETAILSOrAUTOEDIT2OrAUTOEDIT().add(objectFactory.createJobDataQUANTITATIVE(addData));
				}
				List<CtmJobSetVarBean> setvarList = CtmWorks.getInstance().getDefJobSetVarList(pMap);
				for(int i=0;i<setvarList.size();i++){
					SetVarData addData =  objectFactory.createSetVarData();
					
					addData.setNAME			(CommonUtil.toHtmlDec(setvarList.get(i).getVar_name()));
					addData.setVALUE		(CommonUtil.toHtmlDec(setvarList.get(i).getVar_value()));
					
					jobData.getADDITIONALJOBDETAILSOrAUTOEDIT2OrAUTOEDIT().add(objectFactory.createJobDataVARIABLE(addData));
				}
				List<CtmJobShoutBean> shoutList = CtmWorks.getInstance().getDefJobShoutList(pMap);
				for(int i=0;i<shoutList.size();i++){
					ShoutData addData =  objectFactory.createShoutData();
					
					addData.setWHEN			(CommonUtil.toHtmlDec(shoutList.get(i).getWhen_cond()));
					addData.setTIME			(CommonUtil.toHtmlDec(shoutList.get(i).getShout_time()));
					addData.setDEST			(CommonUtil.toHtmlDec(shoutList.get(i).getShout_dest()));
					addData.setURGENCY		(CommonUtil.toHtmlDec(shoutList.get(i).getUrgency()));
					addData.setMESSAGE		(CommonUtil.toHtmlDec(shoutList.get(i).getMessage()));
					
					jobData.getADDITIONALJOBDETAILSOrAUTOEDIT2OrAUTOEDIT().add(objectFactory.createJobDataSHOUT(addData));
				}
				List<CtmJobOnDoBean> ondoList = CtmWorks.getInstance().getDefJobOnDoList(pMap);
				
				Map<String,OnData> mOn = new LinkedHashMap<String,OnData>();
				for(int i=0;i<ondoList.size();i++){
					if("ON".equals(ondoList.get(i).getOndo_type())) mOn.put("on_"+i,objectFactory.createOnData());
				}
				OnData addData = null;
				for(int i=0;i<ondoList.size();i++){
					
					if("ON".equals(ondoList.get(i).getOndo_type())){
						addData = mOn.get("on_"+i);
						
						addData.setSTMT			(CommonUtil.toHtmlDec(ondoList.get(i).getOn_stmt()));
						addData.setCODE			(CommonUtil.toHtmlDec(ondoList.get(i).getOn_code()));
						
					}else if("DO".equals(ondoList.get(i).getOndo_type())){
						DoActionData doData =  objectFactory.createDoActionData();
						doData.setACTION		(CommonUtil.toHtmlDec(ondoList.get(i).getDo_act()));
						
						if(addData!=null) addData.getDOOrDOTABLEOrDOGROUP().add(objectFactory.createOnDataDO(doData));
					}else if("DOSHOUT".equals(ondoList.get(i).getOndo_type())){
						DoShoutData doData =  objectFactory.createDoShoutData();
						doData.setDEST			(CommonUtil.toHtmlDec(ondoList.get(i).getShout_dest()));
						doData.setURGENCY		(CommonUtil.toHtmlDec(ondoList.get(i).getShout_urgency()));
						doData.setMESSAGE		(CommonUtil.toHtmlDec(ondoList.get(i).getShout_message()));
						
						if(addData!=null) addData.getDOOrDOTABLEOrDOGROUP().add(objectFactory.createOnDataDOSHOUT(doData));
					}else if("DOCOND".equals(ondoList.get(i).getOndo_type())){
						DoCondData doData =  objectFactory.createDoCondData();
						doData.setNAME			(CommonUtil.toHtmlDec(ondoList.get(i).getCond_name()));
						doData.setODATE			(CommonUtil.toHtmlDec(ondoList.get(i).getCond_odate()));
						doData.setSIGN			(CommonUtil.toHtmlDec(ondoList.get(i).getCond_sign()));
						
						if(addData!=null) addData.getDOOrDOTABLEOrDOGROUP().add(objectFactory.createOnDataDOCOND(doData));
					}else if("DOVARIABLE".equals(ondoList.get(i).getOndo_type())){
						SetVarData doData =  objectFactory.createSetVarData();
						doData.setNAME			(CommonUtil.toHtmlDec(ondoList.get(i).getVar_name()));
						doData.setVALUE			(CommonUtil.toHtmlDec(ondoList.get(i).getVar_value()));
						
						if(addData!=null) addData.getDOOrDOTABLEOrDOGROUP().add(objectFactory.createOnDataDOVARIABLE(doData));
					}else if("DOFORCEJOB".equals(ondoList.get(i).getOndo_type())){
						DoForceJobData doData =  objectFactory.createDoForceJobData();
						doData.setTABLENAME			(CommonUtil.toHtmlDec(ondoList.get(i).getForce_table()));
						doData.setNAME				(CommonUtil.toHtmlDec(ondoList.get(i).getForce_job()));
						doData.setODATE				(CommonUtil.toHtmlDec(ondoList.get(i).getForce_odate()));
						
						addData.getDOOrDOTABLEOrDOGROUP().add(objectFactory.createOnDataDOFORCEJOB(doData));
					}else if("DOOUTPUT".equals(ondoList.get(i).getOndo_type())){
						DoSysoutData doData =  objectFactory.createDoSysoutData();
						doData.setOPTION			(CommonUtil.toHtmlDec(ondoList.get(i).getOutput_opt()));
						doData.setPAR				(CommonUtil.toHtmlDec(ondoList.get(i).getOutput_parm()));
						
						if(addData!=null) addData.getDOOrDOTABLEOrDOGROUP().add(objectFactory.createOnDataDOSYSOUT(doData));
					}else if("DOMAIL".equals(ondoList.get(i).getOndo_type())){
						DoMailData doData =  objectFactory.createDoMailData();
						doData.setURGENCY			(CommonUtil.toHtmlDec(ondoList.get(i).getMail_urgency()));
						doData.setDEST				(CommonUtil.toHtmlDec(ondoList.get(i).getMail_dest()));
						doData.setCCDEST			(CommonUtil.toHtmlDec(ondoList.get(i).getMail_dest_cc()));
						doData.setSUBJECT			(CommonUtil.toHtmlDec(ondoList.get(i).getMail_subject()));
						doData.setMESSAGE			(CommonUtil.toHtmlDec(ondoList.get(i).getMail_message()));
						
						if(addData!=null) addData.getDOOrDOTABLEOrDOGROUP().add(objectFactory.createOnDataDOMAIL(doData));
					}
					
				}
				List<String> onList = CommonUtil.getKeys(mOn.keySet());
				for(int i=0;i<onList.size();i++){
					jobData.getADDITIONALJOBDETAILSOrAUTOEDIT2OrAUTOEDIT().add(objectFactory.createJobDataON(mOn.get(onList.get(i))));
				}
				
				DEFJOB defJob 		= objectFactory.createDEFJOB();
				defJob.getJOB().add(jobData);
				
				Marshaller marshaller = JAXBContext.newInstance(DEFJOB.class).createMarshaller();
				StringWriter sw 			= new StringWriter();
				marshaller.setProperty(Marshaller.JAXB_ENCODING, "UTF-8");
				marshaller.setProperty(Marshaller.JAXB_FORMATTED_OUTPUT,  Boolean.TRUE); 
				marshaller.setProperty(Marshaller.JAXB_FRAGMENT,   Boolean.TRUE);	
				marshaller.setProperty(Marshaller.JAXB_NO_NAMESPACE_SCHEMA_LOCATION, "Jobdata.xsd");	
				marshaller.setProperty("com.sun.xml.bind.namespacePrefixMapper", new com.sun.xml.bind.marshaller.NamespacePrefixMapper() {
					@Override
					public String getPreferredPrefix(String arg0, String arg1, boolean arg2) {
						return "xsi";
					}
				});
				marshaller.marshal(defJob, sw);
				xml = "<?xml version='1.0' encoding='UTF-8' ?>"+sw.toString();
				
			}else if( "02".equals(doc_gb) ){
				xml = "<?xml version='1.0' encoding='UTF-8' ?><!DOCTYPE TERMS SYSTEM 'terms.dtd'>";
				xml += "<TERMS><TERM>";
				xml += "<PARAM NAME='DATACENTER' OP='EQ' VALUE='"+data_center+"' />";
				xml += "<PARAM NAME='TABLE_NAME' OP='EQ' VALUE='"+sched_table+"' />";
				xml += "<PARAM NAME='JOBNAME' OP='EQ' VALUE='"+job_name+"' />";
				xml += "</TERM></TERMS>";
				
				xml = this.agDefJobExport(data_center, xml);
				if(!xml.startsWith("<?xml")) throw new Exception("not exist xml.["+data_center+"]["+sched_table+"]["+job_name+"]");
				
				Unmarshaller unmarshaller = JAXBContext.newInstance(DEFJOB.class).createUnmarshaller();
				DEFJOB defJob = (DEFJOB)unmarshaller.unmarshal(new StringReader(CommonUtil.toXml10(xml)));
				
				List<DefJobData> defJobDatas = defJob.getJOB();
				if(defJobDatas.size()==0) throw new Exception("not exist job.xml["+data_center+"]["+sched_table+"]["+job_name+"]");
				if(defJobDatas.size()>1) throw new Exception("exist more jobs.xml["+data_center+"]["+sched_table+"]["+job_name+"]["+defJobDatas.size()+"]");
				
			}else if( "03".equals(doc_gb) ){
				xml = "<?xml version='1.0' encoding='UTF-8' ?><!DOCTYPE TERMS SYSTEM 'terms.dtd'>";
				xml += "<TERMS><TERM>";
				xml += "<PARAM NAME='DATACENTER' OP='EQ' VALUE='"+data_center+"' />";
				xml += "<PARAM NAME='TABLE_NAME' OP='EQ' VALUE='"+sched_table+"' />";
				xml += "<PARAM NAME='JOBNAME' OP='EQ' VALUE='"+job_name+"' />";
				xml += "</TERM></TERMS>";
				
				xml = this.agDefJobExport(data_center, xml);
				if(!xml.startsWith("<?xml")) throw new Exception("not exist xml.["+data_center+"]["+sched_table+"]["+job_name+"]");
				
				Unmarshaller unmarshaller = JAXBContext.newInstance(DEFJOB.class).createUnmarshaller();
				DEFJOB defJob = (DEFJOB)unmarshaller.unmarshal(new StringReader(CommonUtil.toXml10(xml)));
				
				List<DefJobData> defJobDatas = defJob.getJOB();
				if(defJobDatas.size()==0) throw new Exception("not exist job.xml["+data_center+"]["+sched_table+"]["+job_name+"]");
				if(defJobDatas.size()>1) throw new Exception("exist more jobs.xml["+data_center+"]["+sched_table+"]["+job_name+"]["+defJobDatas.size()+"]");
				
				Map<String,Object> pMap = new HashMap<String,Object>();
				pMap.put("s_data_center", data_center);
				pMap.put("s_job_id", job_name);
				pMap.put("s_ver_seq", ver_seq);
				
				ObjectFactory objectFactory = new ObjectFactory();
				
				for(int n=0;n<defJobDatas.size();n++){
					//if(n>0) break;
						
					DefJobData jobData 	= defJobDatas.get(n);
					
					jobData.setAPPLICATION		(CommonUtil.toHtmlDec(jobBean.getAppl_name()));
					jobData.setGROUP			(CommonUtil.toHtmlDec(jobBean.getGroup_name()));
					jobData.setSUBAPPLICATION	(CommonUtil.toHtmlDec(jobBean.getGroup_name()));
					if(!"".equals(jobBean.getDescription())) jobData.setDESCRIPTION		(CommonUtil.toHtmlDec(jobBean.getDescription()));
					
					if(!"".equals(jobBean.getActive_from())) jobData.setACTIVEFROM		(CommonUtil.toHtmlDec(jobBean.getActive_from()));
					if(!"".equals(jobBean.getActive_till())) jobData.setACTIVETILL		(CommonUtil.toHtmlDec(jobBean.getActive_till()));
					
					
					//jobData.setAPPLTYPE			(CommonUtil.toHtmlDec(jobBean.getAppl_type()));
					//jobData.setAPPLFORM			();
					//jobData.setAPPLVER			();
					
					jobData.setTASKTYPE			(CommonUtil.toHtmlDec(jobBean.getTask_type()));
					
					if(!"".equals(jobBean.getMemname())) 	jobData.setMEMNAME			(CommonUtil.toHtmlDec(jobBean.getMemname()));
					if(!"".equals(jobBean.getMem_lib())) 	jobData.setMEMLIB			(CommonUtil.toHtmlDec(jobBean.getMem_lib()));
					if(!"".equals(jobBean.getCmd_line())) 	jobData.setCMDLINE			(CommonUtil.toHtmlDec(jobBean.getCmd_line ()));
					if(!"".equals(jobBean.getAuthor())) 	jobData.setAUTHOR			(CommonUtil.toHtmlDec(jobBean.getAuthor()));
					if(!"".equals(jobBean.getOwner())) 		jobData.setOWNER			(CommonUtil.toHtmlDec(jobBean.getOwner()));
					if(!"".equals(jobBean.getPriority())) 	jobData.setPRIORITY			(CommonUtil.toHtmlDec(jobBean.getPriority()));
					
					jobData.setCRITICAL			(CommonUtil.toHtmlDec(jobBean.getCritical()));
					jobData.setCONFIRM			(CommonUtil.toHtmlDec(jobBean.getConfirm_flag()));
					jobData.setCYCLIC			(CommonUtil.toHtmlDec(jobBean.getCyclic()));
					
					if(!"".equals(jobBean.getCyclic_type())) 	jobData.setCYCLICTYPE		(CommonUtil.toHtmlDec(jobBean.getCyclic_type()));
					if(!"".equals(jobBean.getCyclic_ind())) 	jobData.setINDCYCLIC		(CommonUtil.toHtmlDec(jobBean.getCyclic_ind()));
					if(!"".equals(jobBean.getCyclic_tolerance())){
						jobData.setCYCLICTOLERANCE			(Integer.parseInt(jobBean.getCyclic_tolerance()));
					}
					
					if(!"".equals(jobBean.getCyclic_interval())) 			jobData.setINTERVAL					(CommonUtil.toHtmlDec(jobBean.getCyclic_interval()));
					if(!"".equals(jobBean.getCyclic_interval_sequence())) 	jobData.setCYCLICINTERVALSEQUENCE	(CommonUtil.toHtmlDec(jobBean.getCyclic_interval_sequence()));
					if(!"".equals(jobBean.getCyclic_specific_times())) 		jobData.setCYCLICTIMESSEQUENCE		(CommonUtil.toHtmlDec(jobBean.getCyclic_specific_times()));
					if(!"".equals(jobBean.getCyclic_max_rerun())){
						jobData.setMAXRERUN					(Integer.parseInt(jobBean.getCyclic_max_rerun()));
					}
					
					if(!"".equals(jobBean.getNode_id())) 		jobData.setNODEID			(CommonUtil.toHtmlDec(jobBean.getNode_id()));
					if(!"".equals(jobBean.getDays_and_or())) 	jobData.setDAYSANDOR		(CommonUtil.toHtmlDec(jobBean.getDays_and_or()));
					if(!"".equals(jobBean.getDays_cal())) 		jobData.setDAYSCAL			(CommonUtil.toHtmlDec(jobBean.getDays_cal()));
					if(!"".equals(jobBean.getWeeks_cal())) 		jobData.setWEEKSCAL			(CommonUtil.toHtmlDec(jobBean.getWeeks_cal()));
					if(!"".equals(jobBean.getDay_str())) 		jobData.setDAYS				(CommonUtil.toHtmlDec(jobBean.getDay_str()));
					if(!"".equals(jobBean.getW_day_str())) 		jobData.setWEEKDAYS			(CommonUtil.toHtmlDec(jobBean.getW_day_str()));
					if(!"".equals(jobBean.getDates_str())) 		jobData.setDATE				(CommonUtil.toHtmlDec(jobBean.getDates_str()));
					if(!"".equals(jobBean.getMax_wait())){
						jobData.setMAXWAIT					(Integer.parseInt(jobBean.getMax_wait()));
					}
					
					if(!"".equals(jobBean.getFrom_time())) 	jobData.setTIMEFROM				(CommonUtil.toHtmlDec(jobBean.getFrom_time()));
					if(!"".equals(jobBean.getTo_time())) 	jobData.setTIMETO				(CommonUtil.toHtmlDec(jobBean.getTo_time()));
					
					jobData.setJAN		(jobBean.getMonth_1());
					jobData.setFEB		(jobBean.getMonth_2());
					jobData.setMAR		(jobBean.getMonth_3());
					jobData.setAPR		(jobBean.getMonth_4());
					jobData.setMAY		(jobBean.getMonth_5());
					jobData.setJUN		(jobBean.getMonth_6());
					jobData.setJUL		(jobBean.getMonth_7());
					jobData.setAUG		(jobBean.getMonth_8());
					jobData.setSEP		(jobBean.getMonth_9());
					jobData.setOCT		(jobBean.getMonth_10());
					jobData.setNOV		(jobBean.getMonth_11());
					jobData.setDEC		(jobBean.getMonth_12());
					
					List<JAXBElement<?>> multiItemList = jobData.getADDITIONALJOBDETAILSOrAUTOEDIT2OrAUTOEDIT();
					List<String> initItems = CommonUtil.toArrayList("INCOND,OUTCOND,QUANTITATIVE,VARIABLE,SHOUT,ON".split(","));
					for(int i=0;i<multiItemList.size();i++){
						if(initItems.contains(multiItemList.get(i).getName().getLocalPart())){
							multiItemList.remove(i);i--;continue;
						}
					}
					
					List<CtmJobCondOutBean> outList = CtmWorks.getInstance().getDefJobCondOutList(pMap);
					for(int i=0;i<outList.size();i++){
						OutConditionData addData =  objectFactory.createOutConditionData();
						
						addData.setNAME			(CommonUtil.toHtmlDec(outList.get(i).getCond_name()));
						addData.setODATE		(CommonUtil.toHtmlDec(outList.get(i).getOdate()));
						addData.setSIGN			(CommonUtil.toHtmlDec(outList.get(i).getSign()));
						
						jobData.getADDITIONALJOBDETAILSOrAUTOEDIT2OrAUTOEDIT().add(objectFactory.createJobDataOUTCOND(addData));
					}
					List<CtmJobCondInBean> inList = CtmWorks.getInstance().getDefJobCondInList(pMap);
					for(int i=0;i<inList.size();i++){
						InConditionData addData =  objectFactory.createInConditionData();
						
						addData.setNAME			(CommonUtil.toHtmlDec(inList.get(i).getCond_name()));
						addData.setODATE		(CommonUtil.toHtmlDec(inList.get(i).getOdate()));
						addData.setANDOR		(CommonUtil.toHtmlDec(inList.get(i).getAnd_or()));
						if(!"".equals(inList.get(i).getParentheses())) addData.setOP	(CommonUtil.toHtmlDec(inList.get(i).getParentheses()));
						
						jobData.getADDITIONALJOBDETAILSOrAUTOEDIT2OrAUTOEDIT().add(objectFactory.createJobDataINCOND(addData));
					}
					List<CtmJobResQBean> resQList = CtmWorks.getInstance().getDefJobResQList(pMap);
					for(int i=0;i<resQList.size();i++){
						QuantitativeResourceData addData =  objectFactory.createQuantitativeResourceData();
						
						addData.setNAME				(CommonUtil.toHtmlDec(resQList.get(i).getRes_name()));
						if(!"".equals(resQList.get(i).getQuant())){
							addData.setQUANT		(Integer.parseInt(resQList.get(i).getQuant()));
						}
						
						jobData.getADDITIONALJOBDETAILSOrAUTOEDIT2OrAUTOEDIT().add(objectFactory.createJobDataQUANTITATIVE(addData));
					}
					List<CtmJobSetVarBean> setvarList = CtmWorks.getInstance().getDefJobSetVarList(pMap);
					for(int i=0;i<setvarList.size();i++){
						SetVarData addData =  objectFactory.createSetVarData();
						
						addData.setNAME			(CommonUtil.toHtmlDec(setvarList.get(i).getVar_name()));
						addData.setVALUE		(CommonUtil.toHtmlDec(setvarList.get(i).getVar_value()));
						
						jobData.getADDITIONALJOBDETAILSOrAUTOEDIT2OrAUTOEDIT().add(objectFactory.createJobDataVARIABLE(addData));
					}
					List<CtmJobShoutBean> shoutList = CtmWorks.getInstance().getDefJobShoutList(pMap);
					for(int i=0;i<shoutList.size();i++){
						ShoutData addData =  objectFactory.createShoutData();
						
						addData.setWHEN			(CommonUtil.toHtmlDec(shoutList.get(i).getWhen_cond()));
						addData.setTIME			(CommonUtil.toHtmlDec(shoutList.get(i).getShout_time()));
						addData.setDEST			(CommonUtil.toHtmlDec(shoutList.get(i).getShout_dest()));
						addData.setURGENCY		(CommonUtil.toHtmlDec(shoutList.get(i).getUrgency()));
						addData.setMESSAGE		(CommonUtil.toHtmlDec(shoutList.get(i).getMessage()));
						
						jobData.getADDITIONALJOBDETAILSOrAUTOEDIT2OrAUTOEDIT().add(objectFactory.createJobDataSHOUT(addData));
					}
					List<CtmJobOnDoBean> ondoList = CtmWorks.getInstance().getDefJobOnDoList(pMap);
					
					Map<String,OnData> mOn = new LinkedHashMap<String,OnData>();
					for(int i=0;i<ondoList.size();i++){
						if("ON".equals(ondoList.get(i).getOndo_type())) mOn.put("on_"+i,objectFactory.createOnData());
					}
					OnData addData = null;
					for(int i=0;i<ondoList.size();i++){
						
						if("ON".equals(ondoList.get(i).getOndo_type())){
							addData = mOn.get("on_"+i);
							
							addData.setSTMT			(CommonUtil.toHtmlDec(ondoList.get(i).getOn_stmt()));
							addData.setCODE			(CommonUtil.toHtmlDec(ondoList.get(i).getOn_code()));
							
						}else if("DO".equals(ondoList.get(i).getOndo_type())){
							DoActionData doData =  objectFactory.createDoActionData();
							doData.setACTION		(CommonUtil.toHtmlDec(ondoList.get(i).getDo_act()));
							
							if(addData!=null) addData.getDOOrDOTABLEOrDOGROUP().add(objectFactory.createOnDataDO(doData));
						}else if("DOSHOUT".equals(ondoList.get(i).getOndo_type())){
							DoShoutData doData =  objectFactory.createDoShoutData();
							doData.setDEST			(CommonUtil.toHtmlDec(ondoList.get(i).getShout_dest()));
							doData.setURGENCY		(CommonUtil.toHtmlDec(ondoList.get(i).getShout_urgency()));
							doData.setMESSAGE		(CommonUtil.toHtmlDec(ondoList.get(i).getShout_message()));
							
							if(addData!=null) addData.getDOOrDOTABLEOrDOGROUP().add(objectFactory.createOnDataDOSHOUT(doData));
						}else if("DOCOND".equals(ondoList.get(i).getOndo_type())){
							DoCondData doData =  objectFactory.createDoCondData();
							doData.setNAME			(CommonUtil.toHtmlDec(ondoList.get(i).getCond_name()));
							doData.setODATE			(CommonUtil.toHtmlDec(ondoList.get(i).getCond_odate()));
							doData.setSIGN			(CommonUtil.toHtmlDec(ondoList.get(i).getCond_sign()));
							
							if(addData!=null) addData.getDOOrDOTABLEOrDOGROUP().add(objectFactory.createOnDataDOCOND(doData));
						}else if("DOVARIABLE".equals(ondoList.get(i).getOndo_type())){
							SetVarData doData =  objectFactory.createSetVarData();
							doData.setNAME			(CommonUtil.toHtmlDec(ondoList.get(i).getVar_name()));
							doData.setVALUE			(CommonUtil.toHtmlDec(ondoList.get(i).getVar_value()));
							
							if(addData!=null) addData.getDOOrDOTABLEOrDOGROUP().add(objectFactory.createOnDataDOVARIABLE(doData));
						}else if("DOFORCEJOB".equals(ondoList.get(i).getOndo_type())){
							DoForceJobData doData =  objectFactory.createDoForceJobData();
							doData.setTABLENAME			(CommonUtil.toHtmlDec(ondoList.get(i).getForce_table()));
							doData.setNAME				(CommonUtil.toHtmlDec(ondoList.get(i).getForce_job()));
							doData.setODATE				(CommonUtil.toHtmlDec(ondoList.get(i).getForce_odate()));
							
							addData.getDOOrDOTABLEOrDOGROUP().add(objectFactory.createOnDataDOFORCEJOB(doData));
						}else if("DOOUTPUT".equals(ondoList.get(i).getOndo_type())){
							DoSysoutData doData =  objectFactory.createDoSysoutData();
							doData.setOPTION			(CommonUtil.toHtmlDec(ondoList.get(i).getOutput_opt()));
							doData.setPAR				(CommonUtil.toHtmlDec(ondoList.get(i).getOutput_parm()));
							
							if(addData!=null) addData.getDOOrDOTABLEOrDOGROUP().add(objectFactory.createOnDataDOSYSOUT(doData));
						}else if("DOMAIL".equals(ondoList.get(i).getOndo_type())){
							DoMailData doData =  objectFactory.createDoMailData();
							doData.setURGENCY			(CommonUtil.toHtmlDec(ondoList.get(i).getMail_urgency()));
							doData.setDEST				(CommonUtil.toHtmlDec(ondoList.get(i).getMail_dest()));
							doData.setCCDEST			(CommonUtil.toHtmlDec(ondoList.get(i).getMail_dest_cc()));
							doData.setSUBJECT			(CommonUtil.toHtmlDec(ondoList.get(i).getMail_subject()));
							doData.setMESSAGE			(CommonUtil.toHtmlDec(ondoList.get(i).getMail_message()));
							
							if(addData!=null) addData.getDOOrDOTABLEOrDOGROUP().add(objectFactory.createOnDataDOMAIL(doData));
						}
						
					}
					List<String> onList = CommonUtil.getKeys(mOn.keySet());
					for(int i=0;i<onList.size();i++){
						jobData.getADDITIONALJOBDETAILSOrAUTOEDIT2OrAUTOEDIT().add(objectFactory.createJobDataON(mOn.get(onList.get(i))));
					}
				}
				
				Marshaller marshaller = JAXBContext.newInstance(DEFJOB.class).createMarshaller();
				StringWriter sw 			= new StringWriter();
				marshaller.setProperty(Marshaller.JAXB_ENCODING, "UTF-8");
				marshaller.setProperty(Marshaller.JAXB_FORMATTED_OUTPUT,  Boolean.TRUE); 
				marshaller.setProperty(Marshaller.JAXB_FRAGMENT,   Boolean.TRUE);	
				marshaller.setProperty(Marshaller.JAXB_NO_NAMESPACE_SCHEMA_LOCATION, "Jobdata.xsd");	
				marshaller.setProperty("com.sun.xml.bind.namespacePrefixMapper", new com.sun.xml.bind.marshaller.NamespacePrefixMapper() {
					@Override
					public String getPreferredPrefix(String arg0, String arg1, boolean arg2) {
						return "xsi";
					}
				});
				marshaller.marshal(defJob, sw);
				xml = "<?xml version='1.0' encoding='UTF-8' ?>"+sw.toString();
			}
			
			//System.out.println(xml);xml = "";
			
		}catch(Exception e){
			throw e;
		}
		
		return xml;
	}
	
	
	public synchronized String agForecastOdate(String data_center, String order_ymd) throws Exception{
		String output = "";
		
		try{
			String em_ag = CommonUtil.getMessage("CTM.EM.AG");
			String cmd_owner = CommonUtil.getMessage("CTM.EM.OWNER");
			
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",em_ag);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(),"0");
			
			String cmd = "em forecastcli /hide_times /hide_job_details -u "+CommonUtil.getMessage("CTM.EM.ID")+" -s "+data_center+" -odate "+order_ymd;
			cmd = CommonUtil.toCrypEnc(cmd);
			
			String req_gb = "CTM_FORECAST_ODATE";
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb",req_gb);
			jObj.addProperty("cmd_owner",cmd_owner);
			jObj.addProperty("cmd_owner_pw",CommonUtil.getMessage("CTM.EM.PW"));
			jObj.addProperty("cmd",cmd);
			
			AgentHandler ah = new AgentHandler(host,Integer.parseInt(port),req_gb);
			ah.setRecvSleep(120,1000);
			Map<String,String> rMap = ah.sendMsg(jObj.toString());
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( "1".equals(r_code) ){
				output = CommonUtil.isNull(rMap.get("r_msg"));
				
				if(output.startsWith("-1")) throw new Exception(output);
			}else{
				throw new Exception(CommonUtil.isNull(rMap.get("r_msg")));
			}
		}catch(Exception e){
			throw e;
		}
		
		return output;
	}
	
	private String agDefJobExport(String data_center, String xml) throws Exception{
		String output = "";
		
		try{
			String em_ag = CommonUtil.getMessage("CTM.EM.AG");
			String cmd_owner = CommonUtil.getMessage("CTM.EM.OWNER");
			
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",em_ag);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(),"0");
			
			String cmd = "emdef exportdefjob -u "+CommonUtil.getMessage("CTM.EM.ID")+" -s "+data_center+" ";
			cmd = CommonUtil.toCrypEnc(cmd);
			
			String req_gb = "CTM_DEF_EXPORT";
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb",req_gb);
			jObj.addProperty("cmd_owner",cmd_owner);
			jObj.addProperty("cmd_owner_pw",CommonUtil.getMessage("CTM.EM.PW"));
			jObj.addProperty("cmd",cmd);
			jObj.addProperty("xml",xml);
			
			AgentHandler ah = new AgentHandler(host,Integer.parseInt(port),req_gb);
			ah.setRecvSleep(30,1000);
			Map<String,String> rMap = ah.sendMsg(jObj.toString());
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( "1".equals(r_code) ){
				output = CommonUtil.isNull(rMap.get("r_msg"));
				
				if(output.startsWith("-1")) throw new Exception(output);
			}else{
				throw new Exception(CommonUtil.isNull(rMap.get("r_msg")));
			}
		}catch(Exception e){
			throw e;
		}
		
		return output;
	}

	public synchronized Map<String, Object> prcJobOrders(Map<String, Object> paramMap, String user_cd, String doc_cd){
		Map<String, Object> rMap = new HashMap<String, Object>();
		
		rMap.put("r_code", "1");
		rMap.put("r_msgcode", "DEBUG.01");
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		try{
			if(doc_cd!=null && !"".equals(doc_cd)){
				conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			}
			
			String errMsgs = "";
			
			String data_center = CommonUtil.isNull(paramMap.get("data_center"));
			String order_ymd 	= CommonUtil.toHtmlDec(CommonUtil.isNull(paramMap.get("order_ymd")));
			String hold_yn 		= CommonUtil.toHtmlDec(CommonUtil.isNull(paramMap.get("hold_yn")));
			
			CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(data_center);
			
			List<Map<String,Object>> paramMapList = CommonUtil.getParamMapList("job_name", paramMap);
			for(int i=0;i<paramMapList.size();i++){
				Map<String,Object> m = paramMapList.get(i);
				
				String sched_table 	= CommonUtil.toHtmlDec(CommonUtil.isNull(m.get("sched_table")));
				String job_name 	= CommonUtil.toHtmlDec(CommonUtil.isNull(m.get("job_name")));
				
				String wait_yn = "Y";
				if( Integer.parseInt(order_ymd) <= Integer.parseInt(ctmInfo.getCur_order_ymd())) wait_yn = "N";
				
				if(!CtmEmDb.getInstance().isExistDefJob(data_center, sched_table, job_name)) continue;
				if(CtmEmDb.getInstance().isExistActJob(ctmInfo, order_ymd, job_name)) continue;
				
				String errMsg = "";
				String output = "";
				
				String logdate = CommonUtil.getCurDate("YMD");
				String logtime = CommonUtil.getCurTime("HHMMSS");
				String keystmp = CommonUtil.rpad(System.currentTimeMillis()+"", 22, "0");
				try{
					output = this.agJobOrder(data_center, sched_table, job_name, order_ymd, wait_yn, hold_yn);
				}catch(Exception e){
					errMsg = "["+order_ymd+":"+job_name+"=>"+e.getMessage()+"]";
				}
				
				if(doc_cd!=null && !"".equals(doc_cd)){
					sql.setLength(0);
					sql.append( "\n update CTM_DOC_JOB set 	");
					sql.append( "\n 	apply_date = current_timestamp  	");
					if(!"".equals(errMsg)) sql.append( "\n 	,apply_err = '"+errMsg.replaceAll("'", "''")+"' 	");
					sql.append( "\n where 1=1 	");
					sql.append( "\n and doc_cd = '"+doc_cd+"' 	");
					sql.append( "\n and job_name = '"+job_name.replaceAll("'", "''")+"' 	");
					
					ps = conn.prepareStatement(sql.toString());
					ps.executeUpdate();
					ps.close();ps=null;
					
					errMsg = "";
				}
				
				if(CtmEmDb.getInstance().isExistActJob(ctmInfo, order_ymd, job_name)){
					try{
						int idx = output.indexOf("orderno='");
						if(idx>0){
							output = output.substring(idx+9,output.length());
							idx = output.indexOf("'");
							if(idx>0){
								String order_id = CtmWorks.getInstance().toOrderId(output.substring(0,idx));
								CtmWorks.getInstance().prcActJobLogUser(logdate, logtime, keystmp
																		, data_center, order_ymd, order_id, "02", job_name, user_cd);
							}
						}
					}catch(Exception e){}
					
					continue;
				}
				
				if(!"".equals(errMsg)) errMsgs+=errMsg+"\n";
			}
			
			if(!"".equals(errMsgs)) throw new Exception(errMsgs);
		}catch(Exception e){
			rMap.put("r_code", "-1");
			rMap.put("r_msgcode", "ERROR.01");
			rMap.put("r_msg", e.getMessage());
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
		return rMap;
	}
	private String agJobOrder(String data_center, String sched_table, String job_name, String order_ymd, String wait_yn, String hold_yn) throws Exception{
		String output = "";
		
		try{
			String em_ag = CommonUtil.getMessage("CTM.EM.AG");
			String cmd_owner = CommonUtil.getMessage("CTM.EM.OWNER");
			
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",em_ag);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(),"0");
			
			String cmd = "em cli -U "+CommonUtil.getMessage("CTM.EM.ID")+" -H "+data_center+" -JOB_FORCE "+data_center+" "+sched_table+" "+job_name+" "+order_ymd;
			cmd += ( ("Y".equals(wait_yn))?" Wait_Odate ":"" )+" ";
			cmd += ( ("Y".equals(hold_yn))?" With_Hold ":"" )+" ";
			cmd = CommonUtil.toCrypEnc(cmd);
			
			String req_gb = "CTM_ORDER";
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb",req_gb);
			jObj.addProperty("cmd_owner",cmd_owner);
			jObj.addProperty("cmd_owner_pw",CommonUtil.getMessage("CTM.EM.PW"));
			jObj.addProperty("cmd",cmd);
			
			AgentHandler ah = new AgentHandler(host,Integer.parseInt(port),req_gb);
			ah.setRecvSleep(20,500);
			Map<String,String> rMap = ah.sendMsg(jObj.toString());
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( "1".equals(r_code) ){
				output = CommonUtil.isNull(rMap.get("r_msg"));
				
				if(output.startsWith("-1")) throw new Exception(output);
			}else{
				throw new Exception(CommonUtil.isNull(rMap.get("r_msg")));
			}
		}catch(Exception e){
			throw e;
		}
		
		return output;
	}
	
	public synchronized Map<String, Object> prcJobDef(String doc_gb, CtmJobBean jobBean){
		Map<String, Object> rMap = new HashMap<String, Object>();
		
		rMap.put("r_code", "1");
		rMap.put("sched_table", "");
		rMap.put("apply_reason", "");
		String xml = "";
		try{
			String data_center = jobBean.getData_center();
			String sched_table = jobBean.getSched_table();
			String job_name = jobBean.getJob_name();
			
			if( "01".equals(doc_gb) ){
				if(CtmEmDb.getInstance().isExistDefJob(data_center, "", job_name)){
					rMap.put("apply_reason", "exist job ["+data_center+"]["+job_name+"]");
					return rMap;
				}
				xml = this.getJobDefXml(doc_gb, jobBean);
				if("".equals(xml)) throw new Exception("xml is null.");
				
				this.agJobDef(doc_gb, data_center, xml);
				if(!CtmEmDb.getInstance().isExistDefJob(data_center, "", job_name)){
					throw new Exception("not exist job ["+data_center+"]["+job_name+"]");
				}	
				rMap.put("sched_table", sched_table);
			
			}else if( "02".equals(doc_gb) ){
				if(!CtmEmDb.getInstance().isExistDefJob(data_center, sched_table, job_name)){
					rMap.put("apply_reason", "not exist job ["+data_center+"]["+sched_table+"]["+job_name+"]");
					return rMap;
				}
				xml = this.getJobDefXml(doc_gb, jobBean);
				if("".equals(xml)) throw new Exception("xml is null.");
				
				this.agJobDef(doc_gb, data_center, xml);
				if(CtmEmDb.getInstance().isExistDefJob(data_center, sched_table, job_name)){
					throw new Exception("exist job ["+data_center+"]["+sched_table+"]["+job_name+"]");
				}	
				rMap.put("sched_table", sched_table);
				
			}else if( "03".equals(doc_gb) ){
				if(!CtmEmDb.getInstance().isExistDefJob(data_center, sched_table, job_name)){
					rMap.put("apply_reason", "not exist job ["+data_center+"]["+sched_table+"]["+job_name+"]");
					return rMap;
				}
				xml = this.getJobDefXml(doc_gb, jobBean);
				if("".equals(xml)) throw new Exception("xml is null.");
				
				this.agJobDef(doc_gb, data_center, xml);
				
				rMap.put("sched_table", sched_table);
				
			}
			
		}catch(Exception e){
			rMap.put("r_code", "-1");
			rMap.put("r_msg", "["+CommonUtil.getCurDate("YMD")+" "+CommonUtil.getCurTime("HHMMSS")+"]\n"+ e.getMessage());
			rMap.put("apply_xml", xml);
		}
		
		return rMap;
	}
	private void agJobDef(String doc_gb, String data_center, String xml) throws Exception{
		String output = "";
		
		try{
			String em_ag = CommonUtil.getMessage("CTM.EM.AG");
			String cmd_owner = CommonUtil.getMessage("CTM.EM.OWNER");
			
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",em_ag);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(),"0");
			
			String cmd = "emdef defjob -u "+CommonUtil.getMessage("CTM.EM.ID")+" -s "+data_center+" ";
			if("02".equals(doc_gb)) cmd = "emdef deldefjob -u "+CommonUtil.getMessage("CTM.EM.ID")+" -s "+data_center+" ";
			cmd = CommonUtil.toCrypEnc(cmd);
			
			String req_gb = "CTM_DEF";
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb",req_gb);
			jObj.addProperty("cmd_owner",cmd_owner);
			jObj.addProperty("cmd_owner_pw",CommonUtil.getMessage("CTM.EM.PW"));
			jObj.addProperty("cmd",cmd);
			if("02".equals(doc_gb)) jObj.addProperty("def_gb","D");
			else if("03".equals(doc_gb)) jObj.addProperty("def_gb","U");
			else jObj.addProperty("def_gb","I");
			jObj.addProperty("xml",xml);
			
			AgentHandler ah = new AgentHandler(host,Integer.parseInt(port),req_gb);
			ah.setRecvSleep(30,1000);
			Map<String,String> rMap = ah.sendMsg(jObj.toString());
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( "1".equals(r_code) ){
				output = CommonUtil.isNull(rMap.get("r_msg"));
				
				if(output.startsWith("-1")) throw new Exception(output);
			}else{
				throw new Exception(CommonUtil.isNull(rMap.get("r_msg")));
			}
		}catch(Exception e){
			throw e;
		}
		
	}

	public synchronized void agDefTableUpload(String data_center, String sched_table) throws Exception{
		String output = "";
		
		try{
			String em_ag = CommonUtil.getMessage("CTM.EM.AG");
			String cmd_owner = CommonUtil.getMessage("CTM.EM.OWNER");
			
			CommonBean bean = CommonUtil.getCustomCodeDetail("CMD_NODE",em_ag);
			String host = CommonUtil.isNull(bean.getC_etc_1());
			String port = CommonUtil.isNull(bean.getC_etc_2(),"0");
			
			String cmd = "em cli -U "+CommonUtil.getMessage("CTM.EM.ID")+" -H "+data_center+" -BY_FORCE -FOLDER_UPLOAD "+data_center+" "+sched_table;
			cmd = CommonUtil.toCrypEnc(cmd);
			
			String req_gb = "CTM_DEF_UPLOAD";
			JsonObject jObj = new JsonObject();
			jObj.addProperty("req_gb",req_gb);
			jObj.addProperty("cmd_owner",cmd_owner);
			jObj.addProperty("cmd_owner_pw",CommonUtil.getMessage("CTM.EM.PW"));
			jObj.addProperty("cmd",cmd);
			
			AgentHandler ah = new AgentHandler(host,Integer.parseInt(port),req_gb);
			ah.setRecvSleep(300,1000);
			Map<String,String> rMap = ah.sendMsg(jObj.toString());
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( "1".equals(r_code) ){
				output = CommonUtil.isNull(rMap.get("r_msg"));
				
				if(output.startsWith("-1")) throw new Exception(output);
			}else{
				throw new Exception(CommonUtil.isNull(rMap.get("r_msg")));
			}
		}catch(Exception e){
			throw e;
		}
	}
	
	
}
