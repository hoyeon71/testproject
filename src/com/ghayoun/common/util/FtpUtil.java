package com.ghayoun.common.util;

import java.io.File;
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
import com.chilkatsoft.CkFtp2;
import com.ghayoun.common.config.Config;
import com.ghayoun.works.domain.AttachBean;
import com.ghayoun.works.service.AttachService;

public class FtpUtil {

	Logger logger = LoggerFactory.getLogger(this.getClass());
	
	static{
		try{
			String ftp_lib = Config.getString("ftp.lib");
			System.load(ftp_lib);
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
	 *  Ftp Connection 
	 */
	public CkFtp2 ftpConnecting(Map<String, Object> map){
		
		CkFtp2 ftp = new CkFtp2();
		boolean success = false;
		
		try{
			
			String host = AesCrypto.decrypt(CommonUtil.isNull(map.get("host")));
			String user_id = AesCrypto.decrypt(CommonUtil.isNull(map.get("user_id")));
			String user_pw = AesCrypto.decrypt(CommonUtil.isNull(map.get("user_pw"))); 
			int port = map.get("port") == null ? 0 : Integer.parseInt(map.get("port").toString());
			String ftp_key = Config.getString("ftp.key");
			
			if(ftp.get_IsConnected() != true){
				success = ftp.UnlockComponent(ftp_key);
				if(success != true){
					logger.info("Licence Expired:"+ftp.lastErrorText());
				}
				
				ftp.put_ConnectTimeout(15000);
				ftp.put_IdleTimeoutMs(15000);
				ftp.put_CommandCharset("ansi");
				ftp.put_Passive(false);
				ftp.put_AutoXcrc(false);
				ftp.put_AuthSsl(false);
				ftp.put_AutoFeat(false);
				ftp.put_AuthTls(false);
				
				ftp.put_Hostname(host);
				ftp.put_Username(user_id);
				ftp.put_Password(user_pw);
				ftp.put_Port(port);
				
				success = ftp.Connect();
				
				//ftp.SetTypeAscii();
				//ftp.SetModeZ();
				
				if(success != true){
					logger.info("Ftp Connection Fail : "+getFtpConnectionFailReason(String.valueOf(ftp.get_ConnectFailReason())));
				}
			}
			
		}catch(Exception e){
			logger.info("Ftp Connection Fail : "+getFtpConnectionFailReason(String.valueOf(ftp.get_ConnectFailReason())));
		}
		
		return ftp;
	}
	
	/*
	 *  Ftp Connection Close
	 */
	public void ftpConnectionClose(CkFtp2 ftp){
		
		try{
			
			if(ftp.get_IsConnected()){
				ftp.Disconnect();
			}
		}catch(Exception e){
			logger.info("Ftp Connection Close Fail");
		}
	}
	
	/*
	 *  원격서버 내역 가져오기(파일 or 디렉토리)
	 */
	public List<AttachBean> getFtpRemoteList(Map<String, Object> map){
		
		List<AttachBean> list = new ArrayList<AttachBean>();
		Map<String, String> data = null;
		CkFtp2 ftp = null;
		boolean handle = false;
		AttachBean bean = null;
		
		try{
			
			String location = CommonUtil.isNull(map.get("location"));
			String current_loc = location.replace("..", "");
			String ser_dir = CommonUtil.isNull(map.get("ser_dir"));
			ser_dir = ser_dir.equals("") ? "/" : ser_dir; 
		    
			ftp = this.ftpConnecting(map);
			boolean success = ftp.get_IsConnected();
			
			if(success == true){
				handle = ftp.ChangeRemoteDir(ser_dir+current_loc);
				
				if(handle == true){
					
					data = new HashMap<String, String>();
					data.put("current_loc", ftp.getCurrentRemoteDir());
					logger.info("current_loc=========>"+ftp.getCurrentRemoteDir());
					//상위로이동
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
		            
					int n = ftp.GetDirCount();
					
					if(n>0){
						for(int i=0;i<=n-1;i++){
							
							bean = new AttachBean();
							bean.setFile_name(ftp.getFilename(i));
							//bean.setFile_size(CommonUtil.toNumFormat(ftp.GetSize(i)));
							bean.setFile_last_access(CommonUtil.getDateFormat2(ftp.lastModifiedTimeStr(i)));
							bean.setFile_permission(ftp.getPermissions(i));
							bean.setFile_owner(ftp.owner(i));
							bean.setFile_group(ftp.group(i));
							bean.setDir_yn(String.valueOf(ftp.GetIsDirectory(i)));
							bean.setHashcode(String.valueOf(ftp.hashCode()));
							 
							if(String.valueOf(ftp.GetIsDirectory(i)).equals("true")){
								bean.setSort__no("1");
								bean.setFile_type("directory");
								bean.setFile_size("0");
							}else{
								bean.setSort__no("2");
								bean.setFile_type("regular");
								bean.setFile_size(CommonUtil.toNumFormat(ftp.GetSize64(i)));
							}
							 
							list.add(bean);
							
						}
					}
					logger.info("ftp size:"+list.size());
					//디렉토리 및 파일 정렬
					MapComparator mc = new MapComparator("dir_yn");
				    Collections.sort(list, mc);
				}
			}
			
		}catch(Exception e){
			e.getMessage();
		}finally{
			//try{ if(ftp.get_IsConnected() == true) ftpConnectionClose(ftp);}catch(Exception e){}
		}
		
		return list;
	}
	
	/*
	 * Ftp 모듈 : App서버가 기준
	 * - 원격데이터를 App서버로 가져올때
	 * - 파일정보등록
	 *   .파일전송의 경우 현재의 메소드에서 처리
	 *   .디렉토리 전송의 경우 Progress에서 처리
	 */
	public Map<String, String> setFtpRecallRemoteDown(Map<String, Object> map, CkFtp2 ftp){
		
		Map<String, String> paramMap = new HashMap<String, String>();
		boolean result1 = false;
		
		try{
			
			//String file_dir = CommonUtil.isNull(map.get("FILE_DIR"));
			String remote_dir = CommonUtil.isNull(map.get("REMOTE_DIR"));
			String dir_yn = CommonUtil.isNull(map.get("DIR_YN"));
			String file_seq = CommonUtil.isNull(map.get("FILE_SEQ"));
			String file_path = CommonUtil.isNull(map.get("FILE_PATH"));
			String file_name = CommonUtil.isNull(map.get("FILE_NAME"));
			String file_size = CommonUtil.isNull(map.get("FILE_SIZE"));
			String hashcode = CommonUtil.isNull(map.get("FILE_HASH_CODE"));
			String proc = CommonUtil.isNull(map.get("PROC"));
			String trans_gb = CommonUtil.isNull(map.get("TRANS_GB"));
			String send_dir = CommonUtil.isNull(map.get("SEND_DIR"));
			String recevie_dir = CommonUtil.isNull(map.get("RECEVIE_DIR"));
			String recevie_cd = CommonUtil.isNull(map.get("RECEVIE_CD"));
			
			String localPath = file_path+"/"+file_seq+"/"+recevie_cd;
			String localDownPath = "";
			
			//ftp = this.ftpConnecting(map);
			boolean success = ftp.get_IsConnected();
			List<Map<String, String>> map_list = new ArrayList<Map<String,String>>();
			Map<String, String> data = null;
			
			if(success == true){
				
				//ftp.SetTypeAscii();
				
				//프로그래스바에 이벤트 투척
				MyFtpProgress myProgress = new MyFtpProgress();
				ftp.put_EventCallbackObject(myProgress);
				
				String[] arr_file_name = file_name.split("[|]");
				String[] arr_dir_yn = dir_yn.split("[|]");
				String[] arr_file_size = file_size.split("[|]");
				//String[] arr_hashcode = hashcode.split("[|]");
				
				//DB에 등록
				AttachService attachService = (AttachService)getSpringBean("attachService");
				if(proc.equals("")){
					result1 = attachService.setFileUpload(map);
				}else if(proc.equals("upd")){
					result1 = true;
				}
				
				logger.info("result1================>"+result1);
				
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
						
						logger.info("v_dir_yn==============>"+v_dir_yn);
						
						if(v_dir_yn.equals("true")){		//디렉토리일 경우
							
							/*final String remote_dir1 = remote_dir+"/"+v_file_name;
						    final String file_dir1 = recevie_dir+"/"+v_file_name;
						    
						    //원격디렉토리 지정 (해당 계정명이 기본 디렉토리)
						    boolean success2 = ftp.ChangeRemoteDir(remote_dir1);
						    if(success2 != true){
						    	logger.info("#FtpUtil | setFtpRecallRemoteDown Dir| success2 :"+ftp.lastErrorText());
						    }
						    
						    //로컬디렉토리 지정
						    localDownPath = localPath+recevie_dir+"/"+v_file_name;
						    
						    success2 = ftp.DownloadTree(localDownPath);*/
						    
						}else{								//파일일경우
							//ftp.SetTypeBinary();
							
							// 파일 다운로드
					    	map.put("FILE_NM", v_file_name);
					    	map.put("FILE_SIZE", v_file_size);
					    	map.put("FILE_HASH_CODE", v_hashcode);
					    	
					        String remoteFile = remote_dir+"/"+v_file_name;
					        remoteFile = CommonUtil.getDirReplace(remoteFile);
					        
					        localDownPath = localPath+"/"+recevie_dir;
					        localDownPath = CommonUtil.getDirReplace(localDownPath);
					        
					        File file = new File(localDownPath);
					        if(!file.exists()){
					        	file.mkdirs();
					        }
					        
					        logger.info("remote_dir==========>"+remote_dir);
					        //원격디렉토리 지정 (해당 계정명이 기본 디렉토리)
						    boolean success2 = ftp.ChangeRemoteDir(remote_dir);
						    if(success2 != true){
						    	logger.info("#FtpUtil | setFtpRecallRemoteDown File| success2 :"+ftp.lastErrorText());
						    }
						    
					        //파일 다운로드
					        String localFile = localDownPath+"/"+v_file_name;
					        logger.info("localFile==============>"+localFile);
					        success2 = ftp.GetFile(remoteFile, CommonUtil.getDirReplace(localFile));
					        if(success2 != true){
					        	logger.info("#FtpUtil | setFtpRecallRemoteDown File| success2 :"+ftp.lastErrorText());
					        }
					        
						}
					}
					logger.info("localDownPath============>"+localDownPath);
					//파일정보를 읽어 온다
					List<Map<String, String>> file_list = new ArrayList<Map<String,String>>();
					file_list = FileHandler.getFileList(localDownPath, file_list);
					logger.info("file_list size=========>"+file_list.size());
					for(int i=0;i<file_list.size();i++){
						String list_file_name = file_list.get(i).get("FILE_NAME");
						String local_file_size = file_list.get(i).get("FILE_SIZE");
						String local_file_name = list_file_name.substring(list_file_name.lastIndexOf("/")+1, list_file_name.length());
						String local_file_dir = list_file_name.substring(list_file_name.indexOf(file_seq)+12, list_file_name.lastIndexOf("/"));
						String local_send_dir = "";
						
						if(!local_file_dir.equals("/") || !local_file_dir.equals("")){
							//local_send_dir = local_file_dir;
						}
						
						map.put("FILE_NM", local_file_name);
						map.put("FILE_SIZE", local_file_size);
						map.put("FILE_DIR", CommonUtil.getDirReplace(CommonUtil.isNull(local_file_dir, "/")));
						map.put("FILE_HASH_CODE", "");
						map.put("SEND_DIR", CommonUtil.getDirReplace(CommonUtil.isNull(send_dir+local_send_dir, "/")));
						map.put("SEND_TRANS_STATUS", "00");
						map.put("RECEVIE_DIR", recevie_dir);
						
						//DB에 등록
						boolean result2 = attachService.setFileInfoUpload(map);
					}
					
				}
				
				paramMap.put("FILE_SEQ", file_seq);
				paramMap.put("r_code", "1");
				paramMap.put("r_msgcode", "DEBUG.01");
				
			}else{
				paramMap.put("FILE_SEQ", file_seq);
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
			
		}catch(Exception e){
			e.getMessage();
		}finally{
			try{ if(ftp.get_IsConnected() == true){ftpConnectionClose(ftp);}  } catch(Exception e){}
		}
		
		return paramMap;
	}
	
	/*
	 * 다운로드 재퀴함수
	 */
	public List<Map<String, String>> getFtpRecallRemoteDownList(List<Map<String, String>> map_list, Map<String, String> data, CkFtp2 ftp, String remote_dir, String file_dir){
		
		try{
			boolean handle = false;
			
			String remote_dir2 = remote_dir+"/"+ftp.filename(0);
			String file_dir2 = file_dir+"/"+ftp.filename(0);
			handle = ftp.ChangeRemoteDir(remote_dir2);
			if(handle != false){
				logger.info("FtpUtil | getFtpRecallRemoteDownList | handle :"+ftp.lastErrorText());
			}
			int n2 = ftp.GetDirCount();
			
			if(n2>0){
				for(int i=0;i<=n2-1;i++){
					
					if(String.valueOf(ftp.GetIsDirectory(i)).equals("true")){						//디렉토리
						getFtpRecallRemoteDownList(map_list, data, ftp, remote_dir2, file_dir2);
					}else{																			//파일
						data = new HashMap<String, String>();
						data.put("remote_dir", remote_dir2);
		    			data.put("file_dir", file_dir2);
		    			data.put("file_name", ftp.filename(i));
		    			data.put("file_size", String.valueOf(ftp.GetSize(i)));
		    			data.put("hashcode", String.valueOf(ftp.hashCode()));
		    			map_list.add(data);
					}
				}
			}
			
		}catch(Exception e){
			e.getMessage();
		}
		
		return map_list;
	}
	
	/*
	 *  원격지에 파일 전송
	 */
	public Map<String, String> setFtpRemoteUpload(Map<String, Object> map, CkFtp2 ftp) throws Exception{
		
		Map<String, String> paramMap = new HashMap<String, String>();
		List<AttachBean> list = null;
		List<Map<String, String>> err_list = new ArrayList<Map<String,String>>();
		Map<String, String> err_map = null;
		int result = 0;
		
		try{
			
			map.put("TRANS", "RECEVIE");
			
			String ascii_file = CommonUtil.getMessage("FTP.ASCII.FILE");
			String[] arr_ascii_file = ascii_file.split(",");
			String file_path = CommonUtil.isNull(map.get("FILE_PATH"));
			String file_seq = CommonUtil.isNull(map.get("FILE_SEQ"));
			boolean success = ftp.get_IsConnected();
			
			if(success != true){
				ftp.Connect();
			}else{
				
				//ftp.SetTypeAscii();
				//ftp.SetTypeBinary();
				
				//프로그래스바에 이벤트 투척
				MyFtpProgress myProgress = new MyFtpProgress();
				ftp.put_EventCallbackObject(myProgress);
				
				//전송대상 내역
				AttachService attachService = (AttachService)getSpringBean("attachService");
				list = attachService.getAttachTransList(map);
				logger.info("#FtpUtil | setFtpRemoteUpload | 전송대상내역:"+list.size());
				
				for(int i=0;i<list.size();i++){
					
					AttachBean bean = list.get(i);
					
					String remote_file = bean.getFile_dir()+"/"+bean.getFile_nm();
					String app_server_file = file_path+"/Temp/"+bean.getFile_seq()+bean.getFile_dir()+"/"+bean.getFile_nm();
					String send_trans_status = bean.getSend_trans_status();
					String recevie_trans_status = bean.getRecevie_trans_status();
					String file_yn = "";
					
					map.put("FILE_SEQ", bean.getFile_seq());
					map.put("FILE_SORT", bean.getFile_sort());
					
					//업로드시 플래그를 '03' 전송중으로 업데이트 한다.
					map.put("RECEVIE_TRANS_STATUS", "03");
					int upd = attachService.setAttachFileTransStatusUpdate(map);
					
					//디렉토리 생성
					logger.info("remote_file=======>"+remote_file);
					logger.info("app_server_file===========>"+app_server_file);
					
					File file_chk = new File(app_server_file);		//파일 존재여부 체크
					if(file_chk.isFile()){
					
						file_yn = "Y";
						
						success = ftp.ChangeRemoteDir(bean.getFile_dir());
						if(success != true){		//디렉토리가 없음, 새로 생성
							ftp.CreateRemoteDir(bean.getFile_dir());
							logger.info("#FtpUtil | setFtpRemoteUpload | Change Dir Error: Create!!!");
						}
						if(!recevie_trans_status.equals("01")){		//신규전송
							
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
								//ftp.SetTypeAscii();
							}else{
								ftp.SetTypeBinary();
							}
							
							success = ftp.PutFile(app_server_file, remote_file);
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
							errMsg = ftp.lastErrorHtml();
							errMsg = errMsg.substring(errMsg.indexOf("Reading intermediate"), errMsg.lastIndexOf("TotalTime"));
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
				}
				
				//오류내용이 있으면 재전송
				if(err_list.size() > 0 && err_list != null){
					for(int j=0;j<err_list.size();j++){
						
						map.put("FILE_SEQ", err_list.get(j).get("FILE_SEQ"));
						map.put("FILE_SORT", err_list.get(j).get("FILE_SORT"));
						String file_re_yn = "";
						
						File file_rechk = new File(err_list.get(j).get("app_server_file"));		//파일 존재여부 체크
						
						if(file_rechk.isFile()){
							
							file_re_yn = "Y";
							
							success = ftp.ChangeRemoteDir(err_list.get(j).get("FILE_DIR"));
							if(success != true){		//디렉토리가 없음, 새로 생성
								ftp.CreateRemoteDir(err_list.get(j).get("FILE_DIR"));
								logger.info("#FtpUtil | [Re]setFtpRemoteUpload | Change Dir Error: Create!!!");
							}
							
							
							//전송파일에 아스키 대상 파일이 있는지 체크
							int ext_cnt = 0;
							for(int ii=0;ii<arr_ascii_file.length;ii++){
								String ext = err_list.get(j).get("app_server_file").toLowerCase();
								ext = ext.lastIndexOf(".") > 0 ? ext.substring(ext.lastIndexOf(".")) : "";
								
								String v_arr = CommonUtil.isNull(arr_ascii_file[ii]);
								if(ext.equals(v_arr)){
									++ext_cnt;
								}
							}
							
							if(ext_cnt > 0){
								ftp.SetTypeAscii();
							}else{
								ftp.SetTypeBinary();
							}
							
							success = ftp.PutFile(err_list.get(j).get("app_server_file"), err_list.get(j).get("remote_file"));
						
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
								errMsg = ftp.lastErrorHtml();
								errMsg = errMsg.substring(errMsg.indexOf("Reading intermediate"), errMsg.lastIndexOf("TotalTime"));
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
			try{ if(ftp.get_IsConnected() == true){ftpConnectionClose(ftp);}  } catch(Exception e){}
		}
		
		return paramMap;
	}
	
	/*
	 * 원격지에 파일 전송 - new
	 */
	public void ftpRemoteTrans(List<Map<String, String>> map_list) throws Exception{
		
		CkFtp2 ftp = null;
		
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
					
						try{ if(ftp.get_IsConnected() == true){ftpConnectionClose(ftp);}  } catch(Exception e){}
						
						ftp = this.ftpConnecting(map);
						success = ftp.get_IsConnected();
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
						MyFtpProgress myProgress = new MyFtpProgress();
						ftp.put_EventCallbackObject(myProgress);
						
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
								dir_chk = ftp.ChangeRemoteDir(trans_map.get("FILE_DIR"));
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
									ftp.SetTypeAscii();
								}else{
									ftp.SetTypeBinary();
								}
								
								boolean result = false;
								try{
									result = ftp.PutFile(app_server_file, remote_file);
								}catch(Exception e){
									
								}
								
								if(result == true){								//성공
									map.put("RECEVIE_TRANS_STATUS", "00");
								}else{											//실패
									
									String errMsg = "";
									
									try{
										errMsg = ftp.lastErrorHtml();
										errMsg = errMsg.substring(errMsg.indexOf("Reading intermediate"), errMsg.lastIndexOf("TotalTime"));
									}catch(Exception ex){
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
						else{						//파일이 존재하지 않을 경우
							
							//실패내용 등록
							map.put("FAIL_INFO", "File Not Found.");
							attachService.setfileTransFailInsert(map);
							
							//전송 플래그를 '01' 실패로 업데이트 한다.
							map.put("RECEVIE_TRANS_STATUS", "01");
							
						}
												
					}
					else{					//연결이 되지 않았을 경우
					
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
			try{ if(ftp.get_IsConnected() == true){ftpConnectionClose(ftp);}  } catch(Exception e){}
		}
	
	}
	
	
	/*
	 * 원격지 파일 가져오기 (파일 복사시 사용)
	 */
	public Map<String, String> getFtpRemoteFileDown(Map<String, Object> map, CkFtp2 ftp, List<Map<String, String>> map_list){
		
		Map<String, String> paramMap = new HashMap<String, String>();
		
		try{
			
			String trans_gb = CommonUtil.isNull(map.get("trans_gb"));
			String filePath = "";
			if(trans_gb.equals("01")) {
				filePath 		= CommonUtil.getMessage("file.transfile.dir");
			}else if(trans_gb.equals("03")){
				filePath 		= CommonUtil.getMessage("file.download.dir");
			}else {
				filePath 		= CommonUtil.getMessage("file.upload.dir");
			}

			boolean success = ftp.get_IsConnected();
			if(success == true){
				//ftp.SetTypeAscii();
				
				//프로그래스바에 이벤트 투척
				MyFtpProgress myProgress = new MyFtpProgress();
				ftp.put_EventCallbackObject(myProgress);
				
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
					
					boolean success2 = ftp.ChangeRemoteDir(send_dir);
					if(success2 != true){
						logger.info("#FtpUtil | getFtpRemoteFileDown| success2 :"+ftp.lastErrorText());
					}
					logger.info("remote_dir======>"+send_dir+"/"+file_nm);
					
					String full_local_path = local_path+"/"+file_nm;
					full_local_path = full_local_path.replace("//", "/");
					logger.info("localfile=======>"+full_local_path);
					
					success = ftp.GetFile(send_dir+"/"+file_nm, full_local_path);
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
			        	logger.info("FtpUtil | getFtpRemoteFileDown | down(file) :"+ftp.lastErrorText());
					}
				}
				
				//paramMap.put("FILE_SEQ", file_seq);
				paramMap.put("r_code", "1");
				paramMap.put("r_msgcode", "DEBUG.01");
			}else{
				//paramMap.put("FILE_SEQ", file_seq);
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
			
		}catch(Exception e){
			e.getMessage();
		}finally{
			try{ if(ftp.get_IsConnected() == true){ftpConnectionClose(ftp);}  } catch(Exception e){}
		}
		
		return paramMap;
	}
	
	//예약사항 원격지에 전송
	public void setReserveFtpRemoteUpload(Map<String, Object> map, CkFtp2 ftp, List<AttachBean> send_list) throws Exception{
		
		Map<String, String> paramMap = new HashMap<String, String>();
		List<Map<String, String>> err_list = new ArrayList<Map<String,String>>();
		Map<String, String> err_map = null;
		
		try{
			
			String ascii_file = CommonUtil.getMessage("FTP.ASCII.FILE");
			String[] arr_ascii_file = ascii_file.split(",");
			String file_path = Config.getString("file.upload.dir");
			boolean success = ftp.get_IsConnected();
			
			if(success != true){
				ftp.Connect();
			}else{
				
				//ftp.SetTypeAscii();
				
				//프로그래스바에 이벤트 투척
				MyFtpProgress myProgress = new MyFtpProgress();
				ftp.put_EventCallbackObject(myProgress);
				
				logger.info("#setReserveFtpRemoteUpload | 내역 :"+send_list.size());
				
				//전송대상 내역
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
						
						//업로드시 플래그를 '03' 전송중으로 업데이트 한다.
						map.put("RECEVIE_TRANS_STATUS", "03");
						int upd = attachService.setAttachFileTransStatusUpdate(map);
						
						//디렉토리 생성
						logger.info("remote_file=======>"+remote_file);
						logger.info("app_server_file===========>"+app_server_file);
						
						File file_chk = new File(app_server_file);		//파일 존재여부 체크
						if(file_chk.isFile()){
							
							file_yn = "Y";
							success = ftp.ChangeRemoteDir(bean.getFile_dir());
							if(success != true){		//디렉토리가 없음, 새로 생성
								ftp.CreateRemoteDir(bean.getFile_dir());
								logger.info("#FtpUtil | setReserveFtpRemoteUpload | Change Dir Error: Create!!!");
							}
							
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
								ftp.SetTypeAscii();
							}else{
								ftp.SetTypeBinary();
							}
							
							success = ftp.PutFile(app_server_file, remote_file);
							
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
								errMsg = ftp.lastErrorHtml();
								errMsg = errMsg.substring(errMsg.indexOf("Reading intermediate"), errMsg.lastIndexOf("TotalTime"));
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
								success = ftp.ChangeRemoteDir(err_list.get(j).get("FILE_DIR"));
								if(success != true){		//디렉토리가 없음, 새로 생성
									ftp.CreateRemoteDir(err_list.get(j).get("FILE_DIR"));
									logger.info("#FtpUtil | [Re]setReserveFtpRemoteUpload | Change Dir Error: Create!!!");
								}
								
								//전송파일에 아스키 대상 파일이 있는지 체크
								int ext_cnt = 0;
								for(int ii=0;ii<arr_ascii_file.length;ii++){
									String ext = err_list.get(j).get("app_server_file").toLowerCase();
									ext = ext.lastIndexOf(".") > 0 ? ext.substring(ext.lastIndexOf(".")) : "";
									
									String v_arr = CommonUtil.isNull(arr_ascii_file[ii]);
									if(ext.equals(v_arr)){
										++ext_cnt;
									}
								}
								
								if(ext_cnt > 0){
									ftp.SetTypeAscii();
								}else{
									ftp.SetTypeBinary();
								}
								
								success = ftp.PutFile(err_list.get(j).get("app_server_file"), err_list.get(j).get("remote_file"));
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
									errMsg = ftp.lastErrorHtml();
									errMsg = errMsg.substring(errMsg.indexOf("Reading intermediate"), errMsg.lastIndexOf("TotalTime"));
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
						//예약플래그 업데이트 : 완료 처리
						map.put("SCHD_PROC_STATUS", "00");
						
					}else{
						map.put("SCHD_PROC_STATUS", "01");
					}
					attachService.setFileTransSchdStatusUpdate(map);
				}
				
			}
			
		}catch(Exception e){
			logger.info("Ftp Exception=====================>");
		}finally{
			try{ if(ftp.get_IsConnected() == true) ftp.Disconnect();} catch(Exception e){}
		}
		
	}
	
	//관리자 실패내역 재전송
	public Map<String, String> setReTransFtpRemoteUpload(Map<String, Object> map,String file_seq, String file_sort, String file_nm, String file_dir, String recevie_cd, CkFtp2 ftp) throws Exception{
		
		Map<String, String> paramMap = new HashMap<String, String>();
		
		try{
			
			String ascii_file = CommonUtil.getMessage("FTP.ASCII.FILE");
			String[] arr_ascii_file = ascii_file.split(",");
			String file_path = Config.getString("file.upload.dir");
			boolean success = ftp.get_IsConnected();
			String file_yn = "";
			
			if(success != true){
				ftp.Connect();
			}else{
				
				//ftp.SetTypeAscii();
				
				//프로그래스바에 이벤트 투척
				MyFtpProgress myProgress = new MyFtpProgress();
				ftp.put_EventCallbackObject(myProgress);
				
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
					success = ftp.ChangeRemoteDir(file_dir);
					if(success != true){		//디렉토리가 없음, 새로 생성
						ftp.CreateRemoteDir(file_dir);
						logger.info("#FtpUtil | setReTransFtpRemoteUpload | Change Dir Error: Create!!!");
					}
				
					//전송파일에 아스키 대상 파일이 있는지 체크
					int ext_cnt = 0;
					for(int ii=0;ii<arr_ascii_file.length;ii++){
						String ext = file_nm.toLowerCase();
						ext = ext.lastIndexOf(".") > 0 ? ext.substring(ext.lastIndexOf(".")) : "";
						
						String v_arr = CommonUtil.isNull(arr_ascii_file[ii]);
						if(ext.equals(v_arr)){
							++ext_cnt;
						}
					}
					
					if(ext_cnt > 0){
						ftp.SetTypeAscii();
					}else{
						ftp.SetTypeBinary();
					}
				
					//파일전송
					try{
						success = ftp.PutFile(app_server_file, remote_file);
					}catch(Exception ex){
						
					}
				}else{
					file_yn = "N";
					success = false;
				}
				
				
				if(success == true){
					map.put("RECEVIE_TRANS_STATUS", "00");	//전송완료
					
					//DB 업데이트
					attachService.setAttachFileTransStatusUpdate(map);
					
					paramMap.put("r_code", "1");
					paramMap.put("r_msgcode", "DEBUG.01");
					
				}else{
					
					String errMsg = "";
					if(file_yn.equals("Y")){
						try{
							errMsg = ftp.lastErrorHtml();
							errMsg = errMsg.substring(errMsg.indexOf("Reading intermediate"), errMsg.lastIndexOf("TotalTime"));
						}catch(Exception e){
							errMsg = "File Trans Fail.";
						}
					}else{
						errMsg = "File Trans Fail.";
					}
					
					//실패내용 등록
					map.put("FAIL_INFO", errMsg.trim());
					attachService.setfileTransFailInsert(map);
					
					map.put("RECEVIE_TRANS_STATUS", "01");		//전송실패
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
			try{ if(ftp.get_IsConnected() == true) ftp.Disconnect();} catch(Exception e){}
		}
		
		return paramMap;
	}
		
	public String getFtpConnectionFailReason(String cd){
		
		String failMsg = "";
		
		try{
			
			cd = cd == null ? "" : cd;
			
			if(cd.equals("100")){
				failMsg = "TLS internal error.";
			}else if(cd.equals("101")){
				failMsg = "Failed to send client hello.";
			}else if(cd.equals("102")){
				failMsg = "Unexpected handshake message.";
			}else if(cd.equals("103")){
				failMsg = "Failed to read server hello.";
			}else if(cd.equals("104")){
				failMsg = "No server certificate.";
			}else if(cd.equals("105")){
				failMsg = "Unexpected TLS protocol version.";
			}else if(cd.equals("106")){
				failMsg = "Server certificate verify failed (the server certificate is expired or the cert's signature verification failed)";
			}else if(cd.equals("107")){
				failMsg = "Unacceptable TLS protocol version.";
			//}else if(cd.equals("108")){
			//	failMsg = "";
			}else if(cd.equals("109")){
				failMsg = "Failed to read handshake messages.";
			}else if(cd.equals("110")){
				failMsg = "Failed to send client certificate handshake message.";
			}else if(cd.equals("111")){
				failMsg = "Failed to send client key exchange handshake message.";
			}else if(cd.equals("112")){
				failMsg = "Client certificate's private key not accessible.";
			}else if(cd.equals("113")){
				failMsg = "Failed to send client cert verify handshake message.";
			}else if(cd.equals("114")){
				failMsg = "Failed to send change cipher spec handshake message.";
			}else if(cd.equals("115")){
				failMsg = "Failed to send finished handshake message.";
			}else if(cd.equals("116")){
				failMsg = "Server's Finished message is invalid.";
			}else if(cd.equals("200")){
				failMsg = "Connected, but failed to receive greeting from FTP server.";
			}else if(cd.equals("201")){
				failMsg = "Failed to do AUTH TLS or AUTH SSL.";
			}else if(cd.equals("300")){
				failMsg = "asynch op in progress";
			}else if(cd.equals("301")){
				failMsg = "login failure.";
			}else{
				failMsg = "Connection Fail.";
			}
			
		}catch(Exception e){
			
		}
		
		return failMsg;
	}
		
}
