/**
 * dashboard script
 */

var hostIndex = location.href.indexOf(location.host) + location.host.length;
var contextPath = location.href.substring(hostIndex, location.href.indexOf('/', hostIndex + 1));
var isCreate = true;
var failListTable;
var runListTable;
var processListTable;
var failListSize = 0;
var refresh = true;
var sound = true;

var db_interval = 5;

function refreshErrorList(obj) {
	var c = $(obj).hasClass('btn-success');
	if (c == true) {
		$(obj).removeClass('btn-success');
		refresh = false;
	} else {
		$(obj).addClass('btn-success');
		refresh = true;
		getProcessInfoList();
	}
}

function checkSound(obj) {
	var c = $(obj).hasClass('btn-success');
	if (c == true) {
		$(obj).removeClass('btn-success');
		sound = false;
		alert("sound off");
	} else {
		$(obj).addClass('btn-success');
		sound = true;
		alert("sound on");
	}
}


var before_check_time = null; 
var check_time = null; 
function getProcessInfoList() {
	check_time = new Date(new Date().getTime() + diffTime);
	if (before_check_time == null) {
		before_check_time = new Date(check_time);
		before_check_time.setSeconds(before_check_time.getSeconds() - db_interval);
	}
	
	var frm = null;
	var n_y = lpadZero(before_check_time.getFullYear());
	var n_mm = lpadZero(before_check_time.getMonth() + 1);
	var n_d = lpadZero(before_check_time.getDate());
	var n_h = lpadZero(before_check_time.getHours());
	var n_m = lpadZero(before_check_time.getMinutes());
	var n_s = lpadZero(before_check_time.getSeconds());
	var before_check_time_str = "" +  n_y + n_mm + n_d  +  n_h  + n_m  + n_s;
	var n_y = lpadZero(check_time.getFullYear());
	var n_mm = lpadZero(check_time.getMonth() + 1);
	var n_d = lpadZero(check_time.getDate());
	var n_h = lpadZero(check_time.getHours());
	var n_m = lpadZero(check_time.getMinutes());
	var n_s = lpadZero(check_time.getSeconds());
	var check_time_str = "" +  n_y + n_mm + n_d  +  n_h  + n_m  + n_s;
	before_check_time = check_time;
	
	var url = contextPath + '/java/processDashboardService.jsp?before_check_time_str='+ before_check_time_str + '&check_time_str='+check_time_str;
		var xhr = new XHRHandler( url, frm ,function(){
			try {
				var response = this.req.response;
				var rowsObj = new Array();
				rowsObj = $.parseJSON(response);
				var errorTotal = rowsObj[0];
				var errorList = rowsObj[1];
				var db_check_time = rowsObj[2];
				var web_check_time = rowsObj[3];
				var psList = rowsObj[4];
				
				createPsList(psList);
				if (isCreate) {
					createProcessErrorList();
					isCreate = false;
				}
				if (refresh) {
					updateErrorTotal(errorTotal);
					updateProcInfo(errorList);
				}
				GetWebData(check_time, web_check_time.web_check_time, web_check_time.max_web_check_time);
				GetDbData(check_time, db_check_time.db_check_time, db_check_time.max_db_check_time);
				$.plot($("#webChart"), webDataset, options);
//				$.plot($("#webChart"), [
//				                        { label: "WEB", data: webDataset, color: "#2fb1da", lines :{show:true, fill:true} },
//				                        { label: "DB", data: webDataset, color: "#61d035" , lines :{show:true, fill:false} }
//				                    ], options);
				$.plot($("#dbChart"), dbDataset, options);
//				updatePsList(psList);

				setTimeout("getProcessInfoList()", 5000);
			} catch (e) {
				alert("refresh error." + e);
				refresh = false;
				throw e;
			} finally {
				isCreate = false;
			}
		}
		, null );
		xhr.sendRequest();
//	createProcessErrorList();
}

function updatePsList(psList) {
//	$('#psViewTable').find('[id=psBar]').css("width","0");
	for (var i = 0; i < psList.length; i++) {
		var target = $('#psViewTable').find('[grp=' + psList[i].grp + '][subGrp=' + psList[i].subGrp + ']');
		var bar = target.find('#psBar');
		target.find('#count').text(psList[i].count);
		target.find('#totalCnt').text(psList[i].totalCnt);
		bar.css("width", pct(psList[i].count, psList[i].totalCnt) + "%");
		if (psList[i].count == psList[i].totalCnt) {
			bar.removeClass('progress-bar-warning');
			target.find('#countBox').removeClass('bg-orange');
			target.find('#countBox').addClass('bg-green');
		} else {
			bar.addClass('progress-bar-warning');
			target.find('#countBox').removeClass('bg-green');
			target.find('#countBox').addClass('bg-orange');
		}
	}
//	setTimeout(function() {
//	}, 500);
}


