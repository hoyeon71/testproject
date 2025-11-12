package com.ghayoun.works.service;

import java.io.*;
import java.util.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import com.ghayoun.common.util.CommonUtil;
import com.ghayoun.works.domain.*;

public interface AdminService extends Serializable{
	
	public List<CommonBean> dGetTopMenuList(Map map);
	public List<CommonBean> dGetSubMenuList(Map map);
	public List<CommonBean> dGetSystemMenuList(Map map);
	public List<CommonBean> dGetWorkMenuList(Map map);
	
	//procedure
	public Map dPrcDept(Map map) throws Exception;
	
	public Map dPrcGroup(Map map) throws Exception;
	
	public Map dPrcDuty(Map map) throws Exception;
	
	public Map dPrcCustomCode(Map map) throws Exception;
	
	public Map dPrcCustomCode_com_svr(Map map) throws Exception;
	
	public Map getExcelCustomCodeList(Map map) throws Exception;
	
	public Map dPrcCalDate(Map map) throws Exception;
	
	public Map dPrcSshOwner(Map map) throws Exception;
	
	public Map dPrcAgent(Map map) throws Exception;
	
	public Map dPrcOwners(Map map) throws Exception; //21.07.05 관리자-작업설정관리-계정관리 페이지 추가
	
	public Map dPrcTopMenu(Map map) throws Exception; //21.08.19 환경설정-솔루션설정-메뉴관리-상위메뉴
	public Map dPrcSubMenu(Map map) throws Exception; //21.08.19 환경설정-솔루션설정-메뉴관리-하위메뉴
	public Map dPrcSystemMenu(Map map) throws Exception; //21.12.29 환경설정-솔루션설정-메뉴관리-시스템메뉴
	public Map dPrcWorkMenu(Map map) throws Exception; //22.01.24 환경설정-솔루션설정-메뉴관리-업무메뉴
	
	public Map dPrcDirCommon(Map map) throws Exception;
	
	public Map dPrcUsers(Map map) throws Exception;
	
	public List dGetNewDayYnList(Map map) throws Exception;
	
	public Map dPrcLog(Map map) throws Exception; //22.07.06 send log
}
	
	
