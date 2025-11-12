package com.ghayoun.common.util;

import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.awt.image.renderable.ParameterBlock;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.imageio.ImageIO;
import javax.media.jai.JAI;
import javax.media.jai.RenderedOp;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.io.FileUtils;
import org.imgscalr.Scalr;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.multipart.MultipartFile;

import com.ghayoun.common.config.Config;
import com.ghayoun.works.domain.AttachBean;

public final class FileHandler {
	
	
	public static void fileUpload(MultipartFile file, String filename, String filepath, String cd) {
		
		Logger logger = LoggerFactory.getLogger("fileUpload");
		
    	// 경로 및 파일명
		String fileRealname = file.getOriginalFilename();
		String ext = fileRealname.substring(fileRealname.lastIndexOf(".")+1, fileRealname.length());
		
		//저장될 폴더 경로
		String folder = "";
		if(cd.equals("date")){
			Date date = new Date();
			SimpleDateFormat sdf = new SimpleDateFormat("yyyyMM");
			folder = "/"+sdf.format(date);
		}
		
		String fileDir = filepath + folder;
		logger.debug("upload==============>"+fileDir);
		logger.debug("filename===========>"+filename);
		logger.debug("ext==============>"+ext);
		
		//저장될 경로에 폴더 존재여부 없으면 디렉토리 생성
		File dir = new File(fileDir);
		if(!dir.exists()) dir.mkdirs();
		
		//파일 객체 생성
		File newFile = new File(fileDir + "/" + filename+"."+ext);
		
		// 불가능 확장자 체크
		if(!ext.equalsIgnoreCase("EXE") && !ext.equalsIgnoreCase("JS")) {
			
			try{
				
				//물리파일 생성 시작
				byte[] bytes = file.getBytes();
				
				FileOutputStream fos = new FileOutputStream(newFile);
				fos.write(bytes);
				fos.close();
				//물리파일 생성 끝
			
			} catch (IOException ie) {
				
				ie.printStackTrace();
				new Exception("File writing error!");
			}
			
			
		} else {
			
			throw new IllegalArgumentException("File type error!");
			//new Exception("File type error!");
			
		}
		
	}
	
	//파일 다운로드
    public static void fileDownload(String fileDir, String fileNm, HttpServletResponse res) throws IOException{
    	
		String path = Config.getString(fileDir) + File.separator +"/thumbnail/"+fileNm;
		
		File file = new File(path);
		String fileName = fileNm;
		
		res.setContentType("application/x-msdownload;");
		res.setHeader("Content-Disposition", "attachment;filename=\"" + fileName);
		
		OutputStream out = res.getOutputStream();
		FileInputStream fis = null;
		try{
			fis = new FileInputStream(file);
			FileCopyUtils.copy(fis, out);
		}finally{
			if(fis != null){
				try{
					fis.close();
				}catch(IOException ex){
					ex.printStackTrace();
				}
			}
			out.flush();
		}
    }

	// 파일 삭제
	public static boolean deleteFile(String strFileName) {
		
		boolean rCode = true;
		
		File fileName = new File(strFileName);
		
		try {
			
			if (!fileName.delete()) {
				
				System.out.println ("[" + System.currentTimeMillis() + "] [FileHandler] [makeFile] [ERROR] [파일 삭제 실패] file : " + strFileName);	
				
				rCode = false;
			
			}
			
		} catch(Exception ex) {
			
			System.out.println("[" + System.currentTimeMillis() + "] [FileHandler] [deleteFile] [Exception] file : " + strFileName);	
			
			ex.printStackTrace();
			
			rCode = false;
			
			System.gc();
		
		} finally {
			
			fileName = null;
		}
		
		return rCode;
	}
	
	
	// 썸네일
	public static boolean thumbnailMake(String fileUrl, String fileName, int imageWidth, int imageHeight)  {
		boolean check = true;
		
		try {
				ParameterBlock pb = new ParameterBlock();
				pb.add(fileUrl + File.separator + fileName);
				
				// 이미지 객체를 생성
				RenderedOp rOp = JAI.create("fileload", pb);
				
				// 이미지 객체의 가로길이보다 설정한 가로길이가 큰지 체크
				if(rOp.getWidth() < imageWidth) {
				 imageWidth = rOp.getWidth();
				}
				
				// 이미지 객체의 세로길이보다 설정한 세로길이가 큰지 체크
				if(rOp.getHeight() < imageHeight) {
				 imageHeight = rOp.getHeight();
				}
				
				BufferedImage bi = rOp.getAsBufferedImage();
				BufferedImage thumb = new BufferedImage(imageWidth, imageHeight, BufferedImage.TYPE_INT_RGB);
				Graphics2D g = thumb.createGraphics();
				g.drawImage(bi, 0, 0, imageWidth, imageHeight, null);
				
				// 썸네일 이미지 생성
				File file = new File(fileUrl + File.separator + "thum_" + fileName);
				ImageIO.write(thumb, "jpg", file);
				
		} catch (IOException e) {
			
			e.printStackTrace();
			check = false;
			
		}
		
		return check;
	
	}
	
