package com.ghayoun.common.util;

import java.io.File;

public class PathHandler {
	
	public static String removeDefaultPath(String sFullPath, String sRemovePath) {
		String sResultPath = "";
//		int iSize = sFullPath.getBytes().length;
		int iSize = sFullPath.length();
		int iLastIndex = sFullPath.compareToIgnoreCase(sRemovePath);
		if(iLastIndex == 0) {
			sResultPath = "";
		}
		else if(iLastIndex > 0) {
			int iIndex = Math.abs(iSize-iLastIndex);
			sResultPath = sFullPath.substring(iIndex);
		}
		else {
			sResultPath = sFullPath;
		}
		return sResultPath;
	}
	
//	파일경로와 파일명 return
	public static String[] filePathWithName(String sFullPath) {
		String[] saResultPathName = new String[2];
		int iSize = sFullPath.getBytes().length;

		int iLastIndex = sFullPath.lastIndexOf('/');
		if(iLastIndex < 0) {
			iLastIndex = sFullPath.lastIndexOf('\\');
			if(iLastIndex < 0) {
				saResultPathName[0] = "";
				saResultPathName[1] = sFullPath;
				return saResultPathName;
			}
		}
		saResultPathName[0] = sFullPath.substring(0, iLastIndex);
		saResultPathName[1] = sFullPath.substring(iLastIndex+1);
		return saResultPathName;
	}
	
	public static String pathRemoveWindowsDriver(String sFullPath) {
		String sResultPath = sFullPath;
		int iIndex = sFullPath.indexOf(":/");
		if(iIndex ==1) {
			sResultPath = sFullPath.substring(2);
		}
		return sResultPath;
	}
	
	public static String pathOfBase(String sPath) {
		String sResultPath = sPath;
		
		int iLastIndex = sPath.lastIndexOf("/");
		if(iLastIndex < 0) {
			iLastIndex = sPath.lastIndexOf('\\');
			if(iLastIndex < 0) {
				return sResultPath;
			}
		}
		sResultPath = sPath.substring(0, iLastIndex+1);
		return sResultPath;
	}
	
	public static void main(String[] args){
//		String sResult = removeDefultPath("/연구소/fileworks/data/nis/sub", "/연구소/fileworks/data");
//		String[] sResult = filePathWithName("/연구소/fileworks/데이터/nis/sub/안녕.txt");
//		String sFilePath = pathOfBase(sResult);
//		String sGeneralPath = pathRemoveWindowsDriver("d:/연구소/sub");
		
		
//		String sPath = "d:\\abdc\\efg";
//		String sPath2 = CommonUtil.getDirReplace(sPath);
//		sPath = sPath.replaceAll("\\\\", "/");
		return;
	}
}
