<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"),("Y".equals(CommonUtil.getMessage("CTM.YN")))?"CTM":"" );
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	
	String curOrderYmd = "";
	if("CTM".equals(s_job_kind)){
		s_data_center = CommonUtil.isNull(s_data_center,CommonUtil.getMessage("CTM.GB").split(",")[0]);
		curOrderYmd = CtmEmDb.getInstance().getCtmInfo(s_data_center).getCur_order_ymd();
	}else{
		curOrderYmd = CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H"));
	}
	
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"),curOrderYmd);
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
	String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
	
	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
	
	String g_by = CommonUtil.isNull(paramMap.get("g_by"),"GRP");
	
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
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:240px;'>
							<%if(s_job_kind.equals("")){%>
								<!-- <input type='hidden' id='s_job_kind' 	name='s_job_kind' 	value='' 	/> -->
							<%}else{%>
								<input type='hidden' id='s_job_kind' 	name='s_job_kind' 	value='<%=s_job_kind %>' 	/> <!-- 메뉴별 통계 조회시 사용 -->
							<%}%> 
<%-- 							<input type='hidden' id='s_job_kind' name='s_job_kind' value='<%=s_job_kind %>' /> <!-- 메뉴별 통계 조회시 사용 --> --%>
<!-- 							<div style='float:left;padding-top:3px;width:70px;'>작업서버</div> -->
<%-- 								<input type='text' id='s_cmd_node' name='s_cmd_node' value='<%=s_cmd_node %>' style='width:160px;' /> --%>
<!-- 							<div style='clear:both;' /> -->
							<div style='float:left;padding-top:3px;width:70px;'>작업서버</div>
								<input type='text' id='sl_cmd_node' name='sl_cmd_node' value='<%=sl_cmd_node %>' style='width:160px;' />
							<div style='clear:both;' />
							
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
						</li>
					</ul>
					
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("CATEGORY.GB.15.GB.1506") %></span>
<!--사용하지 않아 주석처리	 		<select id='g_by' name='g_by'> -->
						<select id='g_by' name='g_by' style='display:none;'>
							<option value='GRP'  <%=("GRP".equals(g_by))?" selected ":"" %>  >그룹</option>
							<option value='NODE' <%=("NODE".equals(g_by))?" selected ":"" %> >서버</option>
						</select>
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
</ul>

	
<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellNoneFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		<%if(s_job_kind.equals("")){%>
			,{formatter:gridCellNoneFormatter,field:'job_kind_nm',id:'job_kind_nm',name:'구분',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
			<%}%>
	   		,{formatter:gridCellNoneFormatter,field:'job_work_nm',id:'job_work_nm',name:'업무그룹',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		<%if("NODE".equals(g_by)){%>
	   		,{formatter:gridCellNoneFormatter,field:'job_grp',id:'job_grp',name:'작업그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'서버',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		<%}else{%>
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'서버',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'job_grp',id:'job_grp',name:'작업그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		<%}%>
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cnt_total',id:'cnt_total',name:'Total',width:100,headerCssClass:'cellCenter',cssClass:'cellRight'}
	   		,{formatter:gridCellNoneFormatter,field:'cnt_wait',id:'cnt_wait',name:'Wait',width:100,headerCssClass:'cellCenter',cssClass:'cellRight'}
	   		,{formatter:gridCellNoneFormatter,field:'cnt_running',id:'cnt_running',name:'Running',width:100,headerCssClass:'cellCenter',cssClass:'cellRight'}
	   		,{formatter:gridCellNoneFormatter,field:'cnt_error',id:'cnt_error',name:'Error',width:100,headerCssClass:'cellCenter',cssClass:'cellRight'}
	   		,{formatter:gridCellNoneFormatter,field:'cnt_success',id:'cnt_success',name:'Success',width:100,headerCssClass:'cellCenter',cssClass:'cellRight'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'start_date',id:'start_date',name:'시작일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'end_date',id:'end_date',name:'종료일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'elapsed_time',id:'elapsed_time',name:'경과시간',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO'); 
		
		var icons = null;
		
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
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_grp' name='s_job_grp' style='width:120px;'></select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue_1(document.getElementById('s_job_grp'),'<%=s_job_grp %>','<%=s_job_grp %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_work' name='s_job_work' style='width:200px;' ><option value=''>::업무그룹::</option></select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue_1(document.getElementById('s_job_work'),'<%=s_job_work %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_svr_grp' name='s_svr_grp' style='width:80px;' >";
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
			String aKind[] = CommonUtil.getMessage("JOB.KIND").split(",");
			for(int i=0;i<aKind.length;i++){
				if( "CTM".equals(aKind[i]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
				
				if( !( "CTM".equals(aKind[i]) || "NORMAL".equals(aKind[i]) || aKind[i].startsWith("IPL") || "DR".equals(aKind[i]) || "CHK_N".equals(aKind[i]) || "CHK_L".equals(aKind[i]) || "CHK_C".equals(aKind[i]) ) ) continue;
			%>
			icons += "<option value='<%=aKind[i] %>' ><%=CommonUtil.getMessage("JOB.KIND."+aKind[i]) %></option>";	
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
		
		//구분 값 선택 시 자동 업무그룹 목록 변경
		$("#s_job_kind").unbind('change').change(function() {
			if($(this).val()=='CTM'){
				$('#s_svr_grp').parent().hide();
				$('#s_data_center').parent().show();
				
				$("#s_data_center").trigger('change');
			}else{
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
		icons += "기준일 : <input type='text' id='s_order_ymd' name='s_order_ymd' style='width:70px;' value='<%=s_order_ymd %>'  />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		$("#s_order_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','<%=curOrderYmd %>');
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
		$("#s_order_ymd,#s_job_work").change(function() {
			//if($('#s_job_kind').val()=='CTM') setSelectItemList_1('<%=sContextPath %>/common.do?c=cData_ctm&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=ACT&s_data_center='+$('#s_data_center').val()+'&s_job_work='+encodeURIComponent($('#s_job_work').val())+'&s_order_ymd='+$('#s_order_ymd').val(),$('#s_job_grp').val() );
			//else setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=ACT&s_job_kind='+$('#s_job_kind').val()+'&s_svr_grp='+$('#s_svr_grp').val()+'&s_job_work='+encodeURIComponent($('#s_job_work').val())+'&s_order_ymd='+$('#s_order_ymd').val(),$('#s_job_grp').val() );
			if($('#s_job_kind').val()=='CTM') setSelectItemList_1('<%=sContextPath %>/common.do?c=cData_ctm&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_data_center='+$('#s_data_center').val()+'&s_job_work='+encodeURIComponent($('#s_job_work').val()),$('#s_job_grp').val() );
			else setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_job_kind='+$('#s_job_kind').val()+'&s_svr_grp='+$('#s_svr_grp').val()+'&s_job_work='+encodeURIComponent($('#s_job_work').val()),$('#s_job_grp').val() );
		});
		$("#s_job_kind").trigger('change');
		
		$("#g_by").unbind('change').change(function() {
			goSearch();
		});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getActSvrGrpNodeGrpCntList();
		});
		
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getActSvrGrpNodeGrpCntList();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$('#ly_searchMenu_01').bind('keypress',function(e){
			if(e.keyCode==13) {
				$('#ly_searchMenu_01').hide();
				getActSvrGrpNodeGrpCntList();
			}
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
		});	
		
		getActSvrGrpNodeGrpCntList();
		
		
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
		if($("#s_job_kind").val()=='CTM') f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_ctm_excel&v_gb=TOTAL"; 
		else f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_excel&v_gb=TOTAL"; 
		f_s.submit();
	}
	
	function getActSvrGrpNodeGrpCntList(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		$( "#btn_excel" ).hide();
		
		var url = null;
		if($("#s_job_kind").val()=='CTM'){
			url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=actSvrGrpNodeGrpCntList&v_gb=TOTAL';
		}else{
			url = '<%=sContextPath %>/common.do?c=cData&itemGb=actSvrGrpNodeGrpCntList&v_gb=TOTAL';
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
							
							rowsObj[rowsObj.length-1].row_num = '';
							
							<%if("NODE".equals(g_by)){%>
							rowsObj[rowsObj.length-1].cmd_node = "<div style='text-align:right;padding-right:10px;'>전 체</div>";
					   		<%}else{%>
					   		rowsObj[rowsObj.length-1].job_grp = "<div style='text-align:right;padding-right:10px;'>전 체</div>";
					   		<%}%>
							
							items.attr('cnt',parseInt(items.attr('cnt'),10)-1);
						
							$( "#btn_excel" ).show();
						}
						
						var sTmp = '';
						var sTmp1 = '';
						$.each(rowsObj,function(idx,data){
							var job_work_nm = rowsObj[idx].job_work_nm;
							var job_grp = rowsObj[idx].job_grp;
							var cmd_node = rowsObj[idx].cmd_node;
							
							if(job_work_nm==sTmp){
							// 동일한 업무그룹 병합 표현 해제 2021.11.30 이상훈 	
							//rowsObj[idx].job_work_nm = '';
							}else{
								sTmp1 = '';
							}
							sTmp = job_work_nm;
							
							<%if("NODE".equals(g_by)){%>
							if(job_grp==sTmp1){
								// 동일한 작업그룹 병합 표현 해제
								//rowsObj[idx].job_grp = '';
							}
							sTmp1 = job_grp;
					   		<%}else{%>
					   		if(cmd_node==sTmp1){
					   			// 동일한 작업그룹 병합 표현 해제
								//rowsObj[idx].cmd_node = '';
							}
							sTmp1 = cmd_node;
					   		<%}%>
							
						});
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(items.attr('cnt'))+' ]');
						//컬럼 자동 조정 기능
						$('body').resizeAllColumns();
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	
</script>

