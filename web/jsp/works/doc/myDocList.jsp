<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	
	String aGb[] = null;
	
	String all_yn = CommonUtil.isNull(paramMap.get("all_yn"),"N");
	
	String s_doc_state = CommonUtil.isNull(paramMap.get("s_doc_state"));
	
	String sl_doc_cd = CommonUtil.isNull(paramMap.get("sl_doc_cd"));
	String s_doc_title = CommonUtil.isNull(paramMap.get("s_doc_title"));
	String s_doc_content = CommonUtil.isNull(paramMap.get("s_doc_content"));
	
	String s_doc_gb = CommonUtil.isNull(paramMap.get("s_doc_gb"));
	String s_ins_ymd_m = CommonUtil.isNull(paramMap.get("s_ins_ymd_m"));
	
	String s_doc_user_nm = CommonUtil.isNull(paramMap.get("s_doc_user_nm"));
	String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
	
// 	String s_ins_ymd_from = CommonUtil.isNull(paramMap.get("s_ins_ymd_from"), CommonUtil.getCurDate("YMD"));
// 	String s_ins_ymd_to = CommonUtil.isNull(paramMap.get("s_ins_ymd_to"), CommonUtil.getCurDate("YMD"));
	
	String s_ins_ymd_from = CommonUtil.isNull(paramMap.get("s_ins_ymd_from")); 
	String s_ins_ymd_to = CommonUtil.isNull(paramMap.get("s_ins_ymd_to"));
	
// 	String aKind[] = CommonUtil.getMessage("JOB.KIND").split(",");
// 	String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
	
	String s_user_cd = SS_USER_CD;
	if("Y".equals(all_yn)) s_user_cd = "";
	
	CommonBean code	= (CommonBean)request.getAttribute("customCodeList");
	
	List<CommonBean> customCodeList		= (List)request.getAttribute("customCodeList");
	
	String s_work_time = CommonUtil.getCustomCodeSV("S_WORK_TIME") + CommonUtil.getCustomCodeSV_2("S_WORK_TIME");
	String e_work_time = CommonUtil.getCustomCodeSV("E_WORK_TIME") + CommonUtil.getCustomCodeSV_2("E_WORK_TIME");
	String cal_cd = CommonUtil.getCustomCodeSV("CAL_CD");
	
	String today = CommonUtil.getCurDate("YMD");
 	
	boolean bizDay_yn = CommonUtil.isBizDay(today, cal_cd); 
	
	//기본설정 -> 금지어체크컨펌여부
	String confirm_yn = CommonUtil.getCustomCodeSV("CONFIRM_YN"); 
// 	//로그인사용자 금지어
// 	UserBean userDetail = CommonUtil.getUserDetail((String)paramMap.get("s_user_cd"));
// 	//로그인사용자 그룹 금지어
// 	UserBean userGroupDetail = CommonUtil.getUserGroupDetail((String)paramMap.get("s_user_cd"));
 	
// 	String fb_cmd_group = "";
// 	if(!CommonUtil.isNull(userGroupDetail).equals("")) fb_cmd_group = userGroupDetail.getFb_cmd();    
	 
// 	fb_cmd = CommonUtil.isNull(userDetail.getFb_cmd()) + "," + CommonUtil.isNull(fb_cmd_group);

	/*결재선 최소 갯수 비교 변수*/
	int user_approval_count = Integer.parseInt(CommonUtil.getCustomCodeSV("USER_APPROVAL_COUNT"));

	//(업무)구분 목록
	List<CommonBean> topMenuList = (List)request.getAttribute("topMenuList");
	String s_job_kind_nm	= "";
	String menu_m_nm_array  = "";
	String config_id_array  = "";
	for(int i = 0; topMenuList != null & i < topMenuList.size(); i++) {
		CommonBean topMenuBean = topMenuList.get(i);
		
		String menu_m_cd 		= CommonUtil.isNull(topMenuBean.getMenu_m_cd());
		String menu_m_nm 		= CommonUtil.isNull(topMenuBean.getMenu_m_nm());
		String config_id		= CommonUtil.isNull(topMenuBean.getConfig_id());
		String menu_use_yn			= CommonUtil.isNull(topMenuBean.getUse_yn());
		String admin_yn			= CommonUtil.isNull(topMenuBean.getAdmin_yn());
		if( "N".equals(admin_yn) && "Y".equals(menu_use_yn)){
			if(!menu_m_nm_array.equals("")) menu_m_nm_array += ","; 
			menu_m_nm_array += menu_m_nm;
			if(!config_id_array.equals("")) config_id_array += ","; 
			config_id_array += config_id;
		}
		
// 		if(s_job_kind.equals(config_id)) s_job_kind_nm = menu_m_nm;
	}
	
	String aKind[] = config_id_array.split(",");
	String aKind_nm[] = menu_m_nm_array.split(",");
	
	//시스템구분 목록
		List<CommonBean> systemMenuList = (List)request.getAttribute("systemMenuList");
		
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
			
// 			if(s_svr_grp.equals(system_gb_id)) s_svr_grp_nm = system_gb_nm;
		}
		
		String[] sGN = system_gb_nm_array.split(",");
		String[] aGrp = system_gb_id_array.split(",");  // (servlet.xml → DB)
%>

<form id="f_checkShellContents" name="f_checkShellContents" method="post" onsubmit="return false;">
	<input type='hidden' id='checkShellContents_result' name='checkShellContents_result' />
	<input type='hidden' id='checkShellContents_result_2' name='checkShellContents_result_2' />
</form>


<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
			
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_user_cd'          name='s_user_cd'          value='<%=s_user_cd %>' /> 
					<input type='hidden' id='s_doc_state'        name='s_doc_state'        value='<%=s_doc_state %>' />
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:230px;'>
							<div >
								<div style='float:left;padding-top:4px;width:70px;'>제 목</div>
									<input type='text' id='s_doc_title' name='s_doc_title' style='width:150px;' value='<%=s_doc_title %>' />
								<div style='clear:both;' />
								<div style='float:left;padding-top:4px;width:70px;'>내 용</div>
									<input type='text' id='s_doc_content' name='s_doc_content' style='width:150px;' value='<%=s_doc_content %>' />
								<div style='clear:both;' />
								
								<div style='float:left;padding-top:4px;width:70px;'>기안자</div>
									<input type='text' id='s_doc_user_nm' name='s_doc_user_nm' style='width:150px;' value='<%=s_doc_user_nm %>' />
								<div style='clear:both;' />
								
								<div style='float:left;padding-top:4px;width:70px;'>작업ID</div>
									<input type='text' id='s_job_id' name='s_job_id' style='width:150px;' value='<%=s_job_id %>' />
								<div style='clear:both;' />
								
								<%if("02".equals(s_doc_state) && "99".equals(SS_USER_GB)){ %>
								<div style='float:left;padding-top:4px;width:70px;'>문서전체</div>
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
								
							</div>
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>검색</span>
							</div>
						</li>
					</ul>
				
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("CATEGORY.GB.02.GB.0202") %> [<%=CommonUtil.getMessage("DOC.STATE."+s_doc_state) %>]</span>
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
					
					<%
						if("00".equals(s_doc_state)){
							out.println("<select id='btn_gb' style='height:28px;' >");
							
							out.println("<option value='01' >"+CommonUtil.getMessage("DOC.GB.01")+"</option>");
							
							if("Y".equals(CommonUtil.getMessage("JOB.APPROVAL_UDT_YN"))){
								out.println("<option value='02' >"+CommonUtil.getMessage("DOC.GB.02")+"</option>");
								out.println("<option value='03' >"+CommonUtil.getMessage("DOC.GB.03")+"</option>");
							}
							if("Y".equals(CommonUtil.getMessage("JOB.APPROVAL_ORDER_YN.U"))){
								out.println("<option value='11' >"+CommonUtil.getMessage("DOC.GB.11")+"</option>");
							}
							
							//ctm 삼증
							if( "Y".equals(CommonUtil.getMessage("CTM.YN")) ){
							//	out.println("<option value='12' >"+CommonUtil.getMessage("DOC.GB.12")+"</option>");
							//	out.println("<option value='13' >"+CommonUtil.getMessage("DOC.GB.13")+"</option>");
							}
							
							//수행의뢰서(업무권한)
							if("Y".equals(CommonUtil.getMessage("JOB.APPROVAL_GRP_ORDER_YN.U"))){
								out.println("<option value='31' >"+CommonUtil.getMessage("DOC.GB.31")+"</option>");  
							}
							
							if(!"".equals(CommonUtil.getMessage("JOB.APPROVAL_ERRS"))){
								out.println("<option value='41' >"+CommonUtil.getMessage("DOC.GB.41")+"</option>");
							}
							out.println("</select>"); 
							
							out.println("<span id='btn_write'>결재요청</span>");
						}
					%>
				</div>
			</h4>
		</td>
	</tr>
</table>

<script>
	
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = '';
		var doc_cd = getCellValue(gridObj,row,'doc_cd');
		var doc_state = getCellValue(gridObj,row,'doc_state');
		if(columnDef.id=='doc_cd' || columnDef.id=='doc_title'){
			if(doc_state=='00'){
				ret = "<a href='#' onclick=\"popDocModify('"+doc_cd+"');\" />"+value+"</a>";
			}else{
				ret = "<a href='#' onclick=\"popDocView('V','<%=sContextPath %>','"+doc_cd+"', '<%=SS_USER_CD %>');\" />"+value+"</a>";
			}
			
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
	   		,{formatter:gridCellNoneFormatter,field:'doc_state_nm',id:'doc_state_nm',name:'문서상태',width:80,minWidth:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'report_date',id:'report_date',name:'기안일시',width:150,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'doc_user_info',id:'doc_user_info',name:'기안자',width:180,minWidth:180,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'ins_date',id:'ins_date',name:'등록일시',width:150,minWidth:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'doc_state',id:'doc_state',name:'doc_state',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'doc_gb',id:'doc_gb',name:'doc_gb',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		$("[name='all_yn']").on('click',function(e){
			if($(this).val()=='Y'){
				$('#s_user_cd').val('');
			}else{
				$('#s_user_cd').val('<%=SS_USER_CD %>');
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
// 		icons += "등 록 : <select id='s_ins_ymd_m' name='s_ins_ymd_m' >";
<%-- 		<% --%>
// 		String curYmd = CommonUtil.getCurDate("YMD");
// 		int[] aMon = {1,3,6};
// 		for(int i=0;i<aMon.length;i++){
<%-- 		%> --%>
<%-- 		icons += "<option value='<%=CommonUtil.getDateAddYMD(curYmd,0,-aMon[i],0) %>'><%=aMon[i] %>개월이전</option>"; --%>
<%-- 		<%}%> --%>
// 		icons += "</div>";
// 		$("#t_"+gridObj.id).append(icons);
<%-- 		setSelectedValue(document.getElementById('s_ins_ymd_m'),'<%=s_ins_ymd_m %>'); --%>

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
			if(e.keyCode==13) getMyList();
		});
		
		$('#ly_searchMenu_01').bind('keypress',function(e){
			if(e.keyCode==13) {
				$('#ly_searchMenu_01').hide();
				getMyList();
			}
		});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getMyList();
		});
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getMyList();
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
		
		getMyList();
		
		$( "#btn_write" ).button().unbind('click').click(function(){
			popDocWrite($("#btn_gb").val(),$("#btn_gb option:selected").text());
			
			setTimeout(function(){
				if($('#approval_line_cd option').size() == 1){
					alert('<%=CommonUtil.getMessage("ERROR.55") %>');
					postHref('<%=sContextPath %>/works.do?c=c0201', '_self');    
					
				}else{
					$('#approval_line_cd').trigger('change');
				}
			}, 100);
		});
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	
	
// 	async function cmd_check(flag) {
		
// 		var f = document.f_2; 
		
// 		// 작업등록, 수행의뢰(비정기) 해당작업 쉘파일에 문자열 중 금지어 체크
// 		document.getElementById('checkShellContents_result').value = "";
// 		var returnValue = await checkShellContents_bnk("f_2", flag);   
		
// 		if ($('#checkShellContents_result').val() != "" ) {  
// 			if( !confirm($('#checkShellContents_result').val() + "\n\n계속 진행 하시겠습니까?") ) return;
// 		}
		
// 		return new Promise((resolve, reject) => { 
// 			resolve(true);
// 		}); 
// 	}
	
	
	function cmd_check_2(flag) {
		
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=nodeFileout';
		
		var xhr = new XHRHandler( url, f_2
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
						
						items.find('item').each(function(i){
							var r_out = $(this).find('r_out').text();
							alert(r_out); 
							$('#r_out').val(toHtmlV(r_out));
						});
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	
	
	 function goPrc(flag){
<%-- 		var today = <%=today%>; --%>
<%-- 		var cal_cd = <%=cal_cd%>;  --%>
// 		boolean bizDay_yn = CommonUtil.isBizDay(today, cal_cd);
 
		var workHour_yn  = "";
		var s_work_time = "<%=s_work_time%>";
		var e_work_time = "<%=e_work_time%>";
		var bizDay_yn = "<%=bizDay_yn%>";
		var end = "";
		
		if(flag == "ins" ){
			var today = new Date();
			
			var hh = ('0' + today.getHours()).slice(-2); 
			var mm = ('0' + today.getMinutes()).slice(-2);
			var curTime = ('0' + today.getHours()).slice(-2) + ('0' + today.getMinutes()).slice(-2);
			
			//업무시간 외 또는 휴일이면 해당문서는 즉시 승인, 결재선 후결처리 2021.08.06 이상훈 
			if(curTime < s_work_time || curTime > e_work_time || bizDay_yn == 'false'){ 
				if( !confirm("업무시간이 아니거나 휴무일입니다." + "\n\n계속 진행 하시겠습니까?") ) return;  
				workHour_yn = 'N';   
			}
		}
		 
		var f = document.f_2;
		// 수행의뢰(비정기) 해당작업 쉘파일에 문자열 중 (INSERT or UPDATE or DELETE) 체크
// 		document.getElementById('checkShellContents_result').value = "";
// 		checkShellContents(f, flag);  
// 		if ($('#checkShellContents_result').val() != "" ) {  
// 			if( !confirm($('#checkShellContents_result').val() + "\nBatch Job 등급이 적정한지 확인해 주세요." + "\n\n계속 진행 하시겠습니까?") ) return;    
// 		} 

// 		var resultItems = await cmd_check(); 

// 		cmd_check_2();
		if ($('#checkShellContents_result').val() != "" ) {
			<%if(confirm_yn.equals("Y")){%>  
				if( !confirm($('#checkShellContents_result').val() + "\n\n계속 진행 하시겠습니까?")) return;	
			<%}else{%>
				alert($('#checkShellContents_result').val());
				return false; 
			<%}%>
			       
		} 
		
		if( !confirm("처리하시겠습니까?") ) return;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c0202_p&flag="+flag+"&workHour_yn="+workHour_yn;
		f.submit();
	}
	
	function getMyList(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=myDocList';
		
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
						//컬럼 자동 조정 기능  
						$('body').resizeAllColumns();  
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	var aKey = new Array();
	
	function popDocWrite(doc_gb,doc_gb_nm){

		aKey.length = 0;
		
		var sHtml="<div id='dl_tmp' style='overflow:hidden;display:none;padding:0;'>";
		
		sHtml+="<form id='f_2_s' name='f_2_s' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' id='s_job_kind' name='s_job_kind' />";
		sHtml+="<input type='hidden' id='s_data_center' name='s_data_center' />";
		
		sHtml+="<input type='hidden' id='user_fb_cmd' name='user_fb_cmd'>";  
		sHtml+="<input type='hidden' id='group_fb_cmd' name='group_fb_cmd'>"; 
		
		sHtml+="<ul id='ly_searchJobs' style='position:absolute;z-index:2999;display:none;'>";
		sHtml+="	<li style='width:240px;'>";
		
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;' class='cl_svr_grp'>시스템</div>";
		sHtml+="			<select id='s_svr_grp' name='s_svr_grp' style='width:160px;' class='cl_svr_grp' >";
<%
		for(int i=0;i<aGrp.length;i++){
%>
<%-- 		sHtml+="			<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("SVR.SYS.GB."+aGrp[i]+"") %></option>"; --%>
		sHtml+="			<option value='<%=aGrp[i] %>' ><%=sGN[i] %></option>";
<%
		}	
%>
		sHtml+="			</select>";
		sHtml+="		<div style='clear:both;' class='cl_svr_grp' />";
		
		if(doc_gb!='31'){
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>업무그룹</div>";
		sHtml+="			<select id='s_job_work' name='s_job_work' style='width:160px;'><option value=''>전체</option></select>";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업그룹</div>";
		sHtml+="			<select id='s_job_grp' name='s_job_grp' style='width:160px;'></select>";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업ID(%)</div>";
		sHtml+="			<input type='text' id='sl_job_id' name='sl_job_id' class='ime_disabled' style='width:160px;' />";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업명(%)</div>";
		sHtml+="			<input type='text' id='sl_job_nm' name='sl_job_nm' style='width:160px;' />";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업IDs</div>";
		sHtml+="			<textarea id='s_job_ids' name='s_job_ids' class='ime_disabled' style='width:160px;height:70px;' ></textarea>";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업서버(%)</div>";
		sHtml+="			<input type='text' id='sl_cmd_node' name='sl_cmd_node' style='width:160px;' />";
		sHtml+="		<div style='clear:both;' />";
		}
		sHtml+="		<div style='text-align:right;padding:5px 2px 2px 0px'>";
		sHtml+="			<span id='btn_searchJobs'>검색</span>";
		sHtml+="		</div>";
		sHtml+="	</li>";
		sHtml+="</ul>";
		sHtml+="</form>";
		
		sHtml+="<form id='f_2' name='f_2' method='post' onsubmit='return false;'>";
		sHtml+="<input type='hidden' id='doc_cd' name='doc_cd' />";
		sHtml+="<input type='hidden' id='doc_state' name='doc_state' />";
<%-- 		sHtml+="<input type='hidden' id='fb_cmd' name='fb_cmd' value='<%=fb_cmd %>'/>"; --%>
		sHtml+="<input type='hidden' id='doc_gb' name='doc_gb' value='"+doc_gb+"' />";
		
		sHtml+="<div id='hid_inputs' style='display:none;'></div>";
		
		sHtml+="<table style='width:100%;height:585px;border:none;'><tr><td style='vertical-align:top;height:100%;65%;' >";
		
		sHtml+="<table style='width:100%;height:100%;border:none;'><tr style='height:10px;'><td style='vertical-align:top;'><h4  class='ui-widget-header ui-corner-all'  ><div class='title_area' ><span style='float:left;'>";
		if(doc_gb=='41'){
			sHtml+="보고서";
		}else if(doc_gb=='11'||doc_gb=='12'||doc_gb=='13'||doc_gb=='31'){
			sHtml+="의뢰서";
		}else if (doc_gb == '51') {
			sHtml+="파일전송";
		}else{
			sHtml+="요청서";
		}
		sHtml+="</span>";
		
		sHtml+="<span style='float:right;margin:2px 3px 0px 0px;'><input type='hidden' id='doc_etc_3' name='doc_etc_3'/><input type='hidden' id='doc_etc_4' name='doc_etc_4'/>  ";
		
		if (doc_gb != '51') {
			sHtml+="<select id='doc_etc_34' name='doc_etc_34' >";
		<%
				for(int i=0;i<aKind.length;i++){
					if( "CTM".equals(aKind[i]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
					
					if( "IPL".equals(aKind[i]) || CommonUtil.toArrayList(CommonUtil.getMessage("JOB.GRP_ORDER.KIND").split(",")).contains(aKind[i]) ){
// 						out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
						out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
					}else if("CHK_C".equals(aKind[i])){
// 						out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
						out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
					}else{
						if("CTM".equals(aKind[i])){
							aGb = CommonUtil.getMessage("CTM.GB").split(",");
							for(int n=0;n<aGb.length;n++){
// 								out.println("if(doc_gb!='31') sHtml += \"<option value='"+aKind[i]+","+aGb[n] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i])+" ["+CommonUtil.getMessage("CTM."+aGb[n]+".NM")+"]" +"</option>\" ");
								out.println("if(doc_gb!='31') sHtml += \"<option value='"+aKind[i]+","+aGb[n] +"' >"+aKind_nm[i]+" ["+CommonUtil.getMessage("CTM."+aGb[n]+".NM")+"]" +"</option>\" ");
							}
						}else{
// 							out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
							out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
						}
					}
				}	
		%>
			sHtml+="</select>";
		}
		
		sHtml+="			</span></div>";
		sHtml+="		<div style='clear:both;' />";
		sHtml+="</h4></td></tr>";
		
		sHtml+="<tr><td id='ly_g_tmp1' style='vertical-align:top;' >";
		sHtml+="<div id='g_tmp1' class='ui-widget-header ui-corner-all' ></div>";
		sHtml+="</td></tr>";
		sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
		sHtml+="<div align='right' class='btn_area_s' >";
// 		if(doc_gb!='31' && doc_gb!='51') sHtml+="<span id='btn_job_view' style='float:left;' >"+( (doc_gb=='03'||doc_gb=='13')?"작업수정":"작업보기" )+"</span>";
		if(doc_gb!='31' && doc_gb!='51') sHtml+="<span id='btn_job_view' style='float:left;' >"+( "작업보기" )+"</span>";
		sHtml+="&nbsp";  
		if(doc_gb=='01'||doc_gb=='03'||doc_gb=='11'||doc_gb=='31') sHtml+="<span id='btn_job_graph' style='float:left; margin-left:4px;' >작업그래프</span>";  
		if(doc_gb=='03'||doc_gb=='13') sHtml+="<span id='ly_doc03_text' style='float:left;color:red;' >*문서저장후 목록에 있는 작업을 수정합니다.</span>";
		sHtml+="<span id='btn_admin' style='display:none;' >관리자즉시결재</span>";  
		if(doc_gb!='41')  sHtml+="<span id='btn_ins' >저장</span>";
		sHtml+="<span id='btn_udt' style='display:none;'>저장</span>";
		sHtml+="&nbsp";
		sHtml+="<span id='btn_del' style='display:none;'>삭제</span>";
		sHtml+="</div>";
		sHtml+="</h5></td></tr></table>";
		
		sHtml+="</td><td style='vertical-align:top;width:2px;height:100%;' ></td><td style='vertical-align:top;height:100%;width:35%;' >";
		
		sHtml+="<table style='width:100%;height:100%;border:none;'><tr style='height:10px;'><td style='vertical-align:top;'><h4  class='ui-widget-header ui-corner-all'  >";
		sHtml+="<div id='t_g_tmp2' class='title_area' ><select id='approval_line_cd' name='approval_line_cd' style='height:17px' ></select></div>";
		sHtml+="<div id='t_g_tmp2_1' class='title_area' style='display:none;'>"+( (doc_gb=='31')?"업무선택":"작업선택" )+"</div>";
		
		sHtml+="</h4></td></tr>";
		sHtml+="<tr><td id='ly_g_tmp2' style='vertical-align:top;' >";
		sHtml+="<div id='g_tmp2' class='ui-widget-header ui-corner-all' ></div>";
		sHtml+="<div id='g_tmp2_1' class='ui-widget-header ui-corner-all' style='display:none;' ></div>";
		sHtml+="</td></tr>";
		sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
		sHtml+="<div align='right' class='btn_area_s' >";
		sHtml+="<span id='btn_jobs' style='float:left;' >"+( (doc_gb=='31')?"업무선택":"작업선택" )+"</span>";
		sHtml+="<span id='btn_line' style='float:left;display:none;' >결재선선택</span>";
		sHtml+="<span id='btn_report' style='float:right;' >결재요청</span>";
		sHtml+="</div>";
		sHtml+="</h5></td></tr></table>";
		
		sHtml+="</td></tr></table>";
		
		sHtml+="</form>";
		
		sHtml+="<ul id='ly_ContextMenu_jobs' style='position:absolute;z-index:2999;display:none;'>";
		sHtml+="<li id='contextMenu_jobs_01' ><a href='#'>전체선택</a></li>";
		sHtml+="<li id='contextMenu_jobs_02' ><a href='#'>Selected : 제외</a></li>";
		sHtml+="</ul>";
		
		sHtml+="<ul id='ly_ContextMenu_sJobs' style='position:absolute;z-index:2999;display:none;'>";
		sHtml+="<li id='contextMenu_sJobs_01' ><a href='#'>전체선택</a></li>";
		sHtml+="<li id='contextMenu_sJobs_02' ><a href='#'>Selected : 추가</a></li>";
		sHtml+="</ul>";
		
		sHtml+="</div>";
		
		$('#dl_tmp').remove();
		$('body').append(sHtml);
		
// 		if(doc_gb=='03'||doc_gb=='13'){
		if(doc_gb=='13'){
			$('#btn_job_view').hide();
			$('#btn_report').hide();
		}
		 
		if(doc_gb=='03'){    
			$('#btn_jobs').hide(); 
		}
		
		var icons = null;
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchJobs' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$("#t_g_tmp2_1").append(icons);
		
		$('#icon_searchJobs').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchJobs').button().unbind('click').click(function(){
				$('#ly_searchJobs').hide();
				if(doc_gb=='41'){ 
					if($('#doc_etc_3').val()=='CTM') getAutoJobErrList_ctm($('#doc_etc_1').val());
					else getAutoJobErrList($('#doc_etc_1').val());
				}else if(doc_gb=='31'){ 
					getAutoWorkList();
				}else{ 
					if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
					else getAutoDefJobList(doc_gb);
				}
				
			});
			
			$( "#ly_searchJobs" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "right top",at: "center",of: e,collision: "fit" });
		});
		
		var headerObj = new Array();
		var hTmp1 = "";
		var hTmp2 = "";
		
		//hTmp1 += "<div class='cellTitle_1' >문서번호</div>";
		//hTmp2 += "<div class='cellContent_1' ><span id='ly_doc_cd'></span></div>";
		hTmp1 += "<div class='cellTitle_1' >기안자</div>";
		hTmp2 += "<div class='cellContent_1' >[<%=SS_DEPT_NM %>][<%=SS_DUTY_NM %>] <%=SS_USER_NM %></div>";
		hTmp1 += "<div class='cellTitle_1' >제 목</div>";
		hTmp2 += "<div class='cellContent_1'><div class='gridInput_area' ><input type='text' name='doc_title' id='doc_title' style='width:100%;border:0px none;'></div></div>";
		hTmp1 += "<div class='cellTitle_1' style='height:180px;'>내 용</div>";
		hTmp2 += "<div class='cellContent_1' style='height:180px;'><div class='gridInput_area' ><textarea name='doc_content' id='doc_content' wrap='off' style='width:100%;height:175px;'></textarea></div></div>";
		if(doc_gb=='11'){
			hTmp1 += "<div class='cellTitle_1' >기준일</div>";
			hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' > ( Hold : <select id='doc_etc_2' name='doc_etc_2' ><option value='Y' >Y</option><option value='N' >N</option></select> )</div>";
			hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
			hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
		}else if(doc_gb=='12'||doc_gb=='13'){
			hTmp1 += "<div class='cellTitle_1' >기준일</div>";
			hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' ></div>";
			hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
			hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
		}else if(doc_gb=='41'){
			hTmp1 += "<div class='cellTitle_1' >기준일</div>";
			hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' ></div>";
			hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
			hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
		}else if(doc_gb=='31'){
			hTmp1 += "<div class='cellTitle_1' >기준일</div>";
			hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' ></div>";
			hTmp1 += "<div class='cellTitle_1' style='height:210px;'>업무</div>";
			hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
		}else{
			hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
			hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
		}
		headerObj.push({name:hTmp1,id_s:'c_1',id_e:'c_1'});
		headerObj.push({name:hTmp2,id_s:'c_2',id_e:'c_2'});
		var gridObj_s = {
			id : "g_tmp1"
			,colModel:[
		  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구 분',width:95,minWidth:60,headerCssClass:'cellCenter',cssClass:'cellCenter'} 
				,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내 용',width:720,minWidth:450,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			   	
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
			,headerRowHeight:500
			,colspan:headerObj
			,vscroll:false
		};
		
// 		viewGrid_1(gridObj_s,'ly_'+gridObj_s.id,{enableColumnReorder:true},'AUTO');
		viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
		
		$("#doc_etc_34").unbind('change').change(function() {
			
			var doc_etc_34 = $(this).val();
			var doc_etc_3 = doc_etc_34;
			var doc_etc_4 = '';
			if(doc_etc_34.indexOf(',')>-1){
				doc_etc_3 = doc_etc_34.split(',')[0];
				doc_etc_4 = doc_etc_34.split(',')[1];
			}
			
			$('#s_job_kind').val(doc_etc_3);
			
			$('.cl_svr_grp').show();
			$('#s_svr_grp').prop('disabled',false);
			if(doc_etc_3=='DR'){
				$('#s_svr_grp option').prop('disabled',true);
				$('#s_svr_grp option[value=""]').prop('disabled',false);
				$('#s_svr_grp option[value*=DR]').prop('disabled',false);
				$('#s_svr_grp option:enabled:first').prop('selected',true);
			}else if(doc_etc_3=='CTM'){
				$('#s_data_center').val(doc_etc_4);
				$('.cl_svr_grp').hide();
				$('#s_svr_grp').prop('disabled',true);
				setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=CTM_JOB_WORK&s_c_etc_5='+encodeURIComponent(doc_etc_4)+'&f_opt='+encodeURIComponent(':: 업무그룹 ::') );
				$("#s_job_work").trigger('change');
			}else{
				$('#s_svr_grp option').prop('disabled',false);
				$('#s_svr_grp option:enabled:first').prop('selected',true);
			}
			if(doc_etc_3!='CTM' && doc_gb!='31') $("#s_svr_grp").trigger('change');
			
			var chg_yn = 'N';
			if( $('#doc_etc_3').val()!=doc_etc_3 || (doc_etc_3=='CTM' && $('#doc_etc_4').val()!=doc_etc_4) ){
				chg_yn='Y';
			}
			
			$('#doc_etc_3').val(doc_etc_3);
			$('#doc_etc_4').val(doc_etc_4);
			
			getApprovalLineConfUserList(doc_gb,$('#approval_line_cd').val());
			
			if( chg_yn=='Y' ){
				if(aKey.length>0){
					aKey.length=0;
					gridObj_s_3.rows.length=0;
					gridObj_s_3.grid_idx=0;
					setGridRows(gridObj_s_3);
				}
				
				if( $('#g_tmp2_1').data('hid')!=null && $('#g_tmp2_1').data('hid')=='N' ){
					if(doc_gb=='41'){
						if($('#doc_etc_3').val()=='CTM') getAutoJobErrList_ctm($('#doc_etc_1').val());
						else getAutoJobErrList($('#doc_etc_1').val());
					}else if(doc_gb=='31'){
						getAutoWorkList();
					}else{
						if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
						else getAutoDefJobList(doc_gb);
					}
				}		
			}
		});
		$("#s_svr_grp").unbind('change').change(function() {
			setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=JOB_WORK&s_c_etc_4='+$("#s_job_kind").val()+'&s_c_etc_5='+encodeURIComponent($(this).val())+'&f_opt='+encodeURIComponent(':: 업무그룹 ::') );
			$("#s_job_work").trigger('change');
		});
		$("#s_job_work").change(function() {
			if($('#s_job_kind').val()=='CTM') setSelectItemList('<%=sContextPath %>/common.do?c=cData_ctm&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_data_center='+$('#s_data_center').val()+'&s_job_work='+encodeURIComponent($(this).val()) );
			else setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_job_kind='+$('#s_job_kind').val()+'&s_svr_grp='+$('#s_svr_grp').val()+'&s_job_work='+encodeURIComponent($(this).val()) );
		});
		$("#doc_etc_34").trigger('change');
		
		var gridObj_s_2 = {
			id : "g_tmp2"
			,colModel:[
				{formatter:gridCellNoneFormatter,field:'approval_order',id:'approval_order',name:'결재순서',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'approval_gb_nm',id:'approval_gb_nm',name:'결재구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'approval_user_nm',id:'approval_user_nm',name:'결재자',width:233,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			   	
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	]
			,rows:[]
		};
		
// 		viewGrid_1(gridObj_s_2,"ly_"+gridObj_s_2.id);
		viewGrid_1(gridObj_s_2,'ly_'+gridObj_s_2.id,{enableColumnReorder:true},'AUTO');
		
		var gridObj_s_3 = {
				id : "g_jobs"
				,colModel:[
					{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work':'job_id',id:(doc_gb=='31')?'job_work':'job_id',name:(doc_gb=='31')?'업무코드':'작업ID',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellLeft'}
					,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work_nm':'job_nm',id:(doc_gb=='31')?'job_work_nm':'job_nm',name:(doc_gb=='31')?'업무명':'작업명',width:198,minWidth:198,headerCssClass:'cellCenter',cssClass:'cellLeft'}
			   		
					,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:100,minWidth:100,headerCssClass:(doc_gb=='31')?'cellHid':'cellCenter',cssClass:(doc_gb=='31')?'cellHid':'cellLeft'}
			   		,{formatter:gridCellNoneFormatter,field:'cmd_owner',id:'cmd_owner',name:'실행계정',width:100,minWidth:100,headerCssClass:(doc_gb=='31')?'cellHid':'cellCenter',cssClass:(doc_gb=='31')?'cellHid':'cellLeft'}
		   			,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'실행명령어',width:200,minWidth:200,headerCssClass:(doc_gb=='31')?'cellHid':'cellCenter',cssClass:(doc_gb=='31')?'cellHid':'cellLeft'}
			   		
			   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		
			   		,{formatter:gridCellNoneFormatter,field:'job_kind',id:'job_kind',name:'job_kind',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'svr_grp',id:'svr_grp',name:'svr_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		
			   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'log_seq',id:'log_seq',name:'log_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		
			   		,{formatter:gridCellNoneFormatter,field:'order_id',id:'order_id',name:'order_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'discription',id:'discription',name:'discription',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   		,{formatter:gridCellNoneFormatter,field:'sched_table',id:'sched_table',name:'sched_table',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			   	]
				,rows:[]
				,grid_idx:0
			};
		
// 		viewGrid_1(gridObj_s_3,"ly_"+gridObj_s_3.id);
		viewGrid_1(gridObj_s_3,'ly_'+gridObj_s_3.id,{enableColumnReorder:true},'AUTO');
		
		$('#'+gridObj_s_3.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			
			var grid = $('#'+gridObj_s_3.id).data('grid');
			
			$('#contextMenu_jobs_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj_s_3);
			});
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj_s_3.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				$('#contextMenu_jobs_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					var grid_idxs = [];
					for(var i=0;i<aSelRow.length;i++){
						grid_idxs.push(getCellValue(gridObj_s_3,aSelRow[i],'grid_idx'));
					}
					for(var i=0;i<grid_idxs.length;i++){
						var key = '';
						if(doc_gb=='41'){
							if($('#doc_etc_3').val()=='CTM'){
								key = getCellValueGridIdx(gridObj_s_3,grid_idxs[i],'order_id')+getCellValueGridIdx(gridObj_s_3,grid_idxs[i],'log_seq');
							}else{
								key = getCellValueGridIdx(gridObj_s_3,grid_idxs[i],'job_id')+getCellValueGridIdx(gridObj_s_3,grid_idxs[i],'log_seq');
							}
							
						}else{
							key = getCellValueGridIdx(gridObj_s_3,grid_idxs[i],(doc_gb=='31')?'job_work':'job_id');
						}
						aKey.splice(aKey.indexOf(key),1);
						delGridRowGridIdx(gridObj_s_3,grid_idxs[i]);
					}
				});
			}else{
				$('#contextMenu_jobs_02').addClass('ui-state-disabled').unbind('click');
			}
				
			$( "#ly_ContextMenu_jobs" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		//수행의뢰서(업무권한)
		if(doc_gb=='31'){
			$('#'+gridObj_s_3.id).data('grid').onDblClick.subscribe(function (e, args) { 
				e.preventDefault();  
				
				var grid = $('#'+gridObj_s_3.id).data('grid');
				var cell = grid.getCellFromEvent(e);
				
				var job_kind = getCellValue(gridObj_s_3,cell.row,'job_kind');
				var job_work = getCellValue(gridObj_s_3,cell.row,'job_work');
				var svr_grp = getCellValue(gridObj_s_3,cell.row,'svr_grp');
				
				top.popDefJobGraph(
						job_kind
						,job_work
						,''
						,''
						,svr_grp
						,''
						,''
						,'list_del'
						);
			});	
		}
		
		setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=approval_line_cd&itemGb=approvalLineConfList&s_user_cd=<%=SS_USER_CD %>');
		
		$('#approval_line_cd').change(function(){
			getApprovalLineConfUserList(doc_gb,$(this).val());
		});
		
		$( "#btn_job_view" ).button().unbind('click').click(function(){
			
			$('#f_tmp',top.document).empty();
			
			var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
			if(len>0){
				var sTmp = '';
				
				if(doc_gb=='41'){
					if($('#doc_etc_3').val()=='CTM'){
						$('#f_tmp',top.document).append("<textarea id='s_order_id_seqs' name='s_order_id_seqs' style='display:none;' />");
						
						for(var i=0;i<len;i++){
							sTmp += "\n"+getCellValue(gridObj_s_3,i,'order_id')+getCellValue(gridObj_s_3,i,'log_seq');	
						}
						$('#s_order_id_seqs',top.document).val(sTmp);
						
						$('#f_tmp',top.document).append("<input type='hidden' id='s_data_center' name='s_data_center' />");
						$('#s_data_center',top.document).val($('#doc_etc_4').val());
						
						top.popActJobErr($('#doc_etc_1').val());
					}else{
						$('#f_tmp',top.document).append("<textarea id='s_job_id_seqs' name='s_job_id_seqs' style='display:none;' />");
						
						for(var i=0;i<len;i++){
							sTmp += "\n"+getCellValue(gridObj_s_3,i,'job_id')+getCellValue(gridObj_s_3,i,'log_seq');	
						}
						
						top.popActJobErr($('#doc_etc_1').val());
					}
					
				}else{
					if($('#doc_etc_3').val()=='CTM'){
						$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
						
						for(var i=0;i<len;i++){
							sTmp += "\n"+getCellValue(gridObj_s_3,i,'job_id');	
						}
						$('#s_job_ids',top.document).val(sTmp);
						
						if(doc_gb=='01'){
							$('#f_tmp',top.document).append("<input type='hidden' name='apply_gb' value='DOC_EMPTY' />");
							top.popDefJobM_ctm($('#doc_etc_3').val(),'',$('#doc_etc_4').val(),'');
						}else{
							top.popDefJobV_ctm($('#doc_etc_3').val(),'',$('#doc_etc_4').val());
						}
					}else{
						$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
						
						for(var i=0;i<len;i++){
							sTmp += "\n"+getCellValue(gridObj_s_3,i,'job_id');	
						}
						$('#s_job_ids',top.document).val(sTmp);
						
						if(doc_gb=='03') top.popDefJobMUdt('Y');
						else top.popDefJobM();
						
// 						top.popDefJobM();
					}
					
				}
				
			}
			
		});
		
		$( "#btn_job_graph" ).button().unbind('click').click(function(){
			//수행의뢰서(업무권한) 
			if(doc_gb=='31'){
				var aSelRow = new Array;
				aSelRow = $('#'+gridObj_s_3.id).data('grid').getSelectedRows();
				if(aSelRow.length>1){
					alert('하나의 업무만 선택해주세요.');
					return false; 
				}else if(aSelRow.length==0){
					alert('업무를 선택해주세요.');
					return false;
				}else if(aSelRow.length==1){
					for(var k=0; k<aSelRow.length; k++){
						var grid = $('#'+gridObj_s_3.id).data('grid');
						var job_kind = getCellValue(gridObj_s_3,aSelRow[k],'job_kind');
						var job_work = getCellValue(gridObj_s_3,aSelRow[k],'job_work');
						var svr_grp = getCellValue(gridObj_s_3,aSelRow[k],'svr_grp'); 
						
						top.popDefJobGraph(
								job_kind 
								,job_work
								,''   
								,''
								,svr_grp
								,'' 
								,doc_gb 
								,'list_del'
								);
					}
				}
			}else if(doc_gb=='03'){
				var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
				if(len>0){
						var obj 	= $('#'+gridObj_s_3.id).data('gridObj');
						var grid 	= $('#'+gridObj_s_3.id).data('grid');
						 
						var job_kind = getCellValue(gridObj_s_3, 0,'job_kind');  
						var job_work = getCellValue(gridObj_s_3, 0,'job_work');
						var svr_grp = getCellValue(gridObj_s_3, 0,'svr_grp');
						
						var job_ids = '';
						for(let i = 0; i < grid.getDataLength(); i++) {
							var job_id = getCellValue(gridObj_s_3, i, 'job_id');
							if(job_ids != '') {
								job_ids += "\n"; 
							}
							job_ids += job_id;  
						}
						 
						top.popDefJobGraphUdt(
								job_kind
								,job_work
								,''
								,''
								,svr_grp
								,job_ids
								,doc_gb
								,'list_del'
								,'Y'
								);
					}
			}else{
				var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
				if(len>0){
						var obj 	= $('#'+gridObj_s_3.id).data('gridObj');
						var grid 	= $('#'+gridObj_s_3.id).data('grid');
						 
						var job_kind = getCellValue(gridObj_s_3, 0,'job_kind');  
// 							var job_work = getCellValue(gridObj_s_3, 0,'job_work');
// 							var svr_grp = getCellValue(gridObj_s_3, 0,'svr_grp');
						
						var job_ids = '';
						for(let i = 0; i < grid.getDataLength(); i++) {
							var job_id = getCellValue(gridObj_s_3, i, 'job_id');
							if(job_ids != '') {
								job_ids += "\n"; 
							}
							job_ids += job_id;  
						}
						 
						top.popDefJobGraph(
								job_kind
								,''
								,''
								,''
								,''
								,job_ids
								,doc_gb
								,'list_del'
								);
					}
				} 
			});
		
		<%if("99".equals(SS_USER_GB)){ %>
		if(doc_gb=='01'||doc_gb=='02'){
			$( "#btn_admin" ).show().button().unbind('click').click(function(){
				
				if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
				if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
				
				$('#hid_inputs').empty();
				var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
				if(len>0){
					
					var aHtml = [];
					if($('#doc_etc_3').val()=='CTM'){
						for(var i=0;i<len;i++){
							aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
						}
					}else{
						for(var i=0;i<len;i++){
							aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
						}
					}
					
					$('#hid_inputs').html(aHtml.join(''));
					
				}else{
					alert('[작업] <%=CommonUtil.getMessage("ERROR.16") %>');
					return false;
				}
				
				if(confirm('[결재요청,결재]과정을 생략하고 작업을 승인합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')){
					$('#f_2 #doc_state').val('02');
					goPrc('ins');
				}
				
			});
		}
		<%}%>
		
		$( "#btn_ins" ).button().unbind('click').click(function(){
			
			if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
			if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
			
			$('#hid_inputs').empty();
			var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
			if(len>0){
				
				var aHtml = [];
				for(var i=0;i<len;i++){
					if(doc_gb=='41'){
						if($('#doc_etc_3').val()=='CTM'){
							aHtml.push("<input type='hidden' name='order_ymd' value='"+getCellValue(gridObj_s_3,i,'order_ymd')+"'  />");
							aHtml.push("<input type='hidden' name='order_id' value='"+getCellValue(gridObj_s_3,i,'order_id')+"'  />");
							aHtml.push("<input type='hidden' name='log_seq' value='"+getCellValue(gridObj_s_3,i,'log_seq')+"'  />");
						}else{
							aHtml.push("<input type='hidden' name='order_ymd' value='"+getCellValue(gridObj_s_3,i,'order_ymd')+"'  />");
							aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='log_seq' value='"+getCellValue(gridObj_s_3,i,'log_seq')+"'  />");
						}
						
					}else if(doc_gb=='31'){
						aHtml.push("<input type='hidden' name='job_work' value='"+getCellValue(gridObj_s_3,i,'job_work')+"'  />");
					}else{
						if($('#doc_etc_3').val()=='CTM'){
							if(doc_gb=='01'||doc_gb=='02'||doc_gb=='03'){
								for(var i=0;i<len;i++){
									aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
									aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
								}
							}else{
								for(var i=0;i<len;i++){
									aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
									aHtml.push("<input type='hidden' name='sched_table' value='"+getCellValue(gridObj_s_3,i,'sched_table')+"'  />");
									aHtml.push("<input type='hidden' name='description' value='"+getCellValue(gridObj_s_3,i,'description')+"'  />");
								}
							}
							
						}else{
							aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
						}
					}
				}
				$('#hid_inputs').html(aHtml.join(''));
				
			}
			
			$('#f_2 #doc_state').val('00');
			goPrc('ins');
		});
		
		$( "#btn_jobs" ).button().unbind('click').click(function(){
			
			$(this).hide();
			$('#btn_line').show();
			$('#t_g_tmp2').hide();
			$('#t_g_tmp2_1').show();
			
			$('#g_tmp2').hide().data('hid','Y');
			$('#g_tmp2_1').show().data('hid','N');
			var gridObj_s_2_1 = $('#g_tmp2_1').data('gridObj');
			if(gridObj_s_2_1==null){
				gridObj_s_2_1 = {
						id : "g_tmp2_1"
						,colModel:[ 
							{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
							,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work':'job_id',id:(doc_gb=='31')?'job_work':'job_id',name:(doc_gb=='31')?'업무코드':'작업ID',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellLeft'}
							,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work_nm':'job_nm',id:(doc_gb=='31')?'job_work_nm':'job_nm',name:(doc_gb=='31')?'업무명':'작업명',width:198,minWidth:198,headerCssClass:'cellCenter',cssClass:'cellLeft'}
					   		
							,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'cmd_owner',id:'cmd_owner',name:'실행계정',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				   			,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'실행명령어',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							
					   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		
					   		,{formatter:gridCellNoneFormatter,field:'job_kind',id:'job_kind',name:'job_kind',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'svr_grp',id:'svr_grp',name:'svr_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		
					   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'log_seq',id:'log_seq',name:'log_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		
					   		,{formatter:gridCellNoneFormatter,field:'order_id',id:'order_id',name:'order_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'discription',id:'discription',name:'discription',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'sched_table',id:'sched_table',name:'sched_table',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
// 					   		,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'cmd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		
					   	]
						,rows:[]
				}; 
// 				viewGrid_1(gridObj_s_2_1,"ly_g_tmp2");    
				viewGrid_1(gridObj_s_2_1,'ly_g_tmp2',{enableColumnReorder:true},'AUTO');    
				
				$('#'+gridObj_s_2_1.id).data('grid').onContextMenu.subscribe(function (e) {
					e.preventDefault();
					
					$('#contextMenu_sJobs_01').removeClass('ui-state-disabled').unbind('click').click(function(){
						setGridSelectedRowsAll(gridObj_s_2_1);
					});
					
					var aSelRow = new Array;
					aSelRow = $('#'+gridObj_s_2_1.id).data('grid').getSelectedRows();
					if(aSelRow.length>0){
						$('#contextMenu_sJobs_02').removeClass('ui-state-disabled').unbind('click').click(function(){
							var obj = $('#g_jobs').data('gridObj');
							var iAddRow = 0;
							for(var i=0;i<aSelRow.length;i++){
								if(doc_gb=='31'){
									var job_work = getCellValue(gridObj_s_2_1,aSelRow[i],'job_work');
									var job_work_nm = getCellValue(gridObj_s_2_1,aSelRow[i],'job_work_nm');
									
									var job_kind = getCellValue(gridObj_s_2_1,aSelRow[i],'job_kind');
									var svr_grp = getCellValue(gridObj_s_2_1,aSelRow[i],'svr_grp');
									
									var key = job_work;
									
									if(!(aKey.indexOf(key)>-1)){
										obj.grid_idx++;
										var row = {
												job_work:job_work
												,job_work_nm:job_work_nm
												
												,job_kind:job_kind
												,svr_grp:svr_grp
												
												,grid_idx:obj.grid_idx
										};
										
										aKey.push(key);
										addGridRow(obj,row);
										
										iAddRow++;
									}
								}else{
									var job_id = getCellValue(gridObj_s_2_1,aSelRow[i],'job_id');
									var ver_seq = getCellValue(gridObj_s_2_1,aSelRow[i],'ver_seq');
									var job_nm = getCellValue(gridObj_s_2_1,aSelRow[i],'job_nm');
									
									var order_ymd = getCellValue(gridObj_s_2_1,aSelRow[i],'order_ymd');
									var log_seq = getCellValue(gridObj_s_2_1,aSelRow[i],'log_seq');
									
									var order_id = getCellValue(gridObj_s_2_1,aSelRow[i],'order_id');
									
									var description = getCellValue(gridObj_s_2_1,aSelRow[i],'description');
									var sched_table = getCellValue(gridObj_s_2_1,aSelRow[i],'sched_table');
									
									var cmd_node = getCellValue(gridObj_s_2_1,aSelRow[i],'cmd_node');
									var cmd_owner = getCellValue(gridObj_s_2_1,aSelRow[i],'cmd_owner');
									var cmd = getCellValue(gridObj_s_2_1,aSelRow[i],'cmd');	
									
									var key = job_id;
									
									if(doc_gb=='41'){
										if($('#doc_etc_3').val()=='CTM') key = order_id;
										key += log_seq;
									}
									
									if(!(aKey.indexOf(key)>-1)){
										obj.grid_idx++;
										var row = {
												job_id:job_id
												,ver_seq:ver_seq
												,job_nm:job_nm
												
												,order_ymd:order_ymd
												,log_seq:log_seq
												
												,order_id:order_id
												,description:description
												,sched_table:sched_table
												
												,cmd_node:cmd_node
												,cmd_owner:cmd_owner
												,cmd:cmd 
												
												,grid_idx:obj.grid_idx
										};
										
										aKey.push(key);
										addGridRow(obj,row);
										
										iAddRow++;
									}
								}
								
							}
							if( (doc_gb=='03'||doc_gb=='13')  && iAddRow>0){
								$('#btn_job_view').hide();
								$('#btn_report').hide();
								$('#ly_doc03_text').show();
							}
						});
					}else{
						$('#contextMenu_sJobs_02').addClass('ui-state-disabled').unbind('click');
					}
						
					$( "#ly_ContextMenu_sJobs" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
				});
				
				if(doc_gb=='41'){
					if($('#doc_etc_3').val()=='CTM') getAutoJobErrList_ctm($('#doc_etc_1').val());
					else getAutoJobErrList($('#doc_etc_1').val());
				}else if(doc_gb=='31'){
					getAutoWorkList();
				}else{
					if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
					else getAutoDefJobList(doc_gb);
				} 
			}
			
		});
		
		//의뢰자 금지어조회
		getUserDetail('<%=sContextPath %>','<%=SS_USER_CD %>');  
		//의뢰자 그룹 금지어조회    
		getUserGroupDetail('<%=sContextPath %>','<%=SS_USER_CD %>');
		
		$( "#btn_line" ).button().unbind('click').click(function(){
			$(this).hide();
			$('#btn_jobs').show();
			$('#t_g_tmp2').show();
			$('#t_g_tmp2_1').hide();
			
			$('#g_tmp2').show().data('hid','N');
			$('#g_tmp2_1').hide().data('hid','Y');
		});
		
		$( "#btn_report" ).button().unbind('click').click(function(){
			
			//환경설정 > 기본설정의 최소 결재자 수 비교
			var approval_count = $('#'+gridObj_s_2.id).data('dataView').getLength();

			if(parseInt(approval_count) < <%=user_approval_count%>){
				alert("최소 결재 수보다 적습니다. 최소 결재 수 : "+<%=user_approval_count%>+"명");
				return false;
			}
			
			var fb_cmd = $( "#user_fb_cmd" ).val() + ',' +  $( "#group_fb_cmd" ).val();
			<%-- var fb_cmd = '<%=fb_cmd %>'; --%>
			var arr_fb_cmd = fb_cmd.split(',');
			let set_fb_cmd = new Set(arr_fb_cmd);
			set_fb_cmd.forEach(function(element){
				arr_fb_cmd.push(element);
			})
// 			ie에 안먹힘
// 			arr_fb_cmd = Array.from(set_fb_cmd);
			
			var checkShellContents_result = "";
			var job_command = "";
			var r_msg = "";   
			if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
			if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
			if( isNullInput($('#f_2 #approval_line_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[결재선]","") %>') ) return false;
			
			$('#hid_inputs').empty();
			var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
			
			if(len>0){
				
				var aHtml = [];
				for(var i=0;i<len;i++){
					if(doc_gb=='41'){
						if($('#doc_etc_3').val()=='CTM'){
							aHtml.push("<input type='hidden' name='order_ymd' value='"+getCellValue(gridObj_s_3,i,'order_ymd')+"'  />");
							aHtml.push("<input type='hidden' name='order_id' value='"+getCellValue(gridObj_s_3,i,'order_id')+"'  />");
							aHtml.push("<input type='hidden' name='log_seq' value='"+getCellValue(gridObj_s_3,i,'log_seq')+"'  />");
						}else{
							aHtml.push("<input type='hidden' name='order_ymd' value='"+getCellValue(gridObj_s_3,i,'order_ymd')+"'  />");
							aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='log_seq' value='"+getCellValue(gridObj_s_3,i,'log_seq')+"'  />");
						}
					}else if(doc_gb=='31'){
						aHtml.push("<input type='hidden' name='job_work' value='"+getCellValue(gridObj_s_3,i,'job_work')+"'  />");
					}
					//결재문서의 작업 금지어체크 (등록, 비정기수행)
					else if(doc_gb=='01' || doc_gb=='11'){
						aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
						aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
						aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
						aHtml.push("<input type='hidden' name='description' value='"+getCellValue(gridObj_s_3,i,'description')+"'  />");
						aHtml.push("<input type='hidden' name='sched_table' value='"+getCellValue(gridObj_s_3,i,'sched_table')+"'  />");  
						for(var j=0;j<arr_fb_cmd.length;j++){
							if(arr_fb_cmd[j] == '' || arr_fb_cmd[j] == null) continue;
							job_command = getCellValue(gridObj_s_3,i,'cmd');   
							if(job_command.trim().indexOf(arr_fb_cmd[j].trim()) != -1 ){    
								r_msg += 'JOB_ID : ' + getCellValue(gridObj_s_3,i,'job_id') + " '" + arr_fb_cmd[j] + "' " + '해당작업의 실행명령어 문자열 중 금지어가 포함되어 있습니다.' + "\n";
							}
						}
					}else{
						if($('#doc_etc_3').val()=='CTM'){
							if(doc_gb=='01'||doc_gb=='02'||doc_gb=='03'){
								aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
								aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
							}else{
								aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
								aHtml.push("<input type='hidden' name='description' value='"+getCellValue(gridObj_s_3,i,'description')+"'  />");
								aHtml.push("<input type='hidden' name='sched_table' value='"+getCellValue(gridObj_s_3,i,'sched_table')+"'  />");
							}
							
						}else{
							aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
							aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
						}
					}
					
				}
				$('#checkShellContents_result').val(r_msg);
				
				$('#hid_inputs').html(aHtml.join(''));
				
			}else{
				if(doc_gb=='31') alert('[업무] <%=CommonUtil.getMessage("ERROR.16") %>');
				else alert('[작업] <%=CommonUtil.getMessage("ERROR.16") %>');
				return false;
			}
			
			if($('#'+gridObj_s_2.id).data('dataView').getLength()==0){
				alert('<%=CommonUtil.getMessage("ERROR.30") %>');
				return false;
			}
			
			$('#f_2 #doc_state').val('01');

			goPrc('ins');
			 
		});
		
		if(doc_gb=='02'||doc_gb=='12') doc_gb_nm = "<span style='color:red;'>"+doc_gb_nm+"</span>";
		else if(doc_gb=='03'||doc_gb=='13') doc_gb_nm = "<span style='color:blue;'>"+doc_gb_nm+"</span>";
		dlPop02('dl_tmp',doc_gb_nm,1300,600,false,function(){getMyList();});
		
		$("#doc_etc_1").val('<%=curOrderYmd %>').unbind('click').click(function() {
			if(doc_gb=='31') dpCalMin(this.id,'yymmdd','<%=curOrderYmd %>');
			else dpCal(this.id,'yymmdd');
		});
		
		if(doc_gb=='41'){
			$("#doc_etc_1").data('v',$("#doc_etc_1").val());
			
			$("#doc_etc_1").unbind('change').change(function(e){
				if($("#doc_etc_1").data('v')!=$("#doc_etc_1").val()){
					aKey.length=0;
					gridObj_s_3.rows.length=0;
					gridObj_s_3.grid_idx=0;
					setGridRows(gridObj_s_3);
					
					if( $('#g_tmp2_1').data('hid')!=null && $('#g_tmp2_1').data('hid')=='N' ){
						if($('#doc_etc_3').val()=='CTM') getAutoJobErrList_ctm($('#doc_etc_1').val());
						else getAutoJobErrList($('#doc_etc_1').val());
					}
					
				}
				
				$("#doc_etc_1").data('v',$("#doc_etc_1").val());
			});
		}
		
		initIme();
	}
	
	//doc_gb=41 -> no modify,only report
	function popDocModify(doc_cd,pop_yn){
		aKey.length = 0;

		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=docDetail&s_doc_cd='+doc_cd;
			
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
					
					$(xmlDoc).find('doc').each(function() {
				
						var doc_title 		= '';
						var doc_content 	= '';						
						var doc_gb 			= '';
						var doc_gb_nm 		= '';						
						var doc_etc_1 		= '';
						var doc_etc_2 		= '';
						var doc_etc_3 		= '';
						var doc_etc_4 		= '';						
						var doc_user_cd 	= '';
						var doc_user_nm 	= '';
						var doc_dept_nm 	= '';
						var doc_duty_nm 	= '';						
						var doc_state 		= '';
						var doc_state_nm 	= '';
						var report_date 	= '';						
						var ins_date 		= '';
						var recevie_cd 		= '';
						var trans_gb 		= '';
						
						var items 	= $(this).find('items');						
						var rowsObj = new Array();
						
						if(items.attr('cnt')=='0'){
						}else{
							
							items.find('item').each(function(i) {
								
								doc_title 		= $(this).find('doc_title').text();
								doc_content 	= $(this).find('doc_content').text();								
								doc_gb 			= $(this).find('doc_gb').text();
								doc_gb_nm 		= $(this).find('doc_gb_nm').text();								
								doc_etc_1 		= $(this).find('doc_etc_1').text();
								doc_etc_2 		= $(this).find('doc_etc_2').text();
								doc_etc_3 		= $(this).find('doc_etc_3').text();
								doc_etc_4 		= $(this).find('doc_etc_4').text();								
								doc_user_cd 	= $(this).find('doc_user_cd').text();
								doc_user_nm 	= $(this).find('doc_user_nm').text();
								doc_dept_nm 	= $(this).find('doc_dept_nm').text();
								doc_duty_nm 	= $(this).find('doc_duty_nm').text();								
								doc_state 		= $(this).find('doc_state').text();
								doc_state_nm	= $(this).find('doc_state_nm').text();
								report_date 	= $(this).find('report_date').text();								
								ins_date 		= $(this).find('ins_date').text();
								recevie_cd 		= $(this).find('recevie_cd').text();
								trans_gb 		= $(this).find('trans_gb').text();
								
							});
						
						}
						
						var sHtml="<div id='dl_tmp' style='overflow:hidden;display:none;padding:0;'>";
						
						sHtml+="<form id='f_2_s' name='f_2_s' method='post' onsubmit='return false;'>";
						sHtml+="<input type='hidden' id='s_job_kind' name='s_job_kind' />";
						sHtml+="<input type='hidden' id='s_data_center' name='s_data_center' />";
						
						sHtml+="<input type='hidden' id='user_fb_cmd_m' name='user_fb_cmd_m'>";  
						sHtml+="<input type='hidden' id='group_fb_cmd_m' name='group_fb_cmd_m'>"; 
						
						sHtml+="<ul id='ly_searchJobs' style='position:absolute;z-index:2999;display:none;'>";
						sHtml+="	<li style='width:240px;'>";
						
						sHtml+="		<div style='float:left;padding-top:3px;width:70px;' class='cl_svr_grp' >시스템</div>";
						sHtml+="			<select id='s_svr_grp' name='s_svr_grp' style='width:160px;' class='cl_svr_grp'>";
				<%
						for(int i=0;i<aGrp.length;i++){
				%>
<%-- 						sHtml+="			<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("SVR.SYS.GB."+aGrp[i]+"") %></option>"; --%>
						sHtml+="			<option value='<%=aGrp[i] %>' ><%=sGN[i] %></option>";
				<%
						}	
				%>
						sHtml+="			</select>";
						sHtml+="		<div style='clear:both;' class='cl_svr_grp' />";
						
						if(doc_gb!='31'){
						sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>업무그룹</div>";
						sHtml+="			<select id='s_job_work' name='s_job_work' style='width:160px;'><option value=''>전체</option></select>";
						sHtml+="		<div style='clear:both;' />";
						sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업그룹</div>";
						sHtml+="			<select id='s_job_grp' name='s_job_grp' style='width:160px;'></select>";
						sHtml+="		<div style='clear:both;' />";
						sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업ID(%)</div>";
						sHtml+="			<input type='text' id='sl_job_id' name='sl_job_id' class='ime_disabled' style='width:160px;' />";
						sHtml+="		<div style='clear:both;' />";
						sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업명(%)</div>";
						sHtml+="			<input type='text' id='sl_job_nm' name='sl_job_nm' style='width:160px;' />";
						sHtml+="		<div style='clear:both;' />";
						sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업IDs</div>";
						sHtml+="			<textarea id='s_job_ids' name='s_job_ids' class='ime_disabled' style='width:160px;height:70px;' ></textarea>";
						sHtml+="		<div style='clear:both;' />";
						sHtml+="		<div style='float:left;padding-top:3px;width:70px;'>작업서버</div>";
						sHtml+="			<input type='text' id='sl_cmd_node' name='sl_cmd_node' style='width:160px;' />";
						sHtml+="		<div style='clear:both;' />";
						}
						sHtml+="		<div style='text-align:right;padding:5px 2px 2px 0px'>";
						sHtml+="			<span id='btn_searchJobs'>검색</span>";
						sHtml+="		</div>";
						sHtml+="	</li>";
						sHtml+="</ul>";
						sHtml+="</form>";
						
						sHtml+="<form id='f_2' name='f_2' method='post' onsubmit='return false;'>";
						sHtml+="<input type='hidden' id='doc_cd' name='doc_cd' />";
						sHtml+="<input type='hidden' id='doc_state' name='doc_state' />";
<%-- 						sHtml+="<input type='hidden' id='fb_cmd' name='fb_cmd' value='<%=fb_cmd %>'/>"; --%>
						sHtml+="<input type='hidden' id='doc_gb' name='doc_gb' value='"+doc_gb+"' />";
						
						sHtml+="<div id='hid_inputs' style='display:none;'></div>";
						
						sHtml+="<table style='width:100%;height:585px;border:none;'><tr><td style='vertical-align:top;height:100%;width:65%;' >";
						
						sHtml+="<table style='width:100%;height:100%;border:none;'><tr style='height:10px;'><td style='vertical-align:top;'><h4 class='ui-widget-header ui-corner-all'><div class='title_area' ><span style='float:left;'>";
						
						if(doc_gb=='11'||doc_gb=='12'||doc_gb=='13'||doc_gb=='31'){
							sHtml+="의뢰서";
						}else if (doc_gb == "51"){
							sHtml+="파일전송";
						}else{
							sHtml+="요청서";
						}
						
						sHtml+="</span>";
						
						sHtml+="<span style='float:right;margin:2px 3px 0px 0px;'><input type='hidden' id='doc_etc_3' name='doc_etc_3'/><input type='hidden' id='doc_etc_4' name='doc_etc_4'/>  ";
						
						if (doc_gb != '51') {
							sHtml+="<select id='doc_etc_34' name='doc_etc_34' >";
						<%
								for(int i=0;i<aKind.length;i++){
									if( "CTM".equals(aKind[i]) && !"Y".equals(CommonUtil.getMessage("CTM.YN")) ) continue;
									
									if( "IPL".equals(aKind[i]) || CommonUtil.toArrayList(CommonUtil.getMessage("JOB.GRP_ORDER.KIND").split(",")).contains(aKind[i]) ){
// 										out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
										out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
									}else if("CHK_C".equals(aKind[i])){
// 										out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
										out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='11' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
									}else{
										if("CTM".equals(aKind[i])){
											aGb = CommonUtil.getMessage("CTM.GB").split(",");
											for(int n=0;n<aGb.length;n++){
// 												out.println("if(doc_gb!='31') sHtml += \"<option value='"+aKind[i]+","+aGb[n] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i])+" ["+CommonUtil.getMessage("CTM."+aGb[n]+".NM")+"]" +"</option>\" ");
												out.println("if(doc_gb!='31') sHtml += \"<option value='"+aKind[i]+","+aGb[n] +"' >"+aKind_nm[i]+" ["+CommonUtil.getMessage("CTM."+aGb[n]+".NM")+"]" +"</option>\" ");
											}
										}else{
// 											out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+CommonUtil.getMessage("JOB.KIND."+aKind[i]) +"</option>\" ");
											out.println("if(doc_gb!='12'&&doc_gb!='13' && doc_gb!='31') sHtml += \"<option value='"+aKind[i] +"' >"+aKind_nm[i]+"</option>\" ");
										}
									}
								}	
						%>
							sHtml+="</select>";
						}
						
						sHtml+="			</span></div>";
						sHtml+="		<div style='clear:both;' />";
						sHtml+="</h4></td></tr>";
						
						sHtml+="<tr><td id='ly_g_tmp1' style='vertical-align:top;' >";
						sHtml+="<div id='g_tmp1' class='ui-widget-header ui-corner-all' ></div>";
						sHtml+="</td></tr>";
						sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
						
						if(doc_user_cd=='<%=SS_USER_CD %>'){
						sHtml+="<div align='right' class='btn_area_s' >";
// 						if(doc_gb!='31' && doc_gb!='51') sHtml+="<span id='btn_job_view' style='float:left;' >"+( (doc_gb=='03'||doc_gb=='13')?"작업수정":"작업보기" )+"</span>";
						if(doc_gb!='31' && doc_gb!='51') sHtml+="<span id='btn_job_view' style='float:left;' >"+( "작업보기" )+"</span>";
						sHtml+="&nbsp";
						if(doc_gb=='01'||doc_gb=='03'||doc_gb=='11'||doc_gb=='31') sHtml+="<span id='btn_job_graph' style='float:left; margin-left:4px;' >작업그래프</span>"; 
						if(doc_gb=='03'||doc_gb=='13') sHtml+="<span id='ly_doc03_text' style='float:left;color:red;' >*문서저장후 목록에 있는 작업을 수정합니다.</span>";
						sHtml+="<span id='btn_admin' style='display:none;'>관리자즉시결재</span>";
						sHtml+="&nbsp";
						sHtml+="<span id='btn_udt' style='display:none;'>저장</span>";
						sHtml+="&nbsp";
						sHtml+="<span id='btn_del' style='display:none;'>삭제</span>";
						sHtml+="</div>";
						}
						sHtml+="</h5></td></tr></table>";
						
						sHtml+="</td><td style='vertical-align:top;width:2px;height:100%;' ></td><td style='vertical-align:top;height:100%;width:35%;' >";
						
						sHtml+="<table style='width:100%;height:100%;border:none;'><tr style='height:10px;'><td style='vertical-align:top;'><h4  class='ui-widget-header ui-corner-all'  >";
						sHtml+="<div id='t_g_tmp2' class='title_area' ><select id='approval_line_cd' name='approval_line_cd' style='height:17px' ></select></div>";
						if(doc_gb!='51') sHtml+="<div id='t_g_tmp2_1' class='title_area' style='display:none;'>"+( (doc_gb=='31')?"업무선택":"작업선택" )+"</div>";
						sHtml+="</h4></td></tr>";
						sHtml+="<tr><td id='ly_g_tmp2' style='vertical-align:top;' >";
						sHtml+="<div id='g_tmp2' class='ui-widget-header ui-corner-all' ></div>";
						sHtml+="<div id='g_tmp2_1' class='ui-widget-header ui-corner-all' style='display:none;' ></div>";
						sHtml+="</td></tr>";
						sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
						
						if(doc_user_cd=='<%=SS_USER_CD %>'){
						sHtml+="<div align='right' class='btn_area_s' >";
						if(doc_gb!='51') sHtml+="<span id='btn_jobs' style='float:left;' >"+( (doc_gb=='31')?"업무선택":"작업선택" )+"</span>";
						sHtml+="<span id='btn_line' style='float:left;display:none;' >결재선선택</span>";
						sHtml+="<span id='btn_report' style='float:right;'>결재요청</span>";
						sHtml+="</div>";
						}
						
						sHtml+="</h5></td></tr></table>";
						
						sHtml+="</td></tr></table>";
						
						sHtml+="</form>";
						
						sHtml+="<ul id='ly_ContextMenu_jobs' style='position:absolute;z-index:2999;display:none;'>";
						sHtml+="<li id='contextMenu_jobs_01' ><a href='#'>전체선택</a></li>";
						sHtml+="<li id='contextMenu_jobs_02' ><a href='#'>Selected : 제외</a></li>";
						sHtml+="</ul>";
						
						sHtml+="<ul id='ly_ContextMenu_sJobs' style='position:absolute;z-index:2999;display:none;'>";
						sHtml+="<li id='contextMenu_sJobs_01' ><a href='#'>전체선택</a></li>";
						sHtml+="<li id='contextMenu_sJobs_02' ><a href='#'>Selected : 추가</a></li>";
						sHtml+="</ul>";
						
						sHtml+="</div>";
						
						if(pop_yn!=null && pop_yn=='Y'){
							
						}else{
							$('#dl_tmp').remove();
							$('body').append(sHtml);
						}
						
						if(doc_gb=='03'||doc_gb=='13'){
							$('#btn_job_view').show();
							$('#btn_report').show();
							$('#ly_doc03_text').hide();
						}
						
						$('#btn_ins').hide();
						$('#btn_udt').show();
						$('#btn_del').show();
						$('#btn_report').show();
						
						var icons = null;
						icons = "<div style='float:right'>";
						icons += "<a href='#' id='icon_searchJobs' title='Search' style='height:15px;' ></a>";
						icons += "</div>";
						$("#t_g_tmp2_1").append(icons);
						
						$('#icon_searchJobs').button({icons:{primary:'ui-icon-search'},text:false}).unbind('click').click(function(e){
							$('#btn_searchJobs').button().unbind('click').click(function(){
								$('#ly_searchJobs').hide();
								if(doc_gb=='31') getAutoWorkList();
								else if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
								else getAutoDefJobList(doc_gb);
							});
							
							$( "#ly_searchJobs" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "right top",at: "center",of: e,collision: "fit" });
						});
						
						var headerObj = new Array();
						var hTmp1 = "";
						var hTmp2 = "";
						hTmp1 += "<div class='cellTitle_1' >문서번호</div>";
						hTmp2 += "<div class='cellContent_1' >"+doc_cd+"</div>";
						hTmp1 += "<div class='cellTitle_1' >기안자</div>";
						hTmp2 += "<div class='cellContent_1' >["+doc_dept_nm+"]["+doc_duty_nm+"] "+doc_user_nm+"</div>";
						hTmp1 += "<div class='cellTitle_1' >제 목</div>";
						hTmp2 += "<div class='cellContent_1'><div class='gridInput_area' ><input type='text' name='doc_title' id='doc_title' style='width:100%;border:0px none;'></div></div>";
						if(doc_gb=='51'){
							hTmp1 += "<div class='cellTitle_1' style='height:140px;'>내 용</div>";
							hTmp2 += "<div class='cellContent_1' style='height:140px;'><div class='gridInput_area' ><textarea name='doc_content' id='doc_content' wrap='off' style='width:100%;height:135px;'></textarea></div></div>";
						}else{
							hTmp1 += "<div class='cellTitle_1' style='height:160px;'>내 용</div>";
							hTmp2 += "<div class='cellContent_1' style='height:160px;'><div class='gridInput_area' ><textarea name='doc_content' id='doc_content' wrap='off' style='width:100%;height:155px;'></textarea></div></div>";
						}
						if(doc_gb=='11'){
							hTmp1 += "<div class='cellTitle_1' >기준일</div>";
							hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' > ( Hold : <select id='doc_etc_2' name='doc_etc_2' ><option value='Y' >Y</option><option value='N' >N</option></select> )</div>";
							hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
							hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
						}else if(doc_gb=='12'||doc_gb=='13'){
							hTmp1 += "<div class='cellTitle_1' >기준일</div>";
							hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' ></div>";
							hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
							hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
						}else if(doc_gb=='31'){
							hTmp1 += "<div class='cellTitle_1' >기준일</div>";
							hTmp2 += "<div class='cellContent_1' ><input type='text' id='doc_etc_1' name='doc_etc_1' class='ime_readonly' style='width:70px;' ></div>";
							hTmp1 += "<div class='cellTitle_1' style='height:210px;'>업무</div>";
							hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
						}else if(doc_gb=='51'){
							
							if ( trans_gb == '00' || trans_gb == '01' ) {
								hTmp1 += "<div class='cellTitle_1' >서버명</div>";
								hTmp2 += "<div class='cellContent_1' >"+recevie_cd+"</div>";
							}
							
							hTmp1 += "<div class='cellTitle_1' style='height:210px;'>파일</div>";
							hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
							hTmp2 += "<input type='hidden' id='doc_etc_1' name='doc_etc_1' value='"+doc_etc_1+"'>";
						}else{
							hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
							hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
						}
						headerObj.push({name:hTmp1,id_s:'c_1',id_e:'c_1'});
						headerObj.push({name:hTmp2,id_s:'c_2',id_e:'c_2'});
						var gridObj_s = {
							id : "g_tmp1"
							,colModel:[
							   	{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구 분',width:95,minWidth:60,headerCssClass:'cellCenter',cssClass:'cellCenter'} 
								,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내 용',width:720,minWidth:450,headerCssClass:'cellCenter',cssClass:'cellLeft'}
						   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
						   	]
							,rows:[]
							,headerRowHeight:500
							,colspan:headerObj
							,vscroll:false
						};
						
						if(pop_yn!=null && pop_yn=='Y'){
							gridObj_s = $('#'+gridObj_s.id).data('gridObj');
						}else{
							viewGrid_1(gridObj_s,'ly_'+gridObj_s.id,{enableColumnReorder:true},'AUTO');
						}
						
						$('#ly_doc_cd').html(doc_cd);
						$('#doc_cd').val(doc_cd);
						$('#doc_title').val(toHtmlV(doc_title));
						$('#doc_content').val(toHtmlV(doc_content));
						
						$('#doc_etc_1').val(toHtmlV(doc_etc_1));
						$('#doc_etc_2').val(toHtmlV(doc_etc_2));
						$('#doc_etc_3').val(toHtmlV(doc_etc_3));
						$('#doc_etc_4').val(toHtmlV(doc_etc_4));
						
						var _doc_etc_34 = $('#doc_etc_3').val();
						if($('#doc_etc_4').val()!='') _doc_etc_34+=','+$('#doc_etc_4').val();
						setSelectedValue(document.getElementById('doc_etc_34'),_doc_etc_34);
						$("#doc_etc_34").unbind('change').change(function() {
							var doc_etc_34 = $(this).val();
							var _doc_etc_3 = doc_etc_34;
							var _doc_etc_4 = '';
							if(doc_etc_34.indexOf(',')>-1){
								_doc_etc_3 = doc_etc_34.split(',')[0];
								_doc_etc_4 = doc_etc_34.split(',')[1];
							}
							
							$('#s_job_kind').val(_doc_etc_3);
							
							$('.cl_svr_grp').show();
							$('#s_svr_grp').prop('disabled',false);
							if(_doc_etc_3=='DR'){
								$('#s_svr_grp option').prop('disabled',true);
								$('#s_svr_grp option[value=""]').prop('disabled',false);
								$('#s_svr_grp option[value*=DR]').prop('disabled',false);
								$('#s_svr_grp option:enabled:first').prop('selected',true);
							}else if(_doc_etc_3=='CTM'){
								$('#s_data_center').val(_doc_etc_4);
								$('.cl_svr_grp').hide();
								$('#s_svr_grp').prop('disabled',true);
								setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=CTM_JOB_WORK&s_c_etc_5='+encodeURIComponent(_doc_etc_4)+'&f_opt='+encodeURIComponent(':: 업무그룹 ::') );
								$("#s_job_work").trigger('change');
							}else{
								$('#s_svr_grp option').prop('disabled',false);
								$('#s_svr_grp option:enabled:first').prop('selected',true);
							}
							if(_doc_etc_3!='CTM' && doc_gb!='31') $("#s_svr_grp").trigger('change');
							
							var chg_yn = 'N';
							if( $('#doc_etc_3').val()!=_doc_etc_3 || (_doc_etc_3=='CTM' && $('#doc_etc_4').val()!=_doc_etc_4) ){
								chg_yn='Y';
							}
							
							$('#doc_etc_3').val(_doc_etc_3);
							$('#doc_etc_4').val(_doc_etc_4);
							
							getApprovalLineConfUserList(doc_gb,$('#approval_line_cd').val());
							
							if( chg_yn=='Y' ){
								if(aKey.length>0){
									aKey.length=0;
									gridObj_s_3.rows.length=0;
									gridObj_s_3.grid_idx=0;
									setGridRows(gridObj_s_3);
								}
								if( $('#g_tmp2_1').data('hid')!=null && $('#g_tmp2_1').data('hid')=='N' ){
									if(doc_gb=='41'){ 
										if($('#doc_etc_3').val()=='CTM') getAutoJobErrList_ctm($('#doc_etc_1').val());
										else getAutoJobErrList($('#doc_etc_1').val());
									}else if(doc_gb=='31'){
										getAutoWorkList();
									}else{
										if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
										else getAutoDefJobList(doc_gb);
									}
								}
							}
						});
						$("#s_svr_grp").unbind('change').change(function() {
							setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_work&itemGb=customCodeList&s_use_yn=Y&s_c_gb=JOB_WORK&s_c_etc_4='+$("#s_job_kind").val()+'&s_c_etc_5='+encodeURIComponent($(this).val())+'&f_opt='+encodeURIComponent(':: 업무그룹 ::') );
							$("#s_job_work").trigger('change');
						});
						$("#s_job_work").change(function() {
							if($('#s_job_kind').val()=='CTM') setSelectItemList('<%=sContextPath %>/common.do?c=cData_ctm&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_data_center='+$('#s_data_center').val()+'&s_job_work='+encodeURIComponent($(this).val()) );
							else setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=s_job_grp&itemGb=jobGrpList&s_gb=DEF&s_job_kind='+$('#s_job_kind').val()+'&s_svr_grp='+$('#s_svr_grp').val()+'&s_job_work='+encodeURIComponent($(this).val()) );
						});
						$("#doc_etc_34").trigger('change');
						
						var gridObj_s_2 = {
							id : "g_tmp2"
							,colModel:[
								{formatter:gridCellNoneFormatter,field:'approval_order',id:'approval_order',name:'결재순서',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
								,{formatter:gridCellNoneFormatter,field:'approval_gb_nm',id:'approval_gb_nm',name:'결재구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
								,{formatter:gridCellNoneFormatter,field:'approval_user_nm',id:'approval_user_nm',name:'결재자',width:233,headerCssClass:'cellCenter',cssClass:'cellLeft'}
							   	
						   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
						   	]
							,rows:[]
						};
						
						if(pop_yn!=null && pop_yn=='Y'){
							gridObj_s_2 = $('#'+gridObj_s_2.id).data('gridObj');
						}else{
// 							viewGrid_1(gridObj_s_2,"ly_"+gridObj_s_2.id);
							viewGrid_1(gridObj_s_2,'ly_'+gridObj_s_2.id,{enableColumnReorder:true},'AUTO');
						}
						
						// 파일전송일 경우 하단의 작업 목록 그리드 대신 파일 목록 그리드 조회
						if (doc_gb == '51') {
						
							var gridObj_s_3 = {
								id : "g_jobs"
								,colModel:[
	    
									{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:40,minWidth:40,headerCssClass:'cellCenter',cssClass:'cellCenter'}
									,{formatter:gridCellNoneFormatter,field:'source_svr',id:'source_svr',name:'시작서버명',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:'receive_svr',id:'receive_svr',name:'도착서버명',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:'recevie_dir',id:'recevie_dir',name:'위치',width:210,minWidth:210,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:'file_nm',id:'file_nm',name:'파일명',width:160,minWidth:160,headerCssClass:'cellCenter',cssClass:'cellLeft'}
							   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   	]
								,rows:[]
								,grid_idx:0
							};
							
						} else {
							
							var gridObj_s_3 = {
								id : "g_jobs"
								,colModel:[
	    
									{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
									,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work':'job_id',id:(doc_gb=='31')?'job_work':'job_id',name:(doc_gb=='31')?'업무코드':'작업ID',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work_nm':'job_nm',id:(doc_gb=='31')?'job_work_nm':'job_nm',name:(doc_gb=='31')?'업무명':'작업명',width:198,minWidth:198,headerCssClass:'cellCenter',cssClass:'cellLeft'}
							   		
									,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:100,minWidth:100,headerCssClass:(doc_gb=='31')?'cellHid':'cellCenter',cssClass:(doc_gb=='31')?'cellHid':'cellLeft'}
							   		,{formatter:gridCellNoneFormatter,field:'cmd_owner',id:'cmd_owner',name:'실행계정',width:100,minWidth:100,headerCssClass:(doc_gb=='31')?'cellHid':'cellCenter',cssClass:(doc_gb=='31')?'cellHid':'cellLeft'}
						   			,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'실행명령어',width:200,minWidth:200,headerCssClass:(doc_gb=='31')?'cellHid':'cellCenter',cssClass:(doc_gb=='31')?'cellHid':'cellLeft'}
									
							   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		
							   		,{formatter:gridCellNoneFormatter,field:'job_kind',id:'job_kind',name:'job_kind',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'svr_grp',id:'svr_grp',name:'svr_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		
							   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'log_seq',id:'log_seq',name:'log_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		
							   		,{formatter:gridCellNoneFormatter,field:'order_id',id:'order_id',name:'order_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'discription',id:'discription',name:'discription',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'sched_table',id:'sched_table',name:'sched_table',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   	]
								,rows:[]
								,grid_idx:0
							};
						}
							
						if(pop_yn!=null && pop_yn=='Y'){
							destroyGrid(gridObj_s_3);
							viewGrid_1(gridObj_s_3,'ly_'+gridObj_s_3.id,{enableColumnReorder:true},'AUTO');
						}else{
							viewGrid_1(gridObj_s_3,'ly_'+gridObj_s_3.id,{enableColumnReorder:true},'AUTO');
						}
						
						$('#'+gridObj_s_3.id).data('grid').onContextMenu.subscribe(function (e) {
							e.preventDefault();
							
							var grid = $('#'+gridObj_s_3.id).data('grid');
							
							$('#contextMenu_jobs_01').removeClass('ui-state-disabled').unbind('click').click(function(){
								setGridSelectedRowsAll(gridObj_s_3);
							});
							
							var aSelRow = new Array;
							aSelRow = $('#'+gridObj_s_3.id).data('grid').getSelectedRows();
							if(aSelRow.length>0){
								$('#contextMenu_jobs_02').removeClass('ui-state-disabled').unbind('click').click(function(){
									var grid_idxs = [];
									for(var i=0;i<aSelRow.length;i++){
										grid_idxs.push(getCellValue(gridObj_s_3,aSelRow[i],'grid_idx'));
									}
									for(var i=0;i<grid_idxs.length;i++){
										var key = '';
										
										key = getCellValueGridIdx(gridObj_s_3,grid_idxs[i],(doc_gb=='31')?'job_work':'job_id');
										aKey.splice(aKey.indexOf(key),1);
										delGridRowGridIdx(gridObj_s_3,grid_idxs[i]);
									}
									
									if(doc_gb=='03'||doc_gb=='13'){
										$('#btn_job_view').hide();
										$('#btn_report').hide();
										$('#ly_doc03_text').show();
									}
								});
							}else{
								$('#contextMenu_jobs_02').addClass('ui-state-disabled').unbind('click');
							}
								
							$( "#ly_ContextMenu_jobs" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
						});
						
						if(doc_gb=='31'){
							$('#'+gridObj_s_3.id).data('grid').onDblClick.subscribe(function (e, args) { 
								e.preventDefault();
								
								var grid = $('#'+gridObj_s_3.id).data('grid');
								var cell = grid.getCellFromEvent(e);
								
								var job_kind = getCellValue(gridObj_s_3,cell.row,'job_kind');
								var job_work = getCellValue(gridObj_s_3,cell.row,'job_work');
								var svr_grp = getCellValue(gridObj_s_3,cell.row,'svr_grp');
								
								top.popDefJobGraph(
										job_kind
										,job_work
										,''
										,''
										,svr_grp
										,''
										,''
										,'list_del'
										);
							});	
						}
						
						setSelectItemList('<%=sContextPath %>/common.do?c=cData&itemType=select&itemId=approval_line_cd&itemGb=approvalLineConfList&s_user_cd=<%=SS_USER_CD %>');
						
						$('#approval_line_cd').unbind('change').change(function(){
							getApprovalLineConfUserList(doc_gb,$(this).val());
						});
						
						//내문서 -> 보관문서 -> 결재선 한개일 경우 자동 세팅 
						setTimeout(function(){
							if($('#approval_line_cd option').size() == 2){  
								$('#approval_line_cd').trigger('change');
							} 
						}, 300);   
						
						$( "#btn_job_view" ).button().unbind('click').click(function(){
							
							if($('#doc_etc_3').val()=='CTM'){
								$('#f_tmp',top.document).empty();
								$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
								
								var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
								if(len>0){
									
									var sTmp = '';
									for(var i=0;i<len;i++){
										sTmp += "\n"+getCellValue(gridObj_s_3,i,'job_id');	
									}
									$('#s_job_ids',top.document).val(sTmp);
									
									if(doc_gb=='01' || doc_gb=='03'){
										$('#f_tmp',top.document).append("<input type='hidden' id='s_doc_cd' name='s_doc_cd' />");
										$('#s_doc_cd',top.document).val(doc_cd);
										
										top.popDefJobM_ctm($('#doc_etc_3').val(),'',$('#doc_etc_4').val(),'');
									}else if(doc_gb=='13'){
										$('#f_tmp',top.document).append("<input type='hidden' id='s_doc_cd' name='s_doc_cd' />");
										$('#s_doc_cd',top.document).val(doc_cd);
										
										top.popActJobM_ctm($('#doc_etc_3').val(),'',$('#doc_etc_4').val());
									}else{
										top.popDefJobV_ctm($('#doc_etc_3').val(),'',$('#doc_etc_4').val());
									}
								}
							}else{
								$('#f_tmp',top.document).empty();
								$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
								
								var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
								if(len>0){
									
									var sTmp = '';
									for(var i=0;i<len;i++){
										sTmp += "\n"+getCellValue(gridObj_s_3,i,'job_id');	
									}
									$('#s_job_ids',top.document).val(sTmp);
									
									if(doc_gb=='03') top.popDefJobMUdt('Y');    
									else top.popDefJobM(); 
									
// 									top.popDefJobM(); 
								}
							}
							
						});
						
						$( "#btn_job_graph" ).button().unbind('click').click(function(){
						//수행의뢰서(업무권한)  
						if(doc_gb=='31'){  
							var aSelRow = new Array;
							aSelRow = $('#'+gridObj_s_3.id).data('grid').getSelectedRows();
							var length = $('#'+gridObj_s_3.id).data('dataView').getLength();
							if(aSelRow.length>1){
								alert('하나의 업무만 선택해주세요.');
								return false; 
							}else if((length > 1) && (aSelRow.length==0)){
								alert('업무를 선택해주세요.');
								return false;
							}else if(length == 1){
								var grid = $('#'+gridObj_s_3.id).data('grid');
								var job_kind = getCellValue(gridObj_s_3,0,'job_kind');
								var job_work = getCellValue(gridObj_s_3,0,'job_work');
								var svr_grp = getCellValue(gridObj_s_3,0,'svr_grp'); 
								
								top.popDefJobGraph(
										job_kind 
										,job_work
										,''   
										,''
										,svr_grp
										,'' 
										,doc_gb  
										,'list_del'
								);
							}else if(aSelRow.length==1){
								for(var k=0; k<aSelRow.length; k++){
									var grid = $('#'+gridObj_s_3.id).data('grid');
									var job_kind = getCellValue(gridObj_s_3,aSelRow[k],'job_kind');
									var job_work = getCellValue(gridObj_s_3,aSelRow[k],'job_work');
									var svr_grp = getCellValue(gridObj_s_3,aSelRow[k],'svr_grp'); 
									
									top.popDefJobGraph(
											job_kind 
											,job_work
											,''    
											,''
											,svr_grp
											,''
											,doc_gb 
											,'list_del'
									);
								}
							}
						}else if(doc_gb=='03'){
							var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
							if(len>0){
									var obj 	= $('#'+gridObj_s_3.id).data('gridObj');
									var grid 	= $('#'+gridObj_s_3.id).data('grid');
									 
									var job_kind = getCellValue(gridObj_s_3, 0,'job_kind');  
									var job_work = getCellValue(gridObj_s_3, 0,'job_work');
									var svr_grp = getCellValue(gridObj_s_3, 0,'svr_grp');
									
									var job_ids = '';
									for(let i = 0; i < grid.getDataLength(); i++) {
										var job_id = getCellValue(gridObj_s_3, i, 'job_id');
										if(job_ids != '') {
											job_ids += "\n"; 
										}
										job_ids += job_id;  
									}
									 
									top.popDefJobGraphUdt(
											job_kind
											,job_work
											,''
											,''
											,svr_grp
											,job_ids
											,doc_gb
											,'list_del'
											,'Y'
											);
								}
						}else{ 
							var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
							if(len>0){
									var obj 	= $('#'+gridObj_s_3.id).data('gridObj');
									var grid 	= $('#'+gridObj_s_3.id).data('grid');
									 
									var job_kind = getCellValue(gridObj_s_3, 0,'job_kind');  
		// 							var job_work = getCellValue(gridObj_s_3, 0,'job_work');
		// 							var svr_grp = getCellValue(gridObj_s_3, 0,'svr_grp');
									
									var job_ids = '';
									for(let i = 0; i < grid.getDataLength(); i++) {
										var job_id = getCellValue(gridObj_s_3, i, 'job_id');
										if(job_ids != '') {
											job_ids += "\n";
										}
										job_ids += job_id;  
									}
									
									top.popDefJobGraph(
											job_kind
											,''
											,''
											,''
											,''
											,job_ids
											,doc_gb
											,'list_del'
											);
								}
							} 
						});
						
						<%if("99".equals(SS_USER_GB)){ %>
						if(doc_gb=='01'||doc_gb=='02'||doc_gb=='51'){
							$( "#btn_admin" ).show().button().unbind('click').click(function(){
								
								if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
								if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
								
								$('#hid_inputs').empty();
								var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
								if(len>0){
									
									var aHtml = [];
									if($('#doc_etc_3').val()=='CTM'){
										for(var i=0;i<len;i++){
											aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
											aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
										}
									}else{
										for(var i=0;i<len;i++){
											aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
											aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
										}
									}
									
									$('#hid_inputs').html(aHtml.join(''));
									
								}else{
									alert('[작업] <%=CommonUtil.getMessage("ERROR.16") %>');
									return false;
								}
								
								if(confirm('[결재요청,결재]과정을 생략하고 작업을 승인합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')){
									$('#f_2 #doc_state').val('02');
									goPrc('udt');
								}
								
							});
						}
						<%}%>
						
						$( "#btn_udt" ).button().unbind('click').click(function(){
							
							if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
							if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
							
							$('#hid_inputs').empty();
							var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
							if(len>0){
								
								var aHtml = [];
								for(var i=0;i<len;i++){
									if(doc_gb=='41'){
										if($('#doc_etc_3').val()=='CTM'){
											aHtml.push("<input type='hidden' name='order_ymd' value='"+getCellValue(gridObj_s_3,i,'order_ymd')+"'  />");
											aHtml.push("<input type='hidden' name='order_id' value='"+getCellValue(gridObj_s_3,i,'order_id')+"'  />");
											aHtml.push("<input type='hidden' name='log_seq' value='"+getCellValue(gridObj_s_3,i,'log_seq')+"'  />");
										}else{
											aHtml.push("<input type='hidden' name='order_ymd' value='"+getCellValue(gridObj_s_3,i,'order_ymd')+"'  />");
											aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
											aHtml.push("<input type='hidden' name='log_seq' value='"+getCellValue(gridObj_s_3,i,'log_seq')+"'  />");
										}
										
									}else if(doc_gb=='31'){
										aHtml.push("<input type='hidden' name='job_work' value='"+getCellValue(gridObj_s_3,i,'job_work')+"'  />");
									}else{
										if($('#doc_etc_3').val()=='CTM'){
											if(doc_gb=='01'||doc_gb=='02'||doc_gb=='03'){
												aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
												aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
											}else{
												aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
												aHtml.push("<input type='hidden' name='description' value='"+getCellValue(gridObj_s_3,i,'description')+"'  />");
												aHtml.push("<input type='hidden' name='sched_table' value='"+getCellValue(gridObj_s_3,i,'sched_table')+"'  />");
											}
											
										}else{
											aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
											aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
										}
										
									}
									
								}
								$('#hid_inputs').html(aHtml.join(''));
								
							}
							$('#f_2 #doc_state').val('00');
							goPrc('udt');
						});
						
						$( "#btn_del" ).button().unbind('click').click(function(){
							if(confirm('<%=CommonUtil.getMessage("DEBUG.07") %>')) goPrc('del');
						});
						
						$( "#btn_jobs" ).button().unbind('click').click(function(){
							$(this).hide();
							$('#btn_line').show();
							$('#t_g_tmp2').hide();
							$('#t_g_tmp2_1').show();
							
							$('#g_tmp2').hide().data('hid','Y');
							$('#g_tmp2_1').show().data('hid','N');
							var gridObj_s_2_1 = $('#g_tmp2_1').data('gridObj');
							if(gridObj_s_2_1==null){
								gridObj_s_2_1 = {
										id : "g_tmp2_1"
										,colModel:[
											{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
											,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work':'job_id',id:(doc_gb=='31')?'job_work':'job_id',name:(doc_gb=='31')?'업무코드':'작업ID',width:120,minWidth:120,headerCssClass:'cellCenter',cssClass:'cellLeft'}
											,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work_nm':'job_nm',id:(doc_gb=='31')?'job_work_nm':'job_nm',name:(doc_gb=='31')?'업무명':'작업명',width:198,minWidth:198,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									   		
											,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
									   		,{formatter:gridCellNoneFormatter,field:'cmd_owner',id:'cmd_owner',name:'실행계정',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
								   			,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'실행명령어',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
											
									   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
									   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
									   		
									   		,{formatter:gridCellNoneFormatter,field:'job_kind',id:'job_kind',name:'job_kind',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
									   		,{formatter:gridCellNoneFormatter,field:'svr_grp',id:'svr_grp',name:'svr_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
									   		
									   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
									   		,{formatter:gridCellNoneFormatter,field:'log_seq',id:'log_seq',name:'log_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}

									   		,{formatter:gridCellNoneFormatter,field:'order_id',id:'order_id',name:'order_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
									   		,{formatter:gridCellNoneFormatter,field:'discription',id:'discription',name:'discription',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
									   		,{formatter:gridCellNoneFormatter,field:'sched_table',id:'sched_table',name:'sched_table',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
									   	]
										,rows:[]
								};
								
// 								viewGrid_1(gridObj_s_2_1,"ly_g_tmp2");  
								viewGrid_1(gridObj_s_2_1,'ly_g_tmp2',{enableColumnReorder:true},'AUTO');   
								
								
								$('#'+gridObj_s_2_1.id).data('grid').onContextMenu.subscribe(function (e) {
									e.preventDefault();
									
									$('#contextMenu_sJobs_01').removeClass('ui-state-disabled').unbind('click').click(function(){
										setGridSelectedRowsAll(gridObj_s_2_1);
									});
									
									var aSelRow = new Array;
									aSelRow = $('#'+gridObj_s_2_1.id).data('grid').getSelectedRows();
									if(aSelRow.length>0){
										$('#contextMenu_sJobs_02').removeClass('ui-state-disabled').unbind('click').click(function(){
											var obj = $('#g_jobs').data('gridObj');
											var iAddRow = 0;
											for(var i=0;i<aSelRow.length;i++){
												if(doc_gb=='31'){
													var job_work = getCellValue(gridObj_s_2_1,aSelRow[i],'job_work');
													var job_work_nm = getCellValue(gridObj_s_2_1,aSelRow[i],'job_work_nm');
													
													var job_kind = getCellValue(gridObj_s_2_1,aSelRow[i],'job_kind');
													var svr_grp = getCellValue(gridObj_s_2_1,aSelRow[i],'svr_grp');
													
													var key = job_work;
													
													if(!(aKey.indexOf(key)>-1)){
														obj.grid_idx++;
														var row = {
																job_work:job_work
																,job_work_nm:job_work_nm
																
																,job_kind:job_kind
																,svr_grp:svr_grp
																
																,grid_idx:obj.grid_idx
														};
														
														aKey.push(key);
														addGridRow(obj,row);
														
														iAddRow++;
													}
												}else{
													
													var job_id 			= getCellValue(gridObj_s_2_1,aSelRow[i],'job_id');
													var ver_seq 		= getCellValue(gridObj_s_2_1,aSelRow[i],'ver_seq');
													var job_nm 			= getCellValue(gridObj_s_2_1,aSelRow[i],'job_nm');
													var description 	= getCellValue(gridObj_s_2_1,aSelRow[i],'description');
													var sched_table 	= getCellValue(gridObj_s_2_1,aSelRow[i],'sched_table');
												
													var cmd_node 		= getCellValue(gridObj_s_2_1,aSelRow[i],'cmd_node');
													var cmd_owner 		= getCellValue(gridObj_s_2_1,aSelRow[i],'cmd_owner');
													var cmd 			= getCellValue(gridObj_s_2_1,aSelRow[i],'cmd');	
													
													var key 			= job_id;
													
													if(!(aKey.indexOf(key)>-1)){
														obj.grid_idx++;
														var row = {
																job_id:job_id
																,ver_seq:ver_seq
																,job_nm:job_nm																
																,grid_idx:obj.grid_idx																
																,description:description
																,sched_table:sched_table
																
																,cmd_node:cmd_node
																,cmd_owner:cmd_owner
																,cmd:cmd 
														};
														
														aKey.push(key);
														addGridRow(obj,row);
														
														iAddRow++;
													}
												}
												
											}
											if( (doc_gb=='03'||doc_gb=='13') && iAddRow>0){
												$('#btn_job_view').hide();
												$('#btn_report').hide();
												$('#ly_doc03_text').show();
											}
											
										});
									}else{
										$('#contextMenu_sJobs_02').addClass('ui-state-disabled').unbind('click');
									}
										
									$( "#ly_ContextMenu_sJobs" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
								});
								
								if(doc_gb=='41'){
									if($('#doc_etc_3').val()=='CTM') getAutoJobErrList_ctm($('#doc_etc_1').val());
									else getAutoJobErrList($('#doc_etc_1').val());
								}else if(doc_gb=='31'){
									getAutoWorkList();
								}else{
									if($('#doc_etc_3').val()=='CTM') getAutoDefJobList_ctm(doc_gb);
									else getAutoDefJobList(doc_gb);
								} 
							}
							
						});
						
						//의뢰자 금지어조회
						getUserDetail('<%=sContextPath %>','<%=SS_USER_CD %>');  
						//의뢰자 그룹 금지어조회    
						getUserGroupDetail('<%=sContextPath %>','<%=SS_USER_CD %>');
						
						$( "#btn_line" ).button().unbind('click').click(function(){
							$(this).hide();
							$('#btn_jobs').show();
							$('#t_g_tmp2').show();
							$('#t_g_tmp2_1').hide();
							
							$('#g_tmp2').show().data('hid','N');
							$('#g_tmp2_1').hide().data('hid','Y');
						});
						
						$( "#btn_report" ).button().unbind('click').click(function(){
							
							//환경설정 > 기본설정의 최소 결재자 수 비교
							var approval_count = $('#'+gridObj_s_2.id).data('dataView').getLength();

							if(parseInt(approval_count) < <%=user_approval_count%>){
								alert("최소 결재 수보다 적습니다. 최소 결재 수 : "+<%=user_approval_count%>+"명");
								return false;
							}
							
							
							
							if ( doc_gb == "51") {
								
								// 운영일 경우에만 부장 결재자 카운트 체크 (2025.09.16 강명준)
	 							<%if("P".equals(CommonUtil.getMessage("SYSTEM.GB"))){%>
									// 부장 결재자 카운트
									var cnt = checkHeadApprovalCntSync($('#approval_line_cd').val());
						 			
									if (cnt !== null) {
										if (cnt != 1) {
											alert("부장 결재선을 확인 해주세요.");
											return;
										}
									}
								<%}%>
							}
							
							
							
							
							var fb_cmd = $( "#user_fb_cmd_m" ).val() + ',' +  $( "#user_fb_cmd_m" ).val();
							<%-- var fb_cmd = '<%=fb_cmd %>'; --%>
							var arr_fb_cmd = fb_cmd.split(',');
							let set_fb_cmd = new Set(arr_fb_cmd);
							set_fb_cmd.forEach(function(element){
								arr_fb_cmd.push(element);
							})
//				 			ie에 안먹힘
//				 			arr_fb_cmd = Array.from(set_fb_cmd);
							
							var checkShellContents_result = "";
							var job_command = "";
							var r_msg = "";   
							
							if( isNullInput($('#f_2 #doc_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
							if( isNullInput($('#f_2 #doc_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
							if( isNullInput($('#f_2 #approval_line_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[결재선]","") %>') ) return false;
							
							$('#hid_inputs').empty();
							var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
							if(len>0){
								
								var aHtml = [];
								for(var i=0;i<len;i++){
									if(doc_gb=='41'){
										if($('#doc_etc_3').val()=='CTM'){
											aHtml.push("<input type='hidden' name='order_ymd' value='"+getCellValue(gridObj_s_3,i,'order_ymd')+"'  />");
											aHtml.push("<input type='hidden' name='order_id' value='"+getCellValue(gridObj_s_3,i,'order_id')+"'  />");
											aHtml.push("<input type='hidden' name='log_seq' value='"+getCellValue(gridObj_s_3,i,'log_seq')+"'  />");
										}else{
											aHtml.push("<input type='hidden' name='order_ymd' value='"+getCellValue(gridObj_s_3,i,'order_ymd')+"'  />");
											aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
											aHtml.push("<input type='hidden' name='log_seq' value='"+getCellValue(gridObj_s_3,i,'log_seq')+"'  />");
										}
										
									}else if(doc_gb=='31'){
										aHtml.push("<input type='hidden' name='job_work' value='"+getCellValue(gridObj_s_3,i,'job_work')+"'  />");
									}
									//결재문서의 작업 금지어체크 (등록, 비정기수행)
									else if(doc_gb=='01' || doc_gb=='11'){    
										
										aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
										aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
										aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
										aHtml.push("<input type='hidden' name='description' value='"+getCellValue(gridObj_s_3,i,'description')+"'  />");
										aHtml.push("<input type='hidden' name='sched_table' value='"+getCellValue(gridObj_s_3,i,'sched_table')+"'  />");
										for(var j=0;j<arr_fb_cmd.length;j++){
											if(arr_fb_cmd[j] == '' || arr_fb_cmd[j] == null) continue;
											job_command = getCellValue(gridObj_s_3,i,'cmd');
											if(job_command.trim().indexOf(arr_fb_cmd[j].trim()) != -1 ){   
												r_msg += 'JOB_ID : ' + getCellValue(gridObj_s_3,i,'job_id') + " '" + arr_fb_cmd[j] + "' " + '해당작업의 실행명령어 문자열 중 금지어가 포함되어 있습니다.' + "\n";
											}  
										}
									}else{
										if($('#doc_etc_3').val()=='CTM'){
											if(doc_gb=='01'||doc_gb=='02'||doc_gb=='03'){
												aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
												aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
											}else{
												aHtml.push("<input type='hidden' name='job_name' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
												aHtml.push("<input type='hidden' name='description' value='"+getCellValue(gridObj_s_3,i,'description')+"'  />");
												aHtml.push("<input type='hidden' name='sched_table' value='"+getCellValue(gridObj_s_3,i,'sched_table')+"'  />");
											}
											
										}else{
											aHtml.push("<input type='hidden' name='job_id' value='"+getCellValue(gridObj_s_3,i,'job_id')+"'  />");
											aHtml.push("<input type='hidden' name='ver_seq' value='"+getCellValue(gridObj_s_3,i,'ver_seq')+"'  />");
										}
										
									}
								}
								$('#checkShellContents_result').val(r_msg);
								 
								$('#hid_inputs').html(aHtml.join(''));
								
							}else{
								if(doc_gb=='31') alert('[업무] <%=CommonUtil.getMessage("ERROR.16") %>');
								else alert('[작업] <%=CommonUtil.getMessage("ERROR.16") %>');
								return false;
							}
							
							if($('#'+gridObj_s_2.id).data('dataView').getLength()==0){
								alert('<%=CommonUtil.getMessage("ERROR.30") %>');
								return false;
							}
							
							$('#f_2 #doc_state').val('01');
							goPrc('udt');
						});
						
						if(doc_gb=='02'||doc_gb=='12') doc_gb_nm = "<span style='color:red;'>"+doc_gb_nm+"</span>";
						else if(doc_gb=='03'||doc_gb=='13') doc_gb_nm = "<span style='color:blue;'>"+doc_gb_nm+"</span>";
						
						if(pop_yn!=null && pop_yn=='Y'){
							
						}else{
							dlPop02('dl_tmp',doc_gb_nm,1300,600,false,function(){getMyList();});
						}
						
						$("#doc_etc_1").val(doc_etc_1).unbind('click').click(function() {
							if(doc_gb=='31') dpCalMin(this.id,'yymmdd','<%=curOrderYmd %>');
							else dpCal(this.id,'yymmdd');
						});
						
						initIme();
						
						if (doc_gb=='31') {
							getDocWorkListMy(doc_cd);
						} else {
							if($('#doc_etc_3').val()=='CTM') {
								getDocJobListMy_ctm(doc_cd,doc_gb,$('#doc_etc_4').val());
							} else {
								if (doc_gb == '51') {
									getDocJobListMy_file(doc_cd, doc_gb);
								} else {
									getDocJobListMy(doc_cd,doc_gb);
								}
							}
						}
						
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getApprovalLineConfUserList(doc_gb,approval_line_cd){
		var a_approval_line_cd = '';
		
		if(doc_gb=='01' || doc_gb=='02'|| doc_gb=='03') a_approval_line_cd = 'A1';
		else if(doc_gb=='11'||doc_gb=='12'||doc_gb=='13' || doc_gb=='21' || doc_gb=='31') a_approval_line_cd = 'A2';
		else if(doc_gb=='51') a_approval_line_cd = 'A5';
		else a_approval_line_cd = 'A';
		doc_etc_34 = $('#doc_etc_34').val();
		if('<%=CommonUtil.getMessage("SYSTEM.GB")%>' != 'D'){
			if((doc_etc_34 == 'IPL' || doc_etc_34 == 'IPL_D' )&&(doc_gb == '01' || doc_gb == '03')) {
				a_approval_line_cd = 'A3';
			}
		}
		
		if(approval_line_cd=='') a_approval_line_cd = '';
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=approvalLineConfUserList&a_approval_line_cd='+a_approval_line_cd+'&s_approval_line_cd='+approval_line_cd;
		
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
								var approval_line_cd = $(this).find('approval_line_cd').text();
								var approval_seq = $(this).find('approval_seq').text();
								
								var approval_user_cd = $(this).find('approval_user_cd').text();
								var approval_user_nm = $(this).find('approval_user_nm').text();
								var approval_dept_nm = $(this).find('approval_dept_nm').text();
								var approval_duty_nm = $(this).find('approval_duty_nm').text();
								
								var approval_order = $(this).find('approval_order').text();
								var approval_gb = $(this).find('approval_gb').text();
								var approval_gb_nm = $(this).find('approval_gb_nm').text();
								
								rowsObj.push({'grid_idx':i
												,'approval_line_cd':approval_line_cd
												,'approval_seq':approval_seq
												
												,'approval_user_cd':approval_user_cd
												,'approval_user_nm':'['+approval_dept_nm+']'+'['+approval_duty_nm+'] '+approval_user_nm
												
												,'approval_order':approval_order
												,'approval_gb':approval_gb
												,'approval_gb_nm':approval_gb_nm
												
								});
								
							});
						
						}
						var obj = $("#g_tmp2").data('gridObj');
						obj.rows = rowsObj;
						setGridRows(obj);
						
					});
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getAutoDefJobList(doc_gb){
		if($('#g_tmp2_1').data('hid')!='N') return false;
		
		try{viewProgBar(true);}catch(e){}
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=defJobList';
		if(doc_gb=='01') url += '&report_yn=N';
		else if(doc_gb=='02') url += '&s_approval_yn=Y';
		else if(doc_gb=='03') url += '&s_approval_yn=Y';
		else if(doc_gb=='11') url += '&s_approval_yn=Y';
		else if(doc_gb=='12') url += '&s_approval_yn=Y';
		else if(doc_gb=='13') url += '&s_approval_yn=Y';
		
		<%if( !"99".equals(SS_USER_GB) ) out.println("if(doc_gb=='11'||doc_gb=='12'||doc_gb=='13') url += '&sw_user_cd="+SS_USER_CD+"';else url += '&s_user_cd="+SS_USER_CD+"';");%>		

	    //결재문서내의 작업검색조건 추가		
		url += '&chk_doc_yn=Y'; 
		
		var xhr = new XHRHandler( url, f_2_s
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
					
					var obj = $('#g_tmp2_1').data('gridObj');
					obj.rows = rowsObj;
					setGridRows(obj);
					
				});
				
				try{viewProgBar(false);}catch(e){}
			}
		, null );
		
		xhr.sendRequest();
	}
	
	function getAutoDefJobList_ctm(doc_gb){ 
		if($('#g_tmp2_1').data('hid')!='N') return false;
		
		try{viewProgBar(true);}catch(e){}
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=defJobList';
		if(doc_gb=='01') url += '&apply_gb=DOC_EMPTY';
		else if(doc_gb=='02') url += '&apply_gb=CTM';
		else if(doc_gb=='03') url += '&apply_gb=CTM';
		else if(doc_gb=='11') url += '&apply_gb=CTM';
		else if(doc_gb=='12') url += '&apply_gb=CTM';
		else if(doc_gb=='13') url += '&apply_gb=CTM';
		
		<%if( !"99".equals(SS_USER_GB) ) out.println("if(doc_gb=='11'||doc_gb=='12'||doc_gb=='13') url += '&sw_user_cd="+SS_USER_CD+"';else url += '&s_user_cd="+SS_USER_CD+"';");%>
		
		var xhr = new XHRHandler( url, f_2_s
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
					
					var obj = $('#g_tmp2_1').data('gridObj');
					obj.rows = rowsObj;
					setGridRows(obj);
					
				});
				
				try{viewProgBar(false);}catch(e){}
			}
		, null );
		
		xhr.sendRequest();
	}

	function getAutoJobErrList(order_ymd){
		if($('#g_tmp2_1').data('hid')!='N') return false;
		
		try{viewProgBar(true);}catch(e){}
		
		var frm = null;
		
		var s_log_gbs = '<%=CommonUtil.getMessage("JOB.APPROVAL_ERRS").replaceAll(",","\\\\n") %>';
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobAlarmList&s_log_gbs='+encodeURIComponent(s_log_gbs)+'&s_cyclic_status_yn=Y&report_yn=N&s_err_act_yn=Y&s_order_ymd='+order_ymd;
		<%if( !"99".equals(SS_USER_GB) ) out.println("url += '&sw_user_cd="+SS_USER_CD+"';");%>
		
		var xhr = new XHRHandler( url, f_2_s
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
					
					var obj = $('#g_tmp2_1').data('gridObj');
					obj.rows = rowsObj;
					setGridRows(obj);
					
				});
				
				try{viewProgBar(false);}catch(e){}
			}
		, null );
		
		xhr.sendRequest();
	}

	function getAutoJobErrList_ctm(order_ymd){
		if($('#g_tmp2_1').data('hid')!='N') return false;
		
		try{viewProgBar(true);}catch(e){}
		
		var frm = null;
		
		var s_log_gbs = '<%=CommonUtil.getMessage("JOB.APPROVAL_ERRS").replaceAll(",","\\\\n") %>';
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=actJobAlarmList&s_log_gbs='+encodeURIComponent(s_log_gbs)+'&s_report_yn=N&s_err_act_yn=Y&s_order_ymd='+order_ymd;
		<%if( !"99".equals(SS_USER_GB) ) out.println("url += '&sw_user_cd="+SS_USER_CD+"';");%>
		
		var xhr = new XHRHandler( url, f_2_s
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
					
					var obj = $('#g_tmp2_1').data('gridObj');
					obj.rows = rowsObj;
					setGridRows(obj);
					
				});
				
				try{viewProgBar(false);}catch(e){}
			}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDocJobListMy(doc_cd,doc_gb){
		try{viewProgBar(true);}catch(e){}
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=docJobList&doc_cd='+doc_cd;
		
		var xhr = new XHRHandler( url, frm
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
					
					if( (doc_gb=='03'||doc_gb=='13') && rowsObj.length==0){
						$('#btn_job_view').hide();
						$('#btn_report').hide();
						$('#ly_doc03_text').show();
					}
					
					var obj = $('#g_jobs').data('gridObj');
					obj.rows = rowsObj;
					setGridRows(obj);
					//컬럼 자동 조정 기능
					$('body').resizeAllColumns();  
					
					$.each(rowsObj,function(idx,data){
						var job_id = rowsObj[idx].job_id;
						
						aKey.push(job_id);
						obj.grid_idx++;
					});
				});
				
				try{viewProgBar(false);}catch(e){}
			}
		, null );
		
		xhr.sendRequest();
	}
	
	
	function getDocJobListMy_file(doc_cd, doc_gb) {
		
		try{viewProgBar(true);}catch(e){}
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=docFileList&doc_cd='+doc_cd;
		
		var xhr = new XHRHandler( url, frm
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
					
					if( (doc_gb=='03'||doc_gb=='13') && rowsObj.length==0){
						$('#btn_job_view').hide();
						$('#btn_report').hide();
						$('#ly_doc03_text').show();
					}
					
					var obj = $('#g_jobs').data('gridObj');
					obj.rows = rowsObj;
					setGridRows(obj);
					//컬럼 자동 조정 기능
					$('body').resizeAllColumns(); 
					
					$.each(rowsObj,function(idx,data){
						var job_id = rowsObj[idx].job_id;
						
						aKey.push(job_id);
						obj.grid_idx++;
					});
				});
				
				try{viewProgBar(false);}catch(e){}
			}
		, null );
		
		xhr.sendRequest();
	}
	

	function getDocJobListMy_ctm(doc_cd,doc_gb,data_center){
		try{viewProgBar(true);}catch(e){}
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemGb=docJobList&s_doc_cd='+doc_cd+'&s_doc_gb='+doc_gb+'&s_data_center='+data_center;
		
		var xhr = new XHRHandler( url, frm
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
					
					if( (doc_gb=='03'||doc_gb=='13') && rowsObj.length==0){
						$('#btn_job_view').hide();
						$('#btn_report').hide();
						$('#ly_doc03_text').show();
					}
					
					var obj = $('#g_jobs').data('gridObj');
					obj.rows = rowsObj;
					setGridRows(obj);
					//컬럼 자동 조정 기능
					$('body').resizeAllColumns(); 
					
					$.each(rowsObj,function(idx,data){
						var job_id = rowsObj[idx].job_id;
						
						aKey.push(job_id);
						obj.grid_idx++;
					});
				});
				
				try{viewProgBar(false);}catch(e){}
			}
		, null );
		
		xhr.sendRequest();
	}
	

	function getAutoWorkList(){
		if($('#g_tmp2_1').data('hid')!='N') return false;
		
		try{viewProgBar(true);}catch(e){}
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=customCodeList&s_use_yn=Y&s_c_gb=JOB_WORK';
		
		<%if( !"99".equals(SS_USER_GB) ) out.println("url += '&s_c_user_cd="+SS_USER_CD+"';");%>
		
		var xhr = new XHRHandler( url, f_2_s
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
							rowsObj[idx].job_work = rowsObj[idx].c_cd;
							rowsObj[idx].job_work_nm = rowsObj[idx].c_nm;
							
							rowsObj[idx].job_kind = rowsObj[idx].c_etc_4;
							rowsObj[idx].svr_grp = rowsObj[idx].c_etc_5;
						});
					}
					
					var obj = $('#g_tmp2_1').data('gridObj');
					obj.rows = rowsObj;
					setGridRows(obj);
					//컬럼 자동 조정 기능
					$('body').resizeAllColumns(); 
					
				});
				
				try{viewProgBar(false);}catch(e){}
			}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDocWorkListMy(doc_cd){
		try{viewProgBar(true);}catch(e){}
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=docWorkList&doc_cd='+doc_cd;
		
		var xhr = new XHRHandler( url, frm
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
					
					var obj = $('#g_jobs').data('gridObj');
					obj.rows = rowsObj;
					setGridRows(obj);
					//컬럼 자동 조정 기능
					$('body').resizeAllColumns();
					
					$.each(rowsObj,function(idx,data){
						var job_work = rowsObj[idx].job_work;
						
						aKey.push(job_work);
						obj.grid_idx++;
					});
				});
				
				try{viewProgBar(false);}catch(e){}
			}
		, null );
		
		xhr.sendRequest();
	}
	
</script>

