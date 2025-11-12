package com.ghayoun.works.service;

import java.io.File;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Properties;

import javax.servlet.http.HttpServletRequest;

import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.springframework.web.multipart.MultipartFile;

import com.chilkatsoft.CkFtp2;
import com.chilkatsoft.CkSFtp;
import com.ghayoun.common.config.Config;
import com.ghayoun.common.util.AesCrypto;
import com.ghayoun.common.util.CommonUtil;
import com.ghayoun.common.util.FileHandler;
import com.ghayoun.common.util.FtpUtil;
import com.ghayoun.common.util.JsonUtil;
import com.ghayoun.common.util.PathHandler;
import com.ghayoun.common.util.SecurFile;
import com.ghayoun.common.util.SftpUtil;
import com.ghayoun.works.component.FileTransComp;
import com.ghayoun.works.domain.AttachBean;
import com.ghayoun.works.domain.ServerBean;
import com.ghayoun.works.repository.AttachDao;
import com.ghayoun.works.repository.IscanDao;
import com.ghayoun.works.repository.ServerDao;

import net.ew.utils.CommonProc;

public class AttachServiceImpl implements AttachService{

	protected final Log logger = LogFactory.getLog(getClass());
	
	private AttachDao attachDao;
	public void setAttachDao(AttachDao attachDao){
		this.attachDao = attachDao;
	}
	private IscanDao iscanDao;
	public void setIscanDao(IscanDao iscanDao){
		this.iscanDao = iscanDao;
	}
	private ServerDao serverDao;
	public void setServerDao(ServerDao serverDao){
		this.serverDao = serverDao;
	}
	
	@Override
	public List<AttachBean> getUploadFileList(Map<String, Object> map) {
		
		return attachDao.getUploadFileList(map);
	}

