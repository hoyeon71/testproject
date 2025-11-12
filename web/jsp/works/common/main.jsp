<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String main_search_date = CommonUtil.getCustomCodeSV("MAIN_SEARCH_DATE");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"),curOrderYmd);
	String aGb[] = null;
	
	String pre_order_ymd   = CommonUtil.AddDate(s_order_ymd, 0, 0, -Integer.parseInt(main_search_date));
%>
<form id="f_tmp" name="f_tmp" method="post" onsubmit="return false;" >
</form>
<table width="100%" border="0" cellpadding="0" cellspacing="0" class="main_login_table">
	<tr>
		<td height="45" colspan="4">
			<!-- div style='text-align:right;margin:5px -20px 0px 0px;'>Copyright (C) Ghayoun I&C. EzRA Reboot Automation Solution All Rights Reserved.</div-->
			<div class="login_title" style='text-align:right;margin-top:10px;'>Login(<%=CommonUtil.getRemoteIp(request) %>/<%=CommonUtil.getMessage("init.host") %>) : [<%=CommonUtil.getMessage("USER.GB."+SS_USER_GB) %>] [<%=SS_USER_ID %>] <%=SS_USER_NM %></div>
		</td>
		<td width="35" >&nbsp;</td>
	</tr>
	<tr>
		<td width="35" height="40">&nbsp;</td>
		<td width="264" height="40">
			<%if("Y".equals(CommonUtil.getMessage("SITE.LOGO.YN"))){ %>
			<!-- img src="<%=request.getContextPath() %>/imgs/login.png" width="264" height="40" /-->
			<img src="<%=request.getContextPath() %>/imgs/common/logo.png"  width="485" height="51" />
			<%} %>
			<div class="ezr_title" style='padding-right:20px;'>
				 <%=CommonUtil.getMessage("TITLE.MAIN")  %> [<%=CommonUtil.getMessage("SYSTEM.GB.NM") %>]
			</div>
			
		</td>
		<td height="40">&nbsp;</td>
		<td width="360" height="40" style='vertical-align:top;'>
			
		</td>
		<td width="35" height="40">&nbsp;</td>
	</tr>
</table>

<!-- 마우스 우클릭 메뉴 -->
<ul id="ly_ContextMenu" style='position:absolute;z-index:2999;display:none;'>
	<%
	String aKindDash[] = CommonUtil.getMessage("JOB.KIND.DASH").split(",");
	for(int i=0;i<aKindDash.length;i++){
		out.println("<li id='contextMenu_00-"+aKindDash[i]+"' ><a href='#'><div style='width:60px;float:left;'>작업현황</div> : "+CommonUtil.getMessage("JOB.KIND."+aKindDash[i])+"</a></li>");
	}
	%>
	<li id='contextMenu_90' ><a href="#"><div style='width:60px;;float:left;'>Down</div> : 작업요청서메뉴얼</a></li>
	<li id='contextMenu_91' ><a href="#"><div style='width:60px;;float:left;'>Down</div> : 사용자메뉴얼</a></li>
	<%if("99".equals(SS_USER_GB)){ %>
	<li id='contextMenu_92' ><a href="#"><div style='width:60px;;float:left;'>Down</div> : 에이전트설치메뉴얼</a></li>
	<%} %>
</ul>
<!-- 마우스 우클릭 메뉴 -->

<!-- 메인 메뉴 -->
<%-- <div class="main_chart" style='text-align:right;margin-top:10px;'>최대 <%=main_search_date %>일까지 조회됩니다.</div>  --%>

<div class="main_chart">
<table width="100%" border="0" cellpadding="0" cellspacing="0">
  <div class="chart_background">
        <div class="chart_title">Agent 상태</div>
        <div class="chart_display">
            <canvas id="half_dounught_chart" class="half_dounught_chart"></canvas>
            
            <ul class="agent_list">
                <li class="all">전체 <span></span>건</li>
                <li class="success">정상 <span></span>건</li>
                <li class="error">비정상 <span></span>건</li>
                <li class="wait">대기 <span></span>건</li>
            </ul>
        	<p class="agent_status_success">정상 <span></span>%</p>
            
        </div>

    </div>
    <div class="chart_background">
    
<!--         <div class="chart_title">내 문서</div> -->
        
		<div class="chart_title_half" style='float: left;'>내 문서</div>
        <div class="chart_title_half" style='display:inline-block; float:right; text-align:right;'><%=CommonUtil.getDateFormat(4,CommonUtil.isNull(pre_order_ymd))%> ~ <%=CommonUtil.getDateFormat(4,s_order_ymd)%>  </div>           
           
        <div class="chart_display document">
            <ul class="document_title">
                <li>
                    <span>완결</span>
                </li>
                <li>
                    <span>미결</span>
                </li>
                <li>
                    <span>반려</span>
                </li>
            </ul>
            <ul class="document_count">
                <li>
                    <a class="doc_state_02" href="#"><span onclick="goMydoc('02')"></span></a>
                </li>
                <li>
                    <a class="doc_state_01" href="#"><span onclick="goMydoc('01')"></span></a>
                </li>
                <li>
                    <a class="doc_state_04" href="#"><span onclick="goMydoc('04')"></span></a>
                </li>
            </ul>
        </div>
    </div>
    <div class="chart_background">
        <div class="chart_title_half" style='float: left;'>결재 문서함</div>
        <div class="chart_title_half" style='display:inline-block; float:right; text-align:right;'><%=CommonUtil.getDateFormat(4,CommonUtil.isNull(pre_order_ymd))%> ~ <%=CommonUtil.getDateFormat(4,s_order_ymd)%>  </div>
        
        <div class="chart_display document">
            <ul class="document_title">
                <li>
                    <span>미결</span>
                </li>
                <li>
                    <span>후결</span>
                </li>
                <li>
                    <span>통보</span>
                </li>
            </ul>
            <ul class="document_count approval_docu">
                <li>
                    <a class="approval_state_01" href="#"><span onclick="goApprovaldoc('01')"></span></a>
                </li>
                <li>
                    <a class="approval_state_98" href="#"><span onclick="goApprovaldoc('98')"></span></a>
                </li>
                <li>
                    <a class="approval_state_99" href="#"><span onclick="goApprovaldoc('99')"></span></a>
                </li>
            </ul>
        </div>
    </div>
    <div class="chart_background">
        <div class="chart_title_half" style='float: left;'>작업 수행</div>    
        <div class="chart_title_half" style='display:inline-block; float:right; text-align:right;'> <%=CommonUtil.getDateFormat(4,s_order_ymd)%></div>
        
        <div class="chart_display">  
            <canvas id="bar-chart-horizontal1" class="horizontal_bar" style="width:500px; height:250px; position:relative;"></canvas>
        </div>
    </div>
    <div class="chart_background">
        <div class="chart_title_half" style='float: left;'>점검 수행</div>      
        <div class="chart_title_half" style='display:inline-block; float:right; text-align:right;'> <%=CommonUtil.getDateFormat(4,s_order_ymd)%></div>
        
        <div class="chart_display">
            <canvas id="bar-chart-horizontal2" class="horizontal_bar" style="position:relative;"></canvas> 
            
             <!-- <ul class="check_act">
                <li class="success">정상 <span>40</span>건</li>
                <li class="fail">비정상 <span>15</span>건</li>
                <li class="warn">경고 <span>25</span>건</li>
            </ul> -->
        </div>
    </div>
    <div class="chart_background">
		<div class="chart_title_half" style='float: left;'>수집 수행</div>      
        <div class="chart_title_half" style='display:inline-block; float:right; text-align:right;'> <%=CommonUtil.getDateFormat(4,s_order_ymd)%></div>

        <div class="chart_display">
            <canvas id="bar-chart-horizontal3" class="horizontal_bar" style="position:relative;"></canvas>
        </div>
    </div>
    <div class="chart_background">
        <div class="chart_title_half" style='float: left;'>운영 수행</div>      
        <div class="chart_title_half" style='display:inline-block; float:right; text-align:right;'> <%=CommonUtil.getDateFormat(4,s_order_ymd)%></div>

        <div class="chart_display">
            <canvas id="bar-chart-horizontal4" class="horizontal_bar" style="position:relative;"></canvas>
        </div>
    </div>
    <div class="chart_background">
        <div class="chart_title_half" style='float: left;'>IPL 수행</div>      
        <div class="chart_title_half" style='display:inline-block; float:right; text-align:right;'> <%=CommonUtil.getDateFormat(4,s_order_ymd)%></div>

        <div class="chart_display">
            <canvas id="bar-chart-horizontal6" class="horizontal_bar" style="position:relative;"></canvas>
        </div>
    </div>
    <div class="chart_background">
        <div class="chart_title_half" style='float: left;'>복구 수행</div>      
        <div class="chart_title_half" style='display:inline-block; float:right; text-align:right;'> <%=CommonUtil.getDateFormat(4,s_order_ymd)%></div>
        
        <div class="chart_display">
            <canvas id="bar-chart-horizontal5" class="horizontal_bar" style="position:relative;"></canvas>
        </div>
    </div>
    <div class="chart_background">
        <div class="chart_title_half" style='float: left;'>이전 비교</div>      
        <div class="chart_title_half" style='display:inline-block; float:right; text-align:right;'> <%=CommonUtil.getDateFormat(4,s_order_ymd)%></div>
        
        <div class="chart_display">
            <canvas id="bar-chart-horizontal7" class="horizontal_bar" style="position:relative;"></canvas>
        </div>
    </div>
	<div class="chart_background">
        <div class="chart_title_half" style='float: left;'>서버 비교</div>      
        <div class="chart_title_half" style='display:inline-block; float:right; text-align:right;'> <%=CommonUtil.getDateFormat(4,s_order_ymd)%></div>
        
        <div class="chart_display">
            <canvas id="bar-chart-horizontal8" class="horizontal_bar" style="position:relative;"></canvas>
        </div>
    </div>
    <div class="chart_background">
        
        <div class="chart_title_half" style='float: left;'>파일 전송</div>      
<!--         <div class="chart_title_half" style='display:inline-block; float:right; text-align:right;'>전체</div> -->
        <div class="chart_title_half" style='display:inline-block; float:right; text-align:right;'> <%=CommonUtil.getDateFormat(4,s_order_ymd)%></div>
        
        <div class="chart_display">
            <canvas id="bar-chart" class="bar-chart" style="position:relative;"></canvas>
            <script>
                new Chart(document.getElementById("bar-chart"), {
                    type: 'bar',
                    data: {
                        labels: ["PC → Server", "Server → Server", "Server → PC"],
                        datasets: [{
                            label: "success",
                            backgroundColor: ["#59c68a", "#59c68a", "#59c68a"],
                            data: [0, 0, 0]
                        }, {
                            label: "error",
                            backgroundColor: ["#ef1b4e", "#ef1b4e", "#ef1b4e"],
                            data: [0, 0, 0]
                        }]
                    },
                    options: {
                        events: false,
                        showTooltips: false,
                        legend: {
                            display: false
                        },
                        responsive: false,
                        tooltips: {
                            enabled: false
                        },
                        hover: {
                            mode: null
                        },
                        scales: {
                            xAxes: [{

                                ticks: {
                                    fontSize: 11

                                }
                            }],
                            yAxes: [{
                                gridLines: {
                                    display: false // 수직 그리드 라인을 제거합니다 
                                },
                                ticks: {
                                    suggestedMin: 0, // minimum will be 0, unless there is a lower value.
                                    suggestedMax: 100,
                                    stepSize: 20
                                }
                            }]
                        },
                        animation: {
                            duration: 500,
                            easing: "easeOutQuart",
                            onComplete: function () {
                                var ctx = this.chart.ctx;
                                ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                                    'normal', Chart.defaults.global.defaultFontFamily);
                                ctx.textAlign = 'center';
                                ctx.textBaseline = 'bottom';

                                this.data.datasets.forEach(function (dataset) {
                                    for (var i = 0; i < dataset.data.length; i++) {
                                        var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                            .data[i]
                                            ._model,
                                            scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                            .data[i]
                                            ._yScale.maxHeight;
                                        ctx.font = "bold 16px Open Sans";
                                        ctx.fillStyle = '#666666';
                                        var y_pos = model.y - 5;
                                        if ((scale_max - model.y) / scale_max >= 0.93) {
                                            y_pos = model.y + 20;
                                            ctx.fillStyle = '#fff';

                                        }
                                        ctx.fillText(dataset.data[i], model.x, y_pos);
                                    }
                                });
                            }
                        }
                    }
                });
            </script>
            <ul class="file_trans">
                <li class="success">Success</li>
                <li class="error">Error</li>
            </ul>
        </div>

    </div>

</table>
</div>
<!-- 메인 메뉴 -->

