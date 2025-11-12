package com.ghayoun.works.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import com.ghayoun.works.domain.AttachBean;
import com.ghayoun.works.repository.IscanDao;

public class IscanServiceImpl implements IscanService{

	protected final Log logger = LogFactory.getLog(getClass());
	
	private IscanDao iscanDao;
	public void setIscanDao(IscanDao iscanDao){
		this.iscanDao = iscanDao;
	}
	
	@Override
	public Map<String, Object> setCusInfoInsert(Map<String, String> map) {
		
		return iscanDao.setCusInfoInsert(map);
	}
	
	@Override
	public int setCusInfoChkYnUpdate(Map<String, String> map) {
		
		return iscanDao.setCusInfoChkYnUpdate(map);
	}
	
	@Override
	public String getFileSort(Map<String, String> map) {
		
		return iscanDao.getFileSort(map);
	}
	
	@Override
	public int setUnZipFileInsert(Map<String, String> map) {
		
		map.put("FILE_EXT_SORT", String.valueOf(iscanDao.getFileExtractSeq(map)));
		
		return iscanDao.setUnZipFileInsert(map);
	}

	@Override
	public List<AttachBean> getIscanFileList(Map<String, Object> map) {
		
		return iscanDao.getIscanFileList(map);
	}

	@Override
	public int setAttachFileInfoEncYnUpdate(Map<String, Object> map) {
	
		return iscanDao.setAttachFileInfoEncYnUpdate(map);
	}

	@Override
	public int setFileExtEncYnUpdate(Map<String, Object> map) {
		
		return iscanDao.setFileExtEncYnUpdate(map);
	}

	@Override
	public int getFileCusinfoDetectCnt(Map<String, Object> map) {
		
		return iscanDao.getFileCusinfoDetectCnt(map);
	}
	
	@Override
	public Map<String, String> setDetectInsert(Map<String, String> map) {
		
		Map<String, String> paramMap = new HashMap<String, String>();
		int result = 0;
		
		try{
			
			result = iscanDao.setDetectInsert(map);
			
			if(result > 0){
				paramMap.put("r_code", "1");
				paramMap.put("r_msgcode", "DEBUG.01");
			}else{
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
		}catch(Exception e){
			e.getMessage();
		}
		
		return paramMap;
	}

	@Override
	public int setVirusChkYnUpdate(Map<String, String> map) {
		
		return iscanDao.setVirusChkYnUpdate(map);
	}
}
