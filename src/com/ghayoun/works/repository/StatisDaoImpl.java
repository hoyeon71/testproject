package com.ghayoun.works.repository;

import java.util.List;
import java.util.Map;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.springframework.orm.ibatis.support.SqlMapClientDaoSupport;

import com.ghayoun.works.domain.StatisBean;

public class StatisDaoImpl extends SqlMapClientDaoSupport implements StatisDao{

	protected final Log logger = LogFactory.getLog(getClass());

	@SuppressWarnings("unchecked")
	@Override
	public List<StatisBean> getUserSendList(Map<String, Object> map) {
		return getSqlMapClientTemplate().queryForList("WORKS.userSendList", map);
	}
	@Override
	public List<StatisBean> getStatisTransList(Map<String, Object> map) {
		return null;
	}
	@SuppressWarnings("unchecked")
	@Override
	public List<StatisBean> getServerSendList(Map<String, Object> map) {
		return getSqlMapClientTemplate().queryForList("WORKS.serverSendList", map);
	}
	@SuppressWarnings("unchecked")
	@Override
	public List<StatisBean> getUserDownList(Map<String, Object> map) {
		return getSqlMapClientTemplate().queryForList("WORKS.userDownList", map);
	}
	@SuppressWarnings("unchecked")
	@Override
	public List<StatisBean> getcusInfoHisList(Map<String, Object> map) {
		return getSqlMapClientTemplate().queryForList("WORKS.cusInfoHisList", map);
	}
	@SuppressWarnings("unchecked")
	@Override
	public List<StatisBean> getStatisMonth(Map<String, Object> map) {
		return getSqlMapClientTemplate().queryForList("WORKS.statisMonth", map);
	}

}
