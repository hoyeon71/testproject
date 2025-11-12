<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String layout = CommonUtil.isNull(paramMap.get("layout"));
	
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
	
	List<CommonBean> wList = CommonUtil.getCustomCodeAndList("CTM_JOB_WORK"
												,new String[]{"s_use_yn","s_c_etc_5"}
												,new String[]{"Y",s_data_center}
											);
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='layout' name='layout' value='<%=layout %>' />
				
					<input type='hidden' id='s_job_kind' name='s_job_kind' value='<%=s_job_kind %>' />
					<input type='hidden' id='s_data_center' name='s_data_center' value='<%=s_data_center %>' />
					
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
							
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
						</li>
					</ul>
				
					<div  id='t_<%=gridId %>' class='title_area' >
						<span>
							[<%=CommonUtil.getMessage("CTM."+s_data_center+".NM")  %>] <%=CommonUtil.getMessage("CATEGORY.GB.11.GB.1102") %>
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
					
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>저장</span>
					<span id='btn_udt_s' style='display:none'>선택저장</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">전체선택</a></li>
	
</ul>

	
<script>
	var headerObj = new Array();
	headerObj.push({name:"",id_s:'row_num',id_e:'cmd_node'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='udt_yn_s' name='udt_yn' class='cl_s'><option value='N' >N</option><option value='Y' >Y</option></select> <input type='hidden' id='user_cd_s' name='user_cd' class='cl_s'><input type='text' id='user_nm_s' name='user_nm' style='width:100px;' class='cl_s' ></div>",id_s:'user_nm',id_e:'user_nm'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='sms_yn_s' name='sms_yn' style='width:100%;' class='cl_s'><option value='Y' >Y</option><option value='N' >N</option></select></div>",id_s:'sms_yn',id_e:'sms_yn'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='email_yn_s' name='email_yn' style='width:100%;' class='cl_s'><option value='Y' >Y</option><option value='N' >N</option></select></div>",id_s:'email_yn',id_e:'email_yn'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='msg_yn_s' name='msg_yn' style='width:100%;' class='cl_s'><option value='Y' >Y</option><option value='N' >N</option></select></div>",id_s:'msg_yn',id_e:'msg_yn'});
	
	headerObj.push({name:"<div class='gridInput_area' ><select id='udt_yn_1_s' name='udt_yn_1' class='cl_s'><option value='N' >N</option><option value='Y' >Y</option></select> <input type='hidden' id='user_cd_1_s' name='user_cd_1' class='cl_s'><input type='text' id='user_nm_1_s' name='user_nm_1' style='width:100px;' class='cl_s' ></div>",id_s:'user_nm_1',id_e:'user_nm_1'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='sms_yn_1_s' name='sms_yn_1' style='width:100%;' class='cl_s'><option value='N' >N</option><option value='Y' >Y</option></select></div>",id_s:'sms_yn_1',id_e:'sms_yn_1'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='email_yn_1_s' name='email_yn_1' style='width:100%;' class='cl_s'><option value='N' >N</option><option value='Y' >Y</option></select></div>",id_s:'email_yn_1',id_e:'email_yn_1'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='msg_yn_1_s' name='msg_yn_1' style='width:100%;' class='cl_s'><option value='N' >N</option><option value='Y' >Y</option></select></div>",id_s:'msg_yn_1',id_e:'msg_yn_1'});
	
	headerObj.push({name:"<div class='gridInput_area' ><select id='udt_yn_2_s' name='udt_yn_2' class='cl_s'><option value='N' >N</option><option value='Y' >Y</option></select> <input type='hidden' id='user_cd_2_s' name='user_cd_2' class='cl_s'><input type='text' id='user_nm_2_s' name='user_nm_2' style='width:100px;' class='cl_s' ></div>",id_s:'user_nm_2',id_e:'user_nm_2'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='sms_yn_2_s' name='sms_yn_2' style='width:100%;' class='cl_s'><option value='N' >N</option><option value='Y' >Y</option></select></div>",id_s:'sms_yn_2',id_e:'sms_yn_2'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='email_yn_2_s' name='email_yn_2' style='width:100%;' class='cl_s'><option value='N' >N</option><option value='Y' >Y</option></select></div>",id_s:'email_yn_2',id_e:'email_yn_2'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='msg_yn_2_s' name='msg_yn_2' style='width:100%;' class='cl_s'><option value='N' >N</option><option value='Y' >Y</option></select></div>",id_s:'msg_yn_2',id_e:'msg_yn_2'});
	
	headerObj.push({name:"<div class='gridInput_area' ><select id='udt_yn_3_s' name='udt_yn_3' class='cl_s'><option value='N' >N</option><option value='Y' >Y</option></select> <input type='hidden' id='user_cd_3_s' name='user_cd_3' class='cl_s'><input type='text' id='user_nm_3_s' name='user_nm_3' style='width:100px;' class='cl_s' ></div>",id_s:'user_nm_3',id_e:'user_nm_3'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='sms_yn_3_s' name='sms_yn_3' style='width:100%;' class='cl_s'><option value='N' >N</option><option value='Y' >Y</option></select></div>",id_s:'sms_yn_3',id_e:'sms_yn_3'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='email_yn_3_s' name='email_yn_3' style='width:100%;' class='cl_s'><option value='N' >N</option><option value='Y' >Y</option></select></div>",id_s:'email_yn_3',id_e:'email_yn_3'});
	headerObj.push({name:"<div class='gridInput_area' ><select id='msg_yn_3_s' name='msg_yn_3' style='width:100%;' class='cl_s'><option value='N' >N</option><option value='Y' >Y</option></select></div>",id_s:'msg_yn_3',id_e:'msg_yn_3'});
	
	
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'appl_name',id:'appl_name',name:'업무그룹',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'group_name',id:'group_name',name:'작업그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_nm',id:'job_nm',name:'작업명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'<%=CommonUtil.getMessage("JOB.USER.TITLE.0") %>',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%if("Y".equals(CommonUtil.getMessage("SITE.ALERT.SMS.YN"))){%>
	   		,{formatter:gridCellNoneFormatter,field:'sms_yn',id:'sms_yn',name:'SMS',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}%>
	   		<%if("Y".equals(CommonUtil.getMessage("SITE.ALERT.MSG.YN"))){%>
	   		,{formatter:gridCellNoneFormatter,field:'msg_yn',id:'msg_yn',name:'MSG',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}%>
	   		<%if("Y".equals(CommonUtil.getMessage("SITE.ALERT.EMAIL.YN"))){%>
	   		,{formatter:gridCellNoneFormatter,field:'email_yn',id:'email_yn',name:'EMAIL',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}%>
	   		
	   		,{formatter:gridCellNoneFormatter,field:'user_nm_1',id:'user_nm_1',name:'<%=CommonUtil.getMessage("JOB.USER.TITLE.1") %>',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		<%if("Y".equals(CommonUtil.getMessage("SITE.ALERT.SMS.YN"))){%>
	   		,{formatter:gridCellNoneFormatter,field:'sms_yn_1',id:'sms_yn_1',name:'SMS',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}%>
	   		<%if("Y".equals(CommonUtil.getMessage("SITE.ALERT.MSG.YN"))){%>
	   		,{formatter:gridCellNoneFormatter,field:'msg_yn_1',id:'msg_yn_1',name:'MSG',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}%>
	   		<%if("Y".equals(CommonUtil.getMessage("SITE.ALERT.EMAIL.YN"))){%>
	   		,{formatter:gridCellNoneFormatter,field:'email_yn_1',id:'email_yn_1',name:'EMAIL',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}%>
	   		
	   		,{formatter:gridCellNoneFormatter,field:'user_nm_2',id:'user_nm_2',name:'<%=CommonUtil.getMessage("JOB.USER.TITLE.2") %>',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		<%if("Y".equals(CommonUtil.getMessage("SITE.ALERT.SMS.YN"))){%>
	   		,{formatter:gridCellNoneFormatter,field:'sms_yn_2',id:'sms_yn_2',name:'SMS',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}%>
	   		<%if("Y".equals(CommonUtil.getMessage("SITE.ALERT.MSG.YN"))){%>
	   		,{formatter:gridCellNoneFormatter,field:'msg_yn_2',id:'msg_yn_2',name:'MSG',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}%>
	   		<%if("Y".equals(CommonUtil.getMessage("SITE.ALERT.EMAIL.YN"))){%>
	   		,{formatter:gridCellNoneFormatter,field:'email_yn_2',id:'email_yn_2',name:'EMAIL',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}%>
	   		
	   		,{formatter:gridCellNoneFormatter,field:'user_nm_3',id:'user_nm_3',name:'<%=CommonUtil.getMessage("JOB.USER.TITLE.3") %>',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		<%if("Y".equals(CommonUtil.getMessage("SITE.ALERT.SMS.YN"))){%>
	   		,{formatter:gridCellNoneFormatter,field:'sms_yn_3',id:'sms_yn_3',name:'SMS',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}%>
	   		<%if("Y".equals(CommonUtil.getMessage("SITE.ALERT.MSG.YN"))){%>
	   		,{formatter:gridCellNoneFormatter,field:'msg_yn_3',id:'msg_yn_3',name:'MSG',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}%>
	   		<%if("Y".equals(CommonUtil.getMessage("SITE.ALERT.EMAIL.YN"))){%>
	   		,{formatter:gridCellNoneFormatter,field:'email_yn_3',id:'email_yn_3',name:'EMAIL',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}%>
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd_1',id:'user_cd_1',name:'user_cd_1',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd_2',id:'user_cd_2',name:'user_cd_2',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd_3',id:'user_cd_3',name:'user_cd_3',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		<%if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.SMS.YN"))){%>
	   		,{formatter:gridCellNoneFormatter,field:'sms_yn',id:'sms_yn',name:'SMS',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'sms_yn_1',id:'sms_yn_1',name:'SMS',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'sms_yn_2',id:'sms_yn_2',name:'SMS',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'sms_yn_3',id:'sms_yn_3',name:'SMS',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}%>
	   		<%if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.MSG.YN"))){%>
	   		,{formatter:gridCellNoneFormatter,field:'msg_yn',id:'msg_yn',name:'MSG',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'msg_yn_1',id:'msg_yn_1',name:'MSG',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'msg_yn_2',id:'msg_yn_2',name:'MSG',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'msg_yn_3',id:'msg_yn_3',name:'MSG',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}%>
	   		<%if(!"Y".equals(CommonUtil.getMessage("SITE.ALERT.EMAIL.YN"))){%>
	   		,{formatter:gridCellNoneFormatter,field:'email_yn',id:'email_yn',name:'EMAIL',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'email_yn_1',id:'email_yn_1',name:'EMAIL',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'email_yn_2',id:'email_yn_2',name:'EMAIL',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'email_yn_3',id:'email_yn_3',name:'EMAIL',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}%>
	   	]
		,rows:[]
		,headerRowHeight:27
		,colspan:headerObj
		,grid_idx:0
		,udt_row_org:{}
		,udtIdx:-1
		,selectedIdx:-1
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
		}).contextmenu(function(e){
			
		});
		
		$('.cl_s').focusin(function(e){
			clearModify();
			
			initIme();
		});
		
		$('#'+gridObj.id).data('grid').onSelectedRowsChanged.subscribe(function (e, args) {
			
			var job_id='';
			var grid_idx='';
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			
			if(aSelRow.length>0){
				job_id = getCellValue(gridObj,aSelRow[0],'job_id');
				grid_idx = getCellValue(gridObj,aSelRow[0],'grid_idx');
				
				if(gridObj.selectedIdx==aSelRow[0]) return false;
				
				gridObj.selectedIdx = aSelRow[0];
				clearModify();
				
				initIme();
			}
			
			initIme();
		});
		$('#'+gridObj.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var user_cd = getCellValue(gridObj,cell.row,'user_cd');
			var user_cd_1 = getCellValue(gridObj,cell.row,'user_cd_1');
			var user_cd_2 = getCellValue(gridObj,cell.row,'user_cd_2');
			var user_cd_3 = getCellValue(gridObj,cell.row,'user_cd_3');
			<%
				if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 ) return false;");
			%>
			
			if(gridObj.udtIdx==cell.row) return false;
			
			gridObj.udtIdx = cell.row;
			gridObj.udt_row_org = $.extend(true,{},gridObj.rows[gridObj.udtIdx]);
			
			var grid_idx = getCellValue(gridObj,gridObj.udtIdx,'grid_idx');
			
			var job_id = getCellValue(gridObj,gridObj.udtIdx,'job_id');
			var ver_seq = getCellValue(gridObj,gridObj.udtIdx,'ver_seq');
			
			var user_nm = getCellValue(gridObj,gridObj.udtIdx,'user_nm');
			var sms_yn = getCellValue(gridObj,gridObj.udtIdx,'sms_yn');
			var email_yn = getCellValue(gridObj,gridObj.udtIdx,'email_yn');
			var msg_yn = getCellValue(gridObj,gridObj.udtIdx,'msg_yn');
			
			var user_nm_1 = getCellValue(gridObj,gridObj.udtIdx,'user_nm_1');
			var sms_yn_1 = getCellValue(gridObj,gridObj.udtIdx,'sms_yn_1');
			var email_yn_1 = getCellValue(gridObj,gridObj.udtIdx,'email_yn_1');
			var msg_yn_1 = getCellValue(gridObj,gridObj.udtIdx,'msg_yn_1');
			
			var user_nm_2 = getCellValue(gridObj,gridObj.udtIdx,'user_nm_2');
			var sms_yn_2 = getCellValue(gridObj,gridObj.udtIdx,'sms_yn_2');
			var email_yn_2 = getCellValue(gridObj,gridObj.udtIdx,'email_yn_2');
			var msg_yn_2 = getCellValue(gridObj,gridObj.udtIdx,'msg_yn_2');
			
			var user_nm_3 = getCellValue(gridObj,gridObj.udtIdx,'user_nm_3');
			var sms_yn_3 = getCellValue(gridObj,gridObj.udtIdx,'sms_yn_3');
			var email_yn_3 = getCellValue(gridObj,gridObj.udtIdx,'email_yn_3');
			var msg_yn_3 = getCellValue(gridObj,gridObj.udtIdx,'msg_yn_3');
			
			setCellValue(gridObj,gridObj.udtIdx,'user_nm',"<div class='gridInput_area' ><input type='hidden' id='user_cd' name='user_cd' ><input type='text' id='user_nm' name='user_nm' style='width:100%;'></div>");
			setCellValue(gridObj,gridObj.udtIdx,'sms_yn',"<select id='sms_yn' name='sms_yn' ><%aGb = "N,Y".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>");
			setCellValue(gridObj,gridObj.udtIdx,'email_yn',"<select id='email_yn' name='email_yn' ><%aGb = "N,Y".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>");
			setCellValue(gridObj,gridObj.udtIdx,'msg_yn',"<select id='msg_yn' name='msg_yn' ><%aGb = "N,Y".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>");
			
			setCellValue(gridObj,gridObj.udtIdx,'user_nm_1',"<div class='gridInput_area' ><input type='hidden' id='user_cd_1' name='user_cd_1' ><input type='text' id='user_nm_1' name='user_nm_1' style='width:100%;'></div>");
			setCellValue(gridObj,gridObj.udtIdx,'sms_yn_1',"<select id='sms_yn_1' name='sms_yn_1' ><%aGb = "N,Y".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>");
			setCellValue(gridObj,gridObj.udtIdx,'email_yn_1',"<select id='email_yn_1' name='email_yn_1' ><%aGb = "N,Y".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>");
			setCellValue(gridObj,gridObj.udtIdx,'msg_yn_1',"<select id='msg_yn_1' name='msg_yn_1' ><%aGb = "N,Y".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>");
			
			setCellValue(gridObj,gridObj.udtIdx,'user_nm_2',"<div class='gridInput_area' ><input type='hidden' id='user_cd_2' name='user_cd_2' ><input type='text' id='user_nm_2' name='user_nm_2' style='width:100%;'></div>");
			setCellValue(gridObj,gridObj.udtIdx,'sms_yn_2',"<select id='sms_yn_2' name='sms_yn_2' ><%aGb = "N,Y".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>");
			setCellValue(gridObj,gridObj.udtIdx,'email_yn_2',"<select id='email_yn_2' name='email_yn_2' ><%aGb = "N,Y".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>");
			setCellValue(gridObj,gridObj.udtIdx,'msg_yn_2',"<select id='msg_yn_2' name='msg_yn_2' ><%aGb = "N,Y".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>");
			
			setCellValue(gridObj,gridObj.udtIdx,'user_nm_3',"<div class='gridInput_area' ><input type='hidden' id='user_cd_3' name='user_cd_3' ><input type='text' id='user_nm_3' name='user_nm_3' style='width:100%;'></div>");
			setCellValue(gridObj,gridObj.udtIdx,'sms_yn_3',"<select id='sms_yn_3' name='sms_yn_3' ><%aGb = "N,Y".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>");
			setCellValue(gridObj,gridObj.udtIdx,'email_yn_3',"<select id='email_yn_3' name='email_yn_3' ><%aGb = "N,Y".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>");
			setCellValue(gridObj,gridObj.udtIdx,'msg_yn_3',"<select id='msg_yn_3' name='msg_yn_3' ><%aGb = "N,Y".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%></select>");
			
			setCellValueRowEnd(gridObj,gridObj.udtIdx);
			
			$('#user_cd').val(user_cd);
			$('#user_nm').val(user_nm);
			setSelectedValue(document.getElementById('sms_yn'),sms_yn);
			setSelectedValue(document.getElementById('email_yn'),email_yn);
			setSelectedValue(document.getElementById('msg_yn'),msg_yn);
			
			$('#user_cd_1').val(user_cd_1);
			$('#user_nm_1').val(user_nm_1);
			setSelectedValue(document.getElementById('sms_yn_1'),sms_yn_1);
			setSelectedValue(document.getElementById('email_yn_1'),email_yn_1);
			setSelectedValue(document.getElementById('msg_yn_1'),msg_yn_1);
			
			$('#user_cd_2').val(user_cd_2);
			$('#user_nm_2').val(user_nm_2);
			setSelectedValue(document.getElementById('sms_yn_2'),sms_yn_2);
			setSelectedValue(document.getElementById('email_yn_2'),email_yn_2);
			setSelectedValue(document.getElementById('msg_yn_2'),msg_yn_2);
			
			$('#user_cd_3').val(user_cd_3);
			$('#user_nm_3').val(user_nm_3);
			setSelectedValue(document.getElementById('sms_yn_3'),sms_yn_3);
			setSelectedValue(document.getElementById('email_yn_3'),email_yn_3);
			setSelectedValue(document.getElementById('msg_yn_3'),msg_yn_3);
			
			
			$('#user_nm').unbind('keypress').keypress(function(e){
				if(e.keyCode==13 && trim($(this).val())!=''){
					getUserList($(this).val(),'');
				}
			}).unbind('keyup').keyup(function(e){
				if($('#user_cd').val()!='' && $(this).data('sel_v') != $(this).val()){
					$('#user_cd').val('');
					$(this).removeClass('input_complete');
				}
			});
			
			$('#user_nm_1').unbind('keypress').keypress(function(e){
				if(e.keyCode==13 && trim($(this).val())!=''){
					getUserList($(this).val(),'_1');
				}
			}).unbind('keyup').keyup(function(e){
				if($('#user_cd_1').val()!='' && $(this).data('sel_v') != $(this).val()){
					$('#user_cd_1').val('');
					$(this).removeClass('input_complete');
				}
			});
			
			$('#user_nm_2').unbind('keypress').keypress(function(e){
				if(e.keyCode==13 && trim($(this).val())!=''){
					getUserList($(this).val(),'_2');
				}
			}).unbind('keyup').keyup(function(e){
				if($('#user_cd_2').val()!='' && $(this).data('sel_v') != $(this).val()){
					$('#user_cd_2').val('');
					$(this).removeClass('input_complete');
				}
			});
			
			$('#user_nm_3').unbind('keypress').keypress(function(e){
				if(e.keyCode==13 && trim($(this).val())!=''){
					getUserList($(this).val(),'_3');
				}
			}).unbind('keyup').keyup(function(e){
				if($('#user_cd_3').val()!='' && $(this).data('sel_v') != $(this).val()){
					$('#user_cd_3').val('');
					$(this).removeClass('input_complete');
				}
			});
			
			var aHtml = [];
			aHtml.push("<input type='hidden' name='data_center' value='<%=s_data_center %>' />");
			aHtml.push("<input type='hidden' name='job_name' value='"+job_id+"' />");
			aHtml.push("<input type='hidden' name='ver_seq' value='"+ver_seq+"' />");
			
			aHtml.push("<input type='hidden' name='udt_yn' value='Y' />");
			aHtml.push("<input type='hidden' name='udt_yn_1' value='Y' />");
			aHtml.push("<input type='hidden' name='udt_yn_2' value='Y' />");
			aHtml.push("<input type='hidden' name='udt_yn_3' value='Y' />");
			$('#hid_inputs').html(aHtml.join(''));
			
			$( "#btn_cancel,#btn_udt" ).show();
			$( "#btn_udt_s" ).hide();
			
			$('.cl_s').prop('disabled',true);
			
			<%if(!"99".equals(SS_USER_GB)){%>
			$("select[name^='sms_yn']").prop('readonly',true);
			$("select[name^='msg_yn']").prop('readonly',true);
			$("select[name^='email_yn']").prop('readonly',true);
			<%}%>
			
			initIme();
			
			gridObj.sortOff='Y';
		});	
		$('#'+gridObj.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			var job_id = getCellValue(gridObj,cell.row,'job_id');
			var ver_seq = getCellValue(gridObj,cell.row,'ver_seq');
		
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj);
			});
			
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			gridObj.selectedIdx = -1;
			setGridSelectedRow(gridObj,aSelRow[0]);
		});
		$( "#btn_udt" ).button().unbind('click').click(function(){
			
			if( $('#user_cd').val()=='' ){
				alert('<%=CommonUtil.getMessage("ERROR.11") %> (<%=CommonUtil.getMessage("JOB.USER.TITLE.0") %>)');
				$('#user_nm').focus();
				return false;
			}
			if( $('#user_nm_1').val()!='' && $('#user_cd_1').val()=='' ){
				alert('<%=CommonUtil.getMessage("ERROR.11") %> (<%=CommonUtil.getMessage("JOB.USER.TITLE.1") %>)');
				$('#user_nm_1').focus();
				return false;
			}
			if( $('#user_nm_2').val()!='' && $('#user_cd_2').val()=='' ){
				alert('<%=CommonUtil.getMessage("ERROR.11") %> (<%=CommonUtil.getMessage("JOB.USER.TITLE.2") %>)');
				$('#user_nm_2').focus();
				return false;
			}
			if( $('#user_nm_3').val()!='' && $('#user_cd_3').val()=='' ){
				alert('<%=CommonUtil.getMessage("ERROR.11") %> (<%=CommonUtil.getMessage("JOB.USER.TITLE.3") %>)');
				$('#user_nm_3').focus();
				return false;
			}
			
			goPrc('job_udt_user');
		});
		
		$( "#btn_udt_s" ).button().unbind('click').click(function(){
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				var aHtml = [];
				for(var i=0;i<aSelRow.length;i++){
					var job_id = getCellValue(gridObj,aSelRow[i],'job_id');
					var ver_seq = getCellValue(gridObj,aSelRow[i],'ver_seq');
					
					var user_cd = getCellValue(gridObj,aSelRow[i],'user_cd');
					var user_cd_1 = getCellValue(gridObj,aSelRow[i],'user_cd_1');
					var user_cd_2 = getCellValue(gridObj,aSelRow[i],'user_cd_2');
					var user_cd_3 = getCellValue(gridObj,aSelRow[i],'user_cd_3');
					<%
					if(!"99".equals(SS_USER_GB)) out.println("if('"+SS_USER_CD+"'!=user_cd && '"+SS_USER_CD+"'!=user_cd_1 && '"+SS_USER_CD+"'!=user_cd_2 && '"+SS_USER_CD+"'!=user_cd_3 ) continue;");
					%>
					
					aHtml.push("<input type='hidden' name='data_center' value='<%=s_data_center %>' />");
					aHtml.push("<input type='hidden' name='job_name' value='"+job_id+"' />");
					aHtml.push("<input type='hidden' name='ver_seq' value='"+ver_seq+"' />");
				}
				$('#hid_inputs').html(aHtml.join(''));
				
				if(aHtml.length<1){
					alert('<%=CommonUtil.getMessage("ERROR.45") %>');
					return false;
				}
			}else{
				alert('<%=CommonUtil.getMessage("ERROR.25") %>');
				return false;
			}
			
			if( $('#udt_yn_s').val()=='Y' && $('#user_cd_s').val()=='' ){
				alert('<%=CommonUtil.getMessage("ERROR.11") %> (담당자)');
				$('#user_nm_s').focus();
				return false;
			}
			if( $('#udt_yn_1_s').val()=='Y' && $('#user_nm_1_s').val()!='' && $('#user_cd_1_s').val()=='' ){
				alert('<%=CommonUtil.getMessage("ERROR.11") %> (부담당자_1)');
				$('#user_nm_1_s').focus();
				return false;
			}
			if( $('#udt_yn_2_s').val()=='Y' && $('#user_nm_2_s').val()!='' && $('#user_cd_2_s').val()=='' ){
				alert('<%=CommonUtil.getMessage("ERROR.11") %> (부담당자_2)');
				$('#user_nm_2_s').focus();
				return false;
			}
			if( $('#udt_yn_3_s').val()=='Y' && $('#user_nm_3_s').val()!='' && $('#user_cd_3_s').val()=='' ){
				alert('<%=CommonUtil.getMessage("ERROR.11") %> (부담당자_2)');
				$('#user_nm_3_s').focus();
				return false;
			}
			
			if(confirm('선택된 작업중 권한이 있는 작업만  저장됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) goPrc('job_udt_user');
		});
		
		$('#user_nm_s').unbind('keypress').keypress(function(e){
			if(e.keyCode==13 && trim($(this).val())!=''){
				getUserList($(this).val(),'_s');
			}
		}).unbind('keyup').keyup(function(e){
			if($('#user_cd_s').val()!='' && $(this).data('sel_v') != $(this).val()){
				$('#user_cd_s').val('');
				$(this).removeClass('input_complete');
			}
		});
		
		$('#user_nm_1_s').unbind('keypress').keypress(function(e){
			if(e.keyCode==13 && trim($(this).val())!=''){
				getUserList($(this).val(),'_1_s');
			}
		}).unbind('keyup').keyup(function(e){
			if($('#user_cd_1_s').val()!='' && $(this).data('sel_v') != $(this).val()){
				$('#user_cd_1_s').val('');
				$(this).removeClass('input_complete');
			}
		});
		
		$('#user_nm_2_s').unbind('keypress').keypress(function(e){
			if(e.keyCode==13 && trim($(this).val())!=''){
				getUserList($(this).val(),'_2_s');
			}
		}).unbind('keyup').keyup(function(e){
			if($('#user_cd_2_s').val()!='' && $(this).data('sel_v') != $(this).val()){
				$('#user_cd_2_s').val('');
				$(this).removeClass('input_complete');
			}
		});
		
		$('#user_nm_3_s').unbind('keypress').keypress(function(e){
			if(e.keyCode==13 && trim($(this).val())!=''){
				getUserList($(this).val(),'_3_s');
			}
		}).unbind('keyup').keyup(function(e){
			if($('#user_cd_3_s').val()!='' && $(this).data('sel_v') != $(this).val()){
				$('#user_cd_3_s').val('');
				$(this).removeClass('input_complete');
			}
		});
		
		<%if(!"99".equals(SS_USER_GB)){%>
		$("select[name^='sms_yn']").prop('readonly',true);
		$("select[name^='msg_yn']").prop('readonly',true);
		$("select[name^='email_yn']").prop('readonly',true);
		<%}%>
		
		initIme();
		
		getDefJobList();
		
	});
	
	function clearModify(){
		var idx = gridObj.udtIdx;
		if(idx>-1){
			gridObj.rows[idx] = $.extend(true,{},gridObj.udt_row_org);
			setGridRow(gridObj,idx,gridObj.rows[idx]);
			
			gridObj.udtIdx = -1;
			gridObj.udt_row_org = {};
			
		}
		
		$( "#btn_cancel,#btn_udt" ).hide();
		$('.cl_s').prop('disabled',false);
		
		$( "#btn_udt_s" ).show();
		
		gridObj.sortOff='N';
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c1102_ctm_p&flag="+flag; 
		f.submit();
	}
	
	function getDefJobList(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		clearModify();
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&apply_gb=CTM&itemGb=defJobList';
		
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
						
						$( "#btn_excel" ).show();
					}
					
					gridObj.rows = rowsObj;
					setGridRows(gridObj);
					$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getUserList(user_nm,n){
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
					
					try{$( "#user_nm"+n ).autocomplete( "destroy" );}catch(e){};
					$( "#user_nm"+n ).autocomplete({
						source: aTags
						,autoFocus: false
						,focus: function( event, ui ) {
									
								}
						,select: function( event, ui ) {
									$(this).val(ui.item.value);
									$("#user_cd"+n).val(ui.item.user_cd);
									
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
	

	
</script>

