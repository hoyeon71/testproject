package com.ghayoun.works.component;

import java.io.File;
import java.io.FileWriter;
import java.io.BufferedWriter;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.omg.Messaging.ROUTE_FORWARD;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.context.ContextLoader;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import com.ghayoun.common.config.Config;
import com.ghayoun.common.util.AesCrypto;
import com.ghayoun.common.util.CommonUtil;
import com.ghayoun.common.util.FileHandler;
import com.ghayoun.common.util.MapComparator;
import com.ghayoun.common.util.PathHandler;
import com.ghayoun.works.domain.AttachBean;
import com.ghayoun.works.repository.AttachDao;
import com.ghayoun.works.service.AttachService;

import net.ew.excute.NetClient;
import net.ew.utils.CommonProc;

public class FileTransComp {
	
	protected final Log logger = LogFactory.getLog(getClass());
	
	private AttachDao attachDao;
	public void setAttachDao(AttachDao attachDao){
		this.attachDao = attachDao;
	}
	
	private final int iSuccess = NetClient.iCodeSuccess;
	private NetClient netClient = null;
	private boolean bConnected = false;

	private void setTransStatus(Map<String, Object> mapUpdate) {
		try {
			AttachService attachService = (AttachService)ContextLoader.getCurrentWebApplicationContext().getBean("attachService");
			attachService.setAttachFileTransStatusUpdate(mapUpdate);
		}
		catch (Exception e) {
			e.printStackTrace();
			logger.error("error : ", e);
		}
	}
	
	private void setTransFailMsg(Map<String, Object> mapUpdate) {
		try {
			AttachService attachService = (AttachService)ContextLoader.getCurrentWebApplicationContext().getBean("attachService");
			attachService.setfileTransFailInsert(mapUpdate);
		}
		catch (Exception e) {
			e.printStackTrace();
			logger.error("error : ", e);
		}
	}
	
	private void setFileTrans(Map<String, Object> mapUpdate) {
		try {
			AttachService attachService = (AttachService)ContextLoader.getCurrentWebApplicationContext().getBean("attachService");
			attachService.setFileUpload(mapUpdate);
		}
		catch (Exception e) {
			e.printStackTrace();
			logger.error("error : ", e);
		}
	}
	
	private void setFileTransInfo(Map<String, Object> mapUpdate) {
		try {
			AttachService attachService = (AttachService)ContextLoader.getCurrentWebApplicationContext().getBean("attachService");
			attachService.setFileInfoUpload(mapUpdate);
		}
		catch (Exception e) {
			e.printStackTrace();
			logger.error("error : ", e);
		}
	}
	
	private Map setFileTransInfo2(Map<String, Object> mapUpdate) {
		Map rMap = new HashMap();
		try {
			AttachService attachService = (AttachService)ContextLoader.getCurrentWebApplicationContext().getBean("attachService");
			rMap = attachService.setFileInfoUpload2(mapUpdate);
		}
		catch (Exception e) {
			e.printStackTrace();
			logger.error("error : ", e);
		}
		
		return rMap;
	}
	
	public Map<String, Object> excuteTransmit(Map<String, Object> mapTrans) {
		
		Map<String, Object> paramMap = new HashMap<String, Object>();
		if(netClient == null)
			netClient = new NetClient();
		
		System.out.println("excuteTransmit stsrt");
		
		try {
			
			String sAgentAddr		= AesCrypto.decrypt(CommonUtil.isNull(mapTrans.get("agent_addr")));
			int iAgentPort 			= mapTrans.get("agent_port") == null ? 0 : Integer.parseInt(mapTrans.get("agent_port").toString());
			String sTaskCode		= CommonUtil.isNull(mapTrans.get("task_code"));
			String sAgentPath		= CommonUtil.isNull(mapTrans.get("agent_path"));
			String sLocalPath		= CommonUtil.isNull(mapTrans.get("local_path"));
			String sCmd				= CommonUtil.isNull(mapTrans.get("use_cmd"));
			String sFileSeq			= CommonUtil.isNull(mapTrans.get("file_seq"));
			
			sAgentPath = CommonUtil.getDirReplace(sAgentPath);
			sLocalPath = CommonUtil.getDirReplace(sLocalPath);
			
			if(bConnected == false) {
				logger.debug(String.format("접속 요청 (%s) (%s) (%s)", sAgentAddr, iAgentPort, sTaskCode));
				int iRet = netClient.connectAgent(sAgentAddr, iAgentPort, sTaskCode, sFileSeq);
				if(iRet != netClient.iCodeSuccess) {
					logger.error(String.format("접속 오류 (%d) (%s)", iRet, netClient.getMsg(iRet)));
					paramMap.put("r_code", (Integer)iRet);
					paramMap.put("r_msg", netClient.getMsg(iRet));
					return paramMap;
				}
				//서버가 다를 경우 bConnected가 true이면 2번째 서버로 접속 시도를 하지 않기 때문에 주석처리하여 매번 접속 시도를 하도록 유도
//				else {
//					bConnected = true;
//				}
			}
			
			logger.info(String.format("전송 요청 (%s) (%s)", sAgentPath, sLocalPath));
			int iRet = netClient.transmitAgent(sAgentPath, sLocalPath, sCmd);
			if(iRet != netClient.iCodeSuccess) {
				logger.error(String.format("전송 오류 (%d) (%s)", iRet, netClient.getMsg(iRet)));
				paramMap.put("r_code", (Integer)iRet);
				paramMap.put("r_msg", netClient.getMsg(iRet));
				return paramMap;
			}
			
			paramMap.put("r_code", (Integer)iRet);
			paramMap.put("r_msg", netClient.getMsg(iRet));
			
			logger.debug(String.format("전송 완료 (%d) (%s)", iRet, netClient.getMsg(iRet)));
		}		
		catch(Exception e) {
			logger.error("error : ", e);
			paramMap.put("r_code", "-1");
			paramMap.put("r_msgcode", "ERROR.01");
		}
		
		return paramMap;
	}
	
