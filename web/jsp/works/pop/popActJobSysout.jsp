<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String auto_reload = CommonUtil.isNull(paramMap.get("auto_reload"));
	
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
	
	String sel_yn = CommonUtil.isNull(paramMap.get("sel_yn"));
	int s_run_cnt = Integer.parseInt((String)paramMap.get("s_run_cnt"));
	
	String s_job_gb = CommonUtil.isNull(paramMap.get("s_job_gb"));
	String s_cmd_node = CommonUtil.isNull(paramMap.get("s_cmd_node"));
	
	Map<String, String> pMap = new HashMap<String, String>();
	pMap.put("s_order_ymd", s_order_ymd);
	pMap.put("job_id", s_job_id);
	JobBean bean = ((com.ghayoun.works.service.JobService)CommonUtil.getSpringBean("jobService")).dGetActJobList(pMap).get(0);
	
	int max_cnt = Integer.parseInt( bean.getRun_cnt() );
	String cmd_node_r = CommonUtil.isNull(bean.getCmd_node_r(),bean.getCmd_node());
	
	String str_input = CommonUtil.isNull(bean.getStr_input());
	if(str_input.startsWith("@")) str_input = str_input.substring(1);
	List<String> inputList = new ArrayList<String>();
	String[] str_inputs = str_input.split("(?<!\\\\),");
	for(int i=0;i<str_inputs.length;i++){
		str_input = CommonUtil.isNull(str_inputs[i]);
		if(!"".equals(str_input)) inputList.add(str_input.replaceAll("\\\\,",","));
	}
	if(inputList.size()>0) inputList.add("exit 0");
	
	boolean bWorkout = false;
	if(!"".equals(CommonUtil.isNull(CommonUtil.getCustomCodeDetail("JOB_WORK",bean.getJob_work()).getC_etc_2()))) bWorkout = true;
%>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<form id="f_s" name="f_s" method="post" onsubmit="return false;">
					<input type='hidden' id='s_order_ymd' name='s_order_ymd' value='<%=s_order_ymd %>' />
					<input type='hidden' id='s_job_id' name='s_job_id' value='<%=s_job_id %>' />
					<input type='hidden' id='s_job_gb' name='s_job_gb' value='<%=s_job_gb %>' />
					<input type='hidden' id='s_cmd_node' name='s_cmd_node' value='<%=s_cmd_node %>' />
					
					<input type='hidden' id='s_cmd_node_r' name='s_cmd_node_r' value='<%=cmd_node_r %>' />
					
					<input type='hidden' id='sel_yn' name='sel_yn' value='<%=sel_yn %>' />
					
					<ul id='ly_searchMenu_01' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_01_01' style='width:240px;'>
							
							<div style='text-align:center'>
								<select id='s_input' name='s_input' style='width:230px;height:28px;'>
								<option value=''  >:: Input String ::</option>
								<%
									for(int i=0;i<inputList.size();i++){
										out.print("<option value='"+inputList.get(i)+"' >"+inputList.get(i)+"</option>");
									}
								%>
								</select>
							</div>
							<div style='text-align:right;padding:5px 2px 2px 0px'>
								<span id='btn_searchMenu_01'>입력전송</span>
							</div>
						</li>
					</ul>
					
					<ul id='ly_searchMenu_r' style='position:absolute;z-index:2999;display:none;'>
						<li id='searchMenu_r' style='width:290px;text-align:center;' >
							<div style='padding-bottom:2px;'>Auto Reload (Sec,<span id='ly_reload_time'></span>)</div>
							<div class='cl_radio' >
								<input type='radio' name='auto_reload' id='auto_reload_a' value='' checked /><label for='auto_reload_a'>Stop</label>
								<%
									aGb = "5,10,20,30,60,90".split(","); 
									for(int i=0;i<aGb.length;i++){
										out.print("<input type='radio' name='auto_reload' id='auto_reload_"+i+"' value='"+aGb[i]+"' "+( (auto_reload.equals(aGb[i]))?" checked ":"" )+" /><label for='auto_reload_"+i+"'> "+aGb[i]+"</label>");
									}
								%>
							</div>
						</li>
					</ul>
					
					<div  id='t_<%=gridId %>' class='title_area' >
						<span>[<%=s_cmd_node %>] [<%=s_order_ymd %>] <%=s_job_id %></span>
					</div>
				</form>
			</h4>
		</td>
	</tr>
	<tr >
		<td id='ly_r_out' style='vertical-align:top;' >
			<form id="f_1" name="f_1" method="post" onsubmit="return false;" >
				<div id='hid_inputs' style='display:none;'></div>
				
				<textarea name='r_out' id='r_out' wrap='off' class='ime_readonly' ></textarea>
			</form>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<%if(bWorkout){ %>
					<input type='hidden' id='work_file_nm' value='' />
					
					<span id='btn_work' >업무로그</span>
					<%} %>
					
				</div>
			</h4>
		</td>
	</tr>
</table>

