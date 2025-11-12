<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String c = CommonUtil.isNull(paramMap.get("c"));
	String s_dept_cd = CommonUtil.isNull(paramMap.get("s_dept_cd"));

	String aGb[] = null;
	String bGb[] = null;
	String sTmp = "";
	
	//List<CommonBean> deptList = CommonUtil.getDeptList();
	//List<CommonBean> groupList = CommonUtil.getGroupList();
%>


<div style='padding:3px;'>
	
	
<div id="leftTree_A13" >  
<ul  >
<%
	aGb = CommonUtil.getMessage("ADMIN.CATEGORY.GB.13.GB").split(",");
	bGb = CommonUtil.getMessage("DOC.APPROVAL.STATE").split(",");
	  
	out.println("<li><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aGb[0]+"','_self');\" >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.13.GB."+aGb[0])+"</span></a></span></li>");
	out.println("<li><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aGb[1]+"','_self');\" >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.13.GB."+aGb[1])+"</span></a></span></li>");  
 	out.println("<li><span><a href='#' ><span id='link_doc_approval_state_"+bGb[1]+"' onclick=\"postHref('"+sContextPath+"/works.do?c=a1303&s_approval_state="+bGb[1]+"&s_approval_user_cd="+SS_USER_CD+"','_self');\" >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.13.GB.1303")+"</span></a></span>");
 	/* out.println("<li><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aGb[3]+"&s_c_gb=JOB_WORK','_self');\" >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.13.GB."+aGb[3])+"</span></a></span></li>"); */  //작업별 권한 현황 숨김 처리(퍼블리싱 작업)
	
 	/* 정기 작업 등록 a1305*/
 	out.println("<li><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aGb[4]+"&s_doc_state=02&regular=Y"+"','_self');\" >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.13.GB."+aGb[4])+"</span></a></span></li>");
 	/* 비정기 작업 수행 a1306*/
 	out.println("<li><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aGb[4]+"&s_doc_state=02&irregular=Y"+"','_self');\" >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.13.GB."+aGb[5])+"</span></a></span></li>");
 	/* 전체 결재 현황 a1307*/
 	out.println("<li><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aGb[6]+"','_self');\" >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.13.GB."+aGb[6])+"</span></a></span></li>");
 	/* 작업 통계 정보 a1308*/
 	out.println("<li><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aGb[7]+"','_self');\" >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.13.GB."+aGb[7])+"</span></a></span></li>");

%> 
</ul>
</div>


</div>

<script type='text/javascript'>

var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_A13 > ul').height($('#ly_left').height()-44).css('overflowX','auto');
		
		if($('#leftTree_A13').data('init')!='Y'){
			$('#leftTree_A13').data('init','Y');
			
			var tree = $('#leftTree_A13').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};

$('#leftTree_A13 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_A13").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_A13"
		,store: "cookie" 
	}
	,clickFolderMode:2
	,selectMode:1
	,click:function(e,d){
		if(d.node.isFolder() && !d.node.isExpanded()){
			var cd = d.node.key;
			cd = cd.replace(/tree_/,'');
			var gubun = cd.substring(0,1);
			cd = cd.substring(1);
			
			initLeftTree(cd,gubun);
		}
	}
	,init:function(e,d){
		<%if("A1303".equals(c) && !"".equals(s_dept_cd)){%>
		<%}else{%>
			$(window).unbind('resizestop').bind('resizestop',resizeLeft);
			resizeLeft.call();
		<%}%>
	}
});

function initLeftTree(cd, gubun){
	var fTree = $('#leftTree_A13').fancytree('getTree');
	var curNode = null;
	var url = null;
	
	if(gubun == 'd') {
		curNode = fTree.getNodeByKey('tree_d'+cd);
		url = '<%=sContextPath %>/common.do?c=cData&itemGb=userList&s_dept_cd='+cd;
	} else if (gubun == 'g') {
		curNode = fTree.getNodeByKey('tree_g'+cd);
		url = '<%=sContextPath %>/common.do?c=cData&itemGb=userList&s_group_cd='+cd;
	}
	if(curNode.hasChildren()) return;
	
	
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
					
					curNode = $('#leftTree_A13').data('curNode');
					if(curNode != null ){
						curNode.removeChildren();
						curNode.setExpanded(false);
					}
					
					if(items.attr('cnt')=='0'){
						
					}else{
						curNode = fTree.getNodeByKey('tree_'+gubun+cd);
						
						var nodes = [];
						items.find('item').each(function(i){
							var user_cd = $(this).find('user_cd').text();
							var user_id = $(this).find('user_id').text();
							var user_nm = $(this).find('user_nm').text();
							var duty_nm = $(this).find('duty_nm').text();
							
							var approval_auth_yn = $(this).find('approval_auth_yn').text();
							var use_yn = $(this).find('use_yn').text();
							
							var url = "<a hred='#'><span onclick=\"postHref('<%=sContextPath %>/works.do?c=A1303&s_user_cd="+user_cd+"','_self');\">";
							url += "["+duty_nm+"] "+user_nm+"</span></a>";
							var nodeKey = 'tree_'+gubun+cd+'_'+user_cd;
							var icon = null;
							
							if(approval_auth_yn=='Y') icon = "<%=sContextPath%>/imgs/icon_s/document.gif";
							if(use_yn=='N') icon = "<%=sContextPath%>/imgs/icon_s/job-info.png";
							nodes.push({key:nodeKey,title:url,icon:icon});
						});
						
						curNode.addChildren(nodes);
						curNode.setExpanded(true);
						$('#leftTree_A13').data('curNode',curNode);
						
						if($('#leftTree_A13').data('init')!='Y'){
							$(window).unbind('resizestop').bind('resizestop',resizeLeft);
							resizeLeft.call();
						}
					}
					
				});
			}
	, null );
	
	xhr.sendRequest();
}

