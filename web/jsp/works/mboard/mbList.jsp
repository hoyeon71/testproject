<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	MBoardBean bCodeDetail		= (MBoardBean)request.getAttribute("bCodeDetail");
	
	String s_mboard_gb = CommonUtil.isNull(paramMap.get("s_mboard_gb"));
	String s_m_code_cd = CommonUtil.isNull(paramMap.get("s_m_code_cd"));

	String v_gb = CommonUtil.isNull(paramMap.get("v_gb"));
	
	String s_m_code_nm = CommonUtil.isNull(paramMap.get("s_m_code_nm"));
	String s_b_code_cd = CommonUtil.isNull(paramMap.get("s_b_code_cd"));
	String s_b_code_nm = CommonUtil.isNull(paramMap.get("s_b_code_nm"));
	
	String s_b_title = CommonUtil.isNull(paramMap.get("s_b_title"));
	String s_user_nm = CommonUtil.isNull(paramMap.get("s_user_nm"));
	
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_mboard_gb' name='s_mboard_gb' value='<%=s_mboard_gb %>' />
	<input type='hidden' id='s_m_code_cd' name='s_m_code_cd' value='<%=s_m_code_cd %>' />
	
	<input type='hidden' id='v_gb' name='v_gb' value='<%=v_gb %>' />
	<input type='hidden' id='s_m_code_nm' name='s_m_code_nm' value='<%=s_m_code_nm %>' />
	<input type='hidden' id='s_b_code_cd' name='s_b_code_cd' value='<%=s_b_code_cd %>' />
	<input type='hidden' id='s_b_code_nm' name='s_b_code_nm' value='<%=s_b_code_nm %>' />
	
	<input type='hidden' id='s_b_cd' name='s_b_cd' value='' />
	
	<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
		<li id='searchMenu_01_01' style='width:230px;'>
			<div >
				<div style='float:left;padding-top:3px;width:60px;'>제목(%)</div>
				 : <input type='text' name='s_b_title' style='width:150px;' value='<%=s_b_title %>' />
				<div style='clear:both;' />
				<div style='float:left;padding-top:3px;width:60px;'>등록자</div>
				 : <input type='text' name='s_user_nm' style='width:150px;' value='<%=s_user_nm %>' />
				<div style='clear:both;' />
			</div>
			<div style='text-align:right;padding:5px 2px 2px 0px'>
				<span id='btn_searchMenu_01'>검색</span>
			</div>
		</li>
	</ul>
	
	
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<div  id='t_<%=gridId %>' class='title_area' >
					<span>[<%=s_m_code_nm %>] <%=s_b_code_nm %></span>
				</div>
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
					
					<span id='btn_add' style='display:none'>추가</span>
				</div>
			</h4>			
		</td>
	</tr>
</table>
	
<script>
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = '';
		if(columnDef.id=='b_title'){
			var b_cd = getCellValue(gridObj,row,'b_cd');
			ret = "<a href='#' onclick=\"goDetail('"+b_cd+"');\" />"+value+"</a>";
		}else{
			ret = value;
		}
		return ret;
	}
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
	   		{formatter:gridCellNoneFormatter,field:'row_num',id:'row_num',name:'순번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter,field:'b_title',id:'b_title',name:'제목',width:400,minWidth:400,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		,{formatter:gridCellNoneFormatter,field:'file_count',id:'file_count',name:'첨부파일 갯수',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'pop_yn',id:'pop_yn',name:'팝업',width:60,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'ins_date',id:'ins_date',name:'등록일시',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'user_info',id:'user_info',name:'등록자',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'b_cd',id:'b_cd',name:'b_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
		<%if("99".equals(SS_USER_GB) || !"Y".equals(bCodeDetail.getAdmin_yn()) ){%>
			$('#btn_add').show().button().unbind('click').click(function(){
				goMBoardW();
			});
		<%}%>
		
		/* 그리드 너비 자동 조절을 위해 viewGrid값에 옵션 추가 설정*/
// 		viewGrid_1(gridObj,"ly_"+gridObj.id);
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');

		var icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_01' title='Search' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-search'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				$('#ly_searchMenu_01').hide();
				getMBoardList();
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		getMBoardList();
			
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goDetail(b_cd){
		var f_s = document.f_s;
		
		$('#v_gb').val('V');
		$('#s_b_cd').val(b_cd);
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goMBoardW(){
		var f_s = document.f_s;
		
		$('#v_gb').val('W');
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function getMBoardList(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=mBoardList';
		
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
						
						//컬럼 자동 조정 기능
						$('body').resizeAllColumns();
						
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(items.attr('cnt'))+' ]');
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	

</script>

