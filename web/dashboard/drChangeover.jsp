<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>Dashboard</title>
    <!-- Tell the browser to be responsive to screen width -->
    <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
    <!-- Bootstrap 3.3.6 -->
    <link rel="stylesheet" href="<%=request.getContextPath() %>/dashboard/bootstrap/css/bootstrap.min.css">
    <!-- Font Awesome -->
    <!-- jvectormap -->
    <link rel="stylesheet" href="<%=request.getContextPath() %>/dashboard/plugins/jvectormap/jquery-jvectormap-1.2.2.css">
    <!-- Theme style -->
    <link rel="stylesheet" href="<%=request.getContextPath() %>/dashboard/dist/css/AdminLTE.min.css">
    <!-- AdminLTE Skins. Choose a skin from the css/skins
         folder instead of downloading all of them to reduce the load. -->
    <link rel="stylesheet" href="<%=request.getContextPath() %>/dashboard/dist/css/skins/_all-skins.min.css">
    
    <!-- DataTables -->
	<link rel="stylesheet" href="<%=request.getContextPath() %>/dashboard/plugins/datatables/dataTables.bootstrap.css">

	<link rel="stylesheet" href="<%=request.getContextPath() %>/dashboard/plugins/font-awesome-4.6.3/css/font-awesome.min.css">

    <link rel="stylesheet" href="<%=request.getContextPath() %>/dashboard/ionicon/css/ionicons.min.css">
<style>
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
</style>


    <!-- jQuery 2.2.3 -->
    <script src="<%=request.getContextPath() %>/dashboard/plugins/jQuery/jquery-2.2.3.min.js"></script>
    <!-- Bootstrap 3.3.6 -->
    <script src="<%=request.getContextPath() %>/dashboard/bootstrap/js/bootstrap.min.js"></script>
    <!-- FastClick -->
    <script src="<%=request.getContextPath() %>/dashboard/plugins/fastclick/fastclick.js"></script>
    <!-- AdminLTE App -->
    <script src="<%=request.getContextPath() %>/dashboard/dist/js/app.min.js"></script>
    <!-- Sparkline -->
    <script src="<%=request.getContextPath() %>/dashboard/plugins/sparkline/jquery.sparkline.min.js"></script>
    <!-- jvectormap -->
    <script src="<%=request.getContextPath() %>/dashboard/plugins/jvectormap/jquery-jvectormap-1.2.2.min.js"></script>
    <script src="<%=request.getContextPath() %>/dashboard/plugins/jvectormap/jquery-jvectormap-world-mill-en.js"></script>
    <!-- SlimScroll 1.3.0 -->
    <script src="<%=request.getContextPath() %>/dashboard/plugins/slimScroll/jquery.slimscroll.min.js"></script>
    <!-- ChartJS 1.0.1 -->
    <script src="<%=request.getContextPath() %>/dashboard/plugins/chartjs/Chart.min.js"></script>
    <script src="<%=request.getContextPath() %>/dashboard/plugins/chartjs/Chart.js"></script>
    <script src="<%=request.getContextPath() %>/dashboard/plugins/chartjs/Chart.bundle.min.js"></script>

    <!-- AdminLTE for demo purposes -->
    <script src="<%=request.getContextPath() %>/dashboard/dist/js/demo.js"></script>

    <!-- FLOT CHARTS -->
    <script src="<%=request.getContextPath() %>/dashboard/plugins/flot/jquery.flot.js"></script>
    <!-- FLOT RESIZE PLUGIN - allows the chart to redraw when the window is resized -->
    <!-- FLOT PIE PLUGIN - also used to draw donut charts -->
    <!-- FLOT CATEGORIES PLUGIN - Used to draw bar charts -->

    <script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/flot/jquery.flot.time.js"></script>
    <script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/flot/jquery.flot.axislabels.js"></script>

    <!-- jQuery Knob -->
    <script src="<%=request.getContextPath() %>/dashboard/plugins/knob/jquery.knob.js"></script>

	<!-- dashboard script -->
    <script src="<%=request.getContextPath() %>/dashboard/dashboard.js"></script>
    
    <!-- DataTables -->
	<script src="<%=request.getContextPath() %>/dashboard/plugins/datatables/jquery.dataTables.min.js"></script>
	<script src="<%=request.getContextPath() %>/dashboard/plugins/datatables/dataTables.bootstrap.min.js"></script>
    
    <script type="text/javascript" src="<%=request.getContextPath() %>/js/xhrHandler.js" ></script>
    <script type="text/javascript" src="<%=request.getContextPath() %>/js/common.js" ></script>

    <script>
    	<%
    	SimpleDateFormat format = new SimpleDateFormat("yyyyMMddHHmmss");
    	Date now = new Date();
    	out.print("var serverTime = '" + format.format(now) + "';");
    	out.print("var serverCurrentTime = '" + System.currentTimeMillis() + "';");
    	%>
    	var clientTime = new Date;
    	var diffTime = serverCurrentTime - clientTime.getTime();
    	var nowDate = nowDate = new Date(new Date().getTime() + diffTime);
    	var interval;
        var time;
        
        var type = "DR_C";
        $(document).ready(function(){
//         	var date = new Date();
//         	$('#drDate').val("" + date.getFullYear() +  lpadZero(date.getMonth()) + lpadZero(date.getDate()));
			time = setInterval(function () {
				nowTime();
			}, 500);

			getDrInfoList(type);
// 			interval = setInterval(function () {
// 				getDrInfoList(type);
// 			}, 1000);
			$('#findDrHist').click(function () {
			});
        });
        
        function nowTime() {
        	nowDate = new Date(new Date().getTime() + diffTime);
			var n_y = lpadZero(nowDate.getFullYear());
			var n_mm = lpadZero(nowDate.getMonth() + 1);
			var n_d = lpadZero(nowDate.getDate());
			var n_h = lpadZero(nowDate.getHours());
			var n_m = lpadZero(nowDate.getMinutes());
			var n_s = lpadZero(nowDate.getSeconds());
			$('#nowTime').text(n_y + "-" +n_mm + "-" + n_d + " " +  n_h + ":" + n_m + ":" + n_s);
		}

        
        
        
    </script>
