<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId_1 = "g_"+c+"_1";
	String gridId_2 = "g_"+c+"_2";
	
	String aGb[] = null;
	
	int approval_fix = Integer.parseInt(CommonUtil.isNull(CommonUtil.getMessage("APPROVAL.FIX"),"0"));
	int approval_max = Integer.parseInt(CommonUtil.isNull(CommonUtil.getMessage("APPROVAL.ORDER")));
	
	String gb = CommonUtil.isNull(paramMap.get("gb"));
	String s_user_cd = "";
	if("A".equals(gb)){
		s_user_cd = "SYSTEM";
		approval_fix = 0;
		approval_max = Integer.parseInt(CommonUtil.isNull(CommonUtil.getMessage("APPROVAL.ORDER.A")));
	}else{
		s_user_cd = SS_USER_CD;
	}
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id=gb name='gb' value='<%=gb %>' />
	<input type='hidden' id='s_user_cd' name='s_user_cd' value='<%=s_user_cd %>' />
	
</form>


<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td style='vertical-align:top;width:400px;' >

<table class='sub_table'  style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<div id='<%=gridId_1 %>_title' class='title_area' >
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId_1 %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<div id='hid_inputs' style='display:none;'></div>
			
				<div id="<%=gridId_1 %>" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<%if(!"A".equals(gb)){ %>
					<span id='btn_add' style='display:none'>추가</span>
					<span id='btn_modify' style='display:none'>편집</span>
					<span id='btn_del' style='display:none'>삭제</span>
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>저장</span>
					<%} %>
				</div>
			</h4>
		</td>
	</tr>	
</table>		
		
		</td>
		<td style='vertical-align:top;width:5px;' >
			
		</td>
		<td style='vertical-align:top;' >

<table class='sub_table' style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<div id='<%=gridId_2 %>_title' class='title_area' >
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId_2 %>' style='vertical-align:top;' >
			<form id="f_2" name="f_2" method="post" onsubmit="return false;" >
				
				<input type='hidden' name='approval_line_cd'  />
				<input type='hidden' name='approval_seq'  />
				<input type='hidden' name='approval_user_cd'  />
			
				<div id="<%=gridId_2 %>" class="ui-widget-header ui-corner-all" ></div>
				
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<%if(!"A".equals(gb) && approval_fix>0){ %>
					<span id='btn_merge'>저장</span>
					<%} %>
				</div>
			</h4>
		</td>
	</tr>	
</table>		
		
		</td>
	</tr>
</table>


<div id="dl_addApprovalLineConf" style='overflow:hidden;display:none;padding:0;'>
	<form id="f_1_add" name="f_1_add" method="post" onsubmit="return false;">
		<div id="g_addApprovalLineConf" class="ui-widget-header ui-corner-all" style='width:300px;height:104px;'></div>
			
		<h5 class="ui-widget-header ui-corner-all" >
			<div align='right' class='btn_area_s' >
				<span id='btn_ins' >저장</span>
			</div>
		</h5>
	</form>
</div>

