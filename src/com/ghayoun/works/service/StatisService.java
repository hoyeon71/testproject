package com.ghayoun.works.service;

import java.util.List;
import java.util.Map;

import com.ghayoun.works.domain.StatisBean;

public interface StatisService {

	public List<StatisBean> getStatisTransList(Map<String, Object> map);
	public List<StatisBean> getUserSendList(Map<String, Object> map);
	public List<StatisBean> getServerSendList(Map<String, Object> map);
	public List<StatisBean> getUserDownList(Map<String, Object> map);
	public List<StatisBean> getCusInfoHisList(Map<String, Object> map); 
	public Map<String, String> getStatisMonth(Map<String, Object> map);
}