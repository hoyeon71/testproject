<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String auto_reload = CommonUtil.isNull(paramMap.get("auto_reload"));
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	
	String curOrderYmd = "";
	if("CTM".equals(s_job_kind)){
		s_data_center = CommonUtil.isNull(s_data_center,CommonUtil.getMessage("CTM.GB").split(",")[0]);
		curOrderYmd = CtmEmDb.getInstance().getCtmInfo(s_data_center).getCur_order_ymd();
	}else{
		curOrderYmd = CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H"));
	}
	
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"),curOrderYmd);
	
	List<CommonBean> wList = null;
	if("CTM".equals(s_job_kind)){
		wList = CommonUtil.getCustomCodeAndList("CTM_JOB_WORK"
						,new String[]{"s_use_yn","s_c_etc_5"}
						,new String[]{"Y",s_data_center}
		);
	}else{
		wList = CommonUtil.getCustomCodeAndList("JOB_WORK"
						,new String[]{"s_use_yn","s_c_etc_4"}
						,new String[]{"Y",s_job_kind}
		);
	}
	

	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	
%>
<style>
.c3-chart-arcs-title{
	font-size:26px;
	fill:#176785;
}
</style>
<form id="f_s" name="f_s" method="post" onsubmit="return false;" style='width:100%;height:100%;'>
	<input type='hidden' id='s_job_kind' name='s_job_kind' value='<%=s_job_kind %>' />
	
<table style='width:100%;height:100%;' >
	<tr>
		<td style='vertical-align:top;' >
			<table class='sub_table' style='width:100%;height:100%;border:none;'>
			<tr style='height:10px;' >
				<td style='vertical-align:top;height:0px;' >
					<h4 class="ui-widget-header ui-corner-all"  >
						<div id='t_svr' class='title_area' >
							<span>서버별 작업진행현황</span>
						</div>
					</h4>
				</td>
			</tr>
			<tr >
				<td class='ui-works-border' id='ly_act_svr' style='vertical-align:top;'>
					<div id='ly_svr' style='overflow-x:hidden;overflow-y:auto;position:fixed;'>
					</div>
				</td>
			</tr>
			</table>
		</td>
		<td style='vertical-align:top;width:400px;'>
			<table class='sub_table' style='width:100%;height:100%;border:none;'>
			<tr style='height:10px;' >
				<td style='vertical-align:top;height:0px;' >
					<h4 class="ui-widget-header ui-corner-all"  >
							
							<ul id='ly_searchMenu_r' style='position:absolute;z-index:2999;display:none;'>
								<li id='searchMenu_r' style='width:290px;text-align:center;' >
									<div style='padding-bottom:2px;'>Auto Reload (Sec,<span id='ly_reload_time'></span>)</div>
									<div class='cl_radio' >
										<input type='radio' name='auto_reload' id='auto_reload_a' value='' checked /><label for='auto_reload_a'>Stop</label>
										<%
											aGb = "5,10,20,30,60,90".split(","); 
											for(int i=0;i<aGb.length;i++){
												out.print("<input type='radio' name='auto_reload' id='auto_reload_"+i+"' value='"+aGb[i]+"' "+( (auto_reload.equals(aGb[i]))?" checked ":"" )+" /><label for='auto_reload_"+i+"'> "+aGb[i]+"</label>");
											}
										%>
									</div>
								</li>
							</ul>
							
							<div  id='t_title' class='title_area' >
								
							</div>
						
					</h4>
				</td>
			</tr>
			<tr >
				<td  class='ui-works-border' >
					<div id='ly_act_all' style='width:100%;height:100%;'></div>
				</td>	
			</tr>
			<tr style='height:10px;' >
				<td style='vertical-align:top;height:0px;' >
					<h4 class="ui-widget-header ui-corner-all"  >
						<div class='title_area' >
							<span>오류현황</span>
						</div>
					</h4>
				</td>
			</tr>
			<tr style='height:250px;'>
				<td id='ly_grid_err' >
					<div id="grid_err" class="ui-widget-header ui-corner-all" ></div>
				</td>	
			</tr>
			</table>
		</td>
	</tr>
	<tr style='height:200px;'>
		<td style='vertical-align:top;height:200px;'>
			<table class='sub_table' style='width:100%;height:100%;border:none;'>
			<tr style='height:10px;' >
				<td style='vertical-align:top;height:0px;' >
					<h4 class="ui-widget-header ui-corner-all"  >
						<div class='title_area' >
							<span>작업등록현황</span>
						</div>
					</h4>
				</td>
			</tr>
			<tr >
				<td  class='ui-works-border' >
					<div id='ly_def_job' style='width:100%;height:180px;'></div>
				</td>	
			</tr>
			</table>
		</td>
		<td style='vertical-align:top;width:400px;height:200px;'>
			<table class='sub_table' style='width:100%;height:100%;border:none;'>
			<tr style='height:10px;' >
				<td style='vertical-align:top;height:0px;' colspan=2 >
					<h4 class="ui-widget-header ui-corner-all"  >
						<div class='title_area' >
							<span>결재현황</span>
						</div>
					</h4>
				</td>
			</tr>
			<tr >
				<td class='ui-works-border' style='width:50%;text-align:center;' >
					<div id='ly_doc_02'></div>
				</td>
				<td class='ui-works-border' style='width:50%;text-align:center;' >
					<div id='ly_doc_01'></div>
				</td>
			</tr>
			</table>
		</td>
	</tr>
