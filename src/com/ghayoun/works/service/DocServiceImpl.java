package com.ghayoun.works.service;

import java.io.*;
import java.util.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.works.domain.*;
import com.ghayoun.common.util.*;
import com.ghayoun.ctm.*;
import com.ghayoun.ctm.bean.*;
import com.ghayoun.works.repository.*;

public class DocServiceImpl implements DocService {
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private WorksDao worksDao;
	public void setWorksDao(WorksDao worksDao) {
		this.worksDao = worksDao;
	}
	private WorksPrcDao worksPrcDao;
	public void setWorksPrcDao(WorksPrcDao worksPrcDao) {
		this.worksPrcDao = worksPrcDao;
	}
    
	
	public List<ApprovalLineBean> dGetApprovalLineConfList(Map map){
		return worksDao.dGetApprovalLineConfList(map);
	}
	
	public List<ApprovalLineBean> dGetApprovalLineConfUserList(Map map){
		
		Map prcMap = new HashMap();
		List<ApprovalLineBean> approvalLineConfUserList = null;
		
		String strAapprovalLineCd 	= CommonUtil.isNull(map.get("a_approval_line_cd"));
		String strSapprovalLineCd 	= CommonUtil.isNull(map.get("s_approval_line_cd"));
		String strSystemGb			= CommonUtil.isNull(CommonUtil.getMessage("SYSTEM.GB"));
		
		// 파일 전송 결재 라인 셋팅 시 부장 결재 라인 셋팅 해줘야 함.
		// 운영일 경우에만 부장 결재 셋팅 (2025.05.18 강명준)
		if ( strAapprovalLineCd.equals("A5") && !strSapprovalLineCd.equals("") && strSystemGb.equals("P") ) {
		
			// map의 내용을 prcMap에 복사
			prcMap.putAll(map);
			
			// 부장 결재 라인 저장
			prcMap.put("flag", 				"ins_bu");
			prcMap.put("approval_line_cd", 	CommonUtil.isNull(map.get("s_approval_line_cd")));
			prcMap.put("approval_gb", 		"01");
			
			try {
				this.dPrcApprovalLineConfUser(prcMap);
			} catch (Exception e) {
				e.printStackTrace();
			}
			
			approvalLineConfUserList = worksDao.dGetApprovalLineConfUserList(map);
			
			// 부장 결재 라인 삭제
			prcMap.put("flag", "del_bu");
			
			try {
				this.dPrcApprovalLineConfUser(prcMap);
			} catch (Exception e) {
				e.printStackTrace();
			}
			
		} else {
			
			approvalLineConfUserList = worksDao.dGetApprovalLineConfUserList(map);
		}
		
		return approvalLineConfUserList;
	}
	
	public List<ApprovalLineBean> dGetApprovalLineUserList(Map map){
		return worksDao.dGetApprovalLineUserList(map);
	}
	
	public List<DocBean> dGetMyDocList(Map map){
    	return worksDao.dGetMyDocList(map);
    }
	
	public List<DocBean> dGetReportJob(Map map){
    	return worksDao.dGetReportJob(map);
    }
	
    public List<DocBean> dGetApprovalDocList(Map map){
    	return worksDao.dGetApprovalDocList(map);
    }
    
    public DocBean dGetDocDetail(Map map){
    	return worksDao.dGetDocDetail(map);
    }

    public List<DocBean> dGetMyDocCntList(Map map){
    	return worksDao.dGetMyDocCntList(map);
	}

	public List<DocBean> dGetApprovalDocCntList(Map map){
		return worksDao.dGetApprovalDocCntList(map);
	}
    
	public List<DocBean> dGetDefJobDocCntList(Map map){
		return worksDao.dGetDefJobDocCntList(map);
	}
	
