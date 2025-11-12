<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/plugins/slick.checkboxselectcolumn2.js" ></script>
<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	
	String gridId	= "g_"+c;
	String gridId2	= "g_popUserList";
	
	String aGb[] = null;
	
	String group_cd 		= CommonUtil.isNull(paramMap.get("group_cd"));
	String s_group_cd 		= CommonUtil.isNull(paramMap.get("s_group_cd"));
	String user_cd	 		= CommonUtil.isNull(paramMap.get("user_cd"));
	
	String group_nm	 		= CommonUtil.isNull(paramMap.get("group_nm"));
	String group_desc 		= CommonUtil.isNull(paramMap.get("group_desc"));
	
	String s_combo 			= CommonUtil.isNull(paramMap.get("s_combo"));
	String s_value 			= CommonUtil.isNull(paramMap.get("s_value"));
	
	String readonly			= CommonUtil.isNull(paramMap.get("readonly"));
	
 %>
 
<div style='width:54%;height:100%;float:left;'>
<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s2" name="f_s2" method="post" onsubmit="return false;">
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:240px;'>
						</li>
					</ul>
					
					<ul id='ly_searchMenu_r' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_r' style='width:230px;text-align:center;' >
						</li>
					</ul>
					
					<div  id='t_<%=gridId2 %>' class='title_area' >
<%-- 						<span><%=CommonUtil.getMessage("CATEGORY.GB.18.GB.1802") %> - <%=CommonUtil.getMessage("SVR.SYS.GB."+s_svr_grp+"") %></span> --%>
					</div>
				</form>	
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_<%=gridId2 %>' style='vertical-align:top;' >
			<form id="f_2" name="f_2" method="post" onsubmit="return false;" >
				<input type='hidden' id='flag' 			name='flag' 			value='' />
				<input type='hidden' id='c_cd' 			name='c_cd' 			value='' />
				<input type='hidden' id='user_nms' 	 	name='user_nms' 		value='' />
				<input type='hidden' id='group_cd' 	 	name='group_cd' 		value='<%=group_cd %>' />
				<input type='hidden' id='group_nm' 	 	name='group_nm' 		value='<%=group_nm %>' />
				<input type='hidden' id='group_desc' 	name='group_desc' 		value='<%=group_desc %>' />
				
				<div id='hid_inputs' style='display:none;'></div>
				<div id="<%=gridId2 %>" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt2' style='padding-top:5px;float:left;'></div>
					<span id='btn_add' style='display:show'>사용자 추가</span>
				</div>
			</h4>
		</td>
	</tr>
</table>
</div>

<div style='width:46%;height:100%;float:right;'>
<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
<%-- 					<input type='hidden' id='group_cd' name='group_cd' 	value='<%=s_group_cd %>' /> --%>

					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:240px;'>
						</li>
					</ul>
					
					<ul id='ly_searchMenu_r' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_r' style='width:230px;text-align:center;' >
						</li>
					</ul>
					
					<div  id='t_<%=gridId %>' class='title_area' >
							<% if(!group_nm.isEmpty()){%>
								<%=group_nm %>  (<%=group_desc%>)
							<%} %>
					</div>
				</form>	
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<input type='hidden' id='flag' 			name='flag' 			value='' />
				<input type='hidden' id='c_cd' 			name='c_cd' 			value='' />
				<input type='hidden' id='user_nms' 	 	name='user_nms' 		value='' />
				<input type='hidden' id='group_cd' 	 	name='group_cd' 		value='<%=group_cd %>' />
				<input type='hidden' id='group_nm' 	 	name='group_nm' 		value='<%=group_nm %>' />
				<input type='hidden' id='group_desc' 	name='group_desc' 		value='<%=group_desc %>' />
				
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
					<span id='btn_del' style='display:show'>삭제</span>
				</div>
			</h4>
		</td>
	</tr>
</table>
</div>

