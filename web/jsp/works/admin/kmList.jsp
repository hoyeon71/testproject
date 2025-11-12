<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String s_os_gb = CommonUtil.isNull(paramMap.get("s_os_gb"));
	
	String s_sc_grp_m = CommonUtil.isNull(paramMap.get("s_sc_grp_m"));
	String s_sc_grp_s = CommonUtil.isNull(paramMap.get("s_sc_grp_s"));
	String sl_sc_id = CommonUtil.isNull(paramMap.get("sl_sc_id"));
	String sl_sc_nm = CommonUtil.isNull(paramMap.get("sl_sc_nm"));
	
	String eMode = "shell";
	if("WINDOWS".equals(s_os_gb)) eMode = "powershell";
%>
<style>
	.textarea_max{
		position:absolute;width:100% !important;height:100% !important;border:0px none;top:0px;left:0px;z-index:999998;
	}
</style>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;' colspan='3'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_os_gb' name='s_os_gb' value='<%=s_os_gb %>' />
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:240px;'>
							
							<div style='float:left;padding-top:3px;width:70px;'>구분</div>
								<input type='text' id='s_sc_grp_m' name='s_sc_grp_m' value='<%=s_sc_grp_m %>' class='ime_disabled_u' style='width:160px;' />
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>그룹</div>
								<input type='text' id='s_sc_grp_s' name='s_sc_grp_s' value='<%=s_sc_grp_s %>' class='ime_disabled_u' style='width:160px;' />
							<div style='clear:both;' />
												
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
						</li>
					</ul>
					
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("SVR.OS.GB."+s_os_gb+".NM") %></span>
					</div>
				</form>	
			</h4>
		</td>
	</tr>
	<tr style='height:280px;'>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' colspan='3'>
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<input type='hidden' name='os_gb' value='<%=s_os_gb %>' />
				
				<input type='hidden' id='sc_content' name='sc_content' />
				<input type='hidden' id='sc_desc' name='sc_desc' />
				
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all"  ></div>
			</form>
		</td>
	</tr>
	<tr >
		<td style='vertical-align:top;'>

<table class='sub_table'  style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<div id='t_content' class='title_area' >
					<span></span>
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_content' style='vertical-align:top;' >
			<div id='wi_content' ><textarea id='i_content' wrap='off' class='textarea_org' ></textarea></div>
			<div id='wu_content' ><textarea id='u_content' wrap='off' class='textarea_org' ></textarea></div>
		</td>
	</tr>
</table>		
		
		</td>
		<td style='vertical-align:top;width:2px;' >
			
		</td>
		<td style='vertical-align:top;width:390px;' >

<table class='sub_table' style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<div id='t_desc' class='title_area' >
					스크립트 설명
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_desc' style='vertical-align:top;' >
			<div id='wi_desc' ><textarea id='i_desc' wrap='off' class='textarea_org' ></textarea></div>
			<div id='wu_desc' style='display:none;'><textarea id='u_desc' wrap='off' class='textarea_org' ></textarea></div>
		</td>
	</tr>
</table>		
		
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;' colspan='3'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					
					<%if("99".equals(SS_USER_GB)){ %>
					<div style='float:left;'>
						<span id='btn_import_pop' style='display:none'>Excel Import</span>
						
					</div>
					
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>수정</span>
					<span id='btn_del' style='display:none'>삭제</span>
					<span id='btn_ins' style='display:none'>등록</span>
					<%} %>
					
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
				<input type='hidden' name='os_gb' value='<%=s_os_gb %>' />
				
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

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">등록복사</a></li>
</ul>

<ul id="ly_ContextMenu_02" style='position:absolute;z-index:999999;display:none;'>
	<li id='contextMenu_02_01' ><a href="#">확대/축소</a></li>
</ul>

