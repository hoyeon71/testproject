<%@page import="com.ghayoun.ctm.xml.DoSysoutData"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ghayoun.works.domain.DocBean" %>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String aGb[] = null;
	String sTmp = "";

	String[] myInfo = CommonUtil.getMessage("MYINFO.GB").split(",");  
	String[] myDoc = CommonUtil.getMessage("MYDOC.GB").split(",");  
	String[] approvalDoc = CommonUtil.getMessage("APPROVAL.DOC.GB").split(",");  
	String[] approvalLine = CommonUtil.getMessage("APPROVAL.LINE.GB").split(",");  
	
	List<DocBean> myDocCntList = (List<DocBean>)request.getAttribute("myDocCntList");
	List<DocBean> approvalDocCntList = (List<DocBean>)request.getAttribute("approvalDocCntList");
	
	Map<String,Integer> myCntMap       = new HashMap<String,Integer>();
	Map<String,Integer> approvalCntMap = new HashMap<String,Integer>();
	
	if(myDocCntList != null && !myDocCntList.isEmpty()) {
		DocBean bean = myDocCntList.get(0);
		int cnt = 0;
		for (String code : myDoc) {
			if ("01".equals(code)) {
		        cnt = Integer.parseInt(CommonUtil.isNull(bean.getDoc_cnt_01()));
		      }
			myCntMap.put(code, cnt); 
	    }
	}
	if (approvalDocCntList != null && !approvalDocCntList.isEmpty()) {
	    DocBean bean = approvalDocCntList.get(0);
	    int cnt = 0;
	    for (String code : approvalDoc) {  
	      
	      if ("01".equals(code)) {
	        cnt = Integer.parseInt(CommonUtil.isNull(bean.getDoc_cnt_01()));
	      }
	      approvalCntMap.put(code, cnt);
	    }
	  }
%>

<style>
  /* leftTree_C01 내부 fancytree-title의 fileCount만 숨김 */
  #leftTree_C01 .fancytree-title .fileCount {
    display: none !important;
  } 
</style>

<script type='text/javascript'>
	function getUserMsgChkCnt(){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userMsgChkCnt&s_user_cd=<%=SS_USER_CD %>';  
		
		var xhr = new XHRHandler( url, null
				,function(){
					var xmlDoc = this.req.responseXML;
					if(xmlDoc==null){
						try{viewProgBar(false);}catch(e){}
						//alert('접속에러');
						return false;
					}
					if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
						goCommonError('<%=sContextPath %>','_self',$(xmlDoc).find('msg_code').text());
						return false;
					}
					$(xmlDoc).find('doc').each(function(){
						
						var items = $(this).find('items');
						
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){  
						}else{
							items.find('item').each(function(i){
								var total_count = $(this).find('total_count').text();
								
								setTimeout(function(){    
									if(total_count=='0'){
										$('#ly_user_msg_chk_cnt').remove();
									}else{ 
										$('#ly_0105').append("<span id='ly_user_msg_chk_cnt' style='font-size:7px;color:orange;'>("+total_count+")</span>");
										  
										var tree = $('#leftTree_C01').fancytree('getTree'); 
// 										tree.reload();     
									}
								},500);
							});
						}
						
					});
				}
		, null );
		
		xhr.sendRequest(); 
	}
</script>


