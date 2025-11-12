<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	
	String aGb[] = null;
	
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	
	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
	
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
	
	String s_plan_pt = CommonUtil.isNull(paramMap.get("s_plan_pt"),"X");
	
	CommonBean wBean = CommonUtil.getCustomCodeDetail("JOB_WORK",s_job_work);
	String s_job_work_nm = (String) wBean.getC_nm();
	String s_user_cd = SS_USER_CD;
	//기본설정 -> 금지어
	String fb_cmd = CommonUtil.getCustomCodeSV("FB_CMD");
	//로그인사용자 금지어
	UserBean userDetail = CommonUtil.getUserDetail(s_user_cd);
	//로그인사용자 그룹 금지어
	UserBean userGroupDetail = CommonUtil.getUserGroupDetail(s_user_cd);
 	
	String fb_cmd_group = "";
	if(!CommonUtil.isNull(userGroupDetail).equals("")) fb_cmd_group = userGroupDetail.getFb_cmd();    
	 
	fb_cmd = CommonUtil.isNull(userDetail.getFb_cmd()) + "," + CommonUtil.isNull(fb_cmd_group);

	/*결재선 최소 갯수 비교 변수*/
	int user_approval_count = Integer.parseInt(CommonUtil.getCustomCodeSV("USER_APPROVAL_COUNT"));

	
	List<CommonBean> topMenuList = (List)request.getAttribute("topMenuList");
	String s_job_kind_nm	= "";
	String menu_m_nm_array  = "";
	String config_id_array  = "";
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
		
		//if(s_svr_grp.equals(system_gb_id)) s_svr_grp_nm = system_gb_nm;
		if(s_job_kind.equals(config_id)) s_job_kind_nm = menu_m_nm;
	}
	
	String aKind[] = config_id_array.split(",");
	String aKind_nm[] = menu_m_nm_array.split(",");
	
	
	//시스템구분 목록
	List<CommonBean> systemMenuList = (List)request.getAttribute("systemMenuList");
	
	String system_gb_nm_array = "";
	String system_gb_id_array = "";
	String s_svr_grp_nm = "" ;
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
		
		if(s_svr_grp.equals(system_gb_id)) s_svr_grp_nm = system_gb_nm;
	}
	
	String[] sGN = system_gb_nm_array.split(",");
	String[] aGrp = system_gb_id_array.split(",");  // (servlet.xml → DB)
	
	String s_work_time 			= CommonUtil.getCustomCodeSV("S_WORK_TIME") + CommonUtil.getCustomCodeSV_2("S_WORK_TIME");
	String e_work_time 			= CommonUtil.getCustomCodeSV("E_WORK_TIME") + CommonUtil.getCustomCodeSV_2("E_WORK_TIME");
	String cal_cd 				= CommonUtil.getCustomCodeSV("CAL_CD");
	String today 				= CommonUtil.getCurDate("YMD");
	boolean bizDay_yn 			= CommonUtil.isBizDay(today, cal_cd);
	
	/*서브 타이틀 변수 */
	String menuBNm = CommonUtil.isNull(paramMap.get("menuBNm"));
%>
<form id="f_checkShellContents" name="f_checkShellContents" method="post" onsubmit="return false;">
	<input type='hidden' id='checkShellContents_result' name='checkShellContents_result' />
</form>
<style>

</style>

<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td style='vertical-align:top;width:250px;' >

<table class='sub_table'  style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_job_kind' name='s_job_kind' value='<%=s_job_kind %>' />
					<input type='hidden' id='s_svr_grp' name='s_svr_grp' value='<%=s_svr_grp %>' />
					<input type='hidden' id='s_job_work' name='s_job_work' value='<%=s_job_work %>' />
					<input type='hidden' id='s_plan_pt' name='s_plan_pt' value='<%=s_plan_pt %>' />
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:240px;'>
							<!-- div style='float:left;padding-top:3px;width:70px;'>작업서버</div>
								<input type='text' id='s_cmd_node' name='s_cmd_node' value='<%=s_cmd_node %>' style='width:160px;' />
							<div style='clear:both;' /-->
							<div style='float:left;padding-top:3px;width:70px;'>작업서버(%)</div>
								<input type='text' id='sl_cmd_node' name='sl_cmd_node' value='<%=sl_cmd_node %>' style='width:160px;' />
							<div style='clear:both;' />
							
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
						</li>
					</ul>
					
					<div id='t_<%=gridId %>' class='title_area' style='padding:3px 2px 3px 2px;' >
						<select id='s_job_grp' name='s_job_grp' style='width:120px;'></select>
					</div>
				</form>
				<form id="f_1" name="f_1" method="post" onsubmit="return false;">
					<input type='hidden' id='job_kind' name='job_kind' value='<%=s_job_kind %>' />
					<input type='hidden' id='plan' name='plan' value='<%=s_job_work %>' />
					<input type='hidden' id='plan_pt' name='plan_pt' value='<%=s_plan_pt %>' />
					
					<input type='hidden' id='cmd_node' name='cmd_node' />
					<input type='hidden' id='job_grp' name='job_grp' />
					<input type='hidden' id='in_cmd_node' name='in_cmd_node' />
					<input type='hidden' id='in_job_grp' name='in_job_grp' />
					
					<input type='hidden' id='cur_sort' name='cur_sort' />
					<input type='hidden' id='add_sort' name='add_sort' />
					
					<input type='hidden' id='or_grp' name='or_grp' />
					
					<div id='hid_inputs' style='display:none;'></div>
					
				</form>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
				</div>
			</h4>
		</td>
	</tr>
</table>		
		
		</td>
		<td style='vertical-align:top;width:1px;' ></td>
		<td style='vertical-align:top;' >

<table class='sub_table' style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<div id='ly_title' class='title_area' >
<%-- 					[<%=CommonUtil.getMessage("SVR.SYS.GB."+s_svr_grp+"")  %>] <%=wBean.getC_nm() %> --%>
					[<%=s_svr_grp_nm %>] <%=wBean.getC_nm() %>
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_g' style='vertical-align:top;' class='ui-works-border'>
			<iframe id="if_g" name="if_g" src="" style='overflow:hidden;overflow-y:scroll;width:0px;height:0px;border:none;' ></iframe>	
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div style='padding-top:5px;float:left;'>승인작업/그룹작업</div>
					<span id='btn_write'>결재요청</span>
					<span id='btn_plan_order' style='display:none;'>프로젝트오더</span>
					
					<span id='btn_plan_order_sm' style='display:none;'>프로젝트오더(SM)</span>
					
				</div>
			</h4>
		</td>
	</tr>	
</table>		
		
		</td>
	</tr>
</table>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">전체선택</a></li>
	
	<li id='contextMenu_01_02' ><a href="#">Selected : 그룹추가</a></li>
</ul>

<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
	   		{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'서버',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'job_grp',id:'job_grp',name:'작업그룹',width:120,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cnt_total',id:'cnt_total',name:'cnt_total',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'cnt_approval_y',id:'cnt_approval_y',name:'cnt_approval_y',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
		viewGrid_1(gridObj,"ly_"+gridObj.id);
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		setSelectedValue_1(document.getElementById('s_job_grp'),'<%=s_job_grp %>','<%=s_job_grp %>');
		setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_job_kind='+$('#s_job_kind').val()+'&s_svr_grp='+$('#s_svr_grp').val()+'&s_job_work='+encodeURIComponent($('#s_job_work').val()),$('#s_job_grp').val() );
		
		$("#s_job_grp").unbind('change').change(function() {
			getDefJobNodeGrpCntList();
		});
		
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getDefJobNodeGrpCntList();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_g' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		$('#icon_searchMenu_g').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			goIf();
		});
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='_s_plan_pt' >";
		<%
		aGb = CommonUtil.getMessage("PLAN.PT.GB").split(",");
		for(int i=0;i<aGb.length;i++){
		%>
		icons += "<option value='<%=aGb[i] %>' ><%=CommonUtil.getMessage("PLAN.PT.GB."+aGb[i]) %></option>";	
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		setSelectedValue(document.getElementById('_s_plan_pt'),'<%=s_plan_pt %>');
		
		$("#_s_plan_pt").unbind('change').change(function() {
			$("#s_plan_pt").val($(this).val());
			$("#plan_pt").val($(this).val());
			goIf();
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		<%if( "99".equals(SS_USER_GB) || CommonUtil.isNull(wBean.getC_user_cd()).equals(SS_USER_CD) || CommonUtil.isNull(wBean.getC_user_cd_1()).equals(SS_USER_CD) || CommonUtil.isNull(wBean.getC_user_cd_2()).equals(SS_USER_CD) || CommonUtil.isNull(wBean.getC_user_cd_3()).equals(SS_USER_CD)||SS_GROUP_CD.equals(wBean.getGroup_cd())||SS_DEPT_CD.equals(wBean.getDept_cd()) ){%>
		$( "#btn_plan_order,#btn_plan_order_sm" ).button().unbind('click').click(function(){
			if($(this).attr('id')=='btn_plan_order'){
				if($( "#btn_plan_order" ).button( "option", "disabled" )) return false;
			}
			
			if($('#if_g').contents().find('.g_grp').length==0){
				alert('프로젝트에 속한 작업이 없습니다.');
				return false;
			}
			
			var flag = 'job_plan_order';
			if($(this).attr('id')=='btn_plan_order_sm') flag = 'job_plan_order_sm';
			
			if(flag=='job_plan_order_sm'){
				if(!confirm('프로젝트 작업을 [Simulation Order(<%=curOrderYmd %>)]합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
			}else{
				if(!confirm('프로젝트 작업을 [Order(<%=curOrderYmd %>)]합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
			}
			
			var noApprovalJobCnt = 0;
			$('#if_g').contents().find('.g_grp').each(function(){
				if($(this).data('cnt_total')!=$(this).data('cnt_approval_y')) noApprovalJobCnt++;
			});
			
			if('Y'=='<%=CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.PLAN") %>' && noApprovalJobCnt>0){
				if(!confirm('<%=CommonUtil.getMessage("ERROR.49") %>')) return false;
			}
			
			var f = document.f_s;
			
			try{viewProgBar(true);}catch(e){}
			f.target = prcFrameId;
			f.action = "<%=sContextPath %>/works.do?c=c2101_act&flag="+flag+"&s_plan=<%=s_job_work %>"; 
			f.submit();
		});
		
		$('#'+gridObj.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var cmd_node = getCellValue(gridObj,cell.row,'cmd_node');
			var job_grp = getCellValue(gridObj,cell.row,'job_grp');
			var cnt_total = getCellValue(gridObj,cell.row,'cnt_total');
			var cnt_approval_y = getCellValue(gridObj,cell.row,'cnt_approval_y');
			
			jObjs.length=0;
			jObjs.push({cmd_node:cmd_node,job_grp:job_grp,cnt_total:cnt_total,cnt_approval_y:cnt_approval_y});
			addGrps();
		});
		$('#'+gridObj.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj);
			});
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					jObjs.length=0;
					for(var i=0;i<aSelRow.length;i++){
						var cmd_node = getCellValue(gridObj,aSelRow[i],'cmd_node');
						var job_grp = getCellValue(gridObj,aSelRow[i],'job_grp');
						var cnt_total = getCellValue(gridObj,aSelRow[i],'cnt_total');
						var cnt_approval_y = getCellValue(gridObj,aSelRow[i],'cnt_approval_y');
						
						jObjs.push({cmd_node:cmd_node,job_grp:job_grp,cnt_total:cnt_total,cnt_approval_y:cnt_approval_y});
					}
					addGrps();
				});
				
			}else{
				$('#contextMenu_01_02').addClass('ui-state-disabled').unbind('click');
			}
			
			
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
			<%if( "Y".equals(CommonUtil.getMessage("JOB.SM_ORDER.YN")) 
					&& CommonUtil.toArrayList("IPL".split(",")).contains(s_job_kind) ){%>
				$( "#btn_plan_order_sm" ).show();
			<%}%>
			<%if( "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_GRP_ORDER_YN.U")) && !"99".equals(SS_USER_GB) ){%>
			$( "#btn_plan_order" ).button( "disable" );
			<%}%>
			
			$( "#btn_plan_order" ).show();
			<%if( "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_GRP_ORDER_YN.U")) ){%>
			getDocWorkYmdList();
			<%}%>
			
		<%}%>
		
		var resizeBody = function(){
			$('#if_g').height(0).width(0);
			setTimeout(function(){
				$('#if_g').height($('#ly_g').height()).width($('#ly_g').width());
				try{document.getElementById('if_g').contentWindow.repaint();}catch(e){}
			}, 350);
		};
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();
		
		getDefJobNodeGrpCntList();
		goIf();
		
		$( "#btn_write" ).button().unbind('click').click(function(){
			
			popDocWrite('31', '수행의뢰서(업무권한)');
			
			setTimeout(function(){
				if($('#approval_line_cd option').size() == 1){
					alert('<%=CommonUtil.getMessage("ERROR.55") %>');
					postHref('<%=sContextPath %>/works.do?c=c0201', '_self');    
					
				}else{
					$('#approval_line_cd').trigger('change');
				}
			}, 100);
		});
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	var jObjs = [];
	function addGrps(){
		if(jObjs.length>0){
			var cmd_node = jObjs[0].cmd_node;
			var job_grp = jObjs[0].job_grp;
			var cnt_total = jObjs[0].cnt_total;
			var cnt_approval_y = jObjs[0].cnt_approval_y;
			jObjs.shift();
			document.getElementById('if_g').contentWindow.addNode(cmd_node,job_grp,cnt_total,cnt_approval_y);
		}
	}
	
	function goPrc(flag){
		
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c2101_p&flag="+flag; 
		f.submit();
	}
	
	function goIf(){
		
		var f = document.f_s;
		
		f.target = 'if_g';
		f.action = "<%=sContextPath %>/works.do?c=c2101_if"; 
		f.submit();
	}
	
	function getDefJobNodeGrpCntList(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobNodeGrpCntList';
		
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
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(items.attr('cnt'))+' ]');
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}