<body class="hold-transition skin-blue layout-top-nav" >
	<div class="wrapper" style="background-color: white;">
		<header class="main-header">
			<nav class="navbar navbar-static-top"
				style="background-color: white; margin-left: 0; margin-right: 0">
				<div class="container"
					style="margin-left: 0; margin-right: 10px; width: 100%">
					<div class="navbar-header">
						<img src="image/ci.png" class="navbar-brand" style="padding: 6px;padding-left: 11px;padding-right: 15px;"></img>
					</div>
					<div class="btn-group" style="top: 8px;">
						<button type="button" class="btn btn-success" onclick="window.location.reload();">DR전환</button>
						<button type="button" class="btn btn-success dropdown-toggle"
							data-toggle="dropdown">
							<span class="caret"></span> <span class="sr-only">DR전환</span>
						</button>
						<ul class="dropdown-menu" role="menu">
							<li><a href="drChangeover.jsp">DR전환</a></li>
							<li><a href="drRecovery.jsp">DR복구</a></li>
						</ul>
					</div>
					<div class="navbar-custom-menu" style="padding-top: 15px">
						<span id="nowTime" class="hidden-xs" style="font-size: 19px;"></span>
					</div>
				</div>
			</nav>
		</header>
		<!-- Content Wrapper. Contains page content -->
    <div class="content-wrapper" style="margin-left: 0px;min-height: 700px !important;">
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
				                                        <span class="progress-text">Server</span>
				                                        <span class="progress-number"><b id="passServer">0</b>/<b id="totalServer">0</b></span>
				                                        <div class="progress progress-sm progress-striped active">
				                                            <div id="passServerPct" class="progress-bar progress-bar-yellow" style="width: 0"></div>
				                                        </div>
				                                        
				                                    </div>
				                                    <div class="progress-group">
				                                        <span class="progress-text">Job</span>
				                                        <span class="progress-number"><b id="passJob">0</b>/<b id="totalJob">0</b></span>
				                                        <div class="progress progress-sm progress-striped active">
				                                            <div id="passJobPct" class="progress-bar progress-bar-yellow" style="width: 0"></div>
				                                        </div>
				                                    </div>
				                                    <div class="progress-group">
				                                        <span class="progress-text">Success Job</span>
				                                        <span class="progress-number"><b id="succJob">0</b>/<b id="totalSuccJob">0</b></span>
				
				                                        <div class="progress progress-sm progress-striped active">
				                                            <div id="succJobPct" class="progress-bar progress-bar-yellow" style="width: 0"></div>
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
								         		<div id="status_wait" style="display: inline-block;">
													<div style="margin-left:40px;margin-top: 60px;position: absolute;">
														<span style="font-size:35px;color:white;font-style: normal;font-weight: 600;">WAIT</span>
													
													</div>
													<div style="border:4px white solid;width:153px;height:153px;-webkit-border-radius:100px;-moz-border-radius:100px;margin-left: 8px;  margin-top: 8px;position: absolute;" ></div>
													<div style="background-color:#737373;border:13px #737373 solid;width:170px;height:170px;-webkit-border-radius:100px;-moz-border-radius:100px;margin-left: 0px;  margin-top: 0px; " ></div>
												</div>
								         		</div>
								         	</div>
							            </div>
							        </div>
							     </div>
                            </div>
                        </div>
                    </div>
                    <div id="system1" class="row" style="display: none;">
                <div class="col-md-12">
                    <div class="box">
                        <div class="box-header">
                            <h3 class="box-title" style="width: 40%;float: left">운영관리</h3>
                        </div>
                        <!-- /.box-header -->
                        <div class=" box-body no-padding">
                            <div class="col-sm-4 col-xs-6">
                                <table class="table no-margin">
                                    <colgroup>
                                        <col width="70%">
                                        <col width="25%">
                                        <col width="5%">
                                    </colgroup>
                                    <tbody id="system1_1" class="no_padding">
                                    </tbody>
                                </table>
                            </div>
                            <div class="col-sm-4 col-xs-6">
                                <table class="table no-margin">
                                    <colgroup>
                                        <col width="70%">
                                        <col width="25%">
                                        <col width="5%">
                                    </colgroup>
                                    <tbody id="system1_2" class="no_padding">
                                    </tbody>
                                </table>
                            </div>
                            <div class="col-sm-4 col-xs-6">
                                <table class="table no-margin">
                                    <colgroup>
                                        <col width="70%" >
                                        <col width="25%">
                                        <col width="5%">
                                    </colgroup>
                                    <tbody id="system1_3" class="no_padding">
                                    </tbody>
                                </table>
                            </div>
