비정기<%@page import="com.google.gson.JsonObject"%>
<%@page import="com.google.gson.JsonArray"%>
<%@page import="com.google.gson.JsonParser"%>
<%@page import="com.google.gson.Gson"%>
<%@page import="org.apache.velocity.runtime.directive.Foreach"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,java.util.*,java.io.*,java.text.*,java.net.*" %>
<%@ page import="javax.servlet.http.HttpServletRequest" %>
<%@ page import="javax.servlet.http.HttpServletResponse" %>
<%@ page import="javax.servlet.jsp.*" %>

<%@ page import="com.ghayoun.common.util.*" %>
<%@ page import="com.ghayoun.works.domain.*" %>
<%@ page import="com.ghayoun.works.service.*" %>

<%@ page import="com.ghayoun.ctm.bean.*" %>
<%@ page import="com.ghayoun.ctm.*" %>
<%@ page import="com.ghayoun.works.component.FileTransComp" %>

<%@ page import="org.apache.poi.xssf.usermodel.*" %>
<%@ page import="org.apache.poi.ss.usermodel.*" %>

<%
  response.setHeader("Cache-Control","no-store"); //HTTP 1.1
  response.setHeader("Pragma","no-cache"); //HTTP 1.0
  response.setDateHeader ("Expires", 0);
%>
<%!
	private static String USER_AGENT = "";
%>
<%
	USER_AGENT = request.getHeader("User-Agent");
	String user_agent =request.getHeader("User-Agent");	

	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String c = CommonUtil.isNull(paramMap.get("c"));
	
	OutputStream os = null;
	int iTmp = 0;
	try{
		response.reset() ;
		response.setHeader("Content-Description", "JSP Generated Data");
		response.setHeader("Content-Type", "application/octet-stream; charset=UTF-8");
		
		Workbook wb = new XSSFWorkbook();
		
		Sheet sh = null;
		if(!"c1803_excel_r".equals(c)){
			sh = wb.createSheet();sh.setForceFormulaRecalculation(false);
		}
		
		DataFormat df = wb.createDataFormat();
		CellStyle cs = wb.createCellStyle();
	    cs.setWrapText(true);
	    cs.setVerticalAlignment(VerticalAlignment.TOP);
	    //cs.setDataFormat(df.getFormat("@"));
	    
	    CellStyle csTitle = wb.createCellStyle();
	    csTitle.setWrapText(true);
	    csTitle.setVerticalAlignment(VerticalAlignment.TOP);
	    csTitle.setAlignment(HorizontalAlignment.CENTER);
		
	    if("c1101_excel_sample".equals(c)){
	    	c1101_excel_sample(request, response, paramMap, sh, cs, csTitle);
		}else if("c1101_excel".equals(c)){
			c1101_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1101_ctm_excel".equals(c)){
			c1101_ctm_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1101_ctm_excel_in".equals(c)){
			c1101_ctm_excel_in(request, response, paramMap, sh, cs, csTitle);
		}else if("c1201_excel".equals(c)){
			c1201_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1201_ctm_excel".equals(c)){
			c1201_ctm_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1505_excel".equals(c)){
			c1505_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1505_ctm_excel".equals(c)){
			c1505_ctm_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1505_em_excel".equals(c)){
			c1505_em_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1506_excel".equals(c)){
			c1506_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1506_ctm_excel".equals(c)){
			c1506_ctm_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1508_excel".equals(c)){
			c1508_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1509_excel".equals(c)){
			c1509_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1509_ctm_excel".equals(c)){
			c1509_ctm_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1511_excel".equals(c)){
			c1511_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1512_excel".equals(c)){
			c1512_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1512_D_excel".equals(c)){
			c1512_D_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1513_excel".equals(c)){
			c1513_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1514_excel".equals(c)){
			c1514_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1514_D_excel".equals(c)){
			c1514_D_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1516_excel".equals(c)){
			c1516_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1702_excel".equals(c)){
			c1702_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1802_excel".equals(c)){
			c1802_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1803_excel".equals(c)){
			c1803_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c1803_excel_r".equals(c)){
			c1803_excel_r(request, response, paramMap, wb, cs, csTitle);
		}else if("c1804_excel".equals(c)){
			c1804_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("a0301_excel_sample".equals(c)){
			a0301_excel_sample(request, response, paramMap, sh, cs, csTitle);
		}else if("a0301_excel".equals(c)){
			a0301_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("a1201_excel".equals(c)){
			a1201_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("a2101_excel_sample".equals(c)){
			a2101_excel_sample(request, response, paramMap, sh, cs, csTitle);
		}else if("a2101_excel".equals(c)){
			a2101_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("c0203_excel".equals(c)){
			c0203_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("a0105_excel".equals(c)){
			a0105_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("a0106_excel".equals(c)){
			a0106_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("a0107_excel".equals(c)){
			a0107_excel(request, response, paramMap, sh, cs, csTitle);
		}
		//보고서 엑셀
		else if("a1301_excel".equals(c)){
			a1301_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("a1302_excel".equals(c)){
			a1302_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("a1303_excel".equals(c)){
			a1303_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("a1304_excel".equals(c)){
			a1304_excel(request, response, paramMap, sh, cs, csTitle);
		}else if("a1401_excel".equals(c)){
			a1401_excel(request, response, paramMap, sh, cs, csTitle);
		}
		// 관리자 > 보고서 > 전체 결재 현황
		else if("a1307_excel".equals(c)){
			a1307_excel(request, response, paramMap, sh, cs, csTitle);
		}
		
		os = response.getOutputStream();
		wb.write(os);
		os.flush();
		
		out.clear();
		out = pageContext.pushBody();
		
	}catch(Exception e){
		System.out.println("excelDown Error : "+e);
	}finally{
		if(os!=null) os.close();
	}
	 
%>

<%!private void c1101_excel_sample(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
									,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{

	String job_kind = CommonUtil.isNull(paramMap.get("job_kind"));
	String svr_grp = CommonUtil.isNull(paramMap.get("svr_grp"));
	
	Drawing patr = sh.createDrawingPatriarch();
	
	List<CommonBean> calList = CommonUtil.getCustomCodeList("CAL_CD");
	List<CommonBean> cmdNodeList = CommonUtil.getCustomCodeAndList("CMD_NODE"
										,new String[]{"s_use_yn","s_c_etc_5"}
										,new String[]{"Y",svr_grp}
									);
	List<CommonBean> wList = CommonUtil.getCustomCodeAndList("JOB_WORK"
										,new String[]{"s_use_yn","s_c_etc_4","s_c_etc_5"}
										,new String[]{"Y",job_kind,svr_grp}
									);
	
	if("DR".equals(job_kind)){
		for(int i=0;i<cmdNodeList.size();i++){
			if(!CommonUtil.isNull(cmdNodeList.get(i).getC_etc_5()).startsWith("DR-")){
				cmdNodeList.remove(i);
				i--;
			}
		}
	}
	
	if("CHK_C".equals(job_kind)){
		for(int i=0;i<cmdNodeList.size();i++){
			if("".equals(CommonUtil.isNull(cmdNodeList.get(i).getC_etc_8()))){
				cmdNodeList.remove(i);
				i--;
			}
		}
	}
	
	String[] aJobGb = CommonUtil.getMessage("JOB.GB.E."+job_kind).split(",");
	String sTmp = "";
	
	String file_name = "ExcelInportSampleDefJob_"+CommonUtil.getMessage("JOB.KIND."+job_kind)+"_"+svr_grp+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome") ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = 0;
	
	sTmp = "";
	for(int i=0;i<wList.size();i++){
		CommonBean bean = wList.get(i);
		if(!"".equals(sTmp)) sTmp += "\n";
		sTmp += "["+bean.getC_cd()+"] "+bean.getC_nm();
	}
	title.createCell(iTmp).setCellValue("업무그룹\n(코드만 입력)");
	title.getCell(iTmp).setCellComment(patr.createCellComment(new XSSFClientAnchor(0, 0, 0, 0, (short)(iTmp+1), 3, (short)(iTmp+4), 3+wList.size()+2 )));
	title.getCell(iTmp).getCellComment().setString(new XSSFRichTextString(sTmp));
	
	title.createCell(++iTmp).setCellValue("작업그룹");
	
	title.createCell(++iTmp).setCellValue("작업ID\n(영문대문자)");
	title.createCell(++iTmp).setCellValue("작업명");
	title.createCell(++iTmp).setCellValue("등급\n("+CommonUtil.getMessage("JOB.CLASS")+")");
	title.createCell(++iTmp).setCellValue("Confirm\n(Y,N)");
	
	sTmp = "";
	for(int i=0;i<aJobGb.length;i++){
		if(!"".equals(sTmp)) sTmp += ",";
		sTmp += ""+aJobGb[i]+"";
	}
	title.createCell(++iTmp).setCellValue("작업구분\n("+sTmp+")");
	
	sTmp = "";
	for(int i=0;i<cmdNodeList.size();i++){
		CommonBean bean = cmdNodeList.get(i);
		if(!"".equals(sTmp)) sTmp += "\n";
		sTmp += ""+bean.getC_cd()+"";
	}
	title.createCell(++iTmp).setCellValue("작업서버");
	title.getCell(iTmp).setCellComment(patr.createCellComment(new XSSFClientAnchor(0, 0, 0, 0, (short)(iTmp+1), 3, (short)(iTmp+4), 3+cmdNodeList.size()+2 )));
	title.getCell(iTmp).getCellComment().setString(new XSSFRichTextString(sTmp));
	
	title.createCell(++iTmp).setCellValue("실행계정");
	title.createCell(++iTmp).setCellValue("실행경로");
	title.createCell(++iTmp).setCellValue("실행명령어");
	title.createCell(++iTmp).setCellValue("실행인수");
	title.createCell(++iTmp).setCellValue("Input String");
	title.createCell(++iTmp).setCellValue("Success String");
	title.createCell(++iTmp).setCellValue("Error String");
	title.createCell(++iTmp).setCellValue("Cyclic\nN 또는 Y|S,E(시작기준)|1(분)|1(횟수)|S,E(종료-생략시 횟수)");
	title.createCell(++iTmp).setCellValue("작업상세");
	title.createCell(++iTmp).setCellValue("오류상세");
	title.createCell(++iTmp).setCellValue("선행작업\n(TEST001,TEST002|O|S)- 옵션생략시 And,Success\nA,O(And,Or)|S,E,A,C(Success,Error,All,CTM)");
	
	sTmp = "";
	for(int i=0;i<calList.size();i++){
		CommonBean bean = calList.get(i);
		if(!"".equals(sTmp)) sTmp += "\n";
		sTmp += "[ "+bean.getC_cd()+" ] "+bean.getC_nm();
	}
	title.createCell(++iTmp).setCellValue("스케줄");
	title.getCell(iTmp).setCellComment(patr.createCellComment(new XSSFClientAnchor(0, 0, 0, 0, (short)(iTmp+1), 3, (short)(iTmp+4), 3+calList.size()+2 )));
	title.getCell(iTmp).getCellComment().setString(new XSSFRichTextString(sTmp));
	
	title.createCell(++iTmp).setCellValue("특정일\n(8자리:20100101)");
	title.createCell(++iTmp).setCellValue("시작시간\n(시:01)");
	title.createCell(++iTmp).setCellValue("시작시간\n(분:05)");
	title.createCell(++iTmp).setCellValue("시작제한시간\n(시:01)");
	title.createCell(++iTmp).setCellValue("시작제한시간\n(분:10)");
	title.createCell(++iTmp).setCellValue("시작한계시간\n(시:01)");
	title.createCell(++iTmp).setCellValue("시작한계시간\n(분:10)");
	title.createCell(++iTmp).setCellValue("종료한계시간\n(시:02)");
	title.createCell(++iTmp).setCellValue("종료한계시간\n(분:05)");
	title.createCell(++iTmp).setCellValue("수행한계시간\n(시:00)");
	title.createCell(++iTmp).setCellValue("수행한계시간\n(분:05)");
	title.createCell(++iTmp).setCellValue("수행한계시간\n(초:00)");
	
	title.createCell(++iTmp).setCellValue("MAX WAIT");
	title.createCell(++iTmp).setCellValue("작업성공시\nSMS수신여부(Y or N)");
	title.createCell(++iTmp).setCellValue("그룹"); 
	if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(job_kind) ){
		title.createCell(++iTmp).setCellValue("CTMCond");
	}
	
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	
	Row row = sh.createRow(1);
	iTmp = 0;
	row.createCell(iTmp).setCellValue((wList.size()>0)?wList.get(0).getC_cd():"");
	row.createCell(++iTmp).setCellValue("TESTGRP"); 
	row.createCell(++iTmp).setCellValue("TEST003");
	row.createCell(++iTmp).setCellValue("테스트 003");
	row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("JOB.CLASS").split(",")[0]);
	row.createCell(++iTmp).setCellValue("N");
	row.createCell(++iTmp).setCellValue(aJobGb[0]);
	
	row.createCell(++iTmp).setCellValue((cmdNodeList.size()>0)?cmdNodeList.get(0).getC_cd():"");
	row.createCell(++iTmp).setCellValue("test");
	row.createCell(++iTmp).setCellValue("");
	row.createCell(++iTmp).setCellValue("ls");
	row.createCell(++iTmp).setCellValue("");
	
	row.createCell(++iTmp).setCellValue("");
	row.createCell(++iTmp).setCellValue("");
	row.createCell(++iTmp).setCellValue("");
	row.createCell(++iTmp).setCellValue("N");
	
	row.createCell(++iTmp).setCellValue("");
	row.createCell(++iTmp).setCellValue("");
	row.createCell(++iTmp).setCellValue("TEST001,TEST002|O|S");
	
	row.createCell(++iTmp).setCellValue("ETC");
	
	row.createCell(++iTmp).setCellValue("");
	row.createCell(++iTmp).setCellValue("");
	row.createCell(++iTmp).setCellValue("");
	row.createCell(++iTmp).setCellValue("");
	row.createCell(++iTmp).setCellValue("");
	row.createCell(++iTmp).setCellValue("");
	row.createCell(++iTmp).setCellValue("");
	row.createCell(++iTmp).setCellValue("");
	row.createCell(++iTmp).setCellValue("");
	row.createCell(++iTmp).setCellValue("");
	row.createCell(++iTmp).setCellValue("");
	row.createCell(++iTmp).setCellValue("");
	
	row.createCell(++iTmp).setCellValue("");
	row.createCell(++iTmp).setCellValue("N");
	if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(job_kind) ){
		row.createCell(++iTmp).setCellValue("");
	}
	row.createCell(++iTmp).setCellValue("그룹1");
	
	for(int j=0;j<=iTmp;j++){
		row.getCell(j).setCellStyle(cs);
	}
	
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1101_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	String job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	
	Drawing patr = sh.createDrawingPatriarch();
	
	List<CommonBean> calList = CommonUtil.getCustomCodeList("CAL_CD");
	List<CommonBean> cmdNodeList = CommonUtil.getCustomCodeAndList("CMD_NODE"
										,new String[]{"s_use_yn","s_c_etc_5"}
										,new String[]{"Y",svr_grp}
									);
	List<CommonBean> wList = CommonUtil.getCustomCodeAndList("JOB_WORK"
										,new String[]{"s_use_yn","s_c_etc_4","s_c_etc_5"}
										,new String[]{"Y",job_kind,svr_grp}
									);
	
	if("DR".equals(job_kind)){
		for(int i=0;i<cmdNodeList.size();i++){
			if(!CommonUtil.isNull(cmdNodeList.get(i).getC_etc_5()).startsWith("DR-")){
				cmdNodeList.remove(i);
				i--;
			}
		}
	}
	
	if("CHK_C".equals(job_kind)){
		for(int i=0;i<cmdNodeList.size();i++){
			if("".equals(CommonUtil.isNull(cmdNodeList.get(i).getC_etc_8()))){
				cmdNodeList.remove(i);
				i--;
			}
		}
	}
	
	String[] aJobGb = CommonUtil.getMessage("JOB.GB.E."+job_kind).split(",");
	String sTmp = "";
	
	String file_name = "ExcelExportDefJob_"+CommonUtil.getMessage("JOB.KIND."+job_kind)+"_"+svr_grp+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = 0;
	
	sTmp = "";
	for(int i=0;i<wList.size();i++){
		CommonBean bean = wList.get(i);
		if(!"".equals(sTmp)) sTmp += "\n";
		sTmp += "["+bean.getC_cd()+"] "+bean.getC_nm();
	}
	title.createCell(iTmp).setCellValue("업무그룹\n(코드만 입력)");
	title.getCell(iTmp).setCellComment(patr.createCellComment(new XSSFClientAnchor(0, 0, 0, 0, (short)(iTmp+1), 3, (short)(iTmp+4), 3+wList.size()+2 )));
	title.getCell(iTmp).getCellComment().setString(new XSSFRichTextString(sTmp));
	
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("작업ID");
	title.createCell(++iTmp).setCellValue("작업명");
	title.createCell(++iTmp).setCellValue("등급\n("+CommonUtil.getMessage("JOB.CLASS")+")");
	title.createCell(++iTmp).setCellValue("Confirm\n(Y,N)");
	
	sTmp = "";
	for(int i=0;i<aJobGb.length;i++){
		if(!"".equals(sTmp)) sTmp += ",";
		sTmp += ""+aJobGb[i]+"";
	}
	title.createCell(++iTmp).setCellValue("작업구분\n("+sTmp+")");
	
	sTmp = "";
	for(int i=0;i<cmdNodeList.size();i++){
		CommonBean bean = cmdNodeList.get(i);
		if(!"".equals(sTmp)) sTmp += "\n";
		sTmp += ""+bean.getC_cd()+"";
	}
	title.createCell(++iTmp).setCellValue("작업서버");
	title.getCell(iTmp).setCellComment(patr.createCellComment(new XSSFClientAnchor(0, 0, 0, 0, (short)(iTmp+1), 3, (short)(iTmp+4), 3+cmdNodeList.size()+2 )));
	title.getCell(iTmp).getCellComment().setString(new XSSFRichTextString(sTmp));
	
	title.createCell(++iTmp).setCellValue("실행계정");
	title.createCell(++iTmp).setCellValue("실행경로");
	title.createCell(++iTmp).setCellValue("실행명령어");
	title.createCell(++iTmp).setCellValue("실행인수");
	title.createCell(++iTmp).setCellValue("Input String");
	title.createCell(++iTmp).setCellValue("Success String");
	title.createCell(++iTmp).setCellValue("Error String");
	title.createCell(++iTmp).setCellValue("Cyclic\nN 또는 Y|S,E(시작기준)|1(분)|1(횟수)|S,E(종료-생략시 횟수)");
	title.createCell(++iTmp).setCellValue("작업상세");
	title.createCell(++iTmp).setCellValue("오류상세");
	title.createCell(++iTmp).setCellValue("선행작업\n(TEST001,TEST002|O|S)- 옵션생략시 And,Success\nA,O(And,Or)|S,E,A,C(Success,Error,All,CTM)");
	
	sTmp = "";
	for(int i=0;i<calList.size();i++){
		CommonBean bean = calList.get(i);
		if(!"".equals(sTmp)) sTmp += "\n";
		sTmp += "[ "+bean.getC_cd()+" ] "+bean.getC_nm();
	}
	title.createCell(++iTmp).setCellValue("스케줄");
	title.getCell(iTmp).setCellComment(patr.createCellComment(new XSSFClientAnchor(0, 0, 0, 0, (short)(iTmp+1), 3, (short)(iTmp+4), 3+calList.size()+2 )));
	title.getCell(iTmp).getCellComment().setString(new XSSFRichTextString(sTmp));
	
	title.createCell(++iTmp).setCellValue("특정일\n(8자리:20100101)");
	title.createCell(++iTmp).setCellValue("시작시간\n(시:01)");
	title.createCell(++iTmp).setCellValue("시작시간\n(분:05)");
	title.createCell(++iTmp).setCellValue("시작제한시간\n(시:01)");
	title.createCell(++iTmp).setCellValue("시작제한시간\n(분:10)");
	
	title.createCell(++iTmp).setCellValue("시작한계시간\n(시:01)");
	title.createCell(++iTmp).setCellValue("시작한계시간\n(분:10)");
	title.createCell(++iTmp).setCellValue("종료한계시간\n(시:02)");
	title.createCell(++iTmp).setCellValue("종료한계시간\n(분:05)");
	title.createCell(++iTmp).setCellValue("수행한계시간\n(시:00)");
	title.createCell(++iTmp).setCellValue("수행한계시간\n(분:05)");
	title.createCell(++iTmp).setCellValue("수행한계시간\n(초:00)");
	
	title.createCell(++iTmp).setCellValue("MAX WAIT");
	title.createCell(++iTmp).setCellValue("작업성공시\nSMS수신여부(Y or N)");
	title.createCell(++iTmp).setCellValue("그룹");

	if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(job_kind) ){
		title.createCell(++iTmp).setCellValue("CTMCond");
	}
	
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	
	List<JobBean> defJobList		= (List)req.getAttribute("defJobList");
	List<JobBean> defJobLkList		= (List)req.getAttribute("defJobLkList");
	Map<String,String> mLk = new HashMap<String,String>();
	for(int i=0; defJobLkList!=null && i<defJobLkList.size(); i++){
		JobBean bean = defJobLkList.get(i);
		String job_id = CommonUtil.isNull(bean.getJob_id());
		String s = CommonUtil.isNull(bean.getIn_job_id())
					+"|"+CommonUtil.isNull(bean.getIn_opt())
					+"|"+CommonUtil.isNull(bean.getIn_ret())
					;
		if(mLk.containsKey(job_id)) mLk.put(job_id,mLk.get(job_id)+","+s);
		else mLk.put(job_id,s);
		
	}
	for(int i=0; defJobList!=null && i<defJobList.size(); i++){
		JobBean bean = defJobList.get(i);
		String job_id = CommonUtil.isNull(bean.getJob_id());
		
		Row row = sh.createRow(i+1);
		
		iTmp = 0;
		
		row.createCell(iTmp).setCellValue(CommonUtil.isNull(bean.getJob_work())); 
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_grp())); 
		row.createCell(++iTmp).setCellValue(job_id);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_class()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getConfirm_yn(),"N"));
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("JOB.GB."+bean.getJob_gb()+".E"));
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_node()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_owner()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_path()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getCmd()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getCmd_param()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_input()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_suc()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_err()));
		String cyclic = "";
		if("N".equals(CommonUtil.isNull(bean.getCyclic_yn()))) cyclic = "N";
		else cyclic = CommonUtil.isNull(bean.getCyclic_yn())
		+"|"+CommonUtil.isNull(bean.getCyclic_start_gb())
		+"|"+CommonUtil.isNull(bean.getCyclic_min())
		+"|"+CommonUtil.isNull(bean.getCyclic_cnt())
		+( ("".equals(CommonUtil.isNull(bean.getCyclic_stop_ret())))?"":"|"+CommonUtil.isNull(bean.getCyclic_stop_ret()) )
		;
		row.createCell(++iTmp).setCellValue(cyclic);
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getJob_desc()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getErr_desc()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(mLk.get(job_id)));
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCal_cd()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getSched_ymd()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getSched_time_h()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getSched_time_m()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getSched_time_to_h()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getSched_time_to_m()));
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCrs_time_h()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCrs_time_m()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCri_time_h()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCri_time_m()));
		
		String max_time = "";
		
		if(!"".equals(CommonUtil.isNull(bean.getMax_time_sec()))){
			max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_sec()));
			String[] aTmp = max_time.split(":");
			row.createCell(++iTmp).setCellValue(aTmp[0]);
			row.createCell(++iTmp).setCellValue(aTmp[1]);
			row.createCell(++iTmp).setCellValue(aTmp[2]);
		}else{
			row.createCell(++iTmp).setCellValue("");
			row.createCell(++iTmp).setCellValue("");
			row.createCell(++iTmp).setCellValue("");
		}
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getMax_wait()));
		/* SMS수신여부 엑셀컬럼 추가 */
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getSuccess_sms_yn()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getGroup_nm()));
		
		if( "Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) && "NORMAL".equals(job_kind) ){
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCtm_cond_nm()));
		}
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1101_ctm_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	
	List<CtmJobBean> defJobList		= CtmEmDb.getInstance().getDefJobList(paramMap);
	
	String file_name = "ExcelExportDefJob_CTM.xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("업무그룹");
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("작업ID");
	title.createCell(++iTmp).setCellValue("작업명");
	title.createCell(++iTmp).setCellValue("등급");
	title.createCell(++iTmp).setCellValue("Critical");
	title.createCell(++iTmp).setCellValue("Confirm");
	title.createCell(++iTmp).setCellValue("작업구분");
	title.createCell(++iTmp).setCellValue("작업서버");
	title.createCell(++iTmp).setCellValue("실행계정");
	title.createCell(++iTmp).setCellValue("실행명령어");
	title.createCell(++iTmp).setCellValue("Cyclic");
	title.createCell(++iTmp).setCellValue("선행");
	title.createCell(++iTmp).setCellValue("시작시간");
	title.createCell(++iTmp).setCellValue("시작제한시간");
	title.createCell(++iTmp).setCellValue("시작한계시간");
	title.createCell(++iTmp).setCellValue("종료한계시간");
	title.createCell(++iTmp).setCellValue("수행한계시간");
	title.createCell(++iTmp).setCellValue("스케줄");
	title.createCell(++iTmp).setCellValue("담당자");
	title.createCell(++iTmp).setCellValue("평균수행");
	title.createCell(++iTmp).setCellValue("최종오더일시");
	title.createCell(++iTmp).setCellValue("등록일시");
	title.createCell(++iTmp).setCellValue("변경일시");
	
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	for(int i=0; defJobList!=null && i<defJobList.size(); i++){
		CtmJobBean bean = defJobList.get(i);
		Row row = sh.createRow(i+1);
		
		String cyclic_info = ("1".equals(bean.getCyclic())?"Y":"");
		
		String sched_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getFrom_time_h()))){
			sched_time = bean.getFrom_time_h()+":"+bean.getFrom_time_m();
		}
		String sched_time_to = "";
		if(!"".equals(CommonUtil.isNull(bean.getTo_time_h()))){
			sched_time_to = bean.getTo_time_h()+":"+bean.getTo_time_m();
		}
		String crs_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))){
			crs_time = bean.getCrs_time_h()+":"+bean.getCrs_time_m();
		}
		String cri_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getCri_time_h()))){
			cri_time = bean.getCri_time_h()+":"+bean.getCri_time_m();
		}
		String max_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getMax_time_min()))){
			max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_min())*60);
		}
		
		String avg_sec_nm = "";
		if(!"".equals(CommonUtil.isNull(bean.getAvg_sec()))){
			avg_sec_nm = CommonUtil.getTimeFormat(Integer.parseInt(bean.getAvg_sec()));
		}
		
		String cmd = "";
		if(!"".equals(bean.getCmd_line())){
			cmd = CommonUtil.isNull(bean.getCmd_line());
		}else{
			cmd = CommonUtil.isNull(bean.getMemname());
		}
		
		String sched = "";
		if(CommonUtil.getMessage("CTM.EM.EMPTY_CAL").equals(bean.getDays_cal())){
			sched = "비정기";
			if(!"".equals(bean.getActive_from())) sched = bean.getActive_from();
		}else{
			sched = bean.getDays_cal();
		}
		
		iTmp = -1;
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getAppl_name()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getGroup_name()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_id()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_class()));
		row.createCell(++iTmp).setCellValue(("1".equals(bean.getCritical())?"Y":""));
		row.createCell(++iTmp).setCellValue(("1".equals(bean.getConfirm_flag())?"Y":""));
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("JOB.GB."+bean.getTask_type()+".E"));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getNode_id()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getOwner()));
		row.createCell(++iTmp).setCellValue(cmd);
		row.createCell(++iTmp).setCellValue(cyclic_info);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getIn_job_cnt()));
		row.createCell(++iTmp).setCellValue(sched_time);
		row.createCell(++iTmp).setCellValue(sched_time_to);
		row.createCell(++iTmp).setCellValue(crs_time);
		row.createCell(++iTmp).setCellValue(cri_time);
		row.createCell(++iTmp).setCellValue(max_time);
		row.createCell(++iTmp).setCellValue(sched);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_nm()));
		row.createCell(++iTmp).setCellValue(avg_sec_nm);
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getOrder_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getIns_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getUdt_date()));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1101_ctm_excel_in(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	
	List<CtmJobCondInBean> defJobInList = CtmEmDb.getInstance().getDefJobCondInList(paramMap);
	
	List<String> conds = new ArrayList<String>();
	for(int i=0; i<defJobInList.size(); i++){
		if(!conds.contains(defJobInList.get(i).getCond_name())) conds.add(defJobInList.get(i).getCond_name());
	}
	
	Map pMap = new HashMap();
	pMap.put("s_data_center",paramMap.get("s_data_center"));
	pMap.put("s_job_conds","");
	for(int i=0;i<conds.size();i++){
		pMap.put("s_job_conds",pMap.get("s_job_conds")+"\n"+conds.get(i));
	}
	List<CtmJobBean> defJobOutList = CtmEmDb.getInstance().getDefJobList(pMap);
	Map<String,List<CtmJobBean>> mOut = new HashMap<String,List<CtmJobBean>>();
	for(int i=0; i<defJobOutList.size(); i++){
		String cond_name = defJobOutList.get(i).getCond_name();
		if(!mOut.containsKey(cond_name)) mOut.put(cond_name,new ArrayList<CtmJobBean>());
		mOut.get(cond_name).add(defJobOutList.get(i));
	}
	
	List<Map<String,String>> mList = new ArrayList<Map<String,String>>();
	String key = "";
	for(int i=0; i<defJobInList.size(); i++){
		Map<String,String> m = new HashMap<String,String>();
		m.put("key",defJobInList.get(i).getKey());
		
		if(!key.equals(m.get("key"))){
			m.put("job_work",defJobInList.get(i).getAppl_name());
			m.put("job_grp",defJobInList.get(i).getGroup_name());
			m.put("job_id",defJobInList.get(i).getJob_name());
			key = m.get("key");
		}
		
		m.put("cond_name",defJobInList.get(i).getCond_name());
		
		mList.add(m);
		
		List<CtmJobBean> outList = mOut.get(m.get("cond_name"));
		for(int n=0;outList!=null && n<outList.size();n++){
			if(mList.get(mList.size()-1).containsKey("in_job_id")) mList.add(new HashMap<String,String>());
			mList.get(mList.size()-1).put("in_job_id",outList.get(n).getJob_name());
			mList.get(mList.size()-1).put("in_job_grp",outList.get(n).getGroup_name());
			
		}
	}
	
	String file_name = "ExcelExportDefJob_CTM_in.xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("업무그룹");
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("작업ID");
	title.createCell(++iTmp).setCellValue("Condition");
	title.createCell(++iTmp).setCellValue("작업ID(선행)");
	title.createCell(++iTmp).setCellValue("작업그룹(선행)");
	
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	for(int i=0; mList!=null && i<mList.size(); i++){
		
		Row row = sh.createRow(i+1);
		
		iTmp = -1;
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(mList.get(i).get("job_work")));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(mList.get(i).get("job_grp")));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(mList.get(i).get("job_id")));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(mList.get(i).get("cond_name")));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(mList.get(i).get("in_job_id")));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(mList.get(i).get("in_job_grp")));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1201_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	
	String job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	
	List<JobBean> actJobList		= (List)req.getAttribute("actJobList");
	List<JobBean> actJobLkList		= (List)req.getAttribute("actJobLkList");
	
	String file_name = "ExcelExportActJob_"+CommonUtil.getMessage("JOB.KIND."+job_kind)+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("시작일시");
	title.createCell(++iTmp).setCellValue("종료일시");
	title.createCell(++iTmp).setCellValue("경과시간");
	title.createCell(++iTmp).setCellValue("평균수행");
	
	title.createCell(++iTmp).setCellValue("RunCnt");
	title.createCell(++iTmp).setCellValue("작업서버");
	
	title.createCell(++iTmp).setCellValue("업무그룹");
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("작업ID");
	title.createCell(++iTmp).setCellValue("작업명");
