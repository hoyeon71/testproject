package com.ghayoun.works.repository;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.springframework.orm.ibatis.support.SqlMapClientDaoSupport;

import com.ghayoun.common.util.CommonUtil;
import com.ghayoun.works.domain.AttachBean;
import com.ghayoun.works.domain.ServerBean;

public class AttachDaoImpl extends SqlMapClientDaoSupport implements AttachDao{

	protected final Log logger = LogFactory.getLog(getClass());

	@Override
	@SuppressWarnings("unchecked")
	public List<AttachBean> getUploadFileList(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.attachFileInfoList", map);
	}

	@Override
	public int setFileUpload(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.attachDocFileInsert", map);
	}

	@Override
	public Map<String, Object> setFileInfoUpload(Map<String, Object> map) {
		
		Map<String, Object> p_map = new HashMap<String, Object>();
		
		p_map.put("send_trans_status", 		CommonUtil.isNull(map.get("SEND_TRANS_STATUS")));
		p_map.put("recevie_trans_status", 	CommonUtil.isNull(map.get("RECEVIE_TRANS_STATUS")));
		p_map.put("file_seq", 				CommonUtil.isNull(map.get("FILE_SEQ")));
		p_map.put("file_nm", 				CommonUtil.isNull(map.get("FILE_NM")));
		p_map.put("file_size", 				CommonUtil.isNull(map.get("FILE_SIZE")));
		p_map.put("send_cd", 				CommonUtil.isNull(map.get("SEND_CD")));
		p_map.put("send_dir", 				CommonUtil.isNull(map.get("SEND_DIR")));
		p_map.put("send_def_dir", 			CommonUtil.isNull(map.get("SEND_DEF_DIR")));
		p_map.put("file_sort", 				CommonUtil.isNull(map.get("FILE_SORT")));
		p_map.put("recevie_cd", 			CommonUtil.isNull(map.get("RECEVIE_CD")));
		p_map.put("recevie_dir", 			CommonUtil.isNull(map.get("RECEVIE_DIR")));
		p_map.put("recevie_def_dir", 		CommonUtil.isNull(map.get("RECEVIE_DEF_DIR")));
		p_map.put("svr_file_path", 			CommonUtil.isNull(map.get("SVR_FILE_PATH")));
		p_map.put("agent_file_path", 		CommonUtil.isNull(map.get("AGENT_FILE_PATH")));
		p_map.put("recevie_owner", 			CommonUtil.isNull(map.get("recevie_owner")));
		p_map.put("file_permission", 		CommonUtil.isNull(map.get("FILE_PERMISSION")));
		
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spFileTransInfoProc", p_map);
		
		return p_map;
	}
	
	@Override
	public int setFileDel(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.attachDocFileDelete", map);
	}

	@Override
	public int setFileUpdate(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.attachDocFileUpdate", map);
	}

	@Override
	@SuppressWarnings("unchecked")
	public List<AttachBean> getAttachList(Map<String, Object> map) {
		return getSqlMapClientTemplate().queryForList("WORKS.attachList", map);
	}

	@Override
	public String getAttachSeq() {
		String attachSeq = (String) getSqlMapClientTemplate().queryForObject("WORKS.attachSeq");
		
		return attachSeq;
	}
	
	@Override
	public String getAttachCurrentSeq() {
		String attachSeq = (String) getSqlMapClientTemplate().queryForObject("WORKS.attachCurrentSeq");
		
		return attachSeq;
	}

	@Override
	public int getAttachSortSeq(Map<String, Object> map) {
		int attachSortSeq = (Integer) getSqlMapClientTemplate().queryForObject("WORKS.attachSortSeq", map);
		
		return attachSortSeq;
	}

	@Override
	@SuppressWarnings("unchecked")
	public List<AttachBean> getAttachDetail(Map<String, Object> map) {
		return getSqlMapClientTemplate().queryForList("WORKS.attachFileDetail", map);
	}

