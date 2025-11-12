package com.ghayoun.common.util;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.chilkatsoft.CkFtp2Progress;
import com.chilkatsoft.CkTask;

public class MyFtpProgress extends CkFtp2Progress{

	  Logger logger = LoggerFactory.getLogger(this.getClass());
	
	  public int percent = 0;
	  
	  @Override
	public boolean AbortCheck()
	  	{
	      
	      return false;
	  	}
	  	
	  @Override
	public boolean PercentDone(int pctDone)
	  {
		  percent = pctDone;
		  return false;
	  }
	  
	  @Override
	public void ProgressInfo(String name, String value)
	  {
	   
	  }
	  
	  @Override
	public void TaskCompleted(CkTask task)
	  {
	     
	  }
	  
	  @Override
	public boolean BeginDownloadFile(String filenm){
		 
		  return false;
	  }
	  @Override
	public boolean VerifyDownloadDir(String dir){
		 
		  return false;
	  }
	  @Override
	public boolean BeginUploadFile(String filenm){
		
		  return false;
	  }
	  @Override
	public boolean VerifyUploadDir(String dir){
		  
		 
		  return false;
	  }
	  @Override
	public boolean VerifyDeleteFile(String filenm){
		  
		 
		  return false;
	  }
	  @Override
	public boolean VerifyDeleteDir(String dir){
		  
		  
		  return false;
	  }
	  @Override
	public void EndUploadFile(String filename, long filesize){
		  
		  double bytes = filesize;
		  double kilobytes = 0;
		  kilobytes = (bytes / 1024);
		  String size = Math.ceil(kilobytes)+"Kb";
		  
		  logger.debug(filename+"--"+size);
	  }
	  @Override
	public void EndDownloadFile(String filename, long filesize){
		
		  double bytes = filesize;
		  double kilobytes = 0;
		  kilobytes = (bytes / 1024);
		  String size = Math.ceil(kilobytes)+"Kb";
		  
		  logger.debug(filename+"--"+size);
	  }
	  @Override
	public void UploadRate(long filesize, long param2){
		  double bytes = filesize;
		  double kilobytes = 0;
		  kilobytes = (bytes / 1024);
		  String size = Math.ceil(kilobytes)+"Kb";
		  
		  System.out.println(percent+"%--"+size);
	  }
	  @Override
	public void DownloadRate(long filesize, long param2){
		  double bytes = filesize;
		  double kilobytes = 0;
		  kilobytes = (bytes / 1024);
		  String size = Math.ceil(kilobytes)+"Kb";
		  
		  System.out.println(percent+"%--"+size);
	  }
}
