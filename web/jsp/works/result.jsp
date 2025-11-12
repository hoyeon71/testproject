<%@page import="com.ghayoun.ctm.xml.DoSysoutData"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
  response.setHeader("Cache-Control","no-store"); //HTTP 1.1
  response.setHeader("Pragma","no-cache"); //HTTP 1.0
  response.setDateHeader ("Expires", 0);
%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String c 	= CommonUtil.isNull(paramMap.get("c"));
	String id 	= CommonUtil.isNull(paramMap.get("id"));
	
%>

<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />

<script type="text/javascript" src="<%=sContextPath %>/js/common.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/jquery.min.js" ></script>

<script type="text/javascript" >
<!--

//-->
</script>
</head>

<body>

<%	
	Map rMap = (Map)request.getAttribute("rMap");

	String r_code 			= CommonUtil.isNull(rMap.get("r_code"));
	String r_msgcode 		= CommonUtil.isNull(rMap.get("r_msgcode"));
	String r_msg 			= CommonUtil.isNull(rMap.get("r_msg"));
	String r_msg_1 			= CommonUtil.isNull(rMap.get("r_msg_1"));
	String r_out 			= CommonUtil.isNull(rMap.get("r_out"));
	String file_seq 		= CommonUtil.isNull(rMap.get("FILE_SEQ"));
	String proc 			= CommonUtil.isNull(rMap.get("PROC"));
	String trans_gb 		= CommonUtil.isNull(rMap.get("TRANS_GB"));
	String fbword_detect_yn = CommonUtil.isNull(rMap.get("fbword_detect_yn"));
	
	r_msg = r_msg.replaceAll("\"","").replaceAll("'","").replaceAll("\r\n","\n").replaceAll("\n","\\\\n");
	String tmpMsg = "";
	if( !"".equals(r_msgcode) ) tmpMsg = CommonUtil.getMessage(CommonUtil.isNull(rMap.get("r_msgcode")));
	tmpMsg = tmpMsg.replaceAll("\""," ").replaceAll("'"," ");
	if( !"".equals(tmpMsg) ){
		if( !"".equals(r_msg) ){
			r_msg = tmpMsg+"\\n"+r_msg;
		}else{
			r_msg = tmpMsg;
		}
	}
	r_msg = r_msg.replaceFirst("ORA-","SYSTEM-");
	
	if( c.equals("validSql") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		out.println("alert('"+r_msg+"');");
		out.println("</script>");
	}else if( c.equals("c0101_p") ){
		
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			String group_cd = CommonUtil.isNull(paramMap.get("group_cd"));
			String user_cd = CommonUtil.isNull(paramMap.get("user_cd"));
			
			if("del_server_user".equals(flag)){ 
				out.println("parent.getGroupServerList('"+group_cd+"');");
			}
			
			if("add_server_user".equals(flag)){
				out.println("parent.getGroupServerList('"+user_cd+"');");
				out.println("try{parent.dlClose('dl_p00');}catch(e){}"); 
			}
			
			out.println("try{parent.dlClose('dl_p00');}catch(e){}"); 
			out.println("parent.goSearch();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c0102_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("if($('#pop_if',parent.document).length>0) top.dlClose('dl_pPW');else parent.goSearch();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c0103_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.goSearch();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c0104_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.getUserFileList();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c0201_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.goSearch();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c0201_user") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			String approval_line_cd = CommonUtil.isNull(paramMap.get("approval_line_cd"));
			
			if("udt_docuser".equals(flag)){
				String gb = CommonUtil.isNull(paramMap.get("gb"));
				
				out.println("parent.popDocView('"+gb+"','"+sContextPath+"','"+approval_line_cd+"', '"+SS_USER_CD+"');");
			}else{
				out.println("parent.getApprovalLineConfUserList('"+approval_line_cd+"');");
			}
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c0202_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			String doc_cd = CommonUtil.isNull(rMap.get("doc_cd"));
			String doc_state = CommonUtil.isNull(paramMap.get("doc_state"));
			String doc_gb = CommonUtil.isNull(paramMap.get("doc_gb"));
			
			//if( ("ins".equals(flag)||"udt".equals(flag)) && ( "03".equals(doc_gb)||"13".equals(doc_gb) ) && "00".equals(doc_state) ){
			if( ("ins".equals(flag)||"udt".equals(flag)) && "00".equals(doc_state) ){	
				out.println("parent.popDocModify('"+doc_cd+"','Y')");
			}else{
				out.println("parent.goSearch();");
			}
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
		
	} else if( c.equals("c0203_approval") ) {
	
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		
		if( "1".equals(r_code) ){
		
			String doc_cd 	= CommonUtil.isNull(paramMap.get("doc_cd"));
			String gb 		= CommonUtil.isNull(paramMap.get("gb"));
			
			if("AA".equals(gb)){
				out.println("parent.popDocView('"+gb+"','"+sContextPath+"','"+doc_cd+"', '"+SS_USER_CD+"');");
			}else{
				out.println("parent.goSearch();");
			}
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
		
	}else if( c.equals("c7101_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			if("ins".equals(flag)){
				String b_cd = CommonUtil.isNull(rMap.get("b_cd"));
				out.println("$('#s_b_cd',parent.document).val('"+b_cd+"');");
				
				out.println("$('#v_gb',parent.document).val('V');");
			}else if("del".equals(flag)){
				out.println("$('#v_gb',parent.document).val('L');");
			}
			
			out.println("parent.goSearch();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c1101_p") ){
		out.println("<script type='text/javascript'>");
		
		String flag		= CommonUtil.isNull(paramMap.get("flag"));
		String win_gb	= CommonUtil.isNull(paramMap.get("win_gb"));
		
		if(!"ins".equals(flag)) out.println("try{parent.viewProgBar(false);}catch(e){}"); 
		
		if( "1".equals(r_code) ){
			
			if("ins".equals(flag)){
				String job_id = CommonUtil.isNull(paramMap.get("job_id"));
				if("E".equals(win_gb)){
					String s_job_ids = CommonUtil.isNull(rMap.get("s_job_ids"));
					out.println("alert('"+r_msg+"');");
					out.println("top.dlClose('dl_p24');");
					out.println("var s_job_ids = '" + s_job_ids.replaceAll("\n", "\\\\n") + "';");
					out.println("parent.getDefJobExcelList(s_job_ids);");
				} else {
					out.println("parent.getInsDefJob('"+job_id+"');");
				}
			}else if("udt".equals(flag)){
		
				String job_id = CommonUtil.isNull(paramMap.get("job_id")); 
				String udt_job_id = CommonUtil.isNull(paramMap.get("udt_job_id"));
				String ss_user_cd = CommonUtil.isNull(paramMap.get("ss_user_cd"));
				String ss_user_gb = CommonUtil.isNull(paramMap.get("ss_user_gb"));
				
				//관리자가 작업수정시 즉시 원장반영
				if(ss_user_gb.equals("99")){  
	 				out.println("parent.getUdtDefJob('"+job_id+"');");					
				}else{
					out.println("parent.getUdtDefJob('"+job_id+"','"+udt_job_id+"');"); 	
				}
 
			}else if("del".equals(flag)){
				
				if("M".equals(win_gb)){
					String job_id = CommonUtil.isNull(paramMap.get("job_id"));
					
					out.println("parent.getDelDefJob('"+job_id+"');");
				}else {
					out.println("parent.getDefJobList();");
				}
			}else if("restore".equals(flag)){
				out.println("alert('"+r_msg+"');");
				out.println("parent.getDefJobList();");
			}
		}else{
			out.println("try{parent.viewProgBar(false);}catch(e){}");
			
			if("ins".equals(flag)) out.println("parent.initExcelJob();");
				
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c1101_memo") ){
		out.println("<script type='text/javascript'>");
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		
		out.println("try{parent.viewProgBar(false);}catch(e){}"); 
		
		if( "1".equals(r_code) ){
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		
		out.println("</script>");
	}else if( c.equals("c1101_act") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("try{parent.dlClose('dl_order');}catch(e){}");
			out.println("parent.getDefJobList();");
			out.println("try{parent.viewProgBarComplete();}catch(e){}");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c1101_excel_import") ){
		if( "1".equals(r_code) ){
			out.println("<script type='text/javascript'>");
			out.println("alert('"+r_msg+"');");
			out.println("parent.dlClose('dl_import');");
// 			List<Map<String,String>> mExList = (List<Map<String,String>>)rMap.get("mExList");
// 			out.println("<textarea id='jTmp' style='display:none;'>"+CommonUtil.toJsonList(mExList)+"</textarea>");
			
// 			out.println("<script type='text/javascript'>");
// 			out.println("parent.dlClose('dl_import');");
// 			out.println("parent.getExcelDefJobList($('#jTmp').val());$('#jTmp').remove();");
		}else if( "-1".equals(r_code) ){
			String job_kind	= CommonUtil.isNull(rMap.get("s_job_kind"));
			
			List<Map<String,String>> mExErrorList = (List<Map<String,String>>)rMap.get("mExErrorList");
			out.println("<textarea id='jTmp' style='display:none;'>"+CommonUtil.toJsonList(mExErrorList)+"</textarea>");
			
			out.println("<script type='text/javascript'>");
			out.println("alert('"+r_msg+"');");
			out.println("parent.dlClose('dl_import');");
			out.println("top.popInsExcelJob('" + job_kind + "', $('#jTmp').val());");
			out.println("$('#jTmp').remove();");
		} else {
			out.println("<script type='text/javascript'>");
			out.println("alert('"+r_msg+"');");
			out.println("parent.dlClose('dl_import');");
		}
		String s_job_ids = CommonUtil.isNull(rMap.get("s_job_ids"));
		out.println("parent.getDefJobExcelList(`'"+s_job_ids+"'`);");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		out.println("</script>");
	}else if( c.equals("c1101_ctm_act") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("try{parent.dlClose('dl_order');}catch(e){}");
			out.println("parent.getDefJobList();");
			out.println("try{parent.viewProgBarComplete();}catch(e){}");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c1101_ctm_memo") ){
		out.println("<script type='text/javascript'>");
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		
		out.println("try{parent.viewProgBar(false);}catch(e){}"); 
		
		if( "1".equals(r_code) ){
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		
		out.println("</script>");
	}else if( c.equals("c1102_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.getDefJobList();");
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c1102_ctm_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.getDefJobList();");
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c1201_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			String win_gb = CommonUtil.isNull(paramMap.get("win_gb"));
			
			if("M".equals(win_gb)){
				String job_id = CommonUtil.isNull(paramMap.get("job_id"));
				
				out.println("parent.getUdtActJob('"+job_id+"');");
			}else{
				out.println("parent.goSearch();");
			}
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c1201_act") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			String win_gb = CommonUtil.isNull(paramMap.get("win_gb"));
			
			out.println("try{parent.dlClose('dl_act');}catch(e){}");
			if("M".equals(win_gb)){
				String job_id = CommonUtil.isNull(paramMap.get("job_id"));
				
				out.println("parent.getActActJob('"+job_id+"');");
			}else{
				out.println("parent.getActJobList();");
			}
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c1201_ctm_act") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("try{parent.dlClose('dl_act');}catch(e){}");
			out.println("parent.getActJobList();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c1301_act") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("try{parent.dlClose('dl_act');}catch(e){}");
			out.println("parent.getActJobList();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c1505_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.dlClose('dl_errAct');");
			out.println("parent.getActJobAlarmList();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c1505_ctm_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.dlClose('dl_errAct');");
			out.println("parent.getActJobAlarmList();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c1510_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.getDefJobList();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c1601_act") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("try{parent.dlClose('dl_order');}catch(e){}");
			out.println("parent.getDefJobList();");
			out.println("try{parent.viewProgBarComplete();}catch(e){}");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c1601_ctm_act") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("try{parent.dlClose('dl_order');}catch(e){}");
			out.println("parent.getDefJobList();");
			out.println("try{parent.viewProgBarComplete();}catch(e){}");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c1701_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String job_id = CommonUtil.isNull(paramMap.get("job_id"));
			
			out.println("parent.getChkNodeItemList('"+job_id+"');");
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c1801_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			if("udt_conf".equals(flag)){
				out.println("parent.reloadUdt();");
			}else if("udt_ag".equals(flag) || "udt_ag_pl".equals(flag)){
				Thread.sleep(5000);
				String grid_idx = CommonUtil.isNull(paramMap.get("grid_idx"));
				out.println("parent.reloadConn('"+grid_idx+"');");
			}else if("init_ag_ver".equals(flag) || "init_ag_ver_cur".equals(flag) || "init_ag_pl_ver".equals(flag) || "init_ag_pl_ver_cur".equals(flag) ){
				Thread.sleep(1000);
				String grid_idx = CommonUtil.isNull(paramMap.get("grid_idx"));
				out.println("parent.reloadConn('"+grid_idx+"');");
			}else{
				out.println("parent.goSearch();");
			}
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c2101_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			if("ins".equals(flag)) out.println("parent.addGrps();");
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c2101_act") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			out.println("try{parent.viewProgBarComplete();}catch(e){}");
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("c1191_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.dlClose('dl_errAct');");
			
			if("udt_reason".equals(flag)){
				out.println("parent.getDefJobSync();");
			}else{
				out.println("parent.goSearch();");
			}
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("popActJobSysout_input") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			out.println("try{parent.viewProgBarComplete();}catch(e){}");
		}else{
			out.println("alert('"+r_msg+"');");
		}
		
		out.println("parent.getActJobSysout();");
		
		out.println("</script>");
	}else if( c.equals("a0101_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.goSearch();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a0102_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.goSearch();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a0103_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			if("del".equals(flag)){
				out.println("parent.goSearch_new();");
			}else if("insa_sync".equals(flag)){
				out.println("try{parent.viewProgBarComplete();}catch(e){}");
			}else{
				out.println("parent.goSearch();");
			}
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		
		out.println("</script>");
	}else if( c.equals("a0104_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			String user_cd = CommonUtil.isNull(paramMap.get("user_cd"));
			
			if("udt_file_mb".equals(flag)){
				out.println("parent.goSearch_1();");
			}else{
				out.println("parent.getUserFileList('"+user_cd+"');");
			}
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a0301_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			if("udt_user".equals(flag)) out.println("parent.dlClose('dl_udtUser');");
			if("udt_etc_91".equals(flag)||"udt_etc_92".equals(flag)) out.println("parent.dlClose('dl_text');");
			if("ins".equals(flag)){
				String c_cd = CommonUtil.isNull(paramMap.get("c_cd"));
				
				out.println("parent.getInsCustomCode('"+c_cd+"');");
			}else if("udt_owner".equals(flag)){
				out.println("alert('처리완료');");
				out.println("parent.getCustomCodeList();");
				out.println("parent.dlClose('dl_addDept');" ); 
			}else if("udt_svr".equals(flag)){
				out.println("alert('처리완료');");
				out.println("parent.getCustomCodeList();");
				out.println("parent.dlClose('dl_server');" );
			}else{
				out.println("alert('처리완료');");
				out.println("parent.getCustomCodeList();");
			}
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a0301_ssh") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.dlClose('dl_ssh');");
			out.println("parent.getCustomCodeList();");
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a0301_excel_import") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			out.println("</script>");
			
			List<Map<String,String>> mExList = (List<Map<String,String>>)rMap.get("mExList");
			
			out.println("<textarea id='jTmp' style='display:none;'>"+CommonUtil.toJsonList(mExList)+"</textarea>");
			
			out.println("<script type='text/javascript'>");
			out.println("parent.dlClose('dl_import');");
			out.println("parent.getExcelJobList($('#jTmp').val());$('#jTmp').remove();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a0301_com_svr") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			if("udt_user".equals(flag)) out.println("parent.dlClose('dl_udtUser');");
			if("udt_etc_91".equals(flag)||"udt_etc_92".equals(flag)) out.println("parent.dlClose('dl_text');");
			if("ins".equals(flag)){
				String c_cd = CommonUtil.isNull(paramMap.get("c_cd"));
				
				out.println("parent.getInsCustomCode('"+c_cd+"');");
			}else if("udt_com_svr".equals(flag)){
				out.println("alert('처리완료');");
				out.println("parent.getCustomCodeList();");
				out.println("parent.dlClose('dl_addDept');" ); 
			}else{
				out.println("alert('처리완료');");
				out.println("parent.getCustomCodeList();");
			}
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a0302_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			if( "udt".equals(CommonUtil.isNull(paramMap.get("flag"))) 
					&& "Q_JOB_YN".equals(CommonUtil.isNull(paramMap.get("prop_k")))
					&& "Y".equals(CommonUtil.isNull(paramMap.get("prop_v")))
					) com.ghayoun.my.MyInfo.getInstance().prcQhost();
			
			out.println("parent.goSearch();");
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a0303_p") ){											//21.07.05 관리자-작업설정관리-계정관리 페이지 추가
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			out.println("parent.goSearch();");
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a0401_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			out.println("parent.goSearch();");
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a0304_p") ){											
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			out.println("alert('"+r_msg+"');");
			String dir = CommonUtil.isNull(paramMap.get("dir"));
			String hostname = CommonUtil.isNull(paramMap.get("hostname"));
			String group_cd = CommonUtil.isNull(paramMap.get("group_cd"));
			String user_cd = CommonUtil.isNull(paramMap.get("user_cd"));
			if( "dir".equals(dir) ){
				out.println("parent.udt_dir('"+hostname+"');");
			}else if( "dir_user_group".equals(dir) ){
				out.println("parent.udt_dir('"+user_cd+"', '"+group_cd+"');");
			}else if( "dir_group".equals(dir) ){
				out.println("parent.udt_dir('"+group_cd+"');");
			}else{
				out.println("parent.goSearch();");
			}
		}else{ 
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a0501_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			//out.println("alert('"+r_msg+"');");
			out.println("parent.goSearch();");
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a0502_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			//out.println("alert('"+r_msg+"');");
			out.println("parent.goSearch();");
		}else{
			out.println("$( '#btn_cancel' ).show();");
			out.println("$( '#btn_udt' ).show();");
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a0701_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.goSearch();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a0702_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.goSearch();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
		
	}else if( c.equals("a0901_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		out.println("alert('호출 완료');");
		out.println("parent.goSearch();");
		out.println("</script>");
		
	}else if( c.equals("a0902_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			out.println("parent.goSearch();");
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a1101_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			if("del".equals(flag)){
				out.println("parent.goSearch_new();");
			}else{
				out.println("parent.goSearch();");
			}
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a1101_connTest") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		out.println("alert('"+r_msg+"');");
		out.println("</script>");
	}else if( c.equals("a1101_metaSync") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			out.println("parent.getMetaSyncList();");
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a2101_p") ){
		out.println("<script type='text/javascript'>");
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		
		if(!"ins".equals(flag)) out.println("try{parent.viewProgBar(false);}catch(e){}"); 
		
		if( "1".equals(r_code) ){
			
			if("ins".equals(flag)){
				String sc_id = CommonUtil.isNull(paramMap.get("sc_id"));
				
				out.println("parent.getInsKM('"+sc_id+"');");
			}else{
				out.println("parent.getKMList();");
			}
		}else{
			out.println("try{parent.viewProgBar(false);}catch(e){}");
			
			if("ins".equals(flag)) out.println("parent.initExcelJob();");
				
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a2101_bv") ){
		out.println("<script type='text/javascript'>");
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		String sc_id = CommonUtil.isNull(paramMap.get("sc_id"));
		
		out.println("try{parent.viewProgBar(false);}catch(e){}"); 
		
		if( "1".equals(r_code) ){
			out.println("parent.getKMBvList('"+sc_id+"');");
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a2101_excel_import") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			out.println("</script>");
			
			List<Map<String,String>> mExList = (List<Map<String,String>>)rMap.get("mExList");
			
			out.println("<textarea id='jTmp' style='display:none;'>"+CommonUtil.toJsonList(mExList)+"</textarea>");
			
			out.println("<script type='text/javascript'>");
			out.println("parent.dlClose('dl_import');");
			out.println("parent.getExcelJobList($('#jTmp').val());$('#jTmp').remove();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a2201_p") ){
		out.println("<script type='text/javascript'>");
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		String fl_id = CommonUtil.isNull(paramMap.get("fl_id"));
		
		out.println("try{parent.viewProgBar(false);}catch(e){}"); 
		
		if( "1".equals(r_code) ){
			if("ins_user".equals(flag) || "del_user".equals(flag)){
				out.println("parent.getUserList_fl('"+fl_id+"');");
			}else{
				out.println("parent.getLoad();");
				out.println("alert('"+r_msg+"');");
			}
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a2202_p") ){
		out.println("<script type='text/javascript'>");
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		String fl_id = CommonUtil.isNull(paramMap.get("fl_id"));
		
		out.println("try{parent.viewProgBar(false);}catch(e){}"); 
		
		if( "1".equals(r_code) ){
			out.println("parent.getDrFolwAct('"+fl_id+"');");
			if("fl_init".equals(flag)){
				out.println("parent.getUserList_fl('"+fl_id+"');");
			}
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("prcUserMsg") ){
		out.println("<script type='text/javascript'>");
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		String fl_id = CommonUtil.isNull(paramMap.get("fl_id"));
		
		out.println("try{parent.viewProgBar(false);}catch(e){}"); 
		
		if( "1".equals(r_code) ){
			out.println("alert('발송완료');");
		}else{
			out.println("alert('발송실패');");
		}
		out.println("top.dlClose('dl_p22');");
		out.println("</script>");
	}else if( c.equals("prcGrpMsg") ){
		out.println("<script type='text/javascript'>");
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		String fl_id = CommonUtil.isNull(paramMap.get("fl_id"));
		
		out.println("try{parent.viewProgBar(false);}catch(e){}"); 
		
		if( "1".equals(r_code) ){
			out.println("alert('발송완료');");
		}else{
			out.println("alert('발송실패');");
		}
		
		out.println("top.dlClose('dl_p22');");
		
		out.println("</script>");
	}else if( c.equals("popDefJobM_ctm_p") || c.equals("popActJobM_ctm_p") ){
		out.println("<script type='text/javascript'>");
		
		String flag = CommonUtil.isNull(paramMap.get("flag"));
		String job_name = CommonUtil.isNull(paramMap.get("job_name"));
		//job_name = "\n"+job_name;
		
		out.println("try{parent.viewProgBar(false);}catch(e){}"); 
		
		if( "1".equals(r_code) ){
			//out.println("alert('r_code = 1');");
			//out.println("alert('"+r_msg+"');");
			out.println("parent.setJobName('"+job_name+"');");
			//out.println("alert($('#s_job_ids').val())");
			//out.println("parent.getDefJobList();");
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a0106_p") ){
		String flag			= CommonUtil.isNull(paramMap.get("flag"));
		String group_cd		= CommonUtil.isNull(paramMap.get("group_cd")); 
		String user_cd		= CommonUtil.isNull(paramMap.get("user_cd"));
		String agent_name	= CommonUtil.isNull(paramMap.get("agent_name")); 
		
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}"); 
		if( "1".equals(r_code) ){
			//out.println("alert('"+r_msg+"');"); 
			if("ins".equals(flag) || "udt".equals(flag) || "del".equals(flag)){
				out.println("parent.getGroupList('"+group_cd+"');");
				out.println("try{parent.dlClose('dl_addGroup');}catch(e){}");
			}
			
			if("del_server".equals(flag)){ 
				out.println("alert('" + agent_name + " 서버가 삭제되었습니다.');");
				out.println("parent.getGroupServerList('"+group_cd+"');"); 
			}
			if("add_server".equals(flag)){
				out.println("alert('" + agent_name + " 서버가 추가되었습니다.');");
				out.println("parent.getGroupServerList('"+group_cd+"');"); 
// 				out.println("parent.getServerInfoList('"+group_cd+"');");    
				out.println("try{parent.dlClose('dl_p00');}catch(e){}");
			}
			if("add_agent_owner".equals(flag)){  
				out.println("parent.getGroupServerList('"+group_cd+"');");
				out.println("try{parent.dlClose('dl_addDept');}catch(e){}"); 
			}
			if("add_user_agent_owner".equals(flag)){  
				out.println("parent.getGroupServerList('"+user_cd+"');");
				out.println("try{parent.dlClose('dl_addDept');}catch(e){}"); 
			}
			
// 			out.println("parent.getGroupList();"); 
// 			out.println("parent.parent.parent.getGroupList();"); 
// 			out.println("parent.parent.getGroupServerList('"+group_cd+"');");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a0801_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.goSearch();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a0802_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.goSearch();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
		
	}else if( c.equals("a0803_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.goSearch();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if( c.equals("a0804_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		if( "1".equals(r_code) ){
			String flag = CommonUtil.isNull(paramMap.get("flag"));
			
			out.println("parent.goSearch();");
			
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if(c.equals("c2002_p")){
	
		out.println("<script type='text/javascript'>");
// 		out.println("try{parent.viewProgBar(false);}catch(e){}");
		
		if( "1".equals(r_code) ){
			if(proc.equals("DEL")){
				out.println("parent.getAttachList();");
			}else if(proc.equals("FILEDEL")){
				out.println("parent.getAttachList('"+file_seq+"');");
			}else{
				out.println("parent.getAttachList('"+file_seq+"');");
				out.println("parent.document.f_s.file_seq.value="+file_seq);
			}
			if(!r_msg.contains("정상적")){
				out.println("alert('"+r_msg+"');");
			}
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	
	} else if(c.equals("c2003_p")) {
	
		out.println("<script type='text/javascript'>");
// 		out.println("try{parent.viewProgBar(false);}catch(e){}");
		
		if( "1".equals(r_code) ){
			
			if(proc.equals("DEL")){
				//out.println("alert('"+r_msg+"');");
				out.println("parent.getAttachList();");
			}else if(proc.equals("FILEDEL") || proc.equals("FILEDELALL")){
				//out.println("alert('"+r_msg+"');");
				out.println("parent.getAttachList('"+file_seq+"');");
			}else if(proc.equals("TRANS_UPDATE")){
				///// <<<<<<<<<<<<<<<<< 변경 일단 결재하도록 vidtem
				
				if ( fbword_detect_yn.equals("Y") ) {
					out.println("alert('금지어가 검출되었습니다.\\n검출 내용은 전송내역에서 확인 가능합니다.');");
				}
				
 				if(trans_gb.equals("02")){
					out.println("parent.popMessage('00')");
				}else{
					out.println("parent.popDocWrite();");
				}
				
			}else if(proc.equals("TRANS_RESERVE") || proc.equals("TRANS_RESERVE_DEL")){
				//out.println("alert('"+r_msg+"');");
				out.println("parent.dlClose('dl_tmp1');");
			}else{
				String flag = CommonUtil.isNull(paramMap.get("flag"));
				
				//out.println("alert('"+r_msg+"');");
				
				if(flag == ""){
					out.println("parent.getAttachList('"+file_seq+"');");
					out.println("parent.document.f_s.file_seq.value="+file_seq);
					
					if(!r_msg.contains("정상적")){
						out.println("alert('"+r_msg+"');");
					}
				}else if(flag != ""){
				
					out.println("parent.dlClose('dl_tmp');");
// 					out.println("parent.parent.dlClose('dl_" + id + "');");
					out.println("parent.goSearch();");
					
					if(!r_msg.contains("정상적")){
						r_msg = CommonUtil.getMessage(r_msg);
						out.println("alert('"+r_msg+"');");
					}
				}
			}
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
		
	}else if(c.equals("chownCall")){
		
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		out.println("alert('"+r_msg+"');");
		out.println("parent.$('#btn_file_search2').click();");
		out.println("</script>");
		
	}else if(c.equals("chmodCall")){
		
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		out.println("alert('"+r_msg+"');");
		out.println("parent.$('#btn_file_search2').click();");
		out.println("</script>");
		
	}else if(c.equals("renameCall")){
		
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		out.println("alert('"+r_msg+"');");		
		out.println("parent.$('#btn_file_search2').click();");
		out.println("</script>");
		
	}else if(c.equals("fileViewCall")){
		
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		out.println("alert('"+r_msg+"');");		
		out.println("</script>");
		
	}else if(c.equals("removeCall")){
		
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		out.println("alert('"+r_msg+"');");		
		
		String remote_target = CommonUtil.isNull(paramMap.get("remote_target"));
		if(remote_target.equals("right")){
			out.println("parent.$('#btn_file_search2').click();");
		}else{
			out.println("parent.$('#btn_file_search1').click();");
		}
		out.println("</script>");
		
	}else if(c.equals("copyCall")){
		
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		out.println("alert('"+r_msg+"');");		
		
		String remote_target = CommonUtil.isNull(paramMap.get("remote_target"));
		if(remote_target.equals("right")){
			out.println("parent.$('#btn_file_search2').click();");
		}else{
			out.println("parent.$('#btn_file_search1').click();");
		}
		out.println("</script>");
		
	}else if(c.equals("nullCopyCall")){
		
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		out.println("alert('"+r_msg+"');");		
		
		String remote_target = CommonUtil.isNull(paramMap.get("remote_target"));
		if(remote_target.equals("right")){
			out.println("parent.$('#btn_file_search2').click();");
		}else{
			out.println("parent.$('#btn_file_search1').click();");
		}
		out.println("</script>");
		
	}else if( c.equals("popUserAg_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		String flag			= CommonUtil.isNull(paramMap.get("flag"));
		String group_cd		= CommonUtil.isNull(paramMap.get("group_cd"));
		String group_nm		= CommonUtil.isNull(paramMap.get("group_nm"));
		String group_desc	= CommonUtil.isNull(paramMap.get("group_desc"));
		String user_nms		= CommonUtil.isNull(paramMap.get("user_nms"));
		
		if(flag.equals("group_udt")) {
			flag = "추가";
		} else {
			flag = "삭제";
		}
		
		if( "1".equals(r_code) ){
			out.println("alert('" + user_nms.replaceFirst(".$","") + " 님을 " + flag + " 했습니다');");
			/* out.println("parent.popUserAg('"+group_cd+"','"+group_nm+"','"+group_desc+"');"); */
			out.println("parent.goSearch('"+group_cd+"','"+group_nm+"','"+group_desc+"');");
		}else{
			out.println("alert('"+r_msg+"');");
		}
		out.println("</script>");
	}else if(c.equals("cronTabView_udt")){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		String admYn = ""; 
		admYn = CommonUtil.isNull(rMap.get("adm"));
		
		if(!admYn.equals("") && !admYn.isEmpty()){
			out.println("alert('처리완료');");
			out.println("parent.document.getElementById('if_admin08').contentWindow.cronTabList2();");
		}else{
			out.println("alert('처리완료');");
			out.println("parent.document.getElementById('if_work06').contentWindow.cronTabList2();");
		}

		out.println("parent.dlClose('dl_p06');");  
		out.println("</script>");  
	}else if( c.equals("a1401_p") ){
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		out.println("alert('호출 완료');");
		out.println("</script>");
		
	}else if( c.equals("a1401_cronjob_import") ){
	
		if( "1".equals(r_code) ){
			out.println("<script type='text/javascript'>");
			out.println("alert('"+r_msg+"');");
			out.println("parent.dlClose('dl_import');");
		}else if( "-1".equals(r_code) ){
			String job_kind	= CommonUtil.isNull(rMap.get("s_job_kind"));
			
			List<Map<String,String>> mExErrorList = (List<Map<String,String>>)rMap.get("mExErrorList");
			out.println("<textarea id='jTmp' style='display:none;'>"+CommonUtil.toJsonList(mExErrorList)+"</textarea>");
			
			out.println("<script type='text/javascript'>");
			out.println("alert('"+r_msg+"');");
			
// 			out.println("var r_msg_1 = '" + r_msg_1.replaceAll("\n", "&quot;n") + "';");
// 			out.println("alert(r_msg_1.replace(/&quot;n/g,'\\n'));");
			out.println("var r_msg_1 = '" + r_msg_1.replaceAll("\n", "\\\\n") + "';");
			out.println("alert(r_msg_1);");
// 			"<br />
			out.println("parent.dlClose('dl_import');");
// 			out.println("top.popInsExcelJob('" + job_kind + "', $('#jTmp').val());");
			out.println("$('#jTmp').remove();"); 
		} else {
			out.println("<script type='text/javascript'>");
			out.println("alert('"+r_msg+"');");
			out.println("parent.dlClose('dl_import');");
		}
		String s_job_ids = CommonUtil.isNull(rMap.get("s_job_ids"));
		out.println("var s_job_ids = '" + s_job_ids.replaceAll("\n", "\\\\n") + "';");
		out.println("parent.getDefJobExcelList(s_job_ids);");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		out.println("</script>");
	}else if(c.equals("ctmCalSync_ctm")){
	
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		
		String cal_cd	= CommonUtil.isNull(rMap.get("cal_cd"));
		String cal_y	= CommonUtil.isNull(rMap.get("cal_y"));
		
		if( "1".equals(r_code) ){
			out.println("alert('"+r_msg+"');");
			out.println("parent.goSearch('"+cal_cd+"', '"+cal_y+"');");
		}else{
			out.println("alert('"+r_msg+"');");
			out.println("parent.goSearch('"+cal_cd+"', '"+cal_y+"');");
		}
		out.println("</script>");
	}else if(c.equals("ctmCalView_ctm")){
	
		out.println("<script type='text/javascript'>");
		out.println("try{parent.viewProgBar(false);}catch(e){}");
		
		String cal_cd	= CommonUtil.isNull(rMap.get("cal_cd"));
		String cal_y	= CommonUtil.isNull(rMap.get("cal_y"));
		
		if( "1".equals(r_code) ){
			out.println("alert('"+r_msg+"');");
// 			out.println("parent.goSearch('"+cal_cd+"', '"+cal_y+"');");
// 			out.println("top.dlClose('dl_p06');");
// 			out.println("top.popCtmCalSync('"+cal_cd+"', '"+cal_y+"');");
// 			out.println("top.goSearch('"+cal_y+"');");
			out.println("top.popCtmCalSync('"+cal_cd+"', '"+cal_y+"');");
		}else{
			out.println("alert('"+r_msg+"');");
			out.println("parent.goSearch('"+cal_cd+"', '"+cal_y+"');");
		}
		out.println("</script>");
	}
%>
</body>
</html>



