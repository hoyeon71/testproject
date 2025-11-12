package com.ghayoun.works.domain;

import java.io.Serializable;

public class ProcessBean implements Serializable {

	/**
	 * 
	 */
	private static final long serialVersionUID = -1760340759432812765L;
	private String cmd_node;
	private String ps_grp;
    private String ps_chk_cd;
    private String ps_chk_nm;
    private String ps_chk_gb;
    private String ps_chk_str;
    private String ps_chk_url;
    private String ps_chk_query;
    private Integer ps_timeout;
    private Integer ps_min_cnt;
    private Integer ps_max_cnt;
    private String ps_chk_user;
    private Integer ps_cnt;
    private String ps_date;
    private String check_status;
    private Integer ps_seq;
    private String ps_ret;
    private String ps_user;
    private String ins_date;
    private String ins_user_cd;
    private String ins_user_ip;
    private String udt_date;
    private String udt_user_cd;
    private String udt_user_ip;
    private Integer ps_chk_time;
    private String ps_except_str;
    private String ps_chk_db_gb;
    private String ps_chk_pwd;
    private String event_level;
    private String week_1;
    private String week_2;
    private String week_3;
    private String week_4;
    private String week_5;
    private String week_6;
    private String week_7;
    private String use_yn;
    
    private String sys_grp;
    private String work_grp;
    private String dupl_count;
    private String start_date;
    private String end_date;
    private String msg;
    
	public String getSys_grp() {
		return sys_grp;
	}
	public void setSys_grp(String sys_grp) {
		this.sys_grp = sys_grp;
	}
	public String getWork_grp() {
		return work_grp;
	}
	public void setWork_grp(String work_grp) {
		this.work_grp = work_grp;
	}
	public String getDupl_count() {
		return dupl_count;
	}
	public void setDupl_count(String dupl_count) {
		this.dupl_count = dupl_count;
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
	public String getMsg() {
		return msg;
	}
	public void setMsg(String msg) {
		this.msg = msg;
	}
	public String getPs_grp() {
		return ps_grp;
	}
	public void setPs_grp(String ps_grp) {
		this.ps_grp = ps_grp;
	}
	public String getPs_chk_url() {
		return ps_chk_url;
	}
	public void setPs_chk_url(String ps_chk_url) {
		this.ps_chk_url = ps_chk_url;
	}
	public String getPs_chk_query() {
		return ps_chk_query;
	}
	public void setPs_chk_query(String ps_chk_query) {
		this.ps_chk_query = ps_chk_query;
	}
	public String getUse_yn() {
		return use_yn;
	}
	public void setUse_yn(String use_yn) {
		this.use_yn = use_yn;
	}
	public Integer getPs_timeout() {
		return ps_timeout;
	}
	public void setPs_timeout(Integer ps_timeout) {
		this.ps_timeout = ps_timeout;
	}
	public Integer getPs_min_cnt() {
		return ps_min_cnt;
	}
	public void setPs_min_cnt(Integer ps_min_cnt) {
		this.ps_min_cnt = ps_min_cnt;
	}
	public Integer getPs_max_cnt() {
		return ps_max_cnt;
	}
	public void setPs_max_cnt(Integer ps_max_cnt) {
		this.ps_max_cnt = ps_max_cnt;
	}
	public String getEvent_level() {
		return event_level;
	}
	public void setEvent_level(String event_level) {
		this.event_level = event_level;
	}
	public String getWeek_1() {
		return week_1;
	}
	public void setWeek_1(String week_1) {
		this.week_1 = week_1;
	}
	public String getWeek_2() {
		return week_2;
	}
	public void setWeek_2(String week_2) {
		this.week_2 = week_2;
	}
	public String getWeek_3() {
		return week_3;
	}
	public void setWeek_3(String week_3) {
		this.week_3 = week_3;
	}
	public String getWeek_4() {
		return week_4;
	}
	public void setWeek_4(String week_4) {
		this.week_4 = week_4;
	}
	public String getWeek_5() {
		return week_5;
	}
	public void setWeek_5(String week_5) {
		this.week_5 = week_5;
	}
	public String getWeek_6() {
		return week_6;
	}
	public void setWeek_6(String week_6) {
		this.week_6 = week_6;
	}
	public String getWeek_7() {
		return week_7;
	}
	public void setWeek_7(String week_7) {
		this.week_7 = week_7;
	}
	public String getPs_chk_db_gb() {
		return ps_chk_db_gb;
	}
	public void setPs_chk_db_gb(String ps_chk_db_gb) {
		this.ps_chk_db_gb = ps_chk_db_gb;
	}
	public String getPs_chk_pwd() {
		return ps_chk_pwd;
	}
	public void setPs_chk_pwd(String ps_chk_pwd) {
		this.ps_chk_pwd = ps_chk_pwd;
	}
	public Integer getPs_chk_time() {
		return ps_chk_time;
	}
	public void setPs_chk_time(Integer ps_chk_time) {
		this.ps_chk_time = ps_chk_time;
	}
	public String getPs_except_str() {
		return ps_except_str;
	}
	public void setPs_except_str(String ps_except_str) {
		this.ps_except_str = ps_except_str;
	}
	public String getCheck_status() {
		return check_status;
	}
	public void setCheck_status(String check_status) {
		this.check_status = check_status;
	}
	public String getCmd_node() {
		return cmd_node;
	}
	public void setCmd_node(String cmd_node) {
		this.cmd_node = cmd_node;
	}
	public String getPs_chk_cd() {
		return ps_chk_cd;
	}
	public void setPs_chk_cd(String ps_chk_cd) {
		this.ps_chk_cd = ps_chk_cd;
	}
	public String getPs_chk_nm() {
		return ps_chk_nm;
	}
	public void setPs_chk_nm(String ps_chk_nm) {
		this.ps_chk_nm = ps_chk_nm;
	}
	public String getPs_chk_gb() {
		return ps_chk_gb;
	}
	public void setPs_chk_gb(String ps_chk_gb) {
		this.ps_chk_gb = ps_chk_gb;
	}
	public String getPs_chk_str() {
		return ps_chk_str;
	}
	public void setPs_chk_str(String ps_chk_str) {
		this.ps_chk_str = ps_chk_str;
	}
	public String getPs_chk_user() {
		return ps_chk_user;
	}
	public void setPs_chk_user(String ps_chk_user) {
		this.ps_chk_user = ps_chk_user;
	}
	public String getPs_date() {
		return ps_date;
	}
	public void setPs_date(String ps_date) {
		this.ps_date = ps_date;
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
	public String getPs_ret() {
		return ps_ret;
	}
	public void setPs_ret(String ps_ret) {
		this.ps_ret = ps_ret;
	}
	public String getPs_user() {
		return ps_user;
	}
	public void setPs_user(String ps_user) {
		this.ps_user = ps_user;
	}
	public Integer getPs_cnt() {
		return ps_cnt;
	}
	public void setPs_cnt(Integer ps_cnt) {
		this.ps_cnt = ps_cnt;
	}
	public Integer getPs_seq() {
		return ps_seq;
	}
	public void setPs_seq(Integer ps_seq) {
		this.ps_seq = ps_seq;
	}
}
