package com.ghayoun.common.util;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.sql.DataSource;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.context.ContextLoader;
import org.springframework.web.context.WebApplicationContext;
import com.chilkatsoft.CkSFtp;
import com.chilkatsoft.CkSFtpDir;
import com.chilkatsoft.CkSFtpFile;
import com.chilkatsoft.CkSFtpProgress;
import com.ghayoun.works.domain.AttachBean;
import com.ghayoun.works.service.AttachService;

// https://www.example-code.com/Java/sftp.asp
public class SftpUtil {

	Logger logger = LoggerFactory.getLogger(this.getClass());

	static{
		try{
			
			//String sftp_lib = Config.getString("ftp.lib");
			String sftp_lib = CommonUtil.getMessage("ftp.lib");
			System.load(sftp_lib);
		}catch(UnsatisfiedLinkError e){
			System.err.println("Native code library failed to load.\n" + e);
		    //System.exit(1);
		}
	}
	
	public static WebApplicationContext getWebApplicationContext(){
		return ContextLoader.getCurrentWebApplicationContext();
	}
	public static Object getSpringBean(String beanName) {
		return getWebApplicationContext().getBean(beanName);
	}
	
//	public static SecurityDataSourceWorks getDataSourceWorksJndi() {
//		
//		SecurityDataSourceWorks ds = (SecurityDataSourceWorks)getSpringBean("dataSource_works");
//		
//		return ds;
//	}
	
	public static DataSource getDataSourceWorksJndi5() {
		final org.springframework.jdbc.datasource.lookup.JndiDataSourceLookup dslp = new org.springframework.jdbc.datasource.lookup.JndiDataSourceLookup();
		
		String jndi = CommonUtil.getMessage(CommonUtil.getMessage("host.prop." + CommonUtil.getMessage("init.host")) + ".jdbc.works.jndiName");
		dslp.setResourceRef(true);
		javax.sql.DataSource ds = dslp.getDataSource(jndi);
		
		return ds;
	}
	
	/*
	 *  sFTP connection 
	 */
	public CkSFtp sftpConnecting(Map<String, Object> map){
		
		CkSFtp sftp = new CkSFtp();
	    boolean success = false;

		try{
			
			String host = AesCrypto.decrypt(CommonUtil.isNull(map.get("host")));
			String user_id = AesCrypto.decrypt(CommonUtil.isNull(map.get("user_id")));
			String user_pw = AesCrypto.decrypt(CommonUtil.isNull(map.get("user_pw"))); 
			int port = map.get("port") == null ? 0 : Integer.parseInt(map.get("port").toString());
			//String sftp_key = Config.getString("sftp.key");
			String sftp_key = CommonUtil.getMessage("sftp.key");
			
			user_id = "root";
			user_pw = "rkdus#10";
			port 	= 22;
			
			System.out.println("host : " + host);
			System.out.println("user_id : " + user_id);
			System.out.println("user_pw : " + user_pw);
			System.out.println("port : " + port);
			System.out.println("sftp_key : " + sftp_key);
			
			String connectInfo = String.format("[%s][%s][%s][%d]", host,user_id,user_pw,port);
			logger.info("connect to : "+connectInfo);
			
			if(sftp.get_IsConnected() != true){
				success = sftp.UnlockComponent(sftp_key);
				if(success != true) {
					logger.debug("fail key:"+sftp_key);
				}
				
				//프로그래스바에 이벤트 투척
				/*MySftpProgress myProgress = new MySftpProgress();
				myProgress.setTarget("01");
				sftp.put_EventCallbackObject(myProgress);*/
				
			    
			    //Set some timeouts, in milliseconds:
			    sftp.put_ConnectTimeoutMs(15000);
			    sftp.put_IdleTimeoutMs(15000);
			    sftp.put_FilenameCharset("ansi");
				
			    success = sftp.Connect(host, port);
			    if (success != true) {
			    	logger.info("Sftp Connection Fail : "+getSftpConnectionFailReason(String.valueOf(sftp.get_InitializeFailCode())));
			    	logger.info("Connection Fail info:"+sftp.lastErrorText());
			    }
			    
			    success = sftp.AuthenticatePw(user_id, user_pw);
			    if (success != true) {
			    	logger.info(sftp.lastErrorText());
			    }
			    
			    success = sftp.InitializeSftp();
			    if (success != true) {
			    	logger.info(sftp.lastErrorText());
			    }
			}
		}catch(Exception e){
			logger.info("Sftp Connection Fail "+getSftpConnectionFailReason(String.valueOf(sftp.get_InitializeFailCode())));
		}
		
		return sftp;
	}
	
	/*
	 *  sFTP Handle Close
	 */
	public void sftpHandleClose(CkSFtp sftp, String handle){
		
		boolean success = false;
		
		try{
			
			success = sftp.CloseHandle(handle);
		    if (success != true) {
		    	logger.info(sftp.lastErrorText());
		    }
		}catch(Exception e){
			logger.info("Sftp Handle Close Fail");
		}
	}
	
	/*
	 * sFTP Connection Close
	 */
	public void sftpConnectionClose(CkSFtp sftp){
		
		try{
			
			if(sftp.get_IsConnected()){
				sftp.Disconnect();
			}
		}catch(Exception e){
			logger.info("Sftp Connection Close Fail");
		}
	}

