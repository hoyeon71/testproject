<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c+"";
	
	String aGb[] = null;
	
	String s_user_msg_ymd = CommonUtil.isNull(paramMap.get("s_user_msg_ymd"));
	
	/*검색 기준을 from ~ to 로 변경하기 위해 변수 추가*/
	String s_login_ymd = CommonUtil.isNull(paramMap.get("s_login_ymd"),CommonUtil.getCurDate("YMD"));
	String e_login_ymd = CommonUtil.isNull(paramMap.get("e_login_ymd"),CommonUtil.getCurDate("YMD"));
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_user_cd'  name='s_user_cd' value='<%=SS_USER_CD %>' />
					<input type='hidden' id='s_user_msg_chk_yn' name='s_user_msg_chk_yn' value='N' />
					
					<div  id='t_<%=gridId %>' class='title_area' >
						<span><%=CommonUtil.getMessage("CATEGORY.GB.01.GB.0105") %></span>
					</div>
				</form>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;"  >
				<input type='hidden' name='flag' id='flag' />
				<input type='hidden' name='user_cd' value='<%=SS_USER_CD %>' />
				
				<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
			</form>	
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
					
				</div>
			</h4>
		</td>
	</tr>
</table>

<div id="dl_msg" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td style='vertical-align:top;' >
<!-- 			<textarea id='ly_msg' wrap='off' class='ime_readonly' style='width:299px;height:192px;overflow:scroll;'></textarea> -->
			<textarea id='ly_msg' wrap='off' class='ime_readonly' style='width:100%;height:100%;overflow:scroll;'></textarea>
		</td>
	</tr>
	</table>
</div>

<script>
	function gridCellCustomFormatter(row,cell,value,columnDef,dataContext){
		var ret = value;
		var grid_idx = getCellValue(gridObj,row,'grid_idx');
		
		ret = "<a href='#' onclick=\"viewUserMsg("+grid_idx+");\" />"+value+"</a>";
		
		return ret;
	}
	
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
			
	   		{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,minWidth:50,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellCustomFormatter,field:'user_msg',id:'user_msg',name:'메세지',width:800,minWidth:800,headerCssClass:'cellCenter',cssClass:'cellLeft',sortable:true}
	   		,{formatter:gridCellNoneFormatter,field:'ins_date',id:'ins_date',name:'등록일시',width:200,minWidth:200,headerCssClass:'cellCenter',cssClass:'cellCenter',sortable:true}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_msg_cd',id:'user_msg_cd',name:'user_msg_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
	$(document).ready(function(){
		
		/* 그리드 너비 자동 조절을 위해 viewGrid값에 옵션 추가 설정*/
// 		viewGrid_1(gridObj,"ly_"+gridObj.id);
		viewGrid_1(gridObj,'ly_'+gridObj.id,{enableColumnReorder:true},'AUTO');
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		/*검색 기준을 일자 → 등록기간으로 변경*/
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "~ <input type='text' id='e_login_ymd' name='e_login_ymd' style='width:70px;' value='' />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "등록일시 : <input type='text' id='s_login_ymd' name='s_login_ymd' style='width:70px;' value=''  />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		setDpCalUserMsgYmds('s_login_ymd');
		$("#s_login_ymd").addClass("ime_disabled").keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;});
		setDpCalUserMsgYmds('e_login_ymd');
		$("#e_login_ymd").addClass("ime_disabled").keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;});
		
		$("#s_login_ymd, #e_login_ymd").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','<%=CommonUtil.getCurDate("YMD") %>');
		});
		/*검색 기준을 일자 → 등록기간으로 변경*/
		
		<%-- 검색 기준을 일자 → 등록기간으로 변경
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "일자 : <input type='text' id='s_user_msg_ymd' name='s_user_msg_ymd' style='width:70px;' value='<%=s_user_msg_ymd %>'  />";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		setDpCalUserMsgYmds('s_user_msg_ymd');
		$("#s_user_msg_ymd").addClass("ime_disabled").keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;});
		$("#s_user_msg_ymd").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','<%=CommonUtil.getCurDate("YMD") %>');
		}); 
		 --%>
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getUserMsgList();
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
		}).contextmenu(function(e){
			
		});
		
		initIme();
		
		getUserMsgList();
	});
	
	function viewUserMsg(grid_idx){
		$('#ly_msg').val('');
		
		var user_msg = getCellValueGridIdx(gridObj,grid_idx,'user_msg');
		var ins_date = getCellValueGridIdx(gridObj,grid_idx,'ins_date');
		
		$('#ly_msg').val(user_msg);
		
		dlPop01('dl_msg','['+ins_date+']',600,400,true);
	}
	
	function goPrc(flag){
		
		var f = document.f_1;
		
		f.flag.value = flag;
		
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c0105_p"; 
		f.submit();
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function getUserMsgList(){
		$('#ly_total_cnt').html('');
		
		/*등록일시 검색 시 시작일이 종료일보다 클 경우 안내 팝업*/
		var order_ymd_s = parseInt($('#s_login_ymd').val(),10);
		var order_ymd_e = parseInt($('#e_login_ymd').val(),10);
		
		if(order_ymd_s>order_ymd_e){
			alert('시작일이 종료일보다 큽니다.');
			return false;
		}
		/*등록일시 검색 시 시작일이 종료일보다 클 경우 안내 팝업*/

// 		if($('#s_user_msg_ymd').val()=='') $('#s_user_msg_chk_yn').val('N');
// 		else $('#s_user_msg_chk_yn').val('');
		
		if($('#s_login_ymd').val()=='' || $('#e_login_ymd').val()=='' ) $('#s_user_msg_chk_yn').val('N');
		else $('#s_user_msg_chk_yn').val('');
		
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userMsgList';
		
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
						
						$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
						
						gridObj.rows = rowsObj;
						setGridRows(gridObj);
						
						//컬럼 자동 조정 기능
						$('body').resizeAllColumns();
						
						if($('#s_user_msg_chk_yn').val()=='N' && rowsObj.length>0){
							goPrc('chk_all');
							$('#ly_user_msg_chk_cnt',parent.document).remove();
							
							try{
								$('#ly_user_msg_chk_cnt').remove();
								var tree = $('#leftTree_C01').fancytree('getTree');
								tree.reload();
							}catch(e){}
						}
					});
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function setDpCalUserMsgYmds(id){
		$( "#"+id ).data('dp_disable',false);
		$( "#"+id ).data('dp_ymds',null);
		
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userMsgYmdList&user_cd=<%=SS_USER_CD %>';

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
	
</script>

