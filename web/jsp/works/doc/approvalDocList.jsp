<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String all_yn = CommonUtil.isNull(paramMap.get("all_yn"),"N");
	
	String s_approval_user_cd = SS_USER_CD;
	String s_approval_state = CommonUtil.isNull(paramMap.get("s_approval_state"));
	
	String sl_doc_cd = CommonUtil.isNull(paramMap.get("sl_doc_cd"));
	String s_doc_title = CommonUtil.isNull(paramMap.get("s_doc_title"));
	String s_doc_content = CommonUtil.isNull(paramMap.get("s_doc_content"));
	
	String s_doc_gb = CommonUtil.isNull(paramMap.get("s_doc_gb"));
	String s_report_ymd_m = CommonUtil.isNull(paramMap.get("s_report_ymd_m"));
	
	String s_doc_user_nm = CommonUtil.isNull(paramMap.get("s_doc_user_nm"));
	String s_approval_user_nm = CommonUtil.isNull(paramMap.get("s_approval_user_nm"));
	String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
	
	String s_ins_ymd_from = CommonUtil.isNull(paramMap.get("s_ins_ymd_from"));
	String s_ins_ymd_to = CommonUtil.isNull(paramMap.get("s_ins_ymd_to"));
	
	if("Y".equals(all_yn)) s_approval_user_cd = "";
	
	//기본설정 -> 금지어체크컨펌여부
	String confirm_yn = CommonUtil.getCustomCodeSV("CONFIRM_YN");
	//기본설정 -> 금지어
	String fb_cmd = CommonUtil.getCustomCodeSV("FB_CMD");
	//로그인사용자 금지어
	UserBean userDetail = CommonUtil.getUserDetail(SS_USER_CD);
	//로그인사용자 그룹 금지어
	UserBean userGroupDetail = CommonUtil.getUserGroupDetail(SS_USER_CD);
	
	String fb_cmd_group = ""; 
	if(!CommonUtil.isNull(userGroupDetail).equals("")) fb_cmd_group = userGroupDetail.getFb_cmd();    
	
	fb_cmd = CommonUtil.isNull(userDetail.getFb_cmd()) + "," + CommonUtil.isNull(fb_cmd_group);
%>

<form id="f_checkShellContents" name="f_checkShellContents" method="post" onsubmit="return false;">
	<input type='hidden' id='checkShellContents_result' name='checkShellContents_result' />
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
			
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_approval_user_cd' name='s_approval_user_cd' value='<%=s_approval_user_cd %>' />
					<input type='hidden' id='s_approval_state' 	 name='s_approval_state'   value='<%=s_approval_state %>' />
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:230px;'>
							<div style='float:left;padding-top:3px;width:70px;'>제 목</div>
								<input type='text' id='s_doc_title' name='s_doc_title' style='width:150px;' value='<%=s_doc_title %>' />
							<div style='clear:both;' />
							<div style='float:left;padding-top:3px;width:70px;'>내 용</div>
								<input type='text' id='s_doc_content' name='s_doc_content' style='width:150px;' value='<%=s_doc_content %>' />
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>기안자</div>
								<input type='text' id='s_doc_user_nm' name='s_doc_user_nm' style='width:150px;' value='<%=s_doc_user_nm %>' />
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>결재자</div>
								<input type='text' id='s_approval_user_nm' name='s_approval_user_nm' style='width:150px;' value='<%=s_approval_user_nm %>' />
							<div style='clear:both;' />
							
							<div style='float:left;padding-top:3px;width:70px;'>작업ID</div>
								<input type='text' id='s_job_id' name='s_job_id' style='width:150px;' value='<%=s_job_id %>' />
							<div style='clear:both;' />
							
							<%if("99".equals(SS_USER_GB)){ %>
							<div style='float:left;padding-top:3px;width:70px;'>문서전체</div>
								<div class='cl_radio'>
								<%
									aGb = "Y,N".split(",");
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='all_yn' id='all_yn_"+i+"' value='"+aGb[i]+"' "+( (all_yn.equals(aGb[i]))?" checked ":"" )+" /><label for='all_yn_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
								</div>
							<div style='clear:both;' />
							<%} %>
							
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
						</li>
					</ul>
				
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("CATEGORY.GB.02.GB.0203") %> [<%=CommonUtil.getMessage("DOC.APPROVAL.STATE."+s_approval_state) %>]</span>
					</div>
				
				</form>
				
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>	
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
					<span id='btn_excel' style='display:none'>Excel Export</span>
				</div>
			</h4>
		</td>
	</tr>
</table>



<script>
<%-- 	var fb_cmd = '<%=fb_cmd %>';  --%>
// 	var arr_fb_cmd = fb_cmd.split(','); 
	var confirm_yn = '<%=confirm_yn %>';  

	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = '';
		var doc_cd = getCellValue(gridObj,row,'doc_cd');
		
<%-- 		<% --%>
// 		//로그인사용자 금지어
// 		UserBean userDetail_2 = CommonUtil.getUserDetail(doc_user_cd);
// 		//로그인사용자 그룹 금지어
// 		UserBean userGroupDetail_2 = CommonUtil.getUserGroupDetail(doc_user_cd);

// 		String fb_cmd_group_2 = ""; 
// 		if(!CommonUtil.isNull(userGroupDetail).equals("")) fb_cmd_group_2 = userGroupDetail.getFb_cmd();    
	