	public void excuteUploadFiles(List<Map<String, String>> listMap) {
		
		if(listMap == null || listMap.size() < 1){
			logger.error("전송자료 없슴");
			return;
		}
		
		for(Map<String, String> mapEx: listMap) {
			
			try {
				
				String sFileSeq				= CommonUtil.isNull(mapEx.get("FILE_SEQ"));
				String sRecvCd				= CommonUtil.isNull(mapEx.get("RECEVIE_CD"));
				String sAgentAddr			= CommonUtil.isNull(mapEx.get("SER_IP"));
				String sAgentId				= CommonUtil.isNull(mapEx.get("SER_ID"));
				String sAgentPort			= CommonUtil.isNull(mapEx.get("SER_PORT"));
				String sLocalDefPath		= CommonUtil.isNull(mapEx.get("FILE_PATH"));
				String sFileSort			= CommonUtil.isNull(mapEx.get("FILE_SORT"));
				String sFileDir				= CommonUtil.isNull(mapEx.get("FILE_DIR"));
				String sFileName			= CommonUtil.isNull(mapEx.get("FILE_NAME"));
				String sRecvDef				= CommonUtil.isNull(mapEx.get("RECEVIE_DEF_DIR"));
				String sRecvDir				= CommonUtil.isNull(mapEx.get("RECEVIE_DIR"));
				String sSvrFilePath			= CommonUtil.isNull(mapEx.get("SVR_FILE_PATH"));
				String sRecvOwner			= CommonUtil.isNull(mapEx.get("RECEVIE_OWNER"));
				String sfile_permission		= CommonUtil.isNull(mapEx.get("FILE_PERMISSION"));
				String strTransGb			= CommonUtil.isNull(mapEx.get("strTransGb"));
				sSvrFilePath 				+= "/";
				String sAgFileDir = sFileDir;
				//String sAgentFilePath		= CommonUtil.isNull(mapEx.get("AGENT_FILE_PATH"));
//				System.out.println("mapEx : " + mapEx);
//				System.out.println("sFileDir : " + sFileDir);
				
				//권한을 rwx → 숫자로 변환
				int sfile_permission_num = 0;
				if(sfile_permission.length() > 3) {
					String sfile_permission_1 = sfile_permission.substring(0,3);
					String sfile_permission_2 = sfile_permission.substring(3,6);
					String sfile_permission_3 = sfile_permission.substring(6,9);
					
					if(sfile_permission_1.contains("r")) sfile_permission_num += 400;
					if(sfile_permission_1.contains("w")) sfile_permission_num += 200;
					if(sfile_permission_1.contains("x")) sfile_permission_num += 100;
					if(sfile_permission_2.contains("r")) sfile_permission_num += 40;
					if(sfile_permission_2.contains("w")) sfile_permission_num += 20;
					if(sfile_permission_2.contains("x")) sfile_permission_num += 10;
					if(sfile_permission_3.contains("r")) sfile_permission_num += 4;
					if(sfile_permission_3.contains("w")) sfile_permission_num += 2;
					if(sfile_permission_3.contains("x")) sfile_permission_num += 1;
				}else {
					sfile_permission_num += 700;
				}
				// 윈도우
				if ( sFileDir.indexOf(":") > -1 ) {
					//sFileDir = "/" + sFileDir;
					sFileDir = sFileDir.replace(":\\", "/");
					if(sFileDir.endsWith(sFileName)) sFileDir = sFileDir.substring(0,sFileDir.length()-sFileName.length());
				}

				String sAgentFilePath		= sAgFileDir;
				if(sAgentFilePath.endsWith(sFileName)) {
					sAgentFilePath = sAgentFilePath.substring(0, sAgentFilePath.length() - sFileName.length());
				}
				sAgentFilePath 				+= "/";				
				sAgentFilePath				+= sFileName;
				
				//sSvrFilePath				=  sSvrFilePath.replaceAll(sLocalDefPath, sLocalDefPath+"/Temp");
				if(strTransGb.equals("01")){
					sSvrFilePath				= CommonUtil.getMessage("file.transfile.dir");
				}else {
					sSvrFilePath				= CommonUtil.getMessage("file.upload.dir");
				}
				sSvrFilePath				+= "/" + sFileSeq + "/" + sRecvCd + "/";
				sSvrFilePath				+= sFileDir + "/";
				sSvrFilePath				+= sFileName;
				
				Map<String, Object> mapUpdate = new HashMap<String, Object>();
				mapUpdate.put("FILE_SEQ", 				sFileSeq);
				mapUpdate.put("TRANS", 					"RECEVIE");
				mapUpdate.put("FILE_SORT", 				sFileSort);
				mapUpdate.put("RECEVIE_TRANS_STATUS", 	"03"); // 00:성공, 01:실패, 02:목적지전송 대기, 03:목적지로 전송중
				setTransStatus(mapUpdate);
				
				Map<String, Object> mapTrans = new HashMap<String, Object>();
				File fileChk = new File(CommonUtil.isNull(mapEx.get("SVR_FILE_PATH")));
				
				//if(fileChk.isDirectory()){
					//mapTrans.put("task_code", "DU");
				//}
				//else {
					mapTrans.put("task_code", "TU");
				//}
				
				mapTrans.put("agent_addr", 	sAgentAddr);
				mapTrans.put("agent_port", 	sAgentPort);
				mapTrans.put("agent_path", 	sAgentFilePath);
				mapTrans.put("local_path", 	sSvrFilePath);
				mapTrans.put("file_seq", 	sFileSeq);
				
				
				Map<String, Object> mapResult = excuteTransmit(mapTrans);
				int iReCode = (Integer)mapResult.get("r_code");
				String sReMsg = mapResult.get("r_msg").toString();
				logger.info(String.format("파일 송신 결과 (%d) (%s)", iReCode, sReMsg));
				
				logger.info("Code :::: " + iReCode);
				
				if(iReCode == iSuccess) {
					mapUpdate.put("RECEVIE_TRANS_STATUS", "00"); // 00:성공, 01:실패, 02:목적지전송 대기, 03:목적지로 전송중
					
					// 소유자를 root에서 접속계정으로 변경
					Map<String, Object> reqMap = new HashMap<String, Object>();
					
					reqMap.put("agent_addr", 	sAgentAddr);
					reqMap.put("agent_port", 	sAgentPort);
					reqMap.put("agent_id", 		sAgentId);
					reqMap.put("use_cmd", 		"groups " + sRecvOwner);

					// 소유자 정보 가져오기.
					String sUserGroup 	= excuteCm(reqMap);
					logger.info("소유자 groups ::::: " + sUserGroup);
					
					// HP 서버의 경우 그룹명만 결과로 나오기 때문에 ":" 포함 여부로 분기처리 
					if(sUserGroup.indexOf(":") > -1) {
						// 그룹이 여러개 있는지 확인하기 위해 추가
						String[] sUserGroupList = sUserGroup.split(" ");
						if(sUserGroupList.length > 3) {
							// 그룹이 여러개 있을 경우를 대비하여 split으로 뒤에 다른 그룹 제거
							sUserGroup = sUserGroup.substring(0,sUserGroup.length() - sUserGroup.split(" ")[3].length());
						}
						sUserGroup = sUserGroup.replaceAll(" ", "");
					}else {
						sUserGroup = sRecvOwner + ":" + sUserGroup;
					}
					logger.info("최종 그룹 및 소유자(chown) ::::: " + sUserGroup);
					
					//파일명이 띄어쓰기가 들어갈 경우를 대비하여 전체 경로를 ''로 묶어준다.
					sAgentFilePath = "\'" + sAgentFilePath + "\'" ;

					// 디렉토리 전송일 경우 디렉토리까지 소유자 변경 필요
//					if (fileChk.isDirectory()) {
//						reqMap.put("use_cmd", 		"chown -R " + sUserGroup + " " + sRecvDir);
//					} else {
//						reqMap.put("use_cmd", 		"chown -R " + sUserGroup + " " + sAgentFilePath);
					reqMap.put("use_cmd", 		"chown -R " + sUserGroup + " " + sAgentFilePath + ";chmod -R " + sfile_permission_num + " "+ sAgentFilePath);
//					}
					
					//권한 및 소유자 변경 CMD
					logger.info("use_cmd ::::: " + "chown -R " + sUserGroup + " " + sAgentFilePath + ";chmod -R " + sfile_permission_num + " "+ sAgentFilePath);

					// 파일의 소유자 변경.
					excuteCm(reqMap);
				}
				else {
					mapUpdate.put("RECEVIE_TRANS_STATUS", "01"); // 00:성공, 01:실패, 02:목적지전송 대기, 03:목적지로 전송중
					Map<String, Object> mapFail = new HashMap<String, Object>();
					mapUpdate.put("FAIL_INFO", sReMsg);
					setTransFailMsg(mapUpdate);
				}
				setTransStatus(mapUpdate);
			}
			catch(Exception e) {
				e.printStackTrace();
				logger.error("error : ", e);
			}
		}
		logger.info(String.format("Agent 전송 끝"));
		netClient.closeAgent();
	}
	
