<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	
	String aGb[] = null;
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_svr_grp = CommonUtil.isNull(paramMap.get("s_svr_grp"));
	
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"),curOrderYmd);
	
%>

<style>

</style>

<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td style='vertical-align:top;width:250px;' >

<table class='sub_table'  style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_job_kind' name='s_job_kind' value='<%=s_job_kind %>' />
					<input type='hidden' id='s_svr_grp' name='s_svr_grp' value='<%=s_svr_grp %>' />
					
					<div id='t_<%=gridId %>' class='title_area' >
						[<%=s_svr_grp %>]
					</div>
				</form>
				<form id="f_1" name="f_1" method="post" onsubmit="return false;">
					<input type='hidden' id='job_kind' name='job_kind' value='<%=s_job_kind %>' />
					<input type='hidden' id='order_ymd' name='order_ymd'  />
					<input type='hidden' id='plan' name='plan'  />
					
					<input type='hidden' id='cmd_node' name='cmd_node' />
					<input type='hidden' id='job_grp' name='job_grp' />
				</form>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_<%=gridId %>' style='vertical-align:top;' >
			<div id="<%=gridId %>" class="ui-widget-header ui-corner-all" ></div>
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
		
		</td>
		<td style='vertical-align:top;width:1px;' ></td>
		<td style='vertical-align:top;' >

<table class='sub_table' style='width:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all"  >
				<div id='ly_title' class='title_area' >
					<span id='ly_title_t' >프로젝트를 선택하세요.</span>
					<span id='ly_title_f' ></span>
					
					<ul id='ly_searchMenu_r' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_r' style='width:290px;text-align:center;' >
							<div style='padding-bottom:2px;'>Auto Reload (Sec,<span id='ly_reload_time'></span>)</div>
							<div class='cl_radio' >
								<input type='radio' name='auto_reload' id='auto_reload_a' value='' checked /><label for='auto_reload_a'>Stop</label>
								<%
									aGb = "5,10,20,30,60,90".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='auto_reload' id='auto_reload_"+i+"' value='"+aGb[i]+"' /><label for='auto_reload_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
							</div>
						</li>
					</ul>
				</div>
			</h4>
		</td>
	</tr>
	<tr>
		<td id='ly_g' style='vertical-align:top;' class='ui-works-border'>
			<iframe id="if_g" name="if_g" src="" style='overflow:hidden;overflow-y:scroll;width:0px;height:0px;border:none;' ></iframe>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<div style='padding-top:5px;float:left;'>
						<span style='color:red;'>[ ]</span> : 에러
						
					</div>
					
					<span id='btn_start_y' style='display:none;'>진행</span>
					<span id='btn_start_n' style='display:none;'>대기</span>
					<span id='btn_plan_rerun' style='display:none;'>재시작</span>
					
				</div>
			</h4>
		</td>
	</tr>	
</table>		
		
		</td>
	</tr>
</table>

<script>
	var gridObj = {
		id : "<%=gridId %>"
		,colModel:[
	   		{formatter:gridCellNoneFormatter,field:'plan',id:'plan',name:'프로젝트',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'plan_nm',id:'plan_nm',name:'프로젝트명',width:150,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   	]
		,rows:[]
	};
	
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
				goIf();
			},parseInt(sec,10)*1000);
			
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-pause'} ).button('refresh');
		}else{
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-play'} ).button('refresh');
			
		}
	}
	
	$(document).ready(function(){
		$(".cl_radio").buttonset();
		
		viewGrid_1(gridObj,"ly_"+gridObj.id);
		
		var icons = null;
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:5px;'>";
		icons += "기준일 : <input type='text' id='s_order_ymd' name='s_order_ymd' style='width:60px;' value='<%=s_order_ymd %>' />"
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		$("#s_order_ymd").addClass("ime_readonly").unbind('click').click(function() {
			dpCalMax(this.id,'yymmdd','<%=curOrderYmd %>');
		});
		
		$('#s_order_ymd').bind('keypress',function(e){
			if(e.keyCode==13) getPlanActList();
		});
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getPlanActList();
		});
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_r' title='Auto Reload' style='height:15px;display:none;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_g' title='Load/Reload' style='height:15px;display:none;' ></a>";
		icons += "</div>";
		$('#ly_title').append(icons);
		$('#icon_searchMenu_g').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			goIf();
		});
		
		$("[name='auto_reload']").on('change', function(){
			autoReload();
		});
		$('#icon_searchMenu_r').button({icons:{primary:'ui-icon-play'},text:false}).click(function(e){
			$( "#ly_searchMenu_r" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_01').hide();
			
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
		}).contextmenu(function(e){
			
		});
		
		$( "#btn_plan_rerun" ).button().unbind('click').click(function(){
			if($('#if_g').contents().find('.g_grp').length==0){
				alert('프로젝트에 속한 작업이 없습니다.');
				return false;
			}
			if(!confirm('프로젝트 작업을 재시작[Rerun]합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
			
			goPrc('plan_rerun');
		});
		$( "#btn_start_y" ).button().unbind('click').click(function(){
			if($('#if_g').contents().find('.g_grp').length==0){
				alert('프로젝트에 속한 작업이 없습니다.');
				return false;
			}
			if(!confirm('프로젝트 작업이 진행됩니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
			
			goPrc('start_y');
		});
		
		$( "#btn_start_n" ).button().unbind('click').click(function(){
			if($('#if_g').contents().find('.g_grp').length==0){
				alert('프로젝트에 속한 작업이 없습니다.');
				return false;
			}
			if(!confirm('프로젝트 작업을 대기합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')) return false;
			
			goPrc('start_n');
		});
		
		$('#'+gridObj.id).data('grid').onDblClick.subscribe(function (e, args) {
			e.preventDefault();
			
			var grid = $('#'+gridObj.id).data('grid');
			var cell = grid.getCellFromEvent(e);
			
			var order_ymd = getCellValue(gridObj,cell.row,'order_ymd');
			var plan = getCellValue(gridObj,cell.row,'plan');
			
			$('#order_ymd').val(order_ymd);
			$('#plan').val(plan);
			
			
			goIf();
		});	
		
		var resizeBody = function(){
			$('#if_g').height(0).width(0);
			setTimeout(function(){
				$('#if_g').height($('#ly_g').height()).width($('#ly_g').width());
				try{document.getElementById('if_g').contentWindow.repaint();}catch(e){}
			}, 350);
		};
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();
		
		getPlanActList();
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=c2201_act&flag="+flag; 
		f.submit();
	}
	
	function setTitleFlag(yn,bAuth){
		if(yn=='N'){
			$('#ly_title_f').html(" - 대기");
		}else{
			$('#ly_title_f').html(" - 진행");
		}
		
		$('#icon_searchMenu_g,#icon_searchMenu_r').show();
		if(bAuth) $('#btn_start_y,#btn_start_n,#btn_plan_rerun').show();
		
		autoReload();
	}
	
	function getPlanActList(){
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=planActList';
		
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
	
function goIf(){
	$('#icon_searchMenu_g,#icon_searchMenu_r,#btn_start_y,#btn_start_n,#btn_plan_rerun').hide();
	
	var f = document.f_1;
	
	f.target = 'if_g';
	f.action = "<%=sContextPath %>/works.do?c=c2201_if&s_job_kind="+$('#job_kind').val()+"&s_order_ymd="+$('#order_ymd').val()+"&s_plan="+$('#plan').val(); 
	f.submit();
}

</script>

