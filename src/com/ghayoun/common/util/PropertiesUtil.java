package com.ghayoun.common.util;

import java.util.*;
import java.io.*;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class PropertiesUtil{
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private File file 	= null;
	private Properties props 	= null;
	private String file_gb 	= null;
	
	public PropertiesUtil(String file_gb, String filePath, String propId){
		this.file_gb = file_gb;
		this.file = new File(filePath,propId+"."+file_gb);
		init();
	}
	
	public void init(){
		InputStream is = null;
		
		try{
			this.props = new Properties();
			is = new FileInputStream(this.file);
			
			if("xml".equals(this.file_gb)) this.props.loadFromXML(is);
			else this.props.load(is);
		}catch(Exception e){
			logger.error("init : ", e);
		}finally{
			if(null != is){ try{is.close();is=null;}catch(IOException e){} }
		}
	}
	
	public List<String> getKeys(){
		return CommonUtil.getKeys(this.props.keySet());
	}
	
	public boolean isEmpty(){
		return this.props.isEmpty();
	}
	public boolean containsKey(String key){
		return this.props.containsKey(key);
	}
	
	public String get(String key){
		return CommonUtil.isNull(this.props.getProperty(key));
	}
	
	public synchronized boolean put(String k, String v){
		boolean bRet = true;
		
		OutputStream os = null;
		try{
			this.props.setProperty(k, v);
			
			os = new FileOutputStream(this.file);
			
			if("xml".equals(this.file_gb)) this.props.storeToXML(os, null, "UTF-8");
			else this.props.store(os,null);
		}catch(Exception e){
			bRet = false;
			logger.error("put : ", e);
		}finally{
			if(null != os){ try{os.close();os=null;}catch(IOException e){} }
		}
		return bRet;
	}
	
	public synchronized boolean remove(String k){
		boolean bRet = true;
		
		OutputStream os = null;
		try{
			this.props.remove(k);
			
			os = new FileOutputStream(this.file);
			
			if("xml".equals(this.file_gb)) this.props.storeToXML(os, null, "UTF-8");
			else this.props.store(os,null);
		}catch(Exception e){
			bRet = false;
			logger.error("remove : ", e);
		}finally{
			if(null != os){ try{os.close();os=null;}catch(IOException e){} }
		}
		return bRet;
	}
	
}