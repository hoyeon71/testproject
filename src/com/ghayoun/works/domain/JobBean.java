package com.ghayoun.works.domain;

import java.io.Serializable;

public class JobBean implements Serializable {
	
	private int row_num 		= 0;
	
	private String job_id 		= "";
	private String ver_seq 		= "";
	
	private String his_seq 		= "";
	private String udt_gb 		= "";
	
	private String svr_grp 		= "";
	private String svr_grp_s 	= "";
	private String svr_grp_nm 	= "";
	
	private String plan 		= "";
	private String plan_nm 		= "";
	
	private String job_kind 		= "";
	private String job_grp 		= "";
	private String job_nm 		= "";
	private String job_desc 		= "";
	private String err_desc 		= "";
	private String job_memo 		= "";
	
	private String job_work 		= "";
	private String job_work_nm 		= "";
	private String job_work_user_cd 		= "";
	private String job_work_user_nm 		= "";
	private String job_work_dept_nm 		= "";
	private String job_work_duty_nm 		= "";
	
	private String job_work_user_cd_1 		= "";
	private String job_work_user_cd_2 		= "";
	private String job_work_user_cd_3 		= "";
	
	private String job_class 		= "";
	private String max_wait 		= "";
	
	private String cal_cd 		= "";
	private String cal_nm 		= "";
	private String sched_ymd 		= "";
	private String sched_time_h 		= "";
	private String sched_time_m 		= "";
	private String sched_time_to_h 		= "";
	private String sched_time_to_m 		= "";
	private String crs_time_h 		= "";
	private String crs_time_m 		= "";
	private String crs_alarm_date 		= "";
	private String cri_time_h 		= "";
	private String cri_time_m 		= "";
	private String cri_alarm_date 		= "";
	private String max_time_sec 		= "";
	private String max_alarm_date 		= "";
	
	private String rto_time_h 		= "";
	private String rto_time_m 		= "";
	
	private String bypass_yn 		= "";
	private String force_ok 		= "";
	private String ag_wait 		= "";
	
	private String job_gb 		= "";
	
	private String cmd 		= "";
	private String cmd_param 		= "";
	private String cmd_path 		= "";
	private String cmd_node 		= "";
	private String cmd_owner 		= "";
	
	private String cmd_node_r 		= "";
	
	private String cmd_node_nm 		= "";
	private String cmd_node_user_cd 		= "";
	private String cmd_node_user_nm 		= "";
	private String cmd_node_dept_nm 		= "";
	private String cmd_node_duty_nm 		= "";
	
	private String str_input 		= "";
	private String str_suc 		= "";
	private String str_err 		= "";
	
	private String cyclic_yn 		= "";
	private String cyclic_start_gb = "";
	private String cyclic_min 		= "";
	private String cyclic_cnt 		= "";
	private String cyclic_stop_ret 		= "";
	
	private String cyclic_rerun_cnt 		= "";
	
	private String confirm_key 		= "";
	private String confirm_yn 		= "";
	private String hold_yn 		= "";
	
	private String user_cd 		= "";
	private String user_nm 		= "";
	private String dept_nm 		= "";
	private String duty_nm 		= "";
	private String sms_yn 		= "";
	private String email_yn 		= "";
	private String msg_yn 		= "";
	
	private String user_cd_1 		= "";
	private String user_nm_1 		= "";
	private String dept_nm_1 		= "";
	private String duty_nm_1 		= "";
	private String sms_yn_1 		= "";
	private String email_yn_1 		= "";
	private String msg_yn_1 		= "";
	
	private String user_cd_2 		= "";
	private String user_nm_2 		= "";
	private String dept_nm_2 		= "";
	private String duty_nm_2 		= "";
	private String sms_yn_2 		= "";
	private String email_yn_2 		= "";
	private String msg_yn_2 		= "";
	
	private String user_cd_3 		= "";
	private String user_nm_3 		= "";
	private String dept_nm_3 		= "";
	private String duty_nm_3 		= "";
	private String sms_yn_3 		= "";
	private String email_yn_3 		= "";
	private String msg_yn_3 		= "";
	
	private String in_job_id 		= "";
	private String in_ret 		= "";
	private String in_opt 		= "";
	private String in_order 		= "";
	private String in_job_status 		= "";
	private String in_job_ids = "";
	
	private String order_ymd_r 		= "";
	
	private String order_ymd 		= "";
	private String run_cnt 		= "";
	private String job_status 		= "";
	private String start_date 		= "";
	private String end_date 		= "";
	
	private String req_date		= "";
	
	private String job_id_seq 		= "";
	private String log_seq 		= "";
	private String log_gb 		= "";
	private String log_msg 		= "";
	
	private String err_act 		= "";
	
	private String err_gb  		= "";
	private String err_cd  		= "";
	private String err_nm  		= "";
	private String err_content  		= "";
	private String err_pgm  		= "";
	private String err_ymd 		= "";
	private String err_time_h  		= "";
	private String err_time_m 		= "";
	private String err_new_yn 		= "";
	private String err_user_cd  		= "";
	private String err_user_nm  		= "";
	private String err_dept_nm  		= "";
	private String err_duty_nm  		= "";
	
	private String in_job_cnt 		= "";
	private String out_job_cnt 		= "";
	
	private String order_date       = "";
	private String order_user_cd 		= "";
	private String order_user_nm 		= "";
	private String order_dept_nm 		= "";
	private String order_duty_nm 		= "";
	
	private String avg_sec 		= "";
	private String expect_date 		= "";
	
	private String cnt_total = "";
	private String cnt_wait = "";
	private String cnt_running = "";
	private String cnt_error = "";
	private String cnt_success = "";
	
