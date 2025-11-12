package com.ghayoun.works.domain;

import java.io.Serializable;
import java.util.List;

import org.springframework.web.multipart.MultipartFile;

@SuppressWarnings("serial")
public class AttachBean implements Serializable{

	private List<MultipartFile> files = null;
	private List<MultipartFile> files_folder = null;
	private String folder_check = "";
	private int row_num = 0;
	private String file_seq = "";
	private String file_sort = "";
	private String title = "";
	private String user_cd = "";
	private String send_cd = "";
	private String recevie_cd = "";
	private String trans_gb = "";				//파일전송 구분 코드
	private String trans_status = "";			//전송 상태
	private String file_nm = "";
	private String file_size = "";
	private String file_dir = "";
	private String virus_chk_yn = "";			// 안티바이러스체크 여부
	private String cusinfo_chk_yn = "";			// 고객정보체크 여부
	private String info_trans_status = "";
	private String ins_date = "";
	private String remote_dir = "";
	private String recevie_nm = "";
	private String send_nm = "";
	private String cusinfo_yn = "";				//고객정보 여부
	private String cusinfo_chk_not = "";
	private String file_state = "";
	private String trans_gb_nm = "";				//파일전송 구분명
	private String send_trans_status = "";			//보내는쪽 전송상태
	private String recevie_trans_status = "";		//받는쪽 전송상태
	private String trans_status_nm = "";
	private String reserve_trans_yn = "";
	private String ins_user_ip = "";
	private String file_trans_finish = "";
	private String schd_ymd = "";
	private String schd_time_h = "";
	private String schd_time_m = "";
	private String schd_proc_status = "";
	private String approvat_view_yn = "";
	private String send_trans_error = "";
	private String recevie_trans_errot = "";
	private String divide_sort = "";
	private String divide_nm = "";
	private String divide_trans_status = "";
	private String approval_state = "";			//결재상태
	private String file_cnt = "";
	private String recevie_ip = "";
	private String cusinfo_cnt = "";
	private String doc_title = "";
	private String doc_cd = "";
	private String recevie_nm2 = "";
	private String send_nm2 = "";
	private String trans_cnt = "";
	private String send_ip = "";
	private String send_dir = "";
	private String schd_seq = "";
	private String file_del_yn = "";
	private String fail_info = "";
	private String del_yn = "";
	private String user_id = "";
	private String file_down = "";
	private String last_approval_user_cd = "";
	private String send_def_dir = "";
	private String recevie_def_dir = "";
	private String user_nm = "";
	private String recevie_dir = "";
	private String virus_cnt = "";
	private String down_yn = "";
	
	//FTP 파일
	private String file_name = "";
	private String file_type = "";
	private String file_last_access = "";
	private String file_permission = "";
	private String file_owner = "";
	private String file_group = "";
	private String location = "";
	private String hashcode ="";
	private String dir_yn = "";
	private String sort__no = "";
	
	//압축해제
	private String file_ext_sort = "";
	private String file_ext_nm = "";
	private String file_ext_size = "";
	private String file_ext_dir = "";
	private String file_ext_depth = "";
	private String file_ext_delyn = "";
	
	//서버정보
	private String ser_id = "";
	private String ser_pw = "";
	private String ser_port = "";
	private String ser_trans_gb = "";
	private String ser_ip = "";
	
	//검출 : 금기어, 바이러스
	private String file_detect_code = "";
	private String file_detect_info = "";
	private String file_detect_gb = "";
	
	//파일정보: filename, filesize, filepath
	private String file_info = "";
	private String file_result = "";
	
	// Agent 버전 추가
	private String svr_file_path 	= "";
	private String agent_file_path 	= "";
	private String agent_home_dir 	= "";
	
	private String recevie_owner 	= "";
	
	private String detect_cnt 		= "";
	
	private String dir_nm	 		= "";
	
	private String send_file_dir	 		= "";
	
