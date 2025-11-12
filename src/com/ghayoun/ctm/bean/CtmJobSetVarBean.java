package com.ghayoun.ctm.bean;

import java.io.Serializable;

public class CtmJobSetVarBean implements Serializable {
	
	private String key  		= "";
	
	private String order_ymd   		= "";
	private String order_id   		= "";
	
	private String isn_   		= "";
	
	private String var_name   		= "";
	private String var_value   		= "";
	
	public String getVar_name() {
		return var_name;
	}
	public void setVar_name(String var_name) {
		this.var_name = var_name;
	}
	public String getVar_value() {
		return var_value;
	}
	public void setVar_value(String var_value) {
		this.var_value = var_value;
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
	public String getIsn_() {
		return isn_;
	}
	public void setIsn_(String isn_) {
		this.isn_ = isn_;
	}
}
