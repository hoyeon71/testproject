<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	
	String aGb[] = null;
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"),"NORMAL");
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"),curOrderYmd);
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
	String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
	String s_plan = CommonUtil.isNull(paramMap.get("s_plan"));
	
	String s_log_from_ymd = CommonUtil.isNull(paramMap.get("s_log_from_ymd"));
	String s_log_to_ymd = CommonUtil.isNull(paramMap.get("s_log_to_ymd"));
	
	String s_log_from_h = CommonUtil.isNull(paramMap.get("s_log_from_h"),"00");
	String s_log_from_m = CommonUtil.isNull(paramMap.get("s_log_from_m"),"00");
	String s_log_to_h = CommonUtil.isNull(paramMap.get("s_log_to_h"),"00");
	String s_log_to_m = CommonUtil.isNull(paramMap.get("s_log_to_m"),"00");
	
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:240px;'>
							<div style='float:left;padding-top:3px;width:70px;'>Log From</div>
								<input type='text' id='s_log_from_ymd' name='s_log_from_ymd' value='<%=s_log_from_ymd %>' style='width:70px;' />
								<select id='s_log_from_h' name='s_log_from_h' >
									<%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%>
								</select>:<select id='s_log_from_m' name='s_log_from_m' >
									<%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%>
								</select>
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>Log To</div>
								<input type='text' id='s_log_to_ymd' name='s_log_to_ymd' value='<%=s_log_to_ymd %>' style='width:70px;' />
								<select id='s_log_to_h' name='s_log_to_h' >
									<%aGb = CommonUtil.getMessage("TIME.H").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%>
								</select>:<select id='s_log_to_m' name='s_log_to_m' >
									<%aGb = CommonUtil.getMessage("TIME.M").split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >"+aGb[i]+"</option>");}%>
								</select>
							<div style='clear:both;' />
							
							<!-- div style='float:left;padding-top:3px;width:70px;'>작업서버</div>
								<input type='text' id='s_cmd_node' name='s_cmd_node' value='<%=s_cmd_node %>' style='width:154px;' />
							<div style='clear:both;' /-->
							<div style='float:left;padding-top:3px;width:70px;'>작업서버(%)</div>
								<input type='text' id='sl_cmd_node' name='sl_cmd_node' value='<%=sl_cmd_node %>' style='width:154px;' />
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>작업그룹</div>
								<input type='text' id='s_job_grp' name='s_job_grp' value='<%=s_job_grp %>' class='ime_disabled_u' style='width:154px;' />
							<div style='clear:both;' />
							
							<%if("Y".equals(ipl_yn)){ %>
							<div style='float:left;padding-top:3px;width:70px;'>프로젝트</div>
								<input type='text' id='s_plan' name='s_plan' value='<%=s_plan %>' style='width:154px;' />
							<div style='clear:both;' />
							<%} %>
							
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
						</li>
					</ul>
					
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("CATEGORY.GB.15.GB.1508") %></span>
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
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'job_grp',id:'job_grp',name:'작업그룹',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:140,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'job_nm',id:'job_nm',name:'작업명',width:180,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'cyclic_info',id:'cyclic_info',name:'Cyclic',width:90,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'run_cnt',id:'run_cnt',name:'RunCnt',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'ins_date',id:'ins_date',name:'Log Date',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'log_gb_nm',id:'log_gb_nm',name:'Log',width:400,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'start_date',id:'start_date',name:'시작일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'end_date',id:'end_date',name:'종료일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'elapsed_time',id:'elapsed_time',name:'경과시간',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'User',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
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
		icons += "기준일 : <input type='text' id='s_order_ymd' name='s_order_ymd' style='width:70px;' value='<%=s_order_ymd %>'  />"
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);

		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_svr_grp' name='s_svr_grp' >";
		<%
		String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
		for(int i=0;i<aGrp.length;i++){
		%>
		icons += "<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("SVR.SYS.GB."+aGrp[i]+"") %></option>";	
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_svr_grp'),'<%=s_svr_grp %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_kind' name='s_job_kind' >";
<%
		String aKind[] = CommonUtil.getMessage("JOB.KIND").split(",");
		for(int i=0;i<aKind.length;i++){
			if( "CTM".equals(aKind[i]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
			
			if( !("NORMAL".equals(aKind[i]) || aKind[i].startsWith("IPL") || "DR".equals(aKind[i]) || "CHK_N".equals(aKind[i]) || "CHK_L".equals(aKind[i]) ) ) continue;
%>
		icons += "<option value='<%=aKind[i] %>' ><%=CommonUtil.getMessage("JOB.KIND."+aKind[i]) %></option>";	
<%
		}	
%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_job_kind'),'<%=s_job_kind %>');
		
		$("#s_job_kind").unbind('change').change(function() {
			if($(this).val()=='DR'){
				$('#s_svr_grp option').prop('disabled',true);
				$('#s_svr_grp option[value=""]').prop('disabled',false);
				$('#s_svr_grp option[value*=DR]').prop('disabled',false);
				$('#s_svr_grp option:enabled:first').prop('selected',true);
			}else{
				$('#s_svr_grp option').prop('disabled',false);
			}
		});
		
		$("#s_order_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','<%=curOrderYmd %>');
		});
		
		$("#s_log_from_ymd").addClass("ime_disabled").addClass("mask-pint").attr("maxlength","8").keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;});
		$("#s_log_from_ymd").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','<%=CommonUtil.getDateAddYMD(curOrderYmd,0,0,1) %>');
		});
		$("#s_log_to_ymd").addClass("ime_disabled").addClass("mask-pint").attr("maxlength","8").keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;});
		$("#s_log_to_ymd").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','<%=CommonUtil.getDateAddYMD(curOrderYmd,0,0,1) %>');
		});
		
		setSelectedValue(document.getElementById('s_log_from_h'),'<%=s_log_from_h %>');
		setSelectedValue(document.getElementById('s_log_from_m'),'<%=s_log_from_m %>');
		setSelectedValue(document.getElementById('s_log_to_h'),'<%=s_log_to_h %>');
		setSelectedValue(document.getElementById('s_log_to_m'),'<%=s_log_to_m %>');
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getActJobLogAllList();
		});
		
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getActJobLogAllList();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
		});	
		
		getActJobLogAllList();
		
		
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
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_excel&v_gb=TOTAL"; 
		f_s.submit();
	}
	
	function getActJobLogAllList(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		$( "#btn_excel" ).hide();
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobLogAllList';
		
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
							
							$( "#btn_excel" ).show();
						}
						
						var sTmp = '';
						var sTmp1 = '';
						var sTmp2 = '';
						$.each(rowsObj,function(idx,data){
							var cmd_node = rowsObj[idx].cmd_node;
							var job_grp = rowsObj[idx].job_grp;
							var job_id = rowsObj[idx].job_id;
							var log_gb = rowsObj[idx].log_gb;
							
							if(cmd_node==sTmp){
								rowsObj[idx].cmd_node = '';
							}else{
								sTmp1 = '';
							}
							sTmp = cmd_node;
							
							if(job_grp==sTmp1){
								rowsObj[idx].job_grp = '';
							}
							sTmp1 = job_grp;
							
							if(job_id==sTmp2){
								rowsObj[idx].job_id = '';
								rowsObj[idx].job_nm = '';
								rowsObj[idx].cyclic_info = '';
							}
							sTmp2 = job_id;
							
							
							if(log_gb=='14'){
								rowsObj[idx].log_gb_nm = "<span style='color:<%=CommonUtil.getMessage("JOB.STATUS.GB.03.COLOR") %>'>"+rowsObj[idx].log_gb_nm+"</span>";
							}else if(log_gb=='13'){
								rowsObj[idx].log_gb_nm = "<span style='color:<%=CommonUtil.getMessage("JOB.STATUS.GB.04.COLOR") %>'>"+rowsObj[idx].log_gb_nm+"</span>";
							}
							
							if(!(log_gb=='14'||log_gb=='13')){
								rowsObj[idx].start_date = '';
								rowsObj[idx].end_date = '';
								rowsObj[idx].elapsed_time = '';
							}
						});
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(items.attr('cnt'))+' ]');
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	
</script>