	/*
	 * (non-Javadoc)
	 * @see com.ghayoun.works.service.AttachService#setFileUpload(java.util.Map, com.ghayoun.works.domain.AttachBean, javax.servlet.http.HttpServletRequest)
	 * 파일경로
	 *  -디렉토리에 저장 : 파일 전체 경로 (기본디렉토리+시퀀스코드+화면선택디렉토리)
	 *  -DB에 저장 : 화면선택 디렉토리
	 * 업로드된 요청된 파일갯수와 원격지에 업로드된 파일 갯수가 같지 않으면 삭제
	 */
	@Override
	public Map<String, String> setFileUpload(Map<String, Object> map, AttachBean att, HttpServletRequest req) throws Exception{
		
		Map<String, String> paramMap 		= new HashMap<String, String>();
		List<Map<String, String>> map_list 	= new ArrayList<Map<String,String>>();
		Map<String, String> fileMap 		= null;
		
		try{
			
			String remote_dir1 		= CommonUtil.isNull(map.get("remote_dir1"));		
			String remote_dir2 		= CommonUtil.isNull(map.get("remote_dir2"));		
			remote_dir2 			= PathHandler.pathRemoveWindowsDriver(remote_dir2);	
			String title 			= CommonUtil.isNull(map.get("title"));				
			String file_seq 		= CommonUtil.isNull(map.get("file_seq"));		
			String target 			= CommonUtil.isNull(map.get("target"));		
			//String send_ip 		= CommonUtil.isNull(map.get("send_ip"));	
			String recevie_cd 		= CommonUtil.isNull(map.get("recevie_cd"));			//받는 서버명
			String recevie_ip 		= CommonUtil.isNull(map.get("recevie_ip"));
			String send_def_dir 	= CommonUtil.isNull(map.get("send_def_dir"));
			String recevie_def_dir 	= CommonUtil.isNull(map.get("recevie_def_dir"));
			String doc_cd 			= CommonUtil.isNull(map.get("doc_cd"));
			String recevie_owner 	= CommonUtil.isNull(map.get("recevie_owner"));
			String file_permission 	= CommonUtil.isNull(map.get("file_permission"));
			
			String remote_dir = ""; // 실제 처리되는 경로
			
			String filePath = "";
			
			if(target.equals("01")) {
				filePath = CommonUtil.getMessage("file.transfile.dir");
			}else{
				filePath = CommonUtil.getMessage("file.upload.dir");
			}
			
			int total_cnt = 0;		//파일 전체 갯수
			String fullPath = "";	//파일 전체 경로
			String proc = "";
			File file = null;
			
			map.put("TITLE", title);
			
			if(target.equals("00")){
				map.put("SEND_DIR", "/"); 
				map.put("SEND_DEF_DIR", "/");
				remote_dir = CommonUtil.getDirReplace(remote_dir2);
				//recevie_ip = AesCrypto.decrypt(recevie_ip);
			}
			else if(target.equals("02")){
				map.put("SEND_DIR", "/");
				map.put("SEND_DEF_DIR", "/");
				remote_dir = "/";
			}
			
			if(file_seq.equals("")){
				file_seq = attachDao.getAttachSeq();
			}
			else{
				proc = "upd";
			}
			
			map.put("FILE_SEQ", 	file_seq);
			map.put("USER_CD", 		CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
			map.put("SEND_CD", 		CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
			map.put("TRANS_GB", 	target);
			map.put("INS_USER_IP", 	CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
			map.put("RECEVIE_CD", 	recevie_cd);
			map.put("DOC_CD", 		doc_cd);
						
			if(target.equals("02")){
				map.put("CHK_RECEVIE_IP", recevie_ip);
				
				String ter_seq = CommonUtil.isNull(attachDao.getUserIpTerSeq(map));
				if(!ter_seq.equals("")){
					map.put("RECEVIE_IP", ter_seq);
				}
				else{
					map.put("RECEVIE_IP", recevie_ip);
				}
			}
			else{
				map.put("RECEVIE_IP", recevie_ip);
			}
			
			map.put("FILE_TRANS_FINISH", 	"00");
			map.put("SEND_DEF_DIR", 		send_def_dir);
			map.put("RECEVIE_DEF_DIR", 		recevie_def_dir);
			map.put("RECEVIE_DIR", 			remote_dir); //vidtem 아래로 이동
			map.put("FILE_PERMISSION", 		file_permission);
			
			String sFileInfo = att.getFile_info();
			logger.debug("fileInfo:"+sFileInfo);
			
			String sFolderCheck = att.getFolder_check();
			List<MultipartFile> attachFileList = att.getFiles();
			
			// 윈도우
			if ( remote_dir.indexOf(":") > -1 ) {
				remote_dir = "/" + remote_dir;
				remote_dir = remote_dir.replace(":\\", "/");
			}
			
			for(MultipartFile multifile : attachFileList){
				if(multifile != null && !multifile.getOriginalFilename().isEmpty()){
					//logger.debug("file name:"+multifile.getOriginalFilename());
					//logger.debug("file size:"+multifile.getSize());
					fullPath = String.format("%s/%s/%s%s/", filePath, file_seq, recevie_cd, remote_dir);
					//fullPath = String.format("%s/%s/%s", filePath, file_seq, recevie_cd);
					
					//fullPath = fullPath.replace("\\", "/");
					//fullPath = fullPath + "/";
					
					logger.debug("default full path:"+fullPath);
					
					// folder인 경우 처리
					String sClientPath = "";
					if(sFolderCheck.equals("on")) {
						JsonUtil jUtil = new JsonUtil();
						jUtil.setJsonObject(sFileInfo, "arrName");
						String sTotalCnt = Integer.toString(total_cnt);
						String sOrgFileName = multifile.getOriginalFilename();
						String sSize =  Long.toString(multifile.getSize());
						sClientPath = jUtil.getPath(sTotalCnt, sOrgFileName, sSize);
						int indexOf = sClientPath.lastIndexOf("/");
						if(indexOf > 0) {
							sClientPath = sClientPath.substring(0, indexOf);
							fullPath += sClientPath;
							fullPath += "/";
							logger.debug("client path:"+sClientPath+", fullPath:"+fullPath);
						}
						else {
							fullPath += sClientPath;
							fullPath += "/";
						}
					}					
					
					// 윈도우 디렉토리 치환 
					//fullPath = fullPath.replaceAll(":", "");
					
					//fullPath = filePath+"/"+file_seq+"/"+recevie_cd+remote_dir;
					fullPath = CommonUtil.getDirReplace(fullPath);
					logger.debug("result full path:"+fullPath);
					//디렉토리 유무체크하여 생성
					file = new File(fullPath);
					if(!file.isDirectory()){
						file.mkdirs();
					}
					
					//PC → 서버 전송시 중복 파일명 뒤에 랜덤 넘버링 추가 로직
//					List<AttachBean> list = ((com.ghayoun.works.repository.AttachDao)CommonUtil.getSpringBean("attachDao")).getUploadFileList(map);
//					String originalFilename = multifile.getOriginalFilename();
//					if(list.size() > 0){
//						for(int i=0;i<list.size();i++) {
//							String sRandomCode = CommonProc.getRandom();
//							if(originalFilename.equals(list.get(i).getFile_nm())
//									&& remote_dir.equals(list.get(i).getFile_dir())
//									&& recevie_cd.equals(list.get(i).getRecevie_cd())) {
//								originalFilename = String.format("%s.%s", originalFilename, sRandomCode);
//							}
//						}
//					}
					
					//파일 업로드
					//FileHandler.uploadFormFile(multifile, fullPath, multifile.getOriginalFilename());
					multifile.transferTo(new File(fullPath, multifile.getOriginalFilename()));
//					multifile.transferTo(new File(fullPath, originalFilename));
					
					//String file_nm = fullPath+"/"+multifile.getOriginalFilename();
					String file_nm = fullPath+multifile.getOriginalFilename();
//					String file_nm = fullPath+originalFilename;
					logger.debug("3.file_nm:"+file_nm);
					file = new File(file_nm);
					if(file.isFile()){		// 업로드된 파일이 있으면 셋
						fileMap = new HashMap<String, String>();
						fileMap.put("FILE_NM", multifile.getOriginalFilename());
//						fileMap.put("FILE_NM", originalFilename);
						fileMap.put("FILE_SIZE", String.valueOf(multifile.getSize()));
						String sAgentPath = remote_dir;
						if(sFolderCheck.equals("on")) {
							sAgentPath += "/";
							sAgentPath += sClientPath;
							fileMap.put("RECEVIE_DIR", sAgentPath);
						}
						fileMap.put("AGENT_FILE_PATH", sAgentPath);
					}
					//fileMap.put("FILE_DIR", filePath);
					fileMap.put("SVR_FILE_PATH", fullPath);
					
					map_list.add(fileMap);
					total_cnt++;
				}
			}
			
			//파일갯수하고 셋한갯수하고 같은지 여부 체크, 같지 않으면 파일 삭제
			logger.debug("total_cnt:"+total_cnt+", map_list:"+map_list.size());
			if(total_cnt == map_list.size()){
				
				if(!proc.equals("upd")){
					int result1 = attachDao.setFileUpload(map);
					logger.debug("result1============>"+result1);
				}
				
				for(int iCnt=0; iCnt <map_list.size(); iCnt++){
					
					String file_nm = map_list.get(iCnt).get("FILE_NM");
					String file_size = map_list.get(iCnt).get("FILE_SIZE");
					String sAgentPath = map_list.get(iCnt).get("AGENT_FILE_PATH");
					String sSvrPath = map_list.get(iCnt).get("SVR_FILE_PATH");
					
					int file_sort = attachDao.getAttachSortSeq(map);
					map.put("FILE_SORT", file_sort);
					map.put("FILE_NM", file_nm);
					map.put("FILE_SIZE", file_size);
					map.put("AGENT_FILE_PATH", sAgentPath); // 실서버 업로드 
					map.put("SVR_FILE_PATH", sSvrPath); // 실서버 업로드
					
					if(sFolderCheck.equals("on")) {
						String clientPath = map_list.get(iCnt).get("RECEVIE_DIR");
						map.put("RECEVIE_DIR", clientPath); //고정 path를 유동 path로 변경
						logger.debug("RECEVIE_DIR:"+clientPath);
					}
					
					if(target.equals("00")){		//서버
						map.put("TRANS_GB", "00");
					}
					else if(target.equals("01")){
						map.put("TRANS_GB", "02");	//사용자
					}
					
					if(target.equals("02") || target.equals("03")){
						map.put("RECEVIE_TRANS_STATUS", "00");		//목적지: 전송대기
					}
					else{
						map.put("RECEVIE_TRANS_STATUS", "02");		//목적지: 전송대기
					}
					map.put("SEND_TRANS_STATUS", "00");			//전송지: 전송완료
					
					Map rMap = new HashMap();
					
					// 윈도우 디렉토리 치환
					//map.put("RECEVIE_DIR", 		CommonUtil.isNull(map.get("RECEVIE_DIR")).replace(":\\", ""));
					//map.put("AGENT_FILE_PATH", 	CommonUtil.isNull(map.get("AGENT_FILE_PATH")).replace(":\\", ""));
					
					rMap = attachDao.setFileInfoUpload(map);	// 파일정보 저장
					String r_code = CommonUtil.isNull(rMap.get("r_code"));
					String r_msgcode = CommonUtil.isNull(rMap.get("r_msgcode"));
					String r_msg = CommonUtil.isNull(rMap.get("r_msg"));
					logger.info("r_code===========>"+r_code);
					logger.info("r_msgcode===========>"+r_msgcode);
					logger.info("r_msg===========>"+r_msg);
				}
				
				paramMap.put("FILE_SEQ", file_seq);
				paramMap.put("r_code", "1");
				paramMap.put("r_msgcode", "DEBUG.01");
			}
			else{
				
				//업로드 파일삭제
				FileHandler.multiFileDelete(map_list, CommonUtil.getDirReplace(filePath+"/"+file_seq+"/"+recevie_cd));
				
				//업로드 디렉토리 삭제
				FileHandler.dirDelete(CommonUtil.getDirReplace(filePath+"/"+file_seq+"/"+recevie_cd));
				
				paramMap.put("FILE_SEQ", file_seq);
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
			
		}
		catch(Exception e){
			e.printStackTrace();
			logger.error("error : ", e);
			paramMap.put("r_code", "-2");
			paramMap.put("r_msgcode", "ERROR.01");
			throw e;
		}
		
		return paramMap;
	}

	/*
	 * (non-Javadoc)
	 * @see com.ghayoun.works.service.AttachService#setFileDel(java.util.Map, javax.servlet.http.HttpServletRequest)
	 * 
	 *  파일삭제 - 파일 삭제 플래그 변경 및 파일 삭제
	 */
	@Override
	public Map<String, String> setFileDel(Map<String, Object> map, HttpServletRequest req) throws Exception{
		
		Map<String, String> paramMap = new HashMap<String, String>();
		List<Map<String, String>> map_list = new ArrayList<Map<String,String>>();
		Map<String, String> fileMap = null;
		
		try{
			
			String user_cd = CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD"));
			String file_seq = CommonUtil.isNull(map.get("FILE_SEQ"));
//			String filePath = CommonUtil.getMessage("file.upload.dir");
			String trans_gb = CommonUtil.isNull(map.get("trans_gb"));
			String filePath = "";
			if(trans_gb.equals("01")) {
				filePath 		= CommonUtil.getMessage("file.transfile.dir");
			}else if(trans_gb.equals("03")){
				filePath 		= CommonUtil.getMessage("file.download.dir");
			}else {
				filePath 		= CommonUtil.getMessage("file.upload.dir");
			}
			
			map.put("USER_CD", user_cd);
			map.put("FILE_SEQ", file_seq);
			paramMap.put("FILE_SEQ", file_seq);
			paramMap.put("PROC", CommonUtil.isNull(map.get("PROC")));
			
			if(!user_cd.equals("") && !file_seq.equals("")){
				
				//삭제대상 내용 읽어오기
				List<AttachBean> list = attachDao.getUploadFileList(map);
				for(int i=0;i<list.size();i++){
					AttachBean bean = list.get(i);
					
					fileMap = new HashMap<String, String>();
					fileMap.put("FILE_NM", bean.getFile_nm());
					fileMap.put("FILE_DIR", bean.getFile_dir());
					
					map_list.add(fileMap);
				}
				
				//DB에 상세내용 삭제
				int result1 = attachDao.setFileInfoDel(map);
				
				//if(list.size() > 0){
					
					//디렉토리에 파일 삭제 (파일기본디렉토리+코드)
					FileHandler.multiFileDelete(map_list, filePath+"/"+file_seq);
					
					//디렉토리 삭제
					FileHandler.dirDelete(filePath+"/"+file_seq);
					
				//}
				
				//DB에 내용 삭제
				//if(result1 > 0){
					int result2 = attachDao.setFileDel(map);		//파일메인
					
					//압축파일 삭제대상 읽어오기
					List<AttachBean> ext_list = attachDao.getAttachFileExtList(map);
					List<Map<String, String>> extmap_list = new ArrayList<Map<String,String>>();
					for(int j=0;j<ext_list.size();j++){
						AttachBean bean = ext_list.get(j);
						
						fileMap = new HashMap<String, String>();
						fileMap.put("FILE_EXT_NM", bean.getFile_ext_nm());
						fileMap.put("FILE_EXT_DIR", bean.getFile_ext_dir());
						
						extmap_list.add(fileMap);
					}
					if(ext_list.size() > 0){
						int result3 = attachDao.setAttachFileExtDelYnUpdate(map);
						
						//디렉토리에 파일 삭제 (파일기본디렉토리+코드)
						FileHandler.multiFileDelete2(extmap_list, filePath+"/Extract");
						
						//디렉토리 삭제
						FileHandler.dirDelete(filePath+"/Extract/"+file_seq);
					}
				//}
				
				paramMap.put("r_code", "1");
				paramMap.put("r_msgcode", "DEBUG.01");
			}
			else{
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
		}
		catch(Exception e){
			throw e;
		}
		
		return paramMap;
	}

	/*
	 * (non-Javadoc)
	 * @see com.ghayoun.works.service.AttachService#setFileUpdate(java.util.Map, javax.servlet.http.HttpServletRequest)
	 * 파일내용 업데이트
	 */
	@Override
	@SuppressWarnings("unused")
	public Map<String, String> setFileUpdate(Map<String, Object> map, HttpServletRequest req) throws Exception {
		
		Map<String, String> paramMap = new HashMap<String, String>();
		
		try{
			
			String file_seq = CommonUtil.isNull(map.get("FILE_SEQ"));
			String title = CommonUtil.isNull(map.get("TITLE"));
			
			map.put("FILE_SEQ", file_seq);
			map.put("TITLE", title);
			
			if(!file_seq.equals("")){
				int result = attachDao.setFileUpdate(map);
				
				paramMap.put("r_code", "1");
				paramMap.put("r_msgcode", "DEBUG.01");
			}else{
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
			
		}catch(Exception e){
			throw e;
		}
		
		return paramMap;
	}

	@Override
	public List<AttachBean> getAttachList(Map<String, Object> map) {
		
		return attachDao.getAttachList(map);
	}

	@Override
	public List<AttachBean> getAttachDetail(Map<String, Object> map) {
		
		return attachDao.getAttachDetail(map);
	}

	/*
	 * (non-Javadoc)
	 * @see com.ghayoun.works.service.AttachService#setOneFileDel(java.util.Map, javax.servlet.http.HttpServletRequest)
	 * 파일 세부내용에서 한개의 파일 삭제 및 디렉토리 삭제
	 */
	@Override
	public Map<String, String> setOneFileDel(Map<String, Object> map, HttpServletRequest req) throws Exception {
		
		Map<String, String> paramMap = new HashMap<String, String>();
		
		try{
		
			String user_cd = CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD"));
			String file_seq = CommonUtil.isNull(map.get("FILE_SEQ"));
//			String filePath = CommonUtil.getMessage("file.upload.dir");
			String trans_gb = CommonUtil.isNull(map.get("trans_gb"));
			String filePath = "";
			if(trans_gb.equals("01")) {
				filePath 		= CommonUtil.getMessage("file.transfile.dir");
			}else if(trans_gb.equals("03")){
				filePath 		= CommonUtil.getMessage("file.download.dir");
			}else {
				filePath 		= CommonUtil.getMessage("file.upload.dir");
			}
			
			String file_nm = "";
			String file_dir = "";
			
			map.put("USER_CD", user_cd);
			paramMap.put("FILE_SEQ", file_seq);
			paramMap.put("PROC", CommonUtil.isNull(map.get("PROC")));
			
			List<AttachBean> list = attachDao.getAttachInfoDetail(map);
			if(list.size() > 0){
				file_nm = list.get(0).getFile_nm();
				file_dir = list.get(0).getFile_dir();
				
				map.put("FILEPATH", filePath+"/"+file_seq);
				map.put("FILE_DIR", file_dir);
				map.put("FILE_NM", file_nm);
				
				int result = attachDao.setFileInfoDel(map);
				if(result > 0){
					
					//디렉토리에 파일 삭제 (파일기본디렉토리+코드)
					boolean flag = FileHandler.singleFileDelete(map);
					boolean flag2 = false;
					if(flag == true){
						//디렉토리 삭제 (파일이 없을경우)
						flag2 = FileHandler.dirDelete(filePath+"/"+file_seq);
					}
					logger.debug("flag2===========>"+flag2);
					paramMap.put("r_code", "1");
					paramMap.put("r_msgcode", "DEBUG.01");
				}
			}else{
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
			
		}catch(Exception e){
			throw e;
		}
		
		return paramMap;
	}

	@Override
	public List<AttachBean> getAttachFileInfoList(Map<String, Object> map) {
		
		return attachDao.getAttachFileInfoList(map);
	}

	/*
	 * (non-Javadoc)
	 * @see com.ghayoun.works.service.AttachService#getSftpRemoteFileList(java.util.Map)
	 * 원격서버 파일 내역
	 */
	@Override
	public List<AttachBean> getSftpRemoteFileList(Map<String, Object> map) {
		
		String port 		= CommonUtil.isNull(map.get("port"));
		String ser_trans_gb = CommonUtil.isNull(map.get("ser_trans_gb"));
		
		ser_trans_gb = "02";
		
		logger.debug("ser_trans_gb : ["+ser_trans_gb+"]");
		
		List<AttachBean> attachBean = new ArrayList<AttachBean>();
		if(ser_trans_gb.equals("00")){
			FtpUtil ftp = new FtpUtil();
			attachBean = ftp.getFtpRemoteList(map);
		}
		else if(ser_trans_gb.equals("01")){
			SftpUtil sftp = new SftpUtil();
			attachBean = sftp.getSftpRemoteList(map);
		}
		else if(ser_trans_gb.equals("02")) {
			FileTransComp fileTransComp = new FileTransComp();
			attachBean = fileTransComp.excuteFileList(map);
		}
		else {
			logger.info("잘못된 요청 구분");
		}
		return attachBean;
	}
	
	@Override
	public List<AttachBean> getRemoteFileList(Map<String, Object> map) {
		String sHost		= CommonUtil.isNull(map.get("host"));
		String sPort		= CommonUtil.isNull(map.get("port"));
		String sUserId		= CommonUtil.isNull(map.get("user_id"));
		String sUserPwd		= CommonUtil.isNull(map.get("user_pw"));
		String sRootPath	= CommonUtil.isNull(map.get("ser_dir"));
		String sTransGb		= CommonUtil.isNull(map.get("ser_trans_gb"));
		String sLocation	= CommonUtil.isNull(map.get("location"));
		String sOs			= CommonUtil.isNull(map.get("ser_os"));
		String sNm			= CommonUtil.isNull(map.get("ser_nm"));
		
		logger.debug(String.format("(%s) (%s) (%s) (%s) (%s) (%s)", sHost, sPort, sUserId, sUserPwd, sRootPath, sLocation ));
		
		FileTransComp fileTransComp = new FileTransComp();
		List<AttachBean> attachBean = new ArrayList<AttachBean>();
		
		sTransGb = "02"; 
		
		if(sTransGb.equals("00")){
			FtpUtil ftp = new FtpUtil();
			return ftp.getFtpRemoteList(map);
		}
		else if(sTransGb.equals("01")){
			SftpUtil sFtp = new SftpUtil();
			attachBean = sFtp.getSftpRemoteList(map);
		}
		else if(sTransGb.equals("02")) {
			
			Map<String, Object> reqMap = new HashMap<String, Object>();
			
			reqMap.put("agent_addr", 	sHost);
			reqMap.put("agent_port", 	sPort);
			reqMap.put("agent_id", 		sUserId);
			reqMap.put("task_code", 	"SD");
			reqMap.put("local_path", 	sLocation);
			reqMap.put("agent_os", 		sOs);
			reqMap.put("agent_nm", 		sNm);
			//reqMap.put("use_cmd", 		"cd ~" + sUserId + ";pwd;");
			
			// 계정의 홈 디렉토리 구하기
			//String sAgentHomeDir	= fileTransComp.excuteCm(reqMap);
			//String sAgentPath 		= sAgentHomeDir + sLocation;
			//sAgentPath 				= sAgentPath.replace("\n", "");
			
			
			//sAgentPath = "C://";
			
			
			String sAgentPath 		= sLocation;
			
			
			//reqMap.put("agent_home_dir", 	sAgentHomeDir);
			reqMap.put("agent_path", 		sAgentPath);
			
			attachBean = fileTransComp.excuteFileList(reqMap);
		}
		else {
			logger.info("잘못된 요청 구분");
		}
		return attachBean;
	}

	/*
	 * (non-Javadoc)
	 * @see com.ghayoun.works.service.AttachService#setFileTransferAppUpload(java.util.Map, javax.servlet.http.HttpServletRequest)
	 * 서버-> 서버, 서버-> 사용자 파일 전송
	 */
	@Override
	public Map<String, String> setFileTransferApp(Map<String, Object> map, HttpServletRequest req) throws Exception {
		
		Map<String, String> paramMap = new HashMap<String, String>();
		boolean success = false;
		
		try{
			
			String file_name 		= CommonUtil.isNull(map.get("file_name"));
			String file_size 		= CommonUtil.isNull(map.get("file_size"));
			String dir_yn 			= CommonUtil.isNull(map.get("dir_yn"));
			String hashcode 		= CommonUtil.isNull(map.get("hashcode"));
			String target 			= CommonUtil.isNull(map.get("target"));
			String title 			= CommonUtil.isNull(map.get("title"));
			String file_seq 		= CommonUtil.isNull(map.get("file_seq"));
			String send_cd 			= CommonUtil.isNull(map.get("send_cd"));
			String recevie_cd 		= CommonUtil.isNull(map.get("recevie_cd"));
			String remote_dir1 		= CommonUtil.isNull(map.get("remote_dir1"));
			String remote_dir2 		= CommonUtil.isNull(map.get("remote_dir2"));
			String port 			= CommonUtil.isNull(map.get("port"));
			String send_ip 			= CommonUtil.isNull(map.get("send_ip"));
			String recevie_ip 		= CommonUtil.isNull(map.get("recevie_ip"));
			remote_dir1 			= CommonUtil.getDirReplace(remote_dir1);
			remote_dir2 			= CommonUtil.getDirReplace(remote_dir2);
			String send_def_dir 	= CommonUtil.isNull(map.get("send_def_dir"));
			String recevie_def_dir 	= CommonUtil.isNull(map.get("recevie_def_dir"));
			String ser_trans_gb 	= CommonUtil.isNull(map.get("ser_trans_gb"));
			String doc_cd 			= CommonUtil.isNull(map.get("doc_cd"));
			String file_permission	= CommonUtil.isNull(map.get("file_permission"));

			String filePath 		= "";
			
			if(target.equals("01")) {
				filePath 		= CommonUtil.getMessage("file.transfile.dir");
			}else if(target.equals("03")) {
				filePath 		= CommonUtil.getMessage("file.download.dir");
			}else {
				filePath 		= CommonUtil.getMessage("file.upload.dir");
			}

			String proc = "";
			
			if(file_seq.equals("")){
				file_seq = attachDao.getAttachSeq();
			}else{
				proc = "upd";
			}
			
			map.put("FILE_SEQ", 			file_seq);
			map.put("DIR_YN", 				dir_yn);
			map.put("TITLE", 				title);
			map.put("TRANS_GB", 			target);
			map.put("USER_CD", 				CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
			map.put("SEND_CD", 				send_cd);
			map.put("RECEVIE_CD", 			recevie_cd);
			map.put("SEND_DIR", 			remote_dir1);
			map.put("RECEVIE_DIR", 			remote_dir2);
			map.put("REMOTE_DIR", 			remote_dir1);
			map.put("FILE_PATH", 			filePath);
			
			map.put("FILE_NAME", 			file_name); //vidtem '|'로 파일명들 저장되어 있다.
			map.put("FILE_SIZE", 			file_size.replace(",", ""));
			map.put("DIR_YN", 				dir_yn);
			map.put("FILE_HASH_CODE", 		hashcode);
			map.put("PROC", 				proc);
			
			map.put("INS_USER_IP", 			CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
			map.put("FILE_TRANS_FINISH", 	"00");
			map.put("DOC_CD", 				doc_cd);
			
			send_ip = AesCrypto.decrypt(send_ip);
			map.put("SEND_IP", send_ip);

			if(target.equals("01")){
				recevie_ip = AesCrypto.decrypt(recevie_ip);
				map.put("RECEVIE_IP", recevie_ip);
				
			}else{		// target : 03 : 받는쪽이 PC일경우 아이피는 등록아이피 시퀀스 코드
				//map.put("RECEVIE_IP", recevie_ip);
				map.put("CHK_RECEVIE_IP", recevie_ip);
				
				//String ter_seq = CommonUtil.isNull(attachDao.getUserIpTerSeq(map));
				
				//if(!ter_seq.equals("")){
					//map.put("RECEVIE_IP", ter_seq);
				//}else{
					map.put("RECEVIE_IP", recevie_ip);
				//}
			}
			
			map.put("SEND_DEF_DIR", 	send_def_dir);
			map.put("RECEVIE_DEF_DIR", 	recevie_def_dir);
			
			logger.debug("RECEVIE_DIR: "+remote_dir2);
			
			/*
			ser_trans_gb = "01";
			
			if(ser_trans_gb.equals("01")){						// sFTP	
				CkSFtp sftp = null;
				SftpUtil sftpUtil = new SftpUtil();
				
				try{
					
					sftp = sftpUtil.sftpConnecting(map);		// sftp connection
					success = sftp.get_IsConnected();
					logger.debug("#AttachServiceImpl|setFileTransferApp(sFTP)|success:"+success);
					if(success == true){
						paramMap = sftpUtil.setSftpRecallRemoteDown(map, sftp);
						
					}
					else{
						paramMap.put("r_code", "-1");
						paramMap.put("r_msgcode", "#AttachServiceImpl|setFileTransferApp(sFTP)|"+"ERROR.01");
					}
				}catch(Exception e){
					
				}finally{
					try{
						if(success== true) 
							sftpUtil.sftpConnectionClose(sftp); 
						} catch(Exception e){
							
						}
				}
			
			}
			else if(ser_trans_gb.equals("00")){									// FTP	
				
				CkFtp2 ftp = null;
				FtpUtil ftpUtil = new FtpUtil();
				
				try{
					ftp = ftpUtil.ftpConnecting(map);
					success = ftp.get_IsConnected();
					logger.debug("#AttachServiceImpl|setFileTransferApp(FTP)|success:"+success);
					
					if(success == true){
						paramMap = ftpUtil.setFtpRecallRemoteDown(map, ftp);
					}else{
						paramMap.put("r_code", "-1");
						paramMap.put("r_msgcode", "#AttachServiceImpl|setFileTransferApp(FTP)|"+"ERROR.01");
					}
				}catch(Exception e){
					
				}finally{
					try{ 
						if(success== true) 
							ftpUtil.ftpConnectionClose(ftp); 
						} 
					catch(Exception e){
						
					}
				}
				
			}
			*/
			
			logger.info("전송 프로토콜 : AGENT");
			FileTransComp transComp = new FileTransComp();
			paramMap = transComp.excuteDwloadFiles(map);
			
		}catch(Exception e){
			throw e;
		}
		
		return paramMap;
	}

	@Override
	public boolean setFileUpload(Map<String, Object> map) throws Exception {
	
		boolean flag = false;
		
		try{
			
			int result = attachDao.setFileUpload(map);
			if(result > 0){
				flag = true;
			}
		}catch(Exception e){
			throw e;
		}
		
		return flag;
	}

	@Override
	public boolean setFileInfoUpload(Map<String, Object> map) throws Exception {
		
		boolean flag = false;
		
		try{
			
			String target = CommonUtil.isNull(map.get("target"));
			
			int file_sort = attachDao.getAttachSortSeq(map);
			map.put("FILE_SORT", file_sort);
			
			map.put("FILE_NM", CommonUtil.isNull(map.get("FILE_NM")));
			map.put("FILE_SIZE", CommonUtil.isNull(map.get("FILE_SIZE")));
			map.put("TRANS_GB", target);
			
			Map<String, Object> rMap = new HashMap<String, Object>();
			rMap = attachDao.setFileInfoUpload(map);
			
			String r_code = CommonUtil.isNull(rMap.get("r_code"));

			logger.info("# AttachServiceImpl | setFileInfoUpload | r_code:"+r_code);
			
		}catch(Exception e){
			throw e;
		}
		return flag;
	}
	
	@Override
	public Map setFileInfoUpload2(Map<String, Object> map) throws Exception {
		
		boolean flag = false;
		Map<String, Object> rMap = new HashMap<String, Object>();
		try{
			
			String target = CommonUtil.isNull(map.get("target"));
			
			int file_sort = attachDao.getAttachSortSeq(map);
			map.put("FILE_SORT", file_sort);
			
			map.put("FILE_NM", CommonUtil.isNull(map.get("FILE_NM")));
			map.put("FILE_SIZE", CommonUtil.isNull(map.get("FILE_SIZE")));
			map.put("TRANS_GB", target);
			
			rMap = attachDao.setFileInfoUpload(map);
			
			String r_code = CommonUtil.isNull(rMap.get("r_code"));

			logger.info("# AttachServiceImpl | setFileInfoUpload | r_code:"+r_code);
			
		}catch(Exception e){
			throw e;
		}
		return rMap;
	}

	/*
	 * (non-Javadoc)
	 * @see com.ghayoun.works.service.AttachService#getAttachUploadList(java.util.Map)
	 * 파일 서버로 업로드
	 * - 업로드 대상 내역
	 */
	@Override
	public List<AttachBean> getAttachTransList(Map<String, Object> map) throws Exception {
		
		return attachDao.getAttachTransList(map);
	}
	
	/*
	 * (non-Javadoc)
	 * @see com.ghayoun.works.service.AttachService#setAttachFileTransStatusUpdate(java.util.Map)
	 * 파일 send, recevie 상태 처리
	 */
	@Override
	public int setAttachFileTransStatusUpdate(Map<String, Object> map) throws Exception {
		
		int result = 0;
		
		try{
			
			result = attachDao.setAttachFileTransStatusUpdate(map);
			
		}catch(Exception e){
			throw e;
		}
		
		return result;
	}
	
	/*
	 * (non-Javadoc)
	 * @see com.ghayoun.works.service.AttachService#setAttachTransStatusUpdate(java.util.Map)
	 * 파일 전송 등록 완료 처리
	 */
	@Override
	public Map<String, String> setAttachTransStatusUpdate(Map<String, Object> map) throws Exception{
		
		int result = 0;
		Map<String, String> paramMap = new HashMap<String, String>();
		
		try{
			
			map.put("FILE_TRANS_FINISH", "01");		//등록완료 처리
			
			result = attachDao.setAttachTransStatusUpdate(map);
			if(result > 0){
				paramMap.put("r_code", "1");
				paramMap.put("r_msgcode", "DEBUG.01");
				
			}else{
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
			
		}catch(Exception e){
			throw e;
		}
		
		return paramMap;
	}

	/*
	 * (non-Javadoc)
	 * @see com.ghayoun.works.service.AttachService#setAttachTrans(java.util.Map)
	 * 원격지에 파일 전송
	 */
	// vidtem : 전송
	@Override
	public Map<String, String> setAttachTrans(Map<String, Object> map) throws Exception {
		
		logger.debug("start upload");
		
		Map<String, String> paramMap = new HashMap<String, String>();
		List<Map<String, String>> listFiles = null;
		Map<String, String> mapFiles = null;
		String strTransGb = CommonUtil.isNull(map.get("strTransGb"));

		try{
			String filePath = "";
			
			if(strTransGb.equals("01")) {
				filePath = CommonUtil.getMessage("file.transfile.dir");
			}else{
				filePath = CommonUtil.getMessage("file.upload.dir");
			}
			
			//map.put("FILE_PATH", filePath);
						
			String ser_trans_gb = "";
			String file_seq = CommonUtil.isNull(map.get("FILE_SEQ"));
			List<AttachBean> transList = attachDao.getTargetTransList(map);

			String sendInfo = String.format("filePath[%s], file_seq[%s], transListsize[%d]", filePath, file_seq, transList.size());
			logger.debug(sendInfo);
						
			if(transList != null && transList.size() > 0){
				
				logger.debug("start trans");
				
				listFiles = new ArrayList<Map<String, String>>();
				
				//암호화된 파일 복호화 처리
				//File del_file = new File(filePath+"/Temp/"+file_seq);
				//if(del_file.exists()){
					//FileHandler.dirAllDelete(filePath+"/Temp/"+file_seq, "N");		//기 복호화 파일 또는 디렉토리가 있으면 삭제
				//}
				
				map.put("FILE_ENC", "Y");
				map.put("SEND", "Y");
				
				//vidtem : 폴더를 미리 꼭 만들자!!!!!!!
				//String enc_path = filePath+"/Encrypt";
				//logger.debug("enc_path["+enc_path+"]");
				//SecurFile secureFile = new SecurFile(enc_path);
				
				for(AttachBean transBean : transList) {
					
					ser_trans_gb = transBean.getSer_trans_gb();
					
					String file_name = transBean.getFile_name();
					String file_dir = transBean.getFile_dir();
					String recevie_cd = transBean.getRecevie_cd();
					
					//String enc_file_dir = CommonUtil.getDirReplace(enc_path+"/"+file_seq+"/"+recevie_cd+file_dir);
					//String ext_file_dir = CommonUtil.getDirReplace(filePath+"/Temp/"+file_seq+"/"+recevie_cd+file_dir);
					//logger.debug("enc_file_dir=======>"+enc_file_dir);
					//logger.debug("ext_file_dir=======>"+ext_file_dir);
					
					//File file = new File(ext_file_dir);
					//if(!file.exists()){
						//file.mkdirs();
					//}
					
					//String in_file = enc_file_dir+"/"+file_name;
					//String ou_file = ext_file_dir+"/"+file_name;
					//logger.debug("in_file=====>"+in_file);
					//logger.debug("out_file=====>"+ou_file);
					
					//암호화된 파일 복호화 처리
					//try{
						//secureFile.decrypt(new File(in_file), new File(ou_file));
					//}
					//catch(Exception e){
						//logger.error("전송파일 복호화 처리 오류 : ", e);
					//}
						
					logger.info("ser_trans_gb : "+ser_trans_gb);

					mapFiles = new HashMap<String, String>();
					
					mapFiles.put("FILE_SEQ", 				transBean.getFile_seq());
					mapFiles.put("FILE_SORT", 				transBean.getFile_sort());
					mapFiles.put("FILE_NAME", 				transBean.getFile_name());
					mapFiles.put("FILE_DIR", 				transBean.getFile_dir()); //RECEVIE_DIR
					mapFiles.put("SER_IP", 					transBean.getSer_ip());
					mapFiles.put("SER_ID", 					transBean.getSer_id());
					mapFiles.put("SER_PW", 					transBean.getSer_pw());
					mapFiles.put("SER_PORT",	 			transBean.getSer_port());
					mapFiles.put("SER_TRANS_GB", 			transBean.getSer_trans_gb());
					mapFiles.put("SEND_TRANS_STATUS", 		transBean.getSend_trans_status());
					mapFiles.put("RECEVIE_TRANS_STATUS", 	transBean.getRecevie_trans_status());
					mapFiles.put("RECEVIE_CD", 				transBean.getRecevie_cd());
					mapFiles.put("FILE_PATH", 				filePath);
					mapFiles.put("RECEVIE_DEF_DIR", 		transBean.getRecevie_def_dir());
					mapFiles.put("RECEVIE_DIR", 			transBean.getRecevie_dir());
					mapFiles.put("SVR_FILE_PATH", 			transBean.getSvr_file_path());
					mapFiles.put("AGENT_FILE_PATH", 		transBean.getAgent_file_path());
					mapFiles.put("RECEVIE_OWNER", 			transBean.getRecevie_owner());
					mapFiles.put("FILE_PERMISSION", 		transBean.getFile_permission());
					mapFiles.put("strTransGb", 				strTransGb);
					
					listFiles.add(mapFiles);
				}
				
				if(listFiles != null && listFiles.size() > 0) {
					
					ser_trans_gb = "02";
					
					if(ser_trans_gb.compareToIgnoreCase("00") == 0) {
						logger.info("ftp 업로드");
						FtpUtil ftp = new FtpUtil();
						ftp.ftpRemoteTrans(listFiles);
					}
					else if(ser_trans_gb.compareToIgnoreCase("01") == 0) {
						logger.info("sftp 업로드");
						SftpUtil sftp = new SftpUtil();
						sftp.sFtpRemoteTrans(listFiles);
					}
					else {
						logger.info("agent 업로드");
						FileTransComp transComp = new FileTransComp();
						transComp.excuteUploadFiles(listFiles);
					}
				}
				
			}
			for (Map<String, String> delMap : listFiles) {
			    // 1) 맵에서 경로 꺼내기
			    String svrFilePath = (String) delMap.get("SVR_FILE_PATH");
			    System.out.println("svrFilePath : " + svrFilePath);
			    // 2) basePath 부분 제거 → "20250915202514/busanbank/backup/fileworks/"
			    String remain = svrFilePath.substring(filePath.length());
			    System.out.println("remain : " + remain);
			    // 3) 첫 디렉토리만 추출 → "20250915202514"
			    String firstDir = remain.split("/")[1];
			    System.out.println("firstDir : " + firstDir);
			    // 4) 삭제 대상 경로 완성
			    String deleteTarget = filePath + "/" + firstDir;
			    System.out.println("deleteTarget : " + deleteTarget);
				//파일전송이 끝나면 NAS에 있는 임시파일 삭제
				FileHandler.dirAllDelete(deleteTarget, "Y");
				FileHandler.deleteFile(filePath + "/" + firstDir+".zip");
			}
			
			// 전송 호출 결과가 void 이므로 리턴이 없음.
			// 해당 로직 종료 후 catch 문으로 안가면 일단 정상으로 간주해 본다. (2021.09.22. 강명준)
			paramMap.put("r_code", "1");
			paramMap.put("r_msg", "DEBUG.01");
			
		}
		catch(Exception e){
			e.printStackTrace();
			logger.error("error : ", e);
			throw e;
		}
		
		return paramMap;
	}

	/* 받은파일 내역 - Pc->Pc, Server->Pc
	 * (non-Javadoc)
	 * @see com.ghayoun.works.service.AttachService#getUserRecevieList(java.util.Map)
	 */
	@Override
	public List<AttachBean> getUserRecevieList(Map<String, Object> map) {
		
		return attachDao.getUserRecevieList(map);
	}

	@Override
	public List<AttachBean> getUserRecevieFileList(Map<String, Object> map) {
		
		return attachDao.getUserRecevieFileList(map);
	}

	@Override
	public List<AttachBean> getAttachFileExtList(Map<String, Object> map) {
		
		return attachDao.getAttachFileExtList(map);
	}

	@Override
	public List<ServerBean> getServerConnectInfo(Map<String, Object> map) {
		
		return attachDao.getServerConnectInfo(map);
	}

	@Override
	public int setAttachFileDownInsert(Map<String, Object> map) {
		
		int seq = attachDao.getAttachFileDownMaxSeq(map);
		if(seq > 0){
			map.put("DOWN_SORT", seq);
		}
		
		return attachDao.setAttachFileDownInsert(map);
		
	}

	@Override
	public int setfileTransFailInsert(Map<String, Object> map) {
		
		return attachDao.setfileTransFailInsert(map);
	}

	@Override
	public int setfileApprovalStateUpdate(Map<String, Object> map) {
		
		return attachDao.setfileApprovalStateUpdate(map);
	}

	@Override
	public Map<String, String> setFileTransCopy(Map<String, Object> map, HttpServletRequest req) throws Exception{
		
		Map<String, String> paramMap = new HashMap<String, String>();
		try{
			
			String user_ip = CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP"));
			String file_seq = CommonUtil.isNull(attachDao.getAttachSeq());
			map.put("NEW_FILE_SEQ", file_seq);
			map.put("INS_USER_IP", user_ip);
			
			int result = attachDao.setFileTransCopy(map);
			logger.debug("result1=====>"+result);
			if(result > 0){
				result = 0;
				result = attachDao.setFileTransInfoCopy(map);
				logger.debug("result2========>"+result);
				if(result > 0){
					paramMap.put("FILE_SEQ", file_seq);
					paramMap.put("r_code", "1");
					paramMap.put("r_msgcode", "DEBUG.01");
				}else{
					paramMap.put("r_code", "-1");
					paramMap.put("r_msgcode", "ERROR.01");
				}
			}else{
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
		}catch(Exception e){
			e.getMessage();
		}
		
		return paramMap;
	}

	@Override
	public List<AttachBean> getFileCopyList(Map<String, Object> map) {
		
		return attachDao.getFileCopyList(map);
	}

	@Override
	public Map<String, String> setFileTransInfoDown(Map<String, Object> map, HttpServletRequest req) throws Exception {
		
		// vidtem 다운로드
		logger.debug("start download");
		
		Map<String, String> paramMap = new HashMap<String, String>();
		List<Map<String, String>> map_list = new ArrayList<Map<String,String>>();
		Map<String, String> hashMap = null;
		boolean success = false;
		
		try{
			
			String v_file_seq = "";
			String[] file_seq = req.getParameterValues("FILE_SEQ");
			String[] file_sort = req.getParameterValues("FILE_SORT");
			String[] file_nm = req.getParameterValues("NEW_FILE_NM");
			String[] file_dir = req.getParameterValues("NEW_FILE_DIR");
			String[] send_dir = req.getParameterValues("NEW_SEND_DIR");
			String[] send_cd = req.getParameterValues("SEND_CD");
			String[] send_ip = req.getParameterValues("SEND_IP");
			String port = "";
			String ser_trans_gb = "";
			
			logger.debug("trans_gb===============>"+CommonUtil.isNull(map.get("trans_gb")));
			paramMap.put("PROC",CommonUtil.isNull(map.get("PROC")));
			
			if(file_seq.length > 0){
				for(int i=0;i<file_sort.length;i++){
			
					hashMap = new HashMap<String, String>();
					hashMap.put("FILE_NM", file_nm[i]);
					hashMap.put("FILE_DIR", file_dir[i]);
					hashMap.put("SEND_DIR", send_dir[i]);
					hashMap.put("FILE_SEQ", file_seq[i]);
					hashMap.put("FILE_SORT", file_sort[i]);
					hashMap.put("SEND_CD", send_cd[i]);
					hashMap.put("SEND_IP", send_ip[i]);
					
					map_list.add(hashMap);
					
					//파일정보 업데이트(이름,경로,보내는곳)
					attachDao.setFileTransDownInfoUpdate(hashMap);
				}
				
				map.put("SER_SEQ", send_cd[0]);
				List<ServerBean> server_info = serverDao.getServerConnectInfo2(map);
				if(server_info.size() > 0){
					port = server_info.get(0).getSer_port();
					
					map.put("host", server_info.get(0).getSer_ip());
					map.put("port", server_info.get(0).getSer_port());
					map.put("user_id", server_info.get(0).getSer_id());
					map.put("user_pw", server_info.get(0).getSer_pw());
					ser_trans_gb = CommonUtil.isNull(server_info.get(0).getSer_trans_gb());
				}
				
				//if(port.equals("21")){
				if(ser_trans_gb.equals("00")){
					CkFtp2 ftp = null;
					FtpUtil ftpUtil = new FtpUtil();
					
					try{
						
						ftp = ftpUtil.ftpConnecting(map);
						success = ftp.get_IsConnected();
						logger.debug("#AttachServiceImpl|setFileTransInfoDown|Connection success:"+success);
						
						if(success == true){
							paramMap = ftpUtil.getFtpRemoteFileDown(map, ftp, map_list);
						}else{
							paramMap.put("r_code", "-1");
							paramMap.put("r_msgcode", "ERROR.01");
							return paramMap;
						}
						
					}catch(Exception e){
						paramMap.put("r_code", "-1");
						paramMap.put("r_msgcode", "ERROR.01");
					}finally{
						try{ if(success== true) ftpUtil.ftpConnectionClose(ftp); } catch(Exception e){}
					}
				//}else if(port.equals("22")){
				}else if(ser_trans_gb.equals("01")){	
					CkSFtp sftp = null;
					SftpUtil sftpUtil = new SftpUtil();
					try{
						sftp = sftpUtil.sftpConnecting(map);		// sftp connection
						success = sftp.get_IsConnected();
						logger.debug("#AttachServiceImpl|setFileTransInfoDown|Connection success:"+success);
						
						if(success == true){
							paramMap = sftpUtil.getSftpRemoteFileDown(map, sftp, map_list);
						}else{
							
							paramMap.put("r_code", "-1");
							paramMap.put("r_msgcode", "ERROR.01");
							
							return paramMap;
						}
						
					}catch(Exception e){
						
						paramMap.put("r_code", "-1");
						paramMap.put("r_msgcode", "ERROR.01");
					}finally{
						try{ if(success== true) sftpUtil.sftpConnectionClose(sftp); } catch(Exception e){}
					}
					
				}
				
			}else{
				
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
				return paramMap;
			}
				
		}catch(Exception e){
			
			paramMap.put("r_code", "-1");
			paramMap.put("r_msgcode", "ERROR.01");
		}
		
		return paramMap;
	}

	@Override
	public int setFileTransInfoUpdate(Map<String, Object> map) throws Exception {
		
		return attachDao.setFileTransInfoUpdate(map);
	}

	@Override
	public int setFileTransUpdate(Map<String, Object> map) {
		
		return attachDao.setFileTransUpdate(map);
	}
	
	@Override
	public int fileTransInfoUpdate(Map<String, Object> map) throws Exception {
		
		return attachDao.fileTransInfoUpdate(map);
	}

	@Override
	public Map<String, String> setFileTransReserveInsert(Map<String, Object> map) {
		
		Map<String, String> paramMap = new HashMap<String, String>();
		
		try{
			
			String schd_seq = CommonUtil.isNull(attachDao.getFileTransReserveSeq());
			if(!schd_seq.equals("") && !schd_seq.equals("0")){
				
				map.put("SCHD_SEQ", schd_seq);
				map.put("SCHD_PROC_STATUS", "02");
								
				Map<String, Object> rMap = new HashMap<String, Object>();
				rMap = attachDao.setFileTransReserveInsert(map);
				String r_code = CommonUtil.isNull(rMap.get("r_code"));
								
				if(r_code.equals("1")){
					map.put("RESERVE_TRANS_YN", "Y");
					attachDao.setFileTransReserveYnUpdate(map);
					
					paramMap.put("r_code", "1");
					paramMap.put("r_msgcode", "DEBUG.01");
				}else{
					paramMap.put("r_code", "-1");
					paramMap.put("r_msgcode", "ERROR.01");
				}
				
			}else{
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
			
		}catch(Exception e){
			paramMap.put("r_code", "-1");
			paramMap.put("r_msgcode", "ERROR.01");
		}
		
		return paramMap;
	}

	@Override
	public Map<String, String> setFileTransReserveDelete(Map<String, Object> map) {
		
		Map<String, String> paramMap = new HashMap<String, String>();
		
		try{
			
			String file_seq = CommonUtil.isNull(map.get("FILE_SEQ"));
			if(!file_seq.equals("")){
				int result = attachDao.setFileTransReserveDelete(map);
				
				if(result > 0){
					map.put("RESERVE_TRANS_YN", "N");
					attachDao.setFileTransReserveYnUpdate(map);
					
					paramMap.put("r_code", "1");
					paramMap.put("r_msgcode", "DEBUG.01");
				}else{
					paramMap.put("r_code", "-1");
					paramMap.put("r_msgcode", "ERROR.01");
				}
				
			}else{
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
			
		}catch(Exception e){
			paramMap.put("r_code", "-1");
			paramMap.put("r_msgcode", "ERROR.01");
		}
		
		return paramMap;
	}

	@Override
	public List<AttachBean> getFileTransReserveList(Map<String, Object> map) {
		
		return attachDao.getFileTransReserveList(map);
	}

	@Override
	public void setFileTransReserveSend(Map<String, Object> map) {
		
		// vidtem FileSend
		boolean success = false;
		
		try{
			
			String filePath = CommonUtil.getMessage("file.upload.dir");
			List<AttachBean> send_grp_list = attachDao.getFileTransReserveSendGroupList(map);		//대상 그룹 리스트
			
			if(send_grp_list.size() > 0){
				
				for(int i=0;i<send_grp_list.size();i++){
					AttachBean grp_bean = send_grp_list.get(i);
					
					String grp_file_seq = grp_bean.getFile_seq();
					String grp_recevie_cd = grp_bean.getRecevie_cd();
					String grp_schd_seq = grp_bean.getSchd_seq();
					String port = "";
					String ser_trans_gb = "";
					
					map.put("SER_SEQ", grp_recevie_cd);
					map.put("SCHD_SEQ", grp_schd_seq);
					
					List<ServerBean> server_info = serverDao.getServerConnectInfo2(map);
					
					if(server_info.size() > 0){
						port = server_info.get(0).getSer_port();
						
						map.put("host", server_info.get(0).getSer_ip());
						map.put("port", server_info.get(0).getSer_port());
						map.put("user_id", server_info.get(0).getSer_id());
						map.put("user_pw", server_info.get(0).getSer_pw());
						ser_trans_gb = CommonUtil.isNull(server_info.get(0).getSer_trans_gb());
						
					}
					
					map.put("FILE_SEQ", grp_file_seq);
					List<AttachBean> send_list = attachDao.getFileTransReserveSendList(map);
					
					//기 복호화 파일 또는 디렉토리가 있으면 삭제
					File del_file = new File(filePath+"/Temp/"+grp_file_seq);
					if(del_file.exists()){
						FileHandler.dirAllDelete(filePath+"/Temp/"+grp_file_seq, "N");
					}
					
					//암호화된 파일 복호화 처리
					if(send_list != null && send_list.size() > 0){
						
						String enc_path = filePath+"/Encrypt";
						SecurFile sf = new SecurFile(enc_path);
						
						for(int j=0;j<send_list.size();j++){
							AttachBean bean = send_list.get(j);
							
							String file_nm = bean.getFile_nm();
							String file_dir = bean.getFile_dir();
							
							String enc_file_dir = enc_path+"/"+grp_file_seq+file_dir;
							String ext_file_dir = filePath+"/Temp/"+grp_file_seq+file_dir;
							
							//복호화 디렉토리 생성
							File file = new File(ext_file_dir);
							if(!file.exists()){
								file.mkdirs();
							}
							
							String in_file = enc_file_dir+"/"+file_nm;
							String ou_file = ext_file_dir+"/"+file_nm;
							
							//복호화
							try{
								sf.decrypt(new File(in_file), new File(ou_file));
							}catch(Exception e){
								
							}
						}
					}
					
					//여기에 FTP 전송 메소드
					//if(port.equals("21")){
					if(ser_trans_gb.equals("00")){	
						
						CkFtp2 ftp = null;
						FtpUtil ftpUtil = new FtpUtil();
						ftp = ftpUtil.ftpConnecting(map);			// FTP Connection
						success = ftp.get_IsConnected();
						logger.debug("#setFileTransReserveSend | FTP Connection success:"+success);
						
						if(success == true){
							
							ftpUtil.setReserveFtpRemoteUpload(map, ftp, send_list);
							
						}
						
					
					//여기에 sFTP 전송 메소드
					//}else if(port.equals("22")){
					}else if(ser_trans_gb.equals("01")){	
						
						CkSFtp sftp = null;
						SftpUtil sftpUtil = new SftpUtil();
						
						sftp = sftpUtil.sftpConnecting(map);		// sFTP Connection
						success = sftp.get_IsConnected();
						logger.debug("#setFileTransReserveSend | sFTP Connection success:"+success);
						
						if(success == true){
							sftpUtil.setReserveSftpRemoteUpload(map, sftp, send_list);
						}
						
					}
					
					
					logger.debug("최종삭제 디렉토리:"+filePath+"/Temp/"+grp_file_seq);
					
					//전송 완료 후 복호화 파일 및 디렉토리 삭제
					//디렉토리에 파일 삭제 (파일기본디렉토리+코드)
					FileHandler.multiFileDelete3(send_list, filePath+"/Temp/"+grp_file_seq);
					
					//디렉토리 삭제
					FileHandler.dirDelete(filePath+"/Temp/"+grp_file_seq);
					
					//압축해제 디렉토리 삭제
					FileHandler.dirAllDelete(filePath+"/Temp/Extract/"+grp_file_seq, "Y");
				}
				
			}
			
		}catch(Exception e){
			e.getMessage();
		}
		
	}


	@Override
	public String getFileTransReserveYn(Map<String, Object> map) {
		
		return attachDao.getFileTransReserveYn(map);
	}


	@Override
	public int setFileTransSchdStatusUpdate(Map<String, Object> map) {
		
		return attachDao.setFileTransSchdStatusUpdate(map);
	}


	@Override
	public List<AttachBean> getFileTransFailList(Map<String, Object> map) {
		
		map.put("STRT_DT", CommonUtil.isNull(map.get("strt_dt")));
		map.put("END_DT", CommonUtil.isNull(map.get("end_dt")));
		
		return attachDao.getFileTransFailList(map);
	}


//	vidtem 재전송
	@Override
	public Map<String, String> setReTransSend(Map<String, Object> map) {
		
		Map<String, String> paramMap = new HashMap<String, String>();
		boolean success = false;
		
		try{
			
			String file_path = CommonUtil.getMessage("file.upload.dir");
			String recevie_cd = CommonUtil.isNull(map.get("RECEVIE_CD"));
			String file_seq = CommonUtil.isNull(map.get("FILE_SEQ"));
			String file_sort = CommonUtil.isNull(map.get("FILE_SORT"));
			String file_nm = CommonUtil.isNull(map.get("FILE_NM"));
			String file_dir = CommonUtil.isNull(map.get("FILE_DIR"));
			
			String[] arr_file_seq = file_seq.split("[|]");
			String[] arr_file_sort = file_sort.split("[|]");
			String[] arr_file_nm = file_nm.split("[|]");
			String[] arr_file_dir = file_dir.split("[|]");
			String[] arr_recevie_cd = recevie_cd.split("[|]");
			
			for(int iCnt=0; iCnt <arr_recevie_cd.length; iCnt++) {
				
				String port = "";
				String ser_trans_gb = "";
				
				//서버 접속 정보를 가져온다
				map.put("SER_SEQ", arr_recevie_cd[iCnt]);
				List<ServerBean> server_info = serverDao.getServerConnectInfo2(map);
				
				if(server_info.size() > 0){
					port = server_info.get(0).getSer_port();
					
					map.put("host", server_info.get(0).getSer_ip());
					map.put("port", server_info.get(0).getSer_port());
					map.put("user_id", server_info.get(0).getSer_id());
					map.put("user_pw", server_info.get(0).getSer_pw());
					ser_trans_gb = CommonUtil.isNull(server_info.get(0).getSer_trans_gb());
					
				}
				
				//암호화된 파일 복호화
				String enc_path = file_path+"/Encrypt";
				SecurFile securFile = new SecurFile(enc_path);
				
				String enc_file_dir = enc_path+"/"+arr_file_seq[iCnt]+"/"+arr_recevie_cd[iCnt]+arr_file_dir[iCnt];
				String ext_file_dir = file_path+"/Temp/"+arr_file_seq[iCnt]+"/"+arr_recevie_cd[iCnt]+arr_file_dir[iCnt];
				
				//복호화 디렉토리 생성
				File file = new File(ext_file_dir);
				if(!file.exists()){
					file.mkdirs();
				}
				
				String sInfile = enc_file_dir+"/"+arr_file_nm[iCnt];
				String sOtfile = ext_file_dir+"/"+arr_file_nm[iCnt];
				
				//복호화
				try{
					logger.info(String.format("복호화 파일 정보 (%s) (%s)", sInfile, sOtfile));
					securFile.decrypt(new File(sInfile), new File(sOtfile));
				}
				catch(Exception e){
					logger.debug("복호화 오류");
					logger.error("error : ", e);
					e.printStackTrace();
				}
				
				ser_trans_gb = "02";
				
				if(ser_trans_gb.equals("00")){
					CkFtp2 ftp = null;
					FtpUtil ftpUtil = new FtpUtil();
					ftp = ftpUtil.ftpConnecting(map);			// FTP Connection
					success = ftp.get_IsConnected();
					logger.debug("FTP Connection success:"+success);
					
					if(success == true){
						paramMap = ftpUtil.setReTransFtpRemoteUpload(map, arr_file_seq[iCnt], arr_file_sort[iCnt], arr_file_nm[iCnt], arr_file_dir[iCnt], arr_recevie_cd[iCnt],ftp);
					}
					else{
						
						//실패내용 등록
						map.put("FAIL_INFO", "Connection Fail.");
						map.put("SER_SEQ", arr_recevie_cd[iCnt]);
						this.setfileTransFailInsert(map);
						
						paramMap.put("r_code", "1");
						paramMap.put("r_msgcode", "ERROR.40");
					}
					
				}
				else if(ser_trans_gb.equals("01")){
					
					CkSFtp sftp = null;
					SftpUtil sftpUtil = new SftpUtil();
					
					sftp = sftpUtil.sftpConnecting(map);		// sFTP Connection
					success = sftp.get_IsConnected();
					logger.debug("sFTP Connection success:"+success);
					
					if(success == true){
						paramMap = sftpUtil.setReTransSttpRemoteUpload(map, arr_file_seq[iCnt], arr_file_sort[iCnt], arr_file_nm[iCnt], arr_file_dir[iCnt], arr_recevie_cd[iCnt], sftp);
					}
					else{
						//실패내용 등록
						map.put("FAIL_INFO", "Connection Fail.");
						map.put("SER_SEQ", arr_recevie_cd[iCnt]);
						this.setfileTransFailInsert(map);
						
						paramMap.put("r_code", "1");
						paramMap.put("r_msgcode", "ERROR.40");
					}
				}
				else {
					logger.info(String.format("Agentfh 재전송 시작 (SEQ-%s)", file_seq));
					FileTransComp fileTransComp = new FileTransComp();
					paramMap = fileTransComp.excuteRetransFiles(map, arr_file_seq[iCnt], arr_file_sort[iCnt], arr_file_nm[iCnt], arr_file_dir[iCnt], arr_recevie_cd[iCnt]);
				}
				
				logger.debug("filePath===>"+file_path+"/Temp/"+arr_file_seq[iCnt]+"/"+arr_recevie_cd[iCnt]+arr_file_dir[iCnt]+"/"+arr_file_nm[iCnt]);
				//복호화 파일 삭제
				File file2 = new File(file_path+"/Temp/"+arr_file_seq[iCnt]+"/"+arr_recevie_cd[iCnt]+arr_file_dir[iCnt]+"/"+arr_file_nm[iCnt]);
	        	if(file2.exists()){
	        		file2.delete();
	        	}
	        	//디렉토리 삭제
				FileHandler.dirDelete(file_path+"/Temp/"+arr_file_seq[iCnt]);
			}
		}
		catch(Exception e){
			logger.error("재전송 중 오류 발생");
			logger.error("error : ", e);
			e.printStackTrace();
		}
		
		return paramMap;
	}
	
	@Override
	public List<AttachBean> getFileTransFailInfo(Map<String, Object> map) {
		
		return attachDao.getFileTransFailInfo(map);
	}


	@Override
	public void setExpiringFileDel(Map<String, Object> map) {
		
		List<AttachBean> list = null;
		
		try{
			
			String file_expire 	= CommonUtil.getCustomCodeSV("FT_FILE_DATE");
			String file_path 	= "";

			map.put("DT", file_expire);			//삭제대상 현재일 기준
			list = attachDao.getExpiringFileList(map);
			
			if(list.size() > 0){
				for(AttachBean bean : list){
										
					String file_seq 	= CommonUtil.isNull(bean.getFile_seq());
					String file_sort 	= CommonUtil.isNull(bean.getFile_sort());
					String user_cd 		= CommonUtil.isNull(bean.getUser_cd());
					String file_dir 	= CommonUtil.isNull(bean.getFile_dir());
					String file_nm 		= CommonUtil.isNull(bean.getFile_nm());
					String recevie_cd 	= CommonUtil.isNull(bean.getRecevie_cd());
					String trans_gb 	= CommonUtil.isNull(bean.getTrans_gb());
					String send_cd 		= CommonUtil.isNull(bean.getSend_cd());
					String send_def_dir	= CommonUtil.isNull(bean.getSend_def_dir());
					String svr_file_path= CommonUtil.isNull(bean.getSvr_file_path());
					
					if(trans_gb.equals("01")) {
						file_path 		= CommonUtil.getMessage("file.transfile.dir");
					}else if(trans_gb.equals("03")){
						file_path 		= CommonUtil.getMessage("file.download.dir");
					}else {
						file_path 		= CommonUtil.getMessage("file.upload.dir");
					}

					map.put("FILE_SEQ", 		file_seq);
					map.put("FILE_SORT", 		file_sort);
					map.put("USER_CD", 			user_cd);
					map.put("PROC", 			"BATCH");
					map.put("TRANS_GB", 		trans_gb);
					map.put("SVR_FILE_PATH", 	svr_file_path);
					
					// 파일메인 업데이트
					attachDao.setFileDel(map);
					
					// 파일상세 업데이트
					attachDao.setFileInfoDel(map);
					
					map.put("FILE_DIR", file_dir);
					map.put("FILE_NM", 	file_nm);
					
					// 기본 디렉토리
					if(trans_gb.equals("01")) {
						map.put("FILEPATH", CommonUtil.getDirReplace(file_path+"/"+file_seq+"/"+recevie_cd));
					}else if(trans_gb.equals("03")){
						map.put("FILEPATH", CommonUtil.getDirReplace(file_path+"/"+file_seq+"/"+send_cd+"/"+send_def_dir));
					}else {
						map.put("FILEPATH", CommonUtil.getDirReplace(file_path+"/"+file_seq+"/"+recevie_cd));
					}
					
					logger.info("ExpiringFileDel Path : " + map.get("FILEPATH"));
					
					// 원본파일 삭제
					FileHandler.singleFileDelete(map);
					
					// 디렉토리 삭제
					FileHandler.dirDelete(CommonUtil.getDirReplace(file_path+"/"+file_seq));
				
					// 압축파일 삭제
					FileHandler.singleFileDelete2(file_path + "/" + file_seq + ".zip");
				}
			}
			
		}catch(Exception e){
			e.getMessage();
		}
	}
	
	
	
	@Override
	public Map<String, String> setOneFileDelAll(Map<String, Object> map, HttpServletRequest req) throws Exception {
		
		Map<String, String> paramMap = new HashMap<String, String>();
		
		try{
			String trans_gb 	= CommonUtil.isNull(map.get("TRANS_GB"));
			String filePath 	= "";
			if(trans_gb.equals("01")) {
				filePath 		= CommonUtil.getMessage("file.transfile.dir");
			}else if(trans_gb.equals("03")){
				filePath 		= CommonUtil.getMessage("file.download.dir");
			}else {
				filePath 		= CommonUtil.getMessage("file.upload.dir");
			}
			
			String user_cd 		= CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD"));
			String file_seq 	= CommonUtil.isNull(map.get("FILE_SEQ"));
			String file_nm 		= "";
			String file_dir 	= "";
			String recevie_cd	= "";
			String svr_file_path= "";
			
			map.put("USER_CD", user_cd);
			
			paramMap.put("FILE_SEQ", 	file_seq);
			paramMap.put("PROC", 		CommonUtil.isNull(map.get("PROC")));
			
			List<AttachBean> list = attachDao.getAttachInfoDetail(map);
			
			if(list.size() > 0){
				file_nm 		= list.get(0).getFile_nm();
				file_dir 		= list.get(0).getFile_dir();
				recevie_cd 		= list.get(0).getRecevie_cd();
				svr_file_path 	= list.get(0).getSvr_file_path();
				if(trans_gb.equals("03")) {
					map.put("FILEPATH", filePath+"/"+file_seq);
				}else{
					map.put("FILEPATH", filePath+"/"+file_seq+"/"+recevie_cd);
				}
				map.put("FILE_DIR", file_dir);
				map.put("FILE_NM", 	file_nm);
				map.put("SVR_FILE_PATH", 	svr_file_path);
				
				int result = attachDao.setFileInfoDelAll(map);
				
				if(result > 0){
					
					//디렉토리에 파일 삭제 (파일기본디렉토리+코드)
					boolean flag = FileHandler.singleFileDelete(map);
					boolean flag2 = false;
					if(flag == true){
						//디렉토리 삭제 (파일이 없을경우)
						if(trans_gb.equals("03")) {
							flag2 = FileHandler.dirDelete(CommonUtil.getDirReplace(filePath+"/"+file_seq));
						}else{
							flag2 = FileHandler.dirDelete(CommonUtil.getDirReplace(filePath+"/"+file_seq+"/"+recevie_cd));
						}
					}
					logger.debug("flag2===========>"+flag2);
					paramMap.put("r_code", "1");
					paramMap.put("r_msgcode", "DEBUG.01");
				}
			}else{
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.01");
			}
			
		}catch(Exception e){
			throw e;
		}
		
		return paramMap;
	}
	
	 @Override
	public int setFileApprovalViewYn(Map<String, Object> map) {
		
		return attachDao.setFileApprovalViewYn(map);
	}

	@Override
	public int getFileApprovalViewYnCnt(Map<String, Object> map) {
		
		return attachDao.getFileApprovalViewYnCnt(map);
	}
	
	@Override
	public void getExpiringList(Map<String, Object> map) {
		
		List<AttachBean> list = null;
		
		try{
			
			HttpServletRequest request = null;
			String file_expire = CommonUtil.getMessage("FILE.EXPIRE.DATE");;
			int expire_dt = 0;
			expire_dt = Integer.parseInt(file_expire)-1;		//만기 하루전
			
			map.put("DT", expire_dt);
			list = attachDao.getExpiringList(map);
			logger.debug("#BatchExpiringFileNoticeProc | list :"+list.size());
			
			if(list.size() > 0){
				for(int i=0;i<list.size();i++){
					AttachBean bean = list.get(i);
					
					String user_id = CommonUtil.isNull(bean.getUser_id());
					String doc_title = CommonUtil.isNull(bean.getDoc_title());
					String doc_cd = CommonUtil.isNull(bean.getDoc_cd());
					
					String msg = "'"+doc_title+"'"+" 로 등록된 파일이 내일 삭제 예정입니다.";
					logger.debug("msg:["+user_id+"]"+msg);
					
					//MessengerSend.send(request, user_id, msg);
				}
			}
			
		}catch(Exception e){
			e.getMessage();
		}
	}
	
	@Override
	public List<AttachBean> getAdminAttachList(Map<String, Object> map) {
		
		String strt_dt = CommonUtil.isNull(map.get("strt_dt"));
		String end_dt = CommonUtil.isNull(map.get("end_dt"));
		String search_type = CommonUtil.isNull(map.get("search_type"));
		String search_word = CommonUtil.isNull(map.get("search_word"));
		
		map.put("STRT_DT", strt_dt);
		map.put("END_DT", end_dt);
		map.put("SEARCH_TYPE", search_type);
		map.put("SEARCH_WORD", search_word);
		
		return attachDao.getAdminAttachList(map);
	}
	
	@Override
	public String getFileSizeCheck(Map<String, Object> map) {
		
		String chk_flag = CommonUtil.isNull(attachDao.getFileSizeCheck(map));
		String[] v_chk_flag = chk_flag.split("[|]");
		
		if(!chk_flag.equals("")){
			if(v_chk_flag[0].equals("1")){
				return "01";	//개수초과
			}else if(v_chk_flag[1].equals("1")){
				return "02";	//단일파일용량초과
			}else if(v_chk_flag[2].equals("1")){
				return "03";	//전체파일용량초과
			}else{
				return "00";	//정상
			}
		}else{
			return "99";		//오류
		}
	}
	
	@Override
	public boolean setItmsDbInsert(Map<String, Object> map) {
		
		boolean rtn = false;
		Connection conn = null;
		PreparedStatement pstmt = null;
		
		try{
			
			String className = CommonUtil.getMessage("jdbc.driverClassName");
			String url = CommonUtil.getMessage("jdbc.url");
			String id = CommonUtil.getMessage("jdbc.username");
			String pw = CommonUtil.getMessage("jdbc.password");
			
			Class.forName(className);
			Properties props = new Properties();
			props.put("user", id);
			props.put("password", CommonUtil.toCrypDec(pw));
			
			conn = DriverManager.getConnection(url, props);
			conn.setAutoCommit(false);
			
			StringBuilder sb = new StringBuilder();
			sb.append(" INSERT INTO \n");
			sb.append(" VALUES (?,?)");
			
			pstmt = conn.prepareStatement(sb.toString());
			pstmt.setString(1, "");
			rtn = pstmt.execute();		
						
		}catch(Exception e){
			e.getMessage();
		}finally{
			try{ if(pstmt != null) pstmt.close();}catch(Exception e){}
			try{ if(conn != null) conn.close();}catch(Exception e){}
		}
		
		return rtn;
	}
	
	@Override
	public String getFileFbWordDetectCnt(Map map) {		
		return attachDao.getFileFbWordDetectCnt(map);
	}
	
	@Override
	public List<AttachBean> getAttachFileWhiteList(Map<String, Object> map) {
		return attachDao.getAttachFileWhiteList(map);
	}
	@Override
	public List<AttachBean> getAttachFileWhiteList2(Map<String, Object> map) {
		return attachDao.getAttachFileWhiteList2(map);
	}
	
	@Override
	public String getAttachCurrentSeq() {
		return attachDao.getAttachCurrentSeq();
	}
}