// 	title.createCell(++iTmp).setCellValue("담당자");
	title.createCell(++iTmp).setCellValue("그룹");
	
	title.createCell(++iTmp).setCellValue("상태");
	title.createCell(++iTmp).setCellValue("선행");
	title.createCell(++iTmp).setCellValue("시작시간");
	title.createCell(++iTmp).setCellValue("시작제한시간");
	title.createCell(++iTmp).setCellValue("시작한계시간");
	title.createCell(++iTmp).setCellValue("종료한계시간");
	title.createCell(++iTmp).setCellValue("수행한계시간");
	title.createCell(++iTmp).setCellValue("Cyclic");
	
	title.createCell(++iTmp).setCellValue("작업구분");
	title.createCell(++iTmp).setCellValue("기준일");
	title.createCell(++iTmp).setCellValue("등급");
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	for(int i=0; actJobList!=null && i<actJobList.size(); i++){
		JobBean bean = actJobList.get(i);
		Row row = sh.createRow(i+1);
		
		String cyclic_info = CommonUtil.isNull(bean.getCyclic_yn());
		if("Y".equals(cyclic_info)){
			cyclic_info += ( " - "+bean.getCyclic_start_gb()+":"+bean.getCyclic_min()+"m("+(Integer.parseInt(bean.getCyclic_rerun_cnt())+1)+"/"+bean.getCyclic_cnt()+")" );
			if(!"".equals(CommonUtil.isNull(bean.getCyclic_stop_ret()))) cyclic_info += ( " : "+bean.getCyclic_stop_ret() );
		}
		String sched_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getSched_time_h()))){
			sched_time = bean.getSched_time_h()+":"+bean.getSched_time_m();
		}
		String sched_time_to = "";
		if(!"".equals(CommonUtil.isNull(bean.getSched_time_to_h()))){
			sched_time_to = bean.getSched_time_to_h()+":"+bean.getSched_time_to_m();
		}
		
		String crs_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))){
			crs_time = bean.getCrs_time_h()+":"+bean.getCrs_time_m();
		}
		String cri_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getCri_time_h()))){
			cri_time = bean.getCri_time_h()+":"+bean.getCri_time_m();
		}
		String max_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getMax_time_sec()))){
			max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_sec()));
		}	
		
		String job_status_to = CommonUtil.toJobStatus(new_day_h,bean.getJob_status(),CommonUtil.isNull(bean.getConfirm_yn()),CommonUtil.isNull(bean.getIn_job_cnt())
				,CommonUtil.isNull(bean.getOrder_ymd_r()),CommonUtil.isNull(bean.getSched_time_h()),CommonUtil.isNull(bean.getSched_time_m())		
				,CommonUtil.isNull(bean.getAg_wait())
		);
		String job_status_nm = CommonUtil.getMessage("JOB.STATUS.GB."+job_status_to);
		
		String avg_sec_nm = "";
		if(!"".equals(CommonUtil.isNull(bean.getAvg_sec()))){
			avg_sec_nm = CommonUtil.getTimeFormat(Integer.parseInt(bean.getAvg_sec()));
		}
		
		iTmp = -1;
		
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getStart_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getEnd_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDiffTime(bean.getStart_date(),bean.getEnd_date()));
		row.createCell(++iTmp).setCellValue(avg_sec_nm);
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getRun_cnt()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_node()));
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_work_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_grp()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_id()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_nm()));
// 		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getGroup_nm()));
		
		row.createCell(++iTmp).setCellValue(job_status_nm);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getIn_job_cnt()));
		row.createCell(++iTmp).setCellValue(sched_time);
		row.createCell(++iTmp).setCellValue(sched_time_to);
		row.createCell(++iTmp).setCellValue(crs_time);
		row.createCell(++iTmp).setCellValue(cri_time);
		row.createCell(++iTmp).setCellValue(max_time);
		row.createCell(++iTmp).setCellValue(cyclic_info);
		
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("JOB.GB."+bean.getJob_gb()+".E"));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getOrder_ymd()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_class()));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1201_ctm_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	String newday_time = CtmEmDb.getInstance().getCtmInfo(data_center).getNewday_time();
	
	List<CtmJobBean> actJobList		= CtmWorks.getInstance().getActJobList(paramMap);
	
	String file_name = "ExcelExportActJob_CTM.xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("시작일시");
	title.createCell(++iTmp).setCellValue("종료일시");
	title.createCell(++iTmp).setCellValue("경과시간");
	title.createCell(++iTmp).setCellValue("평균수행");
	
	title.createCell(++iTmp).setCellValue("RunCnt");
	title.createCell(++iTmp).setCellValue("작업서버");
	
	title.createCell(++iTmp).setCellValue("업무그룹");
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("작업ID");
	title.createCell(++iTmp).setCellValue("작업명");
	title.createCell(++iTmp).setCellValue("담당자");
	
	title.createCell(++iTmp).setCellValue("상태");
	title.createCell(++iTmp).setCellValue("선행");
	title.createCell(++iTmp).setCellValue("시작시간");
	title.createCell(++iTmp).setCellValue("시작제한시간");
	title.createCell(++iTmp).setCellValue("시작한계시간");
	title.createCell(++iTmp).setCellValue("종료한계시간");
	title.createCell(++iTmp).setCellValue("수행한계시간");
	title.createCell(++iTmp).setCellValue("Cyclic");
	
	title.createCell(++iTmp).setCellValue("작업구분");
	title.createCell(++iTmp).setCellValue("기준일");
	title.createCell(++iTmp).setCellValue("등급");
	title.createCell(++iTmp).setCellValue("Critical");
	
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	for(int i=0; actJobList!=null && i<actJobList.size(); i++){
		CtmJobBean bean = actJobList.get(i);
		Row row = sh.createRow(i+1);
		
		String cyclic_info = ("1".equals(bean.getCyclic())?"Y":"");
		
		String sched_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getFrom_time_h()))){
			sched_time = bean.getFrom_time_h()+":"+bean.getFrom_time_m();
		}
		String sched_time_to = "";
		if(!"".equals(CommonUtil.isNull(bean.getTo_time_h()))){
			sched_time_to = bean.getTo_time_h()+":"+bean.getTo_time_m();
		}
		String crs_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))){
			crs_time = bean.getCrs_time_h()+":"+bean.getCrs_time_m();
		}
		String cri_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getCri_time_h()))){
			cri_time = bean.getCri_time_h()+":"+bean.getCri_time_m();
		}
		String max_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getMax_time_min()))){
			max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_min())*60);
		}
		
		String job_status_to = CommonUtil.toJobStatus_ctm(newday_time,bean.getState(),bean.getStatus()
				,CommonUtil.isNull(bean.getOrder_ymd()),CommonUtil.isNull(bean.getFrom_time_h()),CommonUtil.isNull(bean.getFrom_time_m()) );
		
		String job_status_nm = CommonUtil.getMessage("JOB.STATUS.GB."+job_status_to);
		
		String avg_sec_nm = "";
		if(!"".equals(CommonUtil.isNull(bean.getAvg_sec()))){
			avg_sec_nm = CommonUtil.getTimeFormat(Integer.parseInt(bean.getAvg_sec()));
		}
		
		iTmp = -1;
		
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getStart_time()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getEnd_time()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDiffTime(bean.getStart_time(),bean.getEnd_time()));
		row.createCell(++iTmp).setCellValue(avg_sec_nm);
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getRun_cnt()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getNode_id()));
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getAppl_name()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getGroup_name()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_id()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_nm()));
		
		row.createCell(++iTmp).setCellValue(job_status_nm);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getIn_job_cnt()));
		row.createCell(++iTmp).setCellValue(sched_time);
		row.createCell(++iTmp).setCellValue(sched_time_to);
		row.createCell(++iTmp).setCellValue(crs_time);
		row.createCell(++iTmp).setCellValue(cri_time);
		row.createCell(++iTmp).setCellValue(max_time);
		row.createCell(++iTmp).setCellValue(cyclic_info);
		
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("JOB.GB."+bean.getTask_type()+".E"));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getOrder_ymd()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_class()));
		row.createCell(++iTmp).setCellValue(("1".equals(bean.getCritical())?"Y":""));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1505_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	
	int order_ymd_s = Integer.parseInt(CommonUtil.isNull(paramMap.get("s_order_ymd_s")));
	String order_ymd_e = CommonUtil.isNull(paramMap.get("s_order_ymd_e"));
	
	JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
	List<JobBean> actJobAlarmList = new ArrayList<JobBean>();
	
	int dayCnt = 0;
	while( order_ymd_s<=Integer.parseInt(CommonUtil.getDateAddYMD(order_ymd_e,0,0,(-1)*dayCnt)) ){
		paramMap.put("s_order_ymd", CommonUtil.getDateAddYMD(order_ymd_e,0,0,(-1)*dayCnt));
		
		actJobAlarmList.addAll(jobService.dGetActJobAlarmList(paramMap));
		
		dayCnt++;
	}
	for(int i=0; i<actJobAlarmList.size(); i++){
		actJobAlarmList.get(i).setRow_num(i+1);
	}
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.15.GB.1505")+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("기준일");
	title.createCell(++iTmp).setCellValue("업무그룹");
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("작업ID");
	title.createCell(++iTmp).setCellValue("작업명");
	title.createCell(++iTmp).setCellValue("등급");
	title.createCell(++iTmp).setCellValue("작업구분");
	title.createCell(++iTmp).setCellValue("작업서버");
	title.createCell(++iTmp).setCellValue("시작시간");
	title.createCell(++iTmp).setCellValue("시작제한시간");
	title.createCell(++iTmp).setCellValue("시작한계시간");
	title.createCell(++iTmp).setCellValue("종료한계시간");
	title.createCell(++iTmp).setCellValue("수행한계시간");
	title.createCell(++iTmp).setCellValue("RunCnt");
	title.createCell(++iTmp).setCellValue("상태");
	title.createCell(++iTmp).setCellValue("오류구분");
	title.createCell(++iTmp).setCellValue("시작일시");
	title.createCell(++iTmp).setCellValue("종료일시");
	title.createCell(++iTmp).setCellValue("경과시간");
	title.createCell(++iTmp).setCellValue("조치일시");
	title.createCell(++iTmp).setCellValue("신규여부");
	title.createCell(++iTmp).setCellValue("처리자");
	title.createCell(++iTmp).setCellValue("분류");
	title.createCell(++iTmp).setCellValue("상세내용");
	title.createCell(++iTmp).setCellValue("연관프로그램");
	title.createCell(++iTmp).setCellValue("오류조치");
	title.createCell(++iTmp).setCellValue("담당자");
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	for(int i=0; actJobAlarmList!=null && i<actJobAlarmList.size(); i++){
		JobBean bean = actJobAlarmList.get(i);
		Row row = sh.createRow(i+1);
		
		String sched_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getSched_time_h()))){
			sched_time = bean.getSched_time_h()+":"+bean.getSched_time_m();
		}
		String sched_time_to = "";
		if(!"".equals(CommonUtil.isNull(bean.getSched_time_to_h()))){
			sched_time_to = bean.getSched_time_to_h()+":"+bean.getSched_time_to_m();
		}
		String crs_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))){
			crs_time = bean.getCrs_time_h()+":"+bean.getCrs_time_m();
		}
		String cri_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getCri_time_h()))){
			cri_time = bean.getCri_time_h()+":"+bean.getCri_time_m();
		}
		String max_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getMax_time_sec()))){
			max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_sec()));
		}
		
		String job_status_to = CommonUtil.toJobStatus(new_day_h,bean.getJob_status(),CommonUtil.isNull(bean.getConfirm_yn()),CommonUtil.isNull(bean.getIn_job_cnt())
				,CommonUtil.isNull(bean.getOrder_ymd_r()),CommonUtil.isNull(bean.getSched_time_h()),CommonUtil.isNull(bean.getSched_time_m())		
				,CommonUtil.isNull(bean.getAg_wait())
		);
		String job_status_nm = CommonUtil.getMessage("JOB.STATUS.GB."+job_status_to);
		
		String err_date_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getErr_ymd()))){
			err_date_time = CommonUtil.getDateFormat(1,bean.getErr_ymd());
			err_date_time += " "+bean.getErr_time_h()+":"+bean.getErr_time_m();
		}
		String err_nm = CommonUtil.getMessage("JOB.ALARM.ERR.GB."+CommonUtil.isNull(bean.getErr_gb()));
		if(!"".equals(CommonUtil.isNull(bean.getErr_nm()))){
			err_nm ="["+err_nm+"] "+CommonUtil.toHtmlDec(bean.getErr_nm());
		}
		
		iTmp = -1;
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getOrder_ymd()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_work_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_grp()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_id()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_class()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("JOB.GB."+bean.getJob_gb()+".E"));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_node()));
		row.createCell(++iTmp).setCellValue(sched_time);
		row.createCell(++iTmp).setCellValue(sched_time_to);
		row.createCell(++iTmp).setCellValue(crs_time);
		row.createCell(++iTmp).setCellValue(cri_time);
		row.createCell(++iTmp).setCellValue(max_time);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getRun_cnt()));
		row.createCell(++iTmp).setCellValue(job_status_nm);
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("JOB.ALARM.LOG.GB."+bean.getLog_gb()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getStart_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getEnd_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDiffTime(bean.getStart_date(),bean.getEnd_date()));
		row.createCell(++iTmp).setCellValue(err_date_time);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getErr_new_yn()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getErr_user_nm()));
		row.createCell(++iTmp).setCellValue(err_nm);
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getErr_content()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getErr_pgm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getErr_act()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_nm()));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1505_ctm_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	String newday_time = CtmEmDb.getInstance().getCtmInfo(data_center).getNewday_time();
	
	int order_ymd_s = Integer.parseInt(CommonUtil.isNull(paramMap.get("s_order_ymd_s")));
	String order_ymd_e = CommonUtil.isNull(paramMap.get("s_order_ymd_e"));
	
	List<CtmJobBean> actJobAlarmList = new ArrayList<CtmJobBean>();
	
	int dayCnt = 0;
	while( order_ymd_s<=Integer.parseInt(CommonUtil.getDateAddYMD(order_ymd_e,0,0,(-1)*dayCnt)) ){
		paramMap.put("s_order_ymd", CommonUtil.getDateAddYMD(order_ymd_e,0,0,(-1)*dayCnt));
		
		actJobAlarmList.addAll(CtmWorks.getInstance().getActJobAlarmList(paramMap));
		
		dayCnt++;
	}
	for(int i=0; i<actJobAlarmList.size(); i++){
		actJobAlarmList.get(i).setRow_num(i+1);
	}
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.15.GB.1505")+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("기준일");
	title.createCell(++iTmp).setCellValue("업무그룹");
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("작업ID");
	title.createCell(++iTmp).setCellValue("작업명");
	title.createCell(++iTmp).setCellValue("등급");
	title.createCell(++iTmp).setCellValue("작업구분");
	title.createCell(++iTmp).setCellValue("작업서버");
	title.createCell(++iTmp).setCellValue("시작시간");
	title.createCell(++iTmp).setCellValue("시작제한시간");
	title.createCell(++iTmp).setCellValue("시작한계시간");
	title.createCell(++iTmp).setCellValue("종료한계시간");
	title.createCell(++iTmp).setCellValue("수행한계시간");
	title.createCell(++iTmp).setCellValue("RunCnt");
	title.createCell(++iTmp).setCellValue("상태");
	title.createCell(++iTmp).setCellValue("오류구분");
	title.createCell(++iTmp).setCellValue("시작일시");
	title.createCell(++iTmp).setCellValue("종료일시");
	title.createCell(++iTmp).setCellValue("경과시간");
	title.createCell(++iTmp).setCellValue("조치일시");
	title.createCell(++iTmp).setCellValue("신규여부");
	title.createCell(++iTmp).setCellValue("처리자");
	title.createCell(++iTmp).setCellValue("분류");
	title.createCell(++iTmp).setCellValue("상세내용");
	title.createCell(++iTmp).setCellValue("연관프로그램");
	title.createCell(++iTmp).setCellValue("오류조치");
	title.createCell(++iTmp).setCellValue("담당자");
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	for(int i=0; actJobAlarmList!=null && i<actJobAlarmList.size(); i++){
		CtmJobBean bean = actJobAlarmList.get(i);
		Row row = sh.createRow(i+1);
		
		String sched_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getFrom_time_h()))){
			sched_time = bean.getFrom_time_h()+":"+bean.getFrom_time_m();
		}
		String sched_time_to = "";
		if(!"".equals(CommonUtil.isNull(bean.getTo_time_h()))){
			sched_time_to = bean.getTo_time_h()+":"+bean.getTo_time_m();
		}
		String crs_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))){
			crs_time = bean.getCrs_time_h()+":"+bean.getCrs_time_m();
		}
		String cri_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getCri_time_h()))){
			cri_time = bean.getCri_time_h()+":"+bean.getCri_time_m();
		}
		String max_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getMax_time_min()))){
			max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_min())*60);
		}
		
		String job_status_to = CommonUtil.toJobStatus_ctm(newday_time,bean.getState(),bean.getStatus()
				,CommonUtil.isNull(bean.getOrder_ymd()),CommonUtil.isNull(bean.getFrom_time_h()),CommonUtil.isNull(bean.getFrom_time_m()) );
		
		String job_status_nm = CommonUtil.getMessage("JOB.STATUS.GB."+job_status_to);
		
		String err_date_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getErr_ymd()))){
			err_date_time = CommonUtil.getDateFormat(1,bean.getErr_ymd());
			err_date_time += " "+bean.getErr_time_h()+":"+bean.getErr_time_m();
		}
		String err_nm = CommonUtil.getMessage("JOB.ALARM.ERR.GB."+CommonUtil.isNull(bean.getErr_gb()));
		if(!"".equals(CommonUtil.isNull(bean.getErr_nm()))){
			err_nm ="["+err_nm+"] "+CommonUtil.toHtmlDec(bean.getErr_nm());
		}
		
		iTmp = -1;
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getOrder_ymd()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getAppl_name()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getGroup_name()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_id()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_class()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("JOB.GB."+bean.getTask_type()+".E"));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getNode_id()));
		row.createCell(++iTmp).setCellValue(sched_time);
		row.createCell(++iTmp).setCellValue(sched_time_to);
		row.createCell(++iTmp).setCellValue(crs_time);
		row.createCell(++iTmp).setCellValue(cri_time);
		row.createCell(++iTmp).setCellValue(max_time);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getRun_cnt()));
		row.createCell(++iTmp).setCellValue(job_status_nm);
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("JOB.ALARM.LOG.GB."+bean.getLog_gb()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getStart_time()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getEnd_time()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDiffTime(bean.getStart_time(),bean.getEnd_time()));
		row.createCell(++iTmp).setCellValue(err_date_time);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getErr_new_yn()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getErr_user_nm()));
		row.createCell(++iTmp).setCellValue(err_nm);
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getErr_content()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getErr_pgm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getErr_act()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_nm()));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1505_em_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	List<Map<String,String>> emAlarmList = CtmEmDb.getInstance().getEmAlarmList(paramMap);
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.15.GB.1505_em")+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("발생일시");
	title.createCell(++iTmp).setCellValue("업무그룹");
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("작업ID");
	title.createCell(++iTmp).setCellValue("RunCnt");
	title.createCell(++iTmp).setCellValue("Severity");
	title.createCell(++iTmp).setCellValue("작업서버");
	title.createCell(++iTmp).setCellValue("Message");
	title.createCell(++iTmp).setCellValue("Notes");
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	for(int i=0; emAlarmList!=null && i<emAlarmList.size(); i++){
		Map<String,String> bean = emAlarmList.get(i);
		Row row = sh.createRow(i+1);
		
		iTmp = -1;
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.get("host_time")));
		row.createCell(++iTmp).setCellValue(bean.get("appl_name"));
		row.createCell(++iTmp).setCellValue(bean.get("group_name"));
		row.createCell(++iTmp).setCellValue(bean.get("job_name"));
		row.createCell(++iTmp).setCellValue(bean.get("node_id"));
		row.createCell(++iTmp).setCellValue(bean.get("run_cnt"));
		row.createCell(++iTmp).setCellValue(bean.get("severity"));
		row.createCell(++iTmp).setCellValue(bean.get("message"));
		row.createCell(++iTmp).setCellValue(bean.get("notes"));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1506_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	String g_by = CommonUtil.isNull(paramMap.get("g_by"));
	
	List<JobBean> actSvrGrpNodeGrpCntList		= (List)req.getAttribute("actSvrGrpNodeGrpCntList");
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.15.GB.1506")+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("업무그룹");
	if("NODE".equals(g_by)){
		title.createCell(++iTmp).setCellValue("작업그룹");
		title.createCell(++iTmp).setCellValue("서버");
	}else{
		title.createCell(++iTmp).setCellValue("서버");
		title.createCell(++iTmp).setCellValue("작업그룹");
	}
	title.createCell(++iTmp).setCellValue("Total");
	title.createCell(++iTmp).setCellValue("Wait");
	title.createCell(++iTmp).setCellValue("Running");
	title.createCell(++iTmp).setCellValue("Error");
	title.createCell(++iTmp).setCellValue("Success");
	title.createCell(++iTmp).setCellValue("시작일시");
	title.createCell(++iTmp).setCellValue("종료일시");
	title.createCell(++iTmp).setCellValue("경과시간");
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	String sTmp = "";
	String sTmp1 = "";
	for(int i=0; actSvrGrpNodeGrpCntList!=null && i<actSvrGrpNodeGrpCntList.size(); i++){
		JobBean bean = actSvrGrpNodeGrpCntList.get(i);
		Row row = sh.createRow(i+1);
		
		iTmp = -1;
		
		if(sTmp.equals(CommonUtil.isNull(bean.getJob_work_nm()))){
			row.createCell(++iTmp).setCellValue("");
		}else{
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_work_nm()));
			sTmp1 = "";
		}
		sTmp = CommonUtil.isNull(bean.getJob_work_nm());
		
		if("NODE".equals(g_by)){
			if(sTmp1.equals(CommonUtil.isNull(bean.getJob_grp()))){
				row.createCell(++iTmp).setCellValue("");
			}else{
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_grp()));
			}
			sTmp1 = CommonUtil.isNull(bean.getJob_grp());
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_node(),"전 체"));
		}else{
			if(sTmp1.equals(CommonUtil.isNull(bean.getCmd_node()))){
				row.createCell(++iTmp).setCellValue("");
			}else{
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_node()));
			}
			sTmp1 = CommonUtil.isNull(bean.getCmd_node());
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_grp(),"전 체"));
		}
		
		row.createCell(++iTmp).setCellValue(CommonUtil.comma(bean.getCnt_total()));
		row.createCell(++iTmp).setCellValue(CommonUtil.comma(bean.getCnt_wait()));
		row.createCell(++iTmp).setCellValue(CommonUtil.comma(bean.getCnt_running()));
		row.createCell(++iTmp).setCellValue(CommonUtil.comma(bean.getCnt_error()));
		row.createCell(++iTmp).setCellValue(CommonUtil.comma(bean.getCnt_success()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getStart_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getEnd_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDiffTime(bean.getStart_date(),bean.getEnd_date()));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1506_ctm_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	String g_by = CommonUtil.isNull(paramMap.get("g_by"));
	
	List<CtmInfoBean> actSvrGrpNodeGrpCntList		= CtmWorks.getInstance().getActSvrGrpNodeGrpCntList(paramMap);
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.15.GB.1506")+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("업무그룹");
	if("NODE".equals(g_by)){
		title.createCell(++iTmp).setCellValue("작업그룹");
		title.createCell(++iTmp).setCellValue("서버");
	}else{
		title.createCell(++iTmp).setCellValue("서버");
		title.createCell(++iTmp).setCellValue("작업그룹");
	}
	title.createCell(++iTmp).setCellValue("Total");
	title.createCell(++iTmp).setCellValue("Wait");
	title.createCell(++iTmp).setCellValue("Running");
	title.createCell(++iTmp).setCellValue("Error");
	title.createCell(++iTmp).setCellValue("Success");
	title.createCell(++iTmp).setCellValue("시작일시");
	title.createCell(++iTmp).setCellValue("종료일시");
	title.createCell(++iTmp).setCellValue("경과시간");
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	String sTmp = "";
	String sTmp1 = "";
	for(int i=0; actSvrGrpNodeGrpCntList!=null && i<actSvrGrpNodeGrpCntList.size(); i++){
		CtmInfoBean bean = actSvrGrpNodeGrpCntList.get(i);
		Row row = sh.createRow(i+1);
		
		iTmp = -1;
		
		if(sTmp.equals(CommonUtil.isNull(bean.getAppl_name()))){
			row.createCell(++iTmp).setCellValue("");
		}else{
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getAppl_name()));
			sTmp1 = "";
		}
		sTmp = CommonUtil.isNull(bean.getAppl_name());
		
		if("NODE".equals(g_by)){
			if(sTmp1.equals(CommonUtil.isNull(bean.getGroup_name()))){
				row.createCell(++iTmp).setCellValue("");
			}else{
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getGroup_name()));
			}
			sTmp1 = CommonUtil.isNull(bean.getGroup_name());
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_node(),"전 체"));
		}else{
			if(sTmp1.equals(CommonUtil.isNull(bean.getCmd_node()))){
				row.createCell(++iTmp).setCellValue("");
			}else{
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_node()));
			}
			sTmp1 = CommonUtil.isNull(bean.getCmd_node());
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getGroup_name(),"전 체"));
		}
		
		row.createCell(++iTmp).setCellValue(CommonUtil.comma(bean.getCnt_total()));
		row.createCell(++iTmp).setCellValue(CommonUtil.comma(bean.getCnt_wait()));
		row.createCell(++iTmp).setCellValue(CommonUtil.comma(bean.getCnt_running()));
		row.createCell(++iTmp).setCellValue(CommonUtil.comma(bean.getCnt_error()));
		row.createCell(++iTmp).setCellValue(CommonUtil.comma(bean.getCnt_success()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getStart_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getEnd_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDiffTime(bean.getStart_date(),bean.getEnd_date()));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1508_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	List<JobBean> actJobLogAllList		= (List)req.getAttribute("actJobLogAllList");
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.15.GB.1508")+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("작업서버");
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("작업ID");
	title.createCell(++iTmp).setCellValue("작업명");
	title.createCell(++iTmp).setCellValue("Cyclic");
	title.createCell(++iTmp).setCellValue("RunCnt");
	title.createCell(++iTmp).setCellValue("Log Date");
	title.createCell(++iTmp).setCellValue("Log");
	title.createCell(++iTmp).setCellValue("시작일시");
	title.createCell(++iTmp).setCellValue("종료일시");
	title.createCell(++iTmp).setCellValue("경과시간");
	title.createCell(++iTmp).setCellValue("User");
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	String sTmp = "";
	String sTmp1 = "";
	String sTmp2 = "";
	for(int i=0; actJobLogAllList!=null && i<actJobLogAllList.size(); i++){
		JobBean bean = actJobLogAllList.get(i);
		Row row = sh.createRow(i+1);
		
		String log_gb = CommonUtil.isNull(bean.getLog_gb());
		
		String job_id = CommonUtil.isNull(bean.getJob_id());
		String job_nm = CommonUtil.isNull(bean.getJob_nm());
		String cyclic_info = CommonUtil.isNull(bean.getCyclic_yn());
		if("Y".equals(cyclic_info)){
			cyclic_info += ( " - "+bean.getCyclic_start_gb()+":"+bean.getCyclic_min()+"m("+(Integer.parseInt(bean.getCyclic_rerun_cnt())+1)+"/"+bean.getCyclic_cnt()+")" );
			if(!"".equals(CommonUtil.isNull(bean.getCyclic_stop_ret()))) cyclic_info += ( " : "+bean.getCyclic_stop_ret() );
		}
		
		String start_date = CommonUtil.getDateFormat(1,bean.getStart_date());
		String end_date = CommonUtil.getDateFormat(1,bean.getEnd_date());
		String elapsed_time = CommonUtil.getDiffTime(bean.getStart_date(),bean.getEnd_date());
			
		iTmp = -1;
		
		if(sTmp.equals(bean.getCmd_node())){
			row.createCell(++iTmp).setCellValue("");
		}else{
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_node()));
			sTmp1 ="";
		}
		sTmp = bean.getCmd_node();
		
		if(sTmp1.equals(bean.getJob_grp())){
			row.createCell(++iTmp).setCellValue("");
		}else{
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_grp()));
		}
		sTmp1 = bean.getJob_grp();
		
		if(sTmp2.equals(job_id)){
			row.createCell(++iTmp).setCellValue("");
			row.createCell(++iTmp).setCellValue("");
			row.createCell(++iTmp).setCellValue("");
		}else{
			row.createCell(++iTmp).setCellValue(job_id);
			row.createCell(++iTmp).setCellValue(job_nm);
			row.createCell(++iTmp).setCellValue(cyclic_info);
		}
		sTmp2 = job_id;
		
		if(!("14".equals(log_gb)||"13".equals(log_gb))){
			start_date = "";
			end_date = "";
			elapsed_time = "";
		}
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getRun_cnt()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getIns_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("JOB.LOG.GB."+log_gb));
		row.createCell(++iTmp).setCellValue(start_date);
		row.createCell(++iTmp).setCellValue(end_date);
		row.createCell(++iTmp).setCellValue(elapsed_time);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_nm()));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1509_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	
	int order_ymd_s = Integer.parseInt(CommonUtil.isNull(paramMap.get("s_order_ymd_s")));
	String order_ymd_e = CommonUtil.isNull(paramMap.get("s_order_ymd_e"));
	
	JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
	List<JobBean> actJobList = new ArrayList<JobBean>();
	
	int dayCnt = 0;
	
	// 목록 조회 쿼리에 필요한 파라미터 추가 (권한 관련)
	paramMap.put("ss_user_ip", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_IP")));
	paramMap.put("ss_user_cd", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_CD")));
	paramMap.put("ss_user_gb", CommonUtil.isNull(req.getSession().getAttribute("SS_USER_GB")));
	
	while( order_ymd_s<=Integer.parseInt(CommonUtil.getDateAddYMD(order_ymd_e,0,0,(-1)*dayCnt)) ){
		paramMap.put("s_order_ymd", CommonUtil.getDateAddYMD(order_ymd_e,0,0,(-1)*dayCnt));
		
		actJobList.addAll(jobService.dGetActJobList(paramMap));
		
		dayCnt++;
	}
	for(int i=0; i<actJobList.size(); i++){
		actJobList.get(i).setRow_num(i+1);
	}
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.15.GB.1509")+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("시작일시");
	title.createCell(++iTmp).setCellValue("종료일시");
	title.createCell(++iTmp).setCellValue("경과시간");
	title.createCell(++iTmp).setCellValue("평균수행");
	
	title.createCell(++iTmp).setCellValue("RunCnt");
	title.createCell(++iTmp).setCellValue("작업서버");
	
	title.createCell(++iTmp).setCellValue("업무그룹");
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("작업ID");
	title.createCell(++iTmp).setCellValue("작업명");
// 	title.createCell(++iTmp).setCellValue("담당자");
	title.createCell(++iTmp).setCellValue("그룹");
	
	title.createCell(++iTmp).setCellValue("상태");
	title.createCell(++iTmp).setCellValue("선행");
	title.createCell(++iTmp).setCellValue("시작시간");
	title.createCell(++iTmp).setCellValue("시작제한시간");
	title.createCell(++iTmp).setCellValue("시작한계시간");
	title.createCell(++iTmp).setCellValue("종료한계시간");
	title.createCell(++iTmp).setCellValue("수행한계시간");
	title.createCell(++iTmp).setCellValue("Cyclic");
	
	title.createCell(++iTmp).setCellValue("작업구분");
	title.createCell(++iTmp).setCellValue("기준일");
	title.createCell(++iTmp).setCellValue("등급");
	
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	for(int i=0; actJobList!=null && i<actJobList.size(); i++){
		JobBean bean = actJobList.get(i);
		Row row = sh.createRow(i+1);
		
		String cyclic_info = CommonUtil.isNull(bean.getCyclic_yn());
		if("Y".equals(cyclic_info)){
			cyclic_info += ( " - "+bean.getCyclic_start_gb()+":"+bean.getCyclic_min()+"m("+(Integer.parseInt(bean.getCyclic_rerun_cnt())+1)+"/"+bean.getCyclic_cnt()+")" );
			if(!"".equals(CommonUtil.isNull(bean.getCyclic_stop_ret()))) cyclic_info += ( " : "+bean.getCyclic_stop_ret() );
		}
		String sched_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getSched_time_h()))){
			sched_time = bean.getSched_time_h()+":"+bean.getSched_time_m();
		}
		String sched_time_to = "";
		if(!"".equals(CommonUtil.isNull(bean.getSched_time_to_h()))){
			sched_time_to = bean.getSched_time_to_h()+":"+bean.getSched_time_to_m();
		}
		String crs_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))){
			crs_time = bean.getCrs_time_h()+":"+bean.getCrs_time_m();
		}
		String cri_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getCri_time_h()))){
			cri_time = bean.getCri_time_h()+":"+bean.getCri_time_m();
		}
		String max_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getMax_time_sec()))){
			max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_sec()));
		}	
		
		String job_status_to = CommonUtil.toJobStatus(new_day_h,bean.getJob_status(),CommonUtil.isNull(bean.getConfirm_yn()),CommonUtil.isNull(bean.getIn_job_cnt())
				,CommonUtil.isNull(bean.getOrder_ymd_r()),CommonUtil.isNull(bean.getSched_time_h()),CommonUtil.isNull(bean.getSched_time_m())		
				,CommonUtil.isNull(bean.getAg_wait())
		);
		String job_status_nm = CommonUtil.getMessage("JOB.STATUS.GB."+job_status_to);
		
		String avg_sec_nm = "";
		if(!"".equals(CommonUtil.isNull(bean.getAvg_sec()))){
			avg_sec_nm = CommonUtil.getTimeFormat(Integer.parseInt(bean.getAvg_sec()));
		}
		
		iTmp = -1;
		
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getStart_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getEnd_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDiffTime(bean.getStart_date(),bean.getEnd_date()));
		row.createCell(++iTmp).setCellValue(avg_sec_nm);
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getRun_cnt()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_node()));
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_work_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_grp()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_id()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_nm()));
// 		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getGroup_nm()));
		
		row.createCell(++iTmp).setCellValue(job_status_nm);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getIn_job_cnt()));
		row.createCell(++iTmp).setCellValue(sched_time);
		row.createCell(++iTmp).setCellValue(sched_time_to);
		row.createCell(++iTmp).setCellValue(crs_time);
		row.createCell(++iTmp).setCellValue(cri_time);
		row.createCell(++iTmp).setCellValue(max_time);
		row.createCell(++iTmp).setCellValue(cyclic_info);
		
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("JOB.GB."+bean.getJob_gb()+".E"));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getOrder_ymd()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_class()));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1509_ctm_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	String newday_time = CtmEmDb.getInstance().getCtmInfo(data_center).getNewday_time();
	
	int order_ymd_s = Integer.parseInt(CommonUtil.isNull(paramMap.get("s_order_ymd_s")));
	String order_ymd_e = CommonUtil.isNull(paramMap.get("s_order_ymd_e"));
	
	List<CtmJobBean> actJobList = new ArrayList<CtmJobBean>();
	
	int dayCnt = 0;
	while( order_ymd_s<=Integer.parseInt(CommonUtil.getDateAddYMD(order_ymd_e,0,0,(-1)*dayCnt)) ){
		paramMap.put("s_order_ymd", CommonUtil.getDateAddYMD(order_ymd_e,0,0,(-1)*dayCnt));
		
		actJobList.addAll(CtmWorks.getInstance().getActJobList(paramMap));
		
		dayCnt++;
	}
	for(int i=0; i<actJobList.size(); i++){
		actJobList.get(i).setRow_num(i+1);
	}
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.15.GB.1509")+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("시작일시");
	title.createCell(++iTmp).setCellValue("종료일시");
	title.createCell(++iTmp).setCellValue("경과시간");
	title.createCell(++iTmp).setCellValue("평균수행");
	
	title.createCell(++iTmp).setCellValue("RunCnt");
	title.createCell(++iTmp).setCellValue("작업서버");
	
	title.createCell(++iTmp).setCellValue("업무그룹");
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("작업ID");
	title.createCell(++iTmp).setCellValue("작업명");
	title.createCell(++iTmp).setCellValue("담당자");
	
	title.createCell(++iTmp).setCellValue("상태");
	title.createCell(++iTmp).setCellValue("선행");
	title.createCell(++iTmp).setCellValue("시작시간");
	title.createCell(++iTmp).setCellValue("시작제한시간");
	title.createCell(++iTmp).setCellValue("시작한계시간");
	title.createCell(++iTmp).setCellValue("종료한계시간");
	title.createCell(++iTmp).setCellValue("수행한계시간");
	title.createCell(++iTmp).setCellValue("Cyclic");
	
	title.createCell(++iTmp).setCellValue("작업구분");
	title.createCell(++iTmp).setCellValue("기준일");
	title.createCell(++iTmp).setCellValue("등급");
	
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	for(int i=0; actJobList!=null && i<actJobList.size(); i++){
		CtmJobBean bean = actJobList.get(i);
		Row row = sh.createRow(i+1);
		
		String cyclic_info = ("1".equals(bean.getCyclic())?"Y":"");
		
		String sched_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getFrom_time_h()))){
			sched_time = bean.getFrom_time_h()+":"+bean.getFrom_time_m();
		}
		String sched_time_to = "";
		if(!"".equals(CommonUtil.isNull(bean.getTo_time_h()))){
			sched_time_to = bean.getTo_time_h()+":"+bean.getTo_time_m();
		}
		String crs_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getCrs_time_h()))){
			crs_time = bean.getCrs_time_h()+":"+bean.getCrs_time_m();
		}
		String cri_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getCri_time_h()))){
			cri_time = bean.getCri_time_h()+":"+bean.getCri_time_m();
		}
		String max_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getMax_time_min()))){
			max_time = CommonUtil.getTimeFormat(Integer.parseInt(bean.getMax_time_min())*60);
		}
		
		String job_status_to = CommonUtil.toJobStatus_ctm(newday_time,bean.getState(),bean.getStatus()
				,CommonUtil.isNull(bean.getOrder_ymd()),CommonUtil.isNull(bean.getFrom_time_h()),CommonUtil.isNull(bean.getFrom_time_m()) );
		
		String job_status_nm = CommonUtil.getMessage("JOB.STATUS.GB."+job_status_to);
		
		String avg_sec_nm = "";
		if(!"".equals(CommonUtil.isNull(bean.getAvg_sec()))){
			avg_sec_nm = CommonUtil.getTimeFormat(Integer.parseInt(bean.getAvg_sec()));
		}
		
		iTmp = -1;
		
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getStart_time()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getEnd_time()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDiffTime(bean.getStart_time(),bean.getEnd_time()));
		row.createCell(++iTmp).setCellValue(avg_sec_nm);
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getRun_cnt()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getNode_id()));
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getAppl_name()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getGroup_name()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_id()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_nm()));
		
		row.createCell(++iTmp).setCellValue(job_status_nm);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getIn_job_cnt()));
		row.createCell(++iTmp).setCellValue(sched_time);
		row.createCell(++iTmp).setCellValue(sched_time_to);
		row.createCell(++iTmp).setCellValue(crs_time);
		row.createCell(++iTmp).setCellValue(cri_time);
		row.createCell(++iTmp).setCellValue(max_time);
		row.createCell(++iTmp).setCellValue(cyclic_info);
		
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("JOB.GB."+bean.getTask_type()+".E"));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getOrder_ymd()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_class()));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1511_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	String job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	
	Drawing patr = sh.createDrawingPatriarch();
	
	String sTmp = "";
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.15.GB.1511")+svr_grp+"_"+job_work+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("작업ID");
	title.createCell(++iTmp).setCellValue("선행작업");
	title.createCell(++iTmp).setCellValue("작업명");
	title.createCell(++iTmp).setCellValue("작업구분");
	
	title.createCell(++iTmp).setCellValue("작업서버");
	title.createCell(++iTmp).setCellValue("실행계정");
	title.createCell(++iTmp).setCellValue("실행경로");
	title.createCell(++iTmp).setCellValue("실행명령어");
	title.createCell(++iTmp).setCellValue("실행인수");
	title.createCell(++iTmp).setCellValue("Input String");
	title.createCell(++iTmp).setCellValue("Success String");
	title.createCell(++iTmp).setCellValue("Error String");
	title.createCell(++iTmp).setCellValue("작업상세");
	title.createCell(++iTmp).setCellValue("오류상세");
	
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	
	List<JobBean> defJobList		= (List)req.getAttribute("defJobList");
	List<JobBean> defJobLkList		= (List)req.getAttribute("defJobLkList");
	Map<String,String> mLk = new HashMap<String,String>();
	for(int i=0; defJobLkList!=null && i<defJobLkList.size(); i++){
		JobBean bean = defJobLkList.get(i);
		String job_id = CommonUtil.isNull(bean.getJob_id());
		String s = CommonUtil.isNull(bean.getIn_job_id())
					+" ("+CommonUtil.getMessage("JOB.IN_OPT."+bean.getIn_opt())
					+"|"+CommonUtil.getMessage("JOB.IN_RET."+bean.getIn_ret())+")"
					;
		if(mLk.containsKey(job_id)) mLk.put(job_id,mLk.get(job_id)+"\n"+s);
		else mLk.put(job_id,s);
		
	}
	for(int i=0; defJobList!=null && i<defJobList.size(); i++){
		JobBean bean = defJobList.get(i);
		String job_id = CommonUtil.isNull(bean.getJob_id());
		
		Row row = sh.createRow(i+1);
		
		iTmp = -1;
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_grp())); 
		row.createCell(++iTmp).setCellValue(job_id);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(mLk.get(job_id)));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("JOB.GB."+bean.getJob_gb()+".E"));
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_node()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_owner()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_path()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getCmd()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getCmd_param()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_input()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_suc()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_err()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getJob_desc()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getErr_desc()));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1512_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	String job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	
	Drawing patr = sh.createDrawingPatriarch();
	
	String sTmp = "";
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.15.GB.1512")+"_"+svr_grp+"_"+job_work+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("작업서버");
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("선행그룹");
	title.createCell(++iTmp).setCellValue("작업ID");
	title.createCell(++iTmp).setCellValue("선행작업");
	title.createCell(++iTmp).setCellValue("작업명");
	title.createCell(++iTmp).setCellValue("작업구분");
	
	title.createCell(++iTmp).setCellValue("실행계정");
	title.createCell(++iTmp).setCellValue("실행경로");
	title.createCell(++iTmp).setCellValue("실행명령어");
	title.createCell(++iTmp).setCellValue("실행인수");
	title.createCell(++iTmp).setCellValue("Input String");
	title.createCell(++iTmp).setCellValue("Success String");
	title.createCell(++iTmp).setCellValue("Error String");
	title.createCell(++iTmp).setCellValue("작업상세");
	title.createCell(++iTmp).setCellValue("오류상세");
	
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	
	List<JobBean> defJobList		= (List)req.getAttribute("defJobList");
	List<JobBean> defJobLkList		= (List)req.getAttribute("defJobLkList");
	List<JobBean> planDefLkList		= (List)req.getAttribute("planDefLkList");
	Map<String,String> mLk = new HashMap<String,String>();
	for(int i=0; defJobLkList!=null && i<defJobLkList.size(); i++){
		JobBean bean = defJobLkList.get(i);
		String job_id = CommonUtil.isNull(bean.getJob_id());
		String s = CommonUtil.isNull(bean.getIn_job_id())
					+" ("+CommonUtil.getMessage("JOB.IN_OPT."+bean.getIn_opt())
					+"|"+CommonUtil.getMessage("JOB.IN_RET."+bean.getIn_ret())+")"
					;
		if(mLk.containsKey(job_id)) mLk.put(job_id,mLk.get(job_id)+"\n"+s);
		else mLk.put(job_id,s);
		
	}
	Map<String,String> mLk_g = new HashMap<String,String>();
	for(int i=0; planDefLkList!=null && i<planDefLkList.size(); i++){
		JobBean bean = planDefLkList.get(i);
		if(!"-".equals(CommonUtil.isNull(bean.getIn_cmd_node())) && !"".equals(CommonUtil.isNull(bean.getIn_job_grp()))){
			String node_grp = CommonUtil.isNull(bean.getCmd_node())+CommonUtil.isNull(bean.getJob_grp());
			String in_node_grp = CommonUtil.isNull(bean.getIn_cmd_node())+CommonUtil.isNull(bean.getIn_job_grp());
			
			String s = CommonUtil.isNull(bean.getIn_cmd_node())+" ("+CommonUtil.isNull(bean.getIn_job_grp())+")";
			if(mLk_g.containsKey(node_grp)) mLk_g.put(node_grp,mLk.get(in_node_grp)+"\n"+s);
			else mLk_g.put(node_grp,s);
		}
	}
	
	String sTmp_n = "";
	String sTmp_ng = "";
	for(int i=0; defJobList!=null && i<defJobList.size(); i++){
		JobBean bean = defJobList.get(i);
		String job_id = CommonUtil.isNull(bean.getJob_id());
		
		Row row = sh.createRow(i+1);
		
		iTmp = -1;
		
		String cmd_node = CommonUtil.isNull(bean.getCmd_node());
		String node_grp = CommonUtil.isNull(bean.getCmd_node())+CommonUtil.isNull(bean.getJob_grp());
		String job_grp = CommonUtil.isNull(bean.getJob_grp());
		String in_job_grp = "";
		
		if(sTmp_ng.equals(node_grp)) job_grp = "";
		else{
			sTmp_ng = node_grp;
			in_job_grp = CommonUtil.isNull(mLk_g.get(node_grp));
		}
		
		if(sTmp_n.equals(cmd_node)) cmd_node = "";
		else sTmp_n = cmd_node;
		
		row.createCell(++iTmp).setCellValue(cmd_node);
		row.createCell(++iTmp).setCellValue(job_grp); 
		row.createCell(++iTmp).setCellValue(in_job_grp); 
		row.createCell(++iTmp).setCellValue(job_id);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(mLk.get(job_id)));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("JOB.GB."+bean.getJob_gb()+".E"));
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_owner()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_path()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getCmd()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getCmd_param()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_input()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_suc()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_err()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getJob_desc()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getErr_desc()));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
		
	}
	
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1512_D_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	String job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	
	Drawing patr = sh.createDrawingPatriarch();
	
	String sTmp = "";
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.15.GB.1512_D")+"_"+svr_grp+"_"+job_work+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("작업ID");
	title.createCell(++iTmp).setCellValue("선행작업");
	title.createCell(++iTmp).setCellValue("작업명");
	title.createCell(++iTmp).setCellValue("작업구분");
	
	title.createCell(++iTmp).setCellValue("작업서버");
	title.createCell(++iTmp).setCellValue("실행계정");
	title.createCell(++iTmp).setCellValue("실행경로");
	title.createCell(++iTmp).setCellValue("실행명령어");
	title.createCell(++iTmp).setCellValue("실행인수");
	title.createCell(++iTmp).setCellValue("Input String");
	title.createCell(++iTmp).setCellValue("Success String");
	title.createCell(++iTmp).setCellValue("Error String");
	title.createCell(++iTmp).setCellValue("작업상세");
	title.createCell(++iTmp).setCellValue("오류상세");
	
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	
	List<JobBean> defJobList		= (List)req.getAttribute("defJobList");
	List<JobBean> defJobLkList		= (List)req.getAttribute("defJobLkList");
	Map<String,String> mLk = new HashMap<String,String>();
	for(int i=0; defJobLkList!=null && i<defJobLkList.size(); i++){
		JobBean bean = defJobLkList.get(i);
		String job_id = CommonUtil.isNull(bean.getJob_id());
		String s = CommonUtil.isNull(bean.getIn_job_id())
					+" ("+CommonUtil.getMessage("JOB.IN_OPT."+bean.getIn_opt())
					+"|"+CommonUtil.getMessage("JOB.IN_RET."+bean.getIn_ret())+")"
					;
		if(mLk.containsKey(job_id)) mLk.put(job_id,mLk.get(job_id)+"\n"+s);
		else mLk.put(job_id,s);
		
	}
	for(int i=0; defJobList!=null && i<defJobList.size(); i++){
		JobBean bean = defJobList.get(i);
		String job_id = CommonUtil.isNull(bean.getJob_id());
		
		Row row = sh.createRow(i+1);
		
		iTmp = -1;
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_grp())); 
		row.createCell(++iTmp).setCellValue(job_id);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(mLk.get(job_id)));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("JOB.GB."+bean.getJob_gb()+".E"));
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_node()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_owner()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_path()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getCmd()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getCmd_param()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_input()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_suc()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_err()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getJob_desc()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getErr_desc()));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1513_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	String job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	
	String order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	
	Drawing patr = sh.createDrawingPatriarch();
	
	String sTmp = "";
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.15.GB.1513")+svr_grp+"_"+job_work+"_"+order_ymd+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("시작일시");
	title.createCell(++iTmp).setCellValue("종료일시");
	title.createCell(++iTmp).setCellValue("경과시간");
	title.createCell(++iTmp).setCellValue("평균수행");
	
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("작업ID");
	title.createCell(++iTmp).setCellValue("선행작업");
	title.createCell(++iTmp).setCellValue("작업명");
	title.createCell(++iTmp).setCellValue("작업구분");
	
	title.createCell(++iTmp).setCellValue("작업서버");
	title.createCell(++iTmp).setCellValue("실행계정");
	title.createCell(++iTmp).setCellValue("실행경로");
	title.createCell(++iTmp).setCellValue("실행명령어");
	title.createCell(++iTmp).setCellValue("실행인수");
	title.createCell(++iTmp).setCellValue("Input String");
	title.createCell(++iTmp).setCellValue("Success String");
	title.createCell(++iTmp).setCellValue("Error String");
	title.createCell(++iTmp).setCellValue("작업상세");
	title.createCell(++iTmp).setCellValue("오류상세");
	
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	
	List<JobBean> actJobList		= (List)req.getAttribute("actJobList");
	List<JobBean> actJobLkList		= (List)req.getAttribute("actJobLkList");
	Map<String,String> mLk = new HashMap<String,String>();
	for(int i=0; actJobLkList!=null && i<actJobLkList.size(); i++){
		JobBean bean = actJobLkList.get(i);
		String job_id = CommonUtil.isNull(bean.getJob_id());
		String s = CommonUtil.isNull(bean.getIn_job_id())
					+" ("+CommonUtil.getMessage("JOB.IN_OPT."+bean.getIn_opt())
					+"|"+CommonUtil.getMessage("JOB.IN_RET."+bean.getIn_ret())+")"
					;
		if(mLk.containsKey(job_id)) mLk.put(job_id,mLk.get(job_id)+"\n"+s);
		else mLk.put(job_id,s);
		
	}
	for(int i=0; actJobList!=null && i<actJobList.size(); i++){
		JobBean bean = actJobList.get(i);
		String job_id = CommonUtil.isNull(bean.getJob_id());
		
		Row row = sh.createRow(i+1);
		
		iTmp = -1;
		
		String avg_sec_nm = "";
		if(!"".equals(CommonUtil.isNull(bean.getAvg_sec()))){
			avg_sec_nm = CommonUtil.getTimeFormat(Integer.parseInt(bean.getAvg_sec()));
		}
		
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getStart_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getEnd_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDiffTime(bean.getStart_date(),bean.getEnd_date()));
		row.createCell(++iTmp).setCellValue(avg_sec_nm);
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_grp())); 
		row.createCell(++iTmp).setCellValue(job_id);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(mLk.get(job_id)));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("JOB.GB."+bean.getJob_gb()+".E"));
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_node()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_owner()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_path()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getCmd()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getCmd_param()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_input()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_suc()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_err()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getJob_desc()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getErr_desc()));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1514_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	String job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	
	String order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	
	Drawing patr = sh.createDrawingPatriarch();
	
	String sTmp = "";
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.15.GB.1514")+"_"+svr_grp+"_"+job_work+"_"+order_ymd+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("시작일시");
	title.createCell(++iTmp).setCellValue("종료일시");
	title.createCell(++iTmp).setCellValue("경과시간");
	title.createCell(++iTmp).setCellValue("평균수행");
	
	title.createCell(++iTmp).setCellValue("작업서버");
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("선행그룹");
	title.createCell(++iTmp).setCellValue("작업ID");
	title.createCell(++iTmp).setCellValue("선행작업");
	title.createCell(++iTmp).setCellValue("작업명");
	title.createCell(++iTmp).setCellValue("작업구분");
	
	title.createCell(++iTmp).setCellValue("실행계정");
	title.createCell(++iTmp).setCellValue("실행경로");
	title.createCell(++iTmp).setCellValue("실행명령어");
	title.createCell(++iTmp).setCellValue("실행인수");
	title.createCell(++iTmp).setCellValue("Input String");
	title.createCell(++iTmp).setCellValue("Success String");
	title.createCell(++iTmp).setCellValue("Error String");
	title.createCell(++iTmp).setCellValue("작업상세");
	title.createCell(++iTmp).setCellValue("오류상세");
	
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	
	List<JobBean> actJobList		= (List)req.getAttribute("actJobList");
	List<JobBean> actJobLkList		= (List)req.getAttribute("actJobLkList");
	List<JobBean> planActLkList		= (List)req.getAttribute("planActLkList");
	Map<String,String> mLk = new HashMap<String,String>();
	for(int i=0; actJobLkList!=null && i<actJobLkList.size(); i++){
		JobBean bean = actJobLkList.get(i);
		String job_id = CommonUtil.isNull(bean.getJob_id());
		String s = CommonUtil.isNull(bean.getIn_job_id())
					+" ("+CommonUtil.getMessage("JOB.IN_OPT."+bean.getIn_opt())
					+"|"+CommonUtil.getMessage("JOB.IN_RET."+bean.getIn_ret())+")"
					;
		if(mLk.containsKey(job_id)) mLk.put(job_id,mLk.get(job_id)+"\n"+s);
		else mLk.put(job_id,s);
		
	}
	Map<String,String> mLk_g = new HashMap<String,String>();
	for(int i=0; planActLkList!=null && i<planActLkList.size(); i++){
		JobBean bean = planActLkList.get(i);
		if(!"-".equals(CommonUtil.isNull(bean.getIn_cmd_node())) && !"".equals(CommonUtil.isNull(bean.getIn_job_grp()))){
			String node_grp = CommonUtil.isNull(bean.getCmd_node())+CommonUtil.isNull(bean.getJob_grp());
			String in_node_grp = CommonUtil.isNull(bean.getIn_cmd_node())+CommonUtil.isNull(bean.getIn_job_grp());
			
			String s = CommonUtil.isNull(bean.getIn_cmd_node())+" ("+CommonUtil.isNull(bean.getIn_job_grp())+")";
			if(mLk_g.containsKey(node_grp)) mLk_g.put(node_grp,mLk.get(in_node_grp)+"\n"+s);
			else mLk_g.put(node_grp,s);
		}
	}
	
	String sTmp_n = "";
	String sTmp_ng = "";
	for(int i=0; actJobList!=null && i<actJobList.size(); i++){
		JobBean bean = actJobList.get(i);
		String job_id = CommonUtil.isNull(bean.getJob_id());
		
		Row row = sh.createRow(i+1);
		
		iTmp = -1;
		
		String cmd_node = CommonUtil.isNull(bean.getCmd_node());
		String node_grp = CommonUtil.isNull(bean.getCmd_node())+CommonUtil.isNull(bean.getJob_grp());
		String job_grp = CommonUtil.isNull(bean.getJob_grp());
		String in_job_grp = "";
		
		if(sTmp_ng.equals(node_grp)) job_grp = "";
		else{
			sTmp_ng = node_grp;
			in_job_grp = CommonUtil.isNull(mLk_g.get(node_grp));
		}
		
		if(sTmp_n.equals(cmd_node)) cmd_node = "";
		else sTmp_n = cmd_node;
		
		String avg_sec_nm = "";
		if(!"".equals(CommonUtil.isNull(bean.getAvg_sec()))){
			avg_sec_nm = CommonUtil.getTimeFormat(Integer.parseInt(bean.getAvg_sec()));
		}
	
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getStart_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getEnd_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDiffTime(bean.getStart_date(),bean.getEnd_date()));
		row.createCell(++iTmp).setCellValue(avg_sec_nm);
		
		row.createCell(++iTmp).setCellValue(cmd_node);
		row.createCell(++iTmp).setCellValue(job_grp); 
		row.createCell(++iTmp).setCellValue(in_job_grp); 
		row.createCell(++iTmp).setCellValue(job_id);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(mLk.get(job_id)));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("JOB.GB."+bean.getJob_gb()+".E"));
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_owner()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_path()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getCmd()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getCmd_param()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_input()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_suc()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_err()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getJob_desc()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getErr_desc()));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
		
	}
	
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1514_D_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	String job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	
	String order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	
	Drawing patr = sh.createDrawingPatriarch();
	
	String sTmp = "";
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.15.GB.1514_D")+"_"+svr_grp+"_"+job_work+"_"+order_ymd+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("시작일시");
	title.createCell(++iTmp).setCellValue("종료일시");
	title.createCell(++iTmp).setCellValue("경과시간");
	title.createCell(++iTmp).setCellValue("평균수행");
	
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("작업ID");
	title.createCell(++iTmp).setCellValue("선행작업");
	title.createCell(++iTmp).setCellValue("작업명");
	title.createCell(++iTmp).setCellValue("작업구분");
	
	title.createCell(++iTmp).setCellValue("작업서버");
	title.createCell(++iTmp).setCellValue("실행계정");
	title.createCell(++iTmp).setCellValue("실행경로");
	title.createCell(++iTmp).setCellValue("실행명령어");
	title.createCell(++iTmp).setCellValue("실행인수");
	title.createCell(++iTmp).setCellValue("Input String");
	title.createCell(++iTmp).setCellValue("Success String");
	title.createCell(++iTmp).setCellValue("Error String");
	title.createCell(++iTmp).setCellValue("작업상세");
	title.createCell(++iTmp).setCellValue("오류상세");
	
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	
	List<JobBean> actJobList		= (List)req.getAttribute("actJobList");
	List<JobBean> actJobLkList		= (List)req.getAttribute("actJobLkList");
	Map<String,String> mLk = new HashMap<String,String>();
	for(int i=0; actJobLkList!=null && i<actJobLkList.size(); i++){
		JobBean bean = actJobLkList.get(i);
		String job_id = CommonUtil.isNull(bean.getJob_id());
		String s = CommonUtil.isNull(bean.getIn_job_id())
					+" ("+CommonUtil.getMessage("JOB.IN_OPT."+bean.getIn_opt())
					+"|"+CommonUtil.getMessage("JOB.IN_RET."+bean.getIn_ret())+")"
					;
		if(mLk.containsKey(job_id)) mLk.put(job_id,mLk.get(job_id)+"\n"+s);
		else mLk.put(job_id,s);
		
	}
	for(int i=0; actJobList!=null && i<actJobList.size(); i++){
		JobBean bean = actJobList.get(i);
		String job_id = CommonUtil.isNull(bean.getJob_id());
		
		Row row = sh.createRow(i+1);
		
		iTmp = -1;
		
		String avg_sec_nm = "";
		if(!"".equals(CommonUtil.isNull(bean.getAvg_sec()))){
			avg_sec_nm = CommonUtil.getTimeFormat(Integer.parseInt(bean.getAvg_sec()));
		}
	
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getStart_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getEnd_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDiffTime(bean.getStart_date(),bean.getEnd_date()));
		row.createCell(++iTmp).setCellValue(avg_sec_nm);
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_grp())); 
		row.createCell(++iTmp).setCellValue(job_id);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(mLk.get(job_id)));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("JOB.GB."+bean.getJob_gb()+".E"));
		
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_node()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_owner()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_path()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getCmd()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getCmd_param()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_input()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_suc()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getStr_err()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getJob_desc()));
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getErr_desc()));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1516_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	String excels = CommonUtil.toHtmlDec((String)paramMap.get("excels"));
	
	net.sf.json.JSONArray jObjs = net.sf.json.JSONArray.fromObject(excels);
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.15.GB.1516")+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("기준일");
	title.createCell(++iTmp).setCellValue("요일");
	title.createCell(++iTmp).setCellValue("Total");
	title.createCell(++iTmp).setCellValue("Wait");
	title.createCell(++iTmp).setCellValue("Running");
	title.createCell(++iTmp).setCellValue("Error");
	title.createCell(++iTmp).setCellValue("Success");
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	
	for(int i=0; jObjs!=null && i<jObjs.size(); i++){
		
		Row row = sh.createRow(i+1);
		
		iTmp = -1;
		
		row.createCell(++iTmp).setCellValue(jObjs.getJSONObject(i).getString("order_ymd"));
		row.createCell(++iTmp).setCellValue(jObjs.getJSONObject(i).getString("week"));
		row.createCell(++iTmp).setCellValue(CommonUtil.comma(jObjs.getJSONObject(i).getString("t")));
		row.createCell(++iTmp).setCellValue(CommonUtil.comma(jObjs.getJSONObject(i).getString("w")));
		row.createCell(++iTmp).setCellValue(CommonUtil.comma(jObjs.getJSONObject(i).getString("r")));
		row.createCell(++iTmp).setCellValue(CommonUtil.comma(jObjs.getJSONObject(i).getString("s")));
		row.createCell(++iTmp).setCellValue(CommonUtil.comma(jObjs.getJSONObject(i).getString("e")));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1702_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	List<JobBean> chkNodeItemList		= (List)req.getAttribute("chkNodeItemList");
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.17.GB.1702")+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("기준일");
	title.createCell(++iTmp).setCellValue("업무그룹");
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("작업서버");
	title.createCell(++iTmp).setCellValue("시작시간");
	title.createCell(++iTmp).setCellValue("점검");
	title.createCell(++iTmp).setCellValue("작업ID");
	title.createCell(++iTmp).setCellValue("작업명");
	title.createCell(++iTmp).setCellValue("체크일시");
	title.createCell(++iTmp).setCellValue("점검결과");
	title.createCell(++iTmp).setCellValue("점검내용");
	title.createCell(++iTmp).setCellValue("점검자");
	title.createCell(++iTmp).setCellValue("점검일시");
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	for(int i=0; chkNodeItemList!=null && i<chkNodeItemList.size(); i++){
		JobBean bean = chkNodeItemList.get(i);
		Row row = sh.createRow(i+1);
		
		String sched_time = "";
		if(!"".equals(CommonUtil.isNull(bean.getSched_time_h()))){
			sched_time = bean.getSched_time_h()+":"+bean.getSched_time_m();
		}
		
		String sysout = CommonUtil.getSysoutOnly(bean.getSysout());
		
		iTmp = -1;
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getOrder_ymd()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_work_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_grp()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_node()));
		row.createCell(++iTmp).setCellValue(sched_time);
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getChk_yn()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_id()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getEnd_date()));
		row.createCell(++iTmp).setCellValue(sysout);
		row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getChk_content()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUdt_user_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getUdt_date()));
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1802_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	List<JobBean> chkSysNodeItemList		= (List)req.getAttribute("chkSysNodeItemList");
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.18.GB.1802")+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("상태");
	title.createCell(++iTmp).setCellValue("Check Date");
	title.createCell(++iTmp).setCellValue("서버");
	title.createCell(++iTmp).setCellValue("업무그룹");
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("중요도");
	title.createCell(++iTmp).setCellValue("작업명");
	title.createCell(++iTmp).setCellValue("Owner");
	title.createCell(++iTmp).setCellValue("결과(주의/위험)");
	
	int title_num = 0;
	int title_size = 0;
