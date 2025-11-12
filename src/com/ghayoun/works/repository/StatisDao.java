package com.ghayoun.works.repository;

import java.util.List;
import java.util.Map;
import com.ghayoun.works.domain.StatisBean;

public interface StatisDao {
	
	public List<StatisBean>getUserSendList(Map<String, Object> map);
	public List<StatisBean>getServerSendList(Map<String, Object> map);
	public List<StatisBean>getUserDownList(Map<String, Object> map);
	public List<StatisBean>getcusInfoHisList(Map<String, Object> map);
	public List<StatisBean>getStatisTransList(Map<String, Object> map);
	public List<StatisBean>getStatisMonth(Map<String, Object> map);
}
