package com.ghayoun.works.service;

import java.io.*;
import java.sql.Connection;
import java.util.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;

import com.ghayoun.works.domain.*;
import com.ghayoun.common.util.*;
import com.ghayoun.works.repository.*;
import com.ibatis.sqlmap.client.SqlMapClient;

public class MBoardServiceImpl implements MBoardService {
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private WorksDao worksDao;
	public void setWorksDao(WorksDao worksDao) {
		this.worksDao = worksDao;
	}
	private WorksPrcDao worksPrcDao;
	public void setWorksPrcDao(WorksPrcDao worksPrcDao) {
		this.worksPrcDao = worksPrcDao;
	}
    
	public List<MBoardBean> dGetMBoardCodeList(Map map){
		return worksDao.dGetMBoardCodeList(map);
	}
    public List<MBoardBean> dGetMBoardCodeMList(Map map){
    	return worksDao.dGetMBoardCodeMList(map);
	}
    public List<MBoardBean> dGetMBoardCodeBList(Map map){
    	return worksDao.dGetMBoardCodeBList(map);
	}
    
    public List<MBoardBean> dGetMBoardFileList(Map map){
    	return worksDao.dGetMBoardFileList(map);
	}
    public List<MBoardBean> dGetMBoardList(Map map){
    	return worksDao.dGetMBoardList(map);
	}
	
    
    //procedure
	
