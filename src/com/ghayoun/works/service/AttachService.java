package com.ghayoun.works.service;

import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

import com.ghayoun.works.domain.AttachBean;
import com.ghayoun.works.domain.ServerBean;

public interface AttachService{
	
	public List<AttachBean> getUploadFileList(Map<String, Object> map);
	public Map<String, String> setFileUpload(Map<String, Object> map, AttachBean att, HttpServletRequest req) throws Exception;
	public Map<String, String> setFileDel(Map<String, Object> map, HttpServletRequest req) throws Exception;
	public Map<String, String> setFileUpdate(Map<String, Object> map, HttpServletRequest req) throws Exception;
	public List<AttachBean> getAttachList(Map<String, Object> map);
	public List<AttachBean> getAttachDetail(Map<String, Object> map);
	public Map<String, String> setOneFileDel(Map<String, Object> map, HttpServletRequest req) throws Exception;
	public List<AttachBean> getAttachFileInfoList(Map<String, Object> map);
	public List<AttachBean> getSftpRemoteFileList(Map<String, Object> map);
	public List<AttachBean> getRemoteFileList(Map<String, Object> map);
	public Map<String, String> setFileTransferApp(Map<String, Object> map, HttpServletRequest req) throws Exception;
	public boolean setFileUpload(Map<String, Object> map) throws Exception;
	public boolean setFileInfoUpload(Map<String, Object> map) throws Exception;
	public List<AttachBean> getAttachTransList(Map<String, Object> map) throws Exception;
	public int setAttachFileTransStatusUpdate(Map<String, Object> map) throws Exception;
	public Map<String, String> setAttachTransStatusUpdate(Map<String, Object> map) throws Exception;
	public Map<String, String> setAttachTrans(Map<String, Object> map) throws Exception;
	public List<AttachBean> getUserRecevieList(Map<String, Object> map);
	public List<AttachBean> getUserRecevieFileList(Map<String, Object> map);
	public List<AttachBean> getAttachFileExtList(Map<String, Object> map);
	public List<ServerBean> getServerConnectInfo(Map<String, Object> map);
	public int setAttachFileDownInsert(Map<String, Object> map);
	public int setfileTransFailInsert(Map<String, Object> map);
	public int setfileApprovalStateUpdate(Map<String, Object> map);
	public Map<String, String> setFileTransCopy(Map<String, Object> map, HttpServletRequest req) throws Exception;
	public List<AttachBean> getFileCopyList(Map<String, Object> map);
	public int setFileTransInfoUpdate(Map<String, Object> map) throws Exception;
	public Map<String, String> setFileTransInfoDown(Map<String, Object> map, HttpServletRequest req) throws Exception;
	public int setFileTransUpdate(Map<String, Object> map);
	public Map<String, String> setFileTransReserveInsert(Map<String, Object> map);
	public Map<String, String> setFileTransReserveDelete(Map<String, Object> map);
	public List<AttachBean> getFileTransReserveList(Map<String, Object> map);
	public void setFileTransReserveSend(Map<String, Object> map);
	public String getFileTransReserveYn(Map<String, Object> map);
	public int setFileTransSchdStatusUpdate(Map<String, Object> map);
	public List<AttachBean> getFileTransFailList(Map<String, Object> map);
	public Map<String, String> setReTransSend(Map<String, Object> map);
	public List<AttachBean> getFileTransFailInfo(Map<String, Object> map);
	public void setExpiringFileDel(Map<String, Object> map);
	public Map<String, String> setOneFileDelAll(Map<String, Object> map, HttpServletRequest req) throws Exception;
	public int setFileApprovalViewYn(Map<String, Object> map);
	public int getFileApprovalViewYnCnt(Map<String, Object> map);
	public void getExpiringList(Map<String, Object> map);
	public List<AttachBean> getAdminAttachList(Map<String, Object> map);
	public String getFileSizeCheck(Map<String, Object> map);
	public boolean setItmsDbInsert(Map<String, Object> map);
	public String getFileFbWordDetectCnt(Map<String, Object> map);
	public List<AttachBean> getAttachFileWhiteList(Map<String, Object> map);
	public List<AttachBean> getAttachFileWhiteList2(Map<String, Object> map);
	public Map<String, String> setFileInfoUpload2(Map<String, Object> mapUpdate) throws Exception;
	public String getAttachCurrentSeq();
	public int fileTransInfoUpdate(Map<String, Object> map) throws Exception;
}
