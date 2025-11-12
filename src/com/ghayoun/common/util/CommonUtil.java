package com.ghayoun.common.util;

import java.util.*;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.regex.Pattern;
import java.io.*;
import java.text.*;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.nio.CharBuffer;
import java.nio.charset.Charset;
import java.nio.charset.CharsetDecoder;
import java.security.*;

import javax.crypto.*;

import java.security.*;
import java.security.spec.*;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.sql.DataSource;

import org.quartz.CronExpression;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.context.*;
import org.springframework.web.context.*;
import org.springframework.web.context.support.*;
import org.springframework.web.context.request.*;

import com.google.gson.*;

import sun.util.logging.resources.logging;

import com.ghayoun.ctm.CtmEmDb;
import com.ghayoun.ctm.bean.*;
import com.ghayoun.works.component.FileTransComp;
import com.ghayoun.works.domain.*;
import com.ghayoun.works.service.*;

@SuppressWarnings({ "unused", "unchecked" })
public class CommonUtil {
	
	private static final Logger logger = LoggerFactory.getLogger(CommonUtil.class);
	
	public static void logger(String s, Exception e){
		if(e!=null) logger.error(s,e);
		else logger.info(s);
	}
	
	public static boolean isWindows(){
		if(System.getProperty("os.name").startsWith("Windows")){
			return true;
		}
		return false;
	}
	
	public static boolean isPW(String pw){
		//System.out.println(pw);
		//System.out.println(pw.matches("^(.*[a-zA-Z]+.*)$"));
		//System.out.println(pw.matches("^(.*[0-9]+.*)$"));
		//System.out.println(pw.matches("^(.*[!,@,#,$,%,^,&,*,?,_,~]+.*)$"));
		
		if(pw.length()<8) return false;
		
		if( pw.matches("^(.*[a-zA-Z]+.*)$") 
				&& pw.matches("^(.*[0-9]+.*)$") 
				&& pw.matches("^(.*[!,@,#,$,%,^,&,*,?,_,~]+.*)$") ) return true;
		
		return false;
	}

	public static long getFileUploadMaxSize(){
		long maxSize = 0;
		try{
			maxSize = Long.parseLong(CommonUtil.getMessageEnvProp("file.upload.maxsize"));	
		}catch(Exception e){
			e.printStackTrace();
		}
		return maxSize;
	}

	public static String getFileUploadMaxSizeMb(){
		String maxSize = "";
		try{
			maxSize = comma((long)Math.floor(getFileUploadMaxSize()/1024/1024));	
		}catch(Exception e){
			e.printStackTrace();
		}
		
		return maxSize;
	}
	
	public static void sleepRun(final long ms){
		ExecutorService es = Executors.newSingleThreadExecutor();
		try{
			es.submit(new Callable<Integer>(){
				public Integer call(){
			    	try{
			    		Thread.sleep(ms);
			    	}catch(Exception e){}
			    	
			    	return 1;
			    }
			}).get();
		}catch(Exception e){}finally{
			es.shutdown();
		}
	}
	
	public static String getRemoteIp(HttpServletRequest req) {
		
		String ip = "";
		if("".equals(ip) || "unknown".equalsIgnoreCase(ip) ) ip = isNull(req.getHeader("X-FORWARDED-FOR"));
		if("".equals(ip) || "unknown".equalsIgnoreCase(ip) ) ip = isNull(req.getHeader("Proxy-Client-IP"));
		if("".equals(ip) || "unknown".equalsIgnoreCase(ip) ) ip = isNull(req.getHeader("WL-Proxy-Client-IP"));
		if("".equals(ip) || "unknown".equalsIgnoreCase(ip) ) ip = isNull(req.getHeader("HTTP_CLIENT_IP"));
		if("".equals(ip) || "unknown".equalsIgnoreCase(ip) ) ip = isNull(req.getHeader("HTTP_X_FORWARDED_FOR"));
		if("".equals(ip) || "unknown".equalsIgnoreCase(ip) ) ip = req.getRemoteAddr();
		
		return ip;
	}
	
	public static String toXml10(String s){
		String ret = isNull(s);
		String xml10 = "[^"
            + "\u0009"    
            + "\r"    
            + "\n"    
            + "\u0020-\uD7FF"
            + "\uE000-\uFFFD"
            + "\u10000-\u10FFF"
            + "]+";
		
		return ret.replaceAll(xml10,"");
	}
	
	public static String toJsonList(List beanList) {
		
		String js = "[]";
		
		if(beanList!=null){
			js = new Gson().toJson(beanList);
		}
		
		return js;
	}
	
	public static String toMd5(String s) {
		byte[] temp = s.getBytes();
		String result = null;

		try{
			java.security.MessageDigest md5 = java.security.MessageDigest.getInstance("MD5");
			md5.update(temp);
			result = toHex(md5.digest());
		} catch(Exception e) {
			return null;
		}
		return result;
	}
	
	public static String toSha256(String s, String _s) {
		byte[] temp = null;
		if(_s!=null && !"".equals(_s)) temp = (_s.substring(0,1)+(_s.length()-1)+s).getBytes();
		else temp = s.getBytes();
		String result = null;

		try{
			java.security.MessageDigest sha256 = java.security.MessageDigest.getInstance("SHA-256");
			sha256.update(temp);
			result = toHex(sha256.digest());
			
		} catch(Exception e) {
			return null;
		}
		return result;
	}
	
	public static String toCrypEnc(String s) {
		String result = null;

		try{
			Crypto crypto = new Crypto();
			result = crypto.encrypt(s);
		} catch(Exception e) {
			return null;
		}
		return result;
	}
	
	public static String toCrypDec(String s) {
		String result = null;
		
		if(s == null) return "";
		try{
			Crypto crypto = new Crypto();
			result = crypto.decrypt(s);
		} catch(Exception e) {
			return "";
		}
		return result;
	}
	
	public static String getCertifyNum() {
		String result = "";

		Random r = new Random();
		for(int i=0;i<6;i++){
			result+=r.nextInt(9);
		}
		return result;
	}
	
	public static String toHtmlEnc(String s){
		if(s == null){
			return "";
		}else{
			return s.replaceAll("\"", "&quot;").replaceAll("'", "&apos;").replaceAll("'", "&#39;").replaceAll("<", "&lt;").replaceAll(">", "&gt;");
		} // end of if
	}
	
	public static String toHtmlDec(String s){
		if(s == null){
			return "";
		}else{
			return s.replaceAll("&quot;", "\"").replaceAll("&apos;", "'").replaceAll("&#39;", "'").replaceAll("&lt;", "<").replaceAll("&gt;",">").replaceAll("&amp;","&");
		} // end of if
	}
	
	
	public static String lpad(String s1, int n, String s2){
		String result = "";
		
		for(int i=0; i<(n-s1.length());i++){
			result += s2;
		}
		result = result+s1;
		return result;
	}

	public static String rpad(String s1, int n, String s2){
		String result = "";
		
		for(int i=0; i<(n-s1.length());i++){
			result += s2;
		}
		result = s1+result;
		return result;
	}
	
	public static String getOnlyNum(String s){
		return (isNull(s).replaceAll("[^0-9]", ""));
	}
	
	public static String getFileKb(String str){
		String kb = "";
		if( str != null && str != "" ){
			int idx = str.lastIndexOf(".");

			if( idx != -1 ){
				kb = str.substring(idx+1,str.length());
			}
		}
		return kb;
	}
	
	public static List setRowNums(List l, Paging paging) {
		try {
			int row_num = 1;
			if(paging!=null) row_num = paging.getSkipRowSize()+1;
			for(int i=0; l!=null&&i<l.size();i++){
				
				Object obj = l.get(i);
				Class c = obj.getClass();
				
				Method m = c.getMethod("setRow_num", new Class[] {int.class});
				m.invoke(obj, new Object[] {row_num+i});
				l.set(i, obj);
			}
			
		} catch (Exception e) {
			return l;
		}
		return l;
	}
	
	public static Object callMethod(Object obj, String methodName) {
		Class c = obj.getClass();
		try {
			Method m = c.getMethod(methodName, new Class[] {});
			return m.invoke(obj, new Object[] {});
		} catch (Exception e) {
			return null;
		}
	}
	
	public static String getDateFormat(int type, String date){
		
		String sDate = isNull(date);
		try{
			String sTmp = sDate;
			if(type==1){
				if( sTmp.length()==14 ){
					sDate = sTmp.substring(0,4)+"/"+ sTmp.substring(4,6)+"/"+ sTmp.substring(6,8)+" "+ sTmp.substring(8,10)+":"+sTmp.substring(10,12)+":"+ sTmp.substring(12,14);
				}else if( sTmp.length()==12 ){
					sDate = sTmp.substring(0,4)+"/"+ sTmp.substring(4,6)+"/"+ sTmp.substring(6,8)+" "+ sTmp.substring(8,10)+":"+sTmp.substring(10,12);
				}else if( sTmp.length()==8 ){
					sDate = sTmp.substring(0,4)+"/"+ sTmp.substring(4,6)+"/"+ sTmp.substring(6,8);
				}
			}else if(type==2){
				if( sTmp.length()==14 ){
					sDate = sTmp.substring(4,6)+"/"+ sTmp.substring(6,8)+" "+ sTmp.substring(8,10)+":"+sTmp.substring(10,12)+":"+ sTmp.substring(12,14);
				}else if( sTmp.length()==12 ){
					sDate = sTmp.substring(4,6)+"/"+ sTmp.substring(6,8)+" "+ sTmp.substring(8,10)+":"+sTmp.substring(10,12);
				}else if( sTmp.length()==8 ){
					sDate = sTmp.substring(4,6)+"/"+ sTmp.substring(6,8);
				}
			}else if(type==3){
				if( sTmp.length()==14 ){
					sDate = sTmp.substring(0,4)+"년 "+ Integer.parseInt(sTmp.substring(4,6))+"월 "+ Integer.parseInt(sTmp.substring(6,8))+"일 "+ sTmp.substring(8,10)+":"+sTmp.substring(10,12)+":"+ sTmp.substring(12,14);
				}else if( sTmp.length()==12 ){
					sDate = sTmp.substring(0,4)+"년 "+ Integer.parseInt(sTmp.substring(4,6))+"월 "+ Integer.parseInt(sTmp.substring(6,8))+"일 "+ sTmp.substring(8,10)+":"+sTmp.substring(10,12);
				}else if( sTmp.length()==8 ){
					sDate = sTmp.substring(0,4)+"년 "+ Integer.parseInt(sTmp.substring(4,6))+"월 "+ Integer.parseInt(sTmp.substring(6,8))+"일 ";
				}
			}else if(type==4){
				if( sTmp.length()==14 ){
					sDate = sTmp.substring(0,4)+"-"+ sTmp.substring(4,6)+"-"+ sTmp.substring(6,8)+" "+ sTmp.substring(8,10)+":"+sTmp.substring(10,12)+":"+ sTmp.substring(12,14);
				}else if( sTmp.length()==12 ){
					sDate = sTmp.substring(0,4)+"-"+ sTmp.substring(4,6)+"-"+ sTmp.substring(6,8)+" "+ sTmp.substring(8,10)+":"+sTmp.substring(10,12);
				}else if( sTmp.length()==8 ){
					sDate = sTmp.substring(0,4)+"-"+ sTmp.substring(4,6)+"-"+ sTmp.substring(6,8);
				}
			}
		}catch(Exception e){
			return "";
		}
		return sDate;
	}
	
	public static String getDateFormat(int type, String date, String s){
		
		String sDate = isNull(date);
		if("".equals(sDate)) return s;
		try{
			String sTmp = sDate;
			if(type==1){
				if( sTmp.length()==14 ){
					sDate = sTmp.substring(0,4)+"/"+ sTmp.substring(4,6)+"/"+ sTmp.substring(6,8)+" "+ sTmp.substring(8,10)+":"+sTmp.substring(10,12)+":"+ sTmp.substring(12,14);
				}else if( sTmp.length()==12 ){
					sDate = sTmp.substring(0,4)+"/"+ sTmp.substring(4,6)+"/"+ sTmp.substring(6,8)+" "+ sTmp.substring(8,10)+":"+sTmp.substring(10,12);
				}else if( sTmp.length()==8 ){
					sDate = sTmp.substring(0,4)+"/"+ sTmp.substring(4,6)+"/"+ sTmp.substring(6,8);
				}
			}else if(type==2){
				if( sTmp.length()==14 ){
					sDate = sTmp.substring(4,6)+"/"+ sTmp.substring(6,8)+" "+ sTmp.substring(8,10)+":"+sTmp.substring(10,12)+":"+ sTmp.substring(12,14);
				}else if( sTmp.length()==12 ){
					sDate = sTmp.substring(4,6)+"/"+ sTmp.substring(6,8)+" "+ sTmp.substring(8,10)+":"+sTmp.substring(10,12);
				}else if( sTmp.length()==8 ){
					sDate = sTmp.substring(4,6)+"/"+ sTmp.substring(6,8);
				}
			}else if(type==3){
				if( sTmp.length()==14 ){
					sDate = sTmp.substring(0,4)+"년 "+ Integer.parseInt(sTmp.substring(4,6))+"월 "+ Integer.parseInt(sTmp.substring(6,8))+"일 "+ sTmp.substring(8,10)+":"+sTmp.substring(10,12)+":"+ sTmp.substring(12,14);
				}else if( sTmp.length()==12 ){
					sDate = sTmp.substring(0,4)+"년 "+ Integer.parseInt(sTmp.substring(4,6))+"월 "+ Integer.parseInt(sTmp.substring(6,8))+"일 "+ sTmp.substring(8,10)+":"+sTmp.substring(10,12);
				}else if( sTmp.length()==8 ){
					sDate = sTmp.substring(0,4)+"년 "+ Integer.parseInt(sTmp.substring(4,6))+"월 "+ Integer.parseInt(sTmp.substring(6,8))+"일 ";
				}
			}
		}catch(Exception e){
			return "";
		}
		return sDate;
	}
	public static String getDateFormat(String date, String s){
		String sDate = isNull(date);
		if("".equals(sDate)) return sDate;
		try{
			SimpleDateFormat formatter = new SimpleDateFormat("yyyy"+s+"MM"+s+"dd");
			SimpleDateFormat formatter1 = new SimpleDateFormat("yyyyMMdd");
			sDate = formatter1.format(formatter.parse(sDate));
		}catch(Exception e){
			return "";
		}
		return sDate;
	}
	
    
	/**
	 * 한글인코딩
	 * @param String
	 * @return
	 */
	public static String encode(String str){
		try {
			return new String(str.getBytes("8859_1"), "UTF-8");
		} catch (Exception e){return null;}

	}
	
