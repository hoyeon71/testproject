<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	String aGb2[] = null;
	
	String s_c_gb 		= CommonUtil.isNull(paramMap.get("s_c_gb"));
	String s_svr_grp 	= CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String s_job_kind 	= CommonUtil.isNull(paramMap.get("s_job_kind"));
	
	String s_c_cd 		= CommonUtil.isNull(paramMap.get("s_c_cd"));
	String sl_c_cd 		= CommonUtil.isNull(paramMap.get("sl_c_cd"));
	
	List<CommonBean> cmdNodeList = null;
	
	String sCode = "Code";
	String sCodeValue = "Code Value";
	if("CMD_NODE".equals(s_c_gb)){
		sCode = "서버";
		sCodeValue = "업무";
		
		cmdNodeList = CommonUtil.getCustomCodeList("CMD_NODE");
	}else if("CTM_CMD_NODE".equals(s_c_gb)){
		sCode = "서버";
		sCodeValue = "업무";
	}else if("CTM_APPL_FT".equals(s_c_gb)){
		sCodeValue = "Account";
	}
	
	String cd_len = "24";
	
	String title_gb = CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB.0301");
	if(s_c_gb.startsWith("CTM_")){
		title_gb = "CTM설정";
	}
	
	List<CommonBean> groupList		= (List)request.getAttribute("groupList");
	List<CommonBean> deptList		= (List)request.getAttribute("deptList");
	
	//관리자 페이지 확인 값
	String adm = CommonUtil.isNull(paramMap.get("adm"));
	String layout_gb = CommonUtil.isNull(paramMap.get("layout_gb"));
	
	//(대메뉴)구분 select 목록
	List<CommonBean> topMenuList = (List)request.getAttribute("topMenuList");
	
	String menu_m_nm_array = "";
	String config_id_array = "";
	for(int i = 0; topMenuList != null & i < topMenuList.size(); i++) {
		CommonBean topMenuBean = topMenuList.get(i);
		
		String menu_m_cd 		= CommonUtil.isNull(topMenuBean.getMenu_m_cd());
		String menu_m_nm 		= CommonUtil.isNull(topMenuBean.getMenu_m_nm());
		String config_id		= CommonUtil.isNull(topMenuBean.getConfig_id());
		String use_yn			= CommonUtil.isNull(topMenuBean.getUse_yn());
		String admin_yn			= CommonUtil.isNull(topMenuBean.getAdmin_yn());
		if( "N".equals(admin_yn) && "Y".equals(use_yn)){
			if(!menu_m_nm_array.equals("")) menu_m_nm_array += ","; 
			menu_m_nm_array += menu_m_nm;
			if(!config_id_array.equals("")) config_id_array += ","; 
			config_id_array += config_id;
		}
	}
	
	//시스템구분 select 목록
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
	String[] aGrp = system_gb_id_array.split(","); 
	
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
	
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_c_gb' 		name='s_c_gb' 		value='<%=s_c_gb %>' 		/>
					<input type='hidden' id='s_job_kind' 	name='s_job_kind' 	value='<%=s_job_kind %>' 	/>
					<input type='hidden' id='s_svr_grp' 	name='s_svr_grp' 	value='<%=s_svr_grp %>' 	/>
					<input type='hidden' id='adm' 			name='adm' 			value='<%=adm %>' 			/>
					<input type='hidden' id='layout_gb' 	name='layout_gb' 	value='<%=layout_gb %>' 	/>
					
					<%if(s_c_gb.equals("JOB_WORK")){%>
						<input type='hidden' id='group_cd' 	name='group_cd' value='<%=SS_GROUP_CD %>' 		/>
						<input type='hidden' id='dept_cd' 	name='dept_cd' 	value='<%=SS_DEPT_CD %>' 		/>
					<%}%>
					
					
					<div id='t_<%=gridId %>' class='title_area' >
						<span>[<%=title_gb %>] <%=CommonUtil.getMessage("CUSTOM.CODE.GB."+s_c_gb) %></span>
					</div>
				</form>	
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_2" name="f_2" method="post" onsubmit="return false;">
				<input type='hidden' name='c_gb' value='<%=s_c_gb %>' />
				
				<div id='hid_inputs' style='display:none;'></div>
			</form>
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<input type='hidden' name='c_gb' value='<%=s_c_gb %>' />
			
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
				<div id='hid_inputs_2' style='display:none;'></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<%if(!"S_CD".equals(s_c_gb) && !"AGENT_S_CD".equals(s_c_gb)){%> 
					<div style='float:left;'>
						<span id='btn_import_pop' style='display:none'>Excel Import</span>
						
						<%if(!"JOB_WORK".equals(s_c_gb)){%> <!-- BNK : 관리자 > 업무그룹관리 > 사용유무 숨김요청 -->
						<span id='btn_use_y' style='display:none'>사용</span>
						<span id='btn_use_n' style='display:none'>미사용</span>
						<%} %>	
<!-- 						<span id='btn_user' style='display:none'>담당자설정</span> -->
					</div>
					<%if("CMD_NODE".equals(s_c_gb)){%>
						<span id='btn_modify' style='display:none'>편집</span>
					<%} %>
					<span id='btn_ins' style='display:none'>등록</span>
					<span id='btn_del' style='display:none'>삭제</span>
					<%} %>
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>저장</span>
					<span id='btn_cancel_2' style='display:none'>취소</span>
					<span id='btn_udt_2' style='display:none'>저장</span>
					<span id='btn_udt_cd' style='display:none'>저장</span>
					<span id='btn_excel' style='display:none'>Excel Export</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<div id="dl_import" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr >
		<td id='ly_g_import' style='vertical-align:top;' >
			<form id="f_import" name="f_import" method="post" onsubmit="return false;" enctype="multipart/form-data">
				<input type='hidden' name='c_gb' value='<%=s_c_gb %>' />
				
				<div id="g_import" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<div style='float:left;'>
						<span id='btn_excel_sample' >Excel Sample</span>
					</div>
					
					<span id='btn_import' >Import</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<ul id="ly_ContextMenu_01" style='width:100px;position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">전체선택</a></li>
	<%if(!"S_CD".equals(s_c_gb)){ %>
	<li id='contextMenu_01_02' ><a href="#">등록복사</a></li>
	<%} %>
	
	<%if("JOB_WORK".equals(s_c_gb)){ %>
	<li id='contextMenu_01_03' ><a href="#">코드수정</a></li>
	<%} %>
</ul>

<div id="dl_udtUser" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_udtUser' style='vertical-align:top;' >
			<div id="g_udtUser" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_udt_user' >저장</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<div id="dl_ssh" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_ssh' style='vertical-align:top;' >
			<form id="f_ssh" name="f_ssh" method="post" onsubmit="return false;" >
			<div id="g_ssh" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				
				<div align='right' class='btn_area_s' >
					<span id='btn_ssh' >접속확인 및 저장</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<div id="dl_text" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_text' style='vertical-align:top;' >
			<form id="f_text" name="f_text" method="post" onsubmit="return false;" >
				<input type='hidden' name='c_gb' value='<%=s_c_gb %>' />
				
				<div id="g_text" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_text' >저장</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<div id="dl_addDept" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'> 
	<tr>
		<td id='ly_g_addDept' style='vertical-align:top;' >
			<form id="f_21" name="f_21" method="post" onsubmit="return false;"> 
				<input type='hidden' id='com_svr' 	name='com_svr' value='' /> 
				<input type='hidden' id='hostname' 	name='hostname' value='' />
				
				<div id="g_addDept" class="ui-widget-header ui-corner-all" ></div>
			</form>
			<form id="f_22" name="f_22" method="post" onsubmit="return false;"> 
				<input type='hidden' id='owner' 	name='owner' value='' /> 
				<input type='hidden' id='hostname' 	name='hostname' value='' />
				
				<div id="g_addDept" class="ui-widget-header ui-corner-all" ></div>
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

<div id="dl_addDir" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'> 
	<tr>
		<td id='ly_g_addDir' style='vertical-align:top;' >
			<form id="f_23" name="f_23" method="post" onsubmit="return false;"> 
				<input type='hidden' id='hostname' 	name='hostname' value='' />
				<!--<input type='hidden' id='dir_nm' 	name='dir_nm' value='' /> -->
				
				<div id="g_addDir" class="ui-widget-header ui-corner-all" ></div>
			</form>
			<form id="f_24" name="f_24" method="post" onsubmit="return false;"> 
				<div id='hid_inputs_4' style='display:none;'></div>
			</form>
			<form id="f_25" name="f_25" method="post" onsubmit="return false;">
				<input type='hidden' id='dir_agent_cd' 	name='dir_agent_cd' value='' />
				<input type='hidden' id='dir_nm' 	name='dir_nm' value='' />
				<input type='hidden' id='hostname' 	name='hostname' value='' />
				
				<!-- <div id="g_addDir" class="ui-widget-header ui-corner-all" ></div> -->
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_ins_3' >저장</span>
					<span id='btn_del_3' >삭제</span>
					<span id='btn_udt_3' 	style='display:none'>수정</span>
					<span id='btn_cancel_3' style='display:none'>취소</span>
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
						<option value='c_etc_91'>		Agent 서버명	</option>
<!-- 						<option value='c_etc_92'>		Agent IP	</option> -->
						<option value='c_etc_9'>		Round Robin	</option>
						<option value='sort'>			정렬			</option>
					</select>
					<input type='text' id='list_agent' name='list_agent' />
					<input type='hidden' id='c_etc_92list' name='c_etc_92list' />
					<input type='hidden' id='c_etc_93list' name='c_etc_93list' />
					<span id='btn_agent' >일괄 적용</span>				
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_g_server' style='vertical-align:top;' >
			<form id="f_3" name="f_3" method="post" onsubmit="return false;" >
				<input type='hidden' name='c_gb' value='<%=s_c_gb %>' />
				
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

<script>
	var headerObj = new Array();
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_cd' name='c_cd' style='width:100%;' maxlength='<%=cd_len %>' class='cl_ins ime_disabled'  ></div>",id_s:'c_cd',id_e:'c_cd'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_nm' name='c_nm' style='width:100%;' class='cl_ins'  ></div>",id_s:'c_nm',id_e:'c_nm'});
	<%if("CMD_NODE".equals(s_c_gb)){%>
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_etc_1' name='c_etc_1' style='width:100%;' class='cl_ins ime_disabled'  ></div>",id_s:'c_etc_1',id_e:'c_etc_1'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_etc_2' name='c_etc_2' value='<%=CommonUtil.getMessage("AG.DEFAULT.PORT") %>' style='width:100%;' class='cl_ins ime_disabled_num'  ></div>",id_s:'c_etc_2',id_e:'c_etc_2'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_etc_3' name='c_etc_3' style='width:100%;' class='cl_ins ime_disabled'  ></div>",id_s:'c_etc_3',id_e:'c_etc_3'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_4' name='c_etc_4' style='width:100%;' class='cl_ins'  ><option value=''>--</option><%aGb = CommonUtil.getMessage("SVR.OS.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("SVR.OS.GB."+aGb[i]+".NM")+"</option>");}%></select></div>",id_s:'c_etc_4_os',id_e:'c_etc_4_os'});
<%-- 	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_5' name='c_etc_5' style='width:100%;' class='cl_ins'  ><option value=''>--</option><%aGb = CommonUtil.getMessage("SVR.SYS.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("SVR.SYS.GB."+aGb[i]+"")+"</option>");}%></select></div>",id_s:'c_etc_5_sg',id_e:'c_etc_5_sg'}); --%>
	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_5' name='c_etc_5' style='width:100%;' class='cl_ins'  ><option value=''>--</option><%aGb =system_gb_id_array.split(",");aGb2 = system_gb_nm_array.split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb2[i]+"</option>");}%></select></div>",id_s:'c_etc_5_sg',id_e:'c_etc_5_sg'});
<%-- 	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_6' name='c_etc_6' style='width:100%;' class='cl_ins'  ><option value=''>--</option><%aGb = CommonUtil.getMessage("SVR.WORK.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></div>",id_s:'c_etc_6',id_e:'c_etc_6'}); --%>
	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_6' name='c_etc_6' style='width:100%;' class='cl_ins'  ><option value=''>--</option><%aGb =work_gb_id_array.split(",");aGb2 = work_gb_nm_array.split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb2[i]+"</option>");}%></select></div>",id_s:'c_etc_6',id_e:'c_etc_6'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='hidden' id='i_c_etc_7' name='c_etc_7' style='width:100%;' class='cl_ins ime_disabled'  ></div>",id_s:'c_etc_7_us',id_e:'c_etc_7_us'}); 
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_etc_91' name='c_etc_91' style='width:100%;' class='cl_ins ime_disabled'  ><input type='hidden' id='i_agent_nm_chk' name='agent_nm_chk' class='cl_ins ime_disabled' style='width:100%;' /></div>",id_s:'c_etc_91',id_e:'c_etc_91'});
// 	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_etc_92' name='c_etc_92' style='width:100%;' class='cl_ins ime_disabled'  ><input type='hidden' id='i_agent_ip_chk' name='agent_ip_chk' class='cl_ins ime_disabled' style='width:100%;' /></div>",id_s:'c_etc_92',id_e:'c_etc_92'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='hidden' id='i_c_etc_92' name='c_etc_92' class='cl_ins ime_disabled' /><span id='i_c_etc_92_span' style=\"font-weight:normal\"></span></div>",id_s:'c_etc_92',id_e:'c_etc_92'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='hidden' id='i_c_etc_93' name='c_etc_93' class='cl_ins ime_disabled' /><span id='i_c_etc_93_span' style=\"font-weight:normal\"></span></div>",id_s:'c_etc_93',id_e:'c_etc_93'});
<%-- 	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_8' name='c_etc_8' style='width:100%;' class='cl_ins'  ><option value=''>--</option><%for(int i=0;i<cmdNodeList.size();i++){out.print("<option value='"+cmdNodeList.get(i).getC_cd()+"' >"+cmdNodeList.get(i).getC_cd()+"</option>");}%></select></div>",id_s:'c_etc_8',id_e:'c_etc_8'}); --%>
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_etc_9' name='c_etc_9' style='width:100%;' class='cl_ins ime_disabled'  ></div>",id_s:'c_etc_9',id_e:'c_etc_9'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='hidden' id='i_c_etc_8' name='c_etc_8' style='width:100%;' class='cl_ins ime_disabled'  ></div>",id_s:'udt_svr',id_e:'udt_svr'});
	<%}else if("CTM_CMD_NODE".equals(s_c_gb)){%>
	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_4' name='c_etc_4' style='width:100%;' class='cl_ins'  ><option value=''>--</option><%aGb = CommonUtil.getMessage("SVR.OS.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("SVR.OS.GB."+aGb[i]+".NM")+"</option>");}%></select></div>",id_s:'c_etc_4_os',id_e:'c_etc_4_os'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_5' name='c_etc_5' style='width:100%;' class='cl_ins'  ><%aGb = CommonUtil.getMessage("CTM.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("CTM."+aGb[i]+".NM")+"</option>");}%></select></div>",id_s:'c_etc_5_sg_ctm',id_e:'c_etc_5_sg_ctm'});