	//이미지 리사이즈
	public static void imageResize(String orgFilePath, String targetFilePath, String imageType) throws Exception{
		
		try{
			BufferedImage originalImage = ImageIO.read(new File(orgFilePath));
			int imgwidth = Math.min(originalImage.getHeight(), originalImage.getWidth());
			int imgheight = imgwidth;
			
			BufferedImage scaledImage = Scalr.crop(originalImage, (originalImage.getWidth()-imgwidth)/2, (originalImage.getHeight()-imgheight)/2, imgwidth, imgheight, null);
			
			BufferedImage resizedImage = Scalr.resize(scaledImage, 32, 32, null);
			ImageIO.write(resizedImage,  imageType, new File(targetFilePath));
			
		}catch(Exception e){
			e.printStackTrace();
		}
	}
	
	// 파일 업로드
	@SuppressWarnings("unused")
	public static boolean uploadFormFile(MultipartFile multiFile , String filePath , String newFileName) throws FileNotFoundException, IOException , Exception {

		ByteArrayOutputStream baos = null;
		InputStream stream = null;
		OutputStream bos = null;
	    boolean isSuccess = false;
		try{
			baos = new ByteArrayOutputStream();
			stream = multiFile.getInputStream();
			new File(filePath).mkdirs();
			bos = new FileOutputStream(new File(filePath,newFileName),false);
			int bytesRead = 0;
			byte[] buffer = new byte[8192];
			while ((bytesRead = stream.read(buffer, 0, 8192)) != -1) {
				bos.write(buffer, 0, bytesRead);
			}
			bos.close();
			stream.close();
			isSuccess = true;

		}catch(Exception exception){
           if(bos != null){bos.close();}
           if(stream != null){stream.close();}
     	   isSuccess = false;
        }
   	    return isSuccess;
    }
	
	//다중 파일 삭제
	public static boolean multiFileDelete(List<Map<String, String>> list, String filePath){
		
		boolean flag = false;
		File file = null;
		
		try{
			for(int i=0;i<list.size();i++){
			
				String file_nm = list.get(i).get("FILE_NM");
				String file_dir = list.get(i).get("FILE_DIR");
				String fileFullPath = filePath+file_dir;
				
				file = new File(fileFullPath+"/"+file_nm);
				file.delete();
			}
			
			flag = true;
		}catch(Exception e){
			e.printStackTrace();
		}
		
		return flag;
	}
	// 압축해제 파일 삭제
	public static boolean multiFileDelete2(List<Map<String, String>> list, String filePath){
		
		boolean flag = false;
		File file = null;
		
		try{
			for(int i=0;i<list.size();i++){
			
				String file_nm = list.get(i).get("FILE_EXT_NM");
				String file_dir = list.get(i).get("FILE_EXT_DIR");
				String fileFullPath = filePath+file_dir;
				
				file = new File(fileFullPath+"/"+file_nm);
				file.delete();
			}
			
			flag = true;
		}catch(Exception e){
			e.printStackTrace();
		}
		
		return flag;
	}
	
