package com.ghayoun.quartz;

import org.quartz.JobExecutionContext;
import org.quartz.JobExecutionException;
import org.springframework.scheduling.quartz.QuartzJobBean;

import java.util.*;
import java.util.concurrent.locks.*;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.works.domain.*;
import com.ghayoun.common.util.*;
import com.ghayoun.my.MyInfo;
import com.ghayoun.works.service.AdminService;
import com.ghayoun.works.service.CommonService;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;

public class AgStatus extends QuartzJobBean {
	private static final Logger logger = LoggerFactory.getLogger(AgStatus.class);
	private static final Lock QLOCK = new ReentrantLock();

	private static String chkCurDate = "";

	protected void executeInternal(JobExecutionContext jobExecutionContext) throws JobExecutionException {
		String SYSTEM_GB = CommonUtil.getMessage("SYSTEM.GB");

		if (com.ghayoun.my.MyInfo.getInstance().isQ() && !"DR".equals(SYSTEM_GB)) {

			if (QLOCK.tryLock()) {
				try {
					// Quartz Day Check
					String curDate = CommonUtil.getCurDate("YMD");
					if (!chkCurDate.equals(curDate)) {
						logger.info("Quartz Day Check >> " + curDate);
						chkCurDate = curDate;
					}
					this.agStatus("127.0.0.1", "SYSTEM");
				} finally {
					QLOCK.unlock();
				}
			}

		}
	}
	
	public void agStatus(String user_ip, String user_cd){
		Map<String, String> map = new HashMap<String, String>();
		
		CommonService commonService = (CommonService)CommonUtil.getSpringBean("commonService");
		try {
			List customCodeList = CommonUtil.getCustomCodeList("AGENT_S_CD");
			for(int i=0; i<customCodeList.size(); i++) {
				
			}
			
			String agtChkTime 		= CommonUtil.isNull(CommonUtil.getCustomCodeDetail("AGENT_S_CD","AGT_CHK_TIME").getC_etc_1());
			String agtChkCycle		= CommonUtil.isNull(CommonUtil.getCustomCodeDetail("AGENT_S_CD","AGT_CHK_CYCLE").getC_etc_1());
			String agtChkMultiCount = CommonUtil.isNull(CommonUtil.getCustomCodeDetail("AGENT_S_CD","AGT_CHK_MULTI_COUNT").getC_etc_1()); 
			
			String[] agtTime = agtChkTime.split("~");
//			String startTime = agtTime[0].replace(":", "");
			int startTime 	= 0;
			int endTime 	= 0;
			if(agtTime[0].contains(":")) {
				startTime = Integer.parseInt(agtTime[0].replace(":", ""));
			}
			if(agtTime[1].contains(":")) {
				endTime = Integer.parseInt(agtTime[1].replace(":", ""));
			}
			int curTime = Integer.parseInt(CommonUtil.getCurTime("HHMM"));
			
			int cycle = 3600;
			if(!agtChkCycle.equals("")) {
				cycle = Integer.parseInt(agtChkCycle);
			}
			if(startTime < curTime && endTime > curTime ){
				//시간 더하기
				String curDate	= CommonUtil.getCurDate("YMD");
				int sec = CommonUtil.getDiffTimeSec(curDate + startTime + "00", curDate + curTime + "00");
				int chk = sec%cycle;
				
				if(chk < 100) {
					List agentList = commonService.dGetAgentPreviewList(map);
					
					for(int i=0; i<agentList.size(); i++) {
						CommonBean bean = (CommonBean) agentList.get(i);
						String c_cd = bean.getHostname();
						String output = "";
						output = MyInfo.getInstance().getAgMsg("GETCONFS", c_cd);
						
						map.clear();
						map.put("flag", "status_update");
						map.put("host_name", c_cd);
						map.put("user_cd", user_cd);
						map.put("user_ip", user_ip);
						if(!"".equals(output)) {
							JsonObject jObj = new JsonParser().parse(output).getAsJsonObject();
							map.put("mgr_status", "01");
							map.put("agt_status", "01");
//							map.put("agt_ft_status", "Y");
							
//							map.put("ag_ver", jObj.get("AG.VER").getAsString());
//							map.put("ag_pl_ver", jObj.get("AG.PL.VER").getAsString());
//							map.put("server_host", jObj.get("SERVER.HOST").getAsString());
//							map.put("server_port", jObj.get("SERVER.PORT").getAsString());
//							map.put("server_ag_port", jObj.get("SERVER.AG.PORT").getAsString());
//							map.put("ag_max_thread", jObj.get("AG.MAX_THREAD").getAsString());
//							map.put("ag_for_thread", jObj.get("AG.FOR_THREAD").getAsString());
//							map.put("sysout_maxday", jObj.get("SYSOUT.MAXDAY").getAsString());
//							map.put("log_maxday", jObj.get("LOG.MAXDAY").getAsString());
//							map.put("ft_size", jObj.get("FT.SIZE").getAsString());
//							map.put("sysout_err_all", jObj.get("SYSOUT.ERR_ALL").getAsString());
//							map.put("ag_cur_thread", jObj.get("AG.CUR_THREAD").getAsString() + "(" + jObj.get("AG.CUR_SB").getAsString() + ")");
//							map.put("ag_size", jObj.get("AG.SIZE").getAsString());
//							map.put("ag_pl_size", jObj.get("AG.PL.SIZE").getAsString());
						}
						else {
							map.put("mgr_status", "02");
							map.put("agt_status", "02");
//							map.put("agt_ft_status", "N");
						}
						commonService.dPrcAgentPreview(map);
					}
					
//					map.put("flag", "agent_del");
//					adminService.dPrcAgent(map);
				}
			}
			
			
		} catch (Exception e) {
			logger.error("[itemGb:customCodeList][Exception] : " + e);
		}
		
	}

}
