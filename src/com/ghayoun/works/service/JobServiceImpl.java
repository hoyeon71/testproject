package com.ghayoun.works.service;

import java.io.*;
import java.util.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import net.sf.json.JSONArray;
import net.sf.json.JSONObject;

import org.json.simple.parser.JSONParser;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.works.domain.*;
import com.ghayoun.chk.ActJobChk;
import com.ghayoun.common.util.*;
import com.ghayoun.ctm.CtmEmDb;
import com.ghayoun.ctm.CtmExe;
import com.ghayoun.ctm.CtmWorks;
import com.ghayoun.ctm.bean.*;
import com.ghayoun.my.MyInfo;
import com.ghayoun.works.repository.*;
import com.google.gson.JsonParser;
import com.sun.org.apache.bcel.internal.generic.NEWARRAY;

import org.springframework.web.multipart.*;

public class JobServiceImpl implements JobService {
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private WorksDao worksDao;
	public void setWorksDao(WorksDao worksDao) {
		this.worksDao = worksDao;
	}
	private WorksPrcDao worksPrcDao;
	public void setWorksPrcDao(WorksPrcDao worksPrcDao) {
		this.worksPrcDao = worksPrcDao;
	}

	public JobBean dGetJobMemo(Map map){
		return worksDao.dGetJobMemo(map);
	}

	public String dGetJobMemoCtm(Map map){
		return worksDao.dGetJobMemoCtm(map);
	}
	
	public List<JobBean> dGetDocWorkList(Map map){
		return worksDao.dGetDocWorkList(map);
	}
	public List<JobBean> dGetDocJobList(Map map){
		return worksDao.dGetDocJobList(map);
	}
	public List<AttachBean> dGetDocFileList(Map map){
		return worksDao.dGetDocFileList(map);
	}
	public List<JobBean> dGetDocJobErrList(Map map){
		return worksDao.dGetDocJobErrList(map);
	}
	
	public List<JobBean> dGetJobVerHisList(Map map){
		return worksDao.dGetJobVerHisList(map);
	}
	public List<JobBean> dGetJobLkVerHisList(Map map){
		return worksDao.dGetJobLkVerHisList(map);
	}
	
	public List<JobBean> dGetDefJobWorkCntList(Map map) {
		return worksDao.dGetDefJobWorkCntList(map);
	}
	public List<JobBean> dGetActJobWorkCntList(Map map) {
		return worksDao.dGetActJobWorkCntList(map);
	}
	
	public List<JobBean> dGetDefJobDocUdt(Map map) {
		return worksDao.dGetDefJobDocUdt(map);
	}
	
	public List<JobBean> dGetDefJobUdt(Map map) {
		
		if(map.get("s_udt_job_ids") !=null && map.get("s_udt_job_ids").getClass().equals(String.class)){
			
			String s_udt_job_ids = CommonUtil.isNull(map.get("s_udt_job_ids"));
			
			if(!"".equals(s_udt_job_ids)){
				List<String> lTmp = new ArrayList<String>();
				String[] aTmp = s_udt_job_ids.split("\n");
				for(int i=0;i<aTmp.length;i++){
					lTmp.add(aTmp[i].trim().replaceAll("&apos;", ""));
				}
				map.put("s_udt_job_ids", lTmp);
			}
		}
		return worksDao.dGetDefJobUdt(map);
	}
	
	public List<JobBean> dGetDefDocJobUdt(Map map) {
		
		if(map.get("s_udt_job_ids") !=null && map.get("s_udt_job_ids").getClass().equals(String.class)){
			
			String s_udt_job_ids = CommonUtil.isNull(map.get("s_udt_job_ids"));
			
			if(!"".equals(s_udt_job_ids)){
				List<String> lTmp = new ArrayList<String>();
				String[] aTmp = s_udt_job_ids.split("\n");
				for(int i=0;i<aTmp.length;i++){
					lTmp.add(aTmp[i].trim().replaceAll("&apos;", ""));
				}
				map.put("s_udt_job_ids", lTmp);
			}
		}
		return worksDao.dGetDefDocJobUdt(map);
	}
	
	public List<JobBean> dGetDefJobUdtLk(Map map) {
		
		String s_udt_job_ids = CommonUtil.isNull(map.get("s_udt_job_ids"));
		
		if(!"".equals(s_udt_job_ids)){
			List<String> lTmp = new ArrayList<String>();
			String[] aTmp = s_udt_job_ids.split("\n");
			for(int i=0;i<aTmp.length;i++){
				lTmp.add(aTmp[i].trim().replaceAll("&apos;", ""));
			}
			map.put("s_udt_job_ids", lTmp);
		}
		
		return worksDao.dGetDefJobUdtLk(map);
	}
	
	public List<JobBean> dGetDefDocJobUdtLk(Map map) {
		
		String s_udt_job_ids = CommonUtil.isNull(map.get("s_udt_job_ids"));
		
		if(!"".equals(s_udt_job_ids)){
			List<String> lTmp = new ArrayList<String>();
			String[] aTmp = s_udt_job_ids.split("\n");
			for(int i=0;i<aTmp.length;i++){
				lTmp.add(aTmp[i].trim().replaceAll("&apos;", ""));
			}
			map.put("s_udt_job_ids", lTmp);
		}
		
		return worksDao.dGetDefDocJobUdtLk(map);
		
	}
	
	public List<JobBean> dGetDefJobDocLkUdt(Map map) {
		return worksDao.dGetDefJobDocLkUdt(map);
	}
	
	public List<JobBean> dGetDefJobList(Map map) {
		
		String lk_sort_yn 	= CommonUtil.isNull(map.get("lk_sort_yn"));
		String job_kind 	= CommonUtil.isNull(map.get("s_job_kind"));
		
		if(map.get("s_job_ids") !=null && map.get("s_job_ids").getClass().equals(String.class)){
			
			String s_job_ids = CommonUtil.isNull(map.get("s_job_ids"));
			
			if(!"".equals(s_job_ids)){
				List<String> lTmp = new ArrayList<String>();
				String[] aTmp = s_job_ids.split("\n");
				for(int i=0;i<aTmp.length;i++){
					lTmp.add(aTmp[i].trim());
				}
				map.put("s_job_ids", lTmp);
			}
		}
		
		if("Y".equals(lk_sort_yn)){
			
			if("IPL".equals(job_kind)){
				
				Map mTmp = new HashMap();
				
				mTmp.put("s_job_kind", 	map.get("s_job_kind"));
				mTmp.put("s_plan", 		map.get("s_job_work"));
				mTmp.put("s_only_grp", 	"Y");
				
				List<JobBean> planList = worksDao.dGetPlanDefLkList(mTmp);
				
				return CommonUtil.toJobLkPlanSort(
						CommonUtil.toJobLkSort(worksDao.dGetDefJobList(map), worksDao.dGetDefJobLkList(map))
						,planList
						);
			}else{
				return CommonUtil.toJobLkSort(worksDao.dGetDefJobList(map), worksDao.dGetDefJobLkList(map));
			}
			
		}else return worksDao.dGetDefJobList(map);
	}
	 
	public List<JobBean> dGetDefJobLkList(Map map){
		if(map.get("s_job_ids") !=null && map.get("s_job_ids").getClass().equals(String.class)){
			String s_job_ids = CommonUtil.isNull(map.get("s_job_ids"));
			if(!"".equals(s_job_ids)){
				List<String> lTmp = new ArrayList<String>();
				String[] aTmp = s_job_ids.split("\n");
				for(int i=0;i<aTmp.length;i++){
					lTmp.add(aTmp[i].trim());
				}
				map.put("s_job_ids", lTmp);
			}
		}
		
		return worksDao.dGetDefJobLkList(map);
	}
	
	public List<JobBean> dGetActJobList(Map map) {
		
		String lk_sort_yn 	= CommonUtil.isNull(map.get("lk_sort_yn"));
		String job_kind 	= CommonUtil.isNull(map.get("s_job_kind"));
		String s_ex 			= CommonUtil.isNull(map.get("s_ex"));
		
		//System.out.println("job_id################### : " + map.get("job_id"));
		//System.out.println("s_ex################### : " + s_ex);
		
		List<String> s_job_statuses = CommonUtil.getParamList(map, "s_job_statuses");
		
		if ( s_job_statuses.size() > 0 ) {
			map.put("s_job_statuses", s_job_statuses);
		}
		
		if ( map.get("s_job_ids") !=null && map.get("s_job_ids").getClass().equals(String.class) ) {
			
			String s_job_ids = CommonUtil.isNull(map.get("s_job_ids"));
			
			if ( !"".equals(s_job_ids) ) {
				
				List<String> lTmp 	= new ArrayList<String>();
				String[] aTmp 		= s_job_ids.split("\n");
				
				for ( int i = 0; i < aTmp.length; i++ ) {
					lTmp.add(aTmp[i].trim());
				}
				
				map.put("s_job_ids", lTmp);
			}
		}
		
		if ( "Y".equals(lk_sort_yn) ) {
			
			if ( "IPL".equals(job_kind) ) {
				
				Map mTmp = new HashMap();
				
				mTmp.put("s_job_kind", 	map.get("s_job_kind"));
				mTmp.put("s_plan", 		map.get("s_job_work"));
				mTmp.put("s_order_ymd", map.get("s_order_ymd"));
				mTmp.put("s_only_grp", 	"Y");
				
				List<JobBean> planList = worksDao.dGetPlanActLkList(mTmp);
				
				return CommonUtil.toJobLkPlanSort(
						CommonUtil.toJobLkSort(worksDao.dGetActJobList(map), worksDao.dGetActJobLkList(map))
						,planList
						);
				
			} else {
				
				return CommonUtil.toJobLkSort(worksDao.dGetActJobList(map), worksDao.dGetActJobLkList(map));
			}
			
		} else {
			
			return worksDao.dGetActJobList(map);
		}
	}
	
	public List<JobBean> dGetActJobLkList(Map map){
		if(map.get("s_job_ids") !=null && map.get("s_job_ids").getClass().equals(String.class)){
			String s_job_ids = CommonUtil.isNull(map.get("s_job_ids"));
			if(!"".equals(s_job_ids)){
				List<String> lTmp = new ArrayList<String>();
				String[] aTmp = s_job_ids.split("\n");
				for(int i=0;i<aTmp.length;i++){
					lTmp.add(aTmp[i].trim());
				}
				map.put("s_job_ids", lTmp);
			}
		}
		
		return worksDao.dGetActJobLkList(map);
	}
	
	public List<JobBean> dGetActJobLogAllList(Map map){
		return worksDao.dGetActJobLogAllList(map);
	}
	public List<JobBean> dGetActJobLogList(Map map){
		return worksDao.dGetActJobLogList(map);
	}
	
	public List<JobBean> dGetActJobHisList(Map map){
		return worksDao.dGetActJobHisList(map);
	}

	public List<JobBean> dGetActJobAlarmList(Map map){
		CommonUtil.setParamLinetoList(map, "s_job_ids");
		CommonUtil.setParamLinetoList(map, "s_job_id_seqs");
		CommonUtil.setParamLinetoList(map, "s_log_gbs");
		
		return worksDao.dGetActJobAlarmList(map);
	}

	public List<JobBean> dGetDefSvrGrpCntList(Map map){
		return worksDao.dGetDefSvrGrpCntList(map);
	}
	public List<JobBean> dGetActSvrGrpCntList(Map map){
		return worksDao.dGetActSvrGrpCntList(map);
	}
	
	public List<JobBean> dGetDefJobNodeCntList(Map map){
		return worksDao.dGetDefJobNodeCntList(map);
	}
	public List<JobBean> dGetActJobNodeCntList(Map map){
		return worksDao.dGetActJobNodeCntList(map);
	}
	
	public List<JobBean> dGetDefJobNodeGrpCntList(Map map) {
		return worksDao.dGetDefJobNodeGrpCntList(map);
	}
	public List<JobBean> dGetActJobNodeGrpCntList(Map map) {
		return worksDao.dGetActJobNodeGrpCntList(map);
	}
	
	public List<JobBean> dGetDefSvrGrpNodeCntList(Map map){
		return worksDao.dGetDefSvrGrpNodeCntList(map);
	}
	public List<JobBean> dGetActSvrGrpNodeCntList(Map map){
		return worksDao.dGetActSvrGrpNodeCntList(map);
	}
	
	public List<JobBean> dGetDefSvrGrpNodeLkList(Map map) {
		return worksDao.dGetDefSvrGrpNodeLkList(map);
	}
	public List<JobBean> dGetActSvrGrpNodeLkList(Map map) {
		return worksDao.dGetActSvrGrpNodeLkList(map);
	}
	
	public List<JobBean> dGetActSvrGrpNodeGrpCntList(Map map){
		return worksDao.dGetActSvrGrpNodeGrpCntList(map);
	}
	
	public List<JobBean> dGetChkNodeItemList(Map map){
		if(map.get("s_job_ids") !=null && map.get("s_job_ids").getClass().equals(String.class)){
			String s_job_ids = CommonUtil.isNull(map.get("s_job_ids"));
			if(!"".equals(s_job_ids)){
				List<String> lTmp = new ArrayList<String>();
				String[] aTmp = s_job_ids.split("\n");
				for(int i=0;i<aTmp.length;i++){
					lTmp.add(aTmp[i].trim());
				}
				map.put("s_job_ids", lTmp);
			}
		}
		
		return worksDao.dGetChkNodeItemList(map);
	}
	