$('#l_user_nm').placeholder().unbind('keypress').keypress(function(e){
	if(e.keyCode==13 && trim($('#l_user_nm').val())!=''){
		getUserList($('#l_user_nm').val());
	}
});
function getUserList(user_nm){
	
	var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userList&s_user_id_nm='+encodeURIComponent(user_nm);
	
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
					
					var aTags = new Array();
					if(items.attr('cnt')=='0'){
					}else{
						items.find('item').each(function(i){
							var user_cd = $(this).find('user_cd').text();
							var user_id = $(this).find('user_id').text();
							var user_nm = $(this).find('user_nm').text();
							var dept_cd = $(this).find('dept_cd').text();
							var dept_nm = $(this).find('dept_nm').text();
							var duty_nm = $(this).find('duty_nm').text();
							
							var tag_label = "["+dept_nm+"]["+duty_nm+"]["+user_id+"] "+user_nm+"";
							var tag_value = "["+user_id+"] "+user_nm+"";
							
							aTags.push({
								'value':tag_value
								,'label':tag_label
								,'user_cd':user_cd
								,'dept_cd':dept_cd
							});
						});
					}
					try{$( "#l_user_nm" ).autocomplete( "destroy" );}catch(e){};
					$('#l_user_nm').autocomplete({
						source:aTags
						,autoFocus:false
						,focus:function(e,ui){
							
						}
						,select:function(e,ui){
							postHref('<%=sContextPath %>/works.do?c=A1303&s_user_cd='+ui.item.user_cd+'&s_dept_cd='+ui.item.dept_cd,'_self');
						}
						,disabled:false
						,create:function(e,ui){
							$(this).autocomplete('search',$(this).val());
						}
						,close:function(e,ui){
							$(this).autocomplete('destroy');
						}
					}).data('autocomplete')._renderItem=function(ul,item){
						return $('<li></li>').data('item.autocomplete',item).append('<a>'+item.label+'</a').appendTo(ul)
					};
				});
			}
	, null );
	
	xhr.sendRequest();
}
	
</script>