	private String cnt_svr = "";
	private String cnt_approval_y = "";
	private String cnt_approval_n = "";
	
	//chk_n
	private String sysout = "";
	private String chk_yn = "";
	private String chk_content = "";
	
	//chk_s
	private String chk_status = "";
	
	//ctm
	private String data_center 		= "";
	private String ctm_cond 		= "";
	private String ctm_err_yn = "";
	private String ctm_err = "";
	
	//doc
	private String doc_cd = "";
	private String doc_state = "";
	private String doc_title 		= "";
	
	private String doc_gb 		= "";
	private String doc_gb_nm 		= "";
	
	private String in_cmd_node 		= "";
	private String in_job_grp 		= "";
	private String or_grp 		= "";
	private String start_yn 		= "";
	
	private String ctm_cond_nm 		= "";
	private String ctm_cond_date 		= "";
	private String ctm_cond_err 		= "";
	
	private String cmd_node_1 		= ""; 
	private String cmd_node_2 		= ""; 
	private String compare_date 		= ""; 
	private String compare_diff_yn 		= "";
	
	private String sh_content_org 		= "";
	private String sh_content_new 		= "";
	
	private String order_ymd_diff 		= "";
	private String run_cnt_diff 		= "";
	
	private String ins_date       = "";
	private String ins_user_cd    = "";
	private String ins_user_ip    = "";
	private String udt_date       = "";
	private String udt_user_cd    = "";
	private String udt_user_ip    = "";
	
	private String udt_user_nm 		= "";
	private String udt_dept_nm 		= "";
	private String udt_duty_nm 		= "";
	
	private String cnt_ok 			= "";
	private String cnt_caution 		= "";
	private String cnt_nok 			= "";
	private String cnt_chk_error 	= "";
	private String cnt_danger 		= "";
	private String system_gb 		= "";
	private String category 		= "";
	
	private String remain_max_wait 	= "";
	
	private String ManagerDept_cd   = "";
	private String ManagerDept_nm   = "";
	
	
	private String user_gb         	= "";	
	private String success_sms_yn 	= "";
	private String dept_user_cd 	= "";
	private String group_cd 		= "";
	private String group_user_cd 	= "";
	private String group_nm 		= "";
	
	private String agent_name 		= "";
	private String owner 			= "";
	private String business_group_cd= "";
	private String business_dept_cd = "";
	
	private String udt_job_id    	= "";
	private String wait_cnt      	= "";
	private String running_cnt   	= "";
	private String error_cnt     	= "";
	private String success_cnt   	= "";
	private String cnt_01           = "";
	private String cnt_02           = "";
	private String cnt_03           = "";
	private String cnt_11           = "";
	private String cnt_31           = "";
	private String cnt_51           = "";
	
	private String user_group_cd 	= "";
	private String month 			= "";
	
	private String error_sms_yn		= "";
	
	private String use_yn			= "";
	private String menu_m_nm		= "";
	
	private String udt_doc_cd 		= "";
	
	public String getDept_user_cd() {
		return dept_user_cd;
	}
	public void setDept_user_cd(String dept_user_cd) {
		this.dept_user_cd = dept_user_cd;
	}
	public String getManagerDept_cd() {
		return ManagerDept_cd;
	}
	public void setManagerDept_cd(String managerDept_cd) {
		ManagerDept_cd = managerDept_cd;
	}
	public String getManagerDept_nm() {
		return ManagerDept_nm;
	}
	public void setManagerDept_nm(String managerDept_nm) {
		ManagerDept_nm = managerDept_nm;
	}
	public String getSuccess_sms_yn() {
		return success_sms_yn;
	}
	public void setSuccess_sms_yn(String success_sms_yn) {
		this.success_sms_yn = success_sms_yn;
	}
	
	public String getUser_gb() {
		return user_gb;
	}
	public void setUser_gb(String user_gb) {
		this.user_gb = user_gb;
	}
	
