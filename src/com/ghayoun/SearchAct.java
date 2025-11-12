package com.ghayoun;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

public class SearchAct implements SearchInf{
	
	private static volatile SearchAct instance = null;
	private SearchAct(){}
	public static SearchAct getInstance(){
		if(instance == null){
			synchronized (SearchAct.class) {
				if(instance == null){
					instance = new SearchAct();
				}
			}
		}
		
		return instance;
	}
	
	@Override
	public Map<String, String> getSearchText(String file_path, String pattern, String field) throws IOException {
		
		File file 					= null;
		FileReader fr 				= null;
		BufferedReader br 			= null;
		Map<String, String> cusMap 	= null;
		String filePath 			= "";
		
		try{
			
			filePath 				= StringUtil.isNull(file_path);
			String[] arr_patt 		= pattern.split(",");			
			int[] cnt 				= new int[arr_patt.length];
			String[] patt_info		= new String[arr_patt.length];
			
			if(!filePath.equals("")){
				
				cusMap 		= new HashMap<String, String>();
				filePath 	= filePath.toLowerCase();
				
				file 		= new File(filePath);
				fr 			= new FileReader(file);
				br 			= new BufferedReader(fr);
				
				String string 	= "";
				String strValue	= "";
				
				while((string = br.readLine()) != null){
					
					strValue = StringUtil.isNull(string);

					//패턴 매칭 시작
					for(int i=0;i<arr_patt.length;i++){
						
						int temp_cnt = 0;
						
						// 금지어 문자열 검출 갯수
						temp_cnt = PatternMath.getPatternMath(arr_patt[i], strValue, "");
						
						if ( patt_info[i] == null && temp_cnt > 0 ) {
							patt_info[i] = strValue;
						}
						
						cnt[i] += temp_cnt;
					}
				}
				
				//패턴 매칭 시작
				for(int i=0;i<arr_patt.length;i++){
					
					// 금지어의 검출 갯수
					cusMap.put(arr_patt[i], Integer.toString(cnt[i]) + "/" + patt_info[i]);
				}
			}
			
		}catch(Exception e){
			throw e;
		}finally{
			if(fr != null) fr.close();
			if(br != null) br.close();
		}

		return cusMap;
	}
}