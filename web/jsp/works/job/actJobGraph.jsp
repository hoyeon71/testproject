<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	
	String aGb[] = null;
	
	String chk_sm = CommonUtil.isNull(paramMap.get("chk_sm"));
	String chk_del = CommonUtil.isNull(paramMap.get("chk_del"));
	
	String auto_reload = CommonUtil.isNull(paramMap.get("auto_reload"));
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"),curOrderYmd);
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	
	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	String s_job_grp = CommonUtil.isNull(paramMap.get("s_job_grp"));
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	
	String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
	
	CommonBean wBean = null;
	if(!"".equals(s_job_work)) wBean = CommonUtil.getCustomCodeDetail("JOB_WORK",s_job_work);
	
	
	String s_cmd_node_opt = CommonUtil.isNull(paramMap.get("s_cmd_node_opt"));
	String s_job_grp_opt = CommonUtil.isNull(paramMap.get("s_job_grp_opt"));
	
	String cmdNodeOpt = "<option value=''>:: 작업서버전체 ::</option>";
	String jobGrpOpt = "<option value=''>:: 작업그룹 ::</option>";
	
	if(!"".equals(s_cmd_node_opt)){
		String aTmp[] = s_cmd_node_opt.split(",");
		for(int i=0;i<aTmp.length;i++){
			cmdNodeOpt+="<option value='"+aTmp[i]+"'>"+aTmp[i]+"</option>";
		}
	}
	if(!"".equals(s_job_grp_opt)){
		String aTmp[] = s_job_grp_opt.split(",");
		for(int i=0;i<aTmp.length;i++){
			jobGrpOpt+="<option value='"+aTmp[i]+"'>"+aTmp[i]+"</option>";
		}
	}
	
	/* 담당 필터 추가 */
	String s_user_cd 	= CommonUtil.isNull(paramMap.get("s_user_cd"));
	/* 담당 필터 추가 */
	
	/* 업무그룹 필터 추가 */
	List<CommonBean> wList = CommonUtil.getCustomCodeAndList("JOB_WORK"
			,new String[]{"s_use_yn","s_c_etc_4","s_c_etc_5","group_cd","dept_cd","ss_user_gb"}
			,new String[]{"Y",s_job_kind,s_svr_grp,SS_GROUP_CD,SS_DEPT_CD,SS_USER_GB}
		);
	/* 업무그룹 필터 추가 */
	
	/* 상세 검색 추가 */
	String sl_job_id 	= CommonUtil.isNull(paramMap.get("sl_job_id"));
	String s_job_ids 	= CommonUtil.isNull(paramMap.get("s_job_ids"));
	String sl_job_nm 	= CommonUtil.isNull(paramMap.get("sl_job_nm"));
	String sl_cmd_node 	= CommonUtil.isNull(paramMap.get("sl_cmd_node"));
	String s_user_nm 	= CommonUtil.isNull(paramMap.get("s_user_nm"));
	String s_hold_yn 	= CommonUtil.isNull(paramMap.get("s_hold_yn"));
	String s_confirm_yn = CommonUtil.isNull(paramMap.get("s_confirm_yn"));
	String s_cyclic_yn 	= CommonUtil.isNull(paramMap.get("s_cyclic_yn"));
	String s_del_yn 	= CommonUtil.isNull(paramMap.get("s_del_yn"));
	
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
	
	// 외부에서 호출되는 작업 조회인지 확인하기 위핸 파라미터 (2023.1.12 강명준)
	String s_ex = CommonUtil.isNull(paramMap.get("s_ex"));
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td colspan='2' style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<form id="f_s_1" name="f_s_1" method="post" onsubmit="return false;">
					<input type='hidden' id='s_job_ids' name='s_job_ids' />
				</form>
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='lk_sort_yn' 		name='lk_sort_yn' 		value='Y' 						/>
					<input type='hidden' id='s_newday_h' 		name='s_newday_h' 		value='<%=new_day_h %>' 		/>
					<input type='hidden' id='s_job_kind' 		name='s_job_kind' 		value='<%=s_job_kind %>' 		/>
					<input type='hidden' id='s_svr_grp'  		name='s_svr_grp' 		value='<%=s_svr_grp %>' 		/>
					<input type='hidden' id='s_cmd_node_opt' 	name='s_cmd_node_opt' 	value='<%=s_cmd_node_opt %>' 	/>
					<input type='hidden' id='s_job_grp_opt'  	name='s_job_grp_opt'  	value='<%=s_job_grp_opt %>' 	/>
					<input type='hidden' id='s_ex' 				name='s_ex' 			value='<%=s_ex %>' 				/>
				
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:230px;'>
						 	
						 	<!-- 상세 검색 추가  -->
							<div style='float:left;padding-top:3px;width:70px;'>작업ID(%)</div>
								<input type='text' id='sl_job_id' name='sl_job_id' value='<%=sl_job_id %>' class='ime_disabled_u' style='width:160px;' />
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>작업IDs</div>
								<textarea id='s_job_ids' name='s_job_ids' class='ime_disabled_u' style='width:160px;height:70px;' ><%=s_job_ids %></textarea>
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>작업명(%)</div>
								<input type='text' id='sl_job_nm' name='sl_job_nm' value='<%=sl_job_nm %>' style='width:160px;' />
							<div style='clear:both;' />
							
							<!-- div style='float:left;padding-top:3px;width:70px;'>작업서버</div>
								<input type='text' id='s_cmd_node' name='s_cmd_node' value='<%=s_cmd_node %>' style='width:160px;' />
							<div style='clear:both;' /-->
							<div style='float:left;padding-top:3px;width:70px;'>작업서버(%)</div>
								<input type='text' id='sl_cmd_node' name='sl_cmd_node' value='<%=sl_cmd_node %>' style='width:160px;' />
							<div style='clear:both;' />
							<%-- 
							<div style='float:left;padding-top:3px;width:70px;'>담당자(%)</div>
								<input type='text' id='s_user_nm' name='s_user_nm' value='<%=s_user_nm %>' style='width:160px;' />
							<div style='clear:both;' />
							 --%>
							<div style='float:left;padding-top:3px;width:70px;'>Hold</div>
								<div class='cl_radio'>
								<input type='radio' name='s_hold_yn' id='s_hold_yn_a' value='' checked /><label for='s_hold_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_hold_yn' id='s_hold_yn_"+i+"' value='"+aGb[i]+"' "+( (s_hold_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_hold_yn_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
								</div>
							<div style='clear:both;' />
							<div style='float:left;padding-top:3px;width:70px;'>Confirm</div>
								<div class='cl_radio'>
								<input type='radio' name='s_confirm_yn' id='s_confirm_yn_a' value='' checked /><label for='s_confirm_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_confirm_yn' id='s_confirm_yn_"+i+"' value='"+aGb[i]+"' "+( (s_confirm_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_confirm_yn_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
								</div>
							<div style='clear:both;' />
							<div style='float:left;padding-top:3px;width:70px;'>Cyclic</div>
								<div class='cl_radio'>
								<input type='radio' name='s_cyclic_yn' id='s_cyclic_yn_a' value='' checked /><label for='s_cyclic_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_cyclic_yn' id='s_cyclic_yn_"+i+"' value='"+aGb[i]+"' "+( (s_cyclic_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_cyclic_yn_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
								</div>
							<div style='clear:both;' />
							<div style='float:left;padding-top:3px;width:70px;'>Deleted</div>
								<div class='cl_radio'>
								<input type='radio' name='s_del_yn' id='s_del_yn_a' value='' checked /><label for='s_del_yn_a'> 전체</label>
								<%
									aGb = "Y,N".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='s_del_yn' id='s_del_yn_"+i+"' value='"+aGb[i]+"' "+( (s_del_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='s_del_yn_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
								</div>
							<div style='clear:both;' />
							
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
							<!-- 상세 검색 추가  -->
							
							<!-- 우클릭 옵션을 위해 활성화  -->
							<input type='hidden' id='g_job_id' name='g_job_id' value='' class='ime_disabled_u' style='width:160px;' />
							<!-- 우클릭 옵션을 위해 활성화  -->
							
							<!-- 
							<div style='float:left;padding-top:3px;width:60px;'>작업ID</div>
								<input type='text' id='g_job_id' name='g_job_id' value='<%=CommonUtil.isNull(paramMap.get("g_job_id")) %>' class='ime_disabled_u' style='width:160px;' />
							<div style='clear:both;' />
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>그래프내 검색</span>								
							</div>
							-->
							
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
					
					<div id='ly_title' class='title_area' >
						<%if(wBean==null){ %>
							<%if("M".equals(s_job_class)){ %>
<%-- 							[<%=CommonUtil.getMessage("SVR.SYS.GB."+s_svr_grp+"")  %>] <%=CommonUtil.getMessage("JOB.MAIN.NM") %> --%>
							[<%=s_svr_grp_nm %>] <%=CommonUtil.getMessage("JOB.MAIN.NM") %>
							<%} %>
						<%}else{ %>
<%-- 							[<%=CommonUtil.getMessage("SVR.SYS.GB."+s_svr_grp+"")  %>] <%=wBean.getC_nm() %> --%>
							[<%=s_svr_grp_nm %>] <%=wBean.getC_nm() %>
						<%} %>
						
						<span id='ly_title_p' style='color:#4374D9;'></span>
					</div>
				</form>
			</h4>
		</td>
	</tr>
	<tr>
		<td colspan='2' class='ui-works-border' style='vertical-align:top;' >
			<div id='ly_svg_wrap' style='overflow:scroll'>
				<svg xmlns='http://www.w3.org/2000/svg' id='ly_svg' xmlns:xlink="http://www.w3.org/1999/xlink" >  <!-- IPL서버 작업수행에서 Image Export 시 특정 이미지가 검은색으로 나오는 부분 수정을 위해 xmlns:xlink="http://www.w3.org/1999/xlink" 부분 추가 -->
					<g transform="translate(20,20)"></g>
					
					<style>
						.clusters rect {
						  fill: #ffffff;
						  stroke: #999;
						  stroke-width: 2.0px;
						}
						.clusters tspan {
						  font-family:맑은 고딕;font-size:18px;font-weight:bold;fill:#4374D9;
						}
						
						text {font-family:맑은 고딕;font-size:11px;}
						 
						.rect_warn {stroke:#DE4F4F; stroke-width:2px;}
						.rect_default {stroke:#999; stroke-width:2px;}
						.rect_sel {stroke:#4374D9; stroke-width:3px;}
						
						.edge_default {stroke:#999; stroke-width:1.5px;}
						.edge_dash_default {stroke:#999; stroke-width:1.5px; stroke-dasharray:5,5}
						.marker_default {fill:#999;}
						
						.edge_default_e {stroke:#DE4F4F; stroke-width:1.5px; stroke-dasharray:5,5}
						.marker_default_e {fill:#DE4F4F;}
						.edge_default_s {stroke:#469840; stroke-width:1.5px;}
						.marker_default_s {fill:#469840;}
						
						.edge_cond {stroke:#4374D9; stroke-width:1.9px;}
						.edge_dash_cond {stroke:#4374D9; stroke-width:1.9px; stroke-dasharray:5,5}
						.marker_cond {fill:#4374D9;}
						
						.edge_none {stroke:#fff;fill-opacity:0;stroke-opacity:0;}
						.marker_none {fill:#fff;fill-opacity:0;stroke-opacity:0;}
						
					</style>
				</svg>
			</div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div style='padding-top:5px;float:left;'>
						[---]Hold,[--▶]선행미종료,[-S-]Success,[-E-]Error,[-A-]All,[-C-]CTMCond,[S]시작,[E]종료,[X]예측
					</div>
					
					<span id='btn_pdf' style='display:none'>Image Export</span>
					
					<span id='btn_grp_hold' style='display:none;'>대기</span>
					<span id='btn_grp_free' style='display:none;'>진행</span>
					<span id='btn_grp_rerun' style='display:none;'>재시작</span>
					
					<span id='btn_start_y' style='display:none;'>진행</span>
					<span id='btn_start_n' style='display:none;'>대기</span>
					<span id='btn_plan_rerun' style='display:none;'>재시작</span>
					
				</div>
			</h4>
		</td>
	</tr>
</table>

<div style="padding-top:3px;position:absolute;bottom:85px;right:40px;width:155px;height:250px;border:1px solid #000;z-index:1997;background:#ffffff;background:rgba(255,255,255,0.7);">
	<%
	aGb = CommonUtil.getMessage("JOB.STATUS.GB.TO").split(",");
	for(int i=0;i<aGb.length;i++){
		out.println("<div style='padding:0px 3px 3px 3px;float:left;width:10px;' >");
		out.println("<span style='background:"+CommonUtil.getMessage("JOB.STATUS.GB."+aGb[i]+".COLOR")+";' >&nbsp;&nbsp;</span>");
		out.println("</div>");
		out.println("<div style='padding:0px 3px 3px 3px;float:left;width:90px;' >");
		out.println("<span >"+CommonUtil.getMessage("JOB.STATUS.GB."+aGb[i])+"</span>");
		out.println("</div><span id='node_cnt_"+aGb[i]+"' class='cl_node_cnt' >0</span>");
		out.println("<div style='clear:both;' />");
	}
	out.println("<div style='padding:0px 3px 3px 3px;float:left;width:10px;' >");
	out.println("<span style='border:1px dotted #000;' >&nbsp;&nbsp;</span>");
	out.println("</div>");
	out.println("<div style='padding:0px 3px 3px 3px;float:left;width:100px;' >");
	out.println("<span >No Jobs Found.</span>");
	out.println("</div>");
	out.println("<div style='clear:both;' />");
	%>
</div>

<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
	<div id='hid_inputs' style='display:none;'></div>
</form>

<ul id='ly_node_desc' style='width:300px;position:absolute;z-index:2999;display:none;'>
	<li id='node_desc' style='padding:5px 10px 5px 10px;' ></li>
</ul>

<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">선후행추적</a></li>
	<li id='contextMenu_01_02' ><a href="#">선행추적</a></li>
	<li id='contextMenu_01_03' ><a href="#">후행추적</a></li>
	
	<li id='contextMenu_01_04' ><a href="#">작업정보/편집</a></li>
	<li id='contextMenu_01_05' ><a href="#">작업 [Log]</a></li>
	<li id='contextMenu_01_07' ><a href="#">작업 [Sysout]</a></li>
	<li id='contextMenu_01_06' ><a href="#">작업 [History]</a></li>
	
	<li class='ui-state-disabled'> ============== </li>
	
	<li id='contextMenu_01_11' ><a href="#">작업 [Confirm]</a></li>
	<li id='contextMenu_01_12' ><a href="#">작업 [Hold]</a></li>
	<li id='contextMenu_01_13' ><a href="#">작업 [Free]</a></li>
	<li id='contextMenu_01_15' ><a href="#">작업 [ForceOK]</a></li>
	<li id='contextMenu_01_16' ><a href="#">작업 [ByPass]</a></li>
	<%if( !("CHK_C".equals(s_job_kind)) ){%>
	<li id='contextMenu_01_17' ><a href="#">작업 [ReRun]</a></li>
	<%} %>
	<li id='contextMenu_01_14' ><a href="#">작업 [Delete]</a></li>
	
	<li id='contextMenu_01_18' ><a href="#">작업 [Kill]</a></li>
	<!-- li id='contextMenu_01_19' ><a href="#">작업 [RunOK]</a></li-->
	
</ul>

<div id="dl_act" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_act' style='vertical-align:top;' >
			<div id="g_act" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_act' >작업결재</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<script>
	var cond_post_fix = '<%=CommonUtil.getMessage("CTM.COND.POSTFIX") %>';

	var g = null;
	var render = null;
	var svg = null;
	var svg_g = null;
	var zoom = null;
	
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
		$("#f_s .cl_radio").buttonset();
		
		var resizeBody = function(){
			$('#ly_svg_wrap').width(0);
			$('#ly_svg_wrap').height(0);
			setTimeout(function(){
				$('#ly_svg_wrap').width($('#ly_svg_wrap').parent().width());
				$('#ly_svg_wrap').height($('#ly_svg_wrap').parent().height());
				
				if(svg!=null){
					var box = svg.node().getBBox();
					var svg_w = $('#ly_svg_wrap').width();
					var svg_h = $('#ly_svg_wrap').height();
					if(svg_w<box.width) svg_w = box.width;
					if(svg_h<box.height) svg_h = box.height;
					$('#ly_svg').attr('width',(svg_w+box.x+20)+'px').attr('height',(svg_h+box.y+20)+'px');
				}
			}, 350);
		};
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();
		
		var icons = null;
		
		/* 표 전환버튼 */
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_list' title='List' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		/* 표 전환버튼 */
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_minus' title='축소' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_plus' title='확대' style='height:15px;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		$('#icon_plus').button({icons:{primary:'ui-icon-plus'},text:false}).click(function(e){
			zoom.scale(zoom.scale()*1.05).event(svg);
		});
		$('#icon_minus').button({icons:{primary:'ui-icon-minus'},text:false}).click(function(e){
			zoom.scale(zoom.scale()*0.95).event(svg);
		});
		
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
		
		<%-- 상세검색에 동일 기능 제공
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "(삭제<input type='checkbox' id='chk_del' name='chk_del' value='Y' style='vertical-align:top;' />)"
		icons += "</div>";
		$('#ly_title').append(icons);
		
		<%if(!"".equals(chk_del)){ %>
		$('#chk_del').trigger('click');
		<%}%> --%>
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_class' name='s_job_class' ><option value=''>::등급::</option><option value='M'><%=CommonUtil.getMessage("JOB.MAIN.NM") %></option>";
		<%if( CommonUtil.toArrayList(CommonUtil.getMessage("CUSTOM.CODE.GB").split(",")).contains("JOB_MAIN_01") ){ %>
		icons += "<option value='M_01'><%=CommonUtil.getMessage("JOB.MAIN_01.NM") %></option>";
		<%} %>
		<%if( CommonUtil.toArrayList(CommonUtil.getMessage("CUSTOM.CODE.GB").split(",")).contains("JOB_MAIN_02") ){ %>
		icons += "<option value='M_02'><%=CommonUtil.getMessage("JOB.MAIN_02.NM") %></option>";
		<%} %>
		<%
		aGb = CommonUtil.getMessage("JOB.CLASS").split(",");
		for(int i=0;i<aGb.length;i++){
		%>	
			icons += "<option value='<%=aGb[i] %>'><%=aGb[i] %></option>";
		<%}%>
		icons += "</select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		setSelectedValue(document.getElementById('s_job_class'),'<%=s_job_class %>');
		<%
		if(wBean==null){
			out.println("$('#s_job_class option[value!=\""+s_job_class+"\"]').remove();");
		}
		%>
		
		/* 담당 필터 추가 */
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_user_cd' name='s_user_cd' ><option value=''>전체</option>";
		icons += "<option value='<%=SS_USER_CD %>' >그룹</option>";
		icons += "</select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		setSelectedValue(document.getElementById('s_user_cd'),'<%=s_user_cd %>');
		/* 담당 필터 추가 */
		
		icons = "<div style='float:right;padding-right:3px;'>";
		//icons += "그룹 : <input type='text' id='s_job_grp' name='s_job_grp' class='ime_disabled_u' style='width:100px;' />";
		icons += "<select id='s_job_grp' name='s_job_grp' style='width:100px;' ><%=jobGrpOpt %></select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		//$('#s_job_grp').val('<%=s_job_grp%>');
		setSelectedValue(document.getElementById('s_job_grp'),'<%=s_job_grp %>');
		
		//$("#s_job_grp").unbind('change').change(function() {
		//	getActJobList();
		//});
		
		/* 업무그룹 필터 추가 */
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
		$('#ly_title').append(icons);
		setSelectedValue(document.getElementById('s_job_work'),'<%=s_job_work %>');
		/* 업무그룹 필터 추가 */
		
		icons = "<div style='float:right;padding-right:3px;'>";
		//icons += "서버 : <input type='text' id='s_cmd_node' name='s_cmd_node' style='width:100px;' />";
		icons += "<select id='s_cmd_node' name='s_cmd_node' style='width:120px;' ><%=cmdNodeOpt %></select>";
		icons += "</div>";
		$('#ly_title').append(icons);
		//$('#s_cmd_node').val('<%=s_cmd_node%>');
		setSelectedValue(document.getElementById('s_cmd_node'),'<%=s_cmd_node %>');
		
		//$("#s_cmd_node").unbind('change').change(function() {
		//	getActJobList();
		//});
		
		var sm_chk = '';
		
		<%
			if ( "Y".equals(CommonUtil.getMessage("JOB.SM_ORDER.YN") ) && CommonUtil.toArrayList("IPL,IPL_D,DR".split(",")).contains(s_job_kind) ) {
				if ( s_ex.equals("") ) {
		%>
					sm_chk = "(SM<input type='checkbox' id='chk_sm' name='chk_sm' value='<%=chk_sm %>' style='vertical-align:top;' />)";
		<%
				}
			}
		%>
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<label>기준일"+sm_chk+"</label> : <input type='text' id='s_order_ymd' name='s_order_ymd' style='width:70px;' value='<%=s_order_ymd %>' /><input type='text' id='chk_sm_text' style='width:70px;display:none;' disabled value='Simulation' />"
		icons += "</div>";
		$('#ly_title').append(icons);
		
		$('#chk_sm').change(function() { 
			if($(this).is(":checked")) {
				$('#s_order_ymd').hide();
				$('#chk_sm_text').show();
				$('#chk_sm').val($('#s_order_ymd').val());
				$('#s_order_ymd').val('<%=CommonUtil.getMessage("JOB.SM_ORDER.YMD") %>');
			}else{
				$('#s_order_ymd').show();
				$('#chk_sm_text').hide();
				$('#s_order_ymd').val($('#chk_sm').val());
				$('#chk_sm').val('');
			}
	    });
		<%if(!"".equals(chk_sm)){ %>
		$('#s_order_ymd').val($('#chk_sm').val());
		$('#chk_sm').trigger('click');
		<%}%>
		
		setDpCalOrderYmds('<%=sContextPath %>','s_order_ymd','<%=s_job_kind %>','<%=s_svr_grp %>','<%=s_job_work %>');
		$("#s_order_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCal(this.id,'yymmdd');
		});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getActJobList();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getActJobList();
				
				searchNode($('#g_job_id').val(),0);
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
			if(!$(e.target).is('#ly_node_desc *')) $('#ly_node_desc').hide();
			
			if($('#dl_act').data('dialog') !=null 
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_act *')){
				try{dlClose('dl_act');}catch(e){}
			}
		}).contextmenu(function(e){
			if($('#dl_act').data('dialog') !=null 
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_act *')){
				try{dlClose('dl_act');}catch(e){}
			}
		});
		
		g = new dagreD3.graphlib.Graph({compound:true}).setGraph({
			nodesep: 40
			,ranksep: 20
			,rankdir: 'TB'
			
			,marginx: 20
			,marginy: 20
		}).setDefaultEdgeLabel(function() { return {}; });
		
		render = new dagreD3.render();
		
		svg = d3.select("#ly_svg");
		svg_g = svg.select("g");
		
		setNodesTagColor(svg);
		
		zoom = d3.behavior.zoom().scaleExtent([.4, 1.6]).on("zoom", function() {
			//if(d3.event.sourceEvent.shiftKey) return false;
			
			var translates = [0,0];
			translates[0] = d3.event.translate[0];
			translates[1] = d3.event.translate[1];
			if(translates[0]<18){
				$('#ly_svg_wrap').scrollLeft($('#ly_svg_wrap').scrollLeft()+Math.abs(translates[0]));
				translates[0] = 20;
			}
			if(translates[1]<18){
				$('#ly_svg_wrap').scrollTop($('#ly_svg_wrap').scrollTop()+Math.abs(translates[1]));
				translates[1] = 20;
			}
			
			svg_g.attr("transform", "translate(" + translates + ")"+"scale(" + d3.event.scale + ")");
			
			var box = svg.node().getBBox();
			var svg_w = $('#ly_svg_wrap').width();
			var svg_h = $('#ly_svg_wrap').height();
			if(svg_w<box.width) svg_w = box.width;
			if(svg_h<box.height) svg_h = box.height;
			$('#ly_svg').attr('width',(svg_w+box.x+20)+'px').attr('height',(svg_h+box.y+20)+'px');
			
		});
		svg.call(zoom).on("dblclick.zoom",null).on("wheel.zoom",null).on("mousewheel.zoom",null);
		
		/*
		$('#ly_svg_wrap').bind('mousewheel',function(e){
			if(e.shiftKey){
				var delta = e.originalEvent.wheelDelta*(-1);
				$(this).scrollTop($(this).scrollTop()+delta);
			}
		});
		*/
		
		setTimeout(function(){
			getActJobList();
		},400);
		
		
		<%
			if ( wBean!=null && !"IPL".equals(s_job_kind) && CommonUtil.toArrayList(CommonUtil.getMessage("JOB.GRP_ACT.KIND").split(",")).contains(s_job_kind) && ( "99".equals(SS_USER_GB)||SS_GROUP_CD.equals(wBean.getGroup_cd()) ) ) {
		%>
				$( "#btn_grp_rerun,#btn_grp_hold,#btn_grp_free" ).button().unbind('click').click(function(){
					var order_ymd = $( "#btn_grp_rerun" ).data('order_ymd');
					var job_grp = $( "#btn_grp_rerun" ).data('job_grp');
					var cmd_node = $( "#btn_grp_rerun" ).data('cmd_node');
					
					var flag = '';
					if($(this).attr('id')=='btn_grp_rerun') flag = 'grp_rerun';
					else if($(this).attr('id')=='btn_grp_hold') flag = 'grp_hold';
					else if($(this).attr('id')=='btn_grp_free') flag = 'grp_free';
					
					var url = "<%=sContextPath %>/works.do?c=c1301_act&order_ymd="+order_ymd+"&flag="+flag+"&job_kind=<%=s_job_kind %>&job_work=<%=s_job_work %>&svr_grp="+encodeURIComponent('<%=s_svr_grp %>');
		<%-- 			var sGrp = '['+order_ymd+'][<%=CommonUtil.getMessage("SVR.SYS.GB."+s_svr_grp+"") %>]-[업무:<%=s_job_work %>]'; --%>
					var sGrp = '['+order_ymd+'][<%=s_svr_grp_nm %>]-[업무:<%=s_job_work %>]';
					if(cmd_node!=null&&cmd_node!=''){
						url += ('&cmd_node='+cmd_node);
						sGrp += ('[서버:'+cmd_node+']');
					}
					if(job_grp!=null&&job_grp!=''){
						url += ('&job_grp='+job_grp);
						sGrp += ('[그룹:'+job_grp+']');
					}
					
					if(flag == 'grp_rerun'){ if(!confirm(sGrp+' 작업을 재시작[Rerun]합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
					}else if(flag == 'grp_hold'){ if(!confirm(sGrp+' 작업을 대기[Wait->Hold Wait]합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
					}else if(flag == 'grp_free'){ if(!confirm(sGrp+' 작업을 진행[Hold Wait->Free]합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
					}
					
					$('#hid_inputs').empty();
					
					var f = document.f_1;
					
					try{viewProgBar(true);}catch(e){}
					f.target = prcFrameId;
					f.action = url; 
					f.submit();
				});
		<%
			} else if ( wBean!=null && "IPL".equals(s_job_kind) && ( "99".equals(SS_USER_GB)||SS_GROUP_CD.equals(wBean.getGroup_cd()) ) ) {
				if (s_ex.equals("") ) {
		%>
					$( "#btn_start_y,#btn_start_n,#btn_plan_rerun" ).button().unbind('click').click(function (){
						var order_ymd = $( "#btn_plan_rerun" ).data('order_ymd');
						var job_grp = $( "#btn_plan_rerun" ).data('job_grp');
						var cmd_node = $( "#btn_plan_rerun" ).data('cmd_node');
						
						var flag = '';
						
									
						if($(this).attr('id')=='btn_start_y') flag = 'start_y';
						else if($(this).attr('id')=='btn_start_n') flag = 'start_n';
						else if($(this).attr('id')=='btn_plan_rerun') flag = 'plan_rerun';
						
						var url = "<%=sContextPath %>/works.do?c=c1301_act&order_ymd="+order_ymd+"&flag="+flag+"&job_kind=<%=s_job_kind %>&plan=<%=s_job_work %>&svr_grp="+encodeURIComponent('<%=s_svr_grp %>');
			<%-- 			var sGrp = '['+order_ymd+'][<%=CommonUtil.getMessage("SVR.SYS.GB."+s_svr_grp+"") %>]-[업무:<%=s_job_work %>]'; --%>
						var sGrp = '['+order_ymd+'][<%=s_svr_grp_nm %>]-[업무:<%=s_job_work %>]';
						
						if(flag == 'plan_rerun'){
							if(cmd_node!=null&&cmd_node!=''){
								url += ('&cmd_node='+cmd_node);
								sGrp += ('[서버:'+cmd_node+']');
							}
							
							if(job_grp!=null&&job_grp!=''){
								url += ('&job_grp='+job_grp);
								sGrp += ('[그룹:'+job_grp+']');
							}
							
							if(!confirm(sGrp+'의 작업을 재시작[Rerun]합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
						}else if(flag == 'start_n'){ if(!confirm(sGrp+'를 대기모드로 전환합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
						}else if(flag == 'start_y'){ if(!confirm(sGrp+'를 진행모드로 전환합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
						}
						
						
						
						$('#hid_inputs').empty();
						
						var f = document.f_1;
						
						try{viewProgBar(true);}catch(e){}
						f.target = prcFrameId;
						f.action = url; 
						f.submit();
					});
		<%
				}
			}
		%>
		
		$( "#btn_pdf" ).button().unbind('click').click(function(){
			goPDF();
		});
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
		
		f_s.action = "<%=sContextPath %>/works.do?c=c1201&s_graph_group=Y";
		f_s.submit();
	}
	/* 표 전환 작업 */
	
	function goPDF(){
		/*
		$('#hid_inputs').empty();
		$('#hid_inputs').append("<input type='hidden' id='svg_t' name='svg_t' />");
		$('#hid_inputs').append("<input type='hidden' id='svg_w' name='svg_w' />");
		$('#hid_inputs').append("<input type='hidden' id='svg_h' name='svg_h' />");
		$('#hid_inputs').append("<input type='hidden' id='svg_x' name='svg_x' />");
		$('#hid_inputs').append("<input type='hidden' id='svg_y' name='svg_y' />");
		
		var box = svg.node().getBBox();
		$('#svg_t').val($('#ly_svg_wrap').html());
		$('#svg_w').val(box.width);
		$('#svg_h').val(box.height);
		$('#svg_x').val(box.x);
		$('#svg_y').val(box.y);
		
		var f_1 = document.f_1;
		
		f_1.target = "_blank";
		f_1.action = "<%=sContextPath %>/works.do?c=c1301_img&job_kind=<%=s_job_kind %>"; 
		f_1.submit();
		*/

		exportDataSvg($('#ly_svg_wrap').html(),'actJobGraph');
	}
	
	function goJobAct(flag){
		
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c1301_act&flag="+flag; 
		f.submit();
	}
	
	//svg
	function setNodesTagColor(svg){
		var defs = svg.append('svg:defs');
		
		var job_status = new Array();
		<%
		aGb = CommonUtil.getMessage("JOB.STATUS.GB.TO").split(",");
		for(int i=0;i<aGb.length;i++){
			out.println("job_status.push({'id':'"+aGb[i]+"','c':'"+CommonUtil.getMessage("JOB.STATUS.GB."+aGb[i]+".COLOR")+"'});");
		}
		out.println("job_status.push({'id':'NONE','c':'#ffffff'});");
		%>
			
		for(var i=0;i<job_status.length;i++){
			defs.append("svg:pattern").attr("id", "tag_"+job_status[i].id).attr("width", '100%').attr("height", '100%').attr("x", 0).attr("y", 0).attr("patternUnits", "objectBoundingBox")
		    .append("svg:rect").attr("fill", job_status[i].c).attr("width", 15).attr("height", '100%').attr("x", 0).attr("y", 0);
		}
	}	
	
	
	/////////////////
	/*
	function gRemoveAll(){
		g.edges().forEach(function(v) {
			g.removeEdge(v);
		});
		g.nodes().forEach(function(v) {
			g.removeNode(v);
		});
	}
	*/
	
	/*
	linear - piecewise linear segments, as in a polyline.
	linear-closed - close the linear segments to form a polygon.
	step - alternate between horizontal and vertical segments, as in a step function.
	step-before - alternate between vertical and horizontal segments, as in a step function.
	step-after - alternate between horizontal and vertical segments, as in a step function.
	basis - a B-spline, with control point duplication on the ends.
	basis-open - an open B-spline; may not intersect the start or end.
	basis-closed - a closed B-spline, as in a loop.
	bundle - equivalent to basis, except the tension parameter is used to straighten the spline.
	cardinal - a Cardinal spline, with control point duplication on the ends.
	cardinal-open - an open Cardinal spline; may not intersect the start or end, but will intersect other control points.
	cardinal-closed - a closed Cardinal spline, as in a loop.
	monotone - cubic interpolation that preserves monotonicity in y.
	*/
	function translateEdge(e, dx, dy) {
	    e.points.forEach(function (p) {
	        p.x = p.x + dx;
	        p.y = p.y + dy;
	    });
	}
	function calcPoints(e) {
		 var edge = g.edge(e),
	      tail = g.node(e.v),
	      head = g.node(e.w),
	      points = edge.points.slice(1, edge.points.length - 1);
		  points.unshift(intersectRect(tail, points[0]));
		  points.push(intersectRect(head, points[points.length - 1]));
	    
	    return d3.svg.line()
	    .x(function(d) { return d.x; })
	    .y(function(d) { return d.y; }).interpolate("basis")(points);
	}
	function intersectRect(node, point) {
		var x = node.x;
		  var y = node.y;

		  // Rectangle intersection algorithm from:
		  var dx = point.x - x;
		  var dy = point.y - y;
		  var w = node.width / 1.7;
		  var h = node.height / 1.5;

		  var sx, sy;
		  if (Math.abs(dy) * w > Math.abs(dx) * h) {
		    // Intersection is top or bottom of rect.
		    if (dy < 0) {
		      h = -h;
		    }
		    sx = dy === 0 ? 0 : h * dx / dy;
		    sy = h;
		  } else {
		    // Intersection is left or right of rect.
		    if (dx < 0) {
		      w = -w;
		    }
		    sx = w;
		    sy = dx === 0 ? 0 : w * dy / dx;
		  }

		  return {x: x + sx, y: y + sy};
	}
	function dragEvent(){
		
		var nodeDrag = d3.behavior.drag()
		.on("dragstart", function(d){
			d3.event.sourceEvent.stopPropagation();
		})
		.on("drag", function(d){
			var node = d3.select(this);
	        var selectedNode = g.node(d);
			var prevX = selectedNode.x;
			var prevY = selectedNode.y;
			
			if( selectedNode.id.indexOf('__g')==0 ) return false;
			//$('#'+selectedNode.id).data('drag','Y');
			
		    selectedNode.x += d3.event.dx;
		    selectedNode.y += d3.event.dy;
			node.attr('transform', 'translate(' + selectedNode.x + ',' + selectedNode.y + ')');
	
			var dx = selectedNode.x - prevX;
			var dy = selectedNode.y - prevY;
			
			var arrows = render.arrows();
			g.edges().forEach(function (e) {
				if (e.v == d || e.w == d) {
					var edge = g.edge(e.v, e.w);
					translateEdge(edge, dx, dy);
					$('#' + edge.id).find('path').attr('d', calcPoints(e));
					
					var label = $('#L_' + edge.id);
					var xforms = label.attr('transform');
					if (xforms != "") {  
						var parts  = /translate\(\s*([^\s,)]+)[ ,]?([^\s,)]+)?/.exec(xforms);
						var X = parseInt(parts[1])+dx, Y = parseInt(parts[2])+dy;
						if (isNaN(Y)) Y = dy;
						label.attr('transform','translate('+X+','+Y+')');
					}            
					
					var cl_path = $('#' + edge.id).find('path').attr('class');
					var cl_marker = $('#' + edge.id).find('marker').attr('class');
					
					d3.select('#' + edge.id + ' defs *').remove();
					arrowhead = arrows[edge.arrowhead];
					arrowhead(d3.select('#' + edge.id + ' defs'), edge.arrowheadId, edge, "arrowhead");
					
					$('#' + edge.id).find('path').attr('class',cl_path);
					$('#' + edge.id).find('marker').attr('class',cl_marker);
				}
			});
			
		})
		.on("dragend",function(d){
			var selectedNode = g.node(d);
			setTimeout(function(){
				$('#'+selectedNode.id).data('drag','N');
			},300);
			
		});
		
		nodeDrag.call(svg.selectAll("g.node"));
	}
	

	function g_hasNode(k){
		return mNode.containsKey(k);
	}
	function g_hasEdge(s,t){
		return mEdge.containsKey(s+'-'+t);
	}
	function g_setParent(k,v){
		mParent.put(k,v);
	}
	function g_setNode(k,o){
		mNode.put(k,o);
	}
	function g_setEdge(s,t,l){
		mEdge.put( s+'-'+t, { id:s+'-'+t,label: l, lineInterpolate:'basis',s:s,t:t } );
	}
	function g_sets(){
		g.edges().forEach(function(v) {
			if(!mEdge.containsKey(g.edge(v).id)) g.removeEdge(v);
		});
		g.nodes().forEach(function(v) {
			if(!mNode.containsKey(g.node(v).id)) g.removeNode(v);
		});
		
		var nodes = mNode.keys();
		for(var i=0;i<nodes.length;i++){
			g.setNode(nodes[i], mNode.get(nodes[i]));
		}
		var parents = mParent.keys();
		for(var i=0;i<parents.length;i++){
			g.setParent(parents[i], mParent.get(parents[i]));
		}
		var edges = mEdge.keys();
		for(var i=0;i<edges.length;i++){
			g.setEdge( mEdge.get(edges[i]).s, mEdge.get(edges[i]).t, mEdge.get(edges[i]) );
		}
		
	}
	
	function gRender(){
		for(var i=0;i<aGrpEdge.length;i++){
			var gs = mGrpEdgeV.get('__gs'+aGrpEdge[i].s.replace('__g',''));
			var gt = mGrpEdgeV.get('__gt'+aGrpEdge[i].t.replace('__g',''));
			var _gs = mGrpEdgeV.get('___gs'+aGrpEdge[i].s.replace('__g',''));
			var _gt = mGrpEdgeV.get('___gt'+aGrpEdge[i].t.replace('__g',''));
			if(gs !=null && gs.length>0 && gt !=null && gt.length>0 && _gs==_gt){
				for(var j=0;j<gs.length;j++){
					var v_in_job_id = gs[j];
					
					for(var k=0;k<gt.length;k++){
						var v_job_id = gt[k];
						g_setEdge(v_in_job_id,v_job_id,'');
					}
				}
			}
		}
		
		g_sets();
		
		$( "#btn_pdf" ).hide();
		$('#ly_svg g').empty();
		
		g.nodes().forEach(function(v) {
			var node = g.node(v);
			node.rx = node.ry = 5;
			
			$('#ly_svg').data(node.id,node);
			
			if($('#node_cnt_'+node.job_status_to).length>0 ) $('#node_cnt_'+node.job_status_to).html(parseInt($('#node_cnt_'+node.job_status_to).html(),10)+1);
		});
		g.edges().forEach(function(v) {
			var edge = g.edge(v);
			
			$('#ly_svg').data(edge.id,edge);
		});
		render(svg_g, g);
		
		svg.selectAll("g.edgeLabel g").attr("id", function (e) {
			return 'L_'+e.v + "-" + e.w;
		});
		dragEvent();
		
		var box = svg.node().getBBox();
		var svg_w = $('#ly_svg_wrap').width();
		var svg_h = $('#ly_svg_wrap').height();
		if(svg_w<box.width) svg_w = box.width;
		if(svg_h<box.height) svg_h = box.height;
		$('#ly_svg').attr('width',(svg_w+box.x+20)+'px').attr('height',(svg_h+box.y+20)+'px');
		
		
		initNodeStyle();
		initEdgeStyle();
		initEvt();
		
		if($('#g_job_id').val()!='') searchNode($('#g_job_id').val());
		
		if(g.nodes().length>0) $( "#btn_pdf" ).show();
		
		for(var i=0;i<aGrpEdge.length;i++){
			gRender_grp(aGrpEdge[i]);
		}
		
	}
	
	function gRender_grp(jObj){
		var gNode_s = $('#ly_svg').data(jObj.s);
		var gNode_t = $('#ly_svg').data(jObj.t);
		svg_g.append("defs").append("marker").attr("id", "__a"+jObj.s+jObj.t)
			.attr("refX", 9)
			.attr("refY", 5)
			.attr("viewBox", '0 0 10 10')
			.attr("markerUnits", "strokeWidth")
			.attr("markerWidth", 6)
			.attr("markerHeight", 4)
			.attr("orient","auto")
			.append("path").attr("d", 'M 0 0 L 10 5 L 0 10 z').attr("fill", "#4374D9").attr("fill-opacity",".5");
		
		//var ddd = d3.svg.diagonal();
		//ddd.source({"x":gNode_s.x+(svg.select("#"+gNode_s.id+" rect").attr('width')/2), "y":gNode_s.y})
		//ddd.target({"x":gNode_t.x-(svg.select("#"+gNode_t.id+" rect").attr('width')/2), "y":gNode_t.y});
		
		var lineData = [];
		//if(gNode_s.y<gNode_t.y){
			lineData.push({"y":gNode_s.y+( svg.select("#"+gNode_s.id+" rect").attr('height')/2 ), "x":gNode_s.x-3});
			lineData.push({"y":gNode_t.y-(svg.select("#"+gNode_t.id+" rect").attr('height')/2), "x":gNode_t.x-3});
		//}else{
		//	lineData.push({"y":gNode_s.y-( svg.select("#"+gNode_s.id+" rect").attr('height')/2 ), "x":gNode_s.x+3});
		//	lineData.push({"y":gNode_t.y+(svg.select("#"+gNode_t.id+" rect").attr('height')/2), "x":gNode_t.x+3});
		//}
		var lineFunc = d3.svg.line().x(function(d) { return d.x; }).y(function(d) { return d.y; }).interpolate('basis');
		
		svg_g.append("path").attr('id',"__p"+jObj.s+jObj.t).attr("marker-end", "url(#__a"+jObj.s+jObj.t+")")
			.attr("fill-opacity","0").attr("stroke-opacity",".18").attr("stroke", "#4374D9").attr("stroke-width", "3px")
			.attr("d", lineFunc(lineData));
		
		var lineText = jObj.in_job_grp;
		if(jObj.in_cmd_node!=jObj.cmd_node) lineText+='('+jObj.in_cmd_node+')';
		
		if(jObj.or_grp!='') lineText += '-'+jObj.or_grp;
		svg_g.append('text').attr("dy",'-.5em')
			.append("textPath").style("text-anchor","end").attr("xlink:href", "#__p"+jObj.s+jObj.t).attr("startOffset","95%")
			.text(lineText);
		
		//console.log(svg_g.html());
	}
	
	function initNodeStyle(){
		$('g.node').each(function(i){
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			nodeObj.find('rect').attr('class','rect_default');
			nodeObj.find('rect').css({'fill':'url(#tag_'+node.job_status_to+')'});
			
			if(node.job_status=='NONE' && nodeId.indexOf('__g')==0 ){
				nodeObj.data("node_desc","No Jobs Found. [This is Group.]");
				return true;
			}
			
			if(node.job_status=='NONE'){
				nodeObj.find('rect').css({'stroke-dasharray':'7,5'});
				nodeObj.data("node_desc","No Jobs Found.");
				
				if(node.is_ctmcond_yn=='Y') nodeObj.find('rect').css({'stroke-dasharray':'none'});
				
				return true;
			}
			
			if(node.hold_yn=='Y') nodeObj.find('rect').css({'stroke-dasharray':'7,5'});
			
			if( node.time_over=='Y' ){
				nodeObj.find('rect').attr('class','rect_warn');
			}
			
			var node_desc = "";
			node_desc += "<div style='font-weight:bold;' >[ "+node.job_id+" ] "+node.job_nm+"</div>";
			node_desc += "<div style='margin:5px 0px 3px 0px;height:0px;border-top:2px solid #FFA873;' ></div>";
			
			node_desc += "<div id='node_desc_m' style='display:none;'><textarea id='job_memo_t' wrap='off' class='ime_readonly' ></textarea></div>";
			node_desc += "<div id='node_desc_i' >";
			node_desc += "<div style='float:left;width:80px;' >상태";
			if(node.hold_yn=='Y') node_desc += " [ <span style='color:#DE4F4F;'>Hold</span> ] ";
			node_desc += "</div>";
			node_desc += "<div style='float:left;width:110px;' >"+node.job_status_nm_c+"</div>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >작업그룹</div>";
			node_desc += "<span >"+node.job_grp+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >등급</div>";
			node_desc += "<span >"+node.job_class+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >작업구분</div>";
			node_desc += "<span >"+node.job_gb_nm+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >작업서버</div>";
			node_desc += "<span >"+node.cmd_node+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >실행계정</div>";
			node_desc += "<span >"+node.cmd_owner+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >실행명령어</div>";
			node_desc += "<span >"+node.cmd+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >Cyclic</div>";
			node_desc += "<span >"+node.cyclic_info+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >선행작업수</div>";
			node_desc += "<span >"+node.in_job_cnt+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >시작시간</div>";
			node_desc += "<span >"+( (node.sched_time!='')? node.sched_time:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >시작제한시간</div>";
			node_desc += "<span >"+( (node.sched_time_to!='')? node.sched_time_to:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >시작한계시간</div>";
			node_desc += "<span >"+( (node.crs_time!='')? node.crs_time:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >종료한계시간</div>";
			node_desc += "<span >"+( (node.cri_time!='')? node.cri_time:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >수행한계시간</div>";
			node_desc += "<span >"+( (node.max_time!='')? node.max_time:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >RunCnt</div>";
			node_desc += "<span >"+node.run_cnt+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >평균수행</div>";
			node_desc += "<span >"+( (node.avg_sec_nm!='')? node.avg_sec_nm:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >시작일시</div>";
			node_desc += "<span >"+( (node.start_date!='')? node.start_date:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >종료일시</div>";
			node_desc += "<span >"+( (node.end_date!='')? node.end_date:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "<div style='float:left;width:80px;' >경과시간</div>";
			node_desc += "<span >"+( (node.elapsed_time!='')? node.elapsed_time:'--' )+"</span>";
			node_desc += "<div style='clear:both;' />";
			if(node.ctm_cond_nm!=''){
				node_desc += "<div style='float:left;width:80px;' >CTM-Cond</div>";
				node_desc += "<span >"+node.ctm_cond_nm+" ("+( (node.ctm_cond_date!='')? node.ctm_cond_date:'--' )+")</span>";
				node_desc += "<div style='clear:both;' />";
			}
			node_desc += "<div style='float:left;width:80px;' >그룹</div>";
			node_desc += "<span >"+node.group_nm+"</span>";
			node_desc += "<div style='clear:both;' />";
			node_desc += "</div>";
			
			node_desc += "<div style='margin:10px 0px 3px 0px;height:0px;border-top:2px solid #CFCFCF;' ></div>";
			node_desc += "<div style='font-weight:bold;text-align:right;color:#E1E1E1;' ><div style='float:left'><a href='#' id='icon_memo' title='Memo' ><img src='<%=sContextPath %>/imgs/icon_j/icon_lnb11.png' style='width:22px;height:16px;' ></img></a></div>"+node.job_work_nm+"</div>";
			
			node_desc += "</div>";
			nodeObj.data("node_desc",node_desc);
		});
		
	}	
	function initEdgeStyle(){
		$('g.edgePath').each(function(){
			var edgeObj = $(this);
			var edgeId = edgeObj.attr('id');
			var edge = $('#ly_svg').data(edgeId);
			
			edgeObj.find('path').attr('class','edge_default');
			edgeObj.find('marker').attr('class','marker_default');
			
			var node = $('#ly_svg').data(edge.s);
			if(node.job_status == '03'){
				edgeObj.find('path').attr('class','edge_default_e');
				edgeObj.find('marker').attr('class','marker_default_e');
			}else if(node.job_status == '04'){
				edgeObj.find('path').attr('class','edge_default_s');
				edgeObj.find('marker').attr('class','marker_default_s');
			}else{
				edgeObj.find('path').attr('class','edge_dash_default');
			}
			
			if(edge.label==''){
				edgeObj.find('path').attr('class','edge_none');
				edgeObj.find('marker').attr('class','marker_none');
			}
			
			if(node.is_ctmcond_yn=='Y'){
				edgeObj.find('path').attr('class','edge_default_s');
				edgeObj.find('marker').attr('class','marker_default_s');
			}
			
		});
		
		
	}	
	
	function initEvt(){
		$('g.node').unbind('click').bind("click",function(e){
			if ($(this).data('drag')=='Y') return false;
			
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			if(node.job_status=='NONE') return false;
			
			//initNodeStyle();
			//nodeObj.find('rect').attr('class','rect_sel');
			$('#g_job_id').val(nodeId);
			searchNode($('#g_job_id').val());
			
			setTimeout(function(){
				$( "#node_desc" ).html(nodeObj.data('node_desc'));
				
				if(e.pageX > $('#ly_svg_wrap').width()-200){
					$( "#ly_node_desc" ).css({ opacity: 0.9 }).menu({disabled:true}).show().position({my: "left+10px top+10px",at: "left top",of: $('#ly_svg_wrap'),collision: "fit" });
				}else{
					$( "#ly_node_desc" ).css({ opacity: 0.9 }).menu({disabled:true}).show().position({my: "right-25px top+10px",at: "right top",of: $('#ly_svg_wrap'),collision: "fit" });
				}
				
				initIme();
				$("#icon_memo").unbind('click').click(function() {
					if( $('#node_desc_i').is(":visible") ){
						$('#job_memo_t').height($('#node_desc_i').height()-4).width($('#node_desc_i').width()-5);
						$('#node_desc_m').show();
						$('#node_desc_i').hide();
						
						var xhr = new XHRHandler('<%=sContextPath %>/common.do?c=cData&itemGb=jobMemo&job_id='+node.job_id+'&ver_seq='+node.ver_seq, null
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
										
										var job_memo = '';
										if(items.attr('cnt')=='0'){
										}else{
											items.find('item').each(function(i){
												job_memo = $(this).find('job_memo').text();
											});
										}
										
										$('#job_memo_t').val(toHtmlV(job_memo));
									});
									
								}
						, null ).sendRequest();
						
						var bChk = true;
						<%
						if( !"99".equals(SS_USER_GB) ) out.println("if( '"+SS_GROUP_CD+"'!= node.group_cd ) bChk = false;");
						%>
						if(bChk){
							$("#job_memo_t").removeClass('ime_readonly').attr("readonly",false).unbind('keydown').unbind('blur').blur(function() {
								$('#hid_inputs').empty();
								$('#hid_inputs').append("<input type='hidden' name='job_id' value='"+node.job_id+"' />");
								$('#hid_inputs').append("<input type='hidden' name='ver_seq' value='"+node.ver_seq+"' />");
								$('#hid_inputs').append("<input type='hidden' id='job_memo' name='job_memo'  />");
								$('#job_memo').val($('#job_memo_t').val());
								
								var f = document.f_1;
								
								f.target = prcFrameId;
								f.action = "<%=sContextPath %>/works.do?c=c1101_memo&flag=udt_info"; 
								f.submit();
							});
						}
						
					}else{
						$('#node_desc_m').hide();
						$('#node_desc_i').show();
					}
				});
			},50);
			
		});
		
		$('g.node').unbind('dblclick').bind("dblclick",function(e){
			e.preventDefault();
			
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			<%
				if ( wBean!=null && "IPL".equals(s_job_kind) && ( "99".equals(SS_USER_GB)||( wBean!=null && SS_GROUP_CD.equals(wBean.getGroup_cd()) ) ) ) {
					if ( s_ex.equals("") ) {
			%>
						if(nodeId.indexOf('__g')==0){
							if(plan_start_yn=='Y'){
								alert('프로젝트가 진행중입니다.');
								return false;
							}
							if(confirm('그룹 및 그룹에 속한 작업을 삭제(*실행중인 작업 제외)합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')){
								var order_ymd = $( "#btn_plan_rerun" ).data('order_ymd');
								
								var flag = 'grp_del';
								var url = "<%=sContextPath %>/works.do?c=c1301_act&order_ymd="+order_ymd+"&flag="+flag+"&job_kind=<%=s_job_kind %>&plan=<%=s_job_work %>";
								url+=('&cmd_node='+node.cmd_node);
								url+=('&job_grp='+node.job_grp);
									
								$('#hid_inputs').empty();
								
								var f = document.f_1;
								
								try{viewProgBar(true);}catch(e){}
								f.target = prcFrameId;
								f.action = url; 
								f.submit();
							}
						}
			<%
					}
				}
			%>
			
			if(node.job_work_nm == 'CTM') return false;
			if(node.job_status=='NONE') return false;
			
			$('#f_tmp',top.document).empty();
			$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd' />");
			$('#f_tmp',top.document).append("<input type='hidden' id='job_id' name='job_id'  />");
			
			$('#s_order_ymd',top.document).val(node.order_ymd);
			$('#job_id',top.document).val(node.job_id);
			
			$('#f_tmp',top.document).append("<input type='hidden' id='s_job_kind' name='s_job_kind' />");
			$('#s_job_kind',top.document).val('<%=s_job_kind %>');
			top.popActJobS();
			
		});
		$('g.node').unbind('contextmenu').bind("contextmenu",function(e){
			e.preventDefault();
			if ($(this).data('drag')=='Y') return false;
			
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			if(node.job_status=='NONE') return false;
			
			if( nodeObj.find('rect').attr('class')!= 'rect_sel' ) return false;
			
			$('#f_tmp',top.document).empty();
			
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				initEdgeStyle();
				viewInCondEdge(node.id);
				viewOutCondEdge(node.id);
			});
			$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
				initEdgeStyle();
				viewInCondEdge(node.id);
			});
			$('#contextMenu_01_03').removeClass('ui-state-disabled').unbind('click').click(function(){
				initEdgeStyle();
				viewOutCondEdge(node.id);
			});
			
			$('#contextMenu_01_04').removeClass('ui-state-disabled').unbind('click').click(function(){
				$('#f_tmp',top.document).empty();
				$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd' style='display:none;' />");
				$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
				
				$('#s_order_ymd',top.document).val(node.order_ymd);
				$('#s_job_ids',top.document).val(node.job_id);
				
				top.popActJobM();
			});
			
			$('#contextMenu_01_05').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popActJobLog(node.order_ymd,node.job_id);
			});
			$('#contextMenu_01_06').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popActJobHis(node.job_id);
			});
			$('#contextMenu_01_07').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popActJobSysout(node.order_ymd,node.job_id,node.run_cnt,node.job_gb,node.cmd_node);
			});
			
			//act
			var bChk = true;
			$('#contextMenu_01_11,#contextMenu_01_12,#contextMenu_01_13,#contextMenu_01_14,#contextMenu_01_15,#contextMenu_01_16,#contextMenu_01_17,#contextMenu_01_18,#contextMenu_01_19').addClass('ui-state-disabled').unbind('click');
			
			// MAX WAIT보다 작은 작업은 상태 변경 불가 처리. (2020.04.17. 강명준)
			if ( node.remain_max_wait < 0 ) {
// 				alert("해당 작업은 MAX WAIT을 초과하였습니다.");
// 				return;
				bChk = false;
			}
			<%
				if( !"99".equals(SS_USER_GB) ) {
// 					out.print("if( '"+SS_GROUP_CD+"' != node.group_cd && '"+SS_GROUP_CD+"' != '"+wBean.getGroup_cd() + "' ) bChk = false;");
					out.print("if( '"+SS_GROUP_CD+"' != node.group_cd ) bChk = false;");
				}
				//if(!"99".equals(SS_USER_GB)) out.println("if( '"+SS_USER_CD+"'!=node.user_cd && '"+SS_USER_CD+"'!=node.user_cd_1 && '"+SS_USER_CD+"'!=node.user_cd_2 && '"+SS_USER_CD+"'!=node.user_cd_3 ) bChk = false;");
			%>
			
			if(node.job_status == '99' 
					//|| node.job_work!='<%=s_job_work %>'
					) bChk = false;
			
			if(bChk){
					
				if(node.confirm_yn=='Y'){
					<%if(CommonUtil.isForceConfirmAuth()){%>
					$('#contextMenu_01_11').removeClass('ui-state-disabled').unbind('click').click(function(){
						$('#hid_inputs').empty();
						$('#hid_inputs').append("<input type='text' name='order_ymd' value='"+node.order_ymd+"' />");
						$('#hid_inputs').append("<input type='text' name='job_id' value='"+node.job_id+"' />");
						$('#hid_inputs').append("<input type='text' name='c_cd' value='"+node.job_work+"' />");
						
						if(confirm('[Confirm] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_confirm');
					});
					<%}%>
				}
				if(node.hold_yn!='Y' ){
					$('#contextMenu_01_12').removeClass('ui-state-disabled').unbind('click').click(function(){
						$('#hid_inputs').empty();
						$('#hid_inputs').append("<input type='text' name='order_ymd' value='"+node.order_ymd+"' />");
						$('#hid_inputs').append("<input type='text' name='job_id' value='"+node.job_id+"' />");
						$('#hid_inputs').append("<input type='text' name='c_cd' value='"+node.job_work+"' />");
						
						if(confirm('[Hold] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_hold');
					});
				}
				if(node.hold_yn=='Y' ){
					$('#contextMenu_01_13').removeClass('ui-state-disabled').unbind('click').click(function(){
						$('#hid_inputs').empty();
						$('#hid_inputs').append("<input type='text' name='order_ymd' value='"+node.order_ymd+"' />");
						$('#hid_inputs').append("<input type='text' name='job_id' value='"+node.job_id+"' />");
						$('#hid_inputs').append("<input type='text' name='c_cd' value='"+node.job_work+"' />");
						
						if(confirm('[Free] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_free');
					});
				}
				if(node.hold_yn=='Y' 
						//&& (node.job_status=="01"||node.job_status=="SB"||node.job_status=="03") 
						){
					$('#contextMenu_01_15').removeClass('ui-state-disabled').unbind('click').click(function(){
						$('#hid_inputs').empty();
						$('#hid_inputs').append("<input type='text' name='order_ymd' value='"+node.order_ymd+"' />");
						$('#hid_inputs').append("<input type='text' name='job_id' value='"+node.job_id+"' />");
						$('#hid_inputs').append("<input type='text' name='c_cd' value='"+node.job_work+"' />");
						
						<%if( !("99".equals(SS_USER_GB) && "Y".equals(CommonUtil.getMessage("ERA.A.ACT_YN"))) 
								&& "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ACT_YN")) && CommonUtil.toArrayList(CommonUtil.getMessage("JOB.APPROVAL_ACT_YN.GB").split(",")).contains(s_job_kind) ){%>
						popJobAct('job_fok', 'ForceOK', node.order_ymd);
						<%}else{%>
						if(confirm('[ForceOK] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_fok');
						<%}%>
						
					});
				}
				if(node.hold_yn=='Y' && !(node.job_status=="RO"||node.job_status=="KL"||node.job_status=="SB"||node.job_status=="02") ){
					$('#contextMenu_01_14').removeClass('ui-state-disabled').unbind('click').click(function(){
						$('#hid_inputs').empty();
						$('#hid_inputs').append("<input type='text' name='order_ymd' value='"+node.order_ymd+"' />");
						$('#hid_inputs').append("<input type='text' name='job_id' value='"+node.job_id+"' />");
						$('#hid_inputs').append("<input type='text' name='c_cd' value='"+node.job_work+"' />");
						
						
						<%if( !("99".equals(SS_USER_GB) && "Y".equals(CommonUtil.getMessage("ERA.A.ACT_YN"))) 
								&& "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ACT_YN")) && CommonUtil.toArrayList(CommonUtil.getMessage("JOB.APPROVAL_ACT_YN.GB").split(",")).contains(s_job_kind) ){%>
						popJobAct('job_del', 'Delete', node.order_ymd);
						<%}else{%>
						if(confirm('[Delete] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_del');
						<%}%>
					});
				}
				if(node.confirm_yn!='Y' && node.job_status=='01' ){
					$('#contextMenu_01_16').removeClass('ui-state-disabled').unbind('click').click(function(){
						$('#hid_inputs').empty();
						$('#hid_inputs').append("<input type='text' name='order_ymd' value='"+node.order_ymd+"' />");
						$('#hid_inputs').append("<input type='text' name='job_id' value='"+node.job_id+"' />");
						$('#hid_inputs').append("<input type='text' name='c_cd' value='"+node.job_work+"' />");
						
						if(confirm('[ByPass] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_bypass');
					});
				}
				if(node.job_status=='03'||node.job_status=='04' ){
					$('#contextMenu_01_17').removeClass('ui-state-disabled').unbind('click').click(function(){
						$('#hid_inputs').empty();
						$('#hid_inputs').append("<input type='text' name='order_ymd' value='"+node.order_ymd+"' />");
						$('#hid_inputs').append("<input type='text' name='job_id' value='"+node.job_id+"' />");
						$('#hid_inputs').append("<input type='text' name='c_cd' value='"+node.job_work+"' />");
						
						<%if( !("99".equals(SS_USER_GB) && "Y".equals(CommonUtil.getMessage("ERA.A.ACT_YN"))) 
								&& "Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ACT_YN")) && CommonUtil.toArrayList(CommonUtil.getMessage("JOB.APPROVAL_ACT_YN.GB").split(",")).contains(s_job_kind) ){%>
						popJobAct('job_rerun', 'ReRun', node.order_ymd);
						<%}else{%>
						if(confirm('[ReRun] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_rerun');
						<%}%>
						
					});
				}
				if( node.job_status=='02' ){
					$('#contextMenu_01_18').removeClass('ui-state-disabled').unbind('click').click(function(){
						$('#hid_inputs').empty();
						$('#hid_inputs').append("<input type='text' name='order_ymd' value='"+node.order_ymd+"' />");
						$('#hid_inputs').append("<input type='text' name='job_id' value='"+node.job_id+"' />");
						$('#hid_inputs').append("<input type='text' name='c_cd' value='"+node.job_work+"' />");
						
						if(confirm('[Kill] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_kill');
					});
					$('#contextMenu_01_19').removeClass('ui-state-disabled').unbind('click').click(function(){
						$('#hid_inputs').empty();
						$('#hid_inputs').append("<input type='text' name='order_ymd' value='"+node.order_ymd+"' />");
						$('#hid_inputs').append("<input type='text' name='job_id' value='"+node.job_id+"' />");
						$('#hid_inputs').append("<input type='text' name='c_cd' value='"+node.job_work+"' />");
						
						if(confirm('[RunOK] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct('job_rok');
					});
				}
			}
			
			$('#ly_node_desc').hide();
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
			
	}
	

	function searchNode(job_id,gb){
		var iChk = 0;
		$('g.node').each(function(i){
			var nodeObj = $(this);
			var nodeId = nodeObj.attr('id');
			var node = $('#ly_svg').data(nodeId);
			
			if(node.job_status=='NONE') return true;
			
			if(node.id == job_id){
				initNodeStyle();
				nodeObj.find('rect').attr('class','rect_sel');
				
				//initEdgeStyle();
				//viewInCondEdge(node.id);
				//viewOutCondEdge(node.id);
				
				iChk++;
				
				if(gb!=null && gb==0){
					var box = svg.node().getBBox();
					if($('#ly_svg_wrap').width()<(node.x+box.x)){
						$('#ly_svg_wrap').animate({scrollLeft:(node.x*zoom.scale())-($('#ly_svg_wrap').width()*($('#ly_svg_wrap').width()/(box.width+box.x)))-(180*zoom.scale())+box.x}, '500');
					}
					if($('#ly_svg_wrap').height()<(node.y+box.y)){
						$('#ly_svg_wrap').animate({scrollTop:(node.y*zoom.scale())-($('#ly_svg_wrap').height()*($('#ly_svg_wrap').height()/(box.height+box.y)))+(70*zoom.scale())+box.y}, '500');
					}
				}
				
				return false;
			}
		});
		
		//if(iChk==0) alert("해당 [작업ID] 그래프에 존재하지 않습니다.[작업ID]을 확인하세요.");
	}	
	
	function viewInCondEdge(job_id){
		$('g.edgePath').each(function(i){
			var edgeObj = $(this);
			var edgeId = edgeObj.attr('id');
			var edge = $('#ly_svg').data(edgeId);
			
			var node = $('#ly_svg').data(edge.s);
			
			if(edge.label=='') return true;
			
			if( edgeObj.find('marker').attr('class')!='marker_cond' ){
				if( edge.t==job_id){
					edgeObj.find('path').attr('class','edge_cond');
					edgeObj.find('marker').attr('class','marker_cond');
					
					if(node.job_status != '04'){
						edgeObj.find('path').attr('class','edge_dash_cond');
					}
					
					viewInCondEdge(edge.s);
				}
			}
		});
	}	
	function viewOutCondEdge(job_id){
		$('g.edgePath').each(function(i){
			var edgeObj = $(this);
			var edgeId = edgeObj.attr('id');
			var edge = $('#ly_svg').data(edgeId);
			
			var node = $('#ly_svg').data(edge.s);
			
			if(edge.label=='') return true;
			
			if( edgeObj.find('marker').attr('class')!='marker_cond' ){
				if( edge.s==job_id){
					edgeObj.find('path').attr('class','edge_cond');
					edgeObj.find('marker').attr('class','marker_cond');
					
					if(node.job_status != '04'){
						edgeObj.find('path').attr('class','edge_dash_cond');
					}
					
					viewOutCondEdge(edge.t);
				}
			}
		});
	}	
	
	var mParent = new Map();
	var mNode = new Map();
	var mEdge = new Map();
	
	var mJob = new Map();
	var aGrpEdge = [];
	var mGrpEdgeV = new Map();
	var plan_start_yn = '';
	function getActJobList(){
		try{viewProgBar(true);}catch(e){}
		
		$('.cl_node_cnt').each(function(){ $(this).html(0); });
		
		$( "#btn_grp_rerun,#btn_grp_hold,#btn_grp_free" ).hide();
		$( "#btn_start_y,#btn_start_n,#btn_plan_rerun" ).hide();
		
		mParent.clear();
		mNode.clear();
		mEdge.clear();
		//gRemoveAll();
		mJob.clear();
		aGrpEdge.length=0;
		mGrpEdgeV.clear();
		$('#s_job_ids').val('');
		$('#ly_title_p').html('');
		
		<%
			if ( wBean!=null && ("IPL".equals(s_job_kind) && s_ex.equals("")) ) {
		%>
				var url = '<%=sContextPath %>/common.do?c=cData&itemGb=planActLkList&s_plan=<%=s_job_work %>';
				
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
									
									plan_start_yn = '';
									$.each(rowsObj,function(idx,data){
										var cmd_node = rowsObj[idx].cmd_node;
										var job_grp = rowsObj[idx].job_grp;
										
										var in_cmd_node = rowsObj[idx].in_cmd_node;
										var in_job_grp = rowsObj[idx].in_job_grp;
										
										if(in_cmd_node=='-'){
											if( !g_hasNode('_s'+cmd_node) ){
												g_setNode('_s'+cmd_node,{label:cmd_node,clusterLabelPos:'top',_h:20});	
													
											}
											if( !g_hasNode('_g'+cmd_node+job_grp) ){
												g_setNode('_g'+cmd_node+job_grp,{label:'',clusterLabelPos:'top',style:'stroke:#4374D9;stroke-opacity:.7;stroke-width:3.0px;'});	
												g_setParent('_g'+cmd_node+job_grp, '_s'+cmd_node);
													
												g_setNode('__g'+cmd_node+job_grp,{id:'__g'+cmd_node+job_grp,cmd_node:cmd_node,job_grp:job_grp,label:job_grp,job_status:'NONE',job_status_to:'NONE'});	
												g_setParent('__g'+cmd_node+job_grp, '_g'+cmd_node+job_grp);
												
												mGrpEdgeV.put('__gs'+cmd_node+job_grp,[]);
												mGrpEdgeV.put('__gt'+cmd_node+job_grp,[]);
											}
										}
										
										plan_start_yn = rowsObj[idx].start_yn;
									});	
									if(plan_start_yn=='N') $('#ly_title_p').html(' - 대기중');
									else if(plan_start_yn=='Y') $('#ly_title_p').html(' - 진행중');
									
									$.each(rowsObj,function(idx,data){
										var cmd_node = rowsObj[idx].cmd_node;
										var job_grp = rowsObj[idx].job_grp;
										
										var in_cmd_node = rowsObj[idx].in_cmd_node;
										var in_job_grp = rowsObj[idx].in_job_grp;
										var or_grp = rowsObj[idx].or_grp;
										
										if(in_cmd_node!='-' && g_hasNode('__g'+in_cmd_node+in_job_grp) && g_hasNode('__g'+cmd_node+job_grp) ){
											//g_setEdge('__g'+in_cmd_node+in_job_grp, '__g'+cmd_node+job_grp, or_grp);
											aGrpEdge.push( {s:'__g'+in_cmd_node+in_job_grp
															, t:'__g'+cmd_node+job_grp
															, or_grp:or_grp
															, cmd_node:cmd_node
															, job_grp:job_grp
															, in_cmd_node:in_cmd_node
															, in_job_grp:in_job_grp
															} );
										}	
									});	
								}
								
							});
							_getActJobList();
						}
				, null );
				
				xhr.sendRequest();
		<%
			} else {
		%>
				_getActJobList();
		<%
			}
		%>
	}
	
	var aCmdNode = [];
	var aJobGrp = [];
	function _getActJobList(){
		//aCmdNode.length=0;
		//aJobGrp.length=0;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobList';
		
		// List에서 s_del_yn값을 받아오기 때문에 주석처리
		//if(!$('#chk_del').is(":checked")) url += '&s_del_yn=N';
		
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
						
						var _rowsObj = new Array();
						var rowsObj = new Array();
						if(items.attr('cnt')=='0'){
						}else{
							_rowsObj = $.parseJSON($(this).find('json').text());
							
							<%
								if ( wBean!=null && !"IPL".equals(s_job_kind) && CommonUtil.toArrayList(CommonUtil.getMessage("JOB.GRP_ACT.KIND").split(",")).contains(s_job_kind) && ( "99".equals(SS_USER_GB)||SS_GROUP_CD.equals(wBean.getGroup_cd()) ) ) {
							%>
									$( "#btn_grp_rerun" ).data('order_ymd',trim($('#s_order_ymd').val()));
									$( "#btn_grp_rerun" ).data('job_grp',trim($('#s_job_grp').val()));
									$( "#btn_grp_rerun" ).data('cmd_node',trim($('#s_cmd_node').val()));
									
									$( "#btn_grp_rerun,#btn_grp_hold,#btn_grp_free" ).show();
							<%
								} else if ( wBean!=null && "IPL".equals(s_job_kind) && ( "99".equals(SS_USER_GB)||SS_GROUP_CD.equals(wBean.getGroup_cd()) ) ) {
									if ( s_ex.equals("") ) {
							%>
										$( "#btn_plan_rerun" ).data('order_ymd',trim($('#s_order_ymd').val()));
										$( "#btn_plan_rerun" ).data('job_grp',trim($('#s_job_grp').val()));
										$( "#btn_plan_rerun" ).data('cmd_node',trim($('#s_cmd_node').val()));
										
										$( "#btn_start_y,#btn_start_n,#btn_plan_rerun" ).show();
							<%
									}
								}
							%>
						}
						
						$.each(_rowsObj,function(idx,data){
							if(_rowsObj[idx].out_job_cnt=='0') rowsObj.push(_rowsObj[idx]);
						});
						$.each(_rowsObj,function(idx,data){
							if(_rowsObj[idx].out_job_cnt!='0') rowsObj.push(_rowsObj[idx]);
						});
						
						$.each(rowsObj,function(idx,data){
							var job_id = rowsObj[idx].job_id;
							var job_nm = toHtmlV(rowsObj[idx].job_nm);
							
							var cmd_node = rowsObj[idx].cmd_node;
							var job_work = rowsObj[idx].job_work;
							var job_grp = rowsObj[idx].job_grp;
							
							var start_date = rowsObj[idx].start_date;
							var end_date = rowsObj[idx].end_date;
							var expect_date = rowsObj[idx].expect_date;
							var elapsed_time = rowsObj[idx].elapsed_time;
							
							var ctm_cond_nm = rowsObj[idx].ctm_cond_nm;
							
							<% 
								if ( wBean!=null && "IPL".equals(s_job_kind) ) {
									if ( s_ex.equals("") ) {
							%>
										if( !g_hasNode('_s'+cmd_node) ){
											g_setNode('_s'+cmd_node,{label:cmd_node,clusterLabelPos:'top',_h:20});	
											
										}
										if( !g_hasNode('_g'+cmd_node+job_grp) ){
											g_setNode('_g'+cmd_node+job_grp,{label:'',clusterLabelPos:'top'});	
											g_setParent('_g'+cmd_node+job_grp, '_s'+cmd_node);
											
											g_setNode('__g'+cmd_node+job_grp,{id:'__g'+cmd_node+job_grp,cmd_node:cmd_node,job_grp:job_grp,label:job_grp,job_status:'NONE',job_status_to:'NONE'});	
											g_setParent('__g'+cmd_node+job_grp, '_g'+cmd_node+job_grp);
										}
										
										if(mGrpEdgeV.containsKey('__gs'+cmd_node+job_grp)){
											mGrpEdgeV.get('__gs'+cmd_node+job_grp).push(job_id);
											mGrpEdgeV.get('__gt'+cmd_node+job_grp).push(job_id);
											mGrpEdgeV.put('___gs'+cmd_node+job_grp,cmd_node);
											mGrpEdgeV.put('___gt'+cmd_node+job_grp,cmd_node);
											mGrpEdgeV.put(job_id,cmd_node+job_grp);
										}
							<%
									}
								}
							%>
							
							rowsObj[idx].id=job_id;
							<%if( wBean!=null ){%>
							rowsObj[idx].label='['+job_grp+']'+' '+cmd_node+'\n'+job_id+'\n'+job_nm;
							<%}else{%>
							rowsObj[idx].label='['+job_work+']'+'['+job_grp+'] '+cmd_node+'\n'+job_id+'\n'+job_nm;
							<%}%>
							rowsObj[idx].width=180;
							rowsObj[idx].height=70;
							rowsObj[idx].align='left';
							rowsObj[idx].pad_l=50;
							rowsObj[idx].valign='top';
							
							var sTmp = '\n──────────────\n';
							if(end_date != '' ) sTmp += '[E] '+end_date+' ['+elapsed_time+']';
							else if(start_date != '' ) sTmp += '[S] '+start_date+' ['+elapsed_time+']';
							else if(expect_date != '' ) sTmp += '[X] '+expect_date;
							else sTmp += '[X] Unknown Time';
							rowsObj[idx].label = rowsObj[idx].label+sTmp;
							
							if(trim(ctm_cond_nm)!=''){
								if(ctm_cond_nm.indexOf("title=\"") > -1) {
									ctm_cond_nm = ctm_cond_nm.substring(ctm_cond_nm.indexOf("title=\"")+"title=\"".length, ctm_cond_nm.indexOf("\" >"));
								}
								rowsObj[idx].height=80;
								sTmp = '\n[CTM] '+ctm_cond_nm;
								rowsObj[idx].label = rowsObj[idx].label+sTmp;
							}
							
							g_setNode(job_id,rowsObj[idx]);	
							
							<%
								if ( wBean!=null && "IPL".equals(s_job_kind) ) {
									if ( s_ex.equals("") ) {
							%>
										g_setParent(job_id, '_g'+cmd_node+job_grp);
							<%
									}
								}
							%>
							
							if(aCmdNode.indexOf(cmd_node)<0) aCmdNode.push(cmd_node);
							if(aJobGrp.indexOf(job_grp)<0) aJobGrp.push(job_grp);
						});
						
						var sOpt = "";
						var sOpt_s = "";
						if($('#s_cmd_node option').length<2){
							sOpt = "<option value=''>:: 작업서버전체 ::</option>";
							sOpt_s = '';
							
							setArrSort(aCmdNode);
							for(var i=0;i<aCmdNode.length;i++){
								sOpt += "<option value='"+aCmdNode[i]+"'>"+aCmdNode[i]+"</option>";
								
								if(sOpt_s!='') sOpt_s+=',';
								sOpt_s+=aCmdNode[i];
							}
							$('#s_cmd_node').html(sOpt);
							$('#s_cmd_node_opt').val(sOpt_s);
						}
						if($('#s_job_grp option').length<2){
							sOpt = "<option value=''>:: 작업그룹 ::</option>";
							sOpt_s = '';
							
							setArrSort(aJobGrp);
							for(var i=0;i<aJobGrp.length;i++){
								sOpt += "<option value='"+aJobGrp[i]+"'>"+aJobGrp[i]+"</option>";
								
								if(sOpt_s!='') sOpt_s+=',';
								sOpt_s+=aJobGrp[i];
							}
							$('#s_job_grp').html(sOpt);
							$('#s_job_grp_opt').val(sOpt_s);
						}
						
					});
					
					getActJobLkList();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getActJobLkList(){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobLkList&chk_ctmcond_yn=Y';
		
		// List에서 s_del_yn값을 받아오기 때문에 주석처리
		//if(!$('#chk_del').is(":checked")) url += '&s_del_yn=N';
		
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
							var job_id = rowsObj[idx].job_id;
							var in_job_id = rowsObj[idx].in_job_id;
							var in_ret = rowsObj[idx].in_ret;
							var in_opt_nm = rowsObj[idx].in_opt_nm;
							var in_order = rowsObj[idx].in_order;
							
							var is_ctmcond_yn = rowsObj[idx].is_ctmcond_yn;
							
							if(in_ret=='C'){
// 								var jObj = {};
								
								if(rowsObj[idx].in_job_id_chk == 'Y' ) {
									rowsObj[idx].job_id = rowsObj[idx].in_job_id_nm;
									
									rowsObj[idx].pad_l=50;
									rowsObj[idx].align='left';
									rowsObj[idx].valign='top';
									
									getCtmActJobLkList(rowsObj[idx].in_data_center, rowsObj[idx].in_job_id, rowsObj[idx].in_jobs);
									
								} else {
									rowsObj[idx].job_status = "NONE";
									rowsObj[idx].job_status_to = "NONE";
								}
								
								rowsObj[idx].id=in_job_id;
								rowsObj[idx].label="[CTM]" + rowsObj[idx].in_job_id_nm;
// 								rowsObj[idx].job_status = "NONE";
// 								rowsObj[idx].job_status_to = "NONE";
								rowsObj[idx].width=180;
								rowsObj[idx].height=20;
								rowsObj[idx].is_ctmcond_yn=is_ctmcond_yn;
								
								g_setNode(in_job_id,rowsObj[idx]);
							}else if(!g_hasNode(in_job_id)) mJob.put(in_job_id,'');
							
							var sEdgeLabel = '['+in_ret+'] '+in_opt_nm+'-'+in_order+'';
							if(in_ret=='C') sEdgeLabel+='\n - CTM Cond is '+is_ctmcond_yn+'';
							
							g_setEdge(in_job_id, job_id, sEdgeLabel);
							
							<%
								if ( wBean!=null && "IPL".equals(s_job_kind) ) {
									if ( s_ex.equals("") ) {
							%>
										if(in_ret!='C'){
											if(mGrpEdgeV.containsKey(job_id)){
												var iTmp = mGrpEdgeV.get('__gs'+mGrpEdgeV.get(job_id)).indexOf(in_job_id);
												if(iTmp>-1) mGrpEdgeV.get('__gs'+mGrpEdgeV.get(job_id)).splice(iTmp,1);
												iTmp = mGrpEdgeV.get('__gt'+mGrpEdgeV.get(job_id)).indexOf(job_id);
												if(iTmp>-1) mGrpEdgeV.get('__gt'+mGrpEdgeV.get(job_id)).splice(iTmp,1);
											}
										}
							<%
									}
								}
							%>
							
						});
						
					});
					
					getActJobList_1();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getActJobList_1(){
		
		if( mJob.size()==0){
			gRender();
			try{viewProgBar(false);}catch(e){}
			autoReload();
			return;
		}
		
		
		var keys = mJob.keys();
		for(var i=0;i<keys.length;i++){
			$('#s_job_ids').val($('#s_job_ids').val()+'\n'+keys[i]);
		}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobList&s_order_ymd='+$('#s_order_ymd').val();
		
		var xhr = new XHRHandler( url, f_s_1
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
							var job_id = rowsObj[idx].job_id;
							var job_nm = toHtmlV(rowsObj[idx].job_nm);
							
							var cmd_node = rowsObj[idx].cmd_node;
							var job_work = rowsObj[idx].job_work;
							var job_grp = rowsObj[idx].job_grp;
							
							var start_date = rowsObj[idx].start_date;
							var end_date = rowsObj[idx].end_date;
							var expect_date = rowsObj[idx].expect_date;
							var elapsed_time = rowsObj[idx].elapsed_time;
							
							var ctm_cond_nm = rowsObj[idx].ctm_cond_nm;
							
							rowsObj[idx].id=job_id;
							if('<%=s_job_work %>'==job_work){
								rowsObj[idx].label='['+job_grp+']'+' '+cmd_node+'\n'+job_id+'\n'+job_nm;
							}else{
								rowsObj[idx].label='['+job_work+']'+'['+job_grp+'] '+cmd_node+'\n'+job_id+'\n'+job_nm;
							}
							rowsObj[idx].width=180;
							rowsObj[idx].height=70;
							rowsObj[idx].align='left';
							rowsObj[idx].pad_l=50;
							rowsObj[idx].valign='top';
							
							var sTmp = '\n──────────────\n';
							if(end_date != '' ) sTmp += '[E] '+end_date+' ['+elapsed_time+']';
							else if(start_date != '' ) sTmp += '[S] '+start_date+' ['+elapsed_time+']';
							else if(expect_date != '' ) sTmp += '[X] '+expect_date;
							else sTmp += '[X] Unknown Time';
							rowsObj[idx].label = rowsObj[idx].label+sTmp;
							
							if(trim(ctm_cond_nm)!=''){
								rowsObj[idx].height=80;
								sTmp = '\n[CTM]'+ctm_cond_nm;
								rowsObj[idx].label = rowsObj[idx].label+sTmp;
							}
							
							mJob.remove(job_id);
							g_setNode(job_id,rowsObj[idx]);	
						});
						
					});
					
					keys = mJob.keys();
					for(var i=0;i<keys.length;i++){
						var job_id = keys[i];
						
						var jObj = {};
								
						jObj.id=job_id;
						jObj.label=job_id;
						jObj.job_status = "NONE";
						jObj.job_status_to = "NONE";
						jObj.width=180;
						jObj.height=20;
						
						g_setNode(job_id,jObj);	
					}
					
					getActJobLkList_1();
				}
		, null );
		
		xhr.sendRequest();
	}
	

	function getActJobLkList_1(){
		if($('#s_job_ids').val()==''){
			gRender();
			try{viewProgBar(false);}catch(e){}
			autoReload();
			return;
		}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobLkList&chk_ctmcond_yn=Y&s_order_ymd='+$('#s_order_ymd').val();
		
		var xhr = new XHRHandler( url, f_s_1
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
							var job_id = rowsObj[idx].job_id;
							var in_job_id = rowsObj[idx].in_job_id;
							var in_ret = rowsObj[idx].in_ret;
							var in_opt_nm = rowsObj[idx].in_opt_nm;
							var in_order = rowsObj[idx].in_order;
							
							var is_ctmcond_yn = rowsObj[idx].is_ctmcond_yn;
							
							if(g_hasNode(in_job_id)){
								var sEdgeLabel = '['+in_ret+'] '+in_opt_nm+'-'+in_order+'';
								if(in_ret=='C') sEdgeLabel+='\n - CTM Cond is '+is_ctmcond_yn+'';
								
								g_setEdge(in_job_id, job_id, sEdgeLabel);
							}
						});
						
					});
					
					gRender();
					try{viewProgBar(false);}catch(e){}
					autoReload();
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getCtmActJobLkList(data_center, out_job, in_jobs){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobLkCtmList&data_center='+data_center+'&s_order_ymd='+$('#s_order_ymd').val()+'&out_job='+out_job+'&in_jobs='+in_jobs;
		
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
						
						var in_job_arr = in_jobs.split(",");
						for(var i = 0; i < in_job_arr.length; i++) {
							var rowsObjTemp = new Array();
							var jObj = {};
							
							jObj.id=in_job_arr[i];
							jObj.label="[CTM]" + in_job_arr[i];
							jObj.job_status = "NONE";
							jObj.job_status_to = "NONE";
							jObj.width=180;
							jObj.height=20;
							jObj.is_ctmcond_yn='N';
							
							g_setNode(in_job_arr[i],jObj);
							
							g_setEdge(in_job_arr[i], out_job, '[CTM]-'+in_job_arr[i] + cond_post_fix);
						}
						
						$.each(rowsObj,function(idx,data){
							var job_id = rowsObj[idx].job_id;
							var in_job_id = rowsObj[idx].in_job_id;
							var in_ret = "CTM";
							var in_opt_nm = rowsObj[idx].in_opt_nm;
							var in_order = rowsObj[idx].in_order;
							
							rowsObj[idx].job_id = job_id;
							if(rowsObj[idx].in_job_id_chk != 'Y' ) {
								rowsObj[idx].job_status = "NONE";
								rowsObj[idx].job_status_to = "NONE";
							}
							rowsObj[idx].align='left';
							rowsObj[idx].pad_l=50;
							rowsObj[idx].valign='top';
							
							rowsObj[idx].id=job_id;
							rowsObj[idx].label="[CTM]" + job_id;
							rowsObj[idx].width=180;
							rowsObj[idx].height=20;
							
							g_setNode(job_id,rowsObj[idx]);
							
// 							if(!g_hasNode(job_id)) {
// 								mJob.put(job_id, '');
// 							}
							if(in_jobs.indexOf(job_id) > -1) {
	 							g_setEdge(job_id, out_job, '['+in_ret+']-'+job_id + cond_post_fix);
							} else {
								g_setEdge(job_id, rowsObj[idx].out_job_id, '['+in_ret+']-'+job_id);
							}
						});
						
						gRender();
						
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function popJobAct(flag, act_gb, order_ymd){
		var headerObj = new Array();
		var hTmp1 = "";
		var hTmp2 = "";
		hTmp1 += "<div class='cellTitle_1' >결재선</div>";
		hTmp2 += "<div class='cellContent_1' ><select id='pop_approval_line_cd' name='pop_approval_line_cd' style='height:17px;' ></select></div>";
		hTmp1 += "<div class='cellTitle_1' >제 목</div>";
		hTmp2 += "<div class='cellContent_1'><div class='gridInput_area' ><input type='text' name='pop_doc_title' id='pop_doc_title' style='width:100%;border:0px none;'></div></div>";
		hTmp1 += "<div class='cellTitle_1' style='height:80px;'>내 용</div>";
		hTmp2 += "<div class='cellContent_1' style='height:80px;'><div class='gridInput_area' ><textarea name='pop_doc_content' id='pop_doc_content' wrap='off' style='width:100%;height:75px;'></textarea></div></div>";
		headerObj.push({name:hTmp1,id_s:'c_1',id_e:'c_1'});
		headerObj.push({name:hTmp2,id_s:'c_2',id_e:'c_2'});
		var gridObj_s = {
			id : "g_act"
			,colModel:[
		  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구 분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내 용',width:395,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			   	
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
			,headerRowHeight:240
			,colspan:headerObj
			,vscroll:false
		};
		
		$('#'+gridObj_s.id).width(500);
		viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
		
		setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=pop_approval_line_cd&itemGb=approvalLineConfList&s_approval_cnt_yn=Y&s_user_cd=<%=SS_USER_CD %>');
		
		initIme();
		
		dlPop01('dl_act','작업 ['+act_gb+']',480,220,false);
		
		$( "#btn_act" ).button().unbind('click').click(function(){
			
			if( isNullInput($('#pop_approval_line_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[결재선]","") %>') ) return false;
			if( isNullInput($('#pop_doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
			if( isNullInput($('#pop_doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
			
			var aHtml = [];
			aHtml.push("<input type='hidden' name='doc_gb' value='21'  />");
			aHtml.push("<input type='hidden' name='doc_state' value='01'  />");
			aHtml.push("<input type='hidden' name='doc_etc_1' value='"+order_ymd+"'  />");
			aHtml.push("<input type='hidden' name='doc_etc_2' value='"+act_gb+"'  />");
			aHtml.push("<input type='hidden' name='doc_etc_3' value='<%=s_job_kind %>'  />");
			aHtml.push("<input type='hidden' name='doc_title' value=''  />");
			aHtml.push("<input type='hidden' name='doc_content' value=''  />");
			aHtml.push("<input type='hidden' name='approval_line_cd' value='"+$('#pop_approval_line_cd').val()+"'  />");
			$('#hid_inputs').append(aHtml.join(''));
			
			$("#hid_inputs [name='doc_title']").val($('#pop_doc_title').val());
			$("#hid_inputs [name='doc_content']").val($('#pop_doc_content').val());
			
			if(confirm('['+act_gb+'] <%=CommonUtil.getMessage("DEBUG.17") %>')) goJobAct(flag);
			
		});
	}
	
</script>

