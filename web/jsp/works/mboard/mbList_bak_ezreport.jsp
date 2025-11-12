<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String aGb[] = null;
	
	String s_sort = CommonUtil.isNull(paramMap.get("s_sort"));
	String s_b_code_cd = CommonUtil.isNull(paramMap.get("s_b_code_cd"));
	String s_m_code_nm = CommonUtil.isNull(paramMap.get("s_m_code_nm"));
	String s_s_code_nm = CommonUtil.isNull(paramMap.get("s_s_code_nm"));
	String s_b_code_nm = CommonUtil.isNull(paramMap.get("s_b_code_nm"));
	
	List<MBoardBean> bList		= (List)request.getAttribute("bList");
	
	String sJson = CommonUtil.toJsonList(bList);
	
	int totalCount 		= Integer.parseInt(CommonUtil.isNull(request.getAttribute("totalCount"),"0"));
	
%>

<table id="g_1" ></table>

<h4 class="ui-widget-header ui-corner-all" >
<div align='right' style='padding:3px 10px 3px 0px;height:32px;' >
<%
	out.println("<div align='right' style='padding-top:3px;padding-right:10px;margin-bottom:-5px' ><span id='btn_add' style='display:none;'>[추가]</span>&nbsp;&nbsp;[Total Count : "+totalCount+"]</div>");
%>
<%@include file="/jsp/works/common/inc/paging.jsp"%>
</div>
</h4>

<div id="dl_detail" style='overflow:hidden;display:none;padding:0;'>
	
	<form id="f_1" name="f_1" method="post" onsubmit="return false;" enctype="multipart/form-data">
		<input type="hidden" id="b_code_cd" name="b_code_cd" value="<%=s_b_code_cd %>" />
		<input type="hidden" id="b_cd" name="b_cd"  />
		
		<input type="hidden" id="del_file_seqs" name="del_file_seqs"  />
		
		<table id="g_detail" ></table>
				
		<h5 class="ui-widget-header ui-corner-all" >
			<div align='right' style='padding:3px 10px 3px 0px;height:25px;' >
				<span id='btn_ins' style='display:none'>저장</span>
				<span id='btn_modify' style='display:none'>편집</span>
				<span id='btn_del' style='display:none'>삭제</span>
				<span id='btn_cancel' style='display:none'>취소</span>
				<span id='btn_udt' style='display:none'>저장</span>
			</div>
		</h5>
	</form>
</div>
<form id="f_down" name="f_down" method="post" onsubmit="return false;" >
	<input type="hidden" id="file_path" name="file_path"  />
	<input type="hidden" id="file_nm" name="file_nm"  />
	<input type="hidden" id="down_nm" name="down_nm"  />
</form>

