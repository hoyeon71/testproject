<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String c = CommonUtil.isNull(paramMap.get("c"));
	String s_mboard_gb = "01";
	String s_m_code_cd = CommonUtil.isNull(paramMap.get("s_m_code_cd"));

	String aGb[] = null;
	String sTmp = "";
	
	List<MBoardBean> bList = CommonUtil.getMBoardCodeMList("01","Y");
%>


<div style='padding:3px;'>
	
<div id="leftTree_C71" >
<ul  >
<%
	for(int i=0;bList!=null&&i<bList.size();i++){
		MBoardBean bean = bList.get(i);
		
		out.println("<li id='tree_"+CommonUtil.isNull(bean.getM_code_cd())+"' class='expanded folder'>"+CommonUtil.isNull(bean.getM_code_nm())+"</li>");
	}
%>
</ul>
</div>

</div>

<script type='text/javascript'>

var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_C71 > ul').height($('#ly_left').height()-44).css('overflowX','auto');
		
		if($('#leftTree_C71').data('init')!='Y'){
			$('#leftTree_C71').data('init','Y');
			
			var tree = $('#leftTree_C71').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};

$('#leftTree_C71 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_C71").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_C71"
		,store: "cookie" 
	}
	,clickFolderMode:2
	,selectMode:1
	,click:function(e,d){
		if(d.node.isFolder() && !d.node.isExpanded()){
			var m_code_cd = d.node.key;
			m_code_cd = m_code_cd.replace(/tree_/,'');
			initLeftTree(m_code_cd);
		}
	}
	,init:function(e,d){
		<%if(!"".equals(s_m_code_cd)){%>
			initLeftTree('<%=s_m_code_cd %>');
		<%}else{%>
			$(window).unbind('resizestop').bind('resizestop',resizeLeft);
			resizeLeft.call();
		<%}%>
	}
});

function initLeftTree(m_code_cd){
	var fTree = $('#leftTree_C71').fancytree('getTree');
	var curNode = fTree.getNodeByKey('tree_'+m_code_cd);
	if(curNode.hasChildren()) return;
	
	var url = '<%=sContextPath %>/common.do?c=cData&itemGb=mBoardCodeList&s_m_code_cd='+m_code_cd;
	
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
					
					curNode = $('#leftTree_C71').data('curNode');
					if(curNode != null ){
						curNode.removeChildren();
						curNode.setExpanded(false);
					}
					
					if(items.attr('cnt')=='0'){
						
					}else{
						curNode = fTree.getNodeByKey('tree_'+m_code_cd);
						
						var nodes = [];
						items.find('item').each(function(i){
							var m_code_nm = $(this).find('m_code_nm').text();
							var b_code_cd = $(this).find('b_code_cd').text();
							var b_code_nm = $(this).find('b_code_nm').text();
							
							var url = '<%=sContextPath %>/works.do?c=c7101';
							url +='&s_mboard_gb=<%=s_mboard_gb %>';
							url +='&s_m_code_cd='+m_code_cd;
							url +='&v_gb=L';
							url +='&s_b_code_cd='+b_code_cd;
							url +='&s_b_code_nm='+encodeURIComponent(b_code_nm);
							url +='&s_m_code_nm='+encodeURIComponent(m_code_nm);
							
							var nodeKey = 'tree_'+m_code_cd+'_'+b_code_cd;
							nodes.push({key:nodeKey,title:"<a href='#' ><span onclick=\"postHref('"+url+"','_self');\" > "+b_code_nm+"</span></a>"});
						});
						
						curNode.addChildren(nodes);
						curNode.setExpanded(true);
						$('#leftTree_C71').data('curNode',curNode);
						
						if($('#leftTree_C71').data('init')!='Y'){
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
