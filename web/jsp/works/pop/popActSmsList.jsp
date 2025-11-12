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
	
	String s_doc_cd = CommonUtil.isNull(paramMap.get("s_doc_cd"));
	
	System.out.println("s_doc_cd : " + s_doc_cd);
%>
<form id="f_s" name="f_s" method="post" onsubmit="return false;" >
	<input type="hidden" id="s_doc_cd" name="s_doc_cd" value='<%=s_doc_cd %>' />
</form>
<form id="f_user" name="f_user" method="post" onsubmit="return false;" >
	<input type="hidden" id="msg" name="msg" />
	<div id='hid_inputs' style='display:none;'></div>
</form>

<form id="f_order" name="f_order" method="post" onsubmit="return false;" >
	<input type='hidden' name='order_ymd' value='<%=order_ymd %>' />
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr >
		<td id='td_flow' style='vertical-align:top;'>
			<div id='ly_flow'>
				<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<%
					String f_id = "01";
					String f_nm = "SMS 발송";  
				%>
				<input type='hidden' name='fl_id' value='<%=f_id %>' />
				<table style='width:100%;height:100%;border:1px solid #dddddd;'>
					<tr style='height:10px;'>
						<td style='vertical-align:top;' colspan='3'>
							<h4  class="ui-widget-header ui-corner-all"  >
								<div id='t_flow' class='title_area' >
									<span id='btn_sms_send' style='float:right;' >SMS 발송</span>
								</div>
							</h4>
						</td>
					</tr>
					<tr >
						<td id='ly_g_grp<%=f_id %>' style='vertical-align:top;width:340px;height:150px;padding:0px 0px 5px 5px;'>
							<div id="g_grp<%=f_id %>" class="ui-widget-header ui-corner-all" ></div>
						</td>
					</tr>
					<tr >
					
						<td style='vertical-align:top;padding-left:5px;'>
							<textarea id='fl_msg<%=f_id %>' name='fl_msg' wrap='off' style='width:100%;height:50px;' placeholder="발송 할 메세지를 입력하세요."></textarea>
						</td>
						
					</tr>
				</table>
				</form>
			</div>
		</td>
		<td style='vertical-align:top;width:2px;' > </td>
		<td style='vertical-align:top;width:330px;' >

<table class='sub_table' style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<div id='t_user' class='title_area' >
					
				</div>
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_g_grp' style='vertical-align:top;'>
			<div id="g_grp" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
</table>		
		
		</td>
	</tr>
</table>

<ul id="ly_ContextMenu_00" style='width:100px;position:absolute;z-index:2999;display:none;'>
		<li id='contextMenu_00_<%=f_id %>' ><a href="#">추가</a></li>
</ul>

<%for(int i=0;i<aGb.length;i++){
	//String f_id = aGb[i];
	//String f_nm =  CommonUtil.getMessage("DRFLOW.GB."+aGb[i]);
%>
<ul id="ly_ContextMenu_<%=f_id %>" style='width:100px;position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_<%=f_id %>_01' ><a href="#">제거</a></li>
</ul>
<%} %>


