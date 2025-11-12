package com.ghayoun.common.util;

import com.sshtools.j2ssh.SshClient;
import com.sshtools.j2ssh.authentication.AuthenticationProtocolState;
import com.sshtools.j2ssh.authentication.PasswordAuthenticationClient;
import com.sshtools.j2ssh.transport.IgnoreHostKeyVerification;
import com.sshtools.j2ssh.session.*;
import com.sshtools.j2ssh.connection.*;
import com.sshtools.j2ssh.io.*;
import java.io.*;
 
public class SshUtil {
   
	private String output = "";
	
	public SshUtil(String hostname, int port, String username, String password, String cmd, int limit) {
		
		InputStream in = null;
		SshClient conn = null;
        PasswordAuthenticationClient authentication = null;
		try {
			
			conn = new SshClient();
			conn.setSocketTimeout(20000);
			conn.connect(hostname,port, new IgnoreHostKeyVerification());
			
			authentication = new PasswordAuthenticationClient();
            authentication.setUsername(username);
            authentication.setPassword(password);
 
            int result = conn.authenticate(authentication);
            
            if (result == AuthenticationProtocolState.COMPLETE)
            {
            	SessionChannelClient session =  conn.openSessionChannel();
            	
            	/*
            	session.executeCommand(cmd);
            	IOStreamConnector out = new IOStreamConnector();
            	ByteArrayOutputStream bos = new ByteArrayOutputStream(); 
            	out.connect(session.getInputStream(), bos );
            	session.getState().waitForState(ChannelState.CHANNEL_CLOSED);
            	
            	String[] aTmp = null;
            	if(limit>0) aTmp = bos.toString().split("\n", limit);
            	else aTmp = bos.toString().split("\n");
            	for( int i=0; i<aTmp.length; i++ ){
            		output += (aTmp[i]+"\n");
            	}
            	
            	bos.close();
            	out.close();
            	*/
            	
            	if(session.requestPseudoTerminal("vt220", 0, 0, 0, 0, "") ){
            		
	            	if(session.startShell()) {
	            			
	            		session.getOutputStream().write((cmd+"\n").getBytes());
	            		session.getOutputStream().write("exit\n".getBytes());
	            		session.getOutputStream().flush();
	            		
	            		in = session.getInputStream();
			    		BufferedReader br = new BufferedReader(new InputStreamReader(in,"utf8"));
			    		
			    		int iChk = 0;
				   		while (true)
				   		{
				   			String line = br.readLine();
				   			
				   			if ( line.indexOf(username+" [1]")>-1){
				   				line = line.substring(line.indexOf("]")+1,line.length());
				   				iChk++;
				   			}
				   			if (line == null) break;
				   			if( iChk==0 ) continue;
				   			
				   			if (line.indexOf(username+" [2]")>-1) break;
				   			
				   			output += (line+"\n");
				   			
				   			limit--;
				   			if(limit < 1) break;
				   		}
	            	}
	            		
	            }
	            
            	session.close();
            }
		
		} catch (Exception e) {
			//e.printStackTrace();      
		} finally {
			try {
				if(in!=null){in.close();in=null;};
				if(conn != null){ conn.disconnect(); conn=null;}
			} catch(Exception e) {} 
		}
	}
 
	public String getOutput() {
		return output;
	}
	
}