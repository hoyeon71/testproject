package com.ghayoun.ctm.bean;

import java.io.Serializable;
import java.util.*;

import com.ghayoun.common.util.CommonUtil;

public class CtmJobBean implements Serializable {
	
	private int row_num 		= 0;
	
	private String key_info  		= "";
	private String key_id  		= "";
	private String act_yn  		= "";
	
	private String in_key_info  		= "";
	private String in_key_id  		= "";
	private String in_opt  		= "";
	private String in_order  		= "";
	private String in_ret  		= "";
	
	private String cond_name  		= "";
	
	private String sysout_yn  		= "";
	private String sysout  		= "";
	
	private String ctm_table_id  		= "";
	private String ctm_job_id  		= "";
	
	private String data_center  		= "";
	private String job_name  		= "";
	private String ver_seq	 		= "";
	
	private String job_id  		= "";
	private String job_nm  		= "";
	private String job_gb  		= "";
	
	private String order_ymd  		= "";
	private String order_id  		= "";
	private String run_cnt  		= "";
	private String cpu_id  		= "";
	
	private String job_status  		= "";
	private String state  		= "";
	private String status  		= "";
	private String start_time  		= "";
	private String end_time  		= "";
	private String order_time  		= "";
	private String hold_flag  		= "";
	
	private String alarm_date  		= "";
	private String order_id_seq  		= "";
	private String log_seq  		= "";
	private String log_gb  		= "";
	private String log_msg  		= "";
	
	private String err_act  		= "";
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
	
	private String job_desc  		= "";
	private String err_desc  		= ""; 
	private String job_memo  		= "";
	
	private String job_class  		= "";
	
	private String crs_time_h 		= "";
	private String crs_time_m 		= "";
	private String cri_time_h 		= "";
	private String cri_time_m 		= "";
	private String max_time_min 		= "";
	
	private String job_work_user_cd 		= "";
	private String job_work_user_cd_1 		= "";
	private String job_work_user_cd_2 		= "";
	private String job_work_user_cd_3 		= "";
	
	private String user_cd  		= "";
	private String user_nm 		= "";
	private String dept_nm 		= "";
	private String duty_nm 		= "";
	private String sms_yn  		= ""; 
	private String email_yn  		= ""; 
	private String msg_yn  		= ""; 
	
	private String user_cd_1  		= "";
	private String user_nm_1 		= "";
	private String dept_nm_1 		= "";
	private String duty_nm_1 		= "";
	private String sms_yn_1  		= ""; 
	private String email_yn_1  		= ""; 
	private String msg_yn_1  		= ""; 
	
	private String user_cd_2  		= "";
	private String user_nm_2 		= "";
	private String dept_nm_2 		= "";
	private String duty_nm_2 		= "";
	private String sms_yn_2  		= ""; 
	private String email_yn_2  		= ""; 
	private String msg_yn_2  		= ""; 
	
	private String user_cd_3  		= "";
	private String user_nm_3 		= "";
	private String dept_nm_3 		= "";
	private String duty_nm_3 		= "";
	private String sms_yn_3  		= ""; 
	private String email_yn_3  		= ""; 
	private String msg_yn_3  		= ""; 
	
	private String order_date       = "";
	private String avg_sec 		= "";
	
	private String sched_table  		= "";
	private String appl_name  		= "";
	private String group_name  		= "";
	private String description  		= "";
	
	private String active_from  		= "";
	private String active_till  		= "";
	
	private String appl_type  		= "";
	private String appl_form  		= "";
	private String task_type  		= "";
	private String memname  		= "";
	private String mem_lib  		= "";
	private String cmd_line  		= "";
	private String author  		= "";
	private String owner  		= "";
	private String priority  		= "";
	private String critical  		= ""; 
	private String confirm_flag  		= ""; 
	private String cyclic  		= ""; 
	private String cyclic_type  		= "";
	private String cyclic_ind  		= "";
	private String cyclic_tolerance  		= "";
	private String cyclic_interval  		= "";
	private String cyclic_interval_sequence  		= "";
	private String cyclic_specific_times  		= "";
	private String cyclic_max_rerun  		= ""; 
	private String node_id  		= "";
	private String days_and_or  		= "";
	private String days_cal  		= "";
	private String weeks_cal  		= "";
	private String day_str  		= "";
	private String w_day_str  		= "";
	private String dates_str  		= "";
	private String max_wait  		= ""; 
	private String from_time  		= "";
	private String from_time_h  		= "";
	private String from_time_m  		= "";
	private String to_time  		= "";
	private String to_time_h  		= "";
	private String to_time_m  		= "";
	private String month_1  		= ""; 
	private String month_2  		= ""; 
	private String month_3  		= ""; 
	private String month_4  		= ""; 
	private String month_5  		= ""; 
	private String month_6  		= ""; 
	private String month_7  		= ""; 
	private String month_8  		= ""; 
	private String month_9  		= ""; 
	private String month_10  		= ""; 
	private String month_11  		= ""; 
	private String month_12  		= ""; 
	
