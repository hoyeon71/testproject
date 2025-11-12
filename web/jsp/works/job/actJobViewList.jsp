<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String auto_reload = CommonUtil.isNull(paramMap.get("auto_reload"));
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"),("Y".equals(CommonUtil.getMessage("CTM.YN")))?"CTM":"" );
	String s_job_gb 	= CommonUtil.isNull(paramMap.get("s_job_gb"));
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	
	String curOrderYmd = "";
	if("CTM".equals(s_job_kind)){
		s_data_center = CommonUtil.isNull(s_data_center,CommonUtil.getMessage("CTM.GB").split(",")[0]);
		curOrderYmd = CtmEmDb.getInstance().getCtmInfo(s_data_center).getCur_order_ymd();
	}else{
		curOrderYmd = CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H"));
	}
	
	String s_order_ymd_s = CommonUtil.isNull(paramMap.get("s_order_ymd_s"),CommonUtil.getDateAddYMD(curOrderYmd,0,0,-7));
	String s_order_ymd_e = CommonUtil.isNull(paramMap.get("s_order_ymd_e"),curOrderYmd);
	
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
	String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
	String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
	String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
	String sl_job_nm = CommonUtil.isNull(paramMap.get("sl_job_nm"));
	
	String s_user_nm = CommonUtil.isNull(paramMap.get("s_user_nm"));
	
	String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
	
	String s_job_status = CommonUtil.isNull(paramMap.get("s_job_status"));
	
	String s_hold_yn = CommonUtil.isNull(paramMap.get("s_hold_yn"));
	String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
	String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
	String s_del_yn = CommonUtil.isNull(paramMap.get("s_del_yn"));
	
	//(업무)구분 목록
	List<CommonBean> topMenuList = (List)request.getAttribute("topMenuList");
	
	String menu_m_nm_array = "";
	String config_id_array = "";
	for(int i = 0; topMenuList != null & i < topMenuList.size(); i++) {
		CommonBean topMenuBean = topMenuList.get(i);
		
		String menu_m_cd 		= CommonUtil.isNull(topMenuBean.getMenu_m_cd());
		String menu_m_nm 		= CommonUtil.isNull(topMenuBean.getMenu_m_nm());
		String config_id		= CommonUtil.isNull(topMenuBean.getConfig_id());
		String menu_use_yn			= CommonUtil.isNull(topMenuBean.getUse_yn());
		String admin_yn			= CommonUtil.isNull(topMenuBean.getAdmin_yn());
		if( "N".equals(admin_yn) && "Y".equals(menu_use_yn)){
			if(!menu_m_nm_array.equals("")) menu_m_nm_array += ","; 
			menu_m_nm_array += menu_m_nm;
			if(!config_id_array.equals("")) config_id_array += ","; 
			config_id_array += config_id;
		}
	}
	
	/*시스템구분 목록*/
	List<CommonBean> systemMenuList = (List)request.getAttribute("systemMenuList");
	String s_svr_grp_nm = "";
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
		
		if(s_svr_grp.equals(system_gb_id)){
			s_svr_grp_nm = system_gb_nm;
		}
	}
	
	String[] sGN = system_gb_nm_array.split(",");
	String[] aGrp = system_gb_id_array.split(",");  // (servlet.xml → DB)
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_order_ymd' 	name='s_order_ymd' 	value='<%=s_order_ymd_e %>' />
					<%if(s_job_kind.equals("")){%>
						<!-- <input type='hidden' id='s_job_kind' 	name='s_job_kind' 	value='' 	/> -->
					<%}else{%>
						<input type='hidden' id='s_job_kind' 	name='s_job_kind' 	value='<%=s_job_kind %>' 	/> <!-- 메뉴별 통계 조회시 사용 -->
					<%}%> 
					<input type='hidden' id='s_job_gb'		name='s_job_gb' 	value='<%=s_job_gb %>' 		/>
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:240px;'>
							<div style='float:left;padding-top:3px;width:70px;'>작업ID</div>
								<input type='text' id='sl_job_id' name='sl_job_id' value='<%=sl_job_id %>'class='ime_disabled_u' style='width:160px;' />
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>작업IDs</div>
								<textarea id='s_job_ids' name='s_job_ids' class='ime_disabled_u' style='width:160px;height:70px;' ><%=s_job_ids %></textarea>
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>작업명</div>
								<input type='text' id='sl_job_nm' name='sl_job_nm' value='<%=sl_job_nm %>' style='width:160px;' />
							<div style='clear:both;' />
							
							<!-- div style='float:left;padding-top:3px;width:70px;'>작업서버</div>
								<input type='text' id='s_cmd_node' name='s_cmd_node' value='<%=s_cmd_node %>' style='width:160px;' />
							<div style='clear:both;' /-->
							<div style='float:left;padding-top:3px;width:70px;'>작업서버</div>
								<input type='text' id='sl_cmd_node' name='sl_cmd_node' value='<%=sl_cmd_node %>' style='width:160px;' />
							<div style='clear:both;' />
							<%-- 
							<div style='float:left;padding-top:3px;width:70px;'>담당자(%)</div>
								<input type='text' id='s_user_nm' name='s_user_nm' value='<%=s_user_nm %>' style='width:160px;' />
							<div style='clear:both;' />
							 --%>
							<div style='float:left;padding-top:3px;width:70px;'>상태</div>
								<select id='s_job_status_ra' name='s_job_status' style='width:160px;'>
								<option value=''  >전체</option>
								<%
									aGb = CommonUtil.getMessage("JOB.STATUS.GB").split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<option value='"+aGb[i]+"' "+( (s_job_status.equals(aGb[i]))?" selected ":"" )+" >"+CommonUtil.getMessage("JOB.STATUS.GB."+aGb[i])+"</option>");
									}
								%>
								</select>
								<select id='s_job_status_ctm' name='s_job_status' style='width:160px;'>
								<option value=''  >전체</option>
								<%
									aGb = CommonUtil.getMessage("JOB.STATUS.GB_CTM").split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<option value='"+aGb[i]+"' "+( (s_job_status.equals(aGb[i]))?" selected ":"" )+" >"+CommonUtil.getMessage("JOB.STATUS.GB."+aGb[i])+"</option>");
									}
								%>
								</select>
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>Hold</div>
								<div class='cl_radio'>
								<input type='radio' name='s_hold_yn' id='s_hold_yn_a' value='' checked /><label for='s_hold_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_hold_yn' id='s_hold_yn_"+i+"' value='"+aGb[i]+"' "+( (s_hold_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_hold_yn_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
								</div>
							<div style='clear:both;' />
							<div style='float:left;padding-top:3px;width:70px;'>Confirm</div>
								<div class='cl_radio'>
								<input type='radio' name='s_confirm_yn' id='s_confirm_yn_a' value='' checked /><label for='s_confirm_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_confirm_yn' id='s_confirm_yn_"+i+"' value='"+aGb[i]+"' "+( (s_confirm_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_confirm_yn_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
								</div>
							<div style='clear:both;' />
							<div style='float:left;padding-top:3px;width:70px;'>Cyclic</div>
								<div class='cl_radio'>
								<input type='radio' name='s_cyclic_yn' id='s_cyclic_yn_a' value='' checked /><label for='s_cyclic_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_cyclic_yn' id='s_cyclic_yn_"+i+"' value='"+aGb[i]+"' "+( (s_cyclic_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_cyclic_yn_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
								</div>
							<div style='clear:both;' />
							<div style='float:left;padding-top:3px;width:70px;'>Deleted</div>
								<div class='cl_radio'>
								<input type='radio' name='s_del_yn' id='s_del_yn_a' value='' checked /><label for='s_del_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_del_yn' id='s_del_yn_"+i+"' value='"+aGb[i]+"' "+( (s_del_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_del_yn_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
								</div>
							<div style='clear:both;' />
							
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
						</li>
					</ul>
				
					<ul id='ly_searchMenu_r' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_r' style='width:290px;text-align:center;' >
							<div style='padding-bottom:2px;'>Auto Reload (Sec,<span id='ly_reload_time'></span>)</div>
							<div class='cl_radio' >
								<input type='radio' name='auto_reload' id='auto_reload_a' value='' checked /><label for='auto_reload_a'>Stop</label>
								<%
									aGb = "5,10,20,30,60,90".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='auto_reload' id='auto_reload_"+i+"' value='"+aGb[i]+"' "+( (auto_reload.equals(aGb[i]))?" checked ":"" )+" /><label for='auto_reload_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
							</div>
						</li>
					</ul>
				
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("CATEGORY.GB.15.GB.1509") %></span>
					</div>
				</form>	
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<div id='hid_inputs' style='display:none;'></div>
				
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
					
					<span id='btn_excel' style='display:none'>Excel Export</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">전체선택</a></li>
	<li id='contextMenu_01_02' ><a href="#">작업정보</a></li>
	<li id='contextMenu_01_03' ><a href="#">작업 [Log]</a></li>
	<li id='contextMenu_01_05' ><a href="#">작업 [Sysout]</a></li>
	<li id='contextMenu_01_04' ><a href="#">작업 [History]</a></li>
