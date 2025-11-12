<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	
	String aGb[] = null;
	
	MBoardBean bCodeDetail		= (MBoardBean)request.getAttribute("bCodeDetail");
	
	String s_mboard_gb = CommonUtil.isNull(paramMap.get("s_mboard_gb"));
	String s_m_code_cd = CommonUtil.isNull(paramMap.get("s_m_code_cd"));
	
	String v_gb = CommonUtil.isNull(paramMap.get("v_gb"));
	
	String s_m_code_nm = CommonUtil.isNull(paramMap.get("s_m_code_nm"));
	String s_b_code_cd = CommonUtil.isNull(paramMap.get("s_b_code_cd"));
	String s_b_code_nm = CommonUtil.isNull(paramMap.get("s_b_code_nm"));
	
	String s_title = CommonUtil.isNull(paramMap.get("s_title"));
	String s_user_nm = CommonUtil.isNull(paramMap.get("s_user_nm"));
	
	String s_b_cd = CommonUtil.isNull(paramMap.get("s_b_cd"));
%>
<script type="text/javascript" src="<%=request.getContextPath() %>/js/multiFile.js" ></script>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_mboard_gb' name='s_mboard_gb' value='<%=s_mboard_gb %>' />
	<input type='hidden' id='s_m_code_cd' name='s_m_code_cd' value='<%=s_m_code_cd %>' />

	<input type='hidden' id='v_gb' name='v_gb' value='<%=v_gb %>' />
	<input type='hidden' id='s_m_code_nm' name='s_m_code_nm' value='<%=s_m_code_nm %>' />
	<input type='hidden' id='s_b_code_cd' name='s_b_code_cd' value='<%=s_b_code_cd %>' />
	<input type='hidden' id='s_b_code_nm' name='s_b_code_nm' value='<%=s_b_code_nm %>' />
	
	<input type='hidden' id='s_title' name='s_title' value='<%=s_title %>' />
	<input type='hidden' id='s_user_nm' name='s_user_nm' value='<%=s_user_nm %>' />
	
	
	<input type='hidden' id='s_b_cd' name='s_b_cd' value='<%=s_b_cd %>' />
</form>

<table style='width:100%;height:100%;border:none;'>
	<%if(!"P".equals(v_gb)) {%>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
					<span>[<%=s_m_code_nm %>] <%=s_b_code_nm %></span>
				</div>
			</h4>
		</td>
	</tr>
	<%} %>
	<tr>
		<td id='ly_grid' style='vertical-align:top;' >
		<form id="f_1" name="f_1" method="post" onsubmit="return false;" enctype="multipart/form-data" >
			<input type='hidden' name='flag' id='flag' />
			<input type='hidden' id='b_cd' name='b_cd' value='<%=s_b_cd %>' />
			<input type='hidden' id='b_code_cd' name='b_code_cd' value='<%=s_b_code_cd %>' />
			
			<input type="hidden" id="del_file_seqs" name="del_file_seqs"  />
				
			<div id="grid" class="ui-widget-header ui-corner-all" >
				<div style="overflow: hidden; position: relative;" class="slick-header ui-state-default">
					<div class="ui-state-default slick-header-column cellCenter" >
						<span class="slick-column-name">구 분</span>
					</div>
					<div class="ui-state-default slick-header-column cellCenter" >
						<span class="slick-column-name">
							내 용
							<%if(!"P".equals(v_gb) && "99".equals(SS_USER_GB)){ %>
								 (팝업 <select id='pop_yn' name='pop_yn'><option value='N'>N</option><option value='Y'>Y</option></select>)
							<%} %>
						</span>
					</div>
					
				</div>
				<div style="overflow: auto; position: relative;" class="slick-headerrow">
					<div  class="slick-headerrow-columns">
						<div class="ui-state-default slick-header-column cellTitle_1"  ><span id='ly_ins_date' ></span></div>
						<div class="ui-state-default slick-header-column cellContent_1"  ><span id='ly_user_info' ></span></div>
					</div>
					<div  class="slick-headerrow-columns">
						<div class="ui-state-default slick-header-column cellTitle_1"  >제 목</div>
						<div class="ui-state-default slick-header-column cellContent_1"  ><span id='ly_title'></span></div>
					</div>
					<div  class="slick-headerrow-columns">
						<div class="ui-state-default slick-header-column cellTitle_1"  >내 용</div>
						<div class="ui-state-default slick-header-column cellContent_1" style='overflow:auto' ><span id='ly_content'></span></div>
					</div>
					<%if("Y".equals(bCodeDetail.getFile_yn())){%>
						<div  class="slick-headerrow-columns">
							<div class="ui-state-default slick-header-column cellTitle_1"  >파 일</div>
							<div class="ui-state-default slick-header-column cellContent_1" style='overflow:auto' ><span id='ly_file'></span></div>
						</div>
					<%} %>
				</div>
		 	</div>
		</form>	
		</td>
	</tr>
	<%if(!"P".equals(v_gb)) {%>
	<tr style='height:10px;'>
		<td style='vertical-align:top;'>
			<h4 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					
					<span id='btn_pre' style='display:none'>이전</span>
					<span id='btn_next' style='display:none'>다음</span>
					<span id='btn_list'>목록</span>
				
					<span id='btn_ins' style='display:none'>저장</span>
					
					<span id='btn_modify' style='display:none'>편집</span>
					<span id='btn_del' style='display:none'>삭제</span>
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>저장</span>
				
				</div>
			</h4>
		</td>
	</tr>
	<%} %>
