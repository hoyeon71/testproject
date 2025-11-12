<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String aGb[] = null;
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_plan = CommonUtil.isNull(paramMap.get("s_job_work"),CommonUtil.isNull(paramMap.get("s_plan")));
	
	String s_plan_pt = CommonUtil.isNull(paramMap.get("s_plan_pt"));
	
	CommonBean wBean = CommonUtil.getCustomCodeDetail("JOB_WORK",s_plan);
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
	<input type='hidden' id='s_plan' name='s_plan' value='<%=s_plan %>' />
	<input type='hidden' id='s_plan_pt' name='s_plan_pt' value='<%=s_plan_pt %>' />
	
</form>

<div id='g' style='position:relative;'></div>


<ul id="ly_ContextMenu_01" style='position:absolute;z-index:2999;display:none;'>
	<li style='height:20px;width:90px;'>OR : <input type='text' id='or_grp' class='ime_disabled_u' style='width:50px;'/></li>
</ul>

<ul id="ly_ContextMenu_02" style='position:absolute;z-index:2999;display:none;'>
	<li id='contextMenu_02_01' ><a href="#">그룹상세</a></li>
</ul>


<script>
	var bAuth = false;
<%-- 	<%if( "99".equals(SS_USER_GB) || CommonUtil.isNull(wBean.getC_user_cd()).equals(SS_USER_CD) || CommonUtil.isNull(wBean.getC_user_cd_1()).equals(SS_USER_CD) || CommonUtil.isNull(wBean.getC_user_cd_2()).equals(SS_USER_CD) || CommonUtil.isNull(wBean.getC_user_cd_3()).equals(SS_USER_CD)||SS_DEPT_CD.equals(wBean.getDept_cd()) ){%> --%>
<%-- 	<%if( "99".equals(SS_USER_GB) || SS_GROUP_CD.equals(group_cd) ){%> --%>
	bAuth = true;
<%-- 	<%}%> --%>

	$(document).ready(function(){
		$( document ).disableSelection();
		
		$( document ).click(function(e){
			if(!$(e.target).is('#ly_ContextMenu_01 *')) $('#ly_ContextMenu_01').hide();
			$('#ly_ContextMenu_02').hide();
		}).contextmenu(function(e){
		
		});
		
		$('#g').sortable({
			items:'.g_svr'
			,revert: true
			,disabled : (bAuth)?false:true
			,start: function (event, ui) {
	            ui.item.data('idx',ui.item.index());
	        }
			,stop: function( event, ui ) {
				repaint();
				
				setTimeout(function(){
					var add_sort = ui.item.index()-ui.item.data('idx');
					$('#cmd_node',parent.document).val(ui.item.data('cmd_node'));
					$('#add_sort',parent.document).val(add_sort);
					
					parent.goPrc('udt_svr_sort');
				},350);
				
			}
		});
		
		$('#or_grp').bind('keypress',function(e){
			if(e.keyCode==13){
				e.preventDefault();
				
				var v = $('#or_grp').val();
				$('#or_grp',parent.document).val(v);
				
				parent.goPrc('udt_or');
				$('#ly_ContextMenu_01').hide();
				$('#or_grp').data('label').setLabel(v);
			}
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
	
	inst.bind('contextmenu',function(c,e){
		e.preventDefault();
		if(!bAuth) return false;
		
		$('#cmd_node',parent.document).val($(c.target).data('cmd_node'));
		$('#job_grp',parent.document).val($(c.target).data('job_grp'));
		$('#in_cmd_node',parent.document).val($(c.source).data('cmd_node'));
		$('#in_job_grp',parent.document).val($(c.source).data('job_grp'));
		
		var obj = c.getOverlay('label');
		if(obj==null){
			c.addOverlay(["Label",{ 
				label: ''
				,id:'label'
				,location:0.65
				,cssClass:'edgeLabel'
				}]);
		}
		$('#or_grp').data('label',c.getOverlay('label'));
		$('#or_grp').val($('#or_grp').data('label').getLabel());
		
		$( "#ly_ContextMenu_01" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
		$( "#ly_ContextMenu_01").unbind();
		
		$('#or_grp').focus();
		
	});
	
	inst.bind('dblclick',function(c,e){
		e.preventDefault();
		if(!bAuth) return false;
		
		$('#cmd_node',parent.document).val($(c.target).data('cmd_node'));
		$('#job_grp',parent.document).val($(c.target).data('job_grp'));
		$('#in_cmd_node',parent.document).val($(c.source).data('cmd_node'));
		$('#in_job_grp',parent.document).val($(c.source).data('job_grp'));
		parent.goPrc('del_lk');
		
		inst.detach(c);
	});
	
	inst.bind("connection", function(c) {
		if(inst.select(c).length>1 || $(c.source).attr('id')==$(c.target).attr('id')){
			inst.detach(c);
		}else{
			var revList = inst.getConnections({source:$(c.target).attr('id'),target:$(c.source).attr('id')});
			if(revList !=null && revList.length>0){
				inst.detach(c);
			}else{
				
				$('#cmd_node',parent.document).val($(c.target).data('cmd_node'));
				$('#job_grp',parent.document).val($(c.target).data('job_grp'));
				$('#in_cmd_node',parent.document).val($(c.source).data('cmd_node'));
				$('#in_job_grp',parent.document).val($(c.source).data('job_grp'));
				
				repaint();
				if(bInit) parent.goPrc('ins_lk');
			}
		}
	});
	
	getPlanDefLkList();
});

function repaint(){
	inst.repaintEverything();
	setTimeout(function(){
		inst.repaintEverything();
	}, 50);
}

var initNode = function(el) {
	if(bAuth){
		inst.makeSource(el, {
			filter: ".ep"
			,anchor: "Continuous"
			,connectionType:"basic"
		});
		
		inst.makeTarget(el, {
			dropOptions: { hoverClass: "dragHover" }
			,anchor: "Continuous"
		});
	}
};
function addNode(cmd_node,job_grp,cnt_total,cnt_approval_y){
	var sHtml = "";
	if($('#svr_'+cmd_node).length>0){
		if($('#grp_'+cmd_node+'_'+escapeSel(job_grp)).length==0){
			sHtml = "<div id='grp_"+cmd_node+"_"+job_grp+"' class='g_grp' data-cnt_approval_y='"+cnt_approval_y+"' data-cnt_total='"+cnt_total+"' ><h4 class='g_grp_title' >"+job_grp+"</h4><div class='g_grp_content'>"+cnt_approval_y+"/"+cnt_total+"</div><div class='ep' ></div></div>";
			$('#svr_'+cmd_node).append(sHtml);
			
		}
	}else{
		sHtml = "<div id='svr_"+cmd_node+"' class='g_svr' ><h4 class='g_svr_title' >"+cmd_node+"</h4><div id='grp_"+cmd_node+"_"+job_grp+"' class='g_grp' data-cnt_approval_y='"+cnt_approval_y+"' data-cnt_total='"+cnt_total+"' ><h4 class='g_grp_title' >"+job_grp+"</h4><div class='g_grp_content'>"+cnt_approval_y+"/"+cnt_total+"</div><div class='ep' ></div></div></div>";
		$('#g').append(sHtml);
		
		$('#svr_'+cmd_node).data('cmd_node',cmd_node);
		$('#svr_'+cmd_node).sortable({
			items:'.g_grp'
			,revert: true
			,disabled : (bAuth)?false:true
			,start: function (event, ui) {
	            ui.item.data('idx',ui.item.index());
	        }
			,stop: function( event, ui ) {
				repaint();
				
				setTimeout(function(){
					var add_sort = ui.item.index()-ui.item.data('idx');
					$('#cmd_node',parent.document).val(ui.item.data('cmd_node'));
					$('#job_grp',parent.document).val(ui.item.data('job_grp'));
					$('#add_sort',parent.document).val(add_sort);
					
					parent.goPrc('udt_grp_sort');
				},350);
				
				
			}
			
		});
	}
	if(sHtml!=''){
		initNode($('#grp_'+cmd_node+'_'+escapeSel(job_grp) ));
		
		$('#grp_'+cmd_node+'_'+escapeSel(job_grp)).data('cmd_node',cmd_node);
		$('#grp_'+cmd_node+'_'+escapeSel(job_grp)).data('job_grp',job_grp);
		//$('#grp_'+cmd_node+'_'+job_grp).data('cnt_total',cnt_total);
		//$('#grp_'+cmd_node+'_'+job_grp).data('cnt_approval_y',cnt_approval_y);
		$('#grp_'+cmd_node+'_'+escapeSel(job_grp)).unbind('dblclick').dblclick(function(){
			if(bAuth){
				if(confirm('프로젝트 그룹을 삭제합니다.(*등록된 작업은 삭제되지 않습니다.) <%=CommonUtil.getMessage("DEBUG.17") %>')){
					delNode(cmd_node,job_grp);
				}
			}
		});
		
		/*
		$('#grp_'+cmd_node+'_'+escapeSel(job_grp)).unbind('contextmenu').contextmenu(function(e){
			e.preventDefault();
			
			$('#contextMenu_02_01').removeClass('ui-state-disabled').unbind('click').click(function(){
				top.popDefJobGraph(
						'<%=s_job_kind %>'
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
		
		$('#cmd_node',parent.document).val(cmd_node);
		$('#job_grp',parent.document).val(job_grp);
		
		if(bInit) parent.goPrc('ins');
	}else{
		if(bInit) parent.addGrps();
	}
}
function delNode(cmd_node,job_grp){
	inst.remove($('#grp_'+cmd_node+'_'+escapeSel(job_grp)));
	
	if($("#svr_"+cmd_node+" .g_grp").length<1) $("#svr_"+cmd_node).remove();
	
	repaint();
	
	$('#cmd_node',parent.document).val(cmd_node);
	$('#job_grp',parent.document).val(job_grp);
	parent.goPrc('del');
}


var bInit = false;
function getPlanDefLkList(){
	bInit = false;
	
	try{viewProgBar(true);}catch(e){}
	
	var url = '<%=sContextPath %>/common.do?c=cData&itemGb=planDefLkList';
	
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
							
							var cnt_total = rowsObj[idx].cnt_total;
							var cnt_approval_y = rowsObj[idx].cnt_approval_y;
							
							var in_cmd_node = rowsObj[idx].in_cmd_node;
							var in_job_grp = rowsObj[idx].in_job_grp;
							
							if(in_cmd_node=='-'){
								addNode(cmd_node,job_grp,cnt_total,cnt_approval_y);
							}
						});	
						
						$.each(rowsObj,function(idx,data){
							var cmd_node = rowsObj[idx].cmd_node;
							var job_grp = rowsObj[idx].job_grp;
							
							var cnt_total = rowsObj[idx].cnt_total;
							var cnt_approval_y = rowsObj[idx].cnt_approval_y;
							
							var in_cmd_node = rowsObj[idx].in_cmd_node;
							var in_job_grp = rowsObj[idx].in_job_grp;
							var or_grp = rowsObj[idx].or_grp;
							
							if(in_cmd_node!='-'){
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
						});	
					}
					
				});
				bInit = true;
				try{viewProgBar(false);}catch(e){}
			}
	, null );
	
	xhr.sendRequest();
}
</script>

