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
td {
	font-size: 12px;
	padding: 4px !important;
	vertical-align: middle !important;
}
.badge {
	width: 47px;
	font-size: 13px;
}
    
.psChart-container {
	box-sizing: border-box;
	width: 850px;
	height: 450px;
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

.psChart {
	width: 100%;
	height: 100%;
	font-size: 14px;
	line-height: 1.2em;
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
<%--     <script src="<%=request.getContextPath() %>/dashboard/plugins/chartjs/Chart.min.js"></script> --%>
    <script src="<%=request.getContextPath() %>/dashboard/plugins/chartjs/Chart.js"></script>
<%--     <script src="<%=request.getContextPath() %>/dashboard/plugins/chartjs/Chart.bundle.min.js"></script> --%>

    <!-- AdminLTE for demo purposes -->
<%--     <script src="<%=request.getContextPath() %>/dashboard/dist/js/demo.js"></script> --%>

    <!-- FLOT CHARTS -->
    <script src="<%=request.getContextPath() %>/dashboard/plugins/flot/jquery.flot.js"></script>
    <script src="<%=request.getContextPath() %>/dashboard/plugins/flot/jquery.flot.stack.js"></script>
    <script src="<%=request.getContextPath() %>/dashboard/plugins/flot/jquery.flot.categories.js"></script>
    <!-- FLOT RESIZE PLUGIN - allows the chart to redraw when the window is resized -->
    <!-- FLOT PIE PLUGIN - also used to draw donut charts -->
    <!-- FLOT CATEGORIES PLUGIN - Used to draw bar charts -->

    <script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/flot/jquery.flot.time.js"></script>
    <script type="text/javascript" src="<%=request.getContextPath() %>/dashboard/plugins/flot/jquery.flot.axislabels.js"></script>

    <!-- jQuery Knob -->
<%--     <script src="<%=request.getContextPath() %>/dashboard/plugins/knob/jquery.knob.js"></script> --%>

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
        var time;
        
        var type = "PROCESS";
        $(document).ready(function(){
			time = setInterval(function () {
				nowTime();
			}, 500);

			getProcessInfoList();
			
            

// 	        webDataset = [{ label: "WEB", data: webData, color: "#2fb1da" }];
	        webDataset = [
	                      { label: "Web(평균)", data: webData, color: "rgba(75, 192, 192, 1)", lines :{show:true, fill:true, fillColor:"rgba(75, 192, 192, 0.2)"} },
	                      { label: "Web(최대)", data: webDataMax, color: "rgba(255, 206, 86, 1)" , lines :{show:true, fill:true, fillColor:"rgba(255, 206, 86, 0.2)"} }
	                  ];
// 	        dbDataset = [{ label: "DB", data: dbData, color: "#61d035" }];
	        dbDataset = [
	                      { label: "DB(평균)", data: dbData, color: "rgba(75, 192, 192, 1)", lines :{show:true, fill:true, fillColor:"rgba(75, 192, 192, 0.2)"} },
	                      { label: "DB(최대)", data: dbDataMax, color: "rgba(255, 206, 86, 1)" , lines :{show:true, fill:true, fillColor:"rgba(255, 206, 86, 0.2)"} }
	                  ];

	        $.plot($("#webChart"), webDataset, options);
	        $.plot($("#dbChart"), dbDataset, options);

	        
	    var ctx = document.getElementById("Chart1");
		var myChart = null;
// 		$('#test').on('click', function() {
// 			if (myChart != null) {
// 			myChart.destroy();
// 			}
// 			myChart = new Chart(ctx, {
// 				responsive : true,
// 				type: 'horizontalBar',
// 			    data: {
// 			        labels: ["server1", "server2", "server3", "server4", "server5", "server6"],
			        
// 			        datasets: [{
// 			        	label: 'live',
// 			        	data: [727, 589, 537, 543, 574, 222],
// 			            backgroundColor: "rgba(75, 192, 192, 0.2)",
// 			            borderColor : "rgba(75, 192, 192, 1)",
// 			            borderWidth: 1,
// 			            hoverBackgroundColor: "rgba(75, 192, 192, 0.5)"
// 			        },{
// 			        	label: 'warning',
// 			        	data: [333, 1, 0, 0, 1],
// 			            backgroundColor: "rgba(255, 206, 86, 0.2)",
// 			            borderColor: "rgba(255, 206, 86, 1)",
// 			            borderWidth: 1,
// 			            hoverBackgroundColor: "rgba(255, 206, 86, 0.5)"
// 			        },{
// 			        	label: 'Major',
// 			        	data: [222, 23, 55, 0, 11],
// 			            backgroundColor: "rgba(255, 159, 64, 0.2)",
// 			            borderColor: "rgba(255, 159, 64, 1)",
// 			            borderWidth: 1,
// 			            hoverBackgroundColor: "rgba(255, 159, 64, 0.5)"
			            
// 			        },{
// 			        	label: 'Critical',
// 			        	data: [444, 3, 0, 55, 2],
// 			            backgroundColor: "rgba(255, 99, 132, 0.2)",
// 			            borderColor: "rgba(255,99,132,1)",
// 			            borderWidth: 1,
// 			            hoverBackgroundColor: "rgba(255,99,132,0.5)"
			        
// 			        }]
// 			    },

// 			    options: barOptions_stacked
// 			});
// 		})
		$('#psViewType > button').on('click', function() {
        	$('#psViewType > button').each(function(){
        		$(this).removeClass('btn-success');
        	});
        	$(this).addClass('btn-success');
       		$.updatePsStatus($(this).text());
	    })
	    
	    var oldViewGrp;
		$.updatePsStatus = function (viewGrp) {
// 			oldViewGrp = viewGrp;
// 			console.log(oldViewGrp +"88"+ viewGrp);
			var labelList, sList, cList, mList, wList;
			
			if (viewGrp == 'All') {
				labelList 	= allPsStatus[0];
				sList 		= allPsStatus[1];
				wList 		= allPsStatus[2];
				mList 		= allPsStatus[3];
				cList 		= allPsStatus[4];
			} else if (viewGrp == '운영') {
				labelList 	= prodPsStatus[0];
				sList 		= prodPsStatus[1];
				wList 		= prodPsStatus[2];
				mList 		= prodPsStatus[3];
				cList 		= prodPsStatus[4];
			} else if (viewGrp == 'DR') {
				labelList 	= drPsStatus[0];
				sList 		= drPsStatus[1];
				wList 		= drPsStatus[2];
				mList 		= drPsStatus[3];
				cList 		= drPsStatus[4];
			} else if (viewGrp == '개발') {
				labelList 	= devPsStatus[0];
				sList 		= devPsStatus[1];
				wList 		= devPsStatus[2];
				mList 		= devPsStatus[3];
				cList 		= devPsStatus[4];
			} else if (viewGrp == '테스트') {
				labelList 	= testPsStatus[0];
				sList 		= testPsStatus[1];
				wList 		= testPsStatus[2];
				mList 		= testPsStatus[3];
				cList 		= testPsStatus[4];
			}
	    	if (myChart != null && oldViewGrp == viewGrp) {
				myChart.data.datasets[0].data = sList;
				myChart.data.datasets[1].data = wList;
				myChart.data.datasets[2].data = mList;
				myChart.data.datasets[3].data = cList;
				myChart.update();
			} else {
				
				if (myChart != null) {
		 			myChart.destroy();
		 		}
				myChart = new Chart(ctx, {
					responsive : true,
					type: 'horizontalBar',
				    data: {
				        labels: labelList,
				        
				        datasets: [{
				        	label: 'live',
				        	data: sList,
				            backgroundColor: "rgba(75, 192, 192, 0.2)",
				            borderColor : "rgba(75, 192, 192, 1)",
				            borderWidth: 1,
				            hoverBackgroundColor: "rgba(75, 192, 192, 0.5)"
				        },{
				        	label: 'Warning',
				        	data: wList,
				            backgroundColor: "rgba(255, 206, 86, 0.2)",
				            borderColor: "rgba(255, 206, 86, 1)",
				            borderWidth: 1,
				            hoverBackgroundColor: "rgba(255, 206, 86, 0.5)"
				        },{
				        	label: 'Major',
				        	data: mList,
				            backgroundColor: "rgba(255, 159, 64, 0.2)",
				            borderColor: "rgba(255, 159, 64, 1)",
				            borderWidth: 1,
				            hoverBackgroundColor: "rgba(255, 159, 64, 0.5)"
				            
				        },{
				        	label: 'Critical',
				        	data: cList,
				            backgroundColor: "rgba(255, 99, 132, 0.2)",
				            borderColor: "rgba(255,99,132,1)",
				            borderWidth: 1,
				            hoverBackgroundColor: "rgba(255,99,132,0.5)"
				        
				        }]
				    },
	
				    options: barOptions_stacked
				});
				
			}
	    	oldViewGrp = viewGrp;	
		    }
    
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
        
        function searchPs(searchKey) {
        	$('.dataTables_filter input').val(searchKey);
        	$('.dataTables_filter input').trigger('keyup');
        }
    </script>
    <script type="text/javascript">
    var webData = [];
    var webDataMax = [];
    var dbData = [];
    var dbDataMax = [];
    var psData1 = [];
    var psData2 = [];
    var psData3 = [];
    var webDataset;
    var dbDataset;
    var psDataset;
    var totalPoints = 120;
    var updateInterval = 5000;
    var now = new Date().getTime();
    
    for (var i= 0;i <=10;i++) {
    	psData1.push([parseInt(Math.random() * 30), i]);
    	psData2.push([parseInt(Math.random() * 30), i]);
    	psData3.push([parseInt(Math.random() * 30), i]);
    }

    function GetWebData(check_time, res_time, max_res_time) {
    	webData.shift();
    	webDataMax.shift();
//     	if (webData.length == 0) {
// 	    	var tempTime = new Date(check_time);
	        while (webData.length < totalPoints) {
// 	            var temp = [tempTime.setSeconds(tempTime.getSeconds() - db_interval), 0];
// 		        webData.push(temp);
		        var avgTime = [check_time, res_time];
		        var maxTime = [check_time, max_res_time];
		        webData.push(avgTime);
		        webDataMax.push(maxTime);
	        }
// 	        webData.shift();
//     	}
    }
    
    function GetDbData(check_time, res_time, max_res_time) {
    	dbData.shift();
    	dbDataMax.shift();
//     	if (dbData.length == 0) {
// 	    	var tempTime = new Date(check_time);
	        while (dbData.length < totalPoints) {
// 	            var temp = [tempTime.setSeconds(tempTime.getSeconds() - db_interval), 0];
// 		        dbData.push(temp);
		 		var avgTime = [check_time, res_time];
		        var maxTime = [check_time, max_res_time];
		        dbData.push(avgTime);
		        dbDataMax.push(maxTime);
		        
// 		        var temp = [check_time, res_time];
// 		        dbData.push(temp);
	        }
    		
//     	}
    }
    
    var options = {
            series: {
//                 lines: {
//                     show: true,
//                     lineWidth: 1.2,
//                     fill: true
//                 }
            },
            xaxis: {
                mode: "time",
                tickSize: [60, "second"],
                tickFormatter: function (v, axis) {
                    var date = new Date(v);

                    if (date.getSeconds() % 30 == 0) {
                        var hours = date.getHours() < 10 ? "0" + date.getHours() : date.getHours();
                        var minutes = date.getMinutes() < 10 ? "0" + date.getMinutes() : date.getMinutes();
                        var seconds = date.getSeconds() < 10 ? "0" + date.getSeconds() : date.getSeconds();

                        return hours + ":" + minutes + ":" + seconds;
                    } else {
                        return "";
                    }
                },
                axisLabel: "Check Time",
                axisLabelUseCanvas: true,
                axisLabelFontSizePixels: 9,
                axisLabelFontFamily: 'Verdana, Arial',
                axisLabelPadding: 10
            },
            yaxis: {
                min: 0,
                max: 2000,        
                tickSize: 500,
                tickFormatter: function (v, axis) {
                    if (v % 100 == 0) {
                        return v + "ms";
                    } else {
                        return "";
                    }
                },
                axisLabel: "Response Time(ms)",
                axisLabelUseCanvas: true,
                axisLabelFontSizePixels: 9,
                axisLabelFontFamily: 'Verdana, Arial',
                axisLabelPadding: 6
            },
            legend: {        
                labelBoxBorderColor: "#fff"
            },
            grid: {                
                backgroundColor: "white"
            }
        };
    
    var barOptions_stacked = {
		    tooltips: {
		        enabled: true
		    	, mode : 'label'
// 		    	, _chartInstance:'self'
// 		    	, position : 'top'
		    },
// 			showAllTooltips : true,
		    hover :{
		        animationDuration:0
		    },
		    scales: {
		        xAxes: [{
		            ticks: {
		                beginAtZero:true,
		                fontFamily: "'Open Sans Bold', sans-serif",
		                fontSize:11
		            },
		            scaleLabel:{
		                display:false
		            },
		            gridLines: {
		            }, 
		            stacked: true
		        }],
		        yAxes: [{
		            gridLines: {
		                display:false,
		                color: "#fff",
		                zeroLineColor: "#fff",
		                zeroLineWidth: 0
		            },
		            ticks: {
		                fontFamily: "'Open Sans Bold', sans-serif",
		                fontSize:11
		            },
		            stacked: true
		        }]
		    },
		    legend:{
		        display:false
		    },
		    
		    animation: {
		        onComplete: function () {
// 		        	var self = this;
// 		        	var elementsArray = [];
// 		        	Chart.helpers.each(self.data.datasets, function (dataset, datasetIndex) {
// 		        		Chart.helpers.each(dataset.metaDate, function(element, index) {
// 		        			var tooltip = 
// 		        		})
// 		        	})
// 		        	this.chart.showTooltip([this.chart.segments[0]], true);
// 		    	this.showTooltip("adfa", true);
		            var chartInstance = this.chart;
		            var ctx = chartInstance.ctx;
		            ctx.textAlign = "right";
		            ctx.font = "15px Open Sans";
		            ctx.fillStyle = "gray";
		            ctx.textBaseline = "bottom";
// 		            console.log(ctx);
// 		            ctx.vertical-align = "bottom";
	                var datasets = this.data.datasets;
	                var total = new Array();
	                for (var a = 0;a < datasets.length; a++) {
	                	for (var b = 0; b < datasets[a].data.length;b++ ) {
	                		if (a == 0) {
	                			total.push(Number(datasets[a].data[b]));	
	                		} else {
	                		total[b] += Number(datasets[a].data[b]);
	                		}
	                	}
	                }
// 	                console.log(total);
		            Chart.helpers.each(this.data.datasets.forEach(function (dataset, i) {
// 		            	console.log(dataset);
		                var meta = chartInstance.controller.getDatasetMeta(i);
		                Chart.helpers.each(meta.data.forEach(function (bar, index) {
		                    data = dataset.data[index];
		                    if(i==0){
								var dataPct = Math.floor(data/total[index]*100) + "%";
		                        ctx.fillText(dataPct, bar._model.x, bar._model.y+4);
		                    } else {
//									var dataPct = Math.floor(data/total[index]*100) + "%";
//			                        ctx.fillText(dataPct, bar._model.x-25, bar._model.y+4);
		                    }
		                }),this)
		            }),this);
		        }
		    },
		    pointLabelFontFamily : "Quadon Extra Bold",
		    scaleFontFamily : "Quadon Extra Bold",
		    responsive : true,
		    maintainAspectRatio : false
// 		    multiToolTipTemplate : "";
		};
    
//     var ctx = document.getElementById("Chart1");
// 	var myChart = null;
//     function updatePsStatus() {
// $.updatePsStatus = function () {
//     	if (myChart != null) {
// 			myChart.destroy();
// 			}
// 			myChart = new Chart(ctx, {
// 				responsive : true,
// 				type: 'horizontalBar',
// 			    data: {
// 			        labels: ["server1", "server2", "server3", "server4", "server5", "server6"],
			        
// 			        datasets: [{
// 			        	label: 'live',
// 			        	data: [727, 589, 537, 543, 574, 222],
// 			            backgroundColor: "rgba(75, 192, 192, 0.2)",
// 			            borderColor : "rgba(75, 192, 192, 1)",
// 			            borderWidth: 1,
// 			            hoverBackgroundColor: "rgba(75, 192, 192, 0.5)"
// 			        },{
// 			        	label: 'warning',
// 			        	data: [333, 1, 0, 0, 1],
// 			            backgroundColor: "rgba(255, 206, 86, 0.2)",
// 			            borderColor: "rgba(255, 206, 86, 1)",
// 			            borderWidth: 1,
// 			            hoverBackgroundColor: "rgba(255, 206, 86, 0.5)"
// 			        },{
// 			        	label: 'Major',
// 			        	data: [222, 23, 55, 0, 11],
// 			            backgroundColor: "rgba(255, 159, 64, 0.2)",
// 			            borderColor: "rgba(255, 159, 64, 1)",
// 			            borderWidth: 1,
// 			            hoverBackgroundColor: "rgba(255, 159, 64, 0.5)"
			            
// 			        },{
// 			        	label: 'Critical',
// 			        	data: [444, 3, 0, 55, 2],
// 			            backgroundColor: "rgba(255, 99, 132, 0.2)",
// 			            borderColor: "rgba(255,99,132,1)",
// 			            borderWidth: 1,
// 			            hoverBackgroundColor: "rgba(255,99,132,0.5)"
			        
// 			        }]
// 			    },

// 			    options: barOptions_stacked
// 			});
    	
//     }
    </script>
</head>
<body class="hold-transition skin-blue layout-top-nav" >
	<div class="wrapper" style="background-color: white;">
		<header class="main-header">
			<nav class="navbar navbar-static-top" style="background-color: white; margin-left: 0; margin-right: 0">
				<div class="container" style="margin-left: 0; margin-right: 10px; width: 100%">
					<div class="navbar-header">
						<img src="image/ci.png" class="navbar-brand" style="padding: 6px;padding-left: 11px;padding-right: 15px;"></img>
					</div>
					<div class="btn-group" style="top: 8px;">
						<button type="button" class="btn btn-success" onclick="window.location.reload();">Process Check</button>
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
                	<div class="row">
	                    <div class="box box-widget" style="padding: 10px; height: 420px">
							<div class="box-header">
								<h3 class="box-title"></h3>
								<div class="box-tools">

									<div id="psViewType" class="btn-group">
										<button type="button" class="btn btn-success">All</button>
										<button type="button" class="btn">운영</button>
										<button type="button" class="btn">DR</button>
										<button type="button" class="btn">개발</button>
										<button type="button" class="btn">테스트</button>
									</div>
								</div>
							</div>
							<div class="box-body">
								<div class="graph_container"style="display: block; height: 350px">
									<canvas id="Chart1"></canvas>
								</div>
							</div>
						</div>
                	</div>
                	<div class="row">
	                    <div class="box box-widget" style="padding: 10px">
	                    	<div id="webChart" style="width:100%;height:160px;margin:0 auto"></div>
	                    </div>
                	</div>
                	<div class="row">
	                    <div class="box box-widget" style="padding: 10px">
	                    	<div id="dbChart" style="width:100%;height:160px;margin:0 auto"></div>
	                    </div>
                	</div>
                </div>
                <div class="col-lg-6 col-md-12" >
						<div class="row">
							<div class="col-md-3 col-sm-6 col-xs-12">
								<div class="box box-widget" style="min-height: 45px">
									<div style="float: left;padding: 6px;">
										<button type="button" class="btn btn-block bg-gray" onclick="searchPs('');" >All</button>
									</div>
									<div style="float:right;padding-right: 15px;padding-top: 12px;text-align: right;">
										<span id="errTotal" class="info-box-number">0</span>
									</div>
								</div>
							</div>
							<div class="col-md-3 col-sm-6 col-xs-12">
								<div class="box box-widget" style="min-height: 45px">
									<div style="float: left;padding: 6px;">
										<button type="button" class="btn btn-block bg-red" onclick="searchPs('Critical');" >Critical</button>
									</div>
									<div style="float:right;padding-right: 15px;padding-top: 12px;text-align: right;">
										<span id="errCritical" class="info-box-number">0</span>
									</div>
								</div>
							</div>
							<div class="col-md-3 col-sm-6 col-xs-12">
								<div class="box box-widget" style="min-height: 45px">
									<div style="float: left;padding: 6px;">
										<button type="button" class="btn btn-block bg-orange" onclick="searchPs('Major');">Major</button>
									</div>
									<div style="float:right;padding-right: 15px;padding-top: 12px;text-align: right;">
										<span id="errMajor" class="info-box-number">0</span>
									</div>
								</div>
							</div>
							<div class="col-md-3 col-sm-6 col-xs-12">
								<div class="box box-widget" style="min-height: 45px">
									<div style="float: left;padding: 6px;">
										<button type="button" class="btn btn-block bg-yellow" onclick="searchPs('Warning');">Warning</button>
									</div>
									<div style="float:right;padding-right: 15px;padding-top: 12px;text-align: right;">
										<span id="errWarning" class="info-box-number">0</span>
									</div>
								</div>
							</div>
						</div>
						<div class="col-lg-12 col-md-12 no-padding" >
	                    <div class="box box-widget" >
	                        <div class="box-header" style="position: absolute;">
	                            <h3 class="box-title" style="width: 100%;float: left; font-size: 23px;">Check Error List</h3>
	                            <div class="btn-group" style="position: absolute; left: 189px;">
		                            <button type="button" class="btn btn-success" onclick="refreshErrorList(this);" style="padding-left: 6px; padding-right: 6px; padding-top: 3px; padding-bottom: 3px;">
			                            <i class="fa fa-refresh" style="font-size:15px;color:white;"></i>
		                            </button>
<!-- 		                            <button type="button" class="btn btn-success" onclick="checkSound(this);" style="padding-left: 6px; padding-right: 6px; padding-top: 3px; padding-bottom: 3px;"> -->
<!-- 			                            <i class="fa fa-volume-up" style="font-size:15px;color:white;"></i> -->
<!-- 		                            </button> -->
	                            </div>
	                            
	                            
	                            
	                            
	                            
	                        </div>
	                        <!-- /.box-header -->
	                        <div class="box-body" style="height: 755px">
	                            <table id="ProcessListTable" class="table table-bordered table-hover">
	                                <thead>
	                                	<tr>
		                                    <th>등급</th>
		                                    <th>대분류</th>
		                                    <th>중분류</th>
		                                    <th>호스트명</th>
		                                    <th>어플리케이션</th>
		                                    <th>프로세스명</th>
		                                    <th>중복</th>
		                                    <th>발생시간</th>
	                                	</tr>
	                                </thead>
	                                <tbody id="processListBody">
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
    	<table>
	    	<tbody id="dummyProcessInfo">
		        <tr role="row">
		            <td></td>
		            <td></td>
		            <td></td>
		            <td></td>
		            <td></td>
		            <td></td>
		            <td></td>
		        </tr>
	    	</tbody>
	    </table>
    </div>
    <div style="display: none;">
    	<table>
			<tbody >
				<tr id="dummyPsViewInfo" style="height:40px; display: none;">
					<td style="text-align: center;font-size: 15px;"><strong id="psGrp"></strong></td>
					<td>
						<div class="progress  ">
							<div id="psBar" class="progress-bar progress-bar-success" style="width: 0%"></div>
						</div>
					</td>
					<td><span id="countBox" class="badge bg-green" style="width: 100%"><span id="count">0</span>/<span id="totalCnt">0</span></span></td>
				</tr>
			</tbody>
		</table>
    </div>

</div>
</body>
</html>
