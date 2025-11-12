<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String job_kind = "CTM";
	String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	
	s_data_center = CommonUtil.isNull(s_data_center,CommonUtil.getMessage("CTM.GB").split(",")[0]);
	
	List<CommonBean> wList = CommonUtil.getCustomCodeAndList("CTM_JOB_WORK"
															,new String[]{"s_use_yn","s_c_etc_5"}
															,new String[]{"Y",s_data_center}
							);
	
	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	
%>

<!DOCTYPE html>
<html>
<head><title><%=CommonUtil.getMessage("HOME.TITLE") %></title>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
<meta http-equiv="X-UA-Compatible" content="IE=Edge">

<!-- Tell the browser to be responsive to screen width -->
<meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">

<link href="<%=request.getContextPath() %>/dashboard/bootstrap/css/bootstrap.min.css" rel="stylesheet" type="text/css" />

<link href="<%=request.getContextPath() %>/dashboard/plugins/jvectormap/jquery-jvectormap-1.2.2.css" rel="stylesheet" type="text/css" />

<link href="<%=request.getContextPath() %>/dashboard/dist/css/AdminLTE.min.css" rel="stylesheet" type="text/css" />
<link href="<%=request.getContextPath() %>/dashboard/dist/css/skins/_all-skins.min.css" rel="stylesheet" type="text/css" />

<link href="<%=request.getContextPath() %>/dashboard/plugins/datatables/dataTables.bootstrap.css" rel="stylesheet" type="text/css" />
<link href="<%=request.getContextPath() %>/dashboard/plugins/font-awesome-4.6.3/css/font-awesome.min.css" rel="stylesheet" type="text/css" />

<link href="<%=request.getContextPath() %>/dashboard/ionicon/css/ionicons.min.css" rel="stylesheet" type="text/css" />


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
	box-shadow: 0 3px 10px rgba(0,0,0,0.15);
	-o-box-shadow: 0 3px 10px rgba(0,0,0,0.1);
	-ms-box-shadow: 0 3px 10px rgba(0,0,0,0.1);
	-moz-box-shadow: 0 3px 10px rgba(0,0,0,0.1);
	-webkit-box-shadow: 0 3px 10px rgba(0,0,0,0.1);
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
    
.dataTables_wrapper > .row:last-child {
	position: absolute;
	top: 7px;
	right: 70px;
	white-space: initial;
}
.no_padding > tr > td:FIRST-CHILD {
	padding-left:0px;
	padding-right: 0px; 
}
	
//-->
</style>

<script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/jQuery/jquery-2.2.3.min.js" ></script>

<script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/bootstrap/js/bootstrap.min.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/fastclick/fastclick.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/dist/js/app.min.js" ></script>

<script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/sparkline/jquery.sparkline.min.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/jvectormap/jquery-jvectormap-1.2.2.min.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/jvectormap/jquery-jvectormap-world-mill-en.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/slimScroll/jquery.slimscroll.min.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/chartjs/Chart.min.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/chartjs/Chart.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/chartjs/Chart.bundle.min.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/dist/js/demo.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/flot/jquery.flot.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/flot/jquery.flot.time.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/flot/jquery.flot.axislabels.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/knob/jquery.knob.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/datatables/jquery.dataTables.min.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/datatables/dataTables.bootstrap.min.js" ></script>

<script type="text/javascript" src="<%=request.getContextPath() %>/js/xhrHandler.js" ></script>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/common.js" ></script>

<script type="text/javascript">
<!--

//-->
</script>
</head>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_job_kind'  name='s_job_kind' value='<%=job_kind %>' />
	<input type='hidden' id='s_job_work'  name='s_job_work' value='<%=s_job_work %>' />
	
	<input type='hidden' id='s_data_center'  name='s_data_center' value='<%=s_data_center %>' />
</form>

