<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String job_id = CommonUtil.isNull(paramMap.get("job_id"));
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	
	String curY = curOrderYmd.substring(0,4);
	String s_year = CommonUtil.isNull(paramMap.get("s_year"),curY);
	String s_month = CommonUtil.isNull(paramMap.get("s_month"),curOrderYmd.substring(4,6));
	
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='job_id' name='job_id' value='<%=job_id %>' />
					
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=job_id %></span>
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
	<!-- tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
					
				</div>
			</h4>
		</td>
	</tr-->
</table>

<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
			{formatter:gridCellNoneFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'기준일',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'order_w',id:'order_w',name:'요일',width:40,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			
			,{formatter:gridCellNoneFormatter,field:'run_cnt',id:'run_cnt',name:'RunCnt',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'job_status_nm_c',id:'job_status_nm_c',name:'상태',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'start_date',id:'start_date',name:'시작일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'end_date',id:'end_date',name:'종료일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'elapsed_time',id:'elapsed_time',name:'경과시간',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
			,{formatter:gridCellNoneFormatter,field:'bypass_yn',id:'bypass_yn',name:'ByPass',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'force_ok',id:'force_ok',name:'ForceOk',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			,{formatter:gridCellNoneFormatter,field:'cmd_node_r',id:'cmd_node_r',name:'작업서버',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
			,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
// 		viewGrid_1(gridObj,'ly_'+gridObj.id);
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_month' name='s_month' >";
<%
		String[] months = CommonUtil.getMessage("CAL.MONTH").split(",");
		for(int i=0;i<months.length;i++){
%>
		icons += "<option value='<%=months[i] %>' ><%=months[i]+"월" %></option>";	
<%
		}	
%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_month'),'<%=s_month %>');

		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_year' name='s_year' >";
		icons += "<option value='<%=(Integer.parseInt(curY)-1) %>' ><%=(Integer.parseInt(curY)-1)+"년" %></option>";	
		icons += "<option value='<%=curY %>' ><%=curY+"년" %></option>";	
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_year'),'<%=s_year %>');
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getActJobHisList();
		});
		
		getActJobHisList();
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function getActJobHisList(){
		try{viewProgBar(true);}catch(e){}
		//$('#ly_total_cnt').html('');
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemType=json&itemGb=actJobHisList';
		
		var xhr = new XHRHandler( url, f_s
				,function(){
					var json = null;
					try{
						json = $.parseJSON(this.req.responseText);
					}catch(e){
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
					}
							
					var rowsObj = new Array();
					if(json.length=='0'){
					}else{
						rowsObj = json;
						
						$( "#btn_excel" ).show();
					}
					
					gridObj.rows = rowsObj;
					setGridRows(gridObj);
					//$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
					
					//컬럼 자동 조정 기능
					$('body').resizeAllColumns();
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	
</script>

