<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"),("Y".equals(CommonUtil.getMessage("CTM.YN")))?"CTM":"" );
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	
	String curOrderYmd = "";
	String new_day_h = "00";
	if("CTM".equals(s_job_kind)){
		s_data_center = CommonUtil.isNull(s_data_center,CommonUtil.getMessage("CTM.GB").split(",")[0]);
		CtmInfoBean ctmInfo = CtmEmDb.getInstance().getCtmInfo(s_data_center);
		curOrderYmd = ctmInfo.getCur_order_ymd();
		new_day_h = ctmInfo.getNewday_time().substring(0,2);
	}else{
		new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
		curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	}
	
	String order_ymd = CommonUtil.isNull(paramMap.get("order_ymd"),curOrderYmd);
	
	String s_job_work = CommonUtil.isNull(paramMap.get("s_job_work"));
	String s_job_class = CommonUtil.isNull(paramMap.get("s_job_class"));
	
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
%>

<table style='width:100%;height:100%;border:none;' >
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
				<%-- <input type='hidden' id='s_job_kind' name='s_job_kind' value='<%=s_job_kind %>' /> <!-- 메뉴별 통계 조회시 사용 --> --%>
				<%if(s_job_kind.equals("")){%>
					<!-- <input type='hidden' id='s_job_kind' 	name='s_job_kind' 	value='' 	/> -->
				<%}else{%>
					<input type='hidden' id='s_job_kind' 	name='s_job_kind' 	value='<%=s_job_kind %>' 	/> <!-- 메뉴별 통계 조회시 사용 -->
				<%}%> 	
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("CATEGORY.GB.15.GB.1503") %></span>
					</div>
				</form>	
			</h4>
		</td>
	</tr>
	<tr >
		<td style='vertical-align:top;height:200px;' >
			<table class='sub_table' style='width:100%;border:none;'>
			<tr style='height:10px;' >
				<td style='vertical-align:top;height:0px;' >
					<h4 class="ui-widget-header ui-corner-all"  >
						<div class='title_area' id='t_time_grp' >
							
						</div>
					</h4>
				</td>
			</tr>
			<tr >
				<td  class='ui-works-border' >
					<div id='ly_time_grp' style='width:100%;'></div>
				</td>	
			</tr>
			</table>
		</td>
	</tr>
	<tr >
		<td style='vertical-align:top;' >
			<table class='sub_table' style='width:100%;border:none;'>
			<tr style='height:10px;' >
				<td style='vertical-align:top;height:0px;' >
					<h4 class="ui-widget-header ui-corner-all"  >
						<div class='title_area' id='t_time_total' >
							
						</div>
					</h4>
				</td>
			</tr>
			<tr >
				<td  class='ui-works-border' >
					<div id='ly_time_total' style='width:100%;'></div>
				</td>	
			</tr>
			</table>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					
				</div>
			</h4>
		</td>
	</tr>
</table>

