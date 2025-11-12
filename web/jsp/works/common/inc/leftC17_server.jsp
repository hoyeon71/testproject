<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String sTmp = "";
	
	String aGb[] = null;
	
	String s_job_kind = "CHK_N";
	String s_svr_cg = CommonUtil.isNull(paramMap.get("s_svr_cg"));
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String s_svr_grp_s = CommonUtil.isNull(paramMap.get("s_svr_grp_s"));
	
%>


<div style='padding:3px;'>

<div id="leftTree_C17" >
<ul  >
	
<li ><span><a href='#' ><span onclick="postHref('<%=sContextPath%>/works.do?c=c1702&s_job_kind=<%=s_job_kind %>','_self');" > <%=CommonUtil.getMessage("CATEGORY.GB.17.GB.1702") %></span></a></span></li>	
<%
	String cg = "WORK";
	String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
	for(int n=0;n<aGrp.length;n++){
		if("DR".equals(s_job_kind) && !aGrp[n].startsWith("DR-")) continue;
%>
		<li id='tree_grp_<%=aGrp[n] %>' class='grp folder'><%=CommonUtil.getMessage("SVR.SYS.GB."+aGrp[n]+"") %><ul> 
	<%
		List<CommonBean> svrGrpList = CommonUtil.getSvrGrpCntList("","",cg,aGrp[n],"");
		for(int i=0;svrGrpList!=null&&i<svrGrpList.size();i++){
			CommonBean bean = svrGrpList.get(i);
				
			out.println("<li id='tree_"+aGrp[n]+"_"+CommonUtil.isNull(bean.getSvr_grp_s())+"' class='"+aGrp[n]+" folder'>"+CommonUtil.isNull(bean.getSvr_grp_s())+"("+bean.getSvr_cnt()+")</li>");
		}
	%>
		</ul></li>
<%} %>	
</ul>
</div>

</div>

<script type='text/javascript'>

var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_C17 > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_C17').data('init')!='Y'){
			$('#leftTree_C17').data('init','Y');
			
			var tree = $('#leftTree_C17').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};

$('#leftTree_C17 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_C17").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_C17"
		,store: "cookie" 
	}
	,clickFolderMode:2
	,selectMode:1
	,click:function(e,d){
		if(d.node.isFolder() && !d.node.isExpanded()){
			var key = d.node.key;
			if(!$('#'+key).hasClass('cg') && !$('#'+key).hasClass('grp')){
				var s_svr_grp ='';
				var s_svr_grp_s ='';
				<%
				for(int n=0;n<aGrp.length;n++){
				%>
				if($('#'+key).hasClass('<%=aGrp[n] %>')){
					s_svr_grp = '<%=aGrp[n] %>';
					s_svr_grp_s = key.replace(/tree_<%=aGrp[n] %>_/,'');
				}
				<%}%>
				initLeftTree(s_svr_grp,s_svr_grp_s);
			}
		}
	}
	,init:function(e,d){
		<%if(!"".equals(s_svr_grp) && !"".equals(s_svr_grp_s)){%>
			initLeftTree('<%=s_svr_grp %>','<%=s_svr_grp_s %>');
		<%}else{%>
			$(window).unbind('resizestop').bind('resizestop',resizeLeft);
			resizeLeft.call();
		<%}%>
	}
});

function initLeftTree(s_svr_grp,s_svr_grp_s){
	var fTree = $('#leftTree_C17').fancytree('getTree');
	var curNode = fTree.getNodeByKey('tree_'+s_svr_grp+'_'+s_svr_grp_s);
	if(curNode.hasChildren()) return;
	
	var url = '<%=sContextPath %>/common.do?c=cData&itemGb=customCodeList&s_use_yn=Y&s_c_gb=CMD_NODE&s_svr_cg=<%=cg %>&s_svr_grp='+encodeURIComponent(s_svr_grp)+'&s_svr_grp_s='+encodeURIComponent(s_svr_grp_s);
	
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
					
					curNode = $('#leftTree_C17').data('curNode');
					if(curNode != null ){
						curNode.removeChildren();
						curNode.setExpanded(false);
					}
					
					if(items.attr('cnt')=='0'){
						
					}else{
						curNode = fTree.getNodeByKey('tree_'+s_svr_grp+'_'+s_svr_grp_s);
						
						var rowsObj = $.parseJSON($(this).find('json').text());
						var nodes = [];
						$.each(rowsObj,function(idx,data){
							var c_cd = rowsObj[idx].c_cd;
							var c_nm = rowsObj[idx].c_nm;
							
							var url = '<%=sContextPath %>/works.do?c=c1701&s_job_kind=<%=s_job_kind %>&s_svr_cg=<%=cg %>&s_svr_grp='+encodeURIComponent(s_svr_grp)+'&s_svr_grp_s='+encodeURIComponent(s_svr_grp_s)+'&s_svr_yn=Y&s_cmd_node='+c_cd;
							var nodeKey = 'tree_'+s_svr_grp+'_'+s_svr_grp_s+'_'+c_cd;
							nodes.push({key:nodeKey,title:"<a href='#' ><span onclick=\"postHref('"+url+"','_self');\" > "+c_cd+"</span></a>"});
						});
						
						curNode.addChildren(nodes);
						curNode.setExpanded(true);
						$('#leftTree_C17').data('curNode',curNode);
						
						if($('#leftTree_C17').data('init')!='Y'){
							$(window).unbind('resizestop').bind('resizestop',resizeLeft);
							resizeLeft.call();
						}
					}
					
				});
			}
	, null );
	
	xhr.sendRequest();
}

</script>