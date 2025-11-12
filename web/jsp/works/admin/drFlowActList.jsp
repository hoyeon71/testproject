<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	List<CommonBean> deptList = CommonUtil.getDeptList();
	
	aGb = CommonUtil.getMessage("DRFLOW.GB").split(",");
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String order_ymd = CommonUtil.getCurOrderYmd(new_day_h);
%>

<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
	<input type='hidden' id='order_ymd' name='order_ymd' value='<%=order_ymd %>' />
	
	<input type='hidden' id='fl_msg' name='fl_msg' />
	<input type='hidden' id='msg_date' name='msg_date' />
	
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;' >
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_order_ymd' name='s_order_ymd' value='<%=order_ymd %>' />
					<div  id='t_flow' class='title_area' >
						<span><%=CommonUtil.getMessage("ADMIN.CATEGORY.GB.22.GB.2202") %></span>
						
						[<span id='ly_msg_date_s' ></span> ~ <span id='ly_msg_date_e'></span>]
						
						<div id='ly_msg_date' style='float:right;'></div>
					</div>
				</form>	
			</h4>
		</td>
	</tr>
	<tr >
		<td id='td_flow' style='vertical-align:top;'>
			<div id='ly_flow' style='overflow-y:scroll'>
				<%
				for(int i=0;i<aGb.length;i++){
					String f_id = aGb[i];
					String f_nm =  CommonUtil.getMessage("DRFLOW.GB."+aGb[i]);
				%>
				<table style='width:100%;height:150px;border:1px solid #dddddd;'>
					<tr style='height:10px;'>
						<td style='vertical-align:top;' colspan='3'>
							<h4  class="ui-widget-header ui-corner-all"  >
								<div id='t_flow<%=f_id %>' class='title_area' >
									<%=f_id %>. <%=f_nm %>
									<span id='ly_msg_date<%=f_id %>' ></span>
								</div>
							</h4>
						</td>
					</tr>
					<tr >
						<td style='height:25px;width:220px;padding-left:10px;'><b>설명</b></td>
						<td style='padding-left:10px;'><b>전달 메세지</b></td>
						<td id='ly_g_user<%=f_id %>' style='vertical-align:top;width:230px;padding:0px 0px 5px 5px;' rowspan='2'>
							<div id="g_user<%=f_id %>" class="ui-widget-header ui-corner-all" ></div>
						</td>
					</tr>
					<tr >
						<td style='vertical-align:top;width:200px;padding-left:5px;'>
							<textarea id='fl_desc<%=f_id %>' wrap='off' class='ime_readonly' style='width:100%;height:90px;'></textarea>
						</td>
						<td style='vertical-align:top;padding-left:5px;'>
							<textarea id='fl_msg<%=f_id %>' wrap='off' class='fl_msg ime_readonly' style='width:100%;height:90px;'></textarea>
						</td>
						
					</tr>
				</table>
				<%} %>
			</div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;' >
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					
					<div style='float:left;'>
						기준일 : <%=order_ymd %>
					</div>
					
				</div>
			</h4>
		</td>
	</tr>
</table>