var allPsStatus, prodPsStatus, drPsStatus, devPsStatus, testPsStatus;



//var prodPsStatus = new Array();
//var drPsStatus = new Array();
//var devPsStatus = new Array();
//var testPsStatus = new Array();

function createPsList(psList) {
	allPsStatus = new Array(new Array(),new Array(),new Array(),new Array(),new Array());
	prodPsStatus = new Array(new Array(),new Array(),new Array(),new Array(),new Array());
	drPsStatus = new Array(new Array(),new Array(),new Array(),new Array(),new Array());
	devPsStatus = new Array(new Array(),new Array(),new Array(),new Array(),new Array());
	testPsStatus = new Array(new Array(),new Array(),new Array(),new Array(),new Array());
	
//	allPsStatus.push(new Array());
//	console.log(psList);
	for (var i = 0; i< psList.length;i++) {
		var target;
		if (psList[i].grp == 'All') {
			allPsStatus[0].push(psList[i].subGrp);
			allPsStatus[1].push(psList[i].s_count);
			allPsStatus[2].push(psList[i].w_count);
			allPsStatus[3].push(psList[i].m_count);
			allPsStatus[4].push(psList[i].c_count);
		} else if (psList[i].grp == '운영') {
			prodPsStatus[0].push(psList[i].subGrp);
			prodPsStatus[1].push(psList[i].s_count);
			prodPsStatus[2].push(psList[i].w_count);
			prodPsStatus[3].push(psList[i].m_count);
			prodPsStatus[4].push(psList[i].c_count);
		} else if (psList[i].grp == 'DR') {
			drPsStatus[0].push(psList[i].subGrp);
			drPsStatus[1].push(psList[i].s_count);
			drPsStatus[2].push(psList[i].w_count);
			drPsStatus[3].push(psList[i].m_count);
			drPsStatus[4].push(psList[i].c_count);
		} else if (psList[i].grp == '개발') {
			devPsStatus[0].push(psList[i].subGrp);
			devPsStatus[1].push(psList[i].s_count);
			devPsStatus[2].push(psList[i].w_count);
			devPsStatus[3].push(psList[i].m_count);
			devPsStatus[4].push(psList[i].c_count);
		} else if (psList[i].grp == '테스트') {
			testPsStatus[0].push(psList[i].subGrp);
			testPsStatus[1].push(psList[i].s_count);
			testPsStatus[2].push(psList[i].w_count);
			testPsStatus[3].push(psList[i].m_count);
			testPsStatus[4].push(psList[i].c_count);
		}
		
//    	var viewInfo = $('#dummyPsViewInfo').clone();
//    	viewInfo.removeAttr("id");
//    	viewInfo.attr("grp", psList[i].grp);
//    	viewInfo.attr("subGrp", psList[i].subGrp);
//    	viewInfo.find('#psGrp').text(psList[i].subGrp);
//    	$('#psViewTable').append(viewInfo);
	}
 	$('#psViewType > button').each(function(){
 		if ($(this).hasClass('btn-success')) {
 			$(this).trigger('click');
 		};
 	});
     	
}

function getIplInfoList(type){
	var frm = null;
	var url = contextPath + '/java/iplDashboardService.jsp?type=' + type;
		var xhr = new XHRHandler( url, frm
				,function(){
			try {
				var response = this.req.response;
				var rowsObj = new Array();
				rowsObj = $.parseJSON(response);
				var serverInfo = rowsObj[0];
				var serverList = rowsObj[1];
				var failList = rowsObj[2];
				var runList = rowsObj[3];
				
				if (isCreate) {
					createIplJobList(serverList);
					createFailList();
					createRunList();
				} else {
				}
				updateJobList(serverList);
				updateFailList(failList);
				updateRunList(runList);
				checkRun(serverInfo);
				updateServerInfo(serverInfo);
				if (refresh) {
					setTimeout("getIplInfoList('" + type + "')", 3000);
				}	
			} catch (e) {
				alert("refresh error." + e);
				refresh = false;
			} finally {
				isCreate = false;
			}
		}
		, null );
		xhr.sendRequest();
}

