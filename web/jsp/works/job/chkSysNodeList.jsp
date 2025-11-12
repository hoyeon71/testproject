<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String auto_reload = CommonUtil.isNull(paramMap.get("auto_reload"));
	
	String s_svr_cg = CommonUtil.isNull(paramMap.get("s_svr_cg"));
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String s_svr_grp_s = CommonUtil.isNull(paramMap.get("s_svr_grp_s"));
	
	String sl_cmd_node = CommonUtil.isNull(paramMap.get("sl_cmd_node"));
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	
	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
	String s_job_work_cd = CommonUtil.isNull(paramMap.get("s_job_work"));
	
	List<CommonBean> svrGrpList = CommonUtil.getSvrGrpCntList("","",s_svr_cg,s_svr_grp,"");
	
	String s_job_work_opt = CommonUtil.isNull(paramMap.get("s_job_work_opt"));
	String s_job_grp_opt = CommonUtil.isNull(paramMap.get("s_job_grp_opt"));
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	
	String jobWorkOpt = "<option value=''>:: 업무그룹 ::</option>";
	String jobGrpOpt = "<option value=''>:: 작업그룹 ::</option>";
	
	Map<String,CommonBean> mWork = CommonUtil.toMapCustomCodeList(CommonUtil.getCustomCodeAndList("JOB_WORK"
										,new String[]{"s_c_etc_4","s_c_etc_5"}
										,new String[]{"CHK_L",s_svr_grp}
	));
	
	if(!"".equals(s_job_work_opt)){
		String aTmp[] = s_job_work_opt.split(",");
		for(int i=0;i<aTmp.length;i++){
			jobWorkOpt+="<option value='"+aTmp[i]+"'>["+aTmp[i]+"] "+mWork.get(aTmp[i]).getC_nm()+"</option>";
		}
	}
	if(!"".equals(s_job_grp_opt)){
		String aTmp[] = s_job_grp_opt.split(",");
		for(int i=0;i<aTmp.length;i++){
			jobGrpOpt+="<option value='"+aTmp[i]+"'>"+aTmp[i]+"</option>";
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
	
	/*서브 타이틀 변수 */
	String menuBNm = CommonUtil.isNull(paramMap.get("menuBNm"));
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_svr_cg' name='s_svr_cg' value='<%=s_svr_cg %>' />
					<input type='hidden' id='s_svr_grp' name='s_svr_grp' value='<%=s_svr_grp %>' />
					
					<input type='hidden' id='s_job_kind' name='s_job_kind' value='<%=s_job_kind %>' />
					
					<input type='hidden' id='s_type' name='s_type' value='ECOU' />
					
					<input type='hidden' id='s_job_work_opt' name='s_job_work_opt' value='<%=s_job_work_opt %>' />
					<input type='hidden' id='s_job_grp_opt' name='s_job_grp_opt' value='<%=s_job_grp_opt %>' />
					<input type='hidden' id='s_job_work_cd' name='s_job_work_cd' value='<%=s_job_work_cd %>' />
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:240px;'>
							
							<!-- div style='float:left;padding-top:3px;width:70px;'>작업서버</div>
								<input type='text' id='s_cmd_node' name='s_cmd_node' value='<%=s_cmd_node %>' style='width:160px;' />
							<div style='clear:both;' /-->
							<div style='float:left;padding-top:3px;width:70px;'>작업서버</div>
								<input type='text' id='sl_cmd_node' name='sl_cmd_node' value='<%=sl_cmd_node %>' style='width:160px;' />
							<div style='clear:both;' />
							
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
						</li>
					</ul>
					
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
<%-- 						<span><%=CommonUtil.getMessage("CATEGORY.GB.18.GB.1802") %> - <%=CommonUtil.getMessage("SVR.SYS.GB."+s_svr_grp+"") %></span> --%>
<%-- 						<span><%=CommonUtil.getMessage("CATEGORY.GB.18.GB.1802") %> - <%=s_svr_grp_nm %></span> --%>
						<span><%=menuBNm %> - <%=s_svr_grp_nm %></span>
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
		
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');  
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_r' title='Auto Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_grp' name='s_job_grp' style='width:120px;'><%=jobGrpOpt %></select>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		setSelectedValue(document.getElementById('s_job_grp'),'<%=s_job_grp %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_work' name='s_job_work' style='width:200px;'><%=jobWorkOpt %></select>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		setSelectedValue(document.getElementById('s_job_work'),'<%=s_job_work %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_svr_grp_s' name='s_svr_grp_s' >";
		icons += "<option value='' >:: 서버그룹 ::</option>";	
		<%
		for(int i=0;i<svrGrpList.size();i++){
		%>
		icons += "<option value='<%=svrGrpList.get(i).getSvr_grp_s() %>' ><%=svrGrpList.get(i).getSvr_grp_s() %></option>";	
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		setSelectedValue(document.getElementById('s_svr_grp_s'),'<%=s_svr_grp_s %>');
		
		$("#s_job_work").unbind('change').change(function() {
			setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_job_kind=CHK_L&s_svr_grp='+$('#s_svr_grp').val()+'&s_job_work='+encodeURIComponent($(this).val()),$('#s_job_grp').val() );
		});
		$("#s_job_work").trigger('change');
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getChkSysNodeItemList();
		});
		
		$('#ly_searchMenu_01').bind('keypress',function(e){
			if(e.keyCode==13) {
				$('#ly_searchMenu_01').hide();
				getChkSysNodeItemList();
			}
		});
		
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getChkSysNodeItemList();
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
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_excel"; 
		f_s.submit();
	}
	
	var aJobWork = [];
	var mJobWorkNm = new Map();
	var aJobGrp = [];
	function getChkSysNodeItemList(){
		//aJobWork.length=0;
		//mJobWorkNm.clear();
		//aJobGrp.length=0;
		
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
					
					$.each(rowsObj,function(idx,data){
						var chk_status = rowsObj[idx].chk_status;
						var cnt = parseInt($('#ly_cnt_chk-'+chk_status).html(),10)+1;
						$('#ly_cnt_chk-'+chk_status).html(cnt);
						
						var job_gb = rowsObj[idx].job_gb;
						var job_work = rowsObj[idx].job_work;
						var job_work_nm = rowsObj[idx].job_work_nm;
						var job_grp = rowsObj[idx].job_grp;
						
						if(aJobWork.indexOf(job_work)<0){
							aJobWork.push(job_work);
							mJobWorkNm.put(job_work,job_work_nm);
						}
						if(aJobGrp.indexOf(job_grp)<0) aJobGrp.push(job_grp);
					});
					var sOpt = "";
					var sOpt_s = "";
					if($('#s_job_work option').length<2){
						sOpt = "<option value=''>:: 업무그룹 ::</option>";
						sOpt_s = '';
						
						setArrSort(aJobWork);
						for(var i=0;i<aJobWork.length;i++){
							sOpt += "<option value='"+aJobWork[i]+"'>["+aJobWork[i]+"] "+mJobWorkNm.get(aJobWork[i])+"</option>";
							
							if(sOpt_s!='') sOpt_s+=',';
							sOpt_s+=aJobWork[i];
						}
						$('#s_job_work').html(sOpt);
						$('#s_job_work_opt').val(sOpt_s);
					}
					if($('#s_job_grp option').length<2){
						sOpt = "<option value=''>:: 작업그룹 ::</option>";
						sOpt_s = '';
						
						setArrSort(aJobGrp);
						for(var i=0;i<aJobGrp.length;i++){
							sOpt += "<option value='"+aJobGrp[i]+"'>"+aJobGrp[i]+"</option>";
							
							if(sOpt_s!='') sOpt_s+=',';
							sOpt_s+=aJobGrp[i];
						}
						$('#s_job_grp').html(sOpt);
						$('#s_job_grp_opt').val(sOpt_s);
					}
					
					$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
					//컬럼 자동 조정 기능
					$('body').resizeAllColumns(); 
					
					try{viewProgBar(false);}catch(e){}
					autoReload();
				}
		, null );
		
		xhr.sendRequest();
	}
</script>