	private String in_job_cnt  		= ""; 
	private String out_job_cnt  		= ""; 
	
	private String doc_cd  		= "";
	private String doc_gb  		= "";
	private String doc_state  		= "";
	
	private String act_flag  		= "";
	
	private String report_date  		= "";
	private String doc_user_cd  		= "";
	private String doc_user_nm  		= "";
	private String doc_dept_nm  		= "";
	private String doc_duty_nm  		= "";
	
	private String apply_date  		= "";
	private String apply_err_yn  		= "";
	private String apply_reason  		= "";
	private String apply_err  		= "";
	private String apply_xml  		= "";
	
	private String ins_date  		= "";
	private String ins_user_cd  		= "";
	private String ins_user_ip  		= "";
	private String udt_date  		= "";
	private String udt_user_cd  		= "";
	private String udt_user_ip  		= "";
	
	public int getRow_num() {
		return row_num;
	}
	public void setRow_num(int row_num) {
		this.row_num = row_num;
	}
	public String getData_center() {
		return data_center;
	}
	public void setData_center(String data_center) {
		this.data_center = data_center;
	}
	public String getJob_name() {
		return job_name;
	}
	public void setJob_name(String job_name) {
		this.job_name = job_name;
	}
	public String getVer_seq() {
		return ver_seq;
	}
	public void setVer_seq(String ver_seq) {
		this.ver_seq = ver_seq;
	}
	public String getOrder_id() {
		return order_id;
	}
	public void setOrder_id(String order_id) {
		this.order_id = order_id;
	}
	public String getRun_cnt() {
		return run_cnt;
	}
	public void setRun_cnt(String run_cnt) {
		this.run_cnt = run_cnt;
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
	public String getJob_memo() {
		return job_memo;
	}
	public void setJob_memo(String job_memo) {
		this.job_memo = job_memo;
	}
	public String getJob_class() {
		return job_class;
	}
	public void setJob_class(String job_class) {
		this.job_class = job_class;
	}
	public String getUser_cd() {
		return user_cd;
	}
	public void setUser_cd(String user_cd) {
		this.user_cd = user_cd;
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
	public String getDoc_cd() {
		return doc_cd;
	}
	public void setDoc_cd(String doc_cd) {
		this.doc_cd = doc_cd;
	}
	public String getApply_date() {
		return apply_date;
	}
	public void setApply_date(String apply_date) {
		this.apply_date = apply_date;
	}
	public String getApply_err() {
		return apply_err;
	}
	public void setApply_err(String apply_err) {
		this.apply_err = apply_err;
	}
	public String getApply_xml() {
		return apply_xml;
	}
	public void setApply_xml(String apply_xml) {
		this.apply_xml = apply_xml;
	}
	public String getSched_table() {
		return sched_table;
	}
	public void setSched_table(String sched_table) {
		this.sched_table = sched_table;
	}
	public String getAppl_name() {
		return appl_name;
	}
	public void setAppl_name(String appl_name) {
		this.appl_name = appl_name;
	}
	public String getGroup_name() {
		return group_name;
	}
	public void setGroup_name(String group_name) {
		this.group_name = group_name;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public String getActive_from() {
		return active_from;
	}
	public void setActive_from(String active_from) {
		this.active_from = active_from;
	}
	public String getActive_till() {
		return active_till;
	}
	public void setActive_till(String active_till) {
		this.active_till = active_till;
	}
	public String getTask_type() {
		return task_type;
	}
	public void setTask_type(String task_type) {
		this.task_type = task_type;
	}
	public String getMemname() {
		return memname;
	}
	public void setMemname(String memname) {
		this.memname = memname;
	}
	public String getMem_lib() {
		return mem_lib;
	}
	public void setMem_lib(String mem_lib) {
		this.mem_lib = mem_lib;
	}
	public String getCmd_line() {
		return cmd_line;
	}
	public void setCmd_line(String cmd_line) {
		this.cmd_line = cmd_line;
	}
	public String getAuthor() {
		return author;
	}
	public void setAuthor(String author) {
		this.author = author;
	}
	public String getOwner() {
		return owner;
	}
	public void setOwner(String owner) {
		this.owner = owner;
	}
	public String getPriority() {
		return priority;
	}
	public void setPriority(String priority) {
		this.priority = priority;
	}
	public String getCritical() {
		return critical;
	}
	public void setCritical(String critical) {
		this.critical = critical;
	}
	public String getConfirm_flag() {
		return confirm_flag;
	}
	public void setConfirm_flag(String confirm_flag) {
		this.confirm_flag = confirm_flag;
	}
	public String getCyclic() {
		return cyclic;
	}
	public void setCyclic(String cyclic) {
		this.cyclic = cyclic;
	}
	public String getCyclic_type() {
		return cyclic_type;
	}
	public void setCyclic_type(String cyclic_type) {
		this.cyclic_type = cyclic_type;
	}
	public String getCyclic_ind() {
		return cyclic_ind;
	}
	public void setCyclic_ind(String cyclic_ind) {
		this.cyclic_ind = cyclic_ind;
	}
	public String getCyclic_tolerance() {
		return cyclic_tolerance;
	}
	public void setCyclic_tolerance(String cyclic_tolerance) {
		this.cyclic_tolerance = cyclic_tolerance;
	}
	public String getCyclic_interval() {
		return cyclic_interval;
	}
	public void setCyclic_interval(String cyclic_interval) {
		this.cyclic_interval = cyclic_interval;
	}
	public String getCyclic_interval_sequence() {
		return cyclic_interval_sequence;
	}
	public void setCyclic_interval_sequence(String cyclic_interval_sequence) {
		this.cyclic_interval_sequence = cyclic_interval_sequence;
	}
	public String getCyclic_specific_times() {
		return cyclic_specific_times;
	}
	public void setCyclic_specific_times(String cyclic_specific_times) {
		this.cyclic_specific_times = cyclic_specific_times;
	}
	public String getCyclic_max_rerun() {
		return cyclic_max_rerun;
	}
	public void setCyclic_max_rerun(String cyclic_max_rerun) {
		this.cyclic_max_rerun = cyclic_max_rerun;
	}
	public String getNode_id() {
		return node_id;
	}
	public void setNode_id(String node_id) {
		this.node_id = node_id;
	}
	public String getDays_and_or() {
		return days_and_or;
	}
	public void setDays_and_or(String days_and_or) {
		this.days_and_or = days_and_or;
	}
	public String getDays_cal() {
		return days_cal;
	}
	public void setDays_cal(String days_cal) {
		this.days_cal = days_cal;
	}
	public String getWeeks_cal() {
		return weeks_cal;
	}
	public void setWeeks_cal(String weeks_cal) {
		this.weeks_cal = weeks_cal;
	}
	public String getDay_str() {
		return day_str;
	}
	public void setDay_str(String day_str) {
		this.day_str = day_str;
	}
	public String getW_day_str() {
		return w_day_str;
	}
	public void setW_day_str(String w_day_str) {
		this.w_day_str = w_day_str;
	}
	public String getMax_wait() {
		return max_wait;
	}
	public void setMax_wait(String max_wait) {
		this.max_wait = max_wait;
	}
	public String getFrom_time() {
		return from_time;
	}
	public void setFrom_time(String from_time) {
		this.from_time = from_time;
	}
	public String getTo_time() {
		return to_time;
	}
	public void setTo_time(String to_time) {
		this.to_time = to_time;
	}
	public String getMonth_1() {
		return month_1;
	}
	public void setMonth_1(String month_1) {
		this.month_1 = month_1;
	}
	public String getMonth_2() {
		return month_2;
	}
	public void setMonth_2(String month_2) {
		this.month_2 = month_2;
	}
	public String getMonth_3() {
		return month_3;
	}
	public void setMonth_3(String month_3) {
		this.month_3 = month_3;
	}
	public String getMonth_4() {
		return month_4;
	}
	public void setMonth_4(String month_4) {
		this.month_4 = month_4;
	}
	public String getMonth_5() {
		return month_5;
	}
	public void setMonth_5(String month_5) {
		this.month_5 = month_5;
	}
	public String getMonth_6() {
		return month_6;
	}
	public void setMonth_6(String month_6) {
		this.month_6 = month_6;
	}
	public String getMonth_7() {
		return month_7;
	}
	public void setMonth_7(String month_7) {
		this.month_7 = month_7;
	}
	public String getMonth_8() {
		return month_8;
	}
	public void setMonth_8(String month_8) {
		this.month_8 = month_8;
	}
	public String getMonth_9() {
		return month_9;
	}
	public void setMonth_9(String month_9) {
		this.month_9 = month_9;
	}
	public String getMonth_10() {
		return month_10;
	}
	public void setMonth_10(String month_10) {
		this.month_10 = month_10;
	}
	public String getMonth_11() {
		return month_11;
	}
	public void setMonth_11(String month_11) {
		this.month_11 = month_11;
	}
	public String getMonth_12() {
		return month_12;
	}
	public void setMonth_12(String month_12) {
		this.month_12 = month_12;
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
	public String getOrder_ymd() {
		return order_ymd;
	}
	public void setOrder_ymd(String order_ymd) {
		this.order_ymd = order_ymd;
	}
	public String getDates_str() {
		return dates_str;
	}
	public void setDates_str(String dates_str) {
		this.dates_str = dates_str;
	}
	public String getJob_work_user_cd() {
		return job_work_user_cd;
	}
	public void setJob_work_user_cd(String job_work_user_cd) {
		this.job_work_user_cd = job_work_user_cd;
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
	public String getMax_time_min() {
		return max_time_min;
	}
	public void setMax_time_min(String max_time_min) {
		this.max_time_min = max_time_min;
	}
	public String getUser_nm() {
		return user_nm;
	}
	public void setUser_nm(String user_nm) {
		this.user_nm = user_nm;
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
	public String getOrder_date() {
		return order_date;
	}
	public void setOrder_date(String order_date) {
		this.order_date = order_date;
	}
	public String getAvg_sec() {
		return avg_sec;
	}
	public void setAvg_sec(String avg_sec) {
		this.avg_sec = avg_sec;
	}
	public String getIn_job_cnt() {
		return in_job_cnt;
	}
	public void setIn_job_cnt(String in_job_cnt) {
		this.in_job_cnt = in_job_cnt;
	}
	public String getKey_info() {
		return key_info;
	}
	public void setKey_info(String key_info) {
		this.key_info = key_info;
	}
	public String getKey_id() {
		return key_id;
	}
	public void setKey_id(String key_id) {
		this.key_id = key_id;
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
	public String getIn_key_id() {
		return in_key_id;
	}
	public void setIn_key_id(String in_key_id) {
		this.in_key_id = in_key_id;
	}
	public String getIn_ret() {
		return in_ret;
	}
	public void setIn_ret(String in_ret) {
		this.in_ret = in_ret;
	}
	public String getIn_key_info() {
		return in_key_info;
	}
	public void setIn_key_info(String in_key_info) {
		this.in_key_info = in_key_info;
	}
	public String getDoc_gb() {
		return doc_gb;
	}
	public void setDoc_gb(String doc_gb) {
		this.doc_gb = doc_gb;
	}
	public String getDoc_state() {
		return doc_state;
	}
	public void setDoc_state(String doc_state) {
		this.doc_state = doc_state;
	}
	public String getApply_err_yn() {
		return apply_err_yn;
	}
	public void setApply_err_yn(String apply_err_yn) {
		this.apply_err_yn = apply_err_yn;
	}
	public String getApply_reason() {
		return apply_reason;
	}
	public void setApply_reason(String apply_reason) {
		this.apply_reason = apply_reason;
	}
	public String getCond_name() {
		return cond_name;
	}
	public void setCond_name(String cond_name) {
		this.cond_name = cond_name;
	}
	public String getReport_date() {
		return report_date;
	}
	public void setReport_date(String report_date) {
		this.report_date = report_date;
	}
	public String getDoc_user_cd() {
		return doc_user_cd;
	}
	public void setDoc_user_cd(String doc_user_cd) {
		this.doc_user_cd = doc_user_cd;
	}
	public String getDoc_user_nm() {
		return doc_user_nm;
	}
	public void setDoc_user_nm(String doc_user_nm) {
		this.doc_user_nm = doc_user_nm;
	}
	public String getDoc_dept_nm() {
		return doc_dept_nm;
	}
	public void setDoc_dept_nm(String doc_dept_nm) {
		this.doc_dept_nm = doc_dept_nm;
	}
	public String getDoc_duty_nm() {
		return doc_duty_nm;
	}
	public void setDoc_duty_nm(String doc_duty_nm) {
		this.doc_duty_nm = doc_duty_nm;
	}
	public String getState() {
		return state;
	}
	public void setState(String state) {
		this.state = state;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public String getStart_time() {
		return start_time;
	}
	public void setStart_time(String start_time) {
		this.start_time = start_time;
	}
	public String getEnd_time() {
		return end_time;
	}
	public void setEnd_time(String end_time) {
		this.end_time = end_time;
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
	public String getLog_msg() {
		return log_msg;
	}
	public void setLog_msg(String log_msg) {
		this.log_msg = log_msg;
	}
	public String getErr_act() {
		return err_act;
	}
	public void setErr_act(String err_act) {
		this.err_act = err_act;
	}
	public String getJob_status() {
		return job_status;
	}
	public void setJob_status(String job_status) {
		this.job_status = job_status;
	}
	public String getFrom_time_h() {
		return from_time_h;
	}
	public void setFrom_time_h(String from_time_h) {
		this.from_time_h = from_time_h;
	}
	public String getFrom_time_m() {
		return from_time_m;
	}
	public void setFrom_time_m(String from_time_m) {
		this.from_time_m = from_time_m;
	}
	public String getTo_time_h() {
		return to_time_h;
	}
	public void setTo_time_h(String to_time_h) {
		this.to_time_h = to_time_h;
	}
	public String getTo_time_m() {
		return to_time_m;
	}
	public void setTo_time_m(String to_time_m) {
		this.to_time_m = to_time_m;
	}
	public String getCtm_table_id() {
		return ctm_table_id;
	}
	public void setCtm_table_id(String ctm_table_id) {
		this.ctm_table_id = ctm_table_id;
	}
	public String getCtm_job_id() {
		return ctm_job_id;
	}
	public void setCtm_job_id(String ctm_job_id) {
		this.ctm_job_id = ctm_job_id;
	}
	public String getJob_id() {
		return job_id;
	}
	public void setJob_id(String job_id) {
		this.job_id = job_id;
	}
	public String getJob_nm() {
		return job_nm;
	}
	public void setJob_nm(String job_nm) {
		this.job_nm = job_nm;
	}
	public String getJob_gb() {
		return job_gb;
	}
	public void setJob_gb(String job_gb) {
		this.job_gb = job_gb;
	}
	public String getOrder_time() {
		return order_time;
	}
	public void setOrder_time(String order_time) {
		this.order_time = order_time;
	}
	public String getHold_flag() {
		return hold_flag;
	}
	public void setHold_flag(String hold_flag) {
		this.hold_flag = hold_flag;
	}
	public String getAct_yn() {
		return act_yn;
	}
	public void setAct_yn(String act_yn) {
		this.act_yn = act_yn;
	}
	public String getAlarm_date() {
		return alarm_date;
	}
	public void setAlarm_date(String alarm_date) {
		this.alarm_date = alarm_date;
	}
	public String getOrder_id_seq() {
		return order_id_seq;
	}
	public void setOrder_id_seq(String order_id_seq) {
		this.order_id_seq = order_id_seq;
	}
	public String getCpu_id() {
		return cpu_id;
	}
	public void setCpu_id(String cpu_id) {
		this.cpu_id = cpu_id;
	}
	public String getSysout() {
		return sysout;
	}
	public void setSysout(String sysout) {
		this.sysout = sysout;
	}
	public String getSysout_yn() {
		return sysout_yn;
	}
	public void setSysout_yn(String sysout_yn) {
		this.sysout_yn = sysout_yn;
	}
	public String getAppl_type() {
		return appl_type;
	}
	public void setAppl_type(String appl_type) {
		this.appl_type = appl_type;
	}
	public String getAppl_form() {
		return appl_form;
	}
	public void setAppl_form(String appl_form) {
		this.appl_form = appl_form;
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
	public String getErr_gb() {
		return err_gb;
	}
	public void setErr_gb(String err_gb) {
		this.err_gb = err_gb;
	}
	public String getOut_job_cnt() {
		return out_job_cnt;
	}
	public void setOut_job_cnt(String out_job_cnt) {
		this.out_job_cnt = out_job_cnt;
	}
	public String getAct_flag() {
		return act_flag;
	}
	public void setAct_flag(String act_flag) {
		this.act_flag = act_flag;
	}
	
}
