package com.ghayoun.ctm.bean;

import java.io.Serializable;
import java.util.*;

public class CtmTableBean implements Serializable {
	
	private int row_num 		= 0;
	
	private String data_center  		= "";
	private String sched_table  		= "";
	private String modified  		= "";
	private String last_upload  		= "";
	private String user_daily  		= "";
	
	public String getData_center() {
		return data_center;
	}
	public void setData_center(String data_center) {
		this.data_center = data_center;
	}
	public String getSched_table() {
		return sched_table;
	}
	public void setSched_table(String sched_table) {
		this.sched_table = sched_table;
	}
	public String getModified() {
		return modified;
	}
	public void setModified(String modified) {
		this.modified = modified;
	}
	public String getLast_upload() {
		return last_upload;
	}
	public void setLast_upload(String last_upload) {
		this.last_upload = last_upload;
	}
	public String getUser_daily() {
		return user_daily;
	}
	public void setUser_daily(String user_daily) {
		this.user_daily = user_daily;
	}
	public int getRow_num() {
		return row_num;
	}
	public void setRow_num(int row_num) {
		this.row_num = row_num;
	}
		
}
