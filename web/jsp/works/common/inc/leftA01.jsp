<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String c = CommonUtil.isNull(paramMap.get("c"));
	String s_dept_cd = CommonUtil.isNull(paramMap.get("s_dept_cd"));

	String aGb[] = null;
	String sTmp = "";
	
	List<CommonBean> deptList = CommonUtil.getDeptList();
	List<CommonBean> groupList = CommonUtil.getGroupList();
%>


<div style='padding:3px;'>
	<table style='border:0;width:100%'>
		<tr>
			<td style='width:30px;'><img src='<%=sContextPath  %>/imgs/user.png' style='width:25px;height:25px;' /></td>
			<td><input type='text' id='l_user_nm' name='l_user_nm' value='' placeholder='사용자검색' style='width:120px;' /></td>
		</tr>
	</table>
	
<div id="leftTree_A01" >
<ul  >
<%
	out.println("<li class='fancytree-ico-add' ><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0103_n','_self');\" >사용자추가</span></a></span></li>");

	aGb = CommonUtil.getMessage("ADMIN.CATEGORY.GB.01.GB").split(",");
	for(int i=0;i<aGb.length;i++){
		out.println("<li><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a"+aGb[i]+"','_self');\" >"+CommonUtil.getMessage("ADMIN.CATEGORY.GB.01.GB."+aGb[i])+"</span></a></span></li>");
	}
	
// 	out.println("<li id='tree_dept' class='folder'>부서<ul>"); 
	out.println("<li id='tree_dept' class='folder'><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0107','_self');\" >부서</span></a></span><ul>");
	
	for(int i=0;deptList!=null&&i<deptList.size();i++){
		CommonBean bean = deptList.get(i);
		
// 		out.println("<li id='tree_d"+CommonUtil.isNull(bean.getDept_cd())+"' class='folder'>"+CommonUtil.isNull(bean.getDept_nm())+"("+bean.getUser_cnt()+")</li>"); 
// 		out.println("<li id='tree_d"+CommonUtil.isNull(bean.getDept_cd())+"' class='folder'><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0108','_self');\" >"+CommonUtil.isNull(bean.getDept_nm())+"("+bean.getUser_cnt()+")</span></a></span>"+CommonUtil.isNull(bean.getDept_nm())+"("+bean.getUser_cnt()+")</li>");
		out.println("<li id='tree_d"+CommonUtil.isNull(bean.getDept_cd())+"'><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0107&dept_cd="+CommonUtil.isNull(bean.getDept_cd())+"','_self');\" >"+CommonUtil.isNull(bean.getDept_nm())+"("+bean.getUser_cnt()+")</span></a></span>"+CommonUtil.isNull(bean.getDept_nm())+"("+bean.getUser_cnt()+")</li>");
	}
	out.println("</ul></li>"); 
%>
<%
// 	out.println("<li id='tree_group' class='folder'>그룹<ul>"); 
	out.println("<li id='tree_group' class='folder'><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0107&groupInfo=1','_self');\" >그룹</span></a></span><ul>");
// 	out.println("<li id='tree_01_N/A' ><span><a href='#' ><span onclick=\"postHref('" + sContextPath + "/works.do?c=a0107&group_cd=N/A','_self');\" >N/A</span></a></span></li>");
	for(int i=0;groupList!=null&&i<groupList.size();i++){
		CommonBean bean = groupList.get(i);
		
// 		out.println("<li id='tree_g"+CommonUtil.isNull(bean.getGroup_cd())+"' class='folder'>"+CommonUtil.isNull(bean.getGroup_nm())+"("+bean.getUser_cnt()+")</li>");
		out.println("<li id='tree_g"+CommonUtil.isNull(bean.getGroup_cd())+"'><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0107&group_cd="+CommonUtil.isNull(bean.getGroup_cd())+"','_self');\" >"+CommonUtil.isNull(bean.getGroup_nm())+"("+bean.getUserCnt()+")</span></a></span>"+CommonUtil.isNull(bean.getGroup_nm())+"("+bean.getUserCnt()+")</li>");
	}
	out.println("</ul></li>");
