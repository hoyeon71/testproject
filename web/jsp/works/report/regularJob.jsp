<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>
<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	
	String c 				= CommonUtil.isNull(paramMap.get("c"));	
	String gridId 			= "g_"+c;
	
	String send_strt_date 	= CommonUtil.isNull(request.getAttribute("send_strt_date"));
	String send_end_date 	= CommonUtil.isNull(request.getAttribute("send_end_date"));
	
	String s_doc_gb = CommonUtil.isNull(paramMap.get("s_doc_gb"));
	String s_ins_ymd_m = CommonUtil.isNull(paramMap.get("s_ins_ymd_m"));
	
	String s_doc_state = CommonUtil.isNull(paramMap.get("s_doc_state"));
	
	// 세션
	String strSessUserCd	= SS_USER_CD;
	
	// 정기 작업 or 비정기 작업 구분 값
	String regular = CommonUtil.isNull(paramMap.get("regular"));
	String irregular = CommonUtil.isNull(paramMap.get("irregular"));
	
	//기본설정 -> 금지어
	String fb_cmd = CommonUtil.getCustomCodeSV("FB_CMD");
	//로그인사용자 금지어
	UserBean userDetail = CommonUtil.getUserDetail(SS_USER_CD);
	//로그인사용자 그룹 금지어
	UserBean userGroupDetail = CommonUtil.getUserGroupDetail(SS_USER_CD);
	
	String fb_cmd_group = ""; 
	if(!CommonUtil.isNull(userGroupDetail).equals("")) fb_cmd_group = userGroupDetail.getFb_cmd();    
	 
	fb_cmd = fb_cmd + "," + userDetail.getFb_cmd() + "," + fb_cmd_group;
	fb_cmd = fb_cmd.substring(0, fb_cmd.length()-1);  
	
	String start_login_ymd = CommonUtil.isNull(paramMap.get("start_login_ymd"), CommonUtil.getCurDate("YMD"));
	String end_login_ymd = CommonUtil.isNull(paramMap.get("end_login_ymd"), CommonUtil.getCurDate("YMD"));
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' name='s_doc_state' 	id='s_doc_state'  		value='<%=s_doc_state %>' />
					<input type='hidden' name='regular' 		id='regular' 			value='<%=regular %>' />
					<input type='hidden' name='irregular' 		id='irregular' 			value='<%=irregular %>' />
				
					<div id='t_<%=gridId %>' class='title_area'>
					<%if(regular.equals("Y")){ %>
						<span><%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.13.GB.1305") %></span>
					<%} else if(irregular.equals("Y")){%>
						<span><%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.13.GB.1306") %></span>
					<%}%>
					</div>
				</form>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId%>' style='vertical-align:top;'>
			<div id="<%=gridId%>" class="ui-widget-header ui-corner-all"></div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all">
				<div align='right' class='btn_area'>
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
				</div>
			</h4>
		</td>
	</tr>
</table>