	// 전송추가 버튼 클릭 시 매니저로 임시 저장
	public Map<String, String> excuteDwloadFiles(Map<String, Object> mapDw) {
		
		Map<String, String> paramMap = new HashMap<String, String>();
		try {
			String sAgentAddr			= CommonUtil.isNull(mapDw.get("host"));
			String sAgentPort 			= CommonUtil.isNull(mapDw.get("port"));
			String sTarget				= CommonUtil.isNull(mapDw.get("target")); // 01(서버->서버), 03(서버->PC)
			String sFileDir				= CommonUtil.isNull(mapDw.get("FILE_DIR"));
			String sRemoteDir			= CommonUtil.isNull(mapDw.get("REMOTE_DIR")); //리모트 디렉토리
			String sDirYn				= CommonUtil.isNull(mapDw.get("DIR_YN"));
			String sFileSeq				= CommonUtil.isNull(mapDw.get("FILE_SEQ"));
			String sLocalRootPath		= CommonUtil.isNull(mapDw.get("FILE_PATH")); // 임시저장 고정 디렉토리
			String sFileName			= CommonUtil.isNull(mapDw.get("FILE_NAME"));
			String sFileSize			= CommonUtil.isNull(mapDw.get("FILE_SIZE"));
			String sHashCode			= CommonUtil.isNull(mapDw.get("FILE_HASH_CODE"));
			String sProc				= CommonUtil.isNull(mapDw.get("PROC"));
			String sRecvCd				= CommonUtil.isNull(mapDw.get("RECEVIE_CD"));
			String sTransGb				= CommonUtil.isNull(mapDw.get("TRANS_GB"));
			String sSendCd				= CommonUtil.isNull(mapDw.get("SEND_CD"));
			String sSendDefDir			= CommonUtil.isNull(mapDw.get("SEND_DEF_DIR")); // 리모트 기본 디렉토리
			String sSendDir				= CommonUtil.isNull(mapDw.get("SEND_DIR")); // 리모트 디렉토리
			String sRecvDefDir 			= CommonUtil.isNull(mapDw.get("RECEVIE_DEF_DIR")); // 로컬 처리 기본  디렉토리
			String sRecvDir				= CommonUtil.isNull(mapDw.get("RECEVIE_DIR"));
			String sFile_permission		= CommonUtil.isNull(mapDw.get("file_permission"));
			sRecvDir 					= PathHandler.pathRemoveWindowsDriver(sRecvDir);

			String sAgFileDir 	= sRecvDir;
			String sLocalPath	= "";
			String sRemoteDir2	= sRemoteDir + "/";
			
			// 윈도우
			if ( sRecvDir.indexOf(":") > -1 ) {
				sRecvDir = "/" + sRecvDir;
				sRecvDir = sRecvDir.replace(":\\", "/");
			}
			
			if(sTarget.equals("03")) {
				sLocalPath 			= String.format("%s/%s/%s", sLocalRootPath, sFileSeq, "");
			}else {
				sLocalPath 			= String.format("%s/%s/%s", sLocalRootPath, sFileSeq, sRecvCd);
			}
			
//			target : 01(서버->서버), 03(서버->PC)	
			if(sTarget.compareToIgnoreCase("01") == 0) {
				sLocalPath = sLocalPath + "/" +sRecvDir;
			}
			
			sLocalPath					= CommonUtil.getDirReplace(sLocalPath);
			
			// 서버 to PC 일때 중복되는 경로에 대한 개선처리
			if(sTarget.equals("03")) {
				sLocalPath	= sLocalPath + "/" + sSendCd + "/" + sSendDefDir;
				if ( sLocalPath.indexOf(":") > -1 ) {
					sLocalPath = sLocalPath.replace(":\\", "/");
				}
			}
			
			//윈도우 경로인 \일경우 AIX에서 /로 인식 안되는 부분 수정
			sLocalPath = sLocalPath.replaceAll("\\\\", "/");
		
			String[] asFileNames		= sFileName.split("[|]");
			String[] asDirYns			= sDirYn.split("[|]");
			String[] asFileSizes		= sFileSize.split("[|]");
			
			int iEqual = 0;
			iEqual = asFileNames.length == asDirYns.length?  iEqual:iEqual++;
			iEqual = asDirYns.length == asFileSizes.length?  iEqual:iEqual++;
			iEqual = asFileNames.length != asFileSizes.length?  iEqual:iEqual++;
			if(iEqual > 0) {
				paramMap.put("FILE_SEQ", sFileSeq);
				paramMap.put("r_code", "-1");
				paramMap.put("r_msgcode", "ERROR.33");
				return paramMap;
			}
			
			List<AttachBean> list = ((com.ghayoun.works.repository.AttachDao)CommonUtil.getSpringBean("attachDao")).getUploadFileList(mapDw);
			if(list.size() < 1) {
				//WS_FILE_TRANS 테이블에 insert
				setFileTrans(mapDw);
			}
			
			for(int iCnt = 0; iCnt < asFileNames.length; iCnt++){
				
				String sFileNameRe 	= asFileNames[iCnt];
				String sFileNameRe2 = asFileNames[iCnt];
				String sDirYnRe 	= asDirYns[iCnt];
				String sFileSizeRe 	= asFileSizes[iCnt];
				sRecvDir			= sRecvDir + "/";
				
//				if(list.size() > 0){
//					for(int i=0;i<list.size();i++) {
//						String sRandomCode = CommonProc.getRandom();
//						if(sTarget.equals("03")) { // 서버 → PC
//							if(sFileNameRe.equals(list.get(i).getFile_nm()) 
//									&& sSendCd.equals(list.get(i).getSend_cd())
//									&& sSendDefDir.equals(list.get(i).getSend_file_dir())) {
//								sFileNameRe = String.format("%s.%s", sFileNameRe, sRandomCode);
//							}
//						}else { // 서버 → 서버
//							if(sFileNameRe.equals(list.get(i).getFile_nm())
//									&& sRecvDir.equals(list.get(i).getFile_dir())
//									&& sRecvCd.equals(list.get(i).getRecevie_cd())) {
//								sFileNameRe = String.format("%s.%s", sFileNameRe, sRandomCode);
//							}
//						}
//					}
//				}
				
				Map<String, Object> mapTrans = new HashMap<String, Object>();

				String sAgentPath	= sRemoteDir + "/" + sFileNameRe2;
				String sStayPath	= sLocalPath + "/" + sFileNameRe;
				
				mapTrans.put("agent_addr", sAgentAddr);
				mapTrans.put("agent_port", sAgentPort);
				mapTrans.put("agent_path", sAgentPath);
				mapTrans.put("local_path", sStayPath);
				mapTrans.put("file_seq", sFileSeq);
				
//				디렉토리 전체 파일 수신
				if(sDirYnRe.compareToIgnoreCase("true") == 0) {
					logger.info(String.format("디렉토리 전송"));
					mapTrans.put("task_code", "SF");
					List<Map<String, String>> listMapRe = excuteFullList(mapTrans);
					logger.debug(String.format("다운로드 대상 파일 갯수(%d)", listMapRe.size()));
					
					// 리모트 서버 파일 전체 다운로드 시작
					int iRetCode = excuteFullDw(sLocalPath, sRemoteDir, sAgentAddr, sAgentPort, listMapRe);
					
					if(iRetCode == iSuccess){
						mapDw.put("RECEVIE_TRANS_STATUS", "00");			//전송지: 전송완료
					}
					else {
						logger.error(String.format("파일 수신 결과 실패 (%d)", iRetCode));
//						break;
					}
					if(sTransGb.equals("02") || sTransGb.equals("03")){
						mapDw.put("RECEVIE_TRANS_STATUS", "00");		//목적지 전송 완료
					}
					else{
						mapDw.put("RECEVIE_TRANS_STATUS", "02");		//목적지 전송 대기
					}
				}
				else {
					mapTrans.put("task_code", "TD");
					Map<String, Object> mapResult = excuteTransmit(mapTrans);
					int iRetCode = (Integer)mapResult.get("r_code");
					String sRetMsg = mapResult.get("r_msg").toString();
					if(iRetCode == iSuccess){
						if(sTransGb.equals("02") || sTransGb.equals("03")){
							mapDw.put("RECEVIE_TRANS_STATUS", "00");		//목적지 전송 완료
						}
						else{
							mapDw.put("RECEVIE_TRANS_STATUS", "02");		//목적지 전송 대기
						}
					}
					else {
						logger.error(String.format("파일 수신 결과 실패 (%d) (%s)", iRetCode, sRetMsg));
//						break;
					}
					logger.info(String.format("파일 수신 결과 (%d) (%s)", iRetCode, sRetMsg ) );
				}
			}
			List<Map<String, String>> listFiles = new ArrayList<Map<String,String>>();
			listFiles = FileHandler.getFileList(sLocalPath, listFiles);
			
			Map rMap = new HashMap();
			int iFileSort = 0;
			String r_msg = "";
			for(int idx=0; idx<listFiles.size(); idx++){
				String sFileNameFull = listFiles.get(idx).get("FILE_NAME"); // file full path
				String sLocalFileSize = listFiles.get(idx).get("FILE_SIZE");
				String[] saFileWithName = PathHandler.filePathWithName(sFileNameFull);
				String sLocalFileDir = saFileWithName[0];
				String sLocalFileName = saFileWithName[1];
				String sLocalSendDir = "";
				// 권한에 "|"이 포함된 경우일때만 분리작업 진행
				if (sFile_permission.contains("|")) {
				    String[] asFile_permission = sFile_permission.split("\\|"); // ← 이게 더 정확
				    if (idx < asFile_permission.length) {
				        String aFile_permission_re = asFile_permission[idx];
				        mapDw.put("FILE_PERMISSION", aFile_permission_re);
				    } else {
				        logger.warn("FILE_PERMISSION index 오류: idx=" + idx + ", length=" + asFile_permission.length);
				        mapDw.put("FILE_PERMISSION", ""); // 또는 기본값
				    }
				} else {
				    mapDw.put("FILE_PERMISSION", sFile_permission);
				}
//				if(sFile_permission.contains("|")) {
//					String[] asFile_permission	= sFile_permission.split("[|]");
//					String aFile_permission_re = asFile_permission[idx];
//					mapDw.put("FILE_PERMISSION", aFile_permission_re);
//				}else{
//					mapDw.put("FILE_PERMISSION", sFile_permission);
//				}
				
//				String sSubPath	= PathHandler.removeDefaultPath(sRecvDir, sRecvDefDir); // 저장될 디렉토리
				sLocalPath = CommonUtil.getDirReplace(sLocalPath);
				
				String sBasePath	= PathHandler.removeDefaultPath(sFileNameFull, sLocalPath);
				
				String sBasicPath	= PathHandler.pathOfBase(sBasePath);
				//sBasicPath = sRecvDir+sBasicPath;
				sBasicPath = sAgFileDir + sBasicPath;
				
				sLocalFileDir = CommonUtil.getDirReplace(CommonUtil.isNull(sLocalFileDir, "/"));
				sBasicPath = CommonUtil.getDirReplace(CommonUtil.isNull(sBasicPath, "/"));
				
				String sAgentPath = sBasicPath+sLocalFileName;
				
				String sSendDirConv = CommonUtil.getDirReplace(CommonUtil.isNull(sSendDir+sLocalSendDir, "/"));
				
				mapDw.put("FILE_NM", sLocalFileName);
				mapDw.put("FILE_SIZE", sLocalFileSize);
				mapDw.put("FILE_DIR", sLocalFileDir);
				mapDw.put("FILE_HASH_CODE", sSendDirConv);
				mapDw.put("SEND_DIR", sSendDirConv);
				mapDw.put("RECEVIE_DIR", sBasicPath); // 승인 업로드시 실제 디렉토리
				mapDw.put("FILE_SORT", idx);
				mapDw.put("SVR_FILE_PATH", sLocalFileDir);
				mapDw.put("AGENT_FILE_PATH", sBasicPath);
				
				mapDw.put("SEND_TRANS_STATUS", "00");
				
				String fileInfo = String.format("download file info : sLocalPath(%s), sLocalFileName (%s), sLocalFileSize[%s], sLocalFileDir[%s], madePath[%s]", 
						sLocalPath, sLocalFileName, sLocalFileSize, sLocalFileDir, sBasicPath);
				logger.debug(fileInfo);
				
				//DB에 등록
//				setFileTransInfo(mapDw);
				rMap = setFileTransInfo2(mapDw);
				
				String r_code = CommonUtil.isNull(rMap.get("r_code"));
				String r_msgcode = CommonUtil.isNull(rMap.get("r_msgcode"));
				
				if(CommonUtil.isNull(rMap.get("r_msg")).equals("중복")) {
					if(sTransGb.equals("03")) {
						r_msg += "파일전송 > 다운로드 : ";
						r_msg += "["+sLocalFileName+"]";
						r_msg += "\n";
					}else {
						r_msg += "["+CommonUtil.isNull(rMap.get("recevie_cd"))+"]";
						r_msg += "["+sBasicPath+"]";
						r_msg += "["+sLocalFileName+"]";
						r_msg += "\n";
					}
				}
				
			}
//			paramMap.put("FILE_SEQ", sFileSeq);
//			paramMap.put("r_code", "1");
//			paramMap.put("r_msgcode", "DEBUG.01"); //처리완료
			
			if(r_msg.equals("")) {
				paramMap.put("FILE_SEQ", sFileSeq);
				paramMap.put("r_code", "1");
				paramMap.put("r_msgcode", "DEBUG.01");
			}else {
				
				String r_title = "동일한 파일을 전송추가하였습니다.\n";
				
				paramMap.put("FILE_SEQ", sFileSeq);
				paramMap.put("r_code", "1");
				paramMap.put("r_msg", r_title + r_msg);
			}
		}
		catch(Exception e) {
			e.printStackTrace();
			logger.error("error : ", e);
		}
		finally {
			netClient.closeAgent();
		}
		return paramMap;
	}
	