<!--                             <div class="col-sm-3 col-xs-6"> -->
<!--                                 <table class="table no-margin"> -->
<!--                                     <colgroup> -->
<!--                                         <col width="60%"> -->
<!--                                         <col width="30%"> -->
<!--                                         <col width="10%"> -->
<!--                                     </colgroup> -->
<!--                                     <tbody id="system1_4"> -->
<!--                                     </tbody> -->
<!--                                 </table> -->
<!--                             </div> -->
                        </div>
                        <!-- /.box-body -->
                    </div>
                    <!-- /.box -->

                    <!-- /.box -->
                </div>
            </div>
            <div id="system2" class="row" style="display: none;">
                <div class="col-md-12">
                    <div class="box">
                        <div class="box-header">
                            <h3 class="box-title" style="width: 40%;float: left">원장시스템</h3>
                        </div>
                        <!-- /.box-header -->
                        <div class=" box-body no-padding">
                            <div class="col-sm-4 col-xs-6" >
                                <table class="table no-margin">
                                    <colgroup>
                                         <col width="70%">
                                        <col width="25%">
                                        <col width="5%">
                                    </colgroup>
                                    <tbody id="system2_1" class="no_padding">
                                    </tbody>
                                </table>
                            </div>
                            <div class="col-sm-4 col-xs-6">
                                <table class="table no-margin">
                                    <colgroup>
                                         <col width="70%">
                                        <col width="25%">
                                        <col width="5%">
                                    </colgroup>
                                    <tbody id="system2_2" class="no_padding">
                                    </tbody>
                                </table>
                            </div>
                            <div class="col-sm-4 col-xs-6">
                                <table class="table no-margin">
                                    <colgroup>
                                         <col width="70%">
                                        <col width="25%">
                                        <col width="5%">
                                    </colgroup>
                                    <tbody id="system2_3" class="no_padding">
                                    </tbody>
                                </table>
                            </div>