	@Override
	public int setFileInfoDel(Map<String, Object> map) {
		return getSqlMapClientTemplate().update("WORKS.attachDocFileInfoDelete", map);
	}

	@Override
	@SuppressWarnings("unchecked")
	public List<AttachBean> getAttachInfoDetail(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.attachFileInfoDetail", map);
	}

	@Override
	@SuppressWarnings("unchecked")
	public List<AttachBean> getAttachFileInfoList(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.attachFileInfoListApp", map);
	}

	@Override
	@SuppressWarnings("unchecked")
	public List<AttachBean> getAttachTransList(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.attachTransList", map);
	}

	@Override
	public int setAttachTransRateUpdate(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.attachTransRate", map);
	}

	// 파일 send, recevie status 업데이트
	@Override
	public int setAttachFileTransStatusUpdate(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.attachInfoTransStatus", map);
	}
	// 파일 업로드 완료 처리
	@Override
	public int setAttachTransStatusUpdate(Map<String, Object> map){
		
		return getSqlMapClientTemplate().update("WORKS.attachTransStatus", map);
	}

	@SuppressWarnings("unchecked")
	@Override
	public List<AttachBean> getUserRecevieList(Map<String, Object> map) {

		return getSqlMapClientTemplate().queryForList("WORKS.recevieUserList", map);
	}

	@SuppressWarnings("unchecked")
	@Override
	public List<AttachBean> getUserRecevieFileList(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.recevieUserFileList", map);
	}

	@SuppressWarnings("unchecked")
	@Override
	public List<AttachBean> getAttachFileExtList(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.attachFileExtList", map);
	}

	@SuppressWarnings("unchecked")
	@Override
	public List<ServerBean> getServerConnectInfo(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.serverTransInfo", map);
	}

	@Override
	public int getAttachFileDownMaxSeq(Map<String, Object> map) {
		return (int) getSqlMapClientTemplate().queryForObject("WORKS.fileDownloadMaxSeq", map);
	}

	@Override
	public int setAttachFileDownInsert(Map<String, Object> map) {
		return getSqlMapClientTemplate().update("WORKS.fileDownloadInsert", map);
	}

	@Override
	public int setAttachFileExtDelYnUpdate(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.fileExtDelYnUpdate", map);
	}

	@Override
	public int setfileTransFailInsert(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.fileTransFailInsert", map);
	}

	@Override
	public int setfileApprovalStateUpdate(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.fileApprovalStateUpdate", map);
	}

	@Override
	public String getUserIpTerSeq(Map<String, Object> map) {
		
		return (String) getSqlMapClientTemplate().queryForObject("WORKS.userIpTerSeq", map);
	}

	@Override
	public int setFileTransCopy(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.fileTransCopy", map);
	}

	@Override
	public int setFileTransInfoCopy(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.fileTransInfoCopy", map);
	}

	@SuppressWarnings("unchecked")
	@Override
	public List<AttachBean> getFileCopyList(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.fileCopyList", map);
	}

	@Override
	public int setFileTransInfoUpdate(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.fileTransInfoUpdate", map);
	}

	@Override
	public int setFileTransUpdate(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.fileTransUpdate", map);
	}
	
	@Override
	public int fileTransInfoUpdate(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.fileTransInfoUpdate", map);
	}

	@Override
	public Map<String, Object> setFileTransReserveInsert(Map<String, Object> map) {
		
		Map<String, Object> p_map = new HashMap<String, Object>();
		
		p_map.put("file_seq", CommonUtil.isNull(map.get("FILE_SEQ")));
		p_map.put("schd_ymd", CommonUtil.isNull(map.get("SCHD_YMD")));
		p_map.put("schd_time_h", CommonUtil.isNull(map.get("SCHD_TIME_H")));
		p_map.put("schd_time_m", CommonUtil.isNull(map.get("SCHD_TIME_M")));
		p_map.put("schd_seq", CommonUtil.isNull(map.get("SCHD_SEQ")));
		p_map.put("schd_proc_status", CommonUtil.isNull(map.get("SCHD_PROC_STATUS")));
		
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spFileTransReserveProcc", p_map);
		
		return p_map;
	}

