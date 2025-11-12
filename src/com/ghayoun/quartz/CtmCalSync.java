package com.ghayoun.quartz;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;

import javax.servlet.http.HttpServletRequest;

import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.quartz.JobExecutionContext;
import org.quartz.JobExecutionException;
import org.quartz.StatefulJob;
import org.springframework.scheduling.quartz.QuartzJobBean;
import org.springframework.web.context.ContextLoader;
import org.springframework.web.context.WebApplicationContext;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import com.ghayoun.common.util.CommonUtil;
import com.ghayoun.common.util.DbUtil;
import com.ghayoun.ctm.CtmEmDb;
import com.ghayoun.works.component.FileTransComp;
import com.ghayoun.works.domain.CommonBean;
import com.ghayoun.works.service.AdminService;
import com.ghayoun.works.service.AttachService;
import com.ghayoun.works.service.JobService;
import com.ghayoun.StringUtil;
import com.ghayoun.common.util.*;


public class CtmCalSync extends QuartzJobBean implements StatefulJob{

	protected final Log logger = LogFactory.getLog(getClass());
	private static final Lock QLOCK = new ReentrantLock();
	
	private static String new_day_h = "";
	
	private AdminService adminService;
	public void setAdminService(AdminService adminService) {
		this.adminService = adminService;
	}
			
