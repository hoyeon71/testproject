package com.ghayoun.works.domain;

import java.io.Serializable;

public class DrFlowBean implements Serializable {
	
	private int row_num 		= 0;
	
	private String order_ymd 		= "";
	private String fl_id 		= "";
	private String fl_desc 		= "";
	private String fl_msg 		= "";
	
	private String msg_date 		= "";
	
	private String user_cd 		= "";
	private String user_nm 		= "";
	private String dept_nm 		= "";
	private String duty_nm 		= "";
	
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
	public String getOrder_ymd() {
		return order_ymd;
	}
	public void setOrder_ymd(String order_ymd) {
		this.order_ymd = order_ymd;
	}
	public String getFl_id() {
		return fl_id;
	}
	public void setFl_id(String fl_id) {
		this.fl_id = fl_id;
	}
	public String getFl_desc() {
		return fl_desc;
	}
	public void setFl_desc(String fl_desc) {
		this.fl_desc = fl_desc;
	}
	public String getFl_msg() {
		return fl_msg;
	}
	public void setFl_msg(String fl_msg) {
		this.fl_msg = fl_msg;
	}
	public String getMsg_date() {
		return msg_date;
	}
	public void setMsg_date(String msg_date) {
		this.msg_date = msg_date;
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
	
	
}