	/*
	 * 영문을 한글로 변환
	 */
	public static String E2K( String english ){
		String korean = null;
	
		if (english == null ) return "";
		
		try { 
			korean = new String(new String(english.getBytes("8859_1"), "KSC5601"));
		}
		catch( Exception e ){
			korean = new String(english);
		}
		return korean.trim();
	}

	public static String K2E( String korean ){
		String english = null;
	
		if (korean == null ) return "";
		
		try { 
			english = new String(new String(korean.getBytes("KSC5601"), "8859_1"));
		}
		catch( Exception e ){
			english = new String(korean);
		}
		return english.trim();
	}

	/*
	 * 영문을 한글로 변환
	 */
	public static String E2K( String english, String s ){
		String korean = null;
	
		if("".equals(isNull(english))) return s;
		
		try { 
			korean = new String(new String(english.getBytes("8859_1"), "KSC5601"));
		}
		catch( Exception e ){
			korean = new String(english);
		}
		return korean.trim();
	}

	public static String K2E( String korean, String s ){
		String english = null;
	
		if("".equals(isNull(korean))) return s;
		
		try { 
			english = new String(new String(korean.getBytes("KSC5601"), "8859_1"));
		}
		catch( Exception e ){
			english = new String(korean);
		}
		return english.trim();
	}


	public static String toKorHex(String s){
		
		try { 
			if("".equals(isNull(s))){
				return "";
			}else{
				byte[] b = s.getBytes("KSC5601");
				StringBuffer sb = new StringBuffer();
				for(int i=0; i<b.length; i++){
					int hexVal = b[i]&0xFF;
					if ( hexVal < 0x10 ){
						sb.append("0"+Integer.toHexString(hexVal));
					}else{
						sb.append(Integer.toHexString(hexVal));
					}
				}
				return sb.toString();
			}
		}
		catch( Exception e ){
			return "";
		}
		
	}
	
	public static String toHexKor(String s){
		
		try { 
			if("".equals(isNull(s))){
				return "";
			}else{
				byte[] b = new byte[s.length() / 2];
				for (int i = 0; i < b.length; i++) {
					b[i] = (byte) Integer.parseInt(s.substring(2 * i, 2 * i + 2), 16);
				}
				return new String( b, "KSC5601");
			}
		}
		catch( Exception e ){
			return "";
		}
		
	}
	
	public static byte[] hexToByteArray(String hex) {
        if (hex == null || hex.length() % 2 != 0) {
            return new byte[]{};
        }

        byte[] bytes = new byte[hex.length() / 2];
        for (int i = 0; i < hex.length(); i += 2) {
            byte value = (byte)Integer.parseInt(hex.substring(i, i + 2), 16);
            bytes[(int) Math.floor(i / 2)] = value;
        }
        return bytes;
    }
	
	public static String toHex(byte[] b){
		
		try { 
			StringBuffer buf = new StringBuffer();
			
			for(int i=0;i< b.length;i++){
				int hexVal = b[i]&0xFF;
				if ( hexVal < 0x10 ){
					buf.append("0"+Integer.toHexString(hexVal));
				}else{
					buf.append(Integer.toHexString(hexVal));
				}
			}
	    	
	    	return buf.toString();
		}
		catch( Exception e ){
			return "";
		}
		
	}
	
	public static String toCharsetMatchDec(String s, String charset){
		if(s==null) return "";
		
		String chks[] = {"UTF-8","MS949"};
		for(int i=0;i<chks.length;i++){
			try{
				CharsetDecoder cd = Charset.forName(chks[i]).newDecoder();
				cd.reset();
				CharBuffer cb = cd.decode(ByteBuffer.wrap(s.getBytes(charset)));
				
				return cb.toString();
			}catch(Exception e){
				continue;
			}
		}
		return s;
	}
	
	public static List<String> toArrayList(String[] a){
		return new ArrayList(Arrays.asList(a));
	}
	
	public static String[] toListArray(List<String> l){
		String[] a = new String[l.size()];
		return l.toArray(a);
	}
	
	public static List<String> getKeys(Set<?> set){
		List<String> rets = new ArrayList<String>();
		
		Iterator<?> iter = set.iterator();
		while(iter.hasNext()){
			rets.add(CommonUtil.isNull(iter.next()));
		}
		return rets;
	}
	
	
	 /**
	 * 금액comma
	 * @param String
	 * @return
	 */
	public static String comma(String s)
    {
		if("".equals(isNull(s))) return s;
        try
        {
        	String tmp="";
        	String tmp2="";
        	if(s.indexOf(".",0) > -1 ){
        		tmp = s.substring(0,s.indexOf(".",0));
        		tmp2 =  s.substring(s.indexOf(".",0));
        	} else {
        		tmp = s;
        	}

        	long i = Long.parseLong(tmp);
            DecimalFormat decimalformat = new DecimalFormat("###,###,###,###");
            return decimalformat.format(i) +  tmp2;
        }
        catch(Exception exception)
        {
            return s;
        }
    }
	 /**
	 * 금액comma
	 * @param long
	 * @return
	 */
	 public static String comma(long i )
	    {
	        try
	        {
	            DecimalFormat decimalformat = new DecimalFormat("###,###,###,###");
	            return decimalformat.format(i);
	        }
	        catch(Exception exception)
	        {
	            return "" + i;
	        }
	    }


	 /**
		 * 문자열 치환
		 *
		 * @param str source String
		 * @param oldStr 바꿀 문자열
		 * @param newStr 바뀔 문자열
		 * @return String 변경된 문자열
		 */
		public static String replace(String str, String oldStr, String newStr){
			StringBuffer sb = new StringBuffer(str);
			int offset = sb.toString().indexOf(oldStr);
			int oldlength = oldStr.length();
			int newlength = newStr.length();

			while(offset >= 0){
			    sb.replace(offset,offset + oldlength, newStr);
			    offset = sb.toString().indexOf(oldStr, offset + newlength);
			}

			return sb.toString();
		}
		
		/**
		 * 문자열이 Null이면 ""을 리턴한다.
		 *
		 * @param value 바꿀 문자열
		 * @return value null이면 ""리턴
		 */
		public static String isNull(Object o){
			if(o == null){
				return "";
			}else{
				return o.toString().trim();
			} // end of if
		}
		
		public static String isNull(Object o, Object s){
			if("".equals(isNull(o))){
				return isNull(s);
			}else{
				return o.toString().trim();
			} // end of if
		}
		
		/**
		 * 문자열이 Null이면 ""을 리턴한다.
		 *
		 * @param value 바꿀 문자열
		 * @return value null이면 ""리턴
		 */
		public static String toString(String value){
			if(value == null){
				return "";
			}else{
				return value;
			} // end of if
		}

		/**
		 * 문자열이 Null이면 ""을 리턴한다.
		 *
		 * @param value 바꿀 문자열
		 * @param change 대체 문자열
		 * @return value 바뀐 문자열
		 */
		public static String toString(String value, String change){
			if(value == null || value.length() < 1){
				return change;
			}else{
				return value;
			} // end of if
		}

		/**
		 * 글자수제한
		 *
		 * @param src 바꿀문자열
		 * @param trail 꼬리표(ex, "...")
		 * @param length 제한 할 길이
		 */
		public static String cropString(String value, String trail, int length){
			String temp = value;

			if(value == null)	return "";

			if(value.length() > length){
				temp = value.substring(0, length) + trail;
			}

			return temp;
		}
		
		public static String getDiffTime(String start, String end) {
			try{
			if( !"".equals(isNull(start)) && !"".equals(isNull(end))){
				SimpleDateFormat formatter = new SimpleDateFormat("yyyyMMddHHmmss");
			    Date startDate = formatter.parse(start);
			    Date endDate = formatter.parse(end);
			    
			    String s = getTimeFormat((int)((endDate.getTime() - startDate.getTime()) / 1000 ));
			    
			    return s;
		    }
			}catch(Exception e){
				e.printStackTrace();
			}
		    return "";
		}


		public static int getDiffTimeSec(String start, String end) {
		    int ret = 0;
			
			try{
				if( !"".equals(isNull(start)) && !"".equals(isNull(end))){
					SimpleDateFormat formatter = new SimpleDateFormat("yyyyMMddHHmmss");
				    Date startDate = formatter.parse(start);
				    Date endDate = formatter.parse(end);
				    
				    ret = (int)((endDate.getTime() - startDate.getTime()) / 1000 );
				    
				}
			}catch(Exception e){
				e.printStackTrace();
			}
			
		    return ret;
		}

	public static Object beanTobean(Object bean1, Object bean2){
		org.springframework.beans.BeanUtils.copyProperties(bean1,bean2);
		return bean2;
	}
	
	public static Map beanTomap(Object bean){
		try{
			return org.apache.commons.beanutils.BeanUtils.describe(bean);
		}catch(Exception e){
			return null;
		}
	}
	
	public static Map beanTomap(Object bean, List<String> keys){
		try{
			Map m = org.apache.commons.beanutils.BeanUtils.describe(bean);
			List<String> mKeys = CommonUtil.getKeys(m.keySet());
			for(int i=0;i<mKeys.size();i++){
				if( !keys.contains(mKeys.get(i)) ) m.remove(mKeys.get(i));
			}
			
			return m;
		}catch(Exception e){
			return null;
		}
	}
	
	public static String getMessage(String code){
		
		String message = "";
		try{
			message = MessageUtil.getMessage(code, null, Locale.KOREA);
		}catch(Exception e){
			return "";
		}
		return isNull(message);
	}

	public static String getMessageParam(String code, Object args[]){
		String message = "";
		try{
			if(args == null)
				message = MessageUtil.getMessage(code, null, "", Locale.KOREA);
			else
				message = MessageUtil.getMessage(code, args, "", Locale.KOREA);
		}catch(Exception e){
			return "";
		}
	        return isNull(message);
	}
	
	public static String getMessageSplit(String code, String str, String token){
		String message = "";
		try{
			if(str == null){
				message = MessageUtil.getMessage(code, null, "", Locale.KOREA);
			}else{
				String args[] = null;
				if( token != null && token.length()>0){
					args = str.split(token);
				}else{
					args = new String[1];
					args[0] = str;
				}
				message = MessageUtil.getMessage(code, args, "", Locale.KOREA);
			}
		}catch(Exception e){
			return "";
		}
	        return isNull(message);
	}
	
	public static void setParamLinetoList(Map map, String p_nm){
		if(map.get(p_nm) !=null && map.get(p_nm).getClass().equals(String.class)){
			String lines = CommonUtil.isNull(map.get(p_nm));
			if(!"".equals(lines)){
				List<String> lTmp = new ArrayList<String>();
				String[] aTmp = lines.split("\n");
				for(int i=0;i<aTmp.length;i++){
					lTmp.add(aTmp[i].trim());
				}
				map.put(p_nm, lTmp);
			}
		}
	}
	
	public static List<String> getParamList(Map map, String p_nm){
		List<String> paramList = new ArrayList<String>();
		if(map.get(p_nm) != null){
			if(map.get(p_nm).getClass().equals(String.class)){
				paramList.add((String)map.get(p_nm));
			}else{
				String p_nms[] = (String[])map.get(p_nm);
				for(int i=0;i<p_nms.length;i++){
					paramList.add(p_nms[i]);
				}
			}
		}
		return paramList;
	}
	
	public static List<Map<String,Object>> getParamMapList(String p_nm, Map<String,Object> map){
		List<Map<String,Object>> paramMapList = new ArrayList<Map<String,Object>>();
		
		List<String> _p_nms = null;
		if(p_nm.indexOf(",")>-1){
			_p_nms = CommonUtil.toArrayList(p_nm.split(","));
			p_nm = _p_nms.get(0);
		}
		
		if(map.get(p_nm) != null){
			if(map.get(p_nm).getClass().equals(String.class)){
				paramMapList.add(map);
			}else{
				String p_nms[] = (String[])map.get(p_nm);
				for(int i=0;i<p_nms.length;i++){
					Map<String,Object> mTmp = new HashMap<String,Object>();
					
					Iterator<String> iter = map.keySet().iterator();
					while(iter.hasNext()){
						String key = iter.next();
						
						if(map.get(key)!=null){
							if(map.get(key).getClass().equals(String.class)){
								mTmp.put(key,(String)map.get(key));
							}else if(map.get(key).getClass().equals(String[].class)){
								if(_p_nms!=null && !_p_nms.contains(key)) continue;
								mTmp.put(key,((String[])map.get(key))[i]);
							}
						}
						
					}
					
					paramMapList.add(mTmp);
				}
			}
		}
		
		return paramMapList;
	}
	
	public static Map collectParameters(HttpServletRequest req) throws Exception{
		Enumeration paramNames = req.getParameterNames();
		String key = null;
		String values[] = null;
		Map<String, Object> map = new HashMap<String, Object>();
		while( paramNames.hasMoreElements() ) {
			key = (String)paramNames.nextElement();
			values = req.getParameterValues(key);
			
			if( values != null && values.length == 1){
				map.put(key, toHtmlEnc(values[0].trim()));
			}else{
				for(int i=0;i<values.length;i++){
					values[i] = toHtmlEnc(values[i].trim());
				}
				map.put(key, values);
			}
		}
		//System.out.println(map);
		
		map.put("REQUEST",req);
		
		return map;
	}
	
	public static Map collectParametersMulti(HttpServletRequest req) throws Exception{
		
		MultipartHttpServletRequest multi = (MultipartHttpServletRequest) req;
		
		Enumeration paramNames = multi.getParameterNames();
		String key = null;
		String values[] = null;
		Map<String, Object> map = new HashMap<String, Object>();
		
		while( paramNames.hasMoreElements() ) {
			key = (String)paramNames.nextElement();
			values = multi.getParameterValues(key);
			
			if( values != null && values.length == 1){
				map.put(key, toHtmlEnc(values[0].trim()));
			}else{
				for(int i=0;i<values.length;i++){
					values[i] = toHtmlEnc(values[i].trim());
				}
				map.put(key, values);
			}
		}
		//System.out.println(map);
		
		map.put("MREQUEST",multi);
		
		return map;
		
	}
	
	public static void dispatch (HttpServletRequest request, 
							HttpServletResponse response, 
							String returnPage) throws javax.servlet.ServletException, java.io.IOException {
		ServletContext sc 		= request.getSession().getServletContext();
		RequestDispatcher rd 	= sc.getRequestDispatcher(returnPage);
		rd.forward(request, response);
	}
    
	public static void redirect (HttpServletRequest request, 
						HttpServletResponse response, 
						String returnPage) throws javax.servlet.ServletException, java.io.IOException {
		response.sendRedirect(returnPage);
	}

	public static String getTimeFormat(String sTime){
		sTime = getOnlyNum(sTime);
		if(sTime.length()==6){
			sTime = sTime.substring(0,2)+":"+sTime.substring(2,4)+":"+sTime.substring(4,6);
		}else if(sTime.length()==4){
			sTime = sTime.substring(0,2)+":"+sTime.substring(2,4);
		}
		return sTime;
	}
	
