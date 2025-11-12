package com.ghayoun;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class PatternMath {

	public static int getPatternMath(String pattern, String value, String field){
		
		int cus_cnt 	= 0;
		String strValue = "";
		String strPatt 	= "";
		
		try{
			
			strValue = StringUtil.isNull(value);
			strPatt = StringUtil.isNull(pattern);
			
			if(!strValue.equals("") && !strPatt.equals("")){
				
				Pattern p = Pattern.compile(strPatt);
				Matcher m = p.matcher(strValue);
												
				while(m.find()){
					++cus_cnt;					
				}
			}
			
		}catch(Exception e){
			cus_cnt = 0;
		}
		
		return cus_cnt;
	}	
}
