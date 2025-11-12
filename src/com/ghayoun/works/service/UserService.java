package com.ghayoun.works.service;

import java.io.*;
import java.util.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import com.ghayoun.common.util.CommonUtil;
import com.ghayoun.works.domain.*;

public interface UserService extends Serializable{
	
	public void autoLogin(HttpServletRequest req, String user_id) throws ServletException, IOException, Exception;

	public UserBean dGetUserLogin(Map map);
	
	public UserBean dGetUserDetail(Map map);
	
	public UserBean dGetUserGroupDetail(Map map);
	
	public List<UserBean> dGetUserDetailList(Map map);
	
	public List<UserBean> dGetUserGroupDetailList(Map map);
	
	public List<UserBean> dGetUserList(Map map);
	
	public List<UserBean> dGetActPlanUserList(Map map);
	
	public List<UserBean> dGetApprovalUserList(Map map);
	
	public List<UserBean> dGetDeptUserList(Map map);
	
	public List<CommonBean> dGetNoAuth(Map map);
	
	public List<UserBean> dGetUserLoginList(Map map);
	
	public List<CommonBean> dGetGroupExcelInfo(Map map);
	
	public List<UserBean> dGetGroupAgentList(Map map);
	
	public CommonBean dGetUserMsgChkCnt(Map map);
	
	public List<UserBean> dGetUserMsgList(Map map);
	
	public List<UserBean> dGetUserListTotal(Map map);
	
	//대메뉴 구분 값을 DB에서 가져오기 위해 사용
	public List<CommonBean> dGetTopMenuList(Map map);
	
	//시스템구분 값을 DB에서 가져오기 위해 사용
	public List<CommonBean> dGetSystemMenuList(Map map);
	
	//업무구분 값을 DB에서 가져오기 위해 사용
	public List<CommonBean> dGetWorkMenuList(Map map);
	
	//procedure
	public Map dPrcUser(Map map) throws Exception;
	
	public Map dPrcNoAuth(Map map) throws Exception;
	
	public Map dPrcLogin(Map map) throws Exception;
	
	public Map dPrcUserMsgPrc(Map map) throws Exception;
	
	public CommonBean dGetCheckHeadApprovalCnt(Map map);
}
	
	