	public int excuteFullDw(String sLocalPath, String sRemotePath, String sAgentAddr, String sAgentPort, List<Map<String, String>> listMapDw) {
		
		int iRetCode = iSuccess;
		logger.info(String.format("전체 다운로드 기본 경로 (%s) (%s)", sLocalPath, sRemotePath));
		for(Map<String, String> map : listMapDw){
			String sSubFullPath 			= CommonUtil.isNull(map.get("fullpath"));
			String sSubOnylPath 			= CommonUtil.isNull(map.get("onlypath"));
			String sSubName 				= CommonUtil.isNull(map.get("name"));
			String sSubLastModified 		= CommonUtil.isNull(map.get("modified"));
			String sSubPermit 				= CommonUtil.isNull(map.get("permit"));
			String sSubOwner 				= CommonUtil.isNull(map.get("owner"));
			String sSubFileSize 			= CommonUtil.isNull(map.get("size"));
			String sSubKind 				= CommonUtil.isNull(map.get("kind"));
			String sSubIsDir 				= CommonUtil.isNull(map.get("isdir"));
			
			sSubFullPath = sSubFullPath.replaceAll("\\\\", "/");
			sSubOnylPath = sSubOnylPath.replaceAll("\\\\", "/");
			
			logger.info(String.format("로컬 경로 설정 준비 full(%s) remotebase(%s)", sSubFullPath, sRemotePath));

			String sStayTmp = PathHandler.removeDefaultPath(sSubFullPath, sRemotePath);
			String sStayPath = sLocalPath+"/"+sStayTmp; // 윈도우 드라이브 경로의 경우 '/' 추가 필요
			logger.info(String.format("로컬 경로 설정 Tmp(%s) Stay(%s)", sStayTmp, sStayPath));
			
			
			Map<String, Object> mapDw = new HashMap<String, Object>();
			mapDw.put("agent_addr", sAgentAddr);
			mapDw.put("agent_port", sAgentPort);
			mapDw.put("agent_path", sSubFullPath);
			mapDw.put("local_path", sStayPath);
			mapDw.put("task_code", "TD");
			
			Map<String, Object> mapResult = excuteTransmit(mapDw);
			iRetCode = (Integer)mapResult.get("r_code");
			String sRetMsg = mapResult.get("r_msg").toString();
			logger.info(String.format("(%s) (%s) (%d) (%s)", sSubFullPath,  sStayPath, iRetCode, sRetMsg ));
			if(iRetCode != iSuccess) {
				logger.error(String.format("파일 전체 수신 실패 : 실패 파일(%s)", sSubFullPath));
				break;
			}
		}
		return iRetCode;
	}
	
