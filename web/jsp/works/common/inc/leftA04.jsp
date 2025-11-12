<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb[] = null;
	String sTmp = "";
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	
	String addGb = "";
	if(!"".equals(s_job_kind)) addGb = "-"+s_job_kind;
	
	//관리자 페이지 확인 값
	String adm = CommonUtil.isNull(paramMap.get("adm"));
	String admYn = "";
	if(adm.equals("Y")) admYn = "&adm=Y";
%>


<div style='padding:3px;'>

<div id="leftTree_A04<%=addGb %>" >

<ul  >
<%
	if("CTM".equals(s_job_kind)){
		String[] ctmGbs = CommonUtil.getMessage("CTM.GB").split(",");
		for(int n=0;n<ctmGbs.length;n++){
			String data_center = CommonUtil.isNull(ctmGbs[n]);
			if("".equals(data_center)) continue;
			out.println("<li id='tree_ctm_"+data_center+"' class='folder'>"+CommonUtil.getMessage("CTM."+data_center+".NM")+"<ul>");
			
			List<String> calList = CtmEmDb.getInstance().getCalList(data_center);
			for(int i=0;i<calList.size();i++){
				String cd = calList.get(i);
				out.println("<li id='tree_ctm_"+data_center+"_"+cd+"' class='folder'>"+cd+"<ul>");
				
				out.println("<li id='tree_ctm_"+data_center+"_"+cd+"__1' ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0401_ctm&s_job_kind="+s_job_kind+"&s_data_center="+data_center+"&s_cal_cd="+cd+"&s_year="+CommonUtil.getCurDate("Y")+"','_self');\" >"+CommonUtil.getCurDate("Y")+"</span><span id='"+cd+CommonUtil.getCurDate("Y")+"' style='color:red;'> [설정안됨]</span></a></span></li>");
				out.println("<li id='tree_ctm_"+data_center+"_"+cd+"__2' ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0401_ctm&s_job_kind="+s_job_kind+"&s_data_center="+data_center+"&s_cal_cd="+cd+"&s_year="+(Integer.parseInt(CommonUtil.getCurDate("Y"))+1)+"','_self');\" >"+(Integer.parseInt(CommonUtil.getCurDate("Y"))+1)+"</span><span id='"+cd+(Integer.parseInt(CommonUtil.getCurDate("Y"))+1)+"' style='color:red;'> [설정안됨]</span></a></span></li>");
				
				out.println("</ul></li>");
			}
			
			out.println("</ul></li>");
		}
		
	}else{
		List<CommonBean> codeList = CommonUtil.getCustomCodeList("CAL_CD");
		
		List<CommonBean> calExList = CommonUtil.getCalExList(null,null);
		Map<String,String> mEx = new HashMap<String,String>();
		for(int i=0;i<calExList.size();i++){
			mEx.put(calExList.get(i).getCal_cd(),calExList.get(i).getM_cal_nm());
		}
		
		String date 	= CommonUtil.getCurDate("Y"); 
			
		out.println("<li id='tree_Calendars' class='folder'>Calendars");
		out.println("<ul>");
		for(int j=0; codeList!=null && j<codeList.size(); j++){
			CommonBean bean = codeList.get(j);
			
			String cd = CommonUtil.isNull(bean.getC_cd());
			String nm = CommonUtil.isNull(bean.getC_nm());
			
			if("ETC".equals(cd)) continue;
			
			if("Y".equals(bean.getC_etc_1())) nm += " ("+CommonUtil.isNull(mEx.get(cd),"-")+")";
			
 			out.println("<li id='tree_"+cd+"__"+(j)+"' ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0401&s_cal_cd="+cd+"&s_year="+date+admYn+"','_self');\" >"+nm+"</span><span id='"+cd+date+"' style='color:red;'> [설정안됨]</span></a></span></li>");
		}
 		out.println("</ul>");
 		out.println("</li>");
		
		if(SS_USER_GB.equals("99") && adm.equals("Y")) {
			out.println("<li id='tree_Admin' class='folder'>관리자");
			out.println("<ul>");
			out.println("<li id='tree_cal_admin' ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0401&s_c_gb=CAL_CD&adm=Y','_self');\" >캘린더코드설정</span></a></span>");
			out.println("<li id='tree_cal_select' ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0402&s_c_gb=CAL_CD&adm=Y','_self');\" >CTM 캘린더 조회</span></a></span>");
			out.println("</ul>");  
			out.println("</li>");
		}
		
	}
	
%>
</ul>
</div>

</div>
<%
if("CTM".equals(s_job_kind)){
	String[] ctmGbs = CommonUtil.getMessage("CTM.GB").split(",");
	for(int n=0;n<ctmGbs.length;n++){
		String data_center = CommonUtil.isNull(ctmGbs[n]);
		
		List<Map<String,String>> calYList = CtmEmDb.getInstance().getCalYList(data_center);
		for(int i=0;calYList!=null&&i<calYList.size();i++){
			Map<String,String> m = calYList.get(i);
			String cal_cd = m.get("cal_cd");
			String cal_y = m.get("cal_y");
				
			if( CommonUtil.getCurDate("Y").equals(cal_y) || ((Integer.parseInt(CommonUtil.getCurDate("Y"))+1)+"").equals(cal_y) ){
				out.println("<script type='text/javascript'>");
				out.println("$('#"+cal_cd+cal_y+"').remove();");
				out.println("</script>");
			}
		}
	}
	
}else{
	List<CommonBean> calYList = CommonUtil.getCalYList();
	for(int i=0;calYList!=null&&i<calYList.size();i++){
		CommonBean bean = calYList.get(i);
		
		if( CommonUtil.getCurDate("Y").equals(bean.getCal_y()) || ((Integer.parseInt(CommonUtil.getCurDate("Y"))+1)+"").equals(bean.getCal_y()) ){
			out.println("<script type='text/javascript'>");
			out.println("$('#"+bean.getC_cd()+bean.getCal_y()+"').remove();");
			out.println("</script>");
		}
	}
}
	
%>


<script type='text/javascript'>

var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_A04<%=addGb %> > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_A04<%=addGb %>').data('init')!='Y'){
			$('#leftTree_A04<%=addGb %>').data('init','Y');
			
			var tree = $('#leftTree_A04<%=addGb %>').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};
$('#leftTree_A04<%=addGb %> > ul').height(2000).css('overflowX','hidden');
$("#leftTree_A04<%=addGb %>").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_A04<%=addGb %>"
		,store: "cookie" 
	}
	,clickFolderMode:2
	,selectMode:1
	,init:function(e,d){
		$(window).unbind('resizestop').bind('resizestop',resizeLeft);
		resizeLeft.call();
	}
});

</script>
