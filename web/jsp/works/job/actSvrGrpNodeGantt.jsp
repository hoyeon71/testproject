<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	
	String aGb[] = null;
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_svr_cg = CommonUtil.isNull(paramMap.get("s_svr_cg"));
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	
	String auto_reload = CommonUtil.isNull(paramMap.get("auto_reload"));
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"),curOrderYmd);
	
	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	
	List<CommonBean> svrGrpList = CommonUtil.getSvrGrpCntList("","",s_svr_cg,s_svr_grp,"");
	
	// 그래프 조회 시 필요. (s_graph_group 이 Y 이면 업무별(서버별) 그래프로 이동)
	String s_graph_group = CommonUtil.isNull(paramMap.get("s_graph_group"));
	
	List<String> noSqlChkGrpList = new ArrayList<String>();
	Object oNoSqlChkGrp = paramMap.get("noSqlChkGrp");
	if( oNoSqlChkGrp != null ){
		if(oNoSqlChkGrp.getClass().equals(String.class)){
			noSqlChkGrpList.add(CommonUtil.isNull(oNoSqlChkGrp));
		}else{
			noSqlChkGrpList = CommonUtil.toArrayList((String[])oNoSqlChkGrp);
		}
	}else{
		for(int i=0;i<svrGrpList.size();i++){
			CommonBean bean = svrGrpList.get(i);
			noSqlChkGrpList.add(bean.getSvr_grp_s());
		}
	}
	
	List<CommonBean> wList = CommonUtil.getCustomCodeAndList("JOB_WORK"
																	,new String[]{"s_use_yn","s_c_etc_4","s_c_etc_5","group_cd","dept_cd","ss_user_gb"}
																	,new String[]{"Y",s_job_kind,s_svr_grp,SS_GROUP_CD,SS_DEPT_CD,SS_USER_GB}
																);
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_job_kind' name='s_job_kind' value='<%=s_job_kind %>' />
					<input type='hidden' id='s_svr_cg' name='s_svr_cg' value='<%=s_svr_cg %>' />
					<input type='hidden' id='s_svr_grp' name='s_svr_grp' value='<%=s_svr_grp %>' />
				
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:170px;'>
							<div style='height:150px;overflow-y:scroll;padding:10px 10px 10px 10px '>
								<div class='cl_check'>
								
								<%
									for(int i=0;i<svrGrpList.size();i++){
										CommonBean bean = svrGrpList.get(i);
										if(i>0)out.print("<br/>");
										out.print("<input type='checkbox' name='noSqlChkGrp' id='noSqlChkGrp"+bean.getSvr_grp_s()+"' value='"+bean.getSvr_grp_s()+"' "+( (noSqlChkGrpList.contains(bean.getSvr_grp_s()))?" checked ":"" )+" /><label for='noSqlChkGrp"+bean.getSvr_grp_s()+"' style='width:130px;text-align:left;'> "+bean.getSvr_grp_s()+"</label>");
									}
								%>
								</div>
							</div>
							
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
						</li>
					</ul>
					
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
					
					<div  id='ly_title' class='title_area' >
						<%=CommonUtil.getMessage("CATEGORY.GB.19.GB.1902") %> - <%=CommonUtil.getMessage("SVR.SYS.GB."+s_svr_grp+"") %>
					</div>
				</form>	
				
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_gantt_wrap' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<div id='hid_inputs' style='display:none;'></div>
				
				<div id="ly_gantt" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div style='padding-top:5px;float:left;'>
						Status <span style='color:red;'>[ ]</span> : 에러
					</div>
				</div>
			</h4>
		</td>
	</tr>
</table>