<script>
var mGridFlUser = new Map();
<%for(int i=0;i<aGb.length;i++){%>
	mGridFlUser.put('<%=aGb[i] %>',{
		id : "g_user<%=aGb[i] %>"
		,colModel:[
			{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'No',width:30,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'user_info',id:'user_info',name:'전달대상',width:170,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'user_cd',id:'user_cd',name:'user_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
	   		,{formatter:gridCellNoneFormatter,field:'fl_id',id:'fl_id',name:'fl_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   	
	   	]
		,rows:[]
	});
	
<%}%>
	
	$(document).ready(function(){
		
		var icons = null;
		
		var keys = mGridFlUser.keys();
		for(var i=0;i<keys.length;i++){
			var key = keys[i];
			
			viewGrid_1(mGridFlUser.get(key),"ly_"+mGridFlUser.get(key).id);
			
			icons = "<div style='float:right'>";
			icons += "<a href='#' id='btn_init"+key+"' title='초기화' style='height:15px;' ></a>";
			icons += "</div>";
			$('#t_flow'+key).append(icons);
			$('#btn_init'+key).button({icons:{primary:'ui-icon-cancel'},text:false});
			
			icons = "<div style='float:right'>";
			icons += "<a href='#' id='btn_act"+key+"' title='전송' style='height:15px;' ></a>";
			icons += "</div>";
			$('#t_flow'+key).append(icons);
			$('#btn_act'+key).button({icons:{primary:'ui-icon-comment'},text:false});
			
		}
		
		$( document ).click(function(e){
			
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			
		}).contextmenu(function(e){
			
		});
		
		var resizeBody = function(){
			$('#ly_flow').height(0);
			setTimeout(function(){
				$('#ly_flow').height($('#td_flow').height());
			}, 350);
		};
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();
		
		for(var i=0;i<keys.length;i++){
			var key = keys[i];
			$('#btn_act'+key).data('fl_id',key);
			$('#btn_act'+key).unbind('click').click(function(){
				var fl_id = $(this).data('fl_id');
				
				$('#fl_msg').val($('#fl_msg'+fl_id).val());
				if(confirm('메세지를 전송합니다. 실행하시겠습니까?')) goPrc('fl_act',fl_id);
			});
			
			$('#btn_init'+key).data('fl_id',key);
			$('#btn_init'+key).unbind('click').click(function(){
				var fl_id = $(this).data('fl_id');
				
				if(confirm('해당 항목을 초기화하시겠습니까?')) goPrc('fl_init',fl_id);
			});
		}
		
		getLoad();
		initIme();
		
		setTimeout(function(){
			getDateTime();
		}, 1000);
	});
	
	function getLoad(){
		var keys = mGridFlUser.keys();
		for(var i=0;i<keys.length;i++){
			var key = keys[i];
			
			getDrFolwAct(key);
			getUserList_fl(key);
		}
		
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrc(flag,fl_id){
		
		var f = document.f_1;
		
		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=a2202_p&flag="+flag+"&fl_id="+fl_id; 
		f.submit();
	}
	
	function getUserList_fl(fl_id){
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=drFlowActUserList';
		url+='&s_fl_id='+fl_id;	
		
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
						
						var obj = mGridFlUser.get(fl_id);
						obj.rows = rowsObj;
						setGridRows(obj);
					});
						
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDrFolwAct(fl_id){
		$('#ly_msg_date'+fl_id).html('');
		$('#btn_act'+fl_id).hide();
		$('#btn_init'+fl_id).hide();
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=drFlowActList';
		url+='&s_fl_id='+fl_id;	
		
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
							
							var msg_date = '';
							$.each(rowsObj,function(idx,data){
								$('#fl_desc'+fl_id).val(toHtmlV(rowsObj[idx].fl_desc));
								$('#fl_msg'+fl_id).val(toHtmlV(rowsObj[idx].fl_msg));
								
								$('#fl_msg'+fl_id).data('org',$('#fl_msg'+fl_id).val());
								
								msg_date = rowsObj[idx].msg_date;
							});
							
							if(msg_date!=''){
								$('#ly_msg_date'+fl_id).html(' ['+msg_date+']');
								$('#btn_init'+fl_id).show();
								
								if(fl_id=='01') $('#ly_msg_date_s').html(msg_date);
								if(fl_id=='04') $('#ly_msg_date_e').html(msg_date);
							}else{
								$('#btn_act'+fl_id).show();
							}
						}
						
					});
						
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDateTime(){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=curDateTime';
		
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
						
						var ymdhms = '';
						var ymdhms_1 = '';
						var hh = '';
						var mm = '';
						items.find('item').each(function(i){
							ymdhms = $(this).find('ymdhms').text();
							ymdhms_1 = $(this).find('ymdhms_1').text();
							
							hh = ymdhms.substring(10, 12);
							mm = ymdhms.substring(12, 14);
						});
						
						$('#ly_msg_date').html('['+ymdhms_1+'] ');
						$('#msg_date').val(ymdhms);
						
						$('.fl_msg').each(function(){
							var sTmp = $(this).data('org');
							if(sTmp!=null){
								sTmp = sTmp.replace(/\\$TIME\\$/gi, hh+':'+mm);
								$(this).val(sTmp);
							}else{
								$(this).val(sTmp);
							}
							
						});
						
						setTimeout(function(){
							getDateTime();
						}, 1000);
					});
						
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>

