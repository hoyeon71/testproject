<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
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
	
	//시스템구분 목록
	List<CommonBean> systemMenuList = (List)request.getAttribute("systemMenuList");
	String system_gb_nm_array = "";
	String system_gb_id_array = "";
	String s_svr_grp_nm = "" ;
	
	for(int i = 0; systemMenuList != null & i < systemMenuList.size(); i++) {
		CommonBean systemMenuBean = systemMenuList.get(i);
		
		String system_gb_nm 	= CommonUtil.isNull(systemMenuBean.getSystem_gb_nm());
		String system_gb_id		= CommonUtil.isNull(systemMenuBean.getSystem_gb_id());
		String use_yn			= CommonUtil.isNull(systemMenuBean.getUse_yn());
		
		if( "Y".equals(use_yn)){
			if(!system_gb_nm_array.equals("")) system_gb_nm_array += ","; 
			system_gb_nm_array += system_gb_nm;
			if(!system_gb_id_array.equals("")) system_gb_id_array += ","; 
			system_gb_id_array += system_gb_id;
		}
		
		if(s_svr_grp.equals(system_gb_id)) s_svr_grp_nm = system_gb_nm;
	}
	
	String[] sGN = system_gb_nm_array.split(",");
	String[] aGrp = system_gb_id_array.split(",");  // (servlet.xml → DB)
	
	/*서브 타이틀 변수 */
	String menuBNm = CommonUtil.isNull(paramMap.get("menuBNm"));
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
					
					<div  id='t_<%=gridId %>' class='title_area' >
<%-- 						<%=CommonUtil.getMessage("CATEGORY.GB.14.GB.1402") %> - <%=s_svr_grp_nm %> --%>
						<%=menuBNm %> - <%=s_svr_grp_nm %>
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
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div style='padding-top:5px;float:left;'>
						<span style='color:red;'>[ ]</span> : 에러, [S] : 시작시간, [E] : 종료시간, [L] : 경과시간
					</div>
				</div>
			</h4>
		</td>
	</tr>
</table>

<script>
	var gridObj = null;
	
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
				getActSvrGrpNodeCntList();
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
		
		/* 그래프전환버튼 */
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_gantt' title='Gantt' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		/* 그래프전환버튼 */
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_r' title='Auto Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_work' name='s_job_work' style='width:200px;'><option value=''  >:: 업무그룹 ::</option>";
<%
		for(int i=0;i<wList.size();i++){
			String group_cd 		= CommonUtil.isNull(wList.get(i).getGroup_cd(), "-1");
			String group_dept_cd 	= CommonUtil.isNull(wList.get(i).getGroup_dept_cd(), "-1");
			
			String gcd_chk = "";
			if( !"99".equals(SS_USER_GB) && !"98".equals(SS_USER_GB) ) {
				if(group_cd.equals(SS_GROUP_CD)) {
					gcd_chk = "Y";
				}
				if(group_dept_cd.equals(SS_DEPT_CD)) {
					gcd_chk = "N";
				}
			} else {
				gcd_chk = "Y";
			}
			
			if(gcd_chk.equals("")) {
				continue;
			}
			
			out.println(""
			+ "icons += \"<option value='" + CommonUtil.isNull(wList.get(i).getC_cd()) + "' gcd='" + gcd_chk + "' >["
			+ CommonUtil.isNull(wList.get(i).getC_cd()) + "] " + CommonUtil.isNull(wList.get(i).getC_nm()) + "</option>\""
			+	"");
		}	
