package com.ghayoun.works.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;

import com.ghayoun.common.util.AesCrypto;
import com.ghayoun.common.util.CommonUtil;
import com.ghayoun.works.domain.ServerBean;
import com.ghayoun.works.repository.ServerDao;

public class ServerServiceImpl implements ServerService{

	protected final Log logger = LogFactory.getLog(getClass());
	
	private ServerDao serverDao;
	public void setServerDao(ServerDao serverDao){
		this.serverDao = serverDao;
	}
	
	@Override
	public List<ServerBean> getServerList(Map<String, Object> map) {
		return serverDao.getServerList(map);
	}

	@Override
	public Map<String, String> setServerInsert(Map<String, Object> map, HttpServletRequest req) throws Exception {
		
		Map<String, String> paramMap = new HashMap<String, String>();
		
		try{
			
			String user_cd = CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD"));
			String ser_id = CommonUtil.isNull(map.get("SER_ID"));
			String ser_pw = CommonUtil.isNull(map.get("SER_PW"));
			String ser_ip = CommonUtil.isNull(map.get("SER_IP"));
			
			logger.debug("ser_id:"+ser_id);
			logger.debug("ser_pw:"+ser_pw);
			logger.debug("ser_ip:"+ser_ip);
			
			ser_id = AesCrypto.encrypt(ser_id);
			ser_pw = AesCrypto.encrypt(ser_pw);
			ser_ip = AesCrypto.encrypt(ser_ip);
//			ser_id = CommonUtil.toCrypEnc(ser_id);
//			ser_pw = CommonUtil.toCrypEnc(ser_pw);
//			ser_ip = CommonUtil.toCrypEnc(ser_ip);

			logger.debug("ser_id:"+ser_id);
			logger.debug("ser_pw:"+ser_pw);
			logger.debug("ser_ip:"+ser_ip);
			
			map.put("INS_USER_CD", user_cd);
			map.put("INS_USER_IP", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
			map.put("SER_ID", ser_id);
			map.put("SER_PW", ser_pw);
			map.put("SER_IP", ser_ip);
			
			String ser_seq = serverDao.getServerSeq();
			
			if(!ser_seq.equals("")){
				
				map.put("SER_SEQ", ser_seq);
				
				int result = serverDao.setServerInsert(map, req);
				if(result > 0){
					paramMap.put("r_code", "1");
					paramMap.put("r_msgcode", "DEBUG.01");
				}else{
					paramMap.put("r_code", "-1");
					paramMap.put("r_msgcode", "ERROR.01");
				}
			}else{
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
			
		}catch(Exception e){
			e.printStackTrace();
			throw e;
		}
		
		return paramMap;
	}

	@Override
	public Map<String, String> setServerUpdate(Map<String, Object> map, HttpServletRequest req) throws Exception {
	
		Map<String, String> paramMap = new HashMap<String, String>();
		
		try{
			
			String ser_id = CommonUtil.isNull(map.get("SER_ID"));
			String ser_pw = CommonUtil.isNull(map.get("SER_PW"));
			String ser_ip = CommonUtil.isNull(map.get("SER_IP"));
			
			if(!ser_id.equals("")){
				map.put("SER_ID", AesCrypto.encrypt(ser_id));
			}else{
				map.put("SER_ID", "");
			}
			
			if(!ser_pw.equals("")){
				map.put("SER_PW", AesCrypto.encrypt(ser_pw));
			}else{
				map.put("SER_PW", "");
			}
			
			if(!ser_ip.equals("")){
				map.put("SER_IP", AesCrypto.encrypt(ser_ip));
			}else{
				map.put("SER_IP", "");
			}
			
			int result = serverDao.setServerUpdate(map, req);
			
			if(result > 0){
				paramMap.put("r_code", "1");
				paramMap.put("r_msgcode", "DEBUG.01");
			}else{
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
			
		}catch(Exception e){
			throw e;
		}
		return paramMap;
	}

	@Override
	public Map<String, String> setServerDelete(Map<String, Object> map, HttpServletRequest req) throws Exception {
		
		Map<String, String> paramMap = new HashMap<String, String>();
		
		try{
			
			int result = serverDao.setServerDelete(map, req);
			
			if(result > 0){
				paramMap.put("r_code", "1");
				paramMap.put("r_msgcode", "DEBUG.01");
			}else{
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
			
		}catch(Exception e){
			throw e;
		}
		return paramMap;
	}

	@Override
	public List<ServerBean> getServerDetail(Map<String, Object> map) {
		
		return serverDao.getServerDetail(map);
	}

	@Override
	public List<ServerBean> getUserMapServerList(Map<String, Object> map) {

		map.put("SEARCH_TYPE", CommonUtil.isNull(map.get("search_type")));
		map.put("SEARCH_WORD", CommonUtil.isNull(map.get("search_word")));
		
		return serverDao.getUserMapServerList(map);
	}

	@Override
	public Map<String, String> setUserMapServerInsert(Map<String, Object> map, HttpServletRequest req) throws Exception {
		
		logger.debug("func:"+Thread.currentThread().getStackTrace()[1].getMethodName());
		Map<String, String> paramMap = new HashMap<String, String>();
		
		try{
			
			String user_cd = CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD"));
			String user_ip = CommonUtil.isNull(CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
			map.put("INS_USER_CD", user_cd);
			map.put("INS_USER_IP", user_ip);
			map.put("INS_GB", "00");		//등록
			map.put("COMMENTS", "신규등록");
			
			int result = serverDao.setUserMapServerInsert(map, req);
			
			if(result > 0){
				serverDao.setUserMapServerHisInsert(map, req);
			}
			
			if(result > 0){
				paramMap.put("r_code", "1");
				paramMap.put("r_msgcode", "DEBUG.01");
			}else{
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
			
		}catch(Exception e){
			throw e;
		}
		return paramMap;
	}

	@Override
	public Map<String, String> setUserMapServerUpdate(Map<String, Object> map, HttpServletRequest req) throws Exception {
	
		Map<String, String> paramMap = new HashMap<String, String>();
		
		try{
			
			String user_cd = CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD"));
			String user_ip = CommonUtil.isNull(CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
			map.put("INS_USER_CD", user_cd);
			map.put("INS_USER_IP", user_ip);
			map.put("INS_GB", "01");		//수정
			
			int result = serverDao.setUserMapServerUpdate(map, req);
			
			if(result > 0){
				serverDao.setUserMapServerHisInsert(map, req);
			}
			
			if(result > 0){
				paramMap.put("r_code", "1");
				paramMap.put("r_msgcode", "DEBUG.01");
			}else{
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
			
		}catch(Exception e){
			throw e;	
		}
		return paramMap;
	}

	@Override
	public Map<String, String> setUserMapServerDelete(Map<String, Object> map, HttpServletRequest req) throws Exception {
		
		Map<String, String> paramMap = new HashMap<String, String>();
		
		try{
			
			String user_cd = CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD"));
			String user_ip = CommonUtil.isNull(CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
			map.put("INS_USER_CD", user_cd);
			map.put("INS_USER_IP", user_ip);
			map.put("INS_GB", "02");		// 삭제
			
			int result = serverDao.setUserMapServerDelete(map, req);
			if(result > 0){
				serverDao.setUserMapServerHisInsert(map, req);
			}
			
			if(result > 0){
				paramMap.put("r_code", "1");
				paramMap.put("r_msgcode", "DEBUG.01");
			}else{
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
			
		}catch(Exception e){
			throw e;
		}
		return paramMap;
	}

	@Override
	public List<ServerBean> getUserMapServerDetail(Map<String, Object> map) {
		
		return serverDao.getUserMapServerDetail(map);
	}

	@Override
	public List<ServerBean> getUserMapServerHisList(Map<String, Object> map) {
		
		map.put("SEARCH_TYPE", CommonUtil.isNull(map.get("search_type")));
		map.put("SEARCH_WORD", CommonUtil.isNull(map.get("search_word")));
		
		return serverDao.getUserMapServerHisList(map);
	}

	@Override
	public List<ServerBean> getServerConnectInfo(Map<String, Object> map) {
		
		return serverDao.getServerConnectInfo(map);
	}

	@Override
	public int getServerDupChk(Map<String, Object> map) {
		logger.debug("func:"+Thread.currentThread().getStackTrace()[1].getMethodName());
		try{
			String ser_ip = CommonUtil.isNull(map.get("SER_IP"));
			logger.debug("등록서버 decrypt:"+ser_ip);
			ser_ip = CommonUtil.toCrypEnc(ser_ip);
//			ser_ip = AesCrypto.encrypt(ser_ip);
			logger.debug("등록서버 encrypt:"+ser_ip);

			map.put("NEW_SER_IP", ser_ip);
		}catch(Exception e){
			//e.printStackTrace();
			logger.debug("error:"+e.getMessage());
		}
		
		return serverDao.getServerDupChk(map);
	}
	
	@Override
	public List<ServerBean> getGroupServerList(Map<String, Object> map) {
		
		map.put("SEARCH_WORD", CommonUtil.isNull(map.get("search_word")));
		
		return serverDao.getGroupServerList(map);
	}
	
	@Override
	public Map<String, String> setGroupServerDelete(Map<String, Object> map, HttpServletRequest req) {
		
		Map<String, String> paramMap = new HashMap<String, String>();
		
		try{
			
			int result = 0;
			String ser_seq = CommonUtil.isNull(map.get("V_SER_SEQ"));
			map.put("SER_SEQ", ser_seq);
			result = serverDao.setGroupServerDelete(map);;
			
			if(result > 0){
				
				map.put("INS_USER_CD", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
				map.put("INS_USER_IP", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
				map.put("GB_CD", "01");
				serverDao.setGroupServerHisInsert(map);
				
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
	public Map<String, String> setGroupServerInsert(Map<String, Object> map, HttpServletRequest req) {
		
		Map<String, String> paramMap = new HashMap<String, String>();
		
		try{
			
			int result = 0;
			
			map.put("INS_USER_CD", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
			map.put("INS_USER_IP", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
			
			String ser_seq = CommonUtil.isNull(map.get("V_SER_SEQ"));
			String[] arr_ser_seq = ser_seq.split("[|]");
			
			for(int i=0;i<arr_ser_seq.length;i++){
			
				map.put("SER_SEQ", arr_ser_seq[i]);
				
				int chk_cnt = serverDao.getGroupServerChk(map);			//중복건 체크
				if(chk_cnt > 0){
					
				}else{
					
					result += serverDao.setGroupServerInsert(map);
					
					map.put("GB_CD", "00");
					serverDao.setGroupServerHisInsert(map);
				}
			}
			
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
}