	public List<AttachBean> excuteFileList(Map<String, Object> mapTrans) {
		
		List<AttachBean> paramList 	= new ArrayList<AttachBean>();
		List<AttachBean> paramList2	= new ArrayList<AttachBean>();
		NetClient netClt 			= new NetClient();
		
		try {
			String sAgentAddr		= CommonUtil.isNull(mapTrans.get("agent_addr"));
			String sAgentPort		= CommonUtil.isNull(mapTrans.get("agent_port"));
			String sTaskCode		= CommonUtil.isNull(mapTrans.get("task_code"));
			String sAgentPath		= CommonUtil.isNull(mapTrans.get("agent_path"));
			String sAgentHomeDir	= CommonUtil.isNull(mapTrans.get("agent_home_dir"));
			String sLocalPath		= CommonUtil.isNull(mapTrans.get("local_path"));
			String sCmd				= CommonUtil.isNull(mapTrans.get("use_cmd"));
			String sOs				= CommonUtil.isNull(mapTrans.get("agent_os"));
			String sDcrtAddr 		= AesCrypto.decrypt(CommonUtil.isNull(sAgentAddr));
			int iAgentPort 			= Integer.parseInt(sAgentPort);
			
			logger.debug(String.format("접속 요청 (%s) (%s) (%s)", sDcrtAddr, iAgentPort, sTaskCode));
			
			int iRet = netClt.connectAgent(sDcrtAddr, iAgentPort, sTaskCode, "");
			
			if(iRet != netClt.iCodeSuccess) {
				logger.error(String.format("접속 오류 (%d) (%s)", iRet, netClt.getMsg(iRet)));
				return paramList;
			}
			
			logger.info(String.format("전송 요청 (%s) (%s)", sAgentPath, sLocalPath));
			
			iRet = netClt.transmitAgent(sAgentPath, sLocalPath, "");
			
			if(iRet != netClt.iCodeSuccess) {
				logger.error(String.format("전송 오류 (%d) (%s)", iRet, netClt.getMsg(iRet)));
				return paramList;
			}
			
			HttpServletRequest request 	= ((ServletRequestAttributes)RequestContextHolder.getRequestAttributes()).getRequest();
			HttpSession	session			= request.getSession(true);
			mapTrans.put("ss_user_cd", CommonUtil.isNull(session.getAttribute("SS_USER_CD")));
			
			AttachService attachService 			= (AttachService)ContextLoader.getCurrentWebApplicationContext().getBean("attachService");
			List<AttachBean> attachFileWhiteList 	= attachService.getAttachFileWhiteList(mapTrans);
			
			List<Map<String, String>> fileList = netClt.getDirList();
			
			String strNowDirNm = "";
			
			for(Map<String, String> reMap:fileList) {
				
				AttachBean bean = new AttachBean();
				
				String strLink = CommonUtil.isNull(reMap.get("link"));
				
				bean.setFile_name(CommonUtil.isNull(reMap.get("name")));
				bean.setFile_type(CommonUtil.isNull(reMap.get("kind")));
				bean.setFile_size(CommonUtil.isNull(reMap.get("size")));
				bean.setFile_last_access(CommonUtil.isNull(reMap.get("modified")));
				bean.setFile_permission(CommonUtil.isNull(reMap.get("permit")));
				bean.setFile_owner(CommonUtil.isNull(reMap.get("owner")));
				bean.setDir_yn(CommonUtil.isNull(reMap.get("isdir")));
				bean.setFile_group("");
				bean.setHashcode("");
				bean.setSort__no("0");
				
				// 서버 홈 디렉토리 셋팅 
				bean.setAgent_home_dir(sAgentHomeDir);
				
				for (int i = 0; i < attachFileWhiteList.size(); i++) {
					
					String strWhiteDirNm = CommonUtil.isNull(attachFileWhiteList.get(i).getDir_nm());
					
					// 윈도우는 슬래쉬(/)를 붙이지 않는다.
					if ( sOs.toUpperCase().indexOf("WIN") <= -1 ) {
						if ( sAgentPath.equals("/") ) {
							strNowDirNm = "/" + CommonUtil.isNull(reMap.get("name"));
						} else {
							strNowDirNm = sAgentPath + "/" + CommonUtil.isNull(reMap.get("name"));
						}
					} else {
						if(sAgentPath.equals("D:\\")) {
							strNowDirNm = "D:\\" + CommonUtil.isNull(reMap.get("name"));
						}else {
							strNowDirNm = sAgentPath.replace("/", "") + "\\" + CommonUtil.isNull(reMap.get("name"));
							strNowDirNm = strNowDirNm.replace("\\\\", "\\");
						}
					}
					
					if(strNowDirNm.equals("C:\\Documents and Settings")) {
						continue;
					}
					if(strNowDirNm.toUpperCase().indexOf("$RECYCLE") > -1) {
						continue;
					}
					//strWhiteDirNm = strWhiteDirNm.replaceAll("[*]", "");
					
					// 윈도우는 슬래쉬(/)를 붙이지 않는다.
					if ( sOs.toUpperCase().indexOf("WIN") <= -1 ) {
						if ( CommonUtil.isNull(reMap.get("kind")).equals("directory") ) {
							if ( !strNowDirNm.substring(strNowDirNm.length() - 2, strNowDirNm.length()).equals("..") ) {
								strNowDirNm = strNowDirNm + "/";
							}
						}
					}
					
					// 파일 타입이 디렉토리이거나, 파일일 경우만 노출
					if ( !CommonUtil.isNull(reMap.get("kind")).equals("etc") ) {
						
						if ( strNowDirNm.indexOf("C") > -1 ) {
						
						}
							
						//if ( strNowDirNm.indexOf(strWhiteDirNm) > -1 || strWhiteDirNm.indexOf(strNowDirNm) > -1 ) {
						//if ( strWhiteDirNm.substring(0, strWhiteDirNm.length()-1).startsWith(strNowDirNm) ) {
						
						boolean bChk1 = strNowDirNm.startsWith(strWhiteDirNm.substring(0, strWhiteDirNm.length()-1));
						boolean bChk2 = strWhiteDirNm.substring(0, strWhiteDirNm.length()-1).startsWith(strNowDirNm);
						
						// 파일 타입 링크는 목록에서 제거
						if ( !strLink.equals("true") ) {
						
							if ( bChk1 || bChk2 ) {
		
							//if ( 
								 //strNowDirNm.indexOf(strWhiteDirNm.substring(0, strWhiteDirNm.length()-1)) > -1 
								//(strNowDirNm.startsWith(strWhiteDirNm.substring(0, strWhiteDirNm.length()-1)))
								//|| 
								//(strWhiteDirNm.substring(0, strWhiteDirNm.length()-1).startsWith(strNowDirNm))
								//) {
								
								paramList.add(bean);
								
							} else if ( strNowDirNm.substring(strNowDirNm.length() - 2, strNowDirNm.length()).equals("..") ) {
								paramList.add(bean);
							}
						}
					}
				}
				
				//paramList.add(bean);
			}
			
			
			
			for ( int i = 0; i < paramList.size(); i++ ) {
				if ( !paramList2.contains(paramList.get(i)) ) {
					paramList2.add(paramList.get(i));
				}
			}
		}
		catch(Exception e) {
			e.printStackTrace();
			logger.error("error : ", e);
		}
		finally {
			netClt.closeAgent();
		}
		
		// 파일명 소팅
		Collections.sort(paramList2, new Comparator<AttachBean>() {
			public int compare(final AttachBean object1, final AttachBean object2) {
				return object1.getFile_name().compareToIgnoreCase(object2.getFile_name());
			}
		});
		// 디렉토리, 파일 소팅
		Collections.sort(paramList2, new Comparator<AttachBean>() {
			public int compare(final AttachBean object1, final AttachBean object2) {
				return object2.getDir_yn().compareToIgnoreCase(object1.getDir_yn());
			}
		});

		return paramList2;
	}
	
