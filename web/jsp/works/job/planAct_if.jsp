<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_order_ymd = CommonUtil.isNull(paramMap.get("s_order_ymd"));
	String s_plan = CommonUtil.isNull(paramMap.get("s_plan"));
%>

<style>

svg {opacity:0.7;}

.g_svr{
	width:150px;
	border:1px solid #000;
	margin:10px 20px 10px 10px;
	float:left;
	border: 1px solid #BED194;
}
.g_svr_title {
  color: #176785;
  text-align:center;
  padding-top:5px;
  background-color: #fff;
  margin-bottom:-25px;
}

.g_grp{
	position:relative;
	text-align:center;
	width:120px;
	height:50px;
	border: 1px solid #BED194;
	margin:50px 10px 10px 10px;
	z-index:99;
	background-color:#fff;
	opacity: 0.8
}
.g_grp:hover{
	border-color: #499989;
}

.g_grp_title {
  color: #176785;
  position: absolute;
  left: 10px;
  top: -10px;
  padding-left: 5px;
  padding-right: 5px;
  background-color: #fff;
}

.g_grp_content {
  margin-top:15px;
  background-color: #fff;
}

.ep {
    position: absolute;
    bottom: 5px;
    right: 5px;
    width: 10px;
    height: 10px;
    background-color: orange;
    cursor: pointer;
    box-shadow: 0 0 2px black;
    -webkit-transition: -webkit-box-shadow 0.25s ease-in;
    -moz-transition: -moz-box-shadow 0.25s ease-in;
    transition: box-shadow 0.25s ease-in;
}

.dragHover {
    border: 2px solid orange;
}

.edgeLabel {
	color:#176785;
	background-color: #fff;
	opacity:0.9;
	marggin:0px 2px 2px 2px;
	font-size:9px;
}

</style>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_job_kind' name='s_job_kind' value='<%=s_job_kind %>' />
	<input type='hidden' id='s_order_ymd' name='s_order_ymd' value='<%=s_order_ymd %>' />
	<input type='hidden' id='s_plan' name='s_plan' value='<%=s_plan %>' />
	
</form>

<div id='g' style='position:relative;'></div>

<ul id="ly_ContextMenu_02" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_02_01' ><a href="#">그룹상세</a></li>
</ul>

<script>
	
	$(document).ready(function(){
		$( document ).disableSelection();
		
		$( document ).click(function(e){
			$('#ly_ContextMenu_02').hide();
			
			$('#ly_searchMenu_r',parent.document).hide();
		}).contextmenu(function(e){
			
		});
		
	});
	
	
///////////////
var inst = null;
jsPlumb.ready(function() {
	inst = jsPlumb.getInstance({
		Container:"#g"
		,RenderMode : "svg"
		,PaintStyle:{ 
			lineWidth:4,strokeStyle:"#5c96bc"
		}
		,HoverPaintStyle: {strokeStyle: "#F15F5F", lineWidth: 5 }
		,Connector:[ "Flowchart", { stub:10, gap:5 } ]
		,Endpoint:[ "Dot", { radius:1 } ]
		,EndpointStyle:{ fillStyle: "#5c96bc" }
		,ConnectionOverlays:[
			[ "Arrow",{visible:true,location:1,length:7,foldback:1}]
		]
	});
	inst.registerConnectionType("basic", { anchor:"Continuous", connector:"Flowchart" });
	
	getPlanAct();
});

function repaint(){
	inst.repaintEverything();
	setTimeout(function(){
		inst.repaintEverything();
	}, 50);
}