	@Override
	protected void executeInternal(JobExecutionContext arg0) throws JobExecutionException {
		
		try {
			new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
			
			int new_day_minus_one = Integer.parseInt(new_day_h) -1;
			String CyncTime = Integer.toString(new_day_minus_one);
			if(CyncTime.length() == 1) CyncTime = "0" + CyncTime;  
			
			//뉴데이 한시간 전에 캘린더 동기화 수행.
			if(CyncTime.equals(CommonUtil.getCurTime("HH"))){
				cyncCalendar();
			}
//			cyncCalendar();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	
	//ctm 캘린더와 ezra 캘린더 동기화
	@SuppressWarnings("unchecked")
	public void cyncCalendar() {
		
		logger.debug("#cyncCalendar Start");
		
		String s_data_center = "ctmcore";
		String ctm_cal_cd = "";
		String ezra_cal_cd = "";
		String calendar_syncYN = "";
		
		java.text.SimpleDateFormat formatter = new java.text.SimpleDateFormat("yyyyMMdd"); 
		String today     = formatter.format(new java.util.Date()); 
		String cur_year  = today.substring(0,4);
		int next_year  = Integer.parseInt(cur_year) + 1;
		
		String[] years = {CommonUtil.isNull(cur_year), CommonUtil.isNull(next_year)};
		
		//Control-M 계정계 calendar 조회.
		List<String> ctmCalList = CtmEmDb.getInstance().getCalList(s_data_center);
		
		//Ezra 캘린더 조회.
		List<CommonBean> EzraCalList = CommonUtil.getCustomCodeList("CAL_CD");
		
		AdminService adminService	= (AdminService)CommonUtil.getSpringBean("adminService");
		
		//계정계에 등록된 캘린더 갯수만큼 반복
		for(int i=0; i<ctmCalList.size(); i++) {
			
			ctm_cal_cd = ctmCalList.get(i);
			
			//Ezra에 등록된 갯수만큼 반복
			for(int j=0;EzraCalList!=null&&j<EzraCalList.size();j++){
				
				CommonBean bean = EzraCalList.get(j);
				ezra_cal_cd =  CommonUtil.isNull(bean.getC_cd()); 
				calendar_syncYN = CommonUtil.isNull(bean.getC_etc_2()); 
				
				//양쪽 모두 동일한 cal_cd가 존재하면 CTM기준으로 동기화. && CTM동기화 'Y'
				if(ctm_cal_cd.equals(ezra_cal_cd) && calendar_syncYN.equals("Y")) {
					
					//현재년도 + 내년 반복
					for(int k=0; k<years.length; k++) {
						Map<String,Object> paramMap = new HashMap<String,Object>();
						
						paramMap.put("s_data_center", s_data_center);
						paramMap.put("s_cal_cd", ctm_cal_cd);
						paramMap.put("s_year", years[k]);
						
						//CTM에 등록된 캘린더날짜 조회.
						List<String> lYmd = CtmEmDb.getInstance().getCalDateList(paramMap);
						
						if(lYmd.size() > 0) {
							String cal_ymds = lYmd.toString().substring(1, lYmd.toString().length()-1);
							
							paramMap.put("flag", "i");
							paramMap.put("cal_y", years[k]);
							paramMap.put("cal_cd", ctm_cal_cd);
							paramMap.put("ss_user_cd", "00");
							paramMap.put("ss_user_gb", "99");
							paramMap.put("ss_user_ip", "192.168.10.222");
							paramMap.put("cal_ymds", cal_ymds);
							
							Map<String, Object> rMap 	= new HashMap<String, Object>();
							
							try {
								rMap = adminService.dPrcCalDate(paramMap);
							} catch (Exception e) {
								// TODO Auto-generated catch block
								e.printStackTrace();
							}
						}
					}
				}
			}
		}
		
		List<String> EzracalStrList = new ArrayList<String>();
		
		for(int i=0;EzraCalList!=null&&i<EzraCalList.size();i++){
			CommonBean bean = EzraCalList.get(i);
			EzracalStrList.add(CommonUtil.isNull(bean.getC_cd()));
		}
		
		//신규캘린더는 추가생성 
		//Control-M에 등록된 갯수만큼 반복
//		for(int i=0;ctmCalList!=null&&i<ctmCalList.size();i++){
//			
//			String new_ctm_cal_cd = ctmCalList.get(i);
//			
//			if(EzracalStrList.contains(new_ctm_cal_cd) == false && !new_ctm_cal_cd.equals("ETC")) {
//				
//				Map<String, Object> rMap_2 	= new HashMap<String, Object>();
//				Map<String,Object> paramMap_2 = new HashMap<String,Object>();
//				
//				paramMap_2.put("flag", "ins");
//				paramMap_2.put("c_cd", new_ctm_cal_cd);
//				paramMap_2.put("c_nm", new_ctm_cal_cd);
//				paramMap_2.put("c_gb", "CAL_CD");
//				paramMap_2.put("sort", "1");
//				paramMap_2.put("c_etc_1", "N");
//				paramMap_2.put("ss_user_cd", "00");
//				paramMap_2.put("ss_user_gb", "99");
//				paramMap_2.put("ss_user_ip", "192.168.10.222");
//				
//				try {
//					//캘린더코드설정 -> 신규캘린더 추가.
//					rMap_2 = adminService.dPrcCustomCode(paramMap_2);
//				} catch (Exception e) {
//					// TODO Auto-generated catch block
//					e.printStackTrace();
//				}
//				
//				for(int k=0; k<years.length; k++) {
//					
//					Map<String, Object> rMap_3 	= new HashMap<String, Object>();
//					Map<String,Object> paramMap_3 = new HashMap<String,Object>();
//					
//					paramMap_3.put("s_data_center", s_data_center);
//					paramMap_3.put("s_cal_cd", new_ctm_cal_cd);
//					paramMap_3.put("s_year", years[k]);
//					
//					List<String> lYmd = CtmEmDb.getInstance().getCalDateList(paramMap_3);
//					
//					if(lYmd.size() > 0) {
//						String cal_ymds = lYmd.toString().substring(1, lYmd.toString().length()-1);
//						
//						paramMap_3.put("flag", "i");
//						paramMap_3.put("cal_y", years[k]);
//						paramMap_3.put("cal_cd", new_ctm_cal_cd);
//						paramMap_3.put("ss_user_cd", "00");
//						paramMap_3.put("ss_user_gb", "99");
//						paramMap_3.put("ss_user_ip", "192.168.10.222");
//						paramMap_3.put("cal_ymds", cal_ymds);
//						
//						//캘린더 날짜 추가.
//						try {
//							rMap_3 = adminService.dPrcCalDate(paramMap_3);
//							System.out.println("rMap_3 : " + rMap_3);
//						} catch (Exception e) {
//							// TODO Auto-generated catch block
//							e.printStackTrace();
//						}
//					}
//				}
//			}
//		}
		
		logger.debug("#cyncCalendar End");
	}
	
	public Map<String, Object> ctmCalSync(Map<String, Object> paramMap){
		String s_data_center	= CommonUtil.isNull(paramMap.get("s_data_center"));
		String s_cal_cd			= CommonUtil.isNull(paramMap.get("s_cal_cd"));
		String s_year 			= CommonUtil.isNull(paramMap.get("s_year"));
		
		Map<String,Object> paraMap = new HashMap<String,Object>();
		
		paraMap.put("s_data_center", s_data_center);
		paraMap.put("s_cal_cd", s_cal_cd);
		paraMap.put("s_year", s_year);
		
		System.out.println("paramMap :::::::: " + paraMap);
		
		//CTM에 등록된 캘린더날짜 조회.
		List<String> lYmd = CtmEmDb.getInstance().getCalDateList(paraMap);
		Map<String, Object> rMap 	= new HashMap<String, Object>();
		
		if(lYmd.size() > 0) {
			String cal_ymds = lYmd.toString().substring(1, lYmd.toString().length()-1);
			
			paraMap.put("flag", "i");
			paraMap.put("cal_y", s_year);
			paraMap.put("cal_cd", s_cal_cd);
			paraMap.put("ss_user_cd", "00");
			paraMap.put("ss_user_gb", "99");
			paraMap.put("ss_user_ip", "192.168.10.222");
			paraMap.put("cal_ymds", cal_ymds);
			
			try {
				AdminService adminService	= (AdminService)CommonUtil.getSpringBean("adminService");
				rMap = adminService.dPrcCalDate(paraMap);
			} catch (Exception e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		}
		System.out.println("rMap :::::::: " + rMap);
		return rMap;
	}
	
	public Map<String, Object> ctmCalInsert(Map<String, Object> paramMap){
		String s_data_center	= CommonUtil.isNull(paramMap.get("s_data_center"));
		String s_cal_cd			= CommonUtil.isNull(paramMap.get("s_cal_cd"));
		String s_year 			= CommonUtil.isNull(paramMap.get("s_year"));
		
		Map<String, Object> rMap_2 	= new HashMap<String, Object>();
		Map<String,Object> paramMap_2 = new HashMap<String,Object>();
		AdminService adminService	= (AdminService)CommonUtil.getSpringBean("adminService");
		
		paramMap_2.put("flag", "ins");
		paramMap_2.put("c_cd", s_cal_cd);
		paramMap_2.put("c_nm", s_cal_cd);
		paramMap_2.put("c_gb", "CAL_CD");
		paramMap_2.put("sort", "1");
		paramMap_2.put("c_etc_1", "N");
		paramMap_2.put("ss_user_cd", "00");
		paramMap_2.put("ss_user_gb", "99");
		paramMap_2.put("ss_user_ip", "192.168.10.222");
		
		try {
			//캘린더코드설정 -> 신규캘린더 추가.
			rMap_2 = adminService.dPrcCustomCode(paramMap_2);
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
			
		Map<String, Object> rMap_3 	= new HashMap<String, Object>();
		Map<String,Object> paramMap_3 = new HashMap<String,Object>();
		
		paramMap_3.put("s_data_center", s_data_center);
		paramMap_3.put("s_cal_cd", s_cal_cd);
		paramMap_3.put("s_year", s_year);
		
		List<String> lYmd = CtmEmDb.getInstance().getCalDateList(paramMap_3);
		
		if(lYmd.size() > 0) {
			String cal_ymds = lYmd.toString().substring(1, lYmd.toString().length()-1);
			
			paramMap_3.put("flag", "i");
			paramMap_3.put("cal_y", s_year);
			paramMap_3.put("cal_cd", s_cal_cd);
			paramMap_3.put("ss_user_cd", "00");
			paramMap_3.put("ss_user_gb", "99");
			paramMap_3.put("ss_user_ip", "192.168.10.222");
			paramMap_3.put("cal_ymds", cal_ymds);
			
			//캘린더 날짜 추가.
			try {
				rMap_3 = adminService.dPrcCalDate(paramMap_3);
				System.out.println("rMap_3 : " + rMap_3);
			} catch (Exception e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		}
		System.out.println("rMap :::::::: " + rMap_3);
		return rMap_3;
	}
}
	
	