<body class="hold-transition skin-blue layout-top-nav" >
	<div class="wrapper">
		<header class="main-header">
			<nav class="navbar navbar-static-top" style="background-color: white; margin-left: 0; margin-right: 0">
				<div class="container" style="margin-left: 0; margin-right: 10px; width: 100%">
					<div class="navbar-header">
						<%if("Y".equals(CommonUtil.getMessage("SITE.LOGO.YN"))){ %>
							<img src="<%=request.getContextPath() %>/imgs/common/logo.png"  style='height:40px;padding:5px 15px 0px 5px;' />
						<%} %>
						
					</div>
					
					<div class="btn-group" style='top:8px;'><button type="button" class="btn btn-primary" ><%=CommonUtil.getMessage("JOB.KIND."+job_kind) %></button></div>
					
					<div class="btn-group" style='top:8px;'>
						<button type="button" class="btn btn-success" id='btn_title' ><%=CommonUtil.getMessage("CTM."+s_data_center+".NM") %></button>
						<button type="button" class="btn btn-success dropdown-toggle" data-toggle="dropdown">
							<span class="caret"></span><span class="sr-only"></span>
						</button>
						<ul class="dropdown-menu" role="menu">
							<%
								String[] aGrp = CommonUtil.getMessage("CTM.GB").split(",");
								for(int i=0;i<aGrp.length;i++){ 
								if(s_data_center.equals(aGrp[i])){
									out.println("<script>$('#btn_title').html('"+CommonUtil.getMessage("CTM."+aGrp[i]+".NM")+"');</script>");
								}
							%>
								<li><a onclick="postHref('<%=sContextPath %>/common.do?c=c00&a=dashboard.<%=job_kind %>&s_data_center=<%=aGrp[i] %>','_self');" ><%=CommonUtil.getMessage("CTM."+aGrp[i]+".NM") %></a></li>
							<%}%>
						</ul>
					</div>
					
					<div class="btn-group" style='top:8px;'>
						<button type="button" class="btn btn-success" id='btn_title' >전체</button>
						<button type="button" class="btn btn-success dropdown-toggle" data-toggle="dropdown">
							<span class="caret"></span><span class="sr-only"></span>
						</button>
						<ul class="dropdown-menu" role="menu">
							<li><a onclick="postHref('<%=sContextPath %>/common.do?c=c00&a=dashboard.<%=job_kind %>&s_data_center=<%=s_data_center %>','_self');" >전체</a></li>
							<%for(int i=0;i<wList.size();i++){ 
								if(s_job_work.equals(wList.get(i).getC_cd())){
									out.println("<script>$('#btn_title').html('"+wList.get(i).getC_nm()+"');</script>");
								}
							%>
								<li><a onclick="postHref('<%=sContextPath %>/common.do?c=c00&a=dashboard.<%=job_kind %>&s_data_center=<%=s_data_center %>&s_job_work=<%=wList.get(i).getC_cd() %>','_self');" ><%=wList.get(i).getC_nm() %></a></li>
							<%}%>
						</ul>
					</div>
					
					<div class="navbar-custom-menu" style="padding-top: 15px">
						<span id="nowTime" class="hidden-xs" style="font-size: 19px;padding-right:20px;"></span>
					</div>
				</div>
			</nav>
		</header>
		
		<div class="content-wrapper" style="margin-left: 0px;">
        <!-- Main content -->
        <section class="content">
			<div class="row">
				<div class="col-lg-6 col-md-12">
					<div class="box">
						<!-- /.box-header -->
						<div class="box-header">
							<div class="row">
								<div class="col-sm-4 col-xs-6">
									<div class="description-block border-right" style="margin: 4px">
										<h5 class="description-header">시작시간</h5>
										<span id="startTime" class="description-percentage text-green" style="font-size: 25px">-</span>
									</div>
                                    <!-- /.description-block -->
								</div>
								<!-- /.col -->
                                <div class="col-sm-4 col-xs-6">
                                    <div class="description-block border-right" style="margin: 4px">
                                        <h5 class="description-header">종료시간</h5>
                                        <span id="endTime" class="description-percentage text-green" style="font-size: 25px">-</span>
                                    </div>
                                    <!-- /.description-block -->
                                </div>
                                <!-- /.col -->
                                <div class="col-sm-4 col-xs-6">
                                    <div class="description-block border-right" style="margin: 4px">
                                        <h5 class="description-header">진행시간</h5>
                                        <span id="runTime" class="description-percentage text-green" style="font-size: 25px">-</span>
                                    </div>
                                    <!-- /.description-block -->
                                </div>
                                <!-- /.col -->
                            </div>
                            <!-- /.row -->
                        </div>
						<div class="box-body">
                            <div class="row">
                            	<div class="col-md-12 col-sm-12">
	                                <div class="box box-success box-solid">
	                                	<div class="box-header with-border">
							            	<h3 class="box-title">진행상태</h3>
							           	</div>
							            <div class="box-body">
							            	<div class="row" style="padding-top: 30px;padding-bottom: 30px">
								         		<div class="col-md-8">
								         			<div class="progress-group">
				                                        <span class="progress-text">업무</span>
				                                        <span class="progress-number"><b id="passServer">0</b>/<b id="totalServer">0</b></span>
				                                        <div class="progress progress-sm progress-striped active">
				                                            <div id="passServerPct" class="progress-bar progress-bar-blue" style="width: 0"></div>
				                                        </div>
				                                        
				                                    </div>
				                                    <div class="progress-group">
				                                        <span class="progress-text">Job</span>
				                                        <span class="progress-number"><b id="passJob">0</b>/<b id="totalJob">0</b></span>
				                                        <div class="progress progress-sm progress-striped active">
				                                            <div id="passJobPct" class="progress-bar progress-bar-blue" style="width: 0"></div>
				                                        </div>
				                                    </div>
				                                    <div class="progress-group">
				                                        <span class="progress-text">Success Job</span>
				                                        <span class="progress-number"><b id="succJob">0</b>/<b id="totalSuccJob">0</b></span>
				
				                                        <div class="progress progress-sm progress-striped active">
				                                            <div id="succJobPct" class="progress-bar progress-bar-green" style="width: 0"></div>
				                                        </div>
				                                    </div>
				                                    <div class="progress-group">
				                                        <span class="progress-text">Fail Job</span>
				                                        <span class="progress-number"><b id="failJob">0</b>/<b id="totalFailJob">0</b></span>
				
				                                        <div class="progress progress-sm progress-striped active">
				                                            <div id="failJobPct" class="progress-bar progress-bar-red" style="width: 0"></div>
				                                        </div>
				                                    </div>
								         		</div>
								         		<div id="jobStatus" class="col-md-4" style="text-align:center;">
								         		<div id="status_box" style="display: inline-block;">
													<div style="margin-left:40px;margin-top: 60px;position: absolute;">
														<span style="font-size:35px;color:white;font-style: normal;font-weight: 600;">WAIT</span>
													
													</div>
													<div style="border:4px white solid;width:153px;height:153px;border-radius: 100px;-webkit-border-radius:100px;-moz-border-radius:100px;margin-left: 8px;  margin-top: 8px;position: absolute;" ></div>
													<div style="background-color:#737373;border:13px #737373 solid;width:170px;height:170px;border-radius: 100px;-webkit-border-radius:100px;-moz-border-radius:100px;margin-left: 0px;  margin-top: 0px; " ></div>
												</div>
								         		</div>
								         	</div>
							            </div>
							        </div>
							     </div>
                            </div>
                        </div>
                    </div>
                    
			
			<div id="sys<%=s_data_center %>" class="sys row" style='display:none;' >
                <div class="col-md-12">
                    <div class="box">
                        <div class="box-header">
                            <h3 class="box-title" style="width: 40%;float: left"><%=CommonUtil.getMessage("CTM."+s_data_center+".NM") %></h3>
                        </div>
                        <!-- /.box-header -->
                        <div id='sys<%=s_data_center %>_box' class="box-body no-padding" >
                            
                        </div>
                        
                    </div>
                    
                </div>
            </div>
                               
                </div>
                
                <div class="col-lg-6 col-md-12">
	                <div class="col-lg-12 col-md-12 no-padding">
	                    <div class="box box-success">
	                        <div class="box-header">
	                            <h3 class="box-title" style="width: 100%;float: left">Processing Job List</h3>
	                        </div>
	                        <!-- /.box-header -->
	                        <div class="box-body" style="height: 455px">
	                            <table id="tb_run" class="table table-bordered table-hover">
	                                <thead>
	                                	<tr>
		                                    <th>Server</th>
		                                    <th>Job</th>
		                                    <th>Start</th>
		                                    <th>End</th>
		                                    <th>Status</th>
	                                	</tr>
	                                </thead>
	                                <tbody >
	                                </tbody>
	                            </table>
	                        </div>
	                    </div>
                    </div>
                    <div class="col-lg-12 col-md-12 no-padding">
	                    <div class="box box-danger">
	                        <div class="box-header">
	                            <h3 class="box-title" style="width: 40%;float: left">Fail Job List</h3>
	                        </div>
	                        <!-- /.box-header -->
	                        <div class="box-body" style="height: 300px">
	                            <table id="tb_fail" class="table table-bordered table-hover">
	                                <thead>
	                                	<tr>
		                                    <th>Server</th>
		                                    <th>Job</th>
		                                    <th>Start</th>
		                                    <th>End</th>
	                                	</tr>
	                                </thead>
	                                <tbody style='color:red'>
	                                </tbody>
	                            </table>
	                        </div>
	                    </div>
	                </div>
                </div>
                
            </div>
        </section>
    </div>
    	
    <div class="control-sidebar-bg"></div>
    
    
