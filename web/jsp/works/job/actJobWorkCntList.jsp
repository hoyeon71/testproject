<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"),curOrderYmd);
	
	
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' name='s_job_kind' value='<%=s_job_kind %>' />
					<input type='hidden' name='s_svr_cg' value='WORK' />
					
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("CATEGORY.GB.15.GB."+c.substring(1)) %></span>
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
					
				</div>
			</h4>
		</td>
	</tr>
</table>
	
<script>
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = '';
		var job_work = getCellValue(gridObj,row,'job_work');
		var cnt_total = getCellValue(gridObj,row,'cnt_total');
		
		if(columnDef.id=='down' && cnt_total!='0'){
			ret = "<a href='#' onclick=\"goExcel('"+job_work+"');\" />[Down]</a>";
		}
		
		return ret;
	}
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'기준일',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'job_work',id:'job_work',name:'업무그룹코드',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'job_work_nm',id:'job_work_nm',name:'업무그룹명',width:180,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'cnt_svr',id:'cnt_svr',name:'서버',width:80,headerCssClass:'cellCenter',cssClass:'cellRight'}
	   		,{formatter:gridCellNoneFormatter,field:'cnt_total',id:'cnt_total',name:'작업',width:100,headerCssClass:'cellCenter',cssClass:'cellRight'}
	   		,{formatter:gridCellCustomFormatter,field:'down',id:'down',name:'다운로드',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
		viewGrid_1(gridObj,'ly_'+gridObj.id);
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_svr_grp' name='s_svr_grp' >";
		<%
		String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
		for(int i=0;i<aGrp.length;i++){
			if("DR".equals(s_job_kind) && !aGrp[i].startsWith("DR-")) continue;
		%>
		icons += "<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("SVR.SYS.GB."+aGrp[i]+"") %></option>";	
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_svr_grp'),'<%=s_svr_grp %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "기준일 : <input type='text' id='s_order_ymd' name='s_order_ymd' style='width:70px;' value='<%=s_order_ymd %>' />"
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		$("#s_order_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCal(this.id,'yymmdd');
		});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getActJobWorkCntList();
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		getActJobWorkCntList();
		
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}

	function goExcel(job_work){
		var f_s = document.f_s;
		
		var url = "<%=sContextPath %>/works.do?c=<%=c %>_excel&lk_sort_yn=Y&s_job_work="+job_work;
		
		<%
		if("IPL".equals(s_job_kind)) out.println("url+='&s_plan='+job_work;"); 
		%>
		
		f_s.target = "_blank";
		f_s.action = url; 
		f_s.submit();
	}
	
	function getActJobWorkCntList(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobWorkCntList';
		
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
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(items.attr('cnt'))+' ]');
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	
</script>