<script>
	
	$(document).ready(function(){
		
		var resizeBody = function(){
			$('#ly_time_total').height(0);
			$('#ly_time_total').width(0);
			$('#ly_time_grp').height(0);
			$('#ly_time_grp').width(0);
			setTimeout(function(){
				$('#ly_time_total').width($('#ly_time_total').parent().width());
				$('#ly_time_total').height($('#ly_time_total').parent().height());
				$('#ly_time_grp').width($('#ly_time_grp').parent().width());
				$('#ly_time_grp').height($('#ly_time_grp').parent().height());
				if(c3_t!=null){
					c3_t.resize({height:$('#ly_time_total').parent().height(), width:$('#ly_time_total').parent().width()});
				}
				if(c3_g!=null){
					c3_g.resize({height:$('#ly_time_grp').parent().height(), width:$('#ly_time_grp').parent().width()});
				}
			}, 500);
		};
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		/* icons += "<select id='s_job_class' name='s_job_class' ><option value=''>::등급::</option>"; */
		<%--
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
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_job_class'),'<%=s_job_class %>'); --%>
		
		//업무그룹 선택 필터
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_work' name='s_job_work' style='width:200px;' ><option value=''>::업무그룹::</option></select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue_1(document.getElementById('s_job_work'),'<%=s_job_work %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_svr_grp' name='s_svr_grp' style='width:120px;' ><option value=''>::시스템구분::</option>";
		<%
// 		String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
		for(int i=0;i<aGrp.length;i++){
		%>
<%-- 		icons += "<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("SVR.SYS.GB."+aGrp[i]+"") %></option>"; --%>
		icons += "<option value='<%=aGrp[i] %>' ><%=sGN[i] %></option>";
		<%
		}	
		%> 
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_svr_grp'),'<%=s_svr_grp %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_data_center' name='s_data_center' style='width:80px;' >";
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
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_data_center'),'<%=s_data_center %>');
		
		//업무정보 > 작업통계 에서만 사용
		<%if(s_job_kind.equals("")){%>
			icons = "<div style='float:right;padding-right:3px;'>";
			icons += "<select id='s_job_kind' name='s_job_kind' ><option value=''>::전체(구분)::</option>";
			<%
			String aKind[] = CommonUtil.getMessage("JOB.KIND").split(",");
			for(int i=0;i<aKind.length;i++){
				if( "CTM".equals(aKind[i]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
				
				if( !( "CTM".equals(aKind[i]) || "NORMAL".equals(aKind[i]) || aKind[i].startsWith("IPL") || "DR".equals(aKind[i]) || "CHK_N".equals(aKind[i]) || "CHK_L".equals(aKind[i]) || "CHK_C".equals(aKind[i]) ) ) continue;
			%>
			icons += "<option value='<%=aKind[i] %>' ><%=CommonUtil.getMessage("JOB.KIND."+aKind[i]) %></option>";	
			<%
			}	
			%>
			icons += "</select>";
			icons += "</div>";
			$('#t_<%=gridId %>').append(icons);
			setSelectedValue(document.getElementById('s_job_kind'),'<%=s_job_kind %>');
		<%}%>
			
		// 구분값 선택 안된 경우 업무그룹&작업그룹 비활성화
//  		if($("#s_job_kind").val() == "")
// 		{
// 			$("#s_job_grp").attr("disabled", true);
// 			$("#s_job_work").attr("disabled", true);
// 		}
			
		$("#s_svr_grp").unbind('change').change(function() {
			let SS_GROUP_CD = '<%=SS_GROUP_CD%>';
			let SS_DEPT_CD 	= '<%=SS_DEPT_CD%>';
			setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=JOB_WORK&s_c_etc_4='+$("#s_job_kind").val()+'&s_c_etc_5='+encodeURIComponent($(this).val())+'&group_cd='+SS_GROUP_CD+'&dept_cd='+SS_DEPT_CD+'&f_opt='+encodeURIComponent('::업무그룹::'),$('#s_job_work').val() );
		});
		$("#s_data_center").unbind('change').change(function() {
			goSearch();
		});
		
		$("#s_job_kind").unbind('change').change(function() {
			goSearch(); 
		});
		
		$("#s_job_kind").unbind('change').change(function() {
			if($(this).val()=='CTM'){
				$('#s_log_gb option[value="CC"]').prop('disabled',true);
				$('#s_svr_grp').parent().hide();
				$('#s_data_center').parent().show();
				
				$("#s_data_center").trigger('change');
			}else{
				$('#s_log_gb option[value="CC"]').prop('disabled',false);
				$('#s_svr_grp').parent().show();
				$('#s_data_center').parent().hide();
				
				if($(this).val()=='DR'){
					$('#s_svr_grp option').prop('disabled',true);
					$('#s_svr_grp option[value=""]').prop('disabled',false);
					$('#s_svr_grp option[value*=DR]').prop('disabled',false);
					$('#s_svr_grp option:enabled:first').prop('selected',true);
				}else{
					$('#s_svr_grp option').prop('disabled',false);
				}
				$("#s_svr_grp").trigger('change');
			}
		});
		
		if($("#s_job_kind").val()=='CTM'){
			$('#s_svr_grp').parent().hide();
			$('#s_data_center').parent().show();
			
			setSelectItemList_1('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=CTM_JOB_WORK&s_c_etc_5='+encodeURIComponent($('#s_data_center').val())+'&f_opt='+encodeURIComponent('::업무그룹::'),$('#s_job_work').val() );
		}else{
			$('#s_svr_grp').parent().show();
			$('#s_data_center').parent().hide();
			
			if($("#s_job_kind").val()=='DR'){
				$('#s_svr_grp option').prop('disabled',true);
				$('#s_svr_grp option[value=""]').prop('disabled',false);
				$('#s_svr_grp option[value*=DR]').prop('disabled',false);
				$('#s_svr_grp option:enabled:first').prop('selected',true);
			}else{
				$('#s_svr_grp option').prop('disabled',false);
			}
			$("#s_svr_grp").trigger('change');
		}
		
		<%-- icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='w_day' >";
		<%
				for(int i=1;i<=10;i++){
		%>
				icons += "<option value='<%=i %>' ><%=i %>주전</option>";	
		<%
				}	
		%>
				icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons); --%>
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "기준일 : <input type='text' id='order_ymd' name='order_ymd' style='width:70px;' value='<%=order_ymd %>'  />";
		icons += "&nbsp;&nbsp;";
		icons += "변경일 : <input type='text' id='ather_ymd' name='ather_ymd' style='width:70px;' value='<%=CommonUtil.getDateAddYMD(order_ymd,0,0,-7) %>'  />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		$("#order_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','<%=curOrderYmd %>');
		});
		$("#ather_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','<%=curOrderYmd %>');
		});
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			initTimeChart();
		});
		
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				initTimeChart();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		initTimeChart();
		
	});
	
	//검색구분 전체일때 업무그룹&작업그룹 비활성화
