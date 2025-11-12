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

public class AgSync extends QuartzJobBean {
	private static final Logger logger = LoggerFactory.getLogger(AgSync.class);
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
					this.agSync("127.0.0.1", "SYSTEM");
				} finally {
					QLOCK.unlock();
				}
			}

		}
	}
	
	public void agSync(String user_ip, String user_cd){
		Map<String, String> map = new HashMap<String, String>();
		
		CommonService commonService = (CommonService)CommonUtil.getSpringBean("commonService");
		AdminService adminService = (AdminService)CommonUtil.getSpringBean("adminService");
		try {
			List cmdNodeList = CommonUtil.getCustomCodeList("CMD_NODE");
			
			for(int i=0; i<cmdNodeList.size(); i++) {
				CommonBean bean = (CommonBean) cmdNodeList.get(i);
				String c_cd = bean.getC_cd();
				String output = "";
				output = MyInfo.getInstance().getAgMsg("GETCONFS", c_cd);
				
				map.clear();
				map.put("flag", "agent_sync");
				map.put("agent_name", c_cd);
				map.put("agent_ip", bean.getC_etc_1());
				map.put("agent_port", bean.getC_etc_2());
				map.put("agent_os", bean.getC_etc_4());
				map.put("agent_work_gb", bean.getC_etc_5());
				map.put("agent_sys_gb", bean.getC_etc_6());
				map.put("use_yn", bean.getUse_yn());
				map.put("ss_user_cd", user_cd);
				map.put("ss_user_ip", user_ip);
				if(!"".equals(output)) {
					JsonObject jObj = new JsonParser().parse(output).getAsJsonObject();
					map.put("agent_status", "Y");
					map.put("ag_ver", jObj.get("AG.VER").getAsString());
					map.put("ag_pl_ver", jObj.get("AG.PL.VER").getAsString());
					map.put("server_host", jObj.get("SERVER.HOST").getAsString());
					map.put("server_port", jObj.get("SERVER.PORT").getAsString());
					map.put("server_ag_port", jObj.get("SERVER.AG.PORT").getAsString());
					map.put("ag_max_thread", jObj.get("AG.MAX_THREAD").getAsString());
					map.put("ag_for_thread", jObj.get("AG.FOR_THREAD").getAsString());
					map.put("sysout_maxday", jObj.get("SYSOUT.MAXDAY").getAsString());
					map.put("log_maxday", jObj.get("LOG.MAXDAY").getAsString());
					map.put("ft_size", jObj.get("FT.SIZE").getAsString());
					map.put("sysout_err_all", jObj.get("SYSOUT.ERR_ALL").getAsString());
					map.put("ag_cur_thread", jObj.get("AG.CUR_THREAD").getAsString() + "(" + jObj.get("AG.CUR_SB").getAsString() + ")");
					map.put("ag_size", jObj.get("AG.SIZE").getAsString());
					map.put("ag_pl_size", jObj.get("AG.PL.SIZE").getAsString());
				}
				else {
					map.put("agent_status", "N");
				}
				adminService.dPrcAgent(map);
			}
			
			cmdNodeList = CommonUtil.getCustomCodeList("CMD_NODE","N");
			for(int i=0; i<cmdNodeList.size(); i++) {
				CommonBean bean = (CommonBean) cmdNodeList.get(i);
				String c_cd = bean.getC_cd();
				
				map.clear();
				map.put("flag", "agent_sync");
				map.put("agent_name", c_cd);
				map.put("agent_ip", bean.getC_etc_1());
				map.put("agent_port", bean.getC_etc_2());
				map.put("agent_os", bean.getC_etc_4());
				map.put("agent_work_gb", bean.getC_etc_5());
				map.put("agent_sys_gb", bean.getC_etc_6());
				map.put("use_yn", bean.getUse_yn());
				map.put("ss_user_cd", user_cd);
				map.put("ss_user_ip", user_ip);
				map.put("agent_status", "N");
				
				adminService.dPrcAgent(map);
			}
			
			map.put("flag", "agent_del");
			adminService.dPrcAgent(map);
			
			
		} catch (Exception e) {
			logger.error("[itemGb:customCodeList][Exception] : " + e);
		}
		
	}

}
