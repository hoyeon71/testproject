package com.ghayoun.works.service;

import java.io.*;
import java.util.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import org.springframework.web.multipart.*;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.works.domain.*;
import com.ghayoun.common.util.*;
import com.ghayoun.works.repository.*;

public class MetaServiceImpl implements MetaService {
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private WorksDao worksDao;
	public void setWorksDao(WorksDao worksDao) {
		this.worksDao = worksDao;
	}
	private WorksPrcDao worksPrcDao;
	public void setWorksPrcDao(WorksPrcDao worksPrcDao) {
		this.worksPrcDao = worksPrcDao;
	}
    
	public MetaDbBean dGetMetaDbDetail(Map map){
		return worksDao.dGetMetaDbDetail(map);
	}
	public List<MetaDbBean> dGetMetaDbList(Map map){
		return worksDao.dGetMetaDbList(map);
	}
	
	//procedure
	public synchronized Map dPrcMetaDb(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		try{
			HttpServletRequest req = (HttpServletRequest)map.get("REQUEST");
			
			map.put("db_url",CommonUtil.toCrypEnc(CommonUtil.isNull(map.get("db_url"))) );
			map.put("db_port",CommonUtil.toCrypEnc(CommonUtil.isNull(map.get("db_port"))) );
			map.put("db_user_id",CommonUtil.toCrypEnc(CommonUtil.isNull(map.get("db_user_id"))) );
			map.put("db_user_pw",CommonUtil.toCrypEnc(CommonUtil.toRsaDec(req,CommonUtil.isNull(map.get("db_user_pw")))) );
			
			rMap = worksPrcDao.dPrcMetaDb(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
		
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
}
