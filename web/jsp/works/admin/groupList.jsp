<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	List<CommonBean> cCodeList = null;
	cCodeList = CommonUtil.getCustomCodeList("S_CD", new String[]{"FB_CMD", "FT_FB_WORD"}, null);
	
	String fbCmd 	= "";
	String ftFbWord = "";
	for(int i = 0; i < cCodeList.size(); i++) {
		CommonBean bean = cCodeList.get(i);
		if(CommonUtil.isNull(bean.getC_cd()).equals("FB_CMD")) {
			fbCmd = CommonUtil.isNull(bean.getC_etc_1());
		}
		if(CommonUtil.isNull(bean.getC_cd()).equals("FT_FB_WORD")) {
			ftFbWord = CommonUtil.isNull(bean.getC_etc_1());
		}
	}
	
	
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	
</form>
	
<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
					<span><%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.01.GB.0106") %></span>
				</div>
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<div id='hid_inputs' style='display:none;'></div>
			
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
				<input type='hidden' id='del_group_cd' 	name='del_group_cd' value='' />
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<span id='btn_excel' style=''>Excel Export</span>
					<span id='btn_add' style='display:none'>추가</span>
					<span id='btn_modify' style='display:none'>편집</span>
					<span id='btn_del' style='display:none'>삭제</span>
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>저장</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<ul id="ly_ContextMenu_01" style='width:100px;position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">전체선택</a></li>
</ul>

<div id="dl_addGroup" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_addGroup' style='vertical-align:top;' >
			<form id="f_2" name="f_2" method="post" onsubmit="return false;">  
				
				<div id="g_addGroup" class="ui-widget-header ui-corner-all" ></div>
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

<div id="dl_addDir" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'> 
	<tr>
		<td id='ly_g_addDir' style='vertical-align:top;' >
			<form id="f_23" name="f_23" method="post" onsubmit="return false;"> 
				<input type='hidden' id='group_cd' 	name='group_cd' value='' />
				
				<div id="g_addDir" class="ui-widget-header ui-corner-all" ></div>
			</form>
			<form id="f_24" name="f_24" method="post" onsubmit="return false;"> 
				<div id='hid_inputs_3' style='display:none;'></div>
			</form>
			<form id="f_25" name="f_25" method="post" onsubmit="return false;">
				<input type='hidden' id='dir_group_cd' 	name='dir_group_cd' value='' />
				<input type='hidden' id='dir_nm' 	name='dir_nm' value='' />
				<input type='hidden' id='group_cd' 	name='group_cd' value='' />
				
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

<div id="dl_p21" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p21' name='if_p21' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>

