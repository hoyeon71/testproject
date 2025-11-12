package com.ghayoun.common.util;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;

import com.ghayoun.common.config.Config;

import net.lingala.zip4j.core.ZipFile;
import net.lingala.zip4j.exception.ZipException;
import net.lingala.zip4j.model.FileHeader;

public class UnZipUtil {

	protected final Log logger = LogFactory.getLog(getClass());
	
	//.zip 파일 압축 해제
	public static String FileUnZip(Map<String, String> map){
		
		String rtn = "";
		String file_nm = "";
		String file_seq = "";
		String file_sort = "";
		String file_dir = "";
		String file_path1 = "";
		String file_path2 = "";
		
		try{
			
			file_nm = CommonUtil.isNull(map.get("FILE_NAME"));	
			file_seq = CommonUtil.isNull(map.get("FILE_SEQ"));	
			file_sort = CommonUtil.isNull(map.get("FILE_SORT"));	
			file_dir = CommonUtil.isNull(map.get("FILE_DIR"));	
			file_path1 = Config.getString("file.upload.dir");
			//file_path2 = Config.getString("file.upload.temp");
			file_nm = file_path1+"/"+file_seq+file_dir+"/"+file_nm;
			//file_nm = file_nm.replace("/", "\\");
			
			ZipFile zipFile = new ZipFile(file_nm);
			zipFile.setFileNameCharset("EUC-KR");
			
			file_path2 = file_path1+"/Extract"+"/"+file_seq+"/"+file_sort;
			
			List<?> fileHeaderList = zipFile.getFileHeaders();
			
			for(int i=0;i<fileHeaderList.size();i++){
				FileHeader fileHeader = (FileHeader)fileHeaderList.get(i);
				
				zipFile.extractFile(fileHeader, file_path2);
			}
		
			//zipFile.extractAll(file_path2);
			
			rtn = "Y";
		
		}catch(ZipException e){
			rtn = "N";
		}catch(Exception e){
			rtn = "N";
		}
		
		return rtn;
	}
	
	public boolean compress(String path, String outputPath, String outputFileName) throws Throwable {

		// 파일 압축 성공 여부 
		boolean isChk = false; 
		File file = new File(path); // 파일의 .zip이 없는 경우, .zip 을 붙여준다. 
		int pos = outputFileName.lastIndexOf(".") == -1 ? outputFileName.length() : outputFileName.lastIndexOf("."); 
		// outputFileName .zip이 없는 경우 
		if (!outputFileName.substring(pos).equalsIgnoreCase(".zip")) { 
			outputFileName += ".zip"; 
		} 
		// 압축 경로 체크
		if (!file.exists()) {
			System.out.println("압축경로 오류");
			throw new Exception("Not File!"); 
		} 
		// 출력 스트림 
		FileOutputStream fos = null; 
		// 압축 스트림 
		ZipOutputStream zos = null; 
		try { 
			fos = new FileOutputStream(new File(outputPath + outputFileName)); 
			zos = new ZipOutputStream(fos); 
			// 디렉토리 검색를 통한 하위 파일과 폴더 검색 
			searchDirectory(file, file.getPath(), zos); 
			// 압축 성공. 
			isChk = true; 
		} catch (Throwable e) { 
			throw e; 
		} finally { 
			if (zos != null) 
				zos.close(); 
			if (fos != null) 
				fos.close(); 
		} 
		return isChk;

	}
	private void searchDirectory(File file, String root, ZipOutputStream zos) throws Exception { 
		// 지정된 파일이 디렉토리인지 파일인지 검색 
		if (file.isDirectory()) { 
			// 디렉토리일 경우 재탐색(재귀) 
			File[] files = file.listFiles(); 
			for (File f : files) { 
				System.out.println("file = > " + f); 
				searchDirectory(f, root, zos); 
			} 
		}
		else { 
			// 파일일 경우 압축을 한다. 
			try { 
				compressZip(file, root, zos); 
			} 
			catch (Throwable e) { 
				// TODO Auto-generated catch block 
				e.printStackTrace(); 
			}
		}
	}
	
	private void compressZip(File file, String root, ZipOutputStream zos) throws Throwable { 
		FileInputStream fis = null; 
		try { 
			String zipName = file.getPath().replace(root + "\\", "");
			zipName = file.getPath().replace(root + "/", "");
			// 파일을 읽어드림 
			fis = new FileInputStream(file); 
			// Zip엔트리 생성(한글 깨짐 버그) 
			ZipEntry zipentry = new ZipEntry(zipName); 
			// 스트림에 밀어넣기(자동 오픈) 
			zos.putNextEntry(zipentry); 
			int length = (int) file.length(); 
			byte[] buffer = new byte[length]; 
			// 스트림 읽어드리기 
			fis.read(buffer, 0, length); 
			// 스트림 작성 
			zos.write(buffer, 0, length); 
			// 스트림 닫기 
			zos.closeEntry(); 
		} catch (Throwable e) { 
			throw e; 
		} finally {
			if (fis != null) 
				fis.close(); 
		} 
	}

	public static void main(String[] args) throws IOException {
		
		System.out.println("start zip");
		UnZipUtil unzip = new UnZipUtil();
		String path = "D:/demo/ziptest/";
		String outputPath = "D:/demo/";
		String outputFileName = "ziptest.zip";
		try {
			unzip.compress(path, outputPath, outputFileName);
			System.out.println("end zip");
		} catch (Throwable e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