<script>
	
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
				getActJobList();
			},parseInt(sec,10)*1000);
			
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-pause'} ).button('refresh');
		}else{
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-play'} ).button('refresh');
			
		}
	}
	$(document).ready(function(){
		$("#f_s .cl_check").buttonset();
		$("#f_s .cl_radio").buttonset();
		
		var icons = null;
		
		/* 표 전환버튼 */
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_list' title='List' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		/* 표 전환버튼 */
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_r' title='Auto Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_work' name='s_job_work' style='width:200px;'><option value=''  >:: 업무그룹 ::</option>";
<%
		for(int i=0;i<wList.size();i++){
%>
		icons += "<option value='<%=CommonUtil.isNull(wList.get(i).getC_cd()) %>' >[<%=CommonUtil.isNull(wList.get(i).getC_cd()) %>] <%=CommonUtil.isNull(wList.get(i).getC_nm()) %></option>";	
<%
		}	
%>
		icons += "</select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		setSelectedValue(document.getElementById('s_job_work'),'<%=s_job_work %>');
		
		$('#s_job_work').change(function(){
			setDpCalOrderYmds('<%=sContextPath %>','s_order_ymd','<%=s_job_kind %>','<%=s_svr_grp %>',$(this).val(),'N');
		});
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "기준일 : <input type='text' id='s_order_ymd' name='s_order_ymd' style='width:70px;' value='<%=s_order_ymd %>'  />"
		icons += "</div>";
		$('#ly_title').append(icons);
		
		setDpCalOrderYmds('<%=sContextPath %>','s_order_ymd','<%=s_job_kind %>','<%=s_svr_grp %>','<%=s_job_work %>','N');
		
		$("#s_order_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','<%=curOrderYmd %>');
		});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getActJobList();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getActJobList();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$("[name='auto_reload']").on('change', function(){
			autoReload();
		});
		$('#icon_searchMenu_r').button({icons:{primary:'ui-icon-play'},text:false}).click(function(e){
			$( "#ly_searchMenu_r" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		/* 표 전환버튼 */
		$('#icon_list').button({icons:{primary:'ui-icon-list'},text:false}).click(function(e){
			goList();
		});
		/* 표 전환버튼 */
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		initGantt();
		getActJobList();
		
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	/* 표 전환 작업 */
	function goList(){
		var f_s = document.f_s;
		f_s.target = "_self";
		
		f_s.action = "<%=sContextPath %>/works.do?c=c1402&s_graph_group=Y"; /*&s_user_cd=00 */
		f_s.submit();
	}
	/* 표 전환 작업 */
	
	function initGantt(){
		gantt.config.readonly = true;
		gantt.config.grid_width = 400;
		gantt.config.columns=[
			{name:"desc",       label:"Group / Server",  tree:true, width:"*" }
			,{name:"time_time",       label:"Elapsed",  width:"120", align:'center' }
			,{name:"job_status_nm_c",       label:"Status",  width:"100", align:'center' }
		];
		gantt.config.scale_unit = "day";
		gantt.config.date_scale = "%Y/%m/%d";
		gantt.config.subscales = [
			{unit:"hour", step:1, date:"%H:%i"}
		];
		gantt.config.duration_unit = "minute";
		gantt.config.scale_height = 50;
		
		gantt.init("ly_gantt");
		$(window).unbind('resizestop',resizeGantt).bind('resizestop',resizeGantt);
		resizeGantt.call();
	}
	var resizeGantt = function(){
		$('#ly_gantt').width(0).height(0).hide();
		setTimeout(function(){
			try{
				$('#ly_gantt').width($('#ly_gantt_wrap').width()).height($('#ly_gantt_wrap').height()).show();
				gantt.render();
			}catch(e){}
		}, 450);
	};
	
	
	var ganttStartDate = null;
	var ganttEndDate = null;
	
	var mGrp = new Map();
	var mNode = new Map();
	function getActJobList(){
		if($("[name='noSqlChkGrp']:checked").length<1){
			$("[name='noSqlChkGrp']:eq(0)").prop("checked",true);
		}
		
		mGrp.clear();
		mNode.clear();
		
		ganttStartDate = toDateObj($('#s_order_ymd').val());
		ganttEndDate = toDateObj($('#s_order_ymd').val());
		var newDay_h = parseInt('<%=new_day_h %>',10);
		
		var hour_s = newDay_h;
		var hour_e = newDay_h;
		
		ganttStartDate.setHours(hour_s);ganttStartDate.setMinutes(0);
		ganttEndDate.setHours(hour_e);ganttEndDate.setMinutes(59);
		
		if(hour_s>=hour_e) ganttEndDate.setDate(ganttEndDate.getDate()+1);
		
		gantt.config.start_date = ganttStartDate;
		gantt.config.end_date = ganttEndDate;
		
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobList&s_del_yn=N';
		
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
						
						var ganttObjs = [];
						$.each(rowsObj,function(idx,data){
							
							var svr_grp_s = rowsObj[idx].svr_grp_s;
							
							if(!$('#noSqlChkGrp'+svr_grp_s).is(':checked')) return true;
								
							var cmd_node = rowsObj[idx].cmd_node;
							
							var job_status = rowsObj[idx].job_status;
							
							var start_date = getOnlyNum(rowsObj[idx].start_date);
							var expect_date = getOnlyNum(rowsObj[idx].expect_date);
							var end_date = getOnlyNum(rowsObj[idx].end_date);
							
							var avg_sec = rowsObj[idx].avg_sec;
							
							var oDateStart = null;
							var oDateEnd = null;
							var oDateCurEnd = null;
							if(start_date != '' ) oDateStart = toDateObj(start_date);
							else if(expect_date != '' ) oDateStart = toDateObj(expect_date);
							else{
								oDateStart = new Date(ganttEndDate.getTime());
								oDateStart.setHours(oDateStart.getHours());
							}
							
							oDateEnd = new Date(oDateStart.getTime());
							if(avg_sec != '' ) oDateEnd.setSeconds(oDateEnd.getSeconds()+parseInt(avg_sec,10));
							
							if(end_date != '' ){
								oDateCurEnd = toDateObj(end_date);
							}else if(start_date != '' ) oDateCurEnd = new Date();
							if(oDateCurEnd!=null && oDateCurEnd>oDateEnd) oDateEnd = new Date(oDateCurEnd.getTime());
							
							//node
							var jObj = null;
							var gId = svr_grp_s+cmd_node;
							if(!mNode.containsKey(gId)) mNode.put(gId,{
								"id":gId
								,"text":''
								,"start_date":null
								,"end_date":null
								,"progress":0.0
								,"parent":'p'+svr_grp_s
								
								,"desc":cmd_node
								,"time_time":''
								,"cur_end_date":null
								,"job_status_nm_c":""
								,"job_tot":0
								,"job_err":0
								,"job_end":0
							});
							jObj = mNode.get(gId);
							if(jObj.start_date==null){
								jObj.start_date = new Date(oDateStart.getTime());
							}else{
								if(jObj.start_date>oDateStart) jObj.start_date = new Date(oDateStart.getTime());
							}
							if(jObj.end_date==null){
								jObj.end_date = new Date(oDateEnd.getTime());
							}else{
								if(jObj.end_date<oDateEnd) jObj.end_date = new Date(oDateEnd.getTime());
							}
							if(jObj.cur_end_date==null){
								if(oDateCurEnd!=null) jObj.cur_end_date = new Date(oDateCurEnd.getTime());
							}else if(oDateCurEnd!=null){
								if(jObj.cur_end_date<oDateCurEnd) jObj.cur_end_date = new Date(oDateCurEnd.getTime());
							}
							
							jObj.job_tot++;
							if(job_status=='03' || job_status=='04') jObj.job_end++;
							if(job_status=='03') jObj.job_err++;
							
							//grp
							if(!mGrp.containsKey(svr_grp_s)) mGrp.put(svr_grp_s,{
								"open":true
								,"id":'p'+svr_grp_s
								,"text":''
								,"start_date":null
								,"end_date":null
								,"progress":0.0
								
								,"desc":svr_grp_s
								,"time_time":''
								,"cur_end_date":null
								,"job_status_nm_c":""
								,"job_tot":0
								,"job_err":0
								,"job_end":0
							});
							jObj = mGrp.get(svr_grp_s);
							if(jObj.start_date==null){
								jObj.start_date = new Date(oDateStart.getTime());
							}else{
								if(jObj.start_date>oDateStart) jObj.start_date = new Date(oDateStart.getTime());
							}
							if(jObj.end_date==null){
								jObj.end_date = new Date(oDateEnd.getTime());
							}else{
								if(jObj.end_date<oDateEnd) jObj.end_date = new Date(oDateEnd.getTime());
							}
							if(jObj.cur_end_date==null){
								if(oDateCurEnd!=null) jObj.cur_end_date = new Date(oDateCurEnd.getTime());
							}else if(oDateCurEnd!=null){
								if(jObj.cur_end_date<oDateCurEnd) jObj.cur_end_date = new Date(oDateCurEnd.getTime());
							}
							
							jObj.job_tot++;
							if(job_status=='03' || job_status=='04') jObj.job_end++;
							if(job_status=='03') jObj.job_err++;
						});
						
						var keys = mGrp.keys();
						for(var i=0;i<keys.length;i++){
							var jObj = mGrp.get(keys[i]);
							
							jObj.job_status_nm_c = jObj.job_end+" / "+jObj.job_tot+" <span style='color:red;'>[ "+jObj.job_err+" ]</span>";
							
							if(jObj.cur_end_date!=null){
								jObj.progress = (jObj.cur_end_date.getTime()-jObj.start_date.getTime())/(jObj.end_date.getTime()-jObj.start_date.getTime());
								
								jObj.time_time = getTimeFormat( Math.floor((jObj.cur_end_date.getTime()-jObj.start_date.getTime())/1000) );
								
								if(jObj.job_end==jObj.job_tot){
									jObj.time_time = "<span title='"+jObj.start_date.format('yyyy/MM/dd HH:mm:ss')+" ~ "+jObj.end_date.format('yyyy/MM/dd HH:mm:ss')+"'>"+jObj.time_time+"</span>";
								}else{
									jObj.time_time = "<span title='"+jObj.start_date.format('yyyy/MM/dd HH:mm:ss')+" ~ '>"+jObj.time_time+"</span>";
								}
							}
							
							ganttObjs.push(jObj);
						}
						keys = mNode.keys();
						for(var i=0;i<keys.length;i++){
							var jObj = mNode.get(keys[i]);
							
							jObj.job_status_nm_c = jObj.job_end+" / "+jObj.job_tot+" <span style='color:red;'>[ "+jObj.job_err+" ]</span>";
							
							if(jObj.cur_end_date!=null){
								jObj.progress = (jObj.cur_end_date.getTime()-jObj.start_date.getTime())/(jObj.end_date.getTime()-jObj.start_date.getTime());
								
								jObj.time_time = getTimeFormat( Math.floor((jObj.cur_end_date.getTime()-jObj.start_date.getTime())/1000) );
								
								if(jObj.job_end==jObj.job_tot){
									jObj.time_time = "<span title='"+jObj.start_date.format('yyyy/MM/dd HH:mm:ss')+" ~ "+jObj.end_date.format('yyyy/MM/dd HH:mm:ss')+"'>"+jObj.time_time+"</span>";
								}else{
									jObj.time_time = "<span title='"+jObj.start_date.format('yyyy/MM/dd HH:mm:ss')+" ~ '>"+jObj.time_time+"</span>";
								}
							}
							
							ganttObjs.push(jObj);
						}
						
						var tasks = {
								'data':ganttObjs
						};
						gantt.clearAll();
						gantt.parse(tasks);
					});
					
					try{viewProgBar(false);}catch(e){}
					autoReload();
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>

