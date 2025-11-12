package com.ghayoun.quartz;

import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.springframework.web.context.ContextLoader;
import org.springframework.web.context.WebApplicationContext;
import com.ghayoun.CusSearch;
import com.ghayoun.SearchAct;
import com.ghayoun.common.config.Config;
import com.ghayoun.common.util.CommonUtil;
import com.ghayoun.common.util.FileHandler;
import com.ghayoun.common.util.SecurFile;
import com.ghayoun.common.util.UnZipUtil;
import com.ghayoun.works.domain.AttachBean;
import com.ghayoun.works.domain.UserBean;
import com.ghayoun.works.service.IscanService;

/*import hauri.jni.VirusChecker;*/

/*
 *  - 검출모듈 실행(금지어)
 *  - 검출내용 읽어와 DB에 저장
 *  - 압축파일 해제 및 해제파일 내역 DB에 저장
 *  - 파일 암호화(AES256)
 */
public class BatchIscanProc{

	protected final Log logger = LogFactory.getLog(getClass());
	
	public static WebApplicationContext getWebApplicationContext(){
		return ContextLoader.getCurrentWebApplicationContext();
	}
	public static String getWebRootPath() {    
		String file_path = getWebApplicationContext().getServletContext().getRealPath("/").replaceAll("\\\\", "/");
		return file_path.substring(0,file_path.length()-1);
	}
	public static Object getSpringBean(String beanName) {
		return getWebApplicationContext().getBean(beanName);
	}
	