<!-- dummy -->
    
    <div class="col-sm-4 col-xs-6"  id='_grp' style="display:none;" >
		<table class="table no-margin">
			<colgroup>
				<col width="40%" >
				<col width="55%">
				<col width="5%">
			</colgroup>
			<tbody class="no_padding">
				<tr >
		            <td class="grpNm" style='text-align:center;'></td>
		            <td style='text-align:center;'>
		                <div class="progress progress-sm progress-striped active">
		                    <div class="grpPct"  style="width: 0"></div>
		                </div>
		            </td>
		            <td style='text-align:center;'><span class="grpCnt" ></span></td>
		        </tr>
			</tbody>
		</table>
	</div>
    
	<div id="status_wait" style="display:none;">
		<div style="margin-left:40px;margin-top: 60px;position: absolute;">
			<span style="font-size:35px;color:white;font-style: normal;font-weight: 600;">WAIT</span>
		</div>
		<div style="border:4px white solid;width:153px;height:153px;border-radius: 100px;-webkit-border-radius:100px;-moz-border-radius:100px;margin-left: 8px;  margin-top: 8px;position: absolute;" ></div>
		<div style="background-color:#737373;border:13px #737373 solid;width:170px;height:170px;border-radius: 100px;-webkit-border-radius:100px;-moz-border-radius:100px;margin-left: 0px;  margin-top: 0px; " ></div>
	</div>
	   <div id="status_run" style="display:none;">
		<div style="font-size:100px;color:white;margin-left:42px;margin-top: 15px;position: absolute;">
			<span class="fa fa-refresh fa-spin" ></span>
		</div>
		<div style="border:4px white solid;width:153px;height:153px;border-radius: 100px;-webkit-border-radius:100px;-moz-border-radius:100px;margin-left: 8px;  margin-top: 8px;position: absolute;" ></div>
		<div style="background-color:#f39c12;border:13px #f39c12 solid;width:170px;height:170px;border-radius: 100px;-webkit-border-radius:100px;-moz-border-radius:100px;margin-left: 0px;  margin-top: 0px; " ></div>
	</div>
	   <div id="status_end" style="display:none;">
		<div style="margin-left:46px;margin-top: 60px;position: absolute;">
			<span style="font-size:35px;color:white;font-style: normal;font-weight: 600;">END</span>
		</div>
		<div style="border:4px white solid;width:153px;height:153px;border-radius: 100px;-webkit-border-radius:100px;-moz-border-radius:100px;margin-left: 8px;  margin-top: 8px;position: absolute;" ></div>
		<div style="background-color:#00a65a;border:13px #00a65a solid;width:170px;height:170px;border-radius: 100px;-webkit-border-radius:100px;-moz-border-radius:100px;margin-left: 0px;  margin-top: 0px; " ></div>
	</div>


