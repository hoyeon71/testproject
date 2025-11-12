<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String s_svr_grp 		= CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String s_category 		= CommonUtil.isNull(paramMap.get("s_category"));
	String s_job_work_nm 	= CommonUtil.isNull(paramMap.get("s_job_work_nm"));
	String chk_status 		= CommonUtil.isNull(paramMap.get("chk_status"));
	
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
<%-- 					<input type='hidden' id='s_svr_cg' name='s_svr_cg' value='<%=s_svr_cg %>' /> --%>
					<input type='hidden' id='s_svr_grp' 	name='s_svr_grp' 		value='<%=s_svr_grp %>' />
					<input type='hidden' id='s_category' 	name='s_category' 		value='<%=s_category %>' />
					<input type='hidden' id='s_job_work_nm' name='s_job_work_nm' 	value='<%=s_job_work_nm %>' />
					<input type='hidden' id='chk_status' 	name='chk_status' 		value='<%=chk_status %>' />
					
					<input type='hidden' id='s_type' name='s_type' value='ECOU' />
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:240px;'>
						</li>
					</ul>
					
					<ul id='ly_searchMenu_r' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_r' style='width:230px;text-align:center;' >
						</li>
					</ul>
					
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("CATEGORY.GB.18.GB.1802") %> - <%=CommonUtil.getMessage("SVR.SYS.GB."+s_svr_grp+"") %></span>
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
					
					<%
					aGb = CommonUtil.getMessage("CHK_L.STATUS.GB").split(",");
					for(int i=0;i<aGb.length;i++){
						out.println("[ <img src='"+sContextPath+"/imgs/icon_s/chk-"+aGb[i]+".png' style='vertical-align: middle' /> : "+ CommonUtil.getMessage("CHK_L.STATUS.GB."+aGb[i])+"-<span id='ly_cnt_chk-"+aGb[i]+"' >0</span> ] ");
					}
					%>
					
					<span id='btn_excel' style='display:none'>Excel Export</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_03' ><a href="#">작업 [Log]</a></li>
	
	<li id='contextMenu_01_05' ><a href="#">작업 [Sysout]</a></li>
	<li id='contextMenu_01_04' ><a href="#">작업 [History]</a></li>
</ul>

<script>

	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = value;
		
		if(columnDef.id=='chk_status'){
			ret = "<img src='<%=sContextPath %>/imgs/icon_s/chk-"+value+".png' />";
		}
		
		return ret;
	}
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'순번',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter,field:'chk_status',id:'chk_status',name:'상태',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'ins_date',id:'ins_date',name:'Check Date',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'서버',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_work_nm',id:'job_work_nm',name:'업무그룹',width:180,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_grp',id:'job_grp',name:'작업그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'job_class',id:'job_class',name:'중요도',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'job_nm',id:'job_nm',name:'작업명',width:180,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'cmd_owner',id:'cmd_owner',name:'Owner',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'chk_content',id:'chk_content',name:'결과 (주의/위험)',width:130,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'job_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'run_cnt',id:'run_cnt',name:'run_cnt',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'job_gb',id:'job_gb',name:'job_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,add_idx_s:10
		,add_idx_cnt:0
		,rows:[]
	};
	
	var v_auto_reload = null;
	function autoReload(){
		stopReload();
		var sec = $("[name='auto_reload']:checked").val();
		if(sec!=null && sec!=''){
			v_auto_reload = setTimeout(function(){
				$('#ly_reload_time').html((new Date()).format('yyyy/MM/dd HH:mm:ss'));
				getChkSysNodeItemList();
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
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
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
			
			$('#contextMenu_01_03').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popActJobLog(order_ymd,job_id);
			});
			$('#contextMenu_01_04').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popActJobHis(job_id);
			});
			$('#contextMenu_01_05').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popActJobSysout(order_ymd,job_id,run_cnt,job_gb,cmd_node);
			});
			
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		getChkSysNodeItemList();
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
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
		f_s.action = "<%=sContextPath %>/works.do?c=c1802_excel";
<%-- 		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_excel";  --%>
		f_s.submit();
	}
	
	var aJobWork = [];
	var mJobWorkNm = new Map();
	var aJobGrp = [];
	function getChkSysNodeItemList(){
		
		$('#ly_total_cnt').html('');
		$( "#btn_excel" ).hide();
		
		<%
		aGb = CommonUtil.getMessage("CHK_L.STATUS.GB").split(",");
		for(int i=0;i<aGb.length;i++){
			out.println("$('#ly_cnt_chk-"+aGb[i]+"').html(0);");
		}
		%>
		
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemType=json&itemGb=chkSysNodeItemList';
		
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
						
						var title_num = rowsObj[0].title_num;
						var arr_title_num = title_num.split(",");
						var arr_tilte_name = [];
						if(arr_title_num[0] != 0) {
							var chk_content = $.parseJSON(rowsObj[arr_title_num[1]].chk_content);
							for(var key in chk_content) {
								if( arr_tilte_name.indexOf(key)<0 && key != 'LAMP'){
									arr_tilte_name.push(key);	
								}
							}
							
							gridObj.colModel.splice(gridObj.add_idx_s, gridObj.add_idx_cnt);
							for(var i=0; i<arr_tilte_name.length; i++){
								gridObj.colModel.splice(gridObj.add_idx_s+i, 0, {formatter:gridCellNoneFormatter,field:arr_tilte_name[i],id:arr_tilte_name[i],name:arr_tilte_name[i],width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true});
							}
							gridObj.add_idx_cnt = arr_tilte_name.length;
							
							var grid = $('#'+gridObj.id).data('grid');
							grid.setColumns(gridObj.colModel);
						}
					}
					
					$.each(rowsObj,function(idx,data){
						var chk_status = rowsObj[idx].chk_status;
						var cnt = parseInt($('#ly_cnt_chk-'+chk_status).html(),10)+1;
						$('#ly_cnt_chk-'+chk_status).html(cnt);
						
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
						
						var chk_content = rowsObj[idx].chk_content;
						if(chk_content.indexOf('LAMP') > -1 ) {
							var json_chk_content = $.parseJSON(rowsObj[idx].chk_content);
							
							for(var key in json_chk_content) {
								rowsObj[idx][key] = json_chk_content[key];
							}
							rowsObj[idx].chk_content = null;
						}
						
					});
					
					gridObj.rows = rowsObj;
					setGridRows(gridObj);
					
					try{viewProgBar(false);}catch(e){}
					autoReload();
				}
		, null );
		
		xhr.sendRequest();
	}
</script>

