package com.ghayoun.works.service;

import java.io.*;
import java.util.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import com.ghayoun.works.domain.*;

public interface DocService extends Serializable{
	
	public List<ApprovalLineBean> dGetApprovalLineConfList(Map map);
	public List<ApprovalLineBean> dGetApprovalLineConfUserList(Map map);
	
	public List<DocBean> dGetMyDocList(Map map);
	
    public List<DocBean> dGetApprovalDocList(Map map);
    
    public List<ApprovalLineBean> dGetApprovalLineUserList(Map map);
    
    public DocBean dGetDocDetail(Map map);
    
    public List<DocBean> dGetMyDocCntList(Map map);

	public List<DocBean> dGetApprovalDocCntList(Map map);
	
	public List<DocBean> dGetDefJobDocCntList(Map map);
    
    //procedure
	public Map dPrcApprovalLineConf(Map map) throws Exception;
	
	public Map dPrcApprovalLineConfUser(Map map) throws Exception;
	
	public Map dPrcDoc(Map map) throws Exception;
	
	public Map dPrcDocApproval(Map map) throws Exception;
	
	public List<DocBean> dGetAttachApprovalList(Map map);
	
	public List<DocBean> dGetAttachTransferList(Map map);
	
	public List<DocBean> getDownFileList(Map map);
	
	public DocBean dGetDownloadFileName(Map map);
	
	public List<DocBean> getFileDetectList(Map map);
	
	public List<DocBean> dGetReportJob(Map map);
	
	public List<DocBean> dGetAllApprovalDocList(Map map);
	public List<DocBean> dGetJobStatList(Map map);
}
	
	
