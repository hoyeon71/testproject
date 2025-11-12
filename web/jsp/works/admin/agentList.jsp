<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String c 			= CommonUtil.isNull(paramMap.get("c"));
	String s_svr_grp	= CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String s_os_grp		= CommonUtil.isNull(paramMap.get("s_os_grp"));

	String gridId 	= "g_"+c;
	String aGb[] 	= null;
	
	String AG_VER = CommonUtil.getCurAgProp("AG.VER");
	String AG_PL_VER = CommonUtil.getCurAgProp("AG.PL.VER");
	String AG_FT_VER = CommonUtil.getCurAgFtProp("CLIENT.VERSION");
	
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
		
// 		if(s_svr_grp.equals(system_gb_id)) s_svr_grp_nm = system_gb_nm;
	}
	
	String[] sGN = system_gb_nm_array.split(",");
	String[] aGrp = system_gb_id_array.split(",");  // (servlet.xml → DB)
	
	//업무구분 select 목록
	List<CommonBean> workMenuList = (List)request.getAttribute("workMenuList");
	
	String work_gb_nm_array = "";
	String work_gb_id_array = "";
	for(int i = 0; systemMenuList != null & i < workMenuList.size(); i++) {
		CommonBean workMenuBean = workMenuList.get(i);
		
		String work_gb_nm 	= CommonUtil.isNull(workMenuBean.getWork_gb_nm());
		String work_gb_id	= CommonUtil.isNull(workMenuBean.getWork_gb_id());
		String use_yn		= CommonUtil.isNull(workMenuBean.getUse_yn());
		if( "Y".equals(use_yn)){
			if(!work_gb_nm_array.equals("")) work_gb_nm_array += ","; 
			work_gb_nm_array += work_gb_nm;
			if(!work_gb_id_array.equals("")) work_gb_id_array += ","; 
			work_gb_id_array += work_gb_id;
		}
	}
	
	String[] wGB = work_gb_id_array.split(",");
	String[] wGN = work_gb_nm_array.split(",");
	
	String host_name	= CommonUtil.isNull(paramMap.get("host_name"));
	
	String host_name_tag = "<input type='text' id='i_host_name' name='host_name' style='width:100%;' class='cl_ins'  >";
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
			<form id="f_s" name="f_s" method="post" onsubmit="return false;">
				<input type='hidden' id='s_os_grp' 	name='s_os_grp' 	value='<%=s_os_grp %>' />
				<input type='hidden' id='s_svr_grp' name='s_svr_grp' 	value='<%=s_svr_grp %>' />
				<input type='hidden' id='hostnames' name='hostnames' 	value='' />
				
				<ul id='ly_searchMenu_01' style='position: absolute; z-index: 2999; display: none;'>
					<li id='searchMenu_01_01' style='width: 240px;'>
					</li>
				</ul>
			
				<div id='t_<%=gridId %>' class='title_area'>															<!-- 21.07.06 title → btn 변경 -->
					<span><%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.05.GB.0501") %></span>
				</div>
			</form>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<input type='hidden' id='flag' 		name='flag' 		value='' />
				<input type='hidden' id='host_name' name='host_name' 	value='' />
				<input type='hidden' id='agt_mac'	name='agt_mac'		value='' />
				<input type='hidden' id='c_cd'		name='c_cd'			value='' />
				<div id='hid_inputs' style='display:none;'>
				</div>
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<span >[PORT 상태]&nbsp;&nbsp;<img src='<%=sContextPath %>/imgs/icon_s/chk-04.png' style='margin-top:1px;' />  정상</span>
					<span ><img src='<%=sContextPath %>/imgs/icon_s/chk-11.png' style='margin-top:1px;' />  주의(일부 포트 비정상)</span>
					<span ><img src='<%=sContextPath %>/imgs/icon_s/chk-12.png' style='margin-top:1px;' />  위험(모든 포트 비정상)</span>
					&nbsp;&nbsp;
<!-- 					<span id='btn_custom_excel' style='display:none'>엑셀EXPORT(등록)	</span> -->
					<span id='btn_excel' 		style='display:none'>엑셀EXPORT		</span>
<!-- 					<span id='btn_chk_all' 		style='display:none'>전체 상태 체크		</span> -->
					<span id='btn_cancel' 		style='display:none'>취소				</span>
					<span id='btn_udt' 			style='display:none'>저장				</span>
					<a id="download" style='display:none'></a>
				</div>
			</h4>
		</td>
	</tr>
</table>

<!-- 21.07.06 일괄 변경 버튼 추가 -->
<div id="dl_addAgent" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='btn_area' >													
					<select id='select' name='select' ><option value=''>항목</option>
						<option value='agt_port'>			AGENT PORT				</option>
						<option value='mgr_ip'>				MANAGER IP				</option>
						<option value='mgr_port'>			MANAGER PORT			</option>
						<option value='agt_size_ft'>		AGENT FILE SIZE			</option>
						<option value='agt_port_ft'>		AGENT FILE PORT			</option>
						<option value='agt_thread_max'>		AGENT MAX THREAD		</option>
						<option value='agt_thread_for'>		AGENT FOREIGN THREAD	</option>
						<option value='agt_log_period'>		LOG KEEP PERIOD			</option>
						<option value='agt_sysout_period'>	SYSOUT PERIOD			</option>
						<option value='agt_err_all'>		COMMAMD ERROR ADD		</option>
					</select>
					<input type='text' id='list' name='list' />
					<span id='btn_udt_2' >일괄 적용</span>
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_chk_agentlist' style='vertical-align:top;' >
			<form id="f_2" name="f_2" method="post" onsubmit="return false;">
				<input type='hidden' id='flag' 		name='flag' 		value='' />
				<div id='hid_inputs_2' style='display:none;'></div>
				<div id="chk_agentlist" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_udt_3' >일괄 변경 반영</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>


<div id="dl_server" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='btn_area' >													
					<select id='select_agent' name='select_agent'><option value=''>항목</option>
	<!-- 						<option value='c_cd'>				서버				</option> -->
						<option value='c_nm'>			업무			</option>
						<option value='c_etc_1'>		IP			</option>
						<option value='c_etc_2'>		Port		</option>
						<option value='c_etc_3'>		Owner		</option>
						<option value='c_etc_4'>		OS			</option>
						<option value='c_etc_5'>		시스템구분		</option>
						<option value='c_etc_6'>		업무구분		</option>
						<option value='c_etc_9'>		Round Robin	</option>
						<option value='sort'>			정렬			</option>
					</select>
					<input type='text' id='list_agent' name='list_agent' />	
					<span id='btn_agent' >일괄 적용</span>				
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_g_server' style='vertical-align:top;' >
			<form id="f_3" name="f_3" method="post" onsubmit="return false;" >
				<input type='hidden' id='flag' 		name='flag' 		value='' />
				<div id='hid_inputs_3' style='display:none;'></div>
				<div id="g_server" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_server_ins' >등록</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<div id="dl_addOwner" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'> 
	<tr>
		<td id='ly_g_addOwner' style='vertical-align:top;' >
			<form id="f_addOwner" name="f_addOwner" method="post" onsubmit="return false;"> 
				<div id="g_addOwner" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_ins_2' >저장</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>


<ul id="ly_ContextMenu_01" style='width:140px;position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">전체선택</a></li>
	<li id='contextMenu_01_02' ><a href="#">등록</a></li>
	<li id='contextMenu_01_03' ><a href="#">변경</a></li>
	<li id='contextMenu_01_04' ><a href="#">삭제</a></li>
	<li id='contextMenu_01_05' ><a href="#">체크</a></li>
	
	<li id='contextMenu_01_81' ><a href="#">Agent Reload</a></li>
	<li id='contextMenu_01_82' ><a href="#">Update[Home]</a></li>
	<li id='contextMenu_01_83' ><a href="#">Update[Plugin]</a></li>
	<li id='contextMenu_01_84' ><a href="#">Update[Ft]</a></li>
	
	<li id='contextMenu_01_91' ><a href="#">Init Ver[Home]</a></li>
	<li id='contextMenu_01_92' ><a href="#">Init Ver[Home Cur]</a></li>
	<li id='contextMenu_01_93' ><a href="#">Init Ver[Plugin]</a></li>
	<li id='contextMenu_01_94' ><a href="#">Init Ver[Plugin-Cur]</a></li>
	<li id='contextMenu_01_95' ><a href="#">Init Ver[Ft]</a></li>
	<li id='contextMenu_01_96' ><a href="#">Init Ver[Ft-Cur]</a></li>
