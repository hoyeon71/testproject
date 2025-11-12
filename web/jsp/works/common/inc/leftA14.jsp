<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb[] = null;
	String sTmp = "";
	
	String cg = "WORK";
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_job_gb = CommonUtil.isNull(paramMap.get("s_job_gb"));
	String s_svr_grp 	= CommonUtil.isNull(paramMap.get("s_svr_grp"));
	
	String element_id 	= CommonUtil.isNull(paramMap.get("element_id")); 
	
	String[] aGrp = null;
	String addUrl = "";
	List<CommonBean> wList = null;
	
// 	aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(","); 
	wList = CommonUtil.getCustomCodeAndList("CMD_NODE",new String[]{"s_use_yn","s_c_etc_4"},new String[]{"Y",s_job_kind});
	
	List<CommonBean> cmdNodeList = null;
	List<CommonBean> cmdOwnerList = null;
	
	if(SS_USER_GB.equals("99")){
		cmdNodeList	= CommonUtil.getCustomCodeAndListForCron("CMD_NODE",new String[]{"s_use_yn","s_c_etc_5"},new String[]{"Y",s_svr_grp}, "Y");
	}else{
	//  기존 CustomCode테이블에서 조회하던 작업서버를 user_agent테이블에서 조회하도록 변경 2021.09.23 이상훈
	//  사용자 개인에게 매핑된 서버와 계정만 노출 2022.04.13 이상훈 
	//  사용자개인 + 사용자그룹에 매핑된 서버와 계정만 노출 2022.06.21 이상훈
		cmdNodeList	= CommonUtil.getCmdServerList2(SS_USER_CD, SS_GROUP_CD, "Y");
	}
	
	//관리자 페이지 확인 값
	String adm = CommonUtil.isNull(paramMap.get("adm"));
	
	//시스템구분 목록
	List<CommonBean> systemMenuList = (List)request.getAttribute("systemMenuList");
	
	String system_gb_nm_array = "";
	String system_gb_id_array = ""; 		
	for(int i = 0; systemMenuList != null & i < systemMenuList.size(); i++) {
		CommonBean systemMenuBean = systemMenuList.get(i);
		
		String system_gb_nm 	= CommonUtil.isNull(systemMenuBean.getSystem_gb_nm());
		String system_gb_id		= CommonUtil.isNull(systemMenuBean.getSystem_gb_id());
		String use_yn			= CommonUtil.isNull(systemMenuBean.getUse_yn());
		
		if( "Y".equals(use_yn)){
			if(!system_gb_nm_array.equals("")) system_gb_nm_array += ","; 
			system_gb_nm_array += system_gb_nm;
			if(!system_gb_id_array.equals("")) system_gb_id_array += ","; 
			system_gb_id_array += system_gb_id;
		}
	}
	
	String[] sGN = system_gb_nm_array.split(",");
	String[] sGI = system_gb_id_array.split(",");  // aGrp → sGI 변경 (servlet.xml → DB)
	
%>


