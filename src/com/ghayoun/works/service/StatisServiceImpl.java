package com.ghayoun.works.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import com.ghayoun.common.util.CommonUtil;
import com.ghayoun.works.domain.StatisBean;
import com.ghayoun.works.repository.StatisDao;

public class StatisServiceImpl implements StatisService{

	protected final Log logger = LogFactory.getLog(getClass());
	
	private StatisDao statisDao;
	public void setStatisDao(StatisDao statisDao){
		this.statisDao = statisDao;
	}
	
	@Override
	public List<StatisBean> getStatisTransList(Map<String, Object> map) {
		
		return null;
	}
	
	@Override
	public List<StatisBean> getUserSendList(Map<String, Object> map) {
		
		String send_strt_date = CommonUtil.isNull(map.get("send_strt_date"));
		String send_end_date = CommonUtil.isNull(map.get("send_end_date"));
		String search_type = CommonUtil.isNull(map.get("search_type"));
		String search_word = CommonUtil.isNull(map.get("search_word"));
		
		map.put("SEND_STRT_DATE", send_strt_date);
		map.put("SEND_END_DATE", send_end_date);
		map.put("SEARCH_TYPE", search_type);
		map.put("SEARCH_WORD", search_word);
		
		return statisDao.getUserSendList(map);
	}
	
	@Override
	public List<StatisBean> getServerSendList(Map<String, Object> map) {
		
		String send_strt_date = CommonUtil.isNull(map.get("send_strt_date"));
		String send_end_date = CommonUtil.isNull(map.get("send_end_date"));
		String search_type = CommonUtil.isNull(map.get("search_type"));
		String search_word = CommonUtil.isNull(map.get("search_word"));
		
		map.put("SEND_STRT_DATE", send_strt_date);
		map.put("SEND_END_DATE", send_end_date);
		map.put("SEARCH_TYPE", search_type);
		map.put("SEARCH_WORD", search_word);
		
		return statisDao.getServerSendList(map);
	}
	
	@Override
	public List<StatisBean> getUserDownList(Map<String, Object> map) {
		
		String send_strt_date 	= CommonUtil.isNull(map.get("send_strt_date"));
		String send_end_date 	= CommonUtil.isNull(map.get("send_end_date"));
		String search_type 		= CommonUtil.isNull(map.get("search_type"));
		String search_word 		= CommonUtil.isNull(map.get("search_word"));
		
		map.put("SEND_STRT_DATE", 	send_strt_date);
		map.put("SEND_END_DATE", 	send_end_date);
		map.put("SEARCH_TYPE", 		search_type);
		map.put("SEARCH_WORD", 		search_word);
		
		System.out.println("3");
		
		return statisDao.getUserDownList(map);
	}
	
	@Override
	public List<StatisBean> getCusInfoHisList(Map<String, Object> map) {
		
		String send_strt_date = CommonUtil.isNull(map.get("send_strt_date"));
		String send_end_date= CommonUtil.isNull(map.get("send_end_date"));
		String search_type = CommonUtil.isNull(map.get("search_type"));
		String search_word = CommonUtil.isNull(map.get("search_word"));
		String file_detect_gb = CommonUtil.isNull(map.get("file_detect_gb"));

		map.put("SEND_STRT_DATE", send_strt_date);
		map.put("SEND_END_DATE", send_end_date);
		map.put("SEARCH_TYPE", search_type);
		map.put("SEARCH_WORD", search_word);
		map.put("FILE_DETECT_GB", file_detect_gb);
		
		return statisDao.getcusInfoHisList(map);
	}
	
	@Override
	public Map<String, String> getStatisMonth(Map<String, Object> map) {
		
		Map<String, String> map_list = new HashMap<String, String>();
		
		List<StatisBean> list = statisDao.getStatisMonth(map);
		
		String ins_date = "";
		String approval_yes = "";
		String approval_no = "";
		String approval_total_cnt = "";
		String row_total_cnt = "";
		String row_yes = "";
		String row_no = "";
		int tot_cnt = list.size();
		
		for(int i=0;i<tot_cnt;i++){
			StatisBean bean = list.get(i);
			
			if(i == (tot_cnt-1)){
				ins_date += "'"+bean.getIns_date()+"'";
				approval_yes += bean.getApproval_yes();
				approval_no += bean.getApproval_no();
				approval_total_cnt += bean.getApproval_total_cnt();
				
				row_total_cnt += "'c_"+(i+1)+"':"+"'"+bean.getApproval_total_cnt()+"'";
				row_yes += "'c_"+(i+1)+"':"+"'"+bean.getApproval_yes()+"'";
				row_no += "'c_"+(i+1)+"':"+"'"+bean.getApproval_no()+"'";
			}else{
				ins_date += "'"+bean.getIns_date()+"'"+",";
				approval_yes += bean.getApproval_yes()+",";
				approval_no += bean.getApproval_no()+",";
				approval_total_cnt += bean.getApproval_total_cnt()+",";
				
				row_total_cnt += "'c_"+(i+1)+"':"+"'"+bean.getApproval_total_cnt()+"'"+",";
				row_yes += "'c_"+(i+1)+"':"+"'"+bean.getApproval_yes()+"'"+",";
				row_no += "'c_"+(i+1)+"':"+"'"+bean.getApproval_no()+"'"+",";
			}
		}
		
		map_list.put("INS_DATE", ins_date);
		map_list.put("APPROVAL_TOTAL_CNT", approval_total_cnt);
		map_list.put("APPROVAL_YES", approval_yes);
		map_list.put("APPROVAL_NO", approval_no);
		map_list.put("ROW_TOTAL_CNT", row_total_cnt);
		map_list.put("ROW_YES", row_yes);
		map_list.put("ROW_NO", row_no);
		
		return map_list;
	}


}

