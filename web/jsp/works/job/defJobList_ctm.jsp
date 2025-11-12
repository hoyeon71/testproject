<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	String aGbl[] = null;
	
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
	
	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
	String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
	String sl_job_id = CommonUtil.isNull(paramMap.get("sl_job_id"));
	String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
	String sl_job_nm = CommonUtil.isNull(paramMap.get("sl_job_nm"));
	
	String s_user_nm = CommonUtil.isNull(paramMap.get("s_user_nm"));
	String s_user_cd = CommonUtil.isNull(paramMap.get("s_user_cd"));
	
	String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
	String s_cyclic_yn = CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
	String s_critical_yn = CommonUtil.isNull(paramMap.get("s_critical_yn"));
	
	String s_cal_yn = CommonUtil.isNull(paramMap.get("s_cal_yn"));
	
	String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
	
	List<CommonBean> wList = CommonUtil.getCustomCodeAndList("CTM_JOB_WORK"
																,new String[]{"s_use_yn","s_c_etc_5"}
																,new String[]{"Y",s_data_center}
															);
	CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(s_data_center);
	String curOrderYmd = ctmInfo.getCur_order_ymd();
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_job_kind' name='s_job_kind' value='<%=s_job_kind %>' />
					<input type='hidden' id='s_data_center' name='s_data_center' value='<%=s_data_center %>' />
					
					<input type='hidden' id='s_newday_time' name='s_newday_time' value='<%=ctmInfo.getNewday_time() %>' />
					 
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:240px;'>
							<div style='float:left;padding-top:3px;width:70px;'>작업ID(%)</div>
								<input type='text' id='sl_job_id' name='sl_job_id' value='<%=sl_job_id %>' class='ime_disabled' style='width:160px;' />
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>작업IDs</div>
								<textarea id='s_job_ids' name='s_job_ids' class='ime_disabled' style='width:160px;height:70px;' ><%=s_job_ids %></textarea>
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>작업명(%)</div>
								<input type='text' id='sl_job_nm' name='sl_job_nm' value='<%=sl_job_nm %>' style='width:160px;' />
							<div style='clear:both;' />
							
							<!-- div style='float:left;padding-top:3px;width:70px;'>작업서버</div>
								<input type='text' id='s_cmd_node' name='s_cmd_node' value='<%=s_cmd_node %>' style='width:160px;' />
							<div style='clear:both;' /-->
							<div style='float:left;padding-top:3px;width:70px;'>작업서버(%)</div>
								<input type='text' id='sl_cmd_node' name='sl_cmd_node' value='<%=sl_cmd_node %>' style='width:160px;' />
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>담당자(%)</div>
								<input type='text' id='s_user_nm' name='s_user_nm' value='<%=s_user_nm %>' style='width:160px;' />
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>정기/비정기</div>
								<div class='cl_radio'>
								<input type='radio' name='s_cal_yn' id='s_cal_yn_a' value='' checked /><label for='s_cal_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(",");
									aGbl = "정기,비정기".split(",");
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_cal_yn' id='s_cal_yn_"+i+"' value='"+aGb[i]+"' "+( (s_cal_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_cal_yn_"+i+"'> "+aGbl[i]+"</label>");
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
							
							<!-- div style='float:left;padding-top:3px;width:70px;'>Critical</div>
								<div class='cl_radio'>
								<input type='radio' name='s_critical_yn' id='s_critical_yn_a' value='' checked /><label for='s_critical_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_critical_yn' id='s_critical_yn_"+i+"' value='"+aGb[i]+"' "+( (s_critical_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_critical_yn_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
								</div>
							<div style='clear:both;' /-->
							
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
						</li>
					</ul>
				
					<div  id='t_<%=gridId %>' class='title_area' >
						<span>
							[<%=CommonUtil.getMessage("CTM."+s_data_center+".NM")  %>] <%=CommonUtil.getMessage("CATEGORY.GB.11.GB.1101") %>
						</span>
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
					<span id='btn_excel_in' style='display:none'>Excel Export(선행)</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<div id="dl_order" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_order' style='vertical-align:top;' >
			<div id="g_order" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_order' >작업오더</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>


