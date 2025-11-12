package com.ghayoun.common.util;

import java.io.*;

import de.mud.telnet.*;

public class TelnetUtil {
   
	private String output = "";
	
	public TelnetUtil(String hostname, int port, String username, String password, String cmd, int limit) {
		
		TelnetWrapper telnet = new TelnetWrapper();
		InputStream in = null;
		try {
			telnet.connect(hostname, port);
			telnet.login(username, password);
			telnet.setPrompt(username);
			telnet.send(cmd);
			
			in = telnet.getInputStream();
			BufferedReader br = new BufferedReader(new InputStreamReader(in));
			
			boolean limitChk = false;
			if(limit>0) limitChk = true;
			String line = null;
			while((line = br.readLine())!=null)
			{
				telnet.getSocket().setSoTimeout(3000);
				output += (line+"\n");
				
				if(limitChk){
					limit--;
					if(limit < 1) break;
				}
			}
			
		} catch (Exception e) {
			//e.printStackTrace();      
		} finally {
			try {
				if(in!=null){in.close();in=null;};
				if(telnet != null){ telnet.disconnect(); telnet=null;}
			} catch(Exception e) {} 
		}
	}
 
	public String getOutput() {
		return output;
	}
	
}