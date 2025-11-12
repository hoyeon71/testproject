<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	List<CommonBean> deptList = CommonUtil.getDeptList();
	
	aGb = CommonUtil.getMessage("DRFLOW.GB").split(",");
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String order_ymd = CommonUtil.getCurOrderYmd(new_day_h);
%>

<form id="f_user" name="f_user" method="post" onsubmit="return false;" >
	<div id='hid_inputs' style='display:none;'></div>
</form>

<form id="f_order" name="f_order" method="post" onsubmit="return false;" >
	<input type='hidden' name='order_ymd' value='<%=order_ymd %>' />
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;' colspan='3'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<div  id='t_flow' class='title_area' >
						<span><%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.22.GB.2201") %></span>
					</div>
				</form>	
			</h4>
		</td>
	</tr>
	<tr >
		<td id='td_flow' style='vertical-align:top;'>
			<div id='ly_flow' style='overflow-y:scroll'>
				<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<%
				for(int i=0;i<aGb.length;i++){
					String f_id = aGb[i];
					String f_nm =  CommonUtil.getMessage("DRFLOW.GB."+aGb[i]);
				%>
				<input type='hidden' name='fl_id' value='<%=f_id %>' />
				<table style='width:100%;height:150px;border:1px solid #dddddd;'>
					<tr style='height:10px;'>
						<td style='vertical-align:top;' colspan='3'>
							<h4  class="ui-widget-header ui-corner-all"  >
								<div id='t_flow<%=f_id %>' class='title_area' >
									<%=f_id %>. <%=f_nm %>
								</div>
							</h4>
						</td>
					</tr>
					<tr >
						<td style='height:25px;width:220px;padding-left:10px;'><b>설명</b></td>
						<td style='padding-left:10px;'><b>전달 메세지</b></td>
						<td id='ly_g_user<%=f_id %>' style='vertical-align:top;width:230px;padding:0px 0px 5px 5px;' rowspan='2'>
							<div id="g_user<%=f_id %>" class="ui-widget-header ui-corner-all" ></div>
						</td>
					</tr>
					<tr >
						<td style='vertical-align:top;width:200px;padding-left:5px;'>
							<textarea id='fl_desc<%=f_id %>' name='fl_desc' wrap='off' style='width:100%;height:90px;'></textarea>
						</td>
						<td style='vertical-align:top;padding-left:5px;'>
							<textarea id='fl_msg<%=f_id %>' name='fl_msg' wrap='off' style='width:100%;height:90px;'></textarea>
						</td>
						
					</tr>
				</table>
				<%} %>
				</form>
			</div>
		</td>
		<td style='vertical-align:top;width:2px;' > </td>
		<td style='vertical-align:top;width:200px;' >

<table class='sub_table' style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<div id='t_user' class='title_area' >
					<select id='s_dept_cd' style='width:95%;' onchange="getUserList(this.value);" >
						<option value=''>::전체::</option>
						<%
						for(int i=0;i<deptList.size();i++){
							CommonBean bean = deptList.get(i);
							out.println("<option value='"+bean.getDept_cd()+"'>"+bean.getDept_nm()+"</option>");
						}
						%>
					</select>
				</div>
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_g_user' style='vertical-align:top;'>
			<div id="g_user" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
</table>		
		
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;' colspan='3'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					
					<div style='float:left;'>
						기준일 : <%=order_ymd %>
					</div>
					
					<span id='btn_ins' style='display:none'>저장</span>
					<span id='btn_order' style='display:none'>생성</span>
					
				</div>
			</h4>
		</td>
	</tr>
</table>

<ul id="ly_ContextMenu_00" style='width:100px;position:absolute;z-index:2999;display:none;'>
	<%for(int i=0;i<aGb.length;i++){
		String f_id = aGb[i];
		String f_nm =  CommonUtil.getMessage("DRFLOW.GB."+aGb[i]);
	%>
		<li id='contextMenu_00_<%=f_id %>' ><a href="#">[<%=f_nm %>] 추가</a></li>
	<%} %>