	public List<AttachBean> getSftpRemoteList(Map<String, Object> map){
		
		List<AttachBean> list = new ArrayList<AttachBean>();
		Map<String, String> data = null;
		CkSFtp sftp = null;
		String handle = "";
		AttachBean bean = null;
	
		try{
			
			//String remote_loc = CommonUtil.isNull(map.get("remote_loc"));
			String location = CommonUtil.isNull(map.get("location"));
			String current_loc = location.replace("..", "");
		    
			logger.info("location============>"+current_loc);
			String host = CommonUtil.isNull(map.get("host"));
			String user_id = CommonUtil.isNull(map.get("user_id"));
			String user_pw = CommonUtil.isNull(map.get("user_pw")); 
			int port = map.get("port") == null ? 0 : Integer.parseInt(map.get("port").toString());
			String ser_dir = CommonUtil.isNull(map.get("ser_dir"));
			ser_dir = ser_dir.equals("") ? "/" : ser_dir; 
			
			sftp = this.sftpConnecting(map);
			
			boolean success = sftp.get_IsConnected();
			
			if(success == true){
			    //원격디렉토리 지정 (해당 계정명이 기본 디렉토리)
			    handle = sftp.openDir(ser_dir+current_loc);
			    if (handle == null ) {
			    	logger.info(sftp.lastErrorText());
			    }
			    
			    //handle = sftp.openDir("."+current_loc);	//꼭 다시 지정해줘야 함	
			    CkSFtpDir dirListing;
			    dirListing = sftp.ReadDir(handle);
			    if (dirListing == null ) {
			    	logger.info(sftp.lastErrorText());
			    }
			    
			    data = new HashMap<String, String>();
			    data.put("current_loc", dirListing.originalPath());
			    logger.info("current_loc============>"+dirListing.originalPath());
			    int n = dirListing.get_NumFilesAndDirs();  
			    logger.info("list size=============>"+n);
			    
			    bean = new AttachBean();
		    	bean.setFile_name("..");
	            bean.setFile_type("");
	            bean.setFile_size("");
	            bean.setFile_last_access("");
	            bean.setFile_permission("");
	            bean.setFile_owner("");
	            bean.setFile_group("");
	            bean.setDir_yn("root");
	            bean.setHashcode("");
	            bean.setSort__no("0");
	            
	            list.add(bean);
	            
			    if (n > 0) {
			    	
			    	for (int i = 0; i <= n - 1; i++) {
			            CkSFtpFile fileObj;
			            fileObj = dirListing.GetFileObject(i);
			       
			            bean = new AttachBean();
			        	
			            bean.setFile_name(fileObj.filename());
			            bean.setFile_type(fileObj.fileType());
			            //bean.setFile_size(CommonUtil.toNumFormat(fileObj.get_Size32()));
			            bean.setFile_last_access(CommonUtil.getDateFormat2(fileObj.lastModifiedTimeStr()));
			            bean.setFile_permission(String.valueOf(fileObj.get_Permissions()));
			            bean.setFile_owner(fileObj.owner());
			            bean.setFile_group(fileObj.group());
			            bean.setDir_yn(String.valueOf(fileObj.get_IsDirectory()));
			            bean.setHashcode(String.valueOf(fileObj.hashCode()));
			            
			            if(String.valueOf(fileObj.get_IsDirectory()).equals("true")){
			            	bean.setSort__no("1");
			            	bean.setFile_size(CommonUtil.toNumFormat(0));
			            }else{
			            	bean.setSort__no("2");
			            	 bean.setFile_size(CommonUtil.toNumFormat(fileObj.sizeStr()));
			            }
			           
			            list.add(bean);
			        }
			    }
			    
			    MapComparator mc = new MapComparator("dir_yn");
			    Collections.sort(list, mc);
			    
			}else{
				logger.info("Connection Fail!!");
			}
			
		}catch(Exception e){
			e.getMessage();
		}finally{
			//try{ if(sftp.get_IsConnected() == true) this.sftpHandleClose(sftp, handle); } catch(Exception e){}
			//try{ if(sftp.get_IsConnected() == true) this.sftpConnectionClose(sftp); } catch(Exception e){}
		}
		
		return list;
	}
	
