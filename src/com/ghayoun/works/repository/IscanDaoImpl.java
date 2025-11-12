package com.ghayoun.works.repository;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.springframework.orm.ibatis.support.SqlMapClientDaoSupport;
import com.ghayoun.common.util.CommonUtil;
import com.ghayoun.works.domain.AttachBean;

public class IscanDaoImpl extends SqlMapClientDaoSupport implements IscanDao{

	@Override
	public Map<String, Object> setCusInfoInsert(Map<String, String> map) {
		
		Map<String, Object> p_map = new HashMap<String, Object>();
		p_map.put("file_seq", CommonUtil.isNull(map.get("FILE_SEQ")));
		p_map.put("file_sort", CommonUtil.isNull(map.get("FILE_SORT")));
		p_map.put("file_detect_code", CommonUtil.isNull(map.get("FILE_DETECT_CODE")));
		p_map.put("file_detect_info", CommonUtil.isNull(map.get("FILE_DETECT_INFO")));
		p_map.put("file_detect_yn", CommonUtil.isNull(map.get("FILE_DETECT_YN")));
		p_map.put("file_detect_cnt", CommonUtil.isNull(map.get("FILE_DETECT_CNT")));
		
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spIscanCusinfoInsProc", p_map);
		
		return p_map;
	}

	@Override
	public int setCusInfoChkYnUpdate(Map<String, String> map) {
		
		return getSqlMapClientTemplate().update("WORKS.cusinfoChkUpdate", map);
	}

	@SuppressWarnings("unchecked")
	@Override
	public List<AttachBean> getIscanFileList(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.iscanFileList", map);
	}

	@Override
	public String getFileSort(Map<String, String> map) {
		
		return (String) getSqlMapClientTemplate().queryForObject("WORKS.iscanGetFileSort", map);
	}

	@Override
	public int setUnZipFileInsert(Map<String, String> map) {
		
		return getSqlMapClientTemplate().update("WORKS.fileZipExtract", map);
	}

	@Override
	public int getFileExtractSeq(Map<String, String> map) {
		
		return (int) getSqlMapClientTemplate().queryForObject("WORKS.fileExtractSeq", map);
	}
	
	@Override
	public int setAttachFileInfoEncYnUpdate(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.fileInfoEncYnUpdate", map);
	}

	@Override
	public int setFileExtEncYnUpdate(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.fileExtEncYnUpdate", map);
	}

	@Override
	public int getFileCusinfoDetectCnt(Map<String, Object> map) {
		
		return (int) getSqlMapClientTemplate().queryForObject("WORKS.fileCusinfoDetectCnt", map);
	}
	
	@Override
	public int setDetectInsert(Map<String, String> map) {
		
		return getSqlMapClientTemplate().update("WORKS.fileDetectInsert", map);
	}

	@Override
	public int setVirusChkYnUpdate(Map<String, String> map) {
		
		return getSqlMapClientTemplate().update("WORKS.virusChkUpdate", map);
	}
}
