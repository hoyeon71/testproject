package com.ghayoun.common;

import java.io.*;
import java.util.*;
import java.util.concurrent.*;
import java.text.*;

import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.common.util.*;
import com.ghayoun.works.domain.*;
import com.ghayoun.works.service.DocService;
import com.ghayoun.works.service.JobService;
import com.ghayoun.works.service.MBoardService;
import com.ghayoun.works.service.MetaService;
import com.ghayoun.works.service.UserService;

public class CommonPageAuth {
	private static final CommonPageAuth auth = new CommonPageAuth();
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private CommonPageAuth(){
		
	}
	
	public static CommonPageAuth getInstance(){
		return auth;
	}
	
	public boolean isPageAuth(HttpServletRequest req) {
		boolean bChk = true;
		
		String ss_user_cd = CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD"));
		String ss_user_gb = CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB"));
		String ss_group_cd = CommonUtil.isNull(req.getSession().getAttribute("SS_GROUP_CD"));
		String ss_dept_cd = CommonUtil.isNull(req.getSession().getAttribute("SS_DEPT_CD"));
		
		Map p = null;
		try{
			String c =  CommonUtil.isNull(req.getParameter("c"));
			String a =  CommonUtil.isNull(req.getParameter("a"));
			
			UserService userService 		= (UserService)CommonUtil.getSpringBean("userService");
    		MBoardService mBoardService 	= (MBoardService)CommonUtil.getSpringBean("mBoardService");
    		DocService docService 			= (DocService)CommonUtil.getSpringBean("docService");
    		MetaService metaService 		= (MetaService)CommonUtil.getSpringBean("metaService");
    		JobService jobService 			= (JobService)CommonUtil.getSpringBean("jobService");
			
			if("c0104_p".equals(c) || "c7101_p".equals(c) 
					|| "c1101_excel_import".equals(c) 
					|| "a0301_excel_import".equals(c)
					|| "a2101_excel_import".equals(c)){
				p = CommonUtil.collectParametersMulti(req);
			}else{
				p = CommonUtil.collectParameters(req);
			}
			
			String flag = CommonUtil.isNull(p.get("flag"));
			
			if(!"99".equals(ss_user_gb)){
				if("c00".equals(c)){
					if(!a.equals("dashboard.data")) {
						if(a.startsWith("dashboard")) throw new Exception(p.toString());
					}
				}
				
				if( "cData".equals(c) ){
					String itemGb = CommonUtil.isNull(p.get("itemGb"));
					if("userMsgChkCnt".equals(itemGb)){
						String user_cd = CommonUtil.isNull(p.get("s_user_cd"));
						
						if(!user_cd.equals(ss_user_cd)) throw new Exception(p.toString());
					}
				}else if("a0401_p".equals(c)){
					throw new Exception(p.toString());
				}else if("a2101_p".equals(c)){
					throw new Exception(p.toString());
				}else if("a2101_bv".equals(c)){
					throw new Exception(p.toString());
				}else if("c0101_p".equals(c) || "c0102_p".equals(c) || "c0103_p".equals(c) || "c0104_p".equals(c) || "c0105_p".equals(c) ){
					String user_gb = CommonUtil.isNull(p.get("user_gb"));
					String user_cd = CommonUtil.isNull(p.get("user_cd"));
					if( !"".equals(user_gb) && !ss_user_gb.equals(user_gb) ){
						throw new Exception(p.toString());
					}
					if( !"".equals(user_cd) && !ss_user_cd.equals(user_cd) ){
						throw new Exception(p.toString());
					}
					
				}else if("c0201".equals(c)){
					if("A".equals(CommonUtil.isNull(p.get("gb")))){
						throw new Exception(p.toString());
					}
				}else if("c0202_p".equals(c)){
					if("02".equals(CommonUtil.isNull(p.get("doc_state")))){
						throw new Exception(p.toString());
					}
				}else if("c0203_approval".equals(c)){
					if("AA".equals(CommonUtil.isNull(p.get("gb")))){
						throw new Exception(p.toString());
					}
				}else if("c1101_p".equals(c)){
					if( "udt".equals(flag) ){
						String job_id = CommonUtil.isNull(p.get("job_id"));
						Map<String, String> pMap = new HashMap<String, String>();
						pMap.put("job_id", job_id);
						pMap.put("s_user_cd", ss_user_cd);
						List<JobBean> beanList = jobService.dGetDefJobList(pMap);
						if( beanList.size()==0) throw new Exception(p.toString());
					}
				}else if("c1201_p".equals(c)){
					if( "udt".equals(flag) ){
						String job_id = CommonUtil.isNull(p.get("job_id"));
						Map<String, String> pMap = new HashMap<String, String>();
						pMap.put("job_id", job_id);
						pMap.put("sw_user_cd", ss_user_cd);
						List<JobBean> beanList = jobService.dGetDefJobList(pMap);
						if( beanList.size()==0) throw new Exception(p.toString());
						
						String udt_all = CommonUtil.isNull(p.get("udt_all"));
						if( "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_UDT_YN")) && "Y".equals(udt_all) ){
							throw new Exception(p.toString());
						}
					}
					
				// c1101_act : 작업 ORDER
				// c1601_act : 그룹 ORDER
				} else if ("c1101_act".equals(c) || "c1601_act".equals(c) ) {
					
					if ( "job_order".equals(flag) || "job_grp_order_sm".equals(flag) || "job_grp_order".equals(flag) ) {
						
						if ( !ss_user_gb.equals("98") && !ss_user_gb.equals("99") ) {
						
							List<String> job_ids = CommonUtil.getParamList(p, "job_id");
							
							Map map = new HashMap();
							
							map.put("approval_order_yn", 	CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.A"));
							map.put("sw_user_cd", 			ss_user_cd);
							
							for ( int i=0;i<job_ids.size();i++ ) {
								
								map.put("job_id", job_ids.get(i));
								
								if ( jobService.dGetDefJobList(map).size() == 0 ) {
									throw new Exception(p.toString());
								}
							}
						}
						
					}else if("c1601_act".equals(c) && flag.startsWith("job_grp_order")){
						String job_work = CommonUtil.isNull(p.get("job_work"));
						CommonBean wBean = CommonUtil.getCustomCodeDetail("JOB_WORK", job_work);
						if( wBean==null ) throw new Exception(p.toString());
						
						if( !CommonUtil.isNull(wBean.getC_user_cd()).equals(ss_user_cd) 
								&& !CommonUtil.isNull(wBean.getC_user_cd_1()).equals(ss_user_cd) 
								&& !CommonUtil.isNull(wBean.getC_user_cd_2()).equals(ss_user_cd) 
								&& !CommonUtil.isNull(wBean.getC_user_cd_3()).equals(ss_user_cd)
								&& !CommonUtil.isNull(wBean.getGroup_cd()).equals(ss_group_cd)
								&& !CommonUtil.isNull(wBean.getGroup_dept_cd()).equals(ss_dept_cd) ){
							throw new Exception(p.toString());
						}
					}
				}else if("c1201_act".equals(c) || "c1301_act".equals(c) ){
					if( "02".equals(CommonUtil.isNull(p.get("doc_state"))) ){
						throw new Exception(p.toString());
					}
					
					if( CommonUtil.toArrayList("job_fok,job_rerun,job_del,job_confirm,job_hold,job_free,job_bypass,job_kill,job_rok".split(",")).contains(flag) ){
						String approval_line_cd = CommonUtil.isNull(p.get("approval_line_cd"));
						
						List<String> order_ymds = CommonUtil.getParamList(p, "order_ymd");
						List<String> job_ids 	= CommonUtil.getParamList(p, "job_id");
						List<String> c_cd 		= CommonUtil.getParamList(p, "c_cd");
						Map map = new HashMap();
						map.put("sw_user_cd", ss_user_cd);
						for(int i=0;i<job_ids.size();i++){
							map.put("s_order_ymd", order_ymds.get(i));
							map.put("job_id", job_ids.get(i));
							map.put("c_cd", c_cd.get(i));
							List<JobBean> beanList = jobService.dGetActJobList(map);
							if( beanList.size()==0) throw new Exception(p.toString());
							
							if( CommonUtil.toArrayList("job_fok,job_rerun,job_del".split(",")).contains(flag) ){
								if( "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ACT_YN")) && "".equals(approval_line_cd) ){
									if( CommonUtil.toArrayList(CommonUtil.getMessage("JOB.APPROVAL_ACT_YN.GB").split(",")).contains(beanList.get(0).getJob_kind()) ){
										throw new Exception(p.toString());
									}
								}
							}
						}
					}else if("c1301_act".equals(c) && (flag.startsWith("grp_")||flag.startsWith("start_")||flag.startsWith("plan_"))  ){
						String job_work = CommonUtil.isNull(p.get("job_work"),p.get("plan"));
						CommonBean wBean = CommonUtil.getCustomCodeDetail("JOB_WORK", job_work);
						if( wBean==null ) throw new Exception(p.toString());
						
						if( !CommonUtil.isNull(wBean.getC_user_cd()).equals(ss_user_cd) 
								&& !CommonUtil.isNull(wBean.getC_user_cd_1()).equals(ss_user_cd) 
								&& !CommonUtil.isNull(wBean.getC_user_cd_2()).equals(ss_user_cd) 
								&& !CommonUtil.isNull(wBean.getC_user_cd_3()).equals(ss_user_cd)
								&& !CommonUtil.isNull(wBean.getGroup_cd()).equals(ss_group_cd)
								&& !CommonUtil.isNull(wBean.getGroup_dept_cd()).equals(ss_dept_cd) ){
							throw new Exception(p.toString());
						}
					}
					
				}else if("c2101_act".equals(c) ){
					String job_work = CommonUtil.isNull(p.get("s_plan"));
					CommonBean wBean = CommonUtil.getCustomCodeDetail("JOB_WORK", job_work);
					if( wBean==null ) throw new Exception(p.toString());
					
					if( !CommonUtil.isNull(wBean.getC_user_cd()).equals(ss_user_cd) 
							&& !CommonUtil.isNull(wBean.getC_user_cd_1()).equals(ss_user_cd) 
							&& !CommonUtil.isNull(wBean.getC_user_cd_2()).equals(ss_user_cd) 
							&& !CommonUtil.isNull(wBean.getC_user_cd_3()).equals(ss_user_cd) 
							&& !CommonUtil.isNull(wBean.getGroup_cd()).equals(ss_group_cd) 
							&& !CommonUtil.isNull(wBean.getGroup_dept_cd()).equals(ss_dept_cd) ){
						throw new Exception(p.toString());
					}
					
				}else if("c7101_p".equals(c)){
					String user_gb = CommonUtil.isNull(p.get("user_gb"));
					String user_cd = CommonUtil.isNull(p.get("user_cd"));
					String b_code_cd = CommonUtil.isNull(p.get("b_code_cd"));
					String b_cd = CommonUtil.isNull(p.get("b_cd"));
					
					Map map = new HashMap();
					map.put("s_b_code_cd", b_code_cd);
					List<MBoardBean> bCodeList = mBoardService.dGetMBoardCodeBList(map);
					if(bCodeList.size()!=1) throw new Exception(p.toString());
					if("Y".equals(bCodeList.get(0).getAdmin_yn())) throw new Exception(p.toString());
					
					if("udt".equals(flag)||"del".equals(flag)){
						map.put("s_b_cd", b_cd);
						List<MBoardBean> bList = mBoardService.dGetMBoardList(map);
						if(bList.size()!=1) throw new Exception(p.toString());
						if(ss_user_cd.equals(bList.get(0).getUser_cd())) throw new Exception(p.toString());
					}
				}else if("popJobFileout".equals(c)){
					String order_ymd = CommonUtil.isNull(p.get("s_order_ymd"));
					String job_id = CommonUtil.isNull(p.get("s_job_id"));
					String c_cd = CommonUtil.isNull(p.get("c_cd"));
					if(!"".equals(order_ymd)){
						Map<String, String> pMap = new HashMap<String, String>();
						pMap.put("s_order_ymd", order_ymd);
						pMap.put("job_id", job_id);
						pMap.put("c_cd", c_cd);
						pMap.put("sw_user_cd", ss_user_cd);
						List<JobBean> beanList = jobService.dGetActJobList(pMap);
						if( beanList.size()==0) throw new Exception(p.toString());
					}else{
						Map<String, String> pMap = new HashMap<String, String>();
						pMap.put("job_id", job_id);
						pMap.put("sw_user_cd", ss_user_cd);
						List<JobBean> beanList = jobService.dGetDefJobList(pMap);
						if( beanList.size()==0) throw new Exception(p.toString());
					}
					
				}else if("popDefShCompare".equals(c)){
					String job_id = CommonUtil.isNull(p.get("job_id"));
					Map<String, String> pMap = new HashMap<String, String>();
					pMap.put("job_id", job_id);
					pMap.put("sw_user_cd", ss_user_cd);
					List<JobBean> beanList = jobService.dGetDefJobList(pMap);
					if( beanList.size()==0) throw new Exception(p.toString());
				}
			}
			
			if( "c0105_p".equals(c) ){
				if("udt_proxy_approval".equals(flag)){
					String proxy_approval_user_cd = CommonUtil.isNull(p.get("proxy_approval_user_cd"));
					if(!"Y".equals(CommonUtil.getUserDetail(proxy_approval_user_cd).getApproval_auth_yn()) ){
						throw new Exception(p.toString());
					}
				}
			}else if("c0201_user".equals(c)){
				String approval_user_cds[] = CommonUtil.isNull(p.get("approval_user_cd")).split(",");
				for(int i=0;i<approval_user_cds.length;i++){
					String approval_user_cd = CommonUtil.isNull(approval_user_cds[i]);
					if(!"".equals(approval_user_cd)){
						if(!"Y".equals(CommonUtil.getUserDetail(approval_user_cd).getApproval_auth_yn()) ){
							throw new Exception(p.toString());
						}
					}
				}
			}else if("popActJobSysout_input".equals(c)){
				String s_input = CommonUtil.isNull(p.get("s_input"));
				
				Map<String, String> pMap = new HashMap<String, String>();
				pMap.put("s_order_ymd", CommonUtil.isNull(p.get("s_order_ymd")));
				pMap.put("job_id", CommonUtil.isNull(p.get("s_job_id")));
				pMap.put("c_cd", CommonUtil.isNull(p.get("c_cd")));
				JobBean bean = ((com.ghayoun.works.service.JobService)CommonUtil.getSpringBean("jobService")).dGetActJobList(pMap).get(0);
				
				String str_input = CommonUtil.isNull(bean.getStr_input());
				if(str_input.startsWith("@")) str_input = str_input.substring(1);
				List<String> inputList = new ArrayList<String>();
				String[] str_inputs = str_input.split("(?<!\\\\),");
				for(int i=0;i<str_inputs.length;i++){
					str_input = CommonUtil.isNull(str_inputs[i]);
					if(!"".equals(str_input)) inputList.add(str_input.replaceAll("\\\\,",","));
				}
				if(!inputList.contains(s_input)) throw new Exception(p.toString());
			}
			
		}catch(Exception e) {
			logger.error("isPageAuth[User:"+ss_user_cd+"] :"+e.getMessage());
			bChk = false;
		}
		
		return bChk;
	}
	
}