<!--                             <div class="col-sm-3 col-xs-6"> -->
<!--                                 <table class="table no-margin"> -->
<!--                                     <colgroup> -->
<!--                                         <col width="60%"> -->
<!--                                         <col width="30%"> -->
<!--                                         <col width="10%"> -->
<!--                                     </colgroup> -->
<!--                                     <tbody id="system2_4"> -->
<!--                                     </tbody> -->
<!--                                 </table> -->
<!--                             </div> -->
                        </div>
                        <!-- /.box-body -->
                    </div>
                    <!-- /.box -->

                    <!-- /.box -->
                </div>
            </div>
            <div id="system3" class="row" style="display: none;">
                <div class="col-md-12">
                    <div class="box">
                        <div class="box-header">
                            <h3 class="box-title" style="width: 40%;float: left">채널시스템</h3>
                        </div>
                        <!-- /.box-header -->
                        <div class=" box-body no-padding">
                            <div class="col-sm-4 col-xs-6">
                                <table class="table no-margin">
                                    <colgroup>
                                         <col width="70%">
                                        <col width="25%">
                                        <col width="5%">
                                    </colgroup>
                                    <tbody id="system3_1" class="no_padding">
                                    </tbody>
                                </table>
                            </div>
                            <div class="col-sm-4 col-xs-6">
                                <table class="table no-margin">
                                    <colgroup>
                                         <col width="70%" >
                                        <col width="25%">
                                        <col width="5%">
                                    </colgroup>
                                    <tbody id="system3_2" class="no_padding">
                                    </tbody>
                                </table>
                            </div>
                            <div class="col-sm-4 col-xs-6">
                                <table class="table no-margin">
                                    <colgroup>
                                         <col width="70%" >
                                        <col width="25%">
                                        <col width="5%">
                                    </colgroup>
                                    <tbody id="system3_3" class="no_padding">
                                    </tbody>
                                </table>
                            </div>
