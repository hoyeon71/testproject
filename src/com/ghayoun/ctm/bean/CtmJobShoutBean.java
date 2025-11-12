package com.ghayoun.ctm.bean;

import java.io.Serializable;

public class CtmJobShoutBean implements Serializable {
	
	private String key  		= "";
	
	private String order_ymd   		= "";
	private String order_id   		= "";
	
	private String isn_   		= "";
	
	private String when_cond   		= "";
	private String shout_time   		= "";
	private String shout_dest   		= "";
	private String urgency   		= "";
	private String message   		= "";
	
	public String getWhen_cond() {
		return when_cond;
	}
	public void setWhen_cond(String when_cond) {
		this.when_cond = when_cond;
	}
	public String getShout_time() {
		return shout_time;
	}
	public void setShout_time(String shout_time) {
		this.shout_time = shout_time;
	}
	public String getShout_dest() {
		return shout_dest;
	}
	public void setShout_dest(String shout_dest) {
		this.shout_dest = shout_dest;
	}
	public String getUrgency() {
		return urgency;
	}
	public void setUrgency(String urgency) {
		this.urgency = urgency;
	}
	public String getMessage() {
		return message;
	}
	public void setMessage(String message) {
		this.message = message;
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
