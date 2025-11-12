package com.ghayoun.ctm.bean;

import java.io.Serializable;

public class CtmJobCondInBean implements Serializable {
	
	private String key  		= "";
	
	private String order_ymd   		= "";
	private String order_id   		= "";
	
	private String isn_   		= "";
	
	private String cond_name   		= "";
	private String odate   		= "";
	private String and_or   		= "";
	private String parentheses   		= "";
	
	private String appl_name   		= "";
	private String group_name   		= "";
	private String job_name   		= "";
	
	public String getIsn_() {
		return isn_;
	}
	public void setIsn_(String isn_) {
		this.isn_ = isn_;
	}
	public String getCond_name() {
		return cond_name;
	}
	public void setCond_name(String cond_name) {
		this.cond_name = cond_name;
	}
	public String getOdate() {
		return odate;
	}
	public void setOdate(String odate) {
		this.odate = odate;
	}
	public String getAnd_or() {
		return and_or;
	}
	public void setAnd_or(String and_or) {
		this.and_or = and_or;
	}
	public String getParentheses() {
		return parentheses;
	}
	public void setParentheses(String parentheses) {
		this.parentheses = parentheses;
	}
	public String getKey() {
		return key;
	}
	public void setKey(String key) {
		this.key = key;
	}
	public String getOrder_ymd() {
		return order_ymd;
	}
	public void setOrder_ymd(String order_ymd) {
		this.order_ymd = order_ymd;
	}
	public String getOrder_id() {
		return order_id;
	}
	public void setOrder_id(String order_id) {
		this.order_id = order_id;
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
	public String getJob_name() {
		return job_name;
	}
	public void setJob_name(String job_name) {
		this.job_name = job_name;
	}
	
}
