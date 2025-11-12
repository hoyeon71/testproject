<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb = null;
	/* String bGb[] = null; */
	String sTmp = "";
	
	// 메뉴별 통계 조회시 필요
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
// 	out.println("s_job_kind :"+s_job_kind);
%>


<div style='padding:3px;'>

<div id="leftTree_C10" >
<ul  >
	<li id='tree_cg2' class='expanded folder'><span>시스템구분</span><ul>
<%
	aGb = "1510";
	/* bGb = CommonUtil.getMessage("CATEGORY.GB.15.GB.SCHEDULE").split(","); */
	
	/* IPL 사용자의 메뉴구성 */
	/* if(SS_USER_GB.equals("04") || SS_USER_GB.equals("06")){ */
	  /*  for(int i=0;i<aGb.length;i++){ */
	      String url = sContextPath+"/works.do?c=c"+aGb;
	      /* if("1501".equals(aGb)||"1502".equals(aGb)) url += ("&s_ctmcond_yn=N"); */
	      
	      /* if("1505".equals(aGb)) url += ("&s_err_act_yn=N");
	      if("1509".equals(aGb)) url += ("&s_del_yn=N");
	      
	      if("1511".equals(aGb)||"1513".equals(aGb)) url += ("&s_job_kind=DR"); */
	      /* if("1512".equals(aGb)||"1514".equals(aGb)) url += ("&s_job_kind=IPL");
	      if("1512_D".equals(aGb)||"1514_D".equals(aGb)) url += ("&s_job_kind=IPL_D"); */  
	       
	      out.println("<li id='tree_"+aGb+"'><span><a href='#' ><span onclick=\"postHref('"+url+"','_self');\" >"+CommonUtil.getMessage("CATEGORY.GB.15.GB."+aGb)+"</span></a></span></li>");
	   /* } */
	/* 스케줄 사용자의 메뉴구성 */   
	/* }else{ */
	/*    for(int i=0;i<bGb.length;i++){
	      String url2 = sContextPath+"/works.do?c=c"+bGb[i]; 
	      if("1501".equals(bGb[i])||"1502".equals(bGb[i])) url2 += ("&s_ctmcond_yn=N");
	      
	      if("1505".equals(bGb[i])) url2 += ("&s_err_act_yn=N");
	      if("1509".equals(bGb[i])) url2 += ("&s_del_yn=N");
	      
	      out.println("<li id='tree_"+bGb[i]+"'><span><a href='#' ><span onclick=\"postHref('"+url2+"','_self');\" >"+CommonUtil.getMessage("CATEGORY.GB.15.GB.SCHEDULE."+bGb[i])+"</span></a></span></li>");
	   } */
	/* } */
	
	if("Y".equals(CommonUtil.getMessage("CTM.YN"))){
	   out.println("<li id='tree_1505_em'><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=c1505_em','_self');\" >"+CommonUtil.getMessage("CATEGORY.GB.15.GB.1505_em")+"</span></a></span></li>");
	}
	
	out.println("</ul></li>");
%>
</ul>
</div>

</div>


<script type='text/javascript'>
var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_C10 > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_C10').data('init')!='Y'){
			$('#leftTree_C10').data('init','Y');
			
			var tree = $('#leftTree_C10').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};
$('#leftTree_C10 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_C10").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_C10"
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