<div style='padding:3px;'>

	<div id="leftTree_A14_<%=s_job_kind %>" >
	<ul  >
		<li id='tree_cg2' class='expanded folder' ><span><a href='#' ><span onclick="postHref('<%=sContextPath%>/works.do?c=a1401&ss_user_gb=<%=SS_USER_GB%>&ss_user_cd=<%=SS_USER_CD%>&ss_group_cd=<%=SS_GROUP_CD%>','_self');" >시스템구분</span></a></span><ul>  
	<% 
		for(int n=0;n<sGI.length;n++){
			if("DR".equals(s_job_kind) && !sGI[n].startsWith("DR-")) continue;
			
			String nm = "";
			String s_sys = "";
			if("CTM".equals(s_job_kind)){
				nm = CommonUtil.getMessage("CTM."+sGI[n]+".NM");
				s_sys = "s_data_center";
			}else{
// 				nm = CommonUtil.getMessage("SVR.SYS.GB."+sGI[n]+"");
				s_sys = "s_svr_grp";
			}
	%>
			<li id='tree_grp_<%=sGI[n] %>' class='grp folder'><span><a href='#' ><%=sGN[n] %></a></span><ul> 
	<%
			List<String> aGrp_s = new ArrayList<String>();
			for(int i=0;i<cmdNodeList.size();i++){
				CommonBean bean = cmdNodeList.get(i); 
				String os_gb 			= CommonUtil.isNull(bean.getC_etc_4());
				String cmd_node 		= CommonUtil.isNull(bean.getC_cd());
				String cmd_node_nm 		= CommonUtil.isNull(bean.getC_nm());
				String svr_grp 			= CommonUtil.isNull(bean.getC_etc_5());
				String host 			= CommonUtil.isNull(bean.getC_etc_1());
				String user_job_owners 	= CommonUtil.isNull(bean.getC_etc_3());
				String job_owners 		= CommonUtil.isNull(bean.getC_etc_7());
				String agt_port_ft 		= CommonUtil.isNull(bean.getAgt_port_ft());
				String[] arr_job_owners;
				
				if(SS_USER_GB.equals("99")){
					arr_job_owners = job_owners.split(",");
				}else{ 
					arr_job_owners = user_job_owners.split(","); 
				}
				
				if(!svr_grp.equals(sGI[n])) continue;
				
				String style_folder = "";
				if(element_id.equals("tree_grp_"+sGI[n] +"_"+cmd_node)) { 
					style_folder = "font-weight:bolder;color:#000000;";  
				}
				
				if(!os_gb.equals("WINDOWS")){     
	%>			
				<li id='tree_grp_<%=sGI[n] %>_<%=cmd_node %>' class='grp folder'><span><a href='#' ><span style='<%=style_folder%>' onclick="postHref('<%=sContextPath%>/works.do?c=a1401&cmd_node=<%=cmd_node %>&element_id=tree_grp_<%=sGI[n] %>_<%=cmd_node %>','_self');" ><%=cmd_node %></span></a></span><ul>   
	<%			
				for(int j=0;j<arr_job_owners.length;j++){
					
					String style_icon = "";
					if(element_id.equals("tree_01_"+sGI[n] +"_"+cmd_node+"_"+arr_job_owners[j])) {
						style_icon = "font-weight:bolder;color:#000000;";  
					} 
					
					if(adm.equals("")){
	%>   
					<li id='tree_01_<%=sGI[n] %>_<%=cmd_node %>_<%=arr_job_owners[j] %>'><span><a href='#' ><span style='<%=style_icon%>' onclick="postHref('<%=sContextPath%>/works.do?c=a1401&os_gb=<%=os_gb %>&cmd_node=<%=cmd_node %>&cmd_owner=<%=arr_job_owners[j]%>&host=<%=host%>&port=<%=agt_port_ft%>&ss_user_gb=<%=SS_USER_GB%>&element_id=tree_01_<%=sGI[n] %>_<%=cmd_node %>_<%=arr_job_owners[j] %>','_self');" > <%=arr_job_owners[j] %></a></span></li>
	<% 				 
					}else{   
	%>   
					<li id='tree_01_<%=sGI[n] %>_<%=cmd_node %>_<%=arr_job_owners[j] %>'><span><a href='#' ><span style='<%=style_icon%>' onclick="postHref('<%=sContextPath%>/works.do?c=a1401&os_gb=<%=os_gb %>&cmd_node=<%=cmd_node %>&cmd_owner=<%=arr_job_owners[j]%>&host=<%=host%>&port=<%=agt_port_ft%>&adm=<%=adm%>&ss_user_gb=<%=SS_USER_GB%>&element_id=tree_01_<%=sGI[n] %>_<%=cmd_node %>_<%=arr_job_owners[j] %>','_self');" > <%=arr_job_owners[j] %></a></span></li> 
	<% 
					}
				}
				out.println("</ul></li>");
				}  
	}
	%>
			</ul></li> 
	<%} 
		out.println("</ul></li>");
	%>	
	</ul>
	</div>

</div>

<script type='text/javascript'>
<%
for(int n=0;n<sGI.length;n++){
	boolean bChk = false;
	for(int i=0;i<wList.size();i++){
		CommonBean bean = wList.get(i);
		String svr_grp = CommonUtil.isNull(bean.getC_etc_5());
		
		if(!svr_grp.equals(sGI[n])) continue;
		
		if(!"99".equals(SS_USER_GB)){
			List<String> chkUserGbs = CommonUtil.toArrayList(CommonUtil.isNull(bean.getC_etc_1()).split(","));
			if(chkUserGbs.contains(SS_USER_GB)){
				out.println("$('#tree_grp_"+sGI[n]+"_"+bean.getC_cd()+",#tree_grps_"+sGI[n]+"_"+bean.getC_cd()+"').remove();");
				continue;
			}
		}
		
		if(svr_grp.equals(sGI[n])) bChk = true;
	}
	if(!bChk){
		out.println("$('#tree_c_"+sGI[n]+"').remove();");
		out.println("$('#tree_u_"+sGI[n]+"').remove();");
		out.println("$('#tree_"+sGI[n]+"').remove();");
		out.println("$('#tree_grp_"+sGI[n]+"').remove();");
	}
}
%> 
$('.grps.folder').each(function(){
	if($(this).find('li').length<1) $(this).remove();
});

var resizeLeft = function(){
	setTimeout(function(){
		$('#leftTree_A14_<%=s_job_kind %> > ul').height($('#ly_left').height()-12).css('overflowX','auto');
		
		if($('#leftTree_A14_<%=s_job_kind %>').data('init')!='Y'){
			$('#leftTree_A14_<%=s_job_kind %>').data('init','Y');
			
			var tree = $('#leftTree_A14_<%=s_job_kind %>').fancytree('getTree');
			var focusKey = tree.getPersistData()['focus'];
			if(focusKey!=null&&focusKey!='') tree.activateKey(focusKey); 
		}
		
	}, 500);
};

$('#leftTree_A14_<%=s_job_kind %> > ul').height(2000).css('overflowX','hidden');
$("#leftTree_A14_<%=s_job_kind %>").fancytree({
	extensions: ["persist"]
	,persist: {
		cookiePrefix: "leftTree_A14_<%=s_job_kind %>"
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
 