<script>
	var approval_fix = <%=approval_fix %>;
	var approval_max = <%=approval_max %>;
	
	var gridObj_1 = {
		id : "<%=gridId_1 %>"
		,colModel:[
	   		{formatter:gridCellNoneFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'approval_line_nm',id:'approval_line_nm',name:'결재선',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'approval_line_cd',id:'approval_line_cd',name:'approval_line_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll:false
	};
	var gridObj_2 = {
		id : "<%=gridId_2 %>"
		,colModel:[
			
	   		{formatter:gridCellNoneFormatter,field:'approval_order',id:'approval_order',name:'결재순서',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'approval_gb_nm',id:'approval_gb_nm',name:'결재구분',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'approval_user_nm',id:'approval_user_nm',name:'결재자',width:250,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'prc',id:'prc',name:'처리',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'approval_line_cd',id:'approval_line_cd',name:'approval_line_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'approval_seq',id:'approval_seq',name:'approval_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'approval_user_cd',id:'approval_user_cd',name:'approval_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'approval_gb',id:'approval_gb',name:'approval_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll:false
	};
	
	$(document).ready(function(){
		viewGrid_1(gridObj_1,"ly_"+gridObj_1.id);
		viewGrid_1(gridObj_2,"ly_"+gridObj_2.id);
		
		goSearch_1();
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goSearch_1(){
		$('#'+gridObj_1.id+'_title').html('<span>결재선</span>');
		
		$( "#btn_add" ).hide();
		$( "#btn_modify" ).hide();
		$( "#btn_del" ).hide();
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		
		getApprovalLineConfList();
	}
	
	function goSearch_2(approval_line_cd, approval_line_nm){
		$('#'+gridObj_2.id+'_title').text(approval_line_nm);
		
		getApprovalLineConfUserList(approval_line_cd);
	}
	
	function getApprovalLineConfList(){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=approvalLineConfList';
		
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
							items.find('item').each(function(i){
								var row_num = $(this).find('row_num').text();
								var approval_line_cd = $(this).find('approval_line_cd').text();
								var approval_line_nm = $(this).find('approval_line_nm').text();
								
								var sTmp = "<a href='#' ><span onclick=\"goSearch_2('"+approval_line_cd+"','"+approval_line_nm+"');\">"+approval_line_nm+"</span></a>";
								
								rowsObj.push({'grid_idx':i
												,'row_num':row_num
												,'approval_line_cd':approval_line_cd
												,'approval_line_nm':sTmp
											});
							});
						
						}
						gridObj_1.rows = rowsObj;
						setGridRows(gridObj_1);
						
						$( "#btn_add" ).show();
						if($('#'+gridObj_1.id).data('dataView').getLength()>0){
							$( "#btn_modify" ).show();
							$( "#btn_del" ).show();
						}else{
							$( "#btn_modify" ).hide();
							$( "#btn_del" ).hide();
						}
						
						$( "#btn_del" ).button().unbind('click').click(function(){
							var aSelRow = new Array;
							aSelRow = $('#'+gridObj_1.id).data('grid').getSelectedRows();
							
							if(aSelRow.length>0){
								$('#hid_inputs').empty();
								for(var i=0;i<aSelRow.length;i++){
									var sTmp = ""; 
										
									sTmp +="<input type='hidden' name='approval_line_cd' value='"+getCellValue(gridObj_1,aSelRow[i],'approval_line_cd')+"'  />";
									$('#hid_inputs').append(sTmp);
									
								}
								if(confirm('<%=CommonUtil.getMessage("DEBUG.07") %>')) goPrc('del');
							}else{
								alert('<%=CommonUtil.getMessage("ERROR.25") %>');
								return false;
							}
						});
						
						$( "#btn_modify" ).button().unbind('click').click(function(){
							$(this).hide();
							$( "#btn_del" ).hide();
							$( "#btn_add" ).hide();
							$( "#btn_cancel" ).show();
							$( "#btn_udt" ).show();
							
							var len = $('#'+gridObj_1.id).data('dataView').getLength();
							
							$('#hid_inputs').empty();
							for(var i=0;i<len;i++){
								var sTmp = ""; 
								
								sTmp ="<input type='hidden' id='approval_line_cd"+i+"' name='approval_line_cd' value='"+getCellValue(gridObj_1,i,'approval_line_cd')+"'  />";
								$('#hid_inputs').append(sTmp);
								
								sTmp = getCellValue(gridObj_1,i,'approval_line_nm');
								setCellValue(gridObj_1,i,'approval_line_nm',"<div class='gridInput_area' ><input type='text' name='approval_line_nm' value='"+sTmp+"' style='width:100%;' /></div>");
							}
							
							setCellValueRowsEnd(gridObj_1);
							initIme();
						});
						$( "#btn_cancel" ).button().unbind('click').click(function(){
							goSearch_1();
						});
						
						$( "#btn_udt" ).button().unbind('click').click(function(){
							var bErr = false;
							$("#f_1 [name='approval_line_nm']").each(function(i){
								if( isNullInput($("#f_1 [name='approval_line_nm']").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[결재선명]","") %>') ){
									bErr = true;
									return false;
								}
							});
							
							if(!bErr) goPrc('udt');
						});
						
						$( "#btn_add" ).button().unbind('click').click(function(){
							var gridObj_s = {
								id : "g_addApprovalLineConf"
								,colModel:[
							    	{formatter:gridCellNoneFormatter,field:'approval_line_nm',id:'approval_line_nm',name:'결재선',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
								   	
									,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							    ]
						
								,rows:[]
								,vscroll:false
							};
							
							viewGrid_1(gridObj_s,null);
							
							var rowsObj = new Array();
							rowsObj.push({
								grid_idx:0
								
								,approval_line_nm:"<div class='gridInput_area' ><input type='text' id='approval_line_nm' name='approval_line_nm' style='width:100%' /></div>"	
							});
							gridObj_s.rows = rowsObj;
							setGridRows(gridObj_s);
							
							initIme();
							
							dlPop01('dl_addApprovalLineConf','결재선생성',300,150,false);
							
							$( "#btn_ins" ).button().unbind('click').click(function(){
								
								if( isNullInput($('#f_1_add #approval_line_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[결재선명]","") %>') ) return false;
								
								goPrc('ins');
							});
						});
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getApprovalLineConfUserList(approval_line_cd){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=approvalLineConfUserList&s_approval_line_cd='+approval_line_cd;
		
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
						
						var inputApproval_order = "";
						inputApproval_order += "<div ><select id='approval_order' name='approval_order'  style='width:100%;'>";
						for(var i=0;i<approval_max;i++){
							inputApproval_order += "<option value='"+(i+1)+"'>"+(i+1)+"</option>";
						}
						inputApproval_order += "</select></div>";
						
						var inputApproval_gb = "";
						inputApproval_gb += "<div ><select id='approval_gb' name='approval_gb'  style='width:100%;'>";
						<%
							aGb = CommonUtil.getMessage("APPROVAL.GB").split(",");
							for(int i=0;i<aGb.length;i++){
								out.println("inputApproval_gb += \"<option value='"+aGb[i]+"'>"+CommonUtil.getMessage("APPROVAL.GB."+aGb[i])+"</option>\"");
							
								if(approval_fix>0) break;
							}
						%>
						inputApproval_gb += "</select></div>";
						
						var inputApproval_user = '';
						inputApproval_user+="<div class='gridInput_area' ><input type='hidden' id='ins_approval_user_cd' name='ins_approval_user_cd' /><input type='text' id='ins_approval_user_nm' name='ins_approval_user_nm' value='' style='width:101%;' /></div>";
						
						var inputPrc = '';
						if(approval_fix==0) inputPrc+="<div >[<a href=\"javascript:goPrcUser('ins','"+approval_line_cd+"','');\" >추가</a>]</div>";
						
						rowsObj.push({'grid_idx':0
							,'approval_line_cd':''
							,'approval_seq':''
							,'approval_user_cd':''
							
							,'approval_order':inputApproval_order
							,'approval_gb_nm':inputApproval_gb
							,'approval_user_nm':inputApproval_user
							,'prc':inputPrc
						});
						
						var iChk = 0;
						if(items.attr('cnt')=='0'){
						}else{
							items.find('item').each(function(i){
								var approval_line_cd = $(this).find('approval_line_cd').text();
								var approval_seq = $(this).find('approval_seq').text();
								var approval_user_cd = $(this).find('approval_user_cd').text();
								
								var approval_order = $(this).find('approval_order').text();
								var approval_gb = $(this).find('approval_gb').text();
								var approval_gb_nm = $(this).find('approval_gb_nm').text();
								var approval_user_nm = $(this).find('approval_user_nm').text();
								var approval_dept_nm = $(this).find('approval_dept_nm').text();
								var approval_duty_nm = $(this).find('approval_duty_nm').text();
								
								rowsObj.push({'grid_idx':i+1
												,'approval_line_cd':approval_line_cd
												,'approval_seq':approval_seq
												,'approval_user_cd':approval_user_cd
												
												,'approval_order':approval_order
												,'approval_gb':approval_gb
												,'approval_gb_nm':approval_gb_nm
												,'approval_user_nm':'['+approval_dept_nm+']'+'['+approval_duty_nm+'] '+approval_user_nm
												<%if(approval_fix>0){%>
												,'prc':"<div >[<a href=\"javascript:setGridUser("+(i+1)+");\" >삭제</a>]</div>"
												<%}else{%>
												,'prc':"<div >[<a href=\"javascript:goPrcUser('del','"+approval_line_cd+"','"+approval_seq+"');\" >삭제</a>]</div>"
												<%}%>
											});
								iChk++;
							});
						
						}
						if(approval_fix>0){
							for(var i=iChk;i<approval_max;i++){
								rowsObj.push({'grid_idx':i+1
									,'approval_line_cd':approval_line_cd
									,'approval_seq':i+1
									,'approval_user_cd':''
									
									,'approval_order':i+1
									,'approval_gb':'01'
									,'approval_gb_nm':'순차'
									,'approval_user_nm':''
									,'prc':""
								});
							}
							
							$( "#btn_merge" ).button().unbind('click').click(function(){
								goPrcUser('merge',approval_line_cd,'');
							});
						}
						
						gridObj_2.rows = rowsObj;
						setGridRows(gridObj_2);
						
						initIme();
						
						$('#ins_approval_user_nm').unbind('keypress').keypress(function(e){
							if(e.keyCode==13 && trim($(this).val())!=''){
								getUserList($(this).val());
							}
						}).unbind('keyup').keyup(function(e){
							if($('#ins_approval_user_cd').val()!='' && $(this).data('sel_v') != $(this).val()){
								$('#ins_approval_user_cd').val('');
								$(this).removeClass('input_complete');
							}
							
						});
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function goPrc(flag){
		
		var f = null;
		if('ins'==flag){
			f = document.f_1_add;
		}else{
			f = document.f_1;
		}
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c0201_p&flag="+flag; 
		f.submit();
	}
	

	function goPrcUser(flag,approval_line_cd,approval_seq){
		
		var f = document.f_2;
		
		f.approval_line_cd.value = approval_line_cd;
		f.approval_seq.value = approval_seq;
		
		if('ins'==flag){
			var ins_approval_user_cd = $('#ins_approval_user_cd').val();
			var ins_approval_order = $('#approval_order').val();
			var ins_approval_gb = $('#approval_gb').val();
			
			if( $('#ins_approval_user_cd').val()=='' ){
				alert('[결재자] <%=CommonUtil.getMessage("ERROR.11") %>');
				$('#ins_approval_user_nm').focus();
				return;
			}
			
			var len = $('#'+gridObj_2.id).data('dataView').getLength();
			
			for(var i=1;i<len;i++){
				if(ins_approval_gb=='99'||ins_approval_gb=='98') continue;
					
				var approval_user_cd = getCellValue(gridObj_2,i,'approval_user_cd');
				var approval_order = getCellValue(gridObj_2,i,'approval_order');
				var approval_gb = getCellValue(gridObj_2,i,'approval_gb');
				
				if(approval_gb == '01' && ins_approval_order==approval_order){
					alert('<%=CommonUtil.getMessage("ERROR.31") %>');
					return;
				}
				if(approval_gb != '01' && ins_approval_order==approval_order && ins_approval_gb!=approval_gb){
					alert('<%=CommonUtil.getMessage("ERROR.32") %>');
					return;
				}
			}
			
			f.approval_user_cd.value = $("#ins_approval_user_cd").val();
		}else if('merge'==flag){
			
			var len = $('#'+gridObj_2.id).data('dataView').getLength();
			var iChk = 0;
			var approval_user_cds = '';
			for(var i=1;i<len;i++){
				var approval_user_cd = getCellValue(gridObj_2,i,'approval_user_cd');
				
				if(approval_user_cd!=''){
					if(approval_user_cds!='') approval_user_cds+=',';
					approval_user_cds+=approval_user_cd;
					iChk++;
				}
			}
			if(iChk<approval_fix){
				alert('결재자는 '+approval_fix+'명이상 입력해야 합니다.');
				return;
			}
			
			f.approval_user_cd.value = approval_user_cds;
		}
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c0201_user&flag="+flag; 
		f.submit();
	}
	
	function setGridUser(grid_idx,approval_user_cd,approval_user_nm){
		var idx = getGridRowIdx(gridObj_2,grid_idx);
		
		if(approval_user_cd==null){
			setCellValue(gridObj_2,idx,'approval_user_cd',"");
			setCellValue(gridObj_2,idx,'approval_user_nm',"");
			setCellValue(gridObj_2,idx,'prc',"");
		}else{
			var len = $('#'+gridObj_2.id).data('dataView').getLength();
			
			for(var i=1;i<len;i++){
				if(idx==i) continue;
				if(approval_user_cd == getCellValue(gridObj_2,i,'approval_user_cd')) return;
			}
			
			setCellValue(gridObj_2,idx,'approval_user_cd',approval_user_cd);
			setCellValue(gridObj_2,idx,'approval_user_nm',approval_user_nm);
			setCellValue(gridObj_2,idx,'prc',"<div >[<a href=\"javascript:setGridUser("+grid_idx+");\" >삭제</a>]</div>");
		}
		
		setCellValueRowEnd(gridObj_2,idx);
	}
	
	function getUserList(user_nm){
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userList&s_use_yn=Y&gb=<%=gb%>&s_approval_auth_yn=Y&s_none_user_cd=<%=s_user_cd %>&s_user_nm='+encodeURIComponent(user_nm);
		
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
										,duty_nm:$(this).find('duty_nm').text()
										});
						});
					}
					
					try{$( "#ins_approval_user_nm" ).autocomplete( "destroy" );}catch(e){};
					$( "#ins_approval_user_nm" ).autocomplete({
						source: aTags
						,autoFocus: false
						,focus: function( event, ui ) {
									
								}
						,select: function( event, ui ) {
									if(approval_fix>0){
										setGridUser(
												parseInt($('#approval_order').val(),10)
												,ui.item.user_cd
												,'['+ui.item.dept_nm+']'+'['+ui.item.duty_nm+'] '+ui.item.value
										);
									}else{
										$(this).val(ui.item.value);
										$("#ins_approval_user_cd").val(ui.item.user_cd);
										
										$(this).data('sel_v',$(this).val());
										$(this).removeClass('input_complete').addClass('input_complete');
									}
								}
						,disabled: false
						,create: function( event, ui ) {
									$(this).autocomplete('search',$(this).val()); 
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