	public static String getTimeFormat(int sec){
		String s = "00:00:00";
		if( sec>0 ){
			int iTmp1 = sec%3600;
			int iSec = iTmp1%60;
			int iHour = (sec - iTmp1)/3600;
			int iMin = (iTmp1 - iSec)/60;
			
			s = ((iHour<10)?"0"+iHour:""+iHour)+":"+((iMin<10)?"0"+iMin:""+iMin)+":"+((iSec<10)?"0"+iSec:""+iSec);
		}
		return s;
	}
	
	public static String getCurDate(String s){     
		
		String result = "";
		
		java.text.SimpleDateFormat formatter = new java.text.SimpleDateFormat("yyyyMMdd"); 
		String today     = formatter.format(new java.util.Date()); 
		String cur_year  = today.substring(0,4);
		String cur_month = today.substring(4,6);
		String cur_day   = today.substring(6,8);
		
		if( "YMD".equals(s) ){
			result = cur_year+cur_month+cur_day;
		}else if( "YM".equals(s) ){
			result = cur_year+cur_month;
		}else if( "MD".equals(s) ){
			result = cur_month+cur_day;
		}else if( "Y".equals(s) ){
			result = cur_year;
		}else if( "M".equals(s) ){
			result = cur_month;
		}else if( "D".equals(s) ){
			result = cur_day;
		}else{
			result = cur_year+cur_month+cur_day;
		}
		
		return result;
	}
	
	public static String getNextDate(String ymd){     
		
		String result = "";
		
		String year 	= ymd.substring(0,4);
		String month = ymd.substring(4,6);
		String day 	= ymd.substring(6,8);
		
		Calendar cal = Calendar.getInstance();
		cal.set(Calendar.YEAR,Integer.parseInt(year));
		cal.set(Calendar.MONTH,Integer.parseInt(month)-1);
		cal.set(Calendar.DATE,Integer.parseInt(day));
		
		cal.add(Calendar.DATE,1);
		
		java.text.SimpleDateFormat formatter = new java.text.SimpleDateFormat("yyyyMMdd"); 
		result = formatter.format(cal.getTime());
		
		return result;
	}
	
	public static String getPreDate(String ymd){     
		
		String result = "";
		
		String year 	= ymd.substring(0,4);
		String month = ymd.substring(4,6);
		String day 	= ymd.substring(6,8);
		
		Calendar cal = Calendar.getInstance();
		cal.set(Calendar.YEAR,Integer.parseInt(year));
		cal.set(Calendar.MONTH,Integer.parseInt(month)-1);
		cal.set(Calendar.DATE,Integer.parseInt(day));
		
		cal.add(Calendar.DATE,-1);
		
		java.text.SimpleDateFormat formatter = new java.text.SimpleDateFormat("yyyyMMdd"); 
		result = formatter.format(cal.getTime());
		
		return result;
	}
	
	public static String getNextDateOfWeek(String ymd){     
		
		String result = "";
		
		String year 	= ymd.substring(0,4);
		String month 	= ymd.substring(4,6);
		String day 		= ymd.substring(6,8);
		
		Calendar cal = Calendar.getInstance();
		cal.set(Calendar.YEAR,Integer.parseInt(year));
		cal.set(Calendar.MONTH,Integer.parseInt(month)-1);
		cal.set(Calendar.DATE,Integer.parseInt(day));
		
		cal.add(Calendar.WEEK_OF_MONTH,1);
		
		java.text.SimpleDateFormat formatter = new java.text.SimpleDateFormat("yyyyMMdd"); 
		result = formatter.format(cal.getTime());
		
		return result;
	}
	
	public static String getPreDateOfWeek(String ymd){     
		
		String result = "";
		
		String year 	= ymd.substring(0,4);
		String month 	= ymd.substring(4,6);
		String day 		= ymd.substring(6,8);
		
		Calendar cal = Calendar.getInstance();
		cal.set(Calendar.YEAR,Integer.parseInt(year));
		cal.set(Calendar.MONTH,Integer.parseInt(month)-1);
		cal.set(Calendar.DATE,Integer.parseInt(day));
		
		cal.add(Calendar.WEEK_OF_MONTH,-1);
		
		java.text.SimpleDateFormat formatter = new java.text.SimpleDateFormat("yyyyMMdd"); 
		result = formatter.format(cal.getTime());
		
		return result;
	}
	
	public static String[] getArrayDateOfWeek(String ymd){     
		
		String result[] = new String[7];
		java.text.SimpleDateFormat formatter = new java.text.SimpleDateFormat("yyyyMMdd"); 
		
		String year 	= ymd.substring(0,4);
		String month 	= ymd.substring(4,6);
		String day 		= ymd.substring(6,8);
		
		Calendar cal = Calendar.getInstance();
		cal.set(Calendar.YEAR,Integer.parseInt(year));
		cal.set(Calendar.MONTH,Integer.parseInt(month)-1);
		cal.set(Calendar.DATE,Integer.parseInt(day));
		
		cal.set(Calendar.WEEK_OF_MONTH,cal.get(Calendar.WEEK_OF_MONTH));
		
		for(int i=0;i<7;i++){
			cal.set(Calendar.DAY_OF_WEEK, (i+1));
			result[i] = formatter.format(cal.getTime());
		}
		
		return result;
	}
	
	public static int getDateOfWeek(String ymd){     
		
		java.text.SimpleDateFormat formatter = new java.text.SimpleDateFormat("yyyyMMdd"); 
		
		String year 	= ymd.substring(0,4);
		String month 	= ymd.substring(4,6);
		String day 		= ymd.substring(6,8);
		
		Calendar cal = Calendar.getInstance();
		cal.set(Calendar.YEAR,Integer.parseInt(year));
		cal.set(Calendar.MONTH,Integer.parseInt(month)-1);
		cal.set(Calendar.DATE,Integer.parseInt(day));
		
		return cal.get(Calendar.DAY_OF_WEEK);
	}

	public static String getDateOfWeekKor(String ymd){     
		
		String[] aDayOfWeek={"일","월","화","수","목","금","토"};
		
		return aDayOfWeek[getDateOfWeek(ymd)-1];
	}
	
	public static String[] getArrayWDayOfMonth(String year,String month,String wd){
		
		List<String> aDayOfWeek=toArrayList("일,월,화,수,목,금,토".split(",")); 
		
		java.text.SimpleDateFormat formatter = new java.text.SimpleDateFormat("yyyyMMdd"); 
		
		Calendar cal = Calendar.getInstance();
		cal.set(Calendar.YEAR,Integer.parseInt(year));
		cal.set(Calendar.MONTH,Integer.parseInt(month)-1);
		cal.set(Calendar.DATE,1);
		cal.set(Calendar.WEEK_OF_MONTH,cal.get(Calendar.WEEK_OF_MONTH));
		
		int iMaxWeekOfMonth = cal.getActualMaximum(Calendar.WEEK_OF_MONTH);
		
		String result[] = new String[iMaxWeekOfMonth];
		for(int i=0;i<iMaxWeekOfMonth;i++){
			cal.set(Calendar.DAY_OF_WEEK, aDayOfWeek.indexOf(wd)+1);
			result[i] = formatter.format(cal.getTime());
			
			cal.add(Calendar.WEEK_OF_MONTH,1);
		}
		
		return result;
	}
	
	public static String[] getArraySundayOfMonth(String year,String month){
		
		java.text.SimpleDateFormat formatter = new java.text.SimpleDateFormat("yyyyMMdd"); 
		
		Calendar cal = Calendar.getInstance();
		cal.set(Calendar.YEAR,Integer.parseInt(year));
		cal.set(Calendar.MONTH,Integer.parseInt(month)-1);
		cal.set(Calendar.DATE,1);
		cal.set(Calendar.WEEK_OF_MONTH,cal.get(Calendar.WEEK_OF_MONTH));
		
		int iMaxWeekOfMonth = cal.getActualMaximum(Calendar.WEEK_OF_MONTH);
		
		String result[] = new String[iMaxWeekOfMonth];
		for(int i=0;i<iMaxWeekOfMonth;i++){
			cal.set(Calendar.DAY_OF_WEEK, 1);
			result[i] = formatter.format(cal.getTime());
			
			cal.add(Calendar.WEEK_OF_MONTH,1);
		}
		
		return result;
	}
	
	public static String getFirstSundayOfMonth(String year,String month){     
		
		String result = "";
		java.text.SimpleDateFormat formatter = new java.text.SimpleDateFormat("yyyyMMdd"); 
		
		Calendar cal = Calendar.getInstance();
		cal.set(Calendar.YEAR,Integer.parseInt(year));
		cal.set(Calendar.MONTH,Integer.parseInt(month)-1);
		cal.set(Calendar.DATE,1);
		
		cal.set(Calendar.WEEK_OF_MONTH,cal.get(Calendar.WEEK_OF_MONTH));
		cal.set(Calendar.DAY_OF_WEEK, 1);
		result = formatter.format(cal.getTime());
		
		return result;
	}
	
	public static String getLastSundayOfMonth(String year,String month){     
		
		String result = "";
		java.text.SimpleDateFormat formatter = new java.text.SimpleDateFormat("yyyyMMdd"); 
		
		Calendar cal = Calendar.getInstance();
		cal.set(Calendar.YEAR,Integer.parseInt(year));
		cal.set(Calendar.MONTH,Integer.parseInt(month)-1);
		cal.set(Calendar.DATE,1);
		
		int iMaxDay = cal.getActualMaximum(Calendar.DAY_OF_MONTH);
		
		cal.set(Calendar.DATE,iMaxDay);
		cal.set(Calendar.WEEK_OF_MONTH,cal.get(Calendar.WEEK_OF_MONTH));
		cal.set(Calendar.DAY_OF_WEEK, 1);
		result = formatter.format(cal.getTime());
		
		return result;
	}
	
	public static String getWeekOfMonth(String ymd){     
		
		String result = "";
		
		String year 	= ymd.substring(0,4);
		String month 	= ymd.substring(4,6);
		String day 		= ymd.substring(6,8);
		
		Calendar cal = Calendar.getInstance();
		cal.set(Calendar.YEAR,Integer.parseInt(year));
		cal.set(Calendar.MONTH,Integer.parseInt(month)-1);
		cal.set(Calendar.DATE,Integer.parseInt(day));
		
		result = cal.get(Calendar.WEEK_OF_MONTH)+"";
		
		return result;
	}

	public static String getLastWeekOfMonth(String ymd){     
		
		String result = "";
		
		String year 	= ymd.substring(0,4);
		String month 	= ymd.substring(4,6);
		String day 		= ymd.substring(6,8);
		
		Calendar cal = Calendar.getInstance();
		cal.set(Calendar.YEAR,Integer.parseInt(year));
		cal.set(Calendar.MONTH,Integer.parseInt(month)-1);
		cal.set(Calendar.DATE,Integer.parseInt(getMaxDayOfMonth(year,month)));
		
		result = cal.get(Calendar.WEEK_OF_MONTH)+"";
		
		return result;
	}
	
	public static String getMaxDayOfMonth(String year,String month){     
		
		Calendar cal = Calendar.getInstance();
		cal.set(Calendar.YEAR,Integer.parseInt(year));
		cal.set(Calendar.MONTH,Integer.parseInt(month)-1);
		cal.set(Calendar.DATE,1);
		
		int iMaxDay = cal.getActualMaximum(Calendar.DAY_OF_MONTH);
		
		return iMaxDay+"";
	}
	
	public static String getDateAddYMD(String ymd, int addYear, int addMonth, int addDay){     
		
		String result = "";
		java.text.SimpleDateFormat formatter = new java.text.SimpleDateFormat("yyyyMMdd"); 
		
		String year 	= ymd.substring(0,4);
		String month 	= ymd.substring(4,6);
		String day 		= ymd.substring(6,8);
		
		Calendar cal = Calendar.getInstance();
		cal.set(Calendar.YEAR,Integer.parseInt(year));
		cal.set(Calendar.MONTH,Integer.parseInt(month)-1);
		cal.set(Calendar.DATE,Integer.parseInt(day));
		
		if(addYear != 0) cal.add(Calendar.YEAR, addYear);
		if(addMonth != 0) cal.add(Calendar.MONTH, addMonth);
		if(addDay != 0) cal.add(Calendar.DATE, addDay);
		
		result = formatter.format(cal.getTime());
		
		return result;
	}
	

	public static String getDateAddSec(String date, int addSec){     
		
		String result = "";
		java.text.SimpleDateFormat formatter = new java.text.SimpleDateFormat("yyyyMMddHHmmss"); 
		
		String year 	= date.substring(0,4);
		String month 	= date.substring(4,6);
		String day 		= date.substring(6,8);
		String hh 		= date.substring(8,10);
		String mm 		= date.substring(10,12);
		String ss 		= date.substring(12,14);
		
		Calendar cal = Calendar.getInstance();
		cal.set(Calendar.YEAR,Integer.parseInt(year));
		cal.set(Calendar.MONTH,Integer.parseInt(month)-1);
		cal.set(Calendar.DATE,Integer.parseInt(day));
		cal.set(Calendar.HOUR_OF_DAY,Integer.parseInt(hh));
		cal.set(Calendar.MINUTE,Integer.parseInt(mm));
		cal.set(Calendar.SECOND,Integer.parseInt(ss));
		
		cal.add(Calendar.SECOND, addSec);
		
		result = formatter.format(cal.getTime());
		
		return result;
	}
	
	
	public static int getDiffDate(String sYmd, String eYmd){     
		
		int result = 0;
		
		Calendar sCal = Calendar.getInstance();
		sCal.set(Calendar.YEAR,Integer.parseInt(sYmd.substring(0,4)));
		sCal.set(Calendar.MONTH,Integer.parseInt(sYmd.substring(4,6))-1);
		sCal.set(Calendar.DATE,Integer.parseInt(sYmd.substring(6,8)));
		
		Calendar eCal = Calendar.getInstance();
		eCal.set(Calendar.YEAR,Integer.parseInt(eYmd.substring(0,4)));
		eCal.set(Calendar.MONTH,Integer.parseInt(eYmd.substring(4,6))-1);
		eCal.set(Calendar.DATE,Integer.parseInt(eYmd.substring(6,8)));
		
		int millis_in_day = 1000 * 60 * 60 * 24; 
		long diffInMillis = eCal.getTimeInMillis() - sCal.getTimeInMillis(); 
		result = (int)(diffInMillis / millis_in_day); 
		
		return result;
	}
	