<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'group_nm',id:'group_nm',name:'그룹명',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'group_desc',id:'group_desc',name:'그룹정보',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'ft_fb_word',id:'ft_fb_word',name:'금지어(파일전송)',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'fb_cmd',id:'fb_cmd',name:'금지명령어(작업)',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'serverCnt',id:'serverCnt',name:'서버',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'userCnt',id:'userCnt',name:'사용자',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'udt_dir',id:'udt_dir',name:'파일전송 경로',width:250,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'ipl_sms_yn_nm',id:'ipl_sms_yn_nm',name:'IPL SMS전송',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'error_sms_yn_nm',id:'error_sms_yn_nm',name:'오류SMS전송',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'remote_remove_yn_nm',id:'remote_remove_yn_nm',name:'(파일전송)삭제권한',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'sort',id:'sort',name:'정렬',width:50,headerCssClass:'cellCent er',cssClass:'cellCenter',sortable:true}
	   	
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'ipl_sms_yn',id:'ipl_sms_yn',name:'ipl_sms_yn',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'remote_remove_yn',id:'remote_remove_yn',name:'(파일전송)삭제권한',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll : false
	};
	
	$(document).ready(function(){
		$( "#btn_add" ).show();
		$( "#btn_modify" ).hide();
		$( "#btn_del" ).hide();
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');  
		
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
		
		getGroupList();
		
		
		$( "#btn_del" ).button().unbind('click').click(function(){
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			
			if(aSelRow.length>0){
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
				
				sTmp = "<input type='hidden' id='group_cd"+i+"' name='group_cd' value='"+getCellValue(gridObj,i,'group_cd')+"'  />";
				$('#hid_inputs').append(sTmp);
				
				sTmp = getCellValue(gridObj,i,'group_nm');
				setCellValue(gridObj,i,'group_nm',"<div class='gridInput_area' ><input type='text' name='group_nm' value='"+sTmp+"' style='width:100%;' /></div>");
				
				sTmp = getCellValue(gridObj,i,'group_desc');
				setCellValue(gridObj,i,'group_desc',"<div class='gridInput_area' ><input type='text' name='group_desc' value='"+sTmp+"' style='width:100%;' /></div>");
				
				sTmp = getCellValue(gridObj,i,'ft_fb_word');
				setCellValue(gridObj,i,'ft_fb_word',"<div class='gridInput_area' ><input type='text' name='ft_fb_word' value='"+sTmp+"' style='width:100%;' /></div>");
				
				sTmp = getCellValue(gridObj,i,'fb_cmd');
				setCellValue(gridObj,i,'fb_cmd',"<div class='gridInput_area' ><input type='text' name='fb_cmd' value='"+sTmp+"' style='width:100%;' /></div>");
				
				sTmp = getCellValue(gridObj,i,'sort');
				setCellValue(gridObj,i,'sort',"<div class='gridInput_area' ><input type='text' name='sort' value='"+sTmp+"' class='ime_disabled_num' maxlength='3' style='width:100%;' /></div>");
				
				sTmp = "";
				sTmp += "<div ><select name='ipl_sms_yn' id='ipl_sms_yn"+i+"' style='width:100%;'><option value='N'>N</option><option value='Y'>Y</option></select></div>";
				setCellValue(gridObj,i,'ipl_sms_yn_nm',sTmp); 
				
				sTmp = "";
				sTmp += "<div ><select name='error_sms_yn' id='error_sms_yn"+i+"' style='width:100%;'><option value='N'>N</option><option value='Y'>Y</option></select></div>";
				setCellValue(gridObj,i,'error_sms_yn_nm',sTmp); 
				
				sTmp = "";
				sTmp += "<div ><select name='remote_remove_yn' id='remote_remove_yn"+i+"' style='width:100%;'><option value='N'>N</option><option value='Y'>Y</option></select></div>";
				setCellValue(gridObj,i,'remote_remove_yn_nm',sTmp);
				
				setCellValueRowEnd(gridObj,i);
				setSelectedValue(document.getElementById('ipl_sms_yn'+i),getCellValue(gridObj,i,'ipl_sms_yn')); 
				setSelectedValue(document.getElementById('remote_remove_yn'+i),getCellValue(gridObj,i,'remote_remove_yn')); 
				setSelectedValue(document.getElementById('error_sms_yn'+i),getCellValue(gridObj,i,'error_sms_yn')); 
			}
			initIme();
			
		});
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			getGroupList();
		});
		
		$( "#btn_udt" ).button().unbind('click').click(function(){
			var bErr = false;
			$("#f_1 [name='group_nm']").each(function(i){
				if( isNullInput($("#f_1 [name='group_nm']").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[그룹명]","") %>') ){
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
				id : "g_addGroup"
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'group_nm',id:'group_nm',name:'그룹명',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'group_desc',id:'group_desc',name:'그룹정보',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'ft_fb_word',id:'ft_fb_word',name:'금지어(파일전송)',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'fb_cmd',id:'fb_cmd',name:'금지명령어(작업)',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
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
				
				,group_nm:"<div class='gridInput_area' ><input type='text' id='group_nm' name='group_nm' style='width:100%' /></div>"
				,group_desc:"<div class='gridInput_area' ><input type='text' id='group_desc' name='group_desc' style='width:100%' /></div>"
				,ft_fb_word:"<div class='gridInput_area' ><input type='text' id='ft_fb_word' name='ft_fb_word' style='width:100%' value='<%=ftFbWord%>' /></div>"
				,fb_cmd:"<div class='gridInput_area' ><input type='text' id='fb_cmd' name='fb_cmd' style='width:100%' value='<%=fbCmd%>' /></div>" 
				,sort:"<div class='gridInput_area' ><input type='text' id='sort' name='sort' class='ime_disabled_num' maxlength='3' value='1' style='width:100%' /></div>"	
			});
			gridObj_s.rows = rowsObj;
			setGridRows(gridObj_s);
			
			initIme();
			
			dlPop01('dl_addGroup','그룹생성',700,150,false);
			
			$( "#btn_ins" ).button().unbind('click').click(function(){
				
				if( isNullInput($('#f_2 #group_nm'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[그룹명]","") %>') ) return false;
				if( isNullInput($('#f_2 #sort'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[정렬]","") %>') ) return false;
				
				var len = $('#'+gridObj.id).data('dataView').getLength();
				
				for(var i=0;i<len;i++){
					if( getCellValue(gridObj,i,'group_nm') == $('#f_2 #group_nm').val() ) {
						alert("중복된 그룹이름입니다.");
						return;
					}
				}
				
				goPrc('ins');
			});
		});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			
// 			getUserLoginList(); 
		});
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
		});
		
	});
	
	function goExcel(){
		var f_s = document.f_s;
		
		f_s.target = "_blank";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_excel"; 
		f_s.submit();
	}
	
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
		}else if('del'==flag){
			
			var aSelRow = new Array;
			aSelRow 	= $('#'+gridObj.id).data('grid').getSelectedRows();
			
			var sTmp 	= "";
			
			if(aSelRow.length>0){
				for(var i=0;i<aSelRow.length;i++){
					if(i>0) sTmp += ",";
					sTmp += getCellValue(gridObj, aSelRow[i], 'group_cd');
				}
			}
			
			f = document.f_1;
			f.del_group_cd.value  = sTmp;
			
		} else if ('udt'==flag){
			
			f = document.f_1;
		}
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=a0106_p&flag="+flag; 
		f.submit();
	}
	
	
	function getGroupList(){
		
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
								var row_num 			= $(this).find('row_num').text();
								var group_cd 			= $(this).find('group_cd').text();
								var group_nm 			= $(this).find('group_nm').text();
								var group_desc 			= $(this).find('group_desc').text();
								var ft_fb_word 			= $(this).find('ft_fb_word').text();
								var fb_cmd 				= $(this).find('fb_cmd').text();
								var sort 				= $(this).find('sort').text();
								var ipl_sms_yn			= $(this).find('ipl_sms_yn').text();
								var remote_remove_yn	= $(this).find('remote_remove_yn').text();
								var error_sms_yn		= $(this).find('error_sms_yn').text();
								
								var serverCount 		= $(this).find('serverCnt').text();
								var userCount 			= $(this).find('userCnt').text();
								var serverCnt 			= "<a href='#'><span style='color:orange' onclick=\"popGroupAg('"+group_cd+"','"+group_nm+"','"+group_desc+"');\" >"+serverCount+"</span></a>";
								var udt_dir				= $(this).find('udt_dir').text();
								/* var udt_dir			=  "<a href='#'><span style='color:red; text-align:right;' onclick=\"udt_dir('"+group_cd+"');\" >[편집] '" +dir_nm_list+"'</span></a>"; */
								var userCnt 			= "<a href='#'><span style='color:orange' onclick=\"popUserAg('"+group_cd+"','"+group_nm+"','"+group_desc+"');\" >"+userCount+"</span></a>";
								
								if(group_nm != "N/A"){
									rowsObj.push({
										'grid_idx':i
										,'row_num':row_num-1
										,'group_cd':group_cd
										,'group_nm':group_nm
										,'group_desc':group_desc
										,'ft_fb_word':ft_fb_word
										,'fb_cmd':fb_cmd
										,'sort':sort
										,'ipl_sms_yn':ipl_sms_yn
										,'ipl_sms_yn_nm':ipl_sms_yn
										,'remote_remove_yn':remote_remove_yn
										,'remote_remove_yn_nm':remote_remove_yn
										,'serverCnt':serverCnt
										,'udt_dir' : udt_dir
										,'userCnt':userCnt
										,'error_sms_yn':error_sms_yn
										,'error_sms_yn_nm':error_sms_yn
									});
								}
							});
						}
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						
						//컬럼 자동 조정 기능
						$('body').resizeAllColumns();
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
	
	function popGroupAg(group_cd, group_nm, group_desc){
		
		var url = '<%=sContextPath %>/works.do?pop_if=P21&c=popGroupAg&s_group_cd='+ group_cd +'&group_nm='+ group_nm +'&group_desc='+ group_desc; 
		
		if(dlMap.containsKey('dl_p21')) dlClose('dl_p21');
		$('#if_p21').width(1500).height(500);
		dlPopIframe01('dl_p21','서버정보',$('#if_p21').width(),$('#if_p21').height(),true);
		
		setTimeout(function(){
			dlFrontView('dl_p21');
			var f = document.f_s; 
			
			f.target = "if_p21";
			f.action = url; 
			f.submit();
		}, 300);
		
	}
	
	//파일전송 경로 편집
	function udt_dir(group_cd){
		var headerObj = new Array();
		headerObj.push({name:"<div class='gridInput_area' ><input type='text' id='i_dir_nm' name='dir_nm' style='width:100%;' class='cl_ins' placeholder='저장시 경로 마지막에 \*가(이) 자동으로 붙습니다.' ></div>",id_s:'dir_nm',id_e:'dir_nm'});
		
		var gridObj_a = {
				id : "g_addDir" 
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'dir_nm',id:'dir_nm',name:'파일전송 경로',width:300,headerCssClass:'cellCenter',cssClass:'cellLeft'}
				   	
					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'} 
					,{formatter:gridCellNoneFormatter,field:'dir_group_cd',id:'dir_group_cd',name:'dir_group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				]
				,rows:[]
				,vscroll:false
				,colspan:headerObj
			};
			
		$('#'+gridObj_a.id).width(300); 
		viewGrid_1(gridObj_a,"ly_"+gridObj_a.id,{enableColumnReorder:true},'AUTO');
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=group_dirList&group_cd='+group_cd;
		<%-- var url = '<%=sContextPath %>/common.do?c=cData&itemGb=server_dirList&group_cd='+group_cd; --%>
		
		var xhr = new XHRHandler( url, f_2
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
				goPrc_dir('ins_group', group_cd);
			}else{
				$('#i_dir_nm').val(input_dir+"*");
				goPrc_dir('ins_group', group_cd);
			}
		});
		 
		//삭제버튼
		$( "#btn_del_3" ).button().unbind('click').click(function(){
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj_a.id).data('grid').getSelectedRows();
			
			if(aSelRow.length>0){
				
				var aHtml = [];
				aHtml.push("<input type='hidden' name='group_cd' 		value='"+getCellValue(gridObj_a,aSelRow[0],'group_cd')+"'  />");
				for(var i=0;i<aSelRow.length;i++){
					var sTmp = ""; 
						
					aHtml.push("<input type='hidden' name='dir_nm' 			value='"+getCellValue(gridObj_a,aSelRow[i],'dir_nm')+"'  />");
					aHtml.push("<input type='hidden' name='dir_group_cd' 	value='"+getCellValue(gridObj_a,aSelRow[i],'dir_group_cd')+"'  />");
				}
				$('#hid_inputs_3').html(aHtml.join(''));
				
				if(confirm('<%=CommonUtil.getMessage("DEBUG.07") %>')) goPrc_dir('del_group', " ");
				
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
			var dir_group_cd 	= getCellValue(gridObj_a,gridObj_a.udtIdx,'dir_group_cd');
			var dir_nm 			= getCellValue(gridObj_a,gridObj_a.udtIdx,'dir_nm');
			var group_cd 		= getCellValue(gridObj_a,gridObj_a.udtIdx,'group_cd');
			
			setCellValue(gridObj_a,gridObj_a.udtIdx,'dir_group_cd',"<div class='gridInput_area' ><input type='text' id='dir_group_cd"+grid_idx+"' name='dir_group_cd' class='ime_disabled' style='width:100%;' /></div>");
			setCellValue(gridObj_a,gridObj_a.udtIdx,'dir_nm',"<div class='gridInput_area' ><input type='text' id='dir_nm"+grid_idx+"' name='dir_nm' class='ime_disabled' style='width:100%;' /></div>");
			setCellValue(gridObj_a,gridObj_a.udtIdx,'group_cd',"<div class='gridInput_area' ><input type='text' id='group_cd"+grid_idx+"' name='group_cd' class='ime_disabled' style='width:100%;' /></div>");
		
			setCellValueRowEnd(gridObj_a,gridObj_a.udtIdx);
			
			$('#dir_nm'+grid_idx).val(dir_nm);
			$('#dir_group_cd').val(dir_group_cd);
			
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
					goPrc_dir('udt_group', group_cd);
				}else{
					input_dir += "*";
					$('#dir_nm').val(input_dir);
					goPrc_dir('udt_group', group_cd);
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
	
	function goPrc_dir(flag, group_cd){
		var f = null;
		if('ins_group'==flag){
			f = document.f_23;
			f.group_cd.value = group_cd;
		}else if('udt_group'==flag){
			f = document.f_25;
			f.group_cd.value = group_cd;
		}else{
			f = document.f_24;
		}

		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=a0304_p&dir=dir_group&flag="+flag;   
		f.submit();
	}
	
	//사용자 편집
	function popUserAg(group_cd, group_nm, group_desc){
		
		var url = '<%=sContextPath %>/works.do?pop_if=P21&c=popUserAg&group_cd='+ group_cd +'&group_nm='+ group_nm +'&group_desc='+ group_desc;
		
		if(dlMap.containsKey('dl_p21')) dlClose('dl_p21');
		$('#if_p21').width(1800).height(500);
		dlPopIframe01('dl_p21','사용자정보',$('#if_p21').width(),$('#if_p21').height(),true);
		
		setTimeout(function(){
			dlFrontView('dl_p21');
			var f = document.f_s; 
			
			f.target = "if_p21";
			f.action = url; 
			f.submit();
		}, 300);
		
	}
</script>

