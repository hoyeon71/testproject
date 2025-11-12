<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c+"";
	
	String aGb[] = null;
	
	String s_login_ymd = CommonUtil.isNull(paramMap.get("s_login_ymd"),CommonUtil.getCurDate("YMD"));
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	
	String s_combo = CommonUtil.isNull(paramMap.get("s_combo"));
	String s_value = CommonUtil.isNull(paramMap.get("s_value"));
	
	String dept_cd = CommonUtil.isNull(paramMap.get("dept_cd"));
	String group_cd = CommonUtil.isNull(paramMap.get("group_cd"));
	
	String groupInfo = CommonUtil.isNull(paramMap.get("groupInfo"));
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
			
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.01.GB.0107") %></span>
					</div>
					<input type='hidden' id='dept_cd'  name='dept_cd'  value='<%=dept_cd %>' /> 
					<input type='hidden' id='group_cd' name='group_cd' value='<%=group_cd %>' />
					<input type='hidden' id='groupInfo' name='groupInfo' value='<%=groupInfo %>' />			
				</form>
				
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;"  >
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>	
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
					<span id='btn_excel' style=''>Excel Export</span>
				</div>
			</h4>
		</td>
	</tr>
</table>


<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순 번',width:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'user_id',id:'user_id',name:'아이디',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'user_nm',id:'user_nm',name:'이 름',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'dept_nm',id:'dept_nm',name:'부 서',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'duty_nm',id:'duty_nm',name:'직 책',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'user_gb',id:'user_gb',name:'권 한',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'group_nm',id:'group_nm',name:'그 룹',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'serverCnt_group',id:'serverCnt_group',name:'서버(그룹)',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'serverCnt_personal',id:'serverCnt_personal',name:'서버(사용자)',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'approval_auth_yn',id:'approval_auth_yn',name:'결재권자',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'remote_remove_yn',id:'remote_remove_yn',name:'(파일전송)삭제권한',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'use_yn',id:'use_yn',name:'계정사용여부',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true} 
	   		,{formatter:gridCellNoneFormatter,field:'user_email',id:'user_email',name:'이메일',width:130,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'user_hp',id:'user_hp',name:'핸드폰',width:130,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'user_phone',id:'user_phone',name:'내선번호',width:130,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'ft_fb_word',id:'ft_fb_word',name:'금지어(파일전송)',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'fb_cmd',id:'fb_cmd',name:'금지명령어(작업)',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'allow_user_ip',id:'allow_user_ip',name:'허용IP',width:130,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'permit_mac',id:'permit_mac',name:'허용Mac',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'login_last_date',id:'login_last_date',name:'최근 로그인 일시',width:130,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'login_cd',id:'login_cd',name:'login_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'dept_cd',id:'dept_cd',name:'dept_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'group_cd',id:'group_cd',name:'group_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
		
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO'); 
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "<input type='text' id='s_value' name='s_value' style='width:100px;' />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";	
		icons += "검색구분 :  <select id='s_combo' name='s_combo' ><option value='total'>:: 전체 ::</option>";
		icons += "<option value='id' > 아이디 </option>";
		icons += "<option value='name' > 이름 </option>";
		icons += "</select>"; 
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
// 		if($("#s_combo").val() == "total")
// 		{
// 			$("#s_value").attr("disabled", true); 
// 		}
		
		$('#s_value,#s_combo').bind('keypress',function(e){
			if(e.keyCode==13) getUserLoginList();
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
		}).contextmenu(function(e){
			
		});
		
		$( "#btn_excel" ).button().unbind('click').click(function(){
			goExcel();
		});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
		
			getUserLoginList();
		});
		
		getUserLoginList();
	});
	
	//검색구분 전체일때 텍스트박스 비활성화