%>
<%
	out.println("<li id='tree_server' class='folder'><span>그룹-서버</span><ul>");
// 	out.println("<li id='tree_02_N/A' ><span><a href='#' ><span onclick=\"postHref('" + sContextPath + "/works.do?c=a0110&group_cd=N/A','_self');\" >N/A</span></a></span></li>");
	for(int i=0;groupList!=null&&i<groupList.size();i++){
		CommonBean bean2 = groupList.get(i);
		
		out.println("<li id='tree_s"+CommonUtil.isNull(bean2.getGroup_cd())+"'><span><a href='#' ><span onclick=\"postHref('"+sContextPath+"/works.do?c=a0110&group_cd="+CommonUtil.isNull(bean2.getGroup_cd())+"&s_group_cd="+CommonUtil.isNull(bean2.getGroup_cd())+"','_self');\" >"+CommonUtil.isNull(bean2.getGroup_nm())+"("+bean2.getServerCnt()+")</span></a></span>"+CommonUtil.isNull(bean2.getGroup_nm())+"("+bean2.getServerCnt()+")</li>");
	}
	out.println("</ul></li>");
%>
</ul>
</div>


</div>

<script type='text/javascript'>

var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_A01 > ul').height($('#ly_left').height()-44).css('overflowX','auto');
		
		if($('#leftTree_A01').data('init')!='Y'){
			$('#leftTree_A01').data('init','Y');
			
			var tree = $('#leftTree_A01').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};

$('#leftTree_A01 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_A01").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_A01"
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
		<%if("a0103".equals(c) && !"".equals(s_dept_cd)){%>
<%-- 			initLeftTree('<%=s_dept_cd %>'); --%>
		<%}else{%>
			$(window).unbind('resizestop').bind('resizestop',resizeLeft);
			resizeLeft.call();
		<%}%>
	}
});

function initLeftTree(cd, gubun){
	var fTree = $('#leftTree_A01').fancytree('getTree');
	var curNode = null;
	var url = null;
	
	if(gubun == 'd') {
		curNode = fTree.getNodeByKey('tree_d'+cd); 
<%-- 		url = '<%=sContextPath %>/common.do?c=cData&itemGb=userList&s_dept_cd='+cd; --%>
	} else if (gubun == 'g') {
		curNode = fTree.getNodeByKey('tree_g'+cd);  
<%-- 		url = '<%=sContextPath %>/common.do?c=cData&itemGb=userList&s_group_cd='+cd; --%>
	}else if (gubun == 's') {
		curNode = fTree.getNodeByKey('tree_s'+cd);  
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
					
					curNode = $('#leftTree_A01').data('curNode');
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
							
							var url = "<a hred='#'><span onclick=\"postHref('<%=sContextPath %>/works.do?c=a0103&s_user_cd="+user_cd+"','_self');\">";
							url += "["+duty_nm+"] "+user_nm+"</span></a>";
							var nodeKey = 'tree_'+gubun+cd+'_'+user_cd;
							var icon = null;
							
							if(approval_auth_yn=='Y') icon = "<%=sContextPath%>/imgs/icon_s/document.gif";
							if(use_yn=='N') icon = "<%=sContextPath%>/imgs/icon_s/job-info.png";
							nodes.push({key:nodeKey,title:url,icon:icon});
						});
						
						curNode.addChildren(nodes);
						curNode.setExpanded(true);
						$('#leftTree_A01').data('curNode',curNode);
						
						if($('#leftTree_A01').data('init')!='Y'){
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
	
	var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userList&gb=A01&s_user_id_nm='+encodeURIComponent(user_nm);
	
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
							postHref('<%=sContextPath %>/works.do?c=a0103&s_user_cd='+ui.item.user_cd+'&s_dept_cd='+ui.item.dept_cd,'_self');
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
