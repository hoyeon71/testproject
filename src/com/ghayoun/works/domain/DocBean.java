package com.ghayoun.works.domain;

import java.io.Serializable;

public class DocBean implements Serializable {
	
	private int row_num 		= 0;
	
	private String doc_cd 		= "";
	private String doc_title 		= "";
	private String doc_content 		= "";
	
	private String doc_gb 		= "";
	private String doc_gb_nm 		= "";
	
	private String doc_etc_1 		= "";
	private String doc_etc_2 		= "";
	private String doc_etc_3 		= "";
	private String doc_etc_4 		= "";
	private String doc_etc_5 		= "";
	private String doc_etc_6 		= "";
	
	private String sr_id 		= "";
	private String sr_title 		= "";
	
	private String doc_user_cd 		= "";
	private String doc_user_nm 		= "";
	private String doc_dept_nm 		= "";
	private String doc_duty_nm 		= "";
	private String doc_user_info 		= "";
	
	private String doc_state 		= "";
	private String doc_state_nm 		= "";
	private String report_date 		= "";
	private String cur_approval_order 		= "";
	
	private String public_yn 		= "";
	
	private String approval_user_cd 		= "";
	private String approval_seq 		= "";
	private String approval_order 		= "";
	
	private String approval_state 		= "";
	private String approval_state_nm 		= "";
	private String approval_date 		= "";
	
	private String approval_user_nm = "";
	private String approval_dept_nm = "";
	private String approval_duty_nm = "";
	
	private String del_yn 		= "";
	
	private String doc_cnt = "";
	private String doc_cnt_01 = "";
	private String doc_cnt_02 = "";
	private String doc_cnt_04 = "";
	private String doc_cnt_98 = "";
	private String doc_cnt_99 = "";
	
	private String ins_date       = "";
	private String ins_user_cd    = "";
	private String ins_user_ip    = "";
	private String udt_date       = "";
	private String udt_user_cd    = "";
	private String udt_user_ip    = "";
	
	//기안자 결재자 일시 통보에 필요한 인자
	private String approval_user_nm1 	= "";
	private String approval_user_nm2 	= "";
	private String approval_user_nm3 	= "";
	private String approval_user_nm4 	= "";
	
	private String approval_date1	 	= "";
	private String approval_date2	 	= "";
	private String approval_date3	 	= "";
	private String approval_date4	 	= "";
	
	//결재문서함 엑셀
	private String udt_user_nm1	 	    = "";
	private String udt_user_nm2	 	    = "";
	private String udt_user_nm3	 	    = "";
	private String udt_user_nm4	 	    = "";
	
	private String udt_dept_nm1			= "";
	private String udt_dept_nm2			= "";
	private String udt_dept_nm3			= "";
	private String udt_dept_nm4			= "";
	
	private String udt_duty_nm1			= "";
	private String udt_duty_nm2			= "";
	private String udt_duty_nm3			= "";
	private String udt_duty_nm4			= "";
	
	private String recevie_cd			= "";
	private String trans_gb				= "";
	private String file_seq				= "";
	private String file_sort			= "";
	private String file_nm				= "";
	private String file_size			= "";
	private String send_cd				= "";
	private String send_def_dir			= "";
	
	//파일전송 내역 조회
	private String send_user_nm			= "";
	private String recevie_user_nm		= "";
	private String file_count			= "";
	private String ft_fb_word_num		= "";
	private String recevie_dir			= "";
	private String file_result			= "";
	private String file_read			= "";
	
	//파일전송 금지어 내역 조회
	private String file_detect_info		= "";
	private String file_detect_cnt		= "";
	private String file_detect_code		= "";
	