	// 다중파일 삭제 : AttachBean
	public static boolean multiFileDelete3(List<AttachBean> list, String filePath){
		
		boolean flag = false;
		File file = null;
		
		try{
			for(int i=0;i<list.size();i++){
				AttachBean bean = list.get(i);
				
				String file_nm = bean.getFile_nm();
				String file_dir = bean.getFile_dir();
				String fileFullPath = filePath+file_dir;
				
				file = new File(fileFullPath+"/"+file_nm);
				file.delete();
			}
			
			flag = true;
		}catch(Exception e){
			e.getMessage();
		}
		
		return flag;
	}
	
	// 다중파일 삭제 : Map
	public static boolean multiFileDelete4(List<Map<String, String>> list, String filePath){
		
		boolean flag = false;
		File file = null;
		
		try{
			for(Map<String, String> map : list){
								
				String file_nm = map.get("FILE_NAME");
				String file_dir = map.get("FILE_DIR");
				String fileFullPath = filePath+file_dir;
				
				file = new File(fileFullPath+"/"+file_nm);
				file.delete();
			}
			
			flag = true;
		}catch(Exception e){
			e.getMessage();
		}
		
		return flag;
	}

	//하나의 파일 삭제
	public static boolean singleFileDelete(Map<String, Object> map){
		boolean flag = false;
		File file = null;
		
		try{

			String file_dir 		= CommonUtil.isNull(map.get("FILE_DIR"));
			String filePath 		= CommonUtil.isNull(map.get("FILEPATH"));  // filePath+file_seq
			String file_nm 			= CommonUtil.isNull(map.get("FILE_NM"));
			String trans_gb 		= CommonUtil.isNull(map.get("TRANS_GB"));
			String svr_file_path 	= CommonUtil.isNull(map.get("SVR_FILE_PATH"));
			String fileFullPath 	= "";

			if(file_dir.contains(":")) file_dir = file_dir.replaceAll("[:]", "/");
			if(file_dir.contains("\\")) file_dir = file_dir.replaceAll("\\\\", "/");
			
//			System.out.println("trans_gbtrans_gbtrans_gb :"+trans_gb);
//			System.out.println("filePathfilePathfilePath :"+filePath);
//			System.out.println("file_dirfile_dirfile_dir :"+file_dir);
//			System.out.println("file_nmfile_nmfile_nm :"+file_nm);
			if(trans_gb.equals("01")) {
				fileFullPath = filePath+"/"+file_dir+"/"+file_nm;
			}else if(trans_gb.equals("03")){
				fileFullPath = svr_file_path+"/"+file_nm;
			}else {
				fileFullPath = filePath+"/"+file_dir+"/"+file_nm;
			}
				
			fileFullPath 		= CommonUtil.getDirReplace(fileFullPath);
			
			System.out.println("#FileHandle|singleFileDelete| filePath :"+fileFullPath);
			
			file = new File(fileFullPath);
			file.delete();
			
			flag = true;
			
		}catch(Exception e){
			e.printStackTrace();
		}
		
		return flag;
	}
	
	//하나의 파일 삭제
	public static boolean singleFileDelete2(String filePath){
		boolean flag = false;
		File file = null;
		
		try{
				
			String fileFullPath = CommonUtil.getDirReplace(filePath);
			System.out.println("#FileHandle|singleFileDelete2| filePath :"+fileFullPath);
			file = new File(fileFullPath);
			file.delete();
			
			flag = true;
		}catch(Exception e){
			e.printStackTrace();
		}
		
		return flag;
	}
	
	//디렉토리 삭제 (파일이 없는 디렉토리만 삭제)
	public static boolean dirDelete(String filePath){
		
		boolean flag = false;
	
		try{
			
			File file = new File(filePath);
			
			if(file.exists()){
				File[] tempFile = file.listFiles();
	
				if(tempFile.length >0){
					
					for (int i = 0; i < tempFile.length; i++) {
						
						if(tempFile[i].isFile()){
							//tempFile[i].delete();  // 모든파일 삭제
						}else{
							dirDelete(tempFile[i].getPath());
							tempFile[i].delete();				//디렉토리만 삭제
						}
						
					}
					//file.delete();		//모든파일 및 디렉토리 삭제
					
				}

				file.delete();		// 자기자신 디렉토리 삭제
				flag = true;
			}
			
			
		}catch(Exception e){
			e.getMessage();
		}
		
		return flag;
	}
	