function getDocWorkYmdList(){
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=docWorkList&job_work=<%=s_job_work %>&order_ymd=<%=curOrderYmd %>';
		
		var xhr = new XHRHandler( url, frm
			,function(){
				var xmlDoc = this.req.responseXML;
				if(xmlDoc==null){
					try{viewProgBar(false);}catch(e){}
					//alert('접속에러');
					return false;
				}
				if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
					goCommonError(sContextPath,'_self',$(xmlDoc).find('msg_code').text());
					return false;
				}
				$(xmlDoc).find('doc').each(function(){
					
					var items = $(this).find('items');
						
					var rowsObj = new Array();
					if(items.attr('cnt')=='0'){
					}else{
						rowsObj = $.parseJSON($(this).find('json').text());
					}
					
					var order_ymds = [];
					$.each(rowsObj,function(idx,data){
						var order_ymd = rowsObj[idx].order_ymd;
						
						if(order_ymds.indexOf(order_ymd)<0) order_ymds.push(order_ymd);
					});
					
					var sTitle = "<div style='font-weight:bold;font-size:14px;padding:0 0 5px 0;'>[업무권한(승인) 기준일]</div>";
					for(var i=0;i<order_ymds.length;i++){
						sTitle+= "<div>"+order_ymds[i]+"</div>";
					}
					if(order_ymds.length==0) sTitle+= "<div>승인된일자가 없습니다.</div>";
					$("#btn_plan_order").attr('title',sTitle);
					
					if(order_ymds.indexOf('<%=curOrderYmd %>')>-1) $( "#btn_plan_order" ).show().button( "enable" );
				});
				
			}
		, null );
		
		xhr.sendRequest();
	}
	
	$("#btn_plan_order").poshytip({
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
	
	/*결재요청 버튼 클릭시 사용되는 function은 아래 모두*/
	var aKey = new Array();
	function popDocWrite(doc_gb,doc_gb_nm,s_job_kind){
		aKey.length = 0;
		
		var sHtml="<div id='dl_tmp' style='overflow:hidden;display:none;padding:0;'>";
		
		sHtml+="<form id='f_2_s' name='f_2_s' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' id='s_job_kind' name='s_job_kind' />";
		sHtml+="<input type='hidden' id='s_data_center' name='s_data_center' />";
		
		sHtml+="<ul id='ly_searchJobs' style='position:absolute;z-index:2999;display:none;'>";
		sHtml+="	<li style='width:240px;'>";
		
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;' class='cl_svr_grp'>시스템</div>";
		sHtml+="			<select id='s_svr_grp' name='s_svr_grp' style='width:160px;' class='cl_svr_grp' >";
<%
		for(int i=0;i<aGrp.length;i++){
%>
<%-- 		sHtml+="			<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("SVR.SYS.GB."+aGrp[i]+"") %></option>";	 --%>
		sHtml+="			<option value='<%=aGrp[i] %>' ><%=sGN[i] %></option>";
<%
		}	
%>
		sHtml+="			</select>";
		sHtml+="		<div style='clear:both;' class='cl_svr_grp' />";
		
		if(doc_gb!='31'){
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>업무그룹</div>";
		sHtml+="			<select id='s_job_work' name='s_job_work' style='width:160px;'><option value=''>전체</option></select>";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업그룹</div>";
		sHtml+="			<select id='s_job_grp' name='s_job_grp' style='width:160px;'></select>";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업ID(%)</div>";
		sHtml+="			<input type='text' id='sl_job_id' name='sl_job_id' class='ime_disabled' style='width:160px;' />";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업명(%)</div>";
		sHtml+="			<input type='text' id='sl_job_nm' name='sl_job_nm' style='width:160px;' />";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업IDs</div>";
		sHtml+="			<textarea id='s_job_ids' name='s_job_ids' class='ime_disabled' style='width:160px;height:70px;' ></textarea>";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업서버(%)</div>";
		sHtml+="			<input type='text' id='sl_cmd_node' name='sl_cmd_node' style='width:160px;' />";
		sHtml+="		<div style='clear:both;' />";
		}
		sHtml+="		<div style='text-align:right;padding:5px 2px 2px 0px'>";
		sHtml+="			<span id='btn_searchJobs'>검색</span>";
		sHtml+="		</div>";
		sHtml+="	</li>";
		sHtml+="</ul>";
		sHtml+="</form>";
		
		sHtml+="<form id='f_2' name='f_2' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' id='doc_cd' name='doc_cd' />";
		sHtml+="<input type='hidden' id='doc_state' name='doc_state' />";
		sHtml+="<input type='hidden' id='fb_cmd' name='fb_cmd' value='<%=fb_cmd %>'/>";
		sHtml+="<input type='hidden' id='doc_gb' name='doc_gb' value='"+doc_gb+"' />";
		
		sHtml+="<div id='hid_inputs' style='display:none;'></div>";
		
		sHtml+="<table style='width:100%;height:585px;border:none;'><tr><td style='vertical-align:top;height:100%;width:65%;' >";
		
		sHtml+="<table style='width:100%;height:100%;border:none;'><tr style='height:10px;'><td style='vertical-align:top;'><h4  class='ui-widget-header ui-corner-all'  ><div class='title_area' ><span style='float:left;'>";
		if(doc_gb=='41'){
			sHtml+="보고서";
		}else if(doc_gb=='11'||doc_gb=='12'||doc_gb=='13'||doc_gb=='31'){
			sHtml+="의뢰서";
		}else if (doc_gb == '51') {
			sHtml+="파일전송";
		}else{
			sHtml+="요청서";
		}
		sHtml+="</span>";
		
		sHtml+="<span style='float:right;margin:2px 3px 0px 0px;'><input type='hidden' id='doc_etc_3' name='doc_etc_3'/><input type='hidden' id='doc_etc_4' name='doc_etc_4'/>  ";
		
		if (doc_gb != '51') {
			sHtml+="<select id='doc_etc_34' name='doc_etc_34' >";
		<%
// 			out.println("sHtml += \"<option value='"+s_job_kind +"' >"+CommonUtil.getMessage("JOB.KIND."+s_job_kind) +"</option>\" ");
			out.println("sHtml += \"<option value='"+s_job_kind +"' >"+s_job_kind_nm+"</option>\" ");
				for(int i=0;i<aKind.length;i++){
					if(s_job_kind.equals(aKind[i])) continue;
					if( "CTM".equals(aKind[i]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
					
					if( "IPL".equals(aKind[i]) || CommonUtil.toArrayList(CommonUtil.getMessage("JOB.GRP_ORDER.KIND").split(",")).contains(aKind[i]) ){
// 						out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
						out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
					}else if("CHK_C".equals(aKind[i])){
// 						out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
						out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
					}else{
						if("CTM".equals(aKind[i])){
							aGb = CommonUtil.getMessage("CTM.GB").split(",");
							for(int n=0;n<aGb.length;n++){
// 								out.println("if(doc_gb!='31') sHtml += \"<option value='"+aKind[i]+","+aGb[n] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i])+" ["+CommonUtil.getMessage("CTM."+aGb[n]+".NM")+"]" +"</option>\" ");
								out.println("if(doc_gb!='31') sHtml += \"<option value='"+aKind[i]+","+aGb[n] +"' >"+aKind_nm[i]+" ["+CommonUtil.getMessage("CTM."+aGb[n]+".NM")+"]" +"</option>\" ");
							}
						}else{
// 							out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
							out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
						}
					}
				}	
		%>
			sHtml+="</select>";
		}
		
		sHtml+="			</span></div>";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="</h4></td></tr>";
		
		sHtml+="<tr><td id='ly_g_tmp1' style='vertical-align:top;' >";
		sHtml+="<div id='g_tmp1' class='ui-widget-header ui-corner-all' ></div>";
		sHtml+="</td></tr>";
		sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
		sHtml+="<div align='right' class='btn_area_s' >";
		if(doc_gb!='31' && doc_gb!='51') sHtml+="<span id='btn_job_view' style='float:left;' >"+( (doc_gb=='03'||doc_gb=='13')?"작업수정":"작업보기" )+"</span>";
		sHtml+="&nbsp";
		if(doc_gb=='01'||doc_gb=='03'||doc_gb=='11'||doc_gb=='31') sHtml+="<span id='btn_job_graph' style='float:left; margin-left:4px;' >작업그래프</span>";
		if(doc_gb=='03'||doc_gb=='13') sHtml+="<span id='ly_doc03_text' style='float:left;color:red;' >*문서저장후 목록에 있는 작업을 수정합니다.</span>";
		sHtml+="<span id='btn_admin' style='display:none;' >관리자즉시결재</span>";
		if(doc_gb!='41')  sHtml+="<span id='btn_ins' >저장</span>";
		sHtml+="<span id='btn_udt' style='display:none;'>저장</span>";
		sHtml+="&nbsp";
		sHtml+="<span id='btn_del' style='display:none;'>삭제</span>";
		sHtml+="</div>";
		sHtml+="</h5></td></tr></table>";
		
		sHtml+="</td><td style='vertical-align:top;width:2px;height:100%;' ></td><td style='vertical-align:top;height:100%;width:35%;' >";
		
		sHtml+="<table style='width:100%;height:100%;border:none;'><tr style='height:10px;'><td style='vertical-align:top;'><h4  class='ui-widget-header ui-corner-all'  >";
		sHtml+="<div id='t_g_tmp2' class='title_area' ><select id='approval_line_cd' name='approval_line_cd' style='height:17px' ></select></div>";
		sHtml+="<div id='t_g_tmp2_1' class='title_area' style='display:none;'>"+( (doc_gb=='31')?"업무선택":"작업선택" )+"</div>";
		sHtml+="</h4></td></tr>";
		sHtml+="<tr><td id='ly_g_tmp2' style='vertical-align:top;' >";
		sHtml+="<div id='g_tmp2' class='ui-widget-header ui-corner-all' ></div>";
		sHtml+="<div id='g_tmp2_1' class='ui-widget-header ui-corner-all' style='display:none;' ></div>";
		sHtml+="</td></tr>";
		sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
		sHtml+="<div align='right' class='btn_area_s' >";
		sHtml+="<span id='btn_jobs' style='float:left;' >"+( (doc_gb=='31')?"업무선택":"작업선택" )+"</span>";
		sHtml+="<span id='btn_line' style='float:left;display:none;' >결재선선택</span>";
		sHtml+="<span id='btn_report' style='float:right;' >결재요청</span>";
		sHtml+="</div>";
		sHtml+="</h5></td></tr></table>";
		
		sHtml+="</td></tr></table>";
		
		sHtml+="</form>";
		
		sHtml+="<ul id='ly_ContextMenu_jobs' style='position:absolute;z-index:2999;display:none;'>";
		sHtml+="<li id='contextMenu_jobs_01' ><a href='#'>전체선택</a></li>";
		sHtml+="<li id='contextMenu_jobs_02' ><a href='#'>Selected : 제외</a></li>";
		sHtml+="</ul>";
		
		sHtml+="<ul id='ly_ContextMenu_sJobs' style='position:absolute;z-index:2999;display:none;'>";
		sHtml+="<li id='contextMenu_sJobs_01' ><a href='#'>전체선택</a></li>";
		sHtml+="<li id='contextMenu_sJobs_02' ><a href='#'>Selected : 추가</a></li>";
		sHtml+="</ul>";
		
		sHtml+="</div>";
		
		$('#dl_tmp').remove();
		$('body').append(sHtml);
		
		if(doc_gb=='03'||doc_gb=='13'){
			$('#btn_job_view').hide();
			$('#btn_report').hide();
		}
		
		var icons = null;
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchJobs' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$("#t_g_tmp2_1").append(icons);
		
		$('#icon_searchJobs').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchJobs').button().unbind('click').click(function(){
				$('#ly_searchJobs').hide();
				if(doc_gb=='41'){ 
					if($('#doc_etc_3').val()=='CTM') getAutoJobErrList_ctm($('#doc_etc_1').val());
					else getAutoJobErrList($('#doc_etc_1').val());
				}else if(doc_gb=='31'){ 
					getAutoWorkList($('#s_job_kind').val());
				}else{ 
					if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
// 					else getAutoDefJobList(doc_gb, $('#s_job_kind').val());
					else getAutoDefJobList(doc_gb, $('#s_job_kind').val(), $('#s_svr_grp').val());
				}
				
			});
			
			$( "#ly_searchJobs" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "right top",at: "center",of: e,collision: "fit" });
		});
		
		var headerObj = new Array();
		var hTmp1 = "";
		var hTmp2 = "";
		
		//hTmp1 += "<div class='cellTitle_1' >문서번호</div>";
		//hTmp2 += "<div class='cellContent_1' ><span id='ly_doc_cd'></span></div>";
		hTmp1 += "<div class='cellTitle_1' >기안자</div>";
		hTmp2 += "<div class='cellContent_1' >[<%=SS_DEPT_NM %>][<%=SS_DUTY_NM %>] <%=SS_USER_NM %></div>";
		hTmp1 += "<div class='cellTitle_1' >제 목</div>";
		hTmp2 += "<div class='cellContent_1'><div class='gridInput_area' ><input type='text' name='doc_title' id='doc_title' style='width:100%;border:0px none;'></div></div>";
		hTmp1 += "<div class='cellTitle_1' style='height:180px;'>내 용</div>";
		hTmp2 += "<div class='cellContent_1' style='height:180px;'><div class='gridInput_area' ><textarea name='doc_content' id='doc_content' wrap='off' style='width:100%;height:175px;'></textarea></div></div>";
		if(doc_gb=='11'){
			hTmp1 += "<div class='cellTitle_1' >기준일</div>";
			hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' > ( Hold : <select id='doc_etc_2' name='doc_etc_2' ><option value='Y' >Y</option><option value='N' >N</option></select> )</div>";
			hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
			hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
		}else if(doc_gb=='12'||doc_gb=='13'){
			hTmp1 += "<div class='cellTitle_1' >기준일</div>";
			hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' ></div>";
			hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
			hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
		}else if(doc_gb=='41'){
			hTmp1 += "<div class='cellTitle_1' >기준일</div>";
			hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' ></div>";
			hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
			hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
		}else if(doc_gb=='31'){
			hTmp1 += "<div class='cellTitle_1' >기준일</div>";
			hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' ></div>";
			hTmp1 += "<div class='cellTitle_1' style='height:210px;'>업무</div>";
			hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
		}else{
			hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
			hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
		}
		headerObj.push({name:hTmp1,id_s:'c_1',id_e:'c_1'});
		headerObj.push({name:hTmp2,id_s:'c_2',id_e:'c_2'});
		var gridObj_s = {
			id : "g_tmp1"
			,colModel:[
		  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구 분',width:95,minWidth:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내 용',width:720,minWidth:450,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			   	
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
			,headerRowHeight:500
			,colspan:headerObj
			,vscroll:false
		};
		
// 		viewGrid_1(gridObj_s,'ly_'+gridObj_s.id,{enableColumnReorder:true},'AUTO');
		viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
		
		$("#doc_etc_34").unbind('change').change(function() {
			var doc_etc_34 = $(this).val();
			var doc_etc_3 = doc_etc_34;
			var doc_etc_4 = '';
			if(doc_etc_34.indexOf(',')>-1){
				doc_etc_3 = doc_etc_34.split(',')[0];
				doc_etc_4 = doc_etc_34.split(',')[1];
			}
			
			$('#f_2_s #s_job_kind').val(doc_etc_3);
			
			$('.cl_svr_grp').show();
			$('#f_2_s #s_svr_grp').prop('disabled',false);
			if(doc_etc_3=='DR'){
				$('#f_2_s #s_svr_grp option').prop('disabled',true);
				$('#f_2_s #s_svr_grp option[value=""]').prop('disabled',false);
				$('#f_2_s #s_svr_grp option[value*=DR]').prop('disabled',false);
				$('#f_2_s #s_svr_grp option:enabled:first').prop('selected',true);
			}else if(doc_etc_3=='CTM'){
				$('#f_2_s #s_data_center').val(doc_etc_4);
				$('.cl_svr_grp').hide();
				$('#f_2_s #s_svr_grp').prop('disabled',true);
				setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=CTM_JOB_WORK&s_c_etc_5='+encodeURIComponent(doc_etc_4)+'&f_opt='+encodeURIComponent(':: 업무그룹 ::') );
				$("#f_2_s #s_job_work").trigger('change');
			}else{
				$('#f_2_s #s_svr_grp option').prop('disabled',false);
				$('#f_2_s #s_svr_grp option:enabled:first').prop('selected',true);
			}
			if(doc_etc_3!='CTM' && doc_gb!='31') $("#s_svr_grp").trigger('change');
			
			var chg_yn = 'N';
			if( $('#doc_etc_3').val()!=doc_etc_3 || (doc_etc_3=='CTM' && $('#doc_etc_4').val()!=doc_etc_4) ){
				chg_yn='Y';
			}
			
			$('#doc_etc_3').val(doc_etc_3);
			$('#doc_etc_4').val(doc_etc_4);
			
			getApprovalLineConfUserList(doc_gb,$('#approval_line_cd').val());
			
			if( chg_yn=='Y' ){
				if(aKey.length>0){
					aKey.length=0;
					gridObj_s_3.rows.length=0;
					gridObj_s_3.grid_idx=0;
					setGridRows(gridObj_s_3);
				}
				
				if( $('#g_tmp2_1').data('hid')!=null && $('#g_tmp2_1').data('hid')=='N' ){
					if(doc_gb=='41'){
						if($('#doc_etc_3').val()=='CTM') getAutoJobErrList_ctm($('#doc_etc_1').val());
						else getAutoJobErrList($('#doc_etc_1').val());
					}else if(doc_gb=='31'){
						getAutoWorkList($('#f_s #s_job_kind').val(), $('#f_s #s_svr_grp').val());
					}else{
						if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
// 						else getAutoDefJobList(doc_gb, $('#s_job_kind').val());
						else getAutoDefJobList(doc_gb, $('#f_2_s #s_job_kind').val(), $('#f_2_s #s_svr_grp').val());
					}
				}		
				
			}
			
		});
		$("#f_2_s #s_svr_grp").unbind('change').change(function() {
			setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=JOB_WORK&s_c_etc_4='+$("#s_job_kind").val()+'&s_c_etc_5='+encodeURIComponent($(this).val())+'&f_opt='+encodeURIComponent(':: 업무그룹 ::') );
			$("#s_job_work").trigger('change');
		});
		$("#f_2_s #s_job_work").change(function() {
			if($('#s_job_kind').val()=='CTM') setSelectItemList('<%=sContextPath %>/common.do?c=cData_ctm&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_data_center='+$('#s_data_center').val()+'&s_job_work='+encodeURIComponent($(this).val()) );
			else setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_job_kind='+$('#s_job_kind').val()+'&s_svr_grp='+$('#s_svr_grp').val()+'&s_job_work='+encodeURIComponent($(this).val()) );
		});
		$("#doc_etc_34").trigger('change');
		
		var gridObj_s_2 = {
			id : "g_tmp2"
			,colModel:[
				{formatter:gridCellNoneFormatter,field:'approval_order',id:'approval_order',name:'결재순서',width:70,minWidth:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'approval_gb_nm',id:'approval_gb_nm',name:'결재구분',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'approval_user_nm',id:'approval_user_nm',name:'결재자',width:233,minWidth:233,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			   	
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
		};
		
// 		viewGrid_1(gridObj_s_2,"ly_"+gridObj_s_2.id);
		viewGrid_1(gridObj_s_2,'ly_'+gridObj_s_2.id,{enableColumnReorder:true},'AUTO');
		
		var gridObj_s_3 = {
				id : "g_jobs"
				,colModel:[
					{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work':'job_id',id:(doc_gb=='31')?'job_work':'job_id',name:(doc_gb=='31')?'업무코드':'작업ID',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellLeft'}
					,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work_nm':'job_nm',id:(doc_gb=='31')?'job_work_nm':'job_nm',name:(doc_gb=='31')?'업무명':'작업명',width:198,minWidth:198,headerCssClass:'cellCenter',cssClass:'cellLeft'}

					,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:100,minWidth:100,headerCssClass:(doc_gb=='31')?'cellHid':'cellCenter',cssClass:(doc_gb=='31')?'cellHid':'cellLeft'}
			   		,{formatter:gridCellNoneFormatter,field:'cmd_owner',id:'cmd_owner',name:'실행계정',width:100,minWidth:100,headerCssClass:(doc_gb=='31')?'cellHid':'cellCenter',cssClass:(doc_gb=='31')?'cellHid':'cellLeft'}
		   			,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'실행명령어',width:200,minWidth:200,headerCssClass:(doc_gb=='31')?'cellHid':'cellCenter',cssClass:(doc_gb=='31')?'cellHid':'cellLeft'}
			   		
		   			,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		
			   		,{formatter:gridCellNoneFormatter,field:'job_kind',id:'job_kind',name:'job_kind',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'svr_grp',id:'svr_grp',name:'svr_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		
			   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'log_seq',id:'log_seq',name:'log_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		
			   		,{formatter:gridCellNoneFormatter,field:'order_id',id:'order_id',name:'order_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'discription',id:'discription',name:'discription',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'sched_table',id:'sched_table',name:'sched_table',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   	]
				,rows:[]
				,grid_idx:0
			};
		
// 		viewGrid_1(gridObj_s_3,"ly_"+gridObj_s_3.id);
		viewGrid_1(gridObj_s_3,'ly_'+gridObj_s_3.id,{enableColumnReorder:true},'AUTO');
		
		/* 선택한 작업 목록 추가된 상태로 요청서 보여주는 작업 소스 */
		var aSelRow = new Array;
		aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
		var obj = $('#g_jobs').data('gridObj');
		var iAddRow = 0;
		
		if(doc_gb=='31'){
			var job_work = '<%=s_job_work%>';
			var job_work_nm = '<%=s_job_work_nm%>';
			
			var job_kind = '<%=s_job_kind%>';
			var svr_grp = '<%=s_svr_grp%>';
			
			var key = job_work;
			
			if(!(aKey.indexOf(key)>-1)){
				obj.grid_idx++;
				var row = {
						job_work:job_work
						,job_work_nm:job_work_nm
						
						,job_kind:job_kind
						,svr_grp:svr_grp
						
						,grid_idx:obj.grid_idx
				};
				
				aKey.push(key);
				addGridRow(obj,row);
				
				iAddRow++;
			}
		}else{
			for(var i=0;i<aSelRow.length;i++){
				
				var job_id = getCellValue(gridObj,aSelRow[i],'job_id');
				var ver_seq = getCellValue(gridObj,aSelRow[i],'ver_seq');
				var job_nm = getCellValue(gridObj,aSelRow[i],'job_nm');
				
				var order_ymd = getCellValue(gridObj,aSelRow[i],'order_ymd');
				var log_seq = getCellValue(gridObj,aSelRow[i],'log_seq');
				
				var order_id = getCellValue(gridObj,aSelRow[i],'order_id');
				
				var description = getCellValue(gridObj,aSelRow[i],'description');
				var sched_table = getCellValue(gridObj,aSelRow[i],'sched_table');
				
				var cmd_node = getCellValue(gridObj,aSelRow[i],'cmd_node');
				var cmd_owner = getCellValue(gridObj,aSelRow[i],'cmd_owner');
				var cmd = getCellValue(gridObj,aSelRow[i],'cmd');	
				
				var key = job_id;
				
				if(doc_gb=='41'){
					if($('#doc_etc_3').val()=='CTM') key = order_id;
					key += log_seq;
				}
				
				if(!(aKey.indexOf(key)>-1)){
					obj.grid_idx++;
					var row = {
							job_id:job_id
							,ver_seq:ver_seq
							,job_nm:job_nm
							
							,order_ymd:order_ymd
							,log_seq:log_seq
							
							,order_id:order_id
							,description:description
							,sched_table:sched_table
	
							,cmd_node:cmd_node
							,cmd_owner:cmd_owner
							,cmd:cmd 
							
							,grid_idx:obj.grid_idx
					};
					
					aKey.push(key);
					addGridRow(obj,row);
					
					iAddRow++;
				}
				
				
			}
		}
		
		/* 선택한 작업 목록 추가된 상태로 요청서 보여주는 작업 소스 */		
		$('#'+gridObj_s_3.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			var grid = $('#'+gridObj_s_3.id).data('grid');
			
			$('#contextMenu_jobs_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj_s_3);
			});
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj_s_3.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				$('#contextMenu_jobs_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					var grid_idxs = [];
					for(var i=0;i<aSelRow.length;i++){
						grid_idxs.push(getCellValue(gridObj_s_3,aSelRow[i],'grid_idx'));
					}
					for(var i=0;i<grid_idxs.length;i++){
						var key = '';
						if(doc_gb=='41'){
							if($('#doc_etc_3').val()=='CTM'){
								key = getCellValueGridIdx(gridObj_s_3,grid_idxs[i],'order_id')+getCellValueGridIdx(gridObj_s_3,grid_idxs[i],'log_seq');
							}else{
								key = getCellValueGridIdx(gridObj_s_3,grid_idxs[i],'job_id')+getCellValueGridIdx(gridObj_s_3,grid_idxs[i],'log_seq');
							}
							
						}else{
							key = getCellValueGridIdx(gridObj_s_3,grid_idxs[i],(doc_gb=='31')?'job_work':'job_id');
						}
						aKey.splice(aKey.indexOf(key),1);
						delGridRowGridIdx(gridObj_s_3,grid_idxs[i]);
					}
				});
			}else{
				$('#contextMenu_jobs_02').addClass('ui-state-disabled').unbind('click');
			}
				
			$( "#ly_ContextMenu_jobs" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		/* 선택한 작업 목록 추가된 상태로 요청서 보여주는 작업 소스 */		
		
		if(doc_gb=='31'){
			$('#'+gridObj_s_3.id).data('grid').onDblClick.subscribe(function (e, args) {
				
				e.preventDefault();
				
				var grid = $('#'+gridObj_s_3.id).data('grid');
				var cell = grid.getCellFromEvent(e);
				
				var job_work = getCellValue(gridObj_s_3,cell.row,'job_work');
				
				var job_kind = getCellValue(gridObj_s_3,cell.row,'job_kind');
				var svr_grp = getCellValue(gridObj_s_3,cell.row,'svr_grp');
				
				top.popDefJobGraph(
						job_kind
						,job_work
						,''
						,''
						,svr_grp
						);
			});	
		}
		
		setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=approval_line_cd&itemGb=approvalLineConfList&s_user_cd=<%=SS_USER_CD %>');
		
		$('#approval_line_cd').change(function(){
			getApprovalLineConfUserList(doc_gb,$(this).val());
		});
		
		$( "#btn_job_view" ).button().unbind('click').click(function(){
			
			$('#f_tmp',top.document).empty();
			
			var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
			if(len>0){
				var sTmp = '';
				
				if(doc_gb=='41'){
					if($('#doc_etc_3').val()=='CTM'){
						$('#f_tmp',top.document).append("<textarea id='s_order_id_seqs' name='s_order_id_seqs' style='display:none;' />");
						
						for(var i=0;i<len;i++){
							sTmp += "\n"+getCellValue(gridObj_s_3,i,'order_id')+getCellValue(gridObj_s_3,i,'log_seq');	
						}
						$('#s_order_id_seqs',top.document).val(sTmp);
						
						$('#f_tmp',top.document).append("<input type='hidden' id='s_data_center' name='s_data_center' />");
						$('#s_data_center',top.document).val($('#doc_etc_4').val());
						
						$('#f_tmp',top.document).append("<input type='hidden' id='s_job_kind' name='s_job_kind' />");
						$('#s_job_kind',top.document).val($('#doc_etc_34').val());
						top.popActJobErr($('#doc_etc_1').val());
					}else{
						$('#f_tmp',top.document).append("<textarea id='s_job_id_seqs' name='s_job_id_seqs' style='display:none;' />");
						
						for(var i=0;i<len;i++){
							sTmp += "\n"+getCellValue(gridObj_s_3,i,'job_id')+getCellValue(gridObj_s_3,i,'log_seq');	
						}
						
						
						$('#f_tmp',top.document).append("<input type='hidden' id='s_job_kind' name='s_job_kind' />");
						$('#s_job_kind',top.document).val($('#doc_etc_34').val());
						top.popActJobErr($('#doc_etc_1').val());
					}
					
				}else{
					if($('#doc_etc_3').val()=='CTM'){
						$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
						
						for(var i=0;i<len;i++){
							sTmp += "\n"+getCellValue(gridObj_s_3,i,'job_id');	
						}
						$('#s_job_ids',top.document).val(sTmp);
						
						if(doc_gb=='01'){
							$('#f_tmp',top.document).append("<input type='hidden' name='apply_gb' value='DOC_EMPTY' />");
							top.popDefJobM_ctm($('#doc_etc_3').val(),'',$('#doc_etc_4').val(),'');
						}else{
							top.popDefJobV_ctm($('#doc_etc_3').val(),'',$('#doc_etc_4').val());
						}
					}else{
						$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
						
						for(var i=0;i<len;i++){
							sTmp += "\n"+getCellValue(gridObj_s_3,i,'job_id');	
						}
						$('#s_job_ids',top.document).val(sTmp);
						
						top.popDefJobM();
					}
					
				}
				
			}
			
		});
		
		$( "#btn_job_graph" ).button().unbind('click').click(function(){
			var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
			if(len>0){
				var obj 	= $('#'+gridObj_s_3.id).data('gridObj');
				var grid 	= $('#'+gridObj_s_3.id).data('grid');
				
				var job_work = '<%=s_job_work%>';
				var job_work_nm = '<%=s_job_work_nm%>';
				
				var job_kind = '<%=s_job_kind%>';
				var svr_grp = '<%=s_svr_grp%>';
				
				var job_ids = '';
				for(let i = 0; i < grid.getDataLength(); i++) {
					var job_id = getCellValue(gridObj_s_3, i, 'job_id');
					if(job_ids != '') {
						job_ids += "\n";
					}
					job_ids += job_id;
				}
				
				top.popDefJobGraph(
						job_kind 
						,job_work 
						,''
						,''
						,svr_grp
						,job_ids
						,doc_gb 
						);
			}
		}); 
		
		<%if("99".equals(SS_USER_GB)){ %>
		if(doc_gb=='01'||doc_gb=='02'){
			$( "#btn_admin" ).show().button().unbind('click').click(function(){
				
				if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
				if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
				
				$('#f_2 #hid_inputs').empty();
				var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
				if(len>0){
					
					var aHtml = [];
					if($('#doc_etc_3').val()=='CTM'){
						for(var i=0;i<len;i++){
							aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
						}
					}else{
						for(var i=0;i<len;i++){
							aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
						}
					}
					
					$('#f_2 #hid_inputs').html(aHtml.join(''));
					
				}else{
					alert('[작업] <%=CommonUtil.getMessage("ERROR.16") %>');
					return false;
				}
				
				if(confirm('[결재요청,결재]과정을 생략하고 작업을 승인합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')){
					$('#f_2 #doc_state').val('02');
					goPrc_doc('ins');
				}
				
			});
		}
		<%}%>
		
		$( "#btn_ins" ).button().unbind('click').click(function(){

			if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
			if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
			
			$('#f_2 #hid_inputs').empty();
			var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
			if(len>0){
				
				var aHtml = [];
				for(var i=0;i<len;i++){
					if(doc_gb=='41'){
						if($('#doc_etc_3').val()=='CTM'){
							aHtml.push("<input type='hidden' name='order_ymd' value='"+getCellValue(gridObj_s_3,i,'order_ymd')+"'  />");
							aHtml.push("<input type='hidden' name='order_id' value='"+getCellValue(gridObj_s_3,i,'order_id')+"'  />");
							aHtml.push("<input type='hidden' name='log_seq' value='"+getCellValue(gridObj_s_3,i,'log_seq')+"'  />");
						}else{
							aHtml.push("<input type='hidden' name='order_ymd' value='"+getCellValue(gridObj_s_3,i,'order_ymd')+"'  />");
							aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='log_seq' value='"+getCellValue(gridObj_s_3,i,'log_seq')+"'  />");
						}
						
					}else if(doc_gb=='31'){
						aHtml.push("<input type='hidden' name='job_work' value='"+getCellValue(gridObj_s_3,i,'job_work')+"'  />");
					}else{
						if($('#doc_etc_3').val()=='CTM'){
							if(doc_gb=='01'||doc_gb=='02'||doc_gb=='03'){
								for(var i=0;i<len;i++){
									aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
									aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
								}
							}else{
								for(var i=0;i<len;i++){
									aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
									aHtml.push("<input type='hidden' name='sched_table' value='"+getCellValue(gridObj_s_3,i,'sched_table')+"'  />");
									aHtml.push("<input type='hidden' name='description' value='"+getCellValue(gridObj_s_3,i,'description')+"'  />");
								}
							}
							
						}else{
							aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
						}
					}
				}
				$('#f_2 #hid_inputs').html(aHtml.join(''));
				
			}
			
			$('#f_2 #doc_state').val('00');
			goPrc_doc('ins');
		});
		
		$( "#btn_jobs" ).button().unbind('click').click(function(){
			
			$(this).hide();
			$('#btn_line').show();
			$('#t_g_tmp2').hide();
			$('#t_g_tmp2_1').show();
			
			$('#g_tmp2').hide().data('hid','Y');
			$('#g_tmp2_1').show().data('hid','N');
			var gridObj_s_2_1 = $('#g_tmp2_1').data('gridObj');
			if(gridObj_s_2_1==null){
				gridObj_s_2_1 = {
						id : "g_tmp2_1"
						,colModel:[
							{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
							,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work':'job_id',id:(doc_gb=='31')?'job_work':'job_id',name:(doc_gb=='31')?'업무코드':'작업ID',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellLeft'}
							,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work_nm':'job_nm',id:(doc_gb=='31')?'job_work_nm':'job_nm',name:(doc_gb=='31')?'업무명':'작업명',width:198,minWidth:198,headerCssClass:'cellCenter',cssClass:'cellLeft'}
					   		
							,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'cmd_owner',id:'cmd_owner',name:'실행계정',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				   			,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'실행명령어',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							
					   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		
					   		,{formatter:gridCellNoneFormatter,field:'job_kind',id:'job_kind',name:'job_kind',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'svr_grp',id:'svr_grp',name:'svr_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		
					   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'log_seq',id:'log_seq',name:'log_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		
					   		,{formatter:gridCellNoneFormatter,field:'order_id',id:'order_id',name:'order_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'discription',id:'discription',name:'discription',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'sched_table',id:'sched_table',name:'sched_table',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 					   		,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'cmd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   	]
						,rows:[]
				};
				
				viewGrid_1(gridObj_s_2_1,"ly_g_tmp2"); 
// 				viewGrid_1(gridObj_s_2_1,'ly_g_tmp2'+gridObj_s_2_1.id,{enableColumnReorder:true},'AUTO');
				
				$('#'+gridObj_s_2_1.id).data('grid').onContextMenu.subscribe(function (e) {
					e.preventDefault();
					
					$('#contextMenu_sJobs_01').removeClass('ui-state-disabled').unbind('click').click(function(){
						setGridSelectedRowsAll(gridObj_s_2_1);
					});
					
					var aSelRow = new Array;
					aSelRow = $('#'+gridObj_s_2_1.id).data('grid').getSelectedRows();
					if(aSelRow.length>0){
						$('#contextMenu_sJobs_02').removeClass('ui-state-disabled').unbind('click').click(function(){
							var obj = $('#g_jobs').data('gridObj');
							var iAddRow = 0;
							for(var i=0;i<aSelRow.length;i++){
								if(doc_gb=='31'){
									var job_work = getCellValue(gridObj_s_2_1,aSelRow[i],'job_work');
									var job_work_nm = getCellValue(gridObj_s_2_1,aSelRow[i],'job_work_nm');
									
									var job_kind = getCellValue(gridObj_s_2_1,aSelRow[i],'job_kind');
									var svr_grp = getCellValue(gridObj_s_2_1,aSelRow[i],'svr_grp');
									
									var key = job_work;
									
									if(!(aKey.indexOf(key)>-1)){
										obj.grid_idx++;
										var row = {
												job_work:job_work
												,job_work_nm:job_work_nm
												
												,job_kind:job_kind
												,svr_grp:svr_grp
												
												,grid_idx:obj.grid_idx
										};
										
										aKey.push(key);
										addGridRow(obj,row);
										
										iAddRow++;
									}
								}else{
									var job_id = getCellValue(gridObj_s_2_1,aSelRow[i],'job_id');
									var ver_seq = getCellValue(gridObj_s_2_1,aSelRow[i],'ver_seq');
									var job_nm = getCellValue(gridObj_s_2_1,aSelRow[i],'job_nm');
									
									var order_ymd = getCellValue(gridObj_s_2_1,aSelRow[i],'order_ymd');
									var log_seq = getCellValue(gridObj_s_2_1,aSelRow[i],'log_seq');
									
									var order_id = getCellValue(gridObj_s_2_1,aSelRow[i],'order_id');
									
									var description = getCellValue(gridObj_s_2_1,aSelRow[i],'description');
									var sched_table = getCellValue(gridObj_s_2_1,aSelRow[i],'sched_table');

									var cmd_node = getCellValue(gridObj_s_2_1,aSelRow[i],'cmd_node');
									var cmd_owner = getCellValue(gridObj_s_2_1,aSelRow[i],'cmd_owner');
									var cmd = getCellValue(gridObj_s_2_1,aSelRow[i],'cmd');	
									
									var key = job_id;
									
									if(doc_gb=='41'){
										if($('#doc_etc_3').val()=='CTM') key = order_id;
										key += log_seq;
									}
									
									if(!(aKey.indexOf(key)>-1)){
										obj.grid_idx++;
										var row = {
												job_id:job_id
												,ver_seq:ver_seq
												,job_nm:job_nm
												
												,order_ymd:order_ymd
												,log_seq:log_seq
												
												,order_id:order_id
												,description:description
												,sched_table:sched_table
												
												,cmd_node:cmd_node
												,cmd_owner:cmd_owner
												,cmd:cmd 
												
												,grid_idx:obj.grid_idx
										};
										
										aKey.push(key);
										addGridRow(obj,row);
										
										iAddRow++;
									}
								}
								
							}
							if( (doc_gb=='03'||doc_gb=='13')  && iAddRow>0){
								$('#btn_job_view').hide();
								$('#btn_report').hide();
								$('#ly_doc03_text').show();
							}
							$('#ly_ContextMenu_sJobs').hide();
						});
					}else{
						$('#contextMenu_sJobs_02').addClass('ui-state-disabled').unbind('click');
					}
						
					$( "#ly_ContextMenu_sJobs" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
				});
				
				if(doc_gb=='41'){
					if($('#doc_etc_3').val()=='CTM') getAutoJobErrList_ctm($('#doc_etc_1').val());
					else getAutoJobErrList($('#doc_etc_1').val());
				}else if(doc_gb=='31'){
					getAutoWorkList($('#s_job_kind').val());
				}else{
					if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
					else {
// 						alert($('#s_svr_grp').val());
// 						alert(doc_gb);
						getAutoDefJobList(doc_gb, $('#f_2_s #s_job_kind').val(), $('#f_2_s #s_svr_grp').val());
					}
				} 
			}
			
		});
		
		$( "#btn_line" ).button().unbind('click').click(function(){
			$(this).hide();
			$('#btn_jobs').show();
			$('#t_g_tmp2').show();
			$('#t_g_tmp2_1').hide();
			
			$('#g_tmp2').show().data('hid','N');
			$('#g_tmp2_1').hide().data('hid','Y');
		});
		
		$( "#btn_report" ).button().unbind('click').click(function(){
			//환경설정 > 기본설정의 최소 결재자 수 비교
			var approval_count = $('#'+gridObj_s_2.id).data('dataView').getLength();

			if(parseInt(approval_count) < <%=user_approval_count%>){
				alert("최소 결재 수보다 적습니다. 최소 결재 수 : "+<%=user_approval_count%>+"명");
				return false;
			}
			
			var fb_cmd = '<%=fb_cmd %>';
			var arr_fb_cmd = fb_cmd.split(',');  
			var checkShellContents_result = "";
			var r_msg = "";   
			if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
			if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
			if( isNullInput($('#f_2 #approval_line_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[결재선]","") %>') ) return false;
			
			$('#f_2 #hid_inputs').empty();
			var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
			
			if(len>0){
				
				var aHtml = [];
				for(var i=0;i<len;i++){
					if(doc_gb=='41'){
						if($('#doc_etc_3').val()=='CTM'){
							aHtml.push("<input type='hidden' name='order_ymd' value='"+getCellValue(gridObj_s_3,i,'order_ymd')+"'  />");
							aHtml.push("<input type='hidden' name='order_id' value='"+getCellValue(gridObj_s_3,i,'order_id')+"'  />");
							aHtml.push("<input type='hidden' name='log_seq' value='"+getCellValue(gridObj_s_3,i,'log_seq')+"'  />");
						}else{
							aHtml.push("<input type='hidden' name='order_ymd' value='"+getCellValue(gridObj_s_3,i,'order_ymd')+"'  />");
							aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='log_seq' value='"+getCellValue(gridObj_s_3,i,'log_seq')+"'  />");
						}
					}else if(doc_gb=='31'){
						aHtml.push("<input type='hidden' name='job_work' value='"+getCellValue(gridObj_s_3,i,'job_work')+"'  />");
					}
					//결재문서의 작업 금지어체크 (등록, 비정기수행)
					else if(doc_gb=='01' || doc_gb=='11'){
						aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
						aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
						aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
						aHtml.push("<input type='hidden' name='description' value='"+getCellValue(gridObj_s_3,i,'description')+"'  />");
						aHtml.push("<input type='hidden' name='sched_table' value='"+getCellValue(gridObj_s_3,i,'sched_table')+"'  />");  
						for(var j=0;j<arr_fb_cmd.length;j++){
							if(arr_fb_cmd[j] == '') continue;
// 							if(getCellValue(gridObj_s_3,i,'cmd').includes(arr_fb_cmd[j])){
							if(getCellValue(gridObj_s_3,i,'cmd').indexOf(arr_fb_cmd[j]) != -1 ){
								r_msg += 'JOB_ID : ' + getCellValue(gridObj_s_3,i,'job_id') + " '" + arr_fb_cmd[j] + "' " + '해당작업의 실행명령어 문자열 중 금지어가 포함되어 있습니다.' + "\n";
								// 								break;
							}
						}
					}else{
						if($('#doc_etc_3').val()=='CTM'){
							if(doc_gb=='01'||doc_gb=='02'||doc_gb=='03'){
								aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
								aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
							}else{
								aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
								aHtml.push("<input type='hidden' name='description' value='"+getCellValue(gridObj_s_3,i,'description')+"'  />");
								aHtml.push("<input type='hidden' name='sched_table' value='"+getCellValue(gridObj_s_3,i,'sched_table')+"'  />");
							}
							
						}else{
							aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
						}
					}
					
				}
				$('#checkShellContents_result').val(r_msg);
				$('#f_2 #hid_inputs').html(aHtml.join(''));
				
			}else{
				if(doc_gb=='31') alert('[업무] <%=CommonUtil.getMessage("ERROR.16") %>');
				else alert('[작업] <%=CommonUtil.getMessage("ERROR.16") %>');
				return false;
			}
			
			if($('#'+gridObj_s_2.id).data('dataView').getLength()==0){
				alert('<%=CommonUtil.getMessage("ERROR.30") %>');
				return false;
			}
			
			$('#f_2 #doc_state').val('01');
			
			goPrc_doc('ins');
			 
		});
		
		if(doc_gb=='02'||doc_gb=='12') doc_gb_nm = "<span style='color:red;'>"+doc_gb_nm+"</span>";
		else if(doc_gb=='03'||doc_gb=='13') doc_gb_nm = "<span style='color:blue;'>"+doc_gb_nm+"</span>";
// 		dlPop02('dl_tmp',doc_gb_nm,1000,500,false,function(){getMyList();});
		dlPop02('dl_tmp',doc_gb_nm,1300,600,false,true);
		
		$("#doc_etc_1").val('<%=curOrderYmd %>').unbind('click').click(function() {
			if(doc_gb=='31') dpCalMin(this.id,'yymmdd','<%=curOrderYmd %>');
			else dpCal(this.id,'yymmdd');
		});
		
		if(doc_gb=='41'){
			$("#doc_etc_1").data('v',$("#doc_etc_1").val());
			
			$("#doc_etc_1").unbind('change').change(function(e){
				if($("#doc_etc_1").data('v')!=$("#doc_etc_1").val()){
					aKey.length=0;
					gridObj_s_3.rows.length=0;
					gridObj_s_3.grid_idx=0;
					setGridRows(gridObj_s_3);
					
					if( $('#g_tmp2_1').data('hid')!=null && $('#g_tmp2_1').data('hid')=='N' ){
						if($('#doc_etc_3').val()=='CTM') getAutoJobErrList_ctm($('#doc_etc_1').val());
						else getAutoJobErrList($('#doc_etc_1').val());
					}
					
				}
				
				$("#doc_etc_1").data('v',$("#doc_etc_1").val());
			});
		}
		
		initIme();
	}
		
	function getApprovalLineConfUserList(doc_gb,approval_line_cd){
		var a_approval_line_cd = '';

		if(doc_gb=='01' || doc_gb=='02'|| doc_gb=='03') a_approval_line_cd = 'A1';
		else if(doc_gb=='11'||doc_gb=='12'||doc_gb=='13' || doc_gb=='21' || doc_gb=='31') a_approval_line_cd = 'A2';
		else a_approval_line_cd = 'A';
		
		doc_etc_34 = $('#doc_etc_34').val();
		if('<%=CommonUtil.getMessage("SYSTEM.GB")%>' != 'D'){
			if((doc_etc_34 == 'IPL' || doc_etc_34 == 'IPL_D' )&&(doc_gb == '01' || doc_gb == '03')) {
				a_approval_line_cd = 'A3';
			}
		}

		if(approval_line_cd=='') a_approval_line_cd = '';
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=approvalLineConfUserList&a_approval_line_cd='+a_approval_line_cd+'&s_approval_line_cd='+approval_line_cd;
		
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
							
							items.find('item').each(function(i){
								var approval_line_cd = $(this).find('approval_line_cd').text();
								var approval_seq = $(this).find('approval_seq').text();
								
								var approval_user_cd = $(this).find('approval_user_cd').text();
								var approval_user_nm = $(this).find('approval_user_nm').text();
								var approval_dept_nm = $(this).find('approval_dept_nm').text();
								var approval_duty_nm = $(this).find('approval_duty_nm').text();
								
								var approval_order = $(this).find('approval_order').text();
								var approval_gb = $(this).find('approval_gb').text();
								var approval_gb_nm = $(this).find('approval_gb_nm').text();
								
								rowsObj.push({'grid_idx':i
												,'approval_line_cd':approval_line_cd
												,'approval_seq':approval_seq
												
												,'approval_user_cd':approval_user_cd
												,'approval_user_nm':'['+approval_dept_nm+']'+'['+approval_duty_nm+'] '+approval_user_nm
												
												,'approval_order':approval_order
												,'approval_gb':approval_gb
												,'approval_gb_nm':approval_gb_nm
												
								});
								
							});
						
						}
						var obj = $("#g_tmp2").data('gridObj');
						obj.rows = rowsObj;
						setGridRows(obj);
						
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getAutoWorkList(s_job_kind, s_svr_grp){
		if($('#g_tmp2_1').data('hid')!='N') return false;
		
		try{viewProgBar(true);}catch(e){}
		
		var frm = null;
		
		var f_2_s = document.f_2_s;
		f_2_s.s_job_kind.value = s_job_kind;
		f_2_s.s_svr_grp.value = s_svr_grp;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=customCodeList&s_use_yn=Y&s_c_gb=JOB_WORK';
		
		<%if( !"99".equals(SS_USER_GB) ) out.println("url += '&s_c_user_cd="+SS_USER_CD+"';");%>
		
		var xhr = new XHRHandler( url, f_2_s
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
							rowsObj[idx].job_work = rowsObj[idx].c_cd;
							rowsObj[idx].job_work_nm = rowsObj[idx].c_nm;
							
							rowsObj[idx].job_kind = rowsObj[idx].c_etc_4;
							rowsObj[idx].svr_grp = rowsObj[idx].c_etc_5;
						});
					}
					
					var obj = $('#g_tmp2_1').data('gridObj');
					obj.rows = rowsObj;
					setGridRows(obj);
					//컬럼 자동 조정 기능
					$('body').resizeAllColumns(); 
					
				});
				
				try{viewProgBar(false);}catch(e){}
			}
		, null );
		
		xhr.sendRequest();
	}
	
	function goPrc_doc(flag){
		var workHour_yn  = "";
		var s_work_time = "<%=s_work_time%>";
		var e_work_time = "<%=e_work_time%>";
		var bizDay_yn = "<%=bizDay_yn%>";
		var end = "";
		
		if(flag == "ins" ){
			var today = new Date();
			
			var hh = ('0' + today.getHours()).slice(-2); 
			var mm = ('0' + today.getMinutes()).slice(-2);
			var curTime = ('0' + today.getHours()).slice(-2) + ('0' + today.getMinutes()).slice(-2);
			
			//업무시간 외 또는 휴일이면 해당문서는 즉시 승인, 결재선 후결처리 2021.08.06 이상훈 
			if(curTime < s_work_time || curTime > e_work_time || bizDay_yn == 'false'){ 
				if( !confirm("업무시간이 아니거나 휴무일입니다." + "\n\n계속 진행 하시겠습니까?") ) return;  
				workHour_yn = 'N';   
			}
		}

		var f = document.f_2;

		if ($('#checkShellContents_result').val() != "" ) {  
			if( !confirm($('#checkShellContents_result').val() + "\n\n계속 진행 하시겠습니까?")) return;       
		}
		
		if( !confirm("처리하시겠습니까?") ) return;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c0202_p&flag="+flag+"&workHour_yn="+workHour_yn+"&defJobYn=Y";
		f.submit();
	}
	
	//수정요청서 저장 후 호출(result.jsp)
	function popDocModify(doc_cd,pop_yn){
		aKey.length = 0;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=docDetail&s_doc_cd='+doc_cd;
			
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
					
					$(xmlDoc).find('doc').each(function() {
				
						var doc_title 		= '';
						var doc_content 	= '';						
						var doc_gb 			= '';
						var doc_gb_nm 		= '';						
						var doc_etc_1 		= '';
						var doc_etc_2 		= '';
						var doc_etc_3 		= '';
						var doc_etc_4 		= '';						
						var doc_user_cd 	= '';
						var doc_user_nm 	= '';
						var doc_dept_nm 	= '';
						var doc_duty_nm 	= '';						
						var doc_state 		= '';
						var doc_state_nm 	= '';
						var report_date 	= '';						
						var ins_date 		= '';
						var recevie_cd 		= '';
						var trans_gb 		= '';
						
						var items 	= $(this).find('items');						
						var rowsObj = new Array();
						
						if(items.attr('cnt')=='0'){
						}else{
							
							items.find('item').each(function(i) {
								
								doc_title 		= $(this).find('doc_title').text();
								doc_content 	= $(this).find('doc_content').text();								
								doc_gb 			= $(this).find('doc_gb').text();
								doc_gb_nm 		= $(this).find('doc_gb_nm').text();								
								doc_etc_1 		= $(this).find('doc_etc_1').text();
								doc_etc_2 		= $(this).find('doc_etc_2').text();
								doc_etc_3 		= $(this).find('doc_etc_3').text();
								doc_etc_4 		= $(this).find('doc_etc_4').text();								
								doc_user_cd 	= $(this).find('doc_user_cd').text();
								doc_user_nm 	= $(this).find('doc_user_nm').text();
								doc_dept_nm 	= $(this).find('doc_dept_nm').text();
								doc_duty_nm 	= $(this).find('doc_duty_nm').text();								
								doc_state 		= $(this).find('doc_state').text();
								doc_state_nm	= $(this).find('doc_state_nm').text();
								report_date 	= $(this).find('report_date').text();								
								ins_date 		= $(this).find('ins_date').text();
								recevie_cd 		= $(this).find('recevie_cd').text();
								trans_gb 		= $(this).find('trans_gb').text();
								
							});
						
						}
						
						var sHtml="<div id='dl_tmp' style='overflow:hidden;display:none;padding:0;'>";
						
						sHtml+="<form id='f_2_s' name='f_2_s' method='post' onsubmit='return false;'>";
						sHtml+="<input type='hidden' id='s_job_kind' name='s_job_kind' />";
						sHtml+="<input type='hidden' id='s_data_center' name='s_data_center' />";
						
						sHtml+="<ul id='ly_searchJobs' style='position:absolute;z-index:2999;display:none;'>";
						sHtml+="	<li style='width:240px;'>";
						
						sHtml+="		<div style='float:left;padding-top:3px;width:70px;' class='cl_svr_grp' >시스템</div>";
						sHtml+="			<select id='s_svr_grp' name='s_svr_grp' style='width:160px;' class='cl_svr_grp'>";
				<%
						for(int i=0;i<aGrp.length;i++){
				%>
<%-- 						sHtml+="			<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("SVR.SYS.GB."+aGrp[i]+"") %></option>";	 --%>
						sHtml+="			<option value='<%=aGrp[i] %>' ><%=sGN[i] %></option>";
				<%
						}	
				%>
						sHtml+="			</select>";
						sHtml+="		<div style='clear:both;' class='cl_svr_grp' />";
						
						if(doc_gb!='31'){
						sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>업무그룹</div>";
						sHtml+="			<select id='s_job_work' name='s_job_work' style='width:160px;'><option value=''>전체</option></select>";
						sHtml+="		<div style='clear:both;' />";
						sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업그룹</div>";
						sHtml+="			<select id='s_job_grp' name='s_job_grp' style='width:160px;'></select>";
						sHtml+="		<div style='clear:both;' />";
						sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업ID(%)</div>";
						sHtml+="			<input type='text' id='sl_job_id' name='sl_job_id' class='ime_disabled' style='width:160px;' />";
						sHtml+="		<div style='clear:both;' />";
						sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업명(%)</div>";
						sHtml+="			<input type='text' id='sl_job_nm' name='sl_job_nm' style='width:160px;' />";
						sHtml+="		<div style='clear:both;' />";
						sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업IDs</div>";
						sHtml+="			<textarea id='s_job_ids' name='s_job_ids' class='ime_disabled' style='width:160px;height:70px;' ></textarea>";
						sHtml+="		<div style='clear:both;' />";
						sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업서버</div>";
						sHtml+="			<input type='text' id='sl_cmd_node' name='sl_cmd_node' style='width:160px;' />";
						sHtml+="		<div style='clear:both;' />";
						}
						sHtml+="		<div style='text-align:right;padding:5px 2px 2px 0px'>";
						sHtml+="			<span id='btn_searchJobs'>검색</span>";
						sHtml+="		</div>";
						sHtml+="	</li>";
						sHtml+="</ul>";
						sHtml+="</form>";
						
						sHtml+="<form id='f_2' name='f_2' method='post' onsubmit='return false;'>";
						sHtml+="<input type='hidden' id='doc_cd' name='doc_cd' />";
						sHtml+="<input type='hidden' id='doc_state' name='doc_state' />";
						sHtml+="<input type='hidden' id='fb_cmd' name='fb_cmd' value='<%=fb_cmd %>'/>";
						sHtml+="<input type='hidden' id='doc_gb' name='doc_gb' value='"+doc_gb+"' />";
						
						sHtml+="<div id='hid_inputs' style='display:none;'></div>";
						
						sHtml+="<table style='width:100%;height:585px;border:none;'><tr><td style='vertical-align:top;height:100%;width:65%;' >";
						
						sHtml+="<table style='width:100%;height:100%;border:none;'><tr style='height:10px;'><td style='vertical-align:top;'><h4 class='ui-widget-header ui-corner-all'><div class='title_area' ><span style='float:left;'>";
						
						if(doc_gb=='11'||doc_gb=='12'||doc_gb=='13'||doc_gb=='31'){
							sHtml+="의뢰서";
						}else if (doc_gb == "51"){
							sHtml+="파일전송";
						}else{
							sHtml+="요청서";
						}
						
						sHtml+="</span>";
						
						sHtml+="<span style='float:right;margin:2px 3px 0px 0px;'><input type='hidden' id='doc_etc_3' name='doc_etc_3'/><input type='hidden' id='doc_etc_4' name='doc_etc_4'/>  ";
						
						if (doc_gb != '51') {
							sHtml+="<select id='doc_etc_34' name='doc_etc_34' >";
						<%
								for(int i=0;i<aKind.length;i++){
									if( "CTM".equals(aKind[i]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
									
									if( "IPL".equals(aKind[i]) || CommonUtil.toArrayList(CommonUtil.getMessage("JOB.GRP_ORDER.KIND").split(",")).contains(aKind[i]) ){
// 										out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
										out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
									}else if("CHK_C".equals(aKind[i])){
// 										out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
										out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
									}else{
										if("CTM".equals(aKind[i])){
											aGb = CommonUtil.getMessage("CTM.GB").split(",");
											for(int n=0;n<aGb.length;n++){
// 												out.println("if(doc_gb!='31') sHtml += \"<option value='"+aKind[i]+","+aGb[n] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i])+" ["+CommonUtil.getMessage("CTM."+aGb[n]+".NM")+"]" +"</option>\" ");
												out.println("if(doc_gb!='31') sHtml += \"<option value='"+aKind[i]+","+aGb[n] +"' >"+aKind_nm[i]+" ["+CommonUtil.getMessage("CTM."+aGb[n]+".NM")+"]" +"</option>\" ");
											}
										}else{
// 											out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
											out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
										}
									}
								}	
						%>
							sHtml+="</select>";
						}
						
						sHtml+="			</span></div>";
						sHtml+="		<div style='clear:both;' />";
						sHtml+="</h4></td></tr>";
						
						sHtml+="<tr><td id='ly_g_tmp1' style='vertical-align:top;' >";
						sHtml+="<div id='g_tmp1' class='ui-widget-header ui-corner-all' ></div>";
						sHtml+="</td></tr>";
						sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
						
						if(doc_user_cd=='<%=SS_USER_CD %>'){
						sHtml+="<div align='right' class='btn_area_s' >";
						if(doc_gb!='31' && doc_gb!='51') sHtml+="<span id='btn_job_view' style='float:left;' >"+( (doc_gb=='03'||doc_gb=='13')?"작업수정":"작업보기" )+"</span>";
						sHtml+="&nbsp";
						if(doc_gb=='01'||doc_gb=='03'||doc_gb=='11'||doc_gb=='31') sHtml+="<span id='btn_job_graph' style='float:left; margin-left:4px;' >작업그래프</span>";
						if(doc_gb=='03'||doc_gb=='13') sHtml+="<span id='ly_doc03_text' style='float:left;color:red;' >*문서저장후 목록에 있는 작업을 수정합니다.</span>";
						sHtml+="<span id='btn_admin' style='display:none;'>관리자즉시결재</span>";
						sHtml+="&nbsp";
						sHtml+="<span id='btn_udt' style='display:none;'>저장</span>";
						sHtml+="&nbsp";
						sHtml+="<span id='btn_del' style='display:none;'>삭제</span>";
						sHtml+="</div>";
						}
						sHtml+="</h5></td></tr></table>";
						
						sHtml+="</td><td style='vertical-align:top;width:2px;height:100%;' ></td><td style='vertical-align:top;height:100%;width:35%;' >";
						
						sHtml+="<table style='width:100%;height:100%;border:none;'><tr style='height:10px;'><td style='vertical-align:top;'><h4  class='ui-widget-header ui-corner-all'  >";
						sHtml+="<div id='t_g_tmp2' class='title_area' ><select id='approval_line_cd' name='approval_line_cd' style='height:17px' ></select></div>";
						if(doc_gb!='51') sHtml+="<div id='t_g_tmp2_1' class='title_area' style='display:none;'>"+( (doc_gb=='31')?"업무선택":"작업선택" )+"</div>";
						sHtml+="</h4></td></tr>";
						sHtml+="<tr><td id='ly_g_tmp2' style='vertical-align:top;' >";
						sHtml+="<div id='g_tmp2' class='ui-widget-header ui-corner-all' ></div>";
						sHtml+="<div id='g_tmp2_1' class='ui-widget-header ui-corner-all' style='display:none;' ></div>";
						sHtml+="</td></tr>";
						sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
						
						if(doc_user_cd=='<%=SS_USER_CD %>'){
						sHtml+="<div align='right' class='btn_area_s' >";
						if(doc_gb!='51') sHtml+="<span id='btn_jobs' style='float:left;' >"+( (doc_gb=='31')?"업무선택":"작업선택" )+"</span>";
						sHtml+="<span id='btn_line' style='float:left;display:none;' >결재선선택</span>";
						sHtml+="<span id='btn_report' style='float:right;'>결재요청</span>";
						sHtml+="</div>";
						}
						
						sHtml+="</h5></td></tr></table>";
						
						sHtml+="</td></tr></table>";
						
						sHtml+="</form>";
						
						sHtml+="<ul id='ly_ContextMenu_jobs' style='position:absolute;z-index:2999;display:none;'>";
						sHtml+="<li id='contextMenu_jobs_01' ><a href='#'>전체선택</a></li>";
						sHtml+="<li id='contextMenu_jobs_02' ><a href='#'>Selected : 제외</a></li>";
						sHtml+="</ul>";
						
						sHtml+="<ul id='ly_ContextMenu_sJobs' style='position:absolute;z-index:2999;display:none;'>";
						sHtml+="<li id='contextMenu_sJobs_01' ><a href='#'>전체선택</a></li>";
						sHtml+="<li id='contextMenu_sJobs_02' ><a href='#'>Selected : 추가</a></li>";
						sHtml+="</ul>";
						
						sHtml+="</div>";
						
						if(pop_yn!=null && pop_yn=='Y'){
							
						}else{
							$('#dl_tmp').remove();
							$('body').append(sHtml);
						}
						
						if(doc_gb=='03'||doc_gb=='13'){
							$('#btn_job_view').show();
							$('#btn_report').show();
							$('#ly_doc03_text').hide();
						}
						
						$('#btn_ins').hide();
						$('#btn_udt').show();
						$('#btn_del').show();
						$('#btn_report').show();
						
						var icons = null;
						icons = "<div style='float:right'>";
						icons += "<a href='#' id='icon_searchJobs' title='Search' style='height:15px;' ></a>";
						icons += "</div>";
						$("#t_g_tmp2_1").append(icons);
						
						$('#icon_searchJobs').button({icons:{primary:'ui-icon-search'},text:false}).unbind('click').click(function(e){
							$('#btn_searchJobs').button().unbind('click').click(function(){
								$('#ly_searchJobs').hide();
								if(doc_gb=='31') getAutoWorkList($('#s_job_kind').val());
								else if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
// 								else getAutoDefJobList(doc_gb);
								else getAutoDefJobList(doc_gb, $('#s_job_kind').val(), $('#s_svr_grp').val());
							});
							
							$( "#ly_searchJobs" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "right top",at: "center",of: e,collision: "fit" });
						});
						
						var headerObj = new Array();
						var hTmp1 = "";
						var hTmp2 = "";
						hTmp1 += "<div class='cellTitle_1' >문서번호</div>";
						hTmp2 += "<div class='cellContent_1' >"+doc_cd+"</div>";
						hTmp1 += "<div class='cellTitle_1' >기안자</div>";
						hTmp2 += "<div class='cellContent_1' >["+doc_dept_nm+"]["+doc_duty_nm+"] "+doc_user_nm+"</div>";
						hTmp1 += "<div class='cellTitle_1' >제 목</div>";
						hTmp2 += "<div class='cellContent_1'><div class='gridInput_area' ><input type='text' name='doc_title' id='doc_title' style='width:100%;border:0px none;'></div></div>";
						hTmp2 += "<div class='cellContent_1'><div class='gridInput_area' ><input type='text' name='doc_title' id='doc_title' style='width:100%;border:0px none;'></div></div>";
						if(doc_gb=='51'){
							hTmp1 += "<div class='cellTitle_1' style='height:140px;'>내 용</div>";
							hTmp2 += "<div class='cellContent_1' style='height:140px;'><div class='gridInput_area' ><textarea name='doc_content' id='doc_content' wrap='off' style='width:100%;height:135px;'></textarea></div></div>";
						}else{
							hTmp1 += "<div class='cellTitle_1' style='height:160px;'>내 용</div>";
							hTmp2 += "<div class='cellContent_1' style='height:160px;'><div class='gridInput_area' ><textarea name='doc_content' id='doc_content' wrap='off' style='width:100%;height:155px;'></textarea></div></div>";
						}
						if(doc_gb=='11'){
							hTmp1 += "<div class='cellTitle_1' >기준일</div>";
							hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' > ( Hold : <select id='doc_etc_2' name='doc_etc_2' ><option value='Y' >Y</option><option value='N' >N</option></select> )</div>";
							hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
							hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
						}else if(doc_gb=='12'||doc_gb=='13'){
							hTmp1 += "<div class='cellTitle_1' >기준일</div>";
							hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' ></div>";
							hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
							hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
						}else if(doc_gb=='31'){
							hTmp1 += "<div class='cellTitle_1' >기준일</div>";
							hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' ></div>";
							hTmp1 += "<div class='cellTitle_1' style='height:210px;'>업무</div>";
							hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
						}else if(doc_gb=='51'){
							
							if ( trans_gb == '00' || trans_gb == '01' ) {
								hTmp1 += "<div class='cellTitle_1' >서버명</div>";
								hTmp2 += "<div class='cellContent_1' >"+recevie_cd+"</div>";
							}
							
							hTmp1 += "<div class='cellTitle_1' style='height:210px;'>파일</div>";
							hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
							hTmp2 += "<input type='hidden' id='doc_etc_1' name='doc_etc_1' value='"+doc_etc_1+"'>";
						}else{
							hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
							hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
						}
						headerObj.push({name:hTmp1,id_s:'c_1',id_e:'c_1'});
						headerObj.push({name:hTmp2,id_s:'c_2',id_e:'c_2'});
						var gridObj_s = {
							id : "g_tmp1"
							,colModel:[
						  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구 분',width:95,minWidth:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
								,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내 용',width:720,minWidth:450,headerCssClass:'cellCenter',cssClass:'cellLeft'}
							   	
						   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
						   	]
							,rows:[]
							,headerRowHeight:500
							,colspan:headerObj
							,vscroll:false
						};
						
						if(pop_yn!=null && pop_yn=='Y'){
							gridObj_s = $('#'+gridObj_s.id).data('gridObj');
						}else{
							viewGrid_1(gridObj_s,'ly_'+gridObj_s.id,{enableColumnReorder:true},'AUTO');
						}
						
						$('#ly_doc_cd').html(doc_cd);
						$('#doc_cd').val(doc_cd);
						$('#doc_title').val(toHtmlV(doc_title));
						$('#doc_content').val(toHtmlV(doc_content));
						
						$('#doc_etc_1').val(toHtmlV(doc_etc_1));
						$('#doc_etc_2').val(toHtmlV(doc_etc_2));
						$('#doc_etc_3').val(toHtmlV(doc_etc_3));
						$('#doc_etc_4').val(toHtmlV(doc_etc_4));
						
						var _doc_etc_34 = $('#doc_etc_3').val();
						if($('#doc_etc_4').val()!='') _doc_etc_34+=','+$('#doc_etc_4').val();
						setSelectedValue(document.getElementById('doc_etc_34'),_doc_etc_34);
						$("#doc_etc_34").unbind('change').change(function() {
							var doc_etc_34 = $(this).val();
							var _doc_etc_3 = doc_etc_34;
							var _doc_etc_4 = '';
							if(doc_etc_34.indexOf(',')>-1){
								_doc_etc_3 = doc_etc_34.split(',')[0];
								_doc_etc_4 = doc_etc_34.split(',')[1];
							}
							
							$('#f_2_s #s_job_kind').val(_doc_etc_3);
							
							$('.cl_svr_grp').show();
							$('#f_2_s #s_svr_grp').prop('disabled',false);
							if(_doc_etc_3=='DR'){
								$('#f_2_s #s_svr_grp option').prop('disabled',true);
								$('#f_2_s #s_svr_grp option[value=""]').prop('disabled',false);
								$('#f_2_s #s_svr_grp option[value*=DR]').prop('disabled',false);
								$('#f_2_s #s_svr_grp option:enabled:first').prop('selected',true);
							}else if(_doc_etc_3=='CTM'){
								$('#f_2_s #s_data_center').val(_doc_etc_4);
								$('.cl_svr_grp').hide();
								$('#f_2_s #s_svr_grp').prop('disabled',true);
								setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=CTM_JOB_WORK&s_c_etc_5='+encodeURIComponent(_doc_etc_4)+'&f_opt='+encodeURIComponent(':: 업무그룹 ::') );
								$("#f_2_s #s_job_work").trigger('change');
							}else{
								$('#f_2_s #s_svr_grp option').prop('disabled',false);
								$('#f_2_s #s_svr_grp option:enabled:first').prop('selected',true);
							}
							if(_doc_etc_3!='CTM' && doc_gb!='31') $("#f_2_s #s_svr_grp").trigger('change');
							
							var chg_yn = 'N';
							if( $('#doc_etc_3').val()!=_doc_etc_3 || (_doc_etc_3=='CTM' && $('#doc_etc_4').val()!=_doc_etc_4) ){
								chg_yn='Y';
							}
							
							$('#doc_etc_3').val(_doc_etc_3);
							$('#doc_etc_4').val(_doc_etc_4);
							
							getApprovalLineConfUserList(doc_gb,$('#approval_line_cd').val());
							
							if( chg_yn=='Y' ){
								if(aKey.length>0){
									aKey.length=0;
									gridObj_s_3.rows.length=0;
									gridObj_s_3.grid_idx=0;
									setGridRows(gridObj_s_3);
								}
								if( $('#g_tmp2_1').data('hid')!=null && $('#g_tmp2_1').data('hid')=='N' ){
									if(doc_gb=='41'){ 
										if($('#doc_etc_3').val()=='CTM') getAutoJobErrList_ctm($('#doc_etc_1').val());
										else getAutoJobErrList($('#doc_etc_1').val());
									}else if(doc_gb=='31'){
										getAutoWorkList($('#f_s #s_job_kind').val(), $('#f_s #s_svr_grp').val());
									}else{
										if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
// 										else getAutoDefJobList(doc_gb);
										else getAutoDefJobList(doc_gb, $('#f_2_s #s_job_kind').val(), $('#f_2_s #s_svr_grp').val());
									}
								}
							}
							
						});
						$("#f_2_s #s_svr_grp").unbind('change').change(function() {
							setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=JOB_WORK&s_c_etc_4='+$("#f_2_s #s_job_kind").val()+'&s_c_etc_5='+encodeURIComponent($(this).val())+'&f_opt='+encodeURIComponent(':: 업무그룹 ::') );
							$("#f_2_s #s_job_work").trigger('change');
						});
						$("#f_2_s #s_job_work").change(function() {
							if($('#f_2_s #s_job_kind').val()=='CTM') setSelectItemList('<%=sContextPath %>/common.do?c=cData_ctm&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_data_center='+$('#f_2_s #s_data_center').val()+'&s_job_work='+encodeURIComponent($(this).val()) );
							else setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_job_kind='+$('#f_2_s #s_job_kind').val()+'&s_svr_grp='+$('#f_2_s #s_svr_grp').val()+'&s_job_work='+encodeURIComponent($(this).val()) );
						});
						$("#doc_etc_34").trigger('change');
						
						var gridObj_s_2 = {
							id : "g_tmp2"
							,colModel:[
								{formatter:gridCellNoneFormatter,field:'approval_order',id:'approval_order',name:'결재순서',width:70,minWidth:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
								,{formatter:gridCellNoneFormatter,field:'approval_gb_nm',id:'approval_gb_nm',name:'결재구분',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
								,{formatter:gridCellNoneFormatter,field:'approval_user_nm',id:'approval_user_nm',name:'결재자',width:233,minWidth:233,headerCssClass:'cellCenter',cssClass:'cellLeft'}
							   	
						   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
						   	]
							,rows:[]
						};
						
						if(pop_yn!=null && pop_yn=='Y'){
							gridObj_s_2 = $('#'+gridObj_s_2.id).data('gridObj');
						}else{
// 							viewGrid_1(gridObj_s_2,"ly_"+gridObj_s_2.id);
							viewGrid_1(gridObj_s_2,'ly_'+gridObj_s_2.id,{enableColumnReorder:true},'AUTO');
						}
						
						// 파일전송일 경우 하단의 작업 목록 그리드 대신 파일 목록 그리드 조회
						if (doc_gb == '51') {
						
							var gridObj_s_3 = {
								id : "g_jobs"
								,colModel:[
	    
									{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:40,minWidth:40,headerCssClass:'cellCenter',cssClass:'cellCenter'}
									,{formatter:gridCellNoneFormatter,field:'file_nm',id:'file_nm',name:'파일명',width:160,minWidth:160,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:'recevie_dir',id:'recevie_dir',name:'위치',width:210,minWidth:210,headerCssClass:'cellCenter',cssClass:'cellLeft'}
							   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   	]
								,rows:[]
								,grid_idx:0
							};
							
						} else {
							
							var gridObj_s_3 = {
								id : "g_jobs"
								,colModel:[
	    
									{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
									,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work':'job_id',id:(doc_gb=='31')?'job_work':'job_id',name:(doc_gb=='31')?'업무코드':'작업ID',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work_nm':'job_nm',id:(doc_gb=='31')?'job_work_nm':'job_nm',name:(doc_gb=='31')?'업무명':'작업명',width:198,minWidth:198,headerCssClass:'cellCenter',cssClass:'cellLeft'}
							   		
									,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:100,minWidth:100,headerCssClass:(doc_gb=='31')?'cellHid':'cellCenter',cssClass:(doc_gb=='31')?'cellHid':'cellLeft'}
							   		,{formatter:gridCellNoneFormatter,field:'cmd_owner',id:'cmd_owner',name:'실행계정',width:100,minWidth:100,headerCssClass:(doc_gb=='31')?'cellHid':'cellCenter',cssClass:(doc_gb=='31')?'cellHid':'cellLeft'}
						   			,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'실행명령어',width:200,minWidth:200,headerCssClass:(doc_gb=='31')?'cellHid':'cellCenter',cssClass:(doc_gb=='31')?'cellHid':'cellLeft'}
							   		
							   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		
							   		,{formatter:gridCellNoneFormatter,field:'job_kind',id:'job_kind',name:'job_kind',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'svr_grp',id:'svr_grp',name:'svr_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		
							   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'log_seq',id:'log_seq',name:'log_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		
							   		,{formatter:gridCellNoneFormatter,field:'order_id',id:'order_id',name:'order_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'discription',id:'discription',name:'discription',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'sched_table',id:'sched_table',name:'sched_table',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   	]
								,rows:[]
								,grid_idx:0
							};
						}
							
						if(pop_yn!=null && pop_yn=='Y'){
							destroyGrid(gridObj_s_3);
							viewGrid_1(gridObj_s_3,'ly_'+gridObj_s_3.id,{enableColumnReorder:true},'AUTO');
						}else{
							viewGrid_1(gridObj_s_3,'ly_'+gridObj_s_3.id,{enableColumnReorder:true},'AUTO');
						}
						
						$('#'+gridObj_s_3.id).data('grid').onContextMenu.subscribe(function (e) {
							e.preventDefault();
							
							var grid = $('#'+gridObj_s_3.id).data('grid');
							
							$('#contextMenu_jobs_01').removeClass('ui-state-disabled').unbind('click').click(function(){
								setGridSelectedRowsAll(gridObj_s_3);
							});
							
							var aSelRow = new Array;
							aSelRow = $('#'+gridObj_s_3.id).data('grid').getSelectedRows();
							if(aSelRow.length>0){
								$('#contextMenu_jobs_02').removeClass('ui-state-disabled').unbind('click').click(function(){
									var grid_idxs = [];
									for(var i=0;i<aSelRow.length;i++){
										grid_idxs.push(getCellValue(gridObj_s_3,aSelRow[i],'grid_idx'));
									}
									for(var i=0;i<grid_idxs.length;i++){
										var key = '';
										
										key = getCellValueGridIdx(gridObj_s_3,grid_idxs[i],(doc_gb=='31')?'job_work':'job_id');
										aKey.splice(aKey.indexOf(key),1);
										delGridRowGridIdx(gridObj_s_3,grid_idxs[i]);
									}
									
									if(doc_gb=='03'||doc_gb=='13'){
										$('#btn_job_view').hide();
										$('#btn_report').hide();
										$('#ly_doc03_text').show();
									}
								});
							}else{
								$('#contextMenu_jobs_02').addClass('ui-state-disabled').unbind('click');
							}
								
							$( "#ly_ContextMenu_jobs" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
						});
						
						if(doc_gb=='31'){
							$('#'+gridObj_s_3.id).data('grid').onDblClick.subscribe(function (e, args) {
								
								e.preventDefault();
								
								var grid = $('#'+gridObj_s_3.id).data('grid');
								var cell = grid.getCellFromEvent(e);
								
								var job_work = getCellValue(gridObj_s_3,cell.row,'job_work');
								
								var job_kind = getCellValue(gridObj_s_3,cell.row,'job_kind');
								var svr_grp = getCellValue(gridObj_s_3,cell.row,'svr_grp');
								
								top.popDefJobGraph(
										job_kind
										,job_work
										,''
										,''
										,svr_grp
										);
							});	
						}
						
						setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=approval_line_cd&itemGb=approvalLineConfList&s_user_cd=<%=SS_USER_CD %>');
						
						$('#approval_line_cd').unbind('change').change(function(){
							getApprovalLineConfUserList(doc_gb,$(this).val());
						});
						
						//내문서 -> 보관문서 -> 결재선 한개일 경우 자동 세팅 
						setTimeout(function(){
							if($('#approval_line_cd option').size() == 2){  
								$('#approval_line_cd').trigger('change');
							} 
						}, 300);   
						
						$( "#btn_job_view" ).button().unbind('click').click(function(){
							
							if($('#doc_etc_3').val()=='CTM'){
								$('#f_tmp',top.document).empty();
								$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
								
								var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
								if(len>0){
									
									var sTmp = '';
									for(var i=0;i<len;i++){
										sTmp += "\n"+getCellValue(gridObj_s_3,i,'job_id');	
									}
									$('#s_job_ids',top.document).val(sTmp);
									
									if(doc_gb=='01' || doc_gb=='03'){
										$('#f_tmp',top.document).append("<input type='hidden' id='s_doc_cd' name='s_doc_cd' />");
										$('#s_doc_cd',top.document).val(doc_cd);
										
										top.popDefJobM_ctm($('#doc_etc_3').val(),'',$('#doc_etc_4').val(),'');
									}else if(doc_gb=='13'){
										$('#f_tmp',top.document).append("<input type='hidden' id='s_doc_cd' name='s_doc_cd' />");
										$('#s_doc_cd',top.document).val(doc_cd);
										
										top.popActJobM_ctm($('#doc_etc_3').val(),'',$('#doc_etc_4').val());
									}else{
										top.popDefJobV_ctm($('#doc_etc_3').val(),'',$('#doc_etc_4').val());
									}
								}
							}else{
								$('#f_tmp',top.document).empty();
								$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
								
								var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
								if(len>0){
									
									var sTmp = '';
									for(var i=0;i<len;i++){
										sTmp += "\n"+getCellValue(gridObj_s_3,i,'job_id');	
									}
									$('#s_job_ids',top.document).val(sTmp);
									
									if(doc_gb=='03') top.popDefJobMDocUdt(doc_cd,'Y');
									else top.popDefJobM();
								}
							}
							
						});
						
						$( "#btn_job_graph" ).button().unbind('click').click(function(){
							var len = $('#'+gridObj_s_3.id).data('dataView').getLength(); 
							if(len>0){
									var obj 	= $('#'+gridObj_s_3.id).data('gridObj');
									var grid 	= $('#'+gridObj_s_3.id).data('grid');
									
									var job_work = '<%=s_job_work%>';
									var job_work_nm = '<%=s_job_work_nm%>';
									
									var job_kind = '<%=s_job_kind%>';
									var svr_grp = '<%=s_svr_grp%>';
									
									var job_ids = '';
									for(let i = 0; i < grid.getDataLength(); i++) {
										var job_id = getCellValue(gridObj_s_3, i, 'job_id');
										if(job_ids != '') {
											job_ids += "\n";
										}
										job_ids += job_id;  
									}
									
									top.popDefJobGraph(
											job_kind
											,job_work
											,''
											,''
											,svr_grp
											,job_ids
											,doc_gb
											);
								}
							});
						
						<%if("99".equals(SS_USER_GB)){ %>
						if(doc_gb=='01'||doc_gb=='02'||doc_gb=='03'||doc_gb=='51'){
							$( "#btn_admin" ).show().button().unbind('click').click(function(){
								
								if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
								if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
								
								$('#f_2 #hid_inputs').empty();
								var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
								if(len>0){
									
									var aHtml = [];
									if($('#doc_etc_3').val()=='CTM'){
										for(var i=0;i<len;i++){
											aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
											aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
										}
									}else{
										for(var i=0;i<len;i++){
											aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
											aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
										}
									}
									
									$('#f_2 #hid_inputs').html(aHtml.join(''));
									
								}else{
									alert('[작업] <%=CommonUtil.getMessage("ERROR.16") %>');
									return false;
								}
								
								if(confirm('[결재요청,결재]과정을 생략하고 작업을 승인합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')){
									$('#f_2 #doc_state').val('02');
									goPrc_doc('udt');
								}
								
							});
						}
						<%}%>
						
						$( "#btn_udt" ).button().unbind('click').click(function(){
							
							if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
							if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
							
							$('#f_2 #hid_inputs').empty();
							var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
							if(len>0){
								
								var aHtml = [];
								for(var i=0;i<len;i++){
									if(doc_gb=='41'){
										if($('#doc_etc_3').val()=='CTM'){
											aHtml.push("<input type='hidden' name='order_ymd' value='"+getCellValue(gridObj_s_3,i,'order_ymd')+"'  />");
											aHtml.push("<input type='hidden' name='order_id' value='"+getCellValue(gridObj_s_3,i,'order_id')+"'  />");
											aHtml.push("<input type='hidden' name='log_seq' value='"+getCellValue(gridObj_s_3,i,'log_seq')+"'  />");
										}else{
											aHtml.push("<input type='hidden' name='order_ymd' value='"+getCellValue(gridObj_s_3,i,'order_ymd')+"'  />");
											aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
											aHtml.push("<input type='hidden' name='log_seq' value='"+getCellValue(gridObj_s_3,i,'log_seq')+"'  />");
										}
										
									}else if(doc_gb=='31'){
										aHtml.push("<input type='hidden' name='job_work' value='"+getCellValue(gridObj_s_3,i,'job_work')+"'  />");
									}else{
										if($('#doc_etc_3').val()=='CTM'){
											if(doc_gb=='01'||doc_gb=='02'||doc_gb=='03'){
												aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
												aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
											}else{
												aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
												aHtml.push("<input type='hidden' name='description' value='"+getCellValue(gridObj_s_3,i,'description')+"'  />");
												aHtml.push("<input type='hidden' name='sched_table' value='"+getCellValue(gridObj_s_3,i,'sched_table')+"'  />");
											}
											
										}else{
											aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
											aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
										}
										
									}
									
								}
								$('#f_2 #hid_inputs').html(aHtml.join(''));
								
							}
							$('#f_2 #doc_state').val('00');
							goPrc_doc('udt');
						});
						
						$( "#btn_del" ).button().unbind('click').click(function(){
							if(confirm('<%=CommonUtil.getMessage("DEBUG.07") %>')) goPrc_doc('del');
						});
						
						$( "#btn_jobs" ).button().unbind('click').click(function(){
							$(this).hide();
							$('#btn_line').show();
							$('#t_g_tmp2').hide();
							$('#t_g_tmp2_1').show();
							
							$('#g_tmp2').hide().data('hid','Y');
							$('#g_tmp2_1').show().data('hid','N');
							var gridObj_s_2_1 = $('#g_tmp2_1').data('gridObj');
							if(gridObj_s_2_1==null){
								gridObj_s_2_1 = {
										id : "g_tmp2_1"
										,colModel:[
											{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
											,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work':'job_id',id:(doc_gb=='31')?'job_work':'job_id',name:(doc_gb=='31')?'업무코드':'작업ID',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellLeft'}
											,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work_nm':'job_nm',id:(doc_gb=='31')?'job_work_nm':'job_nm',name:(doc_gb=='31')?'업무명':'작업명',width:198,minWidth:198,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									   		
											,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
									   		,{formatter:gridCellNoneFormatter,field:'cmd_owner',id:'cmd_owner',name:'실행계정',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
								   			,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'실행명령어',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
											
									   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
									   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
									   		
									   		,{formatter:gridCellNoneFormatter,field:'job_kind',id:'job_kind',name:'job_kind',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
									   		,{formatter:gridCellNoneFormatter,field:'svr_grp',id:'svr_grp',name:'svr_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
									   		
									   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
									   		,{formatter:gridCellNoneFormatter,field:'log_seq',id:'log_seq',name:'log_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}

									   		,{formatter:gridCellNoneFormatter,field:'order_id',id:'order_id',name:'order_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
									   		,{formatter:gridCellNoneFormatter,field:'discription',id:'discription',name:'discription',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
									   		,{formatter:gridCellNoneFormatter,field:'sched_table',id:'sched_table',name:'sched_table',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
									   	]
										,rows:[]
								};
								
// 								viewGrid_1(gridObj_s_2_1,"ly_g_tmp2");  
								viewGrid_1(gridObj_s_2_1,'ly_g_tmp2',{enableColumnReorder:true},'AUTO');   
								
								
								$('#'+gridObj_s_2_1.id).data('grid').onContextMenu.subscribe(function (e) {
									e.preventDefault();
									
									$('#contextMenu_sJobs_01').removeClass('ui-state-disabled').unbind('click').click(function(){
										setGridSelectedRowsAll(gridObj_s_2_1);
									});
									
									var aSelRow = new Array;
									aSelRow = $('#'+gridObj_s_2_1.id).data('grid').getSelectedRows();
									if(aSelRow.length>0){
										$('#contextMenu_sJobs_02').removeClass('ui-state-disabled').unbind('click').click(function(){
											var obj = $('#g_jobs').data('gridObj');
											var iAddRow = 0;
											for(var i=0;i<aSelRow.length;i++){
												if(doc_gb=='31'){
													var job_work = getCellValue(gridObj_s_2_1,aSelRow[i],'job_work');
													var job_work_nm = getCellValue(gridObj_s_2_1,aSelRow[i],'job_work_nm');
													
													var job_kind = getCellValue(gridObj_s_2_1,aSelRow[i],'job_kind');
													var svr_grp = getCellValue(gridObj_s_2_1,aSelRow[i],'svr_grp');
													
													var key = job_work;
													
													if(!(aKey.indexOf(key)>-1)){
														obj.grid_idx++;
														var row = {
																job_work:job_work
																,job_work_nm:job_work_nm
																
																,job_kind:job_kind
																,svr_grp:svr_grp
																
																,grid_idx:obj.grid_idx
														};
														
														aKey.push(key);
														addGridRow(obj,row);
														
														iAddRow++;
													}
												}else{
													
													var job_id 			= getCellValue(gridObj_s_2_1,aSelRow[i],'job_id');
													var ver_seq 		= getCellValue(gridObj_s_2_1,aSelRow[i],'ver_seq');
													var job_nm 			= getCellValue(gridObj_s_2_1,aSelRow[i],'job_nm');
													var description 	= getCellValue(gridObj_s_2_1,aSelRow[i],'description');
													var sched_table 	= getCellValue(gridObj_s_2_1,aSelRow[i],'sched_table');
													
													var cmd_node 		= getCellValue(gridObj_s_2_1,aSelRow[i],'cmd_node');
													var cmd_owner 		= getCellValue(gridObj_s_2_1,aSelRow[i],'cmd_owner');
													var cmd 			= getCellValue(gridObj_s_2_1,aSelRow[i],'cmd');	
													
													var key 			= job_id;
													
													if(!(aKey.indexOf(key)>-1)){
														obj.grid_idx++;
														var row = {
																job_id:job_id
																,ver_seq:ver_seq
																,job_nm:job_nm																
																,grid_idx:obj.grid_idx																
																,description:description
																,sched_table:sched_table
																
																,cmd_node:cmd_node
																,cmd_owner:cmd_owner
																,cmd:cmd 
														};
														
														aKey.push(key);
														addGridRow(obj,row);
														
														iAddRow++;
													}
												}
												
											}
											if( (doc_gb=='03'||doc_gb=='13') && iAddRow>0){
												$('#btn_job_view').hide();
												$('#btn_report').hide();
												$('#ly_doc03_text').show();
											}
											$('#ly_ContextMenu_sJobs').hide();
										});
									}else{
										$('#contextMenu_sJobs_02').addClass('ui-state-disabled').unbind('click');
									}
										
									$( "#ly_ContextMenu_sJobs" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
								});
								
								if(doc_gb=='41'){
									if($('#doc_etc_3').val()=='CTM') getAutoJobErrList_ctm($('#doc_etc_1').val());
									else getAutoJobErrList($('#doc_etc_1').val());
								}else if(doc_gb=='31'){
									getAutoWorkList($('#s_job_kind').val());
								}else{
									if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
// 									else getAutoDefJobList(doc_gb);
									else getAutoDefJobList(doc_gb, $('#s_job_kind').val(), $('#s_svr_grp').val());
								} 
							}
							
						});
						
						$( "#btn_line" ).button().unbind('click').click(function(){
							$(this).hide();
							$('#btn_jobs').show();
							$('#t_g_tmp2').show();
							$('#t_g_tmp2_1').hide();
							
							$('#g_tmp2').show().data('hid','N');
							$('#g_tmp2_1').hide().data('hid','Y');
						});
						
						$( "#btn_report" ).button().unbind('click').click(function(){
							//환경설정 > 기본설정의 최소 결재자 수 비교
							var approval_count = $('#'+gridObj_s_2.id).data('dataView').getLength();

							if(parseInt(approval_count) < <%=user_approval_count%>){
								alert("최소 결재 수보다 적습니다. 최소 결재 수 : "+<%=user_approval_count%>+"명");
								return false;
							}
							
							if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
							if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
							if( isNullInput($('#f_2 #approval_line_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[결재선]","") %>') ) return false;
							
							$('#f_2 #hid_inputs').empty();
							var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
							if(len>0){
								
								var aHtml = [];
								for(var i=0;i<len;i++){
									if(doc_gb=='41'){
										if($('#doc_etc_3').val()=='CTM'){
											aHtml.push("<input type='hidden' name='order_ymd' value='"+getCellValue(gridObj_s_3,i,'order_ymd')+"'  />");
											aHtml.push("<input type='hidden' name='order_id' value='"+getCellValue(gridObj_s_3,i,'order_id')+"'  />");
											aHtml.push("<input type='hidden' name='log_seq' value='"+getCellValue(gridObj_s_3,i,'log_seq')+"'  />");
										}else{
											aHtml.push("<input type='hidden' name='order_ymd' value='"+getCellValue(gridObj_s_3,i,'order_ymd')+"'  />");
											aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
											aHtml.push("<input type='hidden' name='log_seq' value='"+getCellValue(gridObj_s_3,i,'log_seq')+"'  />");
										}
										
									}else if(doc_gb=='31'){
										aHtml.push("<input type='hidden' name='job_work' value='"+getCellValue(gridObj_s_3,i,'job_work')+"'  />");
									}else{
										if($('#doc_etc_3').val()=='CTM'){
											if(doc_gb=='01'||doc_gb=='02'||doc_gb=='03'){
												aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
												aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
											}else{
												aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
												aHtml.push("<input type='hidden' name='description' value='"+getCellValue(gridObj_s_3,i,'description')+"'  />");
												aHtml.push("<input type='hidden' name='sched_table' value='"+getCellValue(gridObj_s_3,i,'sched_table')+"'  />");
											}
											
										}else{
											aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
											aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
										}
										
									}
								}
								$('#f_2 #hid_inputs').html(aHtml.join(''));
								
							}else{
								if(doc_gb=='31') alert('[업무] <%=CommonUtil.getMessage("ERROR.16") %>');
								else alert('[작업] <%=CommonUtil.getMessage("ERROR.16") %>');
								return false;
							}
							
							if($('#'+gridObj_s_2.id).data('dataView').getLength()==0){
								alert('<%=CommonUtil.getMessage("ERROR.30") %>');
								return false;
							}
							
							$('#f_2 #doc_state').val('01');
							goPrc_doc('udt');
						});
						
						if(doc_gb=='02'||doc_gb=='12') doc_gb_nm = "<span style='color:red;'>"+doc_gb_nm+"</span>";
						else if(doc_gb=='03'||doc_gb=='13') doc_gb_nm = "<span style='color:blue;'>"+doc_gb_nm+"</span>";
						
						if(pop_yn!=null && pop_yn=='Y'){
							
						}else{
							dlPop02('dl_tmp',doc_gb_nm,1300,600,false,function(){getMyList();});
						}
						
						$("#doc_etc_1").val(doc_etc_1).unbind('click').click(function() {
							if(doc_gb=='31') dpCalMin(this.id,'yymmdd','<%=curOrderYmd %>');
							else dpCal(this.id,'yymmdd');
						});
						
						initIme();
						
						if (doc_gb=='31') {
							getDocWorkListMy(doc_cd);
						} else {
							if($('#doc_etc_3').val()=='CTM') {
								getDocJobListMy_ctm(doc_cd,doc_gb,$('#doc_etc_4').val());
							} else {
								if (doc_gb == '51') {
									getDocJobListMy_file(doc_cd, doc_gb);
								} else {
									getDocJobListMy(doc_cd,doc_gb);
								}
							}
						}
						
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDocWorkListMy(doc_cd){
		try{viewProgBar(true);}catch(e){}
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=docWorkList&doc_cd='+doc_cd;
		
		var xhr = new XHRHandler( url, frm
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
					
					var obj = $('#g_jobs').data('gridObj');
					obj.rows = rowsObj;
					setGridRows(obj);
					//컬럼 자동 조정 기능
					$('body').resizeAllColumns();
					
					$.each(rowsObj,function(idx,data){
						var job_work = rowsObj[idx].job_work;
						
						aKey.push(job_work);
						obj.grid_idx++;
					});
				});
				
				try{viewProgBar(false);}catch(e){}
			}
		, null );
		
		xhr.sendRequest();
	}
</script>