<div id="dl_bv" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_bv' style='vertical-align:top;' >
			<form id="f_bv" name="f_bv" method="post" onsubmit="return false;" >
			<div id="g_bv" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<div style='float:left;'>
						<span style='color:red;' >* 바인드 변수 사용시 -> 예) $Name$ 형태로 사용.</span>
					</div>
				
					<%if("99".equals(SS_USER_GB)){ %>
					<span id='bv_cancel' style='display:none'>취소</span>
					<span id='bv_udt' style='display:none'>수정</span>
					<span id='bv_del' style='display:none'>삭제</span>
					<span id='bv_ins' style='display:none'>등록</span>
					<%} %>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<script>

	var headerObj_1 = new Array();
	headerObj_1.push({name:"<div class='gridInput_area' ><input type='text' id='i_sc_grp_m' name='sc_grp_m' style='width:100%;' class='cl_ins ime_disabled_u'></div>",id_s:'sc_grp_m',id_e:'sc_grp_m'});
	headerObj_1.push({name:"<div class='gridInput_area' ><input type='text' id='i_sc_grp_s' name='sc_grp_s' style='width:100%;' class='cl_ins ime_disabled_u'></div>",id_s:'sc_grp_s',id_e:'sc_grp_s'});
	headerObj_1.push({name:"<div class='gridInput_area' ><input type='text' id='i_sc_id' name='sc_id' style='width:100%;' class='cl_ins ime_disabled_u'  ></div>",id_s:'sc_id',id_e:'sc_id'});
	headerObj_1.push({name:"<div class='gridInput_area' ><input type='text' id='i_sc_nm' name='sc_nm' style='width:100%;' class='cl_ins ' ></div>",id_s:'sc_nm',id_e:'sc_nm'});
	
	var gridObj = {
		id : '<%=gridId %>'
		,colModel:[
			{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'sc_grp_m',id:'sc_grp_m',name:'구분',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			,{formatter:gridCellNoneFormatter,field:'sc_grp_s',id:'sc_grp_s',name:'그룹',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'sc_id',id:'sc_id',name:'SCRIPT ID',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
			,{formatter:gridCellNoneFormatter,field:'sc_nm',id:'sc_nm',name:'스크립트명',width:250,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
			,{formatter:gridCellNoneFormatter,field:'ins_date',id:'ins_date',name:'등록일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			,{formatter:gridCellNoneFormatter,field:'udt_date',id:'udt_date',name:'변경일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
			
			,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'sc_content',id:'sc_content',name:'sc_content',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'sc_desc',id:'sc_desc',name:'sc_desc',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
	<%if("99".equals(SS_USER_GB)){ %>
		,headerRowHeight:27
		,colspan:headerObj_1
	<%} %>	
		,grid_idx:0
		,udt_row_org:{}
		,udtIdx:-1
		,udtScId:''
		,selectedIdx:-1
	};
	
	var iView = null;
	var uView = null;
	var s_t_content = "작업을 선택하세요.";
	$(document).ready(function(){
		iView = CodeMirror.fromTextArea(document.getElementById('i_content'), {
			mode: '<%=eMode %>'
			,lineNumbers: true
		});
		uView = CodeMirror.fromTextArea(document.getElementById('u_content'), {
			mode: '<%=eMode %>'
			,lineNumbers: true
		});
		$('#wu_content').hide();
		
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');   
		setGridOptions(gridObj,{multiSelect:false});
		
		$('#t_content span').html(s_t_content);
		
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='btn_bind_v' title='Secure Bind Variable' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_content').append(icons);
// 		$('#btn_bind_v').button({icons:{primary:'ui-icon-help'},text:false}).click(function(e){
		$('#btn_bind_v').button({icons:{primary:'ui-icon-plus'},text:false}).click(function(e){
			if(gridObj.udtIdx==-1) popKmBvList($(this).data('sc_id'));
		});
		$('#btn_bind_v').hide();
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:5px;'>";
		icons += "SC-NM : <input type='text' id='sl_sc_nm' name='sl_sc_nm' style='width:150px;' value='<%=sl_sc_nm %>'  />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "SC-ID : <input type='text' id='sl_sc_id' name='sl_sc_id' style='width:150px;' value='<%=sl_sc_id %>' class='ime_disabled_u' />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		$('#sl_sc_id,#sl_sc_nm').bind('keypress',function(e){
			if(e.keyCode==13) getKMList();
		});
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getKMList();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getKMList();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01,#ly_ContextMenu_02').hide();
			
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			
			if($('#dl_bv').data('dialog') !=null 
					&& !$(e.target).is('#ly_ContextMenu_01 *,#ly_ContextMenu_02 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_bv *, #btn_bind_v *')){
				try{dlClose('dl_bv');}catch(e){}
			}
		}).contextmenu(function(e){
			if($('#dl_bv').data('dialog') !=null 
					&& !$(e.target).is('#ly_ContextMenu_01 *,#ly_ContextMenu_02 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_bv *, #btn_bind_v *')){
				try{dlClose('dl_bv');}catch(e){}
			}
		});
		
		$('.cl_ins').focusin(function(e){
			clearGridSelected(gridObj);
			
			initBtn();
		});
		
		$('#'+gridObj.id).data('grid').onSelectedRowsChanged.subscribe(function (e, args) {
			
			var sc_id='';
			var grid_idx='';
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			
			if(aSelRow.length>0){
				sc_id = getCellValue(gridObj,aSelRow[0],'sc_id');
				grid_idx = getCellValue(gridObj,aSelRow[0],'grid_idx');
				
				if(gridObj.selectedIdx==aSelRow[0]) return false;
				
				gridObj.selectedIdx = aSelRow[0];
				clearModify();
				
				$('#wi_content,#wi_desc').hide();
				$( "#btn_ins,#btn_import_pop" ).hide();
				
				$('#wu_content,#wu_desc').show();
				uView.getDoc().setValue(getCellValue(gridObj,gridObj.selectedIdx,'sc_content'));
				uView.setOption("readOnly", true);
				$('#u_desc').val(getCellValue(gridObj,gridObj.selectedIdx,'sc_desc')).addClass('ime_readonly');
				$('#t_content span').html(sc_id);
				$('#btn_bind_v').data('sc_id',sc_id).show();
			}
			
			initIme();
		});
		
		<%if("99".equals(SS_USER_GB)){ %>
		$('#'+gridObj.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var user_cd = getCellValue(gridObj,cell.row,'user_cd');
			<%
				//if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=user_cd ) return false;");
			%>
			
			if(gridObj.udtIdx==cell.row) return false;
			
			gridObj.udtIdx = cell.row;
			gridObj.udt_row_org = $.extend(true,{},gridObj.rows[gridObj.udtIdx]);
			
			var grid_idx = getCellValue(gridObj,gridObj.udtIdx,'grid_idx');
			var sc_id = getCellValue(gridObj,gridObj.udtIdx,'sc_id');
			
			gridObj.udtScId = sc_id;
			
			var sc_nm = getCellValue(gridObj,gridObj.udtIdx,'sc_nm');
			var sc_desc = getCellValue(gridObj,gridObj.udtIdx,'sc_desc');
			var sc_content = getCellValue(gridObj,gridObj.udtIdx,'sc_content');
			
			var sc_grp_m = getCellValue(gridObj,gridObj.udtIdx,'sc_grp_m');
			var sc_grp_s = getCellValue(gridObj,gridObj.udtIdx,'sc_grp_s');
			
			
			setCellValue(gridObj,gridObj.udtIdx,'sc_nm',"<div class='gridInput_area' ><input type='hidden' id='sc_id"+grid_idx+"' name='sc_id' ><input type='text' id='sc_nm"+grid_idx+"' name='sc_nm' style='width:100%;'></div>");
			
			setCellValue(gridObj,gridObj.udtIdx,'sc_grp_m',"<div class='gridInput_area' ><input type='text' id='sc_grp_m"+grid_idx+"' name='sc_grp_m' style='width:100%;' class='ime_disabled_u' ></div>");
			setCellValue(gridObj,gridObj.udtIdx,'sc_grp_s',"<div class='gridInput_area' ><input type='text' id='sc_grp_s"+grid_idx+"' name='sc_grp_s' style='width:100%;' class='ime_disabled_u' ></div>");
			
			setCellValueRowEnd(gridObj,gridObj.udtIdx);
			
			
			$('#sc_id'+grid_idx).val(sc_id);
			$('#sc_nm'+grid_idx).val(sc_nm);
			$('#sc_grp_m'+grid_idx).val(sc_grp_m);
			$('#sc_grp_s'+grid_idx).val(sc_grp_s);
			
			$('#wi_content,#wi_desc').hide();
			$( "#btn_ins,#btn_import_pop" ).hide();
			$('.cl_ins').prop('disabled',true);
			$('#btn_bind_v').hide();
			
			$( "#btn_cancel,#btn_udt,#btn_del" ).show();
			
			uView.setOption("readOnly", false);
			$('#u_desc').removeClass('ime_readonly').attr("readonly",false).unbind('keydown');
				
			initIme();
			
			gridObj.sortOff='Y';
		});	
		
		$('#'+gridObj.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(gridObj.udtIdx<0 && aSelRow.length>0){
				$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
					var sc_id = getCellValue(gridObj,aSelRow[0],'sc_id');
					var sc_nm = getCellValue(gridObj,aSelRow[0],'sc_nm');
					var sc_desc = getCellValue(gridObj,aSelRow[0],'sc_desc');
					var sc_content = getCellValue(gridObj,aSelRow[0],'sc_content');
					var sc_grp_m = getCellValue(gridObj,aSelRow[0],'sc_grp_m');
					var sc_grp_s = getCellValue(gridObj,aSelRow[0],'sc_grp_s');
					
					$('#i_sc_id').focus();
					
					$('#i_sc_id').val(sc_id);
					$('#i_sc_nm').val(sc_nm);
					$('#i_sc_grp_m').val(sc_grp_m);
					$('#i_sc_grp_s').val(sc_grp_s);
					
					iView.getDoc().setValue(sc_content);
					$('#i_desc').val(sc_desc);
					
					initIme();
					$('#i_sc_id').focus();
					
				});
			}else{
				$('#contextMenu_01_01').addClass('ui-state-disabled').unbind('click');
			}
			
			$( "#ly_ContextMenu_02" ).hide();
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		<%}%>
		
		$( "#btn_import_pop" ).button().unbind('click').click(function(){
			var gridObj_s = {
				id : "g_import"
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'file_excel',id:'file_excel',name:'Excel',width:380,headerCssClass:'cellCenter',cssClass:'cellLeft'}
					   	
					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				]
				,rows:[]
			};
				
			viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
			
			var rowsObj = new Array();
			rowsObj.push({
				grid_idx:0
				
				,file_excel:"<div class='gridInput_area' ><input type='file' id='file_excel' name='file_excel' style='width:100%;'  /></div>"
			});
			gridObj_s.rows = rowsObj;
			setGridRows(gridObj_s); 
			//컬럼 자동 조정 기능
			$('body').resizeAllColumns();
			
			initIme();
			
			dlPop01('dl_import','Excel Import',400,150,false);
			
			$( "#btn_excel_sample" ).button().unbind('click').click(function(){
				var f = document.f_import;
				
				f.target = "_blank";
				f.action = "<%=sContextPath %>/works.do?c=a2101_excel_sample"; 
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
				f.action = "<%=sContextPath %>/works.do?c=a2101_excel_import"; 
				f.submit();
			});
		});
		
		$( "#btn_del" ).button().unbind('click').click(function(){
			if($("[name='sc_id']:enabled").length<1){
				alert("<%=CommonUtil.getMessage("ERROR.16") %>");
				return false;
			}
			
			if(confirm('해당 작업을 <%=CommonUtil.getMessage("DEBUG.07") %>')) goPrc('del');
		});	
		
		$( "#btn_ins,#btn_udt" ).button().unbind('click').click(function(){
			if($(this).attr('id')=='btn_ins'){
				if(!isJobId($('#i_sc_id').val())){
					try{viewProgBar(false);}catch(e){}
					alert('<%=CommonUtil.getMessage("ERROR.28") %>');
					$('#i_sc_id').focus();
					return false;
				}
				$('#sc_content').val(iView.getDoc().getValue());
				$('#sc_desc').val($('#i_desc').val());
			}else{
				$('#sc_content').val(uView.getDoc().getValue());
				$('#sc_desc').val($('#u_desc').val());
			}
			
			if($("[name='sc_id']:enabled").length<1){
				try{viewProgBar(false);}catch(e){}
				alert("<%=CommonUtil.getMessage("ERROR.16") %>");
				return false;
			}
			
			var bErr = false;
			$("[name='sc_id']:enabled").each(function(i){
				if( isNullInput($("[name='sc_nm']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[작업명]","") %>') ){
					bErr = true;
					return false;
				}else if( isNullInput($("[name='sc_grp_m']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[구분]","") %>') ){
					bErr = true;
					return false;
				}else if( isNullInput($("[name='sc_grp_s']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[그룹]","") %>') ){
					bErr = true;
					return false;
				}else if( isNullInput($("[name='sc_content']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[스크립트내용]","") %>') ){
					bErr = true;
					return false;
				}else if( isNullInput($("[name='sc_desc']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[스크립트설명]","") %>') ){
					bErr = true;
					return false;
				}
				
				if(!isJobGrp($("[name='sc_grp_m']:enabled").eq(i).val())){
					alert('<%=CommonUtil.getMessage("ERROR.40") %>');
					$("[name='sc_grp_m']:enabled").eq(i).focus();
					bErr = true;
					return false;
				}
				if(!isJobGrp($("[name='sc_grp_s']:enabled").eq(i).val())){
					alert('<%=CommonUtil.getMessage("ERROR.40") %>');
					$("[name='sc_grp_s']:enabled").eq(i).focus();
					bErr = true;
					return false;
				}
				
				var chkByte = getStringByteCnt($("[name='sc_content']:enabled").eq(i).val());
				if( chkByte > 30000){
					alert("[스크립트내용]이 "+chkByte+"/30000(byte)를 초과합니다.");
					$("[name='sc_content']:enabled").eq(i).focus();
					bErr = true;
					return false;
				}
				
			});
			
			if(!bErr){
				if($(this).attr('id')=='btn_ins') goPrc('ins');
				else goPrc('udt');
			}else{
				try{viewProgBar(false);}catch(e){}
				initExcelJob();
			}
		});
		
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			gridObj.selectedIdx = -1;
			setGridSelectedRow(gridObj,aSelRow[0]);
		});
		
		getKMList();
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
		});
		
		var resizeBody = function(){
			$('#i_content,#i_desc,#u_content,#u_desc').height(0).width(0);
			iView.setSize(0, 0);
			uView.setSize(0, 0);
			setTimeout(function(){
				$('#i_content,#u_content').height($('#ly_content').height()-24).width($('#ly_content').width()-20);
				$('#i_content,#u_content').css({padding:'10px'});
				$('#i_desc,#u_desc').height($('#ly_desc').height()-24).width($('#ly_desc').width()-21);
				$('#i_desc,#u_desc').css({padding:'10px'});
				
				if(iView!=null){
					var h = $('#ly_content').height();
					var w = $('#ly_content').width();
					iView.setSize(w, h-3);
					uView.setSize(w, h-3);
				}
			}, 350);
		};
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();resizeBody.call();
		
		$("#i_desc,#u_desc").contextmenu(function(e) {
			e.preventDefault();
			
			var obj = this;
			$('#contextMenu_02_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				if($('#ly_desc').hasClass('textarea_max')){
					$('#ly_desc').removeClass('textarea_max');
				}else{
					$('#ly_desc').addClass('textarea_max');
				}
				
				//resetFocusDocumentTextSelection(obj);
				resizeBody.call();
			});
		
			$( "#ly_ContextMenu_01" ).hide();
			$( "#ly_ContextMenu_02" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
			
		});
		
		$("#ly_content").contextmenu(function(e) {
			e.preventDefault();
		});
		
		iView.on('contextmenu', function(ins,e) {
			e.preventDefault();
			
			$('#contextMenu_02_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				if($('#ly_content').hasClass('textarea_max')){
					$('#ly_content').removeClass('textarea_max');
				}else{
					$('#ly_content').addClass('textarea_max');
				}
				//iView.setCursor(iView.lineCount(), 0);
				resizeBody.call();
			});
		
			$( "#ly_ContextMenu_01" ).hide();
			$( "#ly_ContextMenu_02" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		uView.on('contextmenu', function(ins,e) {
			e.preventDefault();
			
			$('#contextMenu_02_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				if($('#ly_content').hasClass('textarea_max')){
					$('#ly_content').removeClass('textarea_max');
				}else{
					$('#ly_content').addClass('textarea_max');
				}
				//uView.setCursor(uView.lineCount(), 0);
				resizeBody.call();
			});
		
			$( "#ly_ContextMenu_01" ).hide();
			$( "#ly_ContextMenu_02" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
	});
	
	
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
		gridObj.udtScId = '';
		
		$('#btn_bind_v').hide();
		$('#t_content span').html(s_t_content);
		$('#wu_content,#wu_desc').hide();
		$('#wi_content,#wi_desc').show();
		
		$( "#btn_ins,#btn_import_pop" ).show();
		$( "#btn_del" ).hide();
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		
		$('.cl_ins').prop('disabled',false);
		
		initIme();
		
		gridObj.sortOff='N';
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
		
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=a2101_p&flag="+flag; 
		f.submit();
	}
	
	function getInsKM(sc_id){
		getKMList(sc_id);
	}
	
	function getKMList(sc_id){
		$( "#btn_excel" ).hide();
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=kmList';
		if(sc_id!=null){
			url+='&s_sc_id='+sc_id;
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
							
							if(sc_id!=null){
								rowsObj[0].grid_idx = ++gridObj.grid_idx;
								addGridRow(gridObj,rowsObj[0]);
								setGridScrollRowToTop(gridObj,$('#'+gridObj.id).data('dataView').getLength()-1);
							}
							
							$( "#btn_excel" ).show();
						}
						
						if(sc_id==null){
							gridObj.rows = rowsObj;
							setGridRows(gridObj);
							//컬럼 자동 조정 기능
							$('body').resizeAllColumns();
							gridObj.grid_idx = gridObj.rows.length; 
						}
					});
					
					if(sc_id!=null){
						if(aExcelJob.length>0){
							insExcelJob(aExcelJob[0]);
						}else{
							$('#i_sc_id').focus();
							try{viewProgBar(false);}catch(e){}
						}
					}else{
						var uIdx = gridObj.udtIdx;
						var uScId = gridObj.udtScId;
						
						initBtn();
						if(uIdx>-1 && uScId!=''){
							try{
								if(uScId==getCellValue(gridObj,uIdx,'sc_id')){
									setGridSelectedRow(gridObj,uIdx);
								}
							}catch(e){}	
						}
						
						try{viewProgBar(false);}catch(e){}
					}
					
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
		$('#i_sc_id').val(jObj.sc_id);
		$('#i_sc_nm').val(jObj.sc_nm);
		$('#i_sc_grp_m').val(jObj.sc_grp_m);
		$('#i_sc_grp_s').val(jObj.sc_grp_s);
		
		iView.getDoc().setValue(jObj.sc_content);
		$('#i_desc').val(jObj.sc_desc);
		
		aExcelJob.shift();
		$('#btn_ins').trigger('click');
	}
	
	var headerObj_bv = new Array();
	headerObj_bv.push({name:"<div class='gridInput_area' ><input type='text' id='i_sc_bv' name='sc_bv' style='width:100%;' class='cl_ins_bv ime_disabled_u'></div>",id_s:'sc_bv',id_e:'sc_bv'});
	headerObj_bv.push({name:"<div class='gridInput_area' ><input type='text' id='i_sc_bv_enc' name='sc_bv_enc' style='width:100%;' class='cl_ins_bv ime_disabled'></div>",id_s:'sc_bv_enc',id_e:'sc_bv_enc'});
	
	var gridObj_bv = {
		id : 'g_bv'
		,colModel:[
			{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'sc_bv',id:'sc_bv',name:'Name',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'sc_bv_enc',id:'sc_bv_enc',name:'Value',width:200,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
			,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'sc_id',id:'sc_id',name:'sc_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'sc_bv_dec',id:'sc_bv_dec',name:'sc_bv_dec',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
	<%if("99".equals(SS_USER_GB)){ %>
		,headerRowHeight:27
		,colspan:headerObj_bv
	<%} %>	
		,udt_row_org:{}
		,udtIdx:-1
		,selectedIdx:-1
		
		,clearModify:function(){
			var idx = gridObj_bv.udtIdx;
			if(idx>-1){
				gridObj_bv.rows[idx] = $.extend(true,{},gridObj_bv.udt_row_org);
				setGridRow(gridObj_bv,idx,gridObj_bv.rows[idx]);
			}
			
			gridObj_bv.initBtn.call();
		}
		,initBtn:function(){
			gridObj_bv.udtIdx = -1;
			gridObj_bv.udt_row_org = {};
			
			$( "#bv_ins" ).show();
			$( "#bv_del,#bv_cancel,#bv_udt" ).hide();
			
			$('.cl_ins_bv').prop('disabled',false);
			
			initIme();
		}
	};
	
	function popKmBvList(sc_id){
		$('#'+gridObj_bv.id).width(500);
		viewGrid_1(gridObj_bv,'ly_'+gridObj_bv.id);
		
		dlPop02('dl_bv','Secure Bind Variable',480,220,false,function(){destroyGrid(gridObj_bv);});
		
		$('.cl_ins_bv').unbind('focusin').focusin(function(e){
			clearGridSelected(gridObj_bv);
			
			gridObj_bv.initBtn.call();
		});
		
		var rsa = new RSAKey();
		rsa.setPublic("<%=SS_PUBKEY_MOD %>", "<%=SS_PUBKEY_EXP %>");
		$( "#bv_ins" ).button().unbind('click').click(function(){
			if( isNullInput($('#i_sc_bv'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Name]","") %>') ) return false;
			if( isNullInput($('#i_sc_bv_enc'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Value]","") %>') ) return false;
			
			
			var s_sc_bv_enc = $('#i_sc_bv_enc').val();
			$('#i_sc_bv_enc').val(rsa.encrypt(s_sc_bv_enc));
			
			goBvPrc('ins',sc_id);
			$('#i_sc_bv_enc').val(s_sc_bv_enc);
			
		});
		$( "#bv_udt" ).button().unbind('click').click(function(){
			if( isNullInput($('#sc_bv_enc'+gridObj_bv.udtIdx),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Value]","") %>') ) return false;
			
			var s_sc_bv_enc = $('#sc_bv_enc'+gridObj_bv.udtIdx).val();
			$('#sc_bv_enc'+gridObj_bv.udtIdx).val(rsa.encrypt(s_sc_bv_enc));
			
			goBvPrc('udt',sc_id);
			$('#sc_bv_enc'+gridObj_bv.udtIdx).val(s_sc_bv_enc);
			
		});
		$( "#bv_del" ).button().unbind('click').click(function(){
			
			if(confirm('<%=CommonUtil.getMessage("DEBUG.17") %>')) goBvPrc('del',sc_id);
		});
		
		$( "#bv_cancel" ).button().unbind('click').click(function(){
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj_bv.id).data('grid').getSelectedRows();
			gridObj_bv.selectedIdx = -1;
			setGridSelectedRow(gridObj_bv,aSelRow[0]);
		});
		
		$('#'+gridObj_bv.id).data('grid').onSelectedRowsChanged.subscribe(function (e, args) {
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj_bv.id).data('grid').getSelectedRows();
			
			if(aSelRow.length>0){
				if(gridObj_bv.selectedIdx==aSelRow[0]) return false;
				
				gridObj_bv.selectedIdx = aSelRow[0];
				gridObj_bv.clearModify.call();
				
				$( "#bv_ins" ).hide();
			}
			
			initIme();
		});
		
		<%if("99".equals(SS_USER_GB)){ %>
		$('#'+gridObj_bv.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj_bv.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			if(gridObj_bv.udtIdx==cell.row) return false;
			
			gridObj_bv.udtIdx = cell.row;
			gridObj_bv.udt_row_org = $.extend(true,{},gridObj_bv.rows[gridObj_bv.udtIdx]);
			
			var grid_idx = getCellValue(gridObj_bv,gridObj_bv.udtIdx,'grid_idx');
			
			var sc_bv = getCellValue(gridObj_bv,gridObj_bv.udtIdx,'sc_bv');
			var sc_bv_enc = getCellValue(gridObj_bv,gridObj_bv.udtIdx,'sc_bv_enc');
			var sc_bv_dec = getCellValue(gridObj_bv,gridObj_bv.udtIdx,'sc_bv_dec');
			
			setCellValue(gridObj_bv,gridObj_bv.udtIdx,'sc_bv',"<div class='gridInput_area' ><input type='hidden' id='sc_bv"+grid_idx+"' name='sc_bv' >"+sc_bv+"</div>");
			
			setCellValue(gridObj_bv,gridObj_bv.udtIdx,'sc_bv_enc',"<div class='gridInput_area' ><input type='text' id='sc_bv_enc"+grid_idx+"' name='sc_bv_enc' style='width:100%;' class='ime_disabled' ></div>");
			
			setCellValueRowEnd(gridObj_bv,gridObj_bv.udtIdx);
			
			$('#sc_bv'+grid_idx).val(sc_bv);
			$('#sc_bv_enc'+grid_idx).val(sc_bv_dec);
			
			$( "#bv_ins" ).hide();
			$('.cl_ins_bv').prop('disabled',true);
			$( "#bv_cancel,#bv_udt,#bv_del" ).show();
			
			initIme();
		});	
		<%} %>
		
		getKMBvList(sc_id,gridObj_bv);
	}
	
	function goBvPrc(flag,sc_id){
		
		var f = document.f_bv;
		
		var url = "<%=sContextPath %>/works.do?c=a2101_bv&flag="+flag+"&sc_id="+sc_id; 
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = url;
		f.submit();
	}
	
	function getKMBvList(sc_id){
		<%if("99".equals(SS_USER_GB)){ %>
		gridObj_bv.initBtn.call();
		<%}%>
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=kmBvList&s_sc_id='+sc_id;
		
		try{viewProgBar(true);}catch(e){}
		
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
						}
						
						gridObj_bv.rows = rowsObj;
						setGridRows(gridObj_bv);
						//컬럼 자동 조정 기능
						$('body').resizeAllColumns();
						
					});
					
					try{viewProgBar(false);}catch(e){}
					
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>