	public synchronized Map dPrcMBoardCodeM(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		try{
			if("ins".equals(map.get("flag")) || map.get("m_code_cd").getClass().equals(String.class)){
				rMap = worksPrcDao.dPrcMBoardCodeM(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}else{
				Map<String,String> reMap = new HashMap<String,String>();
				Set kSet = map.keySet();
				
				String m_code_cds[] = (String[])map.get("m_code_cd");
				for(int i=0;i<m_code_cds.length;i++){
					
					Iterator<String> iter = kSet.iterator();
					while(iter.hasNext()){
						String key = iter.next();
						
						if(map.get(key).getClass().equals(String.class)){
							reMap.put(key,(String)map.get(key));
						}else if(map.get(key).getClass().equals(String[].class)){
							reMap.put(key,((String[])map.get(key))[i]);
						}
					}
					
					rMap = worksPrcDao.dPrcMBoardCodeM(reMap);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				}
			}
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}

	public synchronized Map dPrcMBoardCodeB(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		try{
			if("ins".equals(map.get("flag")) || map.get("b_code_cd").getClass().equals(String.class)){
				rMap = worksPrcDao.dPrcMBoardCodeB(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}else{
				Map<String,String> reMap = new HashMap<String,String>();
				Set kSet = map.keySet();
				
				String b_code_cds[] = (String[])map.get("b_code_cd");
				for(int i=0;i<b_code_cds.length;i++){
					
					Iterator<String> iter = kSet.iterator();
					while(iter.hasNext()){
						String key = iter.next();
						
						if(map.get(key).getClass().equals(String.class)){
							reMap.put(key,(String)map.get(key));
						}else if(map.get(key).getClass().equals(String[].class)){
							reMap.put(key,((String[])map.get(key))[i]);
						}
					}
					
					rMap = worksPrcDao.dPrcMBoardCodeB(reMap);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				}
			}
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	
	public synchronized Map dPrcMBoard(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		try{
			List<MBoardBean> bFileList = null;
			if("udt".equals(map.get("flag")) || "del".equals(map.get("flag")) ){
				Map m = new HashMap();
				m.put("s_b_cd",map.get("b_cd"));
				bFileList = worksDao.dGetMBoardFileList(m);
			}	
			
			rMap = worksPrcDao.dPrcMBoard(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			
			if("ins".equals(map.get("flag"))) map.put("b_cd",rMap.get("r_out"));
			
			rMap = this.dPrcMBoardFile(map, rMap, bFileList);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			
			rMap.put("b_cd",map.get("b_cd"));
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	private synchronized Map dPrcMBoardFile(Map map, Map rMap, List<MBoardBean> bFileList) throws Exception{
		String r_code = "";
		
		try{
			MultipartHttpServletRequest multi = (MultipartHttpServletRequest) map.get("MREQUEST");
			
			if("del".equals(map.get("flag"))){
				for(int i=0;bFileList!=null&&i<bFileList.size();i++){
					MBoardBean bean = bFileList.get(i);
					
					String file_path = CommonUtil.getDefaultFilePath();
					file_path+=CommonUtil.getMessage("FILE.PATH.MBOARD");
					file_path+=("/"+CommonUtil.isNull(bean.getB_file_ym()));
					
					try{//예외나도 걍 넘어감.
						new File(file_path,CommonUtil.isNull(bean.getB_file_nm())).delete();
					}catch(Exception e){}
				}
			}else if("ins".equals(map.get("flag")) || "udt".equals(map.get("flag")) ){
				if("udt".equals(map.get("flag")) ){
					String del_file_seqs = CommonUtil.isNull(map.get("del_file_seqs"));
					
					if(!"".equals(del_file_seqs)){
						String[] aDel_file_seq = del_file_seqs.split(",");
						
						map.put("flag","del");
						for(int i=0;i<aDel_file_seq.length;i++){
							map.put("b_file_seq",aDel_file_seq[i]);
							rMap = worksPrcDao.dPrcMBoardFile(map);
							r_code = CommonUtil.isNull(rMap.get("r_code"));
							if( !"1".equals(r_code) ) return rMap;
						}
						
						for(int i=0;bFileList!=null&&i<bFileList.size();i++){
							MBoardBean bean = bFileList.get(i);
							
							int iChk=0;
							for(int j=0;j<aDel_file_seq.length;j++){
								if(aDel_file_seq[j].equals(bean.getB_file_seq())) iChk++;
							}
							if(iChk==0) continue;
							
							String file_path = CommonUtil.getDefaultFilePath();
							file_path+=CommonUtil.getMessage("FILE.PATH.MBOARD");
							file_path+=("/"+CommonUtil.isNull(bean.getB_file_ym()));
							
							try{//예외나도 걍 넘어감.
								new File(file_path,CommonUtil.isNull(bean.getB_file_nm())).delete();
							}catch(Exception e){}
						}
					}
				}
				
				Iterator fileNameIterator = multi.getFileNames();
				while (fileNameIterator.hasNext()) {
					
					List<MultipartFile> multiFiles = multi.getFiles((String) fileNameIterator.next());
					
					for(int i=0;multiFiles!=null&&i<multiFiles.size();i++){
						MultipartFile multiFile = multiFiles.get(i);
						
						if(!multiFile.isEmpty()){
							map.put("flag","ins");
							
							map.put("b_file_ym", CommonUtil.getCurDate("YM"));
							map.put("b_file_nm", System.currentTimeMillis()+"."+CommonUtil.getFileKb(multiFile.getOriginalFilename()));
							map.put("b_file_nm_org", multiFile.getOriginalFilename());
							
							rMap = worksPrcDao.dPrcMBoardFile(map);
							r_code = CommonUtil.isNull(rMap.get("r_code"));
							if( !"1".equals(r_code) ) return rMap;
							
							String file_path = CommonUtil.getDefaultFilePath();
							file_path+=CommonUtil.getMessage("FILE.PATH.MBOARD");
							file_path+=("/"+CommonUtil.isNull(map.get("b_file_ym")));
							
							logger.debug("file_path:"+file_path);
							logger.debug("file_nm:"+CommonUtil.isNull(map.get("b_file_nm")));
							logger.debug("file_nm_org:"+CommonUtil.isNull(map.get("b_file_nm_org")));
							if(!FileUpload.uploadFormFile(multiFile, file_path, CommonUtil.isNull(map.get("b_file_nm")))){
								throw new Exception("uploadFormFile");
							}
						}
					}
				}
			}
			
		}catch(Exception e){
			rMap.put("r_code", "-1");
			rMap.put("r_msgcode", "ERROR.22");
			rMap.put("r_msg",e.getMessage());
		}
		
		return rMap;
	}
}
