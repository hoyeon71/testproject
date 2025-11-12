package com.ghayoun.works.service;

import java.io.*;
import java.util.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import com.ghayoun.common.util.CommonUtil;
import com.ghayoun.common.util.DefaultServiceException;
import com.ghayoun.works.domain.*;

public interface MBoardService extends Serializable{
	
	public List<MBoardBean> dGetMBoardCodeList(Map map);
    public List<MBoardBean> dGetMBoardCodeMList(Map map);
    public List<MBoardBean> dGetMBoardCodeBList(Map map);
    
    public List<MBoardBean> dGetMBoardFileList(Map map);
    public List<MBoardBean> dGetMBoardList(Map map);
    
//procedure
	
	
	public Map dPrcMBoardCodeM(Map map) throws Exception;
	
	public Map dPrcMBoardCodeB(Map map) throws Exception;
	
	
	public Map dPrcMBoard(Map map) throws Exception;
}
	
	
