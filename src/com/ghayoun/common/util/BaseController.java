package com.ghayoun.common.util;

import java.io.*;
import java.util.*;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import org.apache.commons.beanutils.PropertyUtils;
import org.apache.commons.lang.StringUtils;
import org.springframework.validation.BindException;
import org.springframework.validation.ValidationUtils;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springframework.web.multipart.commons.CommonsMultipartFile;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.beans.factory.config.PropertyPlaceholderConfigurer;
import org.springframework.beans.factory.config.PropertyResourceConfigurer;

import org.springframework.web.servlet.mvc.multiaction.*;

@SuppressWarnings("unchecked")
public class BaseController extends MultiActionController {
	protected final Logger logger = LoggerFactory.getLogger(getClass());

	protected PropertyPlaceholderConfigurer props  = null;
	protected PropertyResourceConfigurer propss = null;

	public BaseController() {
		super();
	}

}