<script>
	var fb_cmd = '<%=fb_cmd %>'; 
	var arr_fb_cmd = fb_cmd.split(',');
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext) {
		var ret 		= '';
		var doc_cd = getCellValue(gridObj,row,'doc_cd');
		if(columnDef.id=='doc_cd' || columnDef.id=='doc_title'){
			<%if("99".equals(SS_USER_GB)){%>
			ret = "<a href='#' onclick=\"popDocView('AA','<%=sContextPath %>','"+doc_cd+"', '<%=SS_USER_CD %>', '"+arr_fb_cmd+"');\" />"+value+"</a>";
			<%}else{%>
			ret = "<a href='#' onclick=\"popDocView('A','<%=sContextPath %>','"+doc_cd+"', '<%=SS_USER_CD %>', '"+arr_fb_cmd+"');\" />"+value+"</a>";			
			<%}%>
		}
		return ret;
	}
	
	var gridObj = {
			id : "<%=gridId %>"
			,colModel:[
		   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellCustomFormatter,field:'doc_cd',id:'doc_cd',name:'문서번호',width:110,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		   		,{formatter:gridCellCustomFormatter,field:'doc_title',id:'doc_title',name:'제 목',width:300,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   		,{formatter:gridCellNoneFormatter,field:'job_id',id:'job_id',name:'작업ID',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   		,{formatter:gridCellNoneFormatter,field:'doc_gb_nm',id:'doc_gb_nm',name:'문서구분',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		   		/* ,{formatter:gridCellNoneFormatter,field:'doc_state_nm',id:'doc_state_nm',name:'문서상태',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} */
		   		,{formatter:gridCellNoneFormatter,field:'report_date',id:'report_date',name:'기안일시',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		   		,{formatter:gridCellNoneFormatter,field:'doc_user_info',id:'doc_user_info',name:'기안자',width:180,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
		   		,{formatter:gridCellNoneFormatter,field:'ins_date',id:'ins_date',name:'등록일시',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
		   		
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'doc_state',id:'doc_state',name:'doc_state',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'doc_gb',id:'doc_gb',name:'doc_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
		};
	
	$(document).ready(function() {
		
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');  
		
		var icons = null;
		
		/* icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons); */
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		<%-- icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_doc_gb' name='s_doc_gb' ><option value=''>:: 문서구분 ::</option>";
		<%
		String[] doc_gbs = CommonUtil.getMessage("DOC.GB.SEARCH").split(",");
		for(int i=0;i<doc_gbs.length;i++){
		%>
		icons += "<option value='<%=doc_gbs[i] %>'><%=CommonUtil.getMessage("DOC.GB."+doc_gbs[i]) %></option>";
		<%}%>
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		setSelectedValue(document.getElementById('s_doc_gb'),'<%=s_doc_gb %>'); --%>

		<%--
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "등 록 : <select id='s_ins_ymd_m' name='s_ins_ymd_m' >";
		<%
		String curYmd = CommonUtil.getCurDate("YMD");
		int[] aMon = {1,3,6};
		for(int i=0;i<aMon.length;i++){
		%>
		icons += "<option value='<%=CommonUtil.getDateAddYMD(curYmd,0,-aMon[i],0) %>'><%=aMon[i] %>개월이전</option>";
		<%}%>
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		setSelectedValue(document.getElementById('s_ins_ymd_m'),'<%=s_ins_ymd_m %>'); 
		--%>
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "종료일자 : <input type='text' id='end_login_ymd' name='end_login_ymd' style='width:70px;' value='<%=end_login_ymd %>' />";
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "시작일자 : <input type='text' id='start_login_ymd' name='start_login_ymd' style='width:70px;' value='<%=start_login_ymd %>' />";
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		<%-- icons = "<div style='float:right;padding-right:3px;'>";
		icons += "문서번호(%) : <input type='text' id='sl_doc_cd' name='sl_doc_cd' style='width:150px;' value='<%=sl_doc_cd %>' />";
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons); --%>
		
		$('#sl_doc_cd').bind('keypress',function(e){
			if(e.keyCode==13) getReportJob();
		});
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getReportJob();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getReportJob();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		$( document ).click(function(e){
			$('#ly_ContextMenu_jobs').hide();
			$('#ly_ContextMenu_sJobs').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			if(!$(e.target).is('#ly_searchJobs *,#icon_searchJobs *')) $('#ly_searchJobs').hide();
		}).contextmenu(function(e){
			
		});
		
		getReportJob();
		
		$( "#btn_write" ).button().unbind('click').click(function(){
			popDocWrite($("#btn_gb").val(),$("#btn_gb option:selected").text());
		});
		
		<%-- icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='검색' style='height:15px;' ></a>";
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<input type='text' id='s_value' name='s_value' style='width:100px;' />";
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";	
		icons += "<select id='s_combo' name='s_combo' ><option value='total'>:: 선택 ::</option>";
		icons += "<option value='send_user_nm' > 보내는 대상 </option>";
		icons += "<option value='recevie_user_nm' > 받는 대상 </option>";
		icons += "</select>"; 
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		//검색구분 선택일때 텍스트박스 비활성화
		if($("#s_combo").val() == "total")
		{
			$("#s_value").attr("disabled", true); 
		}
		
		$(function(){
			$('#s_combo').change(function(){
				if($("#s_combo").val() == "total")
				{
					$("#s_value").val(''); 
					$("#s_value").attr("disabled", true);
				}
			else
				{
					$("#s_value").removeAttr("disabled");
				}
			})
		})
		
 		icons = "<div style='float:right;padding-right:3px;'>결재일시 &nbsp;&nbsp;";
 		icons += "<input type='text' id='s_send_strt_date' name='s_send_strt_date' value='<%=send_strt_date%> 'style='width:70px;'/>&nbsp;~&nbsp;"
 		icons += "<input type='text' id='s_send_end_date' name='s_send_end_date' value='<%=send_end_date%> 'style='width:70px;'/>&nbsp;&nbsp;&nbsp;&nbsp;"
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		getAttachTransferList();
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$("#send_strt_date").val($("#s_send_strt_date").val());
			$("#send_end_date").val($("#s_send_end_date").val());
			
			if($("#s_combo").val() == "send_user_nm"){
				$("#send_user_nm").val($("#s_value").val());
				$("#recevie_user_nm").val("");
			}else if($("#s_combo").val() == "recevie_user_nm"){
				$("#recevie_user_nm").val($("#s_value").val());
				$("#send_user_nm").val("");
			}
			
			getAttachTransferList();
		});
		
		$("#s_send_strt_date").addClass("ime_readonly").unbind('click').click(function() {
			dpCal(this.id,'yymmdd','<%=CommonUtil.getCurDate("YMD") %>');
		});
		
		$("#s_send_end_date").addClass("ime_readonly").unbind('click').click(function() {
			dpCal(this.id,'yymmdd','<%=CommonUtil.getCurDate("YMD") %>'); 
		});   --%>
		
		$("#start_login_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCal(this.id, 'yymmdd', '<%=CommonUtil.getCurDate("YMD") %>');
		})
		$("#end_login_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCal(this.id, 'yymmdd', '<%=CommonUtil.getCurDate("YMD") %>');
		})
	});		
	
	// 새로고침버튼(최상단)
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	//  정기 작업 등록 조회
	function getReportJob(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=getReportJob';
		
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
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(items.attr('cnt'))+' ]');
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>