</table>
</form>	

<script>
	var gridObj_err = {
		id : "grid_err"
		,colModel:[
			
	   		{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'run_cnt',id:'run_cnt',name:'RunCnt',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'log_gb_nm',id:'log_gb_nm',name:'오류구분',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'err_act',id:'err_act',name:'오류조치',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'담당자',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};

	var v_auto_reload = null;
	function autoReload(){
		if(v_auto_reload!=null){
			clearTimeout(v_auto_reload);
			v_auto_reload = null;
		}
		var sec = $("[name='auto_reload']:checked").val();
		if(sec!=null && sec!=''){
			v_auto_reload = setTimeout(function(){
				$('#ly_reload_time').html((new Date()).format('yyyy/MM/dd HH:mm:ss'));
				getDashBoard();
			},parseInt(sec,10)*1000);
			
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-pause'} ).button('refresh');
		}else{
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-play'} ).button('refresh');
			
		}
	}
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		
		var resizeBody = function(){
			$('#ly_svr').width(0);
			$('#ly_svr').height(0);
			setTimeout(function(){
				$('#ly_svr').width($('#ly_act_svr').width());
				$('#ly_svr').height($('#ly_act_svr').height());
			}, 350);
		};
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();
		
		viewGrid_1(gridObj_err,'ly_'+gridObj_err.id);
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_r' title='Auto Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_title').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_title').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_work' name='s_job_work' style='width:160px;'><option value=''  >:: 업무그룹 ::</option>";
<%
		for(int i=0;i<wList.size();i++){
%>
		icons += "<option value='<%=CommonUtil.isNull(wList.get(i).getC_cd()) %>' ><%=CommonUtil.isNull(wList.get(i).getC_nm()) %></option>";	
<%
		}	
%>
		icons += "</select>";
		icons += "</div>";
		$('#t_title').append(icons);
		setSelectedValue(document.getElementById('s_job_work'),'<%=s_job_work %>');
		
		/*
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_svr_grp' name='s_svr_grp' >";
		<%
		String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
		for(int i=0;i<aGrp.length;i++){
		%>
		icons += "<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("SVR.SYS.GB."+aGrp[i]+"") %></option>";	
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#t_title').append(icons);
		<%if("DR".equals(s_job_kind)){%>
		$('#s_svr_grp option').prop('disabled',true);
		$('#s_svr_grp option[value=""]').prop('disabled',false);
		$('#s_svr_grp option[value*=DR]').prop('disabled',false);
		$('#s_svr_grp option:enabled:first').prop('selected',true);
		<%}%>
		setSelectedValue(document.getElementById('s_svr_grp'),'<%=s_svr_grp %>');
		*/
		
		<%if("CTM".equals(s_job_kind)){%>
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_data_center' name='s_data_center' >";
		<%
		aGrp = CommonUtil.getMessage("CTM.GB").split(",");
		for(int i=0;i<aGrp.length;i++){
		%>
		icons += "<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("CTM."+aGrp[i]+".NM") %></option>";	
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#t_svr').append(icons);
		setSelectedValue(document.getElementById('s_data_center'),'<%=s_data_center %>');
		
		$("#s_data_center").unbind('change').change(function() {
			goSearch();
		});
		<%}%>
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "기준일 : <input type='text' id='s_order_ymd' name='s_order_ymd' style='width:70px;' value='<%=s_order_ymd %>'  />"
		icons += "</div>";
		$('#t_title').append(icons);
		
		$("#s_order_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','<%=curOrderYmd %>');
		});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getDashBoard();
		});
		
		$("[name='auto_reload']").on('change', function(){
			autoReload();
		});
		$('#icon_searchMenu_r').button({icons:{primary:'ui-icon-play'},text:false}).click(function(e){
			$( "#ly_searchMenu_r" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		getDashBoard();
	});
	
	function getDashBoard(){
		getDefJobNodeCntList();
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	var c3_def = null;
	function getDefJobNodeCntList(){
		try{viewProgBar(true);}catch(e){}
		//$('#ly_svr').empty();
		
		<%if("CTM".equals(s_job_kind)){%>
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=defJobNodeCntList';
		<%}else{%>
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobNodeCntList';
		<%}%>
		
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
						
						var cmd_nodes = [];
						
						var aCnt_total = [];aCnt_total.push('작업수');
						var aCnt_approval_y = [];aCnt_approval_y.push('승인 작업수');
						var aCnt_approval_n = [];aCnt_approval_n.push('미승인 작업수');
						
						var aHtml = [];
						$.each(rowsObj,function(idx,data){
							var cmd_node = rowsObj[idx].cmd_node;
							
							var cnt_total = parseInt(rowsObj[idx].cnt_total.replace(/,/g,''),10);
							var cnt_approval_y = parseInt(rowsObj[idx].cnt_approval_y.replace(/,/g,''),10);
							var cnt_approval_n = parseInt(rowsObj[idx].cnt_approval_n.replace(/,/g,''),10);
							
							aCnt_total.push(cnt_total);
							aCnt_approval_y.push(cnt_approval_y);
							aCnt_approval_n.push(cnt_approval_n);
							
							cmd_nodes.push(cmd_node);
							
							aHtml.push("<div id='svr_"+cmd_node+"' class='article' style='float:left;width:140px;height:55px;margin:20px 0px 0px 10px;'>");
							aHtml.push("<div style='text-align:center;'>");
							aHtml.push("<h4 class='article_title' >"+cmd_node+"</h4>");
							aHtml.push("<div id='bar_"+cmd_node+"' style='margin:15px;width:110px;height:8px;position:relative;'></div>");
							aHtml.push("<h4 class='article_bottom_l' >0 / 0 <span style='color:red;'>( 0 )</span></h4>");
							aHtml.push("</div>");
							aHtml.push("</div>");
						});
						//if(cmd_nodes.length>0) $('#ly_svr').html(aHtml.join(''));
						$('#ly_svr').html(aHtml.join(''));
						for(var i=0;i<cmd_nodes.length;i++){
							initSvrChart(cmd_nodes[i]);
						}
						
						var cols = [];
						cols.push(aCnt_total);
						cols.push(aCnt_approval_y);
						cols.push(aCnt_approval_n);
						if(c3_def==null){
							c3_def = c3.generate({
								bindto: '#ly_def_job'
								,size: {
									  //height: 160
								}
								,bar: {
									width:5
								}
								,data: {
									type: 'bar'
									,colors: {
										'작업수': '#737373'
										,'승인 작업수': '#368AFF'
										,'미승인 작업수': '#DE4F4F'
									}
									,columns: []
							    }
								,axis: {
							        x: {
							            type: 'category'
							        },
									y: {
										min: 0,
							            tick: {
							                format: d3.format('d')
							            },
							            padding: {top: 0, bottom: 0}
							        }
							    }
								,legend:{
									position:'right'
								}
								,zoom:{
									enabled:true
								}
							});
						}
						c3_def.load({ columns:cols, categories:cmd_nodes });
					});
					
					actJobNodeCntList();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	var c3_act = null;
	function actJobNodeCntList(){
		
		<%if("CTM".equals(s_job_kind)){%>
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=actJobNodeCntList';
		<%}else{%>
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobNodeCntList';
		<%}%>
		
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
						
						var aCnt_wait = [];aCnt_wait.push('Wait');
						var aCnt_running = [];aCnt_running.push('Running');
						var aCnt_error = [];aCnt_error.push('Error');
						var aCnt_success = [];aCnt_success.push('Success')
						
						var tot_end = 0;
						var tot_cnt = 0;
						$.each(rowsObj,function(idx,data){
							var cmd_node = rowsObj[idx].cmd_node;
							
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
							
							$('#svr_'+cmd_node+' .article_bottom_l').html(cnt_end+" / "+cnt_total+" <span style='color:red'>( "+cnt_error+" )</span>");
							if(cnt_end>0 && cnt_total>0){
								var bar = $('#svr_'+cmd_node).data('bar');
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
						
						var cols = [];
						cols.push(aCnt_wait);
						cols.push(aCnt_running);
						cols.push(aCnt_error);
						cols.push(aCnt_success);
						if(c3_act==null){
							c3_act = c3.generate({
								bindto: '#ly_act_all'
								,donut: {
									title:tot_end+' / '+tot_cnt
								}
								,data: {
									type: 'donut'
									,colors: {
										'Wait': '#737373'
										,'Running': '#FFD900'
										,'Error': '#DE4F4F'
										,'Success': '#469840'
									}
									,columns: []
							   }
							});
						}
						d3.select('#ly_act_all .c3-chart-arcs-title').node().innerHTML = tot_end+' / '+tot_cnt;
						c3_act.load({ columns:cols });
						
					});
					
					getActJobAlarmList();
					
				}
		, null );
		
		xhr.sendRequest();
	}

	function getActJobAlarmList(){
		
		<%if("CTM".equals(s_job_kind)){%>
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=actJobAlarmList';
		<%}else{%>
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobAlarmList&s_cyclic_status_yn=Y';
		<%}%>
		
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
						
						gridObj_err.rows = rowsObj;
						setGridRows(gridObj_err);
					});
					
					getDefJobDocCntList();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDefJobDocCntList(){
		
		<%if("CTM".equals(s_job_kind)){%>
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=defJobDocCntList';
		<%}else{%>
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobDocCntList';
		<%}%>
		
		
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
						
						$('#ly_doc_01').empty();
						var cc_chart_01 = Circles.create({
							id:                  'ly_doc_01'
							,radius:              65
							,value:               -1
							,maxValue:            100
							,width:               3
							,text:                function(value){return "<div style='line-height:normal;margin-top:35px;'><div style='font-size:30px;'>"+rowsObj[0].doc_cnt_01+"</div><div style='font-size:12px;'>미승인 작업수</div></div>";}
							,colors:              ['#EAEAEA', '#DE4F4F']
							,duration:            500
							,wrpClass:            'circles-wrp'
							,textClass:           'circles-text'
							,valueStrokeClass:    'circles-valueStroke'
							,maxValueStrokeClass: 'circles-maxValueStroke'
							,styleWrapper:        true
							,styleText:           true
						});
						cc_chart_01.update(100);
							
						$('#ly_doc_02').empty();
						var cc_chart_02 = Circles.create({
							id:                  'ly_doc_02'
							,radius:              65
							,value:               -1
							,maxValue:            100
							,width:               3
							,text:                function(value){return "<div style='line-height:normal;margin-top:35px;'><div style='font-size:30px;'>"+rowsObj[0].doc_cnt_02+"</div><div style='font-size:12px;'>승인 작업수</div></div>";}
							,colors:              ['#EAEAEA', '#368AFF']
							,duration:            500
							,wrpClass:            'circles-wrp'
							,textClass:           'circles-text'
							,valueStrokeClass:    'circles-valueStroke'
							,maxValueStrokeClass: 'circles-maxValueStroke'
							,styleWrapper:        true
							,styleText:           true
						});
						cc_chart_02.update(100);
						
					});
					
					try{viewProgBar(false);}catch(e){}
					autoReload();
				}
		, null );
		
		xhr.sendRequest();
	}
		
	
	function initSvrChart(cmd_node){
		if($('#svr_'+cmd_node).data('bar')==null){
			$('#svr_'+cmd_node).data('bar',
				new ProgressBar.Line('#bar_'+cmd_node, {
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
		//$('#svr_'+cmd_node+' .article_bottom_l').html(5+" / "+10+" <span style='color:red'>( "+0+" )</span>");
		//if(5>0 && 10>0) $('#svr_'+cmd_node).data('bar').animate(5/10);
	}
</script>