<script>
	$(document).ready(function(){
		var gridObj = {
			id : "g_1"
			,width:$('#ly_body').width()
			,height:$('#ly_body').height()-88
		   	,colNames:['순번'
		   	           ,'b_cd'
		   	           ,'user_cd'
		   	           ,'<div id=\"h_b_title\" class=\"colSort\">제목<div>'
		   	           ,'<div id=\"h_ins_date\" class=\"colSort\">작성일<div>'
		   	           ,'작성자'
		   	           ]
		   	,colModel:[
		   		{name:'row_num',index:'row_num',width:30,align:'center'}
		   		,{name:'b_cd',index:'b_cd',hidden:true}
		   		,{name:'user_cd',index:'user_cd',hidden:true}
		   		,{name:'b_title',index:'b_title'}
		   		,{name:'ins_date',index:'ins_date',width:40,align:'center'}
		   		,{name:'user_nm',index:'user_nm',width:40,align:'center'}
		   	]
			,rows:<%=sJson %>
		};
		viewGrid_1(gridObj,'');
		setGridCaption();
		
		var rows = $('#'+gridObj.id).jqGrid('getDataIDs');
		for(var i=0;i<rows.length;i++){
			$('#'+gridObj.id).jqGrid('setCell',rows[i],'b_title',"<a href=\"javascript:popDetail('"+getCellValue(gridObj.id,rows[i],'b_cd')+"','"+getCellValue(gridObj.id,rows[i],'user_cd')+"');\" >"+getCellValue(gridObj.id,rows[i],'b_title')+"</a>");
		}
		
		initIme();
		
		<%if(!"".equals(s_b_code_nm)){%>
		$(".colSort").css({'cursor':'pointer'}).unbind('click').click(function() {
			var sort = '<%=s_sort %>';
			if($(this).attr('id')=='h_b_title'){
				$("#s_sort").val('b_title asc');
				if(sort=='b_title asc') $("#s_sort").val('b_title desc');
			}else if($(this).attr('id')=='h_ins_date'){
				$("#s_sort").val('ins_date asc');
				if(sort=='ins_date asc') $("#s_sort").val('ins_date desc');
			}
			$("#currentPage").val(1);
			goSearch();
		});
		<%}%>
		
		$(window).resize(function(){
			for(var i=0;i<2;i++){ //스크롤 빈자리발생으로 한번더 실행
				setTimeout(function(){
					$('#'+gridObj.id).setGridWidth(0);
					$('#'+gridObj.id).setGridWidth($('#ly_body').width());
					
					$('#'+gridObj.id).setGridHeight(0);
					$('#'+gridObj.id).setGridHeight($('#ly_body').height()-88);
				}, 10);
			}
		}).trigger('resize');
		
		if($('#s_b_code_cd').val()!=''){
			$( "#btn_add" ).css({'cursor':'pointer'}).show().unbind('click').click(function(){
				popAdd();
			});
		}
	});
	 
	function goPage(currentPage){
		var f_s = document.f_s;
		
		f_s.currentPage.value = currentPage;
		f_s.action = "<%=sContextPath %>/works.do?c=c1101";
		f_s.target = "_self";
		f_s.submit();
	}
	
	function setGridCaption(){
		if($('#s_b_code_cd').val()==''){
			$('#g_1').jqGrid('setCaption', '항목을 선택하세요.');
		}else{
			$('#g_1').jqGrid('setCaption', $('#s_m_code_nm').val()+' >> '+$('#s_s_code_nm').val()+' >> '+$('#s_b_code_nm').val());
		}
	}
	
	function goPrc(flag){
		
		var f_1 = document.f_1;
		
		try{top.viewProgBar(true);}catch(e){}
		f_1.target = "prcFrame";
		f_1.action = "<%=sContextPath %>/works.do?c=c1101_p&flag="+flag;
		f_1.submit();
	}
	
	function fileDown(file_path,file_nm,down_nm){
		var fd = document.f_down;
		
		fd.file_path.value = file_path;
		fd.file_nm.value = file_nm;
		fd.down_nm.value = down_nm;
		
		fd.target = "prcFrame";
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
	
	
	function popAdd(){
		$('#btn_ins').hide();
		$( "#btn_modify" ).hide();
		$( "#btn_del" ).hide();
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		
		dlPopModal01('dl_detail','['+$('#s_b_code_nm').val()+'] 추가',700,370,false);
		
		var gridObj = {
			id : "g_detail"
			,width:700
			,height:305
		   	,colNames:['구 분','내 용']
		   	,colModel:[
		   		{name:'c_1',index:'c_1',width:30,align:'center'}
		   		,{name:'c_2',index:'c_2'}
		   	]
			,rows:[
					{c_1:'제 목',c_2:''}
		    		,{c_1:'설 명',c_2:''}
		    		,{c_1:'첨 부',c_2:''}
		    ]
		};
		
		$('#'+gridObj.id).trigger("reloadGrid");
		viewGrid_1(gridObj,'');
		
		var sTmp = "";
		
		$('#'+gridObj.id).jqGrid('setCell',1,1,"<input type='text' name='b_title' id='b_title' style='width: 98%;'>","",{title:''});
		$('#'+gridObj.id).jqGrid('setCell',2,1,"<textarea name='b_content' id='b_content' style='width: 98%;height:100px;'></textarea>","",{title:''});
		
		sTmp = "<div style='padding:5px;'>";
		sTmp += "<div id='layerInputFiles' >";
		sTmp += "<div id='layerInputFile1' >";
		sTmp += "<input type='file' name='attach_files' onchange='attachFile(this);' style='width:100%;' >";
		sTmp += "</div>";
		sTmp += "</div>";
		sTmp += "<div style='background-color:#f5f8f9;margin-top:3px;padding:5px;' >";
		sTmp += "<div style='text-align:right;padding-right:2px;' >[최대 100M]</div>";
		sTmp += "<div id='layerDisplayFiles' >No files..</div>";
		sTmp += "</div>";
		sTmp += "</div>";
		
		$('#'+gridObj.id).jqGrid('setCell',3,1,sTmp,"",{title:''});
		
		initIme();
		
		$( "#btn_ins" ).show().button().unbind('click').click(function(){
			if( isNullInput($('#f_1 #b_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
			if( isNullInput($('#f_1 #b_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[설명]","") %>') ) return false;
			
			var bErr = false;
			$('[name=attach_files]').each(function(){
				
				if( "jsp"==getFileKb($(this).val()) || "class"==getFileKb($(this).val()) ){
					alert("["+getFileKb($(this).val())+"] <%=CommonUtil.getMessage("ERROR.21") %>");
					bErr = true;
					return false;
				}
			});
			
			if(!bErr) goPrc('ins');
		});
	}
	
	function popDetail(b_cd,user_cd){
		$('#b_cd').val(b_cd);
		
		loadDetail(b_cd);
		
		dlPopModal01('dl_detail','상세페이지',700,370,false);
		
		$( "#btn_modify" ).button().unbind('click').click(function(){
			
			$(this).hide();
			$( "#btn_del" ).hide();
			
			var gridId = 'g_detail';
			
			var sTmp = "";
			
			sTmp = getCellValue(gridId,2,1);
			$('#'+gridId).jqGrid('setCell',2,1,"<input type='text' name='b_title' id='b_title' style='width: 98%;' value='"+sTmp+"' />","",{title:''});
			
			sTmp = getCellValue(gridId,3,1);
			$('#'+gridId).jqGrid('setCell',3,1,"<textarea name='b_content' id='b_content' style='width: 98%;height:100px;'>"+sTmp+"</textarea>","",{title:''});
			
			sTmp = getCellValue(gridId,4,1);
			sTmp += "<div style='padding:5px;'>";
			sTmp += "<div id='layerInputFiles' >";
			sTmp += "<div id='layerInputFile1' >";
			sTmp += "<input type='file' name='attach_files' onchange='attachFile(this);' style='width:100%;' >";
			sTmp += "</div>";
			sTmp += "</div>";
			sTmp += "<div style='background-color:#f5f8f9;margin-top:3px;padding:5px;' >";
			sTmp += "<div style='text-align:right;padding-right:2px;' >[최대 100M]</div>";
			sTmp += "<div id='layerDisplayFiles' >No files..</div>";
			sTmp += "</div>";
			sTmp += "</div>";
			
			$('#'+gridId).jqGrid('setCell',4,1,sTmp,"",{title:''});
			
			initIme();
			
			$( "#btn_cancel" ).show().button().unbind('click').click(function(){
				loadDetail(b_cd);
			});
			
			$( "#btn_udt" ).show().button().unbind('click').click(function(){
				if( isNullInput($('#f_1 #b_title'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[제목]","") %>') ) return false;
				if( isNullInput($('#f_1 #b_content'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[설명]","") %>') ) return false;
				
				goPrc('udt');
			});
			
			$( ".ly_files_del" ).show();
			
		});
		
		$( "#btn_del" ).button().unbind('click').click(function(){
			
			if(confirm('<%=CommonUtil.getMessage("DEBUG.07") %>')) goPrc('del');
		});
		
	}
	function loadDetail(b_cd){
		$('#btn_ins').hide();
		$( "#btn_modify" ).hide();
		$( "#btn_del" ).hide();
		$( "#btn_cancel" ).hide();
		$( "#btn_udt" ).hide();
		
		try{top.viewProgBar(true);}catch(e){}
		var url = '<%=sContextPath %>/common.do?c=c01&itemGb=mBoardDetail&s_b_cd='+b_cd;
		
		var xhr = new XHRHandler( url, null
				,function(){
					var xmlDoc = this.req.responseXML;
					$(xmlDoc).find('doc').each(function(){
						
						var b_title = "";
						var b_content = "";
						var user_nm = "";
						var ins_date = "";
						
						var items = $(this).find('items');
						
						if(items.attr('cnt')=='0'){
						}else{
							items.find('item').each(function(i){
								if("99"=="<%=SS_USER_GB %>" || $(this).find('user_cd').text()=="<%=SS_USER_CD %>" ){
									$( "#btn_modify" ).show();
									$( "#btn_del" ).show();
								}
								
								b_title = $(this).find('b_title').text();
								b_content = $(this).find('b_content').text();
								user_nm = $(this).find('user_nm').text();
								ins_date = $(this).find('ins_date').text();
							});
						}
						
						var gridObj = {
							id : "g_detail"
							,width:700
							,height:305
						   	,colNames:['구 분','내 용']
						   	,colModel:[
						   		{name:'c_1',index:'c_1',width:30,align:'center'}
						   		,{name:'c_2',index:'c_2'}
						   	]
							,rows:[
									{c_1:'작성자',c_2:user_nm+' [작성일:'+ins_date+']'}
									,{c_1:'제 목',c_2:b_title}
									,{c_1:'설 명',c_2:b_content}
						    		,{c_1:'첨 부',c_2:''}
						    ]
						};
							
						$('#'+gridObj.id).trigger("reloadGrid");
						viewGrid_1(gridObj,'');
						
						var url1 = '<%=sContextPath %>/common.do?c=c01&itemGb=mBoardFileList&s_b_cd='+b_cd;
						var xhr1 = new XHRHandler( url1, null
								,function(){
									var xmlDoc = this.req.responseXML;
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
												
												sTmp+="<div id='ly_file_"+b_file_seq+"' style='text-align:right;padding:2px;'>";
												sTmp+="<span style='cursor:pointer;' ";
												sTmp+="onclick=\"fileDown('<%=CommonUtil.getMessage("MBOARD.FILE_PATH.01") %>"+b_file_ym+"/','"+b_file_nm+"','"+b_file_nm_org+"');\" ";
												sTmp+=" >"+b_file_nm_org+"</span>";
												sTmp+="<span class='ly_files_del' style='color:red;display:none;cursor:pointer;' ";
												sTmp+="onclick=\"fileDelChk('"+b_file_seq+"');\" ";
												sTmp+=" >[del]</span>";
												sTmp+="</div>";
												
											});
											
											$('#g_detail').jqGrid('setCell',4,1,sTmp,"",{title:''});
										}
										
									});
									
								}
						, null );
						
						xhr1.sendRequest();
						
						try{top.viewProgBar(false);}catch(e){}
						
					});
				}
		, null );
		
		xhr.sendRequest();
		
		
	}
</script>