	public List<Map<String, String>> excuteFullList(Map<String, Object> mapTrans) {
		
		List<Map<String, String>> paramList = new ArrayList<Map<String, String>>();
		NetClient netClt = new NetClient();
		
		try {
			String sAgentAddr	= CommonUtil.isNull(mapTrans.get("agent_addr"));
			String sAgentPort		= CommonUtil.isNull(mapTrans.get("agent_port"));
			String sTaskCode		= CommonUtil.isNull(mapTrans.get("task_code"));
			String sAgentPath	= CommonUtil.isNull(mapTrans.get("agent_path"));
			String sLocalPath		= CommonUtil.isNull(mapTrans.get("local_path"));
			String sFileSeq			= CommonUtil.isNull(mapTrans.get("file_seq"));
			
			String sDcrtAddr = AesCrypto.decrypt(CommonUtil.isNull(sAgentAddr));
			int iAgentPort = Integer.parseInt(sAgentPort);
			
			logger.debug(String.format("접속 요청 (%s) (%s) (%s)", sDcrtAddr, iAgentPort, sTaskCode));
			int iRet = netClt.connectAgent(sDcrtAddr, iAgentPort, sTaskCode, sFileSeq);
			if(iRet != netClt.iCodeSuccess) {
				logger.error(String.format("접속 오류 (%d) (%s)", iRet, netClt.getMsg(iRet)));
				return paramList;
			}
			
			logger.info(String.format("전송 요청 (%s) (%s)", sAgentPath, sLocalPath));
			iRet = netClt.transmitAgent(sAgentPath, sLocalPath, "");
			if(iRet != netClt.iCodeSuccess) {
				logger.error(String.format("전송 오류 (%d) (%s)", iRet, netClt.getMsg(iRet)));
				return paramList;
			}
			paramList = netClt.getDirList();
			for(Map<String, String> map : paramList){
				AttachBean bean = new AttachBean();
				String sFullPath		= CommonUtil.isNull(map.get("fullpath"));
				sFullPath				= CommonUtil.isNull(sFullPath.replaceAll("\\\\", "/"));
				String sOnylPath		= CommonUtil.isNull(map.get("onlypath"));
				sOnylPath				= sOnylPath.replaceAll("\\\\", "/");
				String sName			= CommonUtil.isNull(map.get("name"));
				String sLastModified	= CommonUtil.isNull(map.get("modified"));
				String sPermit			= CommonUtil.isNull(map.get("permit"));
				String sOwner			= CommonUtil.isNull(map.get("owner"));
				String sFileSize		= CommonUtil.isNull(map.get("size"));
				String sKind			= CommonUtil.isNull(map.get("kind"));
				String sIsDir			= CommonUtil.isNull(map.get("isdir"));
				
				logger.info(String.format("디렉토리 내 검색 결과 (%s) (%s) (%s) (%s) (%s) (%s) (%s) (%s) (%s)", sFullPath,  sOnylPath, sName, sLastModified, sPermit, sOwner, sFileSize, sKind, sIsDir ));
			}
		}
		catch(Exception e) {
			logger.error("error : ", e);
		}
		finally {
			netClt.closeAgent();
		}
		return paramList;
	}
	
	
	public Map<String, String> excuteRetransFiles(Map<String, Object> mapInfo, String sFileSeq, String sFileSort, String sFileName, String sFilePath, String sRecvCd){
		// setReTransSttpRemoteUpload 참고
		Map<String, String> paramMap = new HashMap<String, String>();
		String sAgentAddr	= CommonUtil.isNull(mapInfo.get("host").toString());
		String sAgentPort		= CommonUtil.isNull(mapInfo.get("port").toString());
		String sAgentPath	= sFilePath+"/"+sFileName;
		String sLocalDef		= Config.getString("file.upload.dir");
		String sLocalPath		= CommonUtil.getDirReplace(sLocalDef+"/Temp/"+sFileSeq+"/"+sRecvCd+sFilePath+"/"+sFileName);
		String sAgentCmd	= "";
		
		mapInfo.put("TRANS", "RECEVIE");
		mapInfo.put("FILE_SEQ", sFileSeq);
		mapInfo.put("FILE_SORT", sFileSort);
		mapInfo.put("RECEVIE_TRANS_STATUS", "03"); //업로드시 플래그를 '03' 전송중으로 업데이트 한다.
		setTransStatus(mapInfo);
		
		Map<String, Object> mapTrans = new HashMap<String, Object>();
		mapTrans.put("agent_addr", sAgentAddr);
		mapTrans.put("agent_port", sAgentPort);
		mapTrans.put("task_code", "TU");
		mapTrans.put("agent_path", sAgentPath);
		mapTrans.put("local_path", sLocalPath);
		mapTrans.put("use_cmd", sAgentCmd);
		mapTrans.put("file_seq", sFileSeq);
		Map<String, Object> mapResult = excuteTransmit( mapTrans);
		int iRetCode = (Integer)mapResult.get("r_code");
		String sRetMsg = (String)mapResult.get("r_msg");

		if(iRetCode == iSuccess) {
			mapInfo.put("RECEVIE_TRANS_STATUS", "00"); 
			setTransStatus(mapInfo);
			logger.info(String.format("(%d) (%s)", iRetCode, sRetMsg));
			paramMap.put("r_code", "1");
			paramMap.put("r_msgcode", "DEBUG.01");
		}
		else {
			mapInfo.put("RECEVIE_TRANS_STATUS", "01");
			setTransStatus(mapInfo);
			mapInfo.put("FAIL_INFO", sRetMsg.trim());
			setTransFailMsg(mapInfo) ;
			logger.error(String.format("(%d) (%s)", iRetCode, sRetMsg));
			paramMap.put("r_code", "-1");
			paramMap.put("r_msgcode", "ERROR.01");
		}
		
		return paramMap;
	}
	
