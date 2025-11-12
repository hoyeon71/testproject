package com.ghayoun.works.service;

import java.util.List;
import java.util.Map;
import javax.servlet.http.HttpServletRequest;
import com.ghayoun.works.domain.ServerBean;

public interface ServerService {

	public List<ServerBean> getServerList(Map<String, Object> map);
	public Map<String, String> setServerInsert(Map<String, Object> map, HttpServletRequest req) throws Exception;
	public Map<String, String> setServerUpdate(Map<String, Object> map, HttpServletRequest req) throws Exception;
	public Map<String, String> setServerDelete(Map<String, Object> map, HttpServletRequest req) throws Exception;
	public List<ServerBean> getServerDetail(Map<String, Object> map);
	public List<ServerBean> getUserMapServerList(Map<String, Object> map);
	public Map<String, String> setUserMapServerInsert(Map<String, Object> map, HttpServletRequest req) throws Exception;
	public Map<String, String> setUserMapServerUpdate(Map<String, Object> map, HttpServletRequest req) throws Exception;
	public Map<String, String> setUserMapServerDelete(Map<String, Object> map, HttpServletRequest req) throws Exception;
	public List<ServerBean> getUserMapServerDetail(Map<String, Object> map);
	public List<ServerBean> getUserMapServerHisList(Map<String, Object> map);
	public List<ServerBean> getServerConnectInfo(Map<String, Object> map);
	public int getServerDupChk(Map<String, Object> map);
	public List<ServerBean> getGroupServerList(Map<String, Object> map);
	public Map<String, String> setGroupServerDelete(Map<String, Object> map, HttpServletRequest req);
	public Map<String, String> setGroupServerInsert(Map<String, Object> map, HttpServletRequest req);
}