	/**
	 * @param paramMap
	 */
	/**
	 * @param paramMap
	 */
	/**
	 * @param paramMap
	 */
	/**
	 * @param paramMap
	 */
	/**
	 * @param paramMap
	 */
	/**
	 * @param paramMap
	 */
	public void executeIscanProc(Map<String, Object> paramMap) {
			
		logger.info("#BatchIscanProc Start");
		
		Map<String, String> map = null;
					
		try{
			String trans_gb 		= CommonUtil.isNull(paramMap.get("TRANS_GB"));
			String temp_path 		= "";
			if(trans_gb.equals("01")) {
				temp_path 			= CommonUtil.getMessage("file.transfile.dir");
			}else if(trans_gb.equals("03")) {
				temp_path 			= CommonUtil.getMessage("file.download.dir");
			}else {
				temp_path 			= CommonUtil.getMessage("file.upload.dir");
			}
			
			String ft_search_ext 	= CommonUtil.getCustomCodeSV("FT_SEARCH_EXT"); // 금지어 파일 확장자
			
			//기본설정 -> 금지어
			//String fb_cmd = CommonUtil.getCustomCodeSV("FT_FB_WORD"); // 기본설정의 금지어는 그룹 등록 시 참고용으로 사용 (2021.12.10. 강명준팀장, 김동현대리 협의)
			String fb_cmd	= "";
			//로그인사용자 금지어
			UserBean userDetail = CommonUtil.getUserDetail((String)paramMap.get("ss_user_cd"));
			//로그인사용자 그룹 금지어
			UserBean userGroupDetail = CommonUtil.getUserGroupDetail((String)paramMap.get("ss_user_cd"));
			
			String fb_cmd_group = "";
			if(!CommonUtil.isNull(userGroupDetail).equals("")) fb_cmd_group = userGroupDetail.getFt_fb_word();    
			 
			// 금지어 검출 내용
			//fb_cmd = fb_cmd + "," + userDetail.getFt_fb_word() + "," + fb_cmd_group; // 기본설정의 금지어는 그룹 등록 시 참고용으로 사용 (2021.12.10. 강명준팀장, 김동현대리 협의)
			fb_cmd = userDetail.getFt_fb_word() + "," + fb_cmd_group;
			
			String[] arr_ft_search_ext 	= ft_search_ext.split(",");
			
			IscanService iscanService 	= (IscanService) getSpringBean("iscanService");
			
			CusSearch search = CusSearch.getInstance();
			
			paramMap.put("FILE_ENC", "");
			
			List<AttachBean> scan_list = iscanService.getIscanFileList(paramMap);
			
			for (AttachBean bean : scan_list) {

				map = new HashMap<String, String>();
				
				map.put("FILE_SEQ", 		bean.getFile_seq());
				map.put("FILE_SORT", 		bean.getFile_sort());
				map.put("CUSINFO_CHK_YN", 	"Y");
				map.put("FILE_NM", 			bean.getFile_nm());
				map.put("FILE_DIR",	 		bean.getFile_dir());
				map.put("RECEVIE_CD", 		bean.getRecevie_cd());
			}
			
			map = null;
			
			//금기어 검출 시작
			for(AttachBean bean : scan_list){		
				
				String v_file_nm 	= CommonUtil.isNull(bean.getFile_nm());  // FILE_SEQ+RECEVIE_CD+RECEVIE_DIR+FILE_NM
				v_file_nm 			= temp_path + "/" + v_file_nm;
				v_file_nm 			= CommonUtil.getDirReplace(v_file_nm);
				
				logger.debug("파일목록:"+v_file_nm);
				
				logger.debug("arr_disuse_attr.length : " + arr_ft_search_ext.length);
				
				//대상파일이 금기어 검출 대상인지 확인
				int ext_cnt = 0;
				for(int ii=0;ii<arr_ft_search_ext.length;ii++){
					
					String ext 	= v_file_nm.toLowerCase();
					ext 		= ext.lastIndexOf(".") > 0 ? ext.substring(ext.lastIndexOf(".")+1) : "";
					
					String v_arr = CommonUtil.isNull(arr_ft_search_ext[ii]);
					
					if(ext.equals(v_arr)){
						++ext_cnt;
					}
				}
				
				map = new HashMap<String, String>();
				
				map.put("FILE_SEQ", 		bean.getFile_seq());
				map.put("FILE_SORT", 		bean.getFile_sort());
				map.put("CUSINFO_CHK_YN", 	"Y");
				map.put("FILE_NM", 			bean.getFile_nm());
				map.put("FILE_DIR", 		bean.getFile_dir());
				map.put("FILE_DETECT_GB", 	"01");	//금기어
				
				// 대상 파일이 있다면 검출 시작
				if(ext_cnt > 0){				
					logger.info("###금기어 검출 실행###");
													
					try{
						
						Map<String, String> disuse = search.getCusSearchInfo(v_file_nm, fb_cmd, "");
											
						if(disuse != null){
													
							for(Map.Entry<String, String> detect : disuse.entrySet()){
								
								String detect_code 	= CommonUtil.isNull(detect.getKey());
								String detect_value	= CommonUtil.isNull(detect.getValue(), "0");
								String detect_cnt	= "";
								String detect_info	= "";
								
								if ( detect_value.indexOf("/") > -1 ) {
									detect_cnt 	= detect_value.substring(0, detect_value.indexOf("/"));
									detect_info = detect_value.substring(detect_value.indexOf("/")+1, detect_value.length());
								}
								
								if(Integer.parseInt(detect_cnt) > 0){
									
									map.put("FILE_DETECT_CODE", detect_code);
									map.put("FILE_DETECT_INFO", detect_info);
									map.put("FILE_DETECT_CNT", 	detect_cnt);
									
									logger.info("금기어 발견:["+bean.getFile_seq()+"]["+bean.getFile_nm()+"]");
									
									//검출내용 등록
									iscanService.setDetectInsert(map);
								}
							}
							
							//검출여부항목 업데이트
							//map.put("file_sort", bean.getFile_sort());
							//iscanService.setCusInfoChkYnUpdate(map);
						}else{
							//개인정보 검출여부항목 업데이트
							//map.put("file_sort", bean.getFile_sort());
							//iscanService.setCusInfoChkYnUpdate(map);
						}
					}catch(Exception ie){
						ie.getMessage();
					}	
									
					logger.info("###금기어 검출 종료###");
					
				}else{		//금기어 대상 파일이 아닐경우 
					
					//개인정보 검출여부항목 업데이트
					//map.put("file_sort", bean.getFile_sort());
					//iscanService.setCusInfoChkYnUpdate(map);
				}
			}
			
			// vidtem 업로드 디렉토리 압축
			String fileSeqTemp = map.get("FILE_SEQ");
			String targetPath = temp_path + "/" + fileSeqTemp;
			String outputPath = temp_path + "/";
			String outputFileName = fileSeqTemp + ".zip";
			
			UnZipUtil unzip = new UnZipUtil();
			
			try {
				
				//String encPath 		= temp_path + "/Encrypt/";
				String decZipFile 	= outputPath + outputFileName;
				//String encZipFile 	= encPath + outputFileName;
				
				unzip.compress(targetPath, outputPath, outputFileName);
				
				logger.debug("파일 압축 : " + decZipFile);
				
				//SecurFile sec = new SecurFile(encPath);
				File input_file = new File(decZipFile);
				//File output_file = new File(encZipFile);

				//sec.encrypt(input_file, output_file); // 암호화 저장
				//logger.debug("압축파일 암호화  : " + encZipFile);

				//FileHandler.singleFileDelete2(decZipFile);
				
			} catch (Throwable e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			// end 압축
			
			/*
			paramMap.put("FILE_ENC", "Y");
			List<AttachBean> enc_list = iscanService.getIscanFileList(paramMap);
			List<Map<String, String>> enc_map_list = new ArrayList<Map<String,String>>();
			Map<String, String> fileMap = null;
			String enc_path = temp_path+"/Encrypt";
			
			logger.info("enc_file size:"+enc_list.size());
			logger.info("enc_file path:"+enc_path);
			
			//파일암호화 : AES256
			
			if(enc_list.size() > 0){
				SecurFile sec = new SecurFile(enc_path);
				
				String file_seq = "";
				logger.info("###암호화 시작###");
				for(AttachBean bean : enc_list){
										
					file_seq = bean.getFile_seq();
					String file_sort = bean.getFile_sort();
					String file_nm = bean.getFile_nm();		
					file_nm = temp_path+"/"+file_nm;		//전체디렉토리+파일명
					String recevie_cd = bean.getRecevie_cd();
					
					String file_dir = enc_path+file_nm.substring(file_nm.indexOf(file_seq+"/"+recevie_cd)-1, file_nm.length());
					
					logger.info("file enc:"+file_dir);
					
					paramMap.put("FILE_SEQ", file_seq);
					paramMap.put("FILE_SORT", file_sort);
					
					fileMap = new HashMap<String, String>();
					fileMap.put("FILE_NM", bean.getFile_name());
					fileMap.put("FILE_DIR", bean.getFile_dir());
					
					enc_map_list.add(fileMap);
					
					file_dir = CommonUtil.getDirReplace(file_dir);
					file_nm = CommonUtil.getDirReplace(file_nm);
					File enc_dir = new File(file_dir.substring(0, file_dir.lastIndexOf("/")));
					
					// vidtem : windows, linux path 문제 발생?
//					file_dir = file_dir.replace("/", "\\");
//					file_nm = file_nm.replace("/", "\\");
//					file_nm = file_nm.replace("/", "");
					
					if(!enc_dir.exists()){
						enc_dir.mkdirs();
					}
					
					logger.info("input_file:"+file_nm);
					logger.info("output_file:"+file_dir);
					
					File input_file = new File(file_nm);
					File output_file = new File(file_dir);
					
					String rtn = "N";
					try{
						sec.encrypt(input_file, output_file);		//암호화 저장
						
						rtn = "Y";
					}catch(Exception e2){
						rtn = "N";
					}
					
					iscanService.setAttachFileInfoEncYnUpdate(paramMap);	//파일 암호화 플래그 변경
					
					//업로드 파일삭제 - 평문파일 삭제
					//FileHandler.multiFileDelete(enc_map_list, temp_path+"/"+file_seq+"/"+recevie_cd);
					
					String filePath = CommonUtil.getDirReplace(file_nm);
					FileHandler.singleFileDelete2(filePath);
										
				}

				//업로드 디렉토리 삭제 - 디렉토리 삭제
				FileHandler.dirDelete(temp_path+"/"+file_seq);
				
				logger.info("###암호화 종료###");
			}
			*/
			
		}catch(Exception e){
			e.getMessage();
		}
		
		logger.info("#BatchIscanProc End");
	}

}