</ul>

<ul id="ly_ContextMenu_02" style='width:100px;position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_02_01' ><a href="#">등록</a></li>
	<li id='contextMenu_02_02' ><a href="#">취소</a></li>
</ul>

<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
	   		{formatter:gridCellRowNumFormatter,	field:'row_num'				,id:'row_num'				,name:'순번'						,width:50  ,minWidth:50	,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}	   		
   			,{formatter:gridCellNoneFormatter,	field:'conn_status'			,id:'conn_status'			,name:'상태'						,width:50	,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'host_name'			,id:'host_name'				,name:'HOSTNAME'				,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'udt_date'			,id:'udt_date'				,name:'체크 일시'					,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
// 	   		,{formatter:gridCellNoneFormatter,	field:'setting'				,id:'setting'				,name:'설정'						,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'system_gb'			,id:'system_gb'				,name:'시스템 구분'				,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'work_gb'				,id:'work_gb'				,name:'업무 구분'					,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'os_name'				,id:'os_name'				,name:'OS NAME'					,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'os_ver'				,id:'os_ver'				,name:'OS_VERSION'				,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'mgr_ip'				,id:'mgr_ip'				,name:'MANAGER IP'				,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'mgr_port'			,id:'mgr_port'				,name:'MANAGER PORT'			,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_mac'				,id:'agt_mac'				,name:'AGENT MAC'				,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_ip'				,id:'agt_ip'				,name:'AGENT IP'				,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_ips'				,id:'agt_ips'				,name:'AGENT IPS'				,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_port'			,id:'agt_port'				,name:'AGENT PORT'				,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_port_ft'			,id:'agt_port_ft'			,name:'AGENT FILE PORT'			,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_size_ft'			,id:'agt_size_ft'			,name:'AGENT FILE SIZE'			,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_home'			,id:'agt_home'				,name:'AGENT HOME PATH'			,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_user_start'		,id:'agt_user_start'		,name:'AGENT START USER'		,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_ver'				,id:'agt_ver'				,name:'AGENT VERSION'			,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_ver_pl'			,id:'agt_ver_pl'			,name:'AGENT VERSION PLUGIN'	,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_ver_ft'			,id:'agt_ver_ft'			,name:'AGENT VERSION FILETRANS'	,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_thread_max'		,id:'agt_thread_max'		,name:'AGENT MAX THREAD'		,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_thread_cur'		,id:'agt_thread_cur'		,name:'AGENT CURRENT THREAD'	,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_thread_for'		,id:'agt_thread_for'		,name:'AGENT FOREIGN THREAD'	,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_log_period'		,id:'agt_log_period'		,name:'LOG KEEP PERIOD'			,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_sysout_period'	,id:'agt_sysout_period'		,name:'SYSOUT KEEP PERIOD'		,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_err_all'			,id:'agt_err_all'			,name:'COMMAND ERROR ADD'		,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_user_all'		,id:'agt_user_all'			,name:'AGENT USER ALL'			,width:150	,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   	
	   		,{formatter:gridCellNoneFormatter,	field:'grid_idx'			,id:'grid_idx'				,name:'grid_idx'				,width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,	field:'conn_status_hangul'	,id:'conn_status_hangul'	,name:'conn_status_hangul'		,width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,	field:'job_owners'			,id:'job_owners'			,name:'job_owners'				,width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,	field:'ins_yn'				,id:'ins_yn'				,name:'ins_yn'					,width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,	field:'agt_size'			,id:'agt_size'				,name:'agt_size'				,width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,	field:'agt_size_pl'			,id:'agt_size_pl'			,name:'agt_size_pl'				,width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,	field:'c_cd'				,id:'c_cd'					,name:'c_cd'					,width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
// 	   		,{formatter:gridCellNoneFormatter,	field:'udt_row_org'			,id:'udt_row_org'			,name:'udt_row_org'				,width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll : false
		,udt_row_org:{}
		,udtIdx:-1
	};
	
	var gridObj_s = {
		id : "chk_agentlist"
		,colModel:[
			{formatter:gridCellNoneFormatter,	field:'row_num',			id:'row_num',			name:'순번',					width:50,	minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,	field:'agt_ip',				id:'agt_ip',			name:'AGENT IP',			width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,	field:'agt_call_port',		id:'agt_call_port',		name:'AGENT CALL PORT',		width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,	field:'agt_port',			id:'agt_port',			name:'AGENT PORT',			width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,	field:'host_name',			id:'host_name',			name:'HOSTNAME',			width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,	field:'mgr_ip',				id:'mgr_ip',			name:'MGRNAGER IP',			width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,	field:'mgr_port',			id:'mgr_port',			name:'MGRNAGER PORT',		width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,	field:'agt_size_ft',		id:'agt_size_ft',		name:'AGENT FILE SIZE',		width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,	field:'agt_port_ft',		id:'agt_port_ft',		name:'AGENT FILE PORT',		width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,	field:'agt_thread_max',		id:'agt_thread_max',	name:'AGENT MAX THREAD',	width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,	field:'agt_thread_for',		id:'agt_thread_for',	name:'AGENT FOREIGN THREAD',width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,	field:'agt_log_period',		id:'agt_log_period',	name:'LOG KEEP PERIOD',		width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,	field:'agt_sysout_period',	id:'agt_sysout_period',	name:'SYSOUT PERIOD',		width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,	field:'agt_err_all',		id:'agt_err_all',		name:'COMMAMD ERROR ADD',	width:150,	minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			
			,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		]
		,rows:[]
		,vscroll:false
	};
	
	 var gridObj_server = {
		id : "g_server"
		,colModel:[
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}	   		
	   		,{formatter:gridCellNoneFormatter,field:'use_yn',id:'use_yn',name:'사용',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'c_cd',id:'c_cd',name:'서버',width:150,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_nm',id:'c_nm',name:'업무',width:180,minWidth:180,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_1',id:'c_etc_1',name:'IP',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_2',id:'c_etc_2',name:'Port',width:60,minWidth:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_3',id:'c_etc_3',name:'Owner',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4',id:'c_etc_4',name:'OS',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5',id:'c_etc_5',name:'시스템구분',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_6',id:'c_etc_6',name:'업무구분',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_7',id:'c_etc_7',name:'Job Owners',width:200,minWidth:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_8',id:'c_etc_8',name:'비교서버',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_9',id:'c_etc_9',name:'Round Robin',width:200,minWidth:200,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm',id:'c_user_nm',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.0") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_1',id:'c_user_nm_1',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.1") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_2',id:'c_user_nm_2',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.2") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_3',id:'c_user_nm_3',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.3") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
	   		,{formatter:gridCellNoneFormatter,field:'sort',id:'sort',name:'정렬',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   	
	   		,{formatter:gridCellNoneFormatter,	field:'grid_idx',	id:'grid_idx',	name:'grid_idx',	width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			,{formatter:gridCellNoneFormatter,	field:'c_etc_91',	id:'c_etc_91',	name:'c_etc_91',	width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			,{formatter:gridCellNoneFormatter,	field:'c_etc_92',	id:'c_etc_92',	name:'c_etc_92',	width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			,{formatter:gridCellNoneFormatter,	field:'c_etc_93',	id:'c_etc_93',	name:'c_etc_93',	width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	 	,vscroll:false
	};
	
	
	$(document).ready(function(){

		var icons = null;
		
		/* 검색 */
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		/* 검색 */
		
		icons = "<div style='float:right;padding-right:10px;padding-top:0px;'>";
		icons += "<%=host_name_tag%>".replace("class='cl_ins'","").replace("i_host_name","s_host_name").replace("name='host_name'","name='host_name'");
		icons += "</div>";
		icons += "<div style='float:right;padding-right:3px;padding-top: 5px;'>";
		icons += "HostName : ";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		$('#s_host_name').attr('placeholder', 'HostName : %~%');
		$('#s_host_name').val('<%=host_name%>');
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getAgentPreviewList();
		});
		
		$("#s_host_name").unbind('keypress').keypress(function(e){ 
			if(e.keyCode==13 ){  
				getAgentPreviewList();
			}
		});
		
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');   
		
		/* 매뉴 구성 */
		$( document ).click(function(e){
			$('#ly_ContextMenu_01,#ly_ContextMenu_02').hide();
		}).contextmenu(function(e){
		});
		
		$('#'+gridObj.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj);
			});
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					
					for(var i=0;i<aSelRow.length;i++){
						var idx_i = aSelRow[i];
						var agt_ip_ck = getCellValue(gridObj, idx_i, 'agt_ip');
						var host_name_ck = getCellValue(gridObj, idx_i, 'host_name');

						if(agt_ip_ck == ''){
							alert("AGENT IP를 입력 후 등록을 진행 해주세요. \nHOSTNAME : " + host_name_ck);
							return;
						}
					}
					
					var rowsObj = new Array();
					var ins_chk	= "";
					for(var i=0;i<aSelRow.length;i++){
						var idx = aSelRow[i];
						var hostName	= getCellValue(gridObj, idx, 'host_name');
						var agt_ip		= getCellValue(gridObj, idx, 'agt_ip');
						var agt_mac		= getCellValue(gridObj, idx, 'agt_mac');
						var agt_port	= getCellValue(gridObj, idx, 'agt_port');
						var os_name		= getCellValue(gridObj, idx, 'os_name');
// 						var system_gb	= getCellValue(gridObj, idx, 'system_gb');
// 						var work_gb		= getCellValue(gridObj, idx, 'work_gb');

						var ins_yn		= getCellValue(gridObj, idx, 'ins_yn');
						
						var selChk		= "";
						var sTmp		= "";

						if(ins_yn == 'Y') {
							ins_chk += "," + hostName;
							continue;
						}
						
						<%
						aGb = CommonUtil.getMessage("SVR.OS.GB").split(",");
						String svrOsNm = "";
						for(int i=0;i<aGb.length;i++){
							if(i!=0) svrOsNm += ",";
							svrOsNm += CommonUtil.getMessage("SVR.OS.GB."+aGb[i]+".NM");
						}
						%>
						
						let aGb 	= '<%=CommonUtil.getMessage("SVR.OS.GB")%>';
						let svrOsNm = '<%=svrOsNm%>';
						aGb = aGb.split(",");
						svrOsNm = svrOsNm.split(",");
						for(let j=0; j < aGb.length; j++){
							let selChk = "";
							if( os_name.substring(0,2).toUpperCase() == aGb[j].substring(0, 2).toUpperCase() ) {
								selChk = 'selected';
							} else if(os_name.substring(0,2).toUpperCase() == 'SU' && aGb[j].substring(0, 2).toUpperCase() == 'SO') {
								selChk = 'selected';
							}
							sTmp += "<option value='" + aGb[j] + "' " + selChk + " >" + svrOsNm[j] + "</option>";
						}
						
						rowsObj.push({
							row_num			: i+1
							,use_yn			: "Y"
							,c_cd			: "<div class='gridInput_area' ><input type='text' id='c_cd"+i+"' name='c_cd' value='"+hostName+"' style='width:100%;' /></div>"
							,c_nm			: "<div class='gridInput_area' ><input type='text' id='c_nm"+i+"' name='c_nm' value='"+hostName+"' style='width:100%;' /></div>"
							,c_etc_1		: "<div class='gridInput_area' ><input type='text' id='c_etc_1"+i+"' name='c_etc_1' value='"+agt_ip+"' class='ime_disabled' style='width:100%;' /></div>"
							,c_etc_2		: "<div class='gridInput_area' ><input type='text' id='c_etc_2"+i+"' name='c_etc_2' value='"+agt_port+"' class='ime_disabled_num' style='width:100%;' /></div>"
							,c_etc_3		: "<div class='gridInput_area' ><input type='text' id='c_etc_3"+i+"' name='c_etc_3' value='root' class='ime_disabled' style='width:100%;' /></div>"
							,c_etc_4		: "<div class='gridInput_area' ><select id='c_etc_4"+i+"' name='c_etc_4' style='width:100%;'><option value=''>--</option>"+sTmp+"</select></div>"
							,c_etc_5		: "<div class='gridInput_area' ><select id='c_etc_5"+i+"' name='c_etc_5' style='width:100%;'><option value=''>--</option><%for(int i=0;i<aGrp.length;i++){out.print("<option value='"+aGrp[i]+"' >"+sGN[i]+"</option>");}%></select></div>"
							,c_etc_6		: "<div class='gridInput_area' ><select id='c_etc_6"+i+"' name='c_etc_6' style='width:100%;'><option value=''>--</option><%for(int i=0;i<wGB.length;i++){out.print("<option value='"+wGB[i]+"' >"+wGN[i]+"</option>");}%></select></div>"
							,c_etc_7		: "<div class='gridInput_area' ><a href='#'><span style='color:red; text-align:right;' onclick=\"udt_owner('"+hostName+"','"+agt_mac+"','"+i+"');\" >[편집]</span></a>" + "<input type='text' id='c_etc_7"+i+"' name='c_etc_7' value='' style='width:100%;' readonly /></div>"
							,c_etc_8		: "<div class='gridInput_area' ><a href='#'><span style='color:red; text-align:right;' onclick=\"udt_com_svr('"+hostName+"','"+i+"');\" >[편집]</span></a>" + "<input type='text' id='c_etc_8"+i+"' name='c_etc_8' value='' style='width:100%;' readonly /></div>"
							,c_etc_9		: "<div class='gridInput_area' ><input type='text' id='c_etc_9"+i+"' name='c_etc_9' value='' class='ime_disabled' style='width:100%;' /></div>"
// 							,c_user_nm		: ""
// 							,c_user_nm_1	: ""
// 							,c_user_nm_2	: ""
// 							,c_user_nm_3	: ""
							,sort 			: "<div class='gridInput_area' ><input type='text' id='sort"+i+"' name='sort' value='1' style='width:100%;' /></div>"
							
							,grid_idx		: i
							,c_etc_91		: "<input	type='hidden'	id='c_etc_91"+i+"'	name='c_etc_91'	style='width:100%'	value="+hostName+"	>"
							,c_etc_92		: "<input	type='hidden'	id='c_etc_92"+i+"'	name='c_etc_92'	style='width:100%'	value="+agt_ip+"	>"
							,c_etc_93		: "<input	type='hidden'	id='c_etc_93"+i+"'	name='c_etc_93'	style='width:100%'	value="+agt_mac+"	>"
						});
						
					}
					
					if(ins_chk != "") {
						if(!confirm("이미 등록된 서버가 존재합니다. \n해당 서버를 제외하고 등록하시겠습니까?")) return;
// 						alert(ins_chk.substring(1) +'은 이미 등록된 작업입니다.');
// 						return;
					}
					
					viewGrid_1(gridObj_server,'ly_'+gridObj_server.id);
					gridObj_server.rows = rowsObj;
					setGridRows(gridObj_server);
					
					initIme();
					
					dlPop01('dl_server','작업서버 등록', 1500, 500, false);
					
					$( "#btn_server_ins" ).button().unbind('click').click(function() {
						$('#hid_inputs_3').empty;
						var sTmp = "<input type='hidden' name='c_gb' value='CMD_NODE'  />"; 
						$('#hid_inputs_3').html(sTmp);
						goPrc('ins');
					});
					
				});
				
				/* Agent관리-일괄 변경 */		
				$('#contextMenu_01_03').removeClass('ui-state-disabled').unbind('click').click(function(){
					
					clearModify();
// 					clearModifyAll();
					
					var aSelRow = new Array;
					aSelRow 	= $('#'+gridObj.id).data('grid').getSelectedRows();
					
					var hostNames 	= [];
					var agtMacs 	= [];
					if(aSelRow.length>0){
						for(var j=0;j<aSelRow.length;j++){						
							hostNames[j] = getCellValue(gridObj,aSelRow[j],'host_name');
							agtMacs[j] = getCellValue(gridObj,aSelRow[j],'agt_mac');
							
							var agt_ip_ck = getCellValue(gridObj,aSelRow[j],'agt_ip');
							if(agt_ip_ck == ''){
								alert("AGENT IP를 입력 후 등록을 진행 해주세요. \nHOSTNAME : " + hostNames[j]);
								return;
							}
						}
					}
					
					if(hostNames == ""){
						alert("한개 이상의 항목을 선택해주세요.");
						return;
					}
					
					$('#'+gridObj_s.id).width(300); 
					viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
					
					setGridRows(gridObj_s); 
					initIme();
				 	dlPop01('dl_addAgent','Agent 일괄 변경',1500,500,false);
				 	
				 	$('#hid_inputs_2').empty();
					var sTmp = "<input type='hidden' name='host_names' value='" + hostNames + "' />";
					sTmp += "<input type='hidden' name='agt_macs' value='" + agtMacs + "' />";
					$('#hid_inputs_2').html(sTmp);
				 	
				 	getAgentPreviewList2();
				 	
				 	/* 일괄 변경 반영 */
				 	$( "#btn_udt_3" ).button().unbind('click').click(function() {
				 		$('#hid_inputs_2').empty();
						goPrcList('udt_conf');
					});
				 	/* 일괄 변경 반영 */
				});
				/* Agent관리-일괄 변경 */
				
				$('#contextMenu_01_04').removeClass('ui-state-disabled').unbind('click').click(function(){
					
					if(!confirm('1. 서버관리의 서버에 설정된 정보가 삭제됩니다. (Agent 서버명)\n2. 서버관리의 서버에 한 개도 설정이 안되어 있을 경우 AGENT관리에서도 삭제됩니다.\n\n삭제 하시겠습니까?')) return false;
					
					var hostNameComma 	= "";
					var agtMacComma 	= "";
					var cCdComma 		= "";
					
					for(var i=0;i<aSelRow.length;i++){
						
						var hostName	= getCellValue(gridObj,aSelRow[i],'host_name');
						var agtMac		= getCellValue(gridObj,aSelRow[i],'agt_mac');
						var c_cd		= getCellValue(gridObj,aSelRow[i],'c_cd');
						
						hostNameComma 	+= i != 0 ? "," : "";
						hostNameComma 	+= hostName;
						
						agtMacComma 	+= i != 0 ? "," : "";
						agtMacComma 	+= agtMac;
						
						cCdComma 		+= i != 0 ? "," : "";
						cCdComma 		+= c_cd;
					}
					
					$('#f_1 #host_name').val(hostNameComma);
					$('#f_1 #agt_mac').val(agtMacComma);
					$('#f_1 #c_cd').val(cCdComma);
					
					goPrc("del");
				});
				
				$('#contextMenu_01_05').removeClass('ui-state-disabled').unbind('click').click(function(){
					
					var arrHostName 	= [];
					var arrAgtMac 		= [];
					var arrGridIdx 		= [];
					var arrAgtIp 		= [];
					var arrAgtPort 		= [];
					var arrAgtPortFt	= [];
					
					for(var i=0;i<aSelRow.length;i++){
						var hostName 	= getCellValue(gridObj, aSelRow[i], 'host_name');
						var agtMac		= getCellValue(gridObj, aSelRow[i], 'agt_mac');
						var grid_idx 	= getCellValue(gridObj, aSelRow[i], 'grid_idx');
						var agtIp 		= getCellValue(gridObj, aSelRow[i], 'agt_ip');
						var agtPort 	= getCellValue(gridObj, aSelRow[i], 'agt_port');
						var agtPortFt	= getCellValue(gridObj, aSelRow[i], 'agt_port_ft');
						
						arrHostName.push(hostName);
						arrAgtMac.push(agtMac);
						arrGridIdx.push(grid_idx);
						arrAgtIp.push(agtIp);
						arrAgtPort.push(agtPort);
						arrAgtPortFt.push(agtPortFt);
					}
					getAgentSelectConnTest(arrHostName, arrAgtMac, arrGridIdx, arrAgtIp, arrAgtPort, arrAgtPortFt);
				});
				
				$('#contextMenu_01_81').removeClass('ui-state-disabled').unbind('click').click(function(){ 
					AgentUpdate('reload', aSelRow, "에이전트를 재기동합니다.");
				});
				
				$('#contextMenu_01_82').removeClass('ui-state-disabled').unbind('click').click(function(){
					AgentUpdate('udt_ag', aSelRow, "에이전트를 업데이트합니다.");
				});
				$('#contextMenu_01_83').removeClass('ui-state-disabled').unbind('click').click(function(){
					AgentUpdate('udt_ag_pl', aSelRow, "에이전트 플러그인을 업데이트합니다.");
				});
				$('#contextMenu_01_84').removeClass('ui-state-disabled').unbind('click').click(function(){
					AgentUpdate('udt_ag_ft', aSelRow, "에이전트 파일트랜스를 업데이트합니다.");
				});
				
				$('#contextMenu_01_91').removeClass('ui-state-disabled').unbind('click').click(function(){
					AgentUpdate('init_ag_ver', aSelRow, "에이전트 버전정보를 초기화합니다.");
				});
				$('#contextMenu_01_92').removeClass('ui-state-disabled').unbind('click').click(function(){
					AgentUpdate('init_ag_ver_cur', aSelRow, "에이전트 버전정보[현재버전]를 초기화합니다.");
				});
				$('#contextMenu_01_93').removeClass('ui-state-disabled').unbind('click').click(function(){
					AgentUpdate('init_ag_pl_ver', aSelRow, "에이전트 플러그인 버전정보를 초기화합니다.");
				});
				$('#contextMenu_01_94').removeClass('ui-state-disabled').unbind('click').click(function(){
					AgentUpdate('init_ag_pl_ver_cur', aSelRow, "에이전트 플러그인 버전정보[현재버전]를 초기화합니다.");
				});
				$('#contextMenu_01_95').removeClass('ui-state-disabled').unbind('click').click(function(){
					AgentUpdate('init_ag_ft_ver', aSelRow, "에이전트 파일트랜스 버전정보를 초기화합니다.");
				});
				$('#contextMenu_01_96').removeClass('ui-state-disabled').unbind('click').click(function(){
					AgentUpdate('init_ag_ft_ver_cur', aSelRow, "에이전트 파일트랜스 버전정보[현재버전]를 초기화합니다.");
				});
				//ly_ContextMenu_02
				$('#contextMenu_02_01').removeClass('ui-state-disabled').unbind('click').click(function(){
					if( isNullInput($("#f_1 [name='agt_ip']"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[AGENT IP]","") %>') ) return false;
					
					$( "#btn_cancel" ).hide();
					$( "#btn_udt" ).hide();
					
					goPrc('udt_agent_ip');
				});
				$('#contextMenu_02_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					$( "#btn_cancel" ).hide();
					$( "#btn_udt" ).hide();
					clearModify();
				});
				
// 				let agtChk 		= false;
// 				let agtPlChk 	= false;
// 				let agtFtChk 	= false;
				let connChk		= false;
				for(let i = 0; i < aSelRow.length; i++) {
// 					let agtVer 		= getCellValue(gridObj,aSelRow[i],'agt_ver');
// 					let agtVerPl 	= getCellValue(gridObj,aSelRow[i],'agt_ver_pl');
// 					let agtVerFt 	= getCellValue(gridObj,aSelRow[i],'agt_ver_ft');
					let conn_yn 	= getCellValue(gridObj,aSelRow[i],'conn_status_hangul');
					if(conn_yn!='정상'){
						connChk = true;
						break;
					}
<%-- 					if('<%=AG_VER %>'==agtVer) { --%>
// 						agtChk = true;
// 					}
<%-- 					if('<%=AG_PL_VER %>'==agtVerPl){ --%>
// 						agtPlChk = true;
// 					}
<%-- 					if('<%=AG_FT_VER %>'==agtVerFt){ --%>
// 						agtFtChk = true;
// 					}
				}
				
				if(connChk){
// 					$('#contextMenu_01_82,#contextMenu_01_83,#contextMenu_01_84,#contextMenu_01_91,#contextMenu_01_92,#contextMenu_01_93,#contextMenu_01_94,#contextMenu_01_95,#contextMenu_01_96').addClass('ui-state-disabled').unbind('click');
// 				}else{
// 					if(agtChk){
// 						$('#contextMenu_01_82,#contextMenu_01_92').addClass('ui-state-disabled').unbind('click');
// 					}
// 					if(agtPlChk){
// 						$('#contextMenu_01_83,#contextMenu_01_94').addClass('ui-state-disabled').unbind('click');
// 					}
// 					if(agtFtChk){
// 						$('#contextMenu_01_84,#contextMenu_01_96').addClass('ui-state-disabled').unbind('click');
// 					}
				}
					
			} else {
// 				$('#contextMenu_01_02,#contextMenu_01_03,#contextMenu_01_04,#contextMenu_01_05,#contextMenu_01_81,#contextMenu_01_82,#contextMenu_01_83,#contextMenu_01_84,#contextMenu_01_91,#contextMenu_01_92,#contextMenu_01_93,#contextMenu_01_94,#contextMenu_01_95,#contextMenu_01_96').addClass('ui-state-disabled').unbind('click');
			}
			if(gridObj.udtIdx == -1) {
				$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
			} else {
				$( "#ly_ContextMenu_02" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
			}
		});
		/* 매뉴 구성 */
		
		$('#'+gridObj.id).data('grid').onSelectedRowsChanged.subscribe(function (e, args) {
			if(gridObj.udtIdx > -1){
				var aSelRow = new Array;
				aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
				for(var i=0;i<aSelRow.length;i++){
					if(gridObj.udtIdx!=aSelRow[i]){
						clearModify();
						return false;
					}
				}
			}
			
		});
		
		/* 더블 클릭으로 선택 */
		$('#'+gridObj.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			if(gridObj.udtIdx==cell.row) return false;
			clearModify();
			
			gridObj.udtIdx = cell.row;
			gridObj.udt_row_org = $.extend(true,{},gridObj.rows[gridObj.udtIdx]);
			
			var grid_idx 	= getCellValue(gridObj,gridObj.udtIdx,'grid_idx');
			var hostName	= getCellValue(gridObj,cell.row,'host_name');
			var agtMac		= getCellValue(gridObj,cell.row,'agt_mac');
			var agtIp		= getCellValue(gridObj,cell.row,'agt_ip');
			var agtIps		= getCellValue(gridObj,cell.row,'agt_ips');
			var agtUserAll	= getCellValue(gridObj,cell.row,'agt_user_all');
			
			setCellValue(gridObj, gridObj.udtIdx, 'agt_user_all', "<div class='gridInput_area' ><input id='agt_user_all"+grid_idx+"' name='agt_user_all' style='width:100%;' value='" + agtUserAll + "'></div>");
			
			if(agtIps == ""){
				setCellValue(gridObj, gridObj.udtIdx, 'agt_ip', "<div class='gridInput_area' ><input id='agt_ip"+grid_idx+"' name='agt_ip' style='width:100%;' value ='"+agtIp+"'></div>");
				setCellValueRowEnd(gridObj,gridObj.udtIdx);
				
			}else {
				setCellValue(gridObj, gridObj.udtIdx, 'agt_ip', "<div class='gridInput_area' ><select id='agt_ip"+grid_idx+"' name='agt_ip' style='width:100%;'><option value=''>--</option></select></div>");
				setCellValueRowEnd(gridObj,gridObj.udtIdx);
				
				var arrAgtIps = agtIps.split(",");
				for(var i = 0; i < arrAgtIps.length; i++) {
					var option = "<option value='" + arrAgtIps[i] + "'>"+arrAgtIps[i]+"</option>";
		            $('#agt_ip'+grid_idx).append(option);
				}
				setSelectedValue(document.getElementById('agt_ip'+grid_idx),agtIp);
			}
			
			initIme();
			
			$('#f_1 #host_name').val(hostName);
			$('#f_1 #agt_mac').val(agtMac);
			
			$( "#btn_cancel" ).show();
			$( "#btn_udt" ).show();
			gridObj.sortOff='Y';
		});
		
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			$( "#btn_cancel" ).hide();
			$( "#btn_udt" ).hide();
			clearModify();
		});
		
		$( "#btn_udt" ).button().unbind('click').click(function(){
			if( isNullInput($("#f_1 [name='agt_ip']"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[AGENT IP]","") %>') ) return false;
			
			$( "#btn_cancel" ).hide();
			$( "#btn_udt" ).hide();
			
			goPrc('udt_agent_ip');
		});
		/* 더블 클릭으로 선택 */
		
		/* 작업서버 양식으로 엑셀 다운로드 */
		$( "#btn_custom_excel" ).button().unbind('click').click(function(){
			var title = "<%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.05.GB.0501") %>" + "작업서버";
			let map = new Map();
				
			map.put("서버", 			"host_name");
			map.put("업무", 			"");
			map.put("IP", 			"agt_ip");
			map.put("Port", 		"agt_port");
			map.put("Owner", 		"");
			map.put("OS", 			"os_name");
			map.put("시스템구분", 		"system_gb");
			map.put("업무구분", 		"work_gb");
// 			map.put("Job Owners", 	"job_owners");
			map.put("비교서버", 		"");
			map.put("정렬", 			"");

			$('body').exportToExcel("download",title+".xlsx", title, gridObj, new Object(), function (response) {
				$("a[id='download']").get(0).click();
			}, map);
		});
		/* 작업서버 양식으로 엑셀 다운로드 */
		
		/* 엑셀 다운로드 */
		$("#btn_excel").button().unbind("click").click(function(){
			
			var title = "<%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.05.GB.0501") %>";
			
			let map = new Map();
			for(var i = 0; i < gridObj.colModel.length; i++) {
				/* 제외할 값들 */
				if (i == 0  && "sel" == gridObj.colModel[0].field) {
					continue;
				}
        		if(gridObj.colModel[i].headerCssClass == 'cellHid') {
        			continue;
        		}
        		if(gridObj.colModel[i].name == '설정') {
        			continue;
        		}
        		/* 제외할 값들 */
        		/* 변경할 데이터 */
        		if(gridObj.colModel[i].name == '상태') {
        			map.put(gridObj.colModel[i].name, "conn_status_hangul");
        			continue;
        		} 
        		/* 변경할 데이터 */
        		
        		map.put(gridObj.colModel[i].name, gridObj.colModel[i].id);
        	}
			
			$('body').exportToExcel("download",title+".xlsx", title, gridObj, new Object(), function (response) {
				$("a[id='download']").get(0).click();
			}, map);
			
		});
		/* 엑셀 다운로드 */
		
		/* 상태 체크 */
		$( "#btn_chk_all" ).button().unbind('click').click(function(){
			getAgentAllConnTest();
		});
		/* 상태 체크 */
		
		/* 변경 화면에서 일괄 변경 적용 */
		$( "#btn_udt_2" ).button().unbind('click').click(function(){
			changeList();	
		});
		/* 변경 화면에서 일괄 변경 적용 */
		
		/* 등록 화면에서 일괄 변경 적용 */
		$( "#btn_agent" ).button().unbind('click').click(function(){
			changeList_agent();	
		});
		$("#list_agent").unbind('keypress').keypress(function(e){ 
			if(e.keyCode==13 && trim($(this).val())!=''){  
				changeList_agent();
			}
		});
		/* 변경 화면에서 일괄 변경 적용 */
		
		getAgentPreviewList();
	});
	
	/* 일괄 변경 적용 */
	function changeList(){
		var chgListValue = $("#list").val();
		var chgList = $("#select").val();
		
		if(chgListValue == ""){
			alert("변경하실 값을 입력바랍니다.");
			return;
		}
		for(var i=0; i<document.getElementsByName(chgList).length;i++){
			document.getElementsByName(chgList)[i].value = chgListValue;
		}
	}
	/* 일괄 변경 적용 */
	
	/* 일괄 등록 적용 */
	function changeList_agent(){
		var chgListValue = $("#list_agent").val();
		var chgList = $("#select_agent").val();
		
		if(chgListValue == ""){
			alert("변경하실 값을 입력바랍니다.");
			return;
		}
		
		var bErr = false;
		if(chgList == 'c_etc_4'){
			<%
			aGb = CommonUtil.getMessage("SVR.OS.GB").split(",");
			String svrOs_Nm = "";
			for(int i=0;i<aGb.length;i++){
				if(i!=0) svrOs_Nm += ",";
				svrOs_Nm += CommonUtil.getMessage("SVR.OS.GB."+aGb[i]+".NM");
			}
			String[] svrOsNm_array = svrOs_Nm.split(",");
			
			%>
			
			<%for(int i=0;i<svrOsNm_array.length;i++){%>
				if(chgListValue == '<%=svrOsNm_array[i]%>'){
					chgListValue = '<%=aGb[i]%>';
					bErr = true;
				}
			<%}%>
			
			if(!bErr){
				alert("일치하는 값이 없습니다. 다시 입력해주세요."); 
				bErr = false;
				return;
			}
		}else if(chgList == 'c_etc_5'){
			<%for(int i=0;i<sGN.length;i++){%>
				if(chgListValue == '<%=sGN[i]%>'){
					chgListValue = '<%=aGrp[i]%>';
					bErr = true;
				}
				
			<%}%>
			
			if(!bErr){
				alert("일치하는 값이 없습니다. 다시 입력해주세요."); 
				bErr = false;
				return;
			}
		}else if(chgList == 'c_etc_6'){
			<%for(int i=0;i<wGN.length;i++){%>
				if(chgListValue == '<%=wGN[i]%>'){
					chgListValue = '<%=wGB[i]%>';
					bErr = true;
				}
				
			<%}%>
			 
			if(!bErr){
				alert("일치하는 값이 없습니다. 다시 입력해주세요."); 
				bErr = false;
				return;
			}
		}
		
		for(var i=0; i<document.getElementsByName(chgList).length;i++){
			document.getElementsByName(chgList)[i].value = chgListValue;
		}
	}
	/* 일괄 등록 적용 */
	
	/* 이전 상태로 변경 */
	function clearModify(){
		var idx = gridObj.udtIdx;
		if(idx>-1){
			gridObj.rows[idx] = $.extend(true,{},gridObj.udt_row_org);
			setGridRow(gridObj,idx,gridObj.rows[idx]);
			
			gridObj.udtIdx = -1;
			gridObj.udt_row_org = {};
		}
			
		gridObj.sortOff='N';

		// 취소/저장 제거
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide(); 
		
	}
	/* 이전 상태로 변경 */
	/* 
	function clearModifyAll(){
		var grid = $('#'+gridObj.id).data('grid');
		for (var i = 0; i < grid.getDataLength(); i++) {
			var idx = i;
			var udt_row_org = grid.getDataItem(idx).udt_row_org;
			if(udt_row_org != undefined && udt_row_org != ""){
				gridObj.rows[idx] = $.extend(true, {}, udt_row_org);
				setGridRow(gridObj, idx, gridObj.rows[idx]);
				grid.getDataItem(idx).udt_row_org = "";
			}
		}
	}
	 */
	//Job Owners 편집
	function udt_owner(hostName, agtMac, idx){
		
		dlClose('dl_addOwner');
		
		var gridObj_a = {
				id : "g_addOwner" 
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'owner',id:'owner',name:'계정',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				   	
					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					,{formatter:gridCellNoneFormatter,field:'hostname',id:'hostname',name:'hostname',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'} 
				]
				,rows:[]
				,vscroll:false
			};
			
			$('#'+gridObj_a.id).width(300); 
			viewGridChk_1(gridObj_a,'ly_'+gridObj_a.id);
			
			
			var url = '<%=sContextPath %>/common.do?c=cData&itemGb=server_accountList&hostname='+hostName+'&agt_mac='+agtMac;
			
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
								rowsObj = $.parseJSON($(this).find('json').text());
								 
							$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
							
							}
							gridObj_a.rows = rowsObj;
							setGridRows(gridObj_a);
							//컬럼 자동 조정 기능
							$('body').resizeAllColumns();
						});
						
						try{viewProgBar(false);}catch(e){}
						//저장된 허용계정 체크
						getJobOwners(hostName, gridObj_a, idx);
					}
			, null );
			
			xhr.sendRequest();
			
			initIme(); 
			
			dlPop01('dl_addOwner','계정편집',300,300,false);
			
			 $( "#btn_ins_2" ).button().unbind('click').click(function(){ 
				 job_owner_account(gridObj_a, hostName, idx);	 
			});
	}
	
	function getJobOwners(hostname, gridObj_a, idx){ 
		
		var len = $('#'+gridObj_a.id).data('dataView').getLength();
		   
		var rowIdxs = [];
		var arr_owner = $('#c_etc_7' + idx).val();
		arr_owner = arr_owner.split(","); 
		
		for(var i=0;i<len;i++){ 
			var c_etc_7 = getCellValue(gridObj_a,i,'owner'); 
			
			for(var j=0;j<len;j++){
				var chk	= arr_owner[j];
				if(c_etc_7 == chk){
						rowIdxs.push(i);   
					} 
			}
		} 
		setGridSelectedRows(gridObj_a,rowIdxs);
		
	}
	
	function job_owner_account(gridObj_a, hostname, idx){   
		
		var sTmp = ""; 
		var aSelRow = new Array;
		
		aSelRow = $('#'+gridObj_a.id).data('grid').getSelectedRows(); 
		if(aSelRow.length>0){
			for(var i=0;i<aSelRow.length;i++){
				if(i>0) sTmp+=",";
				sTmp +=getCellValue(gridObj_a,aSelRow[i],'owner');
			}
		}
		
		$('#c_etc_7' + idx).val(sTmp);
		
		dlClose('dl_addOwner');
		
	}
	//Job Owners 편집
	
	function goSearch(){
		var f_s = document.f_s;
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	//업데이트 통일
	function AgentUpdate(flag, aSelRow, ment){
		if(!confirm(ment + ' <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
		
		let hostNameComma 	= "";
		let agtIpComma 		= "";
		let agtPortComma	= "";
		let agtMacComma		= "";
		
		for(let i = 0; i < aSelRow.length; i++) {
			let grid_idx = getCellValue(gridObj,aSelRow[i],'grid_idx');
			
			let hostName = getCellValue(gridObj, aSelRow[i], 'host_name');
			let agtIp 	= getCellValue(gridObj, aSelRow[i], 'agt_ip');
			let agtPort = getCellValue(gridObj, aSelRow[i], 'agt_port');
			let agtMac	= getCellValue(gridObj, aSelRow[i], 'agt_mac');
			
			hostNameComma 	+= hostName;
			agtIpComma 		+= agtIp;
			agtPortComma 	+= agtPort;
			agtMacComma 	+= agtMac;
			if(aSelRow.length-1 != i) {
				hostNameComma 	+= ",";
				agtIpComma 		+= ",";
				agtPortComma 	+= ",";
				agtMacComma 	+= ",";
			}
			setCellValue(gridObj, aSelRow[i], 'conn_status', "<div style='color:blue;'>Update..</div>");
			setCellValueRowEnd(gridObj, aSelRow[i]);
		}
		
		$('#hid_inputs').empty();
		var sTmp = "<input type='hidden' name='agt_ip' value='" + agtIpComma + "' />";
		sTmp += "<input type='hidden' name='agt_port' value='" + agtPortComma + "' />";
		$('#hid_inputs').html(sTmp);
		
		$('#f_1 #host_name').val(hostNameComma);
		$('#f_1 #agt_mac').val(agtMacComma);
		
		goPrc(flag);
	}
	
	function goPrc(flag){
		
		var link = "";
		link = "c=a0501_p";
		
		var f = "";
		if(flag == "ins")
			f = document.f_3;
		else 
			f = document.f_1;
		
		f.flag.value 		= flag;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?" + link; 
		f.submit();
	}
	
	/* 일괄 변경 반영 */
	function goPrcList(flag) {
		var f = null;
		f = document.f_2;
		f.flag.value = flag;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=a0502_p"; 
		f.submit();
	}
	/* 일괄 변경 반영 */
	
	function getAgentPreviewList(){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=agentPreviewList';
		
		var xhr = new XHRHandler( url, f_s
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
							rowsObj = $.parseJSON($(this).find('json').text());
						}
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						//컬럼 자동 조정 기능
						$('body').resizeAllColumns();
						clearGridSelected(gridObj);
					});
					if($('#'+gridObj.id).data('dataView').getLength()>0){
						$( "#btn_custom_excel" ).show();
						$( "#btn_excel" ).show();
						$( "#btn_chk_all" ).show();
					}
				}
		, null );
		xhr.sendRequest();
	}
	
	/* Agent 일괄 변경 팝업 */
	function getAgentPreviewList2(){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=agentPreviewList2';
		var xhr = new XHRHandler( url, f_2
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
							rowsObj = $.parseJSON($(this).find('json').text());
							$.each(rowsObj,function(idx,data){
								var host_name			= rowsObj[idx].host_name;
								var agt_mac				= rowsObj[idx].agt_mac;
								var agt_ip				= rowsObj[idx].agt_ip;
								var agt_port			= rowsObj[idx].agt_port;
								var mgr_ip				= rowsObj[idx].mgr_ip;
								var mgr_port 			= rowsObj[idx].mgr_port;
								var agt_size_ft 		= rowsObj[idx].agt_size_ft;
								var agt_thread_max 		= rowsObj[idx].agt_thread_max;
								var agt_thread_for 		= rowsObj[idx].agt_thread_for;
								var agt_log_period 		= rowsObj[idx].agt_log_period;
								var agt_sysout_period 	= rowsObj[idx].agt_sysout_period;
								var agt_err_all 		= rowsObj[idx].agt_err_all;
								var agt_port_ft			= rowsObj[idx].agt_port_ft;
							
								rowsObj[idx].host_name		   = host_name + "<input type='hidden' id='host_name' name='host_name' style='width:100%' value="+host_name+" ><input type='hidden' id='agt_mac' name='agt_mac' style='width:100%' value="+agt_mac+" >";
								rowsObj[idx].agt_ip			   = "<div class='gridInput_area' ><input type='text' id='agt_ip' name='agt_ip' style='width:100%' value="+agt_ip+" ></div>";
								rowsObj[idx].agt_call_port 	   = "<div class='gridInput_area' ><input type='text' id='agt_call_port' name='agt_call_port' style='width:100%' value="+agt_port+" ></div>";
								rowsObj[idx].agt_port  		   = "<div class='gridInput_area' ><input type='text' id='agt_port' name='agt_port' style='width:100%' value="+agt_port+" ></div>";
								rowsObj[idx].mgr_ip  		   = "<div class='gridInput_area' ><input type='text' id='mgr_ip' name='mgr_ip' style='width:100%' value="+mgr_ip+" ></div>";
								rowsObj[idx].mgr_port  		   = "<div class='gridInput_area' ><input type='text' id='mgr_port' name='mgr_port' style='width:100%' value="+mgr_port+" ></div>";
								rowsObj[idx].agt_size_ft  	   = "<div class='gridInput_area' ><input type='text' id='agt_size_ft' name='agt_size_ft' style='width:100%' value="+agt_size_ft+" ></div>";
								rowsObj[idx].agt_port_ft  	   = "<div class='gridInput_area' ><input type='text' id='agt_port_ft' name='agt_port_ft' style='width:100%' value="+agt_port_ft+" ></div>";
								rowsObj[idx].agt_thread_max    = "<div class='gridInput_area' ><input type='text' id='agt_thread_max' name='agt_thread_max' style='width:100%' value="+agt_thread_max+" ></div>";
								rowsObj[idx].agt_thread_for    = "<div class='gridInput_area' ><input type='text' id='agt_thread_for' name='agt_thread_for' style='width:100%' value="+agt_thread_for+" ></div>";
								rowsObj[idx].agt_log_period    = "<div class='gridInput_area' ><input type='text' id='agt_log_period' name='agt_log_period' style='width:100%' value="+agt_log_period+" ></div>";
								rowsObj[idx].agt_sysout_period = "<div class='gridInput_area' ><input type='text' id='agt_sysout_period' name='agt_sysout_period' style='width:100%' value="+agt_sysout_period+" ></div>";
								rowsObj[idx].agt_err_all       = "<div class='gridInput_area' ><input type='text' id='agt_err_all' name='agt_err_all' style='width:100%' value="+agt_err_all+" ></div>";
							});
						} 
						gridObj_s.rows = rowsObj; 			
						setGridRows(gridObj_s);
						//컬럼 자동 조정 기능
						$('body').resizeAllColumns();
						clearGridSelected(gridObj_s);
					});
				}
		, null );
		xhr.sendRequest();
	}
	/* Agent 일괄 변경 팝업 */
	
	function getAgentConnTest(host_name, agt_mac, grid_idx, agt_ip, agt_port, agt_port_ft, flag) {
		try{viewProgBar(true);}catch(e){}
		
		let agtVer 		= getCellValue(gridObj,grid_idx,'agt_ver');
		
		console.log(agtVer > '252' ?  'CONNCHK' : 'GETCONFS');
		$.ajax({
            url:'<%=sContextPath %>/common.do',
            type:'POST'
            ,dataType:'json'
            ,data : {
            	c : 'cData'
            	, itemType : 'json'
            	, itemGb : 'agentPreviewMsg'
            	, req_gb : (agtVer > '252' ?  'CONNCHK' : 'GETCONFS')
            	, host_name : host_name
            	, agt_mac : agt_mac
            	, agt_ip : agt_ip
            	, agt_port : agt_port
            	, agt_port_ft : agt_port_ft
            }
            ,success:function(data){
                $.each(data, function(idx,data){
                	var mgr_status 	= "";
					var agt_status 	= "";
					var ft_status 	= "";
					var sysdate 	= "";
					var error_yn 	= "";
					
                	var r_out 		= data.r_out;
					var jObj = $.parseJSON(r_out);
                	if(agtVer > '252') {
						if(jObj != null){
							mgr_status 	= jObj['MGR_STATUS'];
							agt_status 	= jObj['AGT_STATUS'];
							ft_status 	= jObj['AGT_FT_STATUS'];
						}
                	} else {
                		mgr_status 	= data.mgr_status;
    					agt_status 	= data.agt_status;
    					ft_status 	= data.agt_ft_status;
                	}
                	
                	var status = "";
					var status_hangeul = "";
					if(agt_status == "01" && ft_status == "01" && mgr_status == "01") {
						statusHangul = "정상";
						status  = "<img src='<%=sContextPath %>/imgs/icon_s/chk-04.png' />";
					}else if(agt_status == "02" && ft_status == "02" && mgr_status == "02") {
						statusHangul = "비정상";
						status  = "<img src='<%=sContextPath %>/imgs/icon_s/chk-12.png' />";
					}else {
						statusHangul = "일부정상";
						status  = "<img src='<%=sContextPath %>/imgs/icon_s/chk-11.png' />";
					}
					
					var mgrPort 	= getCellValue(gridObj, grid_idx, "mgr_port");
					var agtPort 	= getCellValue(gridObj, grid_idx, "agt_port");
					var agtPortFt	= getCellValue(gridObj, grid_idx, "agt_port_ft");
					
					mgrPort 	= mgr_status == "01"?"<font color='#469840'>" + mgrPort + "</font>":mgr_status == "02"?"<font color='#DE4F4F'>" + mgrPort + "</font>":"<font color='#FFD400'>" + mgrPort + "</font>";
					agtPort 	= agt_status == "01"?"<font color='#469840'>" + agtPort + "</font>":"<font color='#DE4F4F'>" + agtPort + "</font>";
					agtPortFt 	= ft_status == "01"?"<font color='#469840'>" + agtPortFt + "</font>":"<font color='#DE4F4F'>" + agtPortFt + "</font>";
					
					//값 셋팅
					var rowIdx = getGridRowIdx(gridObj,grid_idx);
					
					if(mgr_status != undefined) {
						setCellValue(gridObj,rowIdx,'mgr_port',mgrPort);
					}
					if(agt_status != undefined) {
						setCellValue(gridObj,rowIdx,'agt_port',agtPort);
					}
					if(ft_status != undefined) {
						setCellValue(gridObj,rowIdx,'agt_port_ft',agtPortFt);
					}
					setCellValue(gridObj,rowIdx,'conn_status',status);
					setCellValue(gridObj,rowIdx,'conn_status_hangul',statusHangul);
					
					if(jObj != null){
	                	sysdate 	= data.sysdate;
						error_yn 	= data.error_yn;
						
						setCellValue(gridObj,rowIdx,'udt_date',sysdate);
					
						//에이전트 쓰레드
						setCellValue(gridObj,rowIdx,'agt_thread_cur',"<span style='color:#368AFF;'>"+jObj['AG.CUR_THREAD']+"</span> ("+jObj['AG.CUR_SB']+")");
					}
					
					setCellValueRowEnd(gridObj,rowIdx);
					
					if(error_yn=='Y'){
						console.log("db update fail");
					}
					
					//단일 체크 얼럿 안씀
// 					if(flag != "ALL") {
// 						if(status_hangeul=='정상'){
// 							alert("agent & agent ft Online");
// 						}else if(agt_status == "01" && mgr_status == "01") {
// 							alert("agent port Online");
// 						}else{
// 							alert("Not Responding");
// 						}
// 						try{viewProgBar(false);}catch(e){}
// 					}
					
				});
                
            }
            ,error:function(a,b,c){
    			console.log(a,b,c);
    		}
        });
	}
	
	function getAgentAllConnTest(){
		try{viewProgBar(true);}catch(e){}
		for (var i = 0; i < $('#'+gridObj.id).data('dataView').getLength(); i++) {
			var rowIdx 		= getGridRowIdx(gridObj,i);
			var conn_status = "<div ><img src='<%=sContextPath %>/imgs/loading.gif' /></div>";
			setCellValue(gridObj,rowIdx,'conn_status',conn_status);
			setCellValueRowEnd(gridObj,rowIdx);
			
			var hostName 	= getCellValue(gridObj,i,host_name);
			var agtMac		= getCellValue(gridObj,i,agt_mac);
			var agtIp 		= getCellValue(gridObj,i,agt_ip);
			var agtPort 	= getCellValue(gridObj,i,agt_port);
			var agtPortFt 	= getCellValue(gridObj,i,agt_port_ft);
			
			var result = getAgentConnTest(host_name, agtMac, i, agtIp, agtPort, agtPortFt, "ALL");
		}
		try{viewProgBar(false);}catch(e){}
	}
	
	function getAgentSelectConnTest(arrHostName, arrAgtMac, arrGridIdx, arrAgtIp, arrAgtPort, arrAgtPortFt){
		try{viewProgBar(true);}catch(e){}
		for(var i = 0; i < arrHostName.length; i++) {
			var rowIdx 		= getGridRowIdx(gridObj, arrGridIdx[i]);
			var conn_status = "<div ><img src='<%=sContextPath %>/imgs/loading.gif' /></div>";
			setCellValue(gridObj, rowIdx, 'conn_status', conn_status);
			setCellValueRowEnd(gridObj, rowIdx);
			
			var result = getAgentConnTest(arrHostName[i], arrAgtMac[i], arrGridIdx[i], arrAgtIp[i], arrAgtPort[i], arrAgtPortFt[i], "ALL");
		}
		try{viewProgBar(false);}catch(e){}
	}
	
	//비교서버 편집
	function udt_com_svr(hostName, idx){
		
		dlClose('dl_addOwner');
		
		var gridObj_a = {
				id : "g_addOwner" 
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'com_svr',id:'com_svr',name:'비교서버',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				   	
					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 					,{formatter:gridCellNoneFormatter,field:'hostname',id:'hostname',name:'hostname',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'} 
				]
				,rows:[]
				,vscroll:false
			};
			
			$('#'+gridObj_a.id).width(300); 
			viewGridChk_1(gridObj_a,'ly_'+gridObj_a.id);
			
			
			var url = '<%=sContextPath %>/common.do?c=cData&itemGb=compareServerList&hostname='+hostName;
			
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
								rowsObj = $.parseJSON($(this).find('json').text());
								 
							$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
							
							}
							gridObj_a.rows = rowsObj;
							setGridRows(gridObj_a);
							//컬럼 자동 조정 기능
							$('body').resizeAllColumns();
						});
						
						try{viewProgBar(false);}catch(e){}
						//저장된 허용계정 체크
						getCompareServer(hostName, gridObj_a, idx);
					}
			, null );
			
			xhr.sendRequest();
			
			initIme(); 
			
			dlPop01('dl_addOwner','비교서버편집',300,500,false);
			
			 $( "#btn_ins_2" ).button().unbind('click').click(function(){ 
				 goPrc_compare(gridObj_a, hostName, idx);	 
			});
	}
	
	function getCompareServer(hostname, gridObj_a, idx){ 
		
		var len = $('#'+gridObj_a.id).data('dataView').getLength();
		   
		var rowIdxs = [];
		var arr_com_svr = $('#c_etc_8' + idx).val();
		arr_com_svr = arr_com_svr.split(","); 
		
		for(var i=0;i<len;i++){ 
			var c_etc_8 		= getCellValue(gridObj_a,i,'com_svr'); 
			
			for(var j=0;j<len;j++){
				var chk	= arr_com_svr[j];
				if(c_etc_8 == chk){
						rowIdxs.push(i);   
					} 
			}
		} 
		setGridSelectedRows(gridObj_a,rowIdxs);
		
	}
	
	function goPrc_compare(gridObj_a, hostname, idx){   
		
		var sTmp = ""; 
		var aSelRow = new Array;
		
		aSelRow = $('#'+gridObj_a.id).data('grid').getSelectedRows(); 
		if(aSelRow.length>0){
			for(var i=0;i<aSelRow.length;i++){
				if(i>0) sTmp+=",";
				sTmp +=getCellValue(gridObj_a,aSelRow[i],'com_svr');
			}
		}
		
		$('#c_etc_8' + idx).val(sTmp);
		
		dlClose('dl_addOwner');
		
	}
	//비교서버 편집
	
</script>