// 		fb_cmd_2 = CommonUtil.isNull(userDetail.getFb_cmd()) + "," + CommonUtil.isNull(fb_cmd_group_2);
<%--  		%>  --%>
		
		
		if(columnDef.id=='doc_cd' || columnDef.id=='doc_title'){
			<%if("99".equals(SS_USER_GB)){%>
			ret = "<a href='#' onclick=\"popDocView('AA','<%=sContextPath %>','"+doc_cd+"', '<%=SS_USER_CD %>', '"+confirm_yn+"');\" />"+value+"</a>";
			<%}else{%>
			ret = "<a href='#' onclick=\"popDocView('A','<%=sContextPath %>','"+doc_cd+"', '<%=SS_USER_CD %>', '"+confirm_yn+"');\" />"+value+"</a>"; 			
			<%}%>
			
		}
		return ret;
	}
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter,field:'doc_cd',id:'doc_cd',name:'문서번호',width:110,minWidth:110,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellCustomFormatter,field:'doc_title',id:'doc_title',name:'제 목',width:280,minWidth:280,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'doc_gb_nm',id:'doc_gb_nm',name:'문서구분',width:180,minWidth:180,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'approval_state_nm',id:'approval_state_nm',name:'결재상태',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'approval_date',id:'approval_date',name:'결재일시',width:150,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		<%if("99".equals(SS_USER_GB)){ %>
	   		,{formatter:gridCellNoneFormatter,field:'approval_user_info',id:'approval_user_info',name:'결재자',width:180,minWidth:180,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		<%}%>
	   		
	   		,{formatter:gridCellNoneFormatter,field:'report_date',id:'report_date',name:'기안일시',width:150,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'doc_user_info',id:'doc_user_info',name:'기안자',width:180,minWidth:180,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		 
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'approval_state',id:'approval_state',name:'doc_state',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'doc_gb',id:'doc_gb',name:'doc_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'doc_user_cd',id:'doc_user_cd',name:'doc_user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
		
		$("#f_s .cl_radio").buttonset();
		$("[name='all_yn']").on('click',function(e){
			if($(this).val()=='Y'){
				$('#s_approval_user_cd').val('');
			}else{
				$('#s_approval_user_cd').val('<%=SS_USER_CD %>');
			}
		});
		
		
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');
		
		var icons = null;
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_doc_gb' name='s_doc_gb' ><option value=''>:: 문서구분 ::</option>";
		<%
		String[] doc_gbs = CommonUtil.getMessage("DOC.GB.SEARCH").split(",");
		for(int i=0;i<doc_gbs.length;i++){
		%>
		icons += "<option value='<%=doc_gbs[i] %>'><%=CommonUtil.getMessage("DOC.GB."+doc_gbs[i]) %></option>";
		<%}%>
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		setSelectedValue(document.getElementById('s_doc_gb'),'<%=s_doc_gb %>');
		
// 		icons = "<div style='float:right;padding-right:3px;'>";
// 		icons += "기 안 : <select id='s_report_ymd_m' name='s_report_ymd_m' >";
<%-- 		<% --%>
// 		String curYmd = CommonUtil.getCurDate("YMD");
// 		int[] aMon = {1,3,6};
// 		for(int i=0;i<aMon.length;i++){
<%-- 		%> --%>
<%-- 		icons += "<option value='<%=CommonUtil.getDateAddYMD(curYmd,0,-aMon[i],0) %>'><%=aMon[i] %>개월이전</option>"; --%>
<%-- 		<%}%> --%>
// 		icons += "</div>";
// 		$("#t_"+gridObj.id).append(icons);
<%-- 		setSelectedValue(document.getElementById('s_report_ymd_m'),'<%=s_report_ymd_m %>'); --%>

		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "종료일자 : <input type='text' id='s_ins_ymd_to' name='s_ins_ymd_to' style='width:70px;' value='<%=s_ins_ymd_to %>' />";
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "시작일자 : <input type='text' id='s_ins_ymd_from' name='s_ins_ymd_from' style='width:70px;' value='<%=s_ins_ymd_from %>' />";
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		$("#s_ins_ymd_from, #s_ins_ymd_to").removeClass("ime_readonly").removeAttr("readonly").unbind('click').click(function() {
    		dpCal(this.id, 'yymmdd', '<%=CommonUtil.getCurDate("YMD") %>');
  		}).blur(function(){
    		var v = this.value.trim();
    		if(v && !/^[0-9]{8}$/.test(v)){
      			alert("날짜는 YYYYMMDD 형식으로 입력하세요");
    		}
  		});
		
		$('#s_ins_ymd_from, #s_ins_ymd_to').on('keydown', function(e){
			if (e.key === 'Enter' || e.keyCode === 13) {
				e.preventDefault();
				$('#icon_searchMenu_m').click();
			}
		});
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "문서번호 : <input type='text' id='sl_doc_cd' name='sl_doc_cd' style='width:150px;' value='<%=sl_doc_cd %>' />";
		icons += "</div>";
		$("#t_"+gridObj.id).append(icons);
		
		$('#sl_doc_cd').bind('keypress',function(e){
			if(e.keyCode==13) getApprovalDocList();
		});
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getApprovalDocList();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getApprovalDocList();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$('#ly_searchMenu_01').bind('keypress',function(e){
			if(e.keyCode==13) {
				$('#ly_searchMenu_01').hide();
				getApprovalDocList();
			}
		});
		
		$( document ).click(function(e){
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		getApprovalDocList();
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
		});
	});
	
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
	
	function getApprovalDocList(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		$( "#btn_excel" ).hide();
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=approvalDocList';
		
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
							if(<%=SS_USER_GB.equals("99")%> && $('#s_approval_state').val() == '02') {
								$( "#btn_excel" ).show();
							}
						}
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(items.attr('cnt'))+' ]');
						//컬럼 자동 조정 기능  
						$('body').resizeAllColumns();  
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>