// 	String str_title_num = "0,0";
	for( int i=0; i<chkSysNodeItemList.size(); i++ ){
		JobBean bean = chkSysNodeItemList.get(i);
		String chk_content = CommonUtil.isNull(bean.getChk_content());

		if(!"".equals(chk_content) && "OU".equals(CommonUtil.isNull(bean.getJob_gb())) 
				&& !"03".equals(CommonUtil.isNull(bean.getChk_status())) 
				&& !"10".equals(CommonUtil.isNull(bean.getChk_status())) ){
			net.sf.json.JSONObject _jObj = net.sf.json.JSONObject.fromObject(chk_content);
			if( !CommonUtil.isNull(_jObj.get("LAMP")).equals("") ) {
				if(title_size <  _jObj.size()) {
					title_size = _jObj.size();
					title_num = i;
				}
			}
		}
	}
	
	ArrayList titleList = new ArrayList();
	JobBean bean = chkSysNodeItemList.get(title_num);
	String chk_content = CommonUtil.isNull(bean.getChk_content());
	net.sf.json.JSONObject _jObj = net.sf.json.JSONObject.fromObject(chk_content);
    Iterator iterator = _jObj.keys();
    while(iterator.hasNext())
    {
        String titleContent = iterator.next().toString();
    	if(!titleContent.equals("LAMP")) {
	        title.createCell(++iTmp).setCellValue(titleContent);
	        titleList.add(titleContent);
    	}
    }
    
    for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
    
	//내용
	for(int i=0; chkSysNodeItemList!=null && i<chkSysNodeItemList.size(); i++){
		bean = chkSysNodeItemList.get(i);
		Row row = sh.createRow(i+1);
		
		chk_content = CommonUtil.isNull(bean.getChk_content());
		if(!"".equals(chk_content) && !chk_content.contains("LAMP") && "OU".equals(CommonUtil.isNull(bean.getJob_gb())) 
				&& !"03".equals(CommonUtil.isNull(bean.getChk_status())) && !"10".equals(CommonUtil.isNull(bean.getChk_status())) ){
			_jObj = net.sf.json.JSONObject.fromObject(chk_content);
			String chk_u = CommonUtil.isNull(_jObj.get("U"));
			String chk_g = CommonUtil.isNull(_jObj.get("G"));
			String chk_v = CommonUtil.isNull(_jObj.get("V"));
			String chk_w = CommonUtil.isNull(_jObj.get("W"));
			String chk_c = CommonUtil.isNull(_jObj.get("C"));
			
			chk_content = chk_v +chk_u+ " ("+chk_w+"/"+chk_c+")";
		}
		
		iTmp = -1;
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("CHK_L.STATUS.GB."+CommonUtil.isNull(bean.getChk_status())));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getIns_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_node()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_work_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_grp()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_class()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_owner()));
		if(chk_content.contains("LAMP")) {
			row.createCell(++iTmp).setCellValue("");
			for(int j=0; j<titleList.size(); j++) {
				_jObj = net.sf.json.JSONObject.fromObject(chk_content);
				row.createCell(++iTmp).setCellValue( CommonUtil.isNull(_jObj.get(titleList.get(j))) );
			}

		} else {
			row.createCell(++iTmp).setCellValue(chk_content);
		}
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1803_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception{
	
	List<JobBean> chkSysNodeItemList		= (List)req.getAttribute("chkSysNodeItemList");
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.18.GB.1803")+".xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	Row title = sh.createRow(0);
	int iTmp = -1;
	
	title.createCell(++iTmp).setCellValue("상태");
	title.createCell(++iTmp).setCellValue("Check Date");
	title.createCell(++iTmp).setCellValue("서버");
	title.createCell(++iTmp).setCellValue("업무그룹");
	title.createCell(++iTmp).setCellValue("작업그룹");
	title.createCell(++iTmp).setCellValue("중요도");
	title.createCell(++iTmp).setCellValue("작업명");
	title.createCell(++iTmp).setCellValue("Owner");
	
	List<String> cols = new ArrayList<String>();
	List<Map<String,String>> colVals = new ArrayList<Map<String,String>>();
	for(int i=0; chkSysNodeItemList!=null && i<chkSysNodeItemList.size(); i++){
		JobBean bean = chkSysNodeItemList.get(i);
		
		String chk_status = CommonUtil.isNull(bean.getChk_status());
		
		colVals.add(new HashMap<String,String>());
		if("04".equals(chk_status)){
			net.sf.json.JSONObject _jObj = net.sf.json.JSONObject.fromObject(bean.getChk_content());
			List<String> keys = CommonUtil.getKeys(_jObj.keySet());
			for(int n=0;n<keys.size();n++){
				String key = keys.get(n);
				if( !cols.contains(key) ) cols.add(key);
				colVals.get(i).put(key,CommonUtil.isNull(_jObj.get(key)));
			}
		}
	}
	for(int n=0;n<cols.size();n++){
		title.createCell(++iTmp).setCellValue(cols.get(n));
	}
	
	for(int i=0;i<=iTmp;i++){
		title.getCell(i).setCellStyle(csTitle);
	}
	for(int i=0; chkSysNodeItemList!=null && i<chkSysNodeItemList.size(); i++){
		JobBean bean = chkSysNodeItemList.get(i);
		Row row = sh.createRow(i+1);
		
		iTmp = -1;
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("CHK_L.STATUS.GB."+CommonUtil.isNull(bean.getChk_status())));
		row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1,bean.getIns_date()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_node()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_work_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_grp()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_class()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_nm()));
		row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCmd_owner()));
		
		for(int n=0;n<cols.size();n++){
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(colVals.get(i).get(cols.get(n))));
		}
		
		for(int j=0;j<=iTmp;j++){
			row.getCell(j).setCellStyle(cs);
		}
	}
	for(int i=0;i<=iTmp;i++){
		sh.autoSizeColumn(i);
		try{
			sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
		}catch(Exception e){}
	}
	
}
private void c1803_excel_r(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap
							,Workbook wb, CellStyle cs, CellStyle csTitle) throws Exception{
	
	List<JobBean> chkSysNodeItemList		= (List)req.getAttribute("chkSysNodeItemList");
	
	String job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	List<String> cmd_nodes = CommonUtil.toArrayList(CommonUtil.isNull(paramMap.get("s_cmd_nodes")).split(","));
	
	String file_name = CommonUtil.getMessage("CATEGORY.GB.18.GB.1803")+"_보고서.xlsx";
	if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
		res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
	}else{
		res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
	}
	
	int iTmp = -1;
	for(int n=0; chkSysNodeItemList!=null && n<chkSysNodeItemList.size(); n++){
		JobBean bean = chkSysNodeItemList.get(n);
		
		String chk_content = CommonUtil.isNull(bean.getChk_content());
		String chk_status = CommonUtil.isNull(bean.getChk_status());
		String cmd_node = CommonUtil.isNull(bean.getCmd_node());
		
		if(!"04".equals(chk_status)) continue;
		if(!cmd_nodes.contains(cmd_node)) continue;
		
		Sheet sh = wb.createSheet(cmd_node);sh.setForceFormulaRecalculation(false);
		
		Row title = sh.createRow(0);
		iTmp = -1;
		
		title.createCell(++iTmp).setCellValue("Check 항목");
		title.createCell(++iTmp).setCellValue("점검 및 권고 값");
		title.createCell(++iTmp).setCellValue("설정 값");
		title.createCell(++iTmp).setCellValue("정상유무");
		title.createCell(++iTmp).setCellValue("비고");
		
		for(int j=0;j<=iTmp;j++){
			title.getCell(j).setCellStyle(csTitle);
		}
		
		com.google.gson.JsonObject jObj = new com.google.gson.JsonParser().parse(chk_content).getAsJsonObject();
		List<String> keys = CommonUtil.getKeys(jObj.keySet());
		for(int i=0;i<keys.size();i++){
			String key = keys.get(i);
			
			String[] aTmp = jObj.get(key).getAsString().split("[!]",3);
			if(aTmp.length<3) continue;
			
			Row row = sh.createRow(i+1);
			
			iTmp = -1;
			row.createCell(++iTmp).setCellValue(key);
			row.createCell(++iTmp).setCellValue(aTmp[1]);
			row.createCell(++iTmp).setCellValue(aTmp[2]);
			row.createCell(++iTmp).setCellValue(aTmp[0]);
			row.createCell(++iTmp).setCellValue("");
			
			for(int j=0;j<=iTmp;j++){
				row.getCell(j).setCellStyle(cs);
			}
		}
		
		for(int i=0;i<=iTmp;i++){
			sh.autoSizeColumn(i);
			try{
				sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
			}catch(Exception e){}
		}
	}
	
}

	private void c1804_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap, Sheet sh,
			CellStyle cs, CellStyle csTitle) throws Exception {

		List<JobBean> chkSysNodeReportList = (List) req.getAttribute("chkSysNodeReportList");

		String file_name = CommonUtil.getMessage("CATEGORY.GB.18.GB.1804") + ".xlsx";
		if (USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")) {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + java.net.URLEncoder.encode(file_name, "UTF-8").replaceAll("\\+", "%20"));
		} else {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
		}

		Row title = sh.createRow(0);
		int iTmp = -1;

		title.createCell(++iTmp).setCellValue("시스템구분");
		title.createCell(++iTmp).setCellValue("카테고리");
		title.createCell(++iTmp).setCellValue("업무그룹");
		title.createCell(++iTmp).setCellValue("전체");
		title.createCell(++iTmp).setCellValue("정상");
		title.createCell(++iTmp).setCellValue("주의");
		title.createCell(++iTmp).setCellValue("오류");
		title.createCell(++iTmp).setCellValue("비정상");
		title.createCell(++iTmp).setCellValue("체크오류");
		title.createCell(++iTmp).setCellValue("위험");

		for (int i = 0; i <= iTmp; i++) {
			title.getCell(i).setCellStyle(csTitle);
		}
		

		StringBuilder sb = new StringBuilder();
		String system_gb = "";
		int i2 = 0;
		
		int sum_total 		= 0;
		int sum_ok 			= 0;
		int sum_caution 	= 0;
		int sum_nok 		= 0;
		int sum_chk_error 	= 0;
		int sum_danger		= 0;
		int sum_error		= 0;
		for (int i = 0; chkSysNodeReportList != null && i < chkSysNodeReportList.size(); i++) {
			JobBean bean = chkSysNodeReportList.get(i);
			Row row = sh.createRow(++i2);

			int cnt_error = 0;

			if(system_gb.equals("")) {
				system_gb = CommonUtil.isNull(bean.getSystem_gb());
			}
			
			if(!system_gb.equals(CommonUtil.isNull(bean.getSystem_gb()))) {
				iTmp = -1;
				row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("SVR.SYS.GB."+system_gb));
				row.createCell(++iTmp).setCellValue("");
				row.createCell(++iTmp).setCellValue("Total");
				
				row.createCell(++iTmp).setCellValue(sum_total);
				row.createCell(++iTmp).setCellValue(sum_ok);
				row.createCell(++iTmp).setCellValue(sum_caution);
				row.createCell(++iTmp).setCellValue(sum_error);
				row.createCell(++iTmp).setCellValue(sum_nok);
				row.createCell(++iTmp).setCellValue(sum_chk_error);
				row.createCell(++iTmp).setCellValue(sum_danger);
				
				system_gb = CommonUtil.isNull(bean.getSystem_gb());
				
				sum_total 		= 0;
				sum_ok 			= 0;
				sum_caution 	= 0;
				sum_nok 		= 0;
				sum_chk_error 	= 0;
				sum_danger		= 0;
				sum_error		= 0;
				
				for (int j = 0; j <= iTmp; j++) {
					row.getCell(j).setCellStyle(cs);
				}
				row = sh.createRow(++i2);
			}
			
			iTmp = -1;
			row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("SVR.SYS.GB."+system_gb));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getCategory()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_work_nm()));
			
			row.createCell(++iTmp).setCellValue(Integer.parseInt(CommonUtil.isNull(bean.getCnt_total(), "0")));
			
			row.createCell(++iTmp).setCellValue(Integer.parseInt(CommonUtil.isNull(bean.getCnt_ok(), "0")));
			row.createCell(++iTmp).setCellValue(Integer.parseInt(CommonUtil.isNull(bean.getCnt_caution(), "0")));
			
			cnt_error		+= Integer.parseInt(CommonUtil.isNull(bean.getCnt_nok(), "0"));
			cnt_error		+= Integer.parseInt(CommonUtil.isNull(bean.getCnt_chk_error(), "0"));
			cnt_error		+= Integer.parseInt(CommonUtil.isNull(bean.getCnt_danger(), "0"));
			
			row.createCell(++iTmp).setCellValue(cnt_error);
			row.createCell(++iTmp).setCellValue(Integer.parseInt(CommonUtil.isNull(bean.getCnt_nok(), "0")));
			row.createCell(++iTmp).setCellValue(Integer.parseInt(CommonUtil.isNull(bean.getCnt_chk_error(), "0")));
			row.createCell(++iTmp).setCellValue(Integer.parseInt(CommonUtil.isNull(bean.getCnt_danger(), "0")));
			
			sum_total 		+= Integer.parseInt(CommonUtil.isNull(bean.getCnt_total(), "0"));
			sum_ok 			+= Integer.parseInt(CommonUtil.isNull(bean.getCnt_ok(), "0"));
			sum_caution 	+= Integer.parseInt(CommonUtil.isNull(bean.getCnt_caution(), "0"));
			sum_nok			+= Integer.parseInt(CommonUtil.isNull(bean.getCnt_nok(), "0"));
			sum_chk_error	+= Integer.parseInt(CommonUtil.isNull(bean.getCnt_chk_error(), "0"));
			sum_danger		+= Integer.parseInt(CommonUtil.isNull(bean.getCnt_danger(), "0"));
			sum_error 		+= cnt_error;
			
			for (int j = 0; j <= iTmp; j++) {
				row.getCell(j).setCellStyle(cs);
			}
		}
		
		iTmp = -1;
		Row row = sh.createRow(++i2);
		row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("SVR.SYS.GB."+system_gb));
		row.createCell(++iTmp).setCellValue("");
		row.createCell(++iTmp).setCellValue("Total");
		
		row.createCell(++iTmp).setCellValue(sum_total);
		
		row.createCell(++iTmp).setCellValue(sum_ok);
		row.createCell(++iTmp).setCellValue(sum_caution);
		row.createCell(++iTmp).setCellValue(sum_error);
		row.createCell(++iTmp).setCellValue(sum_nok);
		row.createCell(++iTmp).setCellValue(sum_chk_error);
		row.createCell(++iTmp).setCellValue(sum_danger);

		for (int j = 0; j <= iTmp; j++) {
			row.getCell(j).setCellStyle(cs);
		}
		
		for (int i = 0; i <= iTmp; i++) {
			sh.autoSizeColumn(i);
			try {
				sh.setColumnWidth(i, sh.getColumnWidth(i) + 700);
			} catch (Exception e) {
			}
		}

	}
	//

	private void a0301_excel_sample(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap,
			Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception {

		String c_gb = CommonUtil.isNull(paramMap.get("c_gb"));
		
		//업무구분 select 목록
		List<CommonBean> workMenuList = (List)req.getAttribute("workMenuList");
		
		String work_gb_nm_array = "";
		String work_gb_id_array = "";
		for(int i = 0; workMenuList != null & i < workMenuList.size(); i++) {
			CommonBean workMenuBean = workMenuList.get(i);
			
			String work_gb_nm 	= CommonUtil.isNull(workMenuBean.getWork_gb_nm());
			String work_gb_id	= CommonUtil.isNull(workMenuBean.getWork_gb_id());
			String use_yn		= CommonUtil.isNull(workMenuBean.getUse_yn());
			if( "Y".equals(use_yn)){
				if(!work_gb_nm_array.equals("")) work_gb_nm_array += ","; 
				work_gb_nm_array += work_gb_nm;
				if(!work_gb_id_array.equals("")) work_gb_id_array += ","; 
				work_gb_id_array += work_gb_id;
			}
		}
		
		String[] wGB = work_gb_id_array.split(",");
		String[] wGN = work_gb_nm_array.split(",");
		
		//시스템구분 목록
		List<CommonBean> systemMenuList = (List)req.getAttribute("systemMenuList");
		
		String system_gb_nm_array = "";
		String system_gb_id_array = "";
		String s_svr_grp_nm = "" ;
		for(int i = 0; systemMenuList != null & i < systemMenuList.size(); i++) {
			CommonBean systemMenuBean = systemMenuList.get(i);
			
			String system_gb_nm 	= CommonUtil.isNull(systemMenuBean.getSystem_gb_nm());
			String system_gb_id		= CommonUtil.isNull(systemMenuBean.getSystem_gb_id());
			String use_yn			= CommonUtil.isNull(systemMenuBean.getUse_yn());
			
			if( "Y".equals(use_yn)){
				if(!system_gb_nm_array.equals("")) system_gb_nm_array += ","; 
				system_gb_nm_array += system_gb_nm;
				if(!system_gb_id_array.equals("")) system_gb_id_array += ","; 
				system_gb_id_array += system_gb_id;
			}
			
		}
		
		String[] sGN = system_gb_nm_array.split(",");
		String[] aGrp = system_gb_id_array.split(",");  // (servlet.xml → DB)

		Drawing patr = sh.createDrawingPatriarch();

		String file_name = "ExcelInportSample_" + c_gb + ".xlsx";
		if (USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")) {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + java.net.URLEncoder.encode(file_name, "UTF-8").replaceAll("\\+", "%20"));
		} else {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
		}

		Row title = sh.createRow(0);
		int iTmp = -1;

		if ("CMD_NODE".equals(c_gb)) {
			title.createCell(++iTmp).setCellValue("서버");
			title.createCell(++iTmp).setCellValue("업무");
			title.createCell(++iTmp).setCellValue("IP");
			title.createCell(++iTmp).setCellValue("Port");
			title.createCell(++iTmp).setCellValue("Owner");

			title.createCell(++iTmp).setCellValue("OS");
			title.getCell(iTmp)
					.setCellComment(patr.createCellComment(new XSSFClientAnchor(0, 0, 0, 0, (short) (iTmp + 1), 3,
							(short) (iTmp + 4), 3 + CommonUtil.getMessage("SVR.OS.GB").split(",").length + 2)));
			title.getCell(iTmp).getCellComment()
					.setString(new XSSFRichTextString(CommonUtil.getMessage("SVR.OS.GB").replaceAll(",", "\n")));

			title.createCell(++iTmp).setCellValue("시스템구분");
			title.getCell(iTmp)
					.setCellComment(patr.createCellComment(new XSSFClientAnchor(0, 0, 0, 0, (short) (iTmp + 1), 3,
							(short) (iTmp + 4), 3 + CommonUtil.getMessage("SVR.SYS.GB").split(",").length + 2)));
			title.getCell(iTmp).getCellComment()
					.setString(new XSSFRichTextString(CommonUtil.getMessage("SVR.SYS.GB").replaceAll(",", "\n")));

			title.createCell(++iTmp).setCellValue("업무구분");
			title.getCell(iTmp)
					.setCellComment(patr.createCellComment(new XSSFClientAnchor(0, 0, 0, 0, (short) (iTmp + 1), 3,
							(short) (iTmp + 4), 3 + CommonUtil.getMessage("SVR.WORK.GB").split(",").length + 2)));
			title.getCell(iTmp).getCellComment()
					.setString(new XSSFRichTextString(CommonUtil.getMessage("SVR.WORK.GB").replaceAll(",", "\n")));

			title.createCell(++iTmp).setCellValue("Job Owners");
			title.createCell(++iTmp).setCellValue("Agent 서버명");
			title.createCell(++iTmp).setCellValue("Agent IP");
			title.createCell(++iTmp).setCellValue("Round Robin");
			title.createCell(++iTmp).setCellValue("비교서버");
// 			title.createCell(++iTmp).setCellValue("파일전송 경로");
			title.createCell(++iTmp).setCellValue("정렬");
		}

		for (int i = 0; i <= iTmp; i++) {
			title.getCell(i).setCellStyle(csTitle);
		}

		Row row = sh.createRow(1);
		iTmp = -1;
		if ("CMD_NODE".equals(c_gb)) {
			row.createCell(++iTmp).setCellValue("svr01");
			row.createCell(++iTmp).setCellValue("테스트서버");
			row.createCell(++iTmp).setCellValue("127.0.0.1");
			row.createCell(++iTmp).setCellValue("17081");
			row.createCell(++iTmp).setCellValue("ezra");
			row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("SVR.OS.GB").split(",")[0]);
// 			row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("SVR.SYS.GB").split(",")[0]);
			row.createCell(++iTmp).setCellValue(system_gb_id_array.split(",")[0]);
// 			row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("SVR.WORK.GB").split(",")[0]);
			row.createCell(++iTmp).setCellValue(work_gb_id_array.split(",")[0]);
			row.createCell(++iTmp).setCellValue("ezra");
			row.createCell(++iTmp).setCellValue("ezra_svr");
			row.createCell(++iTmp).setCellValue("127.0.0.1");
			row.createCell(++iTmp).setCellValue("");
			row.createCell(++iTmp).setCellValue("");
// 			row.createCell(++iTmp).setCellValue("");
			row.createCell(++iTmp).setCellValue("1");
		}

		for (int j = 0; j <= iTmp; j++) {
			row.getCell(j).setCellStyle(cs);
		}

		for (int i = 0; i <= iTmp; i++) {
			sh.autoSizeColumn(i);
			try {
				sh.setColumnWidth(i, sh.getColumnWidth(i) + 700);
			} catch (Exception e) {
			}
		}

	}

	private void a0301_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap, Sheet sh,
			CellStyle cs, CellStyle csTitle) throws Exception {

		String c_gb = CommonUtil.isNull(paramMap.get("s_c_gb"));

		Drawing patr = sh.createDrawingPatriarch();

		String file_name = "ExcelExport_" + c_gb + ".xlsx";
		if (USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")) {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + java.net.URLEncoder.encode(file_name, "UTF-8").replaceAll("\\+", "%20"));
		} else {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
		}

		Row title = sh.createRow(0);
		int iTmp = -1;

		if ("CMD_NODE".equals(c_gb)) {
			title.createCell(++iTmp).setCellValue("서버");
			title.createCell(++iTmp).setCellValue("업무");
			title.createCell(++iTmp).setCellValue("IP");
			title.createCell(++iTmp).setCellValue("Port");
			title.createCell(++iTmp).setCellValue("Owner");

			title.createCell(++iTmp).setCellValue("OS");
			title.getCell(iTmp)
					.setCellComment(patr.createCellComment(new XSSFClientAnchor(0, 0, 0, 0, (short) (iTmp + 1), 3,
							(short) (iTmp + 4), 3 + CommonUtil.getMessage("SVR.OS.GB").split(",").length + 2)));
			title.getCell(iTmp).getCellComment()
					.setString(new XSSFRichTextString(CommonUtil.getMessage("SVR.OS.GB").replaceAll(",", "\n")));

			title.createCell(++iTmp).setCellValue("시스템구분");
			title.getCell(iTmp)
					.setCellComment(patr.createCellComment(new XSSFClientAnchor(0, 0, 0, 0, (short) (iTmp + 1), 3,
							(short) (iTmp + 4), 3 + CommonUtil.getMessage("SVR.SYS.GB").split(",").length + 2)));
			title.getCell(iTmp).getCellComment()
					.setString(new XSSFRichTextString(CommonUtil.getMessage("SVR.SYS.GB").replaceAll(",", "\n")));

			title.createCell(++iTmp).setCellValue("업무구분");
			title.getCell(iTmp)
					.setCellComment(patr.createCellComment(new XSSFClientAnchor(0, 0, 0, 0, (short) (iTmp + 1), 3,
							(short) (iTmp + 4), 3 + CommonUtil.getMessage("SVR.WORK.GB").split(",").length + 2)));
			title.getCell(iTmp).getCellComment()
					.setString(new XSSFRichTextString(CommonUtil.getMessage("SVR.WORK.GB").replaceAll(",", "\n")));

			title.createCell(++iTmp).setCellValue("Job Owners");
			title.createCell(++iTmp).setCellValue("Agent 서버명");
			title.createCell(++iTmp).setCellValue("Agent IP");
			title.createCell(++iTmp).setCellValue("Round Robin");
			title.createCell(++iTmp).setCellValue("비교서버");
			title.createCell(++iTmp).setCellValue("파일전송 경로");
			title.createCell(++iTmp).setCellValue("정렬");
		}

		for (int i = 0; i <= iTmp; i++) {
			title.getCell(i).setCellStyle(csTitle);
		}

		List<CommonBean> customCodeList = (List) req.getAttribute("customCodeList");
		for (int i = 0; customCodeList != null && i < customCodeList.size(); i++) {
			CommonBean bean = customCodeList.get(i);

			Row row = sh.createRow(i + 1);

			iTmp = -1;

			if ("CMD_NODE".equals(c_gb)) {
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_cd()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_nm()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_1()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_2()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_3()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_4()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_5()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_6()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_7()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_91()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_92()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_9()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_8()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getDir_nm()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getSort()));

			}

			for (int j = 0; j <= iTmp; j++) {
				row.getCell(j).setCellStyle(cs);
			}
		}

		for (int i = 0; i <= iTmp; i++) {
			sh.autoSizeColumn(i);
			try {
				sh.setColumnWidth(i, sh.getColumnWidth(i) + 700);
			} catch (Exception e) {
			}
		}

	}

	private void a1201_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap, Sheet sh,
			CellStyle cs, CellStyle csTitle) throws Exception {

		String file_name = "쿼리결과.xlsx";
		if (USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")) {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + java.net.URLEncoder.encode(file_name, "UTF-8").replaceAll("\\+", "%20"));
		} else {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
		}

		String db_cd = CommonUtil.isNull(paramMap.get("db_cd"));
		String sql = CommonUtil.toHtmlDec(CommonUtil.isNull(paramMap.get("run_sql")));
		String limit_cnt = CommonUtil.isNull(paramMap.get("limit_cnt"), "0");

		MetaDbBean metaDbBean = CommonUtil.getMetaDbDetail(db_cd);

		Connection conn = null;

		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			conn = DbUtil.getConnection(metaDbBean.getDb_gb(), metaDbBean.getDb_url(),
					Integer.parseInt(metaDbBean.getDb_port()), metaDbBean.getDb_inst(), metaDbBean.getDb_user_id(),
					metaDbBean.getDb_user_pw(), metaDbBean.getDb_charset());

			ps = conn.prepareStatement(sql);
			rs = ps.executeQuery();

			ResultSetMetaData rsmd = rs.getMetaData();
			int colCnt = rsmd.getColumnCount();

			Row title = sh.createRow(0);
			for (int i = 1; i <= colCnt; i++) {
				title.createCell(i - 1).setCellValue(rsmd.getColumnName(i));
			}
			for (int i = 1; i <= colCnt; i++) {
				title.getCell(i - 1).setCellStyle(csTitle);
			}

			int cnt = 0;
			while (rs.next()) {
				Row row = sh.createRow(++cnt);

				for (int i = 1; i <= colCnt; i++) {
					row.createCell(i - 1).setCellValue(CommonUtil.toHtmlDec(rs.getString(i)));
				}

				for (int i = 1; i <= colCnt; i++) {
					row.getCell(i - 1).setCellStyle(cs);
				}
			}
			for (int i = 1; i <= colCnt; i++) {
				sh.autoSizeColumn(i - 1);
				try {
					sh.setColumnWidth(i - 1, sh.getColumnWidth(i - 1) + 700);
				} catch (Exception e) {
				}
			}

		} catch (Exception e) {

		} finally {
			try {
				if (rs != null)
					rs.close();
			} catch (Exception e) {
			}
			try {
				if (ps != null)
					ps.close();
			} catch (Exception e) {
			}
			try {
				if (conn != null)
					conn.close();
			} catch (Exception e) {
			}
		}

	}

	private void a2101_excel_sample(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap,
			Sheet sh, CellStyle cs, CellStyle csTitle) throws Exception {

		String os_gb = CommonUtil.isNull(paramMap.get("os_gb"));

		Drawing patr = sh.createDrawingPatriarch();

		String file_name = "ExcelInportSampleKM_" + os_gb + ".xlsx";
		if (USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")) {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + java.net.URLEncoder.encode(file_name, "UTF-8").replaceAll("\\+", "%20"));
		} else {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
		}

		Row title = sh.createRow(0);
		int iTmp = -1;

		title.createCell(++iTmp).setCellValue("구분\n(영문대문자)");
		title.createCell(++iTmp).setCellValue("그룹\n(영문대문자)");
		title.createCell(++iTmp).setCellValue("SCRIPT ID\n(영문대문자)");
		title.createCell(++iTmp).setCellValue("스크립트명");
		title.createCell(++iTmp).setCellValue("스크립트");
		title.createCell(++iTmp).setCellValue("스크립트설명");

		for (int i = 0; i <= iTmp; i++) {
			title.getCell(i).setCellStyle(csTitle);
		}

		Row row = sh.createRow(1);
		iTmp = -1;
		row.createCell(++iTmp).setCellValue("WAS");
		row.createCell(++iTmp).setCellValue("TOMCAT");
		row.createCell(++iTmp).setCellValue("TOMCAT_AIX_STOP_CHECK");
		row.createCell(++iTmp).setCellValue("톰캣(AIX) 종료체크");
		StringBuffer sb = new StringBuffer();
		sb.append("#!/bin/ksh");
		sb.append("\n");
		sb.append("\nPS_CNT=`ps -ef | grep tomcat | grep -v grep | wc -l`");
		sb.append("\nif [ $PS_CNT = 0 ] ; then");
		sb.append("\n echo \"Tomcat not running..\"");
		sb.append("\nelse");
		sb.append("\n echo \"Tomcat already running..[ cnt : $PS_CNT ]\"");
		sb.append("\n exit 1;");
		sb.append("\nfi");
		sb.append("\n");
		sb.append("\nexit 0;");
		sb.append("\n");
		row.createCell(++iTmp).setCellValue(sb.toString());

		for (int j = 0; j <= iTmp; j++) {
			row.getCell(j).setCellStyle(cs);
		}

		for (int i = 0; i <= iTmp; i++) {
			sh.autoSizeColumn(i);
			try {
				sh.setColumnWidth(i, sh.getColumnWidth(i) + 700);
			} catch (Exception e) {
			}
		}

	}

	private void a2101_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap, Sheet sh,
			CellStyle cs, CellStyle csTitle) throws Exception {

		String os_gb = CommonUtil.isNull(paramMap.get("s_os_gb"));

		Drawing patr = sh.createDrawingPatriarch();

		String file_name = "ExcelExportKM_" + os_gb + ".xlsx";
		if (USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")) {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + java.net.URLEncoder.encode(file_name, "UTF-8").replaceAll("\\+", "%20"));
		} else {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
		}

		Row title = sh.createRow(0);
		int iTmp = -1;

		title.createCell(++iTmp).setCellValue("구분\n(영문대문자)");
		title.createCell(++iTmp).setCellValue("그룹\n(영문대문자)");
		title.createCell(++iTmp).setCellValue("SCRIPT ID\n(영문대문자)");
		title.createCell(++iTmp).setCellValue("스크립트명");
		title.createCell(++iTmp).setCellValue("스크립트");
		title.createCell(++iTmp).setCellValue("스크립트설명");

		for (int i = 0; i <= iTmp; i++) {
			title.getCell(i).setCellStyle(csTitle);
		}

		List<KMBean> kmList = (List) req.getAttribute("kmList");
		for (int i = 0; kmList != null && i < kmList.size(); i++) {
			KMBean bean = kmList.get(i);

			Row row = sh.createRow(i + 1);

			iTmp = -1;

			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getSc_grp_m()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getSc_grp_s()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getSc_id()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getSc_nm()));
			row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getSc_content()));
			row.createCell(++iTmp).setCellValue(CommonUtil.toHtmlDec(bean.getSc_desc()));

			for (int j = 0; j <= iTmp; j++) {
				row.getCell(j).setCellStyle(cs);
			}
		}

		for (int i = 0; i <= iTmp; i++) {
			sh.autoSizeColumn(i);
			try {
				sh.setColumnWidth(i, sh.getColumnWidth(i) + 700);
			} catch (Exception e) {
			}
		}

	}
	//결재문서
	private void c0203_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap, Sheet sh,
			CellStyle cs, CellStyle csTitle) throws Exception {
		
		DocService docService = (DocService)CommonUtil.getSpringBean("docService");
		List<DocBean> approvalDocList = new ArrayList<DocBean>(); 

		approvalDocList.addAll(docService.dGetApprovalDocList(paramMap));

		String file_name = "ExcelExportApprovalDocList.xlsx" ;
		if (USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge")) {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + java.net.URLEncoder.encode(file_name, "UTF-8").replaceAll("\\+", "%20"));
		} else {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
		}

		Row title = sh.createRow(0);
		int iTmp = -1;

		title.createCell(++iTmp).setCellValue("문서번호");
		title.createCell(++iTmp).setCellValue("제목");
// 		title.createCell(++iTmp).setCellValue("작업내용");
// 		title.createCell(++iTmp).setCellValue("작업목록");
		title.createCell(++iTmp).setCellValue("문서구분");	
		title.createCell(++iTmp).setCellValue("결재상태");
		title.createCell(++iTmp).setCellValue("결재일시");
		title.createCell(++iTmp).setCellValue("결재자");
		title.createCell(++iTmp).setCellValue("기안일시");
		title.createCell(++iTmp).setCellValue("기안자");

		for (int i = 0; i <= iTmp; i++) {
			title.getCell(i).setCellStyle(csTitle);
		}
		for (int i = 0; approvalDocList != null && i < approvalDocList.size(); i++) {
			DocBean bean = approvalDocList.get(i);
			Row row = sh.createRow(i + 1);

			iTmp = -1;
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getDoc_cd()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getDoc_title()));
// 			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getDoc_content()));
// 			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_ids()));
			row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("DOC.GB."+bean.getDoc_gb()));
			row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("DOC.APPROVAL.STATE."+bean.getApproval_state()));
			row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1, bean.getApproval_date()));
			row.createCell(++iTmp).setCellValue("["+bean.getApproval_dept_nm()+"]["+bean.getApproval_duty_nm()+"] "+bean.getApproval_user_nm());
			row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1, bean.getReport_date()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull("["+bean.getDoc_dept_nm()+"]["+bean.getDoc_duty_nm()+"] "+bean.getDoc_user_nm()));
			
			for (int j = 0; j <= iTmp; j++) {
				row.getCell(j).setCellStyle(cs);
			}
		}
		for (int i = 0; i <= iTmp; i++) {
			sh.autoSizeColumn(i);
			try {
				sh.setColumnWidth(i, sh.getColumnWidth(i) + 1100);
			} catch (Exception e) {
			}
		}

	}
	//로그인이력
	private void a0105_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap, Sheet sh,
			CellStyle cs, CellStyle csTitle) throws Exception {
		
		UserService userService = (UserService) CommonUtil.getSpringBean("userService");
		List<UserBean> userList = new ArrayList<UserBean>();

		userList.addAll(userService.dGetUserLoginList(paramMap));

		String file_name = "ExcelExportUserLoginList.xlsx" ;
		if (USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge")) {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + java.net.URLEncoder.encode(file_name, "UTF-8").replaceAll("\\+", "%20"));
		} else {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
		}

		Row title = sh.createRow(0);
		int iTmp = -1;

		title.createCell(++iTmp).setCellValue("로그인일시");
		title.createCell(++iTmp).setCellValue("사용자");
		title.createCell(++iTmp).setCellValue("IP");

		for (int i = 0; i <= iTmp; i++) {
			title.getCell(i).setCellStyle(csTitle);
		}
		for (int i = 0; userList != null && i < userList.size(); i++) {
			UserBean bean = userList.get(i);
			Row row = sh.createRow(i + 1);

			iTmp = -1;
			row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1, bean.getIns_date()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_nm()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getIns_user_ip()));
	

			for (int j = 0; j <= iTmp; j++) {
				row.getCell(j).setCellStyle(cs);
			}
		}
		for (int i = 0; i <= iTmp; i++) {
			sh.autoSizeColumn(i);
			try {
				sh.setColumnWidth(i, sh.getColumnWidth(i) + 1100);
			} catch (Exception e) {
			}
		}

	}
	
	private void a0106_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap, Sheet sh,
			CellStyle cs, CellStyle csTitle) throws Exception {
		
		CommonService commonService = (CommonService) CommonUtil.getSpringBean("commonService");
		List<CommonBean> groupInfoList = new ArrayList<CommonBean>();

		groupInfoList.addAll(commonService.dGetGroupList(paramMap));

		String file_name = "ExcelExportGroupExcelInfo.xlsx" ;
		if (USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge")) {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + java.net.URLEncoder.encode(file_name, "UTF-8").replaceAll("\\+", "%20"));
		} else {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
		}

		Row title = sh.createRow(0);
		int iTmp = -1;

		title.createCell(++iTmp).setCellValue("그룹명");
		title.createCell(++iTmp).setCellValue("그룹정보");
		title.createCell(++iTmp).setCellValue("금지어(파일전송)");	
		title.createCell(++iTmp).setCellValue("금지명령어(작업)");
		title.createCell(++iTmp).setCellValue("서버");
		title.createCell(++iTmp).setCellValue("사용자");
		title.createCell(++iTmp).setCellValue("파일전송 경로");
		title.createCell(++iTmp).setCellValue("IPL SMS전송");
		title.createCell(++iTmp).setCellValue("정렬");

		for (int i = 0; i <= iTmp; i++) {
			title.getCell(i).setCellStyle(csTitle);
		}
		for (int i = 1; groupInfoList != null && i < groupInfoList.size(); i++) {
			CommonBean bean = groupInfoList.get(i);
			Row row = sh.createRow(i);

			iTmp = -1;
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getGroup_nm()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getGroup_desc()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getFt_fb_word()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getFb_cmd()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getServerCnt()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUserCnt()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getDir_nm()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getIpl_sms_yn()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getSort()));
			
			for (int j = 0; j <= iTmp; j++) {
				row.getCell(j).setCellStyle(cs);
			}
		}
		for (int i = 0; i <= iTmp; i++) {
			sh.autoSizeColumn(i);
			try {
				sh.setColumnWidth(i, sh.getColumnWidth(i) + 1100);
			} catch (Exception e) {
			}
		}

	}
	
	//사용자 목록
	private void a0107_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap, Sheet sh,
			CellStyle cs, CellStyle csTitle) throws Exception {

		String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));

		UserService userService = (UserService) CommonUtil.getSpringBean("userService");
		List<UserBean> userList = new ArrayList<UserBean>();

		userList.addAll(userService.dGetUserListTotal(paramMap));

		String file_name = "ExcelExportUserList.xlsx";
		if (USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge")) {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + java.net.URLEncoder.encode(file_name, "UTF-8").replaceAll("\\+", "%20"));
		} else {
			res.setHeader("Content-Disposition",
					"attachment; filename=" + new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
		}

		Row title = sh.createRow(0);
		int iTmp = -1;

		title.createCell(++iTmp).setCellValue("아이디");
		title.createCell(++iTmp).setCellValue("이 름");
		title.createCell(++iTmp).setCellValue("부 서");
		title.createCell(++iTmp).setCellValue("직 책");
		title.createCell(++iTmp).setCellValue("권 한");
		title.createCell(++iTmp).setCellValue("그 룹");
		title.createCell(++iTmp).setCellValue("서버(그룹)");
		title.createCell(++iTmp).setCellValue("서버(사용자)");
		title.createCell(++iTmp).setCellValue("결재권자");
		title.createCell(++iTmp).setCellValue("계정사용여부");
		title.createCell(++iTmp).setCellValue("이메일");
		title.createCell(++iTmp).setCellValue("전화");
		title.createCell(++iTmp).setCellValue("핸드폰");
		title.createCell(++iTmp).setCellValue("금지어(파일전송)");
		title.createCell(++iTmp).setCellValue("금지명령어(작업)");
		title.createCell(++iTmp).setCellValue("허용IP");
		title.createCell(++iTmp).setCellValue("허용Mac");
		title.createCell(++iTmp).setCellValue("최근 로그인 일시");

		for (int i = 0; i <= iTmp; i++) {
			title.getCell(i).setCellStyle(csTitle);
		}
		for (int i = 0; userList != null && i < userList.size(); i++) {
			UserBean bean = userList.get(i);
			Row row = sh.createRow(i + 1);

			CommonUtil.toCrypDecUserBean(bean);
			
			String user_gb = CommonUtil.getMessage("USER.GB." + bean.getUser_gb());
			
			iTmp = -1;
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_id()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_nm()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getDept_nm()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getDuty_nm()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(user_gb));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getGroup_nm()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getServerCnt_group()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getServerCnt_personal()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getApproval_auth_yn()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUse_yn()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_email()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_hp())); 
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_phone()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getFt_fb_word()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getFb_cmd()));
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getAllow_user_ip())); 
			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getAllow_user_mac()));
			row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1, bean.getLogin_last_date()));
			
			for (int j = 0; j <= iTmp; j++) {
				row.getCell(j).setCellStyle(cs);
			}
		}
		for (int i = 0; i <= iTmp; i++) {
			sh.autoSizeColumn(i);
			try {
				sh.setColumnWidth(i, sh.getColumnWidth(i) + 900);
			} catch (Exception e) {
			}
		}

	}
	
	//보고서 로그인이력
		private void a1301_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap, Sheet sh,
				CellStyle cs, CellStyle csTitle) throws Exception {
			
			UserService userService = (UserService) CommonUtil.getSpringBean("userService");
			List<UserBean> userList = new ArrayList<UserBean>();

			userList.addAll(userService.dGetUserLoginList(paramMap));

			String file_name = "ExcelExportUserLoginList.xlsx" ;
			if (USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge")) {
				res.setHeader("Content-Disposition",
						"attachment; filename=" + java.net.URLEncoder.encode(file_name, "UTF-8").replaceAll("\\+", "%20"));
			} else {
				res.setHeader("Content-Disposition",
						"attachment; filename=" + new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
			}

			Row title = sh.createRow(0);
			int iTmp = -1;

			title.createCell(++iTmp).setCellValue("로그인일시");
			title.createCell(++iTmp).setCellValue("사용자");
			title.createCell(++iTmp).setCellValue("부서");
			title.createCell(++iTmp).setCellValue("권한");
			title.createCell(++iTmp).setCellValue("직책");
			title.createCell(++iTmp).setCellValue("IP");

			for (int i = 0; i <= iTmp; i++) {
				title.getCell(i).setCellStyle(csTitle);
			}
			for (int i = 0; userList != null && i < userList.size(); i++) {
				UserBean bean = userList.get(i);
				Row row = sh.createRow(i + 1);

				iTmp = -1;
				row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1, bean.getIns_date()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_nm())); 
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getDept_nm()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_gb()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getDuty_nm()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getIns_user_ip()));
		

				for (int j = 0; j <= iTmp; j++) {
					row.getCell(j).setCellStyle(cs);
				}
			}
			for (int i = 0; i <= iTmp; i++) {
				sh.autoSizeColumn(i);
				try {
					sh.setColumnWidth(i, sh.getColumnWidth(i) + 1100);
				} catch (Exception e) {
				}
			}

		}
	
	//보고서 사용자 목록
		private void a1302_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap, Sheet sh,
				CellStyle cs, CellStyle csTitle) throws Exception {

			String data_center = CommonUtil.isNull(paramMap.get("s_data_center"));

			UserService userService = (UserService) CommonUtil.getSpringBean("userService");
			List<UserBean> userList = new ArrayList<UserBean>();

			userList.addAll(userService.dGetUserListTotal(paramMap));

			String file_name = "ExcelExportUserList.xlsx";
			if (USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge")) {
				res.setHeader("Content-Disposition",
						"attachment; filename=" + java.net.URLEncoder.encode(file_name, "UTF-8").replaceAll("\\+", "%20"));
			} else {
				res.setHeader("Content-Disposition",
						"attachment; filename=" + new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
			}

			Row title = sh.createRow(0);
			int iTmp = -1;

			title.createCell(++iTmp).setCellValue("아이디");
			title.createCell(++iTmp).setCellValue("이 름");
			title.createCell(++iTmp).setCellValue("권 한");
			title.createCell(++iTmp).setCellValue("부 서");
			title.createCell(++iTmp).setCellValue("직 책");
			title.createCell(++iTmp).setCellValue("이메일");
			title.createCell(++iTmp).setCellValue("핸드폰");
			title.createCell(++iTmp).setCellValue("전화");
			title.createCell(++iTmp).setCellValue("허용아이피");
			title.createCell(++iTmp).setCellValue("최근 로그인 일시");

			for (int i = 0; i <= iTmp; i++) {
				title.getCell(i).setCellStyle(csTitle);
			}
			for (int i = 0; userList != null && i < userList.size(); i++) {
				UserBean bean = userList.get(i);
				Row row = sh.createRow(i + 1);

				CommonUtil.toCrypDecUserBean(bean);
				
				String user_gb = CommonUtil.getMessage("USER.GB." + bean.getUser_gb());
				
				iTmp = -1;
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_id()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_nm()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(user_gb));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getDept_nm()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getDuty_nm()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_email()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_hp()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUser_phone()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getAllow_user_ip()));
				row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1, bean.getLogin_last_date()));
				
				for (int j = 0; j <= iTmp; j++) {
					row.getCell(j).setCellStyle(cs);
				}
			}
			for (int i = 0; i <= iTmp; i++) {
				sh.autoSizeColumn(i);
				try {
					sh.setColumnWidth(i, sh.getColumnWidth(i) + 900);
				} catch (Exception e) {
				}
			}

		}
	
		//보고서 결재문서(승인)
		private void a1303_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap, Sheet sh,
				CellStyle cs, CellStyle csTitle) throws Exception {
			
			DocService docService = (DocService)CommonUtil.getSpringBean("docService");
			List<DocBean> approvalDocList = new ArrayList<DocBean>(); 

			approvalDocList.addAll(docService.dGetApprovalDocList(paramMap));

			String file_name = "ExcelExportApprovalDocList.xlsx" ;
			if (USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge")) {
				res.setHeader("Content-Disposition",
						"attachment; filename=" + java.net.URLEncoder.encode(file_name, "UTF-8").replaceAll("\\+", "%20"));
			} else {
				res.setHeader("Content-Disposition",
						"attachment; filename=" + new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
			}

			Row title = sh.createRow(0);
			int iTmp = -1;

			title.createCell(++iTmp).setCellValue("문서번호");
			title.createCell(++iTmp).setCellValue("제목");
//	 		title.createCell(++iTmp).setCellValue("작업내용");
//	 		title.createCell(++iTmp).setCellValue("작업목록");
			title.createCell(++iTmp).setCellValue("문서구분");	
			title.createCell(++iTmp).setCellValue("결재상태");
			title.createCell(++iTmp).setCellValue("결재일시");
			title.createCell(++iTmp).setCellValue("결재자");
			title.createCell(++iTmp).setCellValue("기안일시");
			title.createCell(++iTmp).setCellValue("기안자");
			title.createCell(++iTmp).setCellValue("결재자_1");
			title.createCell(++iTmp).setCellValue("결재일시_1");
			title.createCell(++iTmp).setCellValue("결재자_2");
			title.createCell(++iTmp).setCellValue("결재일시_2");
			title.createCell(++iTmp).setCellValue("결재자_3");
			title.createCell(++iTmp).setCellValue("결재일시_3");
			title.createCell(++iTmp).setCellValue("결재자_4");
			title.createCell(++iTmp).setCellValue("결재일시_4");

			for (int i = 0; i <= iTmp; i++) {
				title.getCell(i).setCellStyle(csTitle);
			}
			for (int i = 0; approvalDocList != null && i < approvalDocList.size(); i++) {
				DocBean bean = approvalDocList.get(i);
				Row row = sh.createRow(i + 1);

				iTmp = -1;
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getDoc_cd()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getDoc_title()));
//	 			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getDoc_content()));
//	 			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_ids()));
				row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("DOC.GB."+bean.getDoc_gb()));
				if(CommonUtil.getMessage("DOC.APPROVAL.STATE."+bean.getApproval_state()).equals("미결")){
					row.createCell(++iTmp).setCellValue("후결대기");
				}else{
					row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("DOC.APPROVAL.STATE."+bean.getApproval_state()));
				}
				row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1, bean.getApproval_date()));
				row.createCell(++iTmp).setCellValue("["+bean.getApproval_dept_nm()+"]["+bean.getApproval_duty_nm()+"] "+bean.getApproval_user_nm());
				row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1, bean.getReport_date()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull("["+bean.getDoc_dept_nm()+"]["+bean.getDoc_duty_nm()+"] "+bean.getDoc_user_nm()));
				 
			    row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUdt_dept_nm1()) + " " + CommonUtil.isNull(bean.getUdt_duty_nm1()) + " " + CommonUtil.isNull(bean.getUdt_user_nm1()));
				row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1, bean.getApproval_date1()));
				
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUdt_dept_nm2()) + " " + CommonUtil.isNull(bean.getUdt_duty_nm2()) + " " + CommonUtil.isNull(bean.getUdt_user_nm2()));
				row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1, bean.getApproval_date2()));
				
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUdt_dept_nm3()) + CommonUtil.isNull(bean.getUdt_duty_nm3()) + CommonUtil.isNull(bean.getUdt_user_nm3()));
				row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1, bean.getApproval_date3()));
				
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getUdt_dept_nm4()) + CommonUtil.isNull(bean.getUdt_duty_nm4()) + CommonUtil.isNull(bean.getUdt_user_nm4()));
				row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1, bean.getApproval_date4()));
				
				for (int j = 0; j <= iTmp; j++) {
					row.getCell(j).setCellStyle(cs);
				}
			}
			for (int i = 0; i <= iTmp; i++) {
				sh.autoSizeColumn(i);
				try {
					sh.setColumnWidth(i, sh.getColumnWidth(i) + 1100);
				} catch (Exception e) {
				}
			}

		}
		
		//보고서 결재문서(승인)
		private void a1304_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap, Sheet sh,
				CellStyle cs, CellStyle csTitle) throws Exception {
			
			CommonService commonService = (CommonService) CommonUtil.getSpringBean("commonService");
			List<CommonBean> customCodeList = new ArrayList<CommonBean>();
			customCodeList.addAll(commonService.dGetCustomCodeList(paramMap));
			
			String file_name = "ExcelExportCustomCodeList.xlsx";
			if (USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge")) {
				res.setHeader("Content-Disposition",
						"attachment; filename=" + java.net.URLEncoder.encode(file_name, "UTF-8").replaceAll("\\+", "%20"));
			} else {
				res.setHeader("Content-Disposition",
						"attachment; filename=" + new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
			}
 
			Row title = sh.createRow(0);
			int iTmp = -1;

			title.createCell(++iTmp).setCellValue("Code");
			title.createCell(++iTmp).setCellValue("Code Value");
			title.createCell(++iTmp).setCellValue("구 분");
			title.createCell(++iTmp).setCellValue("시스템구분");
			title.createCell(++iTmp).setCellValue("카테고리");
			title.createCell(++iTmp).setCellValue("목표시간");
			title.createCell(++iTmp).setCellValue("메뉴 비표시(그룹:01,02)");
			title.createCell(++iTmp).setCellValue("업무로그");
			title.createCell(++iTmp).setCellValue("담당자(정)");
			title.createCell(++iTmp).setCellValue("담당자(부)");
			title.createCell(++iTmp).setCellValue("담당자(부1)");
			title.createCell(++iTmp).setCellValue("담당자(부2)");
			title.createCell(++iTmp).setCellValue("그 룹");
			title.createCell(++iTmp).setCellValue("부 서");

			for (int i = 0; i <= iTmp; i++) {
				title.getCell(i).setCellStyle(csTitle);
			}
			for (int i = 0; customCodeList != null && i < customCodeList.size(); i++) {
				CommonBean bean = customCodeList.get(i);
				Row row = sh.createRow(i + 1);

				iTmp = -1;
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_cd()));   		//코드
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_nm()));			//코드밸류
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_4()));		//구분
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_5()));		//시스템구분  
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_6()));		//카테고리
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_7()) + " : " + CommonUtil.isNull(bean.getC_etc_8()));		//목표시간 
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_1()));		//메뉴 비표시(그룹:01,02)
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_2()));		//업무로그
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_user_nm()));		//담당자(정)
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_user_nm_1()));		//담당자(부)
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_user_nm_2()));		//담당자(부1)
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_user_nm_3()));		//담당자(부2)
				
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getGroup_nm()));		//그룹
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getDept_nm()));		//부서
				
				
				for (int j = 0; j <= iTmp; j++) {
					row.getCell(j).setCellStyle(cs);
				}
			}
			for (int i = 0; i <= iTmp; i++) {
				sh.autoSizeColumn(i);
				try {
					sh.setColumnWidth(i, sh.getColumnWidth(i) + 900);
				} catch (Exception e) {
				}
			}

		}
		
		private void a1401_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap, Sheet sh,
				CellStyle cs, CellStyle csTitle) throws Exception {
			
			CommonService commonService = (CommonService) CommonUtil.getSpringBean("commonService");
			List<CommonBean> customCodeList = new ArrayList<CommonBean>();
			customCodeList.addAll(commonService.dGetCustomCodeList(paramMap));
			
			String file_name = "ExcelCronTabList.xlsx";
			if (USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge")) {
				res.setHeader("Content-Disposition",
						"attachment; filename=" + java.net.URLEncoder.encode(file_name, "UTF-8").replaceAll("\\+", "%20"));
			} else {
				res.setHeader("Content-Disposition",
						"attachment; filename=" + new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
			}
 
			Row title = sh.createRow(0);
			int iTmp = -1;

			title.createCell(++iTmp).setCellValue("시스템구분");
			title.createCell(++iTmp).setCellValue("HostName");
			title.createCell(++iTmp).setCellValue("OS");
			title.createCell(++iTmp).setCellValue("IP");
			title.createCell(++iTmp).setCellValue("계정");
			title.createCell(++iTmp).setCellValue("분");
			title.createCell(++iTmp).setCellValue("시");
			title.createCell(++iTmp).setCellValue("일");
			title.createCell(++iTmp).setCellValue("월");
			title.createCell(++iTmp).setCellValue("요일");
			title.createCell(++iTmp).setCellValue("명령어");

			for (int i = 0; i <= iTmp; i++) {
				title.getCell(i).setCellStyle(csTitle);
			}
			
			String host				= CommonUtil.isNull(paramMap.get("host"));
			String port				= CommonUtil.isNull(paramMap.get("port"));
			String cmd_owner		= CommonUtil.isNull(paramMap.get("s_cmd_owner")); 
			String os_gb			= CommonUtil.isNull(paramMap.get("os_gb"));
			String fvc				= CommonUtil.isNull(paramMap.get("fvc"));
			String[] arrExpression;
			
			Map<String, Object> rMap 	= new HashMap<String, Object>();
			Map<String, Object> reqMap 	= new HashMap<String, Object>();
				
			FileTransComp ftc 			= new FileTransComp();
			
			reqMap.put("agent_addr", 	host); 
			reqMap.put("agent_port", 	port);
			reqMap.put("cmd_owner", 	cmd_owner);  
			if(os_gb.equals("LINUX")){
				reqMap.put("use_cmd", 		"crontab -l -u" + " " + cmd_owner);	 
			}else{
				reqMap.put("use_cmd", 		"crontab -l" + " " + cmd_owner);	
			}
			reqMap.put("fvc", 			"fvc");
			
			String sResult = ftc.excuteCm(reqMap);
			
			String[] cronTabCnt = sResult.split("\\n");
			
			ArrayList cronTabRows = new ArrayList();
			
			//'#'으로 시작하는 라인, 공백으로 구성된 라인 제거
			for (int i = 0; i < cronTabCnt.length; i++) {
				int j = 0;
				if(!cronTabCnt[i].startsWith("#") && !cronTabCnt[i].isEmpty()){     
					cronTabRows.add(j, cronTabCnt[i]);
					j++;
				} 
			}
			
// 			for (int i = 0; cronTabRows != null && i < cronTabRows.size(); i++) {
			for (int i= cronTabRows.size()-1; i>=0; i--) {           

				String strCommand = "";    
				CommonBean bean = customCodeList.get(0); 
				Row row = sh.createRow(i + 1);   

				iTmp = -1;
				row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("SVR.SYS.GB." + CommonUtil.isNull(bean.getC_etc_5()) + ""));		  
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_cd()));   		
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_4()));		
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getC_etc_1()));		
				row.createCell(++iTmp).setCellValue(cmd_owner); 
				
				arrExpression = cronTabRows.get(i).toString().split("\\s+");
				
				row.createCell(++iTmp).setCellValue(arrExpression[0]);
				row.createCell(++iTmp).setCellValue(arrExpression[1]);
				row.createCell(++iTmp).setCellValue(arrExpression[2]);
				row.createCell(++iTmp).setCellValue(arrExpression[3]);
				row.createCell(++iTmp).setCellValue(arrExpression[4]);
				
				strCommand = CommonUtil.isNull(cronTabRows.get(i));
				strCommand = strCommand .substring(strCommand.indexOf(CommonUtil.isNull(arrExpression[5])));
				row.createCell(++iTmp).setCellValue(strCommand);
				 
				for (int j = 0; j <= iTmp; j++) {
					row.getCell(j).setCellStyle(cs);    
				}
			}
			for (int i = 0; i <= iTmp; i++) {
				sh.autoSizeColumn(i);
				try {
					sh.setColumnWidth(i, sh.getColumnWidth(i) + 900);
				} catch (Exception e) {
				}
			}

		}
		
		private void a1401_excel_2(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap, Sheet sh,
				CellStyle cs, CellStyle csTitle) throws Exception {
			
			
			String cronTabFilePath = CommonUtil.getMessage("CRON.TAB.FILE.PATH");
			String strHostName = CommonUtil.isNull(paramMap.get("s_host_name"));

			System.out.println("strHostName : " + strHostName);

			Gson gson = new Gson();
			JsonParser parser = new JsonParser();
			JsonArray jsonArr1 = new JsonArray();
			JsonObject jsonObject = new JsonObject();
			String json;
			File file = new File(cronTabFilePath);
			
			String file_name = "ExcelCronTabList.xlsx";
			if( USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge") || USER_AGENT.contains("Chrome")  ) {
				res.setHeader("Content-Disposition", "attachment; filename="+java.net.URLEncoder.encode(file_name,"UTF-8").replaceAll("\\+","%20"));
			}else{
				res.setHeader("Content-Disposition", "attachment; filename="+new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
			}
			
			List<Map<String, Object>> itemList = new ArrayList<Map<String, Object>>();
			Map<String, Object> jMap = new LinkedHashMap<String, Object>();
			if(file.exists()) { 
				BufferedReader inFile = new BufferedReader(new FileReader(file)); 
				String sLine = null; 
				while( (sLine = inFile.readLine()) != null ) {
					//sLine = sLine.replaceAll("\'", "\"");	
					if(sLine.contains(strHostName)){
						jsonArr1.add(sLine);
					}
				}
				
				if(jsonArr1 != null){
					int jsonSize = jsonArr1.size();
					for(int ji=0; ji<jsonSize; ji++){
						
						jMap = (Map) gson.fromJson(jsonArr1.get(ji).getAsString(), jMap.getClass());
						itemList.add(jMap);
					}
				}
				
			}
			
			Row title = sh.createRow(0);
			int iTmp = -1;
			Map<String, Object> itemMap = itemList.get(0);
			for(Map.Entry<String, Object> itmeEntry : itemMap.entrySet()){
				title.createCell(++iTmp).setCellValue(itmeEntry.getKey().toString());
						

			}
			
			List<String> cols = new ArrayList<String>();
			List<Map<String,String>> colVals = new ArrayList<Map<String,String>>();
			
			for(int i=0; itemList!=null && i<itemList.size(); i++){
				itemMap = itemList.get(i);
				Row row = sh.createRow(i+1);
				
				iTmp = -1;
				for(Map.Entry<String, Object> itmeEntry : itemMap.entrySet()){
					row.createCell(++iTmp).setCellValue(CommonUtil.isNull(itmeEntry.getValue().toString()));
						
				}
				
			/* 	for(int n=0;n<cols.size();n++){
					row.createCell(++iTmp).setCellValue(CommonUtil.isNull(colVals.get(i).get(cols.get(n))));
				} */
				
				for(int j=0;j<=iTmp;j++){
					row.getCell(j).setCellStyle(cs);
				}
			}
			for(int i=0;i<=iTmp;i++){
				sh.autoSizeColumn(i);
				try{
					sh.setColumnWidth(i, sh.getColumnWidth(i)+700 );
				}catch(Exception e){}
			}
			
		}
		//결재문서
		private void a1307_excel(HttpServletRequest req, HttpServletResponse res, Map<String, Object> paramMap, Sheet sh,
				CellStyle cs, CellStyle csTitle) throws Exception {
			
			DocService docService = (DocService)CommonUtil.getSpringBean("docService");
			List<DocBean> dGetAllApprovalDocList = new ArrayList<DocBean>(); 

			dGetAllApprovalDocList.addAll(docService.dGetAllApprovalDocList(paramMap));

			String file_name = "ExcelExportApprovalDocList.xlsx" ;
			if (USER_AGENT.contains("Trident") || USER_AGENT.contains("Edge")) {
				res.setHeader("Content-Disposition",
						"attachment; filename=" + java.net.URLEncoder.encode(file_name, "UTF-8").replaceAll("\\+", "%20"));
			} else {
				res.setHeader("Content-Disposition",
						"attachment; filename=" + new String(file_name.getBytes("UTF-8"), "ISO-8859-1"));
			}

			Row title = sh.createRow(0);
			int iTmp = -1;

			title.createCell(++iTmp).setCellValue("문서번호");
			title.createCell(++iTmp).setCellValue("제목");
//	 		title.createCell(++iTmp).setCellValue("작업내용");
//	 		title.createCell(++iTmp).setCellValue("작업목록");
			title.createCell(++iTmp).setCellValue("문서구분");	
			title.createCell(++iTmp).setCellValue("결재상태");
			title.createCell(++iTmp).setCellValue("결재일시");
			title.createCell(++iTmp).setCellValue("결재자");
			title.createCell(++iTmp).setCellValue("기안일시");
			title.createCell(++iTmp).setCellValue("기안자");

			for (int i = 0; i <= iTmp; i++) {
				title.getCell(i).setCellStyle(csTitle);
			}
			for (int i = 0; dGetAllApprovalDocList != null && i < dGetAllApprovalDocList.size(); i++) {
				DocBean bean = dGetAllApprovalDocList.get(i);
				Row row = sh.createRow(i + 1);

				iTmp = -1;
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getDoc_cd()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getDoc_title()));
//	 			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getDoc_content()));
//	 			row.createCell(++iTmp).setCellValue(CommonUtil.isNull(bean.getJob_ids()));
				row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("DOC.GB."+bean.getDoc_gb()));
				row.createCell(++iTmp).setCellValue(CommonUtil.getMessage("DOC.APPROVAL.STATE."+bean.getApproval_state()));
				row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1, bean.getApproval_date()));
				row.createCell(++iTmp).setCellValue("["+bean.getApproval_dept_nm()+"]["+bean.getApproval_duty_nm()+"] "+bean.getApproval_user_nm());
				row.createCell(++iTmp).setCellValue(CommonUtil.getDateFormat(1, bean.getReport_date()));
				row.createCell(++iTmp).setCellValue(CommonUtil.isNull("["+bean.getDoc_dept_nm()+"]["+bean.getDoc_duty_nm()+"] "+bean.getDoc_user_nm()));
				
				for (int j = 0; j <= iTmp; j++) {
					row.getCell(j).setCellStyle(cs);
				}
			}
			for (int i = 0; i <= iTmp; i++) {
				sh.autoSizeColumn(i);
				try {
					sh.setColumnWidth(i, sh.getColumnWidth(i) + 1100);
				} catch (Exception e) {
				}
			}

		}
	%>