<!--                             <div class="col-sm-3 col-xs-6"> -->
<!--                                 <table class="table no-margin"> -->
<!--                                     <colgroup> -->
<!--                                         <col width="60%"> -->
<!--                                         <col width="30%"> -->
<!--                                         <col width="10%"> -->
<!--                                     </colgroup> -->
<!--                                     <tbody id="system3_4"> -->
<!--                                     </tbody> -->
<!--                                 </table> -->
<!--                             </div> -->
                        </div>
                        <!-- /.box-body -->
                    </div>
                    <!-- /.box -->

                    <!-- /.box -->
                </div>
            </div>
                    
                    <!-- /.box -->
                </div>
                <div class="col-lg-6 col-md-12">
	                <div class="col-lg-12 col-md-12 no-padding">
	                    <div class="box box-success">
	                        <div class="box-header">
	                            <h3 class="box-title" style="width: 100%;float: left">Processing Job List</h3>
	                        </div>
	                        <!-- /.box-header -->
	                        <div class="box-body" style="height: 455px">
	                            <table id="runListTable" class="table table-bordered table-hover">
	                                <thead>
	                                	<tr>
		                                    <th>Server</th>
		                                    <th>Desc</th>
		                                    <th>Start</th>
		                                    <th>end</th>
		                                    <th>status</th>
	                                	</tr>
	                                </thead>
	                                <tbody id="runListBody">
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
	                        <div class="box-body" style="height: 200px">
	                            <table id="failListTable" class="table table-bordered table-hover">
	                                <thead>
	                                	<tr>
		                                    <th>Server</th>
		                                    <th>Job</th>
		                                    <th>Start</th>
		                                    <th>End</th>
	                                	</tr>
	                                </thead>
	                                <tbody id="failListBody">
	                                </tbody>
	                            </table>
	                        </div>
	                    </div>
	                </div>
                </div>
            </div>

        </section>
    </div>
		<footer class="main-footer" style="padding: 0px;">
			<div class="container" style="margin-right:0px;">
				<img src="image/ci2.png" class="navbar-brand" style="float: right;"></img>
			</div>
		</footer>
  
    <div class="control-sidebar-bg"></div>
    <div style="display: none;">
    	<table class="table no-margin">
	        <colgroup>
	            <col width="60%">
	            <col width="30%">
	            <col width="10%">
	        </colgroup>
	        <tbody>
		        <tr id="dummySystemWaitInfo">
		            <td id="serverNm"></td>
		            <td>
		                <div class="progress progress-sm progress-striped active">
		                    <div id="serverInfoPct" class="progress-bar progress-bar-yellow" style="width: 0"></div>
		                </div>
		            </td>
		            <td><span id="serverInfoCount" class="badge"></span></td>
		        </tr>
		        <tr id="dummySystemProcInfo">
		            <td id="serverNm"></td>
		            <td>
		                <div class="progress progress-sm progress-striped active">
		                    <div id="serverInfoPct" class="progress-bar progress-bar-yellow" style="width: 0"></div>
		                </div>
		            </td>
		            <td><span id="serverInfoCount" class="badge bg-yellow"></span></td>
		        </tr>
		        <tr id="dummySystemFailInfo">
		            <td id="serverNm"></td>
		            <td>
		                <div class="progress progress-sm progress-striped active">
		                    <div id="serverInfoPct" class="progress-bar progress-bar-red" style="width: 0"></div>
		                </div>
		            </td>
		            <td><span id="serverInfoCount" class="badge bg-red"></span></td>
		        </tr>
		        <tr id="dummySystemSuccInfo">
		            <td id="serverNm"></td>
		            <td>
		                <div class="progress progress-sm progress-striped active">
		                    <div id="serverInfoPct" class="progress-bar progress-bar-green" style="width: 0"></div>
		                </div>
		            </td>
		            <td><span id="serverInfoCount" class="badge bg-green"></span></td>
		        </tr>
	        </tbody>
	    </table>
	    <input id="systemGreen" type="text" class="knob" data-min="0" data-max="0" value="0" data-width="130" data-height="130" data-fgColor="#00a65a" data-readonly="true">
	    <input id="systemAqua" 	type="text" class="knob" data-min="0" data-max="0" value="0" data-width="130" data-height="130" data-fgColor="#00a65a" data-readonly="true">
	    <input id="systemRed" 	type="text" class="knob" data-min="0" data-max="0" value="0" data-width="130" data-height="130" data-fgColor="#00a65a" data-readonly="true">
	    <table>
	    	<tr id="dummyFailInfo">
	    		<td></td>
	    		<td></td>
	    		<td></td>
	    		<td></td>
	    	</tr>
	    </table>
	    <div id="status_wait" style="display: inline-block;">
			<div style="margin-left:40px;margin-top: 60px;position: absolute;">
				<span style="font-size:35px;color:white;font-style: normal;font-weight: 600;">WAIT</span>
			</div>
			<div style="border:4px white solid;width:153px;height:153px;-webkit-border-radius:100px;-moz-border-radius:100px;margin-left: 8px;  margin-top: 8px;position: absolute;" ></div>
			<div style="background-color:#737373;border:13px #737373 solid;width:170px;height:170px;-webkit-border-radius:100px;-moz-border-radius:100px;margin-left: 0px;  margin-top: 0px; " ></div>
		</div>
	    <div id="status_run" style="display: inline-block;">
			<div class="fa fa-refresh fa-spin" style="font-size:100px;color:white;margin-left:-42px;margin-top: 35px;font-style: normal;position: absolute;"></div>
			<div style="border:4px white solid;width:153px;height:153px;-webkit-border-radius:100px;-moz-border-radius:100px;margin-left: 8px;  margin-top: 8px;position: absolute;" ></div>
			<div style="background-color:#f39c12;border:13px #f39c12 solid;width:170px;height:170px;-webkit-border-radius:100px;-moz-border-radius:100px;margin-left: 0px;  margin-top: 0px; " ></div>
		</div>
	    <div id="status_end" style="display: inline-block;">
			<div style="font-size:35px;color:white;margin-left:46px;margin-top: 60px;font-style: normal;position: absolute;">END</div>
			<div style="border:4px white solid;width:153px;height:153px;-webkit-border-radius:100px;-moz-border-radius:100px;margin-left: 8px;  margin-top: 8px;position: absolute;" ></div>
			<div style="background-color:#00a65a;border:13px #00a65a solid;width:170px;height:170px;-webkit-border-radius:100px;-moz-border-radius:100px;margin-left: 0px;  margin-top: 0px; " ></div>
		</div>
    </div>

</div>
</body>
</html>
