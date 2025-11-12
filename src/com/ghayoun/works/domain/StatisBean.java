package com.ghayoun.works.domain;

import java.io.Serializable;

@SuppressWarnings("serial")
public class StatisBean implements Serializable{

	private int row_num = 0;
	
	private String file_seq = "";
	private String title = "";
	private String user_cd = "";
	private String send_cd = "";
	private String recevie_cd = "";
	private String trans_gb = "";
	private String trans_status = "";
	private String file_trans_finish = "";
	private String reserve_trans_yn = "";
	private String del_yn = "";
	private String ins_user_ip = "";
	private String approval_state = "";

	private String file_sort = "";
	private String file_nm = "";
	private String file_size = "";
	private String file_hash_code = "";
	private String file_dir = "";
	private String virus_chk_yn = "";
	private String cusinfo_chk_yn = "";
	private String send_trans_status = "";
	private String send_hash_code = "";
	private String recevie_trans_status = "";
	private String recevie_hash_code = "";
	private String approval_view_yn = "";
	private String approval_view_date = "";
	private String ins_date = "";

	private String user_id = "";
	private String user_nm = "";
	private String user_pw = "";
	private String user_email = "";
	private String user_hp = "";
	private String user_phone = "";
	private String user_ip = "";
	private String user_gb = "";
	private String dept_cd = "";
	private String duty_cd = "";
	private String proxy_approval_user_cd = "";
	private String proxy_approval_yn = "";
	private String approval_yn = "";
	private String pw_date = "";
	private String ins_user_cd = "";
	private String udt_date = "";
	private String udt_user_cd = "";
	private String udt_user_ip = "";
	private String duty_nm = "";
	private String dept_nm = "";
	private String duty_level = "";
	private String proxy_approval_strt_dt = "";
	private String proxy_approval_end_dt = "";

	private String send_ip = "";
	private String receive_ip = "";
	private String cmplt_cnt = "";
	private String send_date = "";
	private String ser_nm = "";
	private String ser_seq = "";
	private String recevie_nm = "";
	private String recevie_dept = "";

	private String file_detect_cnt = "";
	private String down_date = "";
	private String down_cnt = "";

	private String file_cnt = "";
	private String approval_yes = "";
	private String approval_no = "";
	private String approval_total_cnt = "";
	private String file_detect_gb = "";
	private String cusinfo_cnt = "";
	private String virus_cnt = "";
	
	public String getRecevie_nm() {
		return recevie_nm;
	}
	public void setRecevie_nm(String recevie_nm) {
		this.recevie_nm = recevie_nm;
	}
	public String getrecevie_dept() {
		return recevie_dept;
	}
	public void setrecevie_dept(String recevie_dept) {
		this.recevie_dept = recevie_dept;
	}
	
