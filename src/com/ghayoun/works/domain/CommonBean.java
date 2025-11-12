package com.ghayoun.works.domain;

import java.io.Serializable;

public class CommonBean implements Serializable {
	
	private int total_count 	= 0;
	
	private int row_num 		= 0;
	
	private String c_gb = "";
	private String c_cd = "";
	private String c_nm = "";
	private String c_etc_1 = "";
	private String c_etc_2 = "";
	private String c_etc_3 = "";
	private String c_etc_4 = "";
	private String c_etc_5 = "";
	private String c_etc_6 = "";
	private String c_etc_7 = "";
	private String c_etc_8 = "";
	private String c_etc_9 = "";
	
	private String c_etc_91 = "";
	private String c_etc_92 = "";
	private String c_etc_93 = "";
	
	private String user_cd = "";
	private String user_nm = "";
	private String user_id = "";
	private String user_hp = "";
	
	private String c_user_cd = "";
	private String c_user_nm = "";
	private String c_user_cd_1 = "";
	private String c_user_nm_1 = "";
	private String c_user_cd_2 = "";
	private String c_user_nm_2 = "";
	private String c_user_cd_3 = "";
	private String c_user_nm_3 = "";
	
	private String dept_cd = "";
	private String dept_nm = "";
	private String duty_cd = "";
	private String duty_nm = "";
	
	private String group_cd = "";
	private String group_nm = "";
	
	private String group_dept_cd = "";
	private String group_dept_nm = "";
	
	private String dept_cd_1 = "";
	private String dept_nm_1 = "";
	private String duty_cd_1 = "";
	private String duty_nm_1 = "";
	
	private String dept_cd_2 = "";
	private String dept_nm_2 = "";
	private String duty_cd_2 = "";
	private String duty_nm_2 = "";
	
	private String dept_cd_3 = "";
	private String dept_nm_3 = "";
	private String duty_cd_3 = "";
	private String duty_nm_3 = "";
	
	private String user_cnt = "";
	
	private String job_grp = "";
	private String svr_grp = "";
	private String svr_grp_s = "";
	private String svr_cnt = "";
	
	private String cal_y = "";
	private String cal_ymd = "";
	
	private String cal_cd = "";
	private String m_cal_cd = "";
	private String m_cal_nm = "";
	private String cal_month = "";
	private String cal_week = "";
	private String cal_day = "";
	
	private String sort = "";
	
	private String use_yn = "";
	private String del_yn = "";
	
	private String ins_date			= "";
	private String ins_user_cd		= "";
	private String ins_user_nm		= "";
	private String ins_user_ip		= "";
	private String udt_date			= "";
	private String udt_user_cd		= "";
	private String udt_user_nm		= "";
	private String udt_user_ip		= "";
	//agent
	private String agent_status		= "";
	private String ag_ver			= "";
	private String ag_pl_ver		= "";
	private String server_host		= "";
	private String server_port		= "";
	private String server_ag_port	= "";
	private String ag_max_thread	= "";
	private String ag_for_thread	= "";
	private String sysout_maxday	= "";
	private String log_maxday		= "";
	private String ft_size			= "";
	private String sysout_err_all	= "";
	private String ag_cur_thread	= "";
	private String ag_size			= "";
	private String ag_pl_size		= "";
	//agent
	
	//agent preview
	private String hostname         	= "";
	private String os_name          	= "";
	private String os_ver           	= "";
	private String mgr_ip           	= "";
	private String mgr_port         	= "";
	private String agt_ip           	= "";
	private String agt_ips           	= "";
	private String agt_port         	= "";
	private String agt_mac				= "";
	private String agt_port_ft      	= "";
	private String agt_size_ft      	= "";
	private String agt_home         	= "";
	private String agt_user_start   	= "";
	private String agt_ver          	= "";
	private String agt_ver_pl       	= "";
	private String agt_ver_ft       	= "";
	private String agt_thread_max   	= "";
	private String agt_thread_cur   	= "";
	private String agt_thread_for   	= "";
	private String agt_log_period   	= "";
	private String agt_sysout_period	= "";
	private String agt_err_all			= "";
	private String mgr_status			= "";
	private String agt_status			= "";
	private String agt_ft_status		= "";
	private String agt_jar_size			= "";
	private String agt_plugin_jar_size	= "";
	private String agt_ft_jar_size		= "";
	//agent preview
	
	//agent owner preview
	private String job_owners			= "";
	//agent owner preview
	
	private String group_desc			= "";
	private String ft_fb_word			= "";
	private String fb_cmd				= "";
	private String serverCnt			= "";
	private String userCnt				= "";

	private String accountCnt			= "";
	
