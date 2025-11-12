package com.ghayoun.ctm;

import java.sql.*;
import java.io.*;
import java.util.*;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;
import java.text.*;

import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.common.util.*;
import com.ghayoun.works.domain.*;
import com.ghayoun.works.service.*;

public class CtmInfo {
	private static final CtmInfo ctmInfo = new CtmInfo();
	
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private CtmInfo(){
		
	}
	
	public static CtmInfo getInstance(){
		return ctmInfo;
	}

}