	public int getRow_num() {
		return row_num;
	}
	public void setRow_num(int row_num) {
		this.row_num = row_num;
	}
	public String getFile_seq() {
		return file_seq;
	}
	public void setFile_seq(String file_seq) {
		this.file_seq = file_seq;
	}
	public String getTitle() {
		return title;
	}
	public void setTitle(String title) {
		this.title = title;
	}
	public String getUser_cd() {
		return user_cd;
	}
	public void setUser_cd(String user_cd) {
		this.user_cd = user_cd;
	}
	public String getSend_cd() {
		return send_cd;
	}
	public void setSend_cd(String send_cd) {
		this.send_cd = send_cd;
	}
	public String getRecevie_cd() {
		return recevie_cd;
	}
	public void setRecevie_cd(String recevie_cd) {
		this.recevie_cd = recevie_cd;
	}
	public String getTrans_gb() {
		return trans_gb;
	}
	public void setTrans_gb(String trans_gb) {
		this.trans_gb = trans_gb;
	}
	public String getTrans_status() {
		return trans_status;
	}
	public void setTrans_status(String trans_status) {
		this.trans_status = trans_status;
	}
	public String getFile_trans_finish() {
		return file_trans_finish;
	}
	public void setFile_trans_finish(String file_trans_finish) {
		this.file_trans_finish = file_trans_finish;
	}
	public String getReserve_trans_yn() {
		return reserve_trans_yn;
	}
	public void setReserve_trans_yn(String reserve_trans_yn) {
		this.reserve_trans_yn = reserve_trans_yn;
	}
	public String getDel_yn() {
		return del_yn;
	}
	public void setDel_yn(String del_yn) {
		this.del_yn = del_yn;
	}
	public String getIns_user_ip() {
		return ins_user_ip;
	}
	public void setIns_user_ip(String ins_user_ip) {
		this.ins_user_ip = ins_user_ip;
	}
	public String getApproval_state() {
		return approval_state;
	}
	public void setApproval_state(String approval_state) {
		this.approval_state = approval_state;
	}
	public String getFile_sort() {
		return file_sort;
	}
	public void setFile_sort(String file_sort) {
		this.file_sort = file_sort;
	}
	public String getFile_nm() {
		return file_nm;
	}
	public void setFile_nm(String file_nm) {
		this.file_nm = file_nm;
	}
	public String getFile_size() {
		return file_size;
	}
	public void setFile_size(String file_size) {
		this.file_size = file_size;
	}
	public String getFile_hash_code() {
		return file_hash_code;
	}
	public void setFile_hash_code(String file_hash_code) {
		this.file_hash_code = file_hash_code;
	}
	public String getFile_dir() {
		return file_dir;
	}
	public void setFile_dir(String file_dir) {
		this.file_dir = file_dir;
	}
	public String getVirus_chk_yn() {
		return virus_chk_yn;
	}
	public void setVirus_chk_yn(String virus_chk_yn) {
		this.virus_chk_yn = virus_chk_yn;
	}
	public String getCusinfo_chk_yn() {
		return cusinfo_chk_yn;
	}
	public void setCusinfo_chk_yn(String cusinfo_chk_yn) {
		this.cusinfo_chk_yn = cusinfo_chk_yn;
	}
	public String getSend_trans_status() {
		return send_trans_status;
	}
	public void setSend_trans_status(String send_trans_status) {
		this.send_trans_status = send_trans_status;
	}
	public String getSend_hash_code() {
		return send_hash_code;
	}
	public void setSend_hash_code(String send_hash_code) {
		this.send_hash_code = send_hash_code;
	}
	public String getRecevie_trans_status() {
		return recevie_trans_status;
	}
	public void setRecevie_trans_status(String recevie_trans_status) {
		this.recevie_trans_status = recevie_trans_status;
	}
	public String getRecevie_hash_code() {
		return recevie_hash_code;
	}
	public void setRecevie_hash_code(String recevie_hash_code) {
		this.recevie_hash_code = recevie_hash_code;
	}
	public String getApproval_view_yn() {
		return approval_view_yn;
	}
	public void setApproval_view_yn(String approval_view_yn) {
		this.approval_view_yn = approval_view_yn;
	}
	public String getApproval_view_date() {
		return approval_view_date;
	}
	public void setApproval_view_date(String approval_view_date) {
		this.approval_view_date = approval_view_date;
	}
	public String getIns_date() {
		return ins_date;
	}
	public void setIns_date(String ins_date) {
		this.ins_date = ins_date;
	}
	public String getUser_id() {
		return user_id;
	}
	public void setUser_id(String user_id) {
		this.user_id = user_id;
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
	public String getUser_email() {
		return user_email;
	}
	public void setUser_email(String user_email) {
		this.user_email = user_email;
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
	public String getUser_ip() {
		return user_ip;
	}
	public void setUser_ip(String user_ip) {
		this.user_ip = user_ip;
	}
	public String getUser_gb() {
		return user_gb;
	}
	public void setUser_gb(String user_gb) {
		this.user_gb = user_gb;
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
	public String getProxy_approval_user_cd() {
		return proxy_approval_user_cd;
	}
	public void setProxy_approval_user_cd(String proxy_approval_user_cd) {
		this.proxy_approval_user_cd = proxy_approval_user_cd;
	}
	public String getProxy_approval_yn() {
		return proxy_approval_yn;
	}
	public void setProxy_approval_yn(String proxy_approval_yn) {
		this.proxy_approval_yn = proxy_approval_yn;
	}
	public String getApproval_yn() {
		return approval_yn;
	}
	public void setApproval_yn(String approval_yn) {
		this.approval_yn = approval_yn;
	}
	public String getPw_date() {
		return pw_date;
	}
	public void setPw_date(String pw_date) {
		this.pw_date = pw_date;
	}
	public String getIns_user_cd() {
		return ins_user_cd;
	}
	public void setIns_user_cd(String ins_user_cd) {
		this.ins_user_cd = ins_user_cd;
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
	public String getDuty_nm() {
		return duty_nm;
	}
	public void setDuty_nm(String duty_nm) {
		this.duty_nm = duty_nm;
	}
	public String getDept_nm() {
		return dept_nm;
	}
	public void setDept_nm(String dept_nm) {
		this.dept_nm = dept_nm;
	}
	public String getDuty_level() {
		return duty_level;
	}
	public void setDuty_level(String duty_level) {
		this.duty_level = duty_level;
	}
	public String getProxy_approval_strt_dt() {
		return proxy_approval_strt_dt;
	}
	public void setProxy_approval_strt_dt(String proxy_approval_strt_dt) {
		this.proxy_approval_strt_dt = proxy_approval_strt_dt;
	}
	public String getProxy_approval_end_dt() {
		return proxy_approval_end_dt;
	}
	public void setProxy_approval_end_dt(String proxy_approval_end_dt) {
		this.proxy_approval_end_dt = proxy_approval_end_dt;
	}
	public String getSend_ip() {
		return send_ip;
	}
	public void setSend_ip(String send_ip) {
		this.send_ip = send_ip;
	}
	public String getReceive_ip() {
		return receive_ip;
	}
	public void setReceive_ip(String receive_ip) {
		this.receive_ip = receive_ip;
	}
	public String getCmplt_cnt() {
		return cmplt_cnt;
	}
	public void setCmplt_cnt(String cmplt_cnt) {
		this.cmplt_cnt = cmplt_cnt;
	}
	public String getSend_date() {
		return send_date;
	}
	public void setSend_date(String send_date) {
		this.send_date = send_date;
	}
	public String getSer_nm() {
		return ser_nm;
	}
	public void setSer_nm(String ser_nm) {
		this.ser_nm = ser_nm;
	}
	public String getSer_seq() {
		return ser_seq;
	}
	public void setSer_seq(String ser_seq) {
		this.ser_seq = ser_seq;
	}
	public String getFile_detect_cnt() {
		return file_detect_cnt;
	}
	public void setFile_detect_cnt(String file_detect_cnt) {
		this.file_detect_cnt = file_detect_cnt;
	}
	public String getDown_date() {
		return down_date;
	}
	public void setDown_date(String down_date) {
		this.down_date = down_date;
	}
	public String getDown_cnt() {
		return down_cnt;
	}
	public void setDown_cnt(String down_cnt) {
		this.down_cnt = down_cnt;
	}
	public String getFile_cnt() {
		return file_cnt;
	}
	public void setFile_cnt(String file_cnt) {
		this.file_cnt = file_cnt;
	}
	public String getRecevie_dept() {
		return recevie_dept;
	}
	public void setRecevie_dept(String recevie_dept) {
		this.recevie_dept = recevie_dept;
	}
	public String getApproval_yes() {
		return approval_yes;
	}
	public void setApproval_yes(String approval_yes) {
		this.approval_yes = approval_yes;
	}
	public String getApproval_no() {
		return approval_no;
	}
	public void setApproval_no(String approval_no) {
		this.approval_no = approval_no;
	}
	public String getApproval_total_cnt() {
		return approval_total_cnt;
	}
	public void setApproval_total_cnt(String approval_total_cnt) {
		this.approval_total_cnt = approval_total_cnt;
	}
	public String getFile_detect_gb() {
		return file_detect_gb;
	}
	public void setFile_detect_gb(String file_detect_gb) {
		this.file_detect_gb = file_detect_gb;
	}
	public String getCusinfo_cnt() {
		return cusinfo_cnt;
	}
	public void setCusinfo_cnt(String cusinfo_cnt) {
		this.cusinfo_cnt = cusinfo_cnt;
	}
	public String getVirus_cnt() {
		return virus_cnt;
	}
	public void setVirus_cnt(String virus_cnt) {
		this.virus_cnt = virus_cnt;
	}
	
}