<div id="dl_addDir" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'> 
	<tr>
		<td id='ly_g_addDir' style='vertical-align:top;' >
			<form id="f_23" name="f_23" method="post" onsubmit="return false;"> 
				<input type='hidden' id='user_cd' 	name='user_cd' value='' />
				<input type='hidden' id='group_cd' 	name='group_cd' value='' />
				
				<div id="g_addDir" class="ui-widget-header ui-corner-all" ></div>
			</form>
			<form id="f_24" name="f_24" method="post" onsubmit="return false;"> 
				<div id='hid_inputs_3' style='display:none;'></div>
			</form>
			<form id="f_25" name="f_25" method="post" onsubmit="return false;">
				<input type='hidden' id='group_user_dir_cd' 	name='group_user_dir_cd' value='' />
				<input type='hidden' id='dir_nm' 	name='dir_nm' value='' />
				<input type='hidden' id='user_cd' 	name='user_cd' value='' />
				<input type='hidden' id='group_cd' 	name='group_cd' value='' />
				
			</form>
			<form id="f_3" name="f_3" method="post" onsubmit="return false;" >
				
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_ins_3' >저장</span>
					<span id='btn_del_3' >삭제</span>
					<span id='btn_udt_3' 	style='display:none'>수정</span>
					<span id='btn_cancel_3' style='display:none'>취소</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순 번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'user_id',id:'user_id',name:'아이디',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'이 름',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'dept_nm',id:'dept_nm',name:'부 서',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'duty_nm',id:'duty_nm',name:'직 책',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'user_gb',id:'user_gb',name:'권 한',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'udt_dir',id:'udt_dir',name:'파일전송 경로',width:250,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   			
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'duty_cd',id:'duty_cd',name:'duty_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_pw',id:'user_pw',name:'user_pw',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'dept_cd',id:'dept_cd',name:'dept_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll : false
	};
	
	var gridObj2 = {
		id : "<%=gridId2 %>"
		,colModel:[
			{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순 번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'user_id',id:'user_id',name:'아이디',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'이 름',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'dept_nm',id:'dept_nm',name:'부 서',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'duty_nm',id:'duty_nm',name:'직 책',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'user_gb',id:'user_gb',name:'권 한',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   			
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'duty_cd',id:'duty_cd',name:'duty_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_pw',id:'user_pw',name:'user_pw',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'dept_cd',id:'dept_cd',name:'dept_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll : false
	};
	
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset(); 
		
		var icons = null; 
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<input type='text' id='s_value' name='s_value' style='width:100px;' />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";	
		icons += "검색구분 :  <select id='s_combo' name='s_combo' ><option value='total'>:: 전체 ::</option>";
		icons += "<option value='id' > 아이디 </option>";
		icons += "<option value='name' > 이름 </option>";
		icons += "</select>"; 
		icons += "</div>"; 
		$('#t_<%=gridId %>').append(icons); 
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId2 %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<input type='text' id='s_value' name='s_value' style='width:100px;' />";
		icons += "</div>";
		$('#t_<%=gridId2 %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";	
		icons += "검색구분 :  <select id='s_combo' name='s_combo' ><option value='total'>:: 전체 ::</option>";
		icons += "<option value='id' > 아이디 </option>";
		icons += "<option value='name' > 이름 </option>";
		icons += "</select>"; 
		icons += "</div>"; 
		$('#t_<%=gridId2 %>').append(icons); 
		
		$('#f_s #icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getUserList();
		});
		
		$('#f_s2 #icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getUserListTotal();
		});
		
		$('#f_s #s_value').bind('keypress',function(e){
			if(e.keyCode==13) {
				getUserList();
			}
		});
		
		$('#f_s2 #s_value').bind('keypress',function(e){
			if(e.keyCode==13) {
				getUserListTotal();
			}
		});
		
		$( "#btn_del, #btn_add" ).show();

		viewGridChk_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');
		viewGridChk_1(gridObj2,'ly_'+gridObj2.id,{enableColumnReorder:true},'AUTO');
		
		getUserList();
		getUserListTotal();
		
		$( "#btn_del" ).button().unbind('click').click(function(){
			goPrc('group_del', document.f_1, gridObj);
		});
		
		$( "#btn_add" ).button().unbind('click').click(function(){
			goPrc('group_udt', document.f_2, gridObj2);
		});
	});
	
	function goSearch(group_cd, group_nm, group_desc){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		<%-- f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; --%>
		f_s.action = '<%=sContextPath %>/works.do?pop_if=P21&c=popUserAg&group_cd='+ group_cd +'&group_nm='+ group_nm +'&group_desc='+ group_desc;
		f_s.submit();
	}
	
	function goPrc(flag, frm, obj){
		
		var aSelRow = new Array;
		
		var user_cds	= "";
		var user_nms	= "";
		
		aSelRow = $('#'+obj.id).data('grid').getSelectedRows();
		if(aSelRow.length>0){
			for(var j=0;j<aSelRow.length;j++){
				user_cds += getCellValue(obj,aSelRow[j],'user_cd');
				user_cds += ",";
				user_nms += getCellValue(obj,aSelRow[j],'user_nm');
				user_nms += ",";
			}
		}
		
		frm.flag.value		= flag;
		frm.c_cd.value		= user_cds;
		frm.user_nms.value	= user_nms;
		
		try{viewProgBar(true);}catch(e){}
		
		frm.target = prcFrameId;
		frm.action = "<%=sContextPath %>/works.do?c=popUserAg_p"; 
		frm.submit();
		
	}
	
	function getUserList(){
		$('#ly_total_cnt').html('');
		try{viewProgBar(true);}catch(e){}
		let group_cd = '<%=group_cd%>';
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userListTotal&group_cd='+ group_cd;
		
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
						
						 for(var j = 0; j < rowsObj.length; j++) {
							<% String[] GbArr = CommonUtil.getMessage("USER.GB").split(","); 
							for(int j2 = 0; j2 < GbArr.length; j2++ ) {
							%>
								if(rowsObj[j].user_gb == '<%=GbArr[j2]%>') {
									rowsObj[j].user_gb = '<%=CommonUtil.getMessage("USER.GB." + GbArr[j2])%>';
								}
							<%}%>
						}
						 
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						
						//컬럼 자동 조정 기능
						$('body').resizeAllColumns(); 
					});
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getUserListTotal(){
		$('#ly_total_cnt2').html('');
		try{viewProgBar(true);}catch(e){}
		let group_cd = '<%=group_cd%>';
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userListTotal&group_cd_not='+ group_cd;
		
		var xhr = new XHRHandler( url, f_s2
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
						for(var j = 0; j < rowsObj.length; j++) {
						<% 
							GbArr = CommonUtil.getMessage("USER.GB").split(","); 
							for(int j2 = 0; j2 < GbArr.length; j2++ ) {
						%>
								if(rowsObj[j].user_gb == '<%=GbArr[j2]%>') {
									rowsObj[j].user_gb = '<%=CommonUtil.getMessage("USER.GB." + GbArr[j2])%>';
								}
						<%	}%>
						}
						 
						$('#ly_total_cnt2').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
						
						gridObj2.rows = rowsObj;
						setGridRows(gridObj2);
						
						//컬럼 자동 조정 기능
						$('body').resizeAllColumns(); 
					});
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	//파일전송 경로 편집
	function udt_dir(user_cd, group_cd){
		var headerObj = new Array();
		headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_dir_nm' name='dir_nm' style='width:100%;' class='cl_ins' placeholder='저장시 경로 마지막에 \*가(이) 자동으로 붙습니다.' ></div>",id_s:'dir_nm',id_e:'dir_nm'});
		
		var gridObj_a = {
				id : "g_addDir" 
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'dir_nm',id:'dir_nm',name:'파일전송 경로',width:300,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				   	
					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'} 
					,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					,{formatter:gridCellNoneFormatter,field:'group_user_dir_cd',id:'group_user_dir_cd',name:'group_user_dir_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				]
				,rows:[]
				,vscroll:false
				,colspan:headerObj
			};
			
		$('#'+gridObj_a.id).width(300); 
		viewGrid_1(gridObj_a,"ly_"+gridObj_a.id,{enableColumnReorder:true},'AUTO');
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=user_group_dirList&group_cd='+ group_cd +'&user_cd='+ user_cd;
		
		<%-- var url = '<%=sContextPath %>/common.do?c=cData&itemGb=server_dirList&group_cd='+group_cd; --%>
		
		var xhr = new XHRHandler( url, f_3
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
							 
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
						
						}
						gridObj_a.rows = rowsObj;
						setGridRows(gridObj_a);
					});
					
					$( "#btn_del_3" ).show();
					$( "#btn_ins_3" ).show();
					$( "#btn_cancel_3" ).hide();
					$( "#btn_udt_3" ).hide();
					
					try{viewProgBar(false);}catch(e){}
					//저장된 허용계정 체크
					/* getJobOwners(hostname, gridObj_a); */
				}
		, null );
		
		xhr.sendRequest();
		
		initIme(); 
		
		dlPop01('dl_addDir','파일전송 경로(편집)',500,400,false);
		
		//저장버튼
		$( "#btn_ins_3" ).button().unbind('click').click(function(){
			var input_dir = $('#i_dir_nm').val();
			var last_check = input_dir.charAt(input_dir.length-1);
			
			if( isNullInput($('#i_dir_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[경로]","") %>') ) return false;
			
			if("*" == last_check){
				goPrc_dir('ins_user_group', user_cd, group_cd);
			}else{
				$('#i_dir_nm').val(input_dir+"*");
				goPrc_dir('ins_user_group', user_cd, group_cd);
			}
		});
		 
		//삭제버튼
		$( "#btn_del_3" ).button().unbind('click').click(function(){
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj_a.id).data('grid').getSelectedRows();
			
			if(aSelRow.length>0){
				
				var aHtml = [];
				
				aHtml.push("<input type='hidden' name='group_cd' 		value='"+getCellValue(gridObj_a,aSelRow[0],'group_cd')+"'  />");
				aHtml.push("<input type='hidden' name='user_cd' 		value='"+getCellValue(gridObj_a,aSelRow[0],'user_cd')+"'  />");
				for(var i=0;i<aSelRow.length;i++){
					var sTmp = ""; 
						
					aHtml.push("<input type='hidden' name='dir_nm' 			value='"+getCellValue(gridObj_a,aSelRow[i],'dir_nm')+"'  />");
					aHtml.push("<input type='hidden' name='group_user_dir_cd' 	value='"+getCellValue(gridObj_a,aSelRow[i],'group_user_dir_cd')+"'  />");
				}
				$('#hid_inputs_3').html(aHtml.join(''));
				
				if(confirm('<%=CommonUtil.getMessage("DEBUG.07") %>')) goPrc_dir('del_user_group', " ");
				
			}else{
				alert('<%=CommonUtil.getMessage("ERROR.25") %>');
				return false;
			}
			
		});
		
		// 더블클릭으로 수정
		$('#'+gridObj_a.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj_a.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			if(gridObj_a.udtIdx==cell.row) return false;
			
			clearGridSelected(gridObj_a);
			setGridSelectedRow(gridObj_a,cell.row);
			
			gridObj_a.udtIdx 		= cell.row;
			gridObj_a.udt_row_org = $.extend(true,{},gridObj_a.rows[gridObj_a.udtIdx]);
			
			var grid_idx 		= getCellValue(gridObj_a,gridObj_a.udtIdx,'grid_idx');
			var dir_nm 			= getCellValue(gridObj_a,gridObj_a.udtIdx,'dir_nm');
			var group_cd 		= getCellValue(gridObj_a,gridObj_a.udtIdx,'group_cd');
			var user_cd 		= getCellValue(gridObj_a,gridObj_a.udtIdx,'user_cd');
			var group_user_dir_cd 	= getCellValue(gridObj_a,gridObj_a.udtIdx,'group_user_dir_cd');
			
			setCellValue(gridObj_a,gridObj_a.udtIdx,'user_cd',"<div class='gridInput_area' ><input type='text' id='user_cd"+grid_idx+"' name='user_cd' class='ime_disabled' style='width:100%;' /></div>");
			setCellValue(gridObj_a,gridObj_a.udtIdx,'dir_nm',"<div class='gridInput_area' ><input type='text' id='dir_nm"+grid_idx+"' name='dir_nm' class='ime_disabled' style='width:100%;' /></div>");
			setCellValue(gridObj_a,gridObj_a.udtIdx,'group_cd',"<div class='gridInput_area' ><input type='text' id='group_cd"+grid_idx+"' name='group_cd' class='ime_disabled' style='width:100%;' /></div>");
			setCellValue(gridObj_a,gridObj_a.udtIdx,'group_user_dir_cd',"<div class='gridInput_area' ><input type='text' id='group_user_dir_cd"+grid_idx+"' name='group_user_dir_cd' class='ime_disabled' style='width:100%;' /></div>");
			
			setCellValueRowEnd(gridObj_a,gridObj_a.udtIdx);
			
			$('#dir_nm'+grid_idx).val(dir_nm);
			$('#group_user_dir_cd').val(group_user_dir_cd);
			
			console.log(grid_idx);
			
			$('.cl_ins').prop('disabled',true);
			initIme();
			
			$( "#btn_del_3" ).hide();
			$( "#btn_ins_3" ).hide();
			$( "#btn_cancel_3" ).show();
			$( "#btn_udt_3" ).show();
			
			gridObj_a.sortOff='Y';
		
			
			//수정버튼
			$( "#btn_udt_3" ).button().unbind('click').click(function(){
				$('#hid_inputs_3').empty();
				
				var udt_dir_nm = $('#dir_nm'+grid_idx).val(); 
	 			$('#dir_nm').val(udt_dir_nm); 
				
				var input_dir = $('#dir_nm').val();
				var last_check = input_dir.charAt(input_dir.length-1);
				
				if( isNullInput($('#dir_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[경로]","") %>') ) return false;
				
				if("*" == last_check){
					goPrc_dir('udt_user_group', user_cd, group_cd);
				}else{
					input_dir += "*";
					$('#dir_nm').val(input_dir);
					goPrc_dir('udt_user_group', user_cd, group_cd);
				}
			}); 
		});
		
		//취소버튼
		$( "#btn_cancel_3" ).button().unbind('click').click(function(){
			clearModify_dir();
		});
		
		//다른곳 클릭시 취소
		$('#'+gridObj_a.id).data('grid').onSelectedRowsChanged.subscribe(function (e, args) {
			if(gridObj_a.udtIdx > -1){
				var aSelRow = new Array;
				aSelRow = $('#'+gridObj_a.id).data('grid').getSelectedRows();
				for(var i=0;i<aSelRow.length;i++){
					if(gridObj_a.udtIdx!=aSelRow[i]){
						clearModify_dir();
						return false;
					}
				}
			}
		});
		
		function clearModify_dir(){
			var idx = gridObj_a.udtIdx;
			if(idx>-1){
				gridObj_a.rows[idx] = $.extend(true,{},gridObj_a.udt_row_org);
				setGridRow(gridObj_a,idx,gridObj_a.rows[idx]);
			}
			
			initBtn_dir();
		}
		
		function initBtn_dir(){
			gridObj_a.udtIdx = -1;
			gridObj_a.udt_row_org = {};
			
			$( "#btn_ins_3" ).show();
			$( "#btn_del_3" ).show();
			$( "#btn_cancel_3" ).hide();
			$( "#btn_udt_3" ).hide();
			
			$('.cl_ins').prop('disabled',false);
			
			gridObj_a.sortOff='N';
		}
		
		$('.cl_ins').focusin(function(e){
			clearGridSelected(gridObj_a);
			
			initBtn_dir();
		});
	}
	
	function goPrc_dir(flag, user_cd, group_cd){
		var f = null;
		if('ins_user_group'==flag){
			f = document.f_23;
			f.user_cd.value = user_cd;
			f.group_cd.value = group_cd;
		}else if('udt_user_group'==flag){
			f = document.f_25;
			f.user_cd.value = user_cd;
			f.group_cd.value = group_cd;
		}else{
			f = document.f_24;
		}

		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=a0304_p&dir=dir_user_group&flag="+flag;   
		f.submit();
	}
	<%-- 
	function getUserLoginListOld(user_cd, user_id){
		$('#ly_total_cnt').html('');
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userListTotal';
		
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
							
							$.each(rowsObj, function(i){
	 							var user_nm 	= rowsObj[i].user_nm;
 								var user_cd 	= rowsObj[i].user_cd;
 								var group_cd 	= rowsObj[i].group_cd;
 								var group_desc 	= rowsObj[i].group_desc;
 								var dept_cd		= rowsObj[i].dept_cd;
 								var duty_cd		= rowsObj[i].duty_cd;
 								var user_id 	= rowsObj[i].user_id;
 								var user_pw 	= rowsObj[i].user_pw;
 								var user_gb 	= rowsObj[i].user_gb;
 								
							});   
						}
						
						 for(var j = 0; j < rowsObj.length; j++) {
							<% String[] GbArr = CommonUtil.getMessage("USER.GB").split(","); 
							for(int j2 = 0; j2 < GbArr.length; j2++ ) {
							%>
								if(rowsObj[j].user_gb == '<%=GbArr[j2]%>') {
									rowsObj[j].user_gb = '<%=CommonUtil.getMessage("USER.GB." + GbArr[j2])%>';
								}
							<%}%>
						}
						 
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						
						체크박스 체크상태로 보여주는 로직 추가
						var len = $('#'+gridObj.id).data('dataView').getLength();
						
						var rowIdxs = []; 
						var grid = $('#'+gridObj.id).data('grid');
						for(var i=0;i<len;i++){
							var chk_group_cd 	= getCellValue(gridObj,i,'group_cd'); 
							
							if(chk_group_cd == '<%=group_cd%>'){
								rowIdxs.push(i);
								grid.getDataItem(i).chkBox = true;
								$(grid.getCellNode(i,grid.getColumnIndex("_checkbox_selector"))).find(':checkbox').prop('checked',true);
							} 
						}
						setGridSelectedRows(gridObj,rowIdxs);
						체크박스 체크상태로 보여주는 로직 추가						
						
						//컬럼 자동 조정 기능
						$('body').resizeAllColumns(); 
					});
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	} --%>

</script>

