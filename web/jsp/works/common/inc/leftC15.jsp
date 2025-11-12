<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb[] = null;
	String sTmp = "";
	
	// 메뉴별 통계 조회시 필요
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
%>


<div style='padding:3px;'>

<div id="leftTree_C15" >
<ul  >
<%
	aGb = CommonUtil.getMessage("CATEGORY.GB.15.GB").split(",");
	for(int i=0;i<aGb.length;i++){
		String url = sContextPath+"/works.do?c=c"+aGb[i];
		if("1501".equals(aGb[i])||"1502".equals(aGb[i])) url += ("&s_ctmcond_yn=N");
		
		if("1505".equals(aGb[i])) url += ("&s_err_act_yn=N");
		if("1509".equals(aGb[i])) url += ("&s_del_yn=N");
		
		if("1503".equals(aGb[i]) || "1505".equals(aGb[i]) || "1506".equals(aGb[i])
			||"1509".equals(aGb[i]) || "1516".equals(aGb[i]) ) {
			url += ("&s_job_kind=" + s_job_kind);
			
			String s_job_gb = CommonUtil.isNull(paramMap.get("s_job_gb"));
			if(s_job_kind.equals("CHK_L")) {
				url += ("&s_job_gb=" + s_job_gb);
			}
		}
		
		if("1511".equals(aGb[i])||"1513".equals(aGb[i])) url += ("&s_job_kind=DR");
		if("1512".equals(aGb[i])||"1514".equals(aGb[i])) url += ("&s_job_kind=IPL");
		if("1512_D".equals(aGb[i])||"1514_D".equals(aGb[i])) url += ("&s_job_kind=IPL_D");
		
		out.println("<li id='tree_"+aGb[i]+"'><span><a href='#' ><span onclick=\"postHref('"+url+"','_self');\" >"+CommonUtil.getMessage("CATEGORY.GB.15.GB."+aGb[i])+"</span></a></span></li>");
		
	}
	
	if("Y".equals(CommonUtil.getMessage("CTM.YN"))){
		out.println("<li id='tree_1505_em'><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=c1505_em','_self');\" >"+CommonUtil.getMessage("CATEGORY.GB.15.GB.1505_em")+"</span></a></span></li>");
	}
%>
</ul>
</div>

</div>


<script type='text/javascript'>
var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_C15 > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_C15').data('init')!='Y'){
			$('#leftTree_C15').data('init','Y');
			
			var tree = $('#leftTree_C15').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};
$('#leftTree_C15 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_C15").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_C15"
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