</ul>

<%for(int i=0;i<aGb.length;i++){
	String f_id = aGb[i];
	String f_nm =  CommonUtil.getMessage("DRFLOW.GB."+aGb[i]);
%>
<ul id="ly_ContextMenu_<%=f_id %>" style='width:100px;position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_<%=f_id %>_01' ><a href="#">제거</a></li>
</ul>
<%} %>


<script>
var mGridFlUser = new Map();
<%for(int i=0;i<aGb.length;i++){%>
	mGridFlUser.put('<%=aGb[i] %>',{
		id : "g_user<%=aGb[i] %>"
		,colModel:[
			{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'No',width:30,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'user_info',id:'user_info',name:'전달대상',width:170,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'fl_id',id:'fl_id',name:'fl_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	
	   	]
		,rows:[]
	});
	
<%}%>
	
	var gridObj_u = {
		id : "g_user"
		,colModel:[
	   		{formatter:gridCellNoneFormatter,field:'user_info',id:'user_info',name:'전달대상선택',width:170,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
		var keys = mGridFlUser.keys();
		for(var i=0;i<keys.length;i++){
			var key = keys[i];
			
			viewGrid_1(mGridFlUser.get(key),"ly_"+mGridFlUser.get(key).id);
			
			
		}
		
		var bind_v = "<div style='font-weight:bold;font-size:14px;padding:0 0 5px 0;'>[Bind Variable]</div>";
		bind_v+= "<div><a href='#'><div style='float:left;width:80px;' onmouseover=&quot;$(this).data('f',$(':focus'));&quot; onclick='insBind(this);' >$TIME$</div></a><div style='float:right;width:50px;'>시:분</div><div style='clear:both;'/></div>";
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='btn_bind_v' title=\""+bind_v+"\" style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_flow').append(icons);
		$('#btn_bind_v').button({icons:{primary:'ui-icon-help'},text:false});
		
		viewGrid_1(gridObj_u,"ly_"+gridObj_u.id);
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_00').hide();
			for(var i=0;i<keys.length;i++){
				var key = keys[i];
				
				$('#ly_ContextMenu_'+key).hide();
			}
			
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			
		}).contextmenu(function(e){
			
		});
		
		var resizeBody = function(){
			$('#ly_flow').height(0);
			setTimeout(function(){
				$('#ly_flow').height($('#td_flow').height());
			}, 350);
		};
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();
		
		$( "#btn_ins" ).show().button().unbind('click').click(function(){
			var bErr = false;
			$("[name='fl_id']").each(function(i){
				if( isNullInput($("[name='fl_desc']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[설명]","") %>') ){
					bErr = true;
					return false;
				}else if( isNullInput($("[name='fl_msg']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[메세지]","") %>') ){
					bErr = true;
					return false;
				}
			});
			
			if(!bErr){
				goPrc('ins');
			}
		});
		
		$( "#btn_order" ).show().button().unbind('click').click(function(){
			if(confirm('해당기준일에 생성합니다. 전송전 데이터는 초기화됩니다.\n실행하시겠습니까? (*저장완료 후 실행하세요.)')) goPrcOrder('fl_order');
		});
		
		$('#'+gridObj_u.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			for(var i=0;i<keys.length;i++){
				var key = keys[i];
				$('#contextMenu_00_'+key).data('fl_id',key);
				$('#contextMenu_00_'+key).removeClass('ui-state-disabled').unbind('click').click(function(){
					var fl_id = $(this).data('fl_id');
					var aSelRow = new Array;
					aSelRow = $('#'+gridObj_u.id).data('grid').getSelectedRows();
					if(aSelRow.length>0){
						$('#hid_inputs').empty();
						for(var i=0;i<aSelRow.length;i++){
							var sTmp = ""; 
								
							sTmp ="<input type='hidden' name='user_cd' value='"+getCellValue(gridObj_u,aSelRow[i],'user_cd')+"'  />";
							$('#hid_inputs').append(sTmp);
							
						}
						
						goPrcUser('ins_user',fl_id);
					}else{
						alert('<%=CommonUtil.getMessage("ERROR.25") %>');
						return false;
					}
					
				});
				
			}
			
			$( "#ly_ContextMenu_00" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		for(var i=0;i<keys.length;i++){
			var key = keys[i];
			$('#'+mGridFlUser.get(key).id).data('fl_id',key);
			$('#'+mGridFlUser.get(key).id).data('grid').onContextMenu.subscribe(function (e,args) {
				e.preventDefault();
				
				var fl_id = $('#'+$(args.grid.getContainerNode()).attr('id')).data('fl_id');
				$('#contextMenu_'+fl_id+'_01').removeClass('ui-state-disabled').unbind('click').click(function(){
					var aSelRow = new Array;
					aSelRow = $('#'+mGridFlUser.get(fl_id).id).data('grid').getSelectedRows();
					if(aSelRow.length>0){
						
						$('#hid_inputs').empty();
						for(var i=0;i<aSelRow.length;i++){
							var sTmp = ""; 
								
							sTmp ="<input type='hidden' name='user_cd' value='"+getCellValue(mGridFlUser.get(fl_id),aSelRow[i],'user_cd')+"'  />";
							$('#hid_inputs').append(sTmp);
							
						}
						goPrcUser('del_user',fl_id);
					}else{
						alert('<%=CommonUtil.getMessage("ERROR.25") %>');
						return false;
					}
					
				});
				
				$( "#ly_ContextMenu_"+fl_id ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
			});
			
		}
		
		getLoad();
		initIme();
	});
	
	function getLoad(){
		var keys = mGridFlUser.keys();
		for(var i=0;i<keys.length;i++){
			var key = keys[i];
			
			getDrFolwDef(key);
			getUserList_fl(key);
		}
		
		getUserList();
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrcUser(flag,fl_id){
		var f = document.f_user;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=a2201_p&flag="+flag+"&fl_id="+fl_id; 
		f.submit();
	}
	
	function goPrcOrder(flag){
		
		var f = document.f_order;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=a2201_p&flag="+flag; 
		f.submit();
	}
	
	function goPrc(flag){
		
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=a2201_p&flag="+flag; 
		f.submit();
	}
	
	function getUserList(dept_cd){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userList';
		if(dept_cd!=null && dept_cd.length>0){
			url+='&s_dept_cd='+dept_cd;	
		}
		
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
								var user_cd = $(this).find('user_cd').text();
								
								var dept_nm = $(this).find('dept_nm').text();
								var user_nm = $(this).find('user_nm').text();
								
								var user_info = "["+dept_nm+"] "+user_nm
								
								rowsObj.push({
									'grid_idx':i
									
									,'user_cd':user_cd
									,'user_info':user_info
								});
							});
						
						}
						
						gridObj_u.rows = rowsObj;
						setGridRows(gridObj_u);
						
					});
						
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getUserList_fl(fl_id){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=drFlowDefUserList';
		url+='&s_fl_id='+fl_id;	
		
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
						
						var obj = mGridFlUser.get(fl_id);
						obj.rows = rowsObj;
						setGridRows(obj);
					});
						
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDrFolwDef(fl_id){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=drFlowDefList';
		url+='&s_fl_id='+fl_id;	
		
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
							
							$.each(rowsObj,function(idx,data){
								$('#fl_desc'+fl_id).val(toHtmlV(rowsObj[idx].fl_desc));
								$('#fl_msg'+fl_id).val(toHtmlV(rowsObj[idx].fl_msg));
							});
							
						}
						
					});
						
				}
		, null );
		
		xhr.sendRequest();
	}
	
	
	function insBind(obj){
		var f = $(obj).data('f');
		if(f!=null && f.is(":visible") && !f.hasClass("ime_readonly")
			&& (f.attr('name')=='fl_msg') ){
			f.insertAtCaret($(obj).text());
		}
	}
	$("#btn_bind_v").poshytip({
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
</script>

