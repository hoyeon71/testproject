package com.ghayoun.common.util;

import java.sql.*;
import java.util.*;
import java.net.*;

import javax.servlet.ServletContextEvent;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import org.springframework.web.context.ContextLoaderListener;

import com.ghayoun.common.*;

import org.apache.mina.core.service.*;

public class CommonContextLoader extends ContextLoaderListener {
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
    public void contextDestroyed(ServletContextEvent sce) {
    	try{
    		org.quartz.Scheduler scheduler = (org.quartz.Scheduler)CommonUtil.getSpringBean("quartzSchedulerFactory");
	        if(scheduler!=null){
	        	scheduler.shutdown(false);
	        	
	        	Thread.sleep(5*1000);
	        	logger.info("quartz service unbind complete");
	        }
    	}catch(Exception e){
    		logger.error("quartz service unbind Exception:"+e);
    	}
    	
    	
    	try{
        	IoAcceptor ioAcceptor = (IoAcceptor)CommonUtil.getSpringBean("ioAcceptor");
	        if(ioAcceptor!=null){
	        	ioAcceptor.unbind();
	        	ioAcceptor.dispose(false);
	        	
	        	Thread.sleep(5*1000);
	        	logger.info("mina service unbind complete");
			}
		}catch(Exception e){
    		logger.error("mina service unbind Exception:"+e);
    	}
    	
        try {
        	MessageUtil.distory(sce.getServletContext());
        }catch(Exception e){
    		logger.error("MessageUtil distory Exception:"+e);
    	}
    }
    
    public void contextInitialized(ServletContextEvent sce) {
        try {
        	this.initDynamicHost();
        	
        	super.contextInitialized(sce);
        	MessageUtil.initialize(sce.getServletContext());
        	
        	this.initWorksRun();
        	
        }catch (Throwable t) {
            logger.error("contextInitialized : "+t);
            System.exit(77);
        }
    }
    
	private void initWorksRun(){
		Connection conn 		= null;
		
		PreparedStatement ps 	= null;
		
		try{
			int cnt = 0;
			
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			cnt++;
			
			if(conn==null) throw new Exception("Works Connection is null !! ");
			
			logger.info("[initWorksRun] : "+cnt);
			
		}catch (Throwable t) {
			logger.error("initWorksRun : "+t);
            //throw new RuntimeException(t);
        }finally {
			try {if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try {if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}
	

	private void initDynamicHost(){
		try {
        	String host_name = "";
        	String root_path = "";
        	if(CommonUtil.isWindows()){
        		host_name = CommonUtil.isNull(System.getenv("COMPUTERNAME"));
        	}else{
        		host_name = CommonUtil.isNull(System.getenv("HOSTNAME"));
        	}
        	if("".equals(host_name)) host_name = CommonUtil.isNull(InetAddress.getLocalHost().getHostName());
        	
        	host_name = host_name.toLowerCase();
        	
        	root_path = CommonUtil.isNull(System.getProperty("ezj_ra.root"));
        	
        	logger.info("Host Name : "+host_name);
        	logger.info("Root Path : "+root_path);
        	
        	if("".equals(host_name) || "".equals(root_path)){
        		throw new Exception("HostName or RootPath is null !! ");
        	}
        	
        	PropertiesUtil pu = new PropertiesUtil("properties",root_path+"/WEB-INF/config/works/properties","host");
        	if(!pu.put("init.host", host_name)) throw new Exception("init.host set error !! ");
        	
        }catch (Throwable t) {
            throw new RuntimeException(t);
        }

	}
}
