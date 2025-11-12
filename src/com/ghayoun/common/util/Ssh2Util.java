package com.ghayoun.common.util;


import java.io.BufferedReader;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.Properties;
import com.jcraft.jsch.Channel;
import com.jcraft.jsch.ChannelExec;
import com.jcraft.jsch.JSch;

public class Ssh2Util {
	
	private String output = "";
	
	public Ssh2Util(String hostname, int port, String username, String password, String cmd, String lang) throws IOException {
		
		InputStream in						= null;
		FileOutputStream fos				= new FileOutputStream("ssh_log.txt");
		com.jcraft.jsch.Session jschsess 	= null;
		
		try {
			
			JSch jsch		= new JSch();
			Properties conf = new Properties();
			
			conf.put("StrictHostKeyChecking", "no");
			
			jschsess = jsch.getSession(username, hostname);
			jschsess.setConfig(conf);
			jschsess.setPort(port);
			jschsess.setPassword(password);
			jschsess.connect();
			
			Channel channel = jschsess.openChannel("exec");
			((ChannelExec)channel).setPty(true);
			((ChannelExec)channel).setCommand(cmd);
			channel.setInputStream(null);
			((ChannelExec)channel).setErrStream(fos);
			in = channel.getInputStream();
			
			channel.connect();
			
//			BufferedReader br = new BufferedReader(new InputStreamReader(in, lang));
			BufferedReader br = new BufferedReader(new InputStreamReader(in));
			
			String line = "";
			byte[] tmp 	= new byte[1024];
			
			while (true) {
				while (in.available() > 0) {
					int i = in.read(tmp, 0, 1024);
					
					if ( i < 0 )
						break;
					
					output += new String(tmp, 0, i);
				}
				
				if ( channel.isClosed() ) {
					if ( in.available() > 0 ) {
						int i = in.read(tmp, 0, 1024);
						
						output += new String(tmp, 0, i);
						output += "</br>";
					}
					
					break;
				}
				
				try {
					
				} catch (Exception e) {}				
			}
			
			channel.disconnect();
			jschsess.disconnect();			
		} catch (Exception e) {
			output += "Error : " + e.toString();
		}
	}
	
	public String getOutput() {
		return output;
	}

}
