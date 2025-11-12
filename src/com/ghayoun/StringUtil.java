package com.ghayoun;

public class StringUtil {

	public static String isNull(Object o){
		if(o == null){
			return "";
		}else{
			return o.toString().trim();
		} 
	}
	
	/**
	 * char로 표현된 숫자를 타입을 int로 변경
	 */
	public static int to_int(char c) {
		return Integer.parseInt(String.valueOf(c));
	}

	/**
	 * String으로 표현된 숫자를 타입을 int로 변경
	 */
	public static int to_int(String s) {
		return Integer.parseInt(s);
	}	
}