<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">전체선택</a></li>
	<li id='contextMenu_01_02' ><a href="#">Selected : 작업정보</a></li>
	
	<li id='contextMenu_01_33' ><a href="#">작업 [선후행정보]</a></li>
	<li id='contextMenu_01_51' ><a href="#">작업 [Forecast]</a></li>
	
	<%if( ("99".equals(SS_USER_GB) && "Y".equals(CommonUtil.getMessage("CTM.A.ORDER_YN"))) 
			|| !"Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.U")) ){ %>
	
	<li class='ui-state-disabled'> ============== </li>
	
	<!-- li id='contextMenu_01_03' ><a href="#">Selected : 작업 [Order]</a></li-->
	<li id='contextMenu_01_04' ><a href="#">Selected : 작업 [Order]</a></li>
	<%} %>
	
</ul>

	
<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'job_work_nm',id:'job_work_nm',name:'업무그룹',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_grp',id:'job_grp',name:'작업그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_nm',id:'job_nm',name:'작업명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_class',id:'job_class',name:'등급',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		//,{formatter:gridCellNoneFormatter,field:'critical_yn',id:'critical_yn',name:'Critical',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'confirm_yn',id:'confirm_yn',name:'Confirm',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_gb_nm',id:'job_gb_nm',name:'작업구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'owner',id:'owner',name:'실행계정',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'실행명령어',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_yn',id:'cyclic_yn',name:'Cyclic',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'in_job_cnt',id:'in_job_cnt',name:'선행',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'sched_time',id:'sched_time',name:'시작시간',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		//,{formatter:gridCellNoneFormatter,field:'sched_time_to',id:'sched_time_to',name:'시작제한시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'crs_time',id:'crs_time',name:'시작한계시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'cri_time',id:'cri_time',name:'종료한계시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		//,{formatter:gridCellNoneFormatter,field:'max_time',id:'max_time',name:'수행한계시간',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'sched',id:'sched',name:'스케줄',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'담당자',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'avg_sec_nm',id:'avg_sec_nm',name:'평균수행',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'order_date',id:'order_date',name:'최종오더일시',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'ins_date',id:'ins_date',name:'등록일시',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'udt_date',id:'udt_date',name:'변경일시',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'ctm_table_id',id:'ctm_table_id',name:'ctm_table_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'ctm_job_id',id:'ctm_job_id',name:'ctm_job_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'data_center',id:'data_center',name:'data_center',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'sched_table',id:'sched_table',name:'sched_table',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd_1',id:'user_cd_1',name:'user_cd_1',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd_2',id:'user_cd_2',name:'user_cd_2',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd_3',id:'user_cd_3',name:'user_cd_3',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd',id:'job_work_user_cd',name:'job_work_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_1',id:'job_work_user_cd_1',name:'job_work_user_cd_1',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_2',id:'job_work_user_cd_2',name:'job_work_user_cd_2',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_work_user_cd_3',id:'job_work_user_cd_3',name:'job_work_user_cd_3',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'doc_cd',id:'doc_cd',name:'doc_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		
		viewGrid_1(gridObj,'ly_'+gridObj.id);
		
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
		icons += "<select id='s_job_class' name='s_job_class' ><option value=''>::등급::</option><option value='M'><%=CommonUtil.getMessage("JOB.MAIN.NM") %></option>";
		<%if( CommonUtil.toArrayList(CommonUtil.getMessage("CUSTOM.CODE.GB").split(",")).contains("JOB_MAIN_01") ){ %>
		icons += "<option value='M_01'><%=CommonUtil.getMessage("JOB.MAIN_01.NM") %></option>";
		<%} %>
		<%if( CommonUtil.toArrayList(CommonUtil.getMessage("CUSTOM.CODE.GB").split(",")).contains("JOB_MAIN_02") ){ %>
		icons += "<option value='M_02'><%=CommonUtil.getMessage("JOB.MAIN_02.NM") %></option>";
		<%} %>
		<%
		aGb = CommonUtil.getMessage("JOB.CLASS").split(",");
		for(int i=0;i<aGb.length;i++){
		%>	
			//icons += "<option value='<%=aGb[i] %>'><%=aGb[i] %></option>";
		<%}%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_job_class'),'<%=s_job_class %>');
		
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_user_cd' name='s_user_cd' ><option value=''>전체</option>";
		icons += "<option value='<%=SS_USER_CD %>' >담당</option>";
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_user_cd'),'<%=s_user_cd %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_grp' name='s_job_grp' style='width:120px;'></select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue_1(document.getElementById('s_job_grp'),'<%=s_job_grp %>','<%=s_job_grp %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_work' name='s_job_work' style='width:200px;'><option value=''  >:: 업무그룹 ::</option>";
<%
		for(int i=0;i<wList.size();i++){
%>
		icons += "<option value='<%=CommonUtil.isNull(wList.get(i).getC_cd()) %>' >[<%=CommonUtil.isNull(wList.get(i).getC_cd()) %>] <%=CommonUtil.isNull(wList.get(i).getC_nm()) %></option>";	
<%
		}	
