<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	
	String aGb[] = null;
	
	String auto_reload = CommonUtil.isNull(paramMap.get("auto_reload"));
	
	String s_svr_cg = CommonUtil.isNull(paramMap.get("s_svr_cg"));
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String s_svr_grp_s = CommonUtil.isNull(paramMap.get("s_svr_grp_s"));
	
	String s_c_cd = CommonUtil.isNull(paramMap.get("s_c_cd"));
	String sl_c_cd = CommonUtil.isNull(paramMap.get("sl_c_cd"));
	
	String AG_VER = CommonUtil.getCurAgProp("AG.VER");
	String AG_PL_VER = CommonUtil.getCurAgProp("AG.PL.VER");
	
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_svr_cg' name='s_svr_cg' value='<%=s_svr_cg %>' />
					<input type='hidden' id='s_svr_grp' name='s_svr_grp' value='<%=s_svr_grp %>' />
					
					<input type='hidden' id='s_order_ymd' name='s_order_ymd' value='<%=curOrderYmd %>' />
					
					<input type='hidden' id='s_c_gb' name='s_c_gb' value='CMD_NODE' />
					<input type='hidden' id='s_use_yn' name='s_use_yn' value='Y' />
					
					<ul id='ly_searchMenu_r' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_r' style='width:230px;text-align:center;' >
							<div style='padding-bottom:2px;'>Auto Reload (Sec,<span id='ly_reload_time'></span>)</div>
							<div class='cl_radio' >
								<input type='radio' name='auto_reload' id='auto_reload_a' value='' checked /><label for='auto_reload_a'>Stop</label>
								<%
									aGb = "20,30,60,90".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='auto_reload' id='auto_reload_"+i+"' value='"+aGb[i]+"' "+( (auto_reload.equals(aGb[i]))?" checked ":"" )+" /><label for='auto_reload_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
							</div>
						</li>
					</ul>
					
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("CATEGORY.GB.18.GB.1801") %> - <%=CommonUtil.getMessage("SVR.SYS.GB."+s_svr_grp+"") %></span>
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
					
					<div style='padding-top:5px;float:left;'>
						[ Agent Status : <span id='ly_ag_cnt_on' >0</span>, <span id='ly_ag_cnt_off' style='color:red'>0</span> ]
					</div>
					
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>수정</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">Agent Reload</a></li>
	<li id='contextMenu_01_02' ><a href="#">Agent Update</a></li>
	<li id='contextMenu_01_03' ><a href="#">Agent[Plugin] Update</a></li>
	
	<li id='contextMenu_01_91' ><a href="#">Agent Ver Init</a></li>
	<li id='contextMenu_01_92' ><a href="#">Agent Ver Init[Cur]</a></li>
	<li id='contextMenu_01_93' ><a href="#">Agent[Plugin]Ver Init</a></li>
	<li id='contextMenu_01_94' ><a href="#">Agent[Plugin]Ver Init[Cur]</a></li>
	
</ul>

