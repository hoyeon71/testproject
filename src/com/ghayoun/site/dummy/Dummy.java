package com.ghayoun.site.dummy;

import java.sql.*;
import java.io.*;
import java.util.*;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;
import java.text.*;
import java.net.*;

import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.common.util.*;
import com.ghayoun.ctm.CtmExe;
import com.ghayoun.works.domain.*;
import com.ghayoun.works.service.*;

import com.ghayoun.mina.*;

public class Dummy {
	private static final Dummy dummy = new Dummy();
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private Dummy(){
		
	}
	
	public static Dummy getInstance(){
		return dummy;
	}

	public void syncInsa(Map<String, Object> rMap){
		try{
			
		}catch(Exception e){
			logger.error("syncInsa Exception] : " + e);
		}
	}

	public File decDRM(File f){
		try{
			
		}catch(Exception e){
			logger.error("decDRM Exception] : " + e);
		}
		return f;
	}
	
	public void sendSMS(String user_hp, String msg) throws Exception{
		try{
			
		}catch(Exception e){
			logger.error("sendSMS Exception] : " + e);
		}
	}
	
	public void sendEmail(String user_email, String msg) throws Exception{
		try{
			
		}catch(Exception e){
			logger.error("sendEmail Exception] : " + e);
		}
	}

	public void sendMsg(String user_id, String msg) throws Exception{
		try{
			
		}catch(Exception e){
			logger.error("sendMsg Exception] : " + e);
		}
	}
	
}