<%
	aGb = CommonUtil.getMessage("CATEGORY.GB").split(",");
	for(int i=0;i<aGb.length;i++){
		if("11".equals(aGb[i]) || "16".equals(aGb[i])
				|| "12".equals(aGb[i]) || "13".equals(aGb[i])
				|| "14".equals(aGb[i]) || "19".equals(aGb[i])
							){
			String aKind[] = CommonUtil.getMessage("JOB.KIND").split(",");
			for(int j=0;j<aKind.length;j++){
				if("16".equals(aGb[i]) && !( "CTM".equals(aKind[j]) || "NORMAL".equals(aKind[j]) || aKind[j].startsWith("IPL") || "DR".equals(aKind[j]) ) ) continue;
				if("13".equals(aGb[i]) && !( "CTM".equals(aKind[j]) || "NORMAL".equals(aKind[j]) || aKind[j].startsWith("IPL") || "DR".equals(aKind[j]) ) ) continue;
				if("14".equals(aGb[i]) && !( "CTM".equals(aKind[j]) || "NORMAL".equals(aKind[j]) || aKind[j].startsWith("IPL") || "DR".equals(aKind[j]) ) ) continue;
				if("19".equals(aGb[i]) && !( "CTM".equals(aKind[j]) || "NORMAL".equals(aKind[j]) || aKind[j].startsWith("IPL") || "DR".equals(aKind[j]) ) ) continue;
				
				if( "CTM".equals(aKind[j]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
				
				out.println("<div id='dl_c"+aGb[i]+"-"+aKind[j]+"' style='overflow:hidden;display:none;padding:0;'>");
				out.println("<iframe id='if_c"+aGb[i]+"-"+aKind[j]+"' name='if_c"+aGb[i]+"-"+aKind[j]+"' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder='0'  ></iframe>");
				out.println("</div>");
			}
		}else{
			out.println("<div id='dl_c"+aGb[i]+"' style='overflow:hidden;display:none;padding:0;'>");
			out.println("<iframe id='if_c"+aGb[i]+"' name='if_c"+aGb[i]+"' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder='0'  ></iframe>");
			out.println("</div>");
		}
		
	}
	
	aGb = CommonUtil.getMessage("ADMIN.CATEGORY.GB").split(",");
	for(int i=0;i<aGb.length;i++){
		if( aGb[i].endsWith("-CTM") && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
		
		out.println("<div id='dl_a"+aGb[i]+"' style='overflow:hidden;display:none;padding:0;'>");
		out.println("<iframe id='if_a"+aGb[i]+"' name='if_a"+aGb[i]+"' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder='0'  ></iframe>");
		out.println("</div>");
	}
%>

<!-- pop -->
<div id="dl_p00" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p00' name='if_p00' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>

<%
aGb = CommonUtil.getMessage("JOB.KIND").split(",");
for(int i=0;i<aGb.length;i++){
	out.println("<div id='dl_p01-"+aGb[i]+"' style='overflow:hidden;display:none;padding:0;'>");
	out.println("<iframe id='if_p01-"+aGb[i]+"' name='if_p01-"+aGb[i]+"' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder='0'  ></iframe>");
	out.println("</div>");
	
	out.println("<div id='dl_p02-"+aGb[i]+"' style='overflow:hidden;display:none;padding:0;'>");
	out.println("<iframe id='if_p02-"+aGb[i]+"' name='if_p02-"+aGb[i]+"' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder='0'  ></iframe>");
	out.println("</div>");
}
out.println("<div id='dl_p02-' style='overflow:hidden;display:none;padding:0;'>");
out.println("<iframe id='if_p02-' name='if_p02-' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder='0'  ></iframe>");
out.println("</div>");
%>

<div id="dl_p03" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p03' name='if_p03' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p04" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p04' name='if_p04' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p05" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p05' name='if_p05' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p06" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p06' name='if_p06' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p06_sysout">
</div>
<div id="dl_p07" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p07' name='if_p07' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p08" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p08' name='if_p08' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p09" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p09' name='if_p09' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p10" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p10' name='if_p10' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p11" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p11' name='if_p11' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p12" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p12' name='if_p12' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p13" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p13' name='if_p13' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p14" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p14' name='if_p14' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p15" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p15' name='if_p15' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p16" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p16' name='if_p16' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p17" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p17' name='if_p17' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p18" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p18' name='if_p18' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p19" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p19' name='if_p19' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p20" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p20' name='if_p20' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p21" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p21' name='if_p21' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p22" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p22' name='if_p22' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p23" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p23' name='if_p23' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>
<div id="dl_p24" style='overflow:hidden;display:none;padding:0;'>
	<iframe id='if_p24' name='if_p24' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder="0"  ></iframe>
</div>

<script type='text/javascript'>
var myChart1 = null;
var myChart2 = null;
var myChart3 = null;
var myChart4 = null;
var myChart5 = null;
var myChart6 = null;
var myChart7 = null;
var myChart8 = null;
var centerX = 0;
//body 클릭 시 메뉴 사라짐
$('#ly_body').click(function(){
	$('.nav-item').removeClass('nav-on');
	$('.main_login_table').css('padding-top','');
	$('.submenu').hide();
	$('.submenu_back').hide();
});

function gridCellCustomFormatter1(row,cell,value,columnDef,dataContext){
	var ret 		= value;
	var system_gb 	= getCellValue(gridObj_chkSysNodeReport,row,'system_gb');
	var category 	= getCellValue(gridObj_chkSysNodeReport,row,'category');
	var job_work_nm = getCellValue(gridObj_chkSysNodeReport,row,'job_work_nm');
	
	<%
	aGb = CommonUtil.getMessage("SVR.SYS.GB").split(",");
	for(int i=0; i<aGb.length; i++) {
	%>
		if('<%=CommonUtil.getMessage("SVR.SYS.GB."+ aGb[i])%>' == system_gb) {
			system_gb = '<%=aGb[i]%>';
		}
	<%
	
	}
	%>
	
	if(columnDef.id.indexOf('cnt_') > -1){
		ret = "<a href='#' onclick=\"popChkSysNode('"+system_gb+"', '"+category+"', '"+job_work_nm+"', '"+columnDef.id+"');\" />"+value+"</a>";
	}
	
	return ret;
}
	
var gridObj_chkSysNodeReport = {
	id : "wg_11"
	,colModel:[
		
   		{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
//    		,{formatter:gridCellNoneFormatter,field:'system_gb',id:'system_gb',name:'시스템구분',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
//    		,{formatter:gridCellNoneFormatter,field:'category',id:'category',name:'카테고리',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
   		,{formatter:gridCellNoneFormatter,field:'job_work_nm',id:'job_work_nm',name:'업무그룹',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
   		,{formatter:gridCellCustomFormatter1,field:'cnt_total',id:'cnt_total',name:'전체',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
   		,{formatter:gridCellCustomFormatter1,field:'cnt_ok',id:'cnt_ok',name:'정상',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
   		,{formatter:gridCellCustomFormatter1,field:'cnt_caution',id:'cnt_caution',name:'주의',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
   		,{formatter:gridCellCustomFormatter1,field:'cnt_error',id:'cnt_error',name:'오류',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
   		,{formatter:gridCellCustomFormatter1,field:'cnt_nok',id:'cnt_nok',name:'비정상',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
   		,{formatter:gridCellCustomFormatter1,field:'cnt_chk_error',id:'cnt_chk_error',name:'체크오류',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
   		,{formatter:gridCellCustomFormatter1,field:'cnt_danger',id:'cnt_danger',name:'위험',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
   		
   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
   	]
	,rows:[]
};

function getChkSysNodeItemReportList(){
	
// 	$('#ly_total_cnt').html('');
// 	$( "#btn_excel" ).hide();
	
	<%
	aGb = CommonUtil.getMessage("CHK_L.STATUS.GB").split(",");
	for(int i=0;i<aGb.length;i++){
		out.println("$('#ly_cnt_chk-"+aGb[i]+"').html(0);");
	}
	%>
	
	try{viewProgBar(true);}catch(e){}
	
	var url = '<%=sContextPath %>/common.do?c=cData&itemType=json&itemGb=chkSysNodeItemReportList&main=main';
	
	var xhr = new XHRHandler( url, null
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
// 					$('#title_chkSysNodeReport').css('display', '');
					$('#table_wg_11').show();
				}
				
				var miners_idx = 0;
				$.each(rowsObj,function(idx,data){
					if(rowsObj[(idx - miners_idx)].job_work_nm == 'Total') {
						rowsObj.splice((idx-miners_idx),1);
						miners_idx++;
// 						delete rowsObj[idx];
					} else {
// 						var chk_status = rowsObj[idx].chk_status;
// 						var cnt = parseInt($('#ly_cnt_chk-'+chk_status).html(),10)+1;
// 						$('#ly_cnt_chk-'+chk_status).html(cnt);
					}
				});
				
				gridObj_chkSysNodeReport.rows = rowsObj;
				setGridRows(gridObj_chkSysNodeReport);
				
// 				$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
				
				try{viewProgBar(false);}catch(e){}
				
				if(mTimer.containsKey('wg_11')){
					clearTimeout(mTimer.get('wg_11'));
					mTimer.remove('wg_11');
				}
				mTimer.put('wg_11',setTimeout(
					function(){
						getChkSysNodeItemReportList();
					},200*1000)
				);
			}
	, null );
	
	xhr.sendRequest();
}

function getAgentCntList(){
	
	var url = '<%=sContextPath %>/common.do?c=cData&itemGb=agentCntList&use_yn=Y';
	
	try{viewProgBar(true);}catch(e){}
	var xhr = new XHRHandler( url, null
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
						$.each(rowsObj,function(idx,data){
							$('#wg_12').append("에이전트 상태 (total : " + rowsObj[0].total + " success : " + rowsObj[0].success + " fail : " + rowsObj[0].fail + ")");
						});
						
					}
					try{viewProgBar(false);}catch(e){}
				});
			}, null );
	xhr.sendRequest();
}


function gridCellCustomFormatter2(row,cell,value,columnDef,dataContext){
	var ret = '';
	if(columnDef.id.indexOf('b_title') > -1 ){
		var num = columnDef.id.charAt(columnDef.id.length-1)-1;
		var b_cd = getCellValue(arr_gridObj_mboard[num],row,'b_cd');
		var b_code_cd = getCellValue(arr_gridObj_mboard[num],row,'b_code_cd');
		ret = "<a href='#' onclick=\"goDetail('"+b_cd+"', '"+b_code_cd+"' , '"+num+"');\" />"+value+"</a>";
	}else{
		ret = value;
	}
	return ret;
}

var arr_gridObj_mboard = [];

for(var i=1; i<=3; i++) {
	
	var gridObj_mboard = {
		id : "wg_mboard" + i
		,colModel:[
	   		{formatter:gridCellNoneFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter2,field:'b_title',id:'b_title' + i,name:'제목',width:400,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'pop_yn',id:'pop_yn',name:'팝업',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'ins_date',id:'ins_date',name:'등록일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'user_info',id:'user_info',name:'등록자',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'b_cd',id:'b_cd',name:'b_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'b_code_cd',id:'b_code_cd',name:'b_code_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	arr_gridObj_mboard.push(gridObj_mboard);
	
}


function getMBoardList(b_code_cd, num){
	try{viewProgBar(true);}catch(e){}
	$('#ly_total_cnt').html('');
	
	var url = '<%=sContextPath %>/common.do?c=cData&itemGb=mBoardList&s_b_code_cd='+b_code_cd;
	
	var xhr = new XHRHandler( url, null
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
// 						$('#table_mboard' + (num+1)).css('display', '');
						$('#table_mboard' + (num+1)).show();
						rowsObj = $.parseJSON($(this).find('json').text());
					
					}
					arr_gridObj_mboard[num].rows = rowsObj;
					setGridRows(arr_gridObj_mboard[num]);
					$('#ly_total_cnt').html('[ TOTAL : '+toComma(items.attr('cnt'))+' ]');
					
				});
				try{viewProgBar(false);}catch(e){}
				
				if(mTimer.containsKey('wg_mboard' + num)){
					clearTimeout(mTimer.get('wg_mboard' + num));
					mTimer.remove('wg_mboard' + num);
				}
				mTimer.put('wg_mboard' + num,setTimeout(
					function(){
						getMBoardList(b_code_cd, num);
					},200*1000)
				);
				
			}
	, null );
	
	xhr.sendRequest();
}

function goDetail(b_cd, b_code_cd, num){
	
	var arr_title = ['공지사항', '매뉴얼', '자료실'];
	$('#f_tmp').empty();
	$('#f_tmp').append($('<input/>', {type:'hidden', id: 's_m_code_nm', name:'s_m_code_nm', value:arr_title[num]}));
	$('#f_tmp').append($('<input/>', {type:'hidden', id: 's_b_code_nm', name:'s_b_code_nm', value:arr_title[num]}));
	$('#f_tmp').append($('<input/>', {type:'hidden', id: 's_b_code_cd', name:'s_b_code_cd', value:b_code_cd}));
	var url = "<%=sContextPath %>/works.do?c=c7101&v_gb=V&s_b_cd=" + b_cd;
	
	$('#btn_c71').trigger('click');
	setTimeout(function(){
// 		dlFrontView('dl_c71');
		var f = document.f_tmp;
		
		f.target = "if_c71";
		f.action = url; 
		f.submit();
	}, 300);
}
// 메인화면 위젯 추가 끝
	
	if('<%=SS_KEEP_LOGIN%>'=='Y') keepLogin();
	function keepLogin(){
		var xhr = new XHRHandler( "common.do?c=c00&a=works.common.empty", null
								,function(){
									setTimeout(keepLogin, 4*60*1000); 
								},
								function(){
									setTimeout(keepLogin, 4*60*1000); 
								} );
		xhr.sendRequest();
	}
	
	var mJobKindNm = new Map();
	<%
	String aKind[] = CommonUtil.getMessage("JOB.KIND").split(",");
	for(int i=0;i<aKind.length;i++){
		out.println("mJobKindNm.put('"+aKind[i]+"','"+CommonUtil.getMessage("JOB.KIND."+aKind[i])+"');");
	}
	%>
	var mSvrGrpNm = new Map();
	<%
	String aGrp[] = CommonUtil.getMessage("SVR.SYS.GB").split(",");
	for(int i=0;i<aGrp.length;i++){
		out.println("mSvrGrpNm.put('"+aGrp[i]+"','"+CommonUtil.getMessage("SVR.SYS.GB."+aGrp[i]+"")+"');");
	}
	%>
	
	var mTimer = new Map();
	$(document).ready(function(){
		
		$( document ).disableSelection();
		var resizeDash = function(){
			if(dlMap.containsKey('dl_p00')){
				$('#dl_p00').dialog('option','width',$(window).width()-5);
				$('#dl_p00').dialog('option','height',$(window).height());
			}else{
				$(window).unbind('resizestop',resizeDash);
			}
		};
		
		
		// 마우스 클릭 시 마우스 우클릭 메뉴 숨김
		$( document ).click(function(e){
			$('#ly_ContextMenu').hide();
			
		}).contextmenu(function(e){
			
			e.preventDefault();
			
			if($(e.target).is('.ui-dialog-titlebar,.ui-dialog-titlebar *')) return false;
			if($(e.target).is('#ly_bottom,#ly_bottom *')) return false;
			if($(e.target).is('#ly_top,#ly_top *')) return false;
			
			$('<%for(int i=0;i<aKindDash.length;i++){if(i>0) out.print(",");out.print("#contextMenu_00-"+aKindDash[i]);}%>').removeClass('ui-state-disabled').unbind('click').click(function(){
				var s_job_kind = $(this).attr('id').replace('contextMenu_00-','');
				var job_kind_nm = mJobKindNm.get(s_job_kind);
				var url = '<%=sContextPath %>/works.do?pop_if=P00&c=popDashBoard&s_job_kind='+s_job_kind;
				
				if(dlMap.containsKey('dl_p00')) dlClose('dl_p00');
				dlPopIframe01('dl_p00','작업현황 - '+job_kind_nm,$(window).width(),$(window).height(),false,false,true);
				
				$('#dl_p00').dialog('option','draggable',false);
				$('#dl_p00').dialog('option','beforeClose',function(){
					$('#ly_bottom,#ly_top').show();
				});
				
				$('#ly_bottom,#ly_top').hide();
				$(window).unbind('resizestop',resizeDash).bind('resizestop',resizeDash);
				$(window).trigger('resize');
				setTimeout(function(){
					dlFrontView('dl_p00');
					$('#if_p00').attr('src',url);
				}, 300);
			});
			
			$('#contextMenu_NET').removeClass('ui-state-disabled').unbind('click').click(function(){
				var url = '<%=sContextPath %>/common.do?&c=c00&a=works.pop.popDashBoardNetwork';
				
				if(dlMap.containsKey('dl_p00')) dlClose('dl_p00');
				dlPopIframe01('dl_p00','[네트워크] - 구성현황',$(window).width(),$(window).height(),false,false,true);
				
				$('#dl_p00').dialog('option','draggable',false);
				$('#dl_p00').dialog('option','beforeClose',function(){
					$('#ly_bottom,#ly_top').show();
				});
				
				$('#ly_bottom,#ly_top').hide();
				$(window).unbind('resizestop',resizeDash).bind('resizestop',resizeDash);
				$(window).trigger('resize');
				setTimeout(function(){
					dlFrontView('dl_p00');
					$('#if_p00').attr('src',url);
				}, 300);
			});
			
			$('#contextMenu_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				if($('#wg_01').length>0){
					$('#wg_01').remove();
				}else{
					$('#ly_wg_01').append("<a href=''><div id='wg_01' ></div></a>");
					
					$('#wg_01').append("<div id='wg_01_chart'></div>");
					
					getMyDocCntList();
					
				}
			});
			
			$('#contextMenu_02').removeClass('ui-state-disabled').unbind('click').click(function(){
				if($('#wg_02').length>0){
					$('#wg_02').remove();
				}else{
					$('#ly_wg_02').append("<a href=''><div id='wg_02' style='text-align:left;' ></div></a>");
					
					$('#wg_02').append("<div id='wg_02_chart'></div>");
					
					getApprovalDocCntList();
				}
			});
			
			$('#contextMenu_90').removeClass('ui-state-disabled').unbind('click').click(function(){
				var url = '<%=sContextPath %>/common.do?c=c00&a=works.common.fileDown';
				url += '&file_path=/manual';
				url += '&file_nm=EZRA_Job_Manual.pptx';
				
				$('#f_tmp').empty();
				var f = document.f_tmp;
				
				f.target = '_blank';
				f.action = url; 
				f.submit();
			});
			
			$('#contextMenu_91').removeClass('ui-state-disabled').unbind('click').click(function(){
				var url = '<%=sContextPath %>/common.do?c=c00&a=works.common.fileDown';
				url += '&file_path=/manual';
				url += '&file_nm=EZRA_Manual.docx';
				
				$('#f_tmp').empty();
				var f = document.f_tmp;
				
				f.target = '_blank';
				f.action = url; 
				f.submit();
			});
			
			$('#contextMenu_92').removeClass('ui-state-disabled').unbind('click').click(function(){
				var url = '<%=sContextPath %>/common.do?c=c00&a=works.common.fileDown';
				url += '&file_path=/manual';
				url += '&file_nm=EZRA_Agent_Manual.docx';
				
				$('#f_tmp').empty();
				var f = document.f_tmp;
				
				f.target = '_blank';
				f.action = url; 
				f.submit();
			});
		
			$( "#ly_ContextMenu" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
			
			
		});
<%
	aGb = CommonUtil.getMessage("CATEGORY.GB").split(",");
	for(int i=0;i<aGb.length;i++){
		if(aGb[i].indexOf("A")>-1) continue;
		
		String w = "1180";
		String h = "450";
		
		if("01".equals(aGb[i])){
			w = "500";
			h = "450";
		}
		
		if("11".equals(aGb[i]) || "16".equals(aGb[i])
				|| "12".equals(aGb[i]) || "13".equals(aGb[i])
				|| "14".equals(aGb[i]) || "19".equals(aGb[i])
							){
			for(int j=0;j<aKind.length;j++){
				if("16".equals(aGb[i]) && !( "CTM".equals(aKind[j]) || "NORMAL".equals(aKind[j]) || aKind[j].startsWith("IPL") || "DR".equals(aKind[j]) ) ) continue;
				if("13".equals(aGb[i]) && !( "CTM".equals(aKind[j]) || "NORMAL".equals(aKind[j]) || aKind[j].startsWith("IPL") || "DR".equals(aKind[j]) ) ) continue;
				if("14".equals(aGb[i]) && !( "CTM".equals(aKind[j]) || "NORMAL".equals(aKind[j]) || aKind[j].startsWith("IPL") || "DR".equals(aKind[j]) ) ) continue;
				if("19".equals(aGb[i]) && !( "CTM".equals(aKind[j]) || "NORMAL".equals(aKind[j]) || aKind[j].startsWith("IPL") || "DR".equals(aKind[j]) ) ) continue;
				
				if( "CTM".equals(aKind[j]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
				
%>
				$('#btn_c<%=aGb[i] %>-<%=aKind[j] %>').css("cursor","pointer").unbind('click').click(function() {
					
					if(!dlMap.containsKey('dl_c<%=aGb[i] %>-<%=aKind[j] %>')){
						$('#if_c<%=aGb[i] %>-<%=aKind[j] %>').width(<%=w %>).height(<%=h %>);
						dlPopIframe01('dl_c<%=aGb[i] %>-<%=aKind[j] %>','<%=CommonUtil.getMessage("CATEGORY.GB."+aGb[i]) %> - <%=CommonUtil.getMessage("JOB.KIND."+aKind[j]) %>',$('#if_c<%=aGb[i] %>-<%=aKind[j] %>').width(),$('#if_c<%=aGb[i] %>-<%=aKind[j] %>').height(),true,true,true,<%=CommonUtil.getMessage("MAIN.WIN.MAXIMUM") %>);
						
						setTimeout(function(){
							$('#if_c<%=aGb[i] %>-<%=aKind[j] %>').attr('src','<%=sContextPath %>/works.do?c=c00&layout_gb=C<%=aGb[i] %>&s_job_kind=<%=aKind[j] %>');
						}, 300);
						
					}else{
						dlFrontView('dl_c<%=aGb[i] %>-<%=aKind[j] %>');
					}
					
				});
				
				
<%
			}
		}else{
%>
			$('#btn_c<%=aGb[i] %>').css("cursor","pointer").unbind('click').click(function() {

				if(!dlMap.containsKey('dl_c<%=aGb[i] %>')){
					$('#if_c<%=aGb[i] %>').width(<%=w %>).height(<%=h %>);
					<%if("01".equals(aGb[i])||"02".equals(aGb[i])||"71".equals(aGb[i])){%>
					dlPopIframe01('dl_c<%=aGb[i] %>','<%=CommonUtil.getMessage("CATEGORY.GB."+aGb[i]) %>',$('#if_c<%=aGb[i] %>').width(),$('#if_c<%=aGb[i] %>').height(),true,true,true);
					<%}else{%>
					dlPopIframe01('dl_c<%=aGb[i] %>','<%=CommonUtil.getMessage("CATEGORY.GB."+aGb[i]) %>',$('#if_c<%=aGb[i] %>').width(),$('#if_c<%=aGb[i] %>').height(),true,true,true,<%=CommonUtil.getMessage("MAIN.WIN.MAXIMUM") %>);
					<%}%>
					
					setTimeout(function(){
						$('#if_c<%=aGb[i] %>').attr('src','<%=sContextPath %>/works.do?c=c00&layout_gb=C<%=aGb[i] %>');
					}, 300);
					
				}else{
					dlFrontView('dl_c<%=aGb[i] %>');
				}
				
			});
<%
		}
	}
%>

<%
	aGb = CommonUtil.getMessage("ADMIN.CATEGORY.GB").split(",");
	for(int i=0;i<aGb.length;i++){
		String w = "1200";
		String h = "500";
		String cGb = aGb[i];
		
		if("07".equals(cGb)){
			w = "1000";
			h = "450";
		}else if("01".equals(cGb) || "03".equals(cGb) || "04".equals(cGb) || "04-CTM".equals(cGb) || "11".equals(cGb) ){  
			w = "900";
			h = "450";
		}else if("12".equals(cGb) || "21".equals(cGb) || "22".equals(cGb)){
			w = "1180";
			h = "450";
		}else if("13".equals(cGb)){ 
			w = "1400";  
			h = "450";
		}
		
%>
		$('#btn_a<%=cGb %>,#btn_cA<%=cGb %>').css("cursor","pointer").unbind('click').click(function() {
			
			if(!dlMap.containsKey('dl_a<%=cGb %>')){
				$('#if_a<%=cGb %>').width(<%=w %>).height(<%=h %>);
				var maxSize = null;
				if($(this).attr('id') == 'btn_a05') {
					maxSize = true;
				}
				
				// 팝업 띄우고
				dlPopIframe01('dl_a<%=cGb %>','<%=CommonUtil.getMessage("ADMIN.CATEGORY.GB."+cGb) %>',$('#if_a<%=cGb %>').width(),$('#if_a<%=cGb %>').height(),true,true,true,maxSize);
				
				// 300밀리세컨 후 링크 이동
				setTimeout(function(){
					$('#if_a<%=cGb %>').attr('src','<%=sContextPath %>/works.do?c=c00&layout_gb=A<%=cGb.replaceAll("-CTM","") %><%if(cGb.endsWith("-CTM")) out.print("&s_job_kind=CTM");%>');
				}, 300);
				
			}else{
				dlFrontView('dl_a<%=cGb %>');
			}
		});
<%
	}
%>
		function getUserMsgChkCnt(){
			var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userMsgChkCnt&s_user_cd=<%=SS_USER_CD %>';
			
			var xhr = new XHRHandler( url, null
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
								items.find('item').each(function(i){
									var total_count = $(this).find('total_count').text();
									
									if(total_count=='0'){
										$('#ly_user_msg_chk_cnt').remove();
									}else{
										if($('#btn_c01').attr('title')!=null){
											$('#btn_c01').poshytip('update',$('#btn_c01').attr('title')+"<span id='ly_user_msg_chk_cnt' style='font-size:7px;color:orange;'>("+total_count+")</span>");
											$('#btn_c01').poshytip('show');
											$('#btn_c01').poshytip('hideDelayed',7000);
										}else{
											if($('#ly_user_msg_chk_cnt').length>0){
												$('#ly_user_msg_chk_cnt').html("("+total_count+")");
											}else{
												$('#btn_c01 a').append("<span id='ly_user_msg_chk_cnt' style='font-size:7px;color:orange;'>("+total_count+")</span>");
											}
										}
										
									}
									
								});
							}
							
							if(mTimer.containsKey('wg_msg')){
								clearTimeout(mTimer.get('wg_msg'));
								mTimer.remove('wg_msg');
							}
							mTimer.put('wg_msg',setTimeout(
								function(){
									getUserMsgChkCnt();
								},60*1000)
// 								20*1000
							);
							
						});
					}
			, null );
			
			xhr.sendRequest();
		}
		getAgentPreviewList();
		getMyDocCntList();
		getApprovalDocCntList();
		getActJobCntList('<%=s_order_ymd%>');
		getFileTransCntList();
// 		getUserMsgChkCnt(); 
		
		//메인화면 위젯
		
		//메인화면 위젯 끝
		
	});
		
	function popDefJobW(job_kind,job_kind_nm,svr_grp,job_work,group_cd,addParam){
		
		if(job_kind == null) job_kind = '';
		
		if(addParam == undefined || addParam == null) addParam = ''; 
		
		var url = '<%=sContextPath %>/works.do?pop_if=P01-'+job_kind+'&c=popDefJobW&s_job_kind='+job_kind+'&s_group_cd='+group_cd+addParam;
		url+=('&s_svr_grp='+encodeURIComponent(svr_grp));
		if(job_work!=null && job_work!='') url+=('&init_job_work='+job_work);
		
		if(!dlMap.containsKey('dl_p01-'+job_kind)){
			$('#if_p01-'+job_kind).width(1200).height(600);
			if(!mSvrGrpNm.get(svr_grp)){
				dlPopIframe01('dl_p01-'+job_kind,'작업등록[신규] - '+job_kind_nm+'[전체]',$('#if_p01-'+job_kind).width(),$('#if_p01-'+job_kind).height(),true,true,true);
			}else{
				dlPopIframe01('dl_p01-'+job_kind,'작업등록[신규] - '+job_kind_nm+'['+mSvrGrpNm.get(svr_grp)+']',$('#if_p01-'+job_kind).width(),$('#if_p01-'+job_kind).height(),true,true,true);
			}
			
			setTimeout(function(){
				dlFrontView('dl_p01-'+job_kind);
				$('#if_p01-'+job_kind).attr('src',url);
			}, 300);
		}else{
			setTimeout(function(){
				dlFrontView('dl_p01-'+job_kind);
			}, 300);
		}
	}
	
	function popDefJobM(job_kind,job_kind_nm,svr_grp,job_work,addParam,s_group_cd,s_job_view){
		if(job_kind == null) job_kind = '';
		
		if(addParam == undefined || addParam == null) addParam = '';
		
		var url = '<%=sContextPath %>/works.do?pop_if=P02-'+job_kind+'&c=popDefJobM&s_job_kind='+job_kind+addParam;
		
		if(svr_grp!='') url+=('&s_svr_grp='+encodeURIComponent(svr_grp));
		if(job_work!=null && job_work!='') url+=('&init_job_work='+job_work);
		if(s_group_cd!='') url+=('&s_group_cd='+s_group_cd);
		if(s_job_view!='') url+=('&s_job_view='+s_job_view);

		var title = '';
		if(job_kind=='') title = '작업등록정보';
		else if(!mSvrGrpNm.get(svr_grp)){ 
			title = '작업등록정보[편집] - '+job_kind_nm+'[전체]';  
		}else{
			title = '작업등록정보[편집] - '+job_kind_nm+'['+mSvrGrpNm.get(svr_grp)+']';
		}
		if(dlMap.containsKey('dl_p02-'+job_kind)) dlClose('dl_p02-'+job_kind);
		$('#if_p02-'+job_kind).width(1200).height(600); 
		dlPopIframe01('dl_p02-'+job_kind,title,$('#if_p02-'+job_kind).width(),$('#if_p02-'+job_kind).height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p02-'+job_kind);
			var f = document.f_tmp;
			
			f.target = 'if_p02-'+job_kind;
			f.action = url; 
			f.submit();
		}, 300);
		
	}
	 
	function popDefJobV(cmd_node){   
		
		var url = '<%=sContextPath %>/works.do?pop_if=P02-&c=popDefJobV&s_cmd_node='+cmd_node;
		
		var title = '작업등록정보';
		if(dlMap.containsKey('dl_p02-')) dlClose('dl_p02-');
		$('#if_p02-').width(1200).height(600);
		dlPopIframe01('dl_p02-',title,$('#if_p02-').width(),$('#if_p02-').height(),true,true,true);
		
		setTimeout(function(){ 
			dlFrontView('dl_p02-');
			var f = document.f_tmp;
			
			f.target = 'if_p02-'; 
			f.action = url; 
			f.submit();
		}, 300);
	}
	
	function popDefJobM_crontab(job_kind, jsonArray){    
		
		var crontab_info = JSON.stringify(jsonArray);
		
		if(job_kind == null) job_kind = '';
		
   		var url = '<%=sContextPath %>/works.do?pop_if=P02-'+job_kind+'&c=popDefJobCron&s_job_kind='+job_kind;   

		var title = '';
		title = '작업등록정보[편집] - [전체]';
		
		if(dlMap.containsKey('dl_p02-'+job_kind)) dlClose('dl_p02-'+job_kind);
		$('#if_p02-'+job_kind).width(1200).height(600); 
		dlPopIframe01('dl_p02-'+job_kind,title,$('#if_p02-'+job_kind).width(),$('#if_p02-'+job_kind).height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p02-'+job_kind);
			
			$('#f_tmp').empty();
			var f = document.f_tmp;
			
			$('#f_tmp').append($('<input/>', {type:'hidden', id: 'jsonArray', name:'jsonArray', value:crontab_info}));  
			
			f.target = 'if_p02-'+job_kind;
			f.action = url; 
			f.submit();
		}, 300);
	}
	
	function popDefJobMDocUdt(doc_job_cd,edit_yn){
		
		var url = '<%=sContextPath %>/works.do?pop_if=P02-&c=popDefJobM&doc_job_cd='+doc_job_cd+'&edit_yn='+edit_yn;
		
		var title = '작업수정요청서 ['+doc_job_cd+']';
		
		if(dlMap.containsKey('dl_p02-')) dlClose('dl_p02-');
		$('#if_p02-').width(1200).height(600);
		dlPopIframe01('dl_p02-',title,$('#if_p02-').width(),$('#if_p02-').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p02-');
			var f = document.f_tmp;
			
			f.target = 'if_p02-';
			f.action = url; 
			f.submit();
		}, 300);
		
	}
	 
	function popDefJobMUdt(compare_yn, doc_state, doc_cd){ 
		
				var url = '<%=sContextPath %>/works.do?pop_if=P02-&c=popDefJobM&compare_yn='+compare_yn+'&doc_state='+doc_state+'&doc_cd='+doc_cd;
				
				var title = '작업수정정보';
				
				if(dlMap.containsKey('dl_p02-')) dlClose('dl_p02-');
				$('#if_p02-').width(1200).height(600);
				dlPopIframe01('dl_p02-',title,$('#if_p02-').width(),$('#if_p02-').height(),true,true,true);
				
				setTimeout(function(){
					dlFrontView('dl_p02-');
					var f = document.f_tmp;
					
					f.target = 'if_p02-';
					f.action = url; 
					f.submit();
				}, 300);
				
	}
	
	function popDefJobV_ctm(job_kind,job_kind_nm,data_center){
		if(job_kind == null) job_kind = '';
		
		var url = '<%=sContextPath %>/works.do?pop_if=P02-'+job_kind+'&c=popDefJobV_ctm&s_data_center='+data_center;
		
		var title = '작업등록정보[CTM]';
		
		if(dlMap.containsKey('dl_p02-'+job_kind)) dlClose('dl_p02-'+job_kind);
		$('#if_p02-'+job_kind).width(1150).height(500);
		dlPopIframe01('dl_p02-'+job_kind,title,$('#if_p02-'+job_kind).width(),$('#if_p02-'+job_kind).height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p02-'+job_kind);
			var f = document.f_tmp;
			
			f.target = 'if_p02-'+job_kind;
			f.action = url; 
			f.submit();
		}, 300);
		
	}

	function popDefJobM_ctm(job_kind,job_kind_nm,data_center,sched_table){
		if(job_kind == null) job_kind = '';
		
		if(sched_table == null) sched_table = '';
		
		var url = '<%=sContextPath %>/works.do?pop_if=P02-'+job_kind+'&c=popDefJobM_ctm&s_data_center='+data_center+'&s_ctm_sched_table='+sched_table;
		
		var title = '작업등록/수정[CTM]';
		
		if(dlMap.containsKey('dl_p02-'+job_kind)) dlClose('dl_p02-'+job_kind);
		$('#if_p02-'+job_kind).width(1200).height(600);
		dlPopIframe01('dl_p02-'+job_kind,title,$('#if_p02-'+job_kind).width(),$('#if_p02-'+job_kind).height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p02-'+job_kind);
			var f = document.f_tmp;
			
			f.target = 'if_p02-'+job_kind;
			f.action = url; 
			f.submit();
		}, 300);
		
	}

	function popActJobM_ctm(job_kind,job_kind_nm,data_center){
		if(job_kind == null) job_kind = '';
		
		var url = '<%=sContextPath %>/works.do?pop_if=P02-'+job_kind+'&c=popActJobM_ctm&s_data_center='+data_center;
		
		var title = '작업수정[CTM]';
		
		if(dlMap.containsKey('dl_p02-'+job_kind)) dlClose('dl_p02-'+job_kind);
		$('#if_p02-'+job_kind).width(1200).height(600);
		dlPopIframe01('dl_p02-'+job_kind,title,$('#if_p02-'+job_kind).width(),$('#if_p02-'+job_kind).height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p02-'+job_kind);
			var f = document.f_tmp;
			
			f.target = 'if_p02-'+job_kind;
			f.action = url; 
			f.submit();
		}, 300);
		
	}

	function popActJobM(){
		var url = '<%=sContextPath %>/works.do?pop_if=P03&c=popActJobM';
		
		if(dlMap.containsKey('dl_p03')) dlClose('dl_p03');
		$('#if_p03').width(1200).height(600);
		dlPopIframe01('dl_p03','작업수행-정보/편집',$('#if_p03').width(),$('#if_p03').height(),true,true,true);
		//dlPopIframe01('dl_p03','작업수행-정보',$('#if_p03').width(),$('#if_p03').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p03');
			var f = document.f_tmp;
			
			f.target = "if_p03";
			f.action = url; 
			f.submit();
		}, 300);
		
	}
	
	function popActJobLog(order_ymd,job_id){
		var url = '<%=sContextPath %>/works.do?pop_if=P04&c=popActJobLog';
		url +='&s_order_ymd='+order_ymd;
		url +='&s_job_id='+encodeURIComponent(job_id);
		
		if(dlMap.containsKey('dl_p04')) dlClose('dl_p04');
		$('#if_p04').width(800).height(400);
		dlPopIframe01('dl_p04','작업 [Log]',$('#if_p04').width(),$('#if_p04').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p04');
			$('#if_p04').attr('src',url);
		}, 300);
	}

	function popActJobLog_ctm(data_center,order_ymd,order_id,job_name){
		var url = '<%=sContextPath %>/works.do?pop_if=P04&c=popActJobLog_ctm';
		url +='&s_data_center='+data_center;
		url +='&s_order_ymd='+order_ymd;
		url +='&s_order_id='+order_id;
		url +='&s_job_id='+encodeURIComponent(job_name);
		
		if(dlMap.containsKey('dl_p04')) dlClose('dl_p04');
		$('#if_p04').width(800).height(400);
		dlPopIframe01('dl_p04','작업 [Log]['+order_id+']',$('#if_p04').width(),$('#if_p04').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p04');
			$('#if_p04').attr('src',url);
		}, 300);
	}
	
	function popActJobHis(job_id){
		var url = '<%=sContextPath %>/works.do?pop_if=P05&c=popActJobHis';
		url +='&job_id='+encodeURIComponent(job_id);
		
		if(dlMap.containsKey('dl_p05')) dlClose('dl_p05');
		$('#if_p05').width(800).height(400);
		dlPopIframe01('dl_p05','작업 [History]',$('#if_p05').width(),$('#if_p05').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p05');
			$('#if_p05').attr('src',url);
		}, 300);
	}


	function popActJobHis_ctm(data_center,job_id){
		var url = '<%=sContextPath %>/works.do?pop_if=P05&c=popActJobHis_ctm';
		url +='&s_data_center='+data_center;
		url +='&s_job_id='+encodeURIComponent(job_id);
		
		if(dlMap.containsKey('dl_p05')) dlClose('dl_p05');
		$('#if_p05').width(800).height(400);
		dlPopIframe01('dl_p05','작업 [History]',$('#if_p05').width(),$('#if_p05').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p05');
			$('#if_p05').attr('src',url);
		}, 300);
	}

	var sysoutcnt = 1;
	function popActJobSysout(order_ymd,job_id,run_cnt,job_gb,cmd_node,sel_yn){
		if(sel_yn==null) sel_yn = 'Y';
		var url = '<%=sContextPath %>/works.do?pop_if=P06-'+sysoutcnt+'&c=popActJobSysout';
		url +='&s_order_ymd='+order_ymd;
		url +='&s_job_id='+encodeURIComponent(job_id);
		url +='&s_run_cnt='+run_cnt;
		url +='&s_job_gb='+job_gb;
		url +='&s_cmd_node='+cmd_node;
		url +='&sel_yn='+sel_yn;
		
		if(dlMap.containsKey('dl_p06-' + sysoutcnt)) {
			dlClose('dl_p06-' + sysoutcnt);
		} else {
			var text = "";
			text += "<div id='dl_p06-" + sysoutcnt + "' style='overflow:hidden;display:none;padding:0;'>";
			text += "<iframe id='if_p06-" + sysoutcnt + "' name='if_p06-" + sysoutcnt + "' src='about:blank' width='0px' height='0px' scrolling='no'  frameborder='0'  ></iframe>";
			text += "</div>";
			$('#dl_p06_sysout').append(text);
		}
		
		$('#if_p06-' + sysoutcnt).width(800).height(400);
		dlPopIframe01('dl_p06-' + sysoutcnt,'작업 [Sysout]',$('#if_p06-' + sysoutcnt).width(),$('#if_p06-' + sysoutcnt).height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p06-' + sysoutcnt);
			$('#if_p06-' + sysoutcnt).attr('src',url);
			
			if(sysoutcnt == <%=CommonUtil.getMessage("MAX.SYSOUT.CNT")%>) sysoutcnt = 0;
			sysoutcnt++;
		}, 300);
		
	}
	
	function popAttachSerTransfer(file_name, ser_dir, remote_dir2, host, port, tail, ser_os){
		var url = '<%=sContextPath %>/works.do?pop_if=P06&c=fileViewCall';
		url +='&file_name='+file_name;
		url +='&ser_dir='+encodeURIComponent(ser_dir);
		url +='&remote_dir2='+encodeURIComponent(remote_dir2);
		url +='&host='+host;
		url +='&port='+port;
		url +='&tail='+tail;
		url +='&ser_os='+ser_os;
		
		if(tail == "true"){
			if(dlMap.containsKey('dl_p06')) dlClose('dl_p06');
			$('#if_p06').width(800).height(400);
			dlPopIframe01('dl_p06','파일 조회',$('#if_p06').width(),$('#if_p06').height(),true,true,true);
			
			setTimeout(function(){
				dlFrontView('dl_p06');
				$('#if_p06').attr('src',url);
			}, 300);
		}else {
			if(dlMap.containsKey('dl_p06')) dlClose('dl_p06');
			$('#if_p06').width(800).height(400);
			dlPopIframe01('dl_p06','파일 조회 (지정된 범위내에서)',$('#if_p06').width(),$('#if_p06').height(),true,true);
			
			setTimeout(function(){
				dlFrontView('dl_p06');
				$('#if_p06').attr('src',url);
			}, 300);
		}
	}
	
	function popAttachSerTransfer_log(file_name, ser_dir, remote_dir2, host, port, tail, ser_os, agt_home){
		var url = '<%=sContextPath %>/works.do?pop_if=P06&c=fileViewCall_log';
		url +='&file_name='+file_name;
		url +='&ser_dir='+encodeURIComponent(ser_dir);
		url +='&remote_dir2='+encodeURIComponent(remote_dir2);
		url +='&host='+host;
		url +='&port='+port;
		url +='&tail='+tail;
		url +='&ser_os='+ser_os;
		if(ser_os == "WINDOWS") {
			url +='&agt_home='+encodeURIComponent(agt_home);
		}else{
			url +='&agt_home='+agt_home;
		}
		
		if(tail == "true"){
			if(dlMap.containsKey('dl_p06')) dlClose('dl_p06');
			$('#if_p06').width(800).height(400);
			dlPopIframe01('dl_p06','파일 조회(문자열검색)',$('#if_p06').width(),$('#if_p06').height(),true,true,true);
			
			setTimeout(function(){
				dlFrontView('dl_p06');
				$('#if_p06').attr('src',url);
			}, 300);
		}else {
			if(dlMap.containsKey('dl_p06')) dlClose('dl_p06');
			$('#if_p06').width(800).height(400);
			dlPopIframe01('dl_p06','파일 조회(문자열검색)',$('#if_p06').width(),$('#if_p06').height(),true,true);
			
			setTimeout(function(){
				dlFrontView('dl_p06');
				$('#if_p06').attr('src',url);
			}, 300);
		}
	}
	
	function popAttachSerTransfer_svr(doc_cd, file_seq, file_nm, ser_dir, host, tail, trans_gb, send_def_dir, send_cd){
		var url = '<%=sContextPath %>/works.do?pop_if=P06&c=fileViewCall_svr';
		url +='&doc_cd='+doc_cd;
		url +='&file_seq='+file_seq;
// 		url +='&remote_dir2='+encodeURIComponent(remote_dir2);
		url +='&file_nm='+file_nm;
// 		url +='&ser_dir='+ser_dir;
		url +='&ser_dir='+encodeURIComponent(ser_dir);
		url +='&host='+host;
		url +='&tail='+tail;
		url +='&trans_gb='+trans_gb;
		url +='&send_def_dir='+send_def_dir;
		url +='&send_cd='+send_cd;

		if(tail == "true"){
			if(dlMap.containsKey('dl_p06')) dlClose('dl_p06');
			$('#if_p06').width(800).height(400);
			dlPopIframe01('dl_p06','파일 조회',$('#if_p06').width(),$('#if_p06').height(),true,true,true);
			
			setTimeout(function(){
				dlFrontView('dl_p06');
				$('#if_p06').attr('src',url);
			}, 300);
		}else {
			if(dlMap.containsKey('dl_p06')) dlClose('dl_p06');
			$('#if_p06').width(800).height(400);
			dlPopIframe01('dl_p06','파일 조회 (지정된 범위내에서)',$('#if_p06').width(),$('#if_p06').height(),true,true);
			
			setTimeout(function(){
				dlFrontView('dl_p06');
				$('#if_p06').attr('src',url);
			}, 300);
		}
	}
	
	function popCtmCalView(cal_cd, cal_y){
		var url = '<%=sContextPath %>/works.do?pop_if=P06&c=ctmCalView';
		url +='&cal_cd='+cal_cd;
		url +='&cal_y='+cal_y;
		
		if(dlMap.containsKey('dl_p06')) dlClose('dl_p06');
		$('#if_p06').width(800).height(500);
		dlPopIframe01('dl_p06','CTM 캘린더 조회',$('#if_p06').width(),$('#if_p06').height(),true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p06');
			$('#if_p06').attr('src',url);
		}, 300);
	}
	
	function popCtmCalSync(cal_cd, cal_y){
		var url = '<%=sContextPath %>/works.do?pop_if=P06&c=ctmCalSync';
		url +='&cal_cd='+cal_cd;
		url +='&cal_y='+cal_y;

		if(dlMap.containsKey('dl_p06')) dlClose('dl_p06');
		$('#if_p06').width(1500).height(500);
		dlPopIframe01('dl_p06','CTM 캘린더 비교 조회',$('#if_p06').width(),$('#if_p06').height(),true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p06');
			$('#if_p06').attr('src',url);
		}, 300);
	}
	
	function popCronTabView(s_c_cd, s_cmd_owner, host, port, os_gb, adm){ 
		var url = '<%=sContextPath %>/works.do?pop_if=P06&c=cronTabView';  
		url +='&s_c_cd='+s_c_cd;
		url +='&s_cmd_owner='+s_cmd_owner;
		url +='&host='+host;    
		url +='&port='+port;  
		url +='&os_gb='+os_gb;   
		url +='&adm='+adm;     
		
		if(dlMap.containsKey('dl_p06')) dlClose('dl_p06');
		$('#if_p06').width(800).height(400);
		dlPopIframe01('dl_p06','크론탭 수정',$('#if_p06').width(),$('#if_p06').height(),true,true);
		 
		setTimeout(function(){  
			dlFrontView('dl_p06');
			$('#if_p06').attr('src',url);
		}, 300);
	}
	
	function popActJobWhy_ctm(act_yn,data_center,order_ymd,order_id,job_name){
		var url = '<%=sContextPath %>/works.do?pop_if=P06&c=popActJobWhy_ctm';
		url +='&act_yn='+act_yn;
		url +='&s_data_center='+data_center;
		url +='&s_order_ymd='+order_ymd;
		url +='&s_order_id='+order_id;
		url +='&s_job_id='+encodeURIComponent(job_name);
		
		if(dlMap.containsKey('dl_p06')) dlClose('dl_p06');
		$('#if_p06').width(800).height(400);
		dlPopIframe01('dl_p06','작업 [Why]['+order_id+']',$('#if_p06').width(),$('#if_p06').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p06');
			$('#if_p06').attr('src',url);
		}, 300);
	}
	
	function popActJobSysout_ctm(act_yn,data_center,order_ymd,order_id,run_cnt,cpu_id,job_name,sel_yn){
		if(sel_yn==null) sel_yn = 'Y';
		var url = '<%=sContextPath %>/works.do?pop_if=P06&c=popActJobSysout_ctm';
		url +='&act_yn='+act_yn;
		url +='&s_data_center='+data_center;
		url +='&s_order_ymd='+order_ymd;
		url +='&s_order_id='+order_id;
		url +='&s_run_cnt='+run_cnt;
		url +='&s_cpu_id='+encodeURIComponent(cpu_id);
		url +='&s_job_id='+encodeURIComponent(job_name);
		url +='&sel_yn='+sel_yn;
		
		if(dlMap.containsKey('dl_p06')) dlClose('dl_p06');
		$('#if_p06').width(800).height(400);
		dlPopIframe01('dl_p06','작업 [Sysout]['+order_id+']',$('#if_p06').width(),$('#if_p06').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p06');
			$('#if_p06').attr('src',url);
		}, 300);
	}
	
	
	function popJobVerHis(job_id,ver_seq){
		var url = '<%=sContextPath %>/works.do?pop_if=P07&c=popJobVerHis';
		url +='&job_id='+job_id;
		url +='&ver_seq='+ver_seq;
		
		if(dlMap.containsKey('dl_p07')) dlClose('dl_p07');
		$('#if_p07').width(1200).height(600);
		dlPopIframe01('dl_p07','작업 [변경이력]',$('#if_p07').width(),$('#if_p07').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p07');
			$('#if_p07').attr('src',url);
		}, 300);
	}
	
	function popActJobV_ctm(){
		var url = '<%=sContextPath %>/works.do?pop_if=P08&c=popActJobV_ctm';
		
		if(dlMap.containsKey('dl_p08')) dlClose('dl_p08');
		$('#if_p08').width(1200).height(600);
		dlPopIframe01('dl_p08','작업수행[CTM]-정보',$('#if_p08').width(),$('#if_p08').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p08');
			var f = document.f_tmp;
			
			f.target = "if_p08";
			f.action = url; 
			f.submit();
		}, 300);
	}

	function popActJobS(){
		var url = '<%=sContextPath %>/works.do?pop_if=P08&c=popActJobS';
		
		if(dlMap.containsKey('dl_p08')) dlClose('dl_p08');
		$('#if_p08').width(1200).height(600);
		dlPopIframe01('dl_p08','작업수행-정보',$('#if_p08').width(),$('#if_p08').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p08');
			var f = document.f_tmp;
			
			f.target = "if_p08";
			f.action = url; 
			f.submit();
		}, 300);
		
	}

	function popActJobHisS(){
		var url = '<%=sContextPath %>/works.do?pop_if=P09&c=popActJobHisS';
		
		if(dlMap.containsKey('dl_p09')) dlClose('dl_p09');
		$('#if_p09').width(1200).height(600);
		dlPopIframe01('dl_p09','작업수행-정보',$('#if_p09').width(),$('#if_p09').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p09');
			var f = document.f_tmp;
			
			f.target = "if_p09";
			f.action = url; 
			f.submit();
		}, 300);
		
	}

	function popActJobCompareAll(order_ymd,job_id,job_gb,cmd_node_1,cmd_node_2,cmd){
		var url = '<%=sContextPath %>/works.do?pop_if=P10&c=popActJobCompareAll';
		url +='&s_order_ymd='+order_ymd;
		url +='&s_job_id='+job_id;
		url +='&s_job_gb='+job_gb;
		url +='&s_cmd_node_1='+cmd_node_1;
		url +='&s_cmd_node_2='+cmd_node_2;
		url +='&s_cmd='+encodeURIComponent(cmd);
		
		if(dlMap.containsKey('dl_p10')) dlClose('dl_p10');
		$('#if_p10').width(1200).height(600);
		dlPopIframe01('dl_p10','작업비교',$('#if_p10').width(),$('#if_p10').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p10');
			$('#if_p10').attr('src',url);
		}, 300);
	}

	function popActJobCompare(order_ymd,job_id,job_gb,cmd_node_1,cmd_node_2, cnt){
		var url = '<%=sContextPath %>/works.do?pop_if=P10&c=popActJobCompare';
		url +='&s_order_ymd='+order_ymd;
		url +='&s_job_id='+job_id;
		url +='&s_job_gb='+job_gb;
		url +='&s_cmd_node_1='+cmd_node_1;
		url +='&s_cmd_node_2='+cmd_node_2;
		url +='&s_run_cnt='+cnt;
		
		if(dlMap.containsKey('dl_p10')) dlClose('dl_p10');
		$('#if_p10').width(1200).height(600);
		dlPopIframe01('dl_p10','작업비교',$('#if_p10').width(),$('#if_p10').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p10');
			$('#if_p10').attr('src',url);
		}, 300);
	}

	function popActJobCompareDate(cmd_node, order_ymd, job_id, run_cnt, order_ymd_diff, run_cnt_diff, cyclic_yn){
		var url = '<%=sContextPath %>/works.do?pop_if=P10&c=popActJobCompareDate';
		url +='&s_cmd_node='+cmd_node;
		url +='&s_order_ymd='+order_ymd;
		url +='&s_job_id='+job_id;
		url +='&s_run_cnt='+run_cnt;
		url +='&s_order_ymd_diff='+order_ymd_diff;
		url +='&s_run_cnt_diff='+run_cnt_diff;
		url +='&s_cyclic_yn='+cyclic_yn;
		
		if(dlMap.containsKey('dl_p10')) dlClose('dl_p10');
		$('#if_p10').width(1200).height(600);
		dlPopIframe01('dl_p10','작업비교',$('#if_p10').width(),$('#if_p10').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p10');
			$('#if_p10').attr('src',url);
		}, 300);
	}
	
	function popJobFileout(job_id,order_ymd,run_cnt,cmd_node,cmd_path,cmd){
		var url = '<%=sContextPath %>/works.do?pop_if=P11&c=popJobFileout';
		url +='&s_job_id='+job_id;
		url +='&s_order_ymd='+order_ymd;
		url +='&s_run_cnt='+run_cnt;
		url +='&s_cmd_node='+cmd_node;
		url +='&s_cmd='+encodeURIComponent(cmd);
		url +='&s_cmd_path='+encodeURIComponent(cmd_path);
		
		if(dlMap.containsKey('dl_p11')) dlClose('dl_p11');
		$('#if_p11').width(800).height(400);
		dlPopIframe01('dl_p11','작업 [Fileout]',$('#if_p11').width(),$('#if_p11').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p11');
			$('#if_p11').attr('src',url);
		}, 300);
	}

	function popDefJobGraph(job_kind,job_work,cmd_node,job_grp,svr_grp,job_ids,doc_gb,list_del,s_job_view){
		
		var url = '<%=sContextPath %>/works.do?pop_if=P12&c=popDefJobGraph'; 
		
		url +='&list_del='+list_del;
		if(job_kind   != undefined && job_kind   != ''  && job_kind   != null ) url +='&s_job_kind='+job_kind;
		if(job_work   != undefined && job_work   != ''  && job_work   != null ) url +='&s_job_work='+job_work;
		if(cmd_node   != undefined && cmd_node   != ''  && cmd_node   != null ) url +='&s_cmd_node='+cmd_node;
		if(job_grp 	  != undefined && job_grp	 != ''  && job_grp    != null ) url +='&s_job_grp='+job_grp;
		if(svr_grp 	  != undefined && svr_grp    != ''  && svr_grp    != null ) url +='&s_svr_grp='+encodeURIComponent(svr_grp);
		if(job_ids 	  != undefined && job_ids    != ''  && job_ids    != null ) url +='&s_job_ids='+encodeURIComponent(job_ids);
		if(doc_gb 	  != undefined && doc_gb     != ''  && doc_gb     != null ) url +='&s_doc_gb='+doc_gb;
		if(s_job_view != undefined && s_job_view != ''  && s_job_view != null ) url +='&s_job_view='+s_job_view;
		
		if(dlMap.containsKey('dl_p12')) dlClose('dl_p12');
		$('#if_p12').width(1500).height(800); 
		dlPopIframe01('dl_p12','<%=CommonUtil.getMessage("CATEGORY.GB.16") %> - '+mJobKindNm.get(job_kind),$('#if_p12').width(),$('#if_p12').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p12');
			$('#if_p12').attr('src',url);
		}, 300);
	}
	
	function popDefJobGraphUdt(job_kind,job_work,cmd_node,job_grp,svr_grp,job_ids,doc_gb,list_del,compare_yn,doc_state,doc_cd){
		
		var url = '<%=sContextPath %>/works.do?pop_if=P12&c=popDefJobGraph';
		
		url +='&list_del='+list_del;
		if(job_kind 	!= undefined && job_kind 	 != ''  && job_kind 	!= null ) url +='&s_job_kind='+job_kind;
		if(job_work 	!= undefined && job_work 	 != ''  && job_work 	!= null ) url +='&s_job_work='+job_work;
		if(cmd_node 	!= undefined && cmd_node 	 != ''  && cmd_node 	!= null ) url +='&s_cmd_node='+cmd_node;
		if(job_grp 		!= undefined && job_grp	 	 != ''  && job_grp  	!= null ) url +='&s_job_grp='+job_grp;
		if(svr_grp 		!= undefined && svr_grp  	 != ''  && svr_grp  	!= null ) url +='&s_svr_grp='+encodeURIComponent(svr_grp);
		if(job_ids 		!= undefined && job_ids  	 != ''  && job_ids  	!= null ) url +='&s_udt_job_ids='+encodeURIComponent(job_ids);
		if(doc_gb 		!= undefined && doc_gb   	 != ''  && doc_gb   	!= null ) url +='&s_doc_gb='+doc_gb;
		if(compare_yn 	!= undefined && compare_yn   != ''  && compare_yn   != null ) url +='&compare_yn='+compare_yn;
		if(doc_state 	!= undefined && doc_state    != ''  && doc_state    != null ) url +='&doc_state='+doc_state;
		if(doc_cd 	    != undefined && doc_cd       != ''  && doc_cd       != null ) url +='&doc_cd='+doc_cd;
		
		if(dlMap.containsKey('dl_p12')) dlClose('dl_p12');
		$('#if_p12').width(1500).height(800); 
		dlPopIframe01('dl_p12','<%=CommonUtil.getMessage("CATEGORY.GB.16") %> - '+mJobKindNm.get(job_kind),$('#if_p12').width(),$('#if_p12').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p12');
			$('#if_p12').attr('src',url);
		}, 300);
	}

	function popActJobGraph(order_ymd,job_kind,job_work,cmd_node,job_grp,svr_grp){
		var url = '<%=sContextPath %>/works.do?pop_if=P13&c=popActJobGraph';
		url +='&s_order_ymd='+order_ymd;
		url +='&s_job_kind='+job_kind;
		url +='&s_job_work='+job_work;
		url +='&s_cmd_node='+cmd_node;
		url +='&s_job_grp='+job_grp;
		url +='&s_svr_grp='+encodeURIComponent(svr_grp);
		
		if(dlMap.containsKey('dl_p13')) dlClose('dl_p13');
		$('#if_p13').width(950).height(400);
		dlPopIframe01('dl_p13','<%=CommonUtil.getMessage("CATEGORY.GB.13") %> - '+mJobKindNm.get(job_kind),$('#if_p13').width(),$('#if_p13').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p13');
			$('#if_p13').attr('src',url);
		}, 300);
	}

	function popPlanDef(job_kind,job_work,svr_grp,plan_pt){
		var url = '<%=sContextPath %>/works.do?pop_if=P14&c=popPlanDef';
		url +='&s_job_kind='+job_kind;
		url +='&s_job_work='+job_work;
		url +='&s_svr_grp='+encodeURIComponent(svr_grp);
		url +='&s_plan_pt='+plan_pt;
		
		if(dlMap.containsKey('dl_p14')) dlClose('dl_p14');
		$('#if_p14').width(1400).height(700);
		dlPopIframe01('dl_p14','<%=CommonUtil.getMessage("CATEGORY.GB.21") %> - '+mJobKindNm.get(job_kind),$('#if_p14').width(),$('#if_p14').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p14');
			$('#if_p14').attr('src',url);
		}, 300);
	}

	function popDefShCompare(job_id,cmd_node){
		var url = '<%=sContextPath %>/works.do?pop_if=P15&c=popDefShCompare';
		url +='&job_id='+job_id;
		url +='&cmd_node='+cmd_node;
		
		if(dlMap.containsKey('dl_p15')) dlClose('dl_p15');
		$('#if_p15').width(1200).height(600);
		dlPopIframe01('dl_p15','승인후 파일변경비교',$('#if_p15').width(),$('#if_p15').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p15');
			$('#if_p15').attr('src',url);
		}, 300);
	}
	

	function popActJobErr(order_ymd){
		var url = '<%=sContextPath %>/works.do?pop_if=P16&c=popActJobErr&s_order_ymd='+order_ymd;
		
		if(dlMap.containsKey('dl_p16')) dlClose('dl_p16');
		$('#if_p16').width(1200).height(600);
		dlPopIframe01('dl_p16','작업수행-오류',$('#if_p16').width(),$('#if_p16').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p16');
			var f = document.f_tmp;
			
			f.target = "if_p16";
			f.action = url; 
			f.submit();
		}, 300);
		
	}
	
	function popDefJobS(){
		var url = '<%=sContextPath %>/works.do?pop_if=P17&c=popDefJobS';
		
		if(dlMap.containsKey('dl_p17')) dlClose('dl_p17');
		$('#if_p17').width(1200).height(600);
		dlPopIframe01('dl_p17','작업등록정보',$('#if_p17').width(),$('#if_p17').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p17');
			var f = document.f_tmp;
			
			f.target = "if_p17";
			f.action = url; 
			f.submit();
		}, 300);
		
	}
	
	function popDefJobForecast_ctm(){
		var url = '<%=sContextPath %>/works.do?pop_if=P18&c=popDefJobForecast_ctm';
		
		if(dlMap.containsKey('dl_p18')) dlClose('dl_p18');
		$('#if_p18').width(800).height(400);
		dlPopIframe01('dl_p18','작업 [Forecast]',$('#if_p18').width(),$('#if_p18').height(),false,false,true);
		
		setTimeout(function(){
			dlFrontView('dl_p18');
			var f = document.f_tmp;
			
			f.target = "if_p18";
			f.action = url; 
			f.submit();
		}, 300);
		
	}
	

	function popCtmJobInfoVer(data_center,job_id,ver_seq){
		var url = '<%=sContextPath %>/works.do?pop_if=P19&c=popCtmJobInfoVer';
		url +='&s_data_center='+data_center;
		url +='&s_ver_seq='+ver_seq;
		url +='&s_job_id='+encodeURIComponent(job_id);
		
		if(dlMap.containsKey('dl_p19')) dlClose('dl_p19');
		$('#if_p19').width(950).height(400);
		dlPopIframe01('dl_p19','반영에러정보',$('#if_p19').width(),$('#if_p19').height(),false,false,false);
		
		setTimeout(function(){
			dlFrontView('dl_p19');
			$('#if_p19').attr('src',url);
		}, 300);
	}
	
	function popLkJob(job_id,order_ymd){
		var url = '<%=sContextPath %>/works.do?pop_if=P20&c=popLkJob&s_job_id='+encodeURIComponent(job_id);
		if(order_ymd!=null && order_ymd!='') url+=('&s_order_ymd='+order_ymd);
		
		if(dlMap.containsKey('dl_p20')) dlClose('dl_p20');
		$('#if_p20').width(800).height(400);
		dlPopIframe01('dl_p20','작업선후행정보',$('#if_p20').width(),$('#if_p20').height(),false,false,false);
		
		setTimeout(function(){
			dlFrontView('dl_p20');
			$('#if_p20').attr('src',url);
		}, 300);
		
	}

	function popLkJob_ctm(data_center,job_id,ctm_table_id,ctm_job_id,order_ymd,order_id){
		var url = '<%=sContextPath %>/works.do?pop_if=P20&c=popLkJob_ctm&s_data_center='+data_center+'&s_job_id='+job_id;
		if(ctm_table_id!=null && ctm_table_id!='') url+=('&s_ctm_table_id='+ctm_table_id);
		if(ctm_job_id!=null && ctm_job_id!='') url+=('&s_ctm_job_id='+ctm_job_id);
		if(order_ymd!=null && order_ymd!='') url+=('&s_order_ymd='+order_ymd);
		if(order_id!=null && order_id!='') url+=('&s_order_id='+order_id);
		
		if(dlMap.containsKey('dl_p20')) dlClose('dl_p20');
		$('#if_p20').width(900).height(300);
		dlPopIframe01('dl_p20','작업선후행정보',$('#if_p20').width(),$('#if_p20').height(),false,false,true);
		
		setTimeout(function(){
			dlFrontView('dl_p20');
			$('#if_p20').attr('src',url);
		}, 300);
		
	}
	
	function popBoard(){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=mBoardList&s_pop_yn=Y';
						
		var xhr = new XHRHandler( url, null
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
							
							var b_code_cd = rowsObj[0].b_code_cd;
							var b_cd = rowsObj[0].b_cd;
							
							var url = '<%=sContextPath %>/works.do?pop_if=P20&c=popBoard&v_gb=P';
							url +='&s_b_code_cd='+b_code_cd;
							url +='&s_b_cd='+b_cd;
							
							if(dlMap.containsKey('dl_p20')) dlClose('dl_p20');
							$('#if_p20').width(600).height(350);
							dlPopIframe01('dl_p20','공 지',$('#if_p20').width(),$('#if_p20').height(),false,false,false);
							
							setTimeout(function(){
								dlFrontView('dl_p20');
								$('#if_p20').attr('src',url);
							}, 300);
						}
						
					});
				}
		, null );
						
		xhr.sendRequest();
	}
	
	function popChkSysNode(s_svr_grp, s_category, s_job_work_nm, status) {
		if(status == 'cnt_total') {status = '';}
		if(status == 'cnt_ok') {status = '04';}
		if(status == 'cnt_caution') {status = '11';}
		if(status == 'cnt_error') {status = 'error';}
		if(status == 'cnt_nok') {status = '03';}
		if(status == 'cnt_chk_error') {status = '10';}
		if(status == 'cnt_danger') {status = '12';}
		if(s_job_work_nm == 'Total') {s_job_work_nm = '';}
		var url = '<%=sContextPath %>/works.do?pop_if=P21&c=popChkSysNode&s_svr_grp='+ s_svr_grp +'&s_category='+ encodeURIComponent(s_category) +'&s_job_work_nm='+ encodeURIComponent(s_job_work_nm) +'&chk_status='+ status;
		
		if(dlMap.containsKey('dl_p21')) dlClose('dl_p21');
		$('#if_p21').width(1200).height(600);
		dlPopIframe01('dl_p21','프로세스점검',$('#if_p21').width(),$('#if_p21').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p21');
			var f = document.f_tmp;
			
			f.target = "if_p21";
			f.action = url; 
			f.submit();
		}, 300);
		
	}
	
	function popGroupAg(user_cd){
		
		var url = '<%=sContextPath %>/works.do?pop_if=P21&c=popGroupAg&user_cd='+ user_cd; 
		
		if(dlMap.containsKey('dl_p21')) dlClose('dl_p21');
		$('#if_p21').width(1600).height(600); 
		dlPopIframe01('dl_p21','서버정보',$('#if_p21').width(),$('#if_p21').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p21');
			var f = document.f_tmp;
			
			f.target = "if_p21";
			f.action = url; 
			f.submit();
		}, 300); 
		
	}
	
	function popGroupAg_group(group_cd, group_nm, group_desc){ 
		
		var url = '<%=sContextPath %>/works.do?pop_if=P21&c=popGroupAg&s_group_cd='+ group_cd +'&group_nm='+ group_nm +'&group_desc='+ group_desc;
		
		if(dlMap.containsKey('dl_p21')) dlClose('dl_p21');
		$('#if_p21').width(1600).height(600); 
		dlPopIframe01('dl_p21','서버정보',$('#if_p21').width(),$('#if_p21').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p21');
			var f = document.f_tmp;
			
			f.target = "if_p21";
			f.action = url; 
			f.submit();
		}, 300);
		
	}
	
	function popApprSmsList(doc_cd){
		
		var url = '<%=sContextPath %>/works.do?pop_if=P21&c=popApprSmsList&s_doc_cd='+doc_cd;
		
		if(dlMap.containsKey('dl_p22')) dlClose('dl_p22');
		$('#if_p22').width(650).height(280);
		dlPopIframe01('dl_p22','SMS 통보',$('#if_p22').width(),$('#if_p22').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p22');
			var f = document.f_tmp;
			
			f.target = "if_p22";
			f.action = url; 
			f.submit();
		}, 300);
		
	}
	
	function popActSmsList(){
		
		var url = '<%=sContextPath %>/works.do?pop_if=P21&c=popActSmsList';
		
		if(dlMap.containsKey('dl_p22')) dlClose('dl_p22');
		$('#if_p22').width(650).height(280);
		dlPopIframe01('dl_p22','SMS 통보',$('#if_p22').width(),$('#if_p22').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p22');
			var f = document.f_tmp;
			
			f.target = "if_p22";
			f.action = url; 
			f.submit();
		}, 300);
		
	}
	
	function popServerW(job_kind, cmd_node, node_owner, agent_ip, agent_port) { 
		
		var url = '<%=sContextPath %>/works.do?pop_if=P23&c=popServerW&job_kind='+job_kind+'&cmd_node='+cmd_node+'&node_owner='+node_owner+'&agent_ip='+agent_ip+'&agent_port='+agent_port;     
		  
		if(dlMap.containsKey('dl_p23')) dlClose('dl_p23');    
		
		$('#if_p23').width(1100).height(600);
		
		dlPopIframe01('dl_p23','파일전송',$('#if_p23').width(),$('#if_p23').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p23');
			var f = document.f_tmp;
			
			f.target = "if_p23";
			f.action = url; 
			f.submit();
		}, 300);
	}
	
	function popInsExcelJob(job_kind, excelData){
		var url = '<%=sContextPath %>/works.do?pop_if=P24&c=c1101_excel_import_errform';
		$('#f_tmp').empty();
		$('#f_tmp').append($('<input/>', {type:'hidden', id: 's_job_kind',	name:'s_job_kind',	value:job_kind}));
		$('#f_tmp').append($('<input/>', {type:'hidden', id: 'excelData',	name:'excelData',	value:excelData}));

		if(dlMap.containsKey('dl_p24')) dlClose('dl_p24');
		$('#if_p24').width(1200).height(700);
		dlPopIframe01('dl_p24','엑셀 오류 항목',$('#if_p24').width(),$('#if_p24').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p24');
			var f = document.f_tmp;
			
			f.target = "if_p24";
			f.action = url; 
			f.submit();
		}, 300);
		
	}
	
	///////////////////////////////////////////////////////////
	function getMyDocCntList(){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=myDocCntList&s_user_cd=<%=SS_USER_CD %>&MAIN_SEARCH_DATE=<%=main_search_date%>';
						
		var xhr = new XHRHandler( url, null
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
					$(xmlDoc).find('doc').each(function(i){
										
						var items = $(this).find('items');
										
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
						}
										
						/* if($('#wg_01').length>0){
							$('#wg_01_chart').empty();
							var cc_chart = Circles.create({
								id:                  'wg_01_chart'
								,radius:              65
								,value:               -1
								,maxValue:            100
								,width:               3
								,text:                function(value){return "<div style='line-height:normal;margin-top:30px;'><div style='font-size:40px;'>"+rowsObj[0].doc_cnt_01+"</div><div style='font-size:12px;'>미결 - 내문서</div></div>";}
								,colors:              ['#EAEAEA', '#368AFF']
								,duration:            500
								,wrpClass:            'circles-wrp'
								,textClass:           'circles-text'
								,valueStrokeClass:    'circles-valueStroke'
								,maxValueStrokeClass: 'circles-maxValueStroke'
								,styleWrapper:        true
								,styleText:           true
							});
							cc_chart.update(100);
							
							$('#wg_01_chart').children('.circles-wrp').css('margin-right', '5px');
							
							if(mTimer.containsKey('wg_01')){
								clearTimeout(mTimer.get('wg_01'));
								mTimer.remove('wg_01');
							}
							mTimer.put('wg_01',setTimeout(
								function(){
									getMyDocCntList();
								},200*1000)
							);
						} */
						
						var doc_cnt_01 = rowsObj[i].doc_cnt_01; 
						var doc_cnt_02 = rowsObj[i].doc_cnt_02; 
						var doc_cnt_04 = rowsObj[i].doc_cnt_04; 
						
						$('.document_count').children('li').children('.doc_state_02').children('span').html(doc_cnt_02);
						$('.document_count').children('li').children('.doc_state_01').children('span').html(doc_cnt_01);
						$('.document_count').children('li').children('.doc_state_04').children('span').html(doc_cnt_04);
						
						
					});
				}
		, null );
						
		xhr.sendRequest();
	}
	
	function getApprovalDocCntList(){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=approvalDocCntList&s_user_cd=<%=SS_USER_CD %>&MAIN_SEARCH_DATE=<%=main_search_date%>';
		
		var xhr = new XHRHandler( url, null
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
					$(xmlDoc).find('doc').each(function(i){
						
						var items = $(this).find('items');
						
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
						}
						
						var doc_cnt_01 = rowsObj[i].doc_cnt_01; 
						var doc_cnt_98 = rowsObj[i].doc_cnt_98; 
						var doc_cnt_99 = rowsObj[i].doc_cnt_99; 
						
						$('.document_count.approval_docu').children('li').children('.approval_state_01').children('span').html(doc_cnt_01);
						$('.document_count.approval_docu').children('li').children('.approval_state_98').children('span').html(doc_cnt_98);
						$('.document_count.approval_docu').children('li').children('.approval_state_99').children('span').html(doc_cnt_99);
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function initSvrChart(gb,svr_grp){
		if($('#sg_'+gb+'_'+svr_grp).data('bar')==null){
			$('#sg_'+gb+'_'+svr_grp).data('bar',
				new ProgressBar.Line('#bar_'+gb+'_'+svr_grp, {
					strokeWidth: 4
					,easing: 'easeInOut'
					,duration: 5000
					,color: '#368AFF'
					,trailColor: '#737373'
					,trailWidth: 1
					,svgStyle: {width: '100%', height: '100%'}
					,text: {
						style: {
							color: '#737373'
							,position: 'absolute'
							,right: '0'
							,top: '15px'
							,padding: 0
							,margin: 0
							,transform: null
					    	}
					    	,autoStyleContainer: false
				  		}
					,step: function(state,bar){
						bar.setText(Math.round(bar.value() * 100) + '%');
					}
				})
			);	
		}
		
	}
	
	function getActJobSgCntList(gb, svr_grp){
		
		var url = '';
		if(gb=='c'){
			url = "<%=sContextPath %>/common.do?c=c00&a=dashboard.data_ctm&gb=TOTAL&s_job_kind=CTM&s_data_center="+svr_grp;
		}else{
			url = "<%=sContextPath %>/common.do?c=c00&a=dashboard.data&gb=TOTAL&s_job_kind=CHK_L&svr_grp="+svr_grp;
<%-- 			url = "<%=sContextPath %>/common.do?c=c00&a=dashboard.data&gb=TOTAL&s_job_kind=NORMAL&svr_grp="+svr_grp; --%>
		}
		
		var xhr = new XHRHandler( url, null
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
						
						var aCnt_wait = [];aCnt_wait.push('Wait');
						var aCnt_running = [];aCnt_running.push('Running');
						var aCnt_error = [];aCnt_error.push('Error');
						var aCnt_success = [];aCnt_success.push('Success')
						
						var tot_end = 0;
						var tot_cnt = 0;
						
						$.each(rowsObj,function(idx,data){
							
							var cnt_total = parseInt(rowsObj[idx].cnt_total.replace(/,/g,''),10);
							var cnt_wait = parseInt(rowsObj[idx].cnt_wait.replace(/,/g,''),10);
							var cnt_running = parseInt(rowsObj[idx].cnt_running.replace(/,/g,''),10);
							var cnt_error = parseInt(rowsObj[idx].cnt_error.replace(/,/g,''),10);
							var cnt_success = parseInt(rowsObj[idx].cnt_success.replace(/,/g,''),10);
							
							aCnt_wait.push(cnt_wait);
							aCnt_running.push(cnt_running);
							aCnt_error.push(cnt_error);
							aCnt_success.push(cnt_success);
							
							var cnt_end = cnt_error+cnt_success;
							
							tot_cnt += cnt_total;
							tot_end += cnt_end;
							
							
							$('#sg_'+gb+'_'+svr_grp+' .article_bottom_l').html(cnt_end+" / "+cnt_total+" <span style='color:red'>("+cnt_error+")</span>");
							if(cnt_end>0 && cnt_total>0){
								var bar = $('#sg_'+gb+'_'+svr_grp).data('bar');
								if(bar!=null){
									bar.path.setAttribute('stroke', '#368AFF');
									if(cnt_error>0 && cnt_end==cnt_total){
										bar.path.setAttribute('stroke', '#DE4F4F');
									}else if(cnt_success==cnt_total){
										bar.path.setAttribute('stroke', '#469840');
									}
									
									bar.animate(cnt_end/cnt_total);
								}
							}
							
						});
						
						
						if(mTimer.containsKey('sg_'+gb+'_'+svr_grp)){
							clearTimeout(mTimer.get('sg_'+gb+'_'+svr_grp));
							mTimer.remove('sg_'+gb+'_'+svr_grp);
						}
						mTimer.put('sg_'+gb+'_'+svr_grp,setTimeout(
							function(){
								var bar = $('#sg_'+gb+'_'+svr_grp).data('bar');
								bar.set(0);
								//setTimeout(function(){
									getActJobSgCntList(gb, svr_grp);
								//},1000);
							},300*1000)
						);
						
					});
					
					
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function returnServerW(send_dir, file_name, receive_server, receive_dir, receive_id, permission) {
		
		file_name = replaceAll(file_name, "|", " ");
		
		var cmd_param = "";
		cmd_param += "\"" + send_dir +"\"";
		cmd_param += "\n";
		cmd_param += "\"" + file_name +"\"";
		cmd_param += "\n";
		cmd_param += "\"" + receive_dir +"\"";
		cmd_param += "\n";
		cmd_param += "\"" + file_name +"\"";
		cmd_param += "\n";
		cmd_param += "\"" + receive_server +"\"";
		cmd_param += "\n";
		cmd_param += "\"" + receive_id +"\"";
		cmd_param += "\n";
		cmd_param += "\"" + permission +"\"";
		
		
		document.getElementById("if_p01-NORMAL").contentWindow.document.getElementById("i_cmd_param").value = cmd_param;
		document.getElementById("if_p01-NORMAL").contentWindow.document.getElementById("cmd_param").value = cmd_param;
		
		if(dlMap.containsKey('dl_p23')) dlClose('dl_p23');
	}
	
	function getAgentPreviewList(){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=agentPreviewCnt';
		
		var xhr = new XHRHandler( url, null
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
					$(xmlDoc).find('doc').each(function(i){
						var items = $(this).find('items');
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
						}
						var totalCnt = rowsObj[i].statOkCnt + rowsObj[i].statNotOkCnt + rowsObj[i].statWaitCnt;
						var statOkCntPer = parseInt(rowsObj[i].statOkCnt) / totalCnt * 100;
						var statNotOkCntPer = parseInt(rowsObj[i].statNotOkCnt) / totalCnt * 100;
						var statWaitCntPer = parseInt(rowsObj[i].statWaitCnt) / totalCnt * 100;
						$(".all").children("span").html(totalCnt);
						$(".success").children("span").html(rowsObj[i].statOkCnt );
						$(".error").children("span").html(rowsObj[i].statNotOkCnt );
						$(".wait").children("span").html(rowsObj[i].statWaitCnt );
						$(".agent_status_success").children("span").html(Math.round(statOkCntPer));
						
						new Chart(document.getElementById("half_dounught_chart"), {
		                    type: 'doughnut',
		                    data: {
		                        labels: ["Success", "Error", "Wait"],
		                        datasets: [{
		                            data: [statOkCntPer, statNotOkCntPer, statWaitCntPer],
		                            backgroundColor: ["#59c68a", "#ef1b4e", "#b8b8b8"],
		                            borderColor: ["#eaeff2", "#eaeff2", "#eaeff2"],
		                            borderWidth: 3
		                        }]
		                    },
		                    options: {

		                        responsive: false,
		                        legend: {
		                            display: false
		                        },
		                        tooltips: {
		                            enabled: false
		                        },
		                        hover: {
		                            mode: null
		                        },
		                        elements: {
		                            center: {
		                                text: Math.round(70 * 100),
		                                fontStyle: 'Helvetica', //Default Arial 
		                                sidePadding: 15 //Default 20 (as a percentage) 
		                            }
		                        },
		                        maintainAspectRatio: false,
		                        cutoutPercentage: 50,
		                        rotation: 1 * Math.PI,
		                        circumference: 1 * Math.PI

		                    }
		                });
					});
					
				}
		, null );
		xhr.sendRequest();
	}
	
	function getActJobCntList(order_ymd){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobCntList&s_user_cd=<%=SS_USER_CD %>&s_order_ymd='+order_ymd;
						
		var xhr = new XHRHandler( url, null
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
						actJobCntChart(rowsObj);
						/* for(var i=0;i<rowsObj.length;i++){
							var wait_cnt = rowsObj[i].wait_cnt; 
							var running_cnt = rowsObj[i].running_cnt; 
							var error_cnt = rowsObj[i].error_cnt; 
							var success_cnt = rowsObj[i].success_cnt; 
							var job_kind = rowsObj[i].job_kind; 
							
							if(job_kind == 'NORMAL'){
								actJobNormalCntChart(wait_cnt, running_cnt, error_cnt, success_cnt);	
							}else if(job_kind == 'IPL_D'){
								actJobIpldCntChart(wait_cnt, running_cnt, error_cnt, success_cnt);
							}else if(job_kind == 'IPL_D_2'){
								actJobIpld2CntChart(wait_cnt, running_cnt, error_cnt, success_cnt);
							}else if(job_kind == 'DR'){
								actJobDrCntChart(wait_cnt, running_cnt, error_cnt, success_cnt);
							}else if(job_kind == 'CHK_L'){
								actJobChklCntChart(wait_cnt, running_cnt, error_cnt, success_cnt);
							}
						} */
					});
				}
		, null );
						
		xhr.sendRequest();
	}
	
	function actJobCntChart(rowsObj){
		
		var ctx = null;
		
		chartInit1();
		chartInit2();
		chartInit3();
		chartInit4();
		chartInit5();
		chartInit6();
		chartInit7();
		chartInit8();
		for(var i=0;i<rowsObj.length;i++){
			var job_kind = rowsObj[i].job_kind; 
			var wait_cnt = rowsObj[i].wait_cnt; 
			var running_cnt = rowsObj[i].running_cnt; 
			var error_cnt = rowsObj[i].error_cnt; 
			var success_cnt = rowsObj[i].success_cnt; 
			var totalCnt = parseInt(wait_cnt)+parseInt(running_cnt)+parseInt(error_cnt)+parseInt(success_cnt);
			
			if(job_kind == 'NORMAL'){
				myChart1.destroy();
				ctx = document.getElementById("bar-chart-horizontal1");	
				new Chart(ctx, {
		            type: 'horizontalBar',
		            data: {
		                labels: ["전체", "Success", "Error", "Running", "Wait"],

		                datasets: [{
		                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
		                    data: [totalCnt, success_cnt, error_cnt, running_cnt, wait_cnt]
		                }, ]
		            },

		            options: {
		                events: false,
		                showTooltips: false,
		                legend: {
		                    display: false
		                },
		                scales: {
		                    xAxes: [{
		                        ticks: {
		                            suggestedMin: 0,
		                            suggestedMax : (totalCnt<10?10:totalCnt),
		                            stepsize:(totalCnt<10?1:10)
		                        },
		                        gridLines: {
		                            display: false // 수직 그리드 라인을 제거합니다 
		                        },

		                    }],
		                    yAxes: [{

		                        ticks: {
		                            fontSize: 14

		                        }
		                    }]
		                },
		                animation: {
                            duration: 500,
                            easing: "easeOutQuart",
                            onComplete: function () {
                                var ctx = this.chart.ctx;
                                ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                                    'normal', Chart.defaults.global.defaultFontFamily);
                                ctx.textAlign = 'center';
                                ctx.textBaseline = 'top';

                                this.data.datasets.forEach(function (dataset) {
                                    for (var i = 0; i < dataset.data.length; i++) {
                                        var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                            .data[i]
                                            ._model,
                                            scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                            .data[i]
                                            ._yScale.maxHeight;
                                        ctx.font = "bold 16px Open Sans";
                                        if(dataset.data[i] == '0'){
                                       		ctx.fillStyle = '#666666';
                                       	}else{
                                       		ctx.fillStyle = '#fff';
                                       	}
                                        var y_pos = model.y - 5;
                                        if ((scale_max - model.y) / scale_max >= 0.93) {
                                            y_pos = model.y + 20;
                                            ctx.fillStyle = '#fff';

                                        }
                                        
                                        if(dataset.data[i] == '0'){
                                       		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                                       	}else{
                                       		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                                       	}
                                    }
                                });
                            }
		                }
		            }
		        });
			}else if(job_kind == 'IPL_D'){
				myChart4.destroy();
				ctx = document.getElementById("bar-chart-horizontal4");
				new Chart(ctx, {
		            type: 'horizontalBar',
		            data: {
		                labels: ["전체", "Success", "Error", "Running", "Wait"],

		                datasets: [{
		                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
		                    data: [totalCnt, success_cnt, error_cnt, running_cnt, wait_cnt]
		                }, ]
		            },

		            options: {
		                events: false,
		                showTooltips: false,
		                legend: {
		                    display: false
		                },
		                scales: {
		                    xAxes: [{
		                        ticks: {
		                            suggestedMin: 0,
		                            suggestedMax : (totalCnt<10?10:totalCnt),
		                            stepsize:(totalCnt<10?1:10)
		                        },
		                        gridLines: {
		                            display: false // 수직 그리드 라인을 제거합니다 
		                        },

		                    }],
		                    yAxes: [{

		                        ticks: {
		                            fontSize: 14

		                        }
		                    }]
		                },
		                animation: {
                            duration: 500,
                            easing: "easeOutQuart",
                            onComplete: function () {
                                var ctx = this.chart.ctx;
                                ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                                    'normal', Chart.defaults.global.defaultFontFamily);
                                ctx.textAlign = 'center';
                                ctx.textBaseline = 'top';

                                this.data.datasets.forEach(function (dataset) {
                                    for (var i = 0; i < dataset.data.length; i++) {
                                        var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                            .data[i]
                                            ._model,
                                            scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                            .data[i]
                                            ._yScale.maxHeight;
                                        ctx.font = "bold 16px Open Sans";
                                        if(dataset.data[i] == '0'){
                                       		ctx.fillStyle = '#666666';
                                       	}else{
                                       		ctx.fillStyle = '#fff';
                                       	}
                                        var y_pos = model.y - 5;
                                        if ((scale_max - model.y) / scale_max >= 0.93) {
                                            y_pos = model.y + 20;
                                            ctx.fillStyle = '#fff';

                                        }
                                        
                                        if(dataset.data[i] == '0'){
                                       		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                                       	}else{
                                       		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                                       	}
                                    }
                                });
                            }
		                }
		            }
		        });
			}else if(job_kind == 'IPL_D_2'){
				myChart3.destroy();
				ctx = document.getElementById("bar-chart-horizontal3");
				new Chart(ctx, {
		            type: 'horizontalBar',
		            data: {
		                labels: ["전체", "Success", "Error", "Running", "Wait"],

		                datasets: [{
		                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
		                    data: [totalCnt, success_cnt, error_cnt, running_cnt, wait_cnt]
		                }, ]
		            },

		            options: {
		                events: false,
		                showTooltips: false,
		                legend: {
		                    display: false
		                },
		                scales: {
		                    xAxes: [{
		                        ticks: {
		                            suggestedMin: 0,
		                            suggestedMax : (totalCnt<10?10:totalCnt),
		                            stepsize:(totalCnt<10?1:10)
		                        },
		                        gridLines: {
		                            display: false // 수직 그리드 라인을 제거합니다 
		                        },

		                    }],
		                    yAxes: [{

		                        ticks: {
		                            fontSize: 14

		                        }
		                    }]
		                },
		                animation: {
                            duration: 500,
                            easing: "easeOutQuart",
                            onComplete: function () {
                                var ctx = this.chart.ctx;
                                ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                                    'normal', Chart.defaults.global.defaultFontFamily);
                                ctx.textAlign = 'center';
                                ctx.textBaseline = 'top';

                                this.data.datasets.forEach(function (dataset) {
                                    for (var i = 0; i < dataset.data.length; i++) {
                                        var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                            .data[i]
                                            ._model,
                                            scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                            .data[i]
                                            ._yScale.maxHeight;
                                        ctx.font = "bold 16px Open Sans";
                                        if(dataset.data[i] == '0'){
                                       		ctx.fillStyle = '#666666';
                                       	}else{
                                       		ctx.fillStyle = '#fff';
                                       	}
                                        var y_pos = model.y - 5;
                                        if ((scale_max - model.y) / scale_max >= 0.93) {
                                            y_pos = model.y + 20;
                                            ctx.fillStyle = '#fff';

                                        }
                                        
                                        if(dataset.data[i] == '0'){
                                       		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                                       	}else{
                                       		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                                       	}
                                    }
                                });
                            }
		                }
		            }
		        });
			}else if(job_kind == 'DR'){
				myChart5.destroy();
				ctx = document.getElementById("bar-chart-horizontal5");
				new Chart(ctx, {
		            type: 'horizontalBar',
		            data: {
		                labels: ["전체", "Success", "Error", "Running", "Wait"],

		                datasets: [{
		                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
		                    data: [totalCnt, success_cnt, error_cnt, running_cnt, wait_cnt]
		                }, ]
		            },

		            options: {
		                events: false,
		                showTooltips: false,
		                legend: {
		                    display: false
		                },
		                scales: {
		                    xAxes: [{
		                        ticks: {
		                            suggestedMin: 0,
		                            suggestedMax : (totalCnt<10?10:totalCnt),
		                            stepsize:(totalCnt<10?1:10)
		                        },
		                        gridLines: {
		                            display: false // 수직 그리드 라인을 제거합니다 
		                        },

		                    }],
		                    yAxes: [{

		                        ticks: {
		                            fontSize: 14

		                        }
		                    }]
		                },
		                animation: {
                            duration: 500,
                            easing: "easeOutQuart",
                            onComplete: function () {
                                var ctx = this.chart.ctx;
                                ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                                    'normal', Chart.defaults.global.defaultFontFamily);
                                ctx.textAlign = 'center';
                                ctx.textBaseline = 'top';

                                this.data.datasets.forEach(function (dataset) {
                                    for (var i = 0; i < dataset.data.length; i++) {
                                        var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                            .data[i]
                                            ._model,
                                            scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                            .data[i]
                                            ._yScale.maxHeight;
                                        ctx.font = "bold 16px Open Sans";
                                        if(dataset.data[i] == '0'){
                                       		ctx.fillStyle = '#666666';
                                       	}else{
                                       		ctx.fillStyle = '#fff';
                                       	}
                                        var y_pos = model.y - 5;
                                        if ((scale_max - model.y) / scale_max >= 0.93) {
                                            y_pos = model.y + 20;
                                            ctx.fillStyle = '#fff';

                                        }
                                        
                                        if(dataset.data[i] == '0'){
                                       		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                                       	}else{
                                       		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                                       	}
                                    }
                                });
                            }
		                }
		            }
		        });
			}else if(job_kind == 'CHK_L'){
				myChart2.destroy();
				ctx = document.getElementById("bar-chart-horizontal2");
				new Chart(ctx, {
		            type: 'horizontalBar',
		            data: {
		                labels: ["전체", "Success", "Error", "Running", "Wait"],

		                datasets: [{
		                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
		                    data: [totalCnt, success_cnt, error_cnt, running_cnt, wait_cnt]
		                }, ]
		            },

		            options: {
		                events: false,
		                showTooltips: false,
		                legend: {
		                    display: false
		                },
		                scales: {
		                    xAxes: [{
		                        ticks: {
		                            suggestedMin: 0,
		                            suggestedMax : (totalCnt<10?10:totalCnt),
		                            stepsize:(totalCnt<10?1:10)
		                        },
		                        gridLines: {
		                            display: false // 수직 그리드 라인을 제거합니다 
		                        },

		                    }],
		                    yAxes: [{

		                        ticks: {
		                            fontSize: 14

		                        }
		                    }]
		                },
		                animation: {
                            duration: 500,
                            easing: "easeOutQuart",
                            onComplete: function () {
                                var ctx = this.chart.ctx;
                                ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                                    'normal', Chart.defaults.global.defaultFontFamily);
                                ctx.textAlign = 'center';
                                ctx.textBaseline = 'top';

                                this.data.datasets.forEach(function (dataset) {
                                    for (var i = 0; i < dataset.data.length; i++) {
                                        var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                            .data[i]
                                            ._model,
                                            scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                            .data[i]
                                            ._yScale.maxHeight;
                                        ctx.font = "bold 16px Open Sans";
                                        if(dataset.data[i] == '0'){
                                       		ctx.fillStyle = '#666666';
                                       	}else{
                                       		ctx.fillStyle = '#fff';
                                       	}
                                        var y_pos = model.y - 5;
                                        if ((scale_max - model.y) / scale_max >= 0.93) {
                                            y_pos = model.y + 20;
                                            ctx.fillStyle = '#fff';

                                        }
                                        
                                        if(dataset.data[i] == '0'){
                                       		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                                       	}else{
                                       		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                                       	}
                                    }
                                });
                            }
		                }
		            }
		        });
			}else if(job_kind == 'CHK_N'){
				myChart7.destroy();
				ctx = document.getElementById("bar-chart-horizontal7");
				new Chart(ctx, {
		            type: 'horizontalBar',
		            data: {
		                labels: ["전체", "Success", "Error", "Running", "Wait"],

		                datasets: [{
		                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
		                    data: [totalCnt, success_cnt, error_cnt, running_cnt, wait_cnt]
		                }, ]
		            },

		            options: {
		                events: false,
		                showTooltips: false,
		                legend: {
		                    display: false
		                },
		                scales: {
		                    xAxes: [{
		                        ticks: {
		                            suggestedMin: 0,
		                            suggestedMax : (totalCnt<10?10:totalCnt),
		                            stepsize:(totalCnt<10?1:10)
		                        },
		                        gridLines: {
		                            display: false // 수직 그리드 라인을 제거합니다 
		                        },

		                    }],
		                    yAxes: [{

		                        ticks: {
		                            fontSize: 14

		                        }
		                    }]
		                },
		                animation: {
                            duration: 500,
                            easing: "easeOutQuart",
                            onComplete: function () {
                                var ctx = this.chart.ctx;
                                ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                                    'normal', Chart.defaults.global.defaultFontFamily);
                                ctx.textAlign = 'center';
                                ctx.textBaseline = 'top';

                                this.data.datasets.forEach(function (dataset) {
                                    for (var i = 0; i < dataset.data.length; i++) {
                                        var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                            .data[i]
                                            ._model,
                                            scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                            .data[i]
                                            ._yScale.maxHeight;
                                        ctx.font = "bold 16px Open Sans";
                                        if(dataset.data[i] == '0'){
                                       		ctx.fillStyle = '#666666';
                                       	}else{
                                       		ctx.fillStyle = '#fff';
                                       	}
                                        var y_pos = model.y - 5;
                                        if ((scale_max - model.y) / scale_max >= 0.93) {
                                            y_pos = model.y + 20;
                                            ctx.fillStyle = '#fff';

                                        }
                                        
                                        if(dataset.data[i] == '0'){
                                       		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                                       	}else{
                                       		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                                       	}
                                    }
                                });
                            }
		                }
		            }
		        });
			}else if(job_kind == 'CHK_C'){
				myChart8.destroy();
				ctx = document.getElementById("bar-chart-horizontal8");
				new Chart(ctx, {
		            type: 'horizontalBar',
		            data: {
		                labels: ["전체", "Success", "Error", "Running", "Wait"],

		                datasets: [{
		                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
		                    data: [totalCnt, success_cnt, error_cnt, running_cnt, wait_cnt]
		                }, ]
		            },

		            options: {
		                events: false,
		                showTooltips: false,
		                legend: {
		                    display: false
		                },
		                scales: {
		                    xAxes: [{
		                    	ticks: {
		                            suggestedMin: 0,
		                            suggestedMax : (totalCnt<10?10:totalCnt),
		                            stepsize:(totalCnt<10?1:10)
		                        },
		                        gridLines: {
		                            display: false // 수직 그리드 라인을 제거합니다 
		                        },

		                    }],
		                    yAxes: [{

		                        ticks: {
		                            fontSize: 14

		                        }
		                    }]
		                },
		                animation: {
                            duration: 500,
                            easing: "easeOutQuart",
                            onComplete: function () {
                                var ctx = this.chart.ctx;
                                ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                                    'normal', Chart.defaults.global.defaultFontFamily);
                                ctx.textAlign = 'center';
                                ctx.textBaseline = 'top';

                                this.data.datasets.forEach(function (dataset) {
                                    for (var i = 0; i < dataset.data.length; i++) {
                                        var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                            .data[i]
                                            ._model,
                                            scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                            .data[i]
                                            ._yScale.maxHeight;
                                        ctx.font = "bold 16px Open Sans";
                                        if(dataset.data[i] == '0'){
                                       		ctx.fillStyle = '#666666';
                                       	}else{
                                       		ctx.fillStyle = '#fff';
                                       	}
                                        var y_pos = model.y - 5;
                                        if ((scale_max - model.y) / scale_max >= 0.93) {
                                            y_pos = model.y + 20;
                                            ctx.fillStyle = '#fff';

                                        }
                                        
                                        if(dataset.data[i] == '0'){
                                       		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                                       	}else{
                                       		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                                       	}
                                    }
                                });
                            }
		                }
		            }
		        });
			}else if(job_kind == 'IPL'){
				myChart6.destroy();
				ctx = document.getElementById("bar-chart-horizontal6");
				new Chart(ctx, {
		            type: 'horizontalBar',
		            data: {
		                labels: ["전체", "Success", "Error", "Running", "Wait"],

		                datasets: [{
		                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
		                    data: [totalCnt, success_cnt, error_cnt, running_cnt, wait_cnt]
		                }, ]
		            },

		            options: {
		                events: false,
		                showTooltips: false,
		                legend: {
		                    display: false
		                },
		                scales: {
		                    xAxes: [{
		                        ticks: {
		                            suggestedMin: 0,
		                            suggestedMax : (totalCnt<10?10:totalCnt),
		                            stepsize:(totalCnt<10?1:10)
		                        },
		                        gridLines: {
		                            display: false // 수직 그리드 라인을 제거합니다 
		                        },

		                    }],
		                    yAxes: [{

		                        ticks: {
		                            fontSize: 14

		                        }
		                    }]
		                },
		                animation: {
                            duration: 500,
                            easing: "easeOutQuart",
                            onComplete: function () {
                                var ctx = this.chart.ctx;
                                ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                                    'normal', Chart.defaults.global.defaultFontFamily);
                                ctx.textAlign = 'center';
                                ctx.textBaseline = 'top';

                                this.data.datasets.forEach(function (dataset) {
                                    for (var i = 0; i < dataset.data.length; i++) {
                                        var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                            .data[i]
                                            ._model,
                                            scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                            .data[i]
                                            ._yScale.maxHeight;
                                        ctx.font = "bold 16px Open Sans";
                                        if(dataset.data[i] == '0'){
                                       		ctx.fillStyle = '#666666';
                                       	}else{
                                       		ctx.fillStyle = '#fff';
                                       	}
                                        var y_pos = model.y - 5;
                                        if ((scale_max - model.y) / scale_max >= 0.93) {
                                            y_pos = model.y + 20;
                                            ctx.fillStyle = '#fff';

                                        }
                                        
                                        if(dataset.data[i] == '0'){
                                       		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                                       	}else{
                                       		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                                       	}
                                    }
                                });
                            }
		                }
		            }
		        });
			}
		}
		
		
	}
	
	function actJobNormalCntChart(wait_cnt, running_cnt, error_cnt, success_cnt){
		var totalCnt = parseInt(wait_cnt)+parseInt(running_cnt)+parseInt(error_cnt)+parseInt(success_cnt);
		var ctx = document.getElementById("bar-chart-horizontal");
        var myChart = new Chart(ctx, {
            type: 'horizontalBar',
            data: {
                labels: ["전체", "Success", "Error", "Running", "Wait"],

                datasets: [{
                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
                    data: [totalCnt, success_cnt, error_cnt, running_cnt, wait_cnt]
                }, ]
            },

            options: {
                events: false,
                showTooltips: false,
                legend: {
                    display: false
                },
                scales: {
                    xAxes: [{
                        ticks: {
                            suggestedMin: 0,
                            suggestedMax : 100,
                            stepsize:10
                        },
                        gridLines: {
                            display: false // 수직 그리드 라인을 제거합니다 
                        },

                    }],
                    yAxes: [{

                        ticks: {
                            fontSize: 14

                        }
                    }]
                },
                animation: {
                    duration: 500,
                    easing: "easeOutQuart",
                    onComplete: function () {
                        var ctx = this.chart.ctx;
                        ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                            'normal', Chart.defaults.global.defaultFontFamily);
                        ctx.textAlign = 'center';
                        ctx.textBaseline = 'top';

                        this.data.datasets.forEach(function (dataset) {
                            for (var i = 0; i < dataset.data.length; i++) {
                                var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._model,
                                    scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._yScale.maxHeight;
                                ctx.font = "bold 16px Open Sans";
                                if(dataset.data[i] == '0'){
                               		ctx.fillStyle = '#666666';
                               	}else{
                               		ctx.fillStyle = '#fff';
                               	}
                                var y_pos = model.y - 5;
                                if ((scale_max - model.y) / scale_max >= 0.93) {
                                    y_pos = model.y + 20;
                                    ctx.fillStyle = '#fff';

                                }
                                
                                if(dataset.data[i] == '0'){
                               		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                               	}else{
                               		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                               	}
                            }
                        });
                    }
                }
            }
        });
	}
	
	function actJobIpldCntChart(wait_cnt, running_cnt, error_cnt, success_cnt){
		var totalCnt = parseInt(wait_cnt)+parseInt(running_cnt)+parseInt(error_cnt)+parseInt(success_cnt);
		var ctx = document.getElementById("bar-chart-horizontal4");
        var myChart = new Chart(ctx, {
            type: 'horizontalBar',
            data: {
                labels: ["전체", "Success", "Error", "Running", "Wait"],

                datasets: [{
                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
                    data: [totalCnt, success_cnt, error_cnt, running_cnt, wait_cnt]
                }, ]
            },

            options: {
                events: false,
                showTooltips: false,
                legend: {
                    display: false
                },
                scales: {
                    xAxes: [{
                        ticks: {
                            suggestedMin: 0,
                            suggestedMax : 100,
                            stepsize:10
                        },
                        gridLines: {
                            display: false // 수직 그리드 라인을 제거합니다 
                        },

                    }],
                    yAxes: [{

                        ticks: {
                            fontSize: 14

                        }
                    }]
                },
                animation: {
                    duration: 500,
                    easing: "easeOutQuart",
                    onComplete: function () {
                        var ctx = this.chart.ctx;
                        ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                            'normal', Chart.defaults.global.defaultFontFamily);
                        ctx.textAlign = 'center';
                        ctx.textBaseline = 'top';

                        this.data.datasets.forEach(function (dataset) {
                            for (var i = 0; i < dataset.data.length; i++) {
                                var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._model,
                                    scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._yScale.maxHeight;
                                ctx.font = "bold 16px Open Sans";
                                if(dataset.data[i] == '0'){
                               		ctx.fillStyle = '#666666';
                               	}else{
                               		ctx.fillStyle = '#fff';
                               	}
                                var y_pos = model.y - 5;
                                if ((scale_max - model.y) / scale_max >= 0.93) {
                                    y_pos = model.y + 20;
                                    ctx.fillStyle = '#fff';

                                }
                                
                                if(dataset.data[i] == '0'){
                               		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                               	}else{
                               		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                               	}
                            }
                        });
                    }
                }
            }
        });
	}
	
	function actJobIpld2CntChart(wait_cnt, running_cnt, error_cnt, success_cnt){
		var totalCnt = parseInt(wait_cnt)+parseInt(running_cnt)+parseInt(error_cnt)+parseInt(success_cnt);
		var ctx = document.getElementById("bar-chart-horizontal3");
        var myChart = new Chart(ctx, {
            type: 'horizontalBar',
            data: {
                labels: ["전체", "Success", "Error", "Running", "Wait"],

                datasets: [{
                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
                    data: [totalCnt, success_cnt, error_cnt, running_cnt, wait_cnt]
                }, ]
            },

            options: {
                events: false,
                showTooltips: false,
                legend: {
                    display: false
                },
                scales: {
                    xAxes: [{
                        ticks: {
                            suggestedMin: 0,
                            suggestedMax : 100,
                            stepsize:10
                        },
                        gridLines: {
                            display: false // 수직 그리드 라인을 제거합니다 
                        },

                    }],
                    yAxes: [{

                        ticks: {
                            fontSize: 14

                        }
                    }]
                },
                animation: {
                    duration: 500,
                    easing: "easeOutQuart",
                    onComplete: function () {
                        var ctx = this.chart.ctx;
                        ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                            'normal', Chart.defaults.global.defaultFontFamily);
                        ctx.textAlign = 'center';
                        ctx.textBaseline = 'top';

                        this.data.datasets.forEach(function (dataset) {
                            for (var i = 0; i < dataset.data.length; i++) {
                                var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._model,
                                    scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._yScale.maxHeight;
                                ctx.font = "bold 16px Open Sans";
                                if(dataset.data[i] == '0'){
                               		ctx.fillStyle = '#666666';
                               	}else{
                               		ctx.fillStyle = '#fff';
                               	}
                                var y_pos = model.y - 5;
                                if ((scale_max - model.y) / scale_max >= 0.93) {
                                    y_pos = model.y + 20;
                                    ctx.fillStyle = '#fff';

                                }
                                
                                if(dataset.data[i] == '0'){
                               		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                               	}else{
                               		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                               	}
                            }
                        });
                    }
                }
            }
        });
	}
	
	function actJobDrCntChart(wait_cnt, running_cnt, error_cnt, success_cnt){
		var totalCnt = parseInt(wait_cnt)+parseInt(running_cnt)+parseInt(error_cnt)+parseInt(success_cnt);
		alert(1);
		var ctx = document.getElementById("bar-chart-horizontal5");
        var myChart = new Chart(ctx, {
            type: 'horizontalBar',
            data: {
                labels: ["전체", "Success", "Error", "Running", "Wait"],

                datasets: [{
                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
                    data: [totalCnt, success_cnt, error_cnt, running_cnt, wait_cnt]
                }, ]
            },

            options: {
                events: false,
                showTooltips: false,
                legend: {
                    display: false
                },
                scales: {
                    xAxes: [{
                        ticks: {
                            suggestedMin: 0,
                            suggestedMax : 100,
                            stepsize:10
                        },
                        gridLines: {
                            display: false // 수직 그리드 라인을 제거합니다 
                        },

                    }],
                    yAxes: [{

                        ticks: {
                            fontSize: 14

                        }
                    }]
                },
                animation: {
                    duration: 500,
                    easing: "easeOutQuart",
                    onComplete: function () {
                        var ctx = this.chart.ctx;
                        ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                            'normal', Chart.defaults.global.defaultFontFamily);
                        ctx.textAlign = 'center';
                        ctx.textBaseline = 'top';

                        this.data.datasets.forEach(function (dataset) {
                            for (var i = 0; i < dataset.data.length; i++) {
                                var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._model,
                                    scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._yScale.maxHeight;
                                ctx.font = "bold 16px Open Sans";
                                if(dataset.data[i] == '0'){
                               		ctx.fillStyle = '#666666';
                               	}else{
                               		ctx.fillStyle = '#fff';
                               	}
                                var y_pos = model.y - 5;
                                if ((scale_max - model.y) / scale_max >= 0.93) {
                                    y_pos = model.y + 20;
                                    ctx.fillStyle = '#fff';

                                }
                                
                                if(dataset.data[i] == '0'){
                               		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                               	}else{
                               		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                               	}
                            }
                        });
                    }
                }
            }
        });
	}
	
	function actJobChklCntChart(wait_cnt, running_cnt, error_cnt, success_cnt){
		var totalCnt = parseInt(wait_cnt)+parseInt(running_cnt)+parseInt(error_cnt)+parseInt(success_cnt);
		
	 	new Chart(document.getElementById("bar-chart-horizontal2"), {
            type: 'horizontalBar',
            data: {
                labels: ["전체", "Success", "Error", "Running", "Wait"],
                datasets: [{
                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
                    data: [totalCnt, success_cnt, error_cnt, running_cnt, wait_cnt]
                }]
            },
            options: {
                events: false,
                showTooltips: false,
                legend: {
                    display: false
                },
                scales: {
                    xAxes: [{
                        ticks: {
                            suggestedMin: 0,
                            suggestedMax : 100,
                            stepSize: 10
                            
                        },
                        gridLines: {
                            display: false // 수직 그리드 라인을 제거합니다 
                        },
                       
                        stacked: true
                    }],
                    yAxes: [{

                        ticks: {
                            fontSize: 14
                        },
                        stacked: true
                    }]
                },
                animation: {
                    duration: 500,
                    easing: "easeOutQuart",
                    onComplete: function () {
                        var ctx = this.chart.ctx;
                        ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                            'normal', Chart.defaults.global.defaultFontFamily);
                        ctx.textAlign = 'center';
                        ctx.textBaseline = 'top';

                        this.data.datasets.forEach(function (dataset) {
                            for (var i = 0; i < dataset.data.length; i++) {
                                var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._model,
                                    scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._yScale.maxHeight;
                                ctx.font = "bold 16px Open Sans";
                                if(dataset.data[i] == '0'){
                               		ctx.fillStyle = '#666666';
                               	}else{
                               		ctx.fillStyle = '#fff';
                               	}
                                var y_pos = model.y - 5;
                                if ((scale_max - model.y) / scale_max >= 0.93) {
                                    y_pos = model.y + 20;
                                    ctx.fillStyle = '#fff';

                                }
                                
                                if(dataset.data[i] == '0'){
                               		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                               	}else{
                               		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                               	}
                            }
                        });
                    }
                }
            }
        });
	}
	
	function chartInit1(){
		ctx = document.getElementById("bar-chart-horizontal1");
		myChart1 = new Chart(ctx, {
            type: 'horizontalBar',
            data: {
                labels: ["전체", "Success", "Error", "Running", "Wait"],

                datasets: [{
                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
                    data: [0, 0, 0, 0, 0]
                }, ]
            },

            options: {
                events: false,
                showTooltips: false,
                legend: {
                    display: false
                },
                scales: {
                    xAxes: [{
                        ticks: {
                            suggestedMin: 0,
                            suggestedMax : 100,
                            stepsize:10
                        },
                        gridLines: {
                            display: false // 수직 그리드 라인을 제거합니다 
                        },

                    }],
                    yAxes: [{

                        ticks: {
                            fontSize: 14

                        }
                    }]
                },
                animation: {
                    duration: 500,
                    easing: "easeOutQuart",
                    onComplete: function () {
                        var ctx = this.chart.ctx;
                        ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                            'normal', Chart.defaults.global.defaultFontFamily);
                        ctx.textAlign = 'center';
                        ctx.textBaseline = 'top';

                        this.data.datasets.forEach(function (dataset) {
                            for (var i = 0; i < dataset.data.length; i++) {
                                var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._model,
                                    scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._yScale.maxHeight;
                                ctx.font = "bold 16px Open Sans";
                                if(dataset.data[i] == '0'){
                               		ctx.fillStyle = '#666666';
                               	}else{
                               		ctx.fillStyle = '#fff';
                               	}
                                var y_pos = model.y - 5;
                                if ((scale_max - model.y) / scale_max >= 0.93) {
                                    y_pos = model.y + 20;
                                    ctx.fillStyle = '#fff';

                                }
                                
                                if(dataset.data[i] == '0'){
                               		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                               	}else{
                               		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                               	}
                            }
                        });
                    }
                }
            }
        });
	}
	function chartInit2(){
		ctx = document.getElementById("bar-chart-horizontal2");
		myChart2 = new Chart(ctx, {
            type: 'horizontalBar',
            data: {
                labels: ["전체", "Success", "Error", "Running", "Wait"],

                datasets: [{
                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
                    data: [0, 0, 0, 0, 0]
                }, ]
            },

            options: {
                events: false,
                showTooltips: false,
                legend: {
                    display: false
                },
                scales: {
                    xAxes: [{
                        ticks: {
                            suggestedMin: 0,
                            suggestedMax : 100,
                            stepsize:10
                        },
                        gridLines: {
                            display: false // 수직 그리드 라인을 제거합니다 
                        },

                    }],
                    yAxes: [{

                        ticks: {
                            fontSize: 14

                        }
                    }]
                },
                animation: {
                    duration: 500,
                    easing: "easeOutQuart",
                    onComplete: function () {
                        var ctx = this.chart.ctx;
                        ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                            'normal', Chart.defaults.global.defaultFontFamily);
                        ctx.textAlign = 'center';
                        ctx.textBaseline = 'top';

                        this.data.datasets.forEach(function (dataset) {
                            for (var i = 0; i < dataset.data.length; i++) {
                                var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._model,
                                    scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._yScale.maxHeight;
                                ctx.font = "bold 16px Open Sans";
                                if(dataset.data[i] == '0'){
                               		ctx.fillStyle = '#666666';
                               	}else{
                               		ctx.fillStyle = '#fff';
                               	}
                                var y_pos = model.y - 5;
                                if ((scale_max - model.y) / scale_max >= 0.93) {
                                    y_pos = model.y + 20;
                                    ctx.fillStyle = '#fff';

                                }
                                
                                if(dataset.data[i] == '0'){
                               		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                               	}else{
                               		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                               	}
                            }
                        });
                    }
                }
            }
        });
	}
	function chartInit3(){
		ctx = document.getElementById("bar-chart-horizontal3");
		myChart3 = new Chart(ctx, {
            type: 'horizontalBar',
            data: {
                labels: ["전체", "Success", "Error", "Running", "Wait"],

                datasets: [{
                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
                    data: [0, 0, 0, 0, 0]
                }, ]
            },

            options: {
                events: false,
                showTooltips: false,
                legend: {
                    display: false
                },
                scales: {
                    xAxes: [{
                        ticks: {
                            suggestedMin: 0,
                            suggestedMax : 100,
                            stepsize:10
                        },
                        gridLines: {
                            display: false // 수직 그리드 라인을 제거합니다 
                        },

                    }],
                    yAxes: [{

                        ticks: {
                            fontSize: 14

                        }
                    }]
                },
                animation: {
                    duration: 500,
                    easing: "easeOutQuart",
                    onComplete: function () {
                        var ctx = this.chart.ctx;
                        ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                            'normal', Chart.defaults.global.defaultFontFamily);
                        ctx.textAlign = 'center';
                        ctx.textBaseline = 'top';

                        this.data.datasets.forEach(function (dataset) {
                            for (var i = 0; i < dataset.data.length; i++) {
                                var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._model,
                                    scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._yScale.maxHeight;
                                ctx.font = "bold 16px Open Sans";
                                if(dataset.data[i] == '0'){
                               		ctx.fillStyle = '#666666';
                               	}else{
                               		ctx.fillStyle = '#fff';
                               	}
                                var y_pos = model.y - 5;
                                if ((scale_max - model.y) / scale_max >= 0.93) {
                                    y_pos = model.y + 20;
                                    ctx.fillStyle = '#fff';

                                }
                                
                                if(dataset.data[i] == '0'){
                               		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                               	}else{
                               		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                               	}
                            }
                        });
                    }
                }
            }
        });
	}
	function chartInit4(){
		ctx = document.getElementById("bar-chart-horizontal4");
		myChart4 = new Chart(ctx, {
            type: 'horizontalBar',
            data: {
                labels: ["전체", "Success", "Error", "Running", "Wait"],

                datasets: [{
                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
                    data: [0, 0, 0, 0, 0]
                }, ]
            },

            options: {
                events: false,
                showTooltips: false,
                legend: {
                    display: false
                },
                scales: {
                    xAxes: [{
                        ticks: {
                            suggestedMin: 0,
                            suggestedMax : 100,
                            stepsize:10
                        },
                        gridLines: {
                            display: false // 수직 그리드 라인을 제거합니다 
                        },

                    }],
                    yAxes: [{

                        ticks: {
                            fontSize: 14

                        }
                    }]
                },
                animation: {
                    duration: 500,
                    easing: "easeOutQuart",
                    onComplete: function () {
                        var ctx = this.chart.ctx;
                        ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                            'normal', Chart.defaults.global.defaultFontFamily);
                        ctx.textAlign = 'center';
                        ctx.textBaseline = 'top';

                        this.data.datasets.forEach(function (dataset) {
                            for (var i = 0; i < dataset.data.length; i++) {
                                var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._model,
                                    scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._yScale.maxHeight;
                                ctx.font = "bold 16px Open Sans";
                                if(dataset.data[i] == '0'){
                               		ctx.fillStyle = '#666666';
                               	}else{
                               		ctx.fillStyle = '#fff';
                               	}
                                var y_pos = model.y - 5;
                                if ((scale_max - model.y) / scale_max >= 0.93) {
                                    y_pos = model.y + 20;
                                    ctx.fillStyle = '#fff';

                                }
                                
                                if(dataset.data[i] == '0'){
                               		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                               	}else{
                               		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                               	}
                            }
                        });
                    }
                }
            }
        });
	}
	function chartInit5(){
		ctx = document.getElementById("bar-chart-horizontal5");
		myChart5 = new Chart(ctx, {
            type: 'horizontalBar',
            data: {
                labels: ["전체", "Success", "Error", "Running", "Wait"],

                datasets: [{
                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
                    data: [0, 0, 0, 0, 0]
                }, ]
            },

            options: {
                events: false,
                showTooltips: false,
                legend: {
                    display: false
                },
                scales: {
                    xAxes: [{
                        ticks: {
                            suggestedMin: 0,
                            suggestedMax : 100,
                            stepsize:10
                        },
                        gridLines: {
                            display: false // 수직 그리드 라인을 제거합니다 
                        },

                    }],
                    yAxes: [{

                        ticks: {
                            fontSize: 14

                        }
                    }]
                },
                animation: {
                    duration: 500,
                    easing: "easeOutQuart",
                    onComplete: function () {
                        var ctx = this.chart.ctx;
                        ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                            'normal', Chart.defaults.global.defaultFontFamily);
                        ctx.textAlign = 'center';
                        ctx.textBaseline = 'top';

                        this.data.datasets.forEach(function (dataset) {
                            for (var i = 0; i < dataset.data.length; i++) {
                                var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._model,
                                    scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._yScale.maxHeight;
                                ctx.font = "bold 16px Open Sans";
                                if(dataset.data[i] == '0'){
                               		ctx.fillStyle = '#666666';
                               	}else{
                               		ctx.fillStyle = '#fff';
                               	}
                                var y_pos = model.y - 5;
                                if ((scale_max - model.y) / scale_max >= 0.93) {
                                    y_pos = model.y + 20;
                                    ctx.fillStyle = '#fff';

                                }
                                
                                if(dataset.data[i] == '0'){
                               		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                               	}else{
                               		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                               	}
                            }
                        });
                    }
                }
            }
        });
	}
	function chartInit6(){
		ctx = document.getElementById("bar-chart-horizontal6");
		myChart6 = new Chart(ctx, {
            type: 'horizontalBar',
            data: {
                labels: ["전체", "Success", "Error", "Running", "Wait"],

                datasets: [{
                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
                    data: [0, 0, 0, 0, 0]
                }, ]
            },

            options: {
                events: false,
                showTooltips: false,
                legend: {
                    display: false
                },
                scales: {
                    xAxes: [{
                        ticks: {
                            suggestedMin: 0,
                            suggestedMax : 100,
                            stepsize:10
                        },
                        gridLines: {
                            display: false // 수직 그리드 라인을 제거합니다 
                        },

                    }],
                    yAxes: [{

                        ticks: {
                            fontSize: 14

                        }
                    }]
                },
                animation: {
                    duration: 500,
                    easing: "easeOutQuart",
                    onComplete: function () {
                        var ctx = this.chart.ctx;
                        ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                            'normal', Chart.defaults.global.defaultFontFamily);
                        ctx.textAlign = 'center';
                        ctx.textBaseline = 'top';

                        this.data.datasets.forEach(function (dataset) {
                            for (var i = 0; i < dataset.data.length; i++) {
                                var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._model,
                                    scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._yScale.maxHeight;
                                ctx.font = "bold 16px Open Sans";
                                if(dataset.data[i] == '0'){
                               		ctx.fillStyle = '#666666';
                               	}else{
                               		ctx.fillStyle = '#fff';
                               	}
                                var y_pos = model.y - 5;
                                if ((scale_max - model.y) / scale_max >= 0.93) {
                                    y_pos = model.y + 20;
                                    ctx.fillStyle = '#fff';

                                }
                                
                                if(dataset.data[i] == '0'){
                               		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                               	}else{
                               		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                               	}
                            }
                        });
                    }
                }
            }
        });
	}
	function chartInit7(){
		ctx = document.getElementById("bar-chart-horizontal7");
		myChart7 = new Chart(ctx, {
            type: 'horizontalBar',
            data: {
                labels: ["전체", "Success", "Error", "Running", "Wait"],

                datasets: [{
                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
                    data: [0, 0, 0, 0, 0]
                }, ]
            },

            options: {
                events: false,
                showTooltips: false,
                legend: {
                    display: false
                },
                scales: {
                    xAxes: [{
                        ticks: {
                            suggestedMin: 0,
                            suggestedMax : 100,
                            stepsize:10
                        },
                        gridLines: {
                            display: false // 수직 그리드 라인을 제거합니다 
                        },

                    }],
                    yAxes: [{

                        ticks: {
                            fontSize: 14

                        }
                    }]
                },
                animation: {
                    duration: 500,
                    easing: "easeOutQuart",
                    onComplete: function () {
                        var ctx = this.chart.ctx;
                        ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                            'normal', Chart.defaults.global.defaultFontFamily);
                        ctx.textAlign = 'center';
                        ctx.textBaseline = 'top';

                        this.data.datasets.forEach(function (dataset) {
                            for (var i = 0; i < dataset.data.length; i++) {
                                var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._model,
                                    scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._yScale.maxHeight;
                                ctx.font = "bold 16px Open Sans";
                                if(dataset.data[i] == '0'){
                               		ctx.fillStyle = '#666666';
                               	}else{
                               		ctx.fillStyle = '#fff';
                               	}
                                var y_pos = model.y - 5;
                                if ((scale_max - model.y) / scale_max >= 0.93) {
                                    y_pos = model.y + 20;
                                    ctx.fillStyle = '#fff';

                                }
                                
                                if(dataset.data[i] == '0'){
                               		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                               	}else{
                               		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                               	}
                            }
                        });
                    }
                }
            }
        });
	}
	function chartInit8(){
		ctx = document.getElementById("bar-chart-horizontal8");
		myChart8 = new Chart(ctx, {
            type: 'horizontalBar',
            data: {
                labels: ["전체", "Success", "Error", "Running", "Wait"],

                datasets: [{
                    backgroundColor: ["#0071c1", "#59c68a", "#ef1b4e", "#ffce25", "#b8b8b8"],
                    data: [0, 0, 0, 0, 0]
                }, ]
            },

            options: {
                events: false,
                showTooltips: false,
                legend: {
                    display: false
                },
                scales: {
                    xAxes: [{
                        ticks: {
                            suggestedMin: 0,
                            suggestedMax : 100,
                            stepsize:10
                        },
                        gridLines: {
                            display: false // 수직 그리드 라인을 제거합니다 
                        },

                    }],
                    yAxes: [{

                        ticks: {
                            fontSize: 14

                        }
                    }]
                },
                animation: {
                    duration: 500,
                    easing: "easeOutQuart",
                    onComplete: function () {
                        var ctx = this.chart.ctx;
                        ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
                            'normal', Chart.defaults.global.defaultFontFamily);
                        ctx.textAlign = 'center';
                        ctx.textBaseline = 'top';

                        this.data.datasets.forEach(function (dataset) {
                            for (var i = 0; i < dataset.data.length; i++) {
                                var model = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._model,
                                    scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
                                    .data[i]
                                    ._yScale.maxHeight;
                                ctx.font = "bold 16px Open Sans";
                                if(dataset.data[i] == '0'){
                               		ctx.fillStyle = '#666666';
                               	}else{
                               		ctx.fillStyle = '#fff';
                               	}
                                var y_pos = model.y - 5;
                                if ((scale_max - model.y) / scale_max >= 0.93) {
                                    y_pos = model.y + 20;
                                    ctx.fillStyle = '#fff';

                                }
                                
                                if(dataset.data[i] == '0'){
                               		ctx.fillText(dataset.data[i], model.x+10, y_pos);
                               	}else{
                               		ctx.fillText(dataset.data[i], model.x-15, y_pos);
                               	}
                            }
                        });
                    }
                }
            }
        });
	}
	function getFileTransCntList(){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=fileTransCntList&s_user_cd=<%=SS_USER_CD %>';
						
		var xhr = new XHRHandler( url, null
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
					$(xmlDoc).find('doc').each(function(i){
										
						var items = $(this).find('items');
										
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
						}
						var ps_success_cnt  = 0;
						var ps_fail_cnt     = 0;
						var ss_success_cnt  = 0;
						var ss_fail_cnt     = 0;
						var sp_success_cnt  = 0;
						var sp_fail_cnt     = 0;
						var trans_gb     = "";
						
						for(var i=0;i<rowsObj.length;i++){
							trans_gb = rowsObj[i].trans_gb;
							
							if(trans_gb == '00'){
								ps_success_cnt = rowsObj[i].ps_success_cnt;
								ps_fail_cnt    = rowsObj[i].ps_fail_cnt;
							}else if(trans_gb == '01'){
								ss_success_cnt = rowsObj[i].ss_success_cnt;
								ss_fail_cnt    = rowsObj[i].ss_fail_cnt;
							}else if(trans_gb == '03'){
								sp_success_cnt = rowsObj[i].sp_success_cnt;
								sp_fail_cnt    = rowsObj[i].sp_fail_cnt;
							}
							
						} 
						new Chart(document.getElementById("bar-chart"), {
		                    type: 'bar',
		                    data: {
		                        labels: ["PC → Server", "Server → Server", "Server → PC"],
		                        datasets: [{
		                            label: "success",
		                            backgroundColor: ["#59c68a", "#59c68a", "#59c68a"],
		                            data: [ps_success_cnt, ss_success_cnt, sp_success_cnt]
		                        }, {
		                            label: "error",
		                            backgroundColor: ["#ef1b4e", "#ef1b4e", "#ef1b4e"],
		                            data: [ps_fail_cnt, ss_fail_cnt, sp_fail_cnt]
		                        }]
		                    },
		                    options: {
		                        events: false,
		                        showTooltips: false,
		                        legend: {
		                            display: false
		                        },
		                        responsive: false,
		                        tooltips: {
		                            enabled: false
		                        },
		                        hover: {
		                            mode: null
		                        },
		                        scales: {
		                            xAxes: [{

		                                ticks: {
		                                    fontSize: 11

		                                }
		                            }],
		                            yAxes: [{
		                                gridLines: {
		                                    display: false // 수직 그리드 라인을 제거합니다 
		                                },
		                                ticks: {
		                                    suggestedMin: 0, // minimum will be 0, unless there is a lower value.
		                                    suggestedMax: 100,
		                                    stepSize: 20
		                                }
		                            }]
		                        },
		                        animation: {
		                            duration: 500,
		                            easing: "easeOutQuart",
		                            onComplete: function () {
		                                var ctx = this.chart.ctx;
		                                ctx.font = Chart.helpers.fontString(Chart.defaults.global.defaultFontFamily,
		                                    'normal', Chart.defaults.global.defaultFontFamily);
		                                ctx.textAlign = 'center';
		                                ctx.textBaseline = 'bottom';

		                                this.data.datasets.forEach(function (dataset) {
		                                    for (var i = 0; i < dataset.data.length; i++) {
		                                        var model = dataset._meta[Object.keys(dataset._meta)[0]]
		                                            .data[i]
		                                            ._model,
		                                            scale_max = dataset._meta[Object.keys(dataset._meta)[0]]
		                                            .data[i]
		                                            ._yScale.maxHeight;
		                                        ctx.font = "bold 16px Open Sans";
		                                        ctx.fillStyle = '#666666';
		                                        var y_pos = model.y - 5;
		                                        if ((scale_max - model.y) / scale_max >= 0.93) {
		                                            y_pos = model.y + 20;
		                                            ctx.fillStyle = '#fff';

		                                        }
		                                        ctx.fillText(dataset.data[i], model.x, y_pos);
		                                    }
		                                });
		                            }
		                        }
		                    }
		                });
					});
				}
		, null );
						
		xhr.sendRequest();
	}
	
	function goMydoc(state){
		
<%-- 		var url = '<%=sContextPath%>/works.do?pop_if=P21&c=c0202&s_doc_state='+state+'&s_user_cd=<%=SS_USER_CD%>'; --%> 
		var url = '<%=sContextPath%>/works.do?pop_if=P21&c=c0202&s_doc_state='+state+'&s_user_cd=<%=SS_USER_CD%>&s_ins_ymd_from=<%=CommonUtil.isNull(pre_order_ymd)%>&s_ins_ymd_to=<%=s_order_ymd%>';
		
		if(dlMap.containsKey('dl_p21')) dlClose('dl_p21');
		$('#if_p21').width(1600).height(800); 
		dlPopIframe01('dl_p21','내정보',$('#if_p21').width(),$('#if_p21').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p21');
			var f = document.f_tmp;
			
			f.target = "if_p21";
			f.action = url; 
			f.submit();
		}, 300);
	}
	
	function goApprovaldoc(state){
		
<%-- 		var url = '<%=sContextPath%>/works.do?pop_if=P21&c=c0203&s_approval_state='+state+'&s_user_cd=<%=SS_USER_CD%>'; --%>
		var url = '<%=sContextPath%>/works.do?pop_if=P21&c=c0203&s_approval_state='+state+'&s_user_cd=<%=SS_USER_CD%>&s_ins_ymd_from=<%=CommonUtil.isNull(pre_order_ymd)%>&s_ins_ymd_to=<%=s_order_ymd%>';
		
		if(dlMap.containsKey('dl_p21')) dlClose('dl_p21');
		$('#if_p21').width(1600).height(800); 
		dlPopIframe01('dl_p21','내정보',$('#if_p21').width(),$('#if_p21').height(),true,true,true);
		
		setTimeout(function(){
			dlFrontView('dl_p21');
			var f = document.f_tmp;
			
			f.target = "if_p21";
			f.action = url; 
			f.submit();
		}, 300);
	}
</script>

<div id="footer">
	
	<p class="copyright">
		CopyRight 2021 GhaYoun Information & Communication INC All Right Reserved.
	</p>

</div>