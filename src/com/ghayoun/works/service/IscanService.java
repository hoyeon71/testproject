package com.ghayoun.works.service;

import java.util.List;
import java.util.Map;
import com.ghayoun.works.domain.AttachBean;

public interface IscanService {

	public List<AttachBean> getIscanFileList(Map<String, Object> map);
	public Map<String, Object> setCusInfoInsert(Map<String, String> map);
	public int setCusInfoChkYnUpdate(Map<String, String> map);
	public String getFileSort(Map<String, String> map);
	public int setUnZipFileInsert(Map<String, String> map);
	public int setAttachFileInfoEncYnUpdate(Map<String, Object> map);
	public int setFileExtEncYnUpdate(Map<String, Object> map);
	public int getFileCusinfoDetectCnt(Map<String, Object> map);
	public Map<String, String> setDetectInsert(Map<String, String> map);
	public int setVirusChkYnUpdate(Map<String, String> map);
}
