package com.ghayoun;

import java.util.HashMap;
import java.util.Map;
import java.util.StringTokenizer;

import com.ghayoun.common.util.CommonUtil;

public class CusSearch {

	private static volatile CusSearch instance = null;
	private CusSearch(){}
	public static CusSearch getInstance(){
		if(instance == null){
			synchronized (CusSearch.class) {
				if(instance == null){
					instance = new CusSearch();
				}
			}
		}
		
		return instance;
	}
	
	public Map<String, String> getCusSearchInfo(String file_path, String pattern, String field) throws Exception{
		
		Map<String, String> map = null;
		StringTokenizer st 		= null;
		
		try{
			
			String filePath = StringUtil.isNull(file_path);
			filePath 		= filePath.toLowerCase();
			
			String file_gb 		= "";
			int last_index 		= filePath.lastIndexOf("/");
			String last_path 	= filePath.substring(last_index+1, filePath.length());
			
			if(last_path.indexOf(".") > -1){
				file_gb = last_path.substring(last_path.lastIndexOf(".")+1, last_path.length());
			}
				
			String search_att 	= CommonUtil.getCustomCodeSV("FT_SEARCH_EXT"); // 금지어 파일 확장자
			SearchAct act 		= SearchAct.getInstance();
			
			st = new StringTokenizer(search_att, ",");
			while(st.hasMoreTokens()){
				if(file_gb.equals(st.nextToken())){
					map = act.getSearchText(file_path, pattern, field);
				}
			}
						
			if(map == null){
				map = new HashMap<>();
			}
			
		}catch(Exception e){
			e.getMessage();
		}
		
		return map;
	}
}