	private String approval_auth_yn		= "";
	private String serverCnt_group		= "";
	private String serverCnt_personal	= "";
	
	//21.07.05 관리자-작업설정관리-계정관리 페이지 추가 (owner, ch_owner)
	private String owner				= "";
	private String ch_owner				= "";
	
	private String agent_name			= "";
	private String allow_user_ip		= "";
	private String bizday_yn			= "";
	
	private String menu_m_cd			= "";
	private String menu_m_nm			= "";
	private String menu_id				= "";
	private String menu_b_cd			= "";
	private String menu_b_nm			= "";
	private String menu_link			= "";
//	메뉴 권한
	private String menu_m_auth 			= "";
	private String menu_b_auth 			= "";
	
	//공통경로
	private String dir_nm 				= "";
	private String dir_common_cd 		= "";
	
	//서버관리 > 서버별 공통경로
	private String dir_agent_cd 		= "";
	
	//관리자 > 사용자관리 > 부서관리 > 부서별 공통경로
	private String dir_group_cd 		= "";
	
	private String ipl_sms_yn	 		= "";
	private String remote_remove_yn		= "";
	
	//환경설정 > 솔루션설정 > 메뉴관리 > 상위메뉴 
	private String admin_yn 			= "";
	private String config_id 			= "";
	private String error_sms_yn			= "";
	
	//환경설정 > 솔루션설정 > 메뉴관리 > 시스템메뉴
	private String system_gb_cd 		= "";
	private String system_gb_id 		= "";
	private String system_gb_nm 		= "";
	
	//관리자 > 업무그룹관리 - 정기/비정기 작업 수 
	private String regular 				= "";
	private String irregular 			= "";
	
	//환경설정 > 솔루션설정 > 메뉴관리 > 업무메뉴
	private String work_gb_cd 		= "";
	private String work_gb_id 		= "";
	private String work_gb_nm 		= "";
	private String ps_success_cnt   = "";
	private String ps_fail_cnt      = "";
	private String ss_success_cnt   = "";
	private String ss_fail_cnt      = "";
	private String sp_success_cnt   = "";
	private String sp_fail_cnt      = "";
	private String trans_gb         = "";
	
	//크론탭정보
	private String cron_cd          = "";
	private String system_gb        = "";
	private String host_name        = "";
	private String os        		= "";	
	private String ip        		= "";
	private String minutes          = "";
	private String hours   		    = "";
	private String days             = "";
	private String months           = "";
	private String dayofweek        = "";
	private String command          = "";
	//서버관리 > 작업개수 표시
	private String job_cnt         	= "";
	
	private String group_user_dir_cd= "";
	