	/**   
	 * 현재 시분초 구하기.
	 * @param s  - 구분자
	 * @return String result
	 */
	public static String getCurTime(String s){
		
		String result = "";
		
		java.text.SimpleDateFormat formatter = new java.text.SimpleDateFormat("HHmmss"); 
		String today  	= formatter.format(new java.util.Date()); 
		String cur_hh 	= today.substring(0,2);
		String cur_mm 	= today.substring(2,4);
		String cur_ss 	= today.substring(4,6);
		
		if( "HHMMSS".equals(s) ) {
			result = cur_hh + cur_mm + cur_ss;
		} else if( "HHMM".equals(s) ) {
			result = cur_hh + cur_mm;
		} else if( "HH".equals(s) ) {
			result = cur_hh;
		} else if( "MM".equals(s) ) {
			result = cur_mm;
		} else if( "SS".equals(s) ) {
			result = cur_ss;
		}
		
		return result;
	}
	
	/**   
	 * 절상, 절하, 반올림 처리   
	 * @param strMode  - 수식   
	 * @param nCalcVal - 처리할 값(소수점 이하 데이터 포함)   
	 * @param nDigit   - 연산 기준 자릿수(오라클의 ROUND함수 자릿수 기준)   
	 *                   -2:십단위, -1:원단위, 0:소수점 1자리   
	 *                   1:소수점 2자리, 2:소수점 3자리, 3:소수점 4자리, 4:소수점 5자리 처리   
	 * @return String nCalcVal   
	 */	   
	public static String calcMath(String strMode, double nCalcVal, int nDigit) {
		
		if(strMode.equals("ROUND")) {        //반올림  
			if(nDigit < 0) {  
				nDigit = -(nDigit);  
	   		  	nCalcVal = Math.round(nCalcVal / Math.pow(10, nDigit)) * Math.pow(10, nDigit);  
			} else {  
				nCalcVal = Math.round(nCalcVal * Math.pow(10, nDigit)) / Math.pow(10, nDigit);  
			}  
		} else if(strMode.equals("CEIL")) {  //절상  
			if(nDigit < 0) {  
				nDigit = -(nDigit);  
   		        nCalcVal = Math.ceil(nCalcVal / Math.pow(10, nDigit)) * Math.pow(10, nDigit);  
   		  	} else {  
   		  		nCalcVal = Math.ceil(nCalcVal * Math.pow(10, nDigit)) / Math.pow(10, nDigit);  
   		  	}  
		} else if(strMode.equals("FLOOR")) { //절하  
			if(nDigit < 0) {  
				nDigit = -(nDigit);  
   		        nCalcVal = Math.floor(nCalcVal / Math.pow(10, nDigit)) * Math.pow(10, nDigit);  
			} else {  
				nCalcVal = Math.floor(nCalcVal * Math.pow(10, nDigit)) / Math.pow(10, nDigit);  
			}  
		} else {                        //그대로(무조건 소수점 첫째 자리에서 반올림)  
			nCalcVal = Math.round(nCalcVal);  
		}
	
   		return String.valueOf(nCalcVal);  
	}
	
	/**   
	 * 소수점 미만 버리기
	 * @param strValue  - 원본 값
	 * @return df.format(i)  
	 */	   
	public static String toInteger(String strValue) {
		
		DecimalFormat df = new DecimalFormat("###,###,###,###,###,##0");
		Double d = Double.parseDouble(strValue);
		
		int i = (int) (d * 1);
		
   		return (df.format(i));  
	}
	
	public static WebApplicationContext getWebApplicationContext(){
		return ContextLoader.getCurrentWebApplicationContext();
	}
	public static String getWebRootPath() {    
		String file_path = getWebApplicationContext().getServletContext().getRealPath("/").replaceAll("\\\\", "/");
		
		String sTmp = file_path.substring(file_path.length()-1,file_path.length());
		
		if("/".equals(sTmp)){
			file_path = file_path.substring(0,file_path.length()-1);
		}
		
		return file_path;
	}
	public static String getDefaultFilePath() {     
		return  getWebRootPath()+"/WEB-INF/files";
	}
	public static String getDefaultFilePathTmp() {     
		return  getWebRootPath()+"/WEB-INF/files/tmp";
	}
	public static String getDefaultFilePathUsers() {     
		return  getWebRootPath()+"/WEB-INF/files/users";
	}
	public static String getAgFilePath() {     
		return  getWebRootPath()+"/WEB-INF/files/ezra_ag";
	}
	public static String getAgFtFilePath() {     
		return  getWebRootPath()+"/WEB-INF/lib";
	}
	public static String getAgFtConfPath() {     
		return  getWebRootPath()+"/WEB-INF/conf";
	}
	public static String getAgPluginFilePath() {     
		return  getWebRootPath()+"/WEB-INF/files/ezra_ag/plugin";
	}
	public static String getCustomPropFilePath() {     
		return  getWebRootPath()+"/WEB-INF/config/works/properties";
	}
	public static String getCustomPropFileNm() {     
		return  "host."+getMessage("init.host")+".customcode";
	}
	public static String getMessageEnvProp(String s) {     
		return CommonUtil.getMessage(CommonUtil.getMessage("host.prop."+CommonUtil.getMessage("init.host"))+"."+s);
	}
	public static Object getSpringBean(String beanName) {
		return getWebApplicationContext().getBean(beanName);
	}
	
	//works -----------------------------
	/*
	 * <bean id="dataSource_works" class="org.springframework.jndi.JndiObjectFactoryBean" >
	 * 		<property name="jndiName" value="${jndi.works}" />
	 * 		<property name="resourceRef" value="false" />
	 * </bean>
	public static javax.sql.DataSource getDataSourceWorks() {
		final org.springframework.jdbc.datasource.lookup.JndiDataSourceLookup dslp = new org.springframework.jdbc.datasource.lookup.JndiDataSourceLookup();
		
		dslp.setResourceRef(true);
		javax.sql.DataSource ds = dslp.getDataSource(getMessage("jndi.works"));
		
		return ds;
	}
	*/
	
	public static SecurityDataSourceCtm getDataSourceCtm() {
		
		SecurityDataSourceCtm ds = (SecurityDataSourceCtm)getSpringBean("dataSource_ctm");
		
		return ds;
	}
	
	/* 부산은행용 - 2021.12.27 강명준
	public static DataSource getDataSourceWorksJndi5() {
		
		final org.springframework.jdbc.datasource.lookup.JndiDataSourceLookup dslp = new org.springframework.jdbc.datasource.lookup.JndiDataSourceLookup();
		  
		String jndi = getMessage(getMessage("host.prop." + getMessage("init.host")) + ".jdbc.works.jndiName");
		
		dslp.setResourceRef(true);
		
		javax.sql.DataSource ds = dslp.getDataSource(jndi);
		 
		return ds;
	}
	*/
	
	/* 가연용 - 2021.12.27 강명준 */
	public static SecurityDataSourceWorks getDataSourceWorksJndi5() { 
		
		SecurityDataSourceWorks ds = (SecurityDataSourceWorks)getSpringBean("dataSource_works");
		
		return ds;
	}
	
	
	public static void prcLogin(String user_cd) {     
		Map paramMap = new HashMap();
		
		UserService userService = (UserService)getSpringBean("userService");
		
		paramMap.put("flag", "udt_login");
		paramMap.put("user_cd", user_cd);
		paramMap.put("ss_user_ip", getRemoteIp(getCurRequest()));
		try{
			userService.dPrcLogin(paramMap);
		}catch(Exception e){}
	}

	public static void prcLoginPwCnt(String user_cd) {     
		Map paramMap = new HashMap();
		
		UserService userService = (UserService)getSpringBean("userService");
		
		paramMap.put("flag", "pw_cnt");
		paramMap.put("user_cd", user_cd);
		paramMap.put("ss_user_cd", user_cd);
		paramMap.put("ss_user_ip", getRemoteIp(getCurRequest()));
		try{
			userService.dPrcLogin(paramMap);
		}catch(Exception e){}
	}
	
	public static boolean isLogin(HttpServletRequest req) {     
		if( "".equals(isNull(req.getSession().getAttribute("SS_USER_CD"))) 
			|| "".equals(isNull(req.getSession().getAttribute("SS_USER_GB"))) ){
			return false;
		}
		return true;
	}

	public static String getBaseUrl() throws Exception{
		return getMessage("host.url."+getMessage("init.host"))+CommonUtil.getWebApplicationContext().getServletContext().getContextPath();
	}
	
	public static HttpServletRequest getCurRequest(){
		return ((ServletRequestAttributes) RequestContextHolder.currentRequestAttributes()).getRequest();
	}
	
	public static void setSession(HttpServletRequest req, UserBean bean) throws Exception{  
		bean = toCrypDecUserBean(bean);
		
		req.getSession().invalidate();
		
		req.getSession().setAttribute("SS_USER_CD",bean.getUser_cd());
		req.getSession().setAttribute("SS_USER_ID",bean.getUser_id());
		req.getSession().setAttribute("SS_USER_NM",bean.getUser_nm());
		req.getSession().setAttribute("SS_USER_GB",bean.getUser_gb());
		req.getSession().setAttribute("SS_USER_EMAIL",bean.getUser_email());
		req.getSession().setAttribute("SS_USER_HP",bean.getUser_hp());
		req.getSession().setAttribute("SS_USER_PHONE",bean.getUser_phone());
		req.getSession().setAttribute("SS_DEPT_CD",bean.getDept_cd());
		req.getSession().setAttribute("SS_DEPT_NM",bean.getDept_nm());
		req.getSession().setAttribute("SS_DUTY_CD",bean.getDuty_cd());
		req.getSession().setAttribute("SS_DUTY_NM",bean.getDuty_nm());
		req.getSession().setAttribute("SS_GROUP_CD",bean.getGroup_cd());
		req.getSession().setAttribute("SS_GROUP_NM",bean.getGroup_nm());
		
		req.getSession().setAttribute("SS_USER_IP",getRemoteIp(req));
		
		req.getSession().setAttribute("SS_KEEP_LOGIN",bean.getKeep_login());
		
		setSessionRsa(req);
		
		//pre session expire
		if("Y".equals(getMessage("SS_EXPIRE_YN"))) req.getSession().setAttribute("SS",SessionUtil.getInstance()); 
	}
	
	public static void setSessionRsa(HttpServletRequest req) throws Exception {     
		KeyPairGenerator generator = KeyPairGenerator.getInstance("RSA");
		generator.initialize(512);

		KeyPair keyPair = generator.genKeyPair();
		KeyFactory keyFactory = KeyFactory.getInstance("RSA");

		PublicKey pubKey = keyPair.getPublic();
		PrivateKey priKey = keyPair.getPrivate();
		
		RSAPublicKeySpec publicSpec = (RSAPublicKeySpec) keyFactory.getKeySpec(pubKey, RSAPublicKeySpec.class);

		String pubKeyMod = publicSpec.getModulus().toString(16);
		String pubKeyExp = publicSpec.getPublicExponent().toString(16);

		req.getSession().setAttribute("SS_PUBKEY_MOD", pubKeyMod);
		req.getSession().setAttribute("SS_PUBKEY_EXP", pubKeyExp);
		req.getSession().setAttribute("SS_RSA_PRIKEY",priKey);
		
	}
	public static String toRsaDec(HttpServletRequest req, String s) {
		String result = null;

		try{
			Cipher cipher = Cipher.getInstance("RSA");
			PrivateKey p_key = (PrivateKey)req.getSession().getAttribute("SS_RSA_PRIKEY");
			cipher.init(Cipher.DECRYPT_MODE, p_key);
			  
			byte[] inputBytes  = hexToByteArray(s);
			byte[] outputBytes = cipher.doFinal(inputBytes);
		
			result = new String(outputBytes, "UTF8"); 
		}catch(Exception e) {
			return s;
		}
		return result;
	}

	public static UserBean toCrypDecUserBean(UserBean bean) {     
		
		bean.setUser_hp(CommonUtil.toCrypDec(bean.getUser_hp()));
		bean.setUser_email(CommonUtil.toCrypDec(bean.getUser_email()));
		bean.setUser_phone(CommonUtil.toCrypDec(bean.getUser_phone()));
		
		return bean;
	}
	public static MetaDbBean toCrypDecMetaDbBean(MetaDbBean bean) {     
		
		bean.setDb_url(CommonUtil.toCrypDec(bean.getDb_url()));
		bean.setDb_port(CommonUtil.toCrypDec(bean.getDb_port()));
		bean.setDb_user_id(CommonUtil.toCrypDec(bean.getDb_user_id()));
		bean.setDb_user_pw(CommonUtil.toCrypDec(bean.getDb_user_pw()));
		
		return bean;
	}
	
	public static String getGroupNm(String group_cd) {     
		Map paramMap = new HashMap();
		
		paramMap.put("s_group_cd", group_cd);
		
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		String group_nm = commonService.dGetGroupNm(paramMap);
		
		return group_nm;
	}
	
	public static List<CommonBean> getGroupList() {     
		Map paramMap = new HashMap();
		
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		List<CommonBean> l = commonService.dGetGroupList(paramMap);
		
		return l;
	}
	
	public static List<CommonBean> getDeptList() {     
		Map paramMap = new HashMap();
		
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		List<CommonBean> l = commonService.dGetDeptList(paramMap);
		
		return l;
	}

	public static List<CommonBean> getDutyList() {     
		Map paramMap = new HashMap();
		
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		List<CommonBean> l = commonService.dGetDutyList(paramMap);
		
		return l;
	}

	public static UserBean getUserDetail(String user_cd) {     
		Map paramMap = new HashMap();
		
		UserService userService = (UserService)getSpringBean("userService");
		
		paramMap.put("s_user_cd", user_cd);
		UserBean bean = userService.dGetUserDetail(paramMap);
		
		bean = toCrypDecUserBean(bean);
		
		return bean;
	}
	
	public static UserBean getUserGroupDetail(String user_cd) {     
		Map paramMap = new HashMap();
		
		UserService userService = (UserService)getSpringBean("userService");
		
		paramMap.put("s_user_cd", user_cd);
		UserBean bean = userService.dGetUserGroupDetail(paramMap);
		
		return bean;
	}

