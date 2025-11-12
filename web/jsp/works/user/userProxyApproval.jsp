<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;

	String aGb[] = null;
	
	UserBean userDetail		= (UserBean)request.getAttribute("userDetail");
	
	String s_login_ymd = CommonUtil.isNull(paramMap.get("s_login_ymd"),CommonUtil.getCurDate("YMD"));
	String e_login_ymd = CommonUtil.isNull(paramMap.get("e_login_ymd"),CommonUtil.getCurDate("YMD"));
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
					<span><%=CommonUtil.getMessage("CATEGORY.GB.01.GB.0103") %></span>
				</div>
			</h4>		
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;">
				<input type='hidden' name='flag' id='flag' />
				<input type='hidden' name='user_cd' id='user_cd' value='<%=userDetail.getUser_cd() %>' />
				<input type='hidden' name='proxy_approval_from' id='proxy_approval_from' value='<%=s_login_ymd %>' />
				<input type='hidden' name='proxy_approval_to' 	id='proxy_approval_to'   value='<%=e_login_ymd %>' />
				
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>	
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<span id='btn_modify' >편집</span>
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>저장</span>
				</div>
			</h4>		
		</td>
	</tr>
</table>



<script>
	<%
	String proxyApprovalUser = "";
	if(!"".equals(CommonUtil.isNull(userDetail.getProxy_approval_user_cd()))){
		proxyApprovalUser = "["+CommonUtil.isNull(userDetail.getProxy_approval_dept_nm())+"] " +CommonUtil.isNull(userDetail.getProxy_approval_user_nm());
	}
	
	String proxyApprovalFrom = CommonUtil.isNull(userDetail.getProxy_approval_from());
	String proxyApprovalTo = CommonUtil.isNull(userDetail.getProxy_approval_to());
	
	%>
	var gridObj = {
		id : "<%=gridId %>"
		,colNames:['대결','대리결재자','결재기간(시작)','결재기간(종료)'] 
		,colModel:[ 
					{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'대결',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'대리결재자',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'c_3',id:'c_3',name:'결재기간(시작)',width:200,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'c_4',id:'c_4',name:'결재기간(종료)',width:200,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					   		
					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				]
		,rows:[
	    		{grid_idx:0, c_1:'<%=CommonUtil.isNull(userDetail.getProxy_approval_yn()) %>'
	    			        ,c_2:'<%=proxyApprovalUser %>'
	    			        ,c_3:'<%=proxyApprovalFrom %>'
	    			        ,c_4:'<%=proxyApprovalTo %>'}
	    ]
		,vscroll : false
	};
	
	$(document).ready(function(){
		viewGrid_1(gridObj,"ly_"+gridObj.id);
		
		$( "#btn_modify" ).button().unbind('click').click(function(){
			$(this).hide();
			$( "#btn_cancel" ).show();
			$( "#btn_udt" ).show();
			
			var sTmp = "";
			sTmp += "<div><select name='proxy_approval_yn' id='proxy_approval_yn' style='width:100%;'>";
			sTmp += "<option value='N'>N</option><option value='Y'>Y</option>";
			sTmp += "</select></div>";
			setCellValue(gridObj,0,'c_1',sTmp);
			setCellValue(gridObj,0,'c_2',"<div class='gridInput_area' ><input type='hidden' name='proxy_approval_user_cd' id='proxy_approval_user_cd' value='' /><input type='text' name='proxy_approval_user_nm' id='proxy_approval_user_nm' style='width:101%;' /></div>");
			var s_login_ymd = getCellValue(gridObj,0,'c_3');
			setCellValue(gridObj,0,'c_3',"<div class='gridInput_area' ><input type='text' id='s_login_ymd' name='s_login_ymd' value='' style='width:100%;' /></div>"); 
			var e_login_ymd = getCellValue(gridObj,0,'c_4');
			setCellValue(gridObj,0,'c_4',"<div class='gridInput_area' ><input type='text' id='e_login_ymd' name='e_login_ymd' value='' style='width:100%;' /></div>"); 
			
			setCellValueRowsEnd(gridObj);  
			initIme();
			
			$('#s_login_ymd').val(s_login_ymd);
			$('#e_login_ymd').val(e_login_ymd);
			
			$("#s_login_ymd").addClass("ime_readonly").unbind('click').click(function() {
				dpCal(this.id,'yymmdd','<%=CommonUtil.getCurDate("YMD") %>');
			});
			
			$("#e_login_ymd").addClass("ime_readonly").unbind('click').click(function() {
				dpCal(this.id,'yymmdd','<%=CommonUtil.getCurDate("YMD") %>'); 
			});  
			
			setSelectedValue(document.getElementById('proxy_approval_yn'),'<%=CommonUtil.isNull(userDetail.getProxy_approval_yn()) %>');
			$('#proxy_approval_user_cd').val('<%=CommonUtil.isNull(userDetail.getProxy_approval_user_cd()) %>');
			$('#proxy_approval_user_nm').val('<%=CommonUtil.isNull(userDetail.getProxy_approval_user_nm()) %>');
			
			<%
				if(!"".equals(CommonUtil.isNull(userDetail.getProxy_approval_user_cd()))){
					out.println("$('#proxy_approval_user_nm').data('sel_v',$('#proxy_approval_user_nm').val());");
					out.println("$('#proxy_approval_user_nm').removeClass('input_complete').addClass('input_complete');");
				}
			%>
			
			$('#proxy_approval_user_nm').unbind('keypress').keypress(function(e){
				if(e.keyCode==13 && trim($(this).val())!=''){
					getUserList($(this).val());
				}
			}).unbind('keyup').keyup(function(e){
				if($('#proxy_approval_user_cd').val()!='' && $(this).data('sel_v') != $(this).val()){
					$('#proxy_approval_user_cd').val('');
					$(this).removeClass('input_complete');
				}
			});
			
		});
		
		
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			goSearch();
		});
		
		$( "#btn_udt" ).button().unbind('click').click(function(){
			
			if($('#proxy_approval_yn').val()=='Y'){
				if( $('#proxy_approval_user_cd').val()=='' ){
					alert('<%=CommonUtil.getMessage("ERROR.11") %>');
					$('#proxy_approval_user_nm').focus();
					return false;
				}
			}
			
			$('#proxy_approval_from').val($('#s_login_ymd').val());
			$('#proxy_approval_to').val($('#e_login_ymd').val());
			  
			goPrc('udt_proxy_approval');
		});
		
		
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		
		var f_1 = document.f_1;
		
		f_1.flag.value = flag;
		
		try{viewProgBar(true);}catch(e){}
		f_1.target = prcFrameId;
		f_1.action = "<%=sContextPath %>/works.do?c=c0103_p"; 
		f_1.submit();
	}
	
	function getUserList(user_nm){
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userList&s_use_yn=Y&s_approval_auth_yn=Y&s_none_user_cd=<%=SS_USER_CD %>&s_user_nm='+encodeURIComponent(user_nm);
		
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
										});
						});
					}
					
					try{$( "#proxy_approval_user_nm" ).autocomplete( "destroy" );}catch(e){};
					$( "#proxy_approval_user_nm" ).autocomplete({
						source: aTags
						,autoFocus: false
						,focus: function( event, ui ) {
									
								}
						,select: function( event, ui ) {
									$(this).val(ui.item.value);
									$("#proxy_approval_user_cd").val(ui.item.user_cd);
									
									$(this).data('sel_v',$(this).val());
									$(this).removeClass('input_complete').addClass('input_complete');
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

