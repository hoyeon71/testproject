package com.ghayoun.ctm.bean;

import java.io.Serializable;
import java.util.*;

public class CtmInfoBean implements Serializable {
	
	private int row_num 		= 0;
	
	private String data_center  	= "";
	private String platform  		= "";
	private String act_net_nm  		= "";
	private String newday_time  	= "";
	private String cur_order_ymd  	= "";
	
	private String auto_sync_yn  	= "";
	
	private String mf_yn  			= "";
	
	private String svr_grp			= "";
	private String svr_grp_s		= "";
	
	private String cnt_total		= "";
	private String cnt_wait			= "";
	private String cnt_running		= "";
	private String cnt_error		= "";
	private String cnt_success		= "";
	
	private String cnt_svr			= "";
	private String cnt_approval_y	= "";
	private String cnt_approval_n	= "";
	
	private String cmd_node			= "";
	private String cmd_node_nm		= "";
	private String cmd_node_user_nm = "";
	
	private String appl_name		= "";
	private String group_name		= "";
	
	private String start_date		= "";
	private String end_date			= "";
	
	private String host_name		= "";
	private String gtw_host_name	= "";
	
	
	public String getAct_net_nm() {
		return act_net_nm;
	}
	public void setAct_net_nm(String act_net_nm) {
		this.act_net_nm = act_net_nm;
	}
	public String getPlatform() {
		return platform;
	}
	public void setPlatform(String platform) {
		this.platform = platform;
	}
	public String getCur_order_ymd() {
		return cur_order_ymd;
	}
	public void setCur_order_ymd(String cur_order_ymd) {
		this.cur_order_ymd = cur_order_ymd;
	}
	public String getMf_yn() {
		return mf_yn;
	}
	public void setMf_yn(String mf_yn) {
		this.mf_yn = mf_yn;
	}
	public String getNewday_time() {
		return newday_time;
	}
	public void setNewday_time(String newday_time) {
		this.newday_time = newday_time;
	}
	public String getData_center() {
		return data_center;
	}
	public void setData_center(String data_center) {
		this.data_center = data_center;
	}
	public String getSvr_grp() {
		return svr_grp;
	}
	public void setSvr_grp(String svr_grp) {
		this.svr_grp = svr_grp;
	}
	public String getSvr_grp_s() {
		return svr_grp_s;
	}
	public void setSvr_grp_s(String svr_grp_s) {
		this.svr_grp_s = svr_grp_s;
	}
	public String getCnt_total() {
		return cnt_total;
	}
	public void setCnt_total(String cnt_total) {
		this.cnt_total = cnt_total;
	}
	public String getCnt_wait() {
		return cnt_wait;
	}
	public void setCnt_wait(String cnt_wait) {
		this.cnt_wait = cnt_wait;
	}
	public String getCnt_running() {
		return cnt_running;
	}
	public void setCnt_running(String cnt_running) {
		this.cnt_running = cnt_running;
	}
	public String getCnt_error() {
		return cnt_error;
	}
	public void setCnt_error(String cnt_error) {
		this.cnt_error = cnt_error;
	}
	public String getCnt_success() {
		return cnt_success;
	}
	public void setCnt_success(String cnt_success) {
		this.cnt_success = cnt_success;
	}
	public String getCnt_svr() {
		return cnt_svr;
	}
	public void setCnt_svr(String cnt_svr) {
		this.cnt_svr = cnt_svr;
	}
	public String getCnt_approval_y() {
		return cnt_approval_y;
	}
	public void setCnt_approval_y(String cnt_approval_y) {
		this.cnt_approval_y = cnt_approval_y;
	}
	public String getCnt_approval_n() {
		return cnt_approval_n;
	}
	public void setCnt_approval_n(String cnt_approval_n) {
		this.cnt_approval_n = cnt_approval_n;
	}
	public int getRow_num() {
		return row_num;
	}
	public void setRow_num(int row_num) {
		this.row_num = row_num;
	}
	public String getCmd_node() {
		return cmd_node;
	}
	public void setCmd_node(String cmd_node) {
		this.cmd_node = cmd_node;
	}
	public String getCmd_node_nm() {
		return cmd_node_nm;
	}
	public void setCmd_node_nm(String cmd_node_nm) {
		this.cmd_node_nm = cmd_node_nm;
	}
	public String getCmd_node_user_nm() {
		return cmd_node_user_nm;
	}
	public void setCmd_node_user_nm(String cmd_node_user_nm) {
		this.cmd_node_user_nm = cmd_node_user_nm;
	}
	public String getAuto_sync_yn() {
		return auto_sync_yn;
	}
	public void setAuto_sync_yn(String auto_sync_yn) {
		this.auto_sync_yn = auto_sync_yn;
	}
	public String getStart_date() {
		return start_date;
	}
	public void setStart_date(String start_date) {
		this.start_date = start_date;
	}
	public String getEnd_date() {
		return end_date;
	}
	public void setEnd_date(String end_date) {
		this.end_date = end_date;
	}
	public String getGroup_name() {
		return group_name;
	}
	public void setGroup_name(String group_name) {
		this.group_name = group_name;
	}
	public String getAppl_name() {
		return appl_name;
	}
	public void setAppl_name(String appl_name) {
		this.appl_name = appl_name;
	}
	public String getHost_name() {
		return host_name;
	}
	public void setHost_name(String host_name) {
		this.host_name = host_name;
	}
	public String getGtw_host_name() {
		return gtw_host_name;
	}
	public void setGtw_host_name(String gtw_host_name) {
		this.gtw_host_name = gtw_host_name;
	}
	
}