<div style='padding:3px;'>
	<div id="leftTree_C01" >
	<ul  >
	<%
		//내정보 
		out.println("<li id='tree_" + 0106 + "_cg' class='cg folder'>" + CommonUtil.getMessage("CATEGORY.GB.01.GB.0106") + "<ul>");
		for(int n=0;n<myInfo.length;n++){ 
			out.println(
						"<li id='tree_"	+ 0106 + "_" + myInfo[n] 
						+ "' ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=c"+myInfo[n]+"','_self');\" >" 
						+ CommonUtil.getMessage("MYINFO.GB." + myInfo[n] + "") 
						+ "</span></a></span></li>"); 
		}
		out.println("</ul></li>"); 
		
		//요청문서함
		out.println("<li id='tree_" + 0107 + "_cg' class='cg folder'>" + CommonUtil.getMessage("CATEGORY.GB.01.GB.0107") + "<ul>"); 
		for(String code : myDoc){
			String label = CommonUtil.getMessage("MYDOC.GB." + code);
			int cnt = myCntMap.getOrDefault(code, 0);
			String text = label;
		    if("01".equals(code)) text += "[" + cnt + "]";
			
			out.println(
				    "<li id='tree_0107_" + code + "'>"
				    + "<span><a href='#'>"
				    + "<span onclick=\"postHref('"
				      + sContextPath + "/works.do?c=c0202"
				      + "&s_doc_state=" + code
				      + "&s_user_cd="  + SS_USER_CD
				    + "','_self');\">"
				    + text
				    + "</span></a></span>"
				    + "</li>"
				  );
		}
		out.println("</ul></li>");  	 
		
		//승인문서함
		out.println("<li id='tree_" + "0108" + "_cg' class='cg folder'>" + CommonUtil.getMessage("CATEGORY.GB.01.GB.0108") + "<ul>");
		for(String code : approvalDoc){
			String label = CommonUtil.getMessage("APPROVAL.DOC.GB." + code);
			
			int cnt = approvalCntMap.getOrDefault(code, 0);
			
			String text = label; 
		    if("01".equals(code)) text += "[" + cnt + "]";
			
			out.println(
				    "<li id='tree_0108_" + code + "'>"
				    + "<span><a href='#'>"
				    + "<span onclick=\"postHref('"
				      + sContextPath + "/works.do?c=c0203"
				      + "&s_approval_state=" + code
				      + "&s_approval_user_cd=" + SS_USER_CD
				    + "','_self');\">"
				    + text
				    + "</span></a></span>"
				    + "</li>"
				  );
		}
		out.println("</ul></li>");
		
		//결재선 
		out.println("<li id='tree_" + "0109" + "_cg' class='cg folder'>" + CommonUtil.getMessage("CATEGORY.GB.01.GB.0109") + "<ul>");
		
		if("99".equals(SS_USER_GB)){
			out.println("<li class='fancytree-ico-add' ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=c0201&gb=A','_self');\" >"+CommonUtil.getMessage("CATEGORY.GB.02.GB.0201")+"[공통]</span></a></span></li>");
		} 
		out.println("<li class='fancytree-ico-add' ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=c0201','_self');\" >"+CommonUtil.getMessage("CATEGORY.GB.02.GB.0201")+"</span></a></span></li>");
		out.println("<li id='tree_0103'><span id='ly_0103'><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=c0103','_self');\" >"+CommonUtil.getMessage("CATEGORY.GB.01.GB.0103")+"</span></a></span></li>");
		
		out.println("</ul></li>");   	 
	
		//가능서버-계정 
		out.println("<li id='tree_0110'><span id='ly_0110'><a href='#' ><span onclick=\"popGroupAg('"+SS_USER_CD+"');\" >"+CommonUtil.getMessage("CATEGORY.GB.01.GB.0110")+"</span></a></span></li>");
	// 	System.out.println(SS_USER_CD);
	// 	System.out.println(encodeURIComponent(SS_USER_CD));
	// 	out.println("<li id='tree_0110'><span id='ly_0110'><a href='#' ><span onclick=\"popGroupAg(encodeURIComponent('"+SS_USER_CD+"'));\" >"+CommonUtil.getMessage("CATEGORY.GB.01.GB.0110")+"</span></a></span></li>");    
	// 														url+='&s_c_cd='+encodeURIComponent(c_cd);
		aGb = CommonUtil.getMessage("CATEGORY.GB.01.GB").split(",");
		
		if("99".equals(SS_USER_GB)){    
			out.println("<li id='tree_"+aGb[0]+"'><span id='ly_"+aGb[0]+"'><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=c"+aGb[0]+"','_self');\" >"+CommonUtil.getMessage("CATEGORY.GB.01.GB."+aGb[0])+"</span></a></span></li>");
		}
		
		out.println("<li id='tree_"+aGb[1]+"'><span id='ly_"+aGb[1]+"'><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=c"+aGb[1]+"','_self');\" >"+CommonUtil.getMessage("CATEGORY.GB.01.GB."+aGb[1])+"</span></a></span></li>");
		
		for(int i=0;i<aGb.length;i++){
			if( "0105".equals(aGb[i]) && !"c0105".equals(c) ){   
				out.println("<script>getUserMsgChkCnt();</script>");    
			}  
		}
	%>
	</ul>
	</div>
</div>

<div id="dl_p21" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p21' name='if_p21' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>


<script type='text/javascript'>
var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_C01 > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_C01').data('init')!='Y'){
			$('#leftTree_C01').data('init','Y');
			
			var tree = $('#leftTree_C01').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};
$('#leftTree_C01 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_C01").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_C01"
		,store: "cookie" 
	}
	,clickFolderMode:2
	,selectMode:1
	,init:function(e,d){
		$(window).unbind('resizestop').bind('resizestop',resizeLeft);
		resizeLeft.call();
	}
});

function popGroupAg(user_cd){
	
	var url = '<%=sContextPath %>/works.do?pop_if=P21&c=popGroupAg&user_cd='+ user_cd +'&readonly=Y';  
	
	if(dlMap.containsKey('dl_p21')) dlClose('dl_p21');
	$('#if_p21').width(1300).height(500);
	dlPopIframe01('dl_p21','서버정보',$('#if_p21').width(),$('#if_p21').height(),true);
	
	var form = document.createElement("form");

    form.setAttribute("charset", "UTF-8");

    form.setAttribute("method", "Post");  //Post 방식
    document.body.appendChild(form);
	
	setTimeout(function(){
		dlFrontView('dl_p21');
		form.target = "if_p21";   
		form.action = url;		 
		form.submit();
	}, 300);
	
}

</script>