// 	$(function(){
// 		$('#s_combo').change(function(){
// 			if($("#s_combo").val() == "total")
// 			{
// 				$("#s_value").val(''); 
// 				$("#s_value").attr("disabled", true);
// 			}
// 		else
// 			{
// 				$("#s_value").removeAttr("disabled");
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
	
	function getUserLoginList(user_cd, user_id){
		$('#ly_total_cnt').html('');
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userListTotal';
		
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
							
							$.each(rowsObj, function(i){
	 							var serverCnt_group = rowsObj[i].serverCnt_group; 
	 							var serverCnt_personal = rowsObj[i].serverCnt_personal;
	 							var user_nm = rowsObj[i].user_nm;
 								var user_cd = rowsObj[i].user_cd;
 								var group_cd = rowsObj[i].group_cd;
 								var group_nm = rowsObj[i].group_nm;
 								var group_desc = rowsObj[i].group_desc;
 								
 								var grpServerCnt = "<a href='#'><span style='color:orange' onclick=\"top.popGroupAg_group('"+group_cd+"','"+group_nm+"','"+group_desc+"');\" >"+serverCnt_group+"</span></a>";
 								
 								if(group_cd == '' || group_cd == null){
								  //grpServerCnt = "<a href='#'><span style='color:orange' \" >"+serverCnt_group+"</span></a>";
								  //그룹이 없는 사용자는 서버(그룹)을 공백으로 표시
 									grpServerCnt = "";
 									rowsObj[i].group_nm = "N/A"; 
 								}
 								
 								rowsObj[i].serverCnt_group = grpServerCnt;
 								
 								var perServerCnt = "<a href='#'><span style='color:orange' onclick=\"top.popGroupAg('"+user_cd+"');\" >"+serverCnt_personal+"</span></a>"; 
 								rowsObj[i].serverCnt_personal = perServerCnt;   
 								    
								rowsObj[i].user_nm = "<a hred='#'><span style='cursor:pointer' user_nm='"+user_nm+"' onclick=\"postHref('<%=sContextPath %>/works.do?c=a0103&s_user_cd="+user_cd+"','_self');\">"+user_nm+"</span></a>";  
							});   
						} 
						
						 for(var j = 0; j < rowsObj.length; j++) {
							<% String[] GbArr = CommonUtil.getMessage("USER.GB").split(","); 
							for(int j2 = 0; j2 < GbArr.length; j2++ ) {
							%>
								if(rowsObj[j].user_gb == '<%=GbArr[j2]%>') {
									rowsObj[j].user_gb = '<%=CommonUtil.getMessage("USER.GB." + GbArr[j2])%>';
								}
							<%}%>
						}
						 
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						
						//컬럼 자동 조정 기능
						$('body').resizeAllColumns();
					});
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function setDpCalUserLoginYmds(id){
		$( "#"+id ).data('dp_disable',false);
		$( "#"+id ).data('dp_ymds',null);
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userLoginYmdList';
		
		var xhr = new XHRHandler( url, frm
			,function(){
				var xmlDoc = this.req.responseXML;
				if(xmlDoc==null){
					try{viewProgBar(false);}catch(e){}
					//alert('접속에러');
					return false;
				}
				if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
					//goCommonError(sContextPath,'_self',$(xmlDoc).find('msg_code').text());
					return false;
				}
				$(xmlDoc).find('doc').each(function(){
					
					var items = $(this).find('items');
					
					if(items.attr('cnt')=='0'){
					}else{
						$( "#"+id ).data('dp_ymds',trim($(this).find('ymds').text()).split(','));
					}
					
				});
				
			}
		, null );
		
		xhr.sendRequest();
	}
	
// 	function popGroupAg(user_cd){
		
<%-- 		var url = '<%=sContextPath %>/works.do?pop_if=P21&c=popGroupAg&user_cd='+ user_cd;  --%>
		
// 		if(dlMap.containsKey('dl_p21')) dlClose('dl_p21');
// 		$('#if_p21').width(850).height(350); 
// 		dlPopIframe01('dl_p21','서버정보',$('#if_p21').width(),$('#if_p21').height(),true,true,true);
		
// 		setTimeout(function(){
// 			dlFrontView('dl_p21');
// 			var f = document.f_s; 
			
// 			f.target = "if_p21";
// 			f.action = url; 
// 			f.submit();
// 		}, 300);
		
// 	}
	
// 	function popGroupAg_group(group_cd, group_nm, group_desc){
		
<%-- 		var url = '<%=sContextPath %>/works.do?pop_if=P21&c=popGroupAg&s_group_cd='+ group_cd +'&group_nm='+ group_nm +'&group_desc='+ group_desc; --%>
		
// 		if(dlMap.containsKey('dl_p21')) dlClose('dl_p21');
// 		$('#if_p21').width(850).height(350); 
// 		dlPopIframe01('dl_p21','서버정보',$('#if_p21').width(),$('#if_p21').height(),true,true,true);
		
// 		setTimeout(function(){
// 			dlFrontView('dl_p21');
// 			var f = document.f_s; 
			
// 			f.target = "if_p21";
// 			f.action = url; 
// 			f.submit();
// 		}, 300);
		
// 	}
	
	
</script>

