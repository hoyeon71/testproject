package com.ghayoun.common.util;

import java.util.*;
import java.io.*;
import java.text.*;

import javax.servlet.http.HttpSession;

public class TaskCertityHp extends TimerTask {
	HttpSession ses = null;
	
	public TaskCertityHp(HttpSession s,String dest_phone, String certify_num){
		ses = s;
		
		ses.setAttribute("DEST_PHONE",dest_phone);
		ses.setAttribute("CERTIFY_NUM",certify_num);
	}
	
	public void run() {
		try{
			ses.setAttribute("DEST_PHONE",null);
			ses.setAttribute("CERTIFY_NUM",null);
		}catch(Exception e){}
	}
}