	public List<MultipartFile> getFiles_folder() {
		return files_folder;
	}
	public void setFiles_folder(List<MultipartFile> files_folder) {
		this.files_folder = files_folder;
	}
	public List<MultipartFile> getFiles() {
		return files;
	}
	public void setFiles(List<MultipartFile> files) {
		this.files = files;
	}
	public String getFolder_check() {
		return folder_check;
	}
	public void setFolder_check(String folder_check) {
		this.folder_check = folder_check;
	}
	public String getFile_info() {
		return file_info;
	}
	public void setFile_info(String file_info) {
		this.file_info = file_info;
	}
	public int getRow_num() {
		return row_num;
	}
	public void setRow_num(int row_num) {
		this.row_num = row_num;
	}
	public String getFile_seq() {
		return file_seq;
	}
	public void setFile_seq(String file_seq) {
		this.file_seq = file_seq;
	}
	public String getFile_sort() {
		return file_sort;
	}
	public void setFile_sort(String file_sort) {
		this.file_sort = file_sort;
	}
	public String getTitle() {
		return title;
	}
	public void setTitle(String title) {
		this.title = title;
	}
	public String getUser_cd() {
		return user_cd;
	}
	public void setUser_cd(String user_cd) {
		this.user_cd = user_cd;
	}
	public String getTrans_gb() {
		return trans_gb;
	}
	public void setTrans_gb(String trans_gb) {
		this.trans_gb = trans_gb;
	}
	public String getTrans_status() {
		return trans_status;
	}
	public void setTrans_status(String trans_status) {
		this.trans_status = trans_status;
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
	public String getFile_dir() {
		return file_dir;
	}
	public void setFile_dir(String file_dir) {
		this.file_dir = file_dir;
	}
	public String getVirus_chk_yn() {
		return virus_chk_yn;
	}
	public void setVirus_chk_yn(String virus_chk_yn) {
		this.virus_chk_yn = virus_chk_yn;
	}
	public String getCusinfo_chk_yn() {
		return cusinfo_chk_yn;
	}
	public void setCusinfo_chk_yn(String cusinfo_chk_yn) {
		this.cusinfo_chk_yn = cusinfo_chk_yn;
	}
	public String getInfo_trans_status() {
		return info_trans_status;
	}
	public void setInfo_trans_status(String info_trans_status) {
		this.info_trans_status = info_trans_status;
	}
	public String getIns_date() {
		return ins_date;
	}
	public void setIns_date(String ins_date) {
		this.ins_date = ins_date;
	}
	public String getRemote_dir() {
		return remote_dir;
	}
	public void setRemote_dir(String remote_dir) {
		this.remote_dir = remote_dir;
	}
	public String getSend_cd() {
		return send_cd;
	}
	public void setSend_cd(String send_cd) {
		this.send_cd = send_cd;
	}
	public String getRecevie_cd() {
		return recevie_cd;
	}
	public void setRecevie_cd(String recevie_cd) {
		this.recevie_cd = recevie_cd;
	}
	public String getRecevie_nm() {
		return recevie_nm;
	}
	public void setRecevie_nm(String recevie_nm) {
		this.recevie_nm = recevie_nm;
	}
	public String getSend_nm() {
		return send_nm;
	}
	public void setSend_nm(String send_nm) {
		this.send_nm = send_nm;
	}
	public String getCusinfo_yn() {
		return cusinfo_yn;
	}
	public void setCusinfo_yn(String cusinfo_yn) {
		this.cusinfo_yn = cusinfo_yn;
	}
	public String getCusinfo_chk_not() {
		return cusinfo_chk_not;
	}
	public void setCusinfo_chk_not(String cusinfo_chk_not) {
		this.cusinfo_chk_not = cusinfo_chk_not;
	}
	public String getFile_state() {
		return file_state;
	}
	public void setFile_state(String file_state) {
		this.file_state = file_state;
	}
	public String getFile_name() {
		return file_name;
	}
	public void setFile_name(String file_name) {
		this.file_name = file_name;
	}
	public String getFile_type() {
		return file_type;
	}
	public void setFile_type(String file_type) {
		this.file_type = file_type;
	}
	public String getFile_last_access() {
		return file_last_access;
	}
	public void setFile_last_access(String file_last_access) {
		this.file_last_access = file_last_access;
	}
	public String getFile_permission() {
		return file_permission;
	}
	public void setFile_permission(String file_permission) {
		this.file_permission = file_permission;
	}
	public String getFile_owner() {
		return file_owner;
	}
	public void setFile_owner(String file_owner) {
		this.file_owner = file_owner;
	}
	public String getFile_group() {
		return file_group;
	}
	public void setFile_group(String file_group) {
		this.file_group = file_group;
	}
	public String getLocation() {
		return location;
	}
	public void setLocation(String location) {
		this.location = location;
	}
	public String getHashcode() {
		return hashcode;
	}
	public void setHashcode(String hashcode) {
		this.hashcode = hashcode;
	}
	public String getDir_yn() {
		return dir_yn;
	}
	public void setDir_yn(String dir_yn) {
		this.dir_yn = dir_yn;
	}
	public String getSort__no() {
		return sort__no;
	}
	public void setSort__no(String sort__no) {
		this.sort__no = sort__no;
	}
	public String getTrans_gb_nm() {
		return trans_gb_nm;
	}
	public void setTrans_gb_nm(String trans_gb_nm) {
		this.trans_gb_nm = trans_gb_nm;
	}
	public String getSend_trans_status() {
		return send_trans_status;
	}
	public void setSend_trans_status(String send_trans_status) {
		this.send_trans_status = send_trans_status;
	}
	public String getRecevie_trans_status() {
		return recevie_trans_status;
	}
	public void setRecevie_trans_status(String recevie_trans_status) {
		this.recevie_trans_status = recevie_trans_status;
	}
	public String getTrans_status_nm() {
		return trans_status_nm;
	}
	public void setTrans_status_nm(String trans_status_nm) {
		this.trans_status_nm = trans_status_nm;
	}
	public String getReserve_trans_yn() {
		return reserve_trans_yn;
	}
	public void setReserve_trans_yn(String reserve_trans_yn) {
		this.reserve_trans_yn = reserve_trans_yn;
	}
	public String getIns_user_ip() {
		return ins_user_ip;
	}
	public void setIns_user_ip(String ins_user_ip) {
		this.ins_user_ip = ins_user_ip;
	}
	public String getFile_trans_finish() {
		return file_trans_finish;
	}
	public void setFile_trans_finish(String file_trans_finish) {
		this.file_trans_finish = file_trans_finish;
	}
	public String getSchd_ymd() {
		return schd_ymd;
	}
	public void setSchd_ymd(String schd_ymd) {
		this.schd_ymd = schd_ymd;
	}
	public String getSchd_time_h() {
		return schd_time_h;
	}
	public void setSchd_time_h(String schd_time_h) {
		this.schd_time_h = schd_time_h;
	}
	public String getSchd_time_m() {
		return schd_time_m;
	}
	public void setSchd_time_m(String schd_time_m) {
		this.schd_time_m = schd_time_m;
	}
	public String getSchd_proc_status() {
		return schd_proc_status;
	}
	public void setSchd_proc_status(String schd_proc_status) {
		this.schd_proc_status = schd_proc_status;
	}
	public String getApprovat_view_yn() {
		return approvat_view_yn;
	}
	public void setApprovat_view_yn(String approvat_view_yn) {
		this.approvat_view_yn = approvat_view_yn;
	}
	public String getSend_trans_error() {
		return send_trans_error;
	}
	public void setSend_trans_error(String send_trans_error) {
		this.send_trans_error = send_trans_error;
	}
	public String getRecevie_trans_errot() {
		return recevie_trans_errot;
	}
	public void setRecevie_trans_errot(String recevie_trans_errot) {
		this.recevie_trans_errot = recevie_trans_errot;
	}
	public String getDivide_sort() {
		return divide_sort;
	}
	public void setDivide_sort(String divide_sort) {
		this.divide_sort = divide_sort;
	}
	public String getDivide_nm() {
		return divide_nm;
	}
	public void setDivide_nm(String divide_nm) {
		this.divide_nm = divide_nm;
	}
	public String getDivide_trans_status() {
		return divide_trans_status;
	}
	public void setDivide_trans_status(String divide_trans_status) {
		this.divide_trans_status = divide_trans_status;
	}
	public String getApproval_state() {
		return approval_state;
	}
	public void setApproval_state(String approval_state) {
		this.approval_state = approval_state;
	}
	public String getFile_cnt() {
		return file_cnt;
	}
	public void setFile_cnt(String file_cnt) {
		this.file_cnt = file_cnt;
	}
	public String getRecevie_ip() {
		return recevie_ip;
	}
	public void setRecevie_ip(String recevie_ip) {
		this.recevie_ip = recevie_ip;
	}
	public String getCusinfo_cnt() {
		return cusinfo_cnt;
	}
	public void setCusinfo_cnt(String cusinfo_cnt) {
		this.cusinfo_cnt = cusinfo_cnt;
	}
	public String getFile_ext_sort() {
		return file_ext_sort;
	}
	public void setFile_ext_sort(String file_ext_sort) {
		this.file_ext_sort = file_ext_sort;
	}
	public String getFile_ext_nm() {
		return file_ext_nm;
	}
	public void setFile_ext_nm(String file_ext_nm) {
		this.file_ext_nm = file_ext_nm;
	}
	public String getFile_ext_size() {
		return file_ext_size;
	}
	public void setFile_ext_size(String file_ext_size) {
		this.file_ext_size = file_ext_size;
	}
	public String getFile_ext_dir() {
		return file_ext_dir;
	}
	public void setFile_ext_dir(String file_ext_dir) {
		this.file_ext_dir = file_ext_dir;
	}
	public String getFile_ext_depth() {
		return file_ext_depth;
	}
	public void setFile_ext_depth(String file_ext_depth) {
		this.file_ext_depth = file_ext_depth;
	}
	public String getFile_ext_delyn() {
		return file_ext_delyn;
	}
	public void setFile_ext_delyn(String file_ext_delyn) {
		this.file_ext_delyn = file_ext_delyn;
	}
	public String getDoc_title() {
		return doc_title;
	}
	public void setDoc_title(String doc_title) {
		this.doc_title = doc_title;
	}
	public String getDoc_cd() {
		return doc_cd;
	}
	public void setDoc_cd(String doc_cd) {
		this.doc_cd = doc_cd;
	}
	public String getTrans_cnt() {
		return trans_cnt;
	}
	public void setTrans_cnt(String trans_cnt) {
		this.trans_cnt = trans_cnt;
	}
	public String getRecevie_nm2() {
		return recevie_nm2;
	}
	public void setRecevie_nm2(String recevie_nm2) {
		this.recevie_nm2 = recevie_nm2;
	}
	public String getSend_nm2() {
		return send_nm2;
	}
	public void setSend_nm2(String send_nm2) {
		this.send_nm2 = send_nm2;
	}
	public String getSend_ip() {
		return send_ip;
	}
	public void setSend_ip(String send_ip) {
		this.send_ip = send_ip;
	}
	public String getSend_dir() {
		return send_dir;
	}
	public void setSend_dir(String send_dir) {
		this.send_dir = send_dir;
	}
	public String getSchd_seq() {
		return schd_seq;
	}
	public void setSchd_seq(String schd_seq) {
		this.schd_seq = schd_seq;
	}
	public String getFile_del_yn() {
		return file_del_yn;
	}
	public void setFile_del_yn(String file_del_yn) {
		this.file_del_yn = file_del_yn;
	}
	public String getFail_info() {
		return fail_info;
	}
	public void setFail_info(String fail_info) {
		this.fail_info = fail_info;
	}
	public String getDel_yn() {
		return del_yn;
	}
	public void setDel_yn(String del_yn) {
		this.del_yn = del_yn;
	}
	public String getUser_id() {
		return user_id;
	}
	public void setUser_id(String user_id) {
		this.user_id = user_id;
	}
	public String getFile_down() {
		return file_down;
	}
	public void setFile_down(String file_down) {
		this.file_down = file_down;
	}
	public String getLast_approval_user_cd() {
		return last_approval_user_cd;
	}
	public void setLast_approval_user_cd(String last_approval_user_cd) {
		this.last_approval_user_cd = last_approval_user_cd;
	}
	public String getSend_def_dir() {
		return send_def_dir;
	}
	public void setSend_def_dir(String send_def_dir) {
		this.send_def_dir = send_def_dir;
	}
	public String getRecevie_def_dir() {
		return recevie_def_dir;
	}
	public void setRecevie_def_dir(String recevie_def_dir) {
		this.recevie_def_dir = recevie_def_dir;
	}
	public String getUser_nm() {
		return user_nm;
	}
	public void setUser_nm(String user_nm) {
		this.user_nm = user_nm;
	}
	public String getRecevie_dir() {
		return recevie_dir;
	}
	public void setRecevie_dir(String recevie_dir) {
		this.recevie_dir = recevie_dir;
	}
	public String getSer_id() {
		return ser_id;
	}
	public void setSer_id(String ser_id) {
		this.ser_id = ser_id;
	}
	public String getSer_pw() {
		return ser_pw;
	}
	public void setSer_pw(String ser_pw) {
		this.ser_pw = ser_pw;
	}
	public String getSer_port() {
		return ser_port;
	}
	public void setSer_port(String ser_port) {
		this.ser_port = ser_port;
	}
	public String getSer_trans_gb() {
		return ser_trans_gb;
	}
	public void setSer_trans_gb(String ser_trans_gb) {
		this.ser_trans_gb = ser_trans_gb;
	}
	public String getSer_ip() {
		return ser_ip;
	}
	public void setSer_ip(String ser_ip) {
		this.ser_ip = ser_ip;
	}
	public String getFile_detect_code() {
		return file_detect_code;
	}
	public void setFile_detect_code(String file_detect_code) {
		this.file_detect_code = file_detect_code;
	}
	public String getFile_detect_info() {
		return file_detect_info;
	}
	public void setFile_detect_info(String file_detect_info) {
		this.file_detect_info = file_detect_info;
	}
	public String getFile_detect_gb() {
		return file_detect_gb;
	}
	public void setFile_detect_gb(String file_detect_gb) {
		this.file_detect_gb = file_detect_gb;
	}
	public String getVirus_cnt() {
		return virus_cnt;
	}
	public void setVirus_cnt(String virus_cnt) {
		this.virus_cnt = virus_cnt;
	}
	public String getDown_yn() {
		return down_yn;
	}
	public void setDown_yn(String down_yn) {
		this.down_yn = down_yn;
	}
	public String getSvr_file_path() {
		return svr_file_path;
	}
	public void setSvr_file_path(String svr_file_path) {
		this.svr_file_path = svr_file_path;
	}
	public String getAgent_file_path() {
		return agent_file_path;
	}
	public void setAgent_file_path(String agent_file_path) {
		this.agent_file_path = agent_file_path;
	}
	public String getAgent_home_dir() {
		return agent_home_dir;
	}
	public void setAgent_home_dir(String agent_home_dir) {
		this.agent_home_dir = agent_home_dir;
	}
	public String getRecevie_owner() {
		return recevie_owner;
	}
	public void setRecevie_owner(String recevie_owner) {
		this.recevie_owner = recevie_owner;
	}
	public String getDetect_cnt() {
		return detect_cnt;
	}
	public void setDetect_cnt(String detect_cnt) {
		this.detect_cnt = detect_cnt;
	}
	public String getDir_nm() {
		return dir_nm;
	}
	public void setDir_nm(String dir_nm) {
		this.dir_nm = dir_nm;
	}
	public String getFile_result() {
		return file_result;
	}
	public void setFile_result(String file_result) {
		this.file_result = file_result;
	}
	public String getSend_file_dir() {
		return send_file_dir;
	}
	public void setSend_file_dir(String send_file_dir) {
		this.send_file_dir = send_file_dir;
	}
	
}
