package com.ghayoun.works.domain;

import java.io.Serializable;

public class MetaDbBean implements Serializable {
	
	private int row_num 		= 0;
	
	private String db_cd	= "";
	private String db_nm	= "";
	private String db_gb	= "";
	private String db_remarks	= "";
	
	private String db_url	= "";
	private String db_port 		= "";
	private String db_inst	= "";
	private String db_user_id	= "";
	private String db_user_pw	= "";
	
	private String db_charset = "";
	
	private String del_yn = "";
	
	private String ins_date       = "";
	private String ins_user_cd    = "";
	private String ins_user_nm    = "";
	private String ins_user_ip    = "";
	private String udt_date       = "";
	private String udt_user_cd    = "";
	private String udt_user_nm    = "";
	private String udt_user_ip    = "";
	
	public int getRow_num() {
		return row_num;
	}
	public void setRow_num(int row_num) {
		this.row_num = row_num;
	}
	public String getDb_cd() {
		return db_cd;
	}
	public void setDb_cd(String db_cd) {
		this.db_cd = db_cd;
	}
	public String getDb_nm() {
		return db_nm;
	}
	public void setDb_nm(String db_nm) {
		this.db_nm = db_nm;
	}
	public String getDb_gb() {
		return db_gb;
	}
	public void setDb_gb(String db_gb) {
		this.db_gb = db_gb;
	}
	public String getDb_remarks() {
		return db_remarks;
	}
	public void setDb_remarks(String db_remarks) {
		this.db_remarks = db_remarks;
	}
	public String getDb_url() {
		return db_url;
	}
	public void setDb_url(String db_url) {
		this.db_url = db_url;
	}
	public String getDb_port() {
		return db_port;
	}
	public void setDb_port(String db_port) {
		this.db_port = db_port;
	}
	public String getDb_inst() {
		return db_inst;
	}
	public void setDb_inst(String db_inst) {
		this.db_inst = db_inst;
	}
	public String getDb_user_id() {
		return db_user_id;
	}
	public void setDb_user_id(String db_user_id) {
		this.db_user_id = db_user_id;
	}
	public String getDb_user_pw() {
		return db_user_pw;
	}
	public void setDb_user_pw(String db_user_pw) {
		this.db_user_pw = db_user_pw;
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
	public String getDb_charset() {
		return db_charset;
	}
	public void setDb_charset(String db_charset) {
		this.db_charset = db_charset;
	}
	
	
}