	public int getRow_num() {
		return row_num;
	}
	public void setRow_num(int row_num) {
		this.row_num = row_num;
	}
	public String getJob_id() {
		return job_id;
	}
	public void setJob_id(String job_id) {
		this.job_id = job_id;
	}
	public String getVer_seq() {
		return ver_seq;
	}
	public void setVer_seq(String ver_seq) {
		this.ver_seq = ver_seq;
	}
	public String getJob_grp() {
		return job_grp;
	}
	public void setJob_grp(String job_grp) {
		this.job_grp = job_grp;
	}
	public String getJob_nm() {
		return job_nm;
	}
	public void setJob_nm(String job_nm) {
		this.job_nm = job_nm;
	}
	public String getJob_desc() {
		return job_desc;
	}
	public void setJob_desc(String job_desc) {
		this.job_desc = job_desc;
	}
	public String getErr_desc() {
		return err_desc;
	}
	public void setErr_desc(String err_desc) {
		this.err_desc = err_desc;
	}
	public String getCal_cd() {
		return cal_cd;
	}
	public void setCal_cd(String cal_cd) {
		this.cal_cd = cal_cd;
	}
	public String getSched_ymd() {
		return sched_ymd;
	}
	public void setSched_ymd(String sched_ymd) {
		this.sched_ymd = sched_ymd;
	}
	public String getSched_time_h() {
		return sched_time_h;
	}
	public void setSched_time_h(String sched_time_h) {
		this.sched_time_h = sched_time_h;
	}
	public String getSched_time_m() {
		return sched_time_m;
	}
	public void setSched_time_m(String sched_time_m) {
		this.sched_time_m = sched_time_m;
	}
	public String getCmd() {
		return cmd;
	}
	public void setCmd(String cmd) {
		this.cmd = cmd;
	}
	public String getCmd_param() {
		return cmd_param;
	}
	public void setCmd_param(String cmd_param) {
		this.cmd_param = cmd_param;
	}
	public String getCmd_path() {
		return cmd_path;
	}
	public void setCmd_path(String cmd_path) {
		this.cmd_path = cmd_path;
	}
	public String getCmd_node() {
		return cmd_node;
	}
	public void setCmd_node(String cmd_node) {
		this.cmd_node = cmd_node;
	}
	public String getCmd_owner() {
		return cmd_owner;
	}
	public void setCmd_owner(String cmd_owner) {
		this.cmd_owner = cmd_owner;
	}
	public String getConfirm_yn() {
		return confirm_yn;
	}
	public void setConfirm_yn(String confirm_yn) {
		this.confirm_yn = confirm_yn;
	}
	public String getUser_cd() {
		return user_cd;
	}
	public void setUser_cd(String user_cd) {
		this.user_cd = user_cd;
	}
	public String getIn_job_id() {
		return in_job_id;
	}
	public void setIn_job_id(String in_job_id) {
		this.in_job_id = in_job_id;
	}
	public String getIn_opt() {
		return in_opt;
	}
	public void setIn_opt(String in_opt) {
		this.in_opt = in_opt;
	}
	public String getIn_order() {
		return in_order;
	}
	public void setIn_order(String in_order) {
		this.in_order = in_order;
	}
	public String getOrder_ymd() {
		return order_ymd;
	}
	public void setOrder_ymd(String order_ymd) {
		this.order_ymd = order_ymd;
	}
	public String getRun_cnt() {
		return run_cnt;
	}
	public void setRun_cnt(String run_cnt) {
		this.run_cnt = run_cnt;
	}
	public String getJob_status() {
		return job_status;
	}
	public void setJob_status(String job_status) {
		this.job_status = job_status;
	}
	public String getStart_date() {
		return start_date;
	}
	public void setStart_date(String start_date) {
		this.start_date = start_date;
	}
	public String getEnd_date() {
		return end_date;
	}
	public void setEnd_date(String end_date) {
		this.end_date = end_date;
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
	public String getUdt_user_ip() {
		return udt_user_ip;
	}
	public void setUdt_user_ip(String udt_user_ip) {
		this.udt_user_ip = udt_user_ip;
	}
	public String getUser_nm() {
		return user_nm;
	}
	public void setUser_nm(String user_nm) {
		this.user_nm = user_nm;
	}
	public String getCal_nm() {
		return cal_nm;
	}
	public void setCal_nm(String cal_nm) {
		this.cal_nm = cal_nm;
	}
	public String getJob_gb() {
		return job_gb;
	}
	public void setJob_gb(String job_gb) {
		this.job_gb = job_gb;
	}
	public String getHold_yn() {
		return hold_yn;
	}
	public void setHold_yn(String hold_yn) {
		this.hold_yn = hold_yn;
	}
	public String getDept_nm() {
		return dept_nm;
	}
	public void setDept_nm(String dept_nm) {
		this.dept_nm = dept_nm;
	}
	public String getDuty_nm() {
		return duty_nm;
	}
	public void setDuty_nm(String duty_nm) {
		this.duty_nm = duty_nm;
	}
	public String getOrder_date() {
		return order_date;
	}
	public void setOrder_date(String order_date) {
		this.order_date = order_date;
	}
	public String getOrder_user_cd() {
		return order_user_cd;
	}
	public void setOrder_user_cd(String order_user_cd) {
		this.order_user_cd = order_user_cd;
	}
	public String getOrder_user_nm() {
		return order_user_nm;
	}
	public void setOrder_user_nm(String order_user_nm) {
		this.order_user_nm = order_user_nm;
	}
	public String getOrder_dept_nm() {
		return order_dept_nm;
	}
	public void setOrder_dept_nm(String order_dept_nm) {
		this.order_dept_nm = order_dept_nm;
	}
	public String getOrder_duty_nm() {
		return order_duty_nm;
	}
	public void setOrder_duty_nm(String order_duty_nm) {
		this.order_duty_nm = order_duty_nm;
	}
	public String getIn_job_cnt() {
		return in_job_cnt;
	}
	public void setIn_job_cnt(String in_job_cnt) {
		this.in_job_cnt = in_job_cnt;
	}
	public String getLog_seq() {
		return log_seq;
	}
	public void setLog_seq(String log_seq) {
		this.log_seq = log_seq;
	}
	public String getLog_gb() {
		return log_gb;
	}
	public void setLog_gb(String log_gb) {
		this.log_gb = log_gb;
	}
	public String getIn_job_status() {
		return in_job_status;
	}
	public void setIn_job_status(String in_job_status) {
		this.in_job_status = in_job_status;
	}
	public String getLog_msg() {
		return log_msg;
	}
	public void setLog_msg(String log_msg) {
		this.log_msg = log_msg;
	}
	public String getBypass_yn() {
		return bypass_yn;
	}
	public void setBypass_yn(String bypass_yn) {
		this.bypass_yn = bypass_yn;
	}
	public String getAvg_sec() {
		return avg_sec;
	}
	public void setAvg_sec(String avg_sec) {
		this.avg_sec = avg_sec;
	}
	public String getExpect_date() {
		return expect_date;
	}
	public void setExpect_date(String expect_date) {
		this.expect_date = expect_date;
	}
	public String getCnt_total() {
		return cnt_total;
	}
	public void setCnt_total(String cnt_total) {
		this.cnt_total = cnt_total;
	}
	public String getCnt_wait() {
		return cnt_wait;
	}
	public void setCnt_wait(String cnt_wait) {
		this.cnt_wait = cnt_wait;
	}
	public String getCnt_running() {
		return cnt_running;
	}
	public void setCnt_running(String cnt_running) {
		this.cnt_running = cnt_running;
	}
	public String getCnt_error() {
		return cnt_error;
	}
	public void setCnt_error(String cnt_error) {
		this.cnt_error = cnt_error;
	}
	public String getCnt_success() {
		return cnt_success;
	}
	public void setCnt_success(String cnt_success) {
		this.cnt_success = cnt_success;
	}
	public String getReq_date() {
		return req_date;
	}
	public void setReq_date(String req_date) {
		this.req_date = req_date;
	}
	public String getErr_act() {
		return err_act;
	}
	public void setErr_act(String err_act) {
		this.err_act = err_act;
	}
	public String getForce_ok() {
		return force_ok;
	}
	public void setForce_ok(String force_ok) {
		this.force_ok = force_ok;
	}
	public String getCmd_node_user_cd() {
		return cmd_node_user_cd;
	}
	public void setCmd_node_user_cd(String cmd_node_user_cd) {
		this.cmd_node_user_cd = cmd_node_user_cd;
	}
	public String getCmd_node_user_nm() {
		return cmd_node_user_nm;
	}
	public void setCmd_node_user_nm(String cmd_node_user_nm) {
		this.cmd_node_user_nm = cmd_node_user_nm;
	}
	public String getCmd_node_dept_nm() {
		return cmd_node_dept_nm;
	}
	public void setCmd_node_dept_nm(String cmd_node_dept_nm) {
		this.cmd_node_dept_nm = cmd_node_dept_nm;
	}
	public String getCmd_node_duty_nm() {
		return cmd_node_duty_nm;
	}
	public void setCmd_node_duty_nm(String cmd_node_duty_nm) {
		this.cmd_node_duty_nm = cmd_node_duty_nm;
	}
	public String getIn_job_ids() {
		return in_job_ids;
	}
	public void setIn_job_ids(String in_job_ids) {
		this.in_job_ids = in_job_ids;
	}
	public String getCtm_err() {
		return ctm_err;
	}
	public void setCtm_err(String ctm_err) {
		this.ctm_err = ctm_err;
	}
	public String getCtm_err_yn() {
		return ctm_err_yn;
	}
	public void setCtm_err_yn(String ctm_err_yn) {
		this.ctm_err_yn = ctm_err_yn;
	}
	public String getChk_yn() {
		return chk_yn;
	}
	public void setChk_yn(String chk_yn) {
		this.chk_yn = chk_yn;
	}
	public String getChk_content() {
		return chk_content;
	}
	public void setChk_content(String chk_content) {
		this.chk_content = chk_content;
	}
	public String getSysout() {
		return sysout;
	}
	public void setSysout(String sysout) {
		this.sysout = sysout;
	}
	public String getUdt_user_nm() {
		return udt_user_nm;
	}
	public void setUdt_user_nm(String udt_user_nm) {
		this.udt_user_nm = udt_user_nm;
	}
	public String getUdt_dept_nm() {
		return udt_dept_nm;
	}
	public void setUdt_dept_nm(String udt_dept_nm) {
		this.udt_dept_nm = udt_dept_nm;
	}
	public String getUdt_duty_nm() {
		return udt_duty_nm;
	}
	public void setUdt_duty_nm(String udt_duty_nm) {
		this.udt_duty_nm = udt_duty_nm;
	}
	public String getChk_status() {
		return chk_status;
	}
	public void setChk_status(String chk_status) {
		this.chk_status = chk_status;
	}
	public String getDoc_cd() {
		return doc_cd;
	}
	public void setDoc_cd(String doc_cd) {
		this.doc_cd = doc_cd;
	}
	public String getDoc_state() {
		return doc_state;
	}
	public void setDoc_state(String doc_state) {
		this.doc_state = doc_state;
	}
	public String getHis_seq() {
		return his_seq;
	}
	public void setHis_seq(String his_seq) {
		this.his_seq = his_seq;
	}
	public String getUdt_gb() {
		return udt_gb;
	}
	public void setUdt_gb(String udt_gb) {
		this.udt_gb = udt_gb;
	}
	public String getDoc_title() {
		return doc_title;
	}
	public void setDoc_title(String doc_title) {
		this.doc_title = doc_title;
	}
	public String getCnt_approval_y() {
		return cnt_approval_y;
	}
	public void setCnt_approval_y(String cnt_approval_y) {
		this.cnt_approval_y = cnt_approval_y;
	}
	public String getCnt_approval_n() {
		return cnt_approval_n;
	}
	public void setCnt_approval_n(String cnt_approval_n) {
		this.cnt_approval_n = cnt_approval_n;
	}
	public String getIn_ret() {
		return in_ret;
	}
	public void setIn_ret(String in_ret) {
		this.in_ret = in_ret;
	}
	public String getJob_kind() {
		return job_kind;
	}
	public void setJob_kind(String job_kind) {
		this.job_kind = job_kind;
	}
	public String getSvr_grp() {
		return svr_grp;
	}
	public void setSvr_grp(String svr_grp) {
		this.svr_grp = svr_grp;
	}
	public String getCmd_node_nm() {
		return cmd_node_nm;
	}
	public void setCmd_node_nm(String cmd_node_nm) {
		this.cmd_node_nm = cmd_node_nm;
	}
	public String getStr_suc() {
		return str_suc;
	}
	public void setStr_suc(String str_suc) {
		this.str_suc = str_suc;
	}
	public String getStr_err() {
		return str_err;
	}
	public void setStr_err(String str_err) {
		this.str_err = str_err;
	}
	public String getSvr_grp_s() {
		return svr_grp_s;
	}
	public void setSvr_grp_s(String svr_grp_s) {
		this.svr_grp_s = svr_grp_s;
	}
	public String getCyclic_yn() {
		return cyclic_yn;
	}
	public void setCyclic_yn(String cyclic_yn) {
		this.cyclic_yn = cyclic_yn;
	}
	public String getCyclic_min() {
		return cyclic_min;
	}
	public void setCyclic_min(String cyclic_min) {
		this.cyclic_min = cyclic_min;
	}
	public String getCyclic_cnt() {
		return cyclic_cnt;
	}
	public void setCyclic_cnt(String cyclic_cnt) {
		this.cyclic_cnt = cyclic_cnt;
	}
	public String getCyclic_stop_ret() {
		return cyclic_stop_ret;
	}
	public void setCyclic_stop_ret(String cyclic_stop_ret) {
		this.cyclic_stop_ret = cyclic_stop_ret;
	}
	public String getCyclic_rerun_cnt() {
		return cyclic_rerun_cnt;
	}
	public void setCyclic_rerun_cnt(String cyclic_rerun_cnt) {
		this.cyclic_rerun_cnt = cyclic_rerun_cnt;
	}
	public String getIn_cmd_node() {
		return in_cmd_node;
	}
	public void setIn_cmd_node(String in_cmd_node) {
		this.in_cmd_node = in_cmd_node;
	}
	public String getIn_job_grp() {
		return in_job_grp;
	}
	public void setIn_job_grp(String in_job_grp) {
		this.in_job_grp = in_job_grp;
	}
	public String getStart_yn() {
		return start_yn;
	}
	public void setStart_yn(String start_yn) {
		this.start_yn = start_yn;
	}
	public String getSms_yn() {
		return sms_yn;
	}
	public void setSms_yn(String sms_yn) {
		this.sms_yn = sms_yn;
	}
	public String getEmail_yn() {
		return email_yn;
	}
	public void setEmail_yn(String email_yn) {
		this.email_yn = email_yn;
	}
	public String getMsg_yn() {
		return msg_yn;
	}
	public void setMsg_yn(String msg_yn) {
		this.msg_yn = msg_yn;
	}
	public String getUser_cd_1() {
		return user_cd_1;
	}
	public void setUser_cd_1(String user_cd_1) {
		this.user_cd_1 = user_cd_1;
	}
	public String getUser_nm_1() {
		return user_nm_1;
	}
	public void setUser_nm_1(String user_nm_1) {
		this.user_nm_1 = user_nm_1;
	}
	public String getDept_nm_1() {
		return dept_nm_1;
	}
	public void setDept_nm_1(String dept_nm_1) {
		this.dept_nm_1 = dept_nm_1;
	}
	public String getDuty_nm_1() {
		return duty_nm_1;
	}
	public void setDuty_nm_1(String duty_nm_1) {
		this.duty_nm_1 = duty_nm_1;
	}
	public String getSms_yn_1() {
		return sms_yn_1;
	}
	public void setSms_yn_1(String sms_yn_1) {
		this.sms_yn_1 = sms_yn_1;
	}
	public String getEmail_yn_1() {
		return email_yn_1;
	}
	public void setEmail_yn_1(String email_yn_1) {
		this.email_yn_1 = email_yn_1;
	}
	public String getMsg_yn_1() {
		return msg_yn_1;
	}
	public void setMsg_yn_1(String msg_yn_1) {
		this.msg_yn_1 = msg_yn_1;
	}
	public String getUser_cd_2() {
		return user_cd_2;
	}
	public void setUser_cd_2(String user_cd_2) {
		this.user_cd_2 = user_cd_2;
	}
	public String getUser_nm_2() {
		return user_nm_2;
	}
	public void setUser_nm_2(String user_nm_2) {
		this.user_nm_2 = user_nm_2;
	}
	public String getDept_nm_2() {
		return dept_nm_2;
	}
	public void setDept_nm_2(String dept_nm_2) {
		this.dept_nm_2 = dept_nm_2;
	}
	public String getDuty_nm_2() {
		return duty_nm_2;
	}
	public void setDuty_nm_2(String duty_nm_2) {
		this.duty_nm_2 = duty_nm_2;
	}
	public String getSms_yn_2() {
		return sms_yn_2;
	}
	public void setSms_yn_2(String sms_yn_2) {
		this.sms_yn_2 = sms_yn_2;
	}
	public String getEmail_yn_2() {
		return email_yn_2;
	}
	public void setEmail_yn_2(String email_yn_2) {
		this.email_yn_2 = email_yn_2;
	}
	public String getMsg_yn_2() {
		return msg_yn_2;
	}
	public void setMsg_yn_2(String msg_yn_2) {
		this.msg_yn_2 = msg_yn_2;
	}
	public String getUser_cd_3() {
		return user_cd_3;
	}
	public void setUser_cd_3(String user_cd_3) {
		this.user_cd_3 = user_cd_3;
	}
	public String getUser_nm_3() {
		return user_nm_3;
	}
	public void setUser_nm_3(String user_nm_3) {
		this.user_nm_3 = user_nm_3;
	}
	public String getDept_nm_3() {
		return dept_nm_3;
	}
	public void setDept_nm_3(String dept_nm_3) {
		this.dept_nm_3 = dept_nm_3;
	}
	public String getDuty_nm_3() {
		return duty_nm_3;
	}
	public void setDuty_nm_3(String duty_nm_3) {
		this.duty_nm_3 = duty_nm_3;
	}
	public String getSms_yn_3() {
		return sms_yn_3;
	}
	public void setSms_yn_3(String sms_yn_3) {
		this.sms_yn_3 = sms_yn_3;
	}
	public String getEmail_yn_3() {
		return email_yn_3;
	}
	public void setEmail_yn_3(String email_yn_3) {
		this.email_yn_3 = email_yn_3;
	}
	public String getMsg_yn_3() {
		return msg_yn_3;
	}
	public void setMsg_yn_3(String msg_yn_3) {
		this.msg_yn_3 = msg_yn_3;
	}
	public String getData_center() {
		return data_center;
	}
	public void setData_center(String data_center) {
		this.data_center = data_center;
	}
	public String getCtm_cond() {
		return ctm_cond;
	}
	public void setCtm_cond(String ctm_cond) {
		this.ctm_cond = ctm_cond;
	}
	public String getDoc_gb() {
		return doc_gb;
	}
	public void setDoc_gb(String doc_gb) {
		this.doc_gb = doc_gb;
	}
	public String getDoc_gb_nm() {
		return doc_gb_nm;
	}
	public void setDoc_gb_nm(String doc_gb_nm) {
		this.doc_gb_nm = doc_gb_nm;
	}
	public String getCri_time_h() {
		return cri_time_h;
	}
	public void setCri_time_h(String cri_time_h) {
		this.cri_time_h = cri_time_h;
	}
	public String getCri_time_m() {
		return cri_time_m;
	}
	public void setCri_time_m(String cri_time_m) {
		this.cri_time_m = cri_time_m;
	}
	public String getCri_alarm_date() {
		return cri_alarm_date;
	}
	public void setCri_alarm_date(String cri_alarm_date) {
		this.cri_alarm_date = cri_alarm_date;
	}
	public String getJob_class() {
		return job_class;
	}
	public void setJob_class(String job_class) {
		this.job_class = job_class;
	}
	public String getMax_wait() {
		return max_wait;
	}
	public void setMax_wait(String max_wait) {
		this.max_wait = max_wait;
	}
	public String getCtm_cond_nm() {
		return ctm_cond_nm;
	}
	public void setCtm_cond_nm(String ctm_cond_nm) {
		this.ctm_cond_nm = ctm_cond_nm;
	}
	public String getCtm_cond_date() {
		return ctm_cond_date;
	}
	public void setCtm_cond_date(String ctm_cond_date) {
		this.ctm_cond_date = ctm_cond_date;
	}
	public String getCtm_cond_err() {
		return ctm_cond_err;
	}
	public void setCtm_cond_err(String ctm_cond_err) {
		this.ctm_cond_err = ctm_cond_err;
	}
	public String getCmd_node_1() {
		return cmd_node_1;
	}
	public void setCmd_node_1(String cmd_node_1) {
		this.cmd_node_1 = cmd_node_1;
	}
	public String getCmd_node_2() {
		return cmd_node_2;
	}
	public void setCmd_node_2(String cmd_node_2) {
		this.cmd_node_2 = cmd_node_2;
	}
	public String getCompare_date() {
		return compare_date;
	}
	public void setCompare_date(String compare_date) {
		this.compare_date = compare_date;
	}
	public String getCompare_diff_yn() {
		return compare_diff_yn;
	}
	public void setCompare_diff_yn(String compare_diff_yn) {
		this.compare_diff_yn = compare_diff_yn;
	}
	public String getMax_time_sec() {
		return max_time_sec;
	}
	public void setMax_time_sec(String max_time_sec) {
		this.max_time_sec = max_time_sec;
	}
	public String getMax_alarm_date() {
		return max_alarm_date;
	}
	public void setMax_alarm_date(String max_alarm_date) {
		this.max_alarm_date = max_alarm_date;
	}
	public String getJob_work() {
		return job_work;
	}
	public void setJob_work(String job_work) {
		this.job_work = job_work;
	}
	public String getJob_work_nm() {
		return job_work_nm;
	}
	public void setJob_work_nm(String job_work_nm) {
		this.job_work_nm = job_work_nm;
	}
	public String getPlan() {
		return plan;
	}
	public void setPlan(String plan) {
		this.plan = plan;
	}
	public String getPlan_nm() {
		return plan_nm;
	}
	public void setPlan_nm(String plan_nm) {
		this.plan_nm = plan_nm;
	}
	public String getJob_work_user_cd() {
		return job_work_user_cd;
	}
	public void setJob_work_user_cd(String job_work_user_cd) {
		this.job_work_user_cd = job_work_user_cd;
	}
	public String getJob_work_user_nm() {
		return job_work_user_nm;
	}
	public void setJob_work_user_nm(String job_work_user_nm) {
		this.job_work_user_nm = job_work_user_nm;
	}
	public String getJob_work_dept_nm() {
		return job_work_dept_nm;
	}
	public void setJob_work_dept_nm(String job_work_dept_nm) {
		this.job_work_dept_nm = job_work_dept_nm;
	}
	public String getJob_work_duty_nm() {
		return job_work_duty_nm;
	}
	public void setJob_work_duty_nm(String job_work_duty_nm) {
		this.job_work_duty_nm = job_work_duty_nm;
	}
	public String getCmd_node_r() {
		return cmd_node_r;
	}
	public void setCmd_node_r(String cmd_node_r) {
		this.cmd_node_r = cmd_node_r;
	}
	public String getOr_grp() {
		return or_grp;
	}
	public void setOr_grp(String or_grp) {
		this.or_grp = or_grp;
	}
	public String getCnt_svr() {
		return cnt_svr;
	}
	public void setCnt_svr(String cnt_svr) {
		this.cnt_svr = cnt_svr;
	}
	public String getRto_time_h() {
		return rto_time_h;
	}
	public void setRto_time_h(String rto_time_h) {
		this.rto_time_h = rto_time_h;
	}
	public String getRto_time_m() {
		return rto_time_m;
	}
	public void setRto_time_m(String rto_time_m) {
		this.rto_time_m = rto_time_m;
	}
	public String getCrs_time_h() {
		return crs_time_h;
	}
	public void setCrs_time_h(String crs_time_h) {
		this.crs_time_h = crs_time_h;
	}
	public String getCrs_time_m() {
		return crs_time_m;
	}
	public void setCrs_time_m(String crs_time_m) {
		this.crs_time_m = crs_time_m;
	}
	public String getJob_work_user_cd_1() {
		return job_work_user_cd_1;
	}
	public void setJob_work_user_cd_1(String job_work_user_cd_1) {
		this.job_work_user_cd_1 = job_work_user_cd_1;
	}
	public String getJob_work_user_cd_2() {
		return job_work_user_cd_2;
	}
	public void setJob_work_user_cd_2(String job_work_user_cd_2) {
		this.job_work_user_cd_2 = job_work_user_cd_2;
	}
	public String getJob_work_user_cd_3() {
		return job_work_user_cd_3;
	}
	public void setJob_work_user_cd_3(String job_work_user_cd_3) {
		this.job_work_user_cd_3 = job_work_user_cd_3;
	}
	public String getCyclic_start_gb() {
		return cyclic_start_gb;
	}
	public void setCyclic_start_gb(String cyclic_start_gb) {
		this.cyclic_start_gb = cyclic_start_gb;
	}
	public String getJob_memo() {
		return job_memo;
	}
	public void setJob_memo(String job_memo) {
		this.job_memo = job_memo;
	}
	public String getAg_wait() {
		return ag_wait;
	}
	public void setAg_wait(String ag_wait) {
		this.ag_wait = ag_wait;
	}
	public String getCrs_alarm_date() {
		return crs_alarm_date;
	}
	public void setCrs_alarm_date(String crs_alarm_date) {
		this.crs_alarm_date = crs_alarm_date;
	}
	public String getConfirm_key() {
		return confirm_key;
	}
	public void setConfirm_key(String confirm_key) {
		this.confirm_key = confirm_key;
	}
	public String getSh_content_org() {
		return sh_content_org;
	}
	public void setSh_content_org(String sh_content_org) {
		this.sh_content_org = sh_content_org;
	}
	public String getSh_content_new() {
		return sh_content_new;
	}
	public void setSh_content_new(String sh_content_new) {
		this.sh_content_new = sh_content_new;
	}
	public String getStr_input() {
		return str_input;
	}
	public void setStr_input(String str_input) {
		this.str_input = str_input;
	}
	public String getJob_id_seq() {
		return job_id_seq;
	}
	public void setJob_id_seq(String job_id_seq) {
		this.job_id_seq = job_id_seq;
	}
	public String getOrder_ymd_diff() {
		return order_ymd_diff;
	}
	public void setOrder_ymd_diff(String order_ymd_diff) {
		this.order_ymd_diff = order_ymd_diff;
	}
	public String getRun_cnt_diff() {
		return run_cnt_diff;
	}
	public void setRun_cnt_diff(String run_cnt_diff) {
		this.run_cnt_diff = run_cnt_diff;
	}
	public String getOrder_ymd_r() {
		return order_ymd_r;
	}
	public void setOrder_ymd_r(String order_ymd_r) {
		this.order_ymd_r = order_ymd_r;
	}
	public String getSched_time_to_h() {
		return sched_time_to_h;
	}
	public void setSched_time_to_h(String sched_time_to_h) {
		this.sched_time_to_h = sched_time_to_h;
	}
	public String getSched_time_to_m() {
		return sched_time_to_m;
	}
	public void setSched_time_to_m(String sched_time_to_m) {
		this.sched_time_to_m = sched_time_to_m;
	}
	public String getErr_gb() {
		return err_gb;
	}
	public void setErr_gb(String err_gb) {
		this.err_gb = err_gb;
	}
	public String getErr_cd() {
		return err_cd;
	}
	public void setErr_cd(String err_cd) {
		this.err_cd = err_cd;
	}
	public String getErr_nm() {
		return err_nm;
	}
	public void setErr_nm(String err_nm) {
		this.err_nm = err_nm;
	}
	public String getErr_content() {
		return err_content;
	}
	public void setErr_content(String err_content) {
		this.err_content = err_content;
	}
	public String getErr_pgm() {
		return err_pgm;
	}
	public void setErr_pgm(String err_pgm) {
		this.err_pgm = err_pgm;
	}
	public String getErr_ymd() {
		return err_ymd;
	}
	public void setErr_ymd(String err_ymd) {
		this.err_ymd = err_ymd;
	}
	public String getErr_time_h() {
		return err_time_h;
	}
	public void setErr_time_h(String err_time_h) {
		this.err_time_h = err_time_h;
	}
	public String getErr_time_m() {
		return err_time_m;
	}
	public void setErr_time_m(String err_time_m) {
		this.err_time_m = err_time_m;
	}
	public String getErr_new_yn() {
		return err_new_yn;
	}
	public void setErr_new_yn(String err_new_yn) {
		this.err_new_yn = err_new_yn;
	}
	public String getErr_user_cd() {
		return err_user_cd;
	}
	public void setErr_user_cd(String err_user_cd) {
		this.err_user_cd = err_user_cd;
	}
	public String getErr_user_nm() {
		return err_user_nm;
	}
	public void setErr_user_nm(String err_user_nm) {
		this.err_user_nm = err_user_nm;
	}
	public String getErr_dept_nm() {
		return err_dept_nm;
	}
	public void setErr_dept_nm(String err_dept_nm) {
		this.err_dept_nm = err_dept_nm;
	}
	public String getErr_duty_nm() {
		return err_duty_nm;
	}
	public void setErr_duty_nm(String err_duty_nm) {
		this.err_duty_nm = err_duty_nm;
	}
	public String getOut_job_cnt() {
		return out_job_cnt;
	}
	public void setOut_job_cnt(String out_job_cnt) {
		this.out_job_cnt = out_job_cnt;
	}
	public String getRemain_max_wait() {
		return remain_max_wait;
	}
	public void setRemain_max_wait(String remain_max_wait) {
		this.remain_max_wait = remain_max_wait;
	}
	public String getCnt_ok() {
		return cnt_ok;
	}
	public void setCnt_ok(String cnt_ok) {
		this.cnt_ok = cnt_ok;
	}
	public String getCnt_caution() {
		return cnt_caution;
	}
	public void setCnt_caution(String cnt_caution) {
		this.cnt_caution = cnt_caution;
	}
	public String getCnt_nok() {
		return cnt_nok;
	}
	public void setCnt_nok(String cnt_nok) {
		this.cnt_nok = cnt_nok;
	}
	public String getCnt_chk_error() {
		return cnt_chk_error;
	}
	public void setCnt_chk_error(String cnt_chk_error) {
		this.cnt_chk_error = cnt_chk_error;
	}
	public String getCnt_danger() {
		return cnt_danger;
	}
	public void setCnt_danger(String cnt_danger) {
		this.cnt_danger = cnt_danger;
	}
	public String getSystem_gb() {
		return system_gb;
	}
	public void setSystem_gb(String system_gb) {
		this.system_gb = system_gb;
	}
	public String getCategory() {
		return category;
	}
	public void setCategory(String category) {
		this.category = category;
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
	public String getAgent_name() {
		return agent_name;
	}
	public void setAgent_name(String agent_name) {
		this.agent_name = agent_name;
	}
	public String getOwner() {
		return owner;
	}
	public void setOwner(String owner) {
		this.owner = owner;
	}
	public String getGroup_user_cd() {
		return group_user_cd;
	}
	public void setGroup_user_cd(String group_user_cd) {
		this.group_user_cd = group_user_cd;
	}
	public String getBusiness_group_cd() {
		return business_group_cd;
	}
	public void setBusiness_group_cd(String business_group_cd) {
		this.business_group_cd = business_group_cd;
	}
	public String getBusiness_dept_cd() {
		return business_dept_cd;
	}
	public void setBusiness_dept_cd(String business_dept_cd) {
		this.business_dept_cd = business_dept_cd;
	}
	public String getUdt_job_id() {
		return udt_job_id;
	}
	public void setUdt_job_id(String udt_job_id) {
		this.udt_job_id = udt_job_id;
	}
	public String getWait_cnt() {
		return wait_cnt;
	}
	public void setWait_cnt(String wait_cnt) {
		this.wait_cnt = wait_cnt;
	}
	public String getRunning_cnt() {
		return running_cnt;
	}
	public void setRunning_cnt(String running_cnt) {
		this.running_cnt = running_cnt;
	}
	public String getError_cnt() {
		return error_cnt;
	}
	public void setError_cnt(String error_cnt) {
		this.error_cnt = error_cnt;
	}
	public String getSuccess_cnt() {
		return success_cnt;
	}
	public void setSuccess_cnt(String success_cnt) {
		this.success_cnt = success_cnt;
	}
	public String getUser_group_cd() {
		return user_group_cd;
	}
	public void setUser_group_cd(String user_group_cd) {
		this.user_group_cd = user_group_cd;
	}
	public String getSvr_grp_nm() {
		return svr_grp_nm;
	}
	public void setSvr_grp_nm(String svr_grp_nm) {
		this.svr_grp_nm = svr_grp_nm;
	}
	public String getCnt_01() {
		return cnt_01;
	}
	public void setCnt_01(String cnt_01) {
		this.cnt_01 = cnt_01;
	}
	public String getCnt_02() {
		return cnt_02;
	}
	public void setCnt_02(String cnt_02) {
		this.cnt_02 = cnt_02;
	}
	public String getCnt_03() {
		return cnt_03;
	}
	public void setCnt_03(String cnt_03) {
		this.cnt_03 = cnt_03;
	}
	public String getCnt_11() {
		return cnt_11;
	}
	public void setCnt_11(String cnt_11) {
		this.cnt_11 = cnt_11;
	}
	public String getCnt_51() {
		return cnt_51;
	}
	public void setCnt_51(String cnt_51) {
		this.cnt_51 = cnt_51;
	}
	public String getMonth() {
		return month;
	}
	public void setMonth(String month) {
		this.month = month;
	}
	public String getCnt_31() {
		return cnt_31;
	}
	public void setCnt_31(String cnt_31) {
		this.cnt_31 = cnt_31;
	}
	public String getError_sms_yn() {
		return error_sms_yn;
	}
	public void setError_sms_yn(String error_sms_yn) {
		this.error_sms_yn = error_sms_yn;
	}
	public String getUse_yn() {
		return use_yn;
	}
	public void setUse_yn(String use_yn) {
		this.use_yn = use_yn;
	}
	public String getMenu_m_nm() {
		return menu_m_nm;
	}
	public void setMenu_m_nm(String menu_m_nm) {
		this.menu_m_nm = menu_m_nm;
	}
	public String getUdt_doc_cd() {
		return udt_doc_cd;
	}
	public void setUdt_doc_cd(String udt_doc_cd) {
		this.udt_doc_cd = udt_doc_cd;
	}
}