function getDrInfoList(type){
	var frm = null;
	var url = contextPath + '/java/drDashboardService.jsp?type=' + type;
	var xhr = new XHRHandler( url, frm
			,function(){
		try {
			var response = this.req.response;
			var rowsObj = new Array();
			rowsObj = $.parseJSON(response);
			var serverInfo = rowsObj[0];
			var serverList = rowsObj[1];
			var failList = rowsObj[2];
			var runList = rowsObj[3];
			
			if (isCreate) {
				createServerList(serverList);
				createFailList();
				createRunList();
			} else {
				updateServerList(serverList);
			}
			
			updateFailList(failList);
			updateRunList(runList);
			checkRun(serverInfo);
			updateServerInfo(serverInfo);
			if (refresh) {
				setTimeout("getDrInfoList('" + type + "')", 3000);
			}
		} catch (e) {
			refresh = false;
		} finally {
			isCreate = false;
		}
	}
	, null );
	xhr.sendRequest();
}

function lpadZero(i) {
	if (i<10) {
		i = "0" + i;
	}
	return i;
}

function checkRun(serverInfo) {
	
	if (serverInfo.start_time != null) {
		var label;
		var n_h = lpadZero(serverTime.substring(8,10));
		var n_m = lpadZero(serverTime.substring(10,12));
		var n_s = lpadZero(serverTime.substring(12,14));
		
		var startDate = new Date();
		var s_h = serverInfo.start_time.substring(0,2);
		var s_m = serverInfo.start_time.substring(2,4);
		var s_s = serverInfo.start_time.substring(4,6);
		startDate.setHours(s_h);
		startDate.setMinutes(s_m);
		startDate.setSeconds(s_s);
		
		if (serverInfo.job_total == serverInfo.job_pass) {
			// 작업끝
			label = $('#status_end').clone();
			$('#startTime').text(s_h + ":" + s_m + ":" + s_s);
			$('#endTime').text(serverInfo.end_time.substring(0,2) + ":" + serverInfo.end_time.substring(2,4) + ":" + serverInfo.end_time.substring(4,6));
			
			var endDate = new Date();
			var e_h = serverInfo.end_time.substring(0,2);
			var e_m = serverInfo.end_time.substring(2,4);
			var e_s = serverInfo.end_time.substring(4,6);
			endDate.setHours(e_h);
			endDate.setMinutes(e_m);
			endDate.setSeconds(e_s);
			var runtime = Math.floor((endDate.getTime() - startDate.getTime()) / 1000);
			var r_h = Math.floor(runtime/3600);
			var r_m = Math.floor((runtime % 3600)/60);
			var r_s = runtime % 60;
			$('#runTime').text(lpadZero(r_h) + ":" + lpadZero(r_m) + ":" + lpadZero(r_s));
			refresh = false;
			$('#jobStatus').children().remove();
			$('#jobStatus').append(label);
			
		} else {
			// 진행중
			
			if ($('#jobStatus').find('#status_run') != undefined) {
				label = $('#status_run').clone();
				$('#jobStatus').children().remove();
				$('#jobStatus').append(label);
			}
			$('#startTime').text(s_h + ":" + s_m + ":" + s_s);
			var runtime = Math.floor((nowDate.getTime() - startDate.getTime()) / 1000);
			var r_h = Math.floor(runtime/3600);
			var r_m = Math.floor((runtime % 3600)/60);
			var r_s = runtime % 60;
			$('#endTime').text("-");
			$('#runTime').text(lpadZero(r_h) + ":" + lpadZero(r_m) + ":" + lpadZero(r_s));
			
		}
	} else {
		label = $('#status_wait').clone();
		$('#startTime').text("-");
		$('#endTime').text("-");
		$('#runTime').text("-");
		$('#jobStatus').children().remove();
		$('#jobStatus').append(label);
	}
	
}
function updateServerInfo(serverInfo) {
	$('#totalServer').text(serverInfo.server_total);
	$('#passServer').text(serverInfo.server_pass);
	$('#passServerPct').css("width",pct(serverInfo.server_pass ,serverInfo.server_total) + "%");
	
	$('#totalJob').text(serverInfo.job_total);
	$('#passJob').text(serverInfo.job_pass);
	$('#passJobPct').css("width",pct(serverInfo.job_pass ,serverInfo.job_total) + "%");
	
	$('#totalSuccJob').text(serverInfo.job_total);
	$('#succJob').text(serverInfo.job_succ);
	$('#succJobPct').css("width",pct(serverInfo.job_succ ,serverInfo.job_total) + "%");

	if (serverInfo.server_total == serverInfo.server_pass) {
		$('#passServerPct').attr("class","progress-bar progress-bar-green");
		$('#passJobPct').attr("class","progress-bar progress-bar-green");
		$('#succJobPct').attr("class","progress-bar progress-bar-green");
	}
	
	$('#totalFailJob').text(serverInfo.job_total);
	$('#failJob').text(serverInfo.job_fail);
	$('#failJobPct').css("width",pct(serverInfo.job_fail ,serverInfo.job_total) + "%");
	
}