	public List<JobBean> dGetChkSysNodeItemList(Map map) {
		map.put("s_order_ymd", CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H")));
		
		return worksDao.dGetChkSysNodeItemList(map);
	}
	
	public List<JobBean> dGetChkSysNodeItemReportList(Map map) {
		return worksDao.dGetChkSysNodeItemReportList(map);
	}
	
	public List<JobBean> dGetPlanDefLkList(Map map){
		return worksDao.dGetPlanDefLkList(map);
	}
	
	public List<JobBean> dGetPlanActLkList(Map map){
		return worksDao.dGetPlanActLkList(map);
	}
	
	public List<JobBean> dGetPlanActList(Map map) {
		return worksDao.dGetPlanActList(map);
	}

	public List<KMBean> dGetKMList(Map map) {
		return worksDao.dGetKMList(map);
	}

	public List<KMBean> dGetKMBvList(Map map) {
		return worksDao.dGetKMBvList(map);
	}
	
	public List<DrFlowBean> dGetDrFlowDefList(Map map){
		return worksDao.dGetDrFlowDefList(map);
	}
	public List<DrFlowBean> dGetDrFlowDefUserList(Map map){
		return worksDao.dGetDrFlowDefUserList(map);
	}
	public List<DrFlowBean> dGetDrFlowActList(Map map){
		return worksDao.dGetDrFlowActList(map);
	}
	public List<DrFlowBean> dGetDrFlowActUserList(Map map){
		return worksDao.dGetDrFlowActUserList(map);
	}
	
	public List<JobBean> dGetJobApprovalShChkList(Map map){
		return worksDao.dGetJobApprovalShChkList(map);
	}
	
	public List<JobBean> dGetCmdOwnerList(Map map){
		return worksDao.dGetCmdOwnerList(map);
	}
	
	public List<JobBean> dGetDeptUserlist02(Map map){
		return worksDao.dGetDeptUserList02(map); 
	}
	
	public List<JobBean> dGetDeptUserlist03(Map map){
		return worksDao.dGetDeptUserList03(map); 
	}
	
	public List<JobBean> dGetGroupUserList(Map map){
		return worksDao.dGetGroupUserList(map); 
	}
	
	public List<JobBean> dGetErrorSmsGroupUserList(Map map){
		return worksDao.dGetErrorSmsGroupUserList(map); 
	}
	
	//procedure
	public synchronized Map dPrcDefJob(Map map) throws Exception{
		
		Map rMap = new HashMap();
		String r_code = "";
		
		String flag			= CommonUtil.isNull(map.get("flag"));
		String udt_all		= CommonUtil.isNull(map.get("udt_all"));
		String doc_job_cd	= CommonUtil.isNull(map.get("doc_job_cd"));
		String ss_user_cd	= CommonUtil.isNull(map.get("ss_user_cd"));
		String ss_user_gb	= CommonUtil.isNull(map.get("ss_user_gb"));
		String doc_state	= CommonUtil.isNull(map.get("doc_state"));
		String doc_gb		= CommonUtil.isNull(map.get("doc_gb"));
		String udt_job_id	= CommonUtil.isNull(map.get("udt_job_id"));
		
		String s_job_ids	= "";
		try{
			List<Map<String,Object>> paramMapList = new ArrayList<Map<String,Object>>();
			if(map.get("job_id").getClass().equals(String.class)){
				Map<String,Object> mTmp = new HashMap<String,Object>();
				Iterator<String> iter = map.keySet().iterator();
				while(iter.hasNext()){
					String key = iter.next();
					String job_id = (String)map.get("job_id");
					s_job_ids = job_id;
					mTmp.put(key.replaceAll(job_id+"__", ""),map.get(key));
				}
				
				paramMapList.add(mTmp);
			}else{
				String job_ids[] = (String[])map.get("job_id");
				for(int i=0;i<job_ids.length;i++){
					Map<String,Object> mTmp = new HashMap<String,Object>();
					s_job_ids += job_ids[i] + "\n";
					Iterator<String> iter = map.keySet().iterator();
					while(iter.hasNext()){
						String key = iter.next();
						
						if(map.get(key).getClass().equals(String.class)){
							if(key.indexOf("__cmd_param")>-1 || key.indexOf("__job_desc")>-1 || key.indexOf("__err_desc")>-1 
									|| key.indexOf("__in_job_id")>-1 || key.indexOf("__in_opt")>-1 || key.indexOf("__in_ret")>-1
								){
								if(key.indexOf(job_ids[i]+"__")>-1) mTmp.put(key.replaceAll(job_ids[i]+"__", ""),(String)map.get(key));
							}else{
								mTmp.put(key,(String)map.get(key));
							}
						}else if(map.get(key).getClass().equals(String[].class)){
							if(key.indexOf("__in_job_id")>-1 || key.indexOf("__in_opt")>-1 || key.indexOf("__in_ret")>-1){
								if(key.indexOf(job_ids[i]+"__")>-1) mTmp.put(key.replaceAll(job_ids[i]+"__", ""),((String[])map.get(key)));
							}else{
								mTmp.put(key,((String[])map.get(key))[i]);
							}
							
						}
						
					}
					
					paramMapList.add(mTmp);
				}
			}
			
			if("ins".equals(flag)||"udt".equals(flag)||"reset_udt_state".equals(flag)){
				for(int i=0;i<paramMapList.size();i++){
					Map<String,Object> mTmp = paramMapList.get(i);
					String job_id = CommonUtil.isNull(mTmp.get("job_id"));
					//if(!"01".equals(mTmp.get(job_id+"__prc_gb"))) continue;
					
					List<Map<String,Object>> lTmp = new ArrayList<Map<String,Object>>();
					if(mTmp.get("in_job_id")!=null){
						if(mTmp.get("in_job_id").getClass().equals(String.class)){
							lTmp.add(mTmp);
						}else{
							String in_job_ids[] = (String[])mTmp.get("in_job_id");
							for(int j=0;j<in_job_ids.length;j++){
								Map<String,Object> m = new HashMap<String,Object>();
								
								Iterator<String> iter = mTmp.keySet().iterator();
								while(iter.hasNext()){
									String key = iter.next();
									
									if(mTmp.get(key)!=null){
										if(mTmp.get(key).getClass().equals(String.class)){
											m.put(key,(String)mTmp.get(key));
										}else if(mTmp.get(key).getClass().equals(String[].class)){
											m.put(key,((String[])mTmp.get(key))[j]);
										}
									}
									
								}
								lTmp.add(m);
							}
						}
						
					}
					
					if("udt".equals(flag) && "Y".equals(udt_all) ){
//						일반사용자가 권한이 있는 등록된 작업을 수정 시
						if("02".equals(doc_state) && "udt".equals(flag) && !"99".equals(ss_user_gb)){
//							mTmp.put("flag", "del_lk_doc");
							mTmp.put("flag", "del_lk_udt");
						}else{
							mTmp.put("flag", "del_lk");
							mTmp.put("udt_job_id", udt_job_id);
						}  
						rMap = worksPrcDao.dPrcDefJob(mTmp);
						r_code = CommonUtil.isNull(rMap.get("r_code"));
						if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
						
					}
					
					
//					if("ins".equals(flag) || ("udt".equals(flag) && "Y".equals(udt_all) && "00".equals(ss_user_cd)) ){
					//선행작업 등록 및 수정
					if("ins".equals(flag) || ("udt".equals(flag) && "Y".equals(udt_all) ) ){
						for(int j=0;j<lTmp.size();j++){
							Map<String,Object> m = lTmp.get(j);
							
							if("".equals(CommonUtil.isNull(m.get("in_job_id")))) continue;
							
							if("02".equals(doc_state) && "udt".equals(flag) && !"99".equals(ss_user_gb)){
								
								m.put("doc_job_cd", doc_job_cd);
//								m.put("flag", "ins_lk_doc");
								m.put("flag", "udt_job_lk");
							}else  m.put("flag", "ins_lk");
							
							rMap = worksPrcDao.dPrcDefJobLk(m);
							r_code = CommonUtil.isNull(rMap.get("r_code"));
							if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
						}
					}
					
					//일반사용자가 권한이 있는 등록된 작업을 수정 시
					if("udt".equals(flag) && "Y".equals(udt_all) && !"99".equals(ss_user_gb) && "02".equals(doc_state)){
						mTmp.put("flag", "job_udt");
						rMap = worksPrcDao.dPrcDefJob(mTmp);
						r_code = CommonUtil.isNull(rMap.get("r_code"));
						if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
					}
					
					//일반사용자가 작업등록 시 
					if("ins".equals(flag) && !"99".equals(ss_user_gb) && "".equals(doc_state)){
						mTmp.put("flag", "ins");
						rMap = worksPrcDao.dPrcDefJob(mTmp); 
						r_code = CommonUtil.isNull(rMap.get("r_code"));
						if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
					}
					
					if(flag.equals("reset_udt_state")) {
						rMap = worksPrcDao.dPrcDefJob(mTmp);
						r_code = CommonUtil.isNull(rMap.get("r_code"));
						if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
					}
				}
			}
			
			Map<String,Object> pChk = new HashMap<String,Object>();
			pChk.put("report_yn", CommonUtil.getMessage("JOB.APPROVAL_UDT_YN"));
			
			for(int i=0;i<paramMapList.size();i++){
				Map<String,Object> mTmp = paramMapList.get(i);
				
				if("del".equals(flag) && "Y".equals(pChk.get("report_yn"))){
					pChk.put("job_id", mTmp.get("job_id"));
					if(worksDao.dGetDefJobList(pChk).size()>0) continue;
				}
				
				String job_id = CommonUtil.isNull(mTmp.get("job_id"));
				String cmd_owner = CommonUtil.isNull(mTmp.get("cmd_owner"));
				String cmd = CommonUtil.isNull(mTmp.get("cmd"));
				String cmd_param = CommonUtil.isNull(mTmp.get("cmd_param"));
				
				if("ins".equals(flag)||"udt".equals(flag)){
					//if( CommonUtil.isForceConfirm(CommonUtil.isNull(mTmp.get("job_kind")), cmd_owner, cmd, cmd_param) ) mTmp.put("confirm_yn", "Y");
				}
				
				if(!"".equals(doc_job_cd) && "udt".equals(flag)){
					mTmp.put("flag", "udt_doc");
				}else if( ( "".equals(doc_state) || ( "04".equals(doc_state) && "01".equals(doc_gb) ) ) && "udt".equals(flag)) {
					mTmp.put("flag", flag);
					rMap = worksPrcDao.dPrcDefJob(mTmp);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
				}else if("99".equals(ss_user_gb)) { 
					mTmp.put("flag", flag);
				}
				
				if(!"99".equals(ss_user_gb)) {
					//일반사용자가 승인되지않은 작업을 삭제시
					if("del".equals(flag) && !"99".equals(ss_user_gb)){
						rMap = worksPrcDao.dPrcDefJob(mTmp);
						r_code = CommonUtil.isNull(rMap.get("r_code"));
					}
				}else {
					rMap = worksPrcDao.dPrcDefJob(mTmp);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
				}
				
				if("restore".equals(flag)){
					rMap = worksPrcDao.dPrcDefJob(mTmp);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
				}
				
				if( !"1".equals(r_code) ){
					String r_out = CommonUtil.isNull(rMap.get("r_out"));
					//if("02".equals(r_out)||"03".equals(r_out)){
					//	mTmp.put(job_id+"__prc_gb", r_out);
					//	continue;
					//}
					throw new DefaultServiceException(rMap);
				}else{
				//	mTmp.put(job_id+"__prc_gb", "01");
				}
			}
			
			//for(int i=0;i<paramMapList.size();i++){
			//	Map<String,Object> mTmp = paramMapList.get(i);
			//	String job_id = CommonUtil.isNull(mTmp.get("job_id"));
			//	rMap.put(job_id+"__prc_gb", mTmp.get(job_id+"__prc_gb"));
			//}
			rMap.put("s_job_ids", s_job_ids);
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			
			if("udt".equals(flag) && "Y".equals(udt_all) && !"99".equals(ss_user_gb) && "02".equals(doc_state) && "".equals(udt_job_id)) {
				rMap.put("udt_job_id", rMap.get("job_id"));
			}
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public synchronized Map dPrcActJob(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		String flag = CommonUtil.isNull(map.get("flag"));
		try{
			List<Map<String,Object>> paramMapList = new ArrayList<Map<String,Object>>();
			if(map.get("job_id").getClass().equals(String.class)){
				Map<String,Object> mTmp = new HashMap<String,Object>();
				Iterator<String> iter = map.keySet().iterator();
				while(iter.hasNext()){
					String key = iter.next();
					String job_id = (String)map.get("job_id");
					
					mTmp.put(key.replaceAll(job_id+"__", ""),map.get(key));
				}
				
				paramMapList.add(mTmp);
			}else{
				String job_ids[] = (String[])map.get("job_id");
				for(int i=0;i<job_ids.length;i++){
					Map<String,Object> mTmp = new HashMap<String,Object>();
					
					Iterator<String> iter = map.keySet().iterator();
					while(iter.hasNext()){
						String key = iter.next();
						
						if(map.get(key).getClass().equals(String.class)){
							if(key.indexOf("__cmd_param")>-1 || key.indexOf("__job_desc")>-1 || key.indexOf("__err_desc")>-1 
									|| key.indexOf("__in_job_id")>-1 || key.indexOf("__in_opt")>-1 || key.indexOf("__in_ret")>-1
								){
								if(key.indexOf(job_ids[i]+"__")>-1) mTmp.put(key.replaceAll(job_ids[i]+"__", ""),(String)map.get(key));
							}else{
								mTmp.put(key,(String)map.get(key));
							}
						}else if(map.get(key).getClass().equals(String[].class)){
							if(key.indexOf("__in_job_id")>-1 || key.indexOf("__in_opt")>-1 || key.indexOf("__in_ret")>-1){
								if(key.indexOf(job_ids[i]+"__")>-1) mTmp.put(key.replaceAll(job_ids[i]+"__", ""),((String[])map.get(key)));
							}else{
								mTmp.put(key,((String[])map.get(key))[i]);
							}
							
						}
						
					}
					
					paramMapList.add(mTmp);
				}
			}
			
			for(int i=0;i<paramMapList.size();i++){
				Map<String,Object> mTmp = paramMapList.get(i);
				String job_id = CommonUtil.isNull(mTmp.get("job_id"));
				
				rMap = worksPrcDao.dPrcActJob(mTmp);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ){
					String r_out = CommonUtil.isNull(rMap.get("r_out"));
					//if("03".equals(r_out)||"04".equals(r_out)){
					//	mTmp.put(job_id+"__prc_gb", r_out);
					//	continue;
					//}
					throw new DefaultServiceException(rMap);
				}else{
					//mTmp.put(job_id+"__prc_gb", "01");
				}
			}
			
			///*lk_udt
			if("udt".equals(flag)){
				for(int i=0;i<paramMapList.size();i++){
					Map<String,Object> mTmp = paramMapList.get(i);
					String job_id = CommonUtil.isNull(mTmp.get("job_id"));
					//if(!"01".equals(mTmp.get(job_id+"__prc_gb"))) continue;
					
					List<Map<String,Object>> lTmp = new ArrayList<Map<String,Object>>();
					if(mTmp.get("in_job_id")!=null){
						if(mTmp.get("in_job_id").getClass().equals(String.class)){
							lTmp.add(mTmp);
						}else{
							String in_job_ids[] = (String[])mTmp.get("in_job_id");
							for(int j=0;j<in_job_ids.length;j++){
								Map<String,Object> m = new HashMap<String,Object>();
								
								Iterator<String> iter = mTmp.keySet().iterator();
								while(iter.hasNext()){
									String key = iter.next();
									
									if(mTmp.get(key)!=null){
										if(mTmp.get(key).getClass().equals(String.class)){
											m.put(key,(String)mTmp.get(key));
										}else if(mTmp.get(key).getClass().equals(String[].class)){
											m.put(key,((String[])mTmp.get(key))[j]);
										}
									}
									
								}
								lTmp.add(m);
							}
						}
						
					}
					
					mTmp.put("flag", "del_lk");
					rMap = worksPrcDao.dPrcActJob(mTmp);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
					
					for(int j=0;j<lTmp.size();j++){
						Map<String,Object> m = lTmp.get(j);
						
						if("".equals(CommonUtil.isNull(m.get("in_job_id")))) continue;
						
						m.put("flag", "ins_lk");
						rMap = worksPrcDao.dPrcActJobLk(m);
						r_code = CommonUtil.isNull(rMap.get("r_code"));
						if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
					}
				}
			}
			//*/
			
			//for(int i=0;i<paramMapList.size();i++){
			//	Map<String,Object> mTmp = paramMapList.get(i);
			//	String job_id = CommonUtil.isNull(mTmp.get("job_id"));
			//	rMap.put(job_id+"__prc_gb", mTmp.get(job_id+"__prc_gb"));
			//}
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	

	public synchronized Map dPrcNewDay(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		try{
			rMap = worksPrcDao.dPrcDefJobOrder(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public synchronized Map dPrcDefJobGrpOrders(Map map) throws Exception{
		Map rMap = new HashMap();
		
		try{
			if(map.get("job_work") !=null && map.get("job_work").getClass().equals(String.class)) {
				rMap = this.dPrcDefJobGrpOrder(map);
			} else {
				String job_works[] = (String[])map.get("job_work");
				for(int i = 0; i < job_works.length; i++) {
					String job_work = job_works[i];
					map.put("job_work", job_work);
					rMap = this.dPrcDefJobGrpOrder(map);
				}
			}
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}

	public synchronized Map dPrcDefJobGrpOrder(Map map) throws Exception{
		
		Map rMap = new HashMap();
		
		String r_code = "";
		
		String flag 				= CommonUtil.isNull(map.get("flag"));
		String job_kind 			= CommonUtil.isNull(map.get("job_kind"));
		String job_work 			= CommonUtil.isNull(map.get("job_work"));
		String job_grp 				= CommonUtil.isNull(map.get("job_grp"));
		String cmd_node 			= CommonUtil.isNull(map.get("cmd_node"));
		
		String doc_gb 				= CommonUtil.isNull(map.get("doc_gb"));
		String post_approval_yn 	= CommonUtil.isNull(map.get("post_approval_yn"));
		String now_user_cd 			= CommonUtil.isNull(map.get("now_user_cd"));
		String approval_line_cd 	= CommonUtil.isNull(map.get("approval_line_cd"));
		
		try{
			Map<String,String> pTmp = new HashMap<String,String>();
			pTmp.put("s_job_kind", job_kind);
			pTmp.put("s_job_work", job_work);
			pTmp.put("s_job_grp", job_grp);
			pTmp.put("s_cmd_node", cmd_node);
			pTmp.put("approval_order_yn", CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.GRP"));
			List<JobBean> beanList= worksDao.dGetDefJobList(pTmp);
			
			String hold_yn = CommonUtil.isNull(map.get("hold_yn"),"N");
			String order_ymd = CommonUtil.isNull(map.get("order_ymd"));
			if("".equals(order_ymd)) order_ymd = CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H"));
			
			if("job_grp_order_sm".equals(flag)) order_ymd = CommonUtil.getMessage("JOB.SM_ORDER.YMD");
			
			String order_ymd_r = CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H"));
			if(Integer.parseInt(order_ymd_r)<=Integer.parseInt(order_ymd)) order_ymd_r = "";
			
			for(int i=0;i<beanList.size();i++){
				
				if("job_grp_order_sm".equals(flag)) {
					map.put("flag", "job_order_sm");
					String sm_cmd = CommonUtil.isNull(beanList.get(i).getCmd());
					String kmCmd = "KM-U_";
					
					Map commonmap = new HashMap();
					
					commonmap.put("s_c_gb", "CMD_NODE");
					commonmap.put("s_c_cd", beanList.get(i).getCmd_node());
					CommonService commonService = (CommonService) CommonUtil.getSpringBean("commonService");
					List<CommonBean> commonBeanList = commonService.dGetCustomCodeList(commonmap);
					if (!commonBeanList.isEmpty()) {
						if (commonBeanList.get(0).getC_etc_4().equals("WINDOWS")) {
							kmCmd = "KM-W_";
						}
					}
					if(sm_cmd.equals("")) {
						kmCmd = "";
					} else {
						if (sm_cmd.length() > 3 && "KM-".equals(sm_cmd.substring(0, 3))
								&& !"".equals(sm_cmd.substring(3, 4).trim())) {
							
							String aCmd[] = sm_cmd.substring(3).split(" ", 2);
							
							if (CommonUtil.getKMScript(aCmd[0]).equals("")) {
								kmCmd += "ERROR";
							} else {
								kmCmd += "DUMMY";
							}
						} else {
							kmCmd += "CHECK \"";
							kmCmd += beanList.get(i).getCmd_path();
							kmCmd += sm_cmd.split(" ")[0] + "\"";
						}
					}
					map.put("sm_cmd", kmCmd);
				} else map.put("flag", "job_order");
				
				map.put("order_ymd", order_ymd);
				map.put("hold_yn", hold_yn);
				map.put("job_id", beanList.get(i).getJob_id());
				
				// 그룹 오더일 경우 각각의 작업 ver_seq 를 가져와야 함
				map.put("ver_seq", beanList.get(i).getVer_seq());
				
				map.put("order_ymd_r", order_ymd_r);
				
				rMap = worksPrcDao.dPrcDefJobOrder(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ){
					String r_out = CommonUtil.isNull(rMap.get("r_out"));
					if("02".equals(r_out)){
						rMap.put("r_msg", "");
						continue;
					}
					throw new DefaultServiceException(rMap);
				}
			}
			
			
			// 결재 처리	
			// OP 후결 진행이면 의뢰자를 선택한 개발자로 설정 해준다.
			if ( post_approval_yn.equals("Y") ) {
				
				Map m = new HashMap();
				
				map.put("ss_user_cd", now_user_cd);
				
				// 그룹 오더일 경우 문서에 넣을 기준일을 강제 셋팅해줘야 함
				map.put("doc_etc_1", order_ymd);
				
				map.put("flag", "ins");
				m = worksPrcDao.dPrcDoc(map);
				
				r_code = CommonUtil.isNull(m.get("r_code"));
				
				if(!"1".equals(r_code)) throw new DefaultServiceException(m);
				
				map.put("flag", 	"doc_udt");
				map.put("s_doc_cd", CommonUtil.isNull(m.get("r_out")));
				map.put("doc_cd", 	CommonUtil.isNull(m.get("r_out")));
				
				// 결재 구분 후결 처리
				if ( post_approval_yn.equals("Y") ) {
					map.put("flag", "post_udt");
					m = worksPrcDao.dPrcDoc(map);
				}
				
				Map<String,Object> docMap = new HashMap<String,Object>();
				
				docMap.put("flag", 	"doc_udt_d");
				docMap.put("doc_cd", CommonUtil.isNull(docMap.get("r_out")));
				
				rMap = worksPrcDao.dPrcDefJob(docMap);
				
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				
				for(int i=0;i<beanList.size();i++){
					
					docMap.put("flag", 		("31".equals(doc_gb))?"doc_udt_work":"doc_udt");
					docMap.put("job_id", 	beanList.get(i).getJob_id());
					docMap.put("ver_seq", 	beanList.get(i).getVer_seq());
					docMap.put("doc_cd", 	map.get("doc_cd"));
					
					rMap = worksPrcDao.dPrcDefJob(docMap);
					
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				}
				
				
				/*
				List<Map<String,Object>> pMapList = CommonUtil.getParamMapList(("31".equals(doc_gb))?"job_work":"job_id", map);
				
				for ( int i=0;i<pMapList.size();i++ ) {
					
					docMap = pMapList.get(i);
					
					docMap.put("flag", ("31".equals(doc_gb))?"doc_udt_work":"doc_udt");
					
					rMap = worksPrcDao.dPrcDefJob(docMap);
					
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				}
				*/
			}
			
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}

	public synchronized Map dPrcDefJobOrder(Map map) throws Exception {
		
		Map rMap = new HashMap();
		
		String r_code 				= "";		
		String flag 				= CommonUtil.isNull(map.get("flag"));
		String doc_gb 				= CommonUtil.isNull(map.get("doc_gb"));
		String post_approval_yn 	= CommonUtil.isNull(map.get("post_approval_yn"));
		String now_user_cd 			= CommonUtil.isNull(map.get("now_user_cd"));
		String approval_line_cd 	= CommonUtil.isNull(map.get("approval_line_cd"));
		
		try{
			
			if(map.get("job_id") != null){
			
				List<Map<String,Object>> paramMapList = new ArrayList<Map<String,Object>>();
				
				if(map.get("job_id").getClass().equals(String.class)){
					paramMapList.add(map);
				}else{
					String job_ids[] = (String[])map.get("job_id");
					for(int i=0;i<job_ids.length;i++){
						Map<String,Object> mTmp = new HashMap<String,Object>();
						
						Iterator<String> iter = map.keySet().iterator();
						while(iter.hasNext()){
							String key = iter.next();
							
							if(map.get(key).getClass().equals(String.class)){
								mTmp.put(key,(String)map.get(key));
							}else if(map.get(key).getClass().equals(String[].class)){
								mTmp.put(key,((String[])map.get(key))[i]);
							}
						}
						
						paramMapList.add(mTmp);
					}
				}
				
				Map<String,Object> pChk = new HashMap<String,Object>();
				pChk.put("approval_order_yn", CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.A"));
				
				String hold_yn 		= CommonUtil.isNull(map.get("hold_yn"),"N");
				String order_ymd 	= CommonUtil.isNull(map.get("order_ymd"));
				
				if("".equals(order_ymd)) order_ymd = CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H"));
				
				String order_ymd_r = CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H"));
				
				if(Integer.parseInt(order_ymd_r)<=Integer.parseInt(order_ymd)) order_ymd_r = "";
				
				for(int i=0;i<paramMapList.size();i++){
					
					Map<String,Object> mTmp = paramMapList.get(i);
					
					pChk.put("job_id", mTmp.get("job_id"));
					if(worksDao.dGetDefJobList(pChk).size()<1) continue;
					
					mTmp.put("order_ymd", 	order_ymd);
					mTmp.put("hold_yn", 	hold_yn);
					mTmp.put("order_ymd_r", order_ymd_r);
					
					rMap = worksPrcDao.dPrcDefJobOrder(mTmp);
					
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					
					if( !"1".equals(r_code) ){
						String r_out = CommonUtil.isNull(rMap.get("r_out"));
						if("02".equals(r_out)){
							rMap.put("r_msg", "");
							continue;
						}
						throw new DefaultServiceException(rMap);
					}
				}
				
				// 결재 처리	
				// OP 후결 진행이면 의뢰자를 선택한 개발자로 설정 해준다.
				if ( post_approval_yn.equals("Y") ) {
					
					Map m = new HashMap();
					
					map.put("ss_user_cd", now_user_cd);
				
					
					map.put("flag", "ins");
					m = worksPrcDao.dPrcDoc(map);
					
					r_code = CommonUtil.isNull(m.get("r_code"));
					
					if(!"1".equals(r_code)) throw new DefaultServiceException(m);
					
					map.put("flag", 	"doc_udt");
					map.put("s_doc_cd", CommonUtil.isNull(m.get("r_out")));
					map.put("doc_cd", 	CommonUtil.isNull(m.get("r_out")));
					
					// 결재 구분 후결 처리
					if ( post_approval_yn.equals("Y") ) {
						map.put("flag", "post_udt");
						m = worksPrcDao.dPrcDoc(map);
					}
					
					Map<String,Object> docMap = new HashMap<String,Object>();
					
					docMap.put("flag", 	"doc_udt_d");
					docMap.put("doc_cd", CommonUtil.isNull(docMap.get("r_out")));
					
					rMap = worksPrcDao.dPrcDefJob(docMap);
					
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					
					if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
					
					List<Map<String,Object>> pMapList = CommonUtil.getParamMapList(("31".equals(doc_gb))?"job_work":"job_id", map);
					
					for ( int i=0;i<pMapList.size();i++ ) {
						
						docMap = pMapList.get(i);
						
						docMap.put("flag", ("31".equals(doc_gb))?"doc_udt_work":"doc_udt");
						
						rMap = worksPrcDao.dPrcDefJob(docMap);
						
						r_code = CommonUtil.isNull(rMap.get("r_code"));
						if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
					}
				}
			}
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public synchronized Map dPrcExDefJobOrder(Map map) throws Exception {
		
		Map rMap 					= new HashMap();
		Map<String,Object> pChk 	= new HashMap<String,Object>();
		Map<String,Object> paramMap = new HashMap<String,Object>();
		
		String r_code 		= "";
		String order_ymd	= CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H"));
		String order_ymd_r 	= CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H"));
		String job_id 		= CommonUtil.isNull(map.get("job_id"));
		String user_id 		= CommonUtil.isNull(map.get("user_id"));
		String strJobWork 	= "";
		String strJobWorkNm	= "";
		String strSvrGrpNm 	= "";
		String strUserNm 	= "";
		
		System.out.println("job_id : " + job_id);
	
		try{
			
			// 작업 유무 체크
			map.put("job_id", job_id.replace("EX_", ""));
			
			List<JobBean> defJobList = worksDao.dGetDefJobList(map);
			
			if ( defJobList.size() < 1 ) {
				
				rMap.put("r_code", 	"-1");
				rMap.put("r_msg", 	"작업이 존재하지 않습니다.");
				
				throw new DefaultServiceException(rMap);
				
			} else {
				strJobWork 		= CommonUtil.isNull(defJobList.get(0).getJob_work());
				strJobWorkNm 	= CommonUtil.isNull(defJobList.get(0).getJob_work_nm());
				strSvrGrpNm 	= CommonUtil.isNull(defJobList.get(0).getSvr_grp_nm());
			}
			
			// Wait, Running 중인 작업 유무 체크
			// 파라미터를 재 셋팅 해야 기존 서비스로 작업의 상태를 정상적으로 구해 올 수 있다.
			paramMap.put("s_order_ymd", 	order_ymd);
			paramMap.put("order_ymd", 		order_ymd);
			paramMap.put("job_id", 			job_id);
			
			String job_status = "";
			
			// 작업 상태 확인
			List<JobBean> beanList = worksDao.dGetActJobList(paramMap);
			
			for ( int i = 0; i < beanList.size(); i++ ) {
				
				job_status = CommonUtil.isNull(beanList.get(i).getJob_status());
				
				System.out.println("작업 오더 전 작업 상태 확인 : " + job_status);
				
				if ( job_status.equals("01") || job_status.equals("SB") || job_status.equals("02") ) {
					
					rMap.put("r_code", 	"-1");
					rMap.put("r_msg", 	"대기 또는 수행중인 작업이 존재합니다.");
					
					throw new DefaultServiceException(rMap);
					
				// 작업이 존재하고, 종료된 상태라면 재수행 진행
				} else if ( job_status.equals("03") || job_status.equals("04") ) {
					
					paramMap.put("flag", 			"ex_job_rerun");
					paramMap.put("ss_user_ip", 		"0.0.0.1");
					paramMap.put("ss_user_cd", 		"1");
					
					rMap = worksPrcDao.dPrcActJobAct(paramMap);
					
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					
					if( !"1".equals(r_code) ){
						String r_out = CommonUtil.isNull(rMap.get("r_out"));
						if("03".equals(r_out)){
							rMap.put("r_msg", "");
							continue;
						}
						throw new DefaultServiceException(rMap);
					}
				}
			}
			
			// 작업이 존재하지 않으면 신규 오더
			if ( beanList.size() == 0 || job_status.equals("99") ) {
			
				paramMap.put("flag", 			"ex_job_order");
				paramMap.put("job_id", 			job_id);
				paramMap.put("order_ymd", 		order_ymd);
				paramMap.put("hold_yn", 		"N");
				paramMap.put("order_ymd_r", 	order_ymd_r);
				paramMap.put("ss_user_ip", 		"0.0.0.1");
				paramMap.put("ss_user_cd", 		"1");

				// 작업 오더
				rMap = worksPrcDao.dPrcDefJobOrder(paramMap);
				
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				
				if( !"1".equals(r_code) ){
					throw new DefaultServiceException(rMap);
				}
			}

		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		// SMS 발송에 필요
		paramMap.put("user_id", user_id);
		UserService userService = (UserService) CommonUtil.getSpringBean("userService");
		UserBean userBean = userService.dGetUserLogin(paramMap);
		
		if( userBean != null ) strUserNm = CommonUtil.isNull(userBean.getUser_nm());
		
		// 그룹 정보 가져오기 위해 전달.
		rMap.put("job_work", 	strJobWork);
		rMap.put("job_work_nm",	strJobWorkNm);
		rMap.put("svr_grp_nm", 	strSvrGrpNm);
		rMap.put("user_nm", 	strUserNm);
		
		return rMap;
	}
	
	public synchronized Map dPrcDefJobUdtUser(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		String flag = CommonUtil.isNull(map.get("flag"));
		try{
			if(map.get("job_id") != null){
			
				List<Map<String,Object>> paramMapList = new ArrayList<Map<String,Object>>();
				if(map.get("job_id").getClass().equals(String.class)){
					paramMapList.add(map);
				}else{
					String job_ids[] = (String[])map.get("job_id");
					for(int i=0;i<job_ids.length;i++){
						Map<String,Object> mTmp = new HashMap<String,Object>();
						
						Iterator<String> iter = map.keySet().iterator();
						while(iter.hasNext()){
							String key = iter.next();
							
							if(map.get(key).getClass().equals(String.class)){
								mTmp.put(key,(String)map.get(key));
							}else if(map.get(key).getClass().equals(String[].class)){
								mTmp.put(key,((String[])map.get(key))[i]);
							}
						}
						
						paramMapList.add(mTmp);
					}
				}
				
				for(int i=0;i<paramMapList.size();i++){
					Map<String,Object> mTmp = paramMapList.get(i);
					
					rMap = worksPrcDao.dPrcDefJobUdtUser(mTmp);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if( !"1".equals(r_code) ){
						throw new DefaultServiceException(rMap);
					}
				}
			
			}
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}

	public synchronized Map dPrcDefJobUdtUserCtm(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		String flag = CommonUtil.isNull(map.get("flag"));
		try{
			List<Map<String,Object>> paramMapList = CommonUtil.getParamMapList("job_name", map);
			
			for(int i=0;i<paramMapList.size();i++){
				Map<String,Object> mTmp = paramMapList.get(i);
				
				rMap = worksPrcDao.dPrcDefJobUdtUserCtm(mTmp);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ){
					throw new DefaultServiceException(rMap);
				}
			}
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}

	public synchronized Map dPrcActJobGrpAct(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		String flag = CommonUtil.isNull(map.get("flag"));
		String order_ymd = CommonUtil.isNull(map.get("order_ymd"));
		String job_kind = CommonUtil.isNull(map.get("job_kind"));
		String job_work = CommonUtil.isNull(map.get("job_work"));
		String job_grp = CommonUtil.isNull(map.get("job_grp"));
		String cmd_node = CommonUtil.isNull(map.get("cmd_node"));
		try{
			Map<String,Object> pTmp = new HashMap<String,Object>();
			pTmp.put("s_order_ymd", order_ymd);
			pTmp.put("s_job_kind", job_kind);
			pTmp.put("s_job_work", job_work);
			pTmp.put("s_job_grp", job_grp);
			pTmp.put("s_cmd_node", cmd_node);
			pTmp.put("s_del_yn", "N");
			pTmp.put("s_job_status","01");
			if("grp_rerun".equals(flag)){
				pTmp.put("s_job_status",null);
				pTmp.put("s_job_statuses",new String[]{"03","04"});
			}
			else if("grp_hold".equals(flag)) pTmp.put("s_hold_yn", "N");
			else if("grp_free".equals(flag)) pTmp.put("s_hold_yn", "Y");
			
			List<JobBean> beanList= worksDao.dGetActJobList(pTmp);
			
			for(int i=0;i<beanList.size();i++){
				map.put("order_ymd", order_ymd);
				map.put("job_id", beanList.get(i).getJob_id());
				
				if("grp_rerun".equals(flag)) map.put("flag", "job_rerun");
				else if("grp_hold".equals(flag)) map.put("flag", "job_hold");
				else if("grp_free".equals(flag)) map.put("flag", "job_free");
				
				rMap = worksPrcDao.dPrcActJobAct(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ){
					String r_out = CommonUtil.isNull(rMap.get("r_out"));
					if("03".equals(r_out)){
						rMap.put("r_msg", "");
						continue;
					}
					throw new DefaultServiceException(rMap);
				}
			}
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	public synchronized Map dPrcCtmActJobAct(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		String flag = CommonUtil.isNull(map.get("flag"));
		String approval_line_cd = CommonUtil.isNull(map.get("approval_line_cd"));
		String data_center = CommonUtil.isNull(map.get("s_data_center"));
		String s_order_ids = CommonUtil.isNull(map.get("s_order_ids"));
		try{
			List<CtmJobBean> approvalJobs = new ArrayList<CtmJobBean>();
			
			if( "".equals(approval_line_cd) ){
				rMap = CtmExe.getInstance().prcJobActs(map, flag, (String)map.get("ss_user_cd"));
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if(!"1".equals(r_code)) throw new DefaultServiceException(rMap);
			}else{
				map.put("s_act_yn", "Y");
				List<CtmJobBean> actJobList		= CtmWorks.getInstance().getActJobList(map);
				for(int i=0;i<actJobList.size();i++){
					approvalJobs.add(actJobList.get(i));
				}
			}
			
			if(!"".equals(approval_line_cd) && approvalJobs.size()==0){
				rMap.put("r_code", "-1");
				rMap.put("r_msgcode", "ERROR.16");
				throw new DefaultServiceException(rMap);
			}
			if(approvalJobs.size()>0){
				Map m = new HashMap();
					
				map.put("flag", "ins");
				m = worksPrcDao.dPrcDoc(map);
				r_code = CommonUtil.isNull(m.get("r_code"));
				if(!"1".equals(r_code)) throw new DefaultServiceException(m);
				
				map.put("flag", "doc_udt");
				map.put("s_doc_cd", CommonUtil.isNull(m.get("r_out")));
				map.put("doc_cd", CommonUtil.isNull(m.get("r_out")));
				for(int i=0;i<approvalJobs.size();i++){
					map.put("job_name", CommonUtil.isNull(approvalJobs.get(i).getJob_id()));
					map.put("description", CommonUtil.isNull(approvalJobs.get(i).getJob_nm()));
					map.put("sched_table", CommonUtil.isNull(approvalJobs.get(i).getSched_table()));
					
					m = worksPrcDao.dPrcCtmJobInfoVerDoc(map);
					r_code = CommonUtil.isNull(m.get("r_code"));
					if(!"1".equals(r_code)) throw new DefaultServiceException(m);
				}
				
				//DocBean docBean = worksDao.dGetDocDetail(map);
				//List<ApprovalLineBean> userList = worksDao.dGetApprovalLineUserList(map);
			}
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	public synchronized Map dPrcActJobAct(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		String flag = CommonUtil.isNull(map.get("flag"));
		try{
			if(map.get("job_id") != null){
			
				List<Map<String,Object>> paramMapList = new ArrayList<Map<String,Object>>();
				if(map.get("job_id").getClass().equals(String.class)){
					paramMapList.add(map);
				}else{
					String job_ids[] = (String[])map.get("job_id");
					for(int i=0;i<job_ids.length;i++){
						Map<String,Object> mTmp = new HashMap<String,Object>();
						
						Iterator<String> iter = map.keySet().iterator();
						while(iter.hasNext()){
							String key = iter.next();
							
							if(map.get(key).getClass().equals(String.class)){
								mTmp.put(key,(String)map.get(key));
							}else if(map.get(key).getClass().equals(String[].class)){
								mTmp.put(key,((String[])map.get(key))[i]);
							}
						}
						
						paramMapList.add(mTmp);
					}
				}
				
				List<JobBean> approvalJobs = new ArrayList<JobBean>();
				String approval_line_cd = CommonUtil.isNull(map.get("approval_line_cd"));
				for(int i=0;i<paramMapList.size();i++){
					Map<String,Object> mTmp = paramMapList.get(i);
					
					if( "".equals(approval_line_cd) ){
						rMap = worksPrcDao.dPrcActJobAct(mTmp);
						r_code = CommonUtil.isNull(rMap.get("r_code"));
						String r_out = CommonUtil.isNull(rMap.get("r_out"));
						if( !"1".equals(r_code) ){
							if("03".equals(r_out)){
								rMap.put("r_msg", "");
								continue;
							}
							throw new DefaultServiceException(rMap);
						}
					}else{
						Map<String,Object> pTmp = new HashMap<String,Object>();
						pTmp.put("s_order_ymd", mTmp.get("order_ymd"));
						pTmp.put("job_id", mTmp.get("job_id"));
						List<JobBean> beans = worksDao.dGetActJobList(pTmp);
						if(beans.size()>0){
							approvalJobs.add(beans.get(0));
						}
					}
					
				}
				
				if(!"".equals(approval_line_cd) && approvalJobs.size()==0){
					rMap.put("r_code", "-1");
					rMap.put("r_msgcode", "ERROR.16");
					throw new DefaultServiceException(rMap);
				}
				if(approvalJobs.size()>0){
					Map m = new HashMap();
						
					map.put("flag", "ins");
					m = worksPrcDao.dPrcDoc(map);
					r_code = CommonUtil.isNull(m.get("r_code"));
					if(!"1".equals(r_code)) throw new DefaultServiceException(m);
					
					map.put("flag", "doc_udt");
					map.put("s_doc_cd", CommonUtil.isNull(m.get("r_out")));
					map.put("doc_cd", CommonUtil.isNull(m.get("r_out")));
					for(int i=0;i<approvalJobs.size();i++){
						map.put("job_id", CommonUtil.isNull(approvalJobs.get(i).getJob_id()));
						map.put("ver_seq", CommonUtil.isNull(approvalJobs.get(i).getVer_seq()));
						
						m = worksPrcDao.dPrcDefJob(map);
						r_code = CommonUtil.isNull(m.get("r_code"));
						if(!"1".equals(r_code)) throw new DefaultServiceException(m);
					}
					
					//DocBean docBean = worksDao.dGetDocDetail(map);
					//List<ApprovalLineBean> userList = worksDao.dGetApprovalLineUserList(map);
				}
				
			}
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public Map dPrcActJobActNoSync(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		try{
			rMap = worksPrcDao.dPrcActJobAct(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
		
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public synchronized Map dPrcActJobAlarm(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		String flag = CommonUtil.isNull(map.get("flag"));
		try{
			if(map.get("job_id") != null){
			
				List<Map<String,Object>> paramMapList = new ArrayList<Map<String,Object>>();
				if(map.get("job_id").getClass().equals(String.class)){
					paramMapList.add(map);
				}else{
					String job_ids[] = (String[])map.get("job_id");
					for(int i=0;i<job_ids.length;i++){
						Map<String,Object> mTmp = new HashMap<String,Object>();
						
						Iterator<String> iter = map.keySet().iterator();
						while(iter.hasNext()){
							String key = iter.next();
							
							if(map.get(key).getClass().equals(String.class)){
								mTmp.put(key,(String)map.get(key));
							}else if(map.get(key).getClass().equals(String[].class)){
								mTmp.put(key,((String[])map.get(key))[i]);
							}
						}
						
						paramMapList.add(mTmp);
					}
				}
				
				for(int i=0;i<paramMapList.size();i++){
					Map<String,Object> mTmp = paramMapList.get(i);
					
					rMap = worksPrcDao.dPrcActJobAlarm(mTmp);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				}
			
			}
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}

	public synchronized Map dPrcActJobAlarmCtm(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		String flag = CommonUtil.isNull(map.get("flag"));
		try{
			
			if(map.get("order_id") != null){
				
				List<Map<String,Object>> paramMapList = new ArrayList<Map<String,Object>>();
				if(map.get("order_id").getClass().equals(String.class)){
					paramMapList.add(map);
				}else{
					String order_ids[] = (String[])map.get("order_id");
					for(int i=0;i<order_ids.length;i++){
						Map<String,Object> mTmp = new HashMap<String,Object>();
						
						Iterator<String> iter = map.keySet().iterator();
						while(iter.hasNext()){
							String key = iter.next();
							
							if(map.get(key).getClass().equals(String.class)){
								mTmp.put(key,(String)map.get(key));
							}else if(map.get(key).getClass().equals(String[].class)){
								mTmp.put(key,((String[])map.get(key))[i]);
							}
						}
						
						paramMapList.add(mTmp);
					}
				}
				
				for(int i=0;i<paramMapList.size();i++){
					Map<String,Object> mTmp = paramMapList.get(i);
					
					rMap = worksPrcDao.dPrcActJobAlarmCtm(mTmp);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				}
			
			}
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	

	public synchronized Map dPrcChkNodeItem(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		try{
			rMap = worksPrcDao.dPrcChkNodeItem(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
		
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	
	public Map getExcelDefJobList(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		File f = null;
		String file_path = "";
		String file_nm = "";
		
		List<CommonBean> groupList = CommonUtil.getGroupList();
		
		
		try{
			MultipartHttpServletRequest multi = (MultipartHttpServletRequest) map.get("MREQUEST");
			
			Iterator fileNameIterator = multi.getFileNames();
			while (fileNameIterator.hasNext()) {
					
				List<MultipartFile> multiFiles = multi.getFiles((String) fileNameIterator.next());
					
				for(int i=0;multiFiles!=null&&i<multiFiles.size();i++){
					MultipartFile multiFile = multiFiles.get(i);
						
					if(!multiFile.isEmpty()){
						
						file_path = CommonUtil.getDefaultFilePathTmp();
						file_nm = System.currentTimeMillis()+"."+CommonUtil.getFileKb(multiFile.getOriginalFilename());
						
						if(!FileUpload.uploadFormFile(multiFile, file_path, file_nm)){
							throw new Exception("FileUpload.uploadFormFile");
						}
					}
				}
			}
			
			ExcelUtil eu = new ExcelUtil();
			ArrayList<String[]> exList = eu.getExcelRead(file_path, file_nm);
			
			/* 21.08.24 작업성공시 SMS수신여부 엑셀컬럼 추가(success_sms_yn) */
			// ctm_cond_nm 제일 마지막에 위치
			String[] aEx = {	"job_work","job_grp"
								,"job_id","job_nm","job_class","confirm_yn","job_gb"
								,"cmd_node","cmd_owner","cmd_path","cmd","cmd_param"
								,"str_input","str_suc","str_err","cyclic_info"
								,"job_desc","err_desc","in_job_ids"
								,"cal_cd","sched_ymd","sched_time_h","sched_time_m","sched_time_to_h","sched_time_to_m"
								,"crs_time_h","crs_time_m","cri_time_h","cri_time_m"
								,"max_time_h","max_time_m","max_time_s"
								,"max_wait", "success_sms_yn"
//								,"group_nm"
								,"ctm_cond_nm"  }; 
			
			List<Map> mExList		= new ArrayList<Map>();
			List<Map> mExErrorList	= new ArrayList<Map>();
			String rMsgs	= "";
			String rMsg		= "";
			String job_ids = "";
			
			System.out.println("exList.size(); : " + exList.size());
			for(int i=1; null!=exList&&i<exList.size(); i++){
				
				boolean effectivenessChk = true;
				String[] items = exList.get(i);
				if(null!=items&&0<items.length){
					
					Map<String,Object> mTmp = new HashMap<String,Object>();
					mTmp.put("num", (i+1) + "");
					for(int j=0;j<items.length&&j<aEx.length;j++){
						
						System.out.println("items[j] : " + items[j]);
						String sTmp = CommonUtil.isNull(items[j]);
						if( "job_id".equals(aEx[j]) && "".equals(sTmp) ) break;
						
						if(		"job_id".equals(aEx[j])		|| "job_gb".equals(aEx[j]) 
							||	"job_grp".equals(aEx[j])	|| "cyclic_info".equals(aEx[j]) 
							||	"confirm_yn".equals(aEx[j])	|| "in_job_ids".equals(aEx[j]) 
						) {
							sTmp = sTmp.toUpperCase();
						}
						
						if( "job_gb".equals(aEx[j]) ) {
							mTmp.put("job_gb_nm", sTmp);
							sTmp = CommonUtil.getMessage("JOB.GB.E."+sTmp);
						}
						
//						if("group_nm".equals(aEx[j])) {
//							mTmp.put(aEx[j], sTmp);
//							for(int k=0;groupList!=null&&k<groupList.size();k++){
//								CommonBean bean = groupList.get(k);
//								if(bean.getGroup_nm().equals(sTmp)) {
//									sTmp = bean.getGroup_cd();
//								}
//							}
//						}
						mTmp.put(aEx[j], sTmp);
					}
					
					mTmp.put("group_nm", CommonUtil.isNull(map.get("ss_group_cd")));
					
					System.out.println("mTmp : " + mTmp);
					
					String job_work			= CommonUtil.isNull(mTmp.get("job_work"));
					String job_grp			= CommonUtil.isNull(mTmp.get("job_grp"));
					String job_id			= CommonUtil.isNull(mTmp.get("job_id"));
					String job_nm			= CommonUtil.isNull(mTmp.get("job_nm"));
					String job_gb			= CommonUtil.isNull(mTmp.get("job_gb"));
					String cmd_node			= CommonUtil.isNull(mTmp.get("cmd_node"));
					String cmd_owner		= CommonUtil.isNull(mTmp.get("cmd_owner"));
					String cmd_path			= CommonUtil.isNull(mTmp.get("cmd_path"));
					String cmd				= CommonUtil.isNull(mTmp.get("cmd"));
					String cyclic_info		= CommonUtil.isNull(mTmp.get("cyclic_info"));
					String in_job_ids		= CommonUtil.isNull(mTmp.get("in_job_ids"));
					String cal_cd			= CommonUtil.isNull(mTmp.get("cal_cd"));
					String sched_ymd		= CommonUtil.isNull(mTmp.get("sched_ymd"));
					String sched_time_h		= CommonUtil.isNull(mTmp.get("sched_time_h"));
					String sched_time_m		= CommonUtil.isNull(mTmp.get("sched_time_m"));
					String sched_time_to_h	= CommonUtil.isNull(mTmp.get("sched_time_to_h"));
					String sched_time_to_m	= CommonUtil.isNull(mTmp.get("sched_time_to_m"));
					String crs_time_h		= CommonUtil.isNull(mTmp.get("crs_time_h"));
					String crs_time_m		= CommonUtil.isNull(mTmp.get("crs_time_m"));
					String cri_time_h		= CommonUtil.isNull(mTmp.get("cri_time_h"));
					String cri_time_m		= CommonUtil.isNull(mTmp.get("cri_time_m"));
					String max_time_h		= CommonUtil.isNull(mTmp.get("max_time_h"));
					String max_time_m		= CommonUtil.isNull(mTmp.get("max_time_m"));
					String max_time_s		= CommonUtil.isNull(mTmp.get("max_time_s"));
					String max_wait			= CommonUtil.isNull(mTmp.get("max_wait"));
					String group_nm			= CommonUtil.isNull(mTmp.get("group_nm"));
//					String ctm_cond_nm		= CommonUtil.isNull(mTmp.get("ctm_cond_nm"));
					
					String job_kind = CommonUtil.isNull(map.get("job_kind"));
					
//					if(null == job_id) break;
					
					String cyclic_yn		= "N";
					String cyclic_start_gb	= "E";
					String cyclic_min		= "";
					String cyclic_cnt		= "";
					String cyclic_stop_ret	= "";
					boolean cyclic_chk		= true;
					
					if(!cyclic_info.equals("") && !cyclic_info.equals("N")) {
						if( cyclic_info.indexOf("|") >-1){
							String[] aTmp = cyclic_info.split("[|]");
							if(aTmp.length < 4) {
								cyclic_chk = false;
							}
							for(int j = 0; j < aTmp.length; j++){
								String sTmp = aTmp[j];
								
								if(!sTmp.equals("")) {
									sTmp = sTmp.trim();
									
									if(j==0) {cyclic_yn			= sTmp;	mTmp.put("cyclic_yn",		sTmp);}
									if(j==1) {cyclic_start_gb	= sTmp;	mTmp.put("cyclic_start_gb",	sTmp);}
									if(j==2) {cyclic_min		= sTmp;	mTmp.put("cyclic_min",		sTmp);}
									if(j==3) {cyclic_cnt		= sTmp;	mTmp.put("cyclic_cnt",		sTmp);}
									if(j==4) {cyclic_stop_ret	= sTmp;	mTmp.put("cyclic_stop_ret",	sTmp);}
								}
							}
						}
					}
					
					boolean job_id_chk	= true;
					Map pMap = new HashMap();
					pMap.put("job_id", job_id);
					List<String> idChk = worksDao.dGetDefJobIdChk(pMap);
					
					if( !idChk.isEmpty() ) {
						rMsgs += i + "번째 열의 작업ID가 " + CommonUtil.getMessage("ERROR.36");
						rMsgs += "\n";
						effectivenessChk = false;
						job_id_chk = false;
					}
					
					if( job_id_chk && !job_id.matches("^([a-zA-Z])+([0-9a-zA-Z,@,#,$,_,-]+)$") ) {
						rMsgs += i + "번째 열의 " + CommonUtil.getMessage("ERROR.28");
						rMsgs += "\n";
						effectivenessChk = false;
					}

					if("".equals(job_id)) {
						rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","작업ID","");
						rMsgs += "\n";
						effectivenessChk = false;
					}else if("".equals(job_nm)) {
						rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","작업명","");
						rMsgs += "\n";
						effectivenessChk = false;
					}else if("".equals(job_work)) {
						rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","업무그룹","");
						rMsgs += "\n";
						effectivenessChk = false;
					}else if("".equals(job_grp)) {
						rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","작업그룹","");
						rMsgs += "\n";
						effectivenessChk = false;
					}else if("".equals(job_gb)) {
						rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","작업구분","");
						rMsgs += "\n";
						effectivenessChk = false;
					}else if("".equals(cmd_node)) {
						rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","작업서버","");
						rMsgs += "\n";
						effectivenessChk = false;
					}else if("".equals(group_nm)) {
						rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","그룹","");
						rMsgs += "\n";
						effectivenessChk = false;
					}
					
// 					IPL_서버 작업ID 포맷체크  
					if("IPL".equals(job_kind) ){ 
						if(!job_id.startsWith("I_" + cmd_node.toUpperCase() + '_')) { 
							rMsgs += i + "번째 열의 작업ID가 [작업그룹_작업서버] 형식으로 되어있지 않습니다.";
							rMsgs += "\n";
							effectivenessChk = false;
						}
					}
					
					if( !job_grp.matches("^([a-zA-Z])+([0-9a-zA-Z,@,#,$,_,-]+)$") ) {
						rMsgs += i + "번째 열의 " + CommonUtil.getMessage("ERROR.40");
						rMsgs += "\n";
						effectivenessChk = false;
					}
					
					if( "IPL".equals(job_kind) ){ 
						if( !sched_ymd.trim().equals("") || !"ETC".equals(cal_cd) ){
							rMsgs += i + "번째 열의 IPL 작업은 스케줄을 ETC 특정일을 공란으로 입력하여야 합니다.";
							rMsgs += "\n";
							effectivenessChk = false;
						}
					}
					
					if( "CHK_C".equals(job_kind) || "CHK_N".equals(job_kind) || "CHK_L".equals(job_kind) ){ 
						if(!in_job_ids.equals("")) {
							rMsgs += i + "번째 열의 " + CommonUtil.getMessage("JOB.KIND."+job_kind) + " 작업은 선행작업을 입력할수 없습니다.";
							rMsgs += "\n";
							effectivenessChk = false;
						}
						
						if( "CHK_C".equals(job_kind) || "CHK_N".equals(job_kind) ){
							if(!cyclic_yn.trim().equals("N")) {
								rMsgs += i + "번째 열의 " + CommonUtil.getMessage("JOB.KIND."+job_kind) + " 작업은 Cyclic을 공란 또는 N으로 입력해야 합니다.";
								rMsgs += "\n";
								effectivenessChk = false;
							}
						}
						
						if( "CHK_N".equals(job_kind) || "CHK_L".equals(job_kind) ){
							if("".equals(sched_time_h)) {
								rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","시작시간","");
								rMsgs += "\n";
								effectivenessChk = false;
							}
						}
					}
					
					if( !"DU".equals(job_gb) && !"WA".equals(job_gb) ){
						if("".equals(cmd_owner)) {
							rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","실행계정","");
							rMsgs += "\n";
							effectivenessChk = false;
						}
						
						if("".equals(cmd)) {
							rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","실행명령어","");
							rMsgs += "\n";
							effectivenessChk = false;
						}
						
						if(!cmd_path.equals("")) {
							String cmdPathTamp = "";
							cmdPathTamp = cmd_path.substring(cmd_path.length()-1);
							if( !cmdPathTamp.equals("/") && !cmdPathTamp.equals("\\") ) {
								rMsgs += i + "번째 열의 " + CommonUtil.getMessage("ERROR.39");
								rMsgs += "\n";
								effectivenessChk = false;
							}
						}
					}
					
					if(!cyclic_chk) {
						rMsgs += i + "번째 열의 Cyclic 형식이 맞지 않습니다.";
						rMsgs += "\n";
						effectivenessChk = false;
					}
					
					
					if(cyclic_chk) {
						if(!cyclic_yn.trim().equals("Y") && !cyclic_yn.trim().equals("N")) {
							rMsgs += i + "번째 열의 Cyclic 형식에 첫번째 값은 Y or N 이어야 합니다";
							rMsgs += "\n";
							effectivenessChk = false;
						}
						
						if(cyclic_yn.trim().equals("Y")) {
							String[] aGb = "E,S,F".split(",");
							boolean isCyclicStartGb = false;
							for(int j = 0; j < aGb.length; j++) {
								if(cyclic_start_gb.equals(aGb[j])) {
									isCyclicStartGb = true;
								}
							}
							
							if(!isCyclicStartGb) {
								rMsgs += i + "번째 열의 Cyclic 형식에 두번째 값은 E or S or F 이어야 합니다";
								rMsgs += "\n";
								effectivenessChk = false;
							}
							
							if("".equals(cyclic_min)) {
								rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","Cyclic(분)","");
								rMsgs += "\n";
								effectivenessChk = false;
							} else {
								boolean isNumeric	= cyclic_min.matches("[+-]?\\d*(\\.\\d+)?");
								if(isNumeric) {
									if(Integer.parseInt(cyclic_min, 10) < 1) {
										rMsgs += i + "번째 열의 Cyclic 형식에 세번째(분) 값은 1이상이어야 합니다";
										rMsgs += "\n";
										effectivenessChk = false;
									}
								} else {
									rMsgs += i + "번째 열의 Cyclic 형식에 세번째(분) 값은 1이상이어야 합니다";
									rMsgs += "\n";
									effectivenessChk = false;
								}
							}
							
							if("".equals(cyclic_cnt)) {
								rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","Cyclic(횟수)","");
								rMsgs += "\n";
								effectivenessChk = false;
							} else {
								boolean isNumeric	= cyclic_cnt.matches("[+-]?\\d*(\\.\\d+)?");
								if(isNumeric) {
									if(Integer.parseInt(cyclic_cnt, 10) < 1) {
										rMsgs += i + "번째 열의 Cyclic 형식에 네번째(횟수) 값은 1이상이어야 합니다";
										rMsgs += "\n";
										effectivenessChk = false;
									}					
								} else {
									rMsgs += i + "번째 열의 Cyclic 형식에 네번째(횟수) 값은 1이상이어야 합니다";
									rMsgs += "\n";
									effectivenessChk = false;
								}
							}
							
							if(!cyclic_stop_ret.equals("")) {
								if(!cyclic_stop_ret.equals("S") && !cyclic_stop_ret.equals("E")) {
									rMsgs += i + "번째 열의 Cyclic 형식에 다섯번째 값은 빈값 or S or E 이어야 합니다";
									rMsgs += "\n";
									effectivenessChk = false;
								}
							}
						}
					}
					if( !"".equals(sched_time_h) || !"".equals(sched_time_m) ) {
						if("".equals(sched_time_h)) {
							rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","시작시간","");
							rMsgs += "\n";
							effectivenessChk = false;
						} else {
							boolean isNumeric	= sched_time_h.matches("[+-]?\\d*(\\.\\d+)?");
							if( !isNumeric || sched_time_h.length() != 2 || !( 0 <= Integer.parseInt(sched_time_h,10) && Integer.parseInt(sched_time_h,10) < 24 ) ){
								rMsgs += i + "행의 [시작시간(시)] 형식이 맞지 않습니다. (00 ~ 23)\n";
								rMsgs += "\n";
								effectivenessChk = false;
							}
						}
						if("".equals(sched_time_m)) {
							rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","시작시간","");
							rMsgs += "\n";
							effectivenessChk = false;
						} else {
							boolean isNumeric	= sched_time_m.matches("[+-]?\\d*(\\.\\d+)?");
							if( !isNumeric || sched_time_m.length() != 2 || !( 0 <= Integer.parseInt(sched_time_m,10) && Integer.parseInt(sched_time_m,10) < 60 ) ){
								rMsgs += i + "행의 [시작시간(분)] 형식이 맞지 않습니다. (00 ~ 59)\n";
								rMsgs += "\n";
								effectivenessChk = false;
							}
						}
					}
					
					if( !"".equals(sched_time_to_h) || !"".equals(sched_time_to_m) ) {
						if("".equals(sched_time_to_h)) {
							rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","시작제한시간","");
							rMsgs += "\n";
							effectivenessChk = false;
						} else {
							boolean isNumeric	= sched_time_to_h.matches("[+-]?\\d*(\\.\\d+)?");
							if( !isNumeric || sched_time_to_h.length() != 2 || !( 0 <= Integer.parseInt(sched_time_to_h,10) && Integer.parseInt(sched_time_to_h,10) < 24 ) ){
								rMsgs += i + "행의 [시작제한시간(시)] 형식이 맞지 않습니다. (00 ~ 23)\n";
								rMsgs += "\n";
								effectivenessChk = false;
							}
						}
						if("".equals(sched_time_to_m)) {
							rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","시작제한시간","");
							rMsgs += "\n";
							effectivenessChk = false;
						} else {
							boolean isNumeric	= sched_time_to_m.matches("[+-]?\\d*(\\.\\d+)?");
							if( !isNumeric || sched_time_to_m.length() != 2 || !( 0 <= Integer.parseInt(sched_time_to_m,10) && Integer.parseInt(sched_time_to_m,10) < 60 ) ){
								rMsgs += i + "행의 [시작제한시간(분)] 형식이 맞지 않습니다. (00 ~ 59)\n";
								rMsgs += "\n";
								effectivenessChk = false;
							}
						}
					}
					
					if( !"".equals(crs_time_h) || !"".equals(crs_time_m) ) {
						if("".equals(crs_time_h)) {
							rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","시작한계시간","");
							rMsgs += "\n";
							effectivenessChk = false;
						} else {
							boolean isNumeric	= crs_time_h.matches("[+-]?\\d*(\\.\\d+)?");
							if( !isNumeric || crs_time_h.length() != 2 || !( 0 <= Integer.parseInt(crs_time_h,10) && Integer.parseInt(crs_time_h,10) < 24 ) ){
								rMsgs += i + "행의 [시작한계시간(시)] 형식이 맞지 않습니다. (00 ~ 23)\n";
								rMsgs += "\n";
								effectivenessChk = false;
							}
						}
						if("".equals(crs_time_m)) {
							rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","시작한계시간","");
							rMsgs += "\n";
							effectivenessChk = false;
						} else {
							boolean isNumeric	= crs_time_m.matches("[+-]?\\d*(\\.\\d+)?");
							if( !isNumeric || crs_time_m.length() != 2 || !( 0 <= Integer.parseInt(crs_time_m,10) && Integer.parseInt(crs_time_m,10) < 60 ) ){
								rMsgs += i + "행의 [시작한계시간(분)] 형식이 맞지 않습니다. (00 ~ 59)\n";
								rMsgs += "\n";
								effectivenessChk = false;
							}
						}
					}
					
					if( !"".equals(cri_time_h) || !"".equals(cri_time_m) ) {
						if("".equals(cri_time_h)) {
							rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","종료한계시간","");
							rMsgs += "\n";
							effectivenessChk = false;
						} else {
							boolean isNumeric	= cri_time_h.matches("[+-]?\\d*(\\.\\d+)?");
							if( !isNumeric || cri_time_h.length() != 2 || !( 0 <= Integer.parseInt(cri_time_h,10) && Integer.parseInt(cri_time_h,10) < 24 ) ){
								rMsgs += i + "행의 [종료한계시간(시)] 형식이 맞지 않습니다. (00 ~ 23)\n";
								rMsgs += "\n";
								effectivenessChk = false;
							}
						}
						if("".equals(cri_time_m)) {
							rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","종료한계시간","");
							rMsgs += "\n";
							effectivenessChk = false;
						} else {
							boolean isNumeric	= cri_time_m.matches("[+-]?\\d*(\\.\\d+)?");
							if( !isNumeric || cri_time_m.length() != 2 || !( 0 <= Integer.parseInt(cri_time_m,10) && Integer.parseInt(cri_time_m,10) < 60 ) ){
								rMsgs += i + "행의 [종료한계시간(분)] 형식이 맞지 않습니다. (00 ~ 59)\n";
								rMsgs += "\n";
								effectivenessChk = false;
							}
						}
					}
					
					if( !"".equals(max_time_h) || !"".equals(max_time_m) || !"".equals(max_time_s) ) {
						if("".equals(max_time_h)) {
							rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","수행한계시간","");
							rMsgs += "\n";
							effectivenessChk = false;
						} else {
							boolean isNumeric	= max_time_h.matches("[+-]?\\d*(\\.\\d+)?");
							if( !isNumeric || max_time_h.length() != 2 || !( 0 <= Integer.parseInt(max_time_h,10) && Integer.parseInt(max_time_h,10) < 24 ) ){
								rMsgs += i + "행의 [수행한계시간(시)] 형식이 맞지 않습니다. (00 ~ 23)\n";
								rMsgs += "\n";
								effectivenessChk = false;
							}
						}
						if("".equals(max_time_m)) {
							rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","수행한계시간","");
							rMsgs += "\n";
							effectivenessChk = false;
						} else {
							boolean isNumeric	= max_time_m.matches("[+-]?\\d*(\\.\\d+)?");
							if( !isNumeric || max_time_m.length() != 2 || !( 0 <= Integer.parseInt(max_time_m,10) && Integer.parseInt(max_time_m,10) < 60 ) ){
								rMsgs += i + "행의 [수행한계시간(분)] 형식이 맞지 않습니다. (00 ~ 59)\n";
								rMsgs += "\n";
								effectivenessChk = false;
							}
						}
						if("".equals(max_time_s)) {
							rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","수행한계시간","");
							rMsgs += "\n";
							effectivenessChk = false;
						} else {
							boolean isNumeric	= max_time_s.matches("[+-]?\\d*(\\.\\d+)?");
							if( !isNumeric || max_time_s.length() != 2 || !( 0 <= Integer.parseInt(max_time_s,10) && Integer.parseInt(max_time_s,10) < 60 ) ){
								rMsgs += i + "행의 [수행한계시간(초)] 형식이 맞지 않습니다. (00 ~ 59)\n";
								rMsgs += "\n";
								effectivenessChk = false;
							}
						}
					}
					
					if( "IPL".equals(job_kind) || "IPL_D".equals(job_kind) || "DR".equals(job_kind) ){ 
						if(max_wait.trim().equals("")) {
							mTmp.put("max_wait", "1");
						}
					}
					
//					if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(job_kind) ) {
//						
//					}
					
					String in_job_id_ins 	= "";
					String in_opt_ins		= "";
					String in_ret_ins		= "";
					if(in_job_ids!=null && in_job_ids.length()>0){
						String[] aTmp = in_job_ids.split(",");
						for(int j=0;j<aTmp.length;j++){
							String sTmp = aTmp[j];
							
							if(sTmp !=null && !sTmp.equals("")){
								String in_job_id	= "";
								String in_opt		= "";
								String in_ret		= "";
								if( sTmp.indexOf("|") >-1){
									String[] aTmp1 = sTmp.split("[|]");
									
									in_job_id	= aTmp1[0].trim();
									in_opt		= aTmp1[1].trim();
									
									if( !in_opt.equals("A") && !in_opt.equals("O") ) in_opt = "A";
									try{
										in_ret = aTmp1[2].trim();
										if( !in_ret.equals("S") && !in_ret.equals("E") && !in_ret.equals("A") && !in_ret.equals("C") ) in_ret = "S";
									}catch(Exception in_e){
										in_ret = "S";
									}
								}else{
									in_job_id = sTmp.trim();
									in_opt = "A";
									in_ret = "S";
								}
								
								if(!in_job_id_ins.equals("")) {
									in_job_id_ins	+= ",";
									in_opt_ins		+= ",";
									in_ret_ins		+= ",";
								}
								in_job_id_ins	+= in_job_id.toUpperCase();
								in_opt_ins		+= in_opt;
								in_ret_ins		+= in_ret;
							}
						}
						mTmp.put("in_job_id",	in_job_id_ins.split(","));
						mTmp.put("in_opt",		in_opt_ins.split(","));
						mTmp.put("in_ret",		in_ret_ins.split(","));
					}
					
					logger.info(rMsgs);
					
					if(!effectivenessChk) {
						mExErrorList.add(mTmp);
						rMsg += (i) + "행,";
					} else {
						job_ids += job_id + "\n";
						mTmp.put("flag", "ins");
						mTmp.put("job_kind", job_kind);
						mTmp.put("ss_user_cd", CommonUtil.isNull(map.get("ss_user_cd")));
						mTmp.put("ss_user_ip", CommonUtil.isNull(map.get("ss_user_ip")));
						mExList.add(mTmp);
					}
				}
			}
			if(rMsg.equals("")) {
				rMsg = mExList.size() + "개가 등록되었습니다.";
			} else {
				rMsg = rMsg.replaceFirst(".$","") + "이 조건에 맞지않아 " + mExErrorList.size() + "개가 등록되지 못했습니다. \n " + mExList.size() + "개가 등록되었습니다.";
			}
			
			if(mExErrorList.isEmpty()) {
				rMap.put("r_code",		"1");
				rMap.put("r_msgcode",	"DEBUG.01");
			} else {
				rMap.put("r_code",		"-1");
//				rMap.put("r_msg",		rMsgs);
			}
			rMap.put("s_job_kind",		CommonUtil.isNull(map.get("job_kind")));
			rMap.put("mExErrorList",	mExErrorList);
			rMap.put("mExList",			mExList);
			rMap.put("r_msg",			rMsg);
			rMap.put("s_job_ids",		job_ids);
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}finally{
			try{new File(file_path,file_nm).delete();}catch(Exception e){};
		}
		
		return rMap;
	}
	
	public Map getCronDefJobList(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		File f = null;
		String file_path = "";
		String file_nm = "";
		
		List<CommonBean> groupList = CommonUtil.getGroupList();
		
		String cronJobInfo = CommonUtil.isNull(map.get("cronJobInfo"));
		cronJobInfo = CommonUtil.toHtmlDec(cronJobInfo);
		
		System.out.println("cronJobInfo : " + cronJobInfo);
		
		org.json.JSONArray jsonArr = new org.json.JSONArray(cronJobInfo);
		
		System.out.println("jsonArr : " + jsonArr);
		
		try{
			
			ArrayList<String[]> cronList = new ArrayList<String[]>();
			
			List<Map> mExList		= new ArrayList<Map>();
			List<Map> mExErrorList	= new ArrayList<Map>();
			String rMsgs	= "";
			String rMsg		= "";
			String job_ids = "";
			
			//작업 갯수만큼 반복.
			for(int i=0; null!=jsonArr&&i<jsonArr.length(); i++){
				
				boolean effectivenessChk = true;
				
	            org.json.JSONObject jsonObj = jsonArr.getJSONObject(i);
	            
	            System.out.println("jsonObj : " + jsonObj);
				
	            Iterator k = jsonObj.keys();
	            
	            ArrayList<String> items = new ArrayList<String>();
	            ArrayList<String> itemsValue = new ArrayList<String>();
	            
	            while(k.hasNext()) {
	            	String name = k.next().toString();
	            	System.out.println(name);
	            	items.add(name);
	            }
				
				if(null!=items&&0<items.size()){
					Map<String,Object> mTmp = new HashMap<String,Object>();
					
					String[] aEx = {"job_work","job_grp","job_id","job_nm","job_class","confirm_yn","job_gb","cmd_node","cmd_owner","cmd","cal_cd", "cyclic_info", "cyclic_start_gb"
									,"cyclic_min", "cyclic_cnt", "cyclic_stop_ret","group_nm","success_sms_yn","cyclic_yn","sched_time_h","sched_time_m","sched_time_to_h","sched_time_to_m","sched_ymd"};
					
					for(int j=0;j<items.size()&&j<aEx.length;j++){
						
						String sTmp = CommonUtil.isNull(items.get(j));
						if( "job_id".equals(aEx[j]) && "".equals(sTmp) ) break;
						
						if("job_id".equals(aEx[j]) || "job_gb".equals(aEx[j]) || "job_grp".equals(aEx[j]) || "cyclic_info".equals(aEx[j]) || "confirm_yn".equals(aEx[j])) {
							sTmp = sTmp.toUpperCase();
						  }
						if( "job_gb".equals(aEx[j]) ) {
							mTmp.put("job_gb_nm", sTmp);
							sTmp = CommonUtil.getMessage("JOB.GB.E."+sTmp);
						}
						mTmp.put(items.get(j), jsonObj.getString(items.get(j)));
					}
					
					System.out.println("mTmp : " + mTmp);
					
					String job_work			= CommonUtil.isNull(mTmp.get("job_work"));
					String job_grp			= CommonUtil.isNull(mTmp.get("job_grp"));
					String job_id			= CommonUtil.isNull(mTmp.get("job_id"));
					String job_nm			= CommonUtil.isNull(mTmp.get("job_nm"));
					String job_gb			= CommonUtil.isNull(mTmp.get("job_gb"));
					String cmd_node			= CommonUtil.isNull(mTmp.get("cmd_node"));
					String cmd_owner		= CommonUtil.isNull(mTmp.get("cmd_owner"));
					String cmd_path			= CommonUtil.isNull(mTmp.get("cmd_path"));
					String cmd				= CommonUtil.isNull(mTmp.get("cmd"));
					String cyclic_info		= CommonUtil.isNull(mTmp.get("cyclic_info"));
					String in_job_ids		= CommonUtil.isNull(mTmp.get("in_job_ids"));
					String cal_cd			= CommonUtil.isNull(mTmp.get("cal_cd"));
					String sched_ymd		= CommonUtil.isNull(mTmp.get("sched_ymd"));
					String sched_time_h		= CommonUtil.isNull(mTmp.get("sched_time_h"));
					String sched_time_m		= CommonUtil.isNull(mTmp.get("sched_time_m"));
					String sched_time_to_h	= CommonUtil.isNull(mTmp.get("sched_time_to_h"));
					String sched_time_to_m	= CommonUtil.isNull(mTmp.get("sched_time_to_m"));
					String crs_time_h		= CommonUtil.isNull(mTmp.get("crs_time_h"));
					String crs_time_m		= CommonUtil.isNull(mTmp.get("crs_time_m"));
					String cri_time_h		= CommonUtil.isNull(mTmp.get("cri_time_h"));
					String cri_time_m		= CommonUtil.isNull(mTmp.get("cri_time_m"));
					String max_time_h		= CommonUtil.isNull(mTmp.get("max_time_h"));
					String max_time_m		= CommonUtil.isNull(mTmp.get("max_time_m"));
					String max_time_s		= CommonUtil.isNull(mTmp.get("max_time_s"));
					String max_wait			= CommonUtil.isNull(mTmp.get("max_wait"));
					String group_nm			= CommonUtil.isNull(mTmp.get("group_nm"));
					String confirm_yn		= CommonUtil.isNull(mTmp.get("confirm_yn"));
					String success_sms_yn	= CommonUtil.isNull(mTmp.get("success_sms_yn"));
					
					String job_kind = CommonUtil.isNull(map.get("job_kind"));
					
					String cyclic_yn		= "N";
					String cyclic_start_gb	= "E";
					String cyclic_min		= "";
					String cyclic_cnt		= "";
					String cyclic_stop_ret	= "";
					boolean cyclic_chk		= true;
					
					if(!cyclic_info.equals("") && !cyclic_info.equals("N")) {
						if( cyclic_info.indexOf("|") >-1){
							String[] aTmp = cyclic_info.split("[|]");
							if(aTmp.length < 4) {
								cyclic_chk = false;
							}
							for(int j = 0; j < aTmp.length; j++){
								String sTmp = aTmp[j];
								
								if(!sTmp.equals("")) {
									sTmp = sTmp.trim();
									
									if(j==0) {cyclic_yn			= sTmp;	mTmp.put("cyclic_yn",		sTmp);}
									if(j==1) {cyclic_start_gb	= sTmp;	mTmp.put("cyclic_start_gb",	sTmp);}
									if(j==2) {cyclic_min		= sTmp;	mTmp.put("cyclic_min",		sTmp);}
									if(j==3) {cyclic_cnt		= sTmp;	mTmp.put("cyclic_cnt",		sTmp);}
									if(j==4) {cyclic_stop_ret	= sTmp;	mTmp.put("cyclic_stop_ret",	sTmp);}
								}
							}
						}
					}
					
					boolean job_id_chk	= true;
					Map pMap = new HashMap();
					pMap.put("job_id", job_id);
					List<String> idChk = worksDao.dGetDefJobIdChk(pMap);
					
					if( !idChk.isEmpty() ) {
						rMsgs += i + "번째 열의 작업ID가 " + CommonUtil.getMessage("ERROR.36");
						rMsgs += "\n";
						effectivenessChk = false;
						job_id_chk = false;
					}
					
					if( job_id_chk && !job_id.matches("^([a-zA-Z])+([0-9a-zA-Z,@,#,$,_,-]+)$") ) {
						rMsgs += i + "번째 열의 " + CommonUtil.getMessage("ERROR.28");
						rMsgs += "\n";
						effectivenessChk = false;
					}

					if("".equals(job_id)) {
						rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","작업ID","");
						rMsgs += "\n";
						effectivenessChk = false;
					}else if("".equals(job_nm)) {
						rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","작업명","");
						rMsgs += "\n";
						effectivenessChk = false;
					}else if("".equals(job_work)) {
						rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","업무그룹","");
						rMsgs += "\n";
						effectivenessChk = false;
					}else if("".equals(job_grp)) {
						rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","작업그룹","");
						rMsgs += "\n";
						effectivenessChk = false;
					}else if("".equals(job_gb)) {
						rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","작업구분","");
						rMsgs += "\n";
						effectivenessChk = false;
					}else if("".equals(cmd_node)) {
						rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","작업서버","");
						rMsgs += "\n";
						effectivenessChk = false;
					}else if("".equals(group_nm)) {
						rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","그룹","");
						rMsgs += "\n";
						effectivenessChk = false;
					}
					
					if( !job_grp.matches("^([a-zA-Z])+([0-9a-zA-Z,@,#,$,_,-]+)$") ) {
						rMsgs += i + "번째 열의 " + CommonUtil.getMessage("ERROR.40");
						rMsgs += "\n";
						effectivenessChk = false;
					}
					
					if(!cyclic_chk) {
						rMsgs += i + "번째 열의 Cyclic 형식이 맞지 않습니다.";
						rMsgs += "\n";
						effectivenessChk = false;
					}
					
					
					if(cyclic_chk) {
						if(!cyclic_yn.trim().equals("Y") && !cyclic_yn.trim().equals("N")) {
							rMsgs += i + "번째 열의 Cyclic 형식에 첫번째 값은 Y or N 이어야 합니다";
							rMsgs += "\n";
							effectivenessChk = false;
						}
						
						if(cyclic_yn.trim().equals("Y")) {
							String[] aGb = "E,S,F".split(",");
							boolean isCyclicStartGb = false;
							for(int j = 0; j < aGb.length; j++) {
								if(cyclic_start_gb.equals(aGb[j])) {
									isCyclicStartGb = true;
								}
							}
							
							if(!isCyclicStartGb) {
								rMsgs += i + "번째 열의 Cyclic 형식에 두번째 값은 E or S or F 이어야 합니다";
								rMsgs += "\n";
								effectivenessChk = false;
							}
							
							if("".equals(cyclic_min)) {
								rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","Cyclic(분)","");
								rMsgs += "\n";
								effectivenessChk = false;
							} else {
								boolean isNumeric	= cyclic_min.matches("[+-]?\\d*(\\.\\d+)?");
								if(isNumeric) {
									if(Integer.parseInt(cyclic_min, 10) < 1) {
										rMsgs += i + "번째 열의 Cyclic 형식에 세번째(분) 값은 1이상이어야 합니다";
										rMsgs += "\n";
										effectivenessChk = false;
									}
								} else {
									rMsgs += i + "번째 열의 Cyclic 형식에 세번째(분) 값은 1이상이어야 합니다";
									rMsgs += "\n";
									effectivenessChk = false;
								}
							}
							
							if("".equals(cyclic_cnt)) {
								rMsgs += i + "번째 열의 " + CommonUtil.getMessageSplit("ERROR.PARAM.01","Cyclic(횟수)","");
								rMsgs += "\n";
								effectivenessChk = false;
							} else {
								boolean isNumeric	= cyclic_cnt.matches("[+-]?\\d*(\\.\\d+)?");
								if(isNumeric) {
									if(Integer.parseInt(cyclic_cnt, 10) < 1) {
										rMsgs += i + "번째 열의 Cyclic 형식에 네번째(횟수) 값은 1이상이어야 합니다";
										rMsgs += "\n";
										effectivenessChk = false;
									}					
								} else {
									rMsgs += i + "번째 열의 Cyclic 형식에 네번째(횟수) 값은 1이상이어야 합니다";
									rMsgs += "\n";
									effectivenessChk = false;
								}
							}
							
							if(!cyclic_stop_ret.equals("")) {
								if(!cyclic_stop_ret.equals("S") && !cyclic_stop_ret.equals("E")) {
									rMsgs += i + "번째 열의 Cyclic 형식에 다섯번째 값은 빈값 or S or E 이어야 합니다";
									rMsgs += "\n";
									effectivenessChk = false;
								}
							}
						}
					}
					System.out.println(effectivenessChk);
					
					rMap.put("r_msg_1",		rMsgs);
					
					if(!effectivenessChk) {
						mExErrorList.add(mTmp);
						rMsg += (i+1) + "행,";
					} else {
						job_ids += job_id + "\n";
						mTmp.put("flag", "ins");
						mTmp.put("job_kind", job_kind);
						mTmp.put("ss_user_cd", CommonUtil.isNull(map.get("ss_user_cd")));
						mTmp.put("ss_user_ip", CommonUtil.isNull(map.get("ss_user_ip")));
						mExList.add(mTmp);
					}
				}
			}
			if(rMsg.equals("")) {
				rMsg = mExList.size() + "개가 등록되었습니다.";
			} else {
				rMsg = rMsg.replaceFirst(".$","") + "이 조건에 맞지않아 " + mExErrorList.size() + "개가 등록되지 못했습니다. \n " + mExList.size() + "개가 등록되었습니다.";
			}
			
			if(mExErrorList.isEmpty()) {
				rMap.put("r_code",		"1");
				rMap.put("r_msgcode",	"DEBUG.01");
			} else {
				rMap.put("r_code",		"-1");
				rMap.put("r_msg",		rMsgs);
			}
			rMap.put("s_job_kind",		"NORMAL");
			rMap.put("mExErrorList",	mExErrorList);
			rMap.put("mExList",			mExList); 
			rMap.put("r_msg",			rMsg);
			rMap.put("s_job_ids",		job_ids);
			
		}catch(Exception e){
			throw e;
		}finally{
			try{new File(file_path,file_nm).delete();}catch(Exception e){};
		}
		
		return rMap;
	}
	
	public synchronized Map dPrcPlanDefLk(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		try{
			rMap = worksPrcDao.dPrcPlanDefLk(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
		
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}

	public synchronized Map dPrcDefJobPlanOrders(Map map) throws Exception{
		Map rMap = new HashMap();
		
		try{
			if(map.get("s_job_work") !=null && map.get("s_job_work").getClass().equals(String.class)) {
				rMap = this.dPrcDefJobPlanOrder(map);
			} else {
				String s_job_works[] = (String[])map.get("s_job_work");
				for(int i = 0; i < s_job_works.length; i++) {
					String s_job_work = s_job_works[i];
					map.put("s_job_work", s_job_work);
					map.put("s_plan", s_job_work);
					rMap = this.dPrcDefJobPlanOrder(map);
				}
			}
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public synchronized Map dPrcDefJobPlanOrder(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		String flag = CommonUtil.isNull(map.get("flag"));
		
		String job_kind = CommonUtil.isNull(map.get("s_job_kind"));
		String plan = CommonUtil.isNull(map.get("s_plan"));
		String plan_pt = CommonUtil.isNull(map.get("s_plan_pt"));
		String order_ymd = CommonUtil.isNull(map.get("order_ymd"));
		if("".equals(order_ymd)) order_ymd = CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H"));
		
		if("job_plan_order_sm".equals(flag)) order_ymd = CommonUtil.getMessage("JOB.SM_ORDER.YMD");
		
		String order_ymd_r = CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H"));
		if(Integer.parseInt(order_ymd_r)<=Integer.parseInt(order_ymd)) order_ymd_r = "";
		
		try{
			map.put("s_only_grp", "Y");
			map.put("s_order_ymd", order_ymd);
			
			Map<String,List> mChkList = new HashMap<String,List>();
			
			List<JobBean> beanDefJobNodeGprCntList= worksDao.dGetDefJobNodeGrpCntList(map);
			
			for(int i=0; i<beanDefJobNodeGprCntList.size(); i++) {
				
				map.put("flag", "ins");
				map.put("job_kind", job_kind);
				map.put("plan", plan);
				map.put("plan_pt", plan_pt);
				map.put("cmd_node", beanDefJobNodeGprCntList.get(i).getCmd_node());
				map.put("job_grp", beanDefJobNodeGprCntList.get(i).getJob_grp());
				map.put("in_cmd_node", "");
				map.put("in_job_grp", "");
				map.put("add_sort", "");
				map.put("or_grp", "");
				rMap = worksPrcDao.dPrcPlanDefLk(map);
				
				if(!rMap.get("r_code").equals("1")){
					rMap.put("r_code", "-1");
					rMap.put("r_msgcode", "ERROR.01");
					rMap.put("r_msg", "ERROR.01");
					throw new DefaultServiceException(rMap);
				}
			}
			
			List<JobBean> beanDefList= worksDao.dGetPlanDefLkList(map);
			for(int i=0;i<beanDefList.size();i++){
				String cmd_node = CommonUtil.isNull(beanDefList.get(i).getCmd_node());
				String job_grp = CommonUtil.isNull(beanDefList.get(i).getJob_grp());
				
				if(!mChkList.containsKey(cmd_node)) mChkList.put(cmd_node, new ArrayList());
				mChkList.get(cmd_node).add(job_grp);
			}
			
			List<JobBean> beanActList= worksDao.dGetPlanActLkList(map);
			for(int i=0;i<beanActList.size();i++){
				String cmd_node = CommonUtil.isNull(beanActList.get(i).getCmd_node());
				String job_grp = CommonUtil.isNull(beanActList.get(i).getJob_grp());
				
				if(!mChkList.containsKey(cmd_node)){
					rMap.put("r_code", "-1");
					rMap.put("r_msgcode", "ERROR.42");
					rMap.put("r_msg", "["+order_ymd+"] Server - "+cmd_node);
					throw new DefaultServiceException(rMap);
				}
				
				List chkList = mChkList.get(cmd_node);
				if(!chkList.contains(job_grp)){
					rMap.put("r_code", "-1");
					rMap.put("r_msgcode", "ERROR.43");
					rMap.put("r_msg", "["+order_ymd+"] Server - "+cmd_node+", Group - "+job_grp);
					throw new DefaultServiceException(rMap);
				}
			}
			
			
			Map<String,String> pTmp = new HashMap<String,String>();
			pTmp.put("s_job_kind", job_kind);
			pTmp.put("s_plan", plan);
			pTmp.put("s_plan_pt", plan_pt);
			pTmp.put("approval_order_yn", CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.PLAN"));
			List<JobBean> beanList= worksDao.dGetDefJobList(pTmp);
			
			/*
			List<JobBean> beanChkList = worksDao.dGetPlanActJobChkList(map);
			for(int i=0;i<beanList.size();i++){
				String job_id = beanList.get(i).getJob_id();
				
				for(int j=0;j<beanChkList.size();j++){
					if(job_id.equals(beanChkList.get(j).getJob_id())){
						rMap.put("r_code", "-1");
						rMap.put("r_msgcode", "ERROR.44");
						rMap.put("r_msg", "["+order_ymd+"]["+beanChkList.get(j).getPlan()+"]["+beanChkList.get(j).getCmd_node()+"]["+beanChkList.get(j).getJob_grp()+"]");
						throw new DefaultServiceException(rMap);
					}
				}
			}
			*/
			
			map.put("flag", "plan_init");
			map.put("job_kind", job_kind);
			map.put("order_ymd", order_ymd);
			map.put("plan", plan);
			map.put("plan_pt", plan_pt);
			rMap = worksPrcDao.dPrcPlanAct(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ){
				throw new DefaultServiceException(rMap);
			}
			
			for(int i=0;i<beanList.size();i++){
				
				if("job_plan_order_sm".equals(flag)) {
					map.put("flag", "job_order_sm");
					String sm_cmd = CommonUtil.isNull(beanList.get(i).getCmd());
					String kmCmd = "KM-U_";
					
					Map commonmap = new HashMap();
					
					commonmap.put("s_c_gb", "CMD_NODE");
					commonmap.put("s_c_cd", beanList.get(i).getCmd_node());
					CommonService commonService = (CommonService) CommonUtil.getSpringBean("commonService");
					List<CommonBean> commonBeanList = commonService.dGetCustomCodeList(commonmap);
					if (!commonBeanList.isEmpty()) {
						if (commonBeanList.get(0).getC_etc_4().equals("WINDOWS")) {
							kmCmd = "KM-W_";
						}
					}
					if(sm_cmd.equals("")) {
						kmCmd = "";
					} else {
						if (sm_cmd.length() > 3 && "KM-".equals(sm_cmd.substring(0, 3))
								&& !"".equals(sm_cmd.substring(3, 4).trim())) {
							
							String aCmd[] = sm_cmd.substring(3).split(" ", 2);
							
							if (CommonUtil.getKMScript(aCmd[0]).equals("")) {
								kmCmd += "ERROR";
							} else {
								kmCmd += "DUMMY";
							}
						} else {
							kmCmd += "CHECK \"";
							kmCmd += beanList.get(i).getCmd_path();
							kmCmd += sm_cmd.split(" ")[0] + "\"";
						}
					}
					map.put("sm_cmd", kmCmd);
				} else map.put("flag", "job_order");
				
				map.put("order_ymd", order_ymd);
				map.put("job_id", beanList.get(i).getJob_id());
				
				map.put("order_ymd_r", order_ymd_r);
				
				rMap = worksPrcDao.dPrcDefJobOrder(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ){
					String r_out = CommonUtil.isNull(rMap.get("r_out"));
					if("02".equals(r_out)){
						rMap.put("r_msg", "");
						continue;
					}
					throw new DefaultServiceException(rMap);
				}
			}
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public synchronized Map dPrcPlanAct(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		try{
			rMap = worksPrcDao.dPrcPlanAct(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	

	public synchronized Map dPrcActJobPlanAct(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		String flag = CommonUtil.isNull(map.get("flag"));
		String job_kind = CommonUtil.isNull(map.get("job_kind"));
		String order_ymd = CommonUtil.isNull(map.get("order_ymd"));
		String plan = CommonUtil.isNull(map.get("plan"));
		String job_grp = CommonUtil.isNull(map.get("job_grp"));
		String cmd_node = CommonUtil.isNull(map.get("cmd_node"));
		try{
			Map<String,Object> pTmp = new HashMap<String,Object>();
			pTmp.put("s_order_ymd", order_ymd);
			pTmp.put("s_job_kind", job_kind);
			pTmp.put("s_plan", plan);
			pTmp.put("s_job_grp", job_grp);
			pTmp.put("s_cmd_node", cmd_node);
			pTmp.put("s_del_yn", "N");
			pTmp.put("s_job_status",null);
			pTmp.put("s_job_statuses",new String[]{"03","04"});
			List<JobBean> beanList= worksDao.dGetActJobList(pTmp);
			
			for(int i=0;i<beanList.size();i++){
				map.put("order_ymd", order_ymd);
				map.put("job_id", beanList.get(i).getJob_id());
				
				if("plan_rerun".equals(flag)) map.put("flag", "job_rerun");
				
				rMap = worksPrcDao.dPrcActJobAct(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ){
					String r_out = CommonUtil.isNull(rMap.get("r_out"));
					if("03".equals(r_out)){
						rMap.put("r_msg", "");
						continue;
					}
					throw new DefaultServiceException(rMap);
				}
			}
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public Map prcChkCompareOrder(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		try{
			List<Map<String,Object>> paramMapList = CommonUtil.getParamMapList("job_id", map);
			
			for(int i=0;i<paramMapList.size();i++){
				Map<String,Object> mTmp = paramMapList.get(i);
				String job_id = CommonUtil.isNull(mTmp.get("job_id"));
				String cmd_node = CommonUtil.isNull(mTmp.get("cmd_node"));
				
				String user_cd = CommonUtil.isNull(mTmp.get("ss_user_cd"));
				String user_ip = CommonUtil.isNull(mTmp.get("ss_user_ip"));
				
				ActJobChk.getInstance().orderChkCompareJob(job_id, cmd_node, user_cd, user_ip);
			}
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public synchronized Map dPrcKMScript(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		try{
			rMap = worksPrcDao.dPrcKMScript(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	public Map getExcelKMList(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		File f = null;
		String file_path = "";
		String file_nm = "";
		try{
			MultipartHttpServletRequest multi = (MultipartHttpServletRequest) map.get("MREQUEST");
			
			Iterator fileNameIterator = multi.getFileNames();
			while (fileNameIterator.hasNext()) {
					
				List<MultipartFile> multiFiles = multi.getFiles((String) fileNameIterator.next());
					
				for(int i=0;multiFiles!=null&&i<multiFiles.size();i++){
					MultipartFile multiFile = multiFiles.get(i);
						
					if(!multiFile.isEmpty()){
						
						file_path = CommonUtil.getDefaultFilePathTmp();
						file_nm = System.currentTimeMillis()+"."+CommonUtil.getFileKb(multiFile.getOriginalFilename());
						
						if(!FileUpload.uploadFormFile(multiFile, file_path, file_nm)){
							throw new Exception("FileUpload.uploadFormFile");
						}
					}
				}
			}
			
			ExcelUtil eu = new ExcelUtil();
			ArrayList<String[]> exList = eu.getExcelRead(file_path, file_nm);
			
			String[] aEx = {	"sc_grp_m","sc_grp_s"
								,"sc_id","sc_nm","sc_content","sc_desc"
							};
			
			List<Map> mExList = new ArrayList<Map>();
			for(int i=1; null!=exList&&i<exList.size(); i++){
				
				String[] items = exList.get(i);
				if(null!=items&&0<items.length){
					Map<String,String> mTmp = new HashMap<String,String>();
					for(int j=0;j<items.length&&j<aEx.length;j++){
						String sTmp = CommonUtil.isNull(items[j]);
						if( "sc_grp_m".equals(aEx[j]) || "sc_grp_s".equals(aEx[j]) 
								|| "sc_id".equals(aEx[j]) ) sTmp = sTmp.toUpperCase();
						
						mTmp.put(aEx[j], sTmp);
					}
					
					if("".equals(mTmp.get("sc_id"))) break;
					mExList.add(mTmp);
				}
			
			}
			
			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			rMap.put("mExList", mExList);
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}finally{
			try{new File(file_path,file_nm).delete();}catch(Exception e){};
		}
		
		return rMap;
	}
	
	public synchronized Map dPrcKMScriptBv(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		String flag = CommonUtil.isNull(map.get("flag"));
		try{
			if("ins".equals(flag) || "udt".equals(flag)){
				HttpServletRequest req = (HttpServletRequest)map.get("REQUEST");
				
				map.put("sc_bv_enc", CommonUtil.toCrypEnc(CommonUtil.toRsaDec(req,CommonUtil.isNull(map.get("sc_bv_enc")))) );
			}
			
			rMap = worksPrcDao.dPrcKMScriptBv(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	

	public synchronized Map dPrcDrFlow(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		String flag = CommonUtil.isNull(map.get("flag"));
		try{
			if("ins".equals(flag)){
				List<Map<String,Object>> paramMapList = CommonUtil.getParamMapList("fl_id", map);
				
				for(int i=0;i<paramMapList.size();i++){
					Map<String,Object> mTmp = paramMapList.get(i);
					if(i==0){
						mTmp.put("flag", "del");
						rMap = worksPrcDao.dPrcDrFlow(mTmp);
						r_code = CommonUtil.isNull(rMap.get("r_code"));
						if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
					}
					
					mTmp.put("flag", flag);
					rMap = worksPrcDao.dPrcDrFlow(mTmp);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				}
			}else if("ins_user".equals(flag)||"del_user".equals(flag)){
				List<Map<String,Object>> paramMapList = CommonUtil.getParamMapList("user_cd", map);
				
				for(int i=0;i<paramMapList.size();i++){
					Map<String,Object> mTmp = paramMapList.get(i);
					
					rMap = worksPrcDao.dPrcDrFlow(mTmp);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				}
			}else{
				rMap = worksPrcDao.dPrcDrFlow(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public synchronized Map dPrcJobMemo(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		try{
			rMap = worksPrcDao.dPrcJobMemo(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}

	public synchronized Map dPrcJobMemoCtm(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		try{
			rMap = worksPrcDao.dPrcJobMemoCtm(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public Map dPrcAgInfoPreview(Map map) throws Exception {
		
		Map rMap = new HashMap();
		String r_code = "";
		
		try{
			rMap = worksPrcDao.dPrcAgInfoPreview(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			//if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			if( !"1".equals(r_code) ) logger.error("dPrcAgInfoPreview 오류  발생");
		
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public List<JobBean> dGetCheckShellContentsList(Map map) {
		
		Map rMap 				= new HashMap();
		Map<String,Object> mChk = new HashMap<String,Object>();
		List list 				= new ArrayList();
		
		String r_msg 		= "";
		String cal_cd 		= "";
		String job_class 	= "";
		String job_id 		= "";
		
		
		List<Map<String,Object>> paramMapList = CommonUtil.getParamMapList("job_id", map);
		
		List docJobList = worksDao.dGetDocJobList(map);
		
		if ( docJobList != null && docJobList.size() > 0 ) {
			
			Map<String, Object> job_map = new HashMap<String, Object>();
			
			for ( int i = 0; i < docJobList.size(); i++ ) {
				JobBean bean = (JobBean)docJobList.get(i);
	
				job_map.put("job_id", CommonUtil.isNull(bean.getJob_id()));
			}
			
			paramMapList.clear();
			paramMapList = CommonUtil.getParamMapList("job_id", job_map);
		}
		
		for (int i=0;i<paramMapList.size();i++) {
			
			Map<String,Object> mTmp = paramMapList.get(i);
			
			job_id = CommonUtil.isNull(mTmp.get("job_id"));
			mChk.put("job_id", job_id);
			
			List<JobBean> jobList = worksDao.dGetDefJobList(mChk);
			
			if(jobList.size()>0){
				List<String> job_ids = new ArrayList<String>();
				for(int ii=0;ii<jobList.size();ii++){
					job_ids.add(jobList.get(ii).getJob_id());
					cal_cd 		= jobList.get(ii).getCal_cd();
					job_class 	= jobList.get(ii).getJob_class();
					job_id		= jobList.get(ii).getJob_id();
					
//					if(cal_cd.equals("ETC")) {
//						if(job_class.equals("C")) {
					
							String rOut = MyInfo.getInstance().getWorkout("SH","",job_id,"").get("output");
							System.out.println("rOut : " + rOut);
							if(rOut.toUpperCase().contains("INSERT") || rOut.toUpperCase().contains("UPDATE")|| rOut.toUpperCase().contains("DELETE")) {
								r_msg = job_id + " : " + CommonUtil.getMessage("ERROR.53");
								
								System.out.println("r_msg : " + r_msg);
								
								list.add(r_msg);
							}
//						}
//					}
				}
			}
		}
		
		return list;
	}
	
	public List<JobBean> dGetCheckShellContentsList_bnk(Map map) {
		
		Map rMap 				= new HashMap();
		Map<String,Object> mChk = new HashMap<String,Object>();
		List list 				= new ArrayList();
		
		String r_msg 		= "";
		String cal_cd 		= "";
		String job_class 	= "";
		String job_id 		= "";
		String[] arr_fb_cmd		= CommonUtil.isNull(map.get("fb_cmd")).split(",");
		
		System.out.println("map111 :" + map);
		
		List<Map<String,Object>> paramMapList = CommonUtil.getParamMapList("job_id", map);
		System.out.println("paramMapList.size" + paramMapList.size());
		
		List docJobList = worksDao.dGetDocJobList(map);
		
		//해당 결재문서에 문서번호가 있으면(결재자시점)
		if ( docJobList != null && docJobList.size() > 0 ) {
			
			Map<String, Object> job_map = new HashMap<String, Object>();
			
			for ( int i = 0; i < docJobList.size(); i++ ) {
				JobBean bean = (JobBean)docJobList.get(i);
	
				job_map.put("job_id", CommonUtil.isNull(bean.getJob_id()));
				
				paramMapList = CommonUtil.getParamMapList("job_id", job_map);
			}
			
			paramMapList.clear();
			paramMapList = CommonUtil.getParamMapList("job_id", job_map);
			
//			System.out.println("job_map" + job_map);
		}
		
		System.out.println("paramMapList.size" + paramMapList.size());
		System.out.println("paramMapList" + paramMapList);
		
		for (int i=0;i<paramMapList.size();i++) {
			
			Map<String,Object> mTmp = paramMapList.get(i);
			
			job_id = CommonUtil.isNull(mTmp.get("job_id"));
			
			System.out.println("job_id1111 : " + job_id);
			
			mChk.put("job_id", job_id);
			
			List<JobBean> jobList = worksDao.dGetDefJobList(mChk);
			
			if(jobList.size()>0){
				List<String> job_ids = new ArrayList<String>();
				for(int ii=0;ii<jobList.size();ii++){
					job_ids.add(jobList.get(ii).getJob_id());
					cal_cd 		= jobList.get(ii).getCal_cd();
					job_class 	= jobList.get(ii).getJob_class();
					job_id		= jobList.get(ii).getJob_id();
					
					String rOut = MyInfo.getInstance().getWorkout("SH","",job_id,"").get("output");
					
					System.out.println("rOut : " + rOut);
					
					for(int j = 0; j < arr_fb_cmd.length; j++) {
						if(rOut.contains("Not Connected")) {
							r_msg = "JOB_ID : " + job_id + " '" + arr_fb_cmd[j] + "' " + "에이전트 꺼져있어서 쉘처크를 못했슴!!!";
							System.out.println("r_msg : " + r_msg);
							list.add(r_msg);
							break;
						}
						else if(rOut.toUpperCase().contains(arr_fb_cmd[j].toUpperCase()) ) {
							r_msg = "JOB_ID : " + job_id + " '" + arr_fb_cmd[j] + "' " + CommonUtil.getMessage("ERROR.54"); 
							
							System.out.println("r_msg : " + r_msg);
							list.add(r_msg);
							break;
						}
					}
				}
			}
		}
		
		return list;
	}
	
	public synchronized Map dPrcExDefJobOrderResult(Map map) throws Exception{
		
		Map rMap = new HashMap();
		
		String r_code = "";
					
		rMap = worksPrcDao.dPrcExDefJobOrderResult(map);
		
		r_code = CommonUtil.isNull(rMap.get("r_code"));
		
		if( !"1".equals(r_code) ){
			throw new DefaultServiceException(rMap);
		}
		
		return rMap;
	}
	
	public CommonBean dGetJobCntInJobWork(Map map){
		return worksDao.dGetJobCntInJobWork(map);
	}
	
	
	public List<JobBean> dGetDiffOrderYmdList(Map map){
		return worksDao.dGetDiffOrderYmdList(map); 
	}
	
	public List<JobBean> dGetDiffRunCount(Map map){
		return worksDao.dGetDiffRunCount(map); 
	}
	
}
