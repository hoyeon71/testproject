package com.ghayoun.works.repository;

import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import javax.servlet.http.HttpServletRequest;
import com.ghayoun.works.domain.ServerBean;

public interface ServerDao {

	public List<ServerBean> getServerList(Map<String, Object> map);
	public int setServerInsert(Map<String, Object> map, HttpServletRequest req) throws SQLException;
	public int setServerUpdate(Map<String, Object> map, HttpServletRequest req) throws SQLException;
	public int setServerDelete(Map<String, Object> map, HttpServletRequest req) throws SQLException;
	public String getServerSeq();
	public List<ServerBean> getServerDetail(Map<String, Object> map);
	public List<ServerBean> getUserMapServerList(Map<String, Object> map);
	public int setUserMapServerInsert(Map<String, Object> map, HttpServletRequest req) throws SQLException;
	public int setUserMapServerUpdate(Map<String, Object> map, HttpServletRequest req) throws SQLException;
	public int setUserMapServerDelete(Map<String, Object> map, HttpServletRequest req) throws SQLException;
	public List<ServerBean> getUserMapServerDetail(Map<String, Object> map);
	public int setUserMapServerHisInsert(Map<String, Object> map, HttpServletRequest req) throws SQLException;
	public List<ServerBean> getUserMapServerHisList(Map<String, Object> map);
	public List<ServerBean> getServerConnectInfo(Map<String, Object> map);
	public List<ServerBean> getServerConnectInfo2(Map<String, Object> map);
	public int getServerDupChk(Map<String, Object> map);
	public List<ServerBean> getGroupServerList(Map<String, Object> map);
	public int getGroupServerChk(Map<String, Object> map);
	public int setGroupServerInsert(Map<String, Object> map);
	public int setGroupServerDelete(Map<String, Object> map);
	public int setGroupServerHisInsert(Map<String, Object> map);
}