function addNode(cmd_node,job_grp,cnt_total,cnt_end,cnt_error){
	var sHtml = "";
	if($('#svr_'+cmd_node).length>0){
		if($('#grp_'+cmd_node+'_'+job_grp).length==0){
			var grp_content = cnt_end+" / "+cnt_total+" <span style='color:red;'>["+cnt_error+"]</span>";
			sHtml = "<div id='grp_"+cmd_node+"_"+job_grp+"' class='g_grp' ><h4 class='g_grp_title' >"+job_grp+"</h4><div class='g_grp_content'>"+grp_content+"</div></div>";
			$('#svr_'+cmd_node).append(sHtml);
		}
	}else{
		var grp_content = cnt_end+" / "+cnt_total+" <span style='color:red;'>["+cnt_error+"]</span>";
		sHtml = "<div id='svr_"+cmd_node+"' class='g_svr' ><h4 class='g_svr_title' >"+cmd_node+"</h4><div id='grp_"+cmd_node+"_"+job_grp+"' class='g_grp' ><h4 class='g_grp_title' >"+job_grp+"</h4><div class='g_grp_content'>"+grp_content+"</div></div></div>";
		$('#g').append(sHtml);
	}
	
	if(sHtml!=''){
		$('#grp_'+cmd_node+'_'+job_grp).data('cmd_node',cmd_node);
		$('#grp_'+cmd_node+'_'+job_grp).data('job_grp',job_grp);
		
		$('#grp_'+cmd_node+'_'+job_grp).unbind('dblclick').dblclick(function(){
			
			if(bAuth){
				if(start_yn=='Y'){
					alert('프로젝트가 진행중입니다.');
					return false;
				}
				if(confirm('그룹 및 그룹에 속한 작업을 삭제(*실행중인 작업 제외)합니다. <%=CommonUtil.getMessage("DEBUG.17") %>')){
					$('#cmd_node',parent.document).val(cmd_node);
					$('#job_grp',parent.document).val(job_grp);
					parent.goPrc('grp_del');
				}
			}
			
		});
		/*
		$('#grp_'+cmd_node+'_'+job_grp).unbind('contextmenu').contextmenu(function(e){
			e.preventDefault();
			
			$('#contextMenu_02_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popActJobGraph(
						'<%=s_order_ymd %>'
						,'<%=s_job_kind %>'
						,'<%=s_plan %>'
						,cmd_node
						,job_grp
						,$('#s_svr_grp',parent.document).val()
						);
			});
			
			$( "#ly_ContextMenu_02" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
			$( "#ly_ContextMenu_02").unbind();
		});
		*/
	}
}

var bAuth = false;
var start_yn = 'N';
function getPlanAct(){
	try{viewProgBar(true);}catch(e){}
	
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
						
						$.each(rowsObj,function(idx,data){
							var order_ymd = rowsObj[idx].order_ymd;
							var plan = rowsObj[idx].plan;
							var plan_nm = rowsObj[idx].plan_nm;
							var job_work_user_cd = rowsObj[idx].job_work_user_cd;
							var job_work_user_cd_1 = rowsObj[idx].job_work_user_cd_1;
							var job_work_user_cd_2 = rowsObj[idx].job_work_user_cd_2;
							var job_work_user_cd_3 = rowsObj[idx].job_work_user_cd_3;
							
							start_yn = rowsObj[idx].start_yn;
							
							$('#ly_title_t',parent.document).html('['+order_ymd+']'+'['+plan+'] '+plan_nm+'');
							
							if('99'=='<%=SS_USER_GB %>' || job_work_user_cd=='<%=SS_USER_CD %>' || job_work_user_cd_1=='<%=SS_USER_CD %>' || job_work_user_cd_2=='<%=SS_USER_CD %>' || job_work_user_cd_3=='<%=SS_USER_CD %>') bAuth = true;
							
							parent.setTitleFlag(start_yn,bAuth);
						});	
						
					}
					
				});
				
				getPlanActLkList();
			}
	, null );
	
	xhr.sendRequest();
}


function getPlanActLkList(){
	
	var url = '<%=sContextPath %>/common.do?c=cData&itemGb=planActLkList';
	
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
						
						$.each(rowsObj,function(idx,data){
							var cmd_node = rowsObj[idx].cmd_node;
							var job_grp = rowsObj[idx].job_grp;
							
							var cnt_total = parseInt(rowsObj[idx].cnt_total.replace(/,/g,''),10);
							var cnt_error = parseInt(rowsObj[idx].cnt_error.replace(/,/g,''),10);
							var cnt_success = parseInt(rowsObj[idx].cnt_success.replace(/,/g,''),10);
							
							var cnt_end = cnt_error+cnt_success;
							
							var in_cmd_node = rowsObj[idx].in_cmd_node;
							var in_job_grp = rowsObj[idx].in_job_grp;
							
							if(in_cmd_node=='-'){
								addNode(cmd_node,job_grp,cnt_total,cnt_end,cnt_error);
							}
						});	
						
						$.each(rowsObj,function(idx,data){
							var cmd_node = rowsObj[idx].cmd_node;
							var job_grp = rowsObj[idx].job_grp;
							
							var cnt_total = rowsObj[idx].cnt_total;
							
							var in_cmd_node = rowsObj[idx].in_cmd_node;
							var in_job_grp = rowsObj[idx].in_job_grp;
							var or_grp = rowsObj[idx].or_grp;
							
							if(in_cmd_node!='-'){
								if($('#grp_'+in_cmd_node+'_'+in_job_grp).length>0){
									inst.connect({type:"basic"
												,source:'grp_'+in_cmd_node+'_'+in_job_grp
												,target:'grp_'+cmd_node+'_'+job_grp
												,overlays: [["Label",{ 
													label: or_grp
													,id:'label'
													,location:0.65
													,cssClass:'edgeLabel'
													}]]
												});
								}
							}
						});	
					}
					
				});
				try{viewProgBar(false);}catch(e){}
			}
	, null );
	
	xhr.sendRequest();
}
</script>

