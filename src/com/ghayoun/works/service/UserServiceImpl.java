package com.ghayoun.works.service;

import java.io.*;
import java.util.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.works.domain.*;
import com.ghayoun.common.util.*;
import com.ghayoun.works.repository.*;

public class UserServiceImpl implements UserService {
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private WorksDao worksDao;
	public void setWorksDao(WorksDao worksDao) {
		this.worksDao = worksDao;
	}
	private WorksPrcDao worksPrcDao;
	public void setWorksPrcDao(WorksPrcDao worksPrcDao) {
		this.worksPrcDao = worksPrcDao;
	}
    
    public void autoLogin(HttpServletRequest req, String user_id)
										throws ServletException, IOException, Exception{
		Map<String, Object> paramMap = CommonUtil.collectParameters(req);
		
		paramMap.put("user_id", user_id);
		
		UserBean bean = worksDao.dGetUserLogin(paramMap);
		
		if( bean != null ){
			CommonUtil.setSession(req, bean);
		}
		
	}
    
	public UserBean dGetUserLogin(Map map){
		return worksDao.dGetUserLogin(map);
	}
	
	public UserBean dGetUserDetail(Map map){
		return worksDao.dGetUserDetail(map);
	}
	
	public UserBean dGetUserGroupDetail(Map map){
		return worksDao.dGetUserGroupDetail(map);
	}
	
	public List<UserBean> dGetUserList(Map map){
		return worksDao.dGetUserList(map);
	}
	
	public List<UserBean> dGetActPlanUserList(Map map){
		return worksDao.dGetActPlanUserList(map);
	}
	
	
	public List<UserBean> dGetApprovalUserList(Map map){
		return worksDao.dGetApprovalUserList(map);
	}
	
	public List<UserBean> dGetDeptUserList(Map map){
		return worksDao.dGetDeptUserList(map);
	}
	
	public List<CommonBean> dGetNoAuth(Map map){
		return worksDao.dGetNoAuth(map);
	}
	
	public List<UserBean> dGetUserLoginList(Map map){
		return worksDao.dGetUserLoginList(map);
	}
	
	public List<CommonBean> dGetGroupExcelInfo(Map map){
		return worksDao.dGetGroupExcelInfo(map);
	}
	
	public List<UserBean> dGetGroupAgentList(Map map){
		return worksDao.dGetGroupAgentList(map);
	}
	
	public CommonBean dGetUserMsgChkCnt(Map map){
		return worksDao.dGetUserMsgChkCnt(map);
	}
	
	public List<UserBean> dGetUserMsgList(Map map){
		return worksDao.dGetUserMsgList(map);
	}
	
	public List<UserBean> dGetUserListTotal(Map map){
		return worksDao.dGetUserListTotal(map);
	}
	
	public List<CommonBean> dGetTopMenuList(Map map){
		return worksDao.dGetTopMenuList(map);
	}
	
	public List<CommonBean> dGetSystemMenuList(Map map){
		return worksDao.dGetSystemMenuList(map);
	}
	
	public List<CommonBean> dGetWorkMenuList(Map map){
		return worksDao.dGetWorkMenuList(map);
	}
	
	public List<UserBean> dGetUserDetailList(Map map){
		return worksDao.dGetUserDetailList(map);
	}
	
	public List<UserBean> dGetUserGroupDetailList(Map map){
		return worksDao.dGetUserGroupDetailList(map);
	}
	
	//procedure
	public synchronized Map dPrcUser(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		String flag = CommonUtil.isNull(map.get("flag"));
		try{
			//String user_pw = CommonUtil.isNull(map.get("user_pw"));
			//if(!"".equals(user_pw)) map.put("user_pw",CommonUtil.getSha256(user_pw));
			
			//사용자 서버(단독) -> 서버 추가
			if("add_server_user".equals(map.get("flag")) || "del_server_user".equals(map.get("flag"))){
				
				System.out.println(map);
				
				Map<String,String> reMap = new HashMap<String,String>();
				
				String agent_name[] =  CommonUtil.isNull(map.get("agent_name")).split(",");
				reMap.put("flag", CommonUtil.isNull(map.get("flag")));
				
				for(int i=0;i<agent_name.length;i++){
					
					reMap.put("agent_name", agent_name[i]);
					reMap.put("user_cd", 	CommonUtil.isNull(map.get("user_cd")));
					reMap.put("ss_user_cd", CommonUtil.isNull(map.get("ss_user_cd")));
					reMap.put("ss_user_ip", CommonUtil.isNull(map.get("ss_user_ip")));
					
					rMap = worksPrcDao.dPrcUser(reMap);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				}
			}else {
//				map.put("user_hp",CommonUtil.toCrypEnc(CommonUtil.isNull(map.get("user_hp"))) );
				map.put("user_email",CommonUtil.toCrypEnc(CommonUtil.isNull(map.get("user_email"))) );
				map.put("user_phone",CommonUtil.toCrypEnc(CommonUtil.isNull(map.get("user_phone"))) );
				
				String user_hp = CommonUtil.isNull(map.get("user_hp"));
				String user_hp_2 = "";
				
				if(!user_hp.equals("")) {
					if(user_hp.length() == 10) {
						user_hp_2 += user_hp.substring(0,3);
						user_hp_2 += "-";
						user_hp_2 += user_hp.substring(3,6);
						user_hp_2 += "-";
						user_hp_2 += user_hp.substring(6,10);
					}else if(user_hp.length() == 11)  {
						user_hp_2 += user_hp.substring(0,3);
						user_hp_2 += "-";
						user_hp_2 += user_hp.substring(3,7);
						user_hp_2 += "-";
						user_hp_2 += user_hp.substring(7,11);
					}else {
						user_hp_2 += user_hp;
					}
				}
				
				map.put("user_hp",CommonUtil.toCrypEnc(user_hp_2));
				
				rMap = worksPrcDao.dPrcUser(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}
		
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public synchronized Map dPrcNoAuth(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		try{
			rMap = worksPrcDao.dPrcUser(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
		
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public Map dPrcLogin(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		try{
			rMap = worksPrcDao.dPrcUser(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
		
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public synchronized Map dPrcUserMsgPrc(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		try{
			rMap = worksPrcDao.dPrcUserMsgPrc(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
		
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public CommonBean dGetCheckHeadApprovalCnt(Map map){
		return worksDao.dGetCheckHeadApprovalCnt(map);
	}
	
}