<script>
var mGridFlUser = new Map();
	mGridFlUser.put('01',{
		id : "g_grp01"
		,colModel:[
			{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'No',width:30,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'group_nm',id:'group_nm',name:'그룹명',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'group_desc',id:'group_desc',name:'그룹정보',width:170,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	
	   	]
		,rows:[]
	});
	
	
	var gridObj_u = {
		id : "g_grp"
		,colModel:[
			{formatter:gridCellNoneFormatter,field:'group_nm',id:'group_nm',name:'그룹명',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'group_desc',id:'group_desc',name:'그룹정보',width:170,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
		
		var keys = mGridFlUser.keys();
		for(var i=0;i<keys.length;i++){
			var key = keys[i];
			
			viewGrid_1(mGridFlUser.get(key),"ly_"+mGridFlUser.get(key).id);
			
			
		}
		
		
		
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
		
		$( "#btn_sms_send" ).button().unbind('click').click(function(){
			//top.popApprSmsList(doc_cd);
			goPrcGrpMsg();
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
						//$('#hid_inputs').empty();
						Loop1 : for(var i=0;i<aSelRow.length;i++){
							if(mGridFlUser.get(fl_id).rows.length > 0){
								
								Loop2 : for(var j=0;j<mGridFlUser.get(fl_id).rows.length;j++){
									
									if(getCellValue(mGridFlUser.get(fl_id),j,'group_cd') == getCellValue(gridObj_u,aSelRow[i],'group_cd')){
										/* alert("중복되는 인원이 있습니다.");
										clearGridSelected(mGridFlUser.get(fl_id));
										clearGridSelected(gridObj_u); */
										continue Loop1;
									} 
								}
							}
							var sTmp = ""; 
							
							sTmp ="<input type='text' name='group_cd' value='"+getCellValue(gridObj_u,aSelRow[i],'group_cd')+"'  />";
							$('#hid_inputs').append(sTmp);
							
							var selGridObj =  {  'grid_idx':mGridFlUser.get(fl_id).rows.length,
									'group_cd':getCellValue(gridObj_u,aSelRow[i],'group_cd'),
									 'group_nm':getCellValue(gridObj_u,aSelRow[i],'group_nm'),
									 'group_desc':getCellValue(gridObj_u,aSelRow[i],'group_desc')
							};
							
							addGridRow(mGridFlUser.get(fl_id),selGridObj);
							
						}
						setGridRows(mGridFlUser.get(fl_id));
						clearGridSelected(mGridFlUser.get(fl_id));
						clearGridSelected(gridObj_u);
						//goPrcUser('ins_user',fl_id);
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
						var grid_idxs = [];
						for(var i=0;i<aSelRow.length;i++){
							grid_idxs.push(getCellValue(mGridFlUser.get(fl_id),aSelRow[i],'grid_idx'));
						}
						$('#hid_inputs').empty();
						
						for(var k=0;k<grid_idxs.length;k++){
							
							delGridRowGridIdx(mGridFlUser.get(fl_id),grid_idxs[k]);
						}
						for(var j=0;j<mGridFlUser.get(fl_id).rows.length;j++){
							var sTmp = ""; 
							sTmp ="<input type='text' name='group_cd' value='"+getCellValue(mGridFlUser.get(fl_id),j,'group_cd')+"'  />";
							$('#hid_inputs').append(sTmp);
							
							
						}
						setGridRows(mGridFlUser.get(fl_id));
						clearGridSelected(mGridFlUser.get(fl_id));
						clearGridSelected(gridObj_u);
						
						setGridSelectedRowsAll(mGridFlUser.get(fl_id));
						
						var aSelRow2 = new Array;
						aSelRow2 = $('#'+mGridFlUser.get(fl_id).id).data('grid').getSelectedRows();
						var rowsObj = new Array();
						if(aSelRow2.length>0){
							
							for(var l=0;l<aSelRow2.length;l++){
								
								rowsObj.push({  'grid_idx':l,
									'group_cd':getCellValue(mGridFlUser.get(fl_id),aSelRow2[l],'group_cd'),
									 'group_nm':getCellValue(mGridFlUser.get(fl_id),aSelRow2[l],'group_nm'),
									 'group_desc':getCellValue(mGridFlUser.get(fl_id),aSelRow2[l],'group_desc')
								});
								
							}
							
						}
						mGridFlUser.get(fl_id).rows = rowsObj;
						setGridRows(mGridFlUser.get(fl_id));
						clearGridSelected(mGridFlUser.get(fl_id));
						clearGridSelected(gridObj_u);
						//goPrcUser('del_user',fl_id);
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
		/* var keys = mGridFlUser.keys();
		for(var i=0;i<keys.length;i++){
			var key = keys[i];
			
			getDrFolwDef(key);
			getUserList_fl(key);
		} */
		
		getGrpList();
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrcGrpMsg(){
		
		if(mGridFlUser.get("01").rows.length == 0){
			alert("발송 할 그룹을 추가해주세요.");
			return;
		}
		
		if(document.f_1.fl_msg.value == ""){
			alert("발송 할 메세지를 작성해주세요.");
			return;
		}
		var f = document.f_user;
		f.msg.value = document.f_1.fl_msg.value;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=prcGrpMsg"; 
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
	
	function getGrpList(){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=groupList';
		
		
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
								var group_cd = $(this).find('group_cd').text();
								var group_nm = $(this).find('group_nm').text();
								var group_desc = $(this).find('group_desc').text();
								
								rowsObj.push({
									'grid_idx':i
									,'group_cd':group_cd
									,'group_nm':group_nm
									,'group_desc':group_desc
								});
							});
							
							/* items.find('item').each(function(i){
								var user_cd = $(this).find('user_cd').text();
								
								var dept_nm = $(this).find('dept_nm').text();
								var user_nm = $(this).find('user_nm').text();
								var gb = $(this).find('gb').text();
								
								var user_info = "["+dept_nm+"] "+user_nm
								
								rowsObj.push({
									'grid_idx':i
									
									,'user_cd':user_cd
									,'user_info':user_info
									,'gb':gb
								});
							}); */
						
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
						
						/* var items = $(this).find('items');
						
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
						}
						
						var obj = mGridFlUser.get(fl_id);
						obj.rows = rowsObj;
						setGridRows(obj); */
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
	
</script>

