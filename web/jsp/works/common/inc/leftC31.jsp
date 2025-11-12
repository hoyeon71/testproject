<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String sTmp = "";
	
	String cg = "WORK";
	
	String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
	List<CommonBean> sList =  CommonUtil.getCustomCodeList("CMD_NODE");
%>


<div style='padding:3px;'>

<div id="leftTree_C31" >
<ul  >
<%	
	for(int n=0;n<aGrp.length;n++){
		//if("DR".equals(s_job_kind) && !aGrp[n].startsWith("DR-")) continue;
		
%>
		<li id='tree_grp_<%=aGrp[n] %>' class='grp folder'><%=CommonUtil.getMessage("SVR.SYS.GB."+aGrp[n]+"") %><ul>
		
<%
		List<String> aGrp_s = new ArrayList<String>();
		for(int i=0;i<sList.size();i++){
			CommonBean bean = sList.get(i);
			if( "WINDOWS".equals(CommonUtil.isNull(bean.getC_etc_4())) || "SSH".equals(CommonUtil.isNull(bean.getC_etc_3())) ) continue;
			
			String svr_grp = CommonUtil.isNull(bean.getC_etc_5());
			String work_grp = CommonUtil.isNull(bean.getC_etc_6());
			if(!svr_grp.equals(aGrp[n])) continue;
			if(!"".equals(work_grp) && !aGrp_s.contains(work_grp)) aGrp_s.add(work_grp);
		}
		for(int j=0;j<aGrp_s.size();j++){
			out.println("<li id='tree_grps_"+aGrp[n]+"_"+aGrp_s.get(j)+"' class='grps folder'>"+aGrp_s.get(j)+"<ul>");
			for(int i=0;i<sList.size();i++){
				CommonBean bean = sList.get(i);
				if( "WINDOWS".equals(CommonUtil.isNull(bean.getC_etc_4())) || "SSH".equals(CommonUtil.isNull(bean.getC_etc_3())) ) continue;
				
				String cmd_node = CommonUtil.isNull(bean.getC_cd());
				String cmd_node_nm = CommonUtil.isNull(bean.getC_nm());
				String svr_grp = CommonUtil.isNull(bean.getC_etc_5());
				String work_grp = CommonUtil.isNull(bean.getC_etc_6());
				if(!svr_grp.equals(aGrp[n])) continue;
				if(!work_grp.equals(aGrp_s.get(j))) continue;
		%>			
			<li id='tree_grps_<%=aGrp[n] %>_<%=cmd_node %>' ><span><a href='#' ><span onclick="postHref('<%=sContextPath%>/works.do?c=c3101&s_cmd_node=<%=cmd_node %>','_self');" > <%=cmd_node %></span></a></span></li>
		<%				
			}
			out.println("</ul></li>");
		}
		for(int i=0;i<sList.size();i++){
			CommonBean bean = sList.get(i);
			if( "WINDOWS".equals(CommonUtil.isNull(bean.getC_etc_4())) || "SSH".equals(CommonUtil.isNull(bean.getC_etc_3())) ) continue;
			
			String cmd_node = CommonUtil.isNull(bean.getC_cd());
			String cmd_node_nm = CommonUtil.isNull(bean.getC_nm());
			String svr_grp = CommonUtil.isNull(bean.getC_etc_5());
			if(!svr_grp.equals(aGrp[n])) continue;
			
			String work_grp = CommonUtil.isNull(bean.getC_etc_6());
			if(aGrp_s.contains(work_grp)) continue;
%>			
			<li id='tree_grp_<%=aGrp[n] %>_<%=cmd_node %>' ><span><a href='#' ><span onclick="postHref('<%=sContextPath%>/works.do?c=c3101&s_cmd_node=<%=cmd_node %>','_self');" > <%=cmd_node %></span></a></span></li>
<%
		} 
%>			
		</ul></li>
<%} %>	
</ul>
</div>

</div>

<script type='text/javascript'>
<%
for(int n=0;n<aGrp.length;n++){
	boolean bChk = false;
	for(int i=0;i<sList.size();i++){
		CommonBean bean = sList.get(i);
		String svr_grp = CommonUtil.isNull(bean.getC_etc_5());
		
		if(!svr_grp.equals(aGrp[n])) continue;
		
		if(svr_grp.equals(aGrp[n])) bChk = true;
	}
	if(!bChk){
		out.println("$('#tree_grp_"+aGrp[n]+"').remove();");
	}
}
%>
$('.grps.folder').each(function(){
	if($(this).find('li').length<1) $(this).remove();
});

var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_C31 > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_C31').data('init')!='Y'){
			$('#leftTree_C31').data('init','Y');
			
			var tree = $('#leftTree_C31').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};

$('#leftTree_C31 > ul').height(2000).css('overflowX','hidden');
$("#leftTree_C31").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_C31"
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