	public String excuteCm(Map<String, Object> mapTrans) {
		
		NetClient netClt = new NetClient();
		
		String sCmdResult 	= "";
		String sStayPath 	= "";
		
		try {
		
			String sAgentAddr	= CommonUtil.isNull(mapTrans.get("agent_addr"));
			String sAgentPort	= CommonUtil.isNull(mapTrans.get("agent_port"));
			String sAgentId		= CommonUtil.isNull(mapTrans.get("agent_id"));
			String sTaskCode	= CommonUtil.isNull(mapTrans.get("task_code"));
			String sAgentPath	= CommonUtil.isNull(mapTrans.get("agent_path"));
			String sLocalPath	= CommonUtil.isNull(mapTrans.get("local_path"));
			String sCmd			= CommonUtil.isNull(mapTrans.get("use_cmd"));
			String fvc			= CommonUtil.isNull(mapTrans.get("fvc"));
			String count		= CommonUtil.isNull(mapTrans.get("count"));
			String ser_os		= CommonUtil.isNull(mapTrans.get("ser_os"));
			String agt_home		= CommonUtil.isNull(mapTrans.get("agt_home"));
			sTaskCode			= "CM";		
			String sDcrtAddr 	= AesCrypto.decrypt(CommonUtil.isNull(sAgentAddr));
			int iAgentPort 		= Integer.parseInt(sAgentPort);

			if(!count.equals("")) {
				
				String managerPath 	= ""; 
				String agentPath	= "";
				
				if(ser_os.equals("WINDOWS")) {
					managerPath = CommonUtil.getAgFilePath() + "/search_log_windows.ps1";
					agentPath	= agt_home + "/search_log_windows.ps1";
				}else {
					managerPath = CommonUtil.getAgFilePath() + "/search_log_linux.sh";
					agentPath	= agt_home + "/search_log_linux.sh";
				}
				
				String tCmd			= "";
				sTaskCode			= "TU";
				
				logger.info("managerPath ::: " + managerPath);
				logger.info("agentPath ::: " + agentPath);
				
				int iRet = netClt.connectAgent(sDcrtAddr, iAgentPort, sTaskCode, CommonProc.getRandom());
				
				iRet = netClt.transmitAgent(agentPath, managerPath, tCmd);
				if(iRet != netClt.iCodeSuccess) {
					logger.error(String.format("전송 오류 (%d) (%s)", iRet, netClt.getMsg(iRet)));
					netClt.closeAgent();
				}
				
				sTaskCode			= "CM";
				
				if(ser_os.equals("WINDOWS")) {
					tCmd				= "powershell Remove-Item " + agentPath + ".*";
					
					logger.info("cmd ::: " + tCmd);
					
					iRet = netClt.connectAgent(sDcrtAddr, iAgentPort, sTaskCode, CommonProc.getRandom());
					
					iRet = netClt.transmitAgent(sAgentPath, sStayPath, tCmd);
					if(iRet != netClt.iCodeSuccess) {
						logger.error(String.format("전송 오류 (%d) (%s)", iRet, netClt.getMsg(iRet)));
						netClt.closeAgent();
					}
				}else {
					tCmd				= "chmod 755 " + agentPath + "; rm -rf " + agentPath + ".*";
					
					logger.info("cmd ::: " + tCmd);
					
					iRet = netClt.connectAgent(sDcrtAddr, iAgentPort, sTaskCode, CommonProc.getRandom());
					
					iRet = netClt.transmitAgent(sAgentPath, sStayPath, tCmd);
					if(iRet != netClt.iCodeSuccess) {
						logger.error(String.format("전송 오류 (%d) (%s)", iRet, netClt.getMsg(iRet)));
						netClt.closeAgent();
					}
				}
				
			}
			
			logger.debug(String.format("접속 요청 (%s) (%s) (%s)", sDcrtAddr, iAgentPort, sTaskCode));
			
			int iRet = netClt.connectAgent(sDcrtAddr, iAgentPort, sTaskCode, CommonProc.getRandom());
	
			if(iRet != netClt.iCodeSuccess) {
				logger.error(String.format("접속 오류 (%d) (%s)", iRet, netClt.getMsg(iRet)));
			}
	
			//sAgentPath 	= "lib";
			
		    iRet = netClt.transmitAgent(sAgentPath, sStayPath, sCmd);
		    
		    if(iRet != netClt.iCodeSuccess) {
		    	logger.error(String.format("전송 오류 (%s)", netClt.getMsg(iRet)));
		    	netClt.closeAgent();
		    }
		    
		    sCmdResult = netClt.getCmdResult();
		    
		    // 가져온 파일 내용이 깨졌는지 확인할 때 아래 주석 풀어서 콘솔로그 확인
//		    System.out.println("sCmdResult : " + sCmdResult);
		    logger.debug("sCmdResult : " + sCmdResult);
		    
		    if(fvc.equals("") && count.equals("")) {
		    	sCmdResult = sCmdResult.replace("\n", "");
		    }
		    
		    //"nul" 이라는 안보이는 0값에 대한 처리(notpad++로 해당 파일 내용 확인시 nul로 찍히는 문자열)
		    sCmdResult = sCmdResult.replaceAll("\0", " ");
		    
		} catch(Exception e) {
			e.printStackTrace();
			logger.error("error : ", e);
		}
		finally {
			netClt.closeAgent();
		}
		
		return sCmdResult;
	}
	
