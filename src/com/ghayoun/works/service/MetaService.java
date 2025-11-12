package com.ghayoun.works.service;

import java.io.*;
import java.util.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import com.ghayoun.common.util.CommonUtil;
import com.ghayoun.works.domain.*;

public interface MetaService extends Serializable{
	
	public MetaDbBean dGetMetaDbDetail(Map map);
	public List<MetaDbBean> dGetMetaDbList(Map map);
	
	//procedure
	public Map dPrcMetaDb(Map map) throws Exception;
	
}
	
	