	@Override
	public int setFileTransReserveDelete(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().delete("WORKS.fileTransReserveDelete", map);
	}

	@Override
	public int getFileTransReserveSeq() {
		
		return (int) getSqlMapClientTemplate().queryForObject("WORKS.fileTransReserveSeq");
	}

	@SuppressWarnings("unchecked")
	@Override
	public List<AttachBean> getFileTransReserveList(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.fileTransReserve", map);
	}

	@Override
	public int setFileTransReserveYnUpdate(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.fileTransReserveYnUPdate", map);
	}

	@SuppressWarnings("unchecked")
	@Override
	public List<AttachBean> getFileTransReserveSendList(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.fileTransReserveSendList", map);
	}

	@Override
	public int setFileTransSchdStatusUpdate(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.fileTransSchdStatusUpdate", map);
	}

	@SuppressWarnings("unchecked")
	@Override
	public List<AttachBean> getFileTransReserveSendGroupList(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.fileTransReserveSendGroupList", map);
	}

	@Override
	public String getFileTransReserveYn(Map<String, Object> map) {
		
		return (String) getSqlMapClientTemplate().queryForObject("WORKS.fileTransReserveYn", map);
	}

	@SuppressWarnings("unchecked")
	@Override
	public List<AttachBean> getFileTransFailList(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.fileTransFailList", map);
	}
	
	@SuppressWarnings("unchecked")
	@Override
	public List<AttachBean> getFileTransFailInfo(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.fileTrasnFailInfo", map);
	}

	@SuppressWarnings("unchecked")
	@Override
	public List<AttachBean> getExpiringFileList(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.expiringFileList", map);
	}
	
	@SuppressWarnings("unchecked")
	@Override
	public List<AttachBean> getExpiringList(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.expiringList", map);
	}
	
	@Override
	public int setFileInfoDelAll(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.attachDocFileInfoAllDelete", map);
	}
	
	@Override
	public int setFileApprovalViewYn(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.fileApprovalViewYn", map);
	}

	@Override
	public int getFileApprovalViewYnCnt(Map<String, Object> map) {
		
		return (int) getSqlMapClientTemplate().queryForObject("WORKS.approvalViewYnCnt", map);
	}

	@Override
	public int getFileCusinfoTotalCnt(Map<String, Object> map) {
		
		return (int) getSqlMapClientTemplate().queryForObject("WORKS.fileCusinfoTotalCnt", map);
	}

	@Override
	public int setFileTransDownInfoUpdate(Map<String, String> map) {
		
		return getSqlMapClientTemplate().update("WORKS.fileTransDownInfoUpdate", map);
	}
	
	@SuppressWarnings("unchecked")
	@Override
	public List<AttachBean> getAdminAttachList(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.adminAttachList", map);
	}
	
	@SuppressWarnings("unchecked")
	@Override
	public List<AttachBean> getTargetTransList(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.targetTransList", map);
	}
	
	@Override
	public String getFileSizeCheck(Map<String, Object> map) {
		
		return (String) getSqlMapClientTemplate().queryForObject("WORKS.getFileSizeCheck", map);
	}
	
	@Override
	public String getFileFbWordDetectCnt(Map<String, Object> map) {
		
		return (String) getSqlMapClientTemplate().queryForObject("WORKS.fileFbWordDetectCnt", map);
	}
	
	@Override
	@SuppressWarnings("unchecked")
	public List<AttachBean> getAttachFileWhiteList(Map<String, Object> map) {
		return getSqlMapClientTemplate().queryForList("WORKS.attachFileWhiteList", map);
	}
	@Override
	@SuppressWarnings("unchecked")
	public List<AttachBean> getAttachFileWhiteList2(Map<String, Object> map) {
		return getSqlMapClientTemplate().queryForList("WORKS.attachFileWhiteList2", map);
	}
}
