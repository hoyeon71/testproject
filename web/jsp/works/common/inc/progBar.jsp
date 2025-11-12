<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<script type="text/javascript">
<!--
function viewProgBar(b){
	var chk = $('#divProgBar').data('view');
	if(chk==null) chk = false;
	if(b){
		if(!chk){
			$.blockUI({
				message:null
				,overlayCSS:  {
					backgroundColor:	'#000'
					,opacity:			0.0
					,cursor: 'wait'
				} 
				
				,centerX:false
				,centerY:false
				,fadeIn:0
				,fadeOut:0
				
				,message:$('#divProgBar').html()
				,css: { 
					width: '300px'
					,height:'40px'
					,top: '50%'
					,left: '50%'
					,margin: (-40 / 2) + 'px 0 0 '+ (-300/2) + 'px'
					,border:'none'
					,cursor:				'default'
					,background: 'transparent'
				}
			});
			$('#divProgBar').data('view',true);
		}
	}else{
		if( $('#divProgBarComplete').data('view') ){
			setTimeout(function(){
				$.unblockUI();
				$('#divProgBar').data('view',false);
			},2000);
		}else{
			$.unblockUI();
			$('#divProgBar').data('view',false);
		}
	}
}

function viewUploadBar(b){
	var chk = $('#uploadProgressContainer').data('view');
	if(chk==null) chk = false;
	if(b){
		if(!chk){
			$.blockUI({
				message:null
				,overlayCSS:  {
					backgroundColor:	'#000'
					,opacity:			0.0
					,cursor: 'wait'
				} 
				
				,centerX:false
				,centerY:false
				,fadeIn:0
				,fadeOut:0
				
				,message:$('#uploadProgressContainer').get(0)
				,css: { 
					width: '300px'
					,height:'40px'
					,top: '50%'
					,left: '50%'
					,margin: (-40 / 2) + 'px 0 0 '+ (-300/2) + 'px'
					,border:'none'
					,cursor:				'default'
					,background: 'transparent'
				}
			});
			$('#uploadProgressContainer').data('view',true);
		}
	}else{
		$.unblockUI();
		$('#uploadProgressContainer').data('view',false);
	}
}

function viewProgBarComplete(){
	$('#divProgBarComplete').data('view',true);
	$.blockUI({
		overlayCSS:  {
			backgroundColor:	'#000'
			,opacity:			0.0
			,cursor:				'default'
		}
			
		,centerX:false
		,centerY:false
		,fadeIn:100
		,fadeOut:400
		,timeout:1200	
		
		,message:$('#divProgBarComplete').html()
		,css: { 
			width: '300px'
			,height:'40px'
			,top: '50%'
			,left: '50%'
			,opacity:	0.7
			,margin: (-40 / 2) + 'px 0 0 '+ (-300/2) + 'px'
			,border:'none'
			,cursor:				'default'
			,background: '#64A7C8'
		}
		
	});
	
}

//-->
</script>

<div id="divProgBar" style="padding-top:5px;text-align:center;display:none;">
	<div>데이터 처리중입니다. 잠시만 기다려주세요...</div>
	<div>
		<img src="<%=request.getContextPath() %>/imgs/common/prog_bar.gif" />
	</div>
</div>

<div id="uploadProgressContainer" style="padding-top:5px;text-align:center;display:none;">
<!--     <progress id="uploadProgress" value="0" max="100"></progress> -->
    <span id="uploadPercentage">파일 업로드 중입니다. <br>0%</span>
    <div>
    	<img src="<%=request.getContextPath() %>/imgs/common/prog_bar.gif" />
    </div>
</div>

<div id="divProgBarComplete" style="padding-top:5px;text-align:center;display:none;">
	<div style='padding-top:10px;color:#fff;font-weight:bold;' ><%=com.ghayoun.common.util.CommonUtil.getMessage("DEBUG.01") %></div>
</div>


