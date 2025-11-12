<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/SlickGrid-2.1.0/plugins/slick.checkboxselectcolumn2.js" ></script>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	
	String agent_names 		= CommonUtil.isNull(paramMap.get("agent_names"));
	String i_user_cd		= CommonUtil.isNull(paramMap.get("user_cd"));
	String i_group_cd 		= CommonUtil.isNull(paramMap.get("i_group_cd"));
	
 	agent_names = agent_names.replaceAll(" ", "");

%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='c_cd' 			name='c_cd' 			value='' />
					<input type='hidden' id='c_nm' 			name='c_nm' 			value='' />
					<input type='hidden' id='group_cd' 		name='group_cd' 		value='<%=i_group_cd %>' />
					<input type='hidden' id='agent_name' 	name='agent_name' 		value='' />
					<input type='hidden' id='user_cd' 		name='user_cd'	 		value='<%=i_user_cd %>' />  
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:240px;'>
						</li>
					</ul>
					
					<ul id='ly_searchMenu_r' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_r' style='width:230px;text-align:center;' >
						</li>
					</ul>
					
					<div  id='t_<%=gridId %>' class='title_area' >
<%-- 						<span><%=CommonUtil.getMessage("CATEGORY.GB.18.GB.1802") %> - <%=CommonUtil.getMessage("SVR.SYS.GB."+s_svr_grp+"") %></span> --%>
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
					<span id='btn_add' style='display:show'>서버 추가</span>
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

<div id="dl_p00" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p00' name='if_p00' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>

<script>

	var agent_names = "<%= agent_names%>"; 
	var i_user_cd 	= "<%= i_user_cd%>"; 
	var i_group_cd 	= "<%= i_group_cd%>";
	
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'순번',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'c_cd',id:'c_cd',name:'서버',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_1',id:'c_etc_1',name:'IP',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_2',id:'c_etc_2',name:'Port',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_3',id:'c_etc_3',name:'Owner',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4',id:'c_etc_4',name:'OS',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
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
		
		viewGridChk_1(gridObj,'ly_'+gridObj.id);
		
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
		
		getServerInfoList(agent_names); 
		
		//서버추가
		$( "#btn_add" ).button().unbind('click').click(function(){
			addServer();
		});

	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function getServerInfoList(agent_names){
		$('#ly_total_cnt').html('');
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=ServerInfoList&agent_names='+encodeURIComponent(agent_names);  
		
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
						 
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						
					});
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
    //서버 추가
	function addServer(){
    	
		//그룹정보 -> 그룹서버 추가    	
    	if(i_user_cd == null || i_user_cd == ''){ 
    		goPrc('add_server');     		
    	} 
    	//사용자 서버(단독추가)
    	else{ 
    		goPrc('add_server_user');
    	}
	}  
	
	function goPrc(flag){
		
		var sTmp = ""; 
		var aSelRow = new Array;
		aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
		
		if(aSelRow.length < 1){
			alert('추가할 서버를 선택해 주세요.');
			return; 
		}
		
		if(aSelRow.length>0){
			for(var i=0;i<aSelRow.length;i++){
				if(i>0) sTmp+=",";
				sTmp +=getCellValue(gridObj,aSelRow[i],'c_cd');
			}
		}
		
		var f = document.f_s;
		f.agent_name.value = sTmp;
		
		if(flag == 'add_server_user'){
			try{viewProgBar(true);}catch(e){}
			f.target = prcFrameId;
			f.action = "<%=sContextPath %>/works.do?c=c0101_p&flag="+flag;
			f.submit();
		}else{
			try{viewProgBar(true);}catch(e){}
			f.target = prcFrameId;
			f.action = "<%=sContextPath %>/works.do?c=a0106_p&flag="+flag; 
			f.submit();	
		}
	}
</script>