%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_job_work'),'<%=s_job_work %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "Forecast : <input type='text' id='s_order_ymd' name='s_order_ymd' style='width:70px;' value='<%=s_order_ymd %>' />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		$("#s_order_ymd").addClass("ime_disabled").addClass("mask-pint").attr("maxlength","8").keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;});
		$("#s_order_ymd").unbind('click').click(function() {
			dpCalMinMax(this.id,'yymmdd','<%=CommonUtil.getDateAddYMD(curOrderYmd,0,0,1) %>','<%=CommonUtil.getDateAddYMD(curOrderYmd,0,0,Integer.parseInt(CommonUtil.getMessage("CTM.EM.FORECAST.DAY"))) %>');
		});
		
		$("#s_job_work").unbind('change').change(function() {
			setSelectItemList_1('<%=sContextPath %>/common.do?c=cData_ctm&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_data_center='+$('#s_data_center').val()+'&s_job_work='+encodeURIComponent($(this).val()),$('#s_job_grp').val() );
		});
		$("#s_job_work").trigger('change');
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getDefJobList();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getDefJobList();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			
			if($('#dl_order').data('dialog') !=null 
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_order *')){
				try{dlClose('dl_order');}catch(e){}
			}
		}).contextmenu(function(e){
			if($('#dl_order').data('dialog') !=null 
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_order *')){
				try{dlClose('dl_order');}catch(e){}
			}
		});
		
		$('#'+gridObj.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var ctm_table_id = getCellValue(gridObj,cell.row,'ctm_table_id');
			var ctm_job_id = getCellValue(gridObj,cell.row,'ctm_job_id');
			
			$('#f_tmp',top.document).empty();
			$('#f_tmp',top.document).append("<input type='hidden' id='s_ctm_table_id' name='s_ctm_table_id'/><input type='hidden' id='s_ctm_job_id' name='s_ctm_job_id'/>");
			
			$('#s_ctm_table_id',top.document).val(ctm_table_id);
			$('#s_ctm_job_id',top.document).val(ctm_job_id);
			
			top.popDefJobV_ctm('<%=s_job_kind %>','<%=CommonUtil.getMessage("JOB.KIND."+s_job_kind) %>','<%=s_data_center %>');
			
		});	
		$('#'+gridObj.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var data_center = getCellValue(gridObj,cell.row,'data_center');
			var sched_table = getCellValue(gridObj,cell.row,'sched_table');
			var job_id = getCellValue(gridObj,cell.row,'job_id');
			
			var ctm_table_id = getCellValue(gridObj,cell.row,'ctm_table_id');
			var ctm_job_id = getCellValue(gridObj,cell.row,'ctm_job_id');
			
			$('#f_tmp',top.document).empty();
			
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj);
			});
			
			$('#contextMenu_01_51').removeClass('ui-state-disabled').unbind('click').click(function(){
				$('#f_tmp',top.document).empty();
				$('#f_tmp',top.document).append("<input type='hidden' id='s_data_center' name='s_data_center' />");
				$('#f_tmp',top.document).append("<input type='hidden' id='s_sched_table' name='s_sched_table' />");
				$('#f_tmp',top.document).append("<input type='hidden' id='s_job_name' name='s_job_name' />");
				
				$('#s_data_center',top.document).val(data_center);
				$('#s_sched_table',top.document).val(sched_table);
				$('#s_job_name',top.document).val(job_id);
				top.popDefJobForecast_ctm();
			});
			
			$('#contextMenu_01_33').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popLkJob_ctm(data_center,job_id,ctm_table_id,ctm_job_id);
			});
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					$('#f_tmp',top.document).empty();
					$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
					var sTmp = '';
					for(var i=0;i<aSelRow.length;i++){
						sTmp += "\n"+getCellValue(gridObj,aSelRow[i],'job_id');	
						$('#s_job_ids',top.document).val(sTmp);
					}
					
					top.popDefJobV_ctm('<%=s_job_kind %>','<%=CommonUtil.getMessage("JOB.KIND."+s_job_kind) %>','<%=s_data_center %>');
					
				});
				
				$('#contextMenu_01_03').removeClass('ui-state-disabled').unbind('click').click(function(){
					var aHtml = [];
					for(var i=0;i<aSelRow.length;i++){
						var sched_table = getCellValue(gridObj,aSelRow[i],'sched_table');
						var job_id = getCellValue(gridObj,aSelRow[i],'job_id');
						
						var user_cd = getCellValue(gridObj,aSelRow[i],'user_cd');
						var user_cd_1 = getCellValue(gridObj,aSelRow[i],'user_cd_1');
						var user_cd_2 = getCellValue(gridObj,aSelRow[i],'user_cd_2');
						var user_cd_3 = getCellValue(gridObj,aSelRow[i],'user_cd_3');
						
						var job_work_user_cd = getCellValue(gridObj,aSelRow[i],'job_work_user_cd');
						var job_work_user_cd_1 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_1');
						var job_work_user_cd_2 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_2');
						var job_work_user_cd_3 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_3');
						
						<%
						if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 && '"+SS_USER_CD+"'!=job_work_user_cd && '"+SS_USER_CD+"'!=job_work_user_cd_1 && '"+SS_USER_CD+"'!=job_work_user_cd_2 && '"+SS_USER_CD+"'!=job_work_user_cd_3 ) continue;");
						//if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 ) continue;");
						%>
						
						aHtml.push("<input type='text' name='job_name' value='"+job_id+"' />");
						aHtml.push("<input type='text' name='sched_table' value='"+sched_table+"' />");
					}
					$('#hid_inputs').html(aHtml.join(''));
					
					if(aHtml.length<1){
						alert('<%=CommonUtil.getMessage("ERROR.45") %>');
						return false;
					}
					
					if(confirm('선택된 작업중 권한이 있는 작업만 [Order] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')){
						goJobAct('job_order');
					}
				});
				
				$('#contextMenu_01_04').removeClass('ui-state-disabled').unbind('click').click(function(){
					var gridObj_s = {
						id : "g_order"
						,colModel:[
							{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'기준일',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
							,{formatter:gridCellNoneFormatter,field:'hold_yn',id:'hold_yn',name:'Hold',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
							
							,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
						]
						,rows:[]
						,vscroll:false
					};
					
					$('#'+gridObj_s.id).width(300);
					viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
					
					var rowsObj = new Array();
					rowsObj.push({
						grid_idx:0
						
						,order_ymd:"<div class='gridInput_area' ><input type='text' id='order_ymd' class='ime_readonly' value='<%=curOrderYmd %>' style='width:100%;' /></div>"
						,hold_yn:"<div class='gridInput_area' ><select id='hold_yn' style='width:100%;'><option value='Y' >Y</option><option value='N' >N</option></select></div>"
					});
					gridObj_s.rows = rowsObj;
					setGridRows(gridObj_s);
					
					$("#order_ymd").unbind('click').click(function() {
						dpCal(this.id,'yymmdd');
					});
					initIme();
					
					dlPop01('dl_order','작업 [Order]',220,120,false);
					
					$( "#btn_order" ).button().unbind('click').click(function(){
						var aHtml = [];
						aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
						for(var i=0;i<aSelRow.length;i++){
							var sched_table = getCellValue(gridObj,aSelRow[i],'sched_table');
							var job_id = getCellValue(gridObj,aSelRow[i],'job_id');
							
							var user_cd = getCellValue(gridObj,aSelRow[i],'user_cd');
							var user_cd_1 = getCellValue(gridObj,aSelRow[i],'user_cd_1');
							var user_cd_2 = getCellValue(gridObj,aSelRow[i],'user_cd_2');
							var user_cd_3 = getCellValue(gridObj,aSelRow[i],'user_cd_3');
							
							var job_work_user_cd = getCellValue(gridObj,aSelRow[i],'job_work_user_cd');
							var job_work_user_cd_1 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_1');
							var job_work_user_cd_2 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_2');
							var job_work_user_cd_3 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_3');
							
							<%
							if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 && '"+SS_USER_CD+"'!=job_work_user_cd && '"+SS_USER_CD+"'!=job_work_user_cd_1 && '"+SS_USER_CD+"'!=job_work_user_cd_2 && '"+SS_USER_CD+"'!=job_work_user_cd_3 ) continue;");
							//if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 ) continue;");
							%>
							
							aHtml.push("<input type='text' name='job_name' value='"+job_id+"' />");
							aHtml.push("<input type='text' name='sched_table' value='"+sched_table+"' />");
						}
						$('#hid_inputs').html(aHtml.join(''));
						
						if(aHtml.length<1){
							alert('<%=CommonUtil.getMessage("ERROR.45") %>');
							return false;
						}
						
						if(confirm('선택된 작업중 권한이 있는 작업만 [Order] 됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')){
							goJobAct('job_order');
						}
					});
					
				});
				
				
				for(var i=0;i<aSelRow.length;i++){
					
					var user_cd = getCellValue(gridObj,aSelRow[i],'user_cd');
					var user_cd_1 = getCellValue(gridObj,aSelRow[i],'user_cd_1');
					var user_cd_2 = getCellValue(gridObj,aSelRow[i],'user_cd_2');
					var user_cd_3 = getCellValue(gridObj,aSelRow[i],'user_cd_3');
					
					var job_work_user_cd = getCellValue(gridObj,aSelRow[i],'job_work_user_cd');
					var job_work_user_cd_1 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_1');
					var job_work_user_cd_2 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_2');
					var job_work_user_cd_3 = getCellValue(gridObj,aSelRow[i],'job_work_user_cd_3');
					
					var ss_user_cd = '<%=SS_USER_CD %>';
					<%if(!"99".equals(SS_USER_GB)){ %>
					if( ss_user_cd!=user_cd && ss_user_cd!=user_cd_1 && ss_user_cd!=user_cd_2 && ss_user_cd!=user_cd_3 ){
						if( ss_user_cd!=job_work_user_cd && ss_user_cd!=job_work_user_cd_1 && ss_user_cd!=job_work_user_cd_2 && ss_user_cd!=job_work_user_cd_3 ){
							$('#contextMenu_01_03,#contextMenu_01_04').addClass('ui-state-disabled').unbind('click');
						}
						
					}
					<%}%>
					
				}
				
			}else{
				$('#contextMenu_01_02,#contextMenu_01_03,#contextMenu_01_04').addClass('ui-state-disabled').unbind('click');
			}
			
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		
		<%//if(!"".equals(s_job_work)){%>
		getDefJobList();
		<%//}%>
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
		});
		$( "#btn_excel_in" ).button().unbind('click').click(function(){
			goExcel_in();
		});
	});
	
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
	
	function goExcel_in(){
		var f_s = document.f_s;
		
		f_s.target = "_blank";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_excel_in"; 
		f_s.submit();
	}
	
	function goJobAct(flag){
		
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		if(flag=='job_order') f.action = "<%=sContextPath %>/works.do?c=c1101_ctm_act&data_center=<%=s_data_center %>&flag="+flag+"&order_ymd="+$('#order_ymd').val()+"&hold_yn="+$('#hold_yn').val();
		else f.action = "<%=sContextPath %>/works.do?c=c1101_ctm_act&data_center=<%=s_data_center %>&flag="+flag; 
		f.submit();
	}
	
	function getDefJobList(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		$( "#btn_excel,#btn_excel_in" ).hide();
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&apply_gb=CTM&itemType=json&itemGb=defJobList';
		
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
						
						$( "#btn_excel,#btn_excel_in" ).show();
					}
					
					gridObj.rows = rowsObj;
					setGridRows(gridObj);
					$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
		
</script>

