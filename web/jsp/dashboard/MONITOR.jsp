<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String job_kind = "MONITOR";
	List<CommonBean> wList = CommonUtil.getCustomCodeAndList("JOB_WORK"
															,new String[]{"s_use_yn","s_c_etc_4"}
															,new String[]{"Y",job_kind}
							);
	
	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	
	String[] aGb = CommonUtil.getMessage("SVR.SYS.GB").split(",");
	String[] bGb = null;
%>

<!DOCTYPE html>
<html>
<head>
<title><%=CommonUtil.getMessage("HOME.TITLE") %></title>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
<meta http-equiv="X-UA-Compatible" content="IE=Edge">

<!-- Tell the browser to be responsive to screen width -->
<meta
	content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no"
	name="viewport">

<link
	href="<%=request.getContextPath() %>/dashboard/bootstrap/css/bootstrap.min.css"
	rel="stylesheet" type="text/css" />

<link
	href="<%=request.getContextPath() %>/dashboard/plugins/jvectormap/jquery-jvectormap-1.2.2.css"
	rel="stylesheet" type="text/css" />

<link
	href="<%=request.getContextPath() %>/dashboard/dist/css/AdminLTE.min.css"
	rel="stylesheet" type="text/css" />
<link
	href="<%=request.getContextPath() %>/dashboard/dist/css/skins/_all-skins.min.css"
	rel="stylesheet" type="text/css" />

<link
	href="<%=request.getContextPath() %>/dashboard/plugins/datatables/dataTables.bootstrap.css"
	rel="stylesheet" type="text/css" />
<link
	href="<%=request.getContextPath() %>/dashboard/plugins/font-awesome-4.6.3/css/font-awesome.min.css"
	rel="stylesheet" type="text/css" />

<link
	href="<%=request.getContextPath() %>/dashboard/ionicon/css/ionicons.min.css"
	rel="stylesheet" type="text/css" />


<style type="text/css">
<!--
.badge {
	width: 47px;
	font-size: 13px;
}

