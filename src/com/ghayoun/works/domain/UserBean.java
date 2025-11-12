package com.ghayoun.works.domain;

import java.io.Serializable;

public class UserBean implements Serializable {
	
	private int row_num 		= 0;
	
	private String user_cd 		= "";
	private String user_id 		= "";
	private String user_nm 		= "";
	private String user_pw 		= "";
	private String user_gb 		= "";
	private String user_email 	= "";
	private String user_hp 		= "";
	private String user_phone 	= "";
	private String dept_cd 		= "";
	private String dept_nm 		= "";
	private String duty_cd 		= "";
	private String duty_nm 		= "";
	private String group_cd 	= "";
	private String group_nm 	= "";
	private String group_desc 	= "";
	private String menu_m_auth 	= "";
	private String menu_b_auth 	= "";
	
	private String approval_auth_yn = "";
	private String remote_remove_yn = "";
	
	private String proxy_approval_yn 		= "";
	private String proxy_approval_user_cd 	= "";
	private String proxy_approval_user_nm 	= "";
	private String proxy_approval_dept_nm 	= "";
	private String proxy_approval_duty_nm 	= "";
	
	private String task_user_yn = "";
	
	private String del_yn = "";
	private String use_yn = "";
	
	private String sort = "";
	
	private String keep_login = "";
	
	private String pw_date 			= "";
	private String login_last_date 	= "";
	private String pw_cnt 			= "";
	
	private String file_max_mb = "";
	
	private String user_msg_cd 		= "";
	private String user_msg 		= "";
	private String user_msg_ymd 	= "";
	private String user_msg_chk_yn 	= "";
	
	private String login_cd 	= "";
	private String login_ymd 	= "";
	
	private String ins_date       = "";
	private String ins_user_cd    = "";
	private String ins_user_nm    = "";
	private String ins_user_ip    = "";
	private String udt_date       = "";
	private String udt_user_cd    = "";
	private String udt_user_nm    = "";
	private String udt_user_ip    = "";

	private String allow_user_ip   = "";
	private String allow_user_mac  = "";
	
	private String serverCnt_group		= "";
	private String serverCnt_personal	= "";
	
	private String ft_fb_word			= "";
	private String fb_cmd				= "";
	
	private String proxy_approval_from	= "";
	private String proxy_approval_to	= "";
	private String doc_user_gb			= "";
	private String approval_gb			= "";
	
	private String error_sms_yn			= "";
	private String dir_nm				= "";
	