	public int getTotal_count() {
		return total_count;
	}
	public void setTotal_count(int total_count) {
		this.total_count = total_count;
	}
	public int getRow_num() {
		return row_num;
	}
	public void setRow_num(int row_num) {
		this.row_num = row_num;
	}
	public String getDept_cd() {
		return dept_cd;
	}
	public void setDept_cd(String dept_cd) {
		this.dept_cd = dept_cd;
	}
	public String getDept_nm() {
		return dept_nm;
	}
	public void setDept_nm(String dept_nm) {
		this.dept_nm = dept_nm;
	}
	public String getDuty_cd() {
		return duty_cd;
	}
	public void setDuty_cd(String duty_cd) {
		this.duty_cd = duty_cd;
	}
	public String getDuty_nm() {
		return duty_nm;
	}
	public void setDuty_nm(String duty_nm) {
		this.duty_nm = duty_nm;
	}
	public String getSort() {
		return sort;
	}
	public void setSort(String sort) {
		this.sort = sort;
	}
	public String getC_gb() {
		return c_gb;
	}
	public void setC_gb(String c_gb) {
		this.c_gb = c_gb;
	}
	public String getC_cd() {
		return c_cd;
	}
	public void setC_cd(String c_cd) {
		this.c_cd = c_cd;
	}
	public String getC_nm() {
		return c_nm;
	}
	public void setC_nm(String c_nm) {
		this.c_nm = c_nm;
	}
	public String getUse_yn() {
		return use_yn;
	}
	public void setUse_yn(String use_yn) {
		this.use_yn = use_yn;
	}
	public String getDel_yn() {
		return del_yn;
	}
	public void setDel_yn(String del_yn) {
		this.del_yn = del_yn;
	}
	public String getIns_date() {
		return ins_date;
	}
	public void setIns_date(String ins_date) {
		this.ins_date = ins_date;
	}
	public String getIns_user_cd() {
		return ins_user_cd;
	}
	public void setIns_user_cd(String ins_user_cd) {
		this.ins_user_cd = ins_user_cd;
	}
	public String getIns_user_nm() {
		return ins_user_nm;
	}
	public void setIns_user_nm(String ins_user_nm) {
		this.ins_user_nm = ins_user_nm;
	}
	public String getIns_user_ip() {
		return ins_user_ip;
	}
	public void setIns_user_ip(String ins_user_ip) {
		this.ins_user_ip = ins_user_ip;
	}
	public String getUdt_date() {
		return udt_date;
	}
	public void setUdt_date(String udt_date) {
		this.udt_date = udt_date;
	}
	public String getUdt_user_cd() {
		return udt_user_cd;
	}
	public void setUdt_user_cd(String udt_user_cd) {
		this.udt_user_cd = udt_user_cd;
	}
	public String getUdt_user_nm() {
		return udt_user_nm;
	}
	public void setUdt_user_nm(String udt_user_nm) {
		this.udt_user_nm = udt_user_nm;
	}
	public String getUdt_user_ip() {
		return udt_user_ip;
	}
	public void setUdt_user_ip(String udt_user_ip) {
		this.udt_user_ip = udt_user_ip;
	}
	public String getCal_y() {
		return cal_y;
	}
	public void setCal_y(String cal_y) {
		this.cal_y = cal_y;
	}
	public String getCal_ymd() {
		return cal_ymd;
	}
	public void setCal_ymd(String cal_ymd) {
		this.cal_ymd = cal_ymd;
	}
	public String getUser_cnt() {
		return user_cnt;
	}
	public void setUser_cnt(String user_cnt) {
		this.user_cnt = user_cnt;
	}
	public String getC_etc_1() {
		return c_etc_1;
	}
	public void setC_etc_1(String c_etc_1) {
		this.c_etc_1 = c_etc_1;
	}
	public String getC_etc_2() {
		return c_etc_2;
	}
	public void setC_etc_2(String c_etc_2) {
		this.c_etc_2 = c_etc_2;
	}
	public String getC_user_cd() {
		return c_user_cd;
	}
	public void setC_user_cd(String c_user_cd) {
		this.c_user_cd = c_user_cd;
	}
	public String getC_user_nm() {
		return c_user_nm;
	}
	public void setC_user_nm(String c_user_nm) {
		this.c_user_nm = c_user_nm;
	}
	public String getC_etc_3() {
		return c_etc_3;
	}
	public void setC_etc_3(String c_etc_3) {
		this.c_etc_3 = c_etc_3;
	}
	public String getC_etc_4() {
		return c_etc_4;
	}
	public void setC_etc_4(String c_etc_4) {
		this.c_etc_4 = c_etc_4;
	}
	public String getC_etc_5() {
		return c_etc_5;
	}
	public void setC_etc_5(String c_etc_5) {
		this.c_etc_5 = c_etc_5;
	}
	public String getC_etc_6() {
		return c_etc_6;
	}
	public void setC_etc_6(String c_etc_6) {
		this.c_etc_6 = c_etc_6;
	}
	public String getC_etc_7() {
		return c_etc_7;
	}
	public void setC_etc_7(String c_etc_7) {
		this.c_etc_7 = c_etc_7;
	}
	public String getC_etc_8() {
		return c_etc_8;
	}
	public void setC_etc_8(String c_etc_8) {
		this.c_etc_8 = c_etc_8;
	}
	public String getC_etc_9() {
		return c_etc_9;
	}
	public void setC_etc_9(String c_etc_9) {
		this.c_etc_9 = c_etc_9;
	}
	public String getSvr_grp() {
		return svr_grp;
	}
	public void setSvr_grp(String svr_grp) {
		this.svr_grp = svr_grp;
	}
	public String getSvr_cnt() {
		return svr_cnt;
	}
	public void setSvr_cnt(String svr_cnt) {
		this.svr_cnt = svr_cnt;
	}
	public String getSvr_grp_s() {
		return svr_grp_s;
	}
	public void setSvr_grp_s(String svr_grp_s) {
		this.svr_grp_s = svr_grp_s;
	}
	public String getJob_grp() {
		return job_grp;
	}
	public void setJob_grp(String job_grp) {
		this.job_grp = job_grp;
	}
	public String getCal_cd() {
		return cal_cd;
	}
	public void setCal_cd(String cal_cd) {
		this.cal_cd = cal_cd;
	}
	public String getM_cal_cd() {
		return m_cal_cd;
	}
	public void setM_cal_cd(String m_cal_cd) {
		this.m_cal_cd = m_cal_cd;
	}
	public String getCal_month() {
		return cal_month;
	}
	public void setCal_month(String cal_month) {
		this.cal_month = cal_month;
	}
	public String getCal_week() {
		return cal_week;
	}
	public void setCal_week(String cal_week) {
		this.cal_week = cal_week;
	}
	public String getCal_day() {
		return cal_day;
	}
	public void setCal_day(String cal_day) {
		this.cal_day = cal_day;
	}
	public String getM_cal_nm() {
		return m_cal_nm;
	}
	public void setM_cal_nm(String m_cal_nm) {
		this.m_cal_nm = m_cal_nm;
	}
	public String getC_user_cd_1() {
		return c_user_cd_1;
	}
	public void setC_user_cd_1(String c_user_cd_1) {
		this.c_user_cd_1 = c_user_cd_1;
	}
	public String getC_user_nm_1() {
		return c_user_nm_1;
	}
	public void setC_user_nm_1(String c_user_nm_1) {
		this.c_user_nm_1 = c_user_nm_1;
	}
	public String getC_user_cd_2() {
		return c_user_cd_2;
	}
	public void setC_user_cd_2(String c_user_cd_2) {
		this.c_user_cd_2 = c_user_cd_2;
	}
	public String getC_user_nm_2() {
		return c_user_nm_2;
	}
	public void setC_user_nm_2(String c_user_nm_2) {
		this.c_user_nm_2 = c_user_nm_2;
	}
	public String getC_user_cd_3() {
		return c_user_cd_3;
	}
	public void setC_user_cd_3(String c_user_cd_3) {
		this.c_user_cd_3 = c_user_cd_3;
	}
	public String getC_user_nm_3() {
		return c_user_nm_3;
	}
	public void setC_user_nm_3(String c_user_nm_3) {
		this.c_user_nm_3 = c_user_nm_3;
	}
	public String getDept_cd_1() {
		return dept_cd_1;
	}
	public void setDept_cd_1(String dept_cd_1) {
		this.dept_cd_1 = dept_cd_1;
	}
	public String getDept_nm_1() {
		return dept_nm_1;
	}
	public void setDept_nm_1(String dept_nm_1) {
		this.dept_nm_1 = dept_nm_1;
	}
	public String getDuty_cd_1() {
		return duty_cd_1;
	}
	public void setDuty_cd_1(String duty_cd_1) {
		this.duty_cd_1 = duty_cd_1;
	}
	public String getDuty_nm_1() {
		return duty_nm_1;
	}
	public void setDuty_nm_1(String duty_nm_1) {
		this.duty_nm_1 = duty_nm_1;
	}
	public String getDept_cd_2() {
		return dept_cd_2;
	}
	public void setDept_cd_2(String dept_cd_2) {
		this.dept_cd_2 = dept_cd_2;
	}
	public String getDept_nm_2() {
		return dept_nm_2;
	}
	public void setDept_nm_2(String dept_nm_2) {
		this.dept_nm_2 = dept_nm_2;
	}
	public String getDuty_cd_2() {
		return duty_cd_2;
	}
	public void setDuty_cd_2(String duty_cd_2) {
		this.duty_cd_2 = duty_cd_2;
	}
	public String getDuty_nm_2() {
		return duty_nm_2;
	}
	public void setDuty_nm_2(String duty_nm_2) {
		this.duty_nm_2 = duty_nm_2;
	}
	public String getDept_cd_3() {
		return dept_cd_3;
	}
	public void setDept_cd_3(String dept_cd_3) {
		this.dept_cd_3 = dept_cd_3;
	}
	public String getDept_nm_3() {
		return dept_nm_3;
	}
	public void setDept_nm_3(String dept_nm_3) {
		this.dept_nm_3 = dept_nm_3;
	}
	public String getDuty_cd_3() {
		return duty_cd_3;
	}
	public void setDuty_cd_3(String duty_cd_3) {
		this.duty_cd_3 = duty_cd_3;
	}
	public String getDuty_nm_3() {
		return duty_nm_3;
	}
	public void setDuty_nm_3(String duty_nm_3) {
		this.duty_nm_3 = duty_nm_3;
	}
	public String getC_etc_91() {
		return c_etc_91;
	}
	public void setC_etc_91(String c_etc_91) {
		this.c_etc_91 = c_etc_91;
	}
	public String getC_etc_92() {
		return c_etc_92;
	}
	public void setC_etc_92(String c_etc_92) {
		this.c_etc_92 = c_etc_92;
	}
	public String getC_etc_93() {
		return c_etc_93;
	}
	public void setC_etc_93(String c_etc_93) {
		this.c_etc_93 = c_etc_93;
	}
	public String getGroup_cd() {
		return group_cd;
	}
	public void setGroup_cd(String group_cd) {
		this.group_cd = group_cd;
	}
	public String getGroup_nm() {
		return group_nm;
	}
	public void setGroup_nm(String group_nm) {
		this.group_nm = group_nm;
	}
	public String getGroup_dept_cd() {
		return group_dept_cd;
	}
	public void setGroup_dept_cd(String group_dept_cd) {
		this.group_dept_cd = group_dept_cd;
	}
	public String getGroup_dept_nm() {
		return group_dept_nm;
	}
	public void setGroup_dept_nm(String group_dept_nm) {
		this.group_dept_nm = group_dept_nm;
	}
	