    //procedure
	public synchronized Map dPrcApprovalLineConf(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		try{
			if("ins".equals(map.get("flag")) || map.get("approval_line_cd").getClass().equals(String.class)){
				rMap = worksPrcDao.dPrcApprovalLineConf(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}else{
				Map<String,String> reMap = new HashMap<String,String>();
				Set kSet = map.keySet();
				
				String approval_line_cds[] = (String[])map.get("approval_line_cd");
				for(int i=0;i<approval_line_cds.length;i++){
					
					Iterator<String> iter = kSet.iterator();
					while(iter.hasNext()){
						String key = iter.next();
						
						if(map.get(key).getClass().equals(String.class)){
							reMap.put(key,(String)map.get(key));
						}else if(map.get(key).getClass().equals(String[].class)){
							reMap.put(key,((String[])map.get(key))[i]);
						}
					}
					
					rMap = worksPrcDao.dPrcApprovalLineConf(reMap);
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

	public synchronized Map dPrcApprovalLineConfUser(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		try{
			rMap = worksPrcDao.dPrcApprovalLineConfUser(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	// 결재 의뢰
	public synchronized Map dPrcDoc(Map map) throws Exception {
		
		Map rMap 	= new HashMap();
		Map prcMap 	= new HashMap();
		
		String r_code = "";
		
		logger.info("dPrcDoc map : " + map);
		
		String strDocGb 	= CommonUtil.isNull(map.get("doc_gb"));
		String strSystemGb	= CommonUtil.isNull(CommonUtil.getMessage("SYSTEM.GB"));
		
		try{
			
			// 파일 전송 결재일 경우에만 부장 결재 셋팅
			// 운영일 경우에만 부장 결재 셋팅 (2025.05.18 강명준)
			if ( strDocGb.equals("51") && strSystemGb.equals("P") ) {
				
				// map의 내용을 prcMap에 복사
				prcMap.putAll(map);
				
				// 부장 결재 라인 저장
				prcMap.put("flag", 				"ins_bu");
				prcMap.put("approval_line_cd", 	CommonUtil.isNull(map.get("approval_line_cd")));
				prcMap.put("approval_gb", 		"01");
				
				try {
					this.dPrcApprovalLineConfUser(prcMap);
				} catch (Exception e) {
					e.printStackTrace();
				}
				
				rMap = worksPrcDao.dPrcDoc(map);
				
				// 부장 결재 라인 삭제
				prcMap.put("flag", "del_bu");
				
				try {
					this.dPrcApprovalLineConfUser(prcMap);
				} catch (Exception e) {
					e.printStackTrace();
				}
				
			} else {
				
				rMap = worksPrcDao.dPrcDoc(map);
			}
			
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			
			String flag 		= CommonUtil.isNull(map.get("flag"));
			String doc_gb 		= CommonUtil.isNull(map.get("doc_gb"));
			String doc_state 	= CommonUtil.isNull(map.get("doc_state"));
			String doc_etc_1 	= CommonUtil.isNull(map.get("doc_etc_1"));
			String doc_etc_2 	= CommonUtil.isNull(map.get("doc_etc_2"));
			String doc_etc_3 	= CommonUtil.isNull(map.get("doc_etc_3"));
			String doc_etc_4 	= CommonUtil.isNull(map.get("doc_etc_4"));
			String doc_etc_5 	= CommonUtil.isNull(map.get("doc_etc_5"));
			String doc_etc_6 	= CommonUtil.isNull(map.get("doc_etc_6"));
			String sr_id 		= CommonUtil.isNull(map.get("sr_id"));
			String sr_title 	= CommonUtil.isNull(map.get("sr_title"));
			String workHour_yn 	= CommonUtil.isNull(map.get("workHour_yn"));
			
			if("ins".equals(flag)){
				map.put("doc_cd", CommonUtil.isNull(rMap.get("r_out")) );
			}
			
			String doc_cd = CommonUtil.isNull(map.get("doc_cd"));
			
			System.out.println("flag : " + flag);
			System.out.println("doc_gb : " + doc_gb);
			System.out.println("doc_cd : " + doc_cd);
			
			if("ins".equals(flag) || "udt".equals(flag) ){
				
				// 작업보고서(오류)
				if( "41".equals(doc_gb) ){
					
					if("CTM".equals(doc_etc_3)){
						Map<String,Object> m = new HashMap<String,Object>();
						m.put("flag", "doc_udt_err_d");
						m.put("doc_cd", doc_cd);
						rMap = worksPrcDao.dPrcActJobAlarmCtm(m);
						r_code = CommonUtil.isNull(rMap.get("r_code"));
						if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
						
						List<Map<String,Object>> pMapList = CommonUtil.getParamMapList("order_id", map);
						
						for(int i=0;i<pMapList.size();i++){
							m = pMapList.get(i);
							m.put("flag", "doc_udt_err");
							m.put("data_center", doc_etc_4);
							rMap = worksPrcDao.dPrcActJobAlarmCtm(m);
							r_code = CommonUtil.isNull(rMap.get("r_code"));
							if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
						}
					}else{
						Map<String,Object> m = new HashMap<String,Object>();
						m.put("flag", "doc_udt_err_d");
						m.put("doc_cd", doc_cd);
						rMap = worksPrcDao.dPrcActJobAlarm(m);
						r_code = CommonUtil.isNull(rMap.get("r_code"));
						if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
						
						List<Map<String,Object>> pMapList = CommonUtil.getParamMapList("job_id", map);
						
						for(int i=0;i<pMapList.size();i++){
							m = pMapList.get(i);
							m.put("flag", "doc_udt_err");
							
							rMap = worksPrcDao.dPrcActJobAlarm(m);
							r_code = CommonUtil.isNull(rMap.get("r_code"));
							if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
						}
					}
					
				}else{
					if("CTM".equals(doc_etc_3)){
						Map<String,Object> m = new HashMap<String,Object>();
						m.put("flag", "doc_udt_d");
						//if("01".equals(doc_gb)) m.put("flag", "doc_ver01_udt_d");
						
						m.put("doc_cd", doc_cd);
						rMap = worksPrcDao.dPrcCtmJobInfoVerDoc(m);
						r_code = CommonUtil.isNull(rMap.get("r_code"));
						if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
						
						List<Map<String,Object>> pMapList = CommonUtil.getParamMapList("job_name", map);
						
						for(int i=0;i<pMapList.size();i++){
							m = pMapList.get(i);
							
							m.put("doc_cd", doc_cd);
							m.put("data_center", doc_etc_4);
							
							m.put("flag", "doc_udt");
							//if("01".equals(doc_gb)) m.put("flag", "doc_ver01_udt");
							if("01".equals(doc_gb) || "02".equals(doc_gb)||"03".equals(doc_gb)) m.put("sched_table", doc_gb);
							rMap = worksPrcDao.dPrcCtmJobInfoVerDoc(m);
							r_code = CommonUtil.isNull(rMap.get("r_code"));
							if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
						}
						
						if("01".equals(doc_gb) || "02".equals(doc_gb)||"03".equals(doc_gb)){
							m.put("flag", "doc_ver"+doc_gb+"_udt_d");
							m.put("doc_cd", doc_cd);
							rMap = worksPrcDao.dPrcCtmJobInfoVerDoc(m);
							r_code = CommonUtil.isNull(rMap.get("r_code"));
							if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
							
							String curOrderYmd = "";
							if("03".equals(doc_gb)){
								curOrderYmd = CtmEmDb.getInstance().getCtmInfo(doc_etc_4).getCur_order_ymd();
							}
							
							for(int i=0;i<pMapList.size();i++){
								m = pMapList.get(i);
								
								m.put("doc_cd", doc_cd);
								m.put("data_center", doc_etc_4);
								
								if("01".equals(doc_gb)){
									m.put("flag", "doc_ver01_udt");
									
									rMap = worksPrcDao.dPrcCtmJobInfoVerDoc(m);
									r_code = CommonUtil.isNull(rMap.get("r_code"));
									if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
								}else{
									m.put("flag", "doc_ver_udt");
									
									Map<String,Object> pTmp = new HashMap<String,Object>();
									pTmp.put("s_data_center", m.get("data_center"));
									pTmp.put("s_job_id", m.get("job_name"));
									List<CtmJobBean> defList = CtmEmDb.getInstance().getDefJobList(pTmp);
									if(defList.size()<1){
										rMap.put("r_code", "-1");
										rMap.put("r_msgcode", "ERROR.16");
										rMap.put("r_msg", "error : exists(job_id-"+m.get("job_name")+")");
										throw new DefaultServiceException(rMap);
									}else if(defList.size()>1){
										rMap.put("r_code", "-1");
										rMap.put("r_msgcode", "ERROR.36");
										rMap.put("r_msg", "error : exists(job_id-"+m.get("job_name")+")");
										throw new DefaultServiceException(rMap);
									}
									
									if("03".equals(doc_gb)){
										if( CommonUtil.getMessage("CTM.EM.EMPTY_CAL").equals(defList.get(0).getDays_cal()) ){
											defList.get(0).setActive_from( CommonUtil.getDateAddYMD(curOrderYmd, 0, 0, 1) );
										}
									}
									
									Map mDef = CommonUtil.beanTomap(defList.get(0));
									mDef.put("flag", m.get("flag"));
									mDef.put("doc_cd", m.get("doc_cd"));
									mDef.put("ss_user_cd", m.get("ss_user_cd"));
									mDef.put("ss_user_ip", m.get("ss_user_ip"));
									
									rMap = worksPrcDao.dPrcCtmJobInfoVerDoc(mDef);
									r_code = CommonUtil.isNull(rMap.get("r_code"));
									if( "2".equals(r_code) ) continue;
									if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
									
									String ver_seq = CommonUtil.isNull(rMap.get("r_out"));
									
									mDef.put("flag", "ins");
									mDef.put("ver_seq", ver_seq);
									rMap = worksPrcDao.dPrcCtmJobDef(mDef);
									r_code = CommonUtil.isNull(rMap.get("r_code"));
									if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
									
									List<CtmJobCondInBean> defCondInList = CtmEmDb.getInstance().getDefJobCondInList(pTmp);
									for(int n=0;n<defCondInList.size();n++){
										Map mTmp = CommonUtil.beanTomap(defCondInList.get(n));
										mTmp.put("flag", "ins");
										mTmp.put("data_center", m.get("data_center"));
										mTmp.put("job_name", m.get("job_name"));
										mTmp.put("ver_seq", ver_seq);
										
										rMap = worksPrcDao.dPrcCtmJobDefCondI(mTmp);
										r_code = CommonUtil.isNull(rMap.get("r_code"));
										if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
									}
									List<CtmJobCondOutBean> defCondOutList = CtmEmDb.getInstance().getDefJobCondOutList(pTmp);
									for(int n=0;n<defCondOutList.size();n++){
										Map mTmp = CommonUtil.beanTomap(defCondOutList.get(n));
										mTmp.put("flag", "ins");
										mTmp.put("data_center", m.get("data_center"));
										mTmp.put("job_name", m.get("job_name"));
										mTmp.put("ver_seq", ver_seq);
										
										rMap = worksPrcDao.dPrcCtmJobDefCondO(mTmp);
										r_code = CommonUtil.isNull(rMap.get("r_code"));
										if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
									}
									List<CtmJobResQBean> defCondResQList = CtmEmDb.getInstance().getDefJobResQList(pTmp);
									for(int n=0;n<defCondResQList.size();n++){
										Map mTmp = CommonUtil.beanTomap(defCondResQList.get(n));
										mTmp.put("flag", "ins");
										mTmp.put("data_center", m.get("data_center"));
										mTmp.put("job_name", m.get("job_name"));
										mTmp.put("ver_seq", ver_seq);
										
										rMap = worksPrcDao.dPrcCtmJobDefResQ(mTmp);
										r_code = CommonUtil.isNull(rMap.get("r_code"));
										if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
									}
									List<CtmJobSetVarBean> defCondSetVarList = CtmEmDb.getInstance().getDefJobSetVarList(pTmp);
									for(int n=0;n<defCondSetVarList.size();n++){
										Map mTmp = CommonUtil.beanTomap(defCondSetVarList.get(n));
										mTmp.put("flag", "ins");
										mTmp.put("data_center", m.get("data_center"));
										mTmp.put("job_name", m.get("job_name"));
										mTmp.put("ver_seq", ver_seq);
										
										rMap = worksPrcDao.dPrcCtmJobDefSetVar(mTmp);
										r_code = CommonUtil.isNull(rMap.get("r_code"));
										if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
									}
									List<CtmJobShoutBean> defCondShoutList = CtmEmDb.getInstance().getDefJobShoutList(pTmp);
									for(int n=0;n<defCondShoutList.size();n++){
										Map mTmp = CommonUtil.beanTomap(defCondShoutList.get(n));
										mTmp.put("flag", "ins");
										mTmp.put("data_center", m.get("data_center"));
										mTmp.put("job_name", m.get("job_name"));
										mTmp.put("ver_seq", ver_seq);
										
										rMap = worksPrcDao.dPrcCtmJobDefShout(mTmp);
										r_code = CommonUtil.isNull(rMap.get("r_code"));
										if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
									}
									List<CtmJobOnDoBean> defCondOnDoList = CtmEmDb.getInstance().getDefJobOnDoList(pTmp);
									for(int n=0;n<defCondOnDoList.size();n++){
										Map mTmp = CommonUtil.beanTomap(defCondOnDoList.get(n));
										mTmp.put("flag", "ins");
										mTmp.put("data_center", m.get("data_center"));
										mTmp.put("job_name", m.get("job_name"));
										mTmp.put("ver_seq", ver_seq);
										
										rMap = worksPrcDao.dPrcCtmJobDefOnDo(mTmp);
										r_code = CommonUtil.isNull(rMap.get("r_code"));
										if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
									}
								}
								
							}//for
						
						}
						
						if("13".equals(doc_gb)){
							m.put("flag", "doc_13_udt_d");
							m.put("doc_cd", doc_cd);
							rMap = worksPrcDao.dPrcCtmJobInfoVerDoc(m);
							r_code = CommonUtil.isNull(rMap.get("r_code"));
							if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
							
							for(int i=0;i<pMapList.size();i++){
								m = pMapList.get(i);
								
								m.put("doc_cd", doc_cd);
								m.put("data_center", doc_etc_4);
								
								Map<String,Object> pTmp = new HashMap<String,Object>();
								pTmp.put("s_data_center", m.get("data_center"));
								pTmp.put("s_job_id", m.get("job_name"));
								List<CtmJobBean> defList = CtmEmDb.getInstance().getDefJobList(pTmp);
								if(defList.size()<1){
									rMap.put("r_code", "-1");
									rMap.put("r_msgcode", "ERROR.16");
									rMap.put("r_msg", "error : exists(job_id-"+m.get("job_name")+")");
									throw new DefaultServiceException(rMap);
								}else if(defList.size()>1){
									rMap.put("r_code", "-1");
									rMap.put("r_msgcode", "ERROR.36");
									rMap.put("r_msg", "error : exists(job_id-"+m.get("job_name")+")");
									throw new DefaultServiceException(rMap);
								}
								Map mDef = CommonUtil.beanTomap(defList.get(0));
								
								mDef.put("flag", "ins");
								mDef.put("doc_cd", doc_cd);
								rMap = worksPrcDao.dPrcCtmDocUdt(mDef);
								r_code = CommonUtil.isNull(rMap.get("r_code"));
								if( "2".equals(r_code) ) continue;
								if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
								
								List<CtmJobCondInBean> defCondInList = CtmEmDb.getInstance().getDefJobCondInList(pTmp);
								for(int n=0;n<defCondInList.size();n++){
									Map mTmp = CommonUtil.beanTomap(defCondInList.get(n));
									mTmp.put("flag", "ins");
									mTmp.put("doc_cd", doc_cd);
									mTmp.put("job_name", m.get("job_name"));
									
									rMap = worksPrcDao.dPrcCtmDocUdtCondI(mTmp);
									r_code = CommonUtil.isNull(rMap.get("r_code"));
									if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
								}
								List<CtmJobSetVarBean> defCondSetVarList = CtmEmDb.getInstance().getDefJobSetVarList(pTmp);
								for(int n=0;n<defCondSetVarList.size();n++){
									Map mTmp = CommonUtil.beanTomap(defCondSetVarList.get(n));
									mTmp.put("flag", "ins");
									mTmp.put("doc_cd", doc_cd);
									mTmp.put("job_name", m.get("job_name"));
									
									rMap = worksPrcDao.dPrcCtmDocUdtSetVar(mTmp);
									r_code = CommonUtil.isNull(rMap.get("r_code"));
									if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
								}
								
							}//for
						
						}
						
						rMap.put("r_code", "1" );
						rMap.put("doc_cd", doc_cd );

					// Control-M 작업이 아닌 RA 작업
					} else {
						
						// 파일 전송은 문서 안의 작업 관련 프로시저 호출 안함 (2021.09.07 강명준)
						if ( !doc_gb.equals("51") ) {
						
							Map<String,Object> m = new HashMap<String,Object>();
							
							m.put("flag", 	("31".equals(doc_gb))?"doc_udt_work_d":"doc_udt_d"); 
							m.put("doc_cd", doc_cd);
							
							rMap = worksPrcDao.dPrcDefJob(m);
							
							r_code = CommonUtil.isNull(rMap.get("r_code"));
							
							if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
							
							List<Map<String,Object>> pMapList = CommonUtil.getParamMapList(("31".equals(doc_gb))?"job_work":"job_id", map);
							
							for ( int i=0;i<pMapList.size();i++ ) {
								
								m = pMapList.get(i);
								
								m.put("flag", ("31".equals(doc_gb))?"doc_udt_work":"doc_udt");
								
								rMap = worksPrcDao.dPrcDefJob(m);
								
								r_code = CommonUtil.isNull(rMap.get("r_code"));
								if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
							}
							
							// 작업요청서(수정)
							if ( "03".equals(doc_gb) ) {
								
								m.put("flag", "doc_udt_03");
								
								rMap = worksPrcDao.dPrcDefJob(m);
								
								r_code = CommonUtil.isNull(rMap.get("r_code"));
								if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
							}
							
							/*
							if("01".equals(doc_state) || "02".equals(doc_state)){
								Map<String,Object> mChk = new HashMap<String,Object>();
								
								if("11".equals(doc_gb)){
									mChk.put("doc_job_cd", doc_cd);
									List<JobBean> jobList = worksDao.dGetDefJobList(mChk);
									if(jobList.size()>0){
										List<String> job_ids = new ArrayList<String>();
										for(int i=0;i<jobList.size();i++){
											job_ids.add(jobList.get(i).getJob_id());
										}
										
										mChk.clear();
										mChk.put("s_del_yn", "N");
										mChk.put("s_order_ymd", doc_etc_1);
										mChk.put("s_job_ids", job_ids);
										List<JobBean> chkJobList = worksDao.dGetActJobList(mChk);
										if(chkJobList.size()>0){
											rMap.put("r_code", "-1");
											rMap.put("r_msgcode", "ERROR.36");
											rMap.put("r_msg", "error : exists(job_id-"+chkJobList.get(0).getJob_id()+")");
											throw new DefaultServiceException(rMap);
										}
									}
								}
							}
							*/
							
						}
					
						//업무시간 외 결재요청은 즉시 반영
						if("N".equals(workHour_yn)) {
							rMap = prcDocApprovalJobAct(doc_cd);
							
							//결재요청 저장 후 화면에 빈 값으로 나오는 현상으로 인해 doc_cd 추가
							rMap.put("doc_cd", doc_cd );
						}
					}
				}
				
				if("02".equals(doc_state)){ //admin
					rMap = prcDocApprovalJobAct(doc_cd);
				}else if("01".equals(doc_state)){
					//com.ghayoun.site.Site.getInstance().sendApproval(doc_cd);

					String doc_title		= CommonUtil.isNull(map.get("doc_title"));
					String doc_user_nm		= CommonUtil.getUserDetail(CommonUtil.isNull(map.get("ss_user_cd"))).getUser_nm();
					
					String doc_gb_nm		= CommonUtil.getMessage("DOC.GB."+doc_gb);
					String doc_etc_3_nm		= CommonUtil.getMessage("JOB.KIND."+doc_etc_3);
					
					JobService jobService 	= (JobService)CommonUtil.getSpringBean("jobService");
					List docJobList = jobService.dGetDocJobList(map);
					String job_work = "";
					for(int i=0; i<docJobList.size(); i++) {
						JobBean bean = (JobBean) docJobList.get(i);
						job_work = CommonUtil.isNull(bean.getJob_work());
					}
					
					Map<String,Object> m = new HashMap<String,Object>();
					
					m.put("s_doc_cd", doc_cd);
					m.put("approval_seq", "1");
					List userList = worksDao.dGetApprovalUserList(m);
					Map<String, Object> pMap = new HashMap<String, Object>();
//					String msg = "문서번호 (" +doc_cd + ") 결재 요청 바랍니다.";
					String msg = "[EZRA] 처리 대기중인 ";
					msg += doc_etc_3_nm + " ";
					msg += doc_gb_nm + " ";
					msg += "신청서가 있습니다. \n";
					msg += "업무그룹(" + job_work + ") | "; 
					msg += "문서제목 : " + doc_title + " \n";
					msg += "기안자 : " + doc_user_nm;
					
					logger.info("msg : " + msg);
					
					for(int j=0; j<userList.size(); j++) {
						UserBean bean = (UserBean) userList.get(j);
						pMap.put("flag", "ins");
						pMap.put("user_msg", msg);
						pMap.put("ss_user_cd", map.get("ss_user_cd"));
						pMap.put("ss_user_ip", map.get("ss_user_ip"));
						pMap.put("user_cd", CommonUtil.isNull(bean.getUser_cd()));
						worksPrcDao.dPrcUserMsgPrc(pMap);
						
						com.ghayoun.site.Site.getInstance().smsCall(CommonUtil.isNull(bean.getUser_cd()), msg);
					}
				}
				
			}
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public synchronized Map dPrcDocApproval(Map map) throws Exception {
		
		Map rMap = new HashMap();
		
		String r_code = "";
		
		try {
			
			String doc_cd			= CommonUtil.isNull(map.get("doc_cd"));
			String approval_state	= CommonUtil.isNull(map.get("approval_state"));
			String doc_gb			= CommonUtil.isNull(map.get("doc_gb"));
			String doc_etc_3_nm		= CommonUtil.isNull(map.get("doc_etc_3_nm"));
			String doc_title		= CommonUtil.isNull(map.get("doc_title"));
			String doc_user_nm		= CommonUtil.isNull(map.get("doc_user_nm"));
			
			String doc_gb_nm		= CommonUtil.getMessage("DOC.GB."+doc_gb);
			
			JobService jobService 	= (JobService)CommonUtil.getSpringBean("jobService");
			List docJobList = jobService.dGetDocJobList(map);
			String job_work = "";
			for(int i=0; i<docJobList.size(); i++) {
				JobBean bean = (JobBean) docJobList.get(i);
				job_work = CommonUtil.isNull(bean.getJob_work());
				break;
			}
			
			rMap = worksPrcDao.dPrcDocApproval(map);
			
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			System.out.println("rMap : " + rMap);
			String msg1 = "[EZRA] 처리 대기중인 ";
			msg1 += doc_etc_3_nm + " ";
			msg1 += doc_gb_nm + " ";
			msg1 += "신청서가 있습니다. \n";
			msg1 += "업무그룹(" + job_work + ") | "; 
			msg1 += "문서제목 : " + doc_title + " \n";
			msg1 += "기안자 : " + doc_user_nm;
			
			String msg2 = "[EZRA] ";
			msg2 += doc_etc_3_nm + " ";
			msg2 += doc_gb_nm + " ";
			msg2 += "신청서가 결재 완료 되었습니다. \n";
			if(!job_work.equals("")) {
				msg2 += "업무그룹(" + job_work + ") | ";
			}
			msg2 += "문서제목 : " + doc_title + " \n";
			msg2 += "기안자 : " + doc_user_nm;
			
			// 결재 후 r_out 이 02 이면 작업 반영
			if("02".equals(CommonUtil.isNull(rMap.get("r_out"))) ){
				
				rMap = prcDocApprovalJobAct(doc_cd);
				
				//전결처리시 통보
				if("02".equals(CommonUtil.isNull(rMap.get("r_out"))) || "05".equals(approval_state)){
//					com.ghayoun.site.Site.getInstance().sendApproval_passive(doc_cd);
				}
				//문서 완결 시 기안자&후결&통보에게 발송 
				logger.info("msg : " + msg2);
				
				Map<String, Object> pMap = new HashMap<String, Object>();
				pMap.put("flag", "ins");
				pMap.put("ss_user_cd", map.get("ss_user_cd"));
				pMap.put("ss_user_ip", map.get("ss_user_ip"));
				
				Map<String,Object> m = new HashMap<String,Object>();
				m.put("s_doc_cd", doc_cd);
				m.put("approval_date_null", "approval_date_null");
				List userList = worksDao.dGetApprovalUserList(m);
				for(int j=0; j<userList.size(); j++) {
					
					UserBean bean = (UserBean) userList.get(j);
					String doc_user_gb = CommonUtil.isNull(bean.getDoc_user_gb());
					String approval_gb = CommonUtil.isNull(bean.getApproval_gb());
					
					if(doc_user_gb.equals("기안자") || approval_gb.equals("99")) {
						pMap.put("user_msg", msg2);
						pMap.put("user_cd", CommonUtil.isNull(bean.getUser_cd()));
						worksPrcDao.dPrcUserMsgPrc(pMap);
						
						com.ghayoun.site.Site.getInstance().smsCall(CommonUtil.isNull(bean.getUser_cd()), msg2);
					} else if(approval_gb.equals("98")) {
						pMap.put("user_msg", msg1);
						pMap.put("user_cd", CommonUtil.isNull(bean.getUser_cd()));
						worksPrcDao.dPrcUserMsgPrc(pMap);
						
						com.ghayoun.site.Site.getInstance().smsCall(CommonUtil.isNull(bean.getUser_cd()), msg1);
					}
				}
			// 그 외 결재
			// 결재 관련 통보
			}else{
//				com.ghayoun.site.Site.getInstance().sendApproval(doc_cd);
				if("02".equals(approval_state)) {
					
					logger.info("msg : " + msg1);
					
					Map<String, Object> pMap = new HashMap<String, Object>();
					pMap.put("flag", "ins");
					pMap.put("user_msg", msg1);
					pMap.put("ss_user_cd", map.get("ss_user_cd"));
					pMap.put("ss_user_ip", map.get("ss_user_ip"));

					Map<String,Object> m = new HashMap<String,Object>();
					m.put("s_doc_cd", doc_cd);
					m.put("approval_seq", "1");
					m.put("approval_seq2", map.get("approval_seq"));
					List userList = worksDao.dGetApprovalUserList(m);
					for(int j=0; j<userList.size(); j++) {
						UserBean bean = (UserBean) userList.get(j);
						String approval_gb = CommonUtil.isNull(bean.getApproval_gb());
						if( !approval_gb.equals("98") && !approval_gb.equals("99") ) {
							pMap.put("user_cd", CommonUtil.isNull(bean.getUser_cd()));
							worksPrcDao.dPrcUserMsgPrc(pMap);
							
							com.ghayoun.site.Site.getInstance().smsCall(CommonUtil.isNull(bean.getUser_cd()), msg1);
						}
					}
				}
			}
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	// 작업 반영
	private synchronized Map prcDocApprovalJobAct(String doc_cd) throws Exception {
		
		Map rMap = new HashMap();
		
		String r_code = "";
		
		try {
			
			rMap.put("r_code", 		"1");
			rMap.put("r_msgcode", 	"DEBUG.01");
			
			Map<String,Object> pMap = new HashMap<String,Object>();
			
			pMap.put("s_doc_cd", doc_cd);
			
			DocBean doc = worksDao.dGetDocDetail(pMap);
			
			if( "CTM".equals(CommonUtil.isNull(doc.getDoc_etc_3())) ){
				if("11".equals(doc.getDoc_gb())){
					List<CtmJobBean> beanList = CtmWorks.getInstance().getDocJobList(pMap);
					List<String> sched_tables = new ArrayList<String>();
					List<String> job_names = new ArrayList<String>();
					for(int i=0;i<beanList.size();i++){
						sched_tables.add(beanList.get(i).getSched_table());
						job_names.add(beanList.get(i).getJob_name());
					}
					pMap.put("sched_table", CommonUtil.toListArray(sched_tables));
					pMap.put("job_name", CommonUtil.toListArray(job_names));
					
					pMap.put("data_center", doc.getDoc_etc_4());
					pMap.put("order_ymd", doc.getDoc_etc_1());
					pMap.put("hold_yn", doc.getDoc_etc_2());
					rMap = CtmExe.getInstance().prcJobOrders(pMap,doc.getDoc_user_cd(),doc_cd);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				}else if("21".equals(doc.getDoc_gb())){
					List<CtmJobBean> beanList = CtmWorks.getInstance().getDocJobList(pMap);
					for(int i=0;i<beanList.size();i++){
						if("job_del".equals(doc.getDoc_etc_2())){
							beanList.get(i).setAct_flag("job_hold");
							CtmWorks.getInstance().prcDocJob(doc.getDoc_gb(),beanList.get(i));
							
							beanList.get(i).setAct_flag(doc.getDoc_etc_2());
						}
						CtmWorks.getInstance().prcDocJob(doc.getDoc_gb(),beanList.get(i));
					}
					
				}
				
			} else {
				
				// 작업요청서(삭제)
				if ( "02".equals(doc.getDoc_gb()) ) {
					
					pMap.put("doc_cd", doc_cd);
					
					List<JobBean> beanList = worksDao.dGetDocJobList(pMap);
					
					for (int i=0;i<beanList.size();i++) {
						
						pMap.put("flag", 		"del");
						pMap.put("job_id", 		beanList.get(i).getJob_id());
						pMap.put("ver_seq", 	beanList.get(i).getVer_seq());						
						pMap.put("ss_user_ip", 	"0.0.0.0");
						pMap.put("ss_user_cd", 	doc.getDoc_user_cd());
						
						rMap = worksPrcDao.dPrcDefJob(pMap);
						
						r_code = CommonUtil.isNull(rMap.get("r_code"));						
						if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
					}
					
				// 작업요청서(수정)
				} else if ( "03".equals(doc.getDoc_gb()) ) {
					
					pMap.put("flag", 		"udt_doc_03");
					pMap.put("doc_job_cd", 	doc_cd);						
					pMap.put("ss_user_ip", 	"0.0.0.0");
					pMap.put("ss_user_cd", 	doc.getDoc_user_cd());
					
					rMap = worksPrcDao.dPrcDefJob(pMap);
					
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
					
				// 수행의뢰서(비정기)
				} else if ( "11".equals(doc.getDoc_gb()) ) {
					
					pMap.put("doc_cd", doc_cd);
					
					List<JobBean> beanList = worksDao.dGetDocJobList(pMap);
					
					String order_ymd_r = CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H"));
					
					for ( int i=0;i<beanList.size();i++ ) {
						
						pMap.put("flag", 		"job_order");
						pMap.put("order_ymd", 	doc.getDoc_etc_1());
						pMap.put("hold_yn", 	doc.getDoc_etc_2());
						pMap.put("job_id", 		beanList.get(i).getJob_id());
						pMap.put("ss_user_ip", 	"0.0.0.0");
						pMap.put("ss_user_cd", 	doc.getDoc_user_cd());
						
						if( Integer.parseInt(order_ymd_r)>Integer.parseInt(pMap.get("order_ymd")+"") ) pMap.put("order_ymd_r", order_ymd_r);
						
						rMap = worksPrcDao.dPrcDefJobOrder(pMap);
						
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
					
				// 수행의뢰서(상태변경)
				} else if ( "21".equals(doc.getDoc_gb()) ) {
					
					pMap.put("doc_cd", doc_cd);
					
					List<JobBean> beanList = worksDao.dGetDocJobList(pMap);
					
					for ( int i=0;i<beanList.size();i++ ) {
						
						pMap.put("flag", 		doc.getDoc_etc_2());
						pMap.put("order_ymd", 	doc.getDoc_etc_1());
						pMap.put("job_id", 		beanList.get(i).getJob_id());
						pMap.put("ss_user_ip", 	"0.0.0.0");
						pMap.put("ss_user_cd", 	doc.getDoc_user_cd());
						
						if ( "job_del".equals(doc.getDoc_etc_2()) ) {
							
							pMap.put("flag", "job_hold");
							
							rMap = worksPrcDao.dPrcActJobAct(pMap);
							
							r_code = CommonUtil.isNull(rMap.get("r_code"));
							if( !"1".equals(r_code) ){
								throw new DefaultServiceException(rMap);
							}
							
							pMap.put("flag", doc.getDoc_etc_2());
						}
						
						rMap = worksPrcDao.dPrcActJobAct(pMap);
						
						r_code = CommonUtil.isNull(rMap.get("r_code"));
						if( !"1".equals(r_code) ){
							throw new DefaultServiceException(rMap);
						}
					}
				// 수행의뢰서(업무권한)
				} else if ( "31".equals(doc.getDoc_gb()) ) {
					
					pMap.clear();
					pMap.put("doc_cd", doc_cd);
					List<JobBean> workList = worksDao.dGetDocWorkList(pMap);
					
					pMap.clear();
					JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
					for(int i = 0; i < workList.size(); i++) {
						String job_work = CommonUtil.isNull(workList.get(i).getJob_work());
						String job_kind = CommonUtil.isNull(doc.getDoc_etc_3());
						
						pMap.put("ss_user_ip", 	"0.0.0.0");
						pMap.put("ss_user_cd", 	doc.getDoc_user_cd());
						
						if( job_kind.equals("IPL") ) {
							
							pMap.put("flag", 		"job_plan_order");
							pMap.put("s_job_kind", 	job_kind);
							pMap.put("s_plan", 		job_work);
							pMap.put("s_plan_pt", 	"X");
							pMap.put("order_ymd", 	CommonUtil.isNull(doc.getDoc_etc_1()));
							
							rMap = jobService.dPrcDefJobPlanOrder(pMap);
							
						} else {
							
							pMap.put("flag", 		"job_grp_order");
							pMap.put("job_kind", 	job_kind);
							pMap.put("job_work", 	job_work);
							pMap.put("order_ymd", 	CommonUtil.isNull(doc.getDoc_etc_1()));
							
							rMap = jobService.dPrcDefJobGrpOrder(pMap);
						}
						
						r_code = CommonUtil.isNull(rMap.get("r_code"));
						if( !"1".equals(r_code) ){
							throw new DefaultServiceException(rMap);
						}
					}
					
				// 파일 전송
//				} else if ( "51".equals(doc.getDoc_gb()) ) {
//					
//					pMap.put("doc_cd", 		doc_cd);
//					pMap.put("FILE_SEQ", 	CommonUtil.isNull(doc.getDoc_etc_1()));
//					
//					String strTransGb = CommonUtil.isNull(doc.getTrans_gb());
//					pMap.put("strTransGb",  strTransGb);
//					
//					System.out.println("strTransGb : " + strTransGb);
//					
//					if (strTransGb.equals("00") || strTransGb.equals("01")) {	// 업로드, 서버 to 서버일 경우 전송
//						
//						AttachService attachService = (AttachService)CommonUtil.getSpringBean("attachService");
//						rMap = attachService.setAttachTrans(pMap);
//						
//						r_code = CommonUtil.isNull(rMap.get("r_code"));
//						if( !"1".equals(r_code) ){
//							throw new DefaultServiceException(rMap);
//						}
//					}
//					
//				}
				
				//비동기 전송방식을 위해 (상단의)코드 수정
				} else if ( "51".equals(doc.getDoc_gb()) ) {
					pMap.put("doc_cd", doc_cd);
				    pMap.put("FILE_SEQ", CommonUtil.isNull(doc.getDoc_etc_1()));
				    pMap.put("strTransGb", CommonUtil.isNull(doc.getTrans_gb()));
				    
				    final Map<String, Object> pMapCopy = new HashMap<>(pMap);

				    Thread t = new Thread(new Runnable() {
				        @Override
				        public void run() {
				            try {
				            	String strTransGb = (String) pMapCopy.get("strTransGb");
				            	logger.debug("파일전송 비동기 Strat!!!!!!!!!!!!!!!!");
				                if ("00".equals(strTransGb) || "01".equals(strTransGb)) {
				                    AttachService attachService = (AttachService) CommonUtil.getSpringBean("attachService");
				                    Map<String, String> rMap = attachService.setAttachTrans(pMapCopy);

				                    String r_code = CommonUtil.isNull(rMap.get("r_code"));
				                    if (!"1".equals(r_code)) {
				                        System.err.println("파일 전송 실패: " + rMap);
				                    }else {
				                    	//진행중을 완료로 프로시저 처리
				                    	System.out.println("파일 전송 성공: " + r_code);
				                    }
				                }
				            } catch (Exception ex) {
				                ex.printStackTrace();
				            }
				        }
				    });

				    t.start(); // 비동기 시작
					
				}
					
				System.out.println("==================결재완료 전송======================");
//				com.ghayoun.site.Site.getInstance().sendApprovalFinal(doc_cd); 
			}
			
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	public List<DocBean> dGetAttachApprovalList(Map map){
		return worksDao.dGetAttachApprovalList(map);
	}
	
	public List<DocBean> getDownFileList(Map map){
		return worksDao.getDownFileList(map);
	}
	
	public List<DocBean> getFileDetectList(Map map){
		return worksDao.getFileDetectList(map);
	}
	
	public DocBean dGetDownloadFileName(Map map){
		return worksDao.dGetDownloadFileName(map);
	}
	
	public List<DocBean> dGetAttachTransferList(Map map){
		return worksDao.dGetAttachTransferList(map);
	}
	
    public List<DocBean> dGetAllApprovalDocList(Map map){ 
    	return worksDao.dGetAllApprovalDocList(map);
    }
    
    public List<DocBean> dGetJobStatList(Map map){ 
    	return worksDao.dGetJobStatList(map);
    }
}