function updateFailList(failList) {
	failListTable.clear();
	if (failList.length > 0) {
		for (i = 0; i < failList.length ; i++) {
			addFailInfo(failList[i]);
		}
	}
	failListTable.draw();
}

function updateRunList(runList) {
	runListTable.clear();
	if (runList.length > 0) {
		for (i = 0; i < runList.length ; i++) {
			runListTable.row.add([runList[i].nm, runList[i].job_desc,runList[i].start_time, runList[i].end_time, runList[i].job_status]);
		}
	}
	runListTable.draw();
}

function createRunList() {
	runListTable = $('#runListTable').DataTable({
		"paging": true,
		"lengthChange": false,
		"oLanguage" : {"sZeroRecords":"","sEmptyTable":""},
		"searching": false,
		"ordering": true,
		"info": false,
		"autoWidth": false,
		"pageLength" : 10,
		"pagingType" : 'simple',
		"order" : [[2,"desc"]]
	});
}

function createFailList() {
	failListTable = $('#failListTable').DataTable({
		"paging": true,
		"lengthChange": false,
		"oLanguage" : {"sZeroRecords":"","sEmptyTable":""},
		"searching": false,
		"ordering": true,
		"info": false,
		"autoWidth": false,
		"pageLength" : 3,
		"pagingType" : 'simple',
		"order" : [[3,"desc"]]
	});
}

function createProcessErrorList() {
	processListTable = $('#ProcessListTable').DataTable({
		"paging": false,
		"scrollY" : "640px",
		"lengthChange": false,
		"oLanguage" : {"sZeroRecords":"","sEmptyTable":""},
		"searching": true,
		"ordering": true,
		"info": false,
		"aaSorting":[[7, "desc"]],
//		"columnDefs": [{"targets":0,"visible":false}],
		"autoWidth": false,
		"columnDefs" : [{"defaultContent": "", "targets":"_all"}]
//		"pageLength" : 3,
//		"pagingType" : 'simple',
//		"order" : [[6,"desc"]]
	});
	
	
	processListTable.draw(false);
	
}

function updateErrorTotal(ErrorInfo) {
	$('#errTotal').text(ErrorInfo.total);
	$('#errCritical').text(ErrorInfo.critical);
	$('#errMajor').text(ErrorInfo.major);
	$('#errWarning').text(ErrorInfo.warning);
}

function updateProcInfo(processInfo) {
	processListTable.clear();
	for (var i=0;i<processInfo.length;i++) {
		var eventLabel = ""
		if (processInfo[i].event_level == '01') {
			eventLabel = "<button type='button' class='btn btn-xs btn-block bg-red' >Critical</button>";
		} else if (processInfo[i].event_level == '02') {
			eventLabel = "<button type='button' class='btn btn-xs btn-block bg-orange' >Major</button>";
		} else if (processInfo[i].event_level == '03') {
			eventLabel = "<button type='button' class='btn btn-xs btn-block bg-yellow' >Warning</button>";
		}
		processListTable.row.add([eventLabel, processInfo[i].c_etc_5, processInfo[i].c_etc_6, processInfo[i].cmd_node, processInfo[i].ps_chk_gb, processInfo[i].ps_chk_cd, processInfo[i].dupl_count, processInfo[i].start_date]);
	}
	processListTable.draw(false);
}


function addFailInfo(failInfo) {
	failListTable.row.add([failInfo.nm, failInfo.job_nm, failInfo.start_time, failInfo.end_time]);
}



function updateSystemInfo(totalInfoBySystem) {
	for (var i = 0 ; i < totalInfoBySystem.length ; i++) {
		if (totalInfoBySystem[i].system == "운영관리") {
			$('#system1 > div > input').val(totalInfoBySystem[i].pass_count);
			$('#system1 > div > input').trigger('blur');
		} else if (totalInfoBySystem[i].system == "원장시스템") {
			$('#system2 >  div > input').val(totalInfoBySystem[i].pass_count);
			$('#system2 >  div > input').trigger('blur');
		} else if (totalInfoBySystem[i].system == "채널시스템") {
			$('#system3 >  div > input').val(totalInfoBySystem[i].pass_count);
			$('#system3 >  div > input').trigger('blur');
		}
	}
}


