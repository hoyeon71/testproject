<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb[] 	= null;
	String aGc[] 	= null;
	String aGd[] 	= null;
	String sTmp 	= "";
	String sDbms 	= "";
	String sSql 	= "";
	
	String s_c_gb = CommonUtil.isNull(paramMap.get("s_c_gb"));
	List<MetaDbBean> metaDbList = CommonUtil.getMetaDbList();
%>


<div style='padding:3px;'>

<div id="leftTree_A02" >
<ul  >
<!-- 솔루션설정 > 기본설정 -->
<%

	String[] aTmp_4 = CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB").split(",");
	out.println("<li id='tree_sol0' class='folder' >"+"기본설정");
	out.println("<ul>");
	aGb = CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp_4[0]+".TYPE")+".GB").split(",");
	out.println("<li id='tree_"+aTmp_4[0]+"_"+aGb[0]+"'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aTmp_4[0]+"&layout_gb=A02&s_c_gb="+aGb[0]+"','_self');\" >"+CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp_4[0]+".TYPE")+".GB."+aGb[0])+"</span></a></span>");
	aGb = CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp_4[0]+".TYPE")+".GB").split(",");
	out.println("<li id='tree_"+aTmp_4[0]+"_"+aGb[1]+"'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aTmp_4[0]+"&layout_gb=A02&s_c_gb="+aGb[1]+"','_self');\" >"+CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp_4[0]+".TYPE")+".GB."+aGb[1])+"</span></a></span>");
	out.println("</ul>");
	out.println("</li>"); 
%>
<!-- 솔루션설정 > 업무설정 -->
<%
	String aTmp_3 = "0301";
	out.println("<li id='tree_"+aTmp_3+"' class='folder' >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp_3));
	out.println("<ul>");
// 	aGb = CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp_3+".TYPE")+".GB").split(",");
// 	for(int i=5;i<aGb.length;i++){
// 		out.println("<li id='tree_"+aTmp_3+"_"+aGb[i]+"'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aTmp_3+"&layout_gb=A02&s_c_gb="+aGb[i]+"','_self');\" >"+CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp_3+".TYPE")+".GB."+aGb[i])+"</span></a></span>");
// 	}
	out.println("<li id='tree_account'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0303&layout_gb=A02','_self');\" >수집제외계정</span></a></span></li>"); //21.07.05 계정관리 페이지 추가
	out.println("<li id='tree_account'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0304&layout_gb=A02','_self');\" >공통접근경로</span></a></span></li>"); //21.11.02 공통접근경로 설정 페이지 추가
	out.println("</ul></li>");
%>
<!-- 솔루션설정 > 솔루션배치 -->
<%
	String aTmp = "0302";
	out.println("<li id='tree_sol1' class='folder' >"+"솔루션배치");
	out.println("<ul>");
	aGc = CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp+".TYPE")+".GB").split(",");
	out.println("<li id='tree_"+aTmp+"_"+aGc[0]+"'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aTmp+"&layout_gb=A02&s_c_gb="+aGc[0]+"','_self');\" >"+CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp+".TYPE")+".GB."+aGc[0])+"</span></a></span>");
	out.println("</ul></li>");
%>
<!-- 솔루션설정 > 메뉴권한 -->
<%
// 	out.println("<li id='tree_sol2' class='folder'><span>메뉴권한</span><ul>");
// 	aGb = CommonUtil.getMessage("USER.GB").split(",");
// 	for(int i=0;i<aGb.length;i++){
// 		if("99".equals(aGb[i])) continue;
// 		out.println("<li id='tree_"+aGb[i]+"'><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0201&layout_gb=A02&s_user_gb="+aGb[i]+"','_self');\" > "+CommonUtil.getMessage("USER.GB."+aGb[i])+"</span></a></span></li>");
// 	}
// 	out.println("</ul></li>");
%>
<!-- 솔루션설정 > 게시판 -->
<%
	out.println("<li id='tree_sol3' class='folder'><span>게시판</span><ul>");
	aGd = CommonUtil.getMessage("ADMIN.CATEGORY.GB.07.GB").split(",");
	for(int i=0;i<aGd.length;i++){
		out.println("<li id='tree_"+aGd[i]+"' ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aGd[i]+"&layout_gb=A02','_self');\" >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.07.GB."+aGd[i])+"</span></a></span></li>");
	}
	out.println("</ul></li>");
%>
<!-- 솔루션설정 > 중복로그인방지&작업 콘솔로그 -->
<%
	out.println("<li id='tree_sol4' class='folder' >"+"중복로그인방지");
	out.println("<ul>");
	aGc = CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp+".TYPE")+".GB").split(",");
	out.println("<li id='tree_"+aTmp+"_"+aGc[2]+"'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aTmp+"&layout_gb=A02&s_c_gb="+aGc[2]+"','_self');\" >"+CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp+".TYPE")+".GB."+aGc[2])+"</span></a></span>");
	out.println("</ul></li>");
	
	out.println("<li id='tree_sol5' class='folder' >"+"작업(SUB)콘솔로그");
	out.println("<ul>");
	aGc = CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp+".TYPE")+".GB").split(",");
	out.println("<li id='tree_"+aTmp+"_"+aGc[4]+"'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aTmp+"&layout_gb=A02&s_c_gb="+aGc[4]+"','_self');\" >"+CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp+".TYPE")+".GB."+aGc[4])+"</span></a></span>");
	out.println("</ul></li>");
%>
<!-- 솔루션설정 > 메뉴관리 -->
<%
	out.println("<li id='tree_sol5' class='folder' >"+"메뉴관리"); 
	out.println("<ul>");
	aGc = CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp+".TYPE")+".GB").split(",");
	
	
	aGd = CommonUtil.getMessage("ADMIN.CATEGORY.GB.08.GB").split(",");
	for(int i=0;i<aGd.length;i++){
		out.println("<li id='tree_"+aGd[i]+"' ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aGd[i]+"&layout_gb=A02','_self');\" >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.08.GB."+aGd[i])+"</span></a></span></li>");
	}
	
	out.println("</ul></li>");
%>
<!-- 솔루션설정 > 인사동기화 -->
<%
	out.println("<li id='tree_"+aTmp+"' class='folder' >"+"인사동기화");
	out.println("<ul>");
	String aGe = "Q_SYNC_USER_YN";
	out.println("<li id='tree_"+aTmp+"_"+aGe+"'  ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aTmp+"&layout_gb=A02&s_c_gb="+aGe+"','_self');\" >"+CommonUtil.getMessage("CUSTOM."+CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB."+aTmp+".TYPE")+".GB."+aGe)+"</span></a></span>");
	out.println("</ul>");
	out.println("</li>");
%>
<!-- 솔루션설정 > DB연동 -->
<% 
	out.println("<li id='tree_DB' class='folder'><span>DBMS</span><ul>");
	out.println("<li class='fancytree-ico-add' ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a1101_n&layout_gb=A02','_self');\" >DB추가</span></a></span></li>");

	for(int i=1; i <= 2; i++) {
		if(i==1) {
			/* 환경설정 > DB연동 > 연동정보목록 */
			out.println("<li id='tree_DB01' class='folder'><span>연동정보</span><ul>");
		} else {
			/* 환경설정 > DB연동 > SQL Query목록 */
			out.println("<li id='tree_DB02' class='folder'><span>SQL Query</span><ul>");
		}
		aGb = CommonUtil.getMessage("DB.GB").split(",");
		for(int j=0;j<aGb.length;j++){
			out.println("<li id='tree_"+aGb[j]+"_"+i+"' class='folder'>"+CommonUtil.getMessage("DB.GB."+aGb[j])+"</li>");
		}
		out.println("</ul></li>");
	}
	out.println("</ul></li>");
%>

<%
	for(int i=0;metaDbList!=null&&i<metaDbList.size();i++){
		MetaDbBean bean = metaDbList.get(i);
		
		if("".equals(CommonUtil.isNull(bean.getDb_cd()))) continue;
		
		sDbms = "<li '#tree_"+CommonUtil.isNull(bean.getDb_gb())+"_"+CommonUtil.isNull(bean.getDb_cd())+"_1' ><span><a href='#' ><span onclick=\\\"postHref('"+sContextPath+"/works.do?c=a1101&layout_gb=A02&s_db_cd="+CommonUtil.isNull(bean.getDb_cd())+"','_self');\\\" > "+CommonUtil.isNull(bean.getDb_nm())+"1111"+"</span></a></span></li>";

		out.println("<script type='text/javascript'>");
		out.println("if($('#tree_"+CommonUtil.isNull(bean.getDb_gb())+"_1 ul').length<1) $('#tree_"+CommonUtil.isNull(bean.getDb_gb())+"_1').append('<ul></ul>');");
		out.println("$('#tree_"+CommonUtil.isNull(bean.getDb_gb())+"_1 ul').append(\""+sDbms+"\");");
		out.println("</script>");
		
		sSql = "<li '#tree_"+CommonUtil.isNull(bean.getDb_gb())+"_"+CommonUtil.isNull(bean.getDb_cd())+"_2'><span><a href='#' ><span onclick=\\\"postHref('"+sContextPath+"/works.do?c=a1201&layout_gb=A02&s_db_cd="+CommonUtil.isNull(bean.getDb_cd())+"','_self');\\\" > "+CommonUtil.isNull(bean.getDb_nm())+"</span></a></span></li>";
		
		out.println("<script type='text/javascript'>");
		out.println("if($('#tree_"+CommonUtil.isNull(bean.getDb_gb())+"_2 ul').length<1) $('#tree_"+CommonUtil.isNull(bean.getDb_gb())+"_2').append('<ul></ul>');");
		out.println("$('#tree_"+CommonUtil.isNull(bean.getDb_gb())+"_2 ul').append(\""+sSql+"\");");
		out.println("</script>");
		
	}
%>
</ul>
</div>

</div>

<script type='text/javascript'>
var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_A02 > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_A02').data('init')!='Y'){
			$('#leftTree_A02').data('init','Y');
			
			var tree = $('#leftTree_A02').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};
$('#leftTree_A02 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_A02").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_A02"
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