</ul>
	
<script>
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = value;
		if(columnDef.id=='elapsed_time'){
			var avg_sec = getCellValue(gridObj,row,'avg_sec');
			var elapsed_time_sec = getCellValue(gridObj,row,'elapsed_time_sec');
			if(isJobAvgOver(avg_sec,elapsed_time_sec)) ret = "<span style='color:red;' >"+ret+"</span>";
			
		}
		return ret;
	}
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
			{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			
			,{formatter:gridCellNoneFormatter,field:'start_date',id:'start_date',name:'시작일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			,{formatter:gridCellNoneFormatter,field:'end_date',id:'end_date',name:'종료일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			,{formatter:gridCellCustomFormatter,field:'elapsed_time',id:'elapsed_time',name:"<span title='"+titleJobAvgOver()+"'>경과시간※</span>",width:70,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			,{formatter:gridCellNoneFormatter,field:'avg_sec_nm',id:'avg_sec_nm',name:'평균수행',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			
			,{formatter:gridCellNoneFormatter,field:'run_cnt',id:'run_cnt',name:'RunCnt',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		
			<%if(s_job_kind.equals("")){%>
			,{formatter:gridCellNoneFormatter,field:'job_kind_nm',id:'job_kind_nm',name:'구분',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
			<%}%>
			,{formatter:gridCellNoneFormatter,field:'job_work_nm',id:'job_work_nm',name:'업무그룹',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_grp',id:'job_grp',name:'작업그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
			,{formatter:gridCellNoneFormatter,field:'job_nm',id:'job_nm',name:'작업명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
			
// 			,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'담당자',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			,{formatter:gridCellNoneFormatter,field:'group_nm',id:'group_nm',name:'그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			
			,{formatter:gridCellNoneFormatter,field:'job_status_nm_c',id:'job_status_nm_c',name:'상태',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			,{formatter:gridCellNoneFormatter,field:'hold_yn',id:'hold_yn',name:'Hold',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			,{formatter:gridCellNoneFormatter,field:'in_job_cnt',id:'in_job_cnt',name:'선행',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			
			,{formatter:gridCellNoneFormatter,field:'sched_time',id:'sched_time',name:'시작시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			//,{formatter:gridCellNoneFormatter,field:'sched_time_to',id:'sched_time_to',name:'시작제한시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			,{formatter:gridCellNoneFormatter,field:'crs_time',id:'crs_time',name:'시작한계시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			,{formatter:gridCellNoneFormatter,field:'cri_time',id:'cri_time',name:'종료한계시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			//,{formatter:gridCellNoneFormatter,field:'max_time',id:'max_time',name:'수행한계시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			
			,{formatter:gridCellNoneFormatter,field:'cyclic_info',id:'cyclic_info',name:'Cyclic',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			
			,{formatter:gridCellNoneFormatter,field:'job_gb_nm',id:'job_gb_nm',name:'작업구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'기준일',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'job_class',id:'job_class',name:'등급',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
			//,{formatter:gridCellNoneFormatter,field:'udt_date',id:'udt_date',name:'변경일시',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			
			,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			,{formatter:gridCellNoneFormatter,field:'job_gb',id:'job_gb',name:'job_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			
// 			,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 			,{formatter:gridCellNoneFormatter,field:'user_cd_1',id:'user_cd_1',name:'user_cd_1',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 			,{formatter:gridCellNoneFormatter,field:'user_cd_2',id:'user_cd_2',name:'user_cd_2',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 			,{formatter:gridCellNoneFormatter,field:'user_cd_3',id:'user_cd_3',name:'user_cd_3',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			
			,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			
			,{formatter:gridCellNoneFormatter,field:'data_center',id:'data_center',name:'data_center',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'order_id',id:'order_id',name:'order_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'act_yn',id:'act_yn',name:'act_yn',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cpu_id',id:'cpu_id',name:'cpu_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			
	   		,{formatter:gridCellNoneFormatter,field:'avg_sec',id:'avg_sec',name:'avg_sec',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'elapsed_time_sec',id:'elapsed_time_sec',name:'elapsed_time_sec',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
		]
		,rows:[]
	};
	
	var v_auto_reload = null;
	function autoReload(){
		if(v_auto_reload!=null){
			clearTimeout(v_auto_reload);
			v_auto_reload = null;
		}
		var sec = $("[name='auto_reload']:checked").val();
		if(sec!=null && sec!=''){
			v_auto_reload = setTimeout(function(){
				$('#ly_reload_time').html((new Date()).format('yyyy/MM/dd HH:mm:ss'));
				getActJobList();
			},parseInt(sec,10)*1000);
			
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-pause'} ).button('refresh');
		}else{
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-play'} ).button('refresh');
			
		}
	}
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO'); 
		
		var icons = null;
		
		//icons = "<div style='float:right'>";
		//icons += "<a href='#' id='icon_searchMenu_r' title='Auto Reload' style='height:15px;' ></a>";
		//icons += "</div>";
		//$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_class' name='s_job_class' ><option value=''>::등급::</option>";
		<%--
		icons += "<select id='s_job_class' name='s_job_class' ><option value=''>::등급::</option><option value='M'><%=CommonUtil.getMessage("JOB.MAIN.NM") %></option>";
		<%if( CommonUtil.toArrayList(CommonUtil.getMessage("CUSTOM.CODE.GB").split(",")).contains("JOB_MAIN_01") ){ %>
		icons += "<option value='M_01'><%=CommonUtil.getMessage("JOB.MAIN_01.NM") %></option>";
		<%} %>
		<%if( CommonUtil.toArrayList(CommonUtil.getMessage("CUSTOM.CODE.GB").split(",")).contains("JOB_MAIN_02") ){ %>
		icons += "<option value='M_02'><%=CommonUtil.getMessage("JOB.MAIN_02.NM") %></option>";
		<%} %>
		--%>
		<%
		aGb = CommonUtil.getMessage("JOB.CLASS").split(",");
		for(int i=0;i<aGb.length;i++){
		%>	
			icons += "<option value='<%=aGb[i] %>'><%=aGb[i] %></option>";
		<%}%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_job_class'),'<%=s_job_class %>');
		
		//작업그룹 선택 필터
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_grp' name='s_job_grp' style='width:120px;'></select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue_1(document.getElementById('s_job_grp'),'<%=s_job_grp %>','<%=s_job_grp %>');
		
		//업무그룹 선택 필터
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_work' name='s_job_work' style='width:150px;' ><option value=''>::업무그룹::</option></select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue_1(document.getElementById('s_job_work'),'<%=s_job_work %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_svr_grp' name='s_svr_grp' style='width:100px;' ><option value=''>::시스템구분::</option>";
		<%
// 		String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
		for(int i=0;i<aGrp.length;i++){
		%>
<%-- 		icons += "<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("SVR.SYS.GB."+aGrp[i]+"") %></option>"; --%>
		icons += "<option value='<%=aGrp[i] %>' ><%=sGN[i] %></option>";
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_svr_grp'),'<%=s_svr_grp %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_data_center' name='s_data_center' style='width:80px;' >";
		<%
		aGrp = CommonUtil.getMessage("CTM.GB").split(",");
		for(int i=0;i<aGrp.length;i++){
		%>
		icons += "<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("CTM."+aGrp[i]+".NM") %></option>";	
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_data_center'),'<%=s_data_center %>');
		
		//업무정보 > 작업통계 에서만 사용
		<%if(s_job_kind.equals("")){%>
			icons = "<div style='float:right;padding-right:3px;'>";
			icons += "<select id='s_job_kind' name='s_job_kind' ><option value=''>::전체(구분)::</option>";
		<%
			String aKind[] = config_id_array.split(",");
			String aKind_nm[] = menu_m_nm_array.split(",");
			for(int i=0;i<aKind.length;i++){
				if( "CTM".equals(aKind[i]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
				
				if( !( "CTM".equals(aKind[i]) || "NORMAL".equals(aKind[i]) || aKind[i].startsWith("IPL") || "DR".equals(aKind[i]) || "CHK_N".equals(aKind[i]) || "CHK_L".equals(aKind[i]) || "CHK_C".equals(aKind[i]) ) ) continue;
		%>
<%-- 			icons += "<option value='<%=aKind[i] %>' ><%=CommonUtil.getMessage("JOB.KIND."+aKind[i]) %></option>"; --%>
			icons += "<option value='<%=aKind[i] %>' ><%=aKind_nm[i] %></option>";
		<%
			}	
		%>
			icons += "</select>";
			icons += "</div>";
			$('#t_<%=gridId %>').append(icons);
			
			setSelectedValue(document.getElementById('s_job_kind'),'<%=s_job_kind %>');
		<%}%>
		
		// 구분값 선택 안된 경우 업무그룹&작업그룹 비활성화
//  		if($("#s_job_kind").val() == "")
// 		{
// 			$("#s_job_grp").attr("disabled", true);
// 			$("#s_job_work").attr("disabled", true);
// 		}
		
		$("#s_job_kind").unbind('change').change(function() {
			if($(this).val()=='CTM'){
				$('#s_job_status_ra').prop('disabled',true).hide();
				$('#s_job_status_ctm').prop('disabled',false).show();
				
				$('#s_svr_grp').parent().hide();
				$('#s_data_center').parent().show();
				
				$("#s_data_center").trigger('change');
			}else{
				$('#s_job_status_ra').prop('disabled',false).show();
				$('#s_job_status_ctm').prop('disabled',true).hide();
				
				$('#s_svr_grp').parent().show();
				$('#s_data_center').parent().hide();
				
				if($(this).val()=='DR'){
					$('#s_svr_grp option').prop('disabled',true);
					$('#s_svr_grp option[value=""]').prop('disabled',false);
					$('#s_svr_grp option[value*=DR]').prop('disabled',false);
					$('#s_svr_grp option:enabled:first').prop('selected',true);
				}else{
					$('#s_svr_grp option').prop('disabled',false);
				}
				$("#s_svr_grp").trigger('change');
			}
			
		});
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "~<input type='text' id='s_order_ymd_e' name='s_order_ymd_e' style='width:60px;' value='<%=s_order_ymd_e %>'  />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;'>";
		icons += "기준일 : <input type='text' id='s_order_ymd_s' name='s_order_ymd_s' style='width:60px;' value='<%=s_order_ymd_s %>'  />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		$("#s_order_ymd_s,#s_order_ymd_e").addClass("ime_readonly").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd');
		});
		
		$("#s_svr_grp").unbind('change').change(function() {
			let SS_GROUP_CD = '<%=SS_GROUP_CD%>';
			let SS_DEPT_CD 	= '<%=SS_DEPT_CD%>';
			setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=JOB_WORK&s_c_etc_4='+$("#s_job_kind").val()+'&s_c_etc_5='+encodeURIComponent($(this).val())+'&group_cd='+SS_GROUP_CD+'&dept_cd='+SS_DEPT_CD+'&f_opt='+encodeURIComponent('::업무그룹::'),$('#s_job_work').val() );
			$("#s_job_work").trigger('change');
		});
		$("#s_data_center").unbind('change').change(function() {
			setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=CTM_JOB_WORK&s_c_etc_5='+encodeURIComponent($(this).val())+'&f_opt='+encodeURIComponent('::업무그룹::'),$('#s_job_work').val() );
			$("#s_job_work").trigger('change');
		});
		$("#s_order_ymd_s,#s_order_ymd_e,#s_job_work").change(function() {
			//if($('#s_job_kind').val()=='CTM') setSelectItemList_1('<%=sContextPath %>/common.do?c=cData_ctm&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=ACT&s_data_center='+$('#s_data_center').val()+'&s_job_work='+encodeURIComponent($('#s_job_work').val())+'&s_order_ymd_s='+$('#s_order_ymd_s').val()+'&s_order_ymd_e='+$('#s_order_ymd_e').val(),$('#s_job_grp').val() );
			//else setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=ACT&s_job_kind='+$('#s_job_kind').val()+'&s_svr_grp='+$('#s_svr_grp').val()+'&s_job_work='+encodeURIComponent($('#s_job_work').val())+'&s_order_ymd_s='+$('#s_order_ymd_s').val()+'&s_order_ymd_e='+$('#s_order_ymd_e').val(),$('#s_job_grp').val() );
			if($('#s_job_kind').val()=='CTM') setSelectItemList_1('<%=sContextPath %>/common.do?c=cData_ctm&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_data_center='+$('#s_data_center').val()+'&s_job_work='+encodeURIComponent($('#s_job_work').val()),$('#s_job_grp').val() );
			else setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_job_kind='+$('#s_job_kind').val()+'&s_svr_grp='+$('#s_svr_grp').val()+'&s_job_work='+encodeURIComponent($('#s_job_work').val()),$('#s_job_grp').val() );
		});
		$("#s_job_kind").trigger('change');
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getActJobList();
		});
		
		$('#ly_searchMenu_01').bind('keypress',function(e){
			if(e.keyCode==13) {
				$('#ly_searchMenu_01').hide();
				getActJobList();
			}
		});
		
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getActJobList();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$("[name='auto_reload']").on('change', function(){
			autoReload();
		});
		$('#icon_searchMenu_r').button({icons:{primary:'ui-icon-play'},text:false}).click(function(e){
			$( "#ly_searchMenu_r" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		$('#'+gridObj.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			if(eg_type=='CTM'){
				var data_center = getCellValue(gridObj,cell.row,'data_center');
				var order_ymd = getCellValue(gridObj,cell.row,'order_ymd');
				var order_id = getCellValue(gridObj,cell.row,'order_id');
				
				$('#f_tmp',top.document).empty();
				$('#f_tmp',top.document).append("<input type='hidden' id='s_data_center' name='s_data_center'  />");
				$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd'  />");
				$('#f_tmp',top.document).append("<input type='hidden' id='s_order_id' name='s_order_id'  />");
				
				$('#s_data_center',top.document).val(data_center);
				$('#s_order_ymd',top.document).val(order_ymd);
				$('#s_order_id',top.document).val(order_id);
				
				top.popActJobV_ctm();
				
			}else{
				var order_ymd = getCellValue(gridObj,cell.row,'order_ymd');
				var job_id = getCellValue(gridObj,cell.row,'job_id');
				
				$('#f_tmp',top.document).empty();
				$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd'  />");
				$('#f_tmp',top.document).append("<input type='hidden' id='job_id' name='job_id'  />");
				
				$('#s_order_ymd',top.document).val(order_ymd);
				$('#job_id',top.document).val(job_id);
				
				$('#f_tmp',top.document).append("<input type='hidden' id='s_job_kind' name='s_job_kind' />");
				$('#s_job_kind',top.document).val('<%=s_job_kind %>');
				top.popActJobS();
			}
			
			
		});	
		$('#'+gridObj.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			var order_ymd = getCellValue(gridObj,cell.row,'order_ymd');
			var job_id = getCellValue(gridObj,cell.row,'job_id');
			var ver_seq = getCellValue(gridObj,cell.row,'ver_seq');
			var run_cnt = getCellValue(gridObj,cell.row,'run_cnt');
			var job_gb = getCellValue(gridObj,cell.row,'job_gb');
			var cmd_node = getCellValue(gridObj,cell.row,'cmd_node');
			
			var data_center = getCellValue(gridObj,cell.row,'data_center');
			var order_id = getCellValue(gridObj,cell.row,'order_id');
			var act_yn = getCellValue(gridObj,cell.row,'act_yn');
			var cpu_id = getCellValue(gridObj,cell.row,'cpu_id');
			
			$('#f_tmp',top.document).empty();
			
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj);
			});
			
			$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
				if(eg_type=='CTM'){
					$('#f_tmp',top.document).empty();
					$('#f_tmp',top.document).append("<input type='hidden' id='s_data_center' name='s_data_center'  />");
					$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd'  />");
					$('#f_tmp',top.document).append("<input type='hidden' id='s_order_id' name='s_order_id'  />");
					
					$('#s_data_center',top.document).val(data_center);
					$('#s_order_ymd',top.document).val(order_ymd);
					$('#s_order_id',top.document).val(order_id);
					
					top.popActJobV_ctm();
				}else{
					$('#f_tmp',top.document).empty();
					$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd'  />");
					$('#f_tmp',top.document).append("<input type='hidden' id='job_id' name='job_id'  />");
					
					$('#s_order_ymd',top.document).val(order_ymd);
					$('#job_id',top.document).val(job_id);
					
					$('#f_tmp',top.document).append("<input type='hidden' id='s_job_kind' name='s_job_kind' />");
					$('#s_job_kind',top.document).val('<%=s_job_kind %>');
					top.popActJobS();
				}
				
			});
			$('#contextMenu_01_03').removeClass('ui-state-disabled').unbind('click').click(function(){
				if(eg_type=='CTM'){
					top.popActJobLog_ctm(data_center,order_ymd,order_id,job_id);
				}else{
					top.popActJobLog(order_ymd,job_id);
				}
				
			});
			$('#contextMenu_01_04').removeClass('ui-state-disabled').unbind('click').click(function(){
				if(eg_type=='CTM'){
					top.popActJobHis_ctm(data_center,job_id);
				}else{
					top.popActJobHis(job_id);
				}
				
			});
			$('#contextMenu_01_05').removeClass('ui-state-disabled').unbind('click').click(function(){
				if(eg_type=='CTM'){
					top.popActJobSysout_ctm(act_yn,data_center,order_ymd,order_id,run_cnt,cpu_id,job_id);
				}else{
					top.popActJobSysout(order_ymd,job_id,run_cnt,job_gb,cmd_node);
				}
				
			});
			
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
		});	
		
		$("#f_s :input").change(function() {
			$( "#btn_excel" ).hide();
		});
		
		initIme();
		
		getActJobList();
	});
	
	//검색구분 전체일때 업무그룹&작업그룹 비활성화
// 	$(function(){
// 		$('#s_job_kind').change(function(){
// 			if($("#s_job_kind").val() == "")
// 			{
// 				$("#s_job_grp").attr("disabled", true);
// 				$("#s_job_work").attr("disabled", true);
// 				/* $("#s_value").val(''); 
// 				$("#s_value").attr("disabled", true); */
// 			}
// 		else
// 			{
// 				$("#s_job_grp").removeAttr("disabled");
// 				$("#s_job_work").removeAttr("disabled");
// 				/* $("#s_value").removeAttr("disabled"); */
// 			}
// 		})
// 	})
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goExcel(){
		var f_s = document.f_s;
		
		f_s.target = "_blank";
		if($("#s_job_kind").val()=='CTM') f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_ctm_excel";
		else f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_excel"; 
		f_s.submit();
	}
	
	var eg_type = '';
	var rowsObj_t = new Array();
	var dayCnt = 0;
	
	function getActJobList(n){
		
		var order_ymd_s = parseInt($('#s_order_ymd_s').val(),10);
		var order_ymd_e = parseInt($('#s_order_ymd_e').val(),10);
		
		if(order_ymd_s>order_ymd_e){
			alert('시작일이 종료일보다 큽니다.');
			return false;
		}
		
		if(n==null){
			dayCnt = 0;
			
			try{viewProgBar(true);}catch(e){}
			$('#ly_total_cnt').html('');
			$( "#btn_excel" ).hide();
			rowsObj_t.length=0;
		}else{
			dayCnt = n;
			
			if(order_ymd_s>parseInt(getDateAddYMD($('#s_order_ymd_e').val(),0,0,(-1)*dayCnt),10)){
				
				if(rowsObj_t.length>0 && rowsObj_t.length<=100000) $( "#btn_excel" ).show(); 
				
				gridObj.rows = rowsObj_t;
				setGridRows(gridObj);
				$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj_t.length)+' ]');
				//컬럼 자동 조정 기능
				$('body').resizeAllColumns();
				
				try{viewProgBar(false);}catch(e){}
				autoReload();
				return;
			}
		}
		$('#s_order_ymd').val(getDateAddYMD($('#s_order_ymd_e').val(),0,0,(-1)*dayCnt));
		
		var url = null;
		if($("#s_job_kind").val()=='CTM'){ //
			eg_type = 'CTM';
			url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=actJobList';
		}else{
			eg_type = '';
			url = '<%=sContextPath %>/common.do?c=cData&itemType=json&itemGb=actJobList';
		}
		
		var xhr = new XHRHandler( url, f_s
				,function(){
						var json = null;
						try{
							json = $.parseJSON(this.req.responseText);
						}catch(e){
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
						}
						
						var rowsObj = new Array();
						if(json.length=='0'){
						}else{
							rowsObj = json;
							
							$.each(rowsObj,function(idx,data){
								rowsObj[idx].grid_idx = rowsObj_t.length+1;
								rowsObj[idx].row_num = rowsObj_t.length+1;
								
								rowsObj_t.push(rowsObj[idx]);
							});
						}
						
						getActJobList(++dayCnt);
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>