function createSystemInfo(totalInfoBySystem) {
	
	for (var i = 0 ; i < totalInfoBySystem.length ; i++) {
		var systemInfo = $('#systemAqua').clone();
		systemInfo.attr('data-max',totalInfoBySystem[i].total);
		systemInfo.val(totalInfoBySystem[i].pass_count);
		
		if (totalInfoBySystem[i].system == "운영관리") {
			$('#system1').find('div').remove();
			$('#system1').append(systemInfo);
			$('#system1').trigger('blur');
		} else if (totalInfoBySystem[i].system == "원장시스템") {
			$('#system2').find('div').remove();
			$('#system2').append(systemInfo);
			$('#system2').trigger('blur');
		} else if (totalInfoBySystem[i].system == "채널시스템") {
			$('#system3').find('div').remove();
			$('#system3').append(systemInfo);
			$('#system3').trigger('blur');
		}
	}
	
	$(".knob").knob({
	      change : function (value) {
	       },
	       release : function (value) {
	       },
	       cancel : function () {
	       },
	      draw: function () {
	        // "tron" case
	        if (this.$.data('skin') == 'tron') {

	          var a = this.angle(this.cv)  // Angle
	              , sa = this.startAngle          // Previous start angle
	              , sat = this.startAngle         // Start angle
	              , ea                            // Previous end angle
	              , eat = sat + a                 // End angle
	              , r = true;

	          this.g.lineWidth = this.lineWidth;

	          this.o.cursor
	          && (sat = eat - 0.3)
	          && (eat = eat + 0.3);

	          if (this.o.displayPrevious) {
	            ea = this.startAngle + this.angle(this.value);
	            this.o.cursor
	            && (sa = ea - 0.3)
	            && (ea = ea + 0.3);
	            this.g.beginPath();
	            this.g.strokeStyle = this.previousColor;
	            this.g.arc(this.xy, this.xy, this.radius - this.lineWidth, sa, ea, false);
	            this.g.stroke();
	          }

	          this.g.beginPath();
	          this.g.strokeStyle = r ? this.o.fgColor : this.fgColor;
	          this.g.arc(this.xy, this.xy, this.radius - this.lineWidth, sat, eat, false);
	          this.g.stroke();

	          this.g.lineWidth = 2;
	          this.g.beginPath();
	          this.g.strokeStyle = this.o.fgColor;
	          this.g.arc(this.xy, this.xy, this.radius - this.lineWidth + 1 + this.lineWidth * 2 / 3, 0, 2 * Math.PI, false);
	          this.g.stroke();

	          return false;
	        }
	      }
	    });
	
}


function updateServerList(serverInfo) {
	for (var i = 0 ; i < serverInfo.length ; i++) {
		var server = $('#' + serverInfo[i].node).find('#serverInfoPct');
		var servertxt = $('#' + serverInfo[i].node).find('#serverInfoCount');
		if (serverInfo[i].fail_count > 0) {
			// error
			server.attr('class','progress-bar progress-bar-red');
			servertxt.attr('class','badge bg-red');
		} else if (serverInfo[i].total == serverInfo[i].pass_count) {
			// succ
			server.attr('class','progress-bar progress-bar-green');
			servertxt.attr('class','badge bg-green');
		} else if (serverInfo[i].pass_count > 0) {
			// proc
			server.attr('class','progress-bar progress-bar-yellow');
			servertxt.attr('class','badge bg-yellow');
		}
		servertxt.text(serverInfo[i].pass_count + "/" + serverInfo[i].total);
		server.css("width",pct(serverInfo[i].pass_count, serverInfo[i].total) + "%");
	}
	
}

function createIplJobList(serverList) {
	
	var isCreate = true;
	var colNum = 1;
	for (var i = 0; i < serverList.length; i++) {
		
		if ($('#' + serverList[i].cmd_node).html() == undefined) {
			var serverGrp = $('#system1').clone();
			serverGrp.attr('id', serverList[i].cmd_node);
			serverGrp.find('#serverNm').text(serverList[i].cmd_node);
			serverGrp.find('#desc').text(serverList[i].c_nm);
			serverGrp.show();
			$('#jobBox').append(serverGrp);
			colNum = 1;
		}
		var serverGrp = $('#' + serverList[i].cmd_node);
		var b = $('#dummyStatus').clone();
		b.attr('id', serverList[i].cmd_node + i);
		b.find('#jobNm').text(serverList[i].job);
		serverGrp.find('#system1_' + colNum).append(b);
		colNum++;
		if(colNum > 6) {
			colNum = 1;
		};
	}
}