	public int getRow_num() {
		return row_num;
	}
	public void setRow_num(int row_num) {
		this.row_num = row_num;
	}
	public String getUser_cd() {
		return user_cd;
	}
	public void setUser_cd(String user_cd) {
		this.user_cd = user_cd;
	}
	public String getUser_id() {
		return user_id;
	}
	public void setUser_id(String user_id) {
		this.user_id = user_id;
	}
	public String getIns_date() {
		return ins_date;
	}
	public void setIns_date(String ins_date) {
		this.ins_date = ins_date;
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
	public String getUser_pw() {
		return user_pw;
	}
	public void setUser_pw(String user_pw) {
		this.user_pw = user_pw;
	}
	public String getUser_gb() {
		return user_gb;
	}
	public void setUser_gb(String user_gb) {
		this.user_gb = user_gb;
	}
	public String getUser_email() {
		return user_email;
	}
	public void setUser_email(String user_email) {
		this.user_email = user_email;
	}
	public String getDept_cd() {
		return dept_cd;
	}
	public void setDept_cd(String dept_cd) {
		this.dept_cd = dept_cd;
	}
	public String getDuty_cd() {
		return duty_cd;
	}
	public void setDuty_cd(String duty_cd) {
		this.duty_cd = duty_cd;
	}
	public String getDel_yn() {
		return del_yn;
	}
	public void setDel_yn(String del_yn) {
		this.del_yn = del_yn;
	}
	public String getIns_user_cd() {
		return ins_user_cd;
	}
	public void setIns_user_cd(String ins_user_cd) {
		this.ins_user_cd = ins_user_cd;
	}
	public String getUdt_user_cd() {
		return udt_user_cd;
	}
	public void setUdt_user_cd(String udt_user_cd) {
		this.udt_user_cd = udt_user_cd;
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
	public String getUser_hp() {
		return user_hp;
	}
	public void setUser_hp(String user_hp) {
		this.user_hp = user_hp;
	}
	public String getUser_phone() {
		return user_phone;
	}
	public void setUser_phone(String user_phone) {
		this.user_phone = user_phone;
	}
	public String getSort() {
		return sort;
	}
	public void setSort(String sort) {
		this.sort = sort;
	}
	public String getProxy_approval_yn() {
		return proxy_approval_yn;
	}
	public void setProxy_approval_yn(String proxy_approval_yn) {
		this.proxy_approval_yn = proxy_approval_yn;
	}
	public String getProxy_approval_user_cd() {
		return proxy_approval_user_cd;
	}
	public void setProxy_approval_user_cd(String proxy_approval_user_cd) {
		this.proxy_approval_user_cd = proxy_approval_user_cd;
	}
	public String getProxy_approval_user_nm() {
		return proxy_approval_user_nm;
	}
	public void setProxy_approval_user_nm(String proxy_approval_user_nm) {
		this.proxy_approval_user_nm = proxy_approval_user_nm;
	}
	public String getProxy_approval_dept_nm() {
		return proxy_approval_dept_nm;
	}
	public void setProxy_approval_dept_nm(String proxy_approval_dept_nm) {
		this.proxy_approval_dept_nm = proxy_approval_dept_nm;
	}
	public String getProxy_approval_duty_nm() {
		return proxy_approval_duty_nm;
	}
	public void setProxy_approval_duty_nm(String proxy_approval_duty_nm) {
		this.proxy_approval_duty_nm = proxy_approval_duty_nm;
	}
	public String getTask_user_yn() {
		return task_user_yn;
	}
	public void setTask_user_yn(String task_user_yn) {
		this.task_user_yn = task_user_yn;
	}
	public String getKeep_login() {
		return keep_login;
	}
	public void setKeep_login(String keep_login) {
		this.keep_login = keep_login;
	}
	public String getIns_user_nm() {
		return ins_user_nm;
	}
	public void setIns_user_nm(String ins_user_nm) {
		this.ins_user_nm = ins_user_nm;
	}
	public String getUdt_user_nm() {
		return udt_user_nm;
	}
	public void setUdt_user_nm(String udt_user_nm) {
		this.udt_user_nm = udt_user_nm;
	}
	public String getPw_date() {
		return pw_date;
	}
	public void setPw_date(String pw_date) {
		this.pw_date = pw_date;
	}
	public String getUse_yn() {
		return use_yn;
	}
	public void setUse_yn(String use_yn) {
		this.use_yn = use_yn;
	}
	public String getLogin_last_date() {
		return login_last_date;
	}
	public void setLogin_last_date(String login_last_date) {
		this.login_last_date = login_last_date;
	}
	public String getApproval_auth_yn() {
		return approval_auth_yn;
	}
	public void setApproval_auth_yn(String approval_auth_yn) {
		this.approval_auth_yn = approval_auth_yn;
	}
	public String getFile_max_mb() {
		return file_max_mb;
	}
	public void setFile_max_mb(String file_max_mb) {
		this.file_max_mb = file_max_mb;
	}
	public String getUser_msg_cd() {
		return user_msg_cd;
	}
	public void setUser_msg_cd(String user_msg_cd) {
		this.user_msg_cd = user_msg_cd;
	}
	public String getUser_msg() {
		return user_msg;
	}
	public void setUser_msg(String user_msg) {
		this.user_msg = user_msg;
	}
	public String getUser_msg_ymd() {
		return user_msg_ymd;
	}
	public void setUser_msg_ymd(String user_msg_ymd) {
		this.user_msg_ymd = user_msg_ymd;
	}
	public String getUser_msg_chk_yn() {
		return user_msg_chk_yn;
	}
	public void setUser_msg_chk_yn(String user_msg_chk_yn) {
		this.user_msg_chk_yn = user_msg_chk_yn;
	}
	public String getLogin_cd() {
		return login_cd;
	}
	public void setLogin_cd(String login_cd) {
		this.login_cd = login_cd;
	}
	public String getLogin_ymd() {
		return login_ymd;
	}
	public void setLogin_ymd(String login_ymd) {
		this.login_ymd = login_ymd;
	}
	public String getPw_cnt() {
		return pw_cnt;
	}
	public void setPw_cnt(String pw_cnt) {
		this.pw_cnt = pw_cnt;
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
	public String getAllow_user_ip() {
		return allow_user_ip;
	}
	public void setAllow_user_ip(String allow_user_ip) {
		this.allow_user_ip = allow_user_ip;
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
	public String getAllow_user_mac() {
		return allow_user_mac;
	}
	public void setAllow_user_mac(String allow_user_mac) {
		this.allow_user_mac = allow_user_mac;
	}
	public String getGroup_desc() {
		return group_desc;
	}
	public void setGroup_desc(String group_desc) {
		this.group_desc = group_desc;
	}
	public String getProxy_approval_from() {
		return proxy_approval_from;
	}
	public void setProxy_approval_from(String proxy_approval_from) {
		this.proxy_approval_from = proxy_approval_from;
	}
	public String getProxy_approval_to() {
		return proxy_approval_to;
	}
	public void setProxy_approval_to(String proxy_approval_to) {
		this.proxy_approval_to = proxy_approval_to;
	}
	public String getDoc_user_gb() {
		return doc_user_gb;
	}
	public void setDoc_user_gb(String doc_user_gb) {
		this.doc_user_gb = doc_user_gb;
	}
	public String getApproval_gb() {
		return approval_gb;
	}
	public void setApproval_gb(String approval_gb) {
		this.approval_gb = approval_gb;
	}
	public String getRemote_remove_yn() {
		return remote_remove_yn;
	}
	public void setRemote_remove_yn(String remote_remove_yn) {
		this.remote_remove_yn = remote_remove_yn;
	}
	public String getError_sms_yn() {
		return error_sms_yn;
	}
	public void setError_sms_yn(String error_sms_yn) {
		this.error_sms_yn = error_sms_yn;
	}
	public String getDir_nm() {
		return dir_nm;
	}
	public void setDir_nm(String dir_nm) {
		this.dir_nm = dir_nm;
	}
}
