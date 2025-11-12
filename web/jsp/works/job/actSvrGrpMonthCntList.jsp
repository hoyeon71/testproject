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
	if("CTM".equals(s_job_kind)){
		s_data_center = CommonUtil.isNull(s_data_center,CommonUtil.getMessage("CTM.GB").split(",")[0]);
		curOrderYmd = CtmEmDb.getInstance().getCtmInfo(s_data_center).getCur_order_ymd();
	}else{
		curOrderYmd = CommonUtil.getCurOrderYmd(CommonUtil.getCustomCodeSV("NEW_DAY_H"));
	}
	
	String s_year = CommonUtil.isNull(paramMap.get("s_year"),curOrderYmd.substring(0,4));
	String s_month = CommonUtil.isNull(paramMap.get("s_month"),curOrderYmd.substring(4,6));
	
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

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' name='g_by' value='ALL' />
					<input type='hidden' id='excels' name='excels'  />
					<%if(s_job_kind.equals("")){%>
						<!-- <input type='hidden' id='s_job_kind' 	name='s_job_kind' 	value='' 	/> -->
					<%}else{%>
						<input type='hidden' id='s_job_kind' 	name='s_job_kind' 	value='<%=s_job_kind %>' 	/> <!-- 메뉴별 통계 조회시 사용 -->
					<%}%> 

					
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("CATEGORY.GB.15.GB.1516") %></span>
						
						<select id='s_year' name='s_year'>
							<option value='<%=((Integer.parseInt(s_year)-1)+"") %>' <%=(s_year.equals((Integer.parseInt(s_year)-1)+""))?" selected ":"" %> ><%=((Integer.parseInt(s_year)-1)+"") %></option>
							<option value='<%=s_year %>' <%=(s_year.equals(s_year))?" selected ":"" %> ><%=s_year %></option>
						</select>년
						<select id='s_month' name='s_month'>
							<%
							aGb = CommonUtil.getMessage("CAL.MONTH").split(",");
							for(int i=0;i<aGb.length;i++){
							%>
							<option value='<%=aGb[i] %>' <%=(s_month.equals(aGb[i]))?" selected ":"" %> ><%=aGb[i] %></option>
							<%} %>
						</select>월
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
					
					<span id='btn_excel' style='display:none'>Excel Export</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellNoneFormatter,field:'w1',id:'w1',name:'<sapn style="color:red;">일</span>',width:130,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'w2',id:'w2',name:'월',width:130,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'w3',id:'w3',name:'화',width:130,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'w4',id:'w4',name:'수',width:130,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'w5',id:'w5',name:'목',width:130,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'w6',id:'w6',name:'금',width:130,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'w7',id:'w7',name:'<sapn style="color:blue;">토</span>',width:130,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		
	   	]
		,rows:[]
		,rowHeight:110
		,vscroll:false
	};
	
	$(document).ready(function(){
		viewGrid_1(gridObj,'ly_'+gridObj.id);
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_class' name='s_job_class' ><option value=''>::등급::</option>";
		<%--
		icons += "<select id='s_job_class' name='s_job_class' ><option value=''>::등급::</option><option value='M'><%=CommonUtil.getMessage("JOB.MAIN.NM") %></option>";
		<%if( CommonUtil.toArrayList(CommonUtil.getMessage("CUSTOM.CODE.GB").split(",")).contains("JOB_MAIN_01") ){ %>
		icons += "<option value='M_01'><%=CommonUtil.getMessage("JOB.MAIN_01.NM") %></option>";
		<%} %>
		<%if( CommonUtil.toArrayList(CommonUtil.getMessage("CUSTOM.CODE.GB").split(",")).contains("JOB_MAIN_02") ){ %>
		icons += "<option value='M_02'><%=CommonUtil.getMessage("JOB.MAIN_02.NM") %></option>";
		<%} %>
		--%>
		<%
		aGb = CommonUtil.getMessage("JOB.CLASS").split(",");
		for(int i=0;i<aGb.length;i++){
		%>	
			icons += "<option value='<%=aGb[i] %>'><%=aGb[i] %></option>";
		<%}%>
		icons += "</select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue(document.getElementById('s_job_class'),'<%=s_job_class %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_job_work' name='s_job_work' style='width:200px;' ><option value=''>::업무그룹::</option></select>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		setSelectedValue_1(document.getElementById('s_job_work'),'<%=s_job_work %>');
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_svr_grp' name='s_svr_grp' style='width:80px;' >";
		<%
// 		String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
		for(int i=0;i<aGrp.length;i++){
		%>
<%-- 		icons += "<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("SVR.SYS.GB."+aGrp[i]+"") %></option>";	 --%>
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
		
		//업무정보 > 작업통계를 제외한 다른 메뉴에서 사용
		<%if(!s_job_kind.equals("")){%>
			$("#s_job_kind").unbind('change').change(function() {
				goSearch();
			});
		<%}%>
		
		//구분 값 선택 시 자동 업무그룹 목록 변경
		$("#s_job_kind").unbind('change').change(function() {
			if($(this).val()=='CTM'){
				$('#s_svr_grp').parent().hide();
				$('#s_data_center').parent().show();
				
				$("#s_data_center").trigger('change');
			}else{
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
		
		$("#s_year,#s_month").unbind('change').change(function() {
			//initCal();
		})
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			initCal();
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
		});	
		
		$("#f_s :input").change(function() {
			$( "#btn_excel" ).hide();
		});
		
		initCal();
		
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

	function goExcel(){
		var f_s = document.f_s;
		
		f_s.target = "_blank";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>_excel"; 
		f_s.submit();
	}
	
	var ymds = [];
	var excels = [];
	function initCal(){
		ymds.length = 0;
		excels.length = 0;
		
		var sYear = $('#s_year').val();
		var sMonth = $('#s_month').val();
		var s_svr_grp = $('#s_svr_grp').val();
		
		var iDay_s = 1;
		var iDay_e = new Date(parseInt(sYear,10),parseInt(sMonth,10),0).getDate();
		
		var rowsObj = [];
		for(var i=iDay_s;i<=iDay_e;i++){
			var s_order_ymd = sYear+sMonth+i;
			if(i<10) s_order_ymd = sYear+sMonth+0+i; 
			var sDay = i+'';
			if(sDay.length<2) sDay = '0'+sDay;
			var id = 'd'+sYear+sMonth+sDay;
			ymds.push(sYear+sMonth+sDay);
			var iWeek = new Date(parseInt(sYear,10),parseInt(sMonth,10)-1,i).getDay()+1;
			if(i==1){
				rowsObj.push({grid_idx:rowsObj.length,w1:'',w2:'',w3:'',w4:'',w5:'',w6:'',w7:''});
			}
			
			if(iWeek==1) sDay = "<a href='#'><span style='color:red;font-weight:bold;font-size:14px;' onclick=\"postHref('/works.do?c=c1506&s_job_kind=<%=s_job_kind%>&s_order_ymd="+s_order_ymd+" ','_self');\">"+i+"</span></a>";     
			else if(iWeek==7) sDay = "<a href='#'><span style='color:blue;font-weight:bold;font-size:14px;' onclick=\"postHref('/works.do?c=c1506&s_job_kind=<%=s_job_kind%>&s_order_ymd="+s_order_ymd+" ','_self');\">"+i+"</span></a>";
			else sDay = "<a href='#'><span style='font-weight:bold;font-size:14px;' onclick=\"postHref('/works.do?c=c1506&s_job_kind=<%=s_job_kind%>&s_order_ymd="+s_order_ymd+"&s_svr_grp="+s_svr_grp+" ','_self');\">"+i+"</span></a>";     
			  
			var s = "<div style='text-align:right;' >"+sDay+"</div>";
			if('d<%=curOrderYmd %>'==id) s = "<div style='text-align:right;background:#368AFF;color:#fff;' >"+sDay+"</div>";
			s += "<div class='ly_day "+id+"' style='clear:both;color:#737373;display:none;' ><div style='float:left;width:30px;height:16px;'>Total</div><div style='float:right;height:16px;' id='"+id+"_t' >0</div></div>";
			s += "<div class='ly_day "+id+"' style='clear:both;color:#737373;display:none;' ><div style='float:left;width:30px;height:16px;'>Wait</div><div style='float:right;height:16px;' id='"+id+"_w' >0</div></div>";
			s += "<div class='ly_day "+id+"' style='clear:both;color:#FFD900;display:none;' ><div style='float:left;width:30px;height:16px;'>Run</div><div style='float:right;height:16px;' id='"+id+"_r' >0</div></div>";
			s += "<div class='ly_day "+id+"' style='clear:both;color:#469840;display:none;' ><div style='float:left;width:30px;height:16px;'>Succes</div><div style='float:right;height:16px;' id='"+id+"_s' >0</div></div>";
			s += "<div class='ly_day "+id+"' style='clear:both;color:#DE4F4F;display:none;' ><div style='float:left;width:30px;height:16px;'>Error</div><div style='float:right;height:16px;' id='"+id+"_e' >0</div></div>";
			rowsObj[rowsObj.length-1]['w'+iWeek] = s;
			
			if(iWeek==7 && (i+1)<iDay_e){
				rowsObj.push({grid_idx:rowsObj.length,w1:'',w2:'',w3:'',w4:'',w5:'',w6:'',w7:''});
			}
		}
		
		gridObj.rows = rowsObj;
		setGridRows(gridObj);
		
		getActSvrGrpNodeGrpCntList(ymds);
	}
	
	function getActSvrGrpNodeGrpCntList(ymds){
		try{viewProgBar(true);}catch(e){}
		
		var ymd = ymds[0];
		
		excels.push({order_ymd:ymd,week:getDateOfWeekKor(ymd),t:'0',w:'0',r:'0',s:'0',e:'0'});
		
		var url = null;
		if($("#s_job_kind").val()=='CTM'){
			url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=actSvrGrpNodeGrpCntList&v_gb=TOTAL&s_order_ymd='+ymd;
		}else{
			url = '<%=sContextPath %>/common.do?c=cData&itemGb=actSvrGrpNodeGrpCntList&v_gb=TOTAL&s_order_ymd='+ymd;
		}
		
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
							$('.d'+ymd+'').html('');
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
							
							$('#d'+ymd+'_t').html(rowsObj[rowsObj.length-1].cnt_total);
							$('#d'+ymd+'_w').html(rowsObj[rowsObj.length-1].cnt_wait);
							$('#d'+ymd+'_r').html(rowsObj[rowsObj.length-1].cnt_running);
							$('#d'+ymd+'_s').html(rowsObj[rowsObj.length-1].cnt_success);
							$('#d'+ymd+'_e').html(rowsObj[rowsObj.length-1].cnt_error);
							
							excels[excels.length-1].t = rowsObj[rowsObj.length-1].cnt_total;
							excels[excels.length-1].w = rowsObj[rowsObj.length-1].cnt_wait;
							excels[excels.length-1].r = rowsObj[rowsObj.length-1].cnt_running;
							excels[excels.length-1].s = rowsObj[rowsObj.length-1].cnt_success;
							excels[excels.length-1].e = rowsObj[rowsObj.length-1].cnt_error;
						}
					});
					
					ymds.shift();
					if(ymds.length>0){
						getActSvrGrpNodeGrpCntList(ymds);
					}else{
						$('#excels').val(JSON.stringify(excels));
						$( "#btn_excel" ).show();
						$( ".ly_day" ).show();
						try{viewProgBar(false);}catch(e){}
					}
					
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>