	public static List<Map<String,String>> getUserFileList(String user_cd) {     
		List<Map<String,String>> fList = new ArrayList<Map<String,String>>();
		try{
			File dir= new File(getDefaultFilePathUsers()+File.separator+user_cd);
			if(dir.exists() && dir.isDirectory()){
				File[] files = dir.listFiles();
				if(files!=null && files.length>0){
					Arrays.sort(files, org.apache.commons.io.comparator.NameFileComparator.NAME_COMPARATOR);
					for(int i=0;i<files.length;i++){
						File f = files[i];
						if(f.isFile()){
							long size = f.length();
							String sizeMb = calcMath("ROUND",size/1024.0/1024.0,2);
							Map<String,String> m = new HashMap<String,String>();
						
							m.put("file_nm",f.getName());
							m.put("file_size",size+"");
							m.put("file_size_mb",sizeMb);
							
							fList.add(m);
						}
					}
				}
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return fList;
	}

	public static void delUserFiles(String user_cd, String[] file_nms) {     
		try{
			for(int i=0;file_nms!=null && i<file_nms.length;i++){
				String file_nm = isNull(file_nms[i]);
				if(!"".equals(file_nm)){
					File f = new File(getDefaultFilePathUsers()+File.separator+user_cd,file_nm);
					if(f.exists()) f.delete();
				}
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
	}

	public static String getSysoutOnly(String sysout) {     
		sysout = CommonUtil.toXml10(sysout);
		int idx = sysout.indexOf("Str-Err ->");
		if(idx>-1){
			sysout = sysout.substring(idx);
			idx = sysout.indexOf("\n\n");
			if(idx>-1){
				sysout = sysout.substring(idx).trim();
				
				idx = sysout.indexOf("\n\nE(");
				if(idx>-1) sysout = sysout.substring(0,idx).trim();
			}else{
				sysout = "";
			}
		}
		
		return sysout;
	}
	
	
	public static List<CommonBean> getSvrGrpCntList(String gb, String s_job_kind,String s_svr_cg, String s_svr_grp, String s_order_ymd) {     
		Map paramMap = new HashMap();
		paramMap.put("gb", gb);
		paramMap.put("s_job_kind", s_job_kind);
		paramMap.put("s_svr_cg", s_svr_cg);
		paramMap.put("s_svr_grp", s_svr_grp);
		paramMap.put("s_order_ymd", s_order_ymd);
		
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		List<CommonBean> l = commonService.dGetSvrGrpCntList(paramMap);
		
		return l;
	}

	public static List<JobBean> getDefJobNodeCntList(String job_kind, String s_svr_grp, String job_work) {     
		Map paramMap = new HashMap();
		paramMap.put("s_job_kind", job_kind);
		paramMap.put("s_svr_grp", s_svr_grp);
		paramMap.put("s_job_work", job_work);
		
		JobService jobService = (JobService)getSpringBean("jobService");
		
		List<JobBean> l = jobService.dGetDefJobNodeCntList(paramMap);
		
		return l;
	}

	public static List<JobBean> getActJobNodeCntList(String job_kind, String s_svr_grp, String job_work, String order_ymd) {     
		Map paramMap = new HashMap();
		paramMap.put("s_job_kind", job_kind);
		paramMap.put("s_svr_grp", s_svr_grp);
		paramMap.put("s_job_work", job_work);
		paramMap.put("s_order_ymd", order_ymd);
		
		JobService jobService = (JobService)getSpringBean("jobService");
		
		List<JobBean> l = jobService.dGetActJobNodeCntList(paramMap);
		
		return l;
	}
	
	public static List<CommonBean> getSvrGrpNodeList(String s_svr_cg, String s_svr_grp, String s_svr_grp_s) {     
		Map paramMap = new HashMap();
		paramMap.put("s_c_gb", "CMD_NODE");
		paramMap.put("s_use_yn", "Y");
		paramMap.put("s_svr_cg", s_svr_cg);
		paramMap.put("s_svr_grp", s_svr_grp);
		paramMap.put("s_svr_grp_s", s_svr_grp_s);
		
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		List<CommonBean> l = commonService.dGetCustomCodeList(paramMap);
		
		return l;
	}

	public static Map<String,CommonBean> toMapCustomCodeList(List<CommonBean> l) {     
		Map<String,CommonBean> m = new HashMap<String,CommonBean>();
		
		for(int i=0;i<l.size();i++){
			m.put(l.get(i).getC_cd(), l.get(i));
		}
		
		return m;
	}
	
	public static List<CommonBean> getCustomCodeList(String c_gb) {     
		Map paramMap = new HashMap();
		paramMap.put("s_c_gb", c_gb);
		paramMap.put("s_use_yn", "Y");
		
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		List<CommonBean> l = commonService.dGetCustomCodeList(paramMap);
		
		return l;
	}
	
	public static List<CommonBean> getCustomCodeList(String c_gb,String use_yn) {     
		Map paramMap = new HashMap();
		paramMap.put("s_c_gb", c_gb);
		paramMap.put("s_use_yn", use_yn);
		
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		List<CommonBean> l = commonService.dGetCustomCodeList(paramMap);
		
		return l;
	}

	public static List<CommonBean> getCustomCodeList(String c_gb,String use_yn,String s_gb, String s) {     
		Map paramMap = new HashMap();
		paramMap.put("s_c_gb", c_gb);
		paramMap.put("s_use_yn", use_yn);
		paramMap.put(s_gb, s);
		
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		List<CommonBean> l = commonService.dGetCustomCodeList(paramMap);
		
		return l;
	}

	public static List<CommonBean> getCustomCodeAndList(String c_gb,String[] s_gb, String[] s) {     
		Map paramMap = new HashMap();
		paramMap.put("s_c_gb", c_gb);
		for(int i=0;s_gb!=null&&i<s_gb.length;i++){
			paramMap.put(s_gb[i], s[i]);
		}
		
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		List<CommonBean> l = commonService.dGetCustomCodeList(paramMap);
		
		return l;
	}
	
	//크론탭 작업서버조회
	public static List<CommonBean> getCustomCodeAndListForCron(String c_gb,String[] s_gb, String[] s, String cronYn) {     
		Map paramMap = new HashMap();
		paramMap.put("s_c_gb", c_gb);
		for(int i=0;s_gb!=null&&i<s_gb.length;i++){
			paramMap.put(s_gb[i], s[i]);
		}
		
		paramMap.put("cronYn", cronYn);
		
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		List<CommonBean> l = commonService.dGetCustomCodeList(paramMap);
		
		return l;
	}
	
	public static List<CommonBean> getCustomCodeList(String c_gb, String[] in_c_cds, String[] not_c_cds) {     
		Map paramMap = new HashMap();
		paramMap.put("s_c_gb", c_gb);
		paramMap.put("s_use_yn", "Y");
		
		if(in_c_cds != null ) paramMap.put("s_in_c_cds", in_c_cds);
		if(not_c_cds != null ) paramMap.put("s_not_c_cds", not_c_cds);
		
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		List<CommonBean> l = commonService.dGetCustomCodeList(paramMap);
		
		return l;
	}

	public static CommonBean getCustomCodeDetail(String c_gb,String c_cd) {     
		Map paramMap = new HashMap();
		paramMap.put("s_c_gb", c_gb);
		paramMap.put("s_c_cd", c_cd);
		
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		CommonBean bean = commonService.dGetCustomCodeDetail(paramMap);
		
		if ( bean == null ) {
			bean = commonService.dGetCustomCodeDetail_temp(paramMap);
		}
		
		return bean;
	}

	public static String getCustomCodeSV(String c_cd) {     
		return isNull(getCustomCodeDetail("S_CD",c_cd).getC_etc_1());
	}
	
	public static String getCustomCodeSV_2(String c_cd) {     
		return isNull(getCustomCodeDetail("S_CD",c_cd).getC_etc_2());
	}

	public static String toKMScriptBv(String str, String sc_id) {
		String ret = str; 
		
		Map paramMap = new HashMap();
		paramMap.put("s_sc_id", sc_id);
		
		JobService jobService = (JobService)getSpringBean("jobService");
		
		List<KMBean> bvList = jobService.dGetKMBvList(paramMap);
		for(int i=0;i<bvList.size();i++){
			String bv = CommonUtil.isNull(bvList.get(i).getSc_bv());
			String bv_v = CommonUtil.toCrypDec(bvList.get(i).getSc_bv_enc());
			
			ret = ret.replaceAll("\\$"+bv+"\\$", bv_v);
		}
		
		return ret;
	}

	public static String getKMScript(String sc_id) {     
		String s = "";
		
		Map paramMap = new HashMap();
		paramMap.put("s_sc_id", sc_id);
		
		JobService jobService = (JobService)getSpringBean("jobService");
		
		List<KMBean> beans = jobService.dGetKMList(paramMap);
		if(beans !=null && beans.size()>0) s = toHtmlDec(isNull(beans.get(0).getSc_content())).replaceAll("\r\n", "\n");
		
		return s;
	}

	public static String getKMScriptCmd(String cmd) {     
		String s = "";
		
		if(cmd.length()>3 && "KM-".equals(cmd.substring(0,3)) && !"".equals(cmd.substring(3,4).trim())){
			String aCmd[] = cmd.substring(3).split(" ",2);
			s = CommonUtil.getKMScript(aCmd[0]);
		}
		
		return s;
	}
	
	public static boolean isForceConfirmAuth(){
		boolean bAuth = false;
		String f_ips = getMessage("JOB.F_CONFIRM_IP");
		if( "".equals(f_ips) ){
			bAuth = true;
		}else if( toArrayList(f_ips.split(",")).contains(getRemoteIp(getCurRequest())) ){
			bAuth = true;
		}
		
		return bAuth;
	}
	
	public static boolean isForceConfirm(String job_kind, String cmd_owner,String cmd, String cmd_param) {
		
		if(!"Y".equals(CommonUtil.getMessage("JOB.F_CONFIRM_YN"))) return false;
		if( "CHK_L".equals(job_kind)||"CHK_N".equals(job_kind)||"CHK_C".equals(job_kind) ) return false;
		
		if("root".equals(cmd_owner)) return true;
		
		boolean bChk = false;
		String[] fb_words = toHtmlDec(CommonUtil.getCustomCodeSV("FB_WORD")).split(",");
		String content = "";
		
		String str_pt = "";
		for(int i=0;i<fb_words.length;i++){
			if(str_pt.length()>0) str_pt+="|";
			if(CommonUtil.isNull(fb_words[i]).length()>0) str_pt += Pattern.quote(CommonUtil.isNull(fb_words[i]));
		}
		Pattern pt = null;
		if(str_pt.length()>0){
			//pt = Pattern.compile("(\\s|^)("+str_pt+")(\\s|$)");
			pt = Pattern.compile("([^0-9a-zA-Zㄱ-ㅎ가-힝]|^)("+str_pt+")([^0-9a-zA-Zㄱ-ㅎ가-힝]|$)");
		}
		
		//if(cmd.startsWith("KM-")) content = CommonUtil.getKMScriptCmd(cmd);
		//else 
		content = cmd;
		content = toHtmlDec(content +"\n"+cmd_param);
		
		content = content.replaceAll("\r\n", "\n");
		String[] lines = content.split("\n");
		for(int i=0;i<lines.length;i++){
			String line = CommonUtil.isNull(lines[i]);
			if(pt!=null && line.length()>0 && pt.matcher(line).find()) return true;
		}
		
		return bChk;
	}
	
	public static List<MBoardBean> getMBoardCodeMList(String mboard_gb, String use_yn) {     
		Map paramMap = new HashMap();
		paramMap.put("s_mboard_gb", mboard_gb);
		paramMap.put("s_use_yn", use_yn);
		
		MBoardService mBoardService = (MBoardService)getSpringBean("mBoardService");
		
		List<MBoardBean> l = mBoardService.dGetMBoardCodeMList(paramMap);
		
		return l;
	}
	
	public static List<CommonBean> getCalendarList() {     
		Map paramMap = new HashMap();
		
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		List<CommonBean> l = commonService.dGetCalendarList(paramMap);
		
		return l;
	}

	public static List<CommonBean> getCalYList() {     
		Map paramMap = new HashMap();
		
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		List<CommonBean> l = commonService.dGetCalYList(paramMap);
		
		return l;
	}
	
	public static List<CommonBean> getCalYList2(String cal_cd) {
		Map paramMap = new HashMap();
		
		paramMap.put("s_cal_cd", cal_cd);
		CommonService commonService = (CommonService)getSpringBean("commonService");
		List<CommonBean> l = commonService.dGetCalYList2(paramMap);
		
		return l;
	}

	public static List<CommonBean> getCalExList(String cal_cd, String m_cal_cd) {
		Map paramMap = new HashMap();
		
		paramMap.put("s_cal_cd", cal_cd);
		paramMap.put("s_m_cal_cd", m_cal_cd);
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		List<CommonBean> l = commonService.dGetCalExList(paramMap);
		
		return l;
	}
	
	public static String toBindVar(String str, JobBean jobBean) {
		String ret = ""; 
			
		ret = str
				.replaceAll("\\$BV_ORDER_YMD\\$", jobBean.getOrder_ymd())
				.replaceAll("\\$BV_ORDER_Y/M/D\\$", CommonUtil.getDateFormat(1, jobBean.getOrder_ymd()))
				.replaceAll("\\$BV_ORDER_Y-M-D\\$", CommonUtil.getDateFormat(4, jobBean.getOrder_ymd()))
				.replaceAll("\\$BV_ORDER_YMD-1\\$", CommonUtil.getDateAddYMD(jobBean.getOrder_ymd(), 0, 0, -1))
				.replaceAll("\\$BV_ORDER_Y/M/D-1\\$", CommonUtil.getDateFormat(1,CommonUtil.getDateAddYMD(jobBean.getOrder_ymd(), 0, 0, -1)))
				.replaceAll("\\$BV_ORDER_Y-M-D-1\\$", CommonUtil.getDateFormat(4,CommonUtil.getDateAddYMD(jobBean.getOrder_ymd(), 0, 0, -1)))
				.replaceAll("\\$BV_ORDER_YMD+1\\$", CommonUtil.getDateAddYMD(jobBean.getOrder_ymd(), 0, 0, 1))
				.replaceAll("\\$BV_ORDER_Y/M/D+1\\$", CommonUtil.getDateFormat(1,CommonUtil.getDateAddYMD(jobBean.getOrder_ymd(), 0, 0, 1)))
				.replaceAll("\\$BV_ORDER_Y-M-D+1\\$", CommonUtil.getDateFormat(4,CommonUtil.getDateAddYMD(jobBean.getOrder_ymd(), 0, 0, 1)))
				.replaceAll("\\$BV_JOB_ID\\$", jobBean.getJob_id())
				.replaceAll("\\$BV_RUN_CNT\\$", (Integer.parseInt(jobBean.getRun_cnt())+1)+"" )
				.replaceAll("\\$BV_CUR_YMD\\$", CommonUtil.getCurDate("YMD"))
				.replaceAll("\\$BV_CUR_Y/M/D\\$", CommonUtil.getDateFormat(1, CommonUtil.getCurDate("YMD")))
				.replaceAll("\\$BV_CUR_Y-M-D\\$", CommonUtil.getDateFormat(4, CommonUtil.getCurDate("YMD")))
				.replaceAll("\\$BV_ST_YMD\\$", (CommonUtil.isNull(jobBean.getStart_date()).length()>8)? jobBean.getStart_date().substring(0,8): "")
				.replaceAll("\\$BV_ST_Y-M-D\\$", (CommonUtil.isNull(jobBean.getStart_date()).length()>8)? CommonUtil.getDateFormat(4, jobBean.getStart_date().substring(0,8)): "")
				;
		

		Map<String, Object> reqMap 	= new HashMap<String, Object>();
		String ctm_data_center	= CommonUtil.getMessage("CTM.DATA_CENTER").split(",")[0];
		
		String ctm_host_name = null;
		String gtw_host_name = null;
		try {
			ctm_host_name = CtmEmDb.getInstance().getCtmInfo(ctm_data_center).getHost_name();
			gtw_host_name = CtmEmDb.getInstance().getCtmInfo(ctm_data_center).getGtw_host_name();
		} catch (Exception e) {
			e.printStackTrace();
		}
		if(ctm_host_name != null) {
			CommonService commonService = (CommonService)getSpringBean("commonService");
			
			reqMap.put("host_name_one", gtw_host_name);
			List<CommonBean> agentList = commonService.dGetAgentPreviewHostList(reqMap);
			
			String ctm_ag_port = null;
			for(int i=0; i<agentList.size(); i++) {
				CommonBean bean = agentList.get(i);
				ctm_ag_port = CommonUtil.isNull(bean.getAgt_port_ft());
			}
			logger.info("ctm_host_name : " + ctm_host_name);
			logger.info("ctm_ag_port : " + ctm_ag_port);
			if(ctm_ag_port != null) {
				String ctm_owner	= CommonUtil.getMessage("CTM."+ctm_host_name+".OWNER");
				logger.info("ctm_owner : " + ctm_owner);
				
				FileTransComp ftc 			= new FileTransComp();
				
				reqMap.clear();
				reqMap.put("agent_addr", 	ctm_host_name); 
				reqMap.put("agent_port", 	ctm_ag_port);
				reqMap.put("cmd_owner", 	ctm_owner);
				reqMap.put("use_cmd",		"cat " + CommonUtil.getMessage("CTM.PATH") + "Set_"+CommonUtil.getCurDate("YMD")+"_Env.txt");
				reqMap.put("fvc", 			"fvc");
				
				String result = "";
				try {
					result = ftc.excuteCm(reqMap);
					String[] result_arr = result.split("\n");
					for(int i=0; i<result_arr.length; i++) {
						String[] param_arr = result_arr[i].split("=");
						ret = ret.replaceAll(param_arr[0], param_arr[1]);
					}
				} catch (Exception e1) {
//				logger.error(e1.getMessage());
				}
			}
		}
			
		return ret;
	}
	
	public static String getBindVarTitle() {
		String[] aGb = getMessage("BIND_VAR.GB").split(",");
		String ret = "<div style='position:relative;width:340px;height:140px;overflow-y:auto;'>";
		ret += "<div style='font-weight:bold;font-size:14px;padding:0 0 5px 0;'>[Bind Variable]</div>";
		for(int i=0;i<aGb.length;i++){
			ret+= "<div><a href='#'><div style='float:left;width:150px;' onmouseover=&quot;$(this).data('f',$(':focus'));&quot; onclick='insBind(this);' >"+aGb[i]+"</div></a><div style='float:right;width:160px;'>"+getMessage("BIND_VAR.GB."+aGb[i])+"</div><div style='clear:both;'/></div>";
		}
		ret+= "</div>";
		return ret;  
	}
	
	public static String getBindVarTitleCtm() {
		
		String ret = "";
		ret += "<div style='position:relative;width:340px;height:140px;overflow-y:auto;'>";
		ret += "<div style='font-weight:bold;font-size:14px;padding:0 0 5px 0;'>[Bind Variable]</div>";
		
		Map<String, Object> reqMap 	= new HashMap<String, Object>();
		String ctm_data_center	= CommonUtil.getMessage("CTM.DATA_CENTER").split(",")[0];
		
		String ctm_host_name = null;
		try {
			ctm_host_name = CtmEmDb.getInstance().getCtmInfo(ctm_data_center).getHost_name();
		} catch (Exception e) {
			e.printStackTrace();
		}
		if(ctm_host_name != null) {
			CommonService commonService = (CommonService)getSpringBean("commonService");
			
			reqMap.put("host_name_one", ctm_host_name);
			List<CommonBean> agentList = commonService.dGetAgentPreviewHostList(reqMap);
			
			String ctm_ag_port = null;
			for(int i=0; i<agentList.size(); i++) {
				CommonBean bean = agentList.get(i);
				ctm_ag_port = CommonUtil.isNull(bean.getAgt_port_ft());
			}
			String ctm_owner	= CommonUtil.getMessage("CTM."+ctm_host_name+".OWNER");
			
			FileTransComp ftc 			= new FileTransComp();
			
			reqMap.clear();
			reqMap.put("agent_addr", 	ctm_host_name); 
			reqMap.put("agent_port", 	ctm_ag_port);
			reqMap.put("cmd_owner", 	ctm_owner);
			reqMap.put("use_cmd",		"cat " + CommonUtil.getMessage("CTM.PATH") + "Set_" + CommonUtil.getCurDate("YMD") + "_Env.txt");
			reqMap.put("fvc", 			"fvc");
			
			String result = "";
			try {
				result = ftc.excuteCm(reqMap);
				String[] result_arr = result.split("\n");
				for(int i=0; i<result_arr.length; i++) {
					String[] param_arr = result_arr[i].split("=");
					ret+= "<div><a href='#'><div style='float:left;width:150px;' onmouseover=&quot;$(this).data('f',$(':focus'));&quot; onclick='insBind(this);' >"+param_arr[0]+"</div></a><div style='float:right;width:160px;'>"+param_arr[1]+"</div><div style='clear:both;'/></div>";
				}
			} catch (Exception e1) {
				logger.error(e1.getMessage());
				return "<div></div>";
			}
		}
			
		ret += "</div>";
		return ret;
		
	}
	
	public static MetaDbBean getMetaDbDetail(String db_cd) {     
		Map paramMap = new HashMap();
		
		MetaService metaService = (MetaService)getSpringBean("metaService");
		
		paramMap.put("s_db_cd", db_cd);
		MetaDbBean bean = metaService.dGetMetaDbDetail(paramMap);
		
		bean = toCrypDecMetaDbBean(bean);
		
		return bean;
	}
	
	public static List<MetaDbBean> getMetaDbList() {     
		Map paramMap = new HashMap();
		
		MetaService metaService = (MetaService)getSpringBean("metaService");
		
		List<MetaDbBean> l = metaService.dGetMetaDbList(paramMap);
		
		return l;
	}
	
	public static String getCurOrderYmd(String new_day_h) {     
		String curOrderYmd = "";
		
		String curDate = getCurDate("YMD");
		String curH = getCurTime("HH");
		if("00".equals(new_day_h)){
			curOrderYmd = curDate;
		}else{
			if(Integer.parseInt(curH)<Integer.parseInt(new_day_h)){
				curOrderYmd = getDateAddYMD(curDate,0, 0, -1);
			}else{
				curOrderYmd = curDate;
			}
		}

		return curOrderYmd;
	}
	

	public static String getCurAgProp(String k) {     
		String v = "";
		
		PropertiesUtil pu = new PropertiesUtil("xml",getAgFilePath()+"/conf","ag");
		
		return pu.get(k);
	}
	
	public static String getCurAgFtProp(String k) {     
		String v = "";
		
		PropertiesUtil pu = new PropertiesUtil("xml",getAgFtConfPath(),"fileTrans");
		
		return pu.get(k);
	}

	public static boolean isJobTimeOver_ctm(String gb, String newday_time, com.ghayoun.ctm.bean.CtmJobBean bean) {     
		boolean bChk = false;
		
		String order_ymd = CommonUtil.isNull(bean.getOrder_ymd());
		
		String to_time_h = CommonUtil.isNull(bean.getTo_time_h());
		String to_time_m = CommonUtil.isNull(bean.getTo_time_m());
		String crs_time_h = CommonUtil.isNull(bean.getCrs_time_h());
		String crs_time_m = CommonUtil.isNull(bean.getCrs_time_m());
		String cri_time_h = CommonUtil.isNull(bean.getCri_time_h());
		String cri_time_m = CommonUtil.isNull(bean.getCri_time_m());
		String max_time_min = CommonUtil.isNull(bean.getMax_time_min());
		
		String start_date = CommonUtil.isNull(bean.getStart_time());
		String end_date = CommonUtil.isNull(bean.getEnd_time());
		
		String curDateTime = CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS");
		
		long iDate = 0;
		if("crs".equals(gb) && !"".equals(crs_time_h) && !"".equals(crs_time_m) ){
			if(!"".equals(start_date)) iDate = Long.parseLong(start_date);
			else iDate = Long.parseLong(curDateTime);
			
			if( iDate>Long.parseLong(getJobEndTime_ctm(order_ymd,newday_time,crs_time_h,crs_time_m)+"00") ) bChk = true;
			
		}else if("cri".equals(gb) && !"".equals(cri_time_h) && !"".equals(cri_time_m) ){
			if(!"".equals(end_date)) iDate = Long.parseLong(end_date);
			else iDate = Long.parseLong(curDateTime);
			
			if( iDate>Long.parseLong(getJobEndTime_ctm(order_ymd,newday_time,cri_time_h,cri_time_m)+"00") ) bChk = true;
			
		}else if("max".equals(gb) && !"".equals(max_time_min) && !"".equals(start_date)){
			if( (Integer.parseInt(max_time_min)*60)<getDiffTimeSec(start_date,(!"".equals(end_date))?end_date:curDateTime) )  bChk = true;
			
		}else if("to".equals(gb) && !"".equals(to_time_h) && !"".equals(to_time_m) ){
			if(!"".equals(start_date)) iDate = Long.parseLong(start_date);
			else iDate = Long.parseLong(curDateTime);
			
			if( iDate>Long.parseLong(getJobEndTime_ctm(order_ymd,newday_time,to_time_h,to_time_m)+"00") ) bChk = true;
			
		}
		
		return bChk;
	}
	
	public static boolean isJobTimeOver(String gb, String new_day_h, JobBean bean) {     
		boolean bChk = false;
		
		String order_ymd_r = CommonUtil.isNull(bean.getOrder_ymd_r());
		if("".equals(order_ymd_r)) return false;
		
		String to_time_h = CommonUtil.isNull(bean.getSched_time_to_h());
		String to_time_m = CommonUtil.isNull(bean.getSched_time_to_m());
		String crs_time_h = CommonUtil.isNull(bean.getCrs_time_h());
		String crs_time_m = CommonUtil.isNull(bean.getCrs_time_m());
		String cri_time_h = CommonUtil.isNull(bean.getCri_time_h());
		String cri_time_m = CommonUtil.isNull(bean.getCri_time_m());
		String max_time_sec = CommonUtil.isNull(bean.getMax_time_sec());
		
		String start_date = CommonUtil.isNull(bean.getStart_date());
		String end_date = CommonUtil.isNull(bean.getEnd_date());
		
		String curDateTime = CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMMSS");
		
		long iDate = 0;
		if("crs".equals(gb) && !"".equals(crs_time_h) && !"".equals(crs_time_m) ){
			if(!"".equals(start_date)) iDate = Long.parseLong(start_date);
			else iDate = Long.parseLong(curDateTime);
			
			if( iDate>Long.parseLong(getJobEndTime(order_ymd_r,new_day_h,crs_time_h,crs_time_m)+"00") ) bChk = true;
			
		}else if("cri".equals(gb) && !"".equals(cri_time_h) && !"".equals(cri_time_m) ){
			if(!"".equals(end_date)) iDate = Long.parseLong(end_date);
			else iDate = Long.parseLong(curDateTime);
			
			if( iDate>Long.parseLong(getJobEndTime(order_ymd_r,new_day_h,cri_time_h,cri_time_m)+"00") ) bChk = true;
			
		}else if("max".equals(gb) && !"".equals(max_time_sec) && !"".equals(start_date)){
			if( Integer.parseInt(max_time_sec)<getDiffTimeSec(start_date,(!"".equals(end_date))?end_date:curDateTime) )  bChk = true;
			
		}else if("to".equals(gb) && !"".equals(to_time_h) && !"".equals(to_time_m) ){
			if(!"".equals(start_date)) iDate = Long.parseLong(start_date);
			else iDate = Long.parseLong(curDateTime);
			
			if( iDate>=Long.parseLong(getJobEndTime(order_ymd_r,new_day_h,to_time_h,to_time_m)+"00") ) bChk = true;
		}
		
		return bChk;
	}
	
	public static String getJobDeadLineTime(String new_day_h, JobBean bean) {     
		String deadLineTime = "";
		String deadLineTimeMax = "";
		String deadLineTimeCri = "";
		
		String order_ymd_r = CommonUtil.isNull(bean.getOrder_ymd_r());
		if("".equals(order_ymd_r)) return "";
		
		String job_status = CommonUtil.isNull(bean.getJob_status());
		String cri_time_h = CommonUtil.isNull(bean.getCri_time_h());
		String cri_time_m = CommonUtil.isNull(bean.getCri_time_m());
		
		String max_time_sec = CommonUtil.isNull(bean.getMax_time_sec());
		
		String jobStartTime = CommonUtil.isNull(bean.getStart_date());
		if("".equals(jobStartTime)) jobStartTime = CommonUtil.isNull(bean.getExpect_date());
		
		if(!"".equals(cri_time_h)){
			deadLineTimeCri = getJobEndTime(order_ymd_r,new_day_h,cri_time_h,cri_time_m)+"00";
			deadLineTime = deadLineTimeCri;
		}
		if(!"".equals(jobStartTime) && !"".equals(max_time_sec)){
			deadLineTimeMax = getDateAddSec(jobStartTime,Integer.parseInt(max_time_sec));
			deadLineTime = deadLineTimeMax;
		}
		
		if(!"".equals(deadLineTimeCri) && !"".equals(deadLineTimeMax)){
			if(Long.parseLong(deadLineTimeCri)>Long.parseLong(deadLineTimeMax)){
				deadLineTime = deadLineTimeMax;
			}else{
				deadLineTime = deadLineTimeCri;
			}
		}
		
		return deadLineTime;
	}

	public static String getJobEndTime_ctm(String order_ymd, String newday_time, String hh, String mm) {     
		String jobStartTime = "";
		
		if(!"".equals(isNull(hh))){
			if("0000".equals(newday_time)){
				jobStartTime = order_ymd+hh+mm;
			}else{
				if(Integer.parseInt(hh+mm)<Integer.parseInt(newday_time)){
					jobStartTime = getDateAddYMD(order_ymd,0, 0, 1)+hh+mm;
				}else{
					jobStartTime = order_ymd+hh+mm;
				}
			}
			
		}else{
			jobStartTime = "29990101"+"23"+"59";
		}
		
		return jobStartTime;
	}
	
	public static String getJobEndTime(String order_ymd_r, String new_day_h, String hh, String mm) {     
		String jobStartTime = "";
		
		if(!"".equals(isNull(hh))){
			if("00".equals(new_day_h)){
				jobStartTime = order_ymd_r+hh+mm;
			}else{
				if(Integer.parseInt(hh)<Integer.parseInt(new_day_h)){
					jobStartTime = getDateAddYMD(order_ymd_r,0, 0, 1)+hh+mm;
				}else{
					jobStartTime = order_ymd_r+hh+mm;
				}
			}
			
		}else{
			jobStartTime = "29990101"+"23"+"59";
		}
		
		return jobStartTime;
	}

	public static String getJobStartTime_ctm(String order_ymd, String newday_time, String hh, String mm) {     
		String jobStartTime = "";
		
		if(!"".equals(isNull(hh))){
			if("0000".equals(newday_time)){
				jobStartTime = order_ymd+hh+mm;
			}else{
				if(Integer.parseInt(hh+mm)<Integer.parseInt(newday_time)){
					jobStartTime = getDateAddYMD(order_ymd,0, 0, 1)+hh+mm;
				}else{
					jobStartTime = order_ymd+hh+mm;
				}
			}
			
		}else{
			jobStartTime = order_ymd+newday_time;
		}
		
		return jobStartTime;
	}
	
	public static String getJobStartTime(String order_ymd_r, String new_day_h, String hh, String mm) {     
		String jobStartTime = "";
		
		if(!"".equals(isNull(hh))){
			if("00".equals(new_day_h)){
				jobStartTime = order_ymd_r+hh+mm;
			}else{
				if(Integer.parseInt(hh)<Integer.parseInt(new_day_h)){
					jobStartTime = getDateAddYMD(order_ymd_r,0, 0, 1)+hh+mm;
				}else{
					jobStartTime = order_ymd_r+hh+mm;
				}
			}
			
		}else{
			jobStartTime = order_ymd_r+new_day_h+"00";
		}
		
		return jobStartTime;
	}
	
	public static String toJobStatus(String new_day_h, String job_status, String confirm_yn, String in_job_cnt
										, String order_ymd_r, String sched_time_h, String sched_time_m
										, String ag_wait) {     
		String sRet = job_status;
		
		if( "01".equals(job_status) ){
			if("Y".equals(confirm_yn)) sRet = "W1";
			else if("Y".equals(ag_wait)) sRet = "W4";
			else if("R".equals(ag_wait)) sRet = "W5";
			else if( !"".equals(CommonUtil.isNull(order_ymd_r)) 
					&& Long.parseLong(CommonUtil.getJobStartTime(order_ymd_r, new_day_h, sched_time_h, sched_time_m))>Long.parseLong(CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMM")) ) sRet = "W3";
			//else if(!"0".equals(in_job_cnt)) sRet = "W2";
			else sRet = "W2";
		}

		return sRet;
	}

	public static String toJobStatus_ctm(String newday_time, String state, String status
										, String order_ymd, String sched_time_h, String sched_time_m) {     
		String sRet = "91";
		
		if( "Deleted".equals(state) ) sRet = "99";
		else if( "Executing".equals(status) ) sRet = "02";	
		else if( "Ended Not OK".equals(status) ) sRet = "03";	
		else if( "Ended OK".equals(status) ) sRet = "04";	
		else if( "Wait User".equals(status) ) sRet = "W1";	
		else if( "Wait Host".equals(status) ) sRet = "W4";	
		else if( "Wait Resource".equals(status) ) sRet = "W5";	
		else if( "Wait Condition".equals(status) ){
			sRet = "W2";
			if( !"".equals(CommonUtil.isNull(order_ymd)) 
					&& Long.parseLong(CommonUtil.getJobStartTime_ctm(order_ymd, newday_time, sched_time_h, sched_time_m))>Long.parseLong(CommonUtil.getCurDate("YMD")+CommonUtil.getCurTime("HHMM")) ) sRet = "W3";
			
		}
		
		return sRet;
	}
	public static String getJobStatusCode_ctm(String job_status_to) {     
		if(job_status_to.startsWith("W")) return "01";
		
		return job_status_to;
	}

	public static List<JobBean> toJobLkPlanSort(List<JobBean> jobList, List<JobBean> planLkList) {     
		List<JobBean> toJobList = new ArrayList<JobBean>();
		List<String> svrGrpList = new ArrayList<String>();
		
		try{
			for(int i=0;i<planLkList.size();i++){
				JobBean bean = planLkList.get(i);
				if("-".equals(bean.getIn_cmd_node()) ){
					svrGrpList.add(bean.getCmd_node()+bean.getJob_grp());
				}
			}
			
			for(int i=0;i<svrGrpList.size();i++){
				for(int j=0;j<jobList.size();j++){
					JobBean bean = jobList.get(j);
					String key = bean.getCmd_node()+bean.getJob_grp();
					if(key.equals(svrGrpList.get(i))) toJobList.add(bean);
				}
			}
			
			for(int i=0;i<jobList.size();i++){
				JobBean bean = jobList.get(i);
				if(!toJobList.contains(bean)) toJobList.add(bean);
			}
			
		}catch(Exception e){
			e.printStackTrace();
		}
			
		return toJobList;
	}
	
	public static List<JobBean> toJobLkSort(List<JobBean> jobList, List<JobBean> jobLkList) {     
		List<JobBean> toJobList = new ArrayList<JobBean>();
		List<String> toSortJobs = new ArrayList<String>();
		
		try{
			List<String> chkJobs = new ArrayList<String>();
			Map<String,JobBean> mJob = new LinkedHashMap<String,JobBean>();
			for(int i=0;i<jobList.size();i++){
				String job_id = jobList.get(i).getJob_id();
				
				mJob.put(job_id, jobList.get(i));
			}
			
			Map<String,List<String>> mInJobs = new HashMap<String,List<String>>();
			Map<String,List<String>> mOutJobs = new HashMap<String,List<String>>();
			for(int i=0;i<jobLkList.size();i++){
				JobBean bean = jobLkList.get(i);
				String job_id = bean.getJob_id();
				String in_job_id = bean.getIn_job_id();
				
				if(mJob.containsKey(job_id) && mJob.containsKey(in_job_id)){
					if(!mInJobs.containsKey(job_id)) mInJobs.put(job_id, new ArrayList<String>());
					mInJobs.get(job_id).add(in_job_id);
					
					if(!mOutJobs.containsKey(in_job_id)) mOutJobs.put(in_job_id, new ArrayList<String>());
					mOutJobs.get(in_job_id).add(job_id);
				}
				
			}
			
			List<String> mJobKeyList = CommonUtil.getKeys(mJob.keySet());
			for(int i=0;i<mJobKeyList.size();i++){
				String job_id = mJobKeyList.get(i);
				
				if(!mInJobs.containsKey(job_id)){
					chkJobs.add(job_id);
					toSortJobs.add(job_id);
				}
				
				mJob.get(job_id).setOut_job_cnt("0");
				if(mOutJobs.containsKey(job_id)){
					mJob.get(job_id).setOut_job_cnt(mOutJobs.get(job_id).size()+"");
				}
			}
			
			List<String> _chkJobs = new ArrayList<String>();
			while(chkJobs.size()>0){
				_chkJobs.clear();
				
				for(int i=0;i<chkJobs.size();i++){
					String chkJob = chkJobs.get(i);
					
					List<String> outJobs = mOutJobs.get(chkJob);
					if(outJobs==null) continue;
					for(int j=0;j<outJobs.size();j++){
						String outJob = outJobs.get(j);
						
						List<String> inJobs = mInJobs.get(outJob);
						
						int idx = 0;
						String inJob = "";
						for(int k=0;k<inJobs.size();k++){
							String _inJob = inJobs.get(k);
							
							int _idx = toSortJobs.indexOf(_inJob)+1;
							if(idx<_idx){
								idx = _idx;
								inJob = _inJob;
							}
						}
						
						List<String> pOutJobs = mOutJobs.get(inJob);
						for(int k=0;k<pOutJobs.size();k++){
							String _outJob = pOutJobs.get(k);
							
							int _idx = toSortJobs.indexOf(_outJob)+1;
							if(idx<_idx){
								idx = _idx;
							}
						}
						
						List<String> _inJobs = mInJobs.get(inJob);
						for(int k=0;_inJobs!=null&&k<_inJobs.size();k++){
							String _inJob = _inJobs.get(k);
							
							List<String> _pOutJobs = mOutJobs.get(_inJob);
							for(int n=0;n<_pOutJobs.size();n++){
								String _outJob = _pOutJobs.get(n);
								
								int _idx = toSortJobs.indexOf(_outJob)+1;
								if(idx<_idx){
									idx = _idx;
								}
							}
						}
						
						if(toSortJobs.contains(outJob)){
							int _idx = toSortJobs.indexOf(outJob);
							if(_idx<idx){
								toSortJobs.remove(_idx);
								toSortJobs.add(idx-1,outJob);
							}
						}else{
							toSortJobs.add(idx,outJob);
							if(mOutJobs.containsKey(outJob) && !_chkJobs.contains(outJob)) _chkJobs.add(outJob);
							
						}
						//System.out.println(toSortJobs);
					}
				}
				chkJobs.clear();
				if(_chkJobs.size()>0) chkJobs.addAll(_chkJobs);
			}
			
			for(int i=0;i<mJobKeyList.size();i++){
				String job_id = mJobKeyList.get(i);
				if( !toSortJobs.contains(job_id) ) toJobList.add(mJob.get(mJobKeyList.get(i)));
			}
			for(int i=0;i<toSortJobs.size();i++){
				toJobList.add(mJob.get(toSortJobs.get(i)));
			}
			
		}catch(Exception e){
			e.printStackTrace();
		}
			
		return toJobList;
	}

	public static List<CtmJobBean> toCtmJobLkSort(List<CtmJobBean> jobList, List<CtmJobBean> jobLkList) {     
		List<CtmJobBean> toJobList = new ArrayList<CtmJobBean>();
		List<String> toSortJobs = new ArrayList<String>();
		
		try{
			List<String> chkJobs = new ArrayList<String>();
			Map<String,CtmJobBean> mJob = new LinkedHashMap<String,CtmJobBean>();
			for(int i=0;i<jobList.size();i++){
				String key = jobList.get(i).getKey_id();
				
				mJob.put(key, jobList.get(i));
			}
			
			Map<String,List<String>> mInJobs = new HashMap<String,List<String>>();
			Map<String,List<String>> mOutJobs = new HashMap<String,List<String>>();
			for(int i=0;i<jobLkList.size();i++){
				CtmJobBean bean = jobLkList.get(i);
				
				String key = bean.getKey_id();
				String in_key = bean.getIn_key_id();
				
				if(mJob.containsKey(key) && mJob.containsKey(in_key)){
					if(!mInJobs.containsKey(key)) mInJobs.put(key, new ArrayList<String>());
					mInJobs.get(key).add(in_key);
					
					if(!mOutJobs.containsKey(in_key)) mOutJobs.put(in_key, new ArrayList<String>());
					mOutJobs.get(in_key).add(key);
				}
				
			}
			
			List<String> mJobKeyList = CommonUtil.getKeys(mJob.keySet());
			for(int i=0;i<mJobKeyList.size();i++){
				String key = mJobKeyList.get(i);
				
				if(!mInJobs.containsKey(key)){
					chkJobs.add(key);
					toSortJobs.add(key);
				}
				
				mJob.get(key).setOut_job_cnt("0");
				if(mOutJobs.containsKey(key)){
					mJob.get(key).setOut_job_cnt(mOutJobs.get(key).size()+"");
				}
			}
			
			List<String> _chkJobs = new ArrayList<String>();
			while(chkJobs.size()>0){
				_chkJobs.clear();
				
				for(int i=0;i<chkJobs.size();i++){
					String chkJob = chkJobs.get(i);
					
					List<String> outJobs = mOutJobs.get(chkJob);
					if(outJobs==null) continue;
					for(int j=0;j<outJobs.size();j++){
						String outJob = outJobs.get(j);
						
						List<String> inJobs = mInJobs.get(outJob);
						
						int idx = 0;
						String inJob = "";
						for(int k=0;k<inJobs.size();k++){
							String _inJob = inJobs.get(k);
							
							int _idx = toSortJobs.indexOf(_inJob)+1;
							if(idx<_idx){
								idx = _idx;
								inJob = _inJob;
							}
						}
						
						List<String> pOutJobs = mOutJobs.get(inJob);
						for(int k=0;k<pOutJobs.size();k++){
							String _outJob = pOutJobs.get(k);
							
							int _idx = toSortJobs.indexOf(_outJob)+1;
							if(idx<_idx){
								idx = _idx;
							}
						}
						
						List<String> _inJobs = mInJobs.get(inJob);
						for(int k=0;_inJobs!=null&&k<_inJobs.size();k++){
							String _inJob = _inJobs.get(k);
							
							List<String> _pOutJobs = mOutJobs.get(_inJob);
							for(int n=0;n<_pOutJobs.size();n++){
								String _outJob = _pOutJobs.get(n);
								
								int _idx = toSortJobs.indexOf(_outJob)+1;
								if(idx<_idx){
									idx = _idx;
								}
							}
						}
						
						if(toSortJobs.contains(outJob)){
							int _idx = toSortJobs.indexOf(outJob);
							if(_idx<idx){
								toSortJobs.remove(_idx);
								toSortJobs.add(idx-1,outJob);
							}
						}else{
							toSortJobs.add(idx,outJob);
							if(mOutJobs.containsKey(outJob) && !_chkJobs.contains(outJob)) _chkJobs.add(outJob);
							
						}
						//System.out.println(toSortJobs);
					}
				}
				chkJobs.clear();
				if(_chkJobs.size()>0) chkJobs.addAll(_chkJobs);
			}
			
			for(int i=0;i<mJobKeyList.size();i++){
				String key = mJobKeyList.get(i);
				if( !toSortJobs.contains(key) ) toJobList.add(mJob.get(mJobKeyList.get(i)));
			}
			for(int i=0;i<toSortJobs.size();i++){
				toJobList.add(mJob.get(toSortJobs.get(i)));
			}
			
			//for(int i=0;i<jobList.size();i++){
			//	System.out.println("as_"+i+":"+jobList.get(i).getJob_id());
			//}
			//for(int i=0;i<toJobList.size();i++){
			//	System.out.println("to_"+i+":"+toJobList.get(i).getJob_id());
			//}
		}catch(Exception e){
			e.printStackTrace();
		}
			
		return toJobList;
	}
	
	public static Map<String,String> toExCalYmds(Map<String,String> mCal
												,List<CommonBean> calDateList
												,String cal_month,String cal_week, String cal_day){
		String cal_ymds = "";
		
		String[] aTmp = null;
		
		List<Integer> exMonthList = new ArrayList<Integer>();
		aTmp = cal_month.split(",");
		for(int i=0;i<aTmp.length;i++){
			String sTmp = isNull(aTmp[i]);
			if(sTmp.length()<1) continue;
			try{
				int iTmp = Integer.parseInt(sTmp);
				exMonthList.add(iTmp);
			}catch(Exception e){}
		}
		
		List<String> exWeekList = new ArrayList<String>();
		List<String> exWeekList_a = new ArrayList<String>();
		List<String> exWeekList_m = new ArrayList<String>();
		aTmp = cal_week.split(",");
		for(int i=0;i<aTmp.length;i++){
			String sTmp = isNull(aTmp[i]);
			if(sTmp.length()<1) continue;
			
			if(sTmp.length()>1){
				String week = sTmp.substring(0,1);
				String opt = sTmp.substring(1,2);
				
				exWeekList.add(week);
				
				if("-".equals(opt)) exWeekList_m.add(week);
				else if("+".equals(opt)) exWeekList_a.add(week);
			}else{
				exWeekList.add(sTmp);
			}
			
		}
		
		List<String> exDayList = new ArrayList<String>();
		aTmp = cal_day.split(",");
		for(int i=0;i<aTmp.length;i++){
			String sTmp = isNull(aTmp[i]);
			if(sTmp.length()<1) continue;
			exDayList.add(sTmp);
		}
		
		Map<Integer, List<String>> mYmd = new HashMap<Integer,List<String>>();
		for(int i=1;i<13;i++){
			mYmd.put(i, new ArrayList<String>());
		}
		
		String year = "";
		List<String> _calDateList = new ArrayList<String>();
		for(int i=0;i<calDateList.size();i++){
			CommonBean bean = calDateList.get(i);
			_calDateList.add(isNull(bean.getCal_ymd()));
		}
		year = _calDateList.get(0).substring(0,4);
		
		
		for(int i=0;i<_calDateList.size();i++){
			String ymd = _calDateList.get(i);
			
			try{
				int iMon = Integer.parseInt(ymd.substring(4,6));
				if(exMonthList.size()>0 && !exMonthList.contains(iMon)) continue;
				if(exWeekList.size()>0 && !exWeekList.contains(getDateOfWeekKor(ymd))) continue;
				
				if(!mYmd.get(iMon).contains(ymd)) mYmd.get(iMon).add(ymd);
			}catch(Exception e){}
		}
		
		if(exWeekList_a.size()>0){
			for(int n=0;n<exWeekList_a.size();n++){
				for(int i=1;i<13;i++){
					String[] aDay = getArrayWDayOfMonth(year, i+"", exWeekList_a.get(n));
					for(int j=0;j<aDay.length;j++){
						String sDay = aDay[j];
						int iDay = Integer.parseInt(sDay);
						if(year.equals(sDay.substring(0,4)) && !_calDateList.contains(sDay)){
							boolean bChk = false;
							for(int k=0;k<_calDateList.size();k++){
								String ymd = _calDateList.get(k);
								if(iDay<Integer.parseInt(ymd)){
									int iMon = Integer.parseInt(ymd.substring(4,6));
									if(!mYmd.get(iMon).contains(ymd)) mYmd.get(iMon).add(ymd);
									
									bChk = true;
									break;
								} 
							}
							if(!bChk) mCal.put("next_year_yn", "Y");
						}
					}
				}
				
			}
		}
		if(exWeekList_m.size()>0){
			for(int n=0;n<exWeekList_m.size();n++){
				for(int i=1;i<13;i++){
					String[] aDay = getArrayWDayOfMonth(year, i+"", exWeekList_m.get(n));
					for(int j=0;j<aDay.length;j++){
						String sDay = aDay[j];
						int iDay = Integer.parseInt(sDay);
						
						if(year.equals(sDay.substring(0,4)) && !_calDateList.contains(sDay)){
							boolean bChk = false;
							for(int k=_calDateList.size()-1;k>0;k--){
								String ymd = _calDateList.get(k);
								if(iDay>Integer.parseInt(ymd)){
									int iMon = Integer.parseInt(ymd.substring(4,6));
									if(!mYmd.get(iMon).contains(ymd)) mYmd.get(iMon).add(ymd);
									
									bChk = true;
									break;
								} 
							}
							if(!bChk) mCal.put("pre_year_yn", "Y");
						}
					}
				}
				
			}
		}
		
		for(int i=1;i<13;i++){
			Collections.sort(mYmd.get(i));
		}
		
		if(exDayList.size()>0){
			for(int i=1;i<13;i++){
				List<String> lTmp = mYmd.get(i);
				if(lTmp.size()<1) continue;
				
				List<String> days = new ArrayList<String>();
				for(int n=0;n<exDayList.size();n++){
					String sTmp = exDayList.get(n);
					if(sTmp.length()<1) continue;
					
					String gb = sTmp.substring(0,1);
					if("F".equals(gb)){
						try{
							int iTmp = Integer.parseInt(sTmp.substring(1));
							
							days.add(lTmp.get(iTmp));
						}catch(Exception e){}
					}else if("L".equals(gb)){
						try{
							int iTmp = Integer.parseInt(sTmp.substring(1));
							
							days.add(lTmp.get(lTmp.size()-1-iTmp));
						}catch(Exception e){}
					}else if("W".equals(gb)){
						try{
							String iTmp = sTmp.substring(1);
							
							if("L".equals(iTmp)){
								for(int k=0;k<lTmp.size();k++){
									if(getWeekOfMonth(lTmp.get(k)).equals(getLastWeekOfMonth(lTmp.get(k))) ) days.add(lTmp.get(k));
								}
							}else{
								for(int k=0;k<lTmp.size();k++){
									if(iTmp.equals(getWeekOfMonth(lTmp.get(k))) ) days.add(lTmp.get(k));
								}
							}
							
							
						}catch(Exception e){}
					}else{
						try{
							int iTmp = Integer.parseInt(sTmp);
							
							for(int k=0;k<lTmp.size();k++){
								int _iTmp = Integer.parseInt(lTmp.get(k).substring(6,8));
								if(iTmp==_iTmp) days.add(lTmp.get(k));
							}
						}catch(Exception e){}
					}
				}
				mYmd.put(i,days);
			}
		}
		
		for(int i=1;i<13;i++){
			List<String> lTmp = mYmd.get(i);
			for(int j=0;j<lTmp.size();j++){
				if(cal_ymds.indexOf(lTmp.get(j))>-1) continue;
				
				if(!"".equals(cal_ymds)) cal_ymds+=",";
				cal_ymds+=lTmp.get(j);
			}
		}
		
		mCal.put("cal_ymds", cal_ymds);
		return mCal;
	}
	
	public static Boolean setTimeout(int delayTime) {
		
		long now = System.currentTimeMillis();
		long currentTime = 0;

		while( currentTime - now< delayTime){
			currentTime  = System.currentTimeMillis();
		}
		
		return true;
	}
	
	//영업일 구분
	public static Boolean isBizDay(String today, String cal_cd) {     
		Map paramMap = new HashMap();
		
		paramMap.put("today", today);
		paramMap.put("cal_cd", cal_cd);
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		List<CommonBean> l = commonService.dGetIsBizDay(paramMap);
		
		if(l.get(0).getBizday_yn().equals("0")) {
			return false;
		}else {
			return true;
		}		
	}
	
	
	/*
	 *  천단위 콤마 찍기
	 */
	public static String toNumFormat(Long num) {
		DecimalFormat df = new DecimalFormat("#,###");
	  	return df.format(num);
	}
	
	public static String toNumFormat(int num) {
		DecimalFormat df = new DecimalFormat("#,###");
		return df.format(num);
	}
	public static String toNumFormat(String num) {
		DecimalFormat df = new DecimalFormat("#,###");
		return df.format(Long.parseLong(num));
	}
	
	/*
	 * 날짜 변환
	 */
	public static String getDateFormat2(String dt) throws ParseException{
		
		if(dt.equals("")) return "";
		
		String pattern = "EEE, dd MMM yyyy HH:mm:ss Z";
		SimpleDateFormat format = new SimpleDateFormat(pattern, Locale.ENGLISH);
		Date javaDate = format.parse(dt);
		
		SimpleDateFormat formatter = new java.text.SimpleDateFormat("yyyy-MM-dd a HH:mm:ss"); 
		String today     = formatter.format(javaDate); 
		
		return today;
	}
	
	public static String getDirReplace(String str){
		
		String ret = "";
		
		if(str.equals("") || str == null) return "";
		
		ret = str.replace("//", "/");
		
		return ret;
	}
	
	public static List<AttachBean> getAttachDetail(String file_seq){
		
		Map<String, Object> paramMap = new HashMap<String, Object>();
		paramMap.put("FILE_SEQ", file_seq);
		
		List<AttachBean> list = null;
		
		if(!file_seq.equals("")){
			AttachService attachService = (AttachService)getSpringBean("attachService");
			list = attachService.getAttachDetail(paramMap);
		}
	
		return list;
	}
	
	// 작업등록 팝업에서 사용되는 작업서버목록
	// 그룹, 사용자에 동일한 서버, 다른 계정을 설정하면 작업서버 콤보에 중복 노출 되는 현상이 있어서 중복 제거 (2021.12.17 강명준)
	// 업무그룹에 매핑된 그룹 + 사용자 + 사용자 그룹 (2025.07.03 이상훈)
	public static List getCmdServerList(String user_cd, String job_work_groupCd) {     
		Map paramMap = new HashMap();
		
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		List l = null;
		try {
			paramMap.put("itemGb", "userMappingServerList");
			paramMap.put("user_cd", user_cd);
			paramMap.put("cmd_node", "cmd_node");
			paramMap.put("job_work_groupCd", job_work_groupCd);
			
			l = commonService.dGetItemList(paramMap);
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return l;
	}
	
	public static List getCmdServerList2(String user_cd, String group_cd, String cronYn) {
		
		Map paramMap = new HashMap();
		
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		List l = null;
		try {
			paramMap.put("itemGb", "userMappingServerList2");
			paramMap.put("user_cd", user_cd);
			paramMap.put("group_cd", group_cd);
			paramMap.put("cmd_node", "cmd_node");
			paramMap.put("cronYn", cronYn);
			
			l = commonService.dGetItemList(paramMap);
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return l;
	}
	
	public static List<CommonBean> getCmdServerList3(String s_group_cd) {
		Map paramMap = new HashMap();
		
		CommonService commonService = (CommonService)getSpringBean("commonService");
		
		List l = null;
		try {
			paramMap.put("itemGb", "userMappingServerList3");
			paramMap.put("s_group_cd", s_group_cd);
			paramMap.put("cmd_node", "cmd_node");
			
			l = commonService.dGetItemList(paramMap);
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return l;
	}
	
	public static String getCurDateTo(String ymd, int d) {     
		
		String result 	= "";
		String year 	= ymd.substring(0,4);
		String month 	= ymd.substring(4,6);
		String day 		= ymd.substring(6,8);
		
		Calendar cal = Calendar.getInstance();
		
		cal.set(Calendar.YEAR,Integer.parseInt(year));
		cal.set(Calendar.MONTH,Integer.parseInt(month)-1);
		cal.set(Calendar.DATE,Integer.parseInt(day));
		
		cal.add(Calendar.DATE,d);
		
		java.text.SimpleDateFormat formatter = new java.text.SimpleDateFormat("yyyyMMdd"); 
		result = formatter.format(cal.getTime());
		
		return result;
	}
	
	public static String AddDate(String strDate, int year, int month, int day) throws Exception {
		
        SimpleDateFormat dtFormat = new SimpleDateFormat("yyyyMMdd");
        
		Calendar cal = Calendar.getInstance();
        
		Date dt = dtFormat.parse(strDate);
        
		cal.setTime(dt);
        
		cal.add(Calendar.YEAR,  year);
		cal.add(Calendar.MONTH, month);
		cal.add(Calendar.DATE,  day);
        
		return dtFormat.format(cal.getTime());
	}
	
	 private static final Pattern LINUX_CRON_PATTERN = Pattern.compile(
		        
		        "^(([0-5]?\\d|\\*)(,([0-5]?\\d|\\*))*|\\*)\\s+"  // 분 (콤마 구분 허용)
		        + "(([01]?\\d|2[0-3]|\\*)(,([01]?\\d|2[0-3]|\\*))*|\\*)\\s+"  // 시
		        + "(([1-9]|[12]\\d|3[01]|\\*)(,([1-9]|[12]\\d|3[01]|\\*))*|\\*)\\s+"  // 일
		        + "((1[0-2]|0?[1-9]|\\*)(,(1[0-2]|0?[1-9]|\\*))*|\\*)\\s+"  // 월
		        + "(([0-7]|\\*)(,([0-7]|\\*))*|\\*)\\s+"  // 요일
		        + ".+$"  // 실행할 명령어 (최소 한 글자 이상)
		    );
	
	public static boolean isLinuxCrontab(String cronExpression) {
        return LINUX_CRON_PATTERN.matcher(cronExpression.trim()).matches();
    }
	
	public static List<AttachBean> fetchAllowedDirs(Map<String,Object> paramMap){
		AttachService attachService = (AttachService)getSpringBean("attachService");
		List<AttachBean> attachFileWhiteList 	= attachService.getAttachFileWhiteList2(paramMap);
	    return attachFileWhiteList;
	}
	
	// ★ 경로 정규화
	public static String normalize(String p){
	    if(p == null) return "";
	    String s = p.replace("\\", "/").replaceAll("/+","/");
	    if (s.matches("^[A-Za-z]:$")) s = s + "/"; // C: → C:/
	    if (s.length()>1 && s.endsWith("/")) s = s.substring(0, s.length()-1);
	    return s;
	}
	// ★ 패턴 정규화 (* 지원)
	public static String normalizePattern(AttachBean pat){
	    if(pat == null) return "";
	    String s = CommonUtil.isNull(pat.getDir_nm()).replace("\\", "/").replaceAll("/+","/");
	    if (s.matches("^[A-Za-z]:$")) s = s + "/";
	    if (!s.endsWith("*") && s.length()>1 && s.endsWith("/")) s = s.substring(0, s.length()-1);
	    return s;
	}
	// ★ 매칭 (* 는 접두 허용)
	public static boolean matchAllowed(String current, AttachBean pat){
	    String c = normalize(current);
	    String p = normalizePattern(pat);
	    if (p.endsWith("*")){
	        String base = p.substring(0, p.length()-1);
	        if (base.length()>1 && base.endsWith("/")) base = base.substring(0, base.length()-1);
	        return c.equals(base) || c.startsWith(base + "/");
	    } else {
	        return c.equals(p) || c.startsWith(p + "/"); // 정책상 정확만 허용하려면 c.equals(p) 로 변경
	    }
	}
	public static boolean isAllowedPath(String current, List<AttachBean> patterns){
	    if(patterns == null || patterns.isEmpty()) return false;
	    for(AttachBean pat : patterns){
	        if (matchAllowed(current, pat)) return true;
	    }
	    return false;
	}
}