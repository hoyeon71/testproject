<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<script src="<%=sContextPath %>/js/chart/echarts-all.js"></script>
<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);

	String c				= CommonUtil.isNull(paramMap.get("c"));
	String gridId 			= "g_"+c;
	
	String row_total_cnt 	= CommonUtil.isNull(request.getAttribute("row_total_cnt"));
	String row_yes 			= CommonUtil.isNull(request.getAttribute("row_yes"));
	String row_no 			= CommonUtil.isNull(request.getAttribute("row_no"));
%>
<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type="hidden" name="YYYY" id="YYYY"/>
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all" >
				<div id='t_<%=gridId %>' class='title_area' >
					<span><%=CommonUtil.getMessage("CATEGORY.GB.20.GB.2006") %></span>
				</div>
			</h4>		
		</td>
	</tr>
	<tr>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all" >
				검색년도
				<select id="yyyy" name="yyyy">
					<option value="${ORI_YYYY}" 	<c:if test="${YYYY eq ORI_YYYY}">selected</c:if>>${ORI_YYYY}년</option>
					<option value="${ORI_YYYY-1}" 	<c:if test="${YYYY eq ORI_YYYY-1}">selected</c:if>>${ORI_YYYY-1}년</option>
					<option value="${ORI_YYYY-2}" 	<c:if test="${YYYY eq ORI_YYYY-2}">selected</c:if>>${ORI_YYYY-2}년</option>
				</select>
			</h4>
		</td>
	</tr>
	<tr>
		<td style='vertical-align:top;'>
			<div id="main" style="width:1050px;height:400px;border:1px solid #ccc;padding:0px;"></div>
			<script type="text/javascript">
      
		        var myChart = echarts.init(document.getElementById('main'));
		        myChart.setOption({
		            tooltip : {
		                trigger: 'axis'
		            },
		            legend: {
		            	//orient : 'vertical',
		            	//x : 'left',
	                    data:['전송건수','미전송건수','전체건수']
	                },
		            toolbox: {
		                show : true,
		                feature : {
		                    mark : {show: false},
		                    dataView : {show: false, readOnly: false},
		                    magicType : {show: true, type: ['bar', 'line']},
		                    restore : {show: true},
		                    saveAsImage : {show: true}
		                }
		            },
		            calculable : false,
		            xAxis : [
		                {
		                    type : 'category',
		                    data : [${ins_date}]
		                }
		            ],
		            yAxis : [
		                {
		                    type : 'value',
		                    splitArea : {show : true}
		                }
		            ],
		            series : [
		                {
		                    name:'전송건수',
		                    type:'bar',
		                    data:[${approval_yes}]
		                },
		                {
		                    name:'미전송건수',
		                    type:'bar',
		                    data:[${approval_no}]
		                },
		                {
		                    name:'전체건수',
		                    type:'line',
		                    data:[${approval_total_cnt}]
		                }
		            ]
		        });
		        
		       
		    </script>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;'>
			<table style='width:100%;height:93px;border:none;'>
				<tr>
					<td>
						<div id="<%=gridId %>" class="ui-widget-header ui-corner-all"></div>
					</td>
				</tr>
			</table>
		</td>
	</tr>
	<tr></tr>
</table>

<script>
	
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
					{formatter:gridCellNoneFormatter,field:'c_0',id:'c_0',name:'구분',width:130,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'1월',width:75,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'2월',width:75,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'c_3',id:'c_3',name:'3월',width:75,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'c_4',id:'c_4',name:'4월',width:75,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'c_5',id:'c_5',name:'5월',width:75,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'c_6',id:'c_6',name:'6월',width:75,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'c_7',id:'c_7',name:'7월',width:75,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'c_8',id:'c_8',name:'8월',width:75,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'c_9',id:'c_9',name:'9월',width:75,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'c_10',id:'c_10',name:'10월',width:75,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'c_11',id:'c_11',name:'11월',width:75,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'c_12',id:'c_12',name:'12월',width:75,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				]
		,rows:[]
		,vscroll : false
	};
	
	$(document).ready(function(){
		viewGrid_1(gridObj,"ly_"+gridObj.id);
		getMonthData(gridObj);
		
		$("select[name='yyyy']").change(function(){
			
			var yyyy = $("select[name='yyyy']").val();
			
			var f_s = document.f_s;
			
			f_s.target = "_self";
			f_s.YYYY.value = yyyy;
			f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
			f_s.submit();
		});
	});
	

	function getMonthData(gridObj){
		var rowsObj = new Array();
		
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_0':'전체건수', <%=row_total_cnt%>
		});
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_0':'전송건수', <%=row_yes%>
		});
		
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_0':'미전송건수', <%=row_no%>
		});
		gridObj.rows = rowsObj;
		setGridRows(gridObj);
		initIme();
	}
</script>