function updateJobList(serverList) {
	for (var i = 0; i < serverList.length; i++) {
		var img = $('#' + serverList[i].cmd_node + i).find('img');
//		console.log(serverList[i].status);
		if (serverList[i].status == '04') {
			img.attr('src','/imgs/icon_s/chk-03.png');
		}else if (serverList[i].status == '03') {
			img.attr('src','/imgs/icon_s/chk-05.png');
		}else if (serverList[i].status == '02') {
			img.attr('src','/imgs/icon_s/chk-04.png');
		}else if (serverList[i].status == '01') {
			img.attr('src','/imgs/icon_s/chk-02.png');
		}
	}
}



function createServerList(serverInfo) {
	var sys1ColNum = 1;
	var sys2ColNum = 1;
	var sys3ColNum = 1;
	
	for (var i = 0 ; i < serverInfo.length ; i++) {
		var system = serverInfo[i].system;
		var server = selectInfoStyle(serverInfo[i].pass_count, serverInfo[i].fail_count, serverInfo[i].total);
		if (system == "운영관리") {
			$('#system1').show();
			server.attr("id", serverInfo[i].node);
			server.find('#serverNm').text(serverInfo[i].nm);
			server.find('#serverInfoCount').text(serverInfo[i].pass_count + "/" + serverInfo[i].total);
			server.find('#serverInfoPct').css("width",pct(serverInfo[i].pass_count, serverInfo[i].total) + "%");
			server.appendTo('#system1_' + sys1ColNum);
			sys1ColNum++;
			if (sys1ColNum > 3) {
				sys1ColNum = 1;
			}
		} else if (system == "원장시스템") {
			$('#system2').show();
			server.attr("id", serverInfo[i].node);
			server.find('#serverNm').text(serverInfo[i].nm);
			server.find('#serverInfoCount').text(serverInfo[i].pass_count + "/" + serverInfo[i].total);
			server.find('#serverInfoPct').css("width",pct(serverInfo[i].pass_count, serverInfo[i].total) + "%");
			server.appendTo('#system2_' + sys2ColNum);
			sys2ColNum++;
			if (sys2ColNum > 3) {
				sys2ColNum = 1;
			}
		} else if (system == "채널시스템") {
			$('#system3').show();
			server.attr("id", serverInfo[i].node);
			server.find('#serverNm').text(serverInfo[i].nm);
			server.find('#serverInfoCount').text(serverInfo[i].pass_count + "/" + serverInfo[i].total);
			server.find('#serverInfoPct').css("width",pct(serverInfo[i].pass_count, serverInfo[i].total) + "%");
			server.appendTo('#system3_' + sys3ColNum);
			sys3ColNum++;
			if (sys3ColNum > 3) {
				sys3ColNum = 1;
			}
		}
	}
	
}

function selectInfoStyle(pass_count, fail_count, total) {
	
	if (fail_count > 0) {
		return  $('#dummySystemFailInfo').clone();
	} else if (pass_count == 0) {
		return  $('#dummySystemWaitInfo').clone();
	} else if (total == pass_count) {
		return  $('#dummySystemSuccInfo').clone();
	} else {
		return  $('#dummySystemProcInfo').clone();
	}
	
}

function updateTotalServerInfo(totalServerInfo) {
	var serverCount = Number(totalServerInfo[0].total);
	var succCount = Number(totalServerInfo[0].succ_count);
	var failCount = Number(totalServerInfo[0].fail_count);
	var waitCount = Number(totalServerInfo[0].wait_count);
	$('b[id="allServer"]').text(serverCount);
	$('#allPassServer').text(succCount + failCount);
	$('#allSuccServer').text(succCount);
	$('#allWaitServer').text(serverCount - succCount - failCount);
	$('#allFailServer').text(failCount);
	$('#allPassServerPct').css("width",pct((succCount + failCount),serverCount) + "%");
	$('#allSuccServerPct').css("width",pct(succCount,serverCount) + "%");
	$('#allWaitServerPct').css("width",pct((serverCount - succCount - failCount),serverCount) + "%");
	$('#allFailServerPct').css("width",pct(failCount, serverCount) + "%");
}

function pct(cnt, total) {
	return Math.ceil(cnt/total * 100);
}

