package com.ghayoun.common.util;

import java.io.*;
import java.util.*;

public class DefaultServiceException extends Exception
{
	private Map rMap = null;
	
	public DefaultServiceException(Map map){
		super("[r_code:"+map.get("r_code")+"][r_msgcode:"+map.get("r_msgcode")+"][r_msg:"+map.get("r_msg")+"][r_out:"+map.get("r_out"));
		rMap = map;
	}
	
	public Map getResultMap(){
		return rMap;
	}
	
}