</table>

<form id="f_down" name="f_down" method="post" onsubmit="return false;" >
	<input type="hidden" id="file_path" name="file_path"  />
	<input type="hidden" id="file_nm" name="file_nm"  />
	<input type="hidden" id="down_nm" name="down_nm"  />
</form>
 
<script>
	var aNofile = ["jsp","class"];
	$(document).ready(function(){
		var resizeBody = function(){
			$('#grid').width(0);
			$('#grid').height(0);
			setTimeout(function(){
				$('#grid').width($('#ly_grid').width());
				$('#grid').height($('#ly_grid').height());
				
				$('.slick-header > .slick-header-column').eq(0).width(120);
				$('.slick-header > .slick-header-column').eq(1).width(
						$('#ly_grid').width()
						-$('.slick-header > .slick-header-column').eq(0).width()
						-50
				);
				
				var aWid = new Array();
				$('.slick-header > .slick-header-column').each(function(i){
					aWid[i] = $(this).width();
				});
				
				$('.slick-headerrow-columns').each(function(){
					$(this).find('.slick-header-column').each(function(i){
						$(this).width(aWid[i]);
					});
				});
				$('.slick-headerrow-columns:eq(0) > .slick-header-column').height(20);
				$('.slick-headerrow-columns:eq(1) > .slick-header-column').height(20);
				<%if("Y".equals(bCodeDetail.getFile_yn())){%>
				$('.slick-headerrow-columns:eq(3) > .slick-header-column').height(100);
				<%}%>
				$('.slick-headerrow-columns:eq(2) > .slick-header-column').height(
					$('#grid').height()-40
					-$('.slick-header').height()
					-$('.slick-headerrow-columns:eq(0)').height()
					-$('.slick-headerrow-columns:eq(1)').height()
					<%if("Y".equals(bCodeDetail.getFile_yn())){%>
					-$('.slick-headerrow-columns:eq(3)').height()
					<%}%>
				);
				
				if($('#b_content').length>0){
					$('#b_content').height($('.slick-headerrow-columns:eq(2) > .slick-header-column').height()-8);
				}
				
			}, 350);
		};
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();
		
		
		<%if("W".equals(v_gb)) {%>
			initGridW();
		<%}else{ %>
			getMBoardDetail();
		<%} %>
		
		$( "#btn_list" ).show().button().unbind('click').click(function(){
			$('#v_gb').val('L');
			goSearch();
		});
	});
	
	function initGridW(){
		$('#ly_user_info').html("[<%=SS_DEPT_NM %>] <%=SS_USER_NM %>");
		$('#ly_title').html("<div class='gridInput_area' ><input type='text' name='b_title' id='b_title' style='width:100%;border:0px none;'></div>");
		$('#ly_content').html("<div class='gridInput_area' ><textarea name='b_content' id='b_content' wrap='off' style='width:100%;border:0px none;'></textarea></div>");
		
		<%if("Y".equals(bCodeDetail.getFile_yn())){%>
		var sTmp = "<div style='padding:5px;'>";
		sTmp += "<div id='layerInputFiles' >";
		sTmp += "<div id='layerInputFile1' >";
		sTmp += "<input type='file' name='attach_files' onchange='attachFile(this);' style='width:100%;' >";
		sTmp += "</div>";
		sTmp += "</div>";
		sTmp += "<div style='background-color:#f5f8f9;margin-top:3px;padding:5px;' >";
		sTmp += "<div style='text-align:right;padding-right:2px;' >[최대 <%=CommonUtil.getFileUploadMaxSizeMb() %>M]</div>";
		sTmp += "<div id='layerDisplayFiles' >No files..</div>";
		sTmp += "</div>";
		sTmp += "</div>";
		$('#ly_file').html(sTmp);
		<%}%>
		
		$( "#btn_ins" ).show().button().unbind('click').click(function(){
			
			if( isNullInput($('#b_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
			if( isNullInput($('#b_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
			
			var bErr = false;
			$('[name=attach_files]').each(function(){
				
				if( aNofile.indexOf(getFileKb($(this).val()))>-1 ){
					alert("확장자["+getFileKb($(this).val())+"] <%=CommonUtil.getMessage("ERROR.21") %>");
					bErr = true;
					return false;
				}
			});
			
			if(!bErr) goPrc('ins');
		});
		
		initIme();
	}
	
	function initGridM(){
		
		$( "#btn_modify" ).show().button().unbind('click').click(function(){
			$('#ly_title').html("<div class='gridInput_area' ><input type='text' name='b_title' id='b_title' style='width:100%;border:0px none;'></div>");
			$('#ly_content').html("<div class='gridInput_area' ><textarea name='b_content' id='b_content' wrap='off' style='width:100%;border:0px none;' ></textarea></div>");
			$('#b_content').height($('.slick-headerrow-columns:eq(2) > .slick-header-column').height()-8);
			
			$('#b_title').val($('#ly_title').data('org'));
			$('#b_content').val($('#ly_content').data('html'));
			
			<%if("Y".equals(bCodeDetail.getFile_yn())){%>
			var sTmp = "<div style='padding:5px;'>";
			sTmp += "<div id='layerInputFiles' >";
			sTmp += "<div id='layerInputFile1' >";
			sTmp += "<input type='file' name='attach_files' onchange='attachFile(this);' style='width:100%;' >";
			sTmp += "</div>";
			sTmp += "</div>";
			sTmp += "<div style='background-color:#f5f8f9;margin-top:3px;padding:5px;' >";
			sTmp += "<div style='text-align:right;padding-right:2px;' >[최대 <%=CommonUtil.getFileUploadMaxSizeMb() %>M]</div>";
			sTmp += "<div id='layerDisplayFiles' >No files..</div>";
			sTmp += "</div>";
			sTmp += "</div>";
			$('#ly_file').html($('#ly_file').html()+sTmp);
			$( ".ly_files_del" ).show();
			<%}%>
			
			<%if("99".equals(SS_USER_GB)){ %>
			$('#pop_yn').prop('disabled',false);
			<%}%>
			
			initIme();
			
			$(this).hide();
			$( "#btn_del" ).hide();
			$( "#btn_udt" ).show().button().unbind('click').click(function(){
				
				if( isNullInput($('#b_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
				if( isNullInput($('#b_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[내용]","") %>') ) return false;
				
				var bErr = false;
				$('[name=attach_files]').each(function(){
					
					if( aNofile.indexOf(getFileKb($(this).val()))>-1 ){
						alert("확장자["+getFileKb($(this).val())+"] <%=CommonUtil.getMessage("ERROR.21") %>");
						bErr = true;
						return false;
					}
				});
				
				if(!bErr) goPrc('udt');
			});
			$( "#btn_cancel" ).show().button().unbind('click').click(function(){
				getMBoardDetail();
			});
		});
		
		$( "#btn_del" ).show().button().unbind('click').click(function(){
			if(confirm('<%=CommonUtil.getMessage("DEBUG.07") %>')) goPrc('del');
		});
	}
	
	function goSearch(){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		
		var f_1 = document.f_1;
		
		f_1.flag.value = flag;
		
		try{viewProgBar(true);}catch(e){}
		f_1.target = prcFrameId;
		f_1.action = "<%=sContextPath %>/works.do?c=<%=c %>_p"; 
		f_1.submit();
	}
	
	function getMBoardDetail(){
		$( "#btn_modify" ).hide();
		$( "#btn_del" ).hide();
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		
		$( "#btn_pre" ).hide();
		$( "#btn_next" ).hide();
		
		try{viewProgBar(true);}catch(e){}
		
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
							var bEdit = false;
							
							rowsObj = $.parseJSON($(this).find('json').text());
							$.each(rowsObj,function(idx,data){
								var b_cd_pre 		= rowsObj[idx].b_cd_pre;
								var b_cd_next 		= rowsObj[idx].b_cd_next;
								
								var b_cd 			= rowsObj[idx].b_cd;
								var b_title 		= rowsObj[idx].b_title;
								var b_content 		= rowsObj[idx].b_content;
								var ins_date 		= rowsObj[idx].ins_date;
								
								var pop_yn 		= rowsObj[idx].pop_yn;
								
								var user_cd 		= rowsObj[idx].user_cd;
								var user_nm 		= rowsObj[idx].user_nm;
								var dept_nm 		= rowsObj[idx].dept_nm;
								var duty_nm 		= rowsObj[idx].duty_nm;
								
								$('#b_cd').val(b_cd);
								
								$('#ly_title').data('org',b_title);
								$('#ly_content').data('org',b_content);
								$('#ly_content').data('html',toHtmlV(b_content));
								
								$('#ly_ins_date').html(ins_date);
								$('#ly_user_info').html("["+dept_nm+"] "+user_nm);
								$('#ly_title').html(b_title);
								
								<%if("Y".equals(bCodeDetail.getHtml_yn())){%>
									b_content = $('#ly_content').data('html');
								<%}else{%>
									b_content = b_content.replace(/\n/g,'<br/>').replace(/\s/g,'&nbsp;');
								<%}%>
								$('#ly_content').html(b_content);
								
								<%if("99".equals(SS_USER_GB) ){%>
									initGridM();
								<%}else if(!"Y".equals(bCodeDetail.getAdmin_yn()) ) {%>
									if(user_cd=='<%=SS_USER_CD %>'){
										initGridM();
									}
								<%}%>
								
								/*
								if(b_cd_pre!=''){
									$( "#btn_pre" ).show().button().unbind('click').click(function(){
										$('#s_b_cd').val(b_cd_pre);
										getMBoardDetail();
									});
								}
								if(b_cd_next!=''){
									$( "#btn_next" ).show().button().unbind('click').click(function(){
										$('#s_b_cd').val(b_cd_next);
										getMBoardDetail();
									});
								}
								*/
								
								<%if("Y".equals(bCodeDetail.getFile_yn())){%>
								getMBoardDetailFile();
								<%}%>
								
								
								<%if("99".equals(SS_USER_GB)){ %>
								setSelectedValue(document.getElementById('pop_yn'),pop_yn);
								$('#pop_yn').prop('disabled',true);
								<%}%>
								
							});
						}
						
					});
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getMBoardDetailFile(){
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=mBoardFileList';
		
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
						
						if(items.attr('cnt')=='0'){
						}else{
							var b_file_seq = "";
							var b_file_ym = "";
							var b_file_nm = "";
							var b_file_nm_org = "";
							
							var sTmp = "";
							items.find('item').each(function(i){
								b_file_seq = $(this).find('b_file_seq').text();
								b_file_ym = $(this).find('b_file_ym').text();
								b_file_nm = $(this).find('b_file_nm').text();
								b_file_nm_org = $(this).find('b_file_nm_org').text();
								
								sTmp+="<div id='ly_file_"+b_file_seq+"' style='text-align:left;padding:2px;'>";
								sTmp+="<span style='cursor:pointer;' ";
								sTmp+="onclick=\"fileDown('<%=CommonUtil.getMessage("FILE.PATH.MBOARD") %>/"+b_file_ym+"','"+b_file_nm+"','"+b_file_nm_org+"');\" ";
								sTmp+=" >"+b_file_nm_org+"</span>";
								sTmp+="<span class='ly_files_del' style='color:red;display:none;cursor:pointer;' ";
								sTmp+="onclick=\"fileDelChk('"+b_file_seq+"');\" ";
								sTmp+=" >[del]</span>";
								sTmp+="</div>";
								
							});
							$('#ly_file').html(sTmp);
							
						}
						
					});
					
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function fileDown(file_path,file_nm,down_nm){
		var fd = document.f_down;
		
		fd.file_path.value = file_path;
		fd.file_nm.value = file_nm;
		fd.down_nm.value = down_nm;
		
		fd.target = "_blank";
		fd.action = "<%=sContextPath %>/common.do?c=c00&a=works.common.fileDown"; 
		fd.submit();
	}
	
	function fileDelChk(b_file_seq){
		if($('#del_file_seqs').val()==''){
			$('#del_file_seqs').val(b_file_seq);
		}else{
			$('#del_file_seqs').val($('#del_file_seqs').val()+","+b_file_seq);
		}
		$('#ly_file_'+b_file_seq).hide();
	}
	
</script>

