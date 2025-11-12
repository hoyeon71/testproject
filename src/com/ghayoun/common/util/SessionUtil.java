package com.ghayoun.common.util;


import javax.servlet.*;
import javax.servlet.http.*;
import java.util.*;

public class SessionUtil implements HttpSessionBindingListener{
	private static final SessionUtil su = new SessionUtil();
	
	private static Map<String,HttpSession> mUserId = new HashMap<String,HttpSession>();
	
	private SessionUtil(){
		super();
	}
	
	public static SessionUtil getInstance(){
		return su;
	}
	
	public void valueBound(HttpSessionBindingEvent evt){
		
		String user_id = (String)evt.getSession().getAttribute("SS_USER_ID");
		
		Iterator iter = mUserId.keySet().iterator();
		
		while(iter.hasNext()){
			
			String key = (String)iter.next();
			
			if( user_id.equals(mUserId.get(key).getAttribute("SS_USER_ID")) ){
				mUserId.get(key).invalidate();
			}
		}
		
		mUserId.put(evt.getSession().getId(), evt.getSession());
	}
	
	public void valueUnbound(HttpSessionBindingEvent evt){
		mUserId.remove(evt.getSession().getId());
	}
	
}