.demo-container {
	box-sizing: border-box;
	width: 550px;
	height: 200px;
	padding: 20px 15px 15px 15px;
	margin: 15px auto 30px auto;
	border: 1px solid #ddd;
	background: #fff;
	background: linear-gradient(#f6f6f6 0, #fff 50px);
	background: -o-linear-gradient(#f6f6f6 0, #fff 50px);
	background: -ms-linear-gradient(#f6f6f6 0, #fff 50px);
	background: -moz-linear-gradient(#f6f6f6 0, #fff 50px);
	background: -webkit-linear-gradient(#f6f6f6 0, #fff 50px);
	box-shadow: 0 3px 10px rgba(0, 0, 0, 0.15);
	-o-box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
	-ms-box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
	-moz-box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
	-webkit-box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
}

.demo-placeholder {
	width: 100%;
	height: 100%;
	font-size: 14px;
	line-height: 1.2em;
}

.dataTables_paginate {
	width: 150px;
}

.dataTables_wrapper>.row:last-child {
	position: absolute;
	top: 7px;
	right: 70px;
	white-space: initial;
}

.no_padding>tr>td:FIRST-CHILD {
	padding-left: 0px;
	padding-right: 0px;
}
//
-->
</style>

<script type="text/javascript"
	src="<%=request.getContextPath() %>/dashboard/plugins/jQuery/jquery-2.2.3.min.js"></script>

<script type="text/javascript"
	src="<%=request.getContextPath() %>/dashboard/bootstrap/js/bootstrap.min.js"></script>
<script type="text/javascript"
	src="<%=request.getContextPath() %>/dashboard/plugins/fastclick/fastclick.js"></script>
<script type="text/javascript"
	src="<%=request.getContextPath() %>/dashboard/dist/js/app.min.js"></script>

<script type="text/javascript"
	src="<%=request.getContextPath() %>/dashboard/plugins/sparkline/jquery.sparkline.min.js"></script>
<script type="text/javascript"
	src="<%=request.getContextPath() %>/dashboard/plugins/jvectormap/jquery-jvectormap-1.2.2.min.js"></script>
<script type="text/javascript"
	src="<%=request.getContextPath() %>/dashboard/plugins/jvectormap/jquery-jvectormap-world-mill-en.js"></script>
<script type="text/javascript"
	src="<%=request.getContextPath() %>/dashboard/plugins/slimScroll/jquery.slimscroll.min.js"></script>
<script type="text/javascript"
	src="<%=request.getContextPath() %>/dashboard/plugins/chartjs/Chart.min.js"></script>
<script type="text/javascript"
	src="<%=request.getContextPath() %>/dashboard/plugins/chartjs/Chart.js"></script>
<script type="text/javascript"
	src="<%=request.getContextPath() %>/dashboard/plugins/chartjs/Chart.bundle.min.js"></script>
<script type="text/javascript"
	src="<%=request.getContextPath() %>/dashboard/dist/js/demo.js"></script>
<script type="text/javascript"
	src="<%=request.getContextPath() %>/dashboard/plugins/flot/jquery.flot.js"></script>
<script type="text/javascript"
	src="<%=request.getContextPath() %>/dashboard/plugins/flot/jquery.flot.time.js"></script>
<script type="text/javascript"
	src="<%=request.getContextPath() %>/dashboard/plugins/flot/jquery.flot.axislabels.js"></script>
<script type="text/javascript"
	src="<%=request.getContextPath() %>/dashboard/plugins/knob/jquery.knob.js"></script>
<script type="text/javascript"
	src="<%=request.getContextPath() %>/dashboard/plugins/datatables/jquery.dataTables.min.js"></script>
<script type="text/javascript"
	src="<%=request.getContextPath() %>/dashboard/plugins/datatables/dataTables.bootstrap.min.js"></script>

<script type="text/javascript"
	src="<%=request.getContextPath() %>/js/xhrHandler.js"></script>
<script type="text/javascript"
	src="<%=request.getContextPath() %>/js/common.js"></script>

<script type="text/javascript">
<!--

//-->
</script>
<style>
/* td {
	border: 1px solid #999;
	padding: 0.1em 1em;
} */
</style>
</head>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_job_kind' name='s_job_kind'
		value='<%=job_kind %>' /> <input type='hidden' id='s_job_work'
		name='s_job_work' value='<%=s_job_work %>' />

</form>

<body class="hold-transition skin-blue layout-top-nav">

	<div>
		<header class="main-header">
			<nav class="navbar navbar-static-top"
				style="background-color: white; margin-left: 0; margin-right: 0">
				<div class="container"
					style="margin-left: 0; margin-right: 10px; width: 100%">
					<div class="navbar-header">
						<%if("Y".equals(CommonUtil.getMessage("SITE.LOGO.YN"))){ %>
						<img src="<%=request.getContextPath() %>/imgs/common/logo.png"
							style='height: 40px; padding: 5px 15px 0px 5px;' />
						<%} %>

					</div>

					<div class="btn-group" style='top: 8px;'>
						<button type="button" class="btn btn-primary" style='border-top-right-radius: 5px; border-bottom-right-radius: 5px;'><%=CommonUtil.getMessage("JOB.KIND."+job_kind) %></button>
						        
						<!-- <button id="btn_Error" type="button" class="btn btn-primary" style="margin-left: 20px; border-top-left-radius: 5px; border-bottom-left-radius: 5px; " onclick="getMonitorList('C')">오류</button>
						<button id="btn_Warning" type="button" class="btn btn-primary" onclick="getMonitorList('W')">주의</button> 
						<button id="btn_Total" type="button" class="btn btn-primary" onclick="getMonitorList('')">전체</button>   -->
					</div>
					<div class="btn-group" style='top: 8px;'>
						<!-- <button type="button" class="btn btn-success" id='btn_title' >전체</button>
						<button type="button" class="btn btn-success dropdown-toggle" data-toggle="dropdown"> 
							<span class="caret"></span><span class="sr-only"></span> 
						</button> -->
						<ul class="dropdown-menu" role="menu">
							<li><a
								onclick="postHref('<%=sContextPath %>/common.do?c=c00&a=dashboard.<%=job_kind %>','_self');">전체</a></li>
							<%for(int i=0;i<wList.size();i++){ 
								if(s_job_work.equals(wList.get(i).getC_cd())){
									out.println("<script>$('#btn_title').html('"+wList.get(i).getC_nm()+"');</script>");
								}
							%>
							<li><a
								onclick="postHref('<%=sContextPath %>/common.do?c=c00&a=dashboard.<%=job_kind %>&s_job_work=<%=wList.get(i).getC_cd() %>','_self');"><%=wList.get(i).getC_nm() %></a></li>
							<%}%>
						</ul>
					</div>

					<div class="navbar-custom-menu" style="padding-top: 15px">
						<span id="nowTime" class="hidden-xs"
							style="font-size: 19px; padding-right: 20px;"></span>
					</div>
				</div>
			</nav>
		</header>

		<div align='right' class='btn_area' style='margin-right:30px;' >    
					<%
					bGb = CommonUtil.getMessage("MON.STATUS.GB").split(",");
					for(int i=0;i<bGb.length;i++){
						out.println("[ <img src='"+sContextPath+"/imgs/icon_s/chk-"+bGb[i]+".png' style='vertical-align: middle' /> : "+ CommonUtil.getMessage("MON.STATUS.GB."+bGb[i])+"]");  
					}  
					%>
		</div> 
 
		<div class="box box-success"
			style="margin-top: 10px; overflow: auto; word-break: break-all;">
			<div class="box-header"
				style="margin-left: 0px; margin-top: 0px; width: 100%; overflow: normal; float: right;">
				<table class="box-body" width="100%" id=tb_monitor style="">
				</table>
			</div>
		</div>

	</div>


	<script type='text/javascript'>

$(document).ready(function(){
	getMonitorList('');
	getDateTime();
});

var wtime;
var ctime;
var otime;
var time;

var date = new Date();
var year = date.getFullYear();
var month = new String(date.getMonth()+1);
var day = new String(date.getDate());

if(month.length == 1){ 
	  month = "0" + month; 
	} 
	if(day.length == 1){ 
	  day = "0" + day; 
	} 

var today = year+""+month+""+day; 
//alert(year+""+month+""+day);

function getMonitorList(gb){
	
	var url = "<%=sContextPath %>/common.do?c=c00&a=dashboard.data_mon&gb="+gb;
	
	var xhr = new XHRHandler( url, null
			,function(){
				var xmlDoc = this.req.responseXML;
				if(xmlDoc==null){
					return false;
				}
				if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
					return false;
				}
				$(xmlDoc).find('doc').each(function(){
					
					var items = $(this).find('items');
					
					if(items.find('error').length > 0){
						alert($(this).text());
						return false;
					}
					
					var rowsObj = new Array();
					
					$("#tb_monitor").empty();
					
					if(items.attr('cnt')=='0'){
					}else{
						rowsObj = $.parseJSON($(this).find('json').text());
						var system_gb 	= "";
						var category 	= "";
						var tableId 	= "";
				    	//var arrname 	= ['서버','OS', 'DB', 'WAS', 'WEB', 'APP', 'ETC'];
				    	var arrname  	= new Array();
				    	
				    	var arrLength = Object.keys($.parseJSON(rowsObj[0].chk_content)).length;
				    	var echoJason = $.parseJSON(rowsObj[0].chk_content);
				    	
				    	arrname = Object.getOwnPropertyNames(echoJason);    
				    	arrname.unshift('서버');
     
						var tb_moniter 		= document.getElementById("tb_monitor");
						var tb_moniter_tr 	= document.createElement( "TR" );
						var tb_moniter_td 	= document.createElement( "TD" );
						var tb_num 			= 0;
						tb_moniter.overflow = "auto";
						
						var table_count = 0;
						$.each(rowsObj,function(idx,data){
							if(system_gb != rowsObj[idx].system_gb || category != rowsObj[idx].category) {
								table_count++;
 								system_gb = rowsObj[idx].system_gb;
 								category = rowsObj[idx].category;
							}
						});
						
						system_gb 	= "";
						category	= "";
						var html 	= "";
						$.each(rowsObj,function(idx,data){
							
							var table = ""; 
							var tr = "";
							var td = "";
							if(system_gb != rowsObj[idx].system_gb || category != rowsObj[idx].category) {

								if(tb_num%4 == 0) {
									tb_moniter_tr = document.createElement( "TR" );
									tb_moniter.appendChild( tb_moniter_tr );
									tb_moniter_tr.vAlign = "top";
								}
								tb_moniter_td = document.createElement( "TD" ); 
								tb_moniter_tr.appendChild( tb_moniter_td ); 
								
								//테이블
								table = document.createElement( "TABLE" );
								table.id = 'tb_monitor_' + (++tb_num);
								tableId = table.id;   
								table.width = "98%";
								table.border="1px"; 
								//table.style.padding = "5px";    
								table.style.margin = "5px";
								tb_moniter_td.appendChild(table);
								
								//헤더(시스템구분 - 카테고리)
								tr = document.createElement( "TR" );
							    td = document.createElement( "TD" );
							    table.appendChild( tr );
							    <%
		                        for(int i=0;i<aGb.length;i++){
		                           out.println("if('" + aGb[i] + "' == rowsObj[idx].system_gb) { ");
		                           out.println("td.innerHTML = '" + CommonUtil.getMessage("SVR.SYS.GB."+aGb[i]) + "';");
		                           out.println("}");
		                        }
							    %>
							       
		                        table.appendChild( tr ); 
		                        td.style.padding = "2px";       
		                        td.innerHTML +=  " - " + rowsObj[idx].category;
		                        td.width = "120px";
		                        td.colSpan = 7;           
		                        td.bgColor = "#A9D0F5";        
		                        tr.appendChild( td );
		                          
							    //헤더(서버 ,OS ,DB ,WAS ,WEB ,APP ,ETC)
							    tr = document.createElement( "TR" ); 
							    table.appendChild( tr ); 
							    for(var i=0; i<7; i++) {
								    td = document.createElement( "TD" );  
								    td.width = "100px";      
									td.innerHTML = "<font size='2px'>" + " "+ arrname[i]; + "</font>"  
									td.align = "center"; 
									td.width = "20px";
								    tr.appendChild( td );
							    }
							    
							    tr = document.createElement( "TR" ); 
							    table.appendChild( tr ); 
							    
								system_gb = rowsObj[idx].system_gb;
								category = rowsObj[idx].category;
								
							}
							//내용
							var table = document.getElementById(tableId);
							var row = table.insertRow( table.rows.length );
							
							
							for(var i=0; i<7; i++) {
								var cell = row.insertCell(i);
								if(i == 0) {
									cell.align = "left";    
									cell.width = "100px";  
									cell.style.paddingLeft = "3px";  
									if(rowsObj[idx].ins_date != today || rowsObj[idx].job_status == '01'){
										cell.innerHTML = "<font size='1.8px' color='red'>" + rowsObj[idx].cmd_node; + "</font>"	
									}  
									else{
										cell.innerHTML = "<font size='1.8px'>" + rowsObj[idx].cmd_node; + "</font>"
									}
									 
						    	} 
								else 
								{
	 								var content = 'JSON.parse(rowsObj[idx].chk_content).' + arrname[i];
	 								var contentVal = eval(content);
	 								
	 								switch(contentVal){
	 								case 'W': 
	 									cell.align = "center";
	 									cell.innerHTML = "<img src='<%=request.getContextPath() %>/imgs/icon_s/chk-11.png' style='width:14px;height:14px;' />";
	 								break;
	 								
	 								case 'C' : 
	 									cell.align = "center";
	 									cell.innerHTML = "<img src='<%=request.getContextPath() %>/imgs/icon_s/chk-12.png' style='width:14px;height:14px;' />";
	 								break;
	 								
	 								case 'E' : 
	 									cell.align = "center";
	 									cell.innerHTML = "<img src='<%=request.getContextPath() %>/imgs/icon_s/chk-10.png' style='width:14px;height:14px;' />";
	 								break;
	 								
	 								case 'O' : 
	 									cell.align = "center";
	 									cell.innerHTML = "<img src='<%=request.getContextPath() %>/imgs/icon_s/chk-04.png' style='width:14px;height:14px;' />";
	 								break;
	 								} 
						    	}
							}
						});
						
						
			 			if(gb == 'C'){
								clearTimeout(wtime);
								clearTimeout(time);
							    clearTimeout(ctime);
							ctime = setTimeout(function(){
								getMonitorList('C');
							}, 60000);
						}
						else if(gb == 'W'){
								clearTimeout(ctime);
								clearTimeout(wtime);
								clearTimeout(time);
							wtime = setTimeout(function(){
								getMonitorList('W');
							}, 60000);
						}
						else {
								clearTimeout(ctime);
								clearTimeout(wtime);
								clearTimeout(time);
							time = setTimeout(function(){
								getMonitorList('');
							}, 60000);
						}  
					}
				});
			}
	, null );
	
	xhr.sendRequest();
}


function getDateTime(){ 
	var url = '<%=sContextPath %>/common.do?a=dashboard&c=cData&itemGb=curDateTime';
	
	var xhr = new XHRHandler( url, null
			,function(){
				var xmlDoc = this.req.responseXML;
				if(xmlDoc==null){
					return false;
				}
				if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
					return false;
				}
				$(xmlDoc).find('doc').each(function(){
					
					var items = $(this).find('items');
					
					var ymdhms = '';
					var ymdhms_1 = '';
					items.find('item').each(function(i){
						ymdhms = $(this).find('ymdhms').text();
						ymdhms_1 = $(this).find('ymdhms_1').text();
					});
					
					$('#nowTime').html(ymdhms_1);
					
					  setTimeout(function(){
						getDateTime();
					}, 1000);   
				});
			}
	, null );
	
	xhr.sendRequest();
}

</script>


</body>
</html>
