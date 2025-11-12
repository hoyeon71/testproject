package com.ghayoun.works.domain;

import java.io.Serializable;

public class MBoardBean implements Serializable {
	
	private int row_num 		= 0;
	
	private String mboard_gb 		= "";
	
	private String m_code_cd 		= "";
	private String m_code_nm 		= "";
	
	private String b_code_cd 		= "";
	private String b_code_nm 		= "";
	
	private String admin_yn 		= "";
	private String html_yn 		= "";
	private String file_yn 		= "";
	
	private String sort       = "";
	private String use_yn       = "";
	
	private String b_cd_pre 		= "";
	private String b_cd_next 		= "";
	private String b_cd 		= "";
	private String b_title 		= "";
	private String b_content 		= "";
	private String user_cd 		= "";
	private String user_nm 		= "";
	private String dept_nm 		= "";
	private String duty_nm 		= "";
	
	private String pop_yn       = "";
	
	private String b_file_seq 		= "";
	private String b_file_ym 		= "";
	private String b_file_nm 		= "";
	private String b_file_nm_org 		= "";
	
	//게시판 파일 갯수 컬럼 추가
	private String file_count 		= "";
	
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
	public String getM_code_cd() {
		return m_code_cd;
	}
	public void setM_code_cd(String m_code_cd) {
		this.m_code_cd = m_code_cd;
	}
	public String getM_code_nm() {
		return m_code_nm;
	}
	public void setM_code_nm(String m_code_nm) {
		this.m_code_nm = m_code_nm;
	}
	public String getSort() {
		return sort;
	}
	public void setSort(String sort) {
		this.sort = sort;
	}
	public String getB_cd() {
		return b_cd;
	}
	public void setB_cd(String b_cd) {
		this.b_cd = b_cd;
	}
	public String getB_title() {
		return b_title;
	}
	public void setB_title(String b_title) {
		this.b_title = b_title;
	}
	public String getB_content() {
		return b_content;
	}
	public void setB_content(String b_content) {
		this.b_content = b_content;
	}
	public String getUser_cd() {
		return user_cd;
	}
	public void setUser_cd(String user_cd) {
		this.user_cd = user_cd;
	}
	public String getB_file_seq() {
		return b_file_seq;
	}
	public void setB_file_seq(String b_file_seq) {
		this.b_file_seq = b_file_seq;
	}
	public String getB_file_nm() {
		return b_file_nm;
	}
	public void setB_file_nm(String b_file_nm) {
		this.b_file_nm = b_file_nm;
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
	public String getB_code_cd() {
		return b_code_cd;
	}
	public void setB_code_cd(String b_code_cd) {
		this.b_code_cd = b_code_cd;
	}
	public String getB_code_nm() {
		return b_code_nm;
	}
	public void setB_code_nm(String b_code_nm) {
		this.b_code_nm = b_code_nm;
	}
	public String getUser_nm() {
		return user_nm;
	}
	public void setUser_nm(String user_nm) {
		this.user_nm = user_nm;
	}
	public String getB_file_nm_org() {
		return b_file_nm_org;
	}
	public void setB_file_nm_org(String b_file_nm_org) {
		this.b_file_nm_org = b_file_nm_org;
	}
	public String getB_file_ym() {
		return b_file_ym;
	}
	public void setB_file_ym(String b_file_ym) {
		this.b_file_ym = b_file_ym;
	}
	public String getAdmin_yn() {
		return admin_yn;
	}
	public void setAdmin_yn(String admin_yn) {
		this.admin_yn = admin_yn;
	}
	public String getHtml_yn() {
		return html_yn;
	}
	public void setHtml_yn(String html_yn) {
		this.html_yn = html_yn;
	}
	public String getFile_yn() {
		return file_yn;
	}
	public void setFile_yn(String file_yn) {
		this.file_yn = file_yn;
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
	public String getMboard_gb() {
		return mboard_gb;
	}
	public void setMboard_gb(String mboard_gb) {
		this.mboard_gb = mboard_gb;
	}
	public String getUse_yn() {
		return use_yn;
	}
	public void setUse_yn(String use_yn) {
		this.use_yn = use_yn;
	}
	public String getB_cd_pre() {
		return b_cd_pre;
	}
	public void setB_cd_pre(String b_cd_pre) {
		this.b_cd_pre = b_cd_pre;
	}
	public String getB_cd_next() {
		return b_cd_next;
	}
	public void setB_cd_next(String b_cd_next) {
		this.b_cd_next = b_cd_next;
	}
	public String getPop_yn() {
		return pop_yn;
	}
	public void setPop_yn(String pop_yn) {
		this.pop_yn = pop_yn;
	}
	public String getFile_count() {
		return file_count;
	}
	public void setFile_count(String file_count) {
		this.file_count = file_count;
	}
	
}