<script>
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
				getActJobSysout();
			},parseInt(sec,10)*1000);
			
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-pause'} ).button('refresh');
		}else{
			$( "#icon_searchMenu_r" ).button( "option", "icons", {primary:'ui-icon-play'} ).button('refresh');
			
		}
	}
	$(document).ready(function(){
		$("#f_s .cl_radio").buttonset();
		
		var icons = null;
		
		<%if(inputList.size()>0){%>
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_01' title='입력전송' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		<%}%>
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_disk' title='Download' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_r' title='Auto Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right'>";
		icons += "<a href='#' id='icon_searchMenu_m' title='Load/Reload' style='height:15px;' ></a>";
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		icons = "<div style='float:right;padding-right:3px;'>";
		icons += "RunCnt : <select id='s_run_cnt' name='s_run_cnt' style='width:50px;' ><%for(int i=1;i<=max_cnt;i++){if(!"Y".equals(sel_yn) && s_run_cnt!=i) continue;out.print("<option value='"+i+"' >"+i+"</option>");}%></select>"
		icons += "</div>";
		$('#t_<%=gridId %>').append(icons);
		
		setSelectedValue_1(document.getElementById('s_run_cnt'),'<%=s_run_cnt%>','<%=s_run_cnt%>');
		
		$("#s_run_cnt").on('change', function(){
			getActJobSysout();
		});
		
		initIme();
		
		$('#icon_disk').button({icons:{primary:'ui-icon-disk'},text:false}).click(function(e){
			var f = document.f_1;
			
			var url = '<%=sContextPath %>/common.do?c=c00&a=works.common.fileDown';
			if(bWorkOut) url += '&file_nm='+encodeURIComponent(trim($('#work_file_nm').val()));
			else url += '&file_nm=<%=s_job_id %>_<%=s_order_ymd %>_<%=s_run_cnt %>';
			
			f.target = '_blank';
			f.action = url;
			f.submit();
		});
		
		$('#icon_searchMenu_m').button({icons:{primary:'ui-icon-arrowrefresh-1-s'},text:false}).click(function(e){
			getActJobSysout();
		});
		
		$('#icon_searchMenu_01').button({icons:{primary:'ui-icon-pencil'},text:false}).click(function(e){
			$('#btn_searchMenu_01').button().unbind('click').click(function(){
				if($('#s_input').val()!=''){
					try{viewProgBar(true);}catch(e){}
					
					var f = document.f_s;
					
					f.target = prcFrameId;
					f.action = "<%=sContextPath %>/works.do?c=<%=c %>_input"; 
					f.submit();
					
					$('#ly_searchMenu_01').hide();
				}
			});
			
			$( "#ly_searchMenu_01" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		
		$("[name='auto_reload']").on('change', function(){
			autoReload();
		});
		$('#icon_searchMenu_r').button({icons:{primary:'ui-icon-play'},text:false}).click(function(e){
			$( "#ly_searchMenu_r" ).css({ opacity: 0.9 }).menu().unbind('keydown').show().position({my: "left top",at: "center",of: e,collision: "fit" });
		});
		
		$( document ).click(function(e){
			if(!$(e.target).is('#ly_searchMenu_r *,#icon_searchMenu_r *')) $('#ly_searchMenu_r').hide();
			if(!$(e.target).is('#ly_searchMenu_01 *,#icon_searchMenu_01 *')) $('#ly_searchMenu_01').hide();
			
		}).contextmenu(function(e){
			
		});
		
		getActJobSysout();
		
		if($('#btn_work').length>0){
			$( "#btn_work" ).button().unbind('click').click(function(){
				getActJobWorkout();
			});
		}
		
		var resizeBody = function(){
			$('#r_out').height(0).width(0);
			setTimeout(function(){
				$('#r_out').height($('#ly_r_out').height()-23).width($('#ly_r_out').width()-22);
				$('#r_out').css({padding:'10px'});
			}, 350);
		};
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();resizeBody.call();
	});
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	/* 작업수행 → 우클릭의 작업 [Sysout] : 클릭 시 본문 내용 읽어오는 함수 */
	var bWorkOut = false;
	function getActJobSysout(){
		bWorkOut = false;
		
		$('#icon_searchMenu_01').button( "disable" );
		$('#ly_searchMenu_01').hide();
		
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobSysout';
		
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
						
						items.find('item').each(function(i){
							var r_out = $(this).find('r_out').text();
							
							var job_status = $(this).find('job_status').text();
							var run_cnt = $(this).find('run_cnt').text();
							
							if($('#s_run_cnt').val()==run_cnt && job_status=='02'){
								$('#icon_searchMenu_01').button( "enable" );
							}
							
							$('#r_out').val(toHtmlV(r_out));
							
							setTimeout(function(){
								$('#r_out').scrollTop($('#r_out')[0].scrollHeight);
							},100);
						});
						
					});
					try{viewProgBar(false);}catch(e){}
					autoReload();
				}
		, null );
		
		xhr.sendRequest();
	}
	/* 작업수행 → 우클릭의 작업 [Sysout] : 클릭 시 본문 내용 읽어오는 함수 */	

	function getActJobWorkout(){
		bWorkOut = true;
		
		$('#icon_searchMenu_01').button( "disable" );
		$('#ly_searchMenu_01').hide();
		
		try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=actJobWorkout';
		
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
						
						items.find('item').each(function(i){
							var r_out = $(this).find('r_out').text();
							var work_file_nm = $(this).find('work_file_nm').text();
							
							$('#r_out').val(toHtmlV(r_out));
							$('#work_file_nm').val(toHtmlV(work_file_nm));
						});
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
</script>

