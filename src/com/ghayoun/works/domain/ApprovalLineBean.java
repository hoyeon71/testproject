package com.ghayoun.works.domain;

import java.io.Serializable;

public class ApprovalLineBean implements Serializable {
	
	private int row_num 		= 0;
	
	private String doc_cd = "";
	
	private String approval_line_cd = "";
	private String approval_line_nm = "";
	
	private String approval_seq = "";
	
	private String approval_cnt = "";
	
	private String approval_order = "";
	private String approval_gb = "";
	private String approval_gb_nm = "";
	
	private String approval_user_cd = "";
	private String approval_user_nm = "";
	private String approval_dept_nm = "";
	private String approval_duty_nm = "";
	
	private String proxy_approval_yn = "";
	private String org_approval_user_cd = "";
	private String org_approval_user_nm = "";
	private String org_approval_dept_nm = "";
	private String org_approval_duty_nm = "";
	
	private String approval_state = "";
	private String approval_state_nm = "";
	private String approval_date = "";
	private String approval_comment = "";
	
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
	public String getApproval_line_cd() {
		return approval_line_cd;
	}
	public void setApproval_line_cd(String approval_line_cd) {
		this.approval_line_cd = approval_line_cd;
	}
	public String getApproval_line_nm() {
		return approval_line_nm;
	}
	public void setApproval_line_nm(String approval_line_nm) {
		this.approval_line_nm = approval_line_nm;
	}
	public String getApproval_order() {
		return approval_order;
	}
	public void setApproval_order(String approval_order) {
		this.approval_order = approval_order;
	}
	public String getApproval_gb() {
		return approval_gb;
	}
	public void setApproval_gb(String approval_gb) {
		this.approval_gb = approval_gb;
	}
	public String getApproval_gb_nm() {
		return approval_gb_nm;
	}
	public void setApproval_gb_nm(String approval_gb_nm) {
		this.approval_gb_nm = approval_gb_nm;
	}
	public String getApproval_user_cd() {
		return approval_user_cd;
	}
	public void setApproval_user_cd(String approval_user_cd) {
		this.approval_user_cd = approval_user_cd;
	}
	public String getApproval_user_nm() {
		return approval_user_nm;
	}
	public void setApproval_user_nm(String approval_user_nm) {
		this.approval_user_nm = approval_user_nm;
	}
	public String getApproval_dept_nm() {
		return approval_dept_nm;
	}
	public void setApproval_dept_nm(String approval_dept_nm) {
		this.approval_dept_nm = approval_dept_nm;
	}
	public String getApproval_duty_nm() {
		return approval_duty_nm;
	}
	public void setApproval_duty_nm(String approval_duty_nm) {
		this.approval_duty_nm = approval_duty_nm;
	}
	public String getProxy_approval_yn() {
		return proxy_approval_yn;
	}
	public void setProxy_approval_yn(String proxy_approval_yn) {
		this.proxy_approval_yn = proxy_approval_yn;
	}
	public String getOrg_approval_user_cd() {
		return org_approval_user_cd;
	}
	public void setOrg_approval_user_cd(String org_approval_user_cd) {
		this.org_approval_user_cd = org_approval_user_cd;
	}
	public String getOrg_approval_user_nm() {
		return org_approval_user_nm;
	}
	public void setOrg_approval_user_nm(String org_approval_user_nm) {
		this.org_approval_user_nm = org_approval_user_nm;
	}
	public String getOrg_approval_dept_nm() {
		return org_approval_dept_nm;
	}
	public void setOrg_approval_dept_nm(String org_approval_dept_nm) {
		this.org_approval_dept_nm = org_approval_dept_nm;
	}
	public String getOrg_approval_duty_nm() {
		return org_approval_duty_nm;
	}
	public void setOrg_approval_duty_nm(String org_approval_duty_nm) {
		this.org_approval_duty_nm = org_approval_duty_nm;
	}
	public String getApproval_state() {
		return approval_state;
	}
	public void setApproval_state(String approval_state) {
		this.approval_state = approval_state;
	}
	public String getApproval_state_nm() {
		return approval_state_nm;
	}
	public void setApproval_state_nm(String approval_state_nm) {
		this.approval_state_nm = approval_state_nm;
	}
	public String getApproval_date() {
		return approval_date;
	}
	public void setApproval_date(String approval_date) {
		this.approval_date = approval_date;
	}
	public String getApproval_comment() {
		return approval_comment;
	}
	public void setApproval_comment(String approval_comment) {
		this.approval_comment = approval_comment;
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
	public String getApproval_seq() {
		return approval_seq;
	}
	public void setApproval_seq(String approval_seq) {
		this.approval_seq = approval_seq;
	}
	public String getDoc_cd() {
		return doc_cd;
	}
	public void setDoc_cd(String doc_cd) {
		this.doc_cd = doc_cd;
	}
	public String getApproval_cnt() {
		return approval_cnt;
	}
	public void setApproval_cnt(String approval_cnt) {
		this.approval_cnt = approval_cnt;
	}
	
}