	public String updateCronTab(Map<String, Object> mapTrans) {
		
		String r_msg			= CommonUtil.isNull(mapTrans.get("r_msg"));
		String r_out			= CommonUtil.isNull(mapTrans.get("r_out"));
		String cmd_owner		= CommonUtil.isNull(mapTrans.get("cmd_owner")); 
		String host				= CommonUtil.isNull(mapTrans.get("host"));
		String port				= CommonUtil.isNull(mapTrans.get("port"));
		String os_gb			= CommonUtil.isNull(mapTrans.get("os_gb"));
		String fvc				= CommonUtil.isNull(mapTrans.get("fvc"));
		String agent_addr		= CommonUtil.isNull(mapTrans.get("agent_addr"));
		String agent_port		= CommonUtil.isNull(mapTrans.get("agent_port"));
		String hostname			= CommonUtil.isNull(mapTrans.get("hostname"));
		String AgentFilepath	= "";
		
		//크론탭 개행처리
		r_out = r_out.replaceAll("\r", "");
		r_out = r_out + "\n";
		
		//크론탭 특수문자처리
		r_out = r_out.replaceAll("&amp;", "&");
		r_out = r_out.replaceAll("&apos;", "'");
		r_out = r_out.replaceAll("&quot;", "\"");
		r_out = r_out.replaceAll("&lt;", "<");
		r_out = r_out.replaceAll("&gt;", ">");
		
		if(os_gb.equals("LINUX")) {
			AgentFilepath	= "/var/spool/cron/" + cmd_owner;
		}else {
			AgentFilepath	= "/var/spool/cron/crontabs/" + cmd_owner;
		}
		
//		String ManagerFilepath	= CommonUtil.getMessage("crontab.file.upload.temp") + cmd_owner;
		//크론탭 호스트별관리
		String ManagerFilepath	= CommonUtil.getMessage("crontab.file.upload.temp") + hostname + "_" + cmd_owner;
		String ManagerPath	= CommonUtil.getMessage("crontab.file.upload.temp");
		
		List<Map<String, String>> listFiles = null;
		Map<String, String> reqMap = null;
		
		listFiles = new ArrayList<Map<String, String>>();
		reqMap = new HashMap<String, String>();
		
		reqMap.put("agent_addr"		, agent_addr);
		reqMap.put("agent_port"		, agent_port);
		reqMap.put("hostname"		, hostname);
		reqMap.put("fvc"			, fvc);
		reqMap.put("port"			, port);
		reqMap.put("cmd_owner"		, cmd_owner);
		reqMap.put("os_gb"			, os_gb);
		
		try {
			
			// 해당 폴더 없으면 생성.
			if ( !new File(ManagerPath).exists() ) {
				new File(ManagerPath).mkdirs(); 
			}
			
			//임시파일 매니저내 특정 디렉토리에 생성
	        File file = new File(ManagerFilepath);
	        FileWriter fw = new FileWriter(file);
	        fw.write(r_out);
	        fw.flush();
	        fw.close();
	        
	        listFiles.add(reqMap);
	        
	        //생성된 임시파일을 해당 서버의 해당계정에 맞는 CronTab 디렉토리로 덮어쓴다.
	        mapTrans.put("task_code", 	"TU");				
	        mapTrans.put("agent_addr", 	agent_addr);
	        mapTrans.put("agent_port", 	agent_port);
	        mapTrans.put("agent_path", 	AgentFilepath);
	        mapTrans.put("local_path", 	ManagerFilepath);
	        				
	        Map<String, Object> mapResult = excuteTransmit(mapTrans);
	        int iReCode = (Integer)mapResult.get("r_code");
	        String sReMsg = mapResult.get("r_msg").toString();
	        logger.info(String.format("파일 송신 결과 (%d) (%s)", iReCode, sReMsg));
	        
			
		} catch (Exception e) {
			// TODO: handle exception
			System.out.println("e.getMessage() : " + e.getMessage());
		}
        
		return host;

	}
}