// 	$(function(){
// 		$('#s_job_kind').change(function(){
// 			if($("#s_job_kind").val() == "")
// 			{
// 				$("#s_job_grp").attr("disabled", true);
// 				$("#s_job_work").attr("disabled", true);
// 				/* $("#s_value").val(''); 
// 				$("#s_value").attr("disabled", true); */
// 			}
// 		else
// 			{
// 				$("#s_job_grp").removeAttr("disabled");
// 				$("#s_job_work").removeAttr("disabled");
// 				/* $("#s_value").removeAttr("disabled"); */
// 			}
// 		})
// 	})
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}

	var c3_t = null;
	var c3_g = null;
	var aDateTime = [];
	var cols_t = [];
	var cols_g = [];
	function initTimeChart(){
		try{viewProgBar(true);}catch(e){}
		
		$('#t_time_total').html('');
		
		if($("#s_job_kind").val()=="CTM"){
			$('#t_time_total').html($('#t_time_total').html()+'['+$("#s_data_center option:selected").text()+'] ※종료배치기준');
		}
		else{
			if($("#s_svr_grp option:selected").val() != ''){
				$('#t_time_total').html($('#t_time_total').html()+'['+$("#s_svr_grp option:selected").text()+'] ※종료배치기준');	
			}else{
				$('#t_time_total').html('[::전체::] ※종료배치기준');
			}
			
		}
		 
		setTimeout(function(){
			$('#t_time_grp').html('업무그룹을 선택하세요.');
			if($("#s_job_work").val()!="") $('#t_time_grp').html('['+$("#s_job_work option:selected").text()+']');

			var sTime = toDateObj($('#order_ymd').val());
			var eTime = toDateObj($('#order_ymd').val());
			eTime.setDate(eTime.getDate()+1);
			
			var iNewDayH = parseInt('<%=new_day_h %>',10);
			sTime.setHours(iNewDayH);sTime.setMinutes(0);sTime.setSeconds(0);
			eTime.setHours(iNewDayH);eTime.setMinutes(59);eTime.setSeconds(59);
			
			aDateTime.length=0;
			while(sTime<eTime){
				aDateTime.push(sTime.format('yyyyMMddHHmmss'));
				
				if((sTime.getHours()+1)==24){
					sTime.setDate(sTime.getDate()+1);
					sTime.setHours(0);
				}else{
					sTime.setHours(sTime.getHours()+1);
				}
			}
			
			var aTime = [];
			aTime.push('x');
			for(var i=0;i<aDateTime.length;i++){
				aTime.push(aDateTime[i]);
			}
			
			cols_t.length=0;
			cols_t.push(aTime);
			if(c3_t==null){
				c3_t = c3.generate({
					bindto: '#ly_time_total'
					,size: {
						  //height: 160
					}
					,data: {
						x:'x',xFormat: '%Y%m%d%H%M%S'
						,columns: []
				    }
					,axis: {
				        x: {
				            type: 'timeseries'
				            ,tick: {
				            	format: '%H:%M'
				            }
				            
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
			
			cols_g.length=0;
			cols_g.push(aTime);
			if(c3_g==null){
				c3_g = c3.generate({
					bindto: '#ly_time_grp'
					,size: {
						  //height: 160
					}
					,data: {
						x:'x',xFormat: '%Y%m%d%H%M%S'
						,columns: []
				    }
					,axis: {
				        x: {
				            type: 'timeseries'
				            ,tick: {
				                format: '%H:%M'
				            }
				            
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
			
			getTimeData_t(0,$('#order_ymd').val(), $('#ather_ymd').val());
		},300);
	}
	
	function getTimeData_t(gb,order_ymd, ather_ymd){
		
		if(ather_ymd != ''){
			if((parseInt(order_ymd) - parseInt(ather_ymd)) < 0){
				alert("변경일은 기준일보다 이전날짜만 가능합니다.");
				try{viewProgBar(false);}catch(e){}
				return;
			}
			if(parseInt(order_ymd) == parseInt(ather_ymd)){
				alert("변경일과 기준일이 같은날짜는 조회가 불가능합니다.");
				try{viewProgBar(false);}catch(e){}
				return;
			}
		}
		
		if($("#s_job_kind").val()=='CTM'){
			url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=actJobList&s_del_yn=N';
			url += '&s_data_center='+$('#s_data_center').val();
		}else{
			url = '<%=sContextPath %>/common.do?c=cData&itemType=json&itemGb=actJobList&s_del_yn=N';
			url += '&s_svr_grp='+$('#s_svr_grp').val();
		}
		url += '&s_job_kind='+$('#s_job_kind').val();
		
		if(gb == 0){
			url += '&s_order_ymd='+order_ymd;
		}else{
			url += '&s_order_ymd='+ather_ymd;
		}
		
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
						}
						
						var maxCnt = 0;
						var aVal = [];
						
						var aEndTime = [];
						
						for(var i=0;i<aDateTime.length;i++){
							var oDate =  toDateObj(aDateTime[i]);
							oDate.setDate(oDate.getDate()-gb);
							aEndTime.push(oDate.format('yyyyMMddHHmmss'));
						}
						for(var i=0;i<aEndTime.length;i++){
							var iDateTime = parseInt(aEndTime[i],10);
							var cnt = 0;
							maxCnt = 0;
							$.each(rowsObj,function(idx,data){
								maxCnt++;
								var end_date = getOnlyNum(rowsObj[idx].end_date);
								if(end_date=='') return true;
								
								var iEndDateTime = parseInt(end_date,10);
								
								if(iDateTime>iEndDateTime){
									cnt++;
								}
							});
							aVal.push(cnt);
						}
						if(gb == 0){
							aVal.unshift(order_ymd+' ('+getDateOfWeekKor(order_ymd)+',오더 건수:'+maxCnt+')');	
						}else{
							aVal.unshift(ather_ymd+' ('+getDateOfWeekKor(ather_ymd)+',오더 건수:'+maxCnt+')');
						}
						
						if( $('#ly_time_total').data('max')!=null ){
							if(maxCnt<$('#ly_time_total').data('max')) maxCnt = $('#ly_time_total').data('max');
						}
						$('#ly_time_total').data('max',maxCnt);
						
						c3_t.axis.max(maxCnt);
						cols_t.push(aVal);
						
						setTimeout(function(){
							
							if(gb==0){
								var oDate = toDateObj(order_ymd);
								var aDate = toDateObj(ather_ymd);
								var iDay = parseInt(order_ymd) - parseInt(ather_ymd);
								//oDate.setDate(oDate.getDate()-iDay);
								getTimeData_t(iDay,oDate.format('yyyyMMdd'),aDate.format('yyyyMMdd'));
							}else{
								c3_t.load({ unload:true, columns:cols_t });
								
								if($("#s_job_work").val()!=""){
									getTimeData_g(0,$('#order_ymd').val(), $('#ather_ymd').val());
								}else{
									c3_g.load({ unload:true, columns:cols_g });
									try{viewProgBar(false);}catch(e){}
								}
							}
						},100);
						
					}
		, null );
		
		xhr.sendRequest();
	}
	
	function getTimeData_g(gb, order_ymd, ather_ymd){
		
		if($("#s_job_kind").val()=='CTM'){
			url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=actJobList&s_del_yn=N';
		}else{
			url = '<%=sContextPath %>/common.do?c=cData&itemType=json&itemGb=actJobList&s_del_yn=N';
		}
		if(gb == 0){
			url += '&s_order_ymd='+order_ymd;
		}else{
			url += '&s_order_ymd='+ather_ymd;
		}
		
		var xhr = new XHRHandler( url, f_s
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
						}
						
						var maxCnt = 0;
						var aVal = [];
						
						var aEndTime = [];
						for(var i=0;i<aDateTime.length;i++){
							var oDate =  toDateObj(aDateTime[i]);
							oDate.setDate(oDate.getDate()-gb);
							aEndTime.push(oDate.format('yyyyMMddHHmmss'));
						}
						for(var i=0;i<aEndTime.length;i++){
							var iDateTime = parseInt(aEndTime[i],10);
							var cnt = 0;
							maxCnt = 0;
							
							$.each(rowsObj,function(idx,data){
								maxCnt++;
								var end_date = getOnlyNum(rowsObj[idx].end_date);
								if(end_date=='') return true;
								
								var iEndDateTime = parseInt(end_date,10);
								
								if(iDateTime>iEndDateTime){
									cnt++;
								}
							});
							aVal.push(cnt);
						}
						if(gb == 0){
							aVal.unshift(order_ymd+' ('+getDateOfWeekKor(order_ymd)+',오더 건수:'+maxCnt+')');	
						}else{
							aVal.unshift(ather_ymd+' ('+getDateOfWeekKor(ather_ymd)+',오더 건수:'+maxCnt+')');
						}
						
						if( $('#ly_time_grp').data('max')!=null ){
							if(maxCnt<$('#ly_time_grp').data('max')) maxCnt = $('#ly_time_grp').data('max');
						}
						$('#ly_time_grp').data('max',maxCnt);
						
						c3_g.axis.max(maxCnt);
						cols_g.push(aVal);
						
						setTimeout(function(){
							if(gb==0){
								var oDate = toDateObj(order_ymd);
								var aDate = toDateObj(ather_ymd);
								var iDay = parseInt(order_ymd) - parseInt(ather_ymd);
								//oDate.setDate(oDate.getDate()-iDay);
								getTimeData_g(iDay,oDate.format('yyyyMMdd'),aDate.format('yyyyMMdd'));
							}else{
								c3_g.load({ unload:true, columns:cols_g });
								
								try{viewProgBar(false);}catch(e){}
							}
						},100);
					
					}
		, null );
		
		xhr.sendRequest();
	}
</script>