<script>

	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = value;
		
		<%if("99".equals(SS_USER_GB)){%>
		var color = 'black';
		if(columnDef.id=='AG.VER'){
			if(getCellValue(gridObj,row,'AG_SIZE')!=getCellValue(gridObj,row,'AG.SIZE')) color = 'red';
			ret = "<div style='color:"+color+"' title='"+getCellValue(gridObj,row,'AG.SIZE')+"/"+getCellValue(gridObj,row,'AG_SIZE')+"' >"+value+"</div>";
		}else if(columnDef.id=='AG.PL.VER'){
			if(getCellValue(gridObj,row,'AG_PL_SIZE')!=getCellValue(gridObj,row,'AG.PL.SIZE')) color = 'red';
			ret = "<div style='color:"+color+"' title='"+getCellValue(gridObj,row,'AG.PL.SIZE')+"/"+getCellValue(gridObj,row,'AG_PL_SIZE')+"'>"+value+"</div>";
		}
		<%}%>
		
		if(value==null) ret = '';
		return ret;
	}
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'udt_date',id:'udt_date',name:'갱신일자',width:110,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_cd',id:'c_cd',name:'서버',width:80,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_1',id:'c_etc_1',name:'IP',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_2',id:'c_etc_2',name:'PORT',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4_os',id:'c_etc_4_os',name:'OS',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg',id:'c_etc_5_sg',name:'시스템구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_6',id:'c_etc_6',name:'서버그룹',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'conn_status',id:'conn_status',name:'Agent Status',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellCustomFormatter,field:'AG.VER',id:'AG.VER',name:'Agent Ver(<%=AG_VER %>)',width:110,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellCustomFormatter,field:'AG.PL.VER',id:'AG.PL.VER',name:'Agent[Plugin]Ver(<%=AG_PL_VER %>)',width:140,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'SERVER.HOST',id:'SERVER.HOST',name:'Server Hosts',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'SERVER.PORT',id:'SERVER.PORT',name:'Server Port',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'SERVER.AG.PORT',id:'SERVER.AG.PORT',name:'Server AG Port',width:110,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'AG.CUR_THREAD',id:'AG.CUR_THREAD',name:'Thread Cur Cnt',width:110,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'AG.MAX_THREAD',id:'AG.MAX_THREAD',name:'Thread Max Cnt',width:110,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'AG.FOR_THREAD',id:'AG.FOR_THREAD',name:'Thread For Cnt',width:110,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'SYSOUT.MAXDAY',id:'SYSOUT.MAXDAY',name:'Sysout Max Day',width:110,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'LOG.MAXDAY',id:'LOG.MAXDAY',name:'Log Max Day',width:110,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'FT.SIZE',id:'FT.SIZE',name:'File Trans(mb)',width:110,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'SYSOUT.ERR_ALL',id:'SYSOUT.ERR_ALL',name:'Sysout ErrA',width:110,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'conn_yn',id:'conn_yn',name:'conn_yn',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'AG.SIZE',id:'AG.SIZE',name:'AG.SIZE',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'AG.PL.SIZE',id:'AG.PL.SIZE',name:'AG.PL.SIZE',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'AG_SIZE',id:'AG_SIZE',name:'AG_SIZE',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'AG_PL_SIZE',id:'AG_PL_SIZE',name:'AG_PL_SIZE',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   		
	   	]
		,rows:[]
		,udt_row_org:{}
		,udtIdx:-1
		
	};
	
	var v_auto_reload = null;
	function autoReload(){
		stopReload();
		var sec = $("[name='auto_reload']:checked").val();
		if(sec!=null && sec!=''){
			v_auto_reload = setTimeout(function(){
				$('#ly_reload_time').html((new Date()).format('yyyy/MM/dd HH:mm:ss'));
				getCustomCodeList();
			},parseInt(sec,10)*1000);
			
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-pause'} ).button('refresh');
		}else{
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-play'} ).button('refresh');
			
		}
	}
	function stopReload(){
		if(v_auto_reload!=null){
			clearTimeout(v_auto_reload);
			v_auto_reload = null;
		}
	}
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		
		viewGrid_1(gridObj,'ly_'+gridObj.id);
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_r' title='Auto Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_svr_grp_s' name='s_svr_grp_s' >";
// 		icons += "<option value='NONE' >:: 서버그룹 선택후 조회 ::</option>";	
		icons += "<option value='' >전체</option>";	
		<%
		String aGrp[] = CommonUtil.getMessage("SVR."+s_svr_cg+".GB").split(",");
		for(int i=0;i<aGrp.length;i++){
		%>
		icons += "<option value='<%=aGrp[i] %>' ><%=aGrp[i] %></option>";
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		setSelectedValue(document.getElementById('s_svr_grp_s'),'<%=s_svr_grp_s %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		//icons += "서버 : <input type='text' id='s_c_cd' name='s_c_cd' style='width:150px;' value='<%=s_c_cd %>' class='ime_disabled' />"
		icons += "서버(%) : <input type='text' id='sl_c_cd' name='sl_c_cd' style='width:150px;' value='<%=sl_c_cd %>' class='ime_disabled' />"
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='agent_status' name='agent_status' >";
		icons += "<option value='' >전체</option>";
		icons += "<option value='Y' >Online</option>";
		icons += "<option value='N' >Not Responding</option>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		
		icons = "<div class='live_time' style='float:right;padding-right:3px;'>";
		icons += "실시간";
		icons += "<input type='checkbox' id='live' name='live' value='Y' >";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		
		icons = "<div class='agent_update' style='float:right;padding-right:3px;'>";
		icons += "<a href='#' id='btn_agent_sync' style='height:15px;padding-top:0px;' >에이전트 수동 업데이트</a>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			if($('input[id=live]:checked').val() == 'Y' ) {
				getCustomCodeList();
			} else {
				getAgentList();
			}
		});
		
		$('#btn_agent_sync').button().click(function(e){
			AgentSync();
		});
		
		$('#btn_agent_sync').children('span').css('padding-top','0px');
	    

		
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
		
		
		$('#'+gridObj.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			<%
				if(!"99".equals(SS_USER_GB)) out.println("return false;");
			%>
			
			if(gridObj.udtIdx>0) return false;
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length==1){
				var c_cd = getCellValue(gridObj,aSelRow[0],'c_cd');
				var ver = getCellValue(gridObj,aSelRow[0],'AG.VER');
				var pl_ver = getCellValue(gridObj,aSelRow[0],'AG.PL.VER');
				var grid_idx = getCellValue(gridObj,aSelRow[0],'grid_idx');
				var conn_yn = getCellValue(gridObj,aSelRow[0],'conn_yn');
				
				$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
					reloadConn(grid_idx);
				});
				
				$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					if(!confirm('['+c_cd+'] 에이전트를 업데이트합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
					
					setCellValue(gridObj,aSelRow[0],'conn_status',"<div style='color:blue;'>Update..</div>");
					setCellValueRowEnd(gridObj,aSelRow[0]);
					goPrc('udt_ag',grid_idx);
				});
				
				$('#contextMenu_01_03').removeClass('ui-state-disabled').unbind('click').click(function(){
					if(!confirm('['+c_cd+'] 에이전트 플러그인을 업데이트합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
					
					setCellValue(gridObj,aSelRow[0],'conn_status',"<div style='color:blue;'>Update..</div>");
					setCellValueRowEnd(gridObj,aSelRow[0]);
					goPrc('udt_ag_pl',grid_idx);
				});
				
				$('#contextMenu_01_91').removeClass('ui-state-disabled').unbind('click').click(function(){
					if(!confirm('['+c_cd+'] 에이전트 버전정보를 초기화합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
					
					setCellValue(gridObj,aSelRow[0],'conn_status',"<div style='color:blue;'>Update..</div>");
					setCellValueRowEnd(gridObj,aSelRow[0]);
					goPrc('init_ag_ver',grid_idx);
				});
				$('#contextMenu_01_92').removeClass('ui-state-disabled').unbind('click').click(function(){
					if(!confirm('['+c_cd+'] 에이전트 버전정보[현재버전]를 초기화합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
					
					setCellValue(gridObj,aSelRow[0],'conn_status',"<div style='color:blue;'>Update..</div>");
					setCellValueRowEnd(gridObj,aSelRow[0]);
					goPrc('init_ag_ver_cur',grid_idx);
				});
				$('#contextMenu_01_93').removeClass('ui-state-disabled').unbind('click').click(function(){
					if(!confirm('['+c_cd+'] 에이전트 플러그인 버전정보를 초기화합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
					
					setCellValue(gridObj,aSelRow[0],'conn_status',"<div style='color:blue;'>Update..</div>");
					setCellValueRowEnd(gridObj,aSelRow[0]);
					goPrc('init_ag_pl_ver',grid_idx);
				});
				$('#contextMenu_01_94').removeClass('ui-state-disabled').unbind('click').click(function(){
					if(!confirm('['+c_cd+'] 에이전트 플러그인 버전정보[현재버전]를 초기화합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
					
					setCellValue(gridObj,aSelRow[0],'conn_status',"<div style='color:blue;'>Update..</div>");
					setCellValueRowEnd(gridObj,aSelRow[0]);
					goPrc('init_ag_pl_ver_cur',grid_idx);
				});
				
				if(conn_yn!='Y'){
					$('#contextMenu_01_02,#contextMenu_01_03,#contextMenu_01_91,#contextMenu_01_92,#contextMenu_01_93,#contextMenu_01_94').addClass('ui-state-disabled').unbind('click');
				}else{
					if('<%=AG_VER %>'==ver){
						$('#contextMenu_01_02,#contextMenu_01_92').addClass('ui-state-disabled').unbind('click');
					}
					if('<%=AG_PL_VER %>'==pl_ver){
						$('#contextMenu_01_03,#contextMenu_01_94').addClass('ui-state-disabled').unbind('click');
					}
				}
				
				$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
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
		$('#'+gridObj.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			<%
				if(!"99".equals(SS_USER_GB)) out.println("return false;");
			%>
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var conn_yn = getCellValue(gridObj,cell.row,'conn_yn');
			
			if(conn_yn!='Y') return false;
			if(gridObj.udtIdx==cell.row) return false;
			
			clearGridSelected(gridObj);
			setGridSelectedRow(gridObj,cell.row);
			
			gridObj.udtIdx = cell.row;
			gridObj.udt_row_org = $.extend(true,{},gridObj.rows[gridObj.udtIdx]);
			
			var grid_idx = getCellValue(gridObj,gridObj.udtIdx,'grid_idx');
			
			var c_cd = getCellValue(gridObj,gridObj.udtIdx,'c_cd');
			var server_host = getCellValue(gridObj,gridObj.udtIdx,'SERVER.HOST');
			var server_port = getCellValue(gridObj,gridObj.udtIdx,'SERVER.PORT');
			var server_ag_port = getCellValue(gridObj,gridObj.udtIdx,'SERVER.AG.PORT');
			var max_thread = getCellValue(gridObj,gridObj.udtIdx,'AG.MAX_THREAD');
			var for_thread = getCellValue(gridObj,gridObj.udtIdx,'AG.FOR_THREAD');
			var max_sysout = getCellValue(gridObj,gridObj.udtIdx,'SYSOUT.MAXDAY');
			var max_log = getCellValue(gridObj,gridObj.udtIdx,'LOG.MAXDAY');
			var ft_size = getCellValue(gridObj,gridObj.udtIdx,'FT.SIZE');
			var sysout_err_all = getCellValue(gridObj,gridObj.udtIdx,'SYSOUT.ERR_ALL');
			
			setCellValue(gridObj,gridObj.udtIdx,'SERVER.HOST',"<div class='gridInput_area' ><input type='hidden' id='c_cd"+grid_idx+"' name='c_cd' /><input type='text' id='server_host"+grid_idx+"' name='server_host' class='ime_disabled' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'SERVER.PORT',"<div class='gridInput_area' ><input type='text' id='server_port"+grid_idx+"' name='server_port' class='ime_disabled_num' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'SERVER.AG.PORT',"<div class='gridInput_area' ><input type='text' id='server_ag_port"+grid_idx+"' name='server_ag_port' class='ime_disabled_num' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'AG.MAX_THREAD',"<div class='gridInput_area' ><input type='text' id='ag_max_thread"+grid_idx+"' name='ag_max_thread' class='ime_disabled_num' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'AG.FOR_THREAD',"<div class='gridInput_area' ><input type='text' id='ag_for_thread"+grid_idx+"' name='ag_for_thread' class='ime_disabled_num' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'SYSOUT.MAXDAY',"<div class='gridInput_area' ><input type='text' id='sysout_maxday"+grid_idx+"' name='sysout_maxday' class='ime_disabled_num' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'LOG.MAXDAY',"<div class='gridInput_area' ><input type='text' id='log_maxday"+grid_idx+"' name='log_maxday' class='ime_disabled_num' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'FT.SIZE',"<div class='gridInput_area' ><input type='text' id='ft_size"+grid_idx+"' name='ft_size' class='ime_disabled_num' style='width:100%;' /></div>");
			setCellValue(gridObj,gridObj.udtIdx,'SYSOUT.ERR_ALL',"<div class='gridInput_area' ><input type='text' id='sysout_err_all"+grid_idx+"' name='sysout_err_all' class='ime_disabled' style='width:100%;' /></div>");
			
			setCellValue(gridObj,gridObj.udtIdx,'conn_status',"<div ><img src='<%=sContextPath %>/imgs/loading.gif' /></div>");
			setCellValueRowEnd(gridObj,gridObj.udtIdx);
			
			initIme();
			
			$('#c_cd'+grid_idx).val(c_cd);
			$('#server_host'+grid_idx).val(server_host);
			$('#server_port'+grid_idx).val(server_port);
			$('#server_ag_port'+grid_idx).val(server_ag_port);
			$('#ag_max_thread'+grid_idx).val(max_thread);
			$('#ag_for_thread'+grid_idx).val(for_thread);
			$('#sysout_maxday'+grid_idx).val(max_sysout);
			$('#log_maxday'+grid_idx).val(max_log);
			$('#ft_size'+grid_idx).val(ft_size);
			$('#sysout_err_all'+grid_idx).val(sysout_err_all);
			
			$( "#btn_cancel" ).show();
			$( "#btn_udt" ).show();
			stopReload();
			gridObj.sortOff='Y';
		});
		
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			clearModify();
		});
		
		$( "#btn_udt" ).button().unbind('click').click(function(){
			$('#hid_inputs').empty();
			
			if( isNullInput($("#f_1 [name='server_host']"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Server Hosts]","") %>') ) return false;
			if( isNullInput($("#f_1 [name='server_port']"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Server Port]","") %>') ) return false;
			if( isNullInput($("#f_1 [name='server_ag_port']"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Server AG Port]","") %>') ) return false;
			if( isNullInput($("#f_1 [name='ag_max_thread']"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Thread Max Cnt]","") %>') ) return false;
			if( isNullInput($("#f_1 [name='ag_for_thread']"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Thread FOR Cnt]","") %>') ) return false;
			if( isNullInput($("#f_1 [name='sysout_maxday']"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Sysout Max Day]","") %>') ) return false;
			if( isNullInput($("#f_1 [name='log_maxday']"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Log Max Day]","") %>') ) return false;
			if( isNullInput($("#f_1 [name='ft_size']"),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[File Trans(mb)]","") %>') ) return false;
			
			goPrc('udt_conf');
			
		});
		if($('input[id=live]:checked').val() == 'Y' ) {
			getCustomCodeList();
		} else {
			getAgentList();
		}
	});
	
	function goPrc(flag,grid_idx){
		
		var url = "<%=sContextPath %>/works.do?c=c1801_p&flag="+flag; 
		if(grid_idx!=null){
			var rowIdx = getGridRowIdx(gridObj,grid_idx);
			
			var c_cd = getCellValue(gridObj,rowIdx,'c_cd');
			
			url+=('&c_cd='+c_cd+'&grid_idx='+grid_idx);
		}
			
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = url; 
		f.submit();
	}
	
	function clearModify(){
		var idx = gridObj.udtIdx;
		if(idx>-1){
			gridObj.rows[idx] = $.extend(true,{},gridObj.udt_row_org);
			setGridRow(gridObj,idx,gridObj.rows[idx]);
			
			gridObj.udtIdx = -1;
			gridObj.udt_row_org = {};
			
		}
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		
		autoReload();
		gridObj.sortOff='N';
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function reloadConn(grid_idx){
		var rowIdx = getGridRowIdx(gridObj,grid_idx);
		
		var c_cd = getCellValue(gridObj,rowIdx,'c_cd');
		var conn_yn = getCellValue(gridObj,rowIdx,'conn_yn');
		
		setCellValue(gridObj,rowIdx,'conn_status',"<div ><img src='<%=sContextPath %>/imgs/loading.gif' /></div>");
		setCellValueRowEnd(gridObj,rowIdx);
		
		if(conn_yn=='Y') $('#ly_ag_cnt_on').html((parseInt($('#ly_ag_cnt_on').html(),10)-1)+'');
		else $('#ly_ag_cnt_off').html((parseInt($('#ly_ag_cnt_off').html(),10)-1)+'');
		
		getAgentConnTest(c_cd,grid_idx);
	}
	
	function reloadUdt(){
		var grid_idx = getCellValue(gridObj,gridObj.udtIdx,'grid_idx');
		var c_cd = getCellValue(gridObj,gridObj.udtIdx,'c_cd');
		var conn_yn = getCellValue(gridObj,gridObj.udtIdx,'conn_yn');
		
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		gridObj.udtIdx = -1;
		gridObj.udt_row_org = {};
		
		if(conn_yn=='Y') $('#ly_ag_cnt_on').html((parseInt($('#ly_ag_cnt_on').html(),10)-1)+'');
		else $('#ly_ag_cnt_off').html((parseInt($('#ly_ag_cnt_off').html(),10)-1)+'');
		
		getAgentConnTest(c_cd,grid_idx);
		autoReload();
		gridObj.sortOff='N';
	}
	//db 수동 업데이트
	function AgentSync(){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=agSync';
		try{viewProgBar(true);}catch(e){}
		var xhr = new XHRHandler( url, f_s
				,function(){
					try{viewProgBar(false);}catch(e){}
				}, null );
		xhr.sendRequest();
	}
	
	//db 에이전트
	function getAgentList(){
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		gridObj.udtIdx = -1;
		gridObj.udt_row_org = {};
		
		$('#ly_total_cnt').html('');
		$('#ly_ag_cnt_on').html(0);
		$('#ly_ag_cnt_off').html(0);
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=agentList&use_yn=Y';
		
		try{viewProgBar(true);}catch(e){}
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
						$('#ly_ag_cnt_on').html($(this).find('cnt').attr('ly_ag_cnt_on'));
						$('#ly_ag_cnt_off').html($(this).find('cnt').attr('ly_ag_cnt_off'));
						try{viewProgBar(false);}catch(e){}
						autoReload();
					});
				}, null );
		xhr.sendRequest();
	}
	
	//실시간 에이전트
	var tmpRows = [];
	var tmpRows_s = [];
	function getCustomCodeList(){
		tmpRows.length = 0;
		tmpRows_s.length = 0;
		
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		gridObj.udtIdx = -1;
		gridObj.udt_row_org = {};
		
		$('#ly_total_cnt').html('');
		$('#ly_ag_cnt_on').html(0);
		$('#ly_ag_cnt_off').html(0);
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=customCodeList';
		
		try{viewProgBar(true);}catch(e){}
		var rowsObjTmp = new Array();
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
						
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(items.attr('cnt'))+' ]');
						$('#g_c1801').children("div.slick-viewport").hide();
						rowsObjTmp = rowsObj;
						gridObj.rows = rowsObj;
						for(var i=0;i<gridObj.rows.length;i++){
							var jObj = gridObj.rows[i];
							
							jObj.conn_status = "<div ><img src='<%=sContextPath %>/imgs/loading.gif' /></div>";
							
						}
						setGridRows(gridObj);
						
					});
					copyArrObjs(rowsObjTmp,tmpRows);
					if(tmpRows.length>0){
						var iTmp = 0;
						for(var i=0;i<tmpRows.length&&i<5;i++){
							tmpRows_s.push(tmpRows[i]);
							iTmp++;
						}
						for(var i=0;i<iTmp;i++){
							tmpRows.shift();
						}
						for(var i=0;i<tmpRows_s.length;i++){
							getAgentConnTest(tmpRows_s[i].c_cd,tmpRows_s[i].grid_idx);
						}
					}else{
						try{viewProgBar(false);}catch(e){}
						autoReload();
					}
					
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getAgentConnTest(c_cd,grid_idx){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=agentMsg&req_gb=GETCONFS&c_cd='+c_cd;
		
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
						
						items.find('item').each(function(i){
							var conn_yn = $(this).find('conn_yn').text();
							var r_out = $(this).find('r_out').text();
							var rowIdx = getGridRowIdx(gridObj,grid_idx);
							
							setCellValue(gridObj,rowIdx,'conn_yn',conn_yn);
							if(conn_yn=='Y'){
								setCellValue(gridObj,rowIdx,'conn_status',"Online");
								
								$('#ly_ag_cnt_on').html((parseInt($('#ly_ag_cnt_on').html(),10)+1)+'');
								
								var jObj = $.parseJSON(r_out);
								setCellValue(gridObj,rowIdx,'AG.VER',jObj['AG.VER']);
								setCellValue(gridObj,rowIdx,'AG.PL.VER',jObj['AG.PL.VER']);
								setCellValue(gridObj,rowIdx,'SERVER.HOST',jObj['SERVER.HOST']);
								setCellValue(gridObj,rowIdx,'SERVER.PORT',jObj['SERVER.PORT']);
								setCellValue(gridObj,rowIdx,'SERVER.AG.PORT',jObj['SERVER.AG.PORT']);
								setCellValue(gridObj,rowIdx,'AG.MAX_THREAD',jObj['AG.MAX_THREAD']);
								setCellValue(gridObj,rowIdx,'AG.FOR_THREAD',jObj['AG.FOR_THREAD']);
								setCellValue(gridObj,rowIdx,'SYSOUT.MAXDAY',jObj['SYSOUT.MAXDAY']);
								setCellValue(gridObj,rowIdx,'LOG.MAXDAY',jObj['LOG.MAXDAY']);
								setCellValue(gridObj,rowIdx,'FT.SIZE',jObj['FT.SIZE']);
								setCellValue(gridObj,rowIdx,'SYSOUT.ERR_ALL',jObj['SYSOUT.ERR_ALL']);
								
								setCellValue(gridObj,rowIdx,'AG.SIZE',jObj['AG.SIZE']);
								setCellValue(gridObj,rowIdx,'AG.PL.SIZE',jObj['AG.PL.SIZE']);
								
								setCellValue(gridObj,rowIdx,'AG_SIZE',jObj['AG_SIZE']);
								setCellValue(gridObj,rowIdx,'AG_PL_SIZE',jObj['AG_PL_SIZE']);
								
								setCellValue(gridObj,rowIdx,'AG.CUR_THREAD',"<span style='color:#368AFF;'>"+jObj['AG.CUR_THREAD']+"</span> ("+jObj['AG.CUR_SB']+")");
								
								
							}else{
								setCellValue(gridObj,rowIdx,'conn_status',"<span style='color:red'>Not Responding</span>");
								
								$('#ly_ag_cnt_off').html((parseInt($('#ly_ag_cnt_off').html(),10)+1)+'');
							}
							
							setCellValueRowEnd(gridObj,rowIdx);
							
						});
						
					});
					
					if(tmpRows_s.length>0) tmpRows_s.shift();
					if(tmpRows_s.length<1){
						if(tmpRows.length<1){
							$('#g_c1801').children("div.slick-viewport").show();
							try{viewProgBar(false);}catch(e){}
							autoReload();
						}else{
// 							var iTmp = 0;
// 							for(var i=0;i<tmpRows.length&&i<5;i++){
// 								tmpRows_s.push(tmpRows[i]);
// 								iTmp++;
// 							}
// 							for(var i=0;i<iTmp;i++){
// 								tmpRows.shift();
// 							}
// 							for(var i=0;i<tmpRows_s.length;i++){
// 								getAgentConnTest(tmpRows_s[i].c_cd,tmpRows_s[i].grid_idx);
// 							}
						}
					}
				}
		, null );
		
		xhr.sendRequest();
	}
	//실시간 에이전트
	
	$("#btn_help").poshytip({
		className: 'tip-yellowsimple'
		,bgImageFrameSize:12
		,showTimeout: 50
		,hideTimeout:100
		,liveEvents:true
		,allowTipHover: true
		,followCursor:false
		,showOn:'hover' // 'hover', 'focus', 'none'
		,alignTo: 'target' // 'cursor', 'target'
		,alignX: 'left' // 'right', 'center', 'left', 'inner-left', 'inner-right'
		,alignY:'center' //'bottom', 'center', 'top', 'inner-bottom', 'inner-top'
		,offsetX:5
	});
	
</script>

