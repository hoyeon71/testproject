<%@page import="java.util.Date"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	SimpleDateFormat sdf1 = new SimpleDateFormat("yyyy");
	 
    Date now = new Date();
	
    String sl_c_cd = CommonUtil.isNull(paramMap.get("cal_y"));
    
    if(sl_c_cd.equals("")) sl_c_cd = sdf1.format(now);
    String select1 = sdf1.format(now);
    String select2 = String.valueOf(Integer.parseInt(sdf1.format(now))+1);
	
// 	List<String> s_data_center = CtmEmDb.getInstance().getDataCenterList();
	String s_data_center = CommonUtil.getMessage("CTM.DATA_CENTER").split(",")[0];
	
	String aGb[] = null;
	
	List<Map<String,String>> ctmInfo = new ArrayList<Map<String,String>>();
	ctmInfo = CtmEmDb.getInstance().getCalYListCtm(s_data_center);
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	
</form>
	
<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div id='t_<%=gridId %>' class='title_area' >
					<span><%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.30") %></span>
				</div>
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<input type='hidden' id='flag' name='flag' value='' />
				<div id='hid_inputs' style='display:none;'></div>
			
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
<!-- 					<span id='btn_manual_run' style='display:none'>수동실행</span> -->
				</div>
			</h4>
		</td>
	</tr>
</table>

<script>
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret 		= '';
		var cal_y 		= getCellValue(gridObj,row,'cal_y');
		var c_cd 		= getCellValue(gridObj,row,'c_cd');
		var cal_ezra 	= getCellValue(gridObj,row,'cal_ezra');
// 		if(columnDef.id=='doc_cd' || columnDef.id=='doc_title'){
			if(cal_ezra == 'Y'){
				ret = "<a href='#' onclick=\"ctmCal('"+c_cd+"', '"+cal_y+"');\" />"+value+"</a>";
			}else{
				ret = "<a href='#' onclick=\"ctmCalView('"+c_cd+"', '"+cal_y+"');\" />"+value+"</a>";
<%-- 				ret = "<a href='#' onclick=\"popCalView('V','<%=sContextPath %>','"+doc_cd+"', '<%=SS_USER_CD %>');\" />"+value+"</a>"; --%>
			}
			
// 		}
		return ret;
	}

	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
// 	   		{formatter:gridCellNoneFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		{formatter:gridCellNoneFormatter,field:'cal_y',id:'cal_y',name:'년도',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter,field:'c_cd',id:'c_cd',name:'캘린더명',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'cal_ezra',id:'cal_ezra',name:'EZRA 존재여부',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
// 	   		,{formatter:gridCellNoneFormatter,field:'log_view',id:'log_view',name:'로그조회',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   	
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
		,vscroll : false
	};
	
	$(document).ready(function(){
		
		viewGrid_1(gridObj,"ly_"+gridObj.id);
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
<%-- 		icons += "년도 : <input type='text' id='sl_c_cd' name='sl_c_cd' style='width:150px;' value='<%=sl_c_cd%>' class='ime_disabled' />" --%>
		icons += "년도 : <select id='sl_c_cd' name='sl_c_cd' style='width:150px;' class='ime_disabled'><option value='<%=select1%>'><%=select1%></option>";
		icons += "<option value='<%=select2%>'><%=select2%></option>";
		icons += "</select>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		setSelectedValue(document.getElementById('sl_c_cd'),'<%=sl_c_cd%>');
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			var sl_c_cd = $('select[name="sl_c_cd"] option:selected').val();
// 			getCalYList(sl_c_cd);
			goSearch(sl_c_cd);
		});
		
		getCalYList(<%=sl_c_cd%>);
		
		var ss_user_gb = "<%=SS_USER_GB%>";
		
		// 관리자에게 권한 부여.
		if ( ss_user_gb == "99" ) {
			$( "#btn_manual_run" ).show();
		}
		
		$( "#btn_manual_run" ).button().unbind('click').click(function(){
			
			var f = document.f_1;
			
			if(!confirm("수동실행 하시겠습니까?")){
				return;
			}
			
			f.flag.value	= "newday";

			try{viewProgBar(true);}catch(e){}
			
			f.target 		= prcFrameId;
			f.action 		= "<%=sContextPath %>/works.do?c=a0901_p"; 
			f.submit();
		});
		
	});
	
	function getCalYList(year){
		var ii = 1;
		var rowsObj = new Array();
		<%
		for(int j = 0; j<ctmInfo.size();j++){
			%>
			if(year == <%=ctmInfo.get(j).get("cal_y")%>){
				rowsObj.push({
					'grid_idx':ii++
						,'c_cd': '<%=ctmInfo.get(j).get("cal_cd")%>'
						,'cal_y': '<%=ctmInfo.get(j).get("cal_y")%>'
						,'cal_ezra':'<%=ctmInfo.get(j).get("ezra_yn")%>'
				});
			}
		<%}%>
		
		gridObj.rows = rowsObj;
		setGridRows(gridObj);
	}
	
	function ctmCal(cal_cd, cal_y) {
		var sHtml="<div id='dl_tmp3' style='overflow:hidden;display:none;padding:0;'>";
		sHtml+="<form id='f_3' name='f_3' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' name='cal_cd' 		id='cal_cd'/>";
		sHtml+="<input type='hidden' name='cal_y' 		id='cal_y'/>";
		sHtml+="<table style='width:100%;height:90px;;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;height:100%;width:100%;'>";
		sHtml+="<table style='width:100%;height:100%;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;'>";
		sHtml+="</td></tr>";
		sHtml+="</table>";
		
		sHtml+="</td></tr></table>";
		
		sHtml+="</form>";
		
		$('#dl_tmp3').remove();
		$('body').append(sHtml);
		//dlPop01('dl_tmp3',"파일 조회",700,700,false);
		
		var f = document.f_3;
		
		f.cal_cd.value 	= cal_cd;
		f.cal_y.value	= cal_y;
		
		top.popCtmCalSync(f.cal_cd.value, f.cal_y.value);
	}
	
	function ctmCalView(cal_cd, cal_y) {
		var sHtml="<div id='dl_tmp2' style='overflow:hidden;display:none;padding:0;'>";
		sHtml+="<form id='f_2' name='f_2' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' name='cal_cd' 		id='cal_cd'/>";
		sHtml+="<input type='hidden' name='cal_y' 		id='cal_y'/>";
		sHtml+="<table style='width:100%;height:90px;;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;height:100%;width:100%;'>";
		sHtml+="<table style='width:100%;height:100%;border:none;'>";
		sHtml+="<tr><td style='vertical-align:top;'>";
		sHtml+="</td></tr>";
		sHtml+="</table>";
		
		sHtml+="</td></tr></table>";
		
		sHtml+="</form>";
		
		$('#dl_tmp2').remove();
		$('body').append(sHtml);
		//dlPop01('dl_tmp3',"파일 조회",700,700,false);
		
		var f = document.f_2;
		
		f.cal_cd.value 	= cal_cd;
		f.cal_y.value	= cal_y;

		top.popCtmCalView(f.cal_cd.value, f.cal_y.value);
	}
	
	function goSearch(cal_y){
		var f_s = document.f_s;

		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>&adm=Y&cal_y="+cal_y; 
		f_s.submit();
	}
</script>