<%-- 	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_6' name='c_etc_6' style='width:100%;' class='cl_ins'  ><option value=''>--</option><%aGb = CommonUtil.getMessage("SVR.WORK.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></div>",id_s:'c_etc_6',id_e:'c_etc_6'}); --%>
	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_6' name='c_etc_6' style='width:100%;' class='cl_ins'  ><option value=''>--</option><%aGb =work_gb_id_array.split(",");aGb2 = work_gb_nm_array.split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb2[i]+"</option>");}%></select></div>",id_s:'c_etc_6',id_e:'c_etc_6'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_etc_7' name='c_etc_7' style='width:100%;' class='cl_ins ime_disabled'  ></div>",id_s:'c_etc_7_us',id_e:'c_etc_7_us'});
	<%}else if("JOB_WORK".equals(s_c_gb)){%>
<%-- 	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_4' name='c_etc_4' style='width:100%;' class='cl_ins'  ><%aGb = CommonUtil.getMessage("JOB.KIND.EZRA").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.KIND."+aGb[i]+"")+"</option>");}%></select></div>",id_s:'c_etc_4_jk',id_e:'c_etc_4_jk'}); --%>
	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_4' name='c_etc_4' style='width:100%;' class='cl_ins'  ><%aGb = config_id_array.split(",");aGb2 = menu_m_nm_array.split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb2[i]+"</option>");}%></select></div>",id_s:'c_etc_4_jk',id_e:'c_etc_4_jk'});
<%-- 	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_5' name='c_etc_5' style='width:100%;' class='cl_ins'  ><%aGb = CommonUtil.getMessage("SVR.SYS.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("SVR.SYS.GB."+aGb[i]+"")+"</option>");}%></select></div>",id_s:'c_etc_5_sg',id_e:'c_etc_5_sg'}); --%>
	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_5' name='c_etc_5' style='width:100%;' class='cl_ins'  ><%aGb = system_gb_id_array.split(",");aGb2 = system_gb_nm_array.split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb2[i]+"</option>");}%></select></div>",id_s:'c_etc_5_sg',id_e:'c_etc_5_sg'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_etc_6' name='c_etc_6' style='width:100%;' class='cl_ins'  ></div>",id_s:'c_etc_6',id_e:'c_etc_6'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_7' name='c_etc_7' class='cl_ins' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='i_c_etc_8' name='c_etc_8' class='cl_ins' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>",id_s:'c_etc_78',id_e:'c_etc_78'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_etc_1' name='c_etc_1' style='width:100%;' class='cl_ins ime_disabled'  ></div>",id_s:'c_etc_1',id_e:'c_etc_1'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_etc_2' name='c_etc_2' style='width:100%;' class='cl_ins'  ></div>",id_s:'c_etc_2',id_e:'c_etc_2'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='group_cd_s' name='group_cd' style='width:100%;' class='cl_ins'><option value=''>선택</option><%for(int i=0;i<groupList.size();i++){CommonBean bean = groupList.get(i);out.print("<option value='"+CommonUtil.isNull(bean.getGroup_cd())+"'>"+CommonUtil.isNull(bean.getGroup_nm())+"</option>");}%></select></div>",id_s:'group_cd',id_e:'group_cd'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='dept_cd_s' name='dept_cd' style='width:100%;' class='cl_ins'><option value=''>선택</option><%for(int i=0;i<deptList.size();i++){CommonBean bean = deptList.get(i);out.print("<option value='"+CommonUtil.isNull(bean.getDept_cd())+"'>"+CommonUtil.isNull(bean.getDept_nm())+"</option>");}%></select></div>",id_s:'dept_cd',id_e:'dept_cd'});
	<%}else if("CTM_JOB_WORK".equals(s_c_gb)){%>
	headerObj.push({name:"<div class='gridInput_area' ><input type='hidden' name='c_etc_4' value='CTM'  class='cl_ins' /><select id='i_c_etc_5' name='c_etc_5' style='width:100%;' class='cl_ins'  ><option value=''>--</option><%aGb = CommonUtil.getMessage("CTM.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("CTM."+aGb[i]+".NM")+"</option>");}%></select></div>",id_s:'c_etc_5_sg_ctm',id_e:'c_etc_5_sg_ctm'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_etc_6' name='c_etc_6' style='width:100%;' class='cl_ins'  ></div>",id_s:'c_etc_6',id_e:'c_etc_6'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_etc_9' name='c_etc_9' style='width:100%;' class='cl_ins ime_disabled'  ></div>",id_s:'c_etc_9',id_e:'c_etc_9'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_etc_1' name='c_etc_1' style='width:100%;' class='cl_ins ime_disabled'  ></div>",id_s:'c_etc_1',id_e:'c_etc_1'});
	<%}else if("CTM_SCHED_TABLE".equals(s_c_gb)){%>
	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_5' name='c_etc_5' style='width:100%;' class='cl_ins'  ><%aGb = CommonUtil.getMessage("CTM.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("CTM."+aGb[i]+".NM")+"</option>");}%></select></div>",id_s:'c_etc_5_sg_ctm',id_e:'c_etc_5_sg_ctm'});
	<%}else if("CTM_APPL_FT".equals(s_c_gb)){%>
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_etc_1' name='c_etc_1' style='width:100%;' class='cl_ins ime_disabled'  ></div>",id_s:'c_etc_1',id_e:'c_etc_1'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_etc_2' name='c_etc_2' style='width:100%;' class='cl_ins ime_disabled'  ></div>",id_s:'c_etc_2',id_e:'c_etc_2'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_etc_3' name='c_etc_3' style='width:100%;' class='cl_ins ime_disabled'  ></div>",id_s:'c_etc_3',id_e:'c_etc_3'});
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_c_etc_4' name='c_etc_4' style='width:100%;' class='cl_ins ime_disabled'  ></div>",id_s:'c_etc_4',id_e:'c_etc_4'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_5' name='c_etc_5' style='width:100%;' class='cl_ins'  ><%aGb = CommonUtil.getMessage("CTM.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("CTM."+aGb[i]+".NM")+"</option>");}%></select></div>",id_s:'c_etc_5_sg_ctm',id_e:'c_etc_5_sg_ctm'});
	<%}else if(s_c_gb.startsWith("JOB_MAIN")){%>
	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_4' name='c_etc_4' style='width:100%;' class='cl_ins'  ><%aGb = CommonUtil.getMessage("JOB.KIND.EZRA").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.KIND."+aGb[i]+"")+"</option>");}%></select></div>",id_s:'c_etc_4_jk',id_e:'c_etc_4_jk'});
<%-- 	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_5' name='c_etc_5' style='width:100%;' class='cl_ins'  ><%aGb = CommonUtil.getMessage("SVR.SYS.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("SVR.SYS.GB."+aGb[i]+"")+"</option>");}%></select></div>",id_s:'c_etc_5_sg',id_e:'c_etc_5_sg'}); --%>
	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_5' name='c_etc_5' style='width:100%;' class='cl_ins'  ><%aGb = system_gb_id_array.split(",");aGb2 = system_gb_nm_array.split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb2[i]+"</option>");}%></select></div>",id_s:'c_etc_5_sg',id_e:'c_etc_5_sg'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_6' name='c_etc_6' style='width:100%;' class='cl_ins'  ><%aGb = CommonUtil.getMessage("JOB.MAIN.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>",id_s:'c_etc_6',id_e:'c_etc_6'});
	<%}else if(s_c_gb.startsWith("CTM_JOB_MAIN")){%>
	headerObj.push({name:"<div class='gridInput_area' ><input type='hidden' name='c_etc_4' value='CTM'  class='cl_ins' /><select id='i_c_etc_5' name='c_etc_5' style='width:100%;' class='cl_ins'  ><%aGb = CommonUtil.getMessage("CTM.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("CTM."+aGb[i]+".NM")+"</option>");}%></select></div>",id_s:'c_etc_5_sg_ctm',id_e:'c_etc_5_sg_ctm'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_6' name='c_etc_6' style='width:100%;' class='cl_ins'  ><%aGb = CommonUtil.getMessage("JOB.MAIN.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>",id_s:'c_etc_6',id_e:'c_etc_6'});
	<%}else if("CAL_CD".equals(s_c_gb)){%>
	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_1' name='c_etc_1' style='width:100%;' class='cl_ins'  ><%aGb = "N,Y".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>",id_s:'c_etc_1',id_e:'c_etc_1'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_2' name='c_etc_2' style='width:100%;' class='cl_ins'  ><%aGb = "N,Y".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>",id_s:'c_etc_2',id_e:'c_etc_2'});
	<%}else if("ERR_CD".equals(s_c_gb)){%>
	headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_4' name='c_etc_4' style='width:100%;' class='cl_ins'  ><%aGb = CommonUtil.getMessage("JOB.ALARM.ERR.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.ALARM.ERR.GB."+aGb[i]+"")+"</option>");}%></select></div>",id_s:'c_etc_4_err',id_e:'c_etc_4_err'});
	<%}%>
	headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_sort' name='sort' maxlength='3' value='1' style='width:100%;' class='cl_ins ime_disabled_num'  ></div>",id_s:'sort',id_e:'sort'});
	
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = value;
		var c_cd = getCellValue(gridObj,row,'c_cd');
		if(columnDef.id=='c_etc_91'){
			if(ret=='') ret = '[ 설정 ]';
			ret = "<a href='#' onclick=\"popEtcText('"+c_cd+"','91');\" >"+ret+"</a>";
		}
		return ret;
	}
	
	function gridCellCustomFormatter_jobCnt(row,cell,value,columnDef,dataContext){
		var ret = '';
		var cmd_node = getCellValue(gridObj,row,'cmd_node');
		var c_cd = getCellValue(gridObj,row,'c_cd');
		
		if(columnDef.id=='job_cnt'){
			ret = "<a href='#' onclick=\"top.popDefJobV('"+c_cd+"');\" />"+value+"</a>";
		}
		return ret;
	}
	
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		<%if(!"S_CD".equals(s_c_gb) && !"AGENT_S_CD".equals(s_c_gb)){%>
		   		<%if(!"JOB_WORK".equals(s_c_gb)){%> //BNK : 관리자 > 업무그룹관리 > 사용유무 숨김요청
		   		,{formatter:gridCellNoneFormatter,field:'use_yn',id:'use_yn',name:'사용',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		<%}%>
	   		<%}%>
	   		,{formatter:gridCellNoneFormatter,field:'c_cd',id:'c_cd',name:'<%=sCode %>',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_nm',id:'c_nm',name:'<%=sCodeValue %>',width:250,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		
	   		<%if("S_CD".equals(s_c_gb) || "AGENT_S_CD".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_1',id:'c_etc_1',name:'설정',width:200,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		<%}else if("CMD_NODE".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_1',id:'c_etc_1',name:'IP',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_2',id:'c_etc_2',name:'Port',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_3',id:'c_etc_3',name:'Owner',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4_os',id:'c_etc_4_os',name:'OS',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg',id:'c_etc_5_sg',name:'시스템구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_6',id:'c_etc_6',name:'업무구분',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_7_us',id:'c_etc_7_us',name:'Job Owners',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_91',id:'c_etc_91',name:'Agent 서버명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_92',id:'c_etc_92',name:'Agent IP',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_93',id:'c_etc_93',name:'Agent MAC',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_9',id:'c_etc_9',name:'Round Robin',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
// 	   		,{formatter:gridCellNoneFormatter,field:'c_etc_8',id:'c_etc_8',name:'비교서버',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'udt_svr',id:'udt_svr',name:'비교서버',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'udt_dir',id:'udt_dir',name:'파일전송 경로',width:250,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellCustomFormatter_jobCnt,field:'job_cnt',id:'job_cnt',name:'작업 수',width:80,headerCssClass:'cellCenter',cssClass:'cellLeft'}
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm',id:'c_user_nm',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.0") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_1',id:'c_user_nm_1',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.1") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_2',id:'c_user_nm_2',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.2") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_3',id:'c_user_nm_3',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.3") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
	   		<%}else if("CTM_CMD_NODE".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4_os',id:'c_etc_4_os',name:'OS',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg_ctm',id:'c_etc_5_sg_ctm',name:'시스템구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_6',id:'c_etc_6',name:'업무구분',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_7_us',id:'c_etc_7_us',name:'Job Owners',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellCustomFormatter,field:'c_etc_91',id:'c_etc_91',name:'Job Paths',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm',id:'c_user_nm',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.0") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_1',id:'c_user_nm_1',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.1") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_2',id:'c_user_nm_2',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.2") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_3',id:'c_user_nm_3',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.3") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		<%}else if("JOB_WORK".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4_jk',id:'c_etc_4_jk',name:'구분',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg',id:'c_etc_5_sg',name:'시스템구분',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_6',id:'c_etc_6',name:'카테고리',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_78',id:'c_etc_78',name:'목표시간',width:100,minWidth:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_1',id:'c_etc_1',name:'메뉴 비표시(그룹:01,02)',width:160,minWidth:160,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_2',id:'c_etc_2',name:'업무로그',width:230,minWidth:230,headerCssClass:'cellCenter',cssClass:'cellLeft'}
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm',id:'c_user_nm',name:'<%=CommonUtil.getMessage("WORK.USER.TITLE.0") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_1',id:'c_user_nm_1',name:'<%=CommonUtil.getMessage("WORK.USER.TITLE.1") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_2',id:'c_user_nm_2',name:'<%=CommonUtil.getMessage("WORK.USER.TITLE.2") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_3',id:'c_user_nm_3',name:'<%=CommonUtil.getMessage("WORK.USER.TITLE.3") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
	   		,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'그룹',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'dept_cd',id:'dept_cd',name:'부서',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'regular',id:'regular',name:'정기작업수',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'irregular',id:'irregular',name:'비정기작업수',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'ins_date',id:'ins_date',name:'등록일시',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}else if("CTM_JOB_WORK".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg_ctm',id:'c_etc_5_sg_ctm',name:'시스템구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_6',id:'c_etc_6',name:'카테고리',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_9',id:'c_etc_9',name:'Groups',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_1',id:'c_etc_1',name:'메뉴 비표시(그룹:01,02)',width:160,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm',id:'c_user_nm',name:'<%=CommonUtil.getMessage("WORK.USER.TITLE.0") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_1',id:'c_user_nm_1',name:'<%=CommonUtil.getMessage("WORK.USER.TITLE.1") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_2',id:'c_user_nm_2',name:'<%=CommonUtil.getMessage("WORK.USER.TITLE.2") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_3',id:'c_user_nm_3',name:'<%=CommonUtil.getMessage("WORK.USER.TITLE.3") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}else if("CTM_SCHED_TABLE".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg_ctm',id:'c_etc_5_sg_ctm',name:'시스템구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}else if("CTM_APPL_FT".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_1',id:'c_etc_1',name:'L_Host',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_2',id:'c_etc_2',name:'L_Owner',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_3',id:'c_etc_3',name:'R_Host',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4',id:'c_etc_4',name:'R_Owner',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg_ctm',id:'c_etc_5_sg_ctm',name:'시스템구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}else if(s_c_gb.startsWith("JOB_MAIN")){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4_jk',id:'c_etc_4_jk',name:'구분',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg',id:'c_etc_5_sg',name:'시스템구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_6',id:'c_etc_6',name:'분류',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}else if(s_c_gb.startsWith("CTM_JOB_MAIN")){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg_ctm',id:'c_etc_5_sg_ctm',name:'시스템구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_6',id:'c_etc_6',name:'분류',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}else if("CAL_CD".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_1',id:'c_etc_1',name:'확장',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_2',id:'c_etc_2',name:'CTM동기화',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}else if("ERR_CD".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4_err',id:'c_etc_4_err',name:'구분',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}%>
	   		,{formatter:gridCellNoneFormatter,field:'sort',id:'sort',name:'정렬',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   	
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%if("CMD_NODE".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4',id:'c_etc_4',name:'c_etc_4',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5',id:'c_etc_5',name:'c_etc_5',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_7',id:'c_etc_7',name:'c_etc_7',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}else if("CTM_CMD_NODE".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4',id:'c_etc_4',name:'c_etc_4',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5',id:'c_etc_5',name:'c_etc_5',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_7',id:'c_etc_7',name:'c_etc_7',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}else if("JOB_WORK".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4',id:'c_etc_4',name:'c_etc_4',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5',id:'c_etc_5',name:'c_etc_5',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}else if("CTM_JOB_WORK".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5',id:'c_etc_5',name:'c_etc_5',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}else if("CTM_SCHED_TABLE".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5',id:'c_etc_5',name:'c_etc_5',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}else if("CTM_APPL_FT".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5',id:'c_etc_5',name:'c_etc_5',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}else if(s_c_gb.startsWith("JOB_MAIN")){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4',id:'c_etc_4',name:'c_etc_4',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5',id:'c_etc_5',name:'c_etc_5',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}else if(s_c_gb.startsWith("CTM_JOB_MAIN")){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5',id:'c_etc_5',name:'c_etc_5',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}else if("ERR_CD".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4',id:'c_etc_4',name:'c_etc_4',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}%>
	   	]
		,rows:[]
		,grid_idx:0  
		,udt_row_org:{}   
		,udtIdx:-1
		<%if(!"S_CD".equals(s_c_gb) && !"AGENT_S_CD".equals(s_c_gb)){ %>
		,headerRowHeight:27
		,colspan:headerObj
		<%}%>
		,vscroll : false
	};
	
	var gridObj_server = {
			id : "g_server"
			,colModel:[
		   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'c_cd',id:'c_cd',name:'<%=sCode %>',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
		   		,{formatter:gridCellNoneFormatter,field:'c_nm',id:'c_nm',name:'<%=sCodeValue %>',width:250,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
		   		,{formatter:gridCellNoneFormatter,field:'c_etc_1',id:'c_etc_1',name:'IP',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		   		,{formatter:gridCellNoneFormatter,field:'c_etc_2',id:'c_etc_2',name:'Port',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		   		,{formatter:gridCellNoneFormatter,field:'c_etc_3',id:'c_etc_3',name:'Owner',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		   		,{formatter:gridCellNoneFormatter,field:'c_etc_4_os',id:'c_etc_4_os',name:'OS',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg',id:'c_etc_5_sg',name:'시스템구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		   		,{formatter:gridCellNoneFormatter,field:'c_etc_6',id:'c_etc_6',name:'업무구분',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		   		,{formatter:gridCellNoneFormatter,field:'c_etc_7',id:'c_etc_7',name:'Job Owners',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   		,{formatter:gridCellNoneFormatter,field:'c_etc_91',id:'c_etc_91',name:'Agent 서버명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   		,{formatter:gridCellNoneFormatter,field:'c_etc_92',id:'c_etc_92',name:'Agent IP',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'c_etc_93',id:'c_etc_93',name:'Agent MAC',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'c_etc_9',id:'c_etc_9',name:'Round Robin',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   		,{formatter:gridCellNoneFormatter,field:'sort',id:'sort',name:'sort',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		   		,{formatter:gridCellNoneFormatter,field:'c_etc_4',id:'c_etc_4',name:'c_etc_4',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'c_etc_5',id:'c_etc_5',name:'c_etc_5',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 		   		,{formatter:gridCellNoneFormatter,field:'c_etc_7',id:'c_etc_7',name:'c_etc_7',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
			,grid_idx:0  
			,udt_row_org:{}   
			,udtIdx:-1
			,headerRowHeight:27
			,vscroll : false
		};
	
	$(document).ready(function(){ 
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO'); 
		
		var icons = null;
		
		<%if( "JOB_WORK".equals(s_c_gb) || "CTM_JOB_WORK".equals(s_c_gb) ){ 
			aGb = CommonUtil.getMessage("USER.GB").split(",");
			String sUserDesc = "<div style='position:relative;width:340px;height:200px;overflow-y:auto;'>";
			sUserDesc += "<div style='font-weight:bold;font-size:14px;padding:0 0 5px 0;'>[사용자 그룹]</div>";
			for(int i=0;i<aGb.length;i++){
				if( "99".equals(aGb[i]) ) continue;
				sUserDesc+= "<div><div style='float:left;width:150px;' >"+aGb[i]+"</div><div style='float:right;width:160px;'>"+CommonUtil.getMessage("USER.GB."+aGb[i])+"</div><div style='clear:both;'/></div>";
			}
			aGb = CommonUtil.getMessage("BIND_VAR_W.GB").split(",");
			sUserDesc += "<div style='font-weight:bold;font-size:14px;padding:0 0 5px 0;margin-top:10px;'>[업무로그 변수]</div>";
			for(int i=0;i<aGb.length;i++){
				sUserDesc+= "<div ><div style='float:left;width:150px;' >"+aGb[i]+"</div><div style='float:right;width:160px;'>"+CommonUtil.getMessage("BIND_VAR.GB."+aGb[i])+"</div><div style='clear:both;'/></div>";
			}
			sUserDesc+= "</div>";
		%>
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='btn_desc' title=\"<%=sUserDesc %>\" style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		$('#btn_desc').button({icons:{primary:'ui-icon-help'},text:false});
		<%}%>
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		
		<%if( "CMD_NODE".equals(s_c_gb)||"JOB_WORK".equals(s_c_gb)||s_c_gb.startsWith("JOB_MAIN")||"CTM_CMD_NODE".equals(s_c_gb)||"CTM_JOB_WORK".equals(s_c_gb)||"CTM_SCHED_TABLE".equals(s_c_gb)
				||"CTM_APPL_FT".equals(s_c_gb) ||s_c_gb.startsWith("CTM_JOB_MAIN") ){%>
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_c_etc_5' name='s_c_etc_5' ><option value=''>전체</option>";
		<%
		if("CTM_CMD_NODE".equals(s_c_gb)||"CTM_JOB_WORK".equals(s_c_gb)||"CTM_SCHED_TABLE".equals(s_c_gb)
				||"CTM_APPL_FT".equals(s_c_gb)||s_c_gb.startsWith("CTM_JOB_MAIN") ){
			String[] aGrp4 = CommonUtil.getMessage("CTM.GB").split(",");
			for(int i=0;i<aGrp4.length;i++){
		%>
			icons += "<option value='<%=aGrp4[i] %>' ><%=CommonUtil.getMessage("CTM."+aGrp4[i]+".NM") %></option>";	
		<%
			}	
		}else{
// 			String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
			String[] aGrp_nm = system_gb_nm_array.split(",");
			for(int i=0;i<aGrp.length;i++){
		%>
			icons += "<option value='<%=aGrp[i] %>' ><%=aGrp_nm[i] %></option>";	
		<%
			}
		}
		%>
		
		icons += "</select>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		setSelectedValue(document.getElementById('s_svr_grp'),'<%=CommonUtil.isNull(paramMap.get("s_c_etc_5")) %>');
		<%}%>
		
		<%if( "JOB_WORK".equals(s_c_gb) || "ERR_CD".equals(s_c_gb) ){%>
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_c_etc_4' name='s_c_etc_4' ><option value=''>전체</option>";
		<%
		String sTmp = "JOB.KIND.EZRA";
		if("ERR_CD".equals(s_c_gb)) sTmp = "JOB.ALARM.ERR.GB";
		String[] aGrp3 = CommonUtil.getMessage(sTmp).split(",");
		sTmp = "JOB.KIND.";
		if("ERR_CD".equals(s_c_gb)) sTmp = "JOB.ALARM.ERR.GB.";
		for(int i=0;i<aGrp3.length;i++){
		%>
		icons += "<option value='<%=aGrp3[i] %>' ><%=CommonUtil.getMessage(sTmp+aGrp3[i]) %></option>";	
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		setSelectedValue(document.getElementById('s_c_etc_4'),'<%=CommonUtil.isNull(paramMap.get("s_c_etc_4")) %>');
		<%}%>
		
		icons = "<div style='float:right;padding-right:3px;'>";
		//icons += "<%=sCode %> : <input type='text' id='s_c_cd' name='s_c_cd' style='width:150px;' value='<%=s_c_cd %>' class='ime_disabled' />"
		icons += "<%=sCode %> : <input type='text' id='sl_c_cd' name='sl_c_cd' style='width:150px;' value='<%=sl_c_cd %>' class='ime_disabled' />"
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getCustomCodeList();
		});
		
		$("#sl_c_cd").unbind('keypress').keypress(function(e){ 
			if(e.keyCode==13 ){  
				getCustomCodeList();
			}
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			
			if($('#dl_udtUser').data('dialog') !=null
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_udtUser *, #btn_user *, .ui-autocomplete *')){
				try{dlClose('dl_udtUser');}catch(e){}
			}
			
		}).contextmenu(function(e){
			if($('#dl_udtUser').data('dialog') !=null
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_udtUser *, #btn_user *, .ui-autocomplete *')){
				try{dlClose('dl_udtUser');}catch(e){}
			}
		});
		
		$('.cl_ins').focusin(function(e){
			clearGridSelected(gridObj);
			initBtn();
		});
		
		$('#'+gridObj.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			if(gridObj.udtIdx>0) return false;
			
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj);
			});
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					var c_cd = getCellValue(gridObj,aSelRow[0],'c_cd');
					var c_nm = getCellValue(gridObj,aSelRow[0],'c_nm');
					var sort = getCellValue(gridObj,aSelRow[0],'sort');
					
					<%if("CMD_NODE".equals(s_c_gb)){%>
					var c_etc_1 = getCellValue(gridObj,aSelRow[0],'c_etc_1');
					var c_etc_2 = getCellValue(gridObj,aSelRow[0],'c_etc_2');
					var c_etc_3 = getCellValue(gridObj,aSelRow[0],'c_etc_3');
					var c_etc_4 = getCellValue(gridObj,aSelRow[0],'c_etc_4');
					var c_etc_5 = getCellValue(gridObj,aSelRow[0],'c_etc_5');
					var c_etc_6 = getCellValue(gridObj,aSelRow[0],'c_etc_6');
					var c_etc_7 = getCellValue(gridObj,aSelRow[0],'c_etc_7');
					var c_etc_8 = getCellValue(gridObj,aSelRow[0],'c_etc_8');
					var c_etc_9 = getCellValue(gridObj,aSelRow[0],'c_etc_9');
					var c_etc_91 = getCellValue(gridObj,aSelRow[0],'c_etc_91');
					var c_etc_92 = getCellValue(gridObj,aSelRow[0],'c_etc_92');
					<%}else if("CTM_CMD_NODE".equals(s_c_gb)){%>
					var c_etc_4 = getCellValue(gridObj,aSelRow[0],'c_etc_4');
					var c_etc_5 = getCellValue(gridObj,aSelRow[0],'c_etc_5');
					var c_etc_6 = getCellValue(gridObj,aSelRow[0],'c_etc_6');
					var c_etc_7 = getCellValue(gridObj,aSelRow[0],'c_etc_7');
					<%}else if("JOB_WORK".equals(s_c_gb)){%>
					var c_etc_4 = getCellValue(gridObj,aSelRow[0],'c_etc_4');
					var c_etc_5 = getCellValue(gridObj,aSelRow[0],'c_etc_5');
					var c_etc_6 = getCellValue(gridObj,aSelRow[0],'c_etc_6');
					var c_etc_7 = getCellValue(gridObj,aSelRow[0],'c_etc_7');
					var c_etc_8 = getCellValue(gridObj,aSelRow[0],'c_etc_8');
					var c_etc_1 = getCellValue(gridObj,aSelRow[0],'c_etc_1');
					var c_etc_2 = getCellValue(gridObj,aSelRow[0],'c_etc_2');
					<%}else if("CTM_JOB_WORK".equals(s_c_gb)){%>
					var c_etc_5 = getCellValue(gridObj,aSelRow[0],'c_etc_5');
					var c_etc_6 = getCellValue(gridObj,aSelRow[0],'c_etc_6');
					var c_etc_9 = getCellValue(gridObj,aSelRow[0],'c_etc_9');
					var c_etc_1 = getCellValue(gridObj,aSelRow[0],'c_etc_1');
					<%}else if("CTM_SCHED_TABLE".equals(s_c_gb)){%>
					var c_etc_5 = getCellValue(gridObj,aSelRow[0],'c_etc_5');
					<%}else if("CTM_APPL_FT".equals(s_c_gb)){%>
					var c_etc_1 = getCellValue(gridObj,aSelRow[0],'c_etc_1');
					var c_etc_2 = getCellValue(gridObj,aSelRow[0],'c_etc_2');
					var c_etc_3 = getCellValue(gridObj,aSelRow[0],'c_etc_3');
					var c_etc_4 = getCellValue(gridObj,aSelRow[0],'c_etc_4');
					var c_etc_5 = getCellValue(gridObj,aSelRow[0],'c_etc_5');
					<%}else if(s_c_gb.startsWith("JOB_MAIN")){%>
					var c_etc_4 = getCellValue(gridObj,aSelRow[0],'c_etc_4');
					var c_etc_5 = getCellValue(gridObj,aSelRow[0],'c_etc_5');
					var c_etc_6 = getCellValue(gridObj,aSelRow[0],'c_etc_6');
					<%}else if(s_c_gb.startsWith("CTM_JOB_MAIN")){%>
					var c_etc_5 = getCellValue(gridObj,aSelRow[0],'c_etc_5');
					var c_etc_6 = getCellValue(gridObj,aSelRow[0],'c_etc_6');
					<%}else if("CAL_CD".equals(s_c_gb)){%>
					var c_etc_1 = getCellValue(gridObj,aSelRow[0],'c_etc_1');
					var c_etc_2 = getCellValue(gridObj,aSelRow[0],'c_etc_2');
					<%}else if("ERR_CD".equals(s_c_gb)){%>
					var c_etc_4 = getCellValue(gridObj,aSelRow[0],'c_etc_4');
					<%}%>
					
					$('#i_c_cd').focus();
					$('#i_c_cd').val(c_cd);
					$('#i_c_nm').val(c_nm);
					$('#i_sort').val(sort);
					
					<%if("CMD_NODE".equals(s_c_gb)){%>
					$('#i_c_etc_1').val(c_etc_1);
					$('#i_c_etc_2').val(c_etc_2);
					$('#i_c_etc_3').val(c_etc_3);
					setSelectedValue(document.getElementById('i_c_etc_4'),c_etc_4);
					setSelectedValue(document.getElementById('i_c_etc_5'),c_etc_5);
					setSelectedValue(document.getElementById('i_c_etc_6'),c_etc_6);
					$('#i_c_etc_7').val(c_etc_7);
					setSelectedValue(document.getElementById('i_c_etc_8'),c_etc_8);
					$('#i_c_etc_9').val(c_etc_9);
					$('#i_c_etc_91').val(c_etc_91); 
					$('#i_c_etc_92').val(c_etc_92);
					$("[name='agent_nm_chk']").val(c_etc_91); 
					$("[name='agent_ip_chk']").val(c_etc_92);
					<%}else if("CTM_CMD_NODE".equals(s_c_gb)){%>
					setSelectedValue(document.getElementById('i_c_etc_4'),c_etc_4);
					setSelectedValue(document.getElementById('i_c_etc_5'),c_etc_5);
					setSelectedValue(document.getElementById('i_c_etc_6'),c_etc_6);
					$('#i_c_etc_7').val(c_etc_7);
					<%}else if("JOB_WORK".equals(s_c_gb)){%>
					setSelectedValue(document.getElementById('i_c_etc_4'),c_etc_4);
					setSelectedValue(document.getElementById('i_c_etc_5'),c_etc_5);
					$('#i_c_etc_6').val(c_etc_6);
					setSelectedValue(document.getElementById('i_c_etc_7'),c_etc_7);
					setSelectedValue(document.getElementById('i_c_etc_8'),c_etc_8);
					$('#i_c_etc_1').val(c_etc_1);
					$('#i_c_etc_2').val(c_etc_2);
					<%}else if("CTM_JOB_WORK".equals(s_c_gb)){%>
					setSelectedValue(document.getElementById('i_c_etc_5'),c_etc_5);
					$('#i_c_etc_6').val(c_etc_6);
					$('#i_c_etc_9').val(c_etc_9);
					<%}else if("CTM_SCHED_TABLE".equals(s_c_gb)){%>
					setSelectedValue(document.getElementById('i_c_etc_5'),c_etc_5);
					<%}else if("CTM_APPL_FT".equals(s_c_gb)){%>
					$('#i_c_etc_1').val(c_etc_1);
					$('#i_c_etc_2').val(c_etc_2);
					$('#i_c_etc_3').val(c_etc_3);
					$('#i_c_etc_4').val(c_etc_4);
					setSelectedValue(document.getElementById('i_c_etc_5'),c_etc_5);
					<%}else if(s_c_gb.startsWith("JOB_MAIN")){%>
					setSelectedValue(document.getElementById('i_c_etc_4'),c_etc_4);
					setSelectedValue(document.getElementById('i_c_etc_5'),c_etc_5);
					setSelectedValue(document.getElementById('i_c_etc_6'),c_etc_6);
					<%}else if(s_c_gb.startsWith("CTM_JOB_MAIN")){%>
					setSelectedValue(document.getElementById('i_c_etc_5'),c_etc_5);
					setSelectedValue(document.getElementById('i_c_etc_6'),c_etc_6);
					<%}else if("CAL_CD".equals(s_c_gb)){%>
					setSelectedValue(document.getElementById('i_c_etc_1'),c_etc_1);
					setSelectedValue(document.getElementById('i_c_etc_2'),c_etc_2);
					<%}else if("ERR_CD".equals(s_c_gb)){%>
					setSelectedValue(document.getElementById('i_c_etc_4'),c_etc_4);
					<%}%>
					
					
					initIme();
					$('#i_c_cd').focus();
					
				});
			}else{
				$('#contextMenu_01_02').addClass('ui-state-disabled').unbind('click');
			}
			if(aSelRow.length>0){
				$('#contextMenu_01_03').removeClass('ui-state-disabled').unbind('click').click(function(){
				
				e.preventDefault();
			
				var grid = $('#'+gridObj.id).data('grid');
				var cell = grid.getCellFromEvent(e);
				if(gridObj.udtIdx==cell.row) return false;
				
				clearGridSelected(gridObj);
				setGridSelectedRow(gridObj,cell.row);
				
				gridObj.udtIdx = cell.row;
				gridObj.udt_row_org = $.extend(true,{},gridObj.rows[gridObj.udtIdx]);
				
				var grid_idx = getCellValue(gridObj,gridObj.udtIdx,'grid_idx');
				var c_cd = getCellValue(gridObj,gridObj.udtIdx,'c_cd');
				setCellValue(gridObj,gridObj.udtIdx,'c_cd',"<div class='gridInput_area' ><input type='hidden' id='c_cd"+grid_idx+"' name='c_cd'/><input type='text' id='c_cd_u"+grid_idx+"' name='c_cd_u' style='width:100%;' /></div>");
				setCellValueRowEnd(gridObj,gridObj.udtIdx);
				
				$('#c_cd'+grid_idx).val(c_cd);
				$('#c_cd_u'+grid_idx).val(c_cd);
				
				setSelectedValue(document.getElementById('c_cd'+grid_idx),c_cd);
				
				$('.cl_ins').prop('disabled',true);
				initIme();
				
				$( "#btn_use_y" ).hide();
				$( "#btn_use_n" ).hide();
				$( "#btn_user" ).hide();
				$( "#btn_del" ).hide();
				$( "#btn_ins" ).hide();
				$( "#btn_cancel" ).show();
				$( "#btn_udt_cd" ).show();
				
				$( "#btn_import_pop" ).hide();
				
				gridObj.sortOff='Y';
					
				initIme();
				});
			}else{
				$('#contextMenu_01_03').addClass('ui-state-disabled').unbind('click');
			}
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		getCustomCodeList();
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
		});
		
		$( "#btn_del" ).button().unbind('click').click(function(){
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				
				var aHtml = [];
				for(var i=0;i<aSelRow.length;i++){
					var sTmp = ""; 
						
					aHtml.push("<input type='hidden' name='c_cd' value='"+getCellValue(gridObj,aSelRow[i],'c_cd')+"'  />");
				}
				$('#hid_inputs').html(aHtml.join(''));
				
				if(confirm('<%=CommonUtil.getMessage("DEBUG.07") %>')) goPrc('del');
				
			}else{
				alert('<%=CommonUtil.getMessage("ERROR.25") %>');
				return false;
			}
			
			
		});
		

		$( "#btn_use_y" ).button().unbind('click').click(function(){
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				
				var aHtml = [];
				for(var i=0;i<aSelRow.length;i++){
					var sTmp = ""; 
						
					aHtml.push("<input type='hidden' name='c_cd' value='"+getCellValue(gridObj,aSelRow[i],'c_cd')+"'  />");
				}
				$('#hid_inputs').html(aHtml.join(''));
				
				goPrc('use_y');
			}else{
				alert('<%=CommonUtil.getMessage("ERROR.25") %>');
				return false;
			}
			
			
		});

		$( "#btn_use_n" ).button().unbind('click').click(function(){
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				
				var aHtml = [];
				for(var i=0;i<aSelRow.length;i++){
					var sTmp = ""; 
						
					aHtml.push("<input type='hidden' name='c_cd' value='"+getCellValue(gridObj,aSelRow[i],'c_cd')+"'  />");
				}
				$('#hid_inputs').html(aHtml.join(''));
				
				goPrc('use_n');
			}else{
				alert('<%=CommonUtil.getMessage("ERROR.25") %>');
				return false;
			}
			
			
		});
		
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
		
		<%if(!"CMD_NODE".equals(s_c_gb)){%>
			$('#'+gridObj.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			if(gridObj.udtIdx==cell.row) return false;
			
			clearGridSelected(gridObj);
			setGridSelectedRow(gridObj,cell.row);
			
			gridObj.udtIdx = cell.row;
			gridObj.udt_row_org = $.extend(true,{},gridObj.rows[gridObj.udtIdx]);
			
			var grid_idx = getCellValue(gridObj,gridObj.udtIdx,'grid_idx');
			var c_cd = getCellValue(gridObj,gridObj.udtIdx,'c_cd');
			var c_nm = getCellValue(gridObj,gridObj.udtIdx,'c_nm');
			var sort = getCellValue(gridObj,gridObj.udtIdx,'sort');
			var group_cd = getCellValue(gridObj,gridObj.udtIdx,'group_cd');
			var dept_cd = getCellValue(gridObj,gridObj.udtIdx,'dept_cd');
			
			<%if("S_CD".equals(s_c_gb) || "AGENT_S_CD".equals(s_c_gb)){%>
			var c_etc_1 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_1');
			var workTime_h = getCellValue(gridObj,gridObj.udtIdx,'c_etc_1');
			workTime_h = workTime_h.substring(0,2); 
			var workTime_m = getCellValue(gridObj,gridObj.udtIdx,'c_etc_2');
			<%}else if("CMD_NODE".equals(s_c_gb)){%>
			var c_etc_1 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_1');
			var c_etc_2 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_2');
			var c_etc_3 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_3');
			var c_etc_4 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_4');
			var c_etc_5 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_5');
			var c_etc_6 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_6');
			var c_etc_7 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_7');
			var c_etc_8 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_8');
			var c_etc_9 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_9');
			var c_etc_91 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_91');
			var c_etc_92 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_92');
			<%}else if("CTM_CMD_NODE".equals(s_c_gb)){%>
			var c_etc_4 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_4');
			var c_etc_5 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_5');
			var c_etc_6 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_6');
			var c_etc_7 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_7');
			<%}else if("JOB_WORK".equals(s_c_gb)){%>
			var c_etc_4 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_4');
			var c_etc_5 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_5');
			var c_etc_6 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_6');
			var c_etc_7 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_7');
			var c_etc_8 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_8');
			var c_etc_1 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_1');
			var c_etc_2 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_2');
			<%}else if("CTM_JOB_WORK".equals(s_c_gb)){%>
			var c_etc_5 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_5');
			var c_etc_6 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_6');
			var c_etc_9 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_9');
			var c_etc_1 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_1');
			<%}else if("CTM_SCHED_TABLE".equals(s_c_gb)){%>
			var c_etc_5 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_5');
			<%}else if("CTM_APPL_FT".equals(s_c_gb)){%>
			var c_etc_1 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_1');
			var c_etc_2 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_2');
			var c_etc_3 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_3');
			var c_etc_4 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_4');
			var c_etc_5 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_5');
			<%}else if(s_c_gb.startsWith("JOB_MAIN")){%>
			var c_etc_4 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_4');
			var c_etc_5 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_5');
			var c_etc_6 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_6');
			<%}else if(s_c_gb.startsWith("CTM_JOB_MAIN")){%>
			var c_etc_5 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_5');
			var c_etc_6 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_6');
			<%}else if("CAL_CD".equals(s_c_gb)){%>
			var c_etc_1 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_1');
			var c_etc_2 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_2');
			<%}else if("ERR_CD".equals(s_c_gb)){%>
			var c_etc_4 = getCellValue(gridObj,gridObj.udtIdx,'c_etc_4');
			<%}%>
			
			
			setCellValue(gridObj,gridObj.udtIdx,'c_nm',"<div class='gridInput_area' ><input type='hidden' id='c_cd"+grid_idx+"' name='c_cd'/><input type='text' id='c_nm"+grid_idx+"' name='c_nm' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'sort',"<div class='gridInput_area' ><input type='text' id='sort"+grid_idx+"' name='sort' class='ime_disabled_num' maxlength='3' style='width:100%;' /></div>");
			//그룹
			setCellValue(gridObj,gridObj.udtIdx,'group_cd',"<select id='group_cd' name='group_cd'  ><option value=''>선택</option><%for(int i=0;i<groupList.size();i++){CommonBean bean = groupList.get(i);out.print("<option value='"+CommonUtil.isNull(bean.getGroup_cd())+"'>"+CommonUtil.isNull(bean.getGroup_nm())+"</option>");}%></select>");
			//부서
			setCellValue(gridObj,gridObj.udtIdx,'dept_cd',"<select id='dept_cd' name='dept_cd'  ><option value=''>선택</option><%for(int i=0;i<deptList.size();i++){CommonBean bean = deptList.get(i);out.print("<option value='"+CommonUtil.isNull(bean.getDept_cd())+"'>"+CommonUtil.isNull(bean.getDept_nm())+"</option>");}%></select>");
			
			<%if("S_CD".equals(s_c_gb) || "AGENT_S_CD".equals(s_c_gb)){%>
			if(c_cd=='NEW_DAY_H' || c_cd=='AG_DAY_H') setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><select id='c_etc_1"+grid_idx+"' name='c_etc_1' style='width:100%;' /><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			else if(c_cd=='MAX_WAIT') setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><select id='c_etc_1"+grid_idx+"' name='c_etc_1' style='width:100%;' /><%aGb = "1,2,3,4,5,6,7,8,9,10".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			else if(c_cd=='MAX_HIS') setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><select id='c_etc_1"+grid_idx+"' name='c_etc_1' style='width:100%;' /><%aGb = "90,180,365,730,1095,1460,1825".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			else if(c_cd=='MAX_HIS_SYSOUT') setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><select id='c_etc_1"+grid_idx+"' name='c_etc_1' style='width:100%;' /><%aGb = "30,60,90,180,365,730,1095,1460,1825".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			else if(c_cd=='ID_EP_DATE') setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><select id='c_etc_1"+grid_idx+"' name='c_etc_1' style='width:100%;' /><%aGb = "30,60,90,180,365".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			else if(c_cd=='PW_EP_DATE') setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><select id='c_etc_1"+grid_idx+"' name='c_etc_1' style='width:100%;' /><%aGb = "30,60,90,180,365".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			else if(c_cd=='FB_WORD') setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><input type='text' id='c_etc_1"+grid_idx+"' name='c_etc_1' style='width:100%;' /></div>");
			else if(c_cd=='MAX_FILE_LINE') setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><input type='text' id='c_etc_1"+grid_idx+"' name='c_etc_1' style='width:100%;' /></div>");
			else if(c_cd=='S_WORK_TIME') setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><select id='c_etc_1"+grid_idx+"' name='c_etc_1' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='c_etc_2"+grid_idx+"' name='c_etc_2' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			else if(c_cd=='E_WORK_TIME') setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><select id='c_etc_1"+grid_idx+"' name='c_etc_1' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='c_etc_2"+grid_idx+"' name='c_etc_2' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			else if(c_cd=='CAL_CD') setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><input type='text' id='c_etc_1"+grid_idx+"' name='c_etc_1' style='width:100%;' /></div>");
			else if(c_cd=='FT_SEARCH_EXT') setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><input type='text' id='c_etc_1"+grid_idx+"' name='c_etc_1' style='width:100%;' /></div>");
			else if(c_cd=='FT_SCRIPT_U') setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><input type='text' id='c_etc_1"+grid_idx+"' name='c_etc_1' style='width:100%;' /></div>");
			else if(c_cd=='FT_SCRIPT_W') setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><input type='text' id='c_etc_1"+grid_idx+"' name='c_etc_1' style='width:100%;' /></div>");
			else if(c_cd=='FT_CHMOD') setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><input type='text' id='c_etc_1"+grid_idx+"' name='c_etc_1' style='width:100%;' /></div>");
			else if(c_cd=='FT_MAX_SIZE') setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><input type='text' id='c_etc_1"+grid_idx+"' name='c_etc_1' style='width:100%;' /></div>");
			else setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><input type='text' id='c_etc_1"+grid_idx+"' name='c_etc_1' style='width:100%;' /></div>");   
			<%}else if("CMD_NODE".equals(s_c_gb)){%> 
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><input type='text' id='c_etc_1"+grid_idx+"' name='c_etc_1' class='ime_disabled' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_2',"<div class='gridInput_area' ><input type='text' id='c_etc_2"+grid_idx+"' name='c_etc_2' class='ime_disabled_num' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_3',"<div class='gridInput_area' ><input type='text' id='c_etc_3"+grid_idx+"' name='c_etc_3' class='ime_disabled' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_4_os',"<div class='gridInput_area' ><select id='c_etc_4"+grid_idx+"' name='c_etc_4' style='width:100%;'><option value=''>--</option><%aGb = CommonUtil.getMessage("SVR.OS.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("SVR.OS.GB."+aGb[i]+".NM")+"</option>");}%></select></div>");
<%-- 			setCellValue(gridObj,gridObj.udtIdx,'c_etc_5_sg',"<div class='gridInput_area' ><select id='c_etc_5"+grid_idx+"' name='c_etc_5' style='width:100%;'><option value=''>--</option><%aGb = CommonUtil.getMessage("SVR.SYS.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("SVR.SYS.GB."+aGb[i]+"")+"</option>");}%></select></div>"); --%>
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_5_sg',"<div class='gridInput_area' ><select id='c_etc_5"+grid_idx+"' name='c_etc_5' style='width:100%;'><option value=''>--</option><%aGb = system_gb_id_array.split(",");aGb2 = system_gb_nm_array.split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb2[i]+"</option>");}%></select></div>");
<%-- 			setCellValue(gridObj,gridObj.udtIdx,'c_etc_6',"<div class='gridInput_area' ><select id='c_etc_6"+grid_idx+"' name='c_etc_6' style='width:100%;'><option value=''>--</option><%aGb = CommonUtil.getMessage("SVR.WORK.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>"); --%>
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_6',"<div class='gridInput_area' ><select id='c_etc_6"+grid_idx+"' name='c_etc_6' style='width:100%;'><option value=''>--</option><%aGb = work_gb_id_array.split(",");aGb2 = work_gb_nm_array.split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb2[i]+"</option>");}%></select></div>");
			
			//편집 불가로 인해 input hidden으로 변경
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_7_us',c_etc_7 + "<input type='hidden' id='c_etc_7"+grid_idx+"' name='c_etc_7' />");
// 			setCellValue(gridObj,gridObj.udtIdx,'c_etc_7_us',"<div class='gridInput_area' ><input type='text' id='c_etc_7"+grid_idx+"' name='c_etc_7' class='ime_disabled' style='width:100%;' readonly /></div>");

			setCellValue(gridObj,gridObj.udtIdx,'c_etc_8',"<div class='gridInput_area' ><select id='c_etc_8"+grid_idx+"' name='c_etc_8' style='width:100%;'><option value=''>--</option><%for(int i=0;i<cmdNodeList.size();i++){out.print("<option value='"+cmdNodeList.get(i).getC_cd()+"' >"+cmdNodeList.get(i).getC_cd()+"</option>");}%></select></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_9',"<div class='gridInput_area' ><input type='text' id='c_etc_9"+grid_idx+"' name='c_etc_9' class='ime_disabled' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_91',"<div class='gridInput_area' ><input type='text' id='c_etc_91"+grid_idx+"' name='c_etc_91' class='ime_disabled' style='width:100%;' /><input type='hidden' id='c_etc_93' name='c_etc_93"+grid_idx+"' class='ime_disabled' /><input type='hidden' id='agent_nm_chk"+grid_idx+"' name='agent_nm_chk' class='ime_disabled' style='width:102%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_92',"<div class='gridInput_area' ><input type='text' id='c_etc_92"+grid_idx+"' name='c_etc_92' class='ime_disabled' style='width:100%;' /><input type='hidden' id='agent_ip_chk"+grid_idx+"' name='agent_ip_chk' class='ime_disabled' style='width:101%;' /></div>");  
			<%}else if("CTM_CMD_NODE".equals(s_c_gb)){%>
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_4_os',"<div class='gridInput_area' ><select id='c_etc_4"+grid_idx+"' name='c_etc_4' style='width:100%;'><option value=''>--</option><%aGb = CommonUtil.getMessage("SVR.OS.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("SVR.OS.GB."+aGb[i]+".NM")+"</option>");}%></select></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_5_sg_ctm',"<div class='gridInput_area' ><select id='c_etc_5"+grid_idx+"' name='c_etc_5' style='width:100%;'><option value=''>--</option><%aGb = CommonUtil.getMessage("CTM.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("CTM."+aGb[i]+".NM")+"</option>");}%></select></div>");
<%-- 			setCellValue(gridObj,gridObj.udtIdx,'c_etc_6',"<div class='gridInput_area' ><select id='c_etc_6"+grid_idx+"' name='c_etc_6' style='width:100%;'><option value=''>--</option><%aGb = CommonUtil.getMessage("SVR.WORK.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>"); --%>
			headerObj.push({name:"<div class='gridInput_area' ><select id='i_c_etc_6' name='c_etc_6' style='width:100%;' class='cl_ins'  ><option value=''>--</option><%aGb =work_gb_id_array.split(",");aGb2 = work_gb_nm_array.split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb2[i]+"</option>");}%></select></div>",id_s:'c_etc_6',id_e:'c_etc_6'});
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_7_us',"<div class='gridInput_area' ><input type='text' id='c_etc_7"+grid_idx+"' name='c_etc_7' class='ime_disabled' style='width:100%;' /></div>");
			<%}else if("JOB_WORK".equals(s_c_gb)){%>
<%-- 			setCellValue(gridObj,gridObj.udtIdx,'c_etc_4_jk',"<div class='gridInput_area' ><select id='c_etc_4"+grid_idx+"' name='c_etc_4' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.KIND.EZRA").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.KIND."+aGb[i]+"")+"</option>");}%></select></div>"); --%>
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_4_jk',"<div class='gridInput_area' ><select id='c_etc_4"+grid_idx+"' name='c_etc_4' style='width:100%;'><%aGb = config_id_array.split(",");aGb2 = menu_m_nm_array.split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb2[i]+"</option>");}%></select></div>");
<%-- 			setCellValue(gridObj,gridObj.udtIdx,'c_etc_5_sg',"<div class='gridInput_area' ><select id='c_etc_5"+grid_idx+"' name='c_etc_5' style='width:100%;'><%aGb = CommonUtil.getMessage("SVR.SYS.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("SVR.SYS.GB."+aGb[i]+"")+"</option>");}%></select></div>"); --%>
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_5_sg',"<div class='gridInput_area' ><select id='c_etc_5"+grid_idx+"' name='c_etc_5' style='width:100%;'><%aGb = system_gb_id_array.split(",");aGb2 = system_gb_nm_array.split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb2[i]+"</option>");}%></select></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_6',"<div class='gridInput_area' ><input type='text' id='c_etc_6"+grid_idx+"' name='c_etc_6' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_78',"<div class='gridInput_area' ><select id='c_etc_7"+grid_idx+"' name='c_etc_7' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select> : <select id='c_etc_8"+grid_idx+"' name='c_etc_8' ><option value=''>--</option><%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><input type='text' id='c_etc_1"+grid_idx+"' name='c_etc_1' class='ime_disabled' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_2',"<div class='gridInput_area' ><input type='text' id='c_etc_2"+grid_idx+"' name='c_etc_2' style='width:100%;' /></div>");
			<%}else if("CTM_JOB_WORK".equals(s_c_gb)){%>
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_5_sg_ctm',"<div class='gridInput_area' ><input type='hidden' name='c_etc_4' value='CTM' /><select id='c_etc_5"+grid_idx+"' name='c_etc_5' style='width:100%;'><option value=''>--</option><%aGb = CommonUtil.getMessage("CTM.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("CTM."+aGb[i]+".NM")+"</option>");}%></select></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_6',"<div class='gridInput_area' ><input type='text' id='c_etc_6"+grid_idx+"' name='c_etc_6' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_9',"<div class='gridInput_area' ><input type='text' id='c_etc_9"+grid_idx+"' name='c_etc_9' class='ime_disabled' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><input type='text' id='c_etc_1"+grid_idx+"' name='c_etc_1' class='ime_disabled' style='width:100%;' /></div>");
			<%}else if("CTM_SCHED_TABLE".equals(s_c_gb)){%>
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_5_sg_ctm',"<div class='gridInput_area' ><select id='c_etc_5"+grid_idx+"' name='c_etc_5' style='width:100%;'><%aGb = CommonUtil.getMessage("CTM.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("CTM."+aGb[i]+".NM")+"</option>");}%></select></div>");
			<%}else if("CTM_APPL_FT".equals(s_c_gb)){%>
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><input type='text' id='c_etc_1"+grid_idx+"' name='c_etc_1' class='ime_disabled' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_2',"<div class='gridInput_area' ><input type='text' id='c_etc_2"+grid_idx+"' name='c_etc_2' class='ime_disabled' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_3',"<div class='gridInput_area' ><input type='text' id='c_etc_3"+grid_idx+"' name='c_etc_3' class='ime_disabled' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_4',"<div class='gridInput_area' ><input type='text' id='c_etc_4"+grid_idx+"' name='c_etc_4' class='ime_disabled' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_5_sg_ctm',"<div class='gridInput_area' ><select id='c_etc_5"+grid_idx+"' name='c_etc_5' style='width:100%;'><option value=''>--</option><%aGb = CommonUtil.getMessage("CTM.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("CTM."+aGb[i]+".NM")+"</option>");}%></select></div>");
			<%}else if(s_c_gb.startsWith("JOB_MAIN")){%>
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_4_jk',"<div class='gridInput_area' ><select id='c_etc_4"+grid_idx+"' name='c_etc_4' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.KIND.EZRA").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.KIND."+aGb[i]+"")+"</option>");}%></select></div>");
<%-- 			setCellValue(gridObj,gridObj.udtIdx,'c_etc_5_sg',"<div class='gridInput_area' ><select id='c_etc_5"+grid_idx+"' name='c_etc_5' style='width:100%;'><%aGb = CommonUtil.getMessage("SVR.SYS.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("SVR.SYS.GB."+aGb[i]+"")+"</option>");}%></select></div>"); --%>
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_5_sg',"<div class='gridInput_area' ><select id='c_etc_5"+grid_idx+"' name='c_etc_5' style='width:100%;'><%aGb = system_gb_id_array.split(",");aGb2 = system_gb_nm_array.split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb2[i]+"</option>");}%></select></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_6',"<div class='gridInput_area' ><select id='c_etc_6"+grid_idx+"' name='c_etc_6' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.MAIN.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			<%}else if(s_c_gb.startsWith("CTM_JOB_MAIN")){%>
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_5_sg_ctm',"<div class='gridInput_area' ><input type='hidden' name='c_etc_4' value='CTM' /><select id='c_etc_5"+grid_idx+"' name='c_etc_5' style='width:100%;'><%aGb = CommonUtil.getMessage("CTM.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("CTM."+aGb[i]+".NM")+"</option>");}%></select></div>");
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_6',"<div class='gridInput_area' ><select id='c_etc_6"+grid_idx+"' name='c_etc_6' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.MAIN.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
			<%}else if("CAL_CD".equals(s_c_gb)){%>
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_1',"<div class='gridInput_area' ><select id='c_etc_1"+grid_idx+"' name='c_etc_1' style='width:100%;'><%aGb = "N,Y".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>");
<%-- 			setCellValue(gridObj,gridObj.udtIdx,'c_etc_2',"<div class='gridInput_area' ><select id='c_etc_2"+grid_idx+"' name='c_etc_2' style='width:100%;'><%aGb = "N,Y".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select></div>"); --%>
			<%}else if("ERR_CD".equals(s_c_gb)){%>
			setCellValue(gridObj,gridObj.udtIdx,'c_etc_4_err',"<div class='gridInput_area' ><select id='c_etc_4"+grid_idx+"' name='c_etc_4' style='width:100%;'><%aGb = CommonUtil.getMessage("JOB.ALARM.ERR.GB").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+CommonUtil.getMessage("JOB.ALARM.ERR.GB."+aGb[i]+"")+"</option>");}%></select></div>");
			<%}%>
			
			setCellValueRowEnd(gridObj,gridObj.udtIdx);
			
			$('#c_cd'+grid_idx).val(c_cd);
			$('#c_nm'+grid_idx).val(c_nm);
			$('#sort'+grid_idx).val(sort);
			
			console.log(grid_idx);
			<%if("S_CD".equals(s_c_gb)){%>
			if(c_cd=='FB_CMD') $('#c_etc_1'+grid_idx).val(c_etc_1);
			else if(c_cd=='FT_FB_WORD') $('#c_etc_1'+grid_idx).val(c_etc_1); 
			else if(c_cd=='CAL_CD'){
				$('#c_etc_1'+grid_idx).val(c_etc_1);
// 				$('#c_etc_2'+grid_idx).val(c_etc_2);
			}   
			else if(c_cd=='S_WORK_TIME'){
				setSelectedValue(document.getElementById('c_etc_1'+grid_idx),workTime_h); 
				setSelectedValue(document.getElementById('c_etc_2'+grid_idx),workTime_m); 	
			}
			else if(c_cd=='E_WORK_TIME'){
				setSelectedValue(document.getElementById('c_etc_1'+grid_idx),workTime_h); 
				setSelectedValue(document.getElementById('c_etc_2'+grid_idx),workTime_m); 		 		
			}else if(c_cd=='MAX_FILE_LINE') $('#c_etc_1'+grid_idx).val(c_etc_1);
			else if(c_cd=='FT_SEARCH_EXT') $('#c_etc_1'+grid_idx).val(c_etc_1);
			else if(c_cd=='FT_SCRIPT_U') $('#c_etc_1'+grid_idx).val(c_etc_1);
			else if(c_cd=='FT_SCRIPT_W') $('#c_etc_1'+grid_idx).val(c_etc_1);
			else if(c_cd=='FT_CHMOD') $('#c_etc_1'+grid_idx).val(c_etc_1);
			else if(c_cd=='FT_MAX_SIZE') $('#c_etc_1'+grid_idx).val(c_etc_1);
			else if(c_cd=='FB_WORD') $('#c_etc_1'+grid_idx).val(c_etc_1);   
			else {setSelectedValue(document.getElementById('c_etc_1'+grid_idx),c_etc_1); $('#c_etc_1'+grid_idx).val(c_etc_1); }
			<%}else if("CMD_NODE".equals(s_c_gb)){%>
			$('#c_etc_1'+grid_idx).val(c_etc_1);
			$('#c_etc_2'+grid_idx).val(c_etc_2);
			$('#c_etc_3'+grid_idx).val(c_etc_3);
			setSelectedValue(document.getElementById('c_etc_4'+grid_idx),c_etc_4);
			setSelectedValue(document.getElementById('c_etc_5'+grid_idx),c_etc_5);
			//텍스트 값으로 선택값 찾기
			setSelectedText(document.getElementById('c_etc_6'+grid_idx),c_etc_6);
// 			setSelectedValue(document.getElementById('c_etc_6'+grid_idx),c_etc_6);

			$('#c_etc_7'+grid_idx).val(c_etc_7);
			setSelectedValue(document.getElementById('c_etc_8'+grid_idx),c_etc_8);
			$('#c_etc_9'+grid_idx).val(c_etc_9);
			$('#c_etc_91'+grid_idx).val(c_etc_91);
			$('#agent_nm_chk'+grid_idx).val(c_etc_91);
			$('#agent_ip'+grid_idx).val(agent_ip);
			$('#agent_ip_chk'+grid_idx).val(agent_ip);  
			<%}else if("CTM_CMD_NODE".equals(s_c_gb)){%>
			setSelectedValue(document.getElementById('c_etc_4'+grid_idx),c_etc_4);
			setSelectedValue(document.getElementById('c_etc_5'+grid_idx),c_etc_5);
			setSelectedValue(document.getElementById('c_etc_6'+grid_idx),c_etc_6);
			$('#c_etc_7'+grid_idx).val(c_etc_7);
			<%}else if("JOB_WORK".equals(s_c_gb)){%>
			setSelectedValue(document.getElementById('c_etc_4'+grid_idx),c_etc_4);
			setSelectedValue(document.getElementById('c_etc_5'+grid_idx),c_etc_5);
			$('#c_etc_6'+grid_idx).val(c_etc_6);
			setSelectedValue(document.getElementById('c_etc_7'+grid_idx),c_etc_7);
			setSelectedValue(document.getElementById('c_etc_8'+grid_idx),c_etc_8);
			$('#c_etc_1'+grid_idx).val(c_etc_1);
			$('#c_etc_2'+grid_idx).val(c_etc_2);
				if(group_cd != '') {
					$("select[name='group_cd'] option").each(function() {
						if($(this).parent().attr("id") != 'group_cd_s'){
							if ($(this).text() == group_cd) {
						    	$(this).parent().val($(this).val());
						  	}	
						}
					});
				}
				
				if(dept_cd != '') {
					$("select[name='dept_cd'] option").each(function() {
						if($(this).parent().attr("id") != 'dept_cd_s'){
							if ($(this).text() == dept_cd) {
						    	$(this).parent().val($(this).val());
						  	}	
						}
					});
				}
			<%}else if("CTM_JOB_WORK".equals(s_c_gb)){%>
			setSelectedValue(document.getElementById('c_etc_5'+grid_idx),c_etc_5);
			$('#c_etc_6'+grid_idx).val(c_etc_6);
			$('#c_etc_9'+grid_idx).val(c_etc_9);
			$('#c_etc_1'+grid_idx).val(c_etc_1);
			<%}else if("CTM_SCHED_TABLE".equals(s_c_gb)){%>
			setSelectedValue(document.getElementById('c_etc_5'+grid_idx),c_etc_5);
			<%}else if("CTM_APPL_FT".equals(s_c_gb)){%>
			$('#c_etc_1'+grid_idx).val(c_etc_1);
			$('#c_etc_2'+grid_idx).val(c_etc_2);
			$('#c_etc_3'+grid_idx).val(c_etc_3);
			$('#c_etc_4'+grid_idx).val(c_etc_4);
			setSelectedValue(document.getElementById('c_etc_5'+grid_idx),c_etc_5);
			<%}else if(s_c_gb.startsWith("JOB_MAIN")){%>
			setSelectedValue(document.getElementById('c_etc_4'+grid_idx),c_etc_4);
			setSelectedValue(document.getElementById('c_etc_5'+grid_idx),c_etc_5);
			setSelectedValue(document.getElementById('c_etc_6'+grid_idx),c_etc_6);
			<%}else if(s_c_gb.startsWith("CTM_JOB_MAIN")){%>
			setSelectedValue(document.getElementById('c_etc_5'+grid_idx),c_etc_5);
			setSelectedValue(document.getElementById('c_etc_6'+grid_idx),c_etc_6);
			<%}else if("CAL_CD".equals(s_c_gb)){%>
			if(c_cd=='ETC') document.getElementById('c_etc_1'+grid_idx).length = 1;
			setSelectedValue(document.getElementById('c_etc_1'+grid_idx),c_etc_1);
			setSelectedValue(document.getElementById('c_etc_2'+grid_idx),c_etc_2);
			<%}else if("ERR_CD".equals(s_c_gb)){%>
			setSelectedValue(document.getElementById('c_etc_4'+grid_idx),c_etc_4);
			<%}else if("AGENT_S_CD".equals(s_c_gb)){%>
			$('#c_etc_1'+grid_idx).val(c_etc_1);
			<%}%>
			
			$('.cl_ins').prop('disabled',true);
			initIme();
			
			$( "#btn_use_y" ).hide();
			$( "#btn_use_n" ).hide();
			$( "#btn_user" ).hide();
			$( "#btn_del" ).hide();
			$( "#btn_ins" ).hide();
			$( "#btn_cancel" ).show();
			$( "#btn_udt" ).show();
			
			$( "#btn_import_pop" ).hide();
			
			gridObj.sortOff='Y';

			//안씀
// 			//서버관리 - Agent서버명 autoComplete
// 			$("#i_c_etc_91").unbind('keypress').keypress(function(e){ 
// 				if(e.keyCode==13 && trim($(this).val())!=''){  
// 					getAgentName($(this).val());
// 				}
// 			}).unbind('keyup').keyup(function(e){  
// 				if($("[name='agent_nm_chk']").val()!='' && $(this).data('sel_v') != $(this).val()){
// 					$("[name='agent_nm_chk']").val('');
// 					$(this).removeClass('input_complete');  
// 				}
// 			});
			
// 			//서버관리 - Agent IP autoComplete
// 			$("#i_c_etc_92").unbind('keypress').keypress(function(e){ 
// 				if(e.keyCode==13 && trim($(this).val())!=''){  
// 					getAgentIP($(this).val());
// 				}
// 			}).unbind('keyup').keyup(function(e){ 
// 				if($("[name='agent_ip_chk']").val()!='' && $(this).data('sel_v') != $(this).val()){
// 					$("[name='agent_ip_chk']").val('');  
// 					$(this).removeClass('input_complete');   
// 				}
// 			});    
		});
	<%}%>
	
	$( "#btn_modify" ).button().unbind('click').click(function(){
		$("#list_agent").removeClass('input_complete');
		$("#list_agent").val('');
		$("#select_agent").val('');
		
		var aSelRow = new Array;
		aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
		if(aSelRow.length>0){
			var rowsObj = new Array();

			var ins_chk	= "";
			for(var i=0;i<aSelRow.length;i++){
				var idx = aSelRow[i];
				var c_cd 		= getCellValue(gridObj, idx, 'c_cd');
				var c_nm 		= getCellValue(gridObj, idx, 'c_nm');
				var c_etc_1 	= getCellValue(gridObj, idx, 'c_etc_1');
				var c_etc_2 	= getCellValue(gridObj, idx, 'c_etc_2');
				var c_etc_3		= getCellValue(gridObj, idx, 'c_etc_3');
				var c_etc_4		= getCellValue(gridObj, idx, 'c_etc_4_os');
				var c_etc_5		= getCellValue(gridObj, idx, 'c_etc_5_sg');
				var c_etc_6		= getCellValue(gridObj, idx, 'c_etc_6');
				if(c_etc_3 == 'SSH'){
					var c_etc_7		= getCellValue(gridObj, idx, 'c_etc_7_us');
				}else{
					var c_etc_7		= getCellValue(gridObj, idx, 'c_etc_7');
				}
				var c_etc_91	= getCellValue(gridObj, idx, 'c_etc_91');
				var c_etc_92	= getCellValue(gridObj, idx, 'c_etc_92');
				var c_etc_93	= getCellValue(gridObj, idx, 'c_etc_93');
				var c_etc_9		= getCellValue(gridObj, idx, 'c_etc_9');
				var sort		= getCellValue(gridObj, idx, 'sort');
				
				var selChk		= "";
				var selChk_2	= "";
				var selChk_3	= "";
				var sTmp		= "";
				var sTmp_2		= "";
				var sTmp_3		= "";

				ins_chk += "," + c_nm;
				
				<%
				aGb2 = CommonUtil.getMessage("SVR.OS.GB").split(",");
				String svrOsNm = "";
				for(int i=0;i<aGb2.length;i++){
					if(i!=0) svrOsNm += ",";
					svrOsNm += CommonUtil.getMessage("SVR.OS.GB."+aGb2[i]+".NM");
				}
				%>
				let aGb2 	= '<%=CommonUtil.getMessage("SVR.OS.GB")%>';
				let svrOsNm = '<%=svrOsNm%>';
				aGb2 = aGb2.split(",");
				svrOsNm = svrOsNm.split(",");
				for(let j=0; j < aGb2.length; j++){
					let selChk = "";
					if( c_etc_4.substring(0,2).toUpperCase() == aGb2[j].substring(0, 2).toUpperCase() ) {
						selChk = 'selected';
					} else if(c_etc_4.substring(0,2).toUpperCase() == 'SU' && aGb2[j].substring(0, 2).toUpperCase() == 'SO') {
						selChk = 'selected';
					}
					sTmp += "<option value='" + aGb2[j] + "' " + selChk + " >" + svrOsNm[j] + "</option>";
				}
				
				let sGN2  = '<%=system_gb_nm_array%>';
				let aGrp2 = '<%=system_gb_id_array%>';
				sGN2 = sGN2.split(",");
				aGrp2 = aGrp2.split(",");
				for(let j=0; j < sGN2.length; j++){ 
					let selChk_2 = "";
					if( c_etc_5 == sGN2[j] ) {
						selChk_2 = 'selected';
					}
					sTmp_2 += "<option value='" + aGrp2[j] + "' " + selChk_2 + " >" + sGN2[j] + "</option>";
				}
				
				let wGN2  = '<%=work_gb_nm_array%>';
				let wGB2 = '<%=work_gb_id_array%>';
				wGN2 = wGN2.split(",");
				wGB2 = wGB2.split(",");
				for(let j=0; j < wGN2.length; j++){ 
					let selChk_3 = "";
					if( c_etc_6 == wGN2[j] ) {
						selChk_3 = 'selected';
					}
					sTmp_3 += "<option value='" + wGB2[j] + "' " + selChk_3 + " >" + wGN2[j] + "</option>";
				}
				
				var c_etc_7_input = '';
				
				if(c_etc_3 == 'SSH'){
					c_etc_7_input = "<div class='gridInput_area' ><input type='text' id='c_etc_7"+i+"' name='c_etc_7' value='"+c_etc_7+"' class='ime_disabled' style='width:100%;' /></div>";
				}else{
					c_etc_7_input = c_etc_7;
				}

				rowsObj.push({
					row_num			: i+1
// 					,use_yn			: "N"
					,c_cd			: "<div class='gridInput_area' >" + c_cd + "<input type='hidden' id='c_cd"+i+"' name='c_cd' value='"+c_cd+"' style='width:100%;' /></div>"
					,c_nm			: "<div class='gridInput_area' ><input type='text' id='c_nm"+i+"' name='c_nm' value='"+c_nm+"' style='width:100%;' /></div>"
					,c_etc_1		: "<div class='gridInput_area' ><input type='text' id='c_etc_1"+i+"' name='c_etc_1' value='"+c_etc_1+"' class='ime_disabled' style='width:100%;' /></div>"
					,c_etc_2		: "<div class='gridInput_area' ><input type='text' id='c_etc_2"+i+"' name='c_etc_2' value='"+c_etc_2+"' class='ime_disabled_num' style='width:100%;' /></div>"
					,c_etc_3		: "<div class='gridInput_area' ><input type='text' id='c_etc_3"+i+"' name='c_etc_3' value='"+c_etc_3+"' class='ime_disabled' style='width:100%;' /></div>"
					,c_etc_4_os		: "<div class='gridInput_area' ><select id='c_etc_4"+i+"' name='c_etc_4' style='width:100%;'><option value=''>--</option>"+sTmp+"</select></div>"
					,c_etc_5_sg		: "<div class='gridInput_area' ><select id='c_etc_5"+i+"' name='c_etc_5' style='width:100%;'><option value=''>--</option>"+sTmp_2+"</select></div>"
					,c_etc_6		: "<div class='gridInput_area' ><select id='c_etc_6"+i+"' name='c_etc_6' style='width:100%;'><option value=''>--</option>"+sTmp_3+"</select></div>"
					,c_etc_7		: "<div class='gridInput_area' >" + c_etc_7_input + "<input type='hidden' id='c_etc_7"+i+"' name='c_etc_7' value='"+c_etc_7_input+"' /></div>"
					,c_etc_9		: "<div class='gridInput_area' ><input type='text' id='c_etc_9"+i+"' name='c_etc_9' value='"+c_etc_9+"' class='ime_disabled' style='width:100%;' /></div>"
					,sort 			: "<div class='gridInput_area' ><input type='text' id='sort"+i+"' name='sort' value='"+sort+"' style='width:100%;' /></div>"
					,c_etc_91		: "<div class='gridInput_area' ><input type='hidden' id='agent_nm_chk_"+i+"' name='agent_nm_chk' value='"+c_etc_91+"' class='cl_ins ime_disabled' style='width:100%;' /><input type='text' id='c_etc_91"+i+"' name='c_etc_91' value='"+c_etc_91+"' class='ime_disabled "+(c_etc_91==''?'':'input_complete')+"' style='width:102%;' /></div>"
// 					,c_etc_92		: "<div class='gridInput_area' ><input type='hidden' id='agent_ip_chk_"+i+"' name='agent_ip_chk' value='"+c_etc_92+"' class='cl_ins ime_disabled' style='width:100%;' /><input type='text' id='c_etc_92"+i+"' name='c_etc_92' value='"+c_etc_92+"' class='ime_disabled "+(c_etc_92==''?'':'input_complete')+"' style='width:101%;' /></div>"
					,c_etc_92		: "<div class='gridInput_area' ><input type='hidden' id='c_etc_92"+i+"' name='c_etc_92' class='ime_disabled' value='"+c_etc_92+"' /><span id='c_etc_92_span"+i+"' >"+c_etc_92+"</span></div>"
					,c_etc_93		: "<div class='gridInput_area' ><input type='hidden' id='c_etc_93"+i+"' name='c_etc_93' class='ime_disabled' value='"+c_etc_93+"' /><span id='c_etc_93_span"+i+"' >"+c_etc_93+"</span></div>"
					,grid_idx		: i
				});
				
			}
			
			viewGrid_1(gridObj_server,'ly_'+gridObj_server.id);
			gridObj_server.rows = rowsObj;
			setGridRows(gridObj_server);
			
			initIme();

			//서버관리 - Agent서버명 autoComplete
			$("[name='c_etc_91']:not(#i_c_etc_91)").unbind('keypress').keypress(function(e){
				if(e.keyCode==13 && trim($(this).val())!=''){
					let idx = $(this).attr("id").replace("c_etc_91", "");
					getAgentName_svr($(this).val(), idx);
				}
			}).unbind('keyup').keyup(function(e){
				let idx = $(this).attr("id").replace("c_etc_91", "");
				if($("#agent_nm_chk_" + idx).val() != '' && $(this).data('sel_v') != $(this).val()){
					$("#agent_nm_chk_" + idx).val('');
					$(this).removeClass('input_complete');  
				}
			});
			
			//서버관리 - Agent IP autoComplete
// 			$("[name='c_etc_92']").unbind('keypress').keypress(function(e){ 
// 				if(e.keyCode==13 && trim($(this).val())!=''){  
// 					let idx = $(this).attr("id").replace("c_etc_92", "");
// 					if($("#c_etc_91"+idx).val() == '') {
// 						alert('Agent서버명을 입력하세요.');
// 					}
// 					getAgentIP_svr($("#c_etc_91"+idx).val(),$(this).val(), idx);
// 				}
// 			}).unbind('keyup').keyup(function(e){
// 				let idx = $(this).attr("id").replace("c_etc_92", "");
// 				if($("#agent_ip_chk_" + idx).val()!='' && $(this).data('sel_v') != $(this).val()){
// 					$("#agent_ip_chk_" + idx).val('');
// 					$(this).removeClass('input_complete');   
// 				}
// 			});
				
			dlPop01('dl_server','서버관리 편집', 1500, 500, false);
			
			
			//일괄적용 - Agent서버명 autoComplete
			$('select[name=select_agent]').live('change', function() {
				if( $(this).val() == 'c_etc_91' ) {
					$("#list_agent").unbind('keypress').keypress(function(e){
						if(e.keyCode==13 && trim($(this).val())!=''){  
							getAgentName_svr($(this).val(), "list");
						}
					}).unbind('keyup').keyup(function(e){
						let idx = $(this).attr("id").replace("c_etc_91", "");
						if($("#agent_nm_chk_" + idx).val() != '' && $(this).data('sel_v') != $(this).val()){
							$("#agent_nm_chk_" + idx).val('');
							$(this).removeClass('input_complete');
						}
					});
				} else {
					$("#list_agent").removeClass('input_complete');
					$("#list_agent").off('keypress');
				}
			});
			
			$( "#btn_agent" ).button().unbind('click').click(function(){
				changeList();	
			});
			
			$( "#btn_server_ins" ).button().unbind('click').click(function() {
				var bErr = false;
				$("#f_3 [name='c_nm']:enabled").each(function(i){
					if( isNullInput($("#f_3 [name='c_nm']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[업무]","") %>') ){
						bErr = true;
						return false;
					}
					if( isNullInput($("#f_3 [name='c_etc_1']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[IP]","") %>') ){
						bErr = true;
						return false;
					}
					if( isNullInput($("#f_3 [name='c_etc_2']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Port]","") %>') ){
						bErr = true;
						return false;
					}
					if( isNullInput($("#f_3 [name='c_etc_3']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Owner]","") %>') ){
						bErr = true;
						return false;
					}
					if( isNullInput($("#f_3 [name='c_etc_4']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[OS]","") %>') ){
						bErr = true;
						return false;
					}
					if( isNullInput($("#f_3 [name='c_etc_5']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시스템구분]","") %>') ){
						bErr = true;
						return false;
					}
					if( isNullInput($("#f_3 [name='c_etc_6']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[업무구분]","") %>') ){
						bErr = true;
						return false;
					} 
					
					//작업서버 Owner = SSH 일때 아래항목 예외처리. 2023-07-11 이상훈
					if($("#f_3 [name='c_etc_3']").val() != 'SSH'){  
						if( isNullInput($("#f_3 [name='c_etc_91']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Agent 서버명]","") %>') ){
		 					bErr = true;
		 					return false;
		 				}
						if( isNullInput($("#f_3 [name='c_etc_92']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Agent IP]","") %>') ){
		 					bErr = true;
		 					return false;
		 				}
						if( isNullInput($("#f_3 [name='agent_nm_chk']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.06","[Agent 서버명]","") %>') ){
			   				bErr = true;
							return false;
						} 
			   			if( $("#f_3 [name='c_etc_92']:enabled").eq(i).val() != $("#f_3 [name='c_etc_1']:enabled").eq(i).val() ){
			   				alert('IP랑 Agent IP가 다릅니다.');
			   				bErr = true;
							return false;
						}
					}
				});
				
				if(!bErr) goPrc('udt_svr');
				
			});
		}else{
			alert("편집하실 서버 목록을 선택 해주세요.");
		};
	});
		
		$( "#btn_cancel_2" ).button().unbind('click').click(function(){
			$( "#btn_cancel_2" ).hide();
			$( "#btn_udt_2" ).hide();
			getCustomCodeList();
		});
	
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			clearModify();
		});
		
		$( "#btn_ins,#btn_udt,#btn_udt_cd" ).button().unbind('click').click(function(){
			$('#hid_inputs').empty();

			if($(this).attr('id')=='btn_ins'){
				if( isNullInput($('#i_c_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","["+sCode+"]","") %>') ) return false;
				
				<%//if( !"CTM_APPL_FT".equals(s_c_gb) ){%>
				if(!isCCd($('#i_c_cd').val())){
					alert('<%=CommonUtil.getMessage("ERROR.50") %>');
					$('#i_c_cd').focus();
					return false;
				}
				<%//}%>
				
				<%if("CMD_NODE".equals(s_c_gb)){%>
				if($('#i_c_cd').val().toUpperCase()=='DUMMY'){
					alert('[DUMMY] 해당 코드명은 사용할 수 없습니다.');
					return false;
				}
				<%}%>
			}
			if($(this).attr('id')!='btn_udt_cd'){
				if($("#f_1 [name='c_cd']:enabled").length<1){
					alert("<%=CommonUtil.getMessage("ERROR.16") %>");
					return false;
				}
				
				var bErr = false;
				$("#f_1 [name='c_nm']:enabled").each(function(i){
					
					if( isNullInput($("#f_1 [name='c_nm']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","["+sCodeValue+"]","") %>') ){
						bErr = true;
						return false;
					}
			   		
					<%if("CMD_NODE".equals(s_c_gb)){%>
					if( isNullInput($("#f_1 [name='c_etc_1']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[IP]","") %>') ){
						bErr = true;
						return false;
					}
					if( isNullInput($("#f_1 [name='c_etc_2']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Port]","") %>') ){
						bErr = true;
						return false;
					}
			   		if( isNullInput($("#f_1 [name='c_etc_3']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Owner]","") %>') ){
						bErr = true;
						return false;
					}
			   		if( isNullInput($("#f_1 [name='c_etc_4']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[OS]","") %>') ){
						bErr = true;
						return false;
					}
			   		if( isNullInput($("#f_1 [name='c_etc_5']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시스템구분]","") %>') ){
						bErr = true;
						return false;
					}
			   		if( isNullInput($("#f_1 [name='c_etc_6']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[업무구분]","") %>') ){
						bErr = true;
						return false;
					}
		   			if( isNullInput($("#f_1 [name='agent_nm_chk']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.06","[Agent 서버명]","") %>') ){
		   				bErr = true;
						return false;
					} 
	<%-- 	   			if( isNullInput($("#f_1 [name='agent_ip_chk']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.06","[Agent IP]","") %>') ){ --%>
	// 	   				bErr = true;
	// 					return false;
	// 				}  
			   		
			   		if($("#f_1 [name='c_etc_8']:enabled").val()!='' && $("#f_1 [name='c_cd']:enabled").val()==$("#f_1 [name='c_etc_8']:enabled").val()){
			   			alert('[비교서버]의 값이 동일합니다.');
			   			bErr = true;
						return false;
			   		}
			   		
			   		var owner = trim($("#f_1 [name='c_etc_3']:enabled").val());
			   		if(owner.toUpperCase()=="SSH"){
			   			$("#f_1 [name='c_etc_3']:enabled").val('SSH');
			   			
			   			if($("#f_1 [name='c_etc_9']:enabled").val()!=''){
				   			alert('SSH 설정시 [Round Robin]은 설정할 수 없습니다.');
				   			bErr = true;
							return false;
				   		}
			   		}
			   		<%}else if("JOB_WORK".equals(s_c_gb)){%>
			   		if($("#f_1 [name='c_etc_7']:enabled").val()!='' || $("#f_1 [name='c_etc_8']:enabled").val()!=''){
			   			if( isNullInput($("#f_1 [name='c_etc_7']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[목표시간(시)]","") %>') ){
							bErr = true;
							return false;
						}
			   			if( isNullInput($("#f_1 [name='c_etc_8']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[목표시간(분)]","") %>') ){
							bErr = true;
							return false;
						}
			   		}
			   		<%}else if("CTM_CMD_NODE".equals(s_c_gb)){%>
			   		if( isNullInput($("#f_1 [name='c_etc_4']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[OS]","") %>') ){
						bErr = true;
						return false;
					}
			   		if( isNullInput($("#f_1 [name='c_etc_5']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시스템구분]","") %>') ){
						bErr = true;
						return false;
					}
			   		if( isNullInput($("#f_1 [name='c_etc_6']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[업무구분]","") %>') ){
						bErr = true;
						return false;
					}
			   		if( isNullInput($("#f_1 [name='c_etc_7']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Job Owners]","") %>') ){
						bErr = true;
						return false;
					}
			   		<%}else if("CTM_APPL_FT".equals(s_c_gb)){%>
					if( isNullInput($("#f_1 [name='c_etc_1']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[L_Host]","") %>') ){
						bErr = true;
						return false;
					}
					if( isNullInput($("#f_1 [name='c_etc_2']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[L_Owner]","") %>') ){
						bErr = true;
						return false;
					}
					if( isNullInput($("#f_1 [name='c_etc_3']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[R_Host]","") %>') ){
						bErr = true;
						return false;
					}
					if( isNullInput($("#f_1 [name='c_etc_4']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[R_Owner]","") %>') ){
						bErr = true;
						return false;
					}
					if( isNullInput($("#f_1 [name='c_etc_5']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시스템구분]","") %>') ){
						bErr = true;
						return false;
					}
			   		
			   		<%}%>
					
					if( isNullInput($("#f_1 [name='sort']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[정렬]","") %>') ){
						bErr = true;
						return false;
					}
				});
			}
			if($(this).attr('id')=='btn_udt_cd'){
				if(confirm('모든 작업의 업무그룹이 변경됩니다.\n변경하시겠습니까?')){
					$("#f_1 [name='c_cd_u']:enabled").each(function(i){
						if( isNullInput($("#f_1 [name='c_cd_u']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Code]","") %>') ){
							bErr = true;
							return false;
						}
					});
				}
			}
			if(!bErr){
				if($(this).attr('id')=='btn_ins') goPrc('ins');
				else if($(this).attr('id')=='btn_udt_cd') goPrc('udt_cd');
				else goPrc('udt');
			}
			
		});
		
		$( "#btn_user" ).button().unbind('click').click(function(){
			
			var gridObj_s = {
				id : "g_udtUser"
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'udt_user_gb',id:'udt_user_gb',name:'구분',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'udt_user_nm',id:'udt_user_nm',name:'담당자',width:180,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					
					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				]
				,rows:[]
				,vscroll:false
			};
			
			$('#'+gridObj_s.id).width(300);
			viewGrid_1(gridObj_s,'ly_'+gridObj_s.id,{enableColumnReorder:true},'AUTO'); 
			
			var rowsObj = new Array();
			rowsObj.push({
				grid_idx:0
				
				,udt_user_gb:"<div class='gridInput_area' ><select id='c_user_gb' style='width:100%;'><option value='0'>담당자</option><%aGb = "1,2,3".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >부담당자_"+aGb[i]+"</option>");}%></select></div>"
				,udt_user_nm:"<div class='gridInput_area' ><input type='hidden' id='c_user_cd' value='' /><input type='text' id='c_user_nm' style='width:101%;' /></div>"
			});
			gridObj_s.rows = rowsObj;
			setGridRows(gridObj_s);
			//컬럼 자동 조정 기능  
			$('body').resizeAllColumns();
				
			initIme();
			
			dlPop01('dl_udtUser','담당자 설정',300,150,false);
			
			$('#c_user_nm').unbind('keypress').keypress(function(e){
				if(e.keyCode==13 && trim($(this).val())!=''){
					getUserList($(this).val());
				}
			}).unbind('keyup').keyup(function(e){
				if($('#c_user_cd').val()!='' && $(this).data('sel_v') != $(this).val()){
					$('#c_user_cd').val('');
					$(this).removeClass('input_complete');
				}
			});
			$( "#btn_udt_user" ).button().unbind('click').click(function(){
				if( $('#c_user_cd').val()=='' ){
					alert('<%=CommonUtil.getMessage("ERROR.11") %>');
					//$('#c_user_nm').focus();
					//return false;
				}
				
				var aSelRow = new Array;
				aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
				if(aSelRow.length>0){
					var aHtml = [];
					for(var i=0;i<aSelRow.length;i++){
						var sTmp = ""; 
							
						aHtml.push("<input type='hidden' name='c_cd' value='"+getCellValue(gridObj,aSelRow[i],'c_cd')+"'  />");
					}
					$('#hid_inputs').html(aHtml.join(''));
					
					goPrc('udt_user');
				}else{
					alert('<%=CommonUtil.getMessage("ERROR.25") %>');
					return false;
				}
				
			});
				
		});
		
		$( "#btn_import_pop" ).button().unbind('click').click(function(){
			var gridObj_s = {
				id : "g_import"
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'file_excel',id:'file_excel',name:'Excel',width:380,minWidth:380,headerCssClass:'cellCenter',cssClass:'cellLeft'}  
					   	
					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				]
				,rows:[]
			};
				
			viewGrid_1(gridObj_s,'ly_'+gridObj_s.id,{enableColumnReorder:true},'AUTO'); 
			
			var rowsObj = new Array();
			rowsObj.push({ 
				grid_idx:0
				
				,file_excel:"<div class='gridInput_area' ><input type='file' id='file_excel' name='file_excel' style='width:100%;'  /></div>"
			});
			gridObj_s.rows = rowsObj;
			setGridRows(gridObj_s);
			
			initIme();
			
			dlPop01('dl_import','Excel Import',400,150,false);
			
			$( "#btn_excel_sample" ).button().unbind('click').click(function(){
				var f = document.f_import;
				
				f.target = "_blank";
				f.action = "<%=sContextPath %>/works.do?c=a0301_excel_sample"; 
				f.submit();
			});	
			
			$( "#btn_import" ).show().button().unbind('click').click(function(){
				if( !("xls" == getFileKb($('#file_excel').val()) || "xlsx" == getFileKb($('#file_excel').val())) ){
					alert("["+getFileKb($('#file_excel').val())+"] <%=CommonUtil.getMessage("ERROR.21") %>");
					return false;
				}
				
				var f = document.f_import;
				
				try{viewProgBar(true);}catch(e){}
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=a0301_excel_import"; 
				f.submit();
			});
		});
	}); 
	
	//서버관리 > 편집 후 일괄 변경 버튼 클릭 시 
	function changeList(){
		var chgListValue = $("#list_agent").val();
		var chgList = $("#select_agent").val();
		
// 		if(chgListValue == ""){
// 			alert("변경하실 값을 입력바랍니다.");
// 			return;
// 		}
		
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
		}else if(chgList == 'c_etc_91'){
			console.log($("#list_agent").hasClass('input_complete'));
			if($("#list_agent").hasClass('input_complete')) {
				bErr = true;
			}
			
			if(!bErr){
				alert('<%=CommonUtil.getMessageSplit("ERROR.PARAM.06","[Agent 서버명]","") %>');
				bErr = false;
				return;
			}
		}
		
		for(var i=0; i<document.getElementsByName(chgList).length;i++){
			if( document.getElementsByName(chgList)[i].id.indexOf('i') == 0 ) continue;
			
			document.getElementsByName(chgList)[i].value = chgListValue;
			
			if(chgList == 'c_etc_91') {
				document.getElementsByName(chgList)[i].classList.add('input_complete');
				
				let c_etc_idx = document.getElementsByName('c_etc_91')[i].id.replace("c_etc_91", "");
				
				document.getElementById('c_etc_92_span' + c_etc_idx).innerHTML = $("#c_etc_92list").val();
				document.getElementsByName('c_etc_92')[i].value = $("#c_etc_92list").val();
				document.getElementById('c_etc_93_span' + c_etc_idx).innerHTML = $("#c_etc_93list").val();
				document.getElementsByName('c_etc_93')[i].idvalue = $("#c_etc_93list").val();
			}
		}
	}
	
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goExcel(){
		var f_s = document.f_s;
		
		f_s.target = "_blank";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_excel"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		
		var f = null;
		if('ins'==flag||'udt'==flag ||'udt_cd'==flag){
			f = document.f_1;
		}else if('udt_svr'==flag){
			f = document.f_3;
		}else{
			f = document.f_2;
		}
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		if(flag=='udt_user') f.action = "<%=sContextPath %>/works.do?c=a0301_p&flag="+flag+"&c_user_cd="+$('#c_user_cd').val()+"&sort="+$('#c_user_gb').val();
		else f.action = "<%=sContextPath %>/works.do?c=a0301_p&flag="+flag; 
		f.submit();
	}
	
	function clearModify(){
		var idx = gridObj.udtIdx;
		if(idx>-1){
			gridObj.rows[idx] = $.extend(true,{},gridObj.udt_row_org);
			setGridRow(gridObj,idx,gridObj.rows[idx]);
		}
		
		initBtn();
	}
	
	function initBtn(){
		initExcelJob();
		gridObj.udtIdx = -1;
		gridObj.udt_row_org = {};
		
		$( "#btn_use_y" ).hide();
		$( "#btn_use_n" ).hide();
		$( "#btn_user" ).hide();
		$( "#btn_del" ).hide();
		$( "#btn_ins" ).show();
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		$( "#btn_udt_cd" ).hide();
		
		<%if( "CMD_NODE".equals(s_c_gb) ){%>
		$( "#btn_import_pop" ).show();
		<%}%>
		
		if($('#'+gridObj.id).data('dataView').getLength()>0){
				$( "#btn_use_y" ).show();
				$( "#btn_use_n" ).show();
				$( "#btn_user" ).show();
				$( "#btn_del" ).show();
				$( "#btn_ins" ).show();
				$( "#btn_cancel_2" ).hide();
				$( "#btn_udt_2" ).hide();
				$( "#btn_cancel_3" ).hide();
				$( "#btn_udt_3" ).hide();
				<%if( "CMD_NODE".equals(s_c_gb) || "JOB_WORK".equals(s_c_gb) || "CTM_CMD_NODE".equals(s_c_gb) || "CTM_JOB_WORK".equals(s_c_gb) ){%>
					$( "#btn_user" ).show();
				<%}%>
				<%if("CMD_NODE".equals(s_c_gb)){%>
					$( "#btn_modify" ).show();
				<%}%>
			/* $( "#btn_use_y" ).show();
			$( "#btn_use_n" ).show();
			$( "#btn_del" ).show(); */
		}
		
		$('.cl_ins').prop('disabled',false);
		
		gridObj.sortOff='N';
	}
	
	function getInsCustomCode(c_cd){
		getCustomCodeList(c_cd);
	}
	
	function getCustomCodeList(c_cd){
		$( "#btn_excel" ).hide();
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=customCodeList';
		if(c_cd!=null){
			url+='&s_c_cd='+encodeURIComponent(c_cd);
		}else{
			try{viewProgBar(true);}catch(e){}
		}
		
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
							
							if(c_cd!=null){
								rowsObj[0].grid_idx = ++gridObj.grid_idx;
								addGridRow(gridObj,rowsObj[0]);
								setGridScrollRowToTop(gridObj,$('#'+gridObj.id).data('dataView').getLength()-1);
							}
							
							<%if("CMD_NODE".equals(s_c_gb)){%>
							$( "#btn_excel" ).show();
							<%}%>
																	
							<%if("S_CD".equals(s_c_gb)){%>
								$.each(rowsObj, function(i){
									if(rowsObj[i].c_cd == 'S_WORK_TIME' || rowsObj[i].c_cd == 'E_WORK_TIME'){
										rowsObj[i].c_etc_1 = rowsObj[i].c_etc_1 + ':' + rowsObj[i].c_etc_2;  
									}
								});
							<%}%>
							   
						}
						
						if(c_cd==null){
							gridObj.rows = rowsObj;
							setGridRows(gridObj);
							//컬럼 자동 조정 기능
							$('body').resizeAllColumns();
							//서버관리 - Agent서버명 autoComplete
							$("#i_c_etc_91").unbind('keypress').keypress(function(e){
								if(e.keyCode==13 && trim($(this).val())!=''){  
									getAgentName($(this).val());
								}
							}).unbind('keyup').keyup(function(e){  
								if($("[name='agent_nm_chk']").val()!='' && $(this).data('sel_v') != $(this).val()){
									$("[name='agent_nm_chk']").val('');
									$(this).removeClass('input_complete');  
								}
							});
							
							//서버관리 - Agent IP autoComplete
// 							$("#i_c_etc_92").unbind('keypress').keypress(function(e){ 
// 								if(e.keyCode==13 && trim($(this).val())!=''){  
// 									getAgentIP($(this).val());
// 								}
// 							}).unbind('keyup').keyup(function(e){ 
// 								if($("[name='agent_ip_chk']").val()!='' && $(this).data('sel_v') != $(this).val()){
// 									$("[name='agent_ip_chk']").val('');  
// 									$(this).removeClass('input_complete');   
// 								}
// 							});
							gridObj.grid_idx = gridObj.rows.length; 
						}
						
					});
					
					if(c_cd!=null){
						if(aExcelJob.length>0){
							insExcelJob(aExcelJob[0]);
						}else{
							$('#i_c_cd').focus();
							try{viewProgBar(false);}catch(e){}
						}
					}else{
						
						initBtn();
						
						try{viewProgBar(false);}catch(e){}
					}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getUserList(user_nm){
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userList&s_user_nm='+encodeURIComponent(user_nm);
		
		var xhr = new XHRHandler( url, frm
			,function(){
				var xmlDoc = this.req.responseXML;
				
				$(xmlDoc).find('doc').each(function(){
					
					var items = $(this).find('items');
						
					var aTags = new Array();
					if(items.attr('cnt')=='0'){
					}else{
						items.find('item').each(function(i){
							aTags.push({value: $(this).find('user_nm').text()
										,label:'['+$(this).find('dept_nm').text()+'] '+$(this).find('user_nm').text()
										,user_cd:$(this).find('user_cd').text()
										,dept_nm:$(this).find('dept_nm').text()
										});
						});
					}
					
					try{$( "#c_user_nm" ).autocomplete( "destroy" );}catch(e){};
					$( "#c_user_nm" ).autocomplete({
						source: aTags
						,autoFocus: false
						,focus: function( event, ui ) {
									
								}
						,select: function( event, ui ) {
									$(this).val(ui.item.value);
									$("#c_user_cd").val(ui.item.user_cd);
									
									$(this).data('sel_v',$(this).val());
									$(this).removeClass('input_complete').addClass('input_complete');
								}
						,disabled: false
						,create: function( event, ui ) {
									$(this).autocomplete('search',$(this).val()); 
								}
						,open : function(evt,ui){
									$(this).autocomplete('widget').css('z-index', 2999);
								}
						,close: function( event, ui ) {
									$(this).autocomplete( "destroy" );
									$(this).blur();
								}
						
					}).data( "autocomplete" )._renderItem = function( ul, item ) {
																return $( "<li></li>" )
																	.data( "item.autocomplete", item )
																	.append( "<a>" + item.label + "</a>" )
																	.appendTo( ul );
															};
					
				});
				
			}
		, null );
		
		xhr.sendRequest();
	}
	
	function getAgentName(hostname){
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=agentPreviewHostList&host_name='+encodeURIComponent(hostname);
		
		var xhr = new XHRHandler( url, frm
			,function(){
				var xmlDoc = this.req.responseXML;
				
				$(xmlDoc).find('doc').each(function(){
					
					var items = $(this).find('items');
					
					var aTags = new Array();
					if(items.attr('cnt')=='0'){
					}else{
						items.find('item').each(function(i){
							var hostName = $(this).find('host_name').text();
							var agtIp = $(this).find('agt_ip').text();
							var agtMac = $(this).find('agt_mac').text();
							aTags.push({value: hostName
										,label: hostName + ":" + agtIp
										,agtIp: agtIp
										,mac: agtMac
							});
 						}); 
					}
					
					try{$("#i_c_etc_91").autocomplete( "destroy" );}catch(e){};
					$("#i_c_etc_91").autocomplete({
						source: aTags
						,autoFocus: false
						,focus: function( event, ui ) {
									 
								}
						,select: function( event, ui ) {
									$(this).val(ui.item.value);
									
									$("[name='agent_nm_chk']").val(ui.item.value);
									
									$('#i_c_etc_92').val(ui.item.agtIp);
									$('#i_c_etc_92_span').text(ui.item.agtIp);
									
									$('#i_c_etc_93_span').text(ui.item.mac);
									$('#i_c_etc_93').val(ui.item.mac);
									
									$(this).data('sel_v',$(this).val());
									$(this).removeClass('input_complete').addClass('input_complete');
								}
						,disabled: false
						,create: function( event, ui ) {
									$(this).autocomplete('search',$(this).val()); 
								}
						,open : function(evt,ui){
									$(this).autocomplete('widget').css('z-index', 2999);
								}
						,close: function( event, ui ) { 
									$(this).autocomplete( "destroy" ); 
									$(this).blur();
								}
						
					}).data( "autocomplete" )._renderItem = function( ul, item ) {
																return $( "<li></li>" )
																	.data( "item.autocomplete", item )
																	.append( "<a>" + item.label + "</a>" )
																	.appendTo( ul );
															};
					
				});
				
			}
		, null );
		
		xhr.sendRequest();
	}
	
	function getAgentName_svr(hostname, idx){
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=agentPreviewHostList&host_name='+encodeURIComponent(hostname);
		
		var xhr = new XHRHandler( url, frm
			,function(){
				var xmlDoc = this.req.responseXML;
				
				$(xmlDoc).find('doc').each(function(){
					
					var items = $(this).find('items');
					
					var aTags = new Array();
					if(items.attr('cnt')=='0'){
					}else{
						items.find('item').each(function(i){
							var hostName = $(this).find('host_name').text();
							var agtIp = $(this).find('agt_ip').text();
							var agtMac = $(this).find('agt_mac').text();
							aTags.push({value: hostName
										,label: hostName + ":" + agtIp
										,agtIp: agtIp
										,mac: agtMac
							});
 						}); 
					}
					if(idx == 'list') {
						
					} else {
					}
					try{$("[name='c_etc_91'] list_agent").autocomplete( "destroy" );}catch(e){};
					
					( idx == 'list' ? $('#list_agent') : $('#c_etc_91'+idx) ).autocomplete({
						source: aTags
						,autoFocus: false
						,focus: function( event, ui ) {
									 
								}
						,select: function( event, ui ) {
									$(this).val(ui.item.value);
									
									$("[name='agent_nm_chk']").val(ui.item.value);
									
									$('#c_etc_92'+idx).val(ui.item.agtIp);
									$('#c_etc_92_span'+idx).text(ui.item.agtIp);
									
									$('#c_etc_93_span'+idx).text(ui.item.mac);
									$('#c_etc_93'+idx).val(ui.item.mac);
									
									$(this).data('sel_v',$(this).val());
									$(this).removeClass('input_complete').addClass('input_complete');
								}
						,disabled: false
						,create: function( event, ui ) {
									$(this).autocomplete('search',$(this).val()); 
								}
						,open : function(evt,ui){
									$(this).autocomplete('widget').css('z-index', 2999);
								}
						,close: function( event, ui ) { 
									$(this).autocomplete( "destroy" ); 
									$(this).blur();
								}
						
					}).data( "autocomplete" )._renderItem = function( ul, item ) {
																return $( "<li></li>" )
																	.data( "item.autocomplete", item )
																	.append( "<a>" + item.label + "</a>" )
																	.appendTo( ul );
															};
					
				});
				
			}
		, null );
		
		xhr.sendRequest();
	}
	
	function getAgentIP(hostIP){
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=agentPreviewHostList&host_ip='+encodeURIComponent(hostIP);
		
		var xhr = new XHRHandler( url, frm
			,function(){
				var xmlDoc = this.req.responseXML;
				
				$(xmlDoc).find('doc').each(function(){
					
					var items = $(this).find('items');
					
					var aTags = new Array();
					if(items.attr('cnt')=='0'){
					}else{
						items.find('item').each(function(i){
							var agtIp = $(this).find('agt_ip').text();
							aTags.push({value: agtIp
										,label: agtIp
							});
 						}); 
					}
					
					try{$("[name='c_etc_92']").autocomplete( "destroy" );}catch(e){};
					$("[name='c_etc_92']").autocomplete({
						source: aTags
						,autoFocus: false
						,focus: function( event, ui ) {
									 
								}
						,select: function( event, ui ) {
									$(this).val(ui.item.value);
									$("[name='agent_ip_chk']").val(ui.item.value);
									
									$(this).data('sel_v',$(this).val());
									$(this).removeClass('input_complete').addClass('input_complete');
								}
						,disabled: false
						,create: function( event, ui ) {
									$(this).autocomplete('search',$(this).val()); 
								}
						,open : function(evt,ui){
									$(this).autocomplete('widget').css('z-index', 2999);
								}
						,close: function( event, ui ) {
									$(this).autocomplete( "destroy" ); 
									$(this).blur();
								}
						
					}).data( "autocomplete" )._renderItem = function( ul, item ) {
																return $( "<li></li>" )
																	.data( "item.autocomplete", item )
																	.append( "<a>" + item.label + "</a>" )
																	.appendTo( ul );
															};
					
				});
				
			}
		, null );
		
		xhr.sendRequest();
	}
	
	function getAgentIP_svr(hostIP, idx){
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=agentPreviewHostList&host_name='+encodeURIComponent(hostname)+'&host_ip='+encodeURIComponent(hostIP);
		
		var xhr = new XHRHandler( url, frm
			,function(){
				var xmlDoc = this.req.responseXML;
				
				$(xmlDoc).find('doc').each(function(){
					
					var items = $(this).find('items');
					
					var aTags = new Array();
					if(items.attr('cnt')=='0'){
					}else{
						items.find('item').each(function(i){
							var agtIp = $(this).find('agt_ip').text();
							aTags.push({value: agtIp
										,label: agtIp
							});
 						}); 
					}
					
					try{$("[name='c_etc_92']").autocomplete( "destroy" );}catch(e){};
// 					$("[name='c_etc_92']").autocomplete({
					$('#c_etc_92'+idx).autocomplete({
						source: aTags
						,autoFocus: false
						,focus: function( event, ui ) {
									 
								}
						,select: function( event, ui ) {
									$(this).val(ui.item.value);
									$("[name='agent_ip_chk']").val(ui.item.value);
									
									$(this).data('sel_v',$(this).val());
									$(this).removeClass('input_complete').addClass('input_complete');
								}
						,disabled: false
						,create: function( event, ui ) {
									$(this).autocomplete('search',$(this).val()); 
								}
						,open : function(evt,ui){
									$(this).autocomplete('widget').css('z-index', 2999);
								}
						,close: function( event, ui ) {
									$(this).autocomplete( "destroy" ); 
									$(this).blur();
								}
						
					}).data( "autocomplete" )._renderItem = function( ul, item ) {
																return $( "<li></li>" )
																	.data( "item.autocomplete", item )
																	.append( "<a>" + item.label + "</a>" )
																	.appendTo( ul );
															};
					
				});
				
			}
		, null );
		
		xhr.sendRequest();
	}
	
	var aExcelJob = [];
	function initExcelJob(){
		aExcelJob.length = 0;
	}
	function getExcelJobList(s){
		initExcelJob();
		
		aExcelJob = $.parseJSON(s);
		
		if(aExcelJob.length>0) insExcelJob(aExcelJob[0]);
	}
	function insExcelJob(jObj){
		$('#i_c_cd').val(jObj.c_cd);
		$('#i_c_nm').val(jObj.c_nm);
		
		<%if("CMD_NODE".equals(s_c_gb)){%>
		$('#i_c_etc_1').val(jObj.c_etc_1);
		$('#i_c_etc_2').val(jObj.c_etc_2);
		$('#i_c_etc_3').val(jObj.c_etc_3);
		setSelectedValue(document.getElementById('i_c_etc_4'),jObj.c_etc_4);
		setSelectedValue(document.getElementById('i_c_etc_5'),jObj.c_etc_5);
		setSelectedValue(document.getElementById('i_c_etc_6'),jObj.c_etc_6);
		$('#i_c_etc_7').val(jObj.c_etc_7);
		$('#i_c_etc_91').val(jObj.c_etc_91);
		$('#i_agent_nm_chk').val(jObj.c_etc_91);
		$('#i_c_etc_92').val(jObj.c_etc_92);
		$('#i_agent_ip_chk').val(jObj.c_etc_92);
		$('#i_c_etc_9').val(jObj.c_etc_9);
		$('#i_c_etc_8').val(jObj.c_etc_8);
// 		setSelectedValue(document.getElementById('i_c_etc_8'),jObj.c_etc_8);
		<%}%>
		$('#i_sort').val(jObj.sort);
		
		aExcelJob.shift();
		$('#btn_ins').trigger('click');
	}
	
	
	function popSshPw(cmd_node,cmd_owner){
		var gridObj_s = {
			id : "g_ssh"
			,colModel:[
				{formatter:gridCellNoneFormatter,field:'cmd_owner_pw',id:'cmd_owner_pw',name:'비밀번호',width:200,minWidth:200,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				   	
				,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			]
			,rows:[]
		};
			
		$('#'+gridObj_s.id).width(250);
		viewGrid_1(gridObj_s,'ly_'+gridObj_s.id,{enableColumnReorder:true},'AUTO');
			
		var rowsObj = new Array();
		rowsObj.push({
			grid_idx:0
			
			,cmd_owner_pw:"<div class='gridInput_area' ><input type='hidden' name='cmd_node' value='"+cmd_node+"' /><input type='hidden' name='cmd_owner' value='"+cmd_owner+"' /><input type='hidden' id='cmd_owner_pw' name='cmd_owner_pw' /><input type='password' id='cmd_owner_pw_t' name='cmd_owner_pw_t' style='width:100%' /></div>"
		});
		gridObj_s.rows = rowsObj;
		setGridRows(gridObj_s);
		//컬럼 자동 조정 기능
		$('body').resizeAllColumns();
		
		initIme();
			
		dlPop01('dl_ssh','['+cmd_node+'] '+cmd_owner,250,150,false);
		
		var rsa = new RSAKey();
		rsa.setPublic("<%=SS_PUBKEY_MOD %>", "<%=SS_PUBKEY_EXP %>");
		$( "#btn_ssh" ).button().unbind('click').click(function(){
			
			if( isNullInput($('#cmd_owner_pw_t'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[비밀번호]","") %>') ) return false;
			
			var cmd_owner_pw_t = $('#cmd_owner_pw_t').val();
			$('#cmd_owner_pw').val(rsa.encrypt(cmd_owner_pw_t));
			
			var f = f_ssh;
			
			try{viewProgBar(true);}catch(e){}
			f.target = prcFrameId;
			f.action = "<%=sContextPath %>/works.do?c=a0301_ssh&flag=ssh_pw"; 
			f.submit();
		});
	}
	
	//Job Owners 편집
	function udt_owner(server, hostName, agtMac){
		
		if ( hostName == "" ) {
			alert("매핑되어 있는 Agent 가 없어서 계정을 가져올 수 없습니다..\n하단의 편집 버튼을 선택 후 Agent 서버명을 매핑해 주세요.");
			return;
		}
		
		var gridObj_a = {
				id : "g_addDept" 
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
								$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
							
							}
							gridObj_a.rows = rowsObj;
							setGridRows(gridObj_a);
							//컬럼 자동 조정 기능 
							$('body').resizeAllColumns(); 
						});
						
						try{viewProgBar(false);}catch(e){}
						//저장된 허용계정 체크
						getJobOwners(server, gridObj_a);
					}
			, null );
			
			xhr.sendRequest();
			
			initIme(); 
			
			dlPop01('dl_addDept','계정편집',300,300,false); 
			
			 $( "#btn_ins_2" ).button().unbind('click').click(function(){
				 goPrc_account('udt_owner', gridObj_a, server); 
			});
	}
	
	function getJobOwners(hostName, gridObj_a){ 
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=jobOwners&hostname='+hostName;
 		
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
							
							var arr_owner = [];
							
	 						$.each(rowsObj, function(i){ 
								var owner = rowsObj[i].C_ETC_7;
								arr_owner.push(owner);
							});    

							var len = $('#'+gridObj_a.id).data('dataView').getLength();
	   
							var rowIdxs = [];  
							for(var i=0;i<len;i++){ 
								var c_etc_7 		= getCellValue(gridObj_a,i,'owner'); 
								
								for(var j=0;j<len;j++){
									var chk	= arr_owner[j];
									if(c_etc_7 == chk){
		 								rowIdxs.push(i);   
		 							} 
								}
							} 
	 						setGridSelectedRows(gridObj_a,rowIdxs);
						}
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function goPrc_account(flag, gridObj_a, hostName){
		
		var sTmp = ""; 
		var aSelRow = new Array;
		
		aSelRow = $('#'+gridObj_a.id).data('grid').getSelectedRows(); 
		if(aSelRow.length>0){
			for(var i=0;i<aSelRow.length;i++){
				if(i>0) sTmp+=",";
				sTmp +=getCellValue(gridObj_a,aSelRow[i],'owner');
			}
		}
		
		var f = document.f_22; 
		f.owner.value = sTmp; 
		f.hostname.value = hostName;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId; 
		f.action = "<%=sContextPath %>/works.do?c=a0301_p&flag="+flag;
		f.submit();
		
	}
	
	function popEtcText(c_cd,n){
		var xhr = new XHRHandler('<%=sContextPath %>/common.do?c=cData&itemGb=customCodeDetail&s_c_gb=<%=s_c_gb %>&s_c_cd='+c_cd, null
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
						
						var etcText = '';
						if(items.attr('cnt')=='0'){
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
							etcText = rowsObj[0]['c_etc_'+n];
						}
						
						var headerObj = new Array();
						headerObj.push({name:"<div class='cellContent_1' style='height:200px;' ><textarea name='c_user_cd' id='etc_text' wrap='off' style='height:180px;width:100%;border:0px none;' ></textarea></div>",id_s:'etc_text',id_e:'etc_text'});
						var gridObj_s = {
							id : "g_text"
							,colModel:[
								{formatter:gridCellNoneFormatter,field:'etc_text',id:'etc_text',name:'설 정',width:350,headerCssClass:'cellCenter',cssClass:'cellCenter'}
								
								,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							]
							,rows:[]
							,headerRowHeight:200
							,colspan:headerObj
							,vscroll:false
						};
						
						$('#'+gridObj_s.id).width(400);
						viewGrid_1(gridObj_s,'ly_'+gridObj_s.id,{enableColumnReorder:true},'AUTO');
						
						$('#etc_text').val(toHtmlV(etcText));
						
						initIme();
						
						dlPop01('dl_text',""+c_cd+"",400,270,false);
						
						$( "#btn_text" ).button().unbind('click').click(function(){
							var f = document.f_text;
							
							try{viewProgBar(true);}catch(e){}
							f.target = prcFrameId;
							f.action = "<%=sContextPath %>/works.do?c=a0301_p&c_cd="+c_cd+"&flag=udt_etc_"+n; 
							f.submit();
							
						});
					});
					
				}
		, null ).sendRequest();
		
	}
	
	//파일전송 경로 편집
	function udt_dir(hostname){
		var headerObj = new Array();
		headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_dir_nm' name='dir_nm' style='width:100%;' class='cl_ins' placeholder='저장시 경로 마지막에 \*가(이) 자동으로 붙습니다.' ></div>",id_s:'dir_nm',id_e:'dir_nm'});
		
		var gridObj_a = {
				id : "g_addDir" 
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'dir_nm',id:'dir_nm',name:'파일전송 경로',width:300,minWidth:300,headerCssClass:'cellCenter',cssClass:'cellLeft'} 
				   	
					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					,{formatter:gridCellNoneFormatter,field:'hostname',id:'hostname',name:'hostname',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'} 
					,{formatter:gridCellNoneFormatter,field:'dir_agent_cd',id:'dir_agent_cd',name:'dir_agent_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				]
				,rows:[]
				,vscroll:false
				,colspan:headerObj
			};
			
		$('#'+gridObj_a.id).width(300); 
		viewGridChk_1(gridObj_a,"ly_"+gridObj_a.id,{enableColumnReorder:true},'AUTO');
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=server_dirList&hostname='+hostname;
		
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
							 
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
						
						}
						gridObj_a.rows = rowsObj;
						setGridRows(gridObj_a);
						//컬럼 자동 조정 기능
						$('body').resizeAllColumns();
					});
					
					$( "#btn_del_3" ).show();
					$( "#btn_ins_3" ).show();
					$( "#btn_cancel_3" ).hide();
					$( "#btn_udt_3" ).hide();
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
		
		initIme(); 
		
		dlPop01('dl_addDir','파일전송 경로(편집)',500,400,false);
		
		//저장버튼
		$( "#btn_ins_3" ).button().unbind('click').click(function(){
			
			var input_dir = $('#i_dir_nm').val();
			var last_check = input_dir.charAt(input_dir.length-1);
			
			if( isNullInput($('#i_dir_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[경로]","") %>') ) return false;
			
			if("*" == last_check){
				goPrc_dir('ins_server', hostname);
			}else{
				$('#i_dir_nm').val($('#i_dir_nm').val()+"*");
				goPrc_dir('ins_server', hostname);
			}
		});
		 
		//삭제버튼
		$( "#btn_del_3" ).button().unbind('click').click(function(){
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj_a.id).data('grid').getSelectedRows();
			
			if(aSelRow.length>0){
				
				var aHtml = [];
				aHtml.push("<input type='hidden' name='hostname' value='"+getCellValue(gridObj_a,aSelRow[0],'hostname')+"'  />");
				for(var i=0;i<aSelRow.length;i++){
					var sTmp = ""; 
						
					aHtml.push("<input type='hidden' name='dir_nm' value='"+getCellValue(gridObj_a,aSelRow[i],'dir_nm')+"'  />");
					aHtml.push("<input type='hidden' name='dir_agent_cd' value='"+getCellValue(gridObj_a,aSelRow[i],'dir_agent_cd')+"'  />");
				}
				$('#hid_inputs_4').html(aHtml.join(''));
				
				if(confirm('<%=CommonUtil.getMessage("DEBUG.07") %>')) goPrc_dir('del_server', " ");
				
			}else{
				alert('<%=CommonUtil.getMessage("ERROR.25") %>');
				return false;
			}
			
		});
		
		// 더블클릭으로 수정
		$('#'+gridObj_a.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj_a.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			if(gridObj_a.udtIdx==cell.row) return false;
			
			clearGridSelected(gridObj_a);
			setGridSelectedRow(gridObj_a,cell.row);
			
			gridObj_a.udtIdx 		= cell.row;
			gridObj_a.udt_row_org = $.extend(true,{},gridObj_a.rows[gridObj_a.udtIdx]);
			
			var grid_idx 		= getCellValue(gridObj_a,gridObj_a.udtIdx,'grid_idx');
			var dir_agent_cd 	= getCellValue(gridObj_a,gridObj_a.udtIdx,'dir_agent_cd');
			var dir_nm 			= getCellValue(gridObj_a,gridObj_a.udtIdx,'dir_nm');
			var hostname 		= getCellValue(gridObj_a,gridObj_a.udtIdx,'hostname');
			
			setCellValue(gridObj_a,gridObj_a.udtIdx,'dir_agent_cd',"<div class='gridInput_area' ><input type='text' id='dir_agent_cd"+grid_idx+"' name='dir_agent_cd' class='ime_disabled' style='width:100%;' /></div>");
			setCellValue(gridObj_a,gridObj_a.udtIdx,'dir_nm',"<div class='gridInput_area' ><input type='text' id='dir_nm"+grid_idx+"' name='dir_nm' class='ime_disabled' style='width:100%;' /></div>");
			setCellValue(gridObj_a,gridObj_a.udtIdx,'hostname',"<div class='gridInput_area' ><input type='text' id='hostname"+grid_idx+"' name='hostname' class='ime_disabled' style='width:100%;' /></div>");
		
			setCellValueRowEnd(gridObj_a,gridObj_a.udtIdx);
			
			$('#dir_nm'+grid_idx).val(dir_nm);
			$('#dir_agent_cd').val(dir_agent_cd);
			
			console.log(grid_idx);
			
			$('.cl_ins').prop('disabled',true);
			initIme();
			
			$( "#btn_del_3" ).hide();
			$( "#btn_ins_3" ).hide();
			$( "#btn_cancel_3" ).show();
			$( "#btn_udt_3" ).show();
			
			gridObj_a.sortOff='Y';
		
			
			//수정버튼
			$( "#btn_udt_3" ).button().unbind('click').click(function(){
				$('#hid_inputs_3').empty();
				
				var udt_dir_nm = $('#dir_nm'+grid_idx).val(); 
	 			$('#dir_nm').val(udt_dir_nm); 
				
				var input_dir = $('#dir_nm').val();
				var last_check = input_dir.charAt(input_dir.length-1);
				
				if( isNullInput($('#dir_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[경로]","") %>') ) return false;
				
				if("*" == last_check){
					goPrc_dir('udt_server', hostname);
				}else{
					input_dir += "*";
					$('#dir_nm').val(input_dir);
					goPrc_dir('udt_server', hostname);
				}
			}); 
		});
		
		//취소버튼
		$( "#btn_cancel_3" ).button().unbind('click').click(function(){
			clearModify_dir();
		});
		
		//다른곳 클릭시 취소
		$('#'+gridObj_a.id).data('grid').onSelectedRowsChanged.subscribe(function (e, args) {
			if(gridObj_a.udtIdx > -1){
				var aSelRow = new Array;
				aSelRow = $('#'+gridObj_a.id).data('grid').getSelectedRows();
				for(var i=0;i<aSelRow.length;i++){
					if(gridObj_a.udtIdx!=aSelRow[i]){
						clearModify_dir();
						return false;
					}
				}
			}
		});
		
		function clearModify_dir(){
			var idx = gridObj_a.udtIdx;
			if(idx>-1){
				gridObj_a.rows[idx] = $.extend(true,{},gridObj_a.udt_row_org);
				setGridRow(gridObj_a,idx,gridObj_a.rows[idx]);
			}
			
			initBtn_dir();
		}
		
		function initBtn_dir(){
			gridObj_a.udtIdx = -1;
			gridObj_a.udt_row_org = {};
			
			$( "#btn_ins_3" ).show();
			$( "#btn_del_3" ).show();
			$( "#btn_cancel_3" ).hide();
			$( "#btn_udt_3" ).hide();
			
			$('.cl_ins').prop('disabled',false);
			
			gridObj_a.sortOff='N';
		}
		
		$('.cl_ins').focusin(function(e){
			clearGridSelected(gridObj_a);
			initBtn_dir();
		});
	}
	
	//비교서버 편집
	function udt_svr(hostname){
		
		var gridObj_a = {
				id : "g_addDept" 
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'com_svr',id:'com_svr',name:'비교서버',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				   	
					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				]
				,rows:[]
				,vscroll:false
			};
			
			$('#'+gridObj_a.id).width(300); 
			viewGridChk_1(gridObj_a,'ly_'+gridObj_a.id);
			
			var url = '<%=sContextPath %>/common.do?c=cData&itemGb=compareServerList&hostname='+hostname;
			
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
								 
							$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
							
							}
							gridObj_a.rows = rowsObj;
							setGridRows(gridObj_a);
							//컬럼 자동 조정 기능 
							$('body').resizeAllColumns(); 
						});
						
						try{viewProgBar(false);}catch(e){}
						//저장된 허용계정 체크
						getCompareServer(hostname, gridObj_a);
					}
			, null );
			
			xhr.sendRequest();
			
			initIme(); 
			
			dlPop01('dl_addDept','비교서버편집',300,500,false); 
			
			 $( "#btn_ins_2" ).button().unbind('click').click(function(){
 				 goPrc_compare('udt_com_svr', gridObj_a, hostname); 
			});
	}
	
	function getCompareServer(hostname, gridObj_a){ 
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=compareServer&hostname='+hostname;
 		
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
							
							var arr_com_svr = [];
							
	 						$.each(rowsObj, function(i){ 
								var com_svr = rowsObj[i].C_ETC_8;
								arr_com_svr.push(com_svr);
							});    

							var len = $('#'+gridObj_a.id).data('dataView').getLength();
	   
							var rowIdxs = [];  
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
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function goPrc_compare(flag, gridObj_a, hostname){
		
		var sTmp = ""; 
		var aSelRow = new Array;
		
		aSelRow = $('#'+gridObj_a.id).data('grid').getSelectedRows(); 
		if(aSelRow.length>0){
			for(var i=0;i<aSelRow.length;i++){
				if(i>0) sTmp+=",";
				sTmp +=getCellValue(gridObj_a,aSelRow[i],'com_svr');
			}
		}
		
		var f = document.f_21; 
		f.com_svr.value = sTmp; 
		f.hostname.value = hostname;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId; 
		f.action = "<%=sContextPath %>/works.do?c=a0301_com_svr&flag="+flag;
		f.submit();
		
	}
	
	function goPrc_dir(flag, hostname){
		var f = null;
		if('ins_server'==flag){
			f = document.f_23;
			f.hostname.value = hostname;
		}else if('udt_server'==flag){
			f = document.f_25;
			f.hostname.value = hostname;
		}else{
			f = document.f_24;
		}

		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=a0304_p&dir=dir&flag="+flag;   
		f.submit();
	}
	
	
	$("#btn_desc").poshytip({
		className: 'tip-yellowsimple'
		,bgImageFrameSize:12
		,showTimeout: 50
		,hideTimeout:100
		,liveEvents:true
		,allowTipHover: true
		,followCursor:false
		,showOn:'hover' // 'hover', 'focus', 'none'
		,alignTo: 'target' // 'cursor', 'target'
		,alignX: 'center' // 'right', 'center', 'left', 'inner-left', 'inner-right'
		,alignY:'top' //'bottom', 'center', 'top', 'inner-bottom', 'inner-top'
		,offsetY:5
	});

</script>