	//디렉토리내에 파일내역 가져옴 vidtem 재귀함수
	public static List<Map<String, String>> getFileList(String path, List<Map<String, String>> list){
		
		File file = new File(path);
		File[] tempFile = file.listFiles();
		Map<String, String> map = null;

		if(tempFile.length >0){
			
			for (int i = 0; i < tempFile.length; i++) {
		
				if(tempFile[i].isFile()){
					map = new HashMap<String, String>();
					map.put("FILE_NAME", (tempFile[i].toString()).replace("\\", "/"));
					map.put("FILE_SIZE", String.valueOf(tempFile[i].length()));
					list.add(map);
				}else{
					getFileList(tempFile[i].getPath(), list);
				}
				
			}
			
		}
		
		return list;
	}
	
	//모든 하위디렉토리 및 파일 삭제
	public static boolean dirAllDelete(String filePath, String selfDir){
		
		boolean flag = false;
	
		try{
			
			File file = new File(filePath);
			if(file.exists()){
				File[] tempFile = file.listFiles();
	
				if(tempFile.length >0){
					
					for (int i = 0; i < tempFile.length; i++) {
						
						if(tempFile[i].isFile()){
							tempFile[i].delete();  // 모든파일 삭제
						}else{
							dirAllDelete(tempFile[i].getPath(), selfDir);
							tempFile[i].delete();				//디렉토리만 삭제
						}
						
					}
					//file.delete();		//모든파일 및 디렉토리 삭제
					
				}
				
				if(selfDir.equals("Y")){
					file.delete();		// 자기자신 디렉토리 삭제
				}
				
				flag = true;
			}
			
		}catch(Exception e){
			e.printStackTrace();
		}
		
		return flag;
	}
	
	//파일복사
	public static void fileCopy(String inFileNm, String outFileNm){
		
		FileInputStream fis = null;
		FileOutputStream fos = null;
		
		try{
			
			fis = new FileInputStream(new File(inFileNm));
			fos = new FileOutputStream(new File(outFileNm));
			
			int data = 0;
			while((data=fis.read()) != -1){
				fos.write(data);
			}
			
			fis.close();
			fos.close();
			
			File file = new File(inFileNm);
			if(file.exists()){
				file.delete();
			}
			
		}catch(Exception e){
			e.getMessage();
		}
	}
	
	//텍스트 파일 Ascii 형식으로 : Unix로 전송 시 텍스트 파일에 CR 제거 (\r\n -> \n)
	public static boolean toAscii(String inFileNm, String outFileNm) throws IOException{
		
		BufferedWriter out = null;
		FileReader fr = null;
		BufferedReader br = null;
		FileWriter fw = null;
		boolean result = false;
		
		try{
			
			File inFile = new File(inFileNm);
			File ouFile = new File(outFileNm);
			fw = new FileWriter(ouFile);
			out = new BufferedWriter(fw);
			
			fr = new FileReader(inFile);
			br = new BufferedReader(fr);
			
			String strValue = "";
			while( (strValue = br.readLine()) != null ){
				
				String str = strValue;
								
				out.write(str);
				out.write("\r\n");			//Unix 스타일 (\r\n 을 제거한다.)
			}
			
			result = true;
			out.flush();
			
		}catch(Exception e){
			result = false;
			e.getMessage();
		}finally{
			if(fw != null) fw.close();
			if(fr != null) fr.close();
			if(br != null) br.close();
			if(out != null) out.close();
		}
		
		return result;
	}
	
	public static boolean fileRename(String inFile, String ouFile) throws Exception{
		
		boolean result = false;
		
		try{
			File in_file = new File(inFile);
			File ou_file = new File(ouFile);
			
			//result = in_file.renameTo(ou_file);
			FileUtils.copyFile(in_file, ou_file);
						
			result = true;			
						
		}catch(Exception io){
			result = false;
			io.getMessage();
		}
		
		return result;
	}
}