<script type='text/javascript'>

var tb_run = $('#tb_run').DataTable({
	"paging": false
	,"lengthChange": false
	,"oLanguage" : {"sZeroRecords":"","sEmptyTable":""}
	,"searching": false
	,"info": false
	,"autoWidth": false
	,"ordering": false
	//,"pageLength" : 3
	//,"pagingType" : 'simple'
	//,"order" : [[3,"desc"]]
});

var tb_fail = $('#tb_fail').DataTable({
	"paging": false
	,"lengthChange": false
	,"oLanguage" : {"sZeroRecords":"","sEmptyTable":""}
	,"searching": false
	,"info": false
	,"autoWidth": false
	,"ordering": false
	//,"pageLength" : 3
	//,"pagingType" : 'simple'
	//,"order" : [[3,"desc"]]
});


$(document).ready(function(){
	getDateTime();
	
	getDataList('FAIL');
	getDataList('RUN');
	getDataList('TOTAL')
	getDataList('SVR_WORK')
});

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


function getDataList(gb){
	
	var url = "<%=sContextPath %>/common.do?c=c00&a=dashboard.data_ctm&gb="+gb;
	
	var xhr = new XHRHandler( url, f_s
			,function(){
				var xmlDoc = this.req.responseXML;
				if(xmlDoc==null){
					return false;
				}
				if($(xmlDoc).find('doc').length == 0){
					return false;
				}
				$(xmlDoc).find('doc').each(function(){
					
					var items = $(this).find('items');
					
					if(items.find('error').length > 0){
						alert($(this).text());
						return false;
					}
					
					var rowsObj = new Array();
					if(items.attr('cnt')=='0'){
					}else{
						rowsObj = $.parseJSON($(this).find('json').text());
						
					}
					
					if(gb=='FAIL'){
						tb_fail.clear();
						$.each(rowsObj,function(idx,data){
							tb_fail.row.add([
								rowsObj[idx].cmd_node
								,rowsObj[idx].job_id
								,rowsObj[idx].start_date
								,rowsObj[idx].end_date
								
							]);
						});	
						tb_fail.draw();
						
						setTimeout(function(){
							getDataList(gb);
						}, 5000);
						
					}else if(gb=='RUN'){
						tb_run.clear();
						$.each(rowsObj,function(idx,data){
							tb_run.row.add([
								rowsObj[idx].cmd_node
								,rowsObj[idx].job_id
								,rowsObj[idx].start_date
								,rowsObj[idx].end_date
								,rowsObj[idx].job_status_nm_c
							]);
						});	
						tb_run.draw();
						
						setTimeout(function(){
							getDataList(gb);
						}, 5000);
					}else if(gb=='TOTAL'){
						var cnt_total = 0;
						var cnt_wait = 0;
						var cnt_running = 0;
						var cnt_error = 0;
						var cnt_success = 0;
						var cnt_end = 0;
						
						var grp_cnt = 0;
						var grp_cnt_w = 0;
						var grp_cnt_end = 0;
						
						var start_date = '';
						var end_date = '';
						var elapsed_time = '';
						$.each(rowsObj,function(idx,data){
							cnt_total = parseInt(rowsObj[idx].cnt_total,10);
							cnt_wait = parseInt(rowsObj[idx].cnt_wait,10);
							cnt_running = parseInt(rowsObj[idx].cnt_running,10);
							cnt_error = parseInt(rowsObj[idx].cnt_error,10);
							cnt_success = parseInt(rowsObj[idx].cnt_success,10);
							
							cnt_end = cnt_error+cnt_success;
							
							grp_cnt = parseInt(rowsObj[idx].grp_cnt,10);
							grp_cnt_w = parseInt(rowsObj[idx].grp_cnt_w,10);
							grp_cnt_end = grp_cnt-grp_cnt_w;
							
							start_date = rowsObj[idx].start_date;
							end_date = rowsObj[idx].end_date;
							elapsed_time = rowsObj[idx].elapsed_time;
							
						});	
						
						if(''!=start_date){
							$('#startTime').text(start_date.substring(8,10)+':'+start_date.substring(10,12)+':'+start_date.substring(12,14));
							$('#runTime').text(elapsed_time);
							
							if(cnt_end==cnt_total){
								$('#endTime').text(end_date.substring(8,10)+':'+end_date.substring(10,12)+':'+end_date.substring(12,14));
								
								$('#status_box').html($('#status_end').html());
							}else{
								$('#endTime').text("-");
								$('#status_box').html($('#status_run').html());
							}
						}else{
							$('#startTime').text("-");
							$('#runTime').text("-");
							$('#endTime').text("-");
							$('#status_box').html($('#status_wait').html());
						}
						
						$('#totalServer').text(grp_cnt);
						$('#passServer').text(grp_cnt_end);
						$('#passServerPct').css("width","0").css("width",Math.ceil((grp_cnt_end/grp_cnt) * 100)+"%");
						
						$('#totalJob').text(cnt_total);
						$('#passJob').text(cnt_end);
						$('#passJobPct').css("width","0").css("width",Math.ceil((cnt_end/cnt_total) * 100)+"%");
						
						$('#totalSuccJob').text(cnt_total);
						$('#succJob').text(cnt_success);
						$('#succJobPct').css("width","0").css("width",Math.ceil((cnt_success/cnt_total) * 100)+"%");
						
						$('#totalFailJob').text(cnt_total);
						$('#failJob').text(cnt_error);
						$('#failJobPct').css("width","0").css("width",Math.ceil((cnt_error/cnt_total) * 100)+"%");
						
						
						setTimeout(function(){
							getDataList(gb);
						}, 5000);
						
					}else if(gb=='SVR_WORK'){
						var mGb = new Map();
						var mGrp = new Map();
						$.each(rowsObj,function(idx,data){
							var svr_grp = rowsObj[idx].svr_grp;
							var work_grp = rowsObj[idx].work_grp;
							
							if(!mGb.get(svr_grp)) mGb.put(svr_grp,[]);
							mGb.get(svr_grp).push(rowsObj[idx]);
							
							mGrp.put(work_grp,svr_grp);
							
						});	
						
						$('.sys').each(function(){
							var sTmp = $(this).attr('id');
							sTmp = sTmp.substring(3);
							if( mGb.containsKey(sTmp) ) $(this).show();
							else $(this).hide();
						});
						
						$('.grp').each(function(){
							var sTmp = $(this).attr('id');
							sTmp = sTmp.substring(3);
							if( !mGrp.containsKey(sTmp) ) $(this).remove();
						});
						
						var keys = mGb.keys();
						for(var i=0;i<keys.length;i++){
							var aTmp = mGb.get(keys[i]);
							
							for(var j=0;j<aTmp.length;j++){
								var jObj = aTmp[j];
								
								var svr_grp = jObj.svr_grp;
								var work_grp = jObj.work_grp;
								
								if( $('#grp'+work_grp).length<1 ){
									var _grp = $('#_grp').clone();
									_grp.attr('id','grp'+work_grp);
									$('#sys'+keys[i]+'_box').append(_grp);
									$('#grp'+work_grp+' .grpNm').text(work_grp);
									$('#grp'+work_grp).show();
								}
								
								
								var cnt_total = parseInt(jObj.cnt_total,10);
								var cnt_wait = parseInt(jObj.cnt_wait,10);
								var cnt_running = parseInt(jObj.cnt_running,10);
								var cnt_error = parseInt(jObj.cnt_error,10);
								var cnt_success = parseInt(jObj.cnt_success,10);
								
								var cnt_end = cnt_error+cnt_success;
								
								if (cnt_error > 0) {
									$('#grp'+work_grp+' .grpPct').attr('class','grpPct progress-bar progress-bar-red');
									$('#grp'+work_grp+' .grpCnt').attr('class','grpCnt badge bg-red');
								}else if (cnt_end == cnt_total) {
									$('#grp'+work_grp+' .grpPct').attr('class','grpPct progress-bar progress-bar-green');
									$('#grp'+work_grp+' .grpCnt').attr('class','grpCnt badge bg-green');
								}else if (cnt_wait == cnt_total) {
									$('#grp'+work_grp+' .grpPct').attr('class','grpPct progress-bar progress-bar-yellow');
									$('#grp'+work_grp+' .grpCnt').attr('class','grpCnt badge');
								}else {
									$('#grp'+work_grp+' .grpPct').attr('class','grpPct progress-bar progress-bar-yellow');
									$('#grp'+work_grp+' .grpCnt').attr('class','grpCnt badge bg-yellow');
								}
								
								$('#grp'+work_grp+' .grpCnt').text(cnt_end + "/" + cnt_total);
								$('#grp'+work_grp+' .grpPct').css("width","0").css("width",Math.ceil((cnt_end/cnt_total) * 100)+"%");
							}
							
						}
						
						
						setTimeout(function(){
							getDataList(gb);
						}, 5000);
					}
					
				});
			}
	, null );
	
	xhr.sendRequest();
}


</script>


</body>
</html>
