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
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String s_svr_cg = CommonUtil.isNull(paramMap.get("s_svr_cg"));
	String auto_reload = CommonUtil.isNull(paramMap.get("auto_reload"));
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"),curOrderYmd);
	
	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	
	List<JobBean> cmdNodeList = CommonUtil.getActJobNodeCntList(s_job_kind,s_svr_grp, s_job_work,s_order_ymd);
	
	List<String> noSqlChkNodeList = new ArrayList<String>();
	Object oNoSqlChkNode = paramMap.get("noSqlChkNode");
	if( oNoSqlChkNode != null ){
		if(oNoSqlChkNode.getClass().equals(String.class)){
			noSqlChkNodeList.add(CommonUtil.isNull(oNoSqlChkNode));
		}else{
			noSqlChkNodeList = CommonUtil.toArrayList((String[])oNoSqlChkNode);
		}
	}else{
		for(int i=0;i<cmdNodeList.size();i++){
			JobBean bean = cmdNodeList.get(i);
			noSqlChkNodeList.add(bean.getCmd_node());
		}
	}
	
	CommonBean wBean = CommonUtil.getCustomCodeDetail("JOB_WORK",s_job_work);
	
	/*시스템구분 목록*/
	List<CommonBean> systemMenuList = (List)request.getAttribute("systemMenuList");
	String s_svr_grp_nm = "";
	String system_gb_nm_array = "";
	String system_gb_id_array = ""; 		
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
		
		if(s_svr_grp.equals(system_gb_id)){
			s_svr_grp_nm = system_gb_nm;
		}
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
					<input type='hidden' id='s_svr_grp' name='s_svr_grp' value='<%=s_svr_grp %>' />
					<input type='hidden' id='s_job_work' name='s_job_work' value='<%=s_job_work %>' />
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:170px;'>
							<div style='height:150px;overflow-y:scroll;padding:10px 10px 10px 10px '>
								<div class='cl_check'>
								
								<%
									for(int i=0;i<cmdNodeList.size();i++){
										JobBean bean = cmdNodeList.get(i);
										if(i>0)out.print("<br/>");
										out.print("<input type='checkbox' name='noSqlChkNode' id='noSqlChkNode"+bean.getCmd_node()+"' value='"+bean.getCmd_node()+"' "+( (noSqlChkNodeList.contains(bean.getCmd_node()))?" checked ":"" )+" /><label for='noSqlChkNode"+bean.getCmd_node()+"' style='width:130px;text-align:left;'> "+bean.getCmd_node()+"</label>");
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
<%-- 						[<%=CommonUtil.getMessage("SVR.SYS.GB."+s_svr_grp+"")  %>] <%=wBean.getC_nm() %> --%>
						[<%=s_svr_grp_nm %>] <%=wBean.getC_nm() %>
<%-- 						[<%=s_svr_grp_nm %>] <%=menuBNm %> --%>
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
				getActJobNodeGrpCntList();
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
		$("#s_order_ymd").unbind('change').change(function() {
			goSearch();
		});
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getActJobNodeGrpCntList();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
// 				getActSvrGrpNodeCntList();
				getActJobNodeGrpCntList();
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
		
		getActJobNodeGrpCntList();
		
	});
	
	/* 그래프 전환 작업 */
	function goGraph(){
		var f_s = document.f_s;
		f_s.target = "_self";
		
		<%-- <%if("Y".equals(s_graph_group)){%>
			f_s.action = "<%=sContextPath %>/works.do?c=c1902&layout_gb=C19";
			f_s.submit();
		<%}else{%> --%>
			f_s.action = "<%=sContextPath %>/works.do?c=c1901&layout_gb=C19";
			f_s.submit();
		<%-- <%}%> --%>
	}
	/* 그래프 전환 작업 */
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	var mNodeGrp = new Map();
	var mNodeCnt = new Map();
	function initGrid(){
		destroyGrid(gridObj);
		
		var headerObj = new Array();
		var colModel = new Array();
		<%
		for(int i=0;i<cmdNodeList.size();i++){
			JobBean bean = cmdNodeList.get(i);
			out.println("if($('#noSqlChkNode"+bean.getCmd_node()+"').is(':checked')) headerObj.push({name:\"<div style='text-align:center;height:150px;padding-top:5px;background:#fff'><div id='ly_chart"+bean.getCmd_node()+"' ></div><div id='ly_chart_sub"+bean.getCmd_node()+"' style='text-align:right;margin:-10px 5px 0px 0px;' ></div></div>\",id_s:'no"+bean.getCmd_node()+"',id_e:'job_grp_status"+bean.getCmd_node()+"'});");
			
			out.println("if($('#noSqlChkNode"+bean.getCmd_node()+"').is(':checked')) colModel.push({formatter:gridCellNoneFormatter,field:'no"+bean.getCmd_node()+"',id:'no"+bean.getCmd_node()+"',name:'No',width:30,headerCssClass:'cellCenter',cssClass:'cellCenter'});");
   			out.println("if($('#noSqlChkNode"+bean.getCmd_node()+"').is(':checked')) colModel.push({formatter:gridCellNoneFormatter,field:'job_grp"+bean.getCmd_node()+"',id:'job_grp"+bean.getCmd_node()+"',name:'"+bean.getCmd_node()+"',width:120,headerCssClass:'cellCenter',cssClass:'cellLeft'});");
   			out.println("if($('#noSqlChkNode"+bean.getCmd_node()+"').is(':checked')) colModel.push({formatter:gridCellNoneFormatter,field:'job_grp_status"+bean.getCmd_node()+"',id:'job_grp_status"+bean.getCmd_node()+"',name:'"+CommonUtil.isNull(bean.getCmd_node_nm())+"',width:160,headerCssClass:'cellCenter',cssClass:'cellLeft'});");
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
		
		mNodeGrp.clear();
		mNodeCnt.clear();
		<%
		for(int i=0;i<cmdNodeList.size();i++){
			JobBean bean = cmdNodeList.get(i);
			
			out.println("if($('#noSqlChkNode"+bean.getCmd_node()+"').is(':checked')) mNodeGrp.put('"+bean.getCmd_node()+"',new Array()); ");
		}
		%>
	}
	
	function getActJobNodeGrpCntList(){
		initGrid();
		
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobNodeGrpCntList';
		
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
							var cmd_node = rowsObj[idx].cmd_node;
							
							if(!$('#noSqlChkNode'+cmd_node).is(':checked')) return true;
								
							mNodeGrp.get(cmd_node).push(rowsObj[idx]);
							
						});
						
						var keys = mNodeGrp.keys();
						for(var i=0;i<keys.length;i++){
							var cmd_node = keys[i];
							
							var aNode = mNodeGrp.get(cmd_node);
							mNodeCnt.put('job_tot'+cmd_node,0);
							mNodeCnt.put('job_end'+cmd_node,0);
							mNodeCnt.put('job_err'+cmd_node,0);
							for(var j=0;j<aNode.length;j++){
								var jObj = aNode[j];
								
								var cmd_node = jObj.cmd_node;
								var cmd_node_nm = jObj.cmd_node_nm;
								var cmd_node_user_nm = jObj.cmd_node_user_nm;
								
								var job_grp = jObj.job_grp;
								
								var cnt_total = parseInt(jObj.cnt_total.replace(/,/g,''),10);
								var cnt_error = parseInt(jObj.cnt_error.replace(/,/g,''),10);
								var cnt_success = parseInt(jObj.cnt_success.replace(/,/g,''),10);
								
								var start_date = jObj.start_date;
								var end_date = jObj.end_date;
								var elapsed_time = jObj.elapsed_time;
								
								if(gridObj.rows[j] == null) gridObj.rows.push({grid_idx:j});
								
								var job_grp_status = "";
								job_grp_status += "<div style='text-align:right;padding-right:5px;'>"+(cnt_error+cnt_success)+" / "+cnt_total+"<span style='color:red;'> [ "+cnt_error+" ]</span></div>";
								job_grp_status += "<div>[ S ] "+start_date+"</div>";
								job_grp_status += "<div>[ E ] "+end_date+"</div>";
								job_grp_status += "<div>[ L ] "+elapsed_time+"</div>";
								
								
								gridObj.rows[j]['no'+cmd_node] = (j+1);
								gridObj.rows[j]['job_grp'+cmd_node] = job_grp;
								gridObj.rows[j]['job_grp_status'+cmd_node] = job_grp_status;
								
								mNodeCnt.put('job_tot'+cmd_node, mNodeCnt.get('job_tot'+cmd_node)+cnt_total);
								mNodeCnt.put('job_end'+cmd_node, mNodeCnt.get('job_end'+cmd_node)+(cnt_success+cnt_error));
								mNodeCnt.put('job_err'+cmd_node, mNodeCnt.get('job_err'+cmd_node)+cnt_error);
							}		
							
							$('#ly_chart_sub'+cmd_node).html(mNodeCnt.get('job_end'+cmd_node)+' / '+mNodeCnt.get('job_tot'+cmd_node)+"<span style='color:red;'> [ "+mNodeCnt.get('job_err'+cmd_node)+" ]</span>" );
							
							var iTmp = 0;
							if(mNodeCnt.get('job_tot'+cmd_node)!=0 && mNodeCnt.get('job_end'+cmd_node)!=0) iTmp = Math.round((mNodeCnt.get('job_end'+cmd_node)/mNodeCnt.get('job_tot'+cmd_node))*100);
							
							$('#ly_chart'+cmd_node).empty();
							var cc_chart = Circles.create({
								id:                  'ly_chart'+cmd_node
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
							$('#ly_chart'+cmd_node).data('cc_chart',cc_chart);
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

