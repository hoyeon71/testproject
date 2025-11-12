package com.ghayoun.works.domain;

import java.io.Serializable;

public class KMBean implements Serializable {
	
	private int row_num 		= 0;
	
	private String sc_id 		= "";
	private String sc_nm 		= "";
	private String sc_desc 		= "";
	private String sc_content 		= "";
	private String sc_grp_m 		= "";
	private String sc_grp_s 		= "";
	
	private String os_gb 		= "";
	private String os_gb_nm 		= "";
	
	private String user_cd 		= "";
	private String user_nm 		= "";
	private String dept_nm 		= "";
	private String duty_nm 		= "";
	
	private String sc_bv 		= "";
	private String sc_bv_enc 		= "";
	
	private String ins_date       = "";
	private String ins_user_cd    = "";
	private String ins_user_ip    = "";
	private String udt_date       = "";
	private String udt_user_cd    = "";
	private String udt_user_ip    = "";
	
	public int getRow_num() {
		return row_num;
	}
	public void setRow_num(int row_num) {
		this.row_num = row_num;
	}
	public String getSc_id() {
		return sc_id;
	}
	public void setSc_id(String sc_id) {
		this.sc_id = sc_id;
	}
	public String getSc_nm() {
		return sc_nm;
	}
	public void setSc_nm(String sc_nm) {
		this.sc_nm = sc_nm;
	}
	public String getSc_desc() {
		return sc_desc;
	}
	public void setSc_desc(String sc_desc) {
		this.sc_desc = sc_desc;
	}
	public String getSc_content() {
		return sc_content;
	}
	public void setSc_content(String sc_content) {
		this.sc_content = sc_content;
	}
	public String getSc_grp_m() {
		return sc_grp_m;
	}
	public void setSc_grp_m(String sc_grp_m) {
		this.sc_grp_m = sc_grp_m;
	}
	public String getSc_grp_s() {
		return sc_grp_s;
	}
	public void setSc_grp_s(String sc_grp_s) {
		this.sc_grp_s = sc_grp_s;
	}
	public String getOs_gb() {
		return os_gb;
	}
	public void setOs_gb(String os_gb) {
		this.os_gb = os_gb;
	}
	public String getOs_gb_nm() {
		return os_gb_nm;
	}
	public void setOs_gb_nm(String os_gb_nm) {
		this.os_gb_nm = os_gb_nm;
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
	public String getSc_bv() {
		return sc_bv;
	}
	public void setSc_bv(String sc_bv) {
		this.sc_bv = sc_bv;
	}
	public String getSc_bv_enc() {
		return sc_bv_enc;
	}
	public void setSc_bv_enc(String sc_bv_enc) {
		this.sc_bv_enc = sc_bv_enc;
	}
	
	
}
