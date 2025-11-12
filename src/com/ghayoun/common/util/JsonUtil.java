package com.ghayoun.common.util;

import java.io.IOException;
import java.util.List;
import java.util.Map;

import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.json.simple.JSONArray;
import org.json.simple.JSONObject;
import org.json.simple.parser.JSONParser;
import org.json.simple.parser.ParseException;

//json_simple-1.1.jar
//http://code.google.com/p/json-simple/downloads/detail?name=json_simple-1.1.jar&can=2&q

public class JsonUtil {

	protected final Log logger = LogFactory.getLog(getClass());
	JSONParser jsonParser;
	JSONObject jsonObject;
	JSONArray memberArr;
	List<Map<String, String>> list;

	
	public void setJsonObject(String jsonTxt, String arrName) {
		try {
			jsonParser = new JSONParser();
			jsonObject = (JSONObject) jsonParser.parse(jsonTxt);
			memberArr = (JSONArray)jsonObject.get(arrName);
		}catch (ParseException e) {
		// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	public String getPath(String fileSequ, String fileName, String fileSize) {
		String rePath = "";
		for(int jsInx=0; jsInx < memberArr.size(); jsInx++) {
			JSONObject object = (JSONObject) memberArr.get(jsInx);
			String jsSequ = object.get("fileSequ").toString();
			String jsName = object.get("fileName").toString();
			String jsSize = object.get("fileSize").toString();
			String jsPath = object.get("filePath").toString();
			
			if(fileSequ.equals(jsSequ) && fileName.equals(jsName) && fileSize.equals(jsSize)) {
				logger.debug("Find Path(" + Integer.toString(jsInx+1) + "):" +jsPath);
				rePath = jsPath;
			}
		}
		return rePath;
	}
	
	public static void main(String[] args) throws IOException {
		// TODO Auto-generated method stub
		String fileInfo = "{\"arrName\":[{\"fileName\":\"새 텍스트 문서 (2).txt\",\"fileSize\":22,\"filePath\":\"demo/새 텍스트 문서 (2).txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 (2).txt\",\"fileSize\":11,\"filePath\":\"demo/새 텍스트 문서 - 복사본 (2).txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 (3).txt\",\"fileSize\":11,\"filePath\":\"demo/새 텍스트 문서 - 복사본 (3).txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 - 복사본.txt\",\"fileSize\":11,\"filePath\":\"demo/새 텍스트 문서 - 복사본 - 복사본.txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본.txt\",\"fileSize\":11,\"filePath\":\"demo/새 텍스트 문서 - 복사본.txt\"},{\"fileName\":\"새 텍스트 문서.txt\",\"fileSize\":11,\"filePath\":\"demo/새 텍스트 문서.txt\"},{\"fileName\":\"새 텍스트 문서 (2).txt\",\"fileSize\":22,\"filePath\":\"demo/20200926202014/20200926202008/새 텍스트 문서 (2).txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 (2).txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202014/20200926202008/새 텍스트 문서 - 복사본 (2).txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 (3).txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202014/20200926202008/새 텍스트 문서 - 복사본 (3).txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 - 복사본.txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202014/20200926202008/새 텍스트 문서 - 복사본 - 복사본.txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본.txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202014/20200926202008/새 텍스트 문서 - 복사본.txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 (2).txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202013/20200926202008/새 텍스트 문서 - 복사본 (2).txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 (3).txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202013/20200926202008/새 텍스트 문서 - 복사본 (3).txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 - 복사본.txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202013/20200926202008/새 텍스트 문서 - 복사본 - 복사본.txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 (2).txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202012/20200926202008/새 텍스트 문서 - 복사본 (2).txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 (3).txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202012/20200926202008/새 텍스트 문서 - 복사본 (3).txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 - 복사본.txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202012/20200926202008/새 텍스트 문서 - 복사본 - 복사본.txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 (2).txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202011/20200926202008/새 텍스트 문서 - 복사본 (2).txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 (3).txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202011/20200926202008/새 텍스트 문서 - 복사본 (3).txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 - 복사본.txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202011/20200926202008/새 텍스트 문서 - 복사본 - 복사본.txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 (2).txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202010/20200926202008/새 텍스트 문서 - 복사본 (2).txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 (3).txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202010/20200926202008/새 텍스트 문서 - 복사본 (3).txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 - 복사본.txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202010/20200926202008/새 텍스트 문서 - 복사본 - 복사본.txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 (2).txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202009/20200926202008/새 텍스트 문서 - 복사본 (2).txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 (3).txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202009/20200926202008/새 텍스트 문서 - 복사본 (3).txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본 - 복사본.txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202009/20200926202008/새 텍스트 문서 - 복사본 - 복사본.txt\"},{\"fileName\":\"새 텍스트 문서 - 복사본.txt\",\"fileSize\":11,\"filePath\":\"demo/20200926202009/20200926202008/새 텍스트 문서 - 복사본.txt\"}]}";
		System.out.println(fileInfo);
		
//		json_simple-1.1.jar
//		http://code.google.com/p/json-simple/downloads/detail?name=json_simple-1.1.jar&can=2&q
//		JSONParser jsonParser = new JSONParser();
//		JSONObject jsonObject;
//		try {
//			jsonObject = (JSONObject) jsonParser.parse(fileInfo);
//			JSONArray memberArr = (JSONArray)jsonObject.get("arrName");
//			for(int jsInx=0; jsInx < memberArr.size(); jsInx++) {
//				JSONObject object = (JSONObject) memberArr.get(jsInx);
//				System.out.println("JSON fileName:"+object.get("fileName"));
//				System.out.println("JSON fileSize:"+object.get("fileSize"));
//				System.out.println("JSON filePath:"+object.get("filePath"));
//				System.out.println("\n");
//			}
//		} catch (ParseException e) {
//			// TODO Auto-generated catch block
//			e.printStackTrace();
//		}
		
		String clientPath = "/demo/20200926202009/05.txt";
		int indexOf = clientPath.lastIndexOf("/");
		clientPath = clientPath.substring(1, indexOf+1);
		System.out.printf("indexof[%d], filepath[%s]", indexOf+1, clientPath);
		
		
		System.out.printf("SSH 명령어 실행 시작");
		Ssh2Util sshUtil = new Ssh2Util("192.168.10.61", 22, "test", "test", "./run3.sh", "lang");
		String output = sshUtil.getOutput();
		System.out.printf("SSH 명령어 실행 결과 : \n"+output);
		

	}
	
}