%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_job_work'),'<%=s_job_work %>');
		
		$('#s_job_work').change(function(){
			<%-- setDpCalOrderYmds('<%=sContextPath %>','s_order_ymd','<%=s_job_kind %>','<%=s_svr_grp %>',$(this).val(),'N'); --%>
			<%if(!("99".equals(SS_USER_GB))){%>
				setDpCalOrderYmds2('<%=sContextPath %>','s_order_ymd','<%=s_job_kind %>','<%=s_svr_grp %>',$(this).val(),'','<%=SS_GROUP_CD%>','<%=SS_DEPT_CD%>' );
			<%}else{%>
				setDpCalOrderYmds('<%=sContextPath %>','s_order_ymd','<%=s_job_kind %>','<%=s_svr_grp %>',$(this).val());
			<%}%>
		});
		
		//기준일
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "기준일 : <input type='text' id='s_order_ymd' name='s_order_ymd' style='width:70px;' value='<%=s_order_ymd %>'  />"
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		<%-- setDpCalOrderYmds('<%=sContextPath %>','s_order_ymd','<%=s_job_kind %>','<%=s_svr_grp %>','<%=s_job_work %>','N'); --%>
		<%if(!("99".equals(SS_USER_GB))){%>
			setDpCalOrderYmds2('<%=sContextPath %>','s_order_ymd','<%=s_job_kind %>','<%=s_svr_grp %>',$(this).val(),'','<%=SS_GROUP_CD%>','<%=SS_DEPT_CD%>' );
		<%}else{%>
			setDpCalOrderYmds('<%=sContextPath %>','s_order_ymd','<%=s_job_kind %>','<%=s_svr_grp %>',$(this).val());
		<%}%>
		
		$("#s_order_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','<%=curOrderYmd %>');
		});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getActSvrGrpNodeCntList();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getActSvrGrpNodeCntList();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$("[name='auto_reload']").on('change', function(){
			autoReload();
		});
		$('#icon_searchMenu_r').button({icons:{primary:'ui-icon-play'},text:false}).click(function(e){
			$( "#ly_searchMenu_r" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		/* 그래프 전환 버튼 */
		$('#icon_gantt').button({icons:{primary:'ui-icon-gantt'},text:false}).click(function(e){
			goGraph();
		});
		/* 그래프 전환 버튼 */
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		getActSvrGrpNodeCntList();
		
	});
	
	/* 그래프 전환 작업 */
	function goGraph(){
		var f_s = document.f_s;
		f_s.target = "_self";
		
		<%if("Y".equals(s_graph_group)){%>
			f_s.action = "<%=sContextPath %>/works.do?c=c1902&layout_gb=C19";
			f_s.submit();
		<%}else{%>
			f_s.action = "<%=sContextPath %>/works.do?c=c1901&layout_gb=C19";
			f_s.submit();
		<%}%>
	}
	/* 그래프 전환 작업 */
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	var mGrpNode = new Map();
	var mGrpCnt = new Map();
	
	function initGrid(){
		destroyGrid(gridObj);
		
		var headerObj = new Array();
		var colModel = new Array();
		<%
		for(int i=0;i<svrGrpList.size();i++){
			CommonBean bean = svrGrpList.get(i);
			out.println("if($('#noSqlChkGrp"+bean.getSvr_grp_s()+"').is(':checked')) headerObj.push({name:\"<div style='text-align:center;height:150px;padding-top:5px;background:#fff'><div id='ly_chart"+bean.getSvr_grp_s()+"' ></div><div id='ly_chart_sub"+bean.getSvr_grp_s()+"' style='text-align:right;margin:-10px 5px 0px 0px;' ></div></div>\",id_s:'no"+bean.getSvr_grp_s()+"',id_e:'cmd_node_status"+bean.getSvr_grp_s()+"'});");
			
			out.println("if($('#noSqlChkGrp"+bean.getSvr_grp_s()+"').is(':checked')) colModel.push({formatter:gridCellNoneFormatter,field:'no"+bean.getSvr_grp_s()+"',id:'no"+bean.getSvr_grp_s()+"',name:'No',width:30,headerCssClass:'cellCenter',cssClass:'cellCenter'});");
   			out.println("if($('#noSqlChkGrp"+bean.getSvr_grp_s()+"').is(':checked')) colModel.push({formatter:gridCellNoneFormatter,field:'cmd_node"+bean.getSvr_grp_s()+"',id:'cmd_node"+bean.getSvr_grp_s()+"',name:'"+bean.getSvr_grp_s()+"',svr_grp_s:'"+bean.getSvr_grp_s()+"',width:120,headerCssClass:'cellCenter',cssClass:'cellLeft'});");
   			out.println("if($('#noSqlChkGrp"+bean.getSvr_grp_s()+"').is(':checked')) colModel.push({formatter:gridCellNoneFormatter,field:'cmd_node_status"+bean.getSvr_grp_s()+"',id:'cmd_node_status"+bean.getSvr_grp_s()+"',name:'"+bean.getSvr_cnt()+"',width:160,headerCssClass:'cellCenter',cssClass:'cellLeft'});");
		}
		%>
		colModel.push({formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'});
		
		gridObj = {
			id : "<%=gridId %>"
			,colModel:colModel
		   	,rows:[]
			,rowHeight:90
			,headerRowHeight:150
			,colspan:headerObj
		};
		
		viewGrid_1(gridObj,'ly_'+gridObj.id);
		
		mGrpNode.clear();
		mGrpCnt.clear();
		<%
		for(int i=0;i<svrGrpList.size();i++){
			CommonBean bean = svrGrpList.get(i);
			
			out.println("if($('#noSqlChkGrp"+bean.getSvr_grp_s()+"').is(':checked')) mGrpNode.put('"+bean.getSvr_grp_s()+"',new Array()); ");
		}
		%>
	}
	
	function getActSvrGrpNodeCntList(){
		if($("[name='noSqlChkGrp']:checked").length<1){
			$("[name='noSqlChkGrp']:eq(0)").prop("checked",true);
		}
		
		initGrid();
		
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actSvrGrpNodeCntList';
		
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
						
						$.each(rowsObj,function(idx,data){
							var svr_grp_s = rowsObj[idx].svr_grp_s;
							
							if(!$('#noSqlChkGrp'+svr_grp_s).is(':checked')) return true;
								
							mGrpNode.get(svr_grp_s).push(rowsObj[idx]);
							
						});
						
						var keys = mGrpNode.keys();
						for(var i=0;i<keys.length;i++){
							var svr_grp_s = keys[i];
							
							var aNode = mGrpNode.get(svr_grp_s);
							mGrpCnt.put('job_tot'+svr_grp_s,0);
							mGrpCnt.put('job_end'+svr_grp_s,0);
							mGrpCnt.put('job_err'+svr_grp_s,0);
							for(var j=0;j<aNode.length;j++){
								var jObj = aNode[j];
								
								var cmd_node = jObj.cmd_node;
								var cmd_node_nm = jObj.cmd_node_nm;
								var cmd_node_user_nm = jObj.cmd_node_user_nm;
								
								var cnt_total = parseInt(jObj.cnt_total.replace(/,/g,''),10);
								var cnt_error = parseInt(jObj.cnt_error.replace(/,/g,''),10);
								var cnt_success = parseInt(jObj.cnt_success.replace(/,/g,''),10);
								
								var start_date = jObj.start_date;
								var end_date = jObj.end_date;
								var elapsed_time = jObj.elapsed_time;
								
								if(gridObj.rows[j] == null) gridObj.rows.push({grid_idx:j});
								
								var cmd_node_status = "";
								cmd_node_status += "<div style='text-align:right;padding-right:5px;'>"+(cnt_error+cnt_success)+" / "+cnt_total+"<span style='color:red;'> [ "+cnt_error+" ]</span></div>";
								cmd_node_status += "<div>[ S ] "+start_date+"</div>";
								cmd_node_status += "<div>[ E ] "+end_date+"</div>";
								cmd_node_status += "<div>[ L ] "+elapsed_time+"</div>";
								
								
								gridObj.rows[j]['no'+svr_grp_s] = (j+1);
								//gridObj.rows[j]['cmd_node'+svr_grp_s] = cmd_node+"<div style='margin-top:-4px;'> - "+cmd_node_nm+"</div>"+"<div style='margin-top:-4px;'> - "+cmd_node_user_nm+"</div>";
								gridObj.rows[j]['cmd_node'+svr_grp_s] = cmd_node+"<div style='margin-top:-4px;'> - "+cmd_node_nm+"</div>";
								gridObj.rows[j]['cmd_node_status'+svr_grp_s] = cmd_node_status;
								
								mGrpCnt.put('job_tot'+svr_grp_s, mGrpCnt.get('job_tot'+svr_grp_s)+cnt_total);
								mGrpCnt.put('job_end'+svr_grp_s, mGrpCnt.get('job_end'+svr_grp_s)+(cnt_success+cnt_error));
								mGrpCnt.put('job_err'+svr_grp_s, mGrpCnt.get('job_err'+svr_grp_s)+cnt_error);
							}		
							
							$('#ly_chart_sub'+svr_grp_s).html(mGrpCnt.get('job_end'+svr_grp_s)+' / '+mGrpCnt.get('job_tot'+svr_grp_s)+"<span style='color:red;'> [ "+mGrpCnt.get('job_err'+svr_grp_s)+" ]</span>" );
							
							var iTmp = 0;
							if(mGrpCnt.get('job_tot'+svr_grp_s)!=0 && mGrpCnt.get('job_end'+svr_grp_s)!=0) iTmp = Math.round((mGrpCnt.get('job_end'+svr_grp_s)/mGrpCnt.get('job_tot'+svr_grp_s))*100);
							
							$('#ly_chart'+svr_grp_s).empty();
							var cc_chart = Circles.create({
								id:                  'ly_chart'+svr_grp_s
								,radius:              65
								,value:               -1
								,maxValue:            100
								,width:               3
								,text:                function(value){return value + "<span style='font-size:15px;'>%</span><div style='font-size:9px;margin-top:-115px;'>Job Completed</div>";}
								,colors:              ['#EAEAEA', '#469840']
								,duration:            500
								,wrpClass:            'circles-wrp'
								,textClass:           'circles-text'
								,valueStrokeClass:    'circles-valueStroke'
								,maxValueStrokeClass: 'circles-maxValueStroke'
								,styleWrapper:        true
								,styleText:           true
							});
							$('#ly_chart'+svr_grp_s).data('cc_chart',cc_chart);
							if(iTmp==0)cc_chart.update(-1);else cc_chart.update(iTmp);
						}
						
						setGridRows(gridObj);
					});
					
					try{viewProgBar(false);}catch(e){}
					autoReload();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	
</script>

