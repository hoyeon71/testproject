package com.ghayoun.common.util;

import java.io.*;
import java.nio.ByteBuffer;
import java.nio.channels.Channels;
import java.nio.channels.FileChannel;
import java.nio.channels.ReadableByteChannel;

import de.mud.telnet.TelnetWrapper;

public class FileUtil {

	public static long copyFile(InputStream is, FileOutputStream fos) 
												throws IOException{
		long totalSize = 0;
		try{
			byte[] bytes = new byte[2048];
			int len = 0;
			while( (len = is.read(bytes)) > 0 ){                
				fos.write(bytes, 0, len);
				
				totalSize+=len;
			}
		}catch(IOException ioe){
			throw ioe;
		}
		return totalSize;
	}

	public static long copyFileNIO(InputStream is, FileOutputStream fos) 
												throws IOException{
		long totalSize = 0;
		try{
			ByteBuffer buf = ByteBuffer.allocate(2048);
			ReadableByteChannel isc = Channels.newChannel(is);
			FileChannel fosc = fos.getChannel();
			int len = 0;
			while( (len = isc.read(buf)) > 0 ){
	            buf.flip();
	            fosc.write(buf);
	            buf.clear();
	            
	            totalSize+=len;
	        }
		}catch(IOException ioe){
			throw ioe;
		}
		return totalSize;
	}
	
    public static long copyFile(File from_file, File to_file) 
								throws IOException{
    	
    	long totalSize = 0;
    	
    	InputStream is= null;
        FileOutputStream fos = null;
    	try{
			is = new FileInputStream(from_file);
			fos = new FileOutputStream(to_file,false);
			
			byte[] bytes = new byte[2048];
			int len = 0;
			while( (len = is.read(bytes)) > 0 ){                
				fos.write(bytes, 0, len);
				
				totalSize+=len;
			}
		}catch(IOException ioe){
			throw ioe;
		}finally{
			if(is != null) is.close();
			if(fos != null) fos.close();
		}
		return totalSize;
	}
    
    public static long copyFileNIO(File from_file, File to_file) 
								throws IOException{
    	long totalSize = 0;
    	
    	InputStream is= null;
        FileOutputStream fos = null;
    	try{
    		is = new FileInputStream(from_file);
			fos = new FileOutputStream(to_file,false);
			
			ByteBuffer buf = ByteBuffer.allocate(2048);
			ReadableByteChannel isc = Channels.newChannel(is);
			FileChannel fosc = fos.getChannel();
			int len = 0;
			while( (len = isc.read(buf)) > 0 ){
	            buf.flip();
	            fosc.write(buf);
	            buf.clear();
	            
	            totalSize+=len;
	        }
			
		}catch(IOException ioe){
			throw ioe;
		}finally{
			if(is != null) is.close();
			if(fos != null) fos.close();
		}
		return totalSize;
	}
    	
    public static long writeStringToFile(File file, String s) 
								throws IOException{
    	long totalSize = 0;
    	
    	InputStream is= null;
        FileOutputStream fos = null;
    	try{
    		if(!file.exists()){
    			file.createNewFile();
    			file.setExecutable(true, false);
    			file.setReadable(true, false);
    			file.setWritable(true, true);
    		}
			is = org.apache.commons.io.IOUtils.toInputStream(s, "UTF-8");
			fos = new FileOutputStream(file,false);
			
			byte[] bytes = new byte[2048];
			int len = 0;
			while( (len = is.read(bytes)) > 0 ){                
				fos.write(bytes, 0, len);
				
				totalSize+=len;
			}
		}catch(IOException ioe){
			throw ioe;
		}finally{
			if(is != null) is.close();
			if(fos != null) fos.close();
		}
		return totalSize;
	}
	
	
	public static void delDir(File file) {  

		if ( file.exists() ){
			File[] files = file.listFiles();
			for( int i = 0; files!=null && i < files.length; i++) {
				if (files[i].isDirectory()) {
					delDir(files[i]);
				}else{
					files[i].delete();
				}
			}
			file.delete();
		}
	} 
	
	public static String readFile(File f) {
		
		InputStream in = null;
		String output = "";
		try {
			in = new FileInputStream(f);
			BufferedReader br = new BufferedReader(new InputStreamReader(in,"UTF8"));
			
			String line = null;
			while((line = br.readLine())!=null)
			{
				output += (line+"\n");
			}
			
		} catch (Exception e) {
			e.printStackTrace();      
		} finally {
			try {
				if(in!=null){in.close();in=null;};
			} catch(Exception e) {} 
		}
		return output;
	}
		
}