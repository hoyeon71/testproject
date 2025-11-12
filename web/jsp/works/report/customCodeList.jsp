<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	
	String s_c_gb = CommonUtil.isNull(paramMap.get("s_c_gb"));
	String s_c_cd = CommonUtil.isNull(paramMap.get("s_c_cd"));
	String sl_c_cd = CommonUtil.isNull(paramMap.get("sl_c_cd"));
	
	List<CommonBean> cmdNodeList = null;
	
	String sCode = "Code";
	String sCodeValue = "Code Value";
	if("CMD_NODE".equals(s_c_gb)){
		sCode = "서버";
		sCodeValue = "업무";
		
		cmdNodeList = CommonUtil.getCustomCodeList("CMD_NODE");
	}else if("CTM_CMD_NODE".equals(s_c_gb)){
		sCode = "서버";
		sCodeValue = "업무";
	}else if("CTM_APPL_FT".equals(s_c_gb)){
		sCodeValue = "Account";
	}
	
	String cd_len = "24";
	
	String title_gb = CommonUtil.getMessage("ADMIN.CATEGORY.GB.03.GB.0301");
	if(s_c_gb.startsWith("CTM_")){
		title_gb = "CTM설정";
	}
	
	List<CommonBean> groupList		= (List)request.getAttribute("groupList");
	List<CommonBean> deptList		= (List)request.getAttribute("deptList");
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_c_gb' name='s_c_gb' value='<%=s_c_gb %>' />
	
					<div id='t_<%=gridId %>' class='title_area' >
						<span>[<%=title_gb %>] <%=CommonUtil.getMessage("CUSTOM.CODE.GB."+s_c_gb) %></span>
					</div>
				</form>	
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_2" name="f_2" method="post" onsubmit="return false;">
				<input type='hidden' name='c_gb' value='<%=s_c_gb %>' />
				
				<div id='hid_inputs' style='display:none;'></div>
			</form>
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<input type='hidden' name='c_gb' value='<%=s_c_gb %>' />
			
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<%if(!"S_CD".equals(s_c_gb)){%>
					<div style='float:left;'>
						<span id='btn_import_pop' style='display:none'>Excel Import</span>
						
						<span id='btn_use_y' style='display:none'>사용</span>
						<span id='btn_use_n' style='display:none'>미사용</span>
						
						<span id='btn_user' style='display:none'>담당자설정</span>
					</div>
					<span id='btn_ins' style='display:none'>등록</span>
					<span id='btn_del' style='display:none'>삭제</span>
					<%} %>
					
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>저장</span>
					
					<span id='btn_excel' style='display:none'>Excel Export</span>
				</div>
			</h4>
		</td>
	</tr>
</table>

<div id="dl_import" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr >
		<td id='ly_g_import' style='vertical-align:top;' >
			<form id="f_import" name="f_import" method="post" onsubmit="return false;" enctype="multipart/form-data">
				<input type='hidden' name='c_gb' value='<%=s_c_gb %>' />
				
				<div id="g_import" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<div style='float:left;'>
						<span id='btn_excel_sample' >Excel Sample</span>
					</div>
					
					<span id='btn_import' >Import</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>
  
<%-- <ul id="ly_ContextMenu_01" style='width:100px;position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_01_01' ><a href="#">전체선택</a></li>
	<%if(!"S_CD".equals(s_c_gb)){ %>
	<li id='contextMenu_01_02' ><a href="#">등록복사</a></li>
	<%} %>
</ul> --%>

<div id="dl_udtUser" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_udtUser' style='vertical-align:top;' >
			<div id="g_udtUser" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_udt_user' >저장</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<div id="dl_ssh" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_ssh' style='vertical-align:top;' >
			<form id="f_ssh" name="f_ssh" method="post" onsubmit="return false;" >
			<div id="g_ssh" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				
				<div align='right' class='btn_area_s' >
					<span id='btn_ssh' >접속확인 및 저장</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<div id="dl_text" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_text' style='vertical-align:top;' >
			<form id="f_text" name="f_text" method="post" onsubmit="return false;" >
				<input type='hidden' name='c_gb' value='<%=s_c_gb %>' />
				
				<div id="g_text" class="ui-widget-header ui-corner-all" ></div>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_text' >저장</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>
  
<script>    
	var headerObj = new Array();    
	
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = value;
		var c_cd = getCellValue(gridObj,row,'c_cd');
		if(columnDef.id=='c_etc_91'){
			if(ret=='') ret = '[ 설정 ]';
			ret = "<a href='#' onclick=\"popEtcText('"+c_cd+"','91');\" >"+ret+"</a>";
		}
		return ret;
	}
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		<%if(!"S_CD".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'use_yn',id:'use_yn',name:'사용',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		<%}%>
	   		
	   		,{formatter:gridCellNoneFormatter,field:'c_cd',id:'c_cd',name:'<%=sCode %>',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_nm',id:'c_nm',name:'<%=sCodeValue %>',width:180,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		
	   		<%if("S_CD".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_1',id:'c_etc_1',name:'설정',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		<%}else if("CMD_NODE".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_1',id:'c_etc_1',name:'IP',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_2',id:'c_etc_2',name:'Port',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_3',id:'c_etc_3',name:'Owner',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4_os',id:'c_etc_4_os',name:'OS',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg',id:'c_etc_5_sg',name:'시스템구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_6',id:'c_etc_6',name:'업무구분',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_7_us',id:'c_etc_7_us',name:'Job Owners',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_8',id:'c_etc_8',name:'비교서버',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_9',id:'c_etc_9',name:'Round Robin',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm',id:'c_user_nm',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.0") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_1',id:'c_user_nm_1',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.1") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_2',id:'c_user_nm_2',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.2") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
<%-- 	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_3',id:'c_user_nm_3',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.3") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} --%>
	   		<%}else if("CTM_CMD_NODE".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4_os',id:'c_etc_4_os',name:'OS',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg_ctm',id:'c_etc_5_sg_ctm',name:'시스템구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_6',id:'c_etc_6',name:'업무구분',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_7_us',id:'c_etc_7_us',name:'Job Owners',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellCustomFormatter,field:'c_etc_91',id:'c_etc_91',name:'Job Paths',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm',id:'c_user_nm',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.0") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_1',id:'c_user_nm_1',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.1") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_2',id:'c_user_nm_2',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.2") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_3',id:'c_user_nm_3',name:'<%=CommonUtil.getMessage("NODE.USER.TITLE.3") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		<%}else if("JOB_WORK".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4_jk',id:'c_etc_4_jk',name:'구분',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg',id:'c_etc_5_sg',name:'시스템구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_6',id:'c_etc_6',name:'카테고리',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_78',id:'c_etc_78',name:'목표시간',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_1',id:'c_etc_1',name:'메뉴 비표시(그룹:01,02)',width:160,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_2',id:'c_etc_2',name:'업무로그',width:230,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm',id:'c_user_nm',name:'<%=CommonUtil.getMessage("WORK.USER.TITLE.0") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_1',id:'c_user_nm_1',name:'<%=CommonUtil.getMessage("WORK.USER.TITLE.1") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_2',id:'c_user_nm_2',name:'<%=CommonUtil.getMessage("WORK.USER.TITLE.2") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_3',id:'c_user_nm_3',name:'<%=CommonUtil.getMessage("WORK.USER.TITLE.3") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'그룹',width:120,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'dept_cd',id:'dept_cd',name:'부서',width:120,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		<%}else if("CTM_JOB_WORK".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg_ctm',id:'c_etc_5_sg_ctm',name:'시스템구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_6',id:'c_etc_6',name:'카테고리',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_9',id:'c_etc_9',name:'Groups',width:200,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_1',id:'c_etc_1',name:'메뉴 비표시(그룹:01,02)',width:160,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm',id:'c_user_nm',name:'<%=CommonUtil.getMessage("WORK.USER.TITLE.0") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_1',id:'c_user_nm_1',name:'<%=CommonUtil.getMessage("WORK.USER.TITLE.1") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_2',id:'c_user_nm_2',name:'<%=CommonUtil.getMessage("WORK.USER.TITLE.2") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_user_nm_3',id:'c_user_nm_3',name:'<%=CommonUtil.getMessage("WORK.USER.TITLE.3") %>',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}else if("CTM_SCHED_TABLE".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg_ctm',id:'c_etc_5_sg_ctm',name:'시스템구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}else if("CTM_APPL_FT".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_1',id:'c_etc_1',name:'L_Host',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_2',id:'c_etc_2',name:'L_Owner',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_3',id:'c_etc_3',name:'R_Host',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4',id:'c_etc_4',name:'R_Owner',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg_ctm',id:'c_etc_5_sg_ctm',name:'시스템구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}else if(s_c_gb.startsWith("JOB_MAIN")){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4_jk',id:'c_etc_4_jk',name:'구분',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg',id:'c_etc_5_sg',name:'시스템구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_6',id:'c_etc_6',name:'분류',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}else if(s_c_gb.startsWith("CTM_JOB_MAIN")){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5_sg_ctm',id:'c_etc_5_sg_ctm',name:'시스템구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_6',id:'c_etc_6',name:'분류',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}else if("CAL_CD".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_1',id:'c_etc_1',name:'확장',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}else if("ERR_CD".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4_err',id:'c_etc_4_err',name:'구분',width:150,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		<%}%>
	   		,{formatter:gridCellNoneFormatter,field:'sort',id:'sort',name:'정렬',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   	
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%if("CMD_NODE".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4',id:'c_etc_4',name:'c_etc_4',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5',id:'c_etc_5',name:'c_etc_5',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_7',id:'c_etc_7',name:'c_etc_7',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}else if("CTM_CMD_NODE".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4',id:'c_etc_4',name:'c_etc_4',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5',id:'c_etc_5',name:'c_etc_5',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_7',id:'c_etc_7',name:'c_etc_7',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}else if("JOB_WORK".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4',id:'c_etc_4',name:'c_etc_4',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5',id:'c_etc_5',name:'c_etc_5',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}else if("CTM_JOB_WORK".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5',id:'c_etc_5',name:'c_etc_5',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}else if("CTM_SCHED_TABLE".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5',id:'c_etc_5',name:'c_etc_5',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}else if("CTM_APPL_FT".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5',id:'c_etc_5',name:'c_etc_5',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}else if(s_c_gb.startsWith("JOB_MAIN")){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4',id:'c_etc_4',name:'c_etc_4',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5',id:'c_etc_5',name:'c_etc_5',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}else if(s_c_gb.startsWith("CTM_JOB_MAIN")){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_5',id:'c_etc_5',name:'c_etc_5',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}else if("ERR_CD".equals(s_c_gb)){%>
	   		,{formatter:gridCellNoneFormatter,field:'c_etc_4',id:'c_etc_4',name:'c_etc_4',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		<%}%>
	   	]
		,rows:[]
		,grid_idx:0
		,udt_row_org:{}
		,udtIdx:-1
		<%if(!"S_CD".equals(s_c_gb)){ %>
		,headerRowHeight:27
		,colspan:headerObj
		<%}%>
	};
	
	$(document).ready(function(){
		
		viewGrid_1(gridObj,"ly_"+gridObj.id);
		
		var icons = null;
		
		<%if( "JOB_WORK".equals(s_c_gb) || "CTM_JOB_WORK".equals(s_c_gb) ){ 
			aGb = CommonUtil.getMessage("USER.GB").split(",");
			String sUserDesc = "<div style='position:relative;width:340px;height:200px;overflow-y:auto;'>";
			sUserDesc += "<div style='font-weight:bold;font-size:14px;padding:0 0 5px 0;'>[사용자 그룹]</div>";
			for(int i=0;i<aGb.length;i++){
				if( "99".equals(aGb[i]) ) continue;
				sUserDesc+= "<div><div style='float:left;width:150px;' >"+aGb[i]+"</div><div style='float:right;width:160px;'>"+CommonUtil.getMessage("USER.GB."+aGb[i])+"</div><div style='clear:both;'/></div>";
			}
			aGb = CommonUtil.getMessage("BIND_VAR_W.GB").split(",");
			sUserDesc += "<div style='font-weight:bold;font-size:14px;padding:0 0 5px 0;margin-top:10px;'>[업무로그 변수]</div>";
			for(int i=0;i<aGb.length;i++){
				sUserDesc+= "<div ><div style='float:left;width:150px;' >"+aGb[i]+"</div><div style='float:right;width:160px;'>"+CommonUtil.getMessage("BIND_VAR.GB."+aGb[i])+"</div><div style='clear:both;'/></div>";
			}
			sUserDesc+= "</div>";
		%>
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='btn_desc' title=\"<%=sUserDesc %>\" style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		$('#btn_desc').button({icons:{primary:'ui-icon-help'},text:false});
		<%}%>
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		
		<%if( "CMD_NODE".equals(s_c_gb)||"JOB_WORK".equals(s_c_gb)||s_c_gb.startsWith("JOB_MAIN")||"CTM_CMD_NODE".equals(s_c_gb)||"CTM_JOB_WORK".equals(s_c_gb)||"CTM_SCHED_TABLE".equals(s_c_gb)
				||"CTM_APPL_FT".equals(s_c_gb) ||s_c_gb.startsWith("CTM_JOB_MAIN") ){%>
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_c_etc_5' name='s_c_etc_5' ><option value=''>전체</option>";
		<%
		if("CTM_CMD_NODE".equals(s_c_gb)||"CTM_JOB_WORK".equals(s_c_gb)||"CTM_SCHED_TABLE".equals(s_c_gb)
				||"CTM_APPL_FT".equals(s_c_gb)||s_c_gb.startsWith("CTM_JOB_MAIN") ){
			String[] aGrp = CommonUtil.getMessage("CTM.GB").split(",");
			for(int i=0;i<aGrp.length;i++){
		%>
			icons += "<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("CTM."+aGrp[i]+".NM") %></option>";	
		<%
			}	
		}else{
			String[] aGrp = CommonUtil.getMessage("SVR.SYS.GB").split(",");
			for(int i=0;i<aGrp.length;i++){
		%>
			icons += "<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage("SVR.SYS.GB."+aGrp[i]+"") %></option>";	
		<%
			}
		}
		%>
		
		icons += "</select>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		setSelectedValue(document.getElementById('s_svr_grp'),'<%=CommonUtil.isNull(paramMap.get("s_c_etc_5")) %>');
		<%}%>
		
		<%if( "JOB_WORK".equals(s_c_gb) || "ERR_CD".equals(s_c_gb) ){%>
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<select id='s_c_etc_4' name='s_c_etc_4' ><option value=''>전체</option>";
		<%
		String sTmp = "JOB.KIND.EZRA";
		if("ERR_CD".equals(s_c_gb)) sTmp = "JOB.ALARM.ERR.GB";
		String[] aGrp = CommonUtil.getMessage(sTmp).split(",");
		sTmp = "JOB.KIND.";
		if("ERR_CD".equals(s_c_gb)) sTmp = "JOB.ALARM.ERR.GB.";
		for(int i=0;i<aGrp.length;i++){
		%>
		icons += "<option value='<%=aGrp[i] %>' ><%=CommonUtil.getMessage(sTmp+aGrp[i]) %></option>";	
		<%
		}	
		%>
		icons += "</select>";
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		setSelectedValue(document.getElementById('s_c_etc_4'),'<%=CommonUtil.isNull(paramMap.get("s_c_etc_4")) %>');
		<%}%>
		
		icons = "<div style='float:right;padding-right:3px;'>";
		//icons += "<%=sCode %> : <input type='text' id='s_c_cd' name='s_c_cd' style='width:150px;' value='<%=s_c_cd %>' class='ime_disabled' />"
		icons += "<%=sCode %>(%) : <input type='text' id='sl_c_cd' name='sl_c_cd' style='width:150px;' value='<%=sl_c_cd %>' class='ime_disabled' />"
		icons += "</div>";
		$('#t_'+gridObj.id).append(icons);
		
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getCustomCodeList();
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			
			if($('#dl_udtUser').data('dialog') !=null
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_udtUser *, #btn_user *, .ui-autocomplete *')){
				try{dlClose('dl_udtUser');}catch(e){}
			}
			
		}).contextmenu(function(e){
			if($('#dl_udtUser').data('dialog') !=null
					&& !$(e.target).is('#ly_ContextMenu_01 *, .ui-dialog-titlebar *, .ui-datepicker-header *, #dl_udtUser *, #btn_user *, .ui-autocomplete *')){
				try{dlClose('dl_udtUser');}catch(e){}
			}
		});
		
		$('.cl_ins').focusin(function(e){
			clearGridSelected(gridObj);
			
			initBtn();
		});
		
		$('#'+gridObj.id).data('grid').onContextMenu.subscribe(function (e) {
			e.preventDefault();
			if(gridObj.udtIdx>0) return false;
			
			$('#contextMenu_01_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				setGridSelectedRowsAll(gridObj);
			});
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				$('#contextMenu_01_02').removeClass('ui-state-disabled').unbind('click').click(function(){
					var c_cd = getCellValue(gridObj,aSelRow[0],'c_cd');
					var c_nm = getCellValue(gridObj,aSelRow[0],'c_nm');
					var sort = getCellValue(gridObj,aSelRow[0],'sort');
					
					<%if("CMD_NODE".equals(s_c_gb)){%>
					var c_etc_1 = getCellValue(gridObj,aSelRow[0],'c_etc_1');
					var c_etc_2 = getCellValue(gridObj,aSelRow[0],'c_etc_2');
					var c_etc_3 = getCellValue(gridObj,aSelRow[0],'c_etc_3');
					var c_etc_4 = getCellValue(gridObj,aSelRow[0],'c_etc_4');
					var c_etc_5 = getCellValue(gridObj,aSelRow[0],'c_etc_5');
					var c_etc_6 = getCellValue(gridObj,aSelRow[0],'c_etc_6');
					var c_etc_7 = getCellValue(gridObj,aSelRow[0],'c_etc_7');
					var c_etc_8 = getCellValue(gridObj,aSelRow[0],'c_etc_8');
					var c_etc_9 = getCellValue(gridObj,aSelRow[0],'c_etc_9');
					<%}else if("CTM_CMD_NODE".equals(s_c_gb)){%>
					var c_etc_4 = getCellValue(gridObj,aSelRow[0],'c_etc_4');
					var c_etc_5 = getCellValue(gridObj,aSelRow[0],'c_etc_5');
					var c_etc_6 = getCellValue(gridObj,aSelRow[0],'c_etc_6');
					var c_etc_7 = getCellValue(gridObj,aSelRow[0],'c_etc_7');
					<%}else if("JOB_WORK".equals(s_c_gb)){%>
					var c_etc_4 = getCellValue(gridObj,aSelRow[0],'c_etc_4');
					var c_etc_5 = getCellValue(gridObj,aSelRow[0],'c_etc_5');
					var c_etc_6 = getCellValue(gridObj,aSelRow[0],'c_etc_6');
					var c_etc_7 = getCellValue(gridObj,aSelRow[0],'c_etc_7');
					var c_etc_8 = getCellValue(gridObj,aSelRow[0],'c_etc_8');
					var c_etc_1 = getCellValue(gridObj,aSelRow[0],'c_etc_1');
					var c_etc_2 = getCellValue(gridObj,aSelRow[0],'c_etc_2');
					<%}else if("CTM_JOB_WORK".equals(s_c_gb)){%>
					var c_etc_5 = getCellValue(gridObj,aSelRow[0],'c_etc_5');
					var c_etc_6 = getCellValue(gridObj,aSelRow[0],'c_etc_6');
					var c_etc_9 = getCellValue(gridObj,aSelRow[0],'c_etc_9');
					var c_etc_1 = getCellValue(gridObj,aSelRow[0],'c_etc_1');
					<%}else if("CTM_SCHED_TABLE".equals(s_c_gb)){%>
					var c_etc_5 = getCellValue(gridObj,aSelRow[0],'c_etc_5');
					<%}else if("CTM_APPL_FT".equals(s_c_gb)){%>
					var c_etc_1 = getCellValue(gridObj,aSelRow[0],'c_etc_1');
					var c_etc_2 = getCellValue(gridObj,aSelRow[0],'c_etc_2');
					var c_etc_3 = getCellValue(gridObj,aSelRow[0],'c_etc_3');
					var c_etc_4 = getCellValue(gridObj,aSelRow[0],'c_etc_4');
					var c_etc_5 = getCellValue(gridObj,aSelRow[0],'c_etc_5');
					<%}else if(s_c_gb.startsWith("JOB_MAIN")){%>
					var c_etc_4 = getCellValue(gridObj,aSelRow[0],'c_etc_4');
					var c_etc_5 = getCellValue(gridObj,aSelRow[0],'c_etc_5');
					var c_etc_6 = getCellValue(gridObj,aSelRow[0],'c_etc_6');
					<%}else if(s_c_gb.startsWith("CTM_JOB_MAIN")){%>
					var c_etc_5 = getCellValue(gridObj,aSelRow[0],'c_etc_5');
					var c_etc_6 = getCellValue(gridObj,aSelRow[0],'c_etc_6');
					<%}else if("CAL_CD".equals(s_c_gb)){%>
					var c_etc_1 = getCellValue(gridObj,aSelRow[0],'c_etc_1');
					<%}else if("ERR_CD".equals(s_c_gb)){%>
					var c_etc_4 = getCellValue(gridObj,aSelRow[0],'c_etc_4');
					<%}%>
					
					$('#i_c_cd').focus();
					
					$('#i_c_cd').val(c_cd);
					$('#i_c_nm').val(c_nm);
					$('#i_sort').val(sort);
					
					<%if("CMD_NODE".equals(s_c_gb)){%>
					$('#i_c_etc_1').val(c_etc_1);
					$('#i_c_etc_2').val(c_etc_2);
					$('#i_c_etc_3').val(c_etc_3);
					setSelectedValue(document.getElementById('i_c_etc_4'),c_etc_4);
					setSelectedValue(document.getElementById('i_c_etc_5'),c_etc_5);
					setSelectedValue(document.getElementById('i_c_etc_6'),c_etc_6);
					$('#i_c_etc_7').val(c_etc_7);
					setSelectedValue(document.getElementById('i_c_etc_8'),c_etc_8);
					$('#i_c_etc_9').val(c_etc_9);
					<%}else if("CTM_CMD_NODE".equals(s_c_gb)){%>
					setSelectedValue(document.getElementById('i_c_etc_4'),c_etc_4);
					setSelectedValue(document.getElementById('i_c_etc_5'),c_etc_5);
					setSelectedValue(document.getElementById('i_c_etc_6'),c_etc_6);
					$('#i_c_etc_7').val(c_etc_7);
					<%}else if("JOB_WORK".equals(s_c_gb)){%>
					setSelectedValue(document.getElementById('i_c_etc_4'),c_etc_4);
					setSelectedValue(document.getElementById('i_c_etc_5'),c_etc_5);
					$('#i_c_etc_6').val(c_etc_6);
					setSelectedValue(document.getElementById('i_c_etc_7'),c_etc_7);
					setSelectedValue(document.getElementById('i_c_etc_8'),c_etc_8);
					$('#i_c_etc_1').val(c_etc_1);
					$('#i_c_etc_2').val(c_etc_2);
					<%}else if("CTM_JOB_WORK".equals(s_c_gb)){%>
					setSelectedValue(document.getElementById('i_c_etc_5'),c_etc_5);
					$('#i_c_etc_6').val(c_etc_6);
					$('#i_c_etc_9').val(c_etc_9);
					<%}else if("CTM_SCHED_TABLE".equals(s_c_gb)){%>
					setSelectedValue(document.getElementById('i_c_etc_5'),c_etc_5);
					<%}else if("CTM_APPL_FT".equals(s_c_gb)){%>
					$('#i_c_etc_1').val(c_etc_1);
					$('#i_c_etc_2').val(c_etc_2);
					$('#i_c_etc_3').val(c_etc_3);
					$('#i_c_etc_4').val(c_etc_4);
					setSelectedValue(document.getElementById('i_c_etc_5'),c_etc_5);
					<%}else if(s_c_gb.startsWith("JOB_MAIN")){%>
					setSelectedValue(document.getElementById('i_c_etc_4'),c_etc_4);
					setSelectedValue(document.getElementById('i_c_etc_5'),c_etc_5);
					setSelectedValue(document.getElementById('i_c_etc_6'),c_etc_6);
					<%}else if(s_c_gb.startsWith("CTM_JOB_MAIN")){%>
					setSelectedValue(document.getElementById('i_c_etc_5'),c_etc_5);
					setSelectedValue(document.getElementById('i_c_etc_6'),c_etc_6);
					<%}else if("CAL_CD".equals(s_c_gb)){%>
					setSelectedValue(document.getElementById('i_c_etc_1'),c_etc_1);
					<%}else if("ERR_CD".equals(s_c_gb)){%>
					setSelectedValue(document.getElementById('i_c_etc_4'),c_etc_4);
					<%}%>
					
					
					initIme();
					$('#i_c_cd').focus();
					
				});
			}else{
				$('#contextMenu_01_02').addClass('ui-state-disabled').unbind('click');
			}
			
			$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		getCustomCodeList();
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
		});
		
		$( "#btn_del" ).button().unbind('click').click(function(){
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				
				var aHtml = [];
				for(var i=0;i<aSelRow.length;i++){
					var sTmp = ""; 
						
					aHtml.push("<input type='hidden' name='c_cd' value='"+getCellValue(gridObj,aSelRow[i],'c_cd')+"'  />");
				}
				$('#hid_inputs').html(aHtml.join(''));
				
				if(confirm('<%=CommonUtil.getMessage("DEBUG.07") %>')) goPrc('del');
				
			}else{
				alert('<%=CommonUtil.getMessage("ERROR.25") %>');
				return false;
			}
			
			
		});
		

		$( "#btn_use_y" ).button().unbind('click').click(function(){
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				
				var aHtml = [];
				for(var i=0;i<aSelRow.length;i++){
					var sTmp = ""; 
						
					aHtml.push("<input type='hidden' name='c_cd' value='"+getCellValue(gridObj,aSelRow[i],'c_cd')+"'  />");
				}
				$('#hid_inputs').html(aHtml.join(''));
				
				goPrc('use_y');
			}else{
				alert('<%=CommonUtil.getMessage("ERROR.25") %>');
				return false;
			}
			
			
		});

		$( "#btn_use_n" ).button().unbind('click').click(function(){
			
			var aSelRow = new Array;
			aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
			if(aSelRow.length>0){
				
				var aHtml = [];
				for(var i=0;i<aSelRow.length;i++){
					var sTmp = ""; 
						
					aHtml.push("<input type='hidden' name='c_cd' value='"+getCellValue(gridObj,aSelRow[i],'c_cd')+"'  />");
				}
				$('#hid_inputs').html(aHtml.join(''));
				
				goPrc('use_n');
			}else{
				alert('<%=CommonUtil.getMessage("ERROR.25") %>');
				return false;
			}
			
			
		});
		
		$('#'+gridObj.id).data('grid').onSelectedRowsChanged.subscribe(function (e, args) {
			
			if(gridObj.udtIdx > -1){
				var aSelRow = new Array;
				aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
				for(var i=0;i<aSelRow.length;i++){
					if(gridObj.udtIdx!=aSelRow[i]){
						clearModify();
						return false;
					}
				}
			}
			
		});
		
		
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			clearModify();
		});
		
		$( "#btn_ins,#btn_udt" ).button().unbind('click').click(function(){
			$('#hid_inputs').empty();
			
			if($(this).attr('id')=='btn_ins'){
				if( isNullInput($('#i_c_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","["+sCode+"]","") %>') ) return false;
				
				<%//if( !"CTM_APPL_FT".equals(s_c_gb) ){%>
				if(!isCCd($('#i_c_cd').val())){
					alert('<%=CommonUtil.getMessage("ERROR.50") %>');
					$('#i_c_cd').focus();
					return false;
				}
				<%//}%>
				
				<%if("CMD_NODE".equals(s_c_gb)){%>
				if($('#i_c_cd').val().toUpperCase()=='DUMMY'){
					alert('[DUMMY] 해당 코드명은 사용할 수 없습니다.');
					return false;
				}
				<%}%>
			}
			
			if($("#f_1 [name='c_cd']:enabled").length<1){
				alert("<%=CommonUtil.getMessage("ERROR.16") %>");
				return false;
			}
			
			var bErr = false;
			$("#f_1 [name='c_nm']:enabled").each(function(i){
				
				if( isNullInput($("#f_1 [name='c_nm']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","["+sCodeValue+"]","") %>') ){
					bErr = true;
					return false;
				}
		   		
				<%if("CMD_NODE".equals(s_c_gb)){%>
				if( isNullInput($("#f_1 [name='c_etc_1']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[IP]","") %>') ){
					bErr = true;
					return false;
				}
				if( isNullInput($("#f_1 [name='c_etc_2']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Port]","") %>') ){
					bErr = true;
					return false;
				}
		   		if( isNullInput($("#f_1 [name='c_etc_3']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Owner]","") %>') ){
					bErr = true;
					return false;
				}
		   		if( isNullInput($("#f_1 [name='c_etc_4']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[OS]","") %>') ){
					bErr = true;
					return false;
				}
		   		if( isNullInput($("#f_1 [name='c_etc_5']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시스템구분]","") %>') ){
					bErr = true;
					return false;
				}
		   		if( isNullInput($("#f_1 [name='c_etc_6']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[업무구분]","") %>') ){
					bErr = true;
					return false;
				}
		   		if( isNullInput($("#f_1 [name='c_etc_7']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Job Owners]","") %>') ){
					bErr = true;
					return false;
				}
		   		if($("#f_1 [name='c_etc_8']:enabled").val()!='' && $("#f_1 [name='c_cd']:enabled").val()==$("#f_1 [name='c_etc_8']:enabled").val()){
		   			alert('[비교서버]의 값이 동일합니다.');
		   			bErr = true;
					return false;
		   		}
		   		
		   		var owner = trim($("#f_1 [name='c_etc_3']:enabled").val());
		   		if(owner.toUpperCase()=="SSH"){
		   			$("#f_1 [name='c_etc_3']:enabled").val('SSH');
		   			
		   			if($("#f_1 [name='c_etc_9']:enabled").val()!=''){
			   			alert('SSH 설정시 [Round Robin]은 설정할 수 없습니다.');
			   			bErr = true;
						return false;
			   		}
		   		}
		   		<%}else if("JOB_WORK".equals(s_c_gb)){%>
		   		if($("#f_1 [name='c_etc_7']:enabled").val()!='' || $("#f_1 [name='c_etc_8']:enabled").val()!=''){
		   			if( isNullInput($("#f_1 [name='c_etc_7']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[목표시간(시)]","") %>') ){
						bErr = true;
						return false;
					}
		   			if( isNullInput($("#f_1 [name='c_etc_8']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[목표시간(분)]","") %>') ){
						bErr = true;
						return false;
					}
		   		}
		   		<%}else if("CTM_CMD_NODE".equals(s_c_gb)){%>
		   		if( isNullInput($("#f_1 [name='c_etc_4']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[OS]","") %>') ){
					bErr = true;
					return false;
				}
		   		if( isNullInput($("#f_1 [name='c_etc_5']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시스템구분]","") %>') ){
					bErr = true;
					return false;
				}
		   		if( isNullInput($("#f_1 [name='c_etc_6']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[업무구분]","") %>') ){
					bErr = true;
					return false;
				}
		   		if( isNullInput($("#f_1 [name='c_etc_7']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[Job Owners]","") %>') ){
					bErr = true;
					return false;
				}
		   		<%}else if("CTM_APPL_FT".equals(s_c_gb)){%>
				if( isNullInput($("#f_1 [name='c_etc_1']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[L_Host]","") %>') ){
					bErr = true;
					return false;
				}
				if( isNullInput($("#f_1 [name='c_etc_2']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[L_Owner]","") %>') ){
					bErr = true;
					return false;
				}
				if( isNullInput($("#f_1 [name='c_etc_3']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[R_Host]","") %>') ){
					bErr = true;
					return false;
				}
				if( isNullInput($("#f_1 [name='c_etc_4']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[R_Owner]","") %>') ){
					bErr = true;
					return false;
				}
				if( isNullInput($("#f_1 [name='c_etc_5']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[시스템구분]","") %>') ){
					bErr = true;
					return false;
				}
		   		
		   		<%}%>
				
				if( isNullInput($("#f_1 [name='sort']:enabled").eq(i),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[정렬]","") %>') ){
					bErr = true;
					return false;
				}
			});
			
			if(!bErr){
				if($(this).attr('id')=='btn_ins') goPrc('ins');
				else goPrc('udt');
			}
			
		});
		
		$( "#btn_user" ).button().unbind('click').click(function(){
			
			var gridObj_s = {
				id : "g_udtUser"
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'udt_user_gb',id:'udt_user_gb',name:'구분',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					,{formatter:gridCellNoneFormatter,field:'udt_user_nm',id:'udt_user_nm',name:'담당자',width:180,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					
					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				]
				,rows:[]
				,vscroll:false
			};
			
			$('#'+gridObj_s.id).width(300);
			viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
			
			var rowsObj = new Array();
			rowsObj.push({
				grid_idx:0
				
				,udt_user_gb:"<div class='gridInput_area' ><select id='c_user_gb' style='width:100%;'><option value='0'>담당자</option><%aGb = "1,2,3".split(",");for(int i=0;i<aGb.length;i++){out.print("<option value='"+aGb[i]+"' >부담당자_"+aGb[i]+"</option>");}%></select></div>"
				,udt_user_nm:"<div class='gridInput_area' ><input type='hidden' id='c_user_cd' value='' /><input type='text' id='c_user_nm' style='width:100%;' /></div>"
			});
			gridObj_s.rows = rowsObj;
			setGridRows(gridObj_s);
			//컬럼 자동 조정 기능
			$('body').resizeAllColumns();
				
			initIme();
			
			dlPop01('dl_udtUser','담당자 설정',300,150,false);
			
			$('#c_user_nm').unbind('keypress').keypress(function(e){
				if(e.keyCode==13 && trim($(this).val())!=''){
					getUserList($(this).val());
				}
			}).unbind('keyup').keyup(function(e){
				if($('#c_user_cd').val()!='' && $(this).data('sel_v') != $(this).val()){
					$('#c_user_cd').val('');
					$(this).removeClass('input_complete');
				}
			});
			$( "#btn_udt_user" ).button().unbind('click').click(function(){
				if( $('#c_user_cd').val()=='' ){
					//alert('<%=CommonUtil.getMessage("ERROR.11") %>');
					//$('#c_user_nm').focus();
					//return false;
				}
				
				var aSelRow = new Array;
				aSelRow = $('#'+gridObj.id).data('grid').getSelectedRows();
				if(aSelRow.length>0){
					var aHtml = [];
					for(var i=0;i<aSelRow.length;i++){
						var sTmp = ""; 
							
						aHtml.push("<input type='hidden' name='c_cd' value='"+getCellValue(gridObj,aSelRow[i],'c_cd')+"'  />");
					}
					$('#hid_inputs').html(aHtml.join(''));
					
					goPrc('udt_user');
				}else{
					alert('<%=CommonUtil.getMessage("ERROR.25") %>');
					return false;
				}
				
			});
				
		});
		
		$( "#btn_import_pop" ).button().unbind('click').click(function(){
			var gridObj_s = {
				id : "g_import"
				,colModel:[
					{formatter:gridCellNoneFormatter,field:'file_excel',id:'file_excel',name:'Excel',width:380,headerCssClass:'cellCenter',cssClass:'cellLeft'}
					   	
					,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
				]
				,rows:[]
			};
				
			viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
			
			var rowsObj = new Array();
			rowsObj.push({
				grid_idx:0
				
				,file_excel:"<div class='gridInput_area' ><input type='file' id='file_excel' name='file_excel' style='width:100%;'  /></div>"
			});
			gridObj_s.rows = rowsObj;
			setGridRows(gridObj_s);
			//컬럼 자동 조정 기능
			$('body').resizeAllColumns();
			
			initIme();
			
			dlPop01('dl_import','Excel Import',400,150,false);
			
			$( "#btn_excel_sample" ).button().unbind('click').click(function(){
				var f = document.f_import;
				
				f.target = "_blank";
				f.action = "<%=sContextPath %>/works.do?c=a0301_excel_sample"; 
				f.submit();
			});	
			
			$( "#btn_import" ).show().button().unbind('click').click(function(){
				if( !("xls" == getFileKb($('#file_excel').val()) || "xlsx" == getFileKb($('#file_excel').val())) ){
					alert("["+getFileKb($('#file_excel').val())+"] <%=CommonUtil.getMessage("ERROR.21") %>");
					return false;
				}
				
				var f = document.f_import;
				
				try{viewProgBar(true);}catch(e){}
				f.target = prcFrameId;
				f.action = "<%=sContextPath %>/works.do?c=a0301_excel_import"; 
				f.submit();
			});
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
	
	function goPrc(flag){
		
		var f = null;
		if('ins'==flag||'udt'==flag){
			f = document.f_1;
		}else{
			f = document.f_2;
		}
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		if(flag=='udt_user') f.action = "<%=sContextPath %>/works.do?c=a0301_p&flag="+flag+"&c_user_cd="+$('#c_user_cd').val()+"&sort="+$('#c_user_gb').val();
		else f.action = "<%=sContextPath %>/works.do?c=a0301_p&flag="+flag; 
		f.submit();
	}
	
	function clearModify(){
		var idx = gridObj.udtIdx;
		if(idx>-1){
			gridObj.rows[idx] = $.extend(true,{},gridObj.udt_row_org);
			setGridRow(gridObj,idx,gridObj.rows[idx]);
		}
		
		initBtn();
	}
	
	function initBtn(){
		initExcelJob();
		gridObj.udtIdx = -1;
		gridObj.udt_row_org = {};
		
		$( "#btn_use_y" ).hide();
		$( "#btn_use_n" ).hide();
		$( "#btn_user" ).hide();
		$( "#btn_del" ).hide();
		//$( "#btn_ins" ).show();
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		
		<%if( "CMD_NODE".equals(s_c_gb) ){%>
		$( "#btn_import_pop" ).show();
		<%}%>
		
		if($('#'+gridObj.id).data('dataView').getLength()>0){
			//$( "#btn_use_y" ).show();
			//$( "#btn_use_n" ).show();
			//$( "#btn_del" ).show(); 
			
			<%if( "CMD_NODE".equals(s_c_gb) || "JOB_WORK".equals(s_c_gb) || "CTM_CMD_NODE".equals(s_c_gb) || "CTM_JOB_WORK".equals(s_c_gb) ){%>
				//$( "#btn_user" ).show();
			<%}%>
		}
		
		$('.cl_ins').prop('disabled',false);
		
		gridObj.sortOff='N';
	}
	
	function getInsCustomCode(c_cd){
		getCustomCodeList(c_cd);
	}
	
	function getCustomCodeList(c_cd){
		$( "#btn_excel" ).hide();
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=customCodeList';
		if(c_cd!=null){
			url+='&s_c_cd='+encodeURIComponent(c_cd);
		}else{
			try{viewProgBar(true);}catch(e){}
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
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
							
							$( "#btn_excel" ).show();  
							
							if(c_cd!=null){
								rowsObj[0].grid_idx = ++gridObj.grid_idx;
								addGridRow(gridObj,rowsObj[0]);
								setGridScrollRowToTop(gridObj,$('#'+gridObj.id).data('dataView').getLength()-1);
							}
							
							<%if("CMD_NODE".equals(s_c_gb)){%>
							$( "#btn_excel" ).show();
							<%}%>
						}
						
						if(c_cd==null){
							gridObj.rows = rowsObj;
							setGridRows(gridObj);
							//컬럼 자동 조정 기능
							$('body').resizeAllColumns();  
							gridObj.grid_idx = gridObj.rows.length; 
						} 
						
					});
					
					if(c_cd!=null){
						if(aExcelJob.length>0){
							insExcelJob(aExcelJob[0]);
						}else{
							$('#i_c_cd').focus();
							try{viewProgBar(false);}catch(e){}
						}
					}else{
						
						initBtn();
						
						try{viewProgBar(false);}catch(e){}
					}
					
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getUserList(user_nm){
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userList&s_user_nm='+encodeURIComponent(user_nm);
		
		var xhr = new XHRHandler( url, frm
			,function(){
				var xmlDoc = this.req.responseXML;
				
				$(xmlDoc).find('doc').each(function(){
					
					var items = $(this).find('items');
						
					var aTags = new Array();
					if(items.attr('cnt')=='0'){
					}else{
						items.find('item').each(function(i){
							aTags.push({value: $(this).find('user_nm').text()
										,label:'['+$(this).find('dept_nm').text()+'] '+$(this).find('user_nm').text()
										,user_cd:$(this).find('user_cd').text()
										,dept_nm:$(this).find('dept_nm').text()
										});
						});
					}
					
					try{$( "#c_user_nm" ).autocomplete( "destroy" );}catch(e){};
					$( "#c_user_nm" ).autocomplete({
						source: aTags
						,autoFocus: false
						,focus: function( event, ui ) {
									
								}
						,select: function( event, ui ) {
									$(this).val(ui.item.value);
									$("#c_user_cd").val(ui.item.user_cd);
									
									$(this).data('sel_v',$(this).val());
									$(this).removeClass('input_complete').addClass('input_complete');
								}
						,disabled: false
						,create: function( event, ui ) {
									$(this).autocomplete('search',$(this).val()); 
								}
						,open : function(evt,ui){
									$(this).autocomplete('widget').css('z-index', 2999);
								}
						,close: function( event, ui ) {
									$(this).autocomplete( "destroy" );
									$(this).blur();
								}
						
					}).data( "autocomplete" )._renderItem = function( ul, item ) {
																return $( "<li></li>" )
																	.data( "item.autocomplete", item )
																	.append( "<a>" + item.label + "</a>" )
																	.appendTo( ul );
															};
					
				});
				
			}
		, null );
		
		xhr.sendRequest();
	}
	
	var aExcelJob = [];
	function initExcelJob(){
		aExcelJob.length = 0;
	}
	function getExcelJobList(s){
		initExcelJob();
		
		aExcelJob = $.parseJSON(s);
		
		if(aExcelJob.length>0) insExcelJob(aExcelJob[0]);
	}
	function insExcelJob(jObj){
		$('#i_c_cd').val(jObj.c_cd);
		$('#i_c_nm').val(jObj.c_nm);
		
		<%if("CMD_NODE".equals(s_c_gb)){%>
		$('#i_c_etc_1').val(jObj.c_etc_1);
		$('#i_c_etc_2').val(jObj.c_etc_2);
		$('#i_c_etc_3').val(jObj.c_etc_3);
		setSelectedValue(document.getElementById('i_c_etc_4'),jObj.c_etc_4);
		setSelectedValue(document.getElementById('i_c_etc_5'),jObj.c_etc_5);
		setSelectedValue(document.getElementById('i_c_etc_6'),jObj.c_etc_6);
		$('#i_c_etc_7').val(jObj.c_etc_7);
		setSelectedValue(document.getElementById('i_c_etc_8'),jObj.c_etc_8);
		<%}%>
		$('#i_sort').val(jObj.sort);
		
		aExcelJob.shift();
		$('#btn_ins').trigger('click');
	}
	
	
	function popSshPw(cmd_node,cmd_owner){
		var gridObj_s = {
			id : "g_ssh"
			,colModel:[
				{formatter:gridCellNoneFormatter,field:'cmd_owner_pw',id:'cmd_owner_pw',name:'비밀번호',width:200,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				   	
				,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			]
			,rows:[]
		};
			
		$('#'+gridObj_s.id).width(250);
		viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
			
		var rowsObj = new Array();
		rowsObj.push({
			grid_idx:0
			
			,cmd_owner_pw:"<div class='gridInput_area' ><input type='hidden' name='cmd_node' value='"+cmd_node+"' /><input type='hidden' name='cmd_owner' value='"+cmd_owner+"' /><input type='hidden' id='cmd_owner_pw' name='cmd_owner_pw' /><input type='password' id='cmd_owner_pw_t' name='cmd_owner_pw_t' style='width:100%' /></div>"
		});
		gridObj_s.rows = rowsObj;
		setGridRows(gridObj_s);
		//컬럼 자동 조정 기능
		$('body').resizeAllColumns();
		
		initIme();
			
		dlPop01('dl_ssh','['+cmd_node+'] '+cmd_owner,250,150,false);
		
		var rsa = new RSAKey();
		rsa.setPublic("<%=SS_PUBKEY_MOD %>", "<%=SS_PUBKEY_EXP %>");
		$( "#btn_ssh" ).button().unbind('click').click(function(){
			
			if( isNullInput($('#cmd_owner_pw_t'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[비밀번호]","") %>') ) return false;
			
			var cmd_owner_pw_t = $('#cmd_owner_pw_t').val();
			$('#cmd_owner_pw').val(rsa.encrypt(cmd_owner_pw_t));
			
			var f = f_ssh;
			
			try{viewProgBar(true);}catch(e){}
			f.target = prcFrameId;
			f.action = "<%=sContextPath %>/works.do?c=a0301_ssh&flag=ssh_pw"; 
			f.submit();
		});
	}
	
	function popEtcText(c_cd,n){
		var xhr = new XHRHandler('<%=sContextPath %>/common.do?c=cData&itemGb=customCodeDetail&s_c_gb=<%=s_c_gb %>&s_c_cd='+c_cd, null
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
						
						var etcText = '';
						if(items.attr('cnt')=='0'){
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
							etcText = rowsObj[0]['c_etc_'+n];
						}
						
						var headerObj = new Array();
						headerObj.push({name:"<div class='cellContent_1' style='height:200px;' ><textarea name='c_user_cd' id='etc_text' wrap='off' style='height:180px;width:100%;border:0px none;' ></textarea></div>",id_s:'etc_text',id_e:'etc_text'});
						var gridObj_s = {
							id : "g_text"
							,colModel:[
								{formatter:gridCellNoneFormatter,field:'etc_text',id:'etc_text',name:'설 정',width:350,headerCssClass:'cellCenter',cssClass:'cellCenter'}
								
								,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							]
							,rows:[]
							,headerRowHeight:200
							,colspan:headerObj
							,vscroll:false
						};
						
						$('#'+gridObj_s.id).width(400);
						viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
						
						$('#etc_text').val(toHtmlV(etcText));
						
						initIme();
						
						dlPop01('dl_text',""+c_cd+"",400,270,false);
						
						$( "#btn_text" ).button().unbind('click').click(function(){
							var f = document.f_text;
							
							try{viewProgBar(true);}catch(e){}
							f.target = prcFrameId;
							f.action = "<%=sContextPath %>/works.do?c=a0301_p&c_cd="+c_cd+"&flag=udt_etc_"+n; 
							f.submit();
							
						});
					});
					
				}
		, null ).sendRequest();
		
	}
	
	$("#btn_desc").poshytip({
		className: 'tip-yellowsimple'
		,bgImageFrameSize:12
		,showTimeout: 50
		,hideTimeout:100
		,liveEvents:true
		,allowTipHover: true
		,followCursor:false
		,showOn:'hover' // 'hover', 'focus', 'none'
		,alignTo: 'target' // 'cursor', 'target'
		,alignX: 'center' // 'right', 'center', 'left', 'inner-left', 'inner-right'
		,alignY:'top' //'bottom', 'center', 'top', 'inner-bottom', 'inner-top'
		,offsetY:5
	});
	
</script>