	//vidtem : 디렉토리 다운로드 추가
	public Map<String, String> setSftpRecallRemoteDown(Map<String, Object> map, CkSFtp sftp){
		
		String handle = "";
		Map<String, String> paramMap = new HashMap<String, String>();
		boolean result1 = false;
		
		try{
			
			String file_dir = CommonUtil.isNull(map.get("FILE_DIR"));
			String remote_dir = CommonUtil.isNull(map.get("REMOTE_DIR"));
			String dir_yn = CommonUtil.isNull(map.get("DIR_YN"));
			String file_seq = CommonUtil.isNull(map.get("FILE_SEQ"));
			String file_path = CommonUtil.isNull(map.get("FILE_PATH"));
			String file_name = CommonUtil.isNull(map.get("FILE_NAME"));
			String file_size = CommonUtil.isNull(map.get("FILE_SIZE"));
			String hashcode = CommonUtil.isNull(map.get("FILE_HASH_CODE"));
			String proc = CommonUtil.isNull(map.get("PROC"));
			String trans_gb = CommonUtil.isNull(map.get("TRANS_GB"));
			String send_dir = CommonUtil.isNull(map.get("SEND_DIR")); // vidtem 기본디렉토리
			String recevie_dir = CommonUtil.isNull(map.get("RECEVIE_DIR"));
			String recevie_cd = CommonUtil.isNull(map.get("RECEVIE_CD"));
			
			String localPath = file_path+"/"+file_seq+"/"+recevie_cd;
			String localDownPath = "";
			
			logger.debug("LOCAL_PATH[{}], RECEVIE_DIR : [{}]",localPath, recevie_dir);
			    
			boolean success = sftp.get_IsConnected();
		
			List<Map<String, String>> map_list = new ArrayList<Map<String,String>>();
			Map<String, String> data = null;
			
			if(success == true){
		   
				//프로그래스바에 이벤트 투척
				MySftpProgress myProgress = new MySftpProgress();
				myProgress.setTarget("01");
				myProgress.setMap(map);
				sftp.put_EventCallbackObject(myProgress);
				
				String[] arr_file_name = file_name.split("[|]");
				String[] arr_dir_yn = dir_yn.split("[|]");
				String[] arr_file_size = file_size.split("[|]");
				//String[] arr_hashcode = hashcode.split("[|]");
				
				//DB에 등록
				AttachService attachService = (AttachService)getSpringBean("attachService");
				if(proc.equals("")){
					result1 = attachService.setFileUpload(map); // insert WS_FILE_TRANS
				}else if(proc.equals("upd")){
					result1 = true;
				}
				
				if(result1 == true){
					for(int i=0;i<arr_dir_yn.length;i++){
					
						String v_file_name = arr_file_name[i];
						String v_dir_yn = arr_dir_yn[i];
						String v_file_size = arr_file_size[i];
						String v_hashcode = "";
						
						if(trans_gb.equals("02") || trans_gb.equals("03")){
							map.put("RECEVIE_TRANS_STATUS", "00");		//목적지 전송 대기
						}else{
							map.put("RECEVIE_TRANS_STATUS", "02");		//목적지 전송 대기
						}
						
					    if(v_dir_yn.equals("true")){			//vidtem 디렉토리일경우
					    	
						    final String remote_dir1 = remote_dir+"/"+v_file_name;
					    	final String file_dir1 = file_dir+"/"+v_file_name;
					    	
						    //원격디렉토리 지정 (해당 계정명이 기본 디렉토리)
						    handle = sftp.openDir(remote_dir1);
						    if (handle == null ) {
						    	logger.info(sftp.lastErrorText());
						    }
						   
						    //로컬디렉토리 지정
						    //localDownPath = localPath+file_dir+"/"+v_file_name;
						    localDownPath = localPath+recevie_dir+"/"+v_file_name;
						    
						    String logInfo = String.format("디렉토리 다운로드 정보 =====> remote_dir1[%s], localDownPath[%s]", remote_dir1, localDownPath);
						    logger.debug(logInfo);
						    success = sftp.SyncTreeDownload(remote_dir1, localDownPath, 0, true); // vidtem 전체 구조 다운로드
						    logger.debug("sftp 디렉토리 다운로드 결과:"+Boolean.toString(success));
						    
						    //this.sftpHandleClose(sftp, handle);
					    }
					    else{				// 파일일경우
					    	// 파일 다운로드
					    	map.put("FILE_NM", v_file_name);
					    	map.put("FILE_SIZE", v_file_size);
					    	map.put("FILE_HASH_CODE", v_hashcode);
					    	
					        String remoteFile = remote_dir+"/"+v_file_name;
					        remoteFile = CommonUtil.getDirReplace(remoteFile);
					       
					        //localDownPath = localPath+"/"+file_dir;
					        localDownPath = localPath+"/"+recevie_dir;
					        localDownPath = CommonUtil.getDirReplace(localDownPath);
					        logger.debug("파일 다운로드 정보 =====> localDownPath[{}]",localDownPath);
					        
					        File file = new File(localDownPath);
					        if(!file.exists()){
					        	file.mkdirs();
					        }
					        
					        //파일 다운로드
					        String localFile = localDownPath+"/"+v_file_name;
					
					        success = sftp.DownloadFileByName(remoteFile, CommonUtil.getDirReplace(localFile));
					        if(success == true){
					        	
					        	map.put("SEND_TRANS_STATUS", "00");			//전송지: 전송완료
					        	
					        	//DB에 등록
					        	boolean result2 = attachService.setFileInfoUpload(map);
					        	
					        	
					        }else{
					        	logger.info("download=========>"+sftp.lastErrorText());
					        }
					    	
					    }
					}
					
					//파일정보를 읽어 온다
					List<Map<String, String>> file_list = new ArrayList<Map<String,String>>();
					file_list = FileHandler.getFileList(localDownPath, file_list);  // vidtem 파일 리스트 재귀처리
					for(int i=0;i<file_list.size();i++){
						String list_file_name = file_list.get(i).get("FILE_NAME"); // vidtem full path 저장되어 있다.
						String local_file_size = file_list.get(i).get("FILE_SIZE");
						String local_file_name = list_file_name.substring(list_file_name.lastIndexOf("/")+1, list_file_name.length());
						String local_file_dir = list_file_name.substring(list_file_name.indexOf(file_seq)+12, list_file_name.lastIndexOf("/"));
						String local_send_dir = "";
						String madePath = list_file_name.replaceAll(localPath, "");
						madePath = madePath.substring(0, madePath.lastIndexOf("/"));
						
						if(!local_file_dir.equals("/") || !local_file_dir.equals("")){
							//local_send_dir = local_file_dir;
						}
						
						map.put("FILE_NM", local_file_name);
						map.put("FILE_SIZE", local_file_size);
						map.put("FILE_DIR", CommonUtil.getDirReplace(CommonUtil.isNull(local_file_dir, "/")));
						map.put("FILE_HASH_CODE", "");
						map.put("SEND_DIR", CommonUtil.getDirReplace(CommonUtil.isNull(send_dir+local_send_dir, "/")));
						map.put("SEND_TRANS_STATUS", "00");
						//map.put("RECEVIE_DIR", recevie_dir);
						map.put("RECEVIE_DIR", madePath);
						
						String fileInfo = String.format("download file info : local_file_name[%s], local_file_size[%s], local_file_dir[%s], madePath[%s]", 
								local_file_name, local_file_size,local_file_dir,madePath);
						logger.debug(fileInfo);
						
						//DB에 등록
						boolean result2 = attachService.setFileInfoUpload(map);
					}
				}
				
				paramMap.put("FILE_SEQ", file_seq);
				paramMap.put("r_code", "1");
				paramMap.put("r_msgcode", "DEBUG.01");
			}
			else{
				paramMap.put("FILE_SEQ", file_seq);
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
		   
		}catch(Exception e){
			e.getMessage();
		}finally{
			try{ if(sftp.get_IsConnected() == true) this.sftpHandleClose(sftp, handle); } catch(Exception e){}
			//try{ if(sftp.get_IsConnected() == true) this.sftpConnectionClose(sftp); } catch(Exception e){}
		}
		
		return paramMap;
	
	}

	/*
	 * 다운로드 재퀴함수
	 */
	public List<Map<String, String>> getSftpRecallRemoteDownList(List<Map<String, String>> map_list, Map<String, String> data, CkSFtp sftp, CkSFtpFile fileObj, String remote_dir, String file_dir){
		
		try{
			String handle = "";
			
			String remote_dir2 = remote_dir+"/"+fileObj.filename();
			String file_dir2 = file_dir+"/"+fileObj.filename();
			handle = sftp.openDir(remote_dir2);
			CkSFtpDir dirListing2 = sftp.ReadDir(handle);
			int n2 = dirListing2.get_NumFilesAndDirs();
			
			if(n2>0){
				for(int i=0;i<=n2-1;i++){
					CkSFtpFile fileObj2 = dirListing2.GetFileObject(i);
					if(fileObj2.fileType().equals("directory")){
						getSftpRecallRemoteDownList(map_list, data, sftp, fileObj2, remote_dir2, file_dir2);
					}else{
						data = new HashMap<String, String>();
		    			data.put("remote_dir", remote_dir2);
		    			data.put("file_dir", file_dir2);
		    			data.put("file_name", fileObj2.filename());
		    			data.put("file_size", String.valueOf(fileObj2.get_Size32()));
		    			data.put("hashcode", String.valueOf(fileObj2.hashCode()));
		    			map_list.add(data);
					}
				}
			}
			
		}catch(Exception e){
			e.getMessage();
		}
		
		return map_list;
	}
	
	/* Sftp 모듈 : App서버가 기준
	 *  - App서버에 파일을 원격서버에 업로드 한다.
	 * 
	 */
	public Map<String, String> setSftpRemoteUpload(Map<String, Object> map, CkSFtp sftp) throws Exception{
		
		String handle = "";
		Map<String, String> paramMap = new HashMap<String, String>();
		List<AttachBean> list = null;
		List<Map<String, String>> err_list = new ArrayList<Map<String,String>>();
		Map<String, String> err_map = null;
		int result = 0;
		
		try{
			
			map.put("TRANS", "RECEVIE");
			
			String file_path = CommonUtil.isNull(map.get("FILE_PATH"));
			String file_seq = CommonUtil.isNull(map.get("FILE_SEQ"));
			boolean success = sftp.get_IsConnected();
			logger.info("RemoteUpload| Trans success:"+success);
			
			if(success == true){
				//logger.info("chunk size===========>"+sftp.get_UploadChunkSize());
				//sftp.put_UploadChunkSize(820000000);
				//프로그래스바에 이벤트 투척
				MySftpProgress myProgress = new MySftpProgress();
				sftp.put_EventCallbackObject(myProgress);
				
				//전송대상 내역
				AttachService attachService = (AttachService)getSpringBean("attachService");
				list = attachService.getAttachTransList(map);
				logger.info("Trans List:"+list.size());
				for(int i=0;i<list.size();i++){
					AttachBean bean = list.get(i);
					
					String remote_file = bean.getFile_dir()+"/"+bean.getFile_nm();
					String app_server_file = file_path+"/Temp/"+bean.getFile_seq()+bean.getFile_dir()+"/"+bean.getFile_nm();
					String send_trans_status = bean.getSend_trans_status();
					String recevie_trans_status = bean.getRecevie_trans_status();
					String file_yn = "";
					
					map.put("FILE_SEQ", bean.getFile_seq());
					map.put("FILE_SORT", bean.getFile_sort());
					logger.info("remote_file========>"+remote_file);
					logger.info("app_file==========>"+app_server_file);
					
					//업로드시 플래그를 '03' 전송중 업데이트 한다.
					map.put("RECEVIE_TRANS_STATUS", "03");
					int upd = attachService.setAttachFileTransStatusUpdate(map);
					
					File file_chk = new File(app_server_file);		//파일 존재여부 체크
					if(file_chk.isFile()){
						
						file_yn = "Y";
						
						//디렉토리 생성
						sftp.CreateDir(bean.getFile_dir());
						
						if(!recevie_trans_status.equals("01")){
							success = sftp.UploadFileByName(remote_file, app_server_file);
						}
					}else{
						file_yn = "N";
						success = false;
					}
					
					if(success == true){
						map.put("RECEVIE_TRANS_STATUS", "00");
					}else{
						
						String errMsg = "";
						if(file_yn.equals("Y")){
							errMsg = sftp.lastErrorHtml();
							errMsg = errMsg.substring(errMsg.indexOf("StatusResponseFromServer"), errMsg.lastIndexOf("StatusResponseFromServer"));
						}else{
							errMsg = "File Not Found.";
						}
						
						//실패내용 등록
						map.put("FAIL_INFO", errMsg.trim());
						attachService.setfileTransFailInsert(map);
						
						map.put("RECEVIE_TRANS_STATUS", "01");
						
						//오류내용 저장
						err_map = new HashMap<String, String>();
						err_map.put("FILE_SEQ", bean.getFile_seq());
						err_map.put("FILE_SORT", bean.getFile_sort());
						err_map.put("FILE_DIR", bean.getFile_dir());
						err_map.put("app_server_file", app_server_file);
						err_map.put("remote_file", remote_file);
						
						err_list.add(err_map);
					}
					
					if(success == true){
						//DB 업데이트
						result += attachService.setAttachFileTransStatusUpdate(map);
						
						paramMap.put("r_code", "1");
						paramMap.put("r_msgcode", "DEBUG.01");
					
						
					}else{
						//DB 업데이트
						result += attachService.setAttachFileTransStatusUpdate(map);
						
						paramMap.put("r_code", "-1");
						paramMap.put("r_msgcode", "ERROR.01");
					}
					
					handle = "";
				}
				
				//전송오류건 재전송
				if(err_list.size() > 0 && err_list != null){
					for(int j=0;j<err_list.size();j++){
						map.put("FILE_SEQ", err_list.get(j).get("FILE_SEQ"));
						map.put("FILE_SORT", err_list.get(j).get("FILE_SORT"));
						String file_re_yn = "";
						
						File file_rechk = new File(err_list.get(j).get("app_server_file"));		//파일 존재여부 체크
						
						if(file_rechk.isFile()){
							file_re_yn = "Y";
							
							//디렉토리 생성
							sftp.CreateDir(err_list.get(j).get("FILE_DIR"));
							
							success = sftp.UploadFileByName(err_list.get(j).get("remote_file"), err_list.get(j).get("app_server_file"));
						
						}else{
							file_re_yn = "N";
							success = false;
						}
						
						if(success == true){
							
							map.put("RECEVIE_TRANS_STATUS", "00");
							
							//DB 업데이트
							result += attachService.setAttachFileTransStatusUpdate(map);
							
							paramMap.put("r_code", "1");
							paramMap.put("r_msgcode", "DEBUG.01");
							
						}else{
							
							String errMsg = "";
							if(file_re_yn.equals("Y")){
								errMsg = sftp.lastErrorHtml();
								errMsg = errMsg.substring(errMsg.indexOf("StatusResponseFromServer"), errMsg.lastIndexOf("StatusResponseFromServer"));
							}else{
								errMsg = "File Not Found.";
							}
							
							//실패내용 등록
							map.put("FAIL_INFO", errMsg.trim());
							attachService.setfileTransFailInsert(map);
							
							map.put("RECEVIE_TRANS_STATUS", "01");
							
							//DB 업데이트
							result += attachService.setAttachFileTransStatusUpdate(map);
							
							paramMap.put("r_code", "-1");
							paramMap.put("r_msgcode", "ERROR.01");
						}
					}
				}
				
				//전송 완료 후 복호화 파일 및 디렉토리 삭제
				//디렉토리에 파일 삭제 (파일기본디렉토리+코드)
				FileHandler.multiFileDelete3(list, file_path+"/Temp/"+file_seq);
				
				//디렉토리 삭제
				FileHandler.dirDelete(file_path+"/Temp/"+file_seq);
				
				//압축해제 디렉토리 삭제
				FileHandler.dirAllDelete(file_path+"/Temp/Extract/"+file_seq, "Y");
			}
			
		}catch(Exception e){
			throw e;
		}finally{
			//try{ if(sftp.get_IsConnected() == true) this.sftpHandleClose(sftp, handle); } catch(Exception e){}
			try{ if(sftp.get_IsConnected() == true) this.sftpConnectionClose(sftp); } catch(Exception e){}
		}
		
		return paramMap;
	}
	
	/*
	 *  원격지에 파일 전송 - vidtem
	 */
	public void sFtpRemoteTrans(List<Map<String, String>> map_list) throws Exception{
		
		CkSFtp sftp = null;
		
		try{
			
			List<Map<String, String>> trans_list = map_list;
			Map<String, Object> map = null;
			List<Map<String, String>> err_list = null;
			Map<String, String> err_map = null;
						
			String ascii_file = CommonUtil.getMessage("FTP.ASCII.FILE");
			String[] arr_ascii_file = ascii_file.split(",");
			AttachService attachService = (AttachService)getSpringBean("attachService");
			
			if(trans_list != null && trans_list.size() > 0){
				
				map = new HashMap<String, Object>();
				err_list = new ArrayList<Map<String, String>>();
				
				String file_seq = "";
				String file_path = "";
				String v_recevie_cd = "";
				String v_file_dir = "";
				boolean success = false;
				boolean dir_chk = false;
				
				map.put("TRANS", "RECEVIE");
				
				for(Map<String, String> trans_map : trans_list){
					
					String recevie_cd = trans_map.get("RECEVIE_CD");
					
					map.put("host", trans_map.get("SER_IP"));
					map.put("user_id", trans_map.get("SER_ID"));
					map.put("user_pw", trans_map.get("SER_PW"));
					map.put("port", trans_map.get("SER_PORT"));
					
					if(!recevie_cd.equals(v_recevie_cd)){
						
						try{ 
							if(sftp.get_IsConnected() == true) 
								this.sftpConnectionClose(sftp); 
							} 
						catch(Exception e){}
						
						sftp = this.sftpConnecting(map);		// sFTP Connection
						success = sftp.get_IsConnected();
					}
					
					file_seq = trans_map.get("FILE_SEQ");
					file_path = trans_map.get("FILE_PATH");
					map.put("FILE_SEQ", trans_map.get("FILE_SEQ"));
					map.put("FILE_SORT", trans_map.get("FILE_SORT"));
					
					//전송 플래그를 '03' 전송중으로 업데이트 한다.
					map.put("RECEVIE_TRANS_STATUS", "03");
					attachService.setAttachFileTransStatusUpdate(map);
					
					if(success == true){	//연결이 되었을 경우
						
						//프로그래스바에 이벤트 투척
						MySftpProgress myProgress = new MySftpProgress();
						sftp.put_EventCallbackObject(myProgress);
						
						String remote_dir = trans_map.get("FILE_DIR");
						remote_dir = CommonUtil.getDirReplace(remote_dir);
						String remote_file = trans_map.get("FILE_DIR")+"/"+trans_map.get("FILE_NAME");
						remote_file = CommonUtil.getDirReplace(remote_file);
						String app_server_file = file_path+"/Temp/"+file_seq+"/"+recevie_cd+trans_map.get("FILE_DIR")+"/"+trans_map.get("FILE_NAME");
						app_server_file = CommonUtil.getDirReplace(app_server_file);
						String send_trans_status = trans_map.get("SEND_TRANS_STATUS");
						String recevie_trans_status = trans_map.get("RECEVIE_TRANS_STATUS");
						String ori_app_server_file = app_server_file;
																	
						File file_chk = new File(app_server_file);		//파일 존재여부 체크
						if(file_chk.isFile()){		//파일이 존재할 경우
							
							err_map = new HashMap<String, String>();
							
							if(!v_file_dir.equals(trans_map.get("FILE_DIR"))){
								//dir_chk = sftp.CreateDir(trans_map.get("FILE_DIR"));
								dir_chk = true;
							}
							
							if(dir_chk == true){		//디렉토리 이동
								
								//전송파일에 아스키 대상 파일이 있는지 체크
								int ext_cnt = 0;
								for(int ii=0;ii<arr_ascii_file.length;ii++){
									String ext = app_server_file.toLowerCase();
									ext = ext.lastIndexOf(".") > 0 ? ext.substring(ext.lastIndexOf(".")) : "";
									
									String v_arr = CommonUtil.isNull(arr_ascii_file[ii]);
									if(ext.equals(v_arr)){
										++ext_cnt;
									}
								}
								
								if(ext_cnt > 0){
									
									//파일에서 \r\n 을 제거하여  파일 생성
									boolean to_ascii = FileHandler.toAscii(app_server_file, app_server_file+"_bak");
									
									if(to_ascii == true){
										app_server_file = app_server_file+"_bak";
									}
															
								}
								
								boolean result = false;
								
								try{
									logger.info("원격디렉토리::::"+remote_dir);
									logger.info("전송파일::::"+app_server_file);
									logger.info("원격파일::::"+remote_file);

									String openPath = openDirectory(remote_dir, sftp);
									if(!"".equals(openPath)) {
										result = sftp.UploadFileByName(remote_file, app_server_file);
									}
									else {
										logger.debug("open dir 실패:"+remote_dir);
									}
								}
								catch(Exception e){
									
								}
								
								if(result == true){								//성공
									map.put("RECEVIE_TRANS_STATUS", "00");
								}
								else{											//실패
									logger.info("전송실패::::"+remote_file);
									String errMsg = "";
									
									try{
										errMsg = sftp.lastErrorHtml();
										errMsg = errMsg.substring(errMsg.indexOf("StatusResponseFromServer"), errMsg.lastIndexOf("StatusResponseFromServer"));
									}
									catch(Exception ex){
										errMsg = "File Trans Fail.";
									}
									
									//실패내용 등록
									map.put("FAIL_INFO", errMsg.trim());
									attachService.setfileTransFailInsert(map);
									
									err_map.put("FILE_SEQ", trans_map.get("FILE_SEQ"));
									err_map.put("FILE_SORT", trans_map.get("FILE_SORT"));
									err_map.put("FILE_DIR", trans_map.get("FILE_DIR"));
									err_map.put("app_server_file", app_server_file);
									err_map.put("remote_file", remote_file);
									err_list.add(err_map);
									
									map.put("RECEVIE_TRANS_STATUS", "01");
								}
								
								if(ext_cnt > 0){
									//복사 임시파일 삭제
									FileHandler.deleteFile(app_server_file);
								}
								
								//전송완료파일 삭제
								FileHandler.singleFileDelete2(ori_app_server_file);
								
							}
							else{						//디렉토리 이동이 실패했을 경우
							
								//실패내용 등록
								map.put("FAIL_INFO", "Directory Change Fail.\nDirectory Not Found or Permission Denied");
								attachService.setfileTransFailInsert(map);
								
								err_map.put("FILE_SEQ", trans_map.get("FILE_SEQ"));
								err_map.put("FILE_SORT", trans_map.get("FILE_SORT"));
								err_map.put("FILE_DIR", trans_map.get("FILE_DIR"));
								err_map.put("app_server_file", app_server_file);
								err_map.put("remote_file", remote_file);
								err_list.add(err_map);
								
								//전송 플래그를 '01' 실패로 업데이트 한다.
								map.put("RECEVIE_TRANS_STATUS", "01");													
								
							}
							
							v_file_dir = trans_map.get("FILE_DIR");
							
						}
						else{	//파일이 존재하지 않을 경우
							
							//실패내용 등록
							map.put("FAIL_INFO", "File Not Found.");
							attachService.setfileTransFailInsert(map);
							
							//전송 플래그를 '01' 실패로 업데이트 한다.
							map.put("RECEVIE_TRANS_STATUS", "01");
							
						}
						
					}else{	//연결이 안되었을 경우
						
						//실패내용 등록
						map.put("FAIL_INFO", "Connection Fail.");
						attachService.setfileTransFailInsert(map);
						
						//전송 플래그를 '01' 실패로 업데이트 한다.
						map.put("RECEVIE_TRANS_STATUS", "01");
						
					}
					
					v_recevie_cd = recevie_cd;
					
					//전송 플래그 업데이트
					attachService.setAttachFileTransStatusUpdate(map);
															
				}
					
				//디렉토리 삭제
				FileHandler.dirDelete(file_path+"/Temp/"+file_seq);
				
				//압축해제 디렉토리 삭제
				FileHandler.dirAllDelete(file_path+"/Temp/Extract/"+file_seq, "Y");				
								
			}
			
		}catch(Exception e){
			e.getMessage();
		}finally{
			try{ if(sftp.get_IsConnected() == true) this.sftpConnectionClose(sftp); } catch(Exception e){}
		}
	}
	
	public boolean getSftpRemoteUpload(Map<String, Object> map){
		
		boolean flag = false;
		CkSFtp sftp = new CkSFtp();
		//Any string automatically begins a fully-functional 30-day trial.
	    boolean success = sftp.UnlockComponent("Anything for 30-day trial");
	    String handle = "";
		
		try{
			
			String host = map.get("host") == null ? "" : map.get("host").toString();
			String user_id = map.get("user_id") == null ? "" : map.get("user_id").toString();
			String user_pw = map.get("user_pw") == null ? "" : map.get("user_pw").toString();
			String remote_loc = map.get("remote_loc") == null ? "" : map.get("remote_loc").toString();
			String current_loc = map.get("current_loc") == null ? "" : map.get("current_loc").toString();
			int port = 22;
			String localPath = "";
			    
			//프로그래스바에 이벤트 투척
		    CkSFtpProgress myProgress = new MySftpProgress();
			sftp.put_EventCallbackObject(myProgress);
		    
		    //Set some timeouts, in milliseconds:
		    sftp.put_ConnectTimeoutMs(15000);
		    sftp.put_IdleTimeoutMs(15000);
		    sftp.put_FilenameCharset("ansi");
			
		    
		    success = sftp.Connect(host, port);
		    if (success != true) {
		    	logger.info(sftp.lastErrorText());
		    }
		    
		    success = sftp.AuthenticatePw(user_id, user_pw);
		    if (success != true) {
		    	logger.info(sftp.lastErrorText());
		    }
		    
		    success = sftp.InitializeSftp();
		    if (success != true) {
		    	logger.info(sftp.lastErrorText());
		    }
		    
		    logger.info("SftpUtil | remote_loc:"+remote_loc);
		    handle = sftp.openDir(remote_loc);
		    sftp.CreateDir("c");
		    handle = sftp.openDir("/c");
		    if (handle == null ) {
		    	logger.info(sftp.lastErrorText());
		    }
		    
		    success = sftp.UploadFile(handle, localPath+"c");
	
		    if (success != true) {
		    	logger.info(sftp.lastErrorText());
		    }
		    
		    success = sftp.SyncTreeUpload(localPath+"c", "/c", 0, true);
		    if (success != true) {
		    	logger.info(sftp.lastErrorText());
		    }
		    
		}catch(Exception e){
			e.getMessage();
		}finally{
			success = sftp.CloseHandle(handle);
		    if (success != true) {
		    	logger.info(sftp.lastErrorText());
		    }
		}
		
		return flag;
	}
	
	
	/*
	 * 원격지 파일 가져오기 (파일 복사시 사용)
	 */
	public Map<String, String> getSftpRemoteFileDown(Map<String, Object> map, CkSFtp sftp, List<Map<String, String>> map_list){
		
		String handle = "";
		Map<String, String> paramMap = new HashMap<String, String>();
		
		try{
			
			String trans_gb = CommonUtil.isNull(map.get("trans_gb"));
			//String filePath = Config.getString("file.upload.dir");
//			String filePath = CommonUtil.getMessage("file.upload.dir");
			String filePath 	= "";
			if(trans_gb.equals("01")) {
				filePath 		= CommonUtil.getMessage("file.transfile.dir");
			}else if(trans_gb.equals("03")){
				filePath 		= CommonUtil.getMessage("file.download.dir");
			}else {
				filePath 		= CommonUtil.getMessage("file.upload.dir");
			}
			
			boolean success = sftp.get_IsConnected();
			
			if(success == true){
				
				//프로그래스바에 이벤트 투척
				MySftpProgress myProgress = new MySftpProgress();
				sftp.put_EventCallbackObject(myProgress);
				
				//DB에 등록
				AttachService attachService = (AttachService)getSpringBean("attachService");
				
				for(int i=0;i<map_list.size();i++){
					
					String file_seq = map_list.get(i).get("FILE_SEQ");
					String file_sort = map_list.get(i).get("FILE_SORT");
					String file_nm = map_list.get(i).get("FILE_NM");
					String file_dir = map_list.get(i).get("FILE_DIR");
					String send_dir = map_list.get(i).get("SEND_DIR");
					
					String local_path = filePath+"/"+file_seq+"/"+file_dir;
					local_path = local_path.replace("//", "/");
					
					logger.info("loca_path=========>"+local_path);
					File file = new File(local_path);
					if(!file.exists()){
						file.mkdirs();
					}
					logger.info("remote_dir======>"+send_dir+"/"+file_nm);
					
					String full_local_path = local_path+"/"+file_nm;
					full_local_path = full_local_path.replace("//", "/");
					logger.info("localfile=======>"+full_local_path);
					
					success = sftp.DownloadFileByName(send_dir+"/"+file_nm, full_local_path);
					logger.info("success==========>"+success);
					
					if(success == true){
						map.put("SEND_TRANS_STATUS", "00");			//전송지: 전송완료
						map.put("FILE_SEQ", file_seq);
						map.put("FILE_SORT", file_sort);
						map.put("FILE_NM", file_nm);
						map.put("FILE_DIR", file_dir);
						map.put("SEND_DIR", send_dir);
						
						File file2 = new File(full_local_path);
						map.put("FILE_SIZE", file2.length());
						
						attachService.setFileTransInfoUpdate(map);
						
						logger.info("=================================");
						map.put("FILE_TRANS_FINISH", "00");		//등록중으로 처리
						attachService.setFileTransUpdate(map);
						
						if(trans_gb.equals("02") || trans_gb.equals("03")){
							map.put("TRANS", "RECEVIE");
							map.put("RECEVIE_TRANS_STATUS", "00");		//목적지 전송 완료
							
							attachService.setAttachFileTransStatusUpdate(map);
						}
						
						logger.info("=================================");
					}else{
						File file2 = new File(full_local_path);
			        	if(file2.exists()){
			        		file2.delete();
			        	}
			        	logger.info("FtpUtil | getFtpRemoteFileDown | down(file) :"+sftp.lastErrorText());
					}
				}
				
				paramMap.put("r_code", "1");
				paramMap.put("r_msgcode", "DEBUG.01");
			}else{
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
			
		}catch(Exception e){
			e.getMessage();
		}finally{
			try{ if(sftp.get_IsConnected() == true) this.sftpHandleClose(sftp, handle); } catch(Exception e){}
		}
		
		return paramMap;
	}
	
	//예약사항 원격지에 전송
	public void setReserveSftpRemoteUpload(Map<String, Object> map, CkSFtp sftp, List<AttachBean> send_list) throws Exception{
		
		String handle = "";
		Map<String, String> paramMap = new HashMap<String, String>();
		List<Map<String, String>> err_list = new ArrayList<Map<String,String>>();
		Map<String, String> err_map = null;
		
		try{
			
			//String file_path = Config.getString("file.upload.dir");
			String file_path = CommonUtil.getMessage("file.upload.dir");
			boolean success = sftp.get_IsConnected();
			
			if(success == true){
				
				//프로그래스바에 이벤트 투척
				MySftpProgress myProgress = new MySftpProgress();
				sftp.put_EventCallbackObject(myProgress);
				
				AttachService attachService = (AttachService)getSpringBean("attachService");
				
				if(send_list.size() > 0){
					
					map.put("TRANS", "RECEVIE");
					
					//예약플래그 업데이트 : 진행중 처리
					map.put("SCHD_PROC_STATUS", "03");
					attachService.setFileTransSchdStatusUpdate(map);
					
					int cnt = 0;
					
					for(int k=0;k<send_list.size();k++){
						AttachBean bean = send_list.get(k);
						
						String remote_file = bean.getFile_dir()+"/"+bean.getFile_nm();
						String app_server_file = file_path+"/Temp/"+bean.getFile_seq()+bean.getFile_dir()+"/"+bean.getFile_nm();
						String file_yn = "";
						
						map.put("FILE_SEQ", bean.getFile_seq());
						map.put("FILE_SORT", bean.getFile_sort());
						logger.info("remote_file========>"+remote_file);
						logger.info("app_file==========>"+app_server_file);
						
						//업로드시 플래그를 '01' 전송 실패로 업데이트 한다.
						map.put("RECEVIE_TRANS_STATUS", "03");
						int upd = attachService.setAttachFileTransStatusUpdate(map);
						
						File file_chk = new File(app_server_file);		//파일 존재여부 체크
						if(file_chk.isFile()){
							
							file_yn = "Y";
							//디렉토리 생성
							sftp.CreateDir(bean.getFile_dir());
							
							success = sftp.UploadFileByName(remote_file, app_server_file);
						}else{
							file_yn = "N";
							success = false;
						}
						
						if(success == true){
							map.put("RECEVIE_TRANS_STATUS", "00");
							
							//DB 업데이트
							attachService.setAttachFileTransStatusUpdate(map);
							
							++cnt;
						}else{
							
							String errMsg = "";
							if(file_yn.equals("Y")){
								errMsg = sftp.lastErrorHtml();
								errMsg = errMsg.substring(errMsg.indexOf("StatusResponseFromServer"), errMsg.lastIndexOf("StatusResponseFromServer"));
							}else{
								errMsg = "File Not Found.";
							}
							
							//실패내용 등록
							map.put("FAIL_INFO", errMsg.trim());
							attachService.setfileTransFailInsert(map);
							
							map.put("RECEVIE_TRANS_STATUS", "01");
							//DB 업데이트
							attachService.setAttachFileTransStatusUpdate(map);
							
							//오류내용 저장
							err_map = new HashMap<String, String>();
							err_map.put("FILE_SEQ", bean.getFile_seq());
							err_map.put("FILE_SORT", bean.getFile_sort());
							err_map.put("FILE_DIR", bean.getFile_dir());
							err_map.put("app_server_file", app_server_file);
							err_map.put("remote_file", remote_file);
							
							err_list.add(err_map);
						}
						
					}
					
					//전송오류건 재전송
					if(err_list.size() > 0 && err_list != null){
						for(int j=0;j<err_list.size();j++){
							map.put("FILE_SEQ", err_list.get(j).get("FILE_SEQ"));
							map.put("FILE_SORT", err_list.get(j).get("FILE_SORT"));
							String file_re_yn = "";
							
							File file_rechk = new File(err_list.get(j).get("app_server_file"));		//파일 존재여부 체크
							
							if(file_rechk.isFile()){
								
								file_re_yn = "Y";
								//디렉토리 생성
								sftp.CreateDir(err_list.get(j).get("FILE_DIR"));
								
								success = sftp.UploadFileByName(err_list.get(j).get("remote_file"), err_list.get(j).get("app_server_file"));
							}else{
								file_re_yn = "N";
								success = false;
							}
							
							if(success == true){
								map.put("RECEVIE_TRANS_STATUS", "00");
								
								//DB 업데이트
								attachService.setAttachFileTransStatusUpdate(map);
								
							}else{
								
								String errMsg = "";
								if(file_re_yn.equals("Y")){
									errMsg = sftp.lastErrorHtml();
									errMsg = errMsg.substring(errMsg.indexOf("StatusResponseFromServer"), errMsg.lastIndexOf("StatusResponseFromServer"));
								}else{
									errMsg = "File Not Found.";
								}
								
								//실패내용 등록
								map.put("FAIL_INFO", errMsg.trim());
								attachService.setfileTransFailInsert(map);
								
								map.put("RECEVIE_TRANS_STATUS", "01");
								//DB 업데이트
								attachService.setAttachFileTransStatusUpdate(map);
								
							}
						}
					}
					
					if(cnt > 0){
						//예약플래그 업데이트
						map.put("SCHD_PROC_STATUS", "00");
						
					}else{
						map.put("SCHD_PROC_STATUS", "01");
					}
					attachService.setFileTransSchdStatusUpdate(map);
				}
				
			}
			
		}catch(Exception e){
			logger.info("sFtp Exception=====================>");
		}finally{
			try{ if(sftp.get_IsConnected() == true) this.sftpConnectionClose(sftp); } catch(Exception e){}
		}

	}
	
	//관리자 실패내역 재전송
	public Map<String, String> setReTransSttpRemoteUpload(Map<String, Object> map,String file_seq, String file_sort, String file_nm, String file_dir, String recevie_cd, CkSFtp sftp) throws Exception{
		
		Map<String, String> paramMap = new HashMap<String, String>();
		
		try{
			
			//String file_path = Config.getString("file.upload.dir");
			String file_path = CommonUtil.getMessage("file.upload.dir");
			boolean success = sftp.get_IsConnected();
			String file_yn = "";
			
			if(success == true){
				
				//프로그래스바에 이벤트 투척
				MySftpProgress myProgress = new MySftpProgress();
				sftp.put_EventCallbackObject(myProgress);
				
				AttachService attachService = (AttachService)getSpringBean("attachService");
				
				map.put("TRANS", "RECEVIE");
				map.put("FILE_SEQ", file_seq);
				map.put("FILE_SORT", file_sort);
				
				//업로드시 플래그를 '03' 전송중으로 업데이트 한다.
				map.put("RECEVIE_TRANS_STATUS", "03");
				int upd = attachService.setAttachFileTransStatusUpdate(map);
			
				String remote_file = file_dir+"/"+file_nm;
				String app_server_file = CommonUtil.getDirReplace(file_path+"/Temp/"+file_seq+"/"+recevie_cd+file_dir+"/"+file_nm);
				
				File file_chk = new File(app_server_file);		//파일 존재여부 체크
				if(file_chk.isFile()){
					
					file_yn = "Y";
					//디렉토리 생성
					//sftp.CreateDir(file_dir);
					
					success = sftp.UploadFileByName(remote_file, app_server_file);
				}else{
					file_yn = "N";
					success = false;
				}
				
				if(success == true){
					map.put("RECEVIE_TRANS_STATUS", "00");
					
					//DB 업데이트
					attachService.setAttachFileTransStatusUpdate(map);
					
					paramMap.put("r_code", "1");
					paramMap.put("r_msgcode", "DEBUG.01");
				}else{
					
					String errMsg = "";
					if(file_yn.equals("Y")){
						errMsg = sftp.lastErrorHtml();
						errMsg = errMsg.substring(errMsg.indexOf("StatusResponseFromServer"), errMsg.lastIndexOf("StatusResponseFromServer"));
					}else{
						errMsg = "File Not Found.";
					}
					
					//실패내용 등록
					map.put("FAIL_INFO", errMsg.trim());
					attachService.setfileTransFailInsert(map);
					
					map.put("RECEVIE_TRANS_STATUS", "01");
					//DB 업데이트
					attachService.setAttachFileTransStatusUpdate(map);
					
					paramMap.put("r_code", "-1");
					paramMap.put("r_msgcode", "ERROR.01");
				}
			}
		}catch(Exception e){
			paramMap.put("r_code", "-1");
			paramMap.put("r_msgcode", "ERROR.01");
		}finally{
			try{ if(sftp.get_IsConnected() == true) this.sftpConnectionClose(sftp); } catch(Exception e){}
		}
		
		return paramMap;
	}
	
	public String getSftpConnectionFailReason(String cd){
		
		String failMsg = "";
		logger.info("Faile Reson Code:"+cd);
		try{
			
			cd = cd == null ? "" : cd;
			
			// get_InitializeFailCode()
			if(cd.equals("1")){
				failMsg = "SSH_OPEN_ADMINISTRATIVELY_PROHIBITED";
			}else if(cd.equals("2")){
				failMsg = "SSH_OPEN_CONNECT_FAILED ";
			}else if(cd.equals("3")){
				failMsg = "SSH_OPEN_UNKNOWN_CHANNEL_TYPE";
			}else if(cd.equals("4")){
				failMsg = "SSH_OPEN_RESOURCE_SHORTAGE";	
			}else{
				failMsg = "Connection Fail.";
			}
			
			
			/* get_DisconnectCode()
			if(cd.equals("1")){
				failMsg = "SSH_DISCONNECT_HOST_NOT_ALLOWED_TO_CONNECT";
			}else if(cd.equals("2")){
				failMsg = "SSH_DISCONNECT_PROTOCOL_ERROR";
			}else if(cd.equals("3")){
				failMsg = "SSH_DISCONNECT_KEY_EXCHANGE_FAILED";
			}else if(cd.equals("4")){
				failMsg = "SSH_DISCONNECT_RESERVED";	
			}else if(cd.equals("5")){
				failMsg = "SSH_DISCONNECT_MAC_ERROR";
			}else if(cd.equals("6")){
				failMsg = "SSH_DISCONNECT_COMPRESSION_ERROR";
			}else if(cd.equals("7")){
				failMsg = "SSH_DISCONNECT_SERVICE_NOT_AVAILABLE";
			}else if(cd.equals("8")){
				failMsg = "SSH_DISCONNECT_PROTOCOL_VERSION_NOT_SUPPORTED";
			}else if(cd.equals("9")){
				failMsg = "SSH_DISCONNECT_HOST_KEY_NOT_VERIFIABLE";
			}else if(cd.equals("10")){
				failMsg = "SSH_DISCONNECT_CONNECTION_LOST";
			}else if(cd.equals("11")){
				failMsg = "SSH_DISCONNECT_BY_APPLICATION";
			}else if(cd.equals("12")){
				failMsg = "SSH_DISCONNECT_TOO_MANY_CONNECTIONS";
			}else if(cd.equals("13")){
				failMsg = "SSH_DISCONNECT_AUTH_CANCELLED_BY_USER";
			}else if(cd.equals("14")){
				failMsg = "SSH_DISCONNECT_NO_MORE_AUTH_METHODS_AVAILABLE";
			}else if(cd.equals("15")){
				failMsg = "SSH_DISCONNECT_ILLEGAL_USER_NAME";
			}else{
				failMsg = "Connection Fail.";
			}*/
			
		}catch(Exception e){
			
		}
		
		return failMsg;
	}
	
	public String openDirectory(String toOpen, CkSFtp sftp){
		String pathOpen = "";
		
	    String result = sftp.openDir(toOpen);
	    System.out.println("result:"+result);
	    if(result != null) {
	    	CkSFtpDir dirListing = sftp.ReadDir(result); //재귀함수용
	    	pathOpen = dirListing.originalPath();
	    	System.out.println("path:"+pathOpen);
	    }
	    else {
	    	boolean success = sftp.CreateDir(toOpen);
	    	if(success == true) {
	    		result = sftp.openDir(toOpen);
	    		CkSFtpDir dirListing = sftp.ReadDir(result);
	    		pathOpen = dirListing.originalPath();
	    		System.out.println("create path:"+pathOpen);
	    	}
	    }
	    
		return pathOpen;
	}
	
	public static void main(String[] args) throws IOException {
		
		System.out.println("saaaaaaaa");
		//String sftp_lib = "D:/fileworks/BASIC/workspace/FILEWORKS_SIC/web/WEB-INF/lib/chilkat.dll";
		String sftp_lib = "D:/project/EZRA_BNK/workspace/EZRA_BNK/web/WEB-INF/lib/chilkat.dll";
		System.load(sftp_lib);
		
		CkSFtp sftp = new CkSFtp();
	    boolean success = false;

		try{
			
			String host = "192.168.10.91";
			String user_id = "root";
			String user_pw = "rkdus#10"; 
			int port = 22;
			String sftp_key = "QGHAYNSSH_29o9Da2T6RxE";
			
			String connectInfo = String.format("[%s][%s][%s][%d]", host,user_id,user_pw,port);
			System.out.println("connect to : "+connectInfo);
			
			if(sftp.get_IsConnected() != true){
				success = sftp.UnlockComponent(sftp_key);
				if(success != true) {
					System.out.println("fail key:"+sftp_key);
				}
				
			    //Set some timeouts, in milliseconds:
			    sftp.put_ConnectTimeoutMs(15000);
			    sftp.put_IdleTimeoutMs(15000);
			    sftp.put_FilenameCharset("ansi");
				
			    success = sftp.Connect(host, port);
			    if (success != true) {
			    	System.out.println("Connection Fail info:"+sftp.lastErrorText());
			    }
			    
			    success = sftp.AuthenticatePw(user_id, user_pw);
			    if (success != true) {
			    	System.out.println(sftp.lastErrorText());
			    }
			    
			    success = sftp.InitializeSftp();
			    if (success != true) {
			    	System.out.println(sftp.lastErrorText());
			    }
			    
			    String result = sftp.openDir("demo");
			    System.out.println("result:"+result);
			    if(result != null) {
			    	CkSFtpDir dirListing = sftp.ReadDir(result); //재귀함수용
			    	System.out.println("dirListing:"+dirListing);
			    	String path = dirListing.originalPath();
			    	System.out.println("path:"+path);
			    }
			    else {
			    	success = sftp.CreateDir("demo");
			    	if(success == true) {
			    		result = sftp.openDir("demo");
			    		CkSFtpDir dirListing = sftp.ReadDir(result);
			    		System.out.println("dirListing:"+dirListing);
			    		String path = dirListing.originalPath();
			    		System.out.println("path:"+path);
			    	}
			    }
			    
			    
//  			This example turns on recursion to synchronize the entire tree.
//  			Recursion can be turned off to synchronize the files of a single directory.
//			    int mode = 5;
//			    boolean recursive = true;
//			    success = sftp.SyncTreeUpload(localDir,remoteDir,mode,recursive);
//			    mode = 0;
//			    recursive = false;
//			    success = sftp.SyncTreeDownload(remoteDir,localDir,mode,recursive);
			    
			    if(sftp.get_IsConnected()){
					sftp.Disconnect();
				}
			}
		}catch(Exception e){
			System.out.println("Connection Fail info:"+sftp.lastErrorText());
		}
		
	}

}