	public String getAgent_status() {
		return agent_status;
	}
	public void setAgent_status(String agent_status) {
		this.agent_status = agent_status;
	}
	public String getAg_ver() {
		return ag_ver;
	}
	public void setAg_ver(String ag_ver) {
		this.ag_ver = ag_ver;
	}
	public String getAg_pl_ver() {
		return ag_pl_ver;
	}
	public void setAg_pl_ver(String ag_pl_ver) {
		this.ag_pl_ver = ag_pl_ver;
	}
	public String getServer_host() {
		return server_host;
	}
	public void setServer_host(String server_host) {
		this.server_host = server_host;
	}
	public String getServer_port() {
		return server_port;
	}
	public void setServer_port(String server_port) {
		this.server_port = server_port;
	}
	public String getServer_ag_port() {
		return server_ag_port;
	}
	public void setServer_ag_port(String server_ag_port) {
		this.server_ag_port = server_ag_port;
	}
	public String getAg_max_thread() {
		return ag_max_thread;
	}
	public void setAg_max_thread(String ag_max_thread) {
		this.ag_max_thread = ag_max_thread;
	}
	public String getAg_for_thread() {
		return ag_for_thread;
	}
	public void setAg_for_thread(String ag_for_thread) {
		this.ag_for_thread = ag_for_thread;
	}
	public String getSysout_maxday() {
		return sysout_maxday;
	}
	public void setSysout_maxday(String sysout_maxday) {
		this.sysout_maxday = sysout_maxday;
	}
	public String getLog_maxday() {
		return log_maxday;
	}
	public void setLog_maxday(String log_maxday) {
		this.log_maxday = log_maxday;
	}
	public String getFt_size() {
		return ft_size;
	}
	public void setFt_size(String ft_size) {
		this.ft_size = ft_size;
	}
	public String getSysout_err_all() {
		return sysout_err_all;
	}
	public void setSysout_err_all(String sysout_err_all) {
		this.sysout_err_all = sysout_err_all;
	}
	public String getAg_cur_thread() {
		return ag_cur_thread;
	}
	public void setAg_cur_thread(String ag_cur_thread) {
		this.ag_cur_thread = ag_cur_thread;
	}
	public String getAg_size() {
		return ag_size;
	}
	public void setAg_size(String ag_size) {
		this.ag_size = ag_size;
	}
	public String getAg_pl_size() {
		return ag_pl_size;
	}
	public void setAg_pl_size(String ag_pl_size) {
		this.ag_pl_size = ag_pl_size;
	}
	public String getHostname() {
		return hostname;
	}
	public void setHostname(String hostname) {
		this.hostname = hostname;
	}
	public String getOs_name() {
		return os_name;
	}
	public void setOs_name(String os_name) {
		this.os_name = os_name;
	}
	public String getOs_ver() {
		return os_ver;
	}
	public void setOs_ver(String os_ver) {
		this.os_ver = os_ver;
	}
	public String getMgr_ip() {
		return mgr_ip;
	}
	public void setMgr_ip(String mgr_ip) {
		this.mgr_ip = mgr_ip;
	}
	public String getMgr_port() {
		return mgr_port;
	}
	public void setMgr_port(String mgr_port) {
		this.mgr_port = mgr_port;
	}
	public String getAgt_ip() {
		return agt_ip;
	}
	public void setAgt_ip(String agt_ip) {
		this.agt_ip = agt_ip;
	}
	public String getAgt_ips() {
		return agt_ips;
	}
	public void setAgt_ips(String agt_ips) {
		this.agt_ips = agt_ips;
	}
	public String getAgt_port() {
		return agt_port;
	}
	public void setAgt_port(String agt_port) {
		this.agt_port = agt_port;
	}
	public String getAgt_mac() {
		return agt_mac;
	}
	public void setAgt_mac(String agt_mac) {
		this.agt_mac = agt_mac;
	}
	public String getAgt_port_ft() {
		return agt_port_ft;
	}
	public void setAgt_port_ft(String agt_port_ft) {
		this.agt_port_ft = agt_port_ft;
	}
	public String getAgt_size_ft() {
		return agt_size_ft;
	}
	public void setAgt_size_ft(String agt_size_ft) {
		this.agt_size_ft = agt_size_ft;
	}
	public String getAgt_home() {
		return agt_home;
	}
	public void setAgt_home(String agt_home) {
		this.agt_home = agt_home;
	}
	public String getAgt_user_start() {
		return agt_user_start;
	}
	public void setAgt_user_start(String agt_user_start) {
		this.agt_user_start = agt_user_start;
	}
	public String getAgt_ver() {
		return agt_ver;
	}
	public void setAgt_ver(String agt_ver) {
		this.agt_ver = agt_ver;
	}
	public String getAgt_ver_pl() {
		return agt_ver_pl;
	}
	public void setAgt_ver_pl(String agt_ver_pl) {
		this.agt_ver_pl = agt_ver_pl;
	}
	public String getAgt_ver_ft() {
		return agt_ver_ft;
	}
	public void setAgt_ver_ft(String agt_ver_ft) {
		this.agt_ver_ft = agt_ver_ft;
	}
	public String getAgt_thread_max() {
		return agt_thread_max;
	}
	public void setAgt_thread_max(String agt_thread_max) {
		this.agt_thread_max = agt_thread_max;
	}
	public String getAgt_thread_cur() {
		return agt_thread_cur;
	}
	public void setAgt_thread_cur(String agt_thread_cur) {
		this.agt_thread_cur = agt_thread_cur;
	}
	public String getAgt_thread_for() {
		return agt_thread_for;
	}
	public void setAgt_thread_for(String agt_thread_for) {
		this.agt_thread_for = agt_thread_for;
	}
	public String getAgt_log_period() {
		return agt_log_period;
	}
	public void setAgt_log_period(String agt_log_period) {
		this.agt_log_period = agt_log_period;
	}
	public String getAgt_sysout_period() {
		return agt_sysout_period;
	}
	public void setAgt_sysout_period(String agt_sysout_period) {
		this.agt_sysout_period = agt_sysout_period;
	}
	public String getAgt_err_all() {
		return agt_err_all;
	}
	public void setAgt_err_all(String agt_err_all) {
		this.agt_err_all = agt_err_all;
	}
	public String getMgr_status() {
		return mgr_status;
	}
	public void setMgr_status(String mgr_status) {
		this.mgr_status = mgr_status;
	}
	public String getAgt_status() {
		return agt_status;
	}
	public void setAgt_status(String agt_status) {
		this.agt_status = agt_status;
	}
	public String getAgt_ft_status() {
		return agt_ft_status;
	}
	public void setAgt_ft_status(String agt_ft_status) {
		this.agt_ft_status = agt_ft_status;
	}
	public String getAgt_jar_size() {
		return agt_jar_size;
	}
	public void setAgt_jar_size(String agt_jar_size) {
		this.agt_jar_size = agt_jar_size;
	}
	public String getAgt_plugin_jar_size() {
		return agt_plugin_jar_size;
	}
	public void setAgt_plugin_jar_size(String agt_plugin_jar_size) {
		this.agt_plugin_jar_size = agt_plugin_jar_size;
	}
	public String getAgt_ft_jar_size() {
		return agt_ft_jar_size;
	}
	public void setAgt_ft_jar_size(String agt_ft_jar_size) {
		this.agt_ft_jar_size = agt_ft_jar_size;
	}
	public String getJob_owners() {
		return job_owners;
	}
	public void setJob_owners(String job_owners) {
		this.job_owners = job_owners;
	}
	public String getGroup_desc() {
		return group_desc;
	}
	public void setGroup_desc(String group_desc) {
		this.group_desc = group_desc;
	}
	public String getFt_fb_word() {
		return ft_fb_word;
	}
	public void setFt_fb_word(String ft_fb_word) {
		this.ft_fb_word = ft_fb_word;
	}
	public String getFb_cmd() {
		return fb_cmd;
	}
	public void setFb_cmd(String fb_cmd) {
		this.fb_cmd = fb_cmd;
	}
	public String getServerCnt() {
		return serverCnt;
	}
	public void setServerCnt(String serverCnt) {
		this.serverCnt = serverCnt;
	}
	public String getOwner() {
		return owner;
	}
	public void setOwner(String owner) {
		this.owner = owner;
	}
	public String getCh_owner() {
		return ch_owner;
	}
	public void setCh_owner(String ch_owner) {
		this.ch_owner = ch_owner;
	}
	public String getUser_cd() {
		return user_cd;
	}
	public void setUser_cd(String user_cd) {
		this.user_cd = user_cd;
	}
	public String getUser_nm() {
		return user_nm;
	}
	public void setUser_nm(String user_nm) {
		this.user_nm = user_nm;
	}
	public String getUser_id() {
		return user_id;
	}
	public void setUser_id(String user_id) {
		this.user_id = user_id;
	}
	public String getUser_hp() {
		return user_hp;
	}
	public void setUser_hp(String user_hp) {
		this.user_hp = user_hp;
	}
	public String getAccountCnt() {
		return accountCnt;
	}
	public void setAccountCnt(String accountCnt) {
		this.accountCnt = accountCnt;
	}
	public String getApproval_auth_yn() {
		return approval_auth_yn;
	}
	public void setApproval_auth_yn(String approval_auth_yn) {
		this.approval_auth_yn = approval_auth_yn;
	}
	public String getServerCnt_group() {
		return serverCnt_group;
	}
	public void setServerCnt_group(String serverCnt_group) {
		this.serverCnt_group = serverCnt_group;
	}
	public String getServerCnt_personal() {
		return serverCnt_personal;
	}
	public void setServerCnt_personal(String serverCnt_personal) {
		this.serverCnt_personal = serverCnt_personal;
	}
	public String getAgent_name() {
		return agent_name;
	}
	public void setAgent_name(String agent_name) {
		this.agent_name = agent_name;
	}
	public String getAllow_user_ip() {
		return allow_user_ip;
	}
	public void setAllow_user_ip(String allow_user_ip) {
		this.allow_user_ip = allow_user_ip;
	}
	public String getBizday_yn() {
		return bizday_yn;
	}
	public void setBizday_yn(String bizday_yn) {
		this.bizday_yn = bizday_yn;
	}
	public String getMenu_m_cd() {
		return menu_m_cd;
	}
	public void setMenu_m_cd(String menu_m_cd) {
		this.menu_m_cd = menu_m_cd;
	}
	public String getMenu_m_nm() {
		return menu_m_nm;
	}
	public void setMenu_m_nm(String menu_m_nm) {
		this.menu_m_nm = menu_m_nm;
	}
	public String getMenu_id() {
		return menu_id;
	}
	public void setMenu_id(String menu_id) {
		this.menu_id = menu_id;
	}
	public String getMenu_b_cd() {
		return menu_b_cd;
	}
	public void setMenu_b_cd(String menu_b_cd) {
		this.menu_b_cd = menu_b_cd;
	}
	public String getMenu_b_nm() {
		return menu_b_nm;
	}
	public void setMenu_b_nm(String menu_b_nm) {
		this.menu_b_nm = menu_b_nm;
	}
	public String getMenu_link() {
		return menu_link;
	}
	public void setMenu_link(String menu_link) {
		this.menu_link = menu_link;
	}
	public String getMenu_m_auth() {
		return menu_m_auth;
	}
	public void setMenu_m_auth(String menu_m_auth) {
		this.menu_m_auth = menu_m_auth;
	}
	public String getMenu_b_auth() {
		return menu_b_auth;
	}
	public void setMenu_b_auth(String menu_b_auth) {
		this.menu_b_auth = menu_b_auth;
	}
	public String getDir_nm() {
		return dir_nm;
	}
	public void setDir_nm(String dir_nm) {
		this.dir_nm = dir_nm;
	}
	public String getDir_common_cd() {
		return dir_common_cd;
	}
	public void setDir_common_cd(String dir_common_cd) {
		this.dir_common_cd = dir_common_cd;
	}
	public String getDir_agent_cd() {
		return dir_agent_cd;
	}
	public void setDir_agent_cd(String dir_agent_cd) {
		this.dir_agent_cd = dir_agent_cd;
	}
	public String getDir_group_cd() {
		return dir_group_cd;
	}
	public void setDir_group_cd(String dir_group_cd) {
		this.dir_group_cd = dir_group_cd;
	}
	public String getUserCnt() {
		return userCnt;
	}
	public void setUserCnt(String userCnt) {
		this.userCnt = userCnt;
	}
	public String getIpl_sms_yn() {
		return ipl_sms_yn;
	}
	public void setIpl_sms_yn(String ipl_sms_yn) {
		this.ipl_sms_yn = ipl_sms_yn;
	}
	public String getAdmin_yn() {
		return admin_yn;
	}
	public void setAdmin_yn(String admin_yn) {
		this.admin_yn = admin_yn;
	}
	public String getConfig_id() {
		return config_id;
	}
	public void setConfig_id(String config_id) {
		this.config_id = config_id;
	}
	public String getSystem_gb_cd() {
		return system_gb_cd;
	}
	public void setSystem_gb_cd(String system_gb_cd) {
		this.system_gb_cd = system_gb_cd;
	}
	public String getSystem_gb_id() {
		return system_gb_id;
	}
	public void setSystem_gb_id(String system_gb_id) {
		this.system_gb_id = system_gb_id;
	}
	public String getSystem_gb_nm() {
		return system_gb_nm;
	}
	public void setSystem_gb_nm(String system_gb_nm) {
		this.system_gb_nm = system_gb_nm;
	}
	public String getRegular() {
		return regular;
	}
	public void setRegular(String regular) {
		this.regular = regular;
	}
	public String getIrregular() {
		return irregular;
	}
	public void setIrregular(String irregular) {
		this.irregular = irregular;
	}
	public String getWork_gb_cd() {
		return work_gb_cd;
	}
	public void setWork_gb_cd(String work_gb_cd) {
		this.work_gb_cd = work_gb_cd;
	}
	public String getWork_gb_id() {
		return work_gb_id;
	}
	public void setWork_gb_id(String work_gb_id) {
		this.work_gb_id = work_gb_id;
	}
	public String getWork_gb_nm() {
		return work_gb_nm;
	}
	public void setWork_gb_nm(String work_gb_nm) {
		this.work_gb_nm = work_gb_nm;
	}
	public String getPs_success_cnt() {
		return ps_success_cnt;
	}
	public void setPs_success_cnt(String ps_success_cnt) {
		this.ps_success_cnt = ps_success_cnt;
	}
	public String getPs_fail_cnt() {
		return ps_fail_cnt;
	}
	public void setPs_fail_cnt(String ps_fail_cnt) {
		this.ps_fail_cnt = ps_fail_cnt;
	}
	public String getSs_success_cnt() {
		return ss_success_cnt;
	}
	public void setSs_success_cnt(String ss_success_cnt) {
		this.ss_success_cnt = ss_success_cnt;
	}
	public String getSs_fail_cnt() {
		return ss_fail_cnt;
	}
	public void setSs_fail_cnt(String ss_fail_cnt) {
		this.ss_fail_cnt = ss_fail_cnt;
	}
	public String getSp_success_cnt() {
		return sp_success_cnt;
	}
	public void setSp_success_cnt(String sp_success_cnt) {
		this.sp_success_cnt = sp_success_cnt;
	}
	public String getSp_fail_cnt() {
		return sp_fail_cnt;
	}
	public void setSp_fail_cnt(String sp_fail_cnt) {
		this.sp_fail_cnt = sp_fail_cnt;
	}
	public String getTrans_gb() {
		return trans_gb;
	}
	public void setTrans_gb(String trans_gb) {
		this.trans_gb = trans_gb;
	}
	public String getRemote_remove_yn() {
		return remote_remove_yn;
	}
	public void setRemote_remove_yn(String remote_remove_yn) {
		this.remote_remove_yn = remote_remove_yn;
	}
	public String getSystem_gb() {
		return system_gb;
	}
	public void setSystem_gb(String system_gb) {
		this.system_gb = system_gb;
	}
	public String getHost_name() {
		return host_name;
	}
	public void setHost_name(String host_name) {
		this.host_name = host_name;
	}
	public String getOs() {
		return os;
	}
	public void setOs(String os) {
		this.os = os;
	}
	public String getIp() {
		return ip;
	}
	public void setIp(String ip) {
		this.ip = ip;
	}
	public String getMinutes() {
		return minutes;
	}
	public void setMinutes(String minutes) {
		this.minutes = minutes;
	}
	public String getHours() {
		return hours;
	}
	public void setHours(String hours) {
		this.hours = hours;
	}
	public String getDays() {
		return days;
	}
	public void setDays(String days) {
		this.days = days;
	}
	public String getMonths() {
		return months;
	}
	public void setMonths(String months) {
		this.months = months;
	}
	public String getDayofweek() {
		return dayofweek;
	}
	public void setDayofweek(String dayofweek) {
		this.dayofweek = dayofweek;
	}
	public String getCommand() {
		return command;
	}
	public void setCommand(String command) {
		this.command = command;
	}
	public String getCron_cd() {
		return cron_cd;
	}
	public void setCron_cd(String cron_cd) {
		this.cron_cd = cron_cd;
	}
	public String getError_sms_yn() {
		return error_sms_yn;
	}
	public void setError_sms_yn(String error_sms_yn) {
		this.error_sms_yn = error_sms_yn;
	}
	public String getJob_cnt() {
		return job_cnt;
	}
	public void setJob_cnt(String job_cnt) {
		this.job_cnt = job_cnt;
	}
	public String getGroup_user_dir_cd() {
		return group_user_dir_cd;
	}
	public void setGroup_user_dir_cd(String group_user_dir_cd) {
		this.group_user_dir_cd = group_user_dir_cd;
	}
	
}
