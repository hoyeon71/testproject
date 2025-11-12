package com.ghayoun.common.util;

import java.io.*;
import java.sql.*;
import java.util.*;

import javax.sql.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import org.springframework.context.ApplicationContext;
import org.springframework.web.context.ContextLoader;
import org.springframework.web.context.support.WebApplicationContextUtils;

public class DbUtil {

	public static Connection getConnection(DataSource ds) throws Exception{
		Connection conn = null;
    	try {
    		conn = ds.getConnection();
    		
    		//System.out.println("conn:"+conn);
    		if(conn == null) throw new Exception("Connection is null");
    	} catch (Exception e) {
    		throw e;
    	}
    	return conn;
    }
	
	public static Connection getConnection (
												String db
												,String ip
												,int port
												,String inst
												,String user_id
												,String user_pw
												,String charset
												) throws Exception{
		Connection conn = null;
    	try {
    		String connUrl = "";
    		if("D2".equals(db)){
    			Class.forName("com.ibm.db2.jcc.DB2Driver");
    			connUrl =  "jdbc:db2://"+ip+":"+port+"/"+inst;
    		}else if("OR".equals(db)){
    			Class.forName("oracle.jdbc.driver.OracleDriver");
    			connUrl =  "jdbc:oracle:thin:@"+ip+":"+port+"/"+inst;
    		}else if("MS".equals(db)){
    			Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
    			connUrl =  "jdbc:sqlserver://"+ip+":"+port+";DatabaseName="+inst;
    		}else if("PG".equals(db)){
    			Class.forName("org.postgresql.Driver");
    			connUrl =  "jdbc:postgresql://"+ip+":"+port+"/"+inst;
    		}else if("SY".equals(db)){
    			Class.forName("net.sourceforge.jtds.jdbc.Driver");
    			connUrl =  "jdbc:jtds:sybase://"+ip+":"+port+"/"+inst;
    		}else if("MY".equals(db)){
    			Class.forName("com.mysql.jdbc.Driver");
    			connUrl =  "jdbc:mysql://"+ip+":"+port+"/"+inst;
    		}else{
    			throw new Exception("Unsupported type.");
    		}
    		
    		//System.out.println("connUrl:"+connUrl);
    		//System.out.println("user_id:"+user_id);
    		//System.out.println("user_pw:"+user_pw);
    		
    		Properties props = new Properties();
    		props.put("user"		, user_id);
    		props.put("password"	, user_pw);
    		
    		if(!"".equals(CommonUtil.isNull(charset))) props.put("charset"	, charset);
    		
    		conn = DriverManager.getConnection(connUrl, props);
    		
    		//System.out.println("conn:"+conn);
    		if(conn == null) throw new Exception("Connection is null");
    	} catch (Exception e) {
    		throw e;
    	}
    	return conn;
    }
	
}