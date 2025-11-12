<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String dept_cd = CommonUtil.isNull(paramMap.get("dept_cd"));
	String group_cd = CommonUtil.isNull(paramMap.get("group_cd"));
	
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='dept_cd'  name='dept_cd'  value='<%=dept_cd %>' /> 
	<input type='hidden' id='group_cd' name='group_cd' value='<%=group_cd %>' /> 
</form>
	
<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
					<span><%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.01.GB.0101") %></span>
				</div>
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
<!-- 					<span id='btn_add' style='display:none'>추가</span> -->
<!-- 					<span id='btn_modify' style='display:none'>편집</span> -->
<!-- 					<span id='btn_del' style='display:none'>삭제</span> -->
<!-- 					<span id='btn_cancel' style='display:none'>취소</span> -->
<!-- 					<span id='btn_udt' style='display:none'>저장</span> -->
				</div>
			</h4>
		</td>
	</tr>
</table>

<ul id="ly_ContextMenu_01" style='width:100px;position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">전체선택</a></li>
</ul>

<div id="dl_addDept" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_addDept' style='vertical-align:top;' >
			<form id="f_2" name="f_2" method="post" onsubmit="return false;">
				
				<div id="g_addDept" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_ins' >저장</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<div id="dl_p21" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p21' name='if_p21' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>

<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
	   		{formatter:gridCellNoneFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'dept_nm',id:'dept_nm',name:'부서',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'duty_nm',id:'duty_nm',name:'직책',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'group_nm',id:'group_nm',name:'그룹명',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'사용자',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'user_id',id:'user_id',name:'ID',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'approval_auth_yn',id:'approval_auth_yn',name:'결재권',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'user_hp',id:'user_hp',name:'핸드폰',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'ft_fb_word',id:'ft_fb_word',name:'금지어(TF)',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'fb_cmd',id:'fb_cmd',name:'금지명령어',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'serverCnt_group',id:'serverCnt_group',name:'서버(그룹)',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'serverCnt_personal',id:'serverCnt_personal',name:'서버(단독)',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'allow_user_ip',id:'allow_user_ip',name:'허용IP',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'permit_mac',id:'permit_mac',name:'허용MAC',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   	
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'dept_cd',id:'dept_cd',name:'dept_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll : false
	};
	
	$(document).ready(function(){
// 		$( "#btn_add" ).show();
// 		$( "#btn_modify" ).hide();
// 		$( "#btn_del" ).hide();
// 		$( "#btn_cancel" ).hide();
// 		$( "#btn_udt" ).hide();
		
		viewGrid_1(gridObj,"ly_"+gridObj.id);
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
		}).contextmenu(function(e){
			
		});
		
		$('#'+gridObj.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj);
			});
			
			
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		getDeptListTotal();
		
		
		$( "#btn_del" ).button().unbind('click').click(function(){
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				
				$('#hid_inputs').empty();
				for(var i=0;i<aSelRow.length;i++){
					var sTmp = ""; 
						
					sTmp ="<input type='hidden' name='dept_cd' value='"+getCellValue(gridObj,aSelRow[i],'dept_cd')+"'  />";
					sTmp +="<input type='hidden' name='dept_nm' value='"+getCellValue(gridObj,aSelRow[i],'dept_nm')+"'  />";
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
			
			var len = $('#'+gridObj.id).data('dataView').getLength();
			
			$('#hid_inputs').empty();
			for(var i=0;i<len;i++){
				var sTmp = ""; 
				
				sTmp = "<input type='hidden' id='dept_cd"+i+"' name='dept_cd' value='"+getCellValue(gridObj,i,'dept_cd')+"'  />";
				$('#hid_inputs').append(sTmp);
				
				sTmp = getCellValue(gridObj,i,'dept_nm');
				setCellValue(gridObj,i,'dept_nm',"<div class='gridInput_area' ><input type='text' name='dept_nm' value='"+sTmp+"' style='width:100%;' /></div>");
				
				sTmp = getCellValue(gridObj,i,'sort');
				setCellValue(gridObj,i,'sort',"<div class='gridInput_area' ><input type='text' name='sort' value='"+sTmp+"' class='ime_disabled_num' maxlength='3' style='width:100%;' /></div>");
				
			}
			setCellValueRowsEnd(gridObj);
			initIme();
			
		});
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			getDeptListTotal();
		});
		
		$( "#btn_udt" ).button().unbind('click').click(function(){
			var bErr = false;
			$("#f_1 [name='dept_nm']").each(function(i){
				if( isNullInput($("#f_1 [name='dept_nm']").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[부서명]","") %>') ){
					bErr = true;
					return false;
				}
				if( isNullInput($("#f_1 [name='sort']").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[정렬]","") %>') ){
					bErr = true;
					return false;
				}
			});
			
			if(!bErr) goPrc('udt');
			
		});
		
		$( "#btn_add" ).button().unbind('click').click(function(){
			var gridObj_s = {
				id : "g_addDept"
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'dept_nm',id:'dept_nm',name:'부서명',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'sort',id:'sort',name:'정렬',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				   	
					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				]
				,rows:[]
				,vscroll:false
			};
			
			$('#'+gridObj_s.id).width(300);
			viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
			
			var rowsObj = new Array();
			rowsObj.push({
				grid_idx:0
				
				,dept_nm:"<div class='gridInput_area' ><input type='text' id='dept_nm' name='dept_nm' style='width:100%' /></div>"
				,sort:"<div class='gridInput_area' ><input type='text' id='sort' name='sort' class='ime_disabled_num' maxlength='3' value='1' style='width:100%' /></div>"	
			});
			gridObj_s.rows = rowsObj;
			setGridRows(gridObj_s);
			
			initIme();
			
			dlPop01('dl_addDept','부서생성',300,150,false);
			
			$( "#btn_ins" ).button().unbind('click').click(function(){
				
				if( isNullInput($('#f_2 #dept_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[부서명]","") %>') ) return false;
				if( isNullInput($('#f_2 #sort'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[정렬]","") %>') ) return false;
				
				goPrc('ins');
			});
		});
		
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		
		var f = null;
		if('ins'==flag){
			f = document.f_2;
		}else{
			f = document.f_1;
		}
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=a0101_p&flag="+flag; 
		f.submit();
	}
	
	
	function getDeptListTotal(){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=deptListTotal';
		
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
								var dept_nm = $(this).find('dept_nm').text();
								var duty_nm = $(this).find('duty_nm').text();
								var group_nm = $(this).find('group_nm').text();
								var group_cd = $(this).find('group_cd').text();
								var user_nm = $(this).find('user_nm').text();
								var user_id = $(this).find('user_id').text();
								var user_cd = $(this).find('user_cd').text();
								var approval_auth_yn = $(this).find('approval_auth_yn').text();
								var user_hp = $(this).find('user_hp').text();
								var ft_fb_word = $(this).find('ft_fb_word').text();
								var fb_cmd = $(this).find('fb_cmd').text();
								var allow_user_ip = $(this).find('allow_user_ip').text();
								
								var serverCount_group = $(this).find('serverCnt_group').text();
								var serverCnt_group = "<a href='#'><span style='color:orange' onclick=\"popGroupAg('"+group_cd+"');\" >"+serverCount_group+"</span></a>";
								
								var serverCount_personal = $(this).find('serverCnt_personal').text();
								var serverCnt_personal = "<a href='#'><span style='color:orange' onclick=\"popGroupAg('"+user_cd+"');\" >"+serverCount_personal+"</span></a>";
								
								
								rowsObj.push({
									'grid_idx':i
									
									,'row_num':row_num
									,'dept_nm':dept_nm
									,'duty_nm':duty_nm
									,'group_nm':group_nm
									,'group_cd':group_cd
									,'user_nm':user_nm
									,'user_id':user_id
									,'user_cd':user_cd
									,'approval_auth_yn':approval_auth_yn
									,'user_hp':user_hp
									,'ft_fb_word':ft_fb_word
									,'fb_cmd':fb_cmd
									,'serverCnt_group':serverCnt_group
									,'serverCnt_personal':serverCnt_personal
									,'allow_user_ip':allow_user_ip
								});
							});
						
						}
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						
					});
					
					$( "#btn_add" ).show();
					$( "#btn_modify" ).hide();
					$( "#btn_del" ).hide();
					$( "#btn_cancel" ).hide();
					$( "#btn_udt" ).hide();
					if($('#'+gridObj.id).data('dataView').getLength()>0){
						$( "#btn_modify" ).show();
						$( "#btn_del" ).show();
					}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function popGroupAg(user_cd, group_cd){ 
		
		var url = '<%=sContextPath %>/works.do?pop_if=P21&c=popGroupAg&user_cd='+ user_cd+'&group_cd='+ group_cd;
<%-- 		var url = '<%=sContextPath %>/works.do?pop_if=P21&c=popGroupAg';  --%>
		
		if(dlMap.containsKey('dl_p21')) dlClose('dl_p21');
		$('#if_p21').width(850).height(350); 
		dlPopIframe01('dl_p21','서버정보',$('#if_p21').width(),$('#if_p21').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p21');
			var f = document.f_s; 
			
			f.target = "if_p21";
			f.action = url; 
			f.submit();
		}, 300);
		
	}
</script>