	//보고서 job_id
	private String job_id 		= "";

	
	public int getRow_num() {
		return row_num;
	}
	public void setRow_num(int row_num) {
		this.row_num = row_num;
	}
	public String getDoc_cd() {
		return doc_cd;
	}
	public void setDoc_cd(String doc_cd) {
		this.doc_cd = doc_cd;
	}
	public String getDoc_title() {
		return doc_title;
	}
	public void setDoc_title(String doc_title) {
		this.doc_title = doc_title;
	}
	public String getDoc_content() {
		return doc_content;
	}
	public void setDoc_content(String doc_content) {
		this.doc_content = doc_content;
	}
	public String getDoc_user_cd() {
		return doc_user_cd;
	}
	public void setDoc_user_cd(String doc_user_cd) {
		this.doc_user_cd = doc_user_cd;
	}
	public String getDoc_user_nm() {
		return doc_user_nm;
	}
	public void setDoc_user_nm(String doc_user_nm) {
		this.doc_user_nm = doc_user_nm;
	}
	public String getDoc_dept_nm() {
		return doc_dept_nm;
	}
	public void setDoc_dept_nm(String doc_dept_nm) {
		this.doc_dept_nm = doc_dept_nm;
	}
	public String getDoc_duty_nm() {
		return doc_duty_nm;
	}
	public void setDoc_duty_nm(String doc_duty_nm) {
		this.doc_duty_nm = doc_duty_nm;
	}
	public String getDoc_user_info() {
		return doc_user_info;
	}
	public void setDoc_user_info(String doc_user_info) {
		this.doc_user_info = doc_user_info;
	}
	public String getDoc_state() {
		return doc_state;
	}
	public void setDoc_state(String doc_state) {
		this.doc_state = doc_state;
	}
	public String getDoc_state_nm() {
		return doc_state_nm;
	}
	public void setDoc_state_nm(String doc_state_nm) {
		this.doc_state_nm = doc_state_nm;
	}
	public String getReport_date() {
		return report_date;
	}
	public void setReport_date(String report_date) {
		this.report_date = report_date;
	}
	public String getCur_approval_order() {
		return cur_approval_order;
	}
	public void setCur_approval_order(String cur_approval_order) {
		this.cur_approval_order = cur_approval_order;
	}
	public String getPublic_yn() {
		return public_yn;
	}
	public void setPublic_yn(String public_yn) {
		this.public_yn = public_yn;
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
	public String getApproval_date() {
		return approval_date;
	}
	public void setApproval_date(String approval_date) {
		this.approval_date = approval_date;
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
	public String getDoc_cnt_01() {
		return doc_cnt_01;
	}
	public void setDoc_cnt_01(String doc_cnt_01) {
		this.doc_cnt_01 = doc_cnt_01;
	}
	public String getDoc_cnt_02() {
		return doc_cnt_02;
	}
	public void setDoc_cnt_02(String doc_cnt_02) {
		this.doc_cnt_02 = doc_cnt_02;
	}
	public String getDoc_gb() {
		return doc_gb;
	}
	public void setDoc_gb(String doc_gb) {
		this.doc_gb = doc_gb;
	}
	public String getDoc_gb_nm() {
		return doc_gb_nm;
	}
	public void setDoc_gb_nm(String doc_gb_nm) {
		this.doc_gb_nm = doc_gb_nm;
	}
	public String getDoc_etc_1() {
		return doc_etc_1;
	}
	public void setDoc_etc_1(String doc_etc_1) {
		this.doc_etc_1 = doc_etc_1;
	}
	public String getDoc_etc_2() {
		return doc_etc_2;
	}
	public void setDoc_etc_2(String doc_etc_2) {
		this.doc_etc_2 = doc_etc_2;
	}
	public String getDoc_etc_3() {
		return doc_etc_3;
	}
	public void setDoc_etc_3(String doc_etc_3) {
		this.doc_etc_3 = doc_etc_3;
	}
	public String getDoc_etc_4() {
		return doc_etc_4;
	}
	public void setDoc_etc_4(String doc_etc_4) {
		this.doc_etc_4 = doc_etc_4;
	}
	public String getApproval_user_cd() {
		return approval_user_cd;
	}
	public void setApproval_user_cd(String approval_user_cd) {
		this.approval_user_cd = approval_user_cd;
	}
	public String getApproval_seq() {
		return approval_seq;
	}
	public void setApproval_seq(String approval_seq) {
		this.approval_seq = approval_seq;
	}
	public String getApproval_order() {
		return approval_order;
	}
	public void setApproval_order(String approval_order) {
		this.approval_order = approval_order;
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
	public String getDoc_etc_5() {
		return doc_etc_5;
	}
	public void setDoc_etc_5(String doc_etc_5) {
		this.doc_etc_5 = doc_etc_5;
	}
	public String getDoc_etc_6() {
		return doc_etc_6;
	}
	public void setDoc_etc_6(String doc_etc_6) {
		this.doc_etc_6 = doc_etc_6;
	}
	public String getSr_id() {
		return sr_id;
	}
	public void setSr_id(String sr_id) {
		this.sr_id = sr_id;
	}
	public String getSr_title() {
		return sr_title;
	}
	public void setSr_title(String sr_title) {
		this.sr_title = sr_title;
	}
	public String getApproval_user_nm1() {
		return approval_user_nm1;
	}
	public void setApproval_user_nm1(String approval_user_nm1) {
		this.approval_user_nm1 = approval_user_nm1;
	}
	public String getApproval_user_nm2() {
		return approval_user_nm2;
	}
	public void setApproval_user_nm2(String approval_user_nm2) {
		this.approval_user_nm2 = approval_user_nm2;
	}
	public String getApproval_user_nm3() {
		return approval_user_nm3;
	}
	public void setApproval_user_nm3(String approval_user_nm3) {
		this.approval_user_nm3 = approval_user_nm3;
	}
	public String getApproval_user_nm4() {
		return approval_user_nm4;
	}
	public void setApproval_user_nm4(String approval_user_nm4) {
		this.approval_user_nm4 = approval_user_nm4;
	}
	public String getApproval_date1() {
		return approval_date1;
	}
	public void setApproval_date1(String approval_date1) {
		this.approval_date1 = approval_date1;
	}
	public String getApproval_date2() {
		return approval_date2;
	}
	public void setApproval_date2(String approval_date2) {
		this.approval_date2 = approval_date2;
	}
	public String getApproval_date3() {
		return approval_date3;
	}
	public void setApproval_date3(String approval_date3) {
		this.approval_date3 = approval_date3;
	}
	public String getApproval_date4() {
		return approval_date4;
	}
	public void setApproval_date4(String approval_date4) {
		this.approval_date4 = approval_date4;
	}
	public String getUdt_user_nm1() {
		return udt_user_nm1;
	}
	public void setUdt_user_nm1(String udt_user_nm1) {
		this.udt_user_nm1 = udt_user_nm1;
	}
	public String getUdt_user_nm2() {
		return udt_user_nm2;
	}
	public void setUdt_user_nm2(String udt_user_nm2) {
		this.udt_user_nm2 = udt_user_nm2;
	}
	public String getUdt_user_nm3() {
		return udt_user_nm3;
	}
	public void setUdt_user_nm3(String udt_user_nm3) {
		this.udt_user_nm3 = udt_user_nm3;
	}
	public String getUdt_user_nm4() {
		return udt_user_nm4;
	}
	public void setUdt_user_nm4(String udt_user_nm4) {
		this.udt_user_nm4 = udt_user_nm4;
	}
	public String getUdt_dept_nm1() {
		return udt_dept_nm1;
	}
	public void setUdt_dept_nm1(String udt_dept_nm1) {
		this.udt_dept_nm1 = udt_dept_nm1;
	}
	public String getUdt_dept_nm2() {
		return udt_dept_nm2;
	}
	public void setUdt_dept_nm2(String udt_dept_nm2) {
		this.udt_dept_nm2 = udt_dept_nm2;
	}
	public String getUdt_dept_nm3() {
		return udt_dept_nm3;
	}
	public void setUdt_dept_nm3(String udt_dept_nm3) {
		this.udt_dept_nm3 = udt_dept_nm3;
	}
	public String getUdt_dept_nm4() {
		return udt_dept_nm4;
	}
	public void setUdt_dept_nm4(String udt_dept_nm4) {
		this.udt_dept_nm4 = udt_dept_nm4;
	}
	public String getUdt_duty_nm1() {
		return udt_duty_nm1;
	}
	public void setUdt_duty_nm1(String udt_duty_nm1) {
		this.udt_duty_nm1 = udt_duty_nm1;
	}
	public String getUdt_duty_nm2() {
		return udt_duty_nm2;
	}
	public void setUdt_duty_nm2(String udt_duty_nm2) {
		this.udt_duty_nm2 = udt_duty_nm2;
	}
	public String getUdt_duty_nm3() {
		return udt_duty_nm3;
	}
	public void setUdt_duty_nm3(String udt_duty_nm3) {
		this.udt_duty_nm3 = udt_duty_nm3;
	}
	public String getUdt_duty_nm4() {
		return udt_duty_nm4;
	}
	public void setUdt_duty_nm4(String udt_duty_nm4) {
		this.udt_duty_nm4 = udt_duty_nm4;
	}
	public String getRecevie_cd() {
		return recevie_cd;
	}
	public void setRecevie_cd(String recevie_cd) {
		this.recevie_cd = recevie_cd;
	}
	public String getTrans_gb() {
		return trans_gb;
	}
	public void setTrans_gb(String trans_gb) {
		this.trans_gb = trans_gb;
	}
	public String getFile_seq() {
		return file_seq;
	}
	public void setFile_seq(String file_seq) {
		this.file_seq = file_seq;
	}
	public String getFile_nm() {
		return file_nm;
	}
	public void setFile_nm(String file_nm) {
		this.file_nm = file_nm;
	}
	public String getFile_size() {
		return file_size;
	}
	public void setFile_size(String file_size) {
		this.file_size = file_size;
	}
	public String getSend_cd() {
		return send_cd;
	}
	public void setSend_cd(String send_cd) {
		this.send_cd = send_cd;
	}
	public String getSend_def_dir() {
		return send_def_dir;
	}
	public void setSend_def_dir(String send_def_dir) {
		this.send_def_dir = send_def_dir;
	}
	public String getFile_sort() {
		return file_sort;
	}
	public void setFile_sort(String file_sort) {
		this.file_sort = file_sort;
	}
	public String getSend_user_nm() {
		return send_user_nm;
	}
	public void setSend_user_nm(String send_user_nm) {
		this.send_user_nm = send_user_nm;
	}
	public String getRecevie_user_nm() {
		return recevie_user_nm;
	}
	public void setRecevie_user_nm(String recevie_user_nm) {
		this.recevie_user_nm = recevie_user_nm;
	}
	public String getFile_count() {
		return file_count;
	}
	public void setFile_count(String file_count) {
		this.file_count = file_count;
	}
	public String getFt_fb_word_num() {
		return ft_fb_word_num;
	}
	public void setFt_fb_word_num(String ft_fb_word_num) {
		this.ft_fb_word_num = ft_fb_word_num;
	}
	public String getFile_detect_info() {
		return file_detect_info;
	}
	public void setFile_detect_info(String file_detect_info) {
		this.file_detect_info = file_detect_info;
	}
	public String getFile_detect_cnt() {
		return file_detect_cnt;
	}
	public void setFile_detect_cnt(String file_detect_cnt) {
		this.file_detect_cnt = file_detect_cnt;
	}
	public String getFile_detect_code() {
		return file_detect_code;
	}
	public void setFile_detect_code(String file_detect_code) {
		this.file_detect_code = file_detect_code;
	}
	public String getJob_id() {
		return job_id;
	}
	public void setJob_id(String job_id) {
		this.job_id = job_id;
	}
	public String getRecevie_dir() {
		return recevie_dir;
	}
	public void setRecevie_dir(String recevie_dir) {
		this.recevie_dir = recevie_dir;
	}
	public String getFile_result() {
		return file_result;
	}
	public void setFile_result(String file_result) {
		this.file_result = file_result;
	}
	public String getDoc_cnt_04() {
		return doc_cnt_04;
	}
	public void setDoc_cnt_04(String doc_cnt_04) {
		this.doc_cnt_04 = doc_cnt_04;
	}
	public String getDoc_cnt_98() {
		return doc_cnt_98;
	}
	public void setDoc_cnt_98(String doc_cnt_98) {
		this.doc_cnt_98 = doc_cnt_98;
	}
	public String getDoc_cnt_99() {
		return doc_cnt_99;
	}
	public void setDoc_cnt_99(String doc_cnt_99) {
		this.doc_cnt_99 = doc_cnt_99;
	}
	public String getFile_read() {
		return file_read;
	}
	public void setFile_read(String file_read) {
		this.file_read = file_read;
	}
	public String getDoc_cnt() {
		return doc_cnt;
	}
	public void setDoc_cnt(String doc_cnt) {
		this.doc_cnt = doc_cnt;
	}
	
	
}
