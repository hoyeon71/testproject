package com.ghayoun.works.repository;

import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import javax.servlet.http.HttpServletRequest;
import com.ghayoun.works.domain.ServerBean;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.springframework.orm.ibatis.support.SqlMapClientDaoSupport;

public class ServerDaoImpl extends SqlMapClientDaoSupport implements ServerDao{

	protected final Log logger = LogFactory.getLog(getClass());
	
	@Override
	@SuppressWarnings("unchecked")
	public List<ServerBean> getServerList(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.serverList", map);
	}

	@Override
	public int setServerInsert(Map<String, Object> map, HttpServletRequest req) throws SQLException {
		
		return getSqlMapClient().update("WORKS.serverInsert", map);
	}

	@Override
	public int setServerUpdate(Map<String, Object> map, HttpServletRequest req) throws SQLException {
		
		return getSqlMapClient().update("WORKS.serverUpdate", map);
	}

	@Override
	public int setServerDelete(Map<String, Object> map, HttpServletRequest req) throws SQLException {
	
		return getSqlMapClient().delete("WORKS.serverDelete", map);
	}
	
	@Override
	public String getServerSeq() {
		
		return (String) getSqlMapClientTemplate().queryForObject("WORKS.serverSeq");
	}

	@Override
	@SuppressWarnings("unchecked")
	public List<ServerBean> getServerDetail(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.serverDetail", map);
	}

	@Override
	@SuppressWarnings("unchecked")
	public List<ServerBean> getUserMapServerList(Map<String, Object> map) {
		
		//return getSqlMapClientTemplate().queryForList("WORKS.userMapServerList", map);
		return getSqlMapClientTemplate().queryForList("WORKS.userGrpServerList", map);
	}

	@Override
	public int setUserMapServerInsert(Map<String, Object> map, HttpServletRequest req) throws SQLException {
		
		return getSqlMapClientTemplate().update("WORKS.userMapServerInsert", map);
	}

	@Override
	public int setUserMapServerUpdate(Map<String, Object> map, HttpServletRequest req) throws SQLException {
		
		return getSqlMapClientTemplate().update("WORKS.userMapServerUpdate", map);
	}

	@Override
	public int setUserMapServerDelete(Map<String, Object> map, HttpServletRequest req) throws SQLException {
		
		return getSqlMapClientTemplate().delete("WORKS.userMapServerDelete", map);
	}

	@Override
	@SuppressWarnings("unchecked")
	public List<ServerBean> getUserMapServerDetail(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.userMapServerDetail", map);
	}

	@Override
	public int setUserMapServerHisInsert(Map<String, Object> map, HttpServletRequest req) throws SQLException {
		
		return getSqlMapClientTemplate().update("WORKS.userMapServerHisInsert", map);
	}

	@SuppressWarnings("unchecked")
	@Override
	public List<ServerBean> getUserMapServerHisList(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.userServerMapHisList", map);
	}

	@SuppressWarnings("unchecked")
	@Override
	public List<ServerBean> getServerConnectInfo(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.serverConnectInfo", map);
	}

	@SuppressWarnings("unchecked")
	@Override
	public List<ServerBean> getServerConnectInfo2(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.serverConnectInfo2", map);
	}
	
	@Override
	public int getServerDupChk(Map<String, Object> map) {
		
		return (int) getSqlMapClientTemplate().queryForObject("WORKS.serverDupChk", map);
	}

	@SuppressWarnings("unchecked")
	@Override
	public List<ServerBean> getGroupServerList(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().queryForList("WORKS.groupServerList", map);
	}

	@Override
	public int getGroupServerChk(Map<String, Object> map) {
		
		return (int) getSqlMapClientTemplate().queryForObject("WORKS.groupServerChk", map);
	}

	@Override
	public int setGroupServerInsert(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.groupServerInsert", map);
	}
	
	@Override
	public int setGroupServerDelete(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().delete("WORKS.groupServerDelete", map);
	}
	
	@Override
	public int setGroupServerHisInsert(Map<String, Object> map) {
		
		return getSqlMapClientTemplate().update("WORKS.groupServerHisInsert", map);
	}
}
