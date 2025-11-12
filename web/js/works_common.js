//works

SVGElement.prototype.getTransformToElement = SVGElement.prototype.getTransformToElement || function(elem) {
    return elem.getScreenCTM().inverse().multiply(this.getScreenCTM());
};


var dlMap = new Map(); 

var mouseHandled = false;
$( document ).mouseup( function( e ) {
	mouseHandled = false;
	if(parent!=null&&parent.mouseHandled!=null) parent.mouseHandled = false;
});
$( document ).mousedown( function( e ) {
	mouseHandled = true;
	if(parent!=null&&parent.mouseHandled!=null) parent.mouseHandled = true;
});

function addArrow(){
	var aHtml = [];
	aHtml.push('<div class="worklist_cont">작업통계<div class="close_list"></div></div>');
	$('.worklist_popup').append(aHtml.join(''));


}

function dlFrontView(id){
	try{
	
		//작업창에서 클릭 or 최소화한 대메뉴 직접 클릭 할경우 pop_count 갯수 증감 pop_count 1보다 크면 스크롤 숨김
		//최소화된 작업에 한하여서 증감하며 이미 팝업된 상태에서 다시 재팝업 될 경우에는 증감하지 않도록 조건 추가
		var pop_status = $( "#"+id ).data("dialog").uiDialog.find('iframe').css("visibility");
		if(pop_status == 'hidden'){
			pop_count += 1;
			if(pop_count > 0){	
				$('body').css({'overflow-y' : 'hidden'});
			}
		}
	
		$( "#"+id ).data("dialog").uiDialog.css({"visibility":"visible"});
		$( "#"+id ).data("dialog").uiDialog.find('iframe').css({"visibility":"visible"}).removeClass('Minimize');
		$( "#"+id ).dialog("moveToTop");
	}catch(e){}
}

function dlClose(id){
	try{$( "#"+id ).dialog("close");}catch(e){}
}

function dlWinAdd(id,nm){
	dlWinRemove(id);
	
	var aHtml = [];

	//수정 후 작업창 영역에 열어놓은 창 추가 할 수 있도록 설정	
	aHtml.push('<div id="btn_win'+id+'" class="worklist_cont">'+nm+'<div id="btn_win_close'+id+'" class="close_list"></div></div>');
	//$('.worklist_popup').append(aHtml.join(''));
	$('.worklist_popup').prepend(aHtml.join(''));
	
	$('#btn_win'+id).css("cursor","pointer").unbind('click').click(function() {
		dlFrontView(id);
	});
	$('#btn_win_close'+id).css("cursor","pointer").unbind('click').click(function() {
		dlClose(id);
	});
}

function dlWinMinimizeAll(){
	var keys = dlMap.keys();
	for(var i=0;i<keys.length;i++){
		var key = keys[i];
		//console.log($( "#"+key ).data("dialog").uiDialog.find('.ui-dialog-titlebar-arrowthickstop-1-s').attr('title'));
		var dlUI = $( "#"+key ).data("dialog").uiDialog;
		//console.log($( "#"+key ).data("dialog").uiDialog.find('iframe').hasClass('Minimize'));
		if(!dlUI.find('iframe').hasClass('Minimize')){
			dlUI.find('.ui-dialog-titlebar-arrowthickstop-1-s').trigger('click');
		}
	}
}

function dlWinRemove(id){
	$('#btn_win'+id).remove();
	$('#btn_win_close'+id).remove();
	
	/* 수정 전 소스
	$('#tr_win'+id).remove();
	*/
}

function dlPopIframe01(id,nm,w,h,bResize,bMax,bRef,bMaximized){
	var bOpenMaximized = false;
	if(bMaximized!=null) bOpenMaximized = bMaximized;
	
	dlMap.put(id, 'init');
	dlWinAdd(id,nm);
	
	var mouseUp = false;
	$("#" + id).dialog({
		id:id
		,title: nm
		,width: w+2
		,height: h+32
		,position: {my: "center center+"+(dlMap.size()*20)+"px"
					,at: "center center-50"
					,of:$(document)	
					}
		,resizable: bResize
		,openMaximized:bOpenMaximized
		,maximize: bMax
		,maximizeFx: {easing: null, duration: 'normal'
						, complete: function( ) {
							setTimeout(function(){
								$('iframe').not(".Minimize").css({"visibility":"visible"});
								$("#" + id +' iframe').width('100%').height('100%').css({"visibility":"visible"});
							}, 300);
						}
						, start: function( ) {
							$('iframe').css({"visibility":"hidden"});
							$("#" + id +' iframe').css({"visibility":"hidden"});
						}
		}
        ,restoreFx:  {easing: null, duration: 'normal'
						, complete: function( ) {
							setTimeout(function(){
								$('iframe').not(".Minimize").css({"visibility":"visible"});
								$("#" + id +' iframe').width('100%').height('100%').css({"visibility":"visible"});
							}, 300);
						}
						, start: function( ) {
							$('iframe').css({"visibility":"hidden"});
							$("#" + id +' iframe').css({"visibility":"hidden"});
						}
		}
		,refresh: bRef
		,show: { effect: "fadeIn", duration: 100 }
		,resize: function( event, ui ) {
			if(!mouseHandled){
				$(this).trigger('mousedown');
				$(this).trigger('mouseup');
			}
		}
		,resizeStart: function( event, ui ) {
			//$(event.target).parent().css('position', 'fixed');
			//$(this).dialog('option','position',$(this).dialog( "option", "position" ));
			$('iframe').css({"visibility":"hidden"});
			$("#" + id +' iframe').css({"visibility":"hidden"});
			
			if(!mouseHandled){
				$(this).trigger('mousedown');
				$(this).trigger('mouseup');
			}
			
		}
		,resizeStop: function( event, ui ) {
			//$(event.target).parent().css('position', 'fixed');
			//$(this).dialog('option','position',$(this).dialog( "option", "position" ));
			$('iframe').not(".Minimize").css({"visibility":"visible"});
			$("#" + id +' iframe').width('100%').height('100%').css({"visibility":"visible"});
		}
		,open : function( event, ui ) {
			$(event.target).parent().css('position', 'fixed');
			$("#" + id +' iframe').width('100%').height('100%');
		}
		,close : function( event, ui ) {
			dlMap.remove(id);
			dlWinRemove(id);
			
			//setTimeout(function(){
				$("#" + id +' iframe').attr('src','about:blank');
				
				var sHtml = $("#" + id).html();
				$("#" + id).empty();
				$("#" + id).dialog( "destroy" );
				
				//setTimeout(function(){
					$("#" + id).html(sHtml);
				//},250);
				
			//},50);
			
		}
		,focus : function( event, ui ) {
			setTimeout(function(){
				if(!dlMap.containsKey(id)) return false;
				
				if($( "#"+id ).data("dialog").uiDialog.css('visibility')=='hidden'){
					$('.ui-dialog-titlebar').removeClass('ui-dialog-titlebar-top');
				}
				if( !$( "#"+id ).data("dialog").uiDialogTitlebar.hasClass('ui-dialog-titlebar-top') ){
					
					$('.ui-dialog-titlebar').removeClass('ui-dialog-titlebar-top');
					try{
						var maxIdx = 0;
						var maxId = '';
						var keys = dlMap.keys();
						for(var i=0;i<keys.length;i++){
							var key = keys[i];
							if($( "#"+key ).data("dialog").uiDialog.css('visibility')=='hidden') continue;
							var zIdx = parseInt($( "#"+key ).data("dialog").uiDialog.css('zIndex'),10);
							if( maxIdx < zIdx ){
								maxIdx = zIdx;
								maxId = key;
							}
						}
						if(maxId!=''){
							$( "#"+maxId ).data("dialog").uiDialogTitlebar.addClass('ui-dialog-titlebar-top');
						}
					}catch(e){}
				}
			},100);
		}
		,drag: function( event, ui ) {
			if(!mouseHandled){
				$(this).trigger('mousedown');
				$(this).trigger('mouseup');
			}
		}
		,dragStart: function( event, ui ) {
			//$(this).dialog('option','position',$(this).dialog( "option", "position" ));
			$('iframe').css({"visibility":"hidden"});
			
			if(!mouseHandled){
				$(this).trigger('mousedown');
				$(this).trigger('mouseup');
			}
		}
		,dragStop: function( event, ui ) {
			$('iframe').not(".Minimize").css({"visibility":"visible"});
		}
	}).data("dialog").uiDialog.draggable('option', 'opacity', 0.7).draggable( "option", "containment", "body" );
	
	//$("#" + id +' iframe').unbind('load').load(function(){
	//	$(this).contents().find("body").unbind('click').click(function(){
	//		dlFrontView(id);
	//	});
	//});
	
}

function dlPop01(id,nm,w,h,bResize){
	$("#" + id).dialog({
		title: nm
		,modal: false
		,width: w+2
		,height: h+32
		,position: "center"
		,resizable: bResize
		,show: { effect: "fadeIn", duration: 100 }
		
		,close : function( event, ui ) {
			$(this).dialog( "destroy" );
		}
	});
}

function dlPop02(id,nm,w,h,bResize,closeFn){
	$("#" + id).dialog({
		title: nm
		,modal: false
		,width: w+2
		,height: h+32
		,position: "center"
		,resizable: bResize
		,show: { effect: "fadeIn", duration: 100 }
		,beforeClose : closeFn
		,close : function( event, ui ) {
			$(this).dialog( "destroy" );
		}
	});
}

function dlPopModal01(id,nm,w,h,bResize){
	$("#" + id).dialog({
		title: nm
		,modal: true
		,width: w+2
		,height: h+32
		,position: "center"
		,resizable: bResize
		,show: { effect: "fadeIn", duration: 100 }
		
		,close : function( event, ui ) {
			$.unblockUI();
			$(this).dialog( "destroy" );
		}
	});
	
}

function dlPopModal02(id,nm,w,h,bResize,closeFn){
	$("#" + id).dialog({
		title: nm
		,modal: true
		,width: w+2
		,height: h+32
		,position: "center"
		,resizable: bResize
		,show: { effect: "fadeIn", duration: 100 }
		,beforeClose : closeFn
		,close : function( event, ui ) {
			$(this).dialog( "destroy" );
		}
	});
}

function dpCal(id,df){
	$( "#"+id ).datepicker({
		changeYear: true
		,changeMonth: true
		,showMonthAfterYear : true
		,dateFormat: df
		,dayNames : ['일','월','화','수','목','금','토']
		,dayNamesMin : ['일','월','화','수','목','금','토']
		,dayNamesShort : ['일','월','화','수','목','금','토']
		,monthNames : ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월']
		,monthNamesShort : ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월']
		,showAnim :'fadeIn'
		,yearRange : 'c-5:c+1'
		,beforeShow: function(input, inst){
						if(navigator.appName == "Microsoft Internet Explorer"){
						}
						setTimeout(function(){
							$(".ui-datepicker").css("z-index", 99999999);
						}, 20); 
					}
		,beforeShowDay: function(date){
			var dp_disable = $( "#"+id ).data('dp_disable');
			var dp_ymds = $( "#"+id ).data('dp_ymds');
			var ymd = jQuery.datepicker.formatDate(df, date);
			return [ (dp_disable!=null && dp_disable && dp_ymds!=null && dp_ymds.length>0)? (dp_ymds.indexOf(ymd)>-1) :(dp_disable!=null && dp_disable)?false:true,(dp_ymds!=null && dp_ymds.length>0 && dp_ymds.indexOf(ymd)>-1)? '':(dp_disable!=null)?'ui-state-disabled':'' ];
		}
		,close : function( event, ui ) {
			$(this).datepicker( "destroy" );
		}
		
	});
	
	$( "#"+id ).focus();
}

function dpCalMax(id,df,sMax){
	$( "#"+id ).datepicker({
		changeYear: true
		,changeMonth: true
		,showMonthAfterYear : true
		,dateFormat: df
		,dayNames : ['일','월','화','수','목','금','토']
		,dayNamesMin : ['일','월','화','수','목','금','토']
		,dayNamesShort : ['일','월','화','수','목','금','토']
		,monthNames : ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월']
		,monthNamesShort : ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월']
		,showAnim :'fadeIn'
		,yearRange : 'c-5:c+1'
		,maxDate : sMax
		,beforeShow: function(input, inst){
						if(navigator.appName == "Microsoft Internet Explorer"){
						}
						setTimeout(function(){
							$(".ui-datepicker").css("z-index", 99999999);
						}, 20); 
					}
		,beforeShowDay: function(date){
			var dp_disable = $( "#"+id ).data('dp_disable');
			var dp_ymds = $( "#"+id ).data('dp_ymds');
			var ymd = jQuery.datepicker.formatDate(df, date);
			return [ (dp_disable!=null && dp_disable && dp_ymds!=null && dp_ymds.length>0)? (dp_ymds.indexOf(ymd)>-1) :(dp_disable!=null && dp_disable)?false:true,(dp_ymds!=null && dp_ymds.length>0 && dp_ymds.indexOf(ymd)>-1)? '':(dp_disable!=null)?'ui-state-disabled':'' ];
		}
		,close : function( event, ui ) {
			$(this).datepicker( "destroy" );
		}

	});
	
	$( "#"+id ).focus();
}

function dpCalMin(id,df,sMin){
	$( "#"+id ).datepicker({
		changeYear: true
		,changeMonth: true
		,showMonthAfterYear : true
		,dateFormat: df
		,dayNames : ['일','월','화','수','목','금','토']
		,dayNamesMin : ['일','월','화','수','목','금','토']
		,dayNamesShort : ['일','월','화','수','목','금','토']
		,monthNames : ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월']
		,monthNamesShort : ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월']
		,showAnim :'fadeIn'
		,yearRange : 'c-5:c+1'
		,minDate : sMin
		,beforeShow: function(input, inst){
						if(navigator.appName == "Microsoft Internet Explorer"){
						}
						setTimeout(function(){
							$(".ui-datepicker").css("z-index", 99999999);
						}, 20); 
					}
		,beforeShowDay: function(date){
			var dp_disable = $( "#"+id ).data('dp_disable');
			var dp_ymds = $( "#"+id ).data('dp_ymds');
			var ymd = jQuery.datepicker.formatDate(df, date);
			return [ (dp_disable!=null && dp_disable && dp_ymds!=null && dp_ymds.length>0)? (dp_ymds.indexOf(ymd)>-1) :(dp_disable!=null && dp_disable)?false:true,(dp_ymds!=null && dp_ymds.length>0 && dp_ymds.indexOf(ymd)>-1)? '':(dp_disable!=null)?'ui-state-disabled':'' ];
		}
		,close : function( event, ui ) {
			$(this).datepicker( "destroy" );
		}
	});
	
	$( "#"+id ).focus();
}


function dpCalMinMax(id,df,sMin,sMax){
	$( "#"+id ).datepicker({
		changeYear: true
		,changeMonth: true
		,showMonthAfterYear : true
		,dateFormat: df
		,dayNames : ['일','월','화','수','목','금','토']
		,dayNamesMin : ['일','월','화','수','목','금','토']
		,dayNamesShort : ['일','월','화','수','목','금','토']
		,monthNames : ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월']
		,monthNamesShort : ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월']
		,showAnim :'fadeIn'
		,yearRange : 'c-5:c+1'
		,minDate : sMin
		,maxDate : sMax
		,beforeShow: function(input, inst){
						if(navigator.appName == "Microsoft Internet Explorer"){
							
						}
						setTimeout(function(){
							$(".ui-datepicker").css("z-index", 99999999);
						}, 20); 
					}
		,beforeShowDay: function(date){
			var dp_disable = $( "#"+id ).data('dp_disable');
			var dp_ymds = $( "#"+id ).data('dp_ymds');
			var ymd = jQuery.datepicker.formatDate(df, date);
			return [ (dp_disable!=null && dp_disable && dp_ymds!=null && dp_ymds.length>0)? (dp_ymds.indexOf(ymd)>-1) :(dp_disable!=null && dp_disable)?false:true,(dp_ymds!=null && dp_ymds.length>0 && dp_ymds.indexOf(ymd)>-1)? '':(dp_disable!=null)?'ui-state-disabled':'' ];
		}
		,close : function( event, ui ) {
			$(this).datepicker( "destroy" );
		}
	});
	
	$( "#"+id ).focus();
}

function destroyGrid(obj){
	if(obj == null) return false;
	
	var grid = $('#'+obj.id).data('grid');
	
	if(grid != null) grid.destroy();
	$('#'+obj.id).width(3000);
	$('#'+obj.id).data('gridObj',null);
	$('#'+obj.id).data('grid',null);
	$('#'+obj.id).data('dataView',null);
	$('#'+obj.id).empty();
	
}

function initGridCustom(grid,obj){
	
	if(obj.rowHeight!=null){
		grid.setOptions({rowHeight:obj.rowHeight});
	}
	if(obj.headerRowHeight!=null){
		grid.setOptions({headerRowHeight:obj.headerRowHeight});
	}
	if(obj.colspan!=null && obj.colspan.length>0){
		grid.setHeaderRowVisibility(true);
		grid.onHeaderRowCellRendered.subscribe(function(e, args) {
			$(args.node).empty();
			
			for(var i=0;i<obj.colspan.length;i++){
				var col_id = obj.colspan[i].id_s;
				var idx_s = grid.getColumnIndex(col_id);
				var idx_e = grid.getColumnIndex(obj.colspan[i].id_e);
				if(args.column.id==col_id){
					$("<div>").html(obj.colspan[i].name).appendTo(args.node);
					$(args.node).removeClass('r'+idx_s).addClass('r'+idx_e).css({'border-left':'none','border-top':'none'});
				}
			}
			if($(args.node).is(':empty')) $(args.node).remove();
	    });
	}
	
	if(obj.vscroll!=null && !obj.vscroll){
		grid.setOptions({vscroll:false});
	}
	
}
function setGridOptions(obj,v){
	var grid = $('#'+obj.id).data('grid');
	
	grid.setOptions(v);
}
function setGridNoData(obj){
	var dataView = $('#'+obj.id).data('dataView');
	if(dataView.getLength()==0){
		$('#'+obj.id+' .grid-canvas').html("<div style='padding:3px 0px 3px 10px;'>No Results Found.</div>");
	}
}
function setGridScrollRowToTop(obj,rowIdx){
	var grid = $('#'+obj.id).data('grid');
	
	grid.scrollRowToTop(rowIdx);
}
function gridCellRowNumFormatter(row,cell,value,columnDef,dataContext){
	var n = row+1;
	dataContext[columnDef.id] = n;
	return n;
}
function gridCellNoneFormatter(row,cell,value,columnDef,dataContext){
	return value;
}
function setGridSelectedRowsAll(obj){
	var dataView = $('#'+obj.id).data('dataView');
	var grid = $('#'+obj.id).data('grid');
	
	var rows = [];
	for(var i=0;i<dataView.getLength();i++){
		rows.push(i);
	}
	
	grid.setSelectedRows(rows);
}
function setGridSelectedRow(obj,idx){
	var dataView = $('#'+obj.id).data('dataView');
	var grid = $('#'+obj.id).data('grid');
	
	var rows = [];
	rows.push(idx);
	
	grid.setSelectedRows(rows);
}
function setGridSelectedRows(obj,idxs){
	var dataView = $('#'+obj.id).data('dataView');
	var grid = $('#'+obj.id).data('grid');
	
	grid.setSelectedRows(idxs);
}
function setGridRows(obj){
	clearGridSelected(obj);
	
	var dataView = $('#'+obj.id).data('dataView');
	var grid = $('#'+obj.id).data('grid');
	
	if(obj.rows_org !=null ){
		copyArrObjs(obj.rows,obj.rows_org);
	}
	
	dataView.beginUpdate();
	dataView.setItems(obj.rows,'grid_idx');
	dataView.endUpdate();
	
	dataView.reSort();
	grid.invalidate();
	
}
//filter add
function setFilterGridRows(obj, filter){
	clearGridSelected(obj);
	
	var dataView = $('#'+obj.id).data('dataView');
	var grid = $('#'+obj.id).data('grid');
	
	if(obj.rows_org !=null ){
		copyArrObjs(obj.rows,obj.rows_org);
	}
	
	dataView.beginUpdate();
	dataView.setItems(obj.rows,'grid_idx');
	dataView.setFilter(filter);
	dataView.endUpdate();
	
	dataView.reSort();
	grid.invalidate();
	
}

function setGridRow(obj,rowIdx,row){
	var dataView = $('#'+obj.id).data('dataView');
	var item = dataView.getItem(rowIdx);
	
	dataView.updateItem(item['grid_idx'],row);
	
	setCellValueRowEnd(obj,rowIdx);
}
function setCellValue(obj,rowIdx,cellId,v){
	var dataView = $('#'+obj.id).data('dataView');
	var item = dataView.getItem(rowIdx);
	item[cellId]=v;
	
	dataView.updateItem(item['grid_idx'],item);
}
function setCellValueRowEnd(obj,rowIdx){
	var grid = $('#'+obj.id).data('grid');
	
	grid.invalidateRow(rowIdx);
	grid.render();
}
function setCellValueRowsEnd(obj){
	var grid = $('#'+obj.id).data('grid');
	
	grid.invalidateAllRows();
	grid.render();
}
function getGridRowIdx(obj,grid_idx){
	var dataView = $('#'+obj.id).data('dataView');
	return dataView.getIdxById(grid_idx);
}
function getCellValueGridIdx(obj,grid_idx,cellId){
	var v = getCellValueOrg(obj,getGridRowIdx(obj,grid_idx),cellId);
	if(v==null) v='';
	v = $('<p>'+v+'</p>').text();
	return v;
}
function getCellValue(obj,rowIdx,cellId){
	var v = getCellValueOrg(obj,rowIdx,cellId);
	if(v==null) v='';
	v = $('<p>'+v+'</p>').text();
	return v;
}
function getCellValueOrg(obj,rowIdx,cellId){
	var dataView = $('#'+obj.id).data('dataView');
	var item = dataView.getItem(rowIdx);
	var v = item[cellId];
	return v;
}
function addGridRow(obj,row){
	var dataView = $('#'+obj.id).data('dataView');
	var grid = $('#'+obj.id).data('grid');
	
	dataView.addItem(row);
	
	grid.invalidateRow(dataView.getLength()-1);
	grid.updateRowCount();
	grid.render();
}
function delGridRow(obj,rowIdx){
	var dataView = $('#'+obj.id).data('dataView');
	var grid = $('#'+obj.id).data('grid');
	
	dataView.deleteItem(getCellValue(obj,rowIdx,'grid_idx'));
	
	grid.invalidate();
	clearGridSelected(obj);
}
function delGridRowGridIdx(obj,grid_idx){
	var dataView = $('#'+obj.id).data('dataView');
	var grid = $('#'+obj.id).data('grid');
	
	dataView.deleteItem(grid_idx);
	
	grid.invalidate();
	clearGridSelected(obj);
}
function delGridRowNoInv(obj,rowIdx){
	var dataView = $('#'+obj.id).data('dataView');
	var grid = $('#'+obj.id).data('grid');
	
	dataView.deleteItem(getCellValue(obj,rowIdx,'grid_idx'));
	
	grid.updateRowCount();
	grid.invalidateRowDel(rowIdx);
	grid.render();
}
function delGridRowNoInvGridIdx(obj,grid_idx){
	var dataView = $('#'+obj.id).data('dataView');
	var grid = $('#'+obj.id).data('grid');
	
	var rowIdx = dataView.getIdxById(grid_idx);
	
	dataView.deleteItem(grid_idx);
	
	grid.updateRowCount();
	grid.invalidateRowDel(rowIdx);
	grid.render();
}

function setGridColNm(obj, col_id, nm){
	var grid = $('#'+obj.id).data('grid');
	grid.updateColumnHeader(col_id,nm);
}

function sortGrid(obj,idx,asc){
	var dataView = $('#'+obj.id).data('dataView');
	var grid = $('#'+obj.id).data('grid');
	
	dataView.fastSort(idx,asc);
	
	grid.invalidateAllRows();
	grid.render();
}

function clearGridSelected(obj){
	var grid = $('#'+obj.id).data('grid');
	
	grid.setSelectedRows([]);
    grid.resetActiveCell();
    
    if(obj.selectedIdx!=null) obj.selectedIdx = -1;
}

function viewGrid_1(obj,wrap,opt,auto){
	var options = {
		editable:false
		,autoEdit: false
		,enableCellNavigation:true
		,enableColumnReorder: false
		,explicitInitialization: true
		,enableTextSelectionOnCells:true
		,multiSelect:true
	};
	
	if(opt!=null) $.extend( true, options, opt );
	
	var dataView = new Slick.Data.DataView({ inlineFilters: true });
	var grid = new Slick.Grid("#"+obj.id, dataView, obj.colModel, options);
	grid.setSelectionModel(new Slick.RowSelectionModel());
	grid.registerPlugin(new Slick.AutoTooltips({enableForHeaderCells:true}));
	if(auto != '' && auto != null) {
		grid.registerPlugin(new Slick.AutoColumnSize());
	}
	
	grid.onKeyDown.subscribe(function (e, args) {
		if(e.which == 67 && e.ctrlKey){
			if( getDocumentTextSelection() == '' ){
				gridCopy(obj);
			}
		}
	});
	
	//dataView.onRowCountChanged.subscribe(function (e, args) {
	//grid.updateRowCount();
	//grid.render();
	//});
	//dataView.onRowsChanged.subscribe(function (e, args) {
	//	grid.invalidateRows(args.rows);
	//	grid.render();
	//});
	grid.onSort.subscribe(function (e, args) {
		//sortGrid(obj,args.sortCol.field,args.sortAsc);
		if(obj.sortOff!=null && obj.sortOff=='Y') return false;
		dataView.sort(
				function(a,b){
					var x = a[args.sortCol.field]+'';
					var y = b[args.sortCol.field]+'';
					
					x = x.replace(/,/g,'');
					y = y.replace(/,/g,'');
					
					x=(!isNaN(x)&&!isNaN(y))?parseFloat(x+'.0'):x;
					y=(!isNaN(x)&&!isNaN(y))?parseFloat(y+'.0'):y;
					
					return(x==y)?0:(x>y)?1:-1;
				}
				,args.sortAsc);
		grid.invalidateAllRows();
		grid.render();
		clearGridSelected(obj);
	});
	
	initGridCustom(grid,obj);
	grid.init();
	$('#'+obj.id).data('gridObj',obj);
	$('#'+obj.id).data('grid',grid);
	
	$('#'+obj.id).data('dataView',dataView);
	setGridRows(obj);
	
	var resizeGrid = function(){
		resizeGrid_1(obj,wrap);
	};
	if(wrap!=null){
		$(window).unbind('resizestop',resizeGrid).bind('resizestop',resizeGrid);
		resizeGrid.call();
	}
	
	$('#'+obj.id).unbind('mousedown').bind('mousedown',function(e){
		if (e.ctrlKey || e.shiftKey) {
			var o = $(this);
			o.bind('selectstart',function(e){
				e.preventDefault();
			});
			setTimeout(function(){o.unbind('selectstart');},250);
		}
	});
	
	//console.log($('#'+obj.id).html());
}

function viewGridChk_1(obj,wrap,opt,auto){
	var options = {
		editable:false
		,autoEdit: false
		,enableCellNavigation:true
		,enableColumnReorder: false
		,explicitInitialization: true
		,enableTextSelectionOnCells:true
		,multiSelect:true
	};
	
	if(opt!=null) $.extend( false, options, opt );
	
	var checkboxSelector = new Slick.CheckboxSelectColumn({
		cssClass: "cellCenter"
	});
	obj.colModel.unshift(checkboxSelector.getColumnDefinition());
	
	var dataView = new Slick.Data.DataView({ inlineFilters: true });
	var grid = new Slick.Grid("#"+obj.id, dataView, obj.colModel, options);
	grid.setSelectionModel(new Slick.RowSelectionModel({selectActiveRow: false}));
	grid.registerPlugin(new Slick.AutoTooltips({enableForHeaderCells:true}));
	grid.registerPlugin(checkboxSelector);
	
	if(auto != '' && auto != null) {
		grid.registerPlugin(new Slick.AutoColumnSize());
	} 
	
	grid.onKeyDown.subscribe(function (e, args) {
		if(e.which == 67 && e.ctrlKey){
			if( getDocumentTextSelection() == '' ){
				gridCopy(obj);
			}
		}
	});
	
	//dataView.onRowCountChanged.subscribe(function (e, args) {
	//	grid.updateRowCount();
	//	grid.render();
	//});
	//dataView.onRowsChanged.subscribe(function (e, args) {
	//	grid.invalidateRows(args.rows);
	//	grid.render();
	//});
	grid.onSort.subscribe(function (e, args) {
		//sortGrid(obj,args.sortCol.field,args.sortAsc);
		if(obj.sortOff!=null && obj.sortOff=='Y') return false;
		dataView.sort(
				function(a,b){
					var x = a[args.sortCol.field]+'';
					var y = b[args.sortCol.field]+'';
					
					x = x.replace(/,/g,'');
					y = y.replace(/,/g,'');
					
					x=(!isNaN(x)&&!isNaN(y))?parseFloat(x+'.0'):x;
					y=(!isNaN(x)&&!isNaN(y))?parseFloat(y+'.0'):y;
					
					return(x==y)?0:(x>y)?1:-1;
				}
				,args.sortAsc);
		grid.invalidateAllRows();
		grid.render();
		clearGridSelected(obj);
	});
	
	initGridCustom(grid,obj);
	grid.init();
	$('#'+obj.id).data('gridObj',obj);
	$('#'+obj.id).data('grid',grid);
	
	$('#'+obj.id).data('dataView',dataView);
	setGridRows(obj);
		
	var resizeGrid = function(){
		resizeGrid_1(obj,wrap);
	};
	if(wrap!=null){
		$(window).unbind('resizestop',resizeGrid).bind('resizestop',resizeGrid);
		resizeGrid.call();
	}
	
	$('#'+obj.id).unbind('mousedown').bind('mousedown',function(e){
		if (e.ctrlKey || e.shiftKey) {
			var o = $(this);
			o.bind('selectstart',function(e){
				e.preventDefault();
			});
			setTimeout(function(){o.unbind('selectstart');},250);
		}
	});
	
	
	//console.log($('#'+obj.id).html());	
}

function resizeGrid_1(obj,wrap){
	try{
		var hid = $('#'+obj.id).data('hid');
		if(hid!=null && hid=='Y') return false;
		
		var grid = $('#'+obj.id).data('grid');
		
		$('#'+obj.id).width(0).height(0).css({"visibility":"hidden"});
		setTimeout(function(){
			try{
				$('#'+obj.id).width($('#'+wrap).width()-2).height($('#'+wrap).height()).css({"visibility":"visible"});
				grid.resizeCanvas();
			}catch(e){}
			if($('#'+obj.id).height()<20){
				setTimeout(function(){
					try{
						$('#'+obj.id).width($('#'+wrap).width()-2).height($('#'+wrap).height()).css({"visibility":"visible"});
						grid.resizeCanvas();
					}catch(e){}
				}, 400);
			}
		}, 600);
	
	}catch(e){}
}

function initIme(){
	$(".ime_disabled").unbind('keyup').keyup(function(e){
		var start = this.selectionStart;
        var end = this.selectionEnd;
        
		if(this.value!=getOnlyEng(this.value)) this.value = getOnlyEng(this.value);
		
		this.setSelectionRange(start, end);
	}).unbind('focusout').focusout(function(e){
		if(this.value!=getOnlyEng(this.value)) this.value = getOnlyEng(this.value);
	});
	$(".ime_disabled_u").unbind('keyup').keyup(function(e){
		var start = this.selectionStart;
        var end = this.selectionEnd;
		
		if(this.value!=getOnlyEng(this.value)) this.value = getOnlyEng(this.value);
		this.value = this.value.toUpperCase();
		
		this.setSelectionRange(start, end);
	}).unbind('focusout').focusout(function(e){
		if(this.value!=getOnlyEng(this.value)) this.value = getOnlyEng(this.value);
		this.value = this.value.toUpperCase();
	});
	$(".ime_disabled_num").unbind('keyup').keyup(function(e){
		var start = this.selectionStart;
        var end = this.selectionEnd;
		
		if(this.value!=getOnlyNum(this.value)) this.value = getOnlyNum(this.value);
		
		this.setSelectionRange(start, end);
	}).unbind('focusout').focusout(function(e){
		if(this.value!=getOnlyNum(this.value)) this.value = getOnlyNum(this.value);
	});
	$(".ime_readonly,.input_readonly").attr("readonly",true).unbind('keydown').keydown(function(e){
		if(e.keyCode==8) e.preventDefault();
	});
	
	$('select[readonly] option:not(:selected)').attr('disabled',true);
}

function goInitPage(cPath,layout_gb){
	postHref(cPath+'/works.do?c=c00&layout_gb='+layout_gb,'_self');
}

function copyArrObjs(arr, _arr){
	_arr.length = 0;
	for(var i=0;i<arr.length;i++){
		_arr.push($.extend(true,{},arr[i]));
	}
}

function gridCopy(obj){
	
	var clipText = "";
	
	var grid = $('#'+obj.id).data('grid');
	
	var aSelRow = new Array;
	aSelRow = grid.getSelectedRows();
	
	if(aSelRow.length==0) return false;
	
	try{viewProgBar(true);}catch(e){}
	setTimeout(function(){
	
	var aColModel = new Array;
	aColModel = grid.getColumns();
	
	for (var i = 0; i < aSelRow.length; i++) {
		
		if(clipText!='') clipText += "\r\n";
		
		var rowText = '';
		for (var j = 0; j < aColModel.length; j++) {
			
			if(aColModel[j].id == '_checkbox_selector' ) continue;
			if(aColModel[j].cssClass !=null && aColModel[j].cssClass.indexOf('cellHid') > -1 ) continue;
			
			if(rowText!='') rowText += "\t";
			rowText += getCellValue(obj,aSelRow[i],aColModel[j].id);
			
		}
		clipText += rowText;
	}
	
	if (window.clipboardData) {
		window.clipboardData.clearData("Text");
		window.clipboardData.setData("Text", clipText);
	}else{
		window.prompt("Copy to clipboard: Ctrl+C, Enter",clipText);
	}
	
	try{viewProgBar(false);}catch(e){}
	},250);
}

$.fn.insertAtCaret = function(myValue) {
	return this.each(function() {
		var me = this;
		if (document.selection) { // IE
			me.focus();
			sel = document.selection.createRange();
			sel.text = myValue;
			me.focus();
		} else if (me.selectionStart || me.selectionStart == '0') { // Real browsers
			var startPos = me.selectionStart, endPos = me.selectionEnd, scrollTop = me.scrollTop;
			me.value = me.value.substring(0, startPos) + myValue + me.value.substring(endPos, me.value.length);
			me.focus();
			me.selectionStart = startPos + myValue.length;
			me.selectionEnd = startPos + myValue.length;
			me.scrollTop = scrollTop;
		} else {
			me.value += myValue;
			me.focus();
		}
	});
};


function popDocView(gb,sContextPath,doc_cd,ss_user_cd,confirm_yn){
	
	var url = sContextPath+'/common.do?c=cData&itemGb=docDetail&s_doc_cd='+doc_cd;
	
	var xhr = new XHRHandler( url, null
			,function(){
				var xmlDoc = this.req.responseXML;
				if(xmlDoc==null){
					try{viewProgBar(false);}catch(e){}
					//alert('접속에러');
					return false;
				}
				if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
					goCommonError(sContextPath,'_self',$(xmlDoc).find('msg_code').text());
					return false;
				}
				$(xmlDoc).find('doc').each(function() {
					
					var doc_cd 				= '';
					var doc_title 			= '';
					var doc_content 		= '';					
					var doc_gb 				= '';
					var doc_gb_nm 			= '';					
					var doc_etc_1 			= '';
					var doc_etc_2 			= '';
					var doc_etc_3 			= '';
					var doc_etc_3_nm 		= '';
					var doc_etc_4 			= '';					
					var doc_user_cd 		= '';
					var doc_user_nm 		= '';
					var doc_dept_nm 		= '';
					var doc_duty_nm 		= '';					
					var doc_state 			= '';
					var doc_state_nm 		= '';
					var report_date 		= '';					
					var cur_approval_order 	= '';
					var recevie_cd 			= '';
					var trans_gb 			= '';
					var file_read 			= '';
					var send_def_dir		= '';
					var send_cd				= '';
					
					var items	= $(this).find('items');					
					var rowsObj = new Array();
					
					if(items.attr('cnt')=='0'){
					}else{
						
						items.find('item').each(function(i) {
							
							doc_cd 				= $(this).find('doc_cd').text();
							doc_title 			= $(this).find('doc_title').text();
							doc_content 		= $(this).find('doc_content').text();							
							doc_gb 				= $(this).find('doc_gb').text();
							doc_gb_nm 			= $(this).find('doc_gb_nm').text();							
							doc_etc_1 			= $(this).find('doc_etc_1').text();
							doc_etc_2 			= $(this).find('doc_etc_2').text();
							doc_etc_3 			= $(this).find('doc_etc_3').text();
							doc_etc_3_nm 		= $(this).find('doc_etc_3_nm').text();
							doc_etc_4 			= $(this).find('doc_etc_4').text();							
							doc_user_cd 		= $(this).find('doc_user_cd').text();
							doc_user_nm 		= $(this).find('doc_user_nm').text();
							doc_dept_nm 		= $(this).find('doc_dept_nm').text();
							doc_duty_nm 		= $(this).find('doc_duty_nm').text();							
							doc_state 			= $(this).find('doc_state').text();
							doc_state_nm 		= $(this).find('doc_state_nm').text();
							report_date	 		= $(this).find('report_date').text();							
							cur_approval_order 	= $(this).find('cur_approval_order').text();
							recevie_cd 			= $(this).find('recevie_cd').text();
							trans_gb 			= $(this).find('trans_gb').text();
							file_read			= $(this).find('file_read').text();
							send_def_dir		= $(this).find('send_def_dir').text();
							send_cd				= $(this).find('send_cd').text();
						});
					}
					
					var sHtml="<div id='dl_tmp' style='overflow:hidden;display:none;padding:0;'>";
					sHtml+="<form id='f_app' name='f_app' method='post' onsubmit='return false;'>";
					sHtml+="<input type='hidden' name='gb' value='"+gb+"' />";
					sHtml+="<input type='hidden' id='doc_cd' 					name='doc_cd' />";
					sHtml+="<input type='hidden' id='approval_seq' 				name='approval_seq' />";
					sHtml+="<input type='hidden' id='approval_state' 			name='approval_state' />";
					sHtml+="<input type='hidden' id='doc_gb' 					name='doc_gb' value='"+doc_gb+"' />";
					sHtml+="<input type='hidden' id='checkShellContents_result' name='checkShellContents_result' />";
					sHtml+="<input type='hidden' id='checkFileDetect_cnt' 		name='checkFileDetect_cnt' />";
					sHtml+="<input type='hidden' id='user_fb_cmd' 				name='user_fb_cmd' />";
					sHtml+="<input type='hidden' id='group_fb_cmd' 				name='group_fb_cmd' />";
					sHtml+="<input type='hidden' id='doc_etc_3_nm' 				name='doc_etc_3_nm'	value='"+doc_etc_3_nm+"' />";
					sHtml+="<input type='hidden' id='doc_title' 				name='doc_title'	value='"+doc_title+"' />";
					sHtml+="<input type='hidden' id='doc_user_nm' 				name='doc_user_nm'	value='"+doc_user_nm+"' />";
					
					sHtml+="<table style='width:100%;height:585px;border:none;'><tr><td style='vertical-align:top;height:100%;width:65%;' >";
					
					sHtml+="<table style='width:100%;height:100%;border:none;'><tr style='height:10px;'><td style='vertical-align:top;'><h4  class='ui-widget-header ui-corner-all'  ><div class='title_area'><span style='float:left;' >";
					if(doc_gb=='11'||doc_gb=='12'||doc_gb=='13'||doc_gb=='21'||doc_gb=='31'){
						sHtml+="의뢰서 ["+report_date+"]";
					}else if (doc_gb == "51"){
						sHtml+=doc_gb_nm +"["+report_date+"]";
					}else{
						sHtml+="요청서 ["+report_date+"]";
					}
					sHtml+="</span><span style='float:right;margin:3px 5px 0px 0px;'>"+doc_etc_3_nm+"</span></div><div style='clear:both;' /></h4></td></tr>";
					sHtml+="<tr><td id='ly_g_tmp1' style='vertical-align:top;' >";
					sHtml+="<div id='g_tmp1' class='ui-widget-header ui-corner-all' ></div>";
					sHtml+="</td></tr>";
					sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
					sHtml+="<div align='right' class='btn_area_s' >";
					
					if (doc_gb!='51') {
						sHtml+="<span id='btn_job_view' style='float:left;' >작업보기</span>";	
					}
					if (doc_gb=='01'||doc_gb=='03'||doc_gb=='11'||doc_gb=='31') {  
						sHtml+="&nbsp"; 
						sHtml+="<span id='btn_job_graph' style='float:left; margin-left:4px;' >작업그래프</span>"; 
					} 
					
					sHtml+="<span id='btn_del' style='display:none;'>삭제</span>";
					
					if(doc_user_cd==ss_user_cd && doc_state == '01') sHtml+="<span id='btn_cancel' style='display:none;'>결재취소</span>";
					
					sHtml+="</div>";
					sHtml+="</h5></td></tr></table>";
					
					sHtml+="</td><td style='vertical-align:top;width:2px;height:100%;' ></td><td style='vertical-align:top;height:100%;width:35%;' >";
					
					sHtml+="<table style='width:100%;height:100%;border:none;'><tr style='height:10px;'><td style='vertical-align:top;'><h4  class='ui-widget-header ui-corner-all'  ><div id='t_g_tmp2' class='title_area' >";
					sHtml+="<span style='float:left;' >[결재]["+doc_state_nm+"]</span>";
					//sHtml+="<span id='btn_sms' style='float:right;' >SMS 통보</span>";
					sHtml+="</div></h4></td></tr>";
					sHtml+="<tr><td id='ly_g_tmp2' style='vertical-align:top;' >";
					sHtml+="<div id='g_tmp2' class='ui-widget-header ui-corner-all' ></div>";
					sHtml+="</td></tr>";
					sHtml+="<tr style='height:10px;'><td style='vertical-align:top;'><h5 class='ui-widget-header ui-corner-all' >";
					sHtml+="<div align='right' class='btn_area_s' >";
					sHtml+="<div style='padding:5px 0px 0px 0px;float:left'>";
					sHtml+="<input type='text' id='approval_comment' name='approval_comment' style='width:200px;display:none;' >";
					sHtml+="</div>";
					sHtml+="<span id='btn_approval_02' style='display:none; margin:2px;' >승인</span>";
					sHtml+="<span id='btn_approval_03' style='display:none;'margin:2px;' >보류</span>"; 
					sHtml+="<span id='btn_approval_04' style='display:none; margin:2px;' >반려</span>";  
					sHtml+="<span id='btn_approval_05' style='display:none; margin:2px;' >전결</span>";
					sHtml+="<span id='btn_approval_98' style='display:none; margin:2px;' >후결</span>";
					sHtml+="</div>";
					sHtml+="</h5></td></tr></table>";
					
					sHtml+="</td></tr></table>";
					
					sHtml+="</form>";
					
					// 파일전송 관련 요청서의 우클릭 파일조회 버튼 추가
					if(file_read == 'Y'){
						sHtml+="<ul id='ly_ContextMenu_files' style='position:absolute;z-index:2999;display:none;'>";
						sHtml+="<li id='contextMenu_files_01' ><a href='#'>파일조회(범위지정)</a></li>";
						sHtml+="<li id='contextMenu_files_02' ><a href='#'>파일조회(끝부터)</a></li>";
						sHtml+="</ul>";
					}
					sHtml+="</div>";
					
					$('#dl_tmp').remove();
					$('body').append(sHtml);
					
					$('#doc_cd').val(doc_cd);
					
					var headerObj = new Array();
					var hTmp1 = "";
					var hTmp2 = "";
					hTmp1 += "<div class='cellTitle_1' >문서번호</div>";
					hTmp2 += "<div class='cellContent_1' >"+doc_cd+"</div>";
					hTmp1 += "<div class='cellTitle_1' >기안자</div>";
					hTmp2 += "<div class='cellContent_1' >["+doc_dept_nm+"]["+doc_duty_nm+"] "+doc_user_nm+"</div>";
					hTmp1 += "<div class='cellTitle_1' >제 목</div>";
					hTmp2 += "<div class='cellContent_1'>"+doc_title+"</div>";
					hTmp1 += "<div class='cellTitle_1' style='height:160px;'>내 용</div>";
					hTmp2 += "<div class='cellContent_1' style='height:160px;'><div class='gridInput_area' ><textarea id='doc_content' class='ime_readonly' wrap='off' style='width:100%;height:155px;'></textarea></div></div>";
					if(doc_gb=='11'){
						hTmp1 += "<div class='cellTitle_1' >기준일</div>";
						hTmp2 += "<div class='cellContent_1' >"+doc_etc_1+" ( Hold : "+doc_etc_2+" )</div>";
						hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
						hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
					}else if(doc_gb=='12'||doc_gb=='13'){
						hTmp1 += "<div class='cellTitle_1' >기준일</div>";
						hTmp2 += "<div class='cellContent_1' >"+doc_etc_1+"</div>";
						hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
						hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
					}else if(doc_gb=='21'){
						hTmp1 += "<div class='cellTitle_1' >기준일</div>";
						hTmp2 += "<div class='cellContent_1' >"+doc_etc_1+" ( Act : "+doc_etc_2+" )</div>";
						hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
						hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
					}else if(doc_gb=='31'){
						hTmp1 += "<div class='cellTitle_1' >기준일</div>";
						hTmp2 += "<div class='cellContent_1' >"+doc_etc_1+"</div>";
						hTmp1 += "<div class='cellTitle_1' style='height:210px;'>업무</div>";
						hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
					}else if(doc_gb=='51'){

						if ( trans_gb == '00' || trans_gb == '01' ) {
							hTmp1 += "<div class='cellTitle_1' >서버명</div>";
							hTmp2 += "<div class='cellContent_1' >"+recevie_cd+"</div>";
						}
						
						hTmp1 += "<div class='cellTitle_1' style='height:210px;'>파일</div>";
						hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
					}else{
						hTmp1 += "<div class='cellTitle_1' style='height:210px;'>작업</div>";
						hTmp2 += "<div class='cellContent_1'style='height:210px;' id='ly_g_jobs'  ><div id='g_jobs' class='ui-widget-header ui-corner-all' ></div></div>";
					}
					headerObj.push({name:hTmp1,id_s:'c_1',id_e:'c_1'});
					headerObj.push({name:hTmp2,id_s:'c_2',id_e:'c_2'});
					var gridObj_s = {
						id : "g_tmp1"
						,colModel:[
					  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구 분',width:95,minWidth:95,headerCssClass:'cellCenter',cssClass:'cellCenter'}
							,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내 용',width:720,minWidth:720,headerCssClass:'cellCenter',cssClass:'cellLeft'}
						   	
					   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   	]
						,rows:[]
						,headerRowHeight:500
						,colspan:headerObj
						,vscroll:false
					};
					
//					viewGrid_1(gridObj_s,'ly_'+gridObj_s.id,{enableColumnReorder:true},'AUTO');
					viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
					
					$('#doc_content').val(toHtmlV(doc_content));
					initIme();
					
					var gridObj_s_2 = {
						id : "g_tmp2"
						,colModel:[
							{formatter:gridCellNoneFormatter,field:'row_num',id:'row_num',name:'순서',width:40,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					   		,{formatter:gridCellNoneFormatter,field:'approval_gb_nm',id:'approval_gb_nm',name:'결재구분',width:65,headerCssClass:'cellCenter',cssClass:'cellCenter'}
					   		,{formatter:gridCellNoneFormatter,field:'approval_user_nm',id:'approval_user_nm',name:'결재자',width:160,headerCssClass:'cellCenter',cssClass:'cellLeft'}
							,{formatter:gridCellNoneFormatter,field:'approval_info',id:'approval_info',name:'결 재',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
							,{formatter:gridCellNoneFormatter,field:'approval_order',id:'approval_order',name:'approval_order',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							,{formatter:gridCellNoneFormatter,field:'approval_seq',id:'approval_seq',name:'approval_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
					   	]
						,rows:[]
						,rowHeight:45
					};
					
					viewGrid_1(gridObj_s_2,'ly_'+gridObj_s_2.id,{enableColumnReorder:true},'AUTO');
					
					// 파일전송일 경우 하단의 작업 목록 그리드 대신 파일 목록 그리드 조회
					if (doc_gb == '51') {
						
						if (trans_gb == '01'){
							var gridObj_s_3 = {
								id : "g_jobs"
								,colModel:[
	    
									{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:40,minWidth:40,headerCssClass:'cellCenter',cssClass:'cellCenter'}
							   		,{formatter:gridCellNoneFormatter,field:'source_svr',id:'source_svr',name:'시작서버명',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:'receive_svr',id:'receive_svr',name:'도착서버명',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:'recevie_dir',id:'recevie_dir',name:'위치',width:190,minWidth:190,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:'file_nm',id:'file_nm',name:'파일명',width:140,minWidth:140,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:'file_result',id:'file_result',name:'결과',width:40,minWidth:40,headerCssClass:'cellCenter',cssClass:'cellCenter'}
							   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'file_seq',id:'file_seq',name:'file_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'recevie_cd',id:'recevie_cd',name:'recevie_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'send_def_dir',id:'send_def_dir',name:'send_def_dir',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'send_cd',id:'send_cd',name:'send_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   	]
								,rows:[]
								,grid_idx:0
							};
						}else if(trans_gb == '00'){
							var gridObj_s_3 = {
								id : "g_jobs"
								,colModel:[
	    
									{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:40,minWidth:40,headerCssClass:'cellCenter',cssClass:'cellCenter'}
							   		,{formatter:gridCellNoneFormatter,field:'user_id',id:'user_id',name:'PC(사번)',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:'receive_svr',id:'receive_svr',name:'도착서버명',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:'recevie_dir',id:'recevie_dir',name:'위치',width:190,minWidth:190,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:'file_nm',id:'file_nm',name:'파일명',width:140,minWidth:140,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:'file_result',id:'file_result',name:'결과',width:40,minWidth:40,headerCssClass:'cellCenter',cssClass:'cellCenter'}
							   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'file_seq',id:'file_seq',name:'file_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'recevie_cd',id:'recevie_cd',name:'recevie_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'send_def_dir',id:'send_def_dir',name:'send_def_dir',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'send_cd',id:'send_cd',name:'send_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   	]
								,rows:[]
								,grid_idx:0
							};
						}else if(trans_gb == '03'){
							var gridObj_s_3 = {
								id : "g_jobs"
								,colModel:[
	    
									{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:40,minWidth:40,headerCssClass:'cellCenter',cssClass:'cellCenter'}
							   		,{formatter:gridCellNoneFormatter,field:'source_svr',id:'source_svr',name:'시작서버명',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:'user_id',id:'user_id',name:'PC(사번)',width:100,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:'recevie_dir',id:'recevie_dir',name:'위치',width:190,minWidth:190,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:'file_nm',id:'file_nm',name:'파일명',width:140,minWidth:140,headerCssClass:'cellCenter',cssClass:'cellLeft'}
									,{formatter:gridCellNoneFormatter,field:'file_result',id:'file_result',name:'결과',width:40,minWidth:40,headerCssClass:'cellCenter',cssClass:'cellCenter'}
							   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'file_seq',id:'file_seq',name:'file_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'recevie_cd',id:'recevie_cd',name:'recevie_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'send_def_dir',id:'send_def_dir',name:'send_def_dir',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   		,{formatter:gridCellNoneFormatter,field:'send_cd',id:'send_cd',name:'send_cd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
							   	]
								,rows:[]
								,grid_idx:0
							};
						}
						
					} else {
					
						var gridObj_s_3 = {
							id : "g_jobs"
							,colModel:[ 
								{formatter:gridCellRowNumFormatter,field:'row_num',id:'row_num',name:'순번',width:50,minWidth:50,minheaderCssClass:'cellCenter',cssClass:'cellCenter'}  
								,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work':'job_id',id:(doc_gb=='31')?'job_work':'job_id',name:(doc_gb=='31')?'업무코드':'작업ID',width:140,minWidth:140,headerCssClass:'cellCenter',cssClass:'cellLeft'}
								,{formatter:gridCellNoneFormatter,field:(doc_gb=='31')?'job_work_nm':'job_nm',id:(doc_gb=='31')?'job_work_nm':'job_nm',name:(doc_gb=='31')?'업무명':'작업명',width:220,minWidth:220,headerCssClass:'cellCenter',cssClass:'cellLeft'}
						   		
						   		,{formatter:gridCellNoneFormatter,field:'cmd_node',id:'cmd_node',name:'작업서버',width:100,minWidth:100,headerCssClass:(doc_gb=='31')?'cellHid':'cellCenter',cssClass:(doc_gb=='31')?'cellHid':'cellLeft'}
						   		,{formatter:gridCellNoneFormatter,field:'cmd_owner',id:'cmd_owner',name:'실행계정',width:100,minWidth:100,headerCssClass:(doc_gb=='31')?'cellHid':'cellCenter',cssClass:(doc_gb=='31')?'cellHid':'cellLeft'}
					   			,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'실행명령어',width:200,minWidth:200,headerCssClass:(doc_gb=='31')?'cellHid':'cellCenter',cssClass:(doc_gb=='31')?'cellHid':'cellLeft'}
						   		
						   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
						   		,{formatter:gridCellNoneFormatter,field:'ver_seq',id:'ver_seq',name:'ver_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
						   		
						   		,{formatter:gridCellNoneFormatter,field:'job_kind',id:'job_kind',name:'job_kind',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
						   		,{formatter:gridCellNoneFormatter,field:'svr_grp',id:'svr_grp',name:'svr_grp',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
						   		
						   		,{formatter:gridCellNoneFormatter,field:'order_ymd',id:'order_ymd',name:'order_ymd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
						   		,{formatter:gridCellNoneFormatter,field:'log_seq',id:'log_seq',name:'log_seq',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
						   		
						   		,{formatter:gridCellNoneFormatter,field:'order_id',id:'order_id',name:'order_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
						   		,{formatter:gridCellNoneFormatter,field:'discription',id:'discription',name:'discription',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
						   		,{formatter:gridCellNoneFormatter,field:'sched_table',id:'sched_table',name:'sched_table',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
						   		
						   		,{formatter:gridCellNoneFormatter,field:'cmd',id:'cmd',name:'cmd',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
						   		
						   	]
							,rows:[]
							,grid_idx:0
						};
					}
						
					viewGrid_1(gridObj_s_3,'ly_'+gridObj_s_3.id,{enableColumnReorder:true},'AUTO');
					
					// 파일전송 우클릭 시 파일 조회 버튼 다른 곳을 누르면 숨기도록 처리
					$( document ).click(function(e){
						$('#ly_ContextMenu_files').hide();
					}).contextmenu(function(e){
					});
					
					if (doc_gb == '31') {
						$('#'+gridObj_s_3.id).data('grid').onDblClick.subscribe(function (e, args) {
							
							e.preventDefault();
							
							var grid = $('#'+gridObj_s_3.id).data('grid');
							var cell = grid.getCellFromEvent(e);
							
							var job_kind = getCellValue(gridObj_s_3,cell.row,'job_kind');
							var job_work = getCellValue(gridObj_s_3,cell.row,'job_work');
							var svr_grp = getCellValue(gridObj_s_3,cell.row,'svr_grp');
							
							top.popDefJobGraph(
									job_kind
									,job_work
									,''
									,''
									,svr_grp
									,''
									,''
									,'list_del'
									,'Y'
									);
						});
					}
					
					// 파일전송 우클릭 시 파일 조회 버튼 추가
					if (doc_gb == '51' && file_read == 'Y') {
						$('#'+gridObj_s_3.id).data('grid').onContextMenu.subscribe(function (e) {
							e.preventDefault();
							
							var grid 			= $('#'+gridObj_s_3.id).data('grid');
							var cell 			= grid.getCellFromEvent(e);
							var gridArray 		= [];
							var file_nm 		= getCellValue(gridObj_s_3,cell.row,'file_nm');
							var file_seq 		= getCellValue(gridObj_s_3,cell.row,'file_seq');
							var ser_dir 		= getCellValue(gridObj_s_3,cell.row,'recevie_dir');
							var host 			= getCellValue(gridObj_s_3,cell.row,'recevie_cd');
							var send_def_dir 	= getCellValue(gridObj_s_3,cell.row,'send_def_dir');
							var send_cd 		= getCellValue(gridObj_s_3,cell.row,'send_cd');
							
							var aSelRow = new Array;
							aSelRow = $('#'+gridObj_s_3.id).data('grid').getSelectedRows();
							
							if( aSelRow.length>0){
//								if(file_type == "디렉토리"){
//									$('#contextMenu_files_01, #contextMenu_files_02').addClass('ui-state-disabled').unbind('click');
//								}else{
									$('#contextMenu_files_01').removeClass('ui-state-disabled').unbind('click').click(function(){
										var tail = "fail";
										top.popAttachSerTransfer_svr(doc_cd, file_seq, file_nm, ser_dir, host, tail, trans_gb, send_def_dir, send_cd);
									});
									
									$('#contextMenu_files_02').removeClass('ui-state-disabled').unbind('click').click(function(){
										var tail = "true";
										top.popAttachSerTransfer_svr(doc_cd, file_seq, file_nm, ser_dir, host, tail, trans_gb, send_def_dir, send_cd);
									});
//								}
							}else{
								$('#contextMenu_files_01, #contextMenu_files_02').addClass('ui-state-disabled').unbind('click');
							}
							
							$( "#ly_ContextMenu_files" ).menu().show().position({my: "left top",at: "center",of: e,collision: "fit" });
						});
					}else if(doc_gb == '51' && file_read == 'N'){
						$('#'+gridObj_s_3.id).data('grid').onContextMenu.subscribe(function (e) {
							e.preventDefault();
							alert('다운로드 허용 기간이 초과 되었습니다.');
						});
					}
					
					
						
					$( "#btn_sms" ).button().unbind('click').click(function(){
						top.popApprSmsList(doc_cd);
					});
					if(doc_gb=='31') $( "#btn_job_view" ).hide();
					$( "#btn_job_view" ).button().unbind('click').click(function(){
						
						$('#f_tmp',top.document).empty();
						$('#f_tmp',top.document).append("<textarea id='s_job_ids' name='s_job_ids' style='display:none;' />");
						$('#f_tmp',top.document).append("<textarea id='s_doc_etc_1' name='s_doc_etc_1' style='display:none;' />");
						
						var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
						if(len>0){
							
							var sTmp = '';
							for(var i=0;i<len;i++){
								sTmp += "\n"+getCellValue(gridObj_s_3,i,'job_id');	
							}
							$('#s_job_ids',top.document).val(sTmp);
							$('#s_doc_etc_1',top.document).val(doc_etc_1); 
							
							if(doc_gb=='41'){
								if(doc_etc_3=='CTM'){
									$('#f_tmp',top.document).empty();
									sTmp = '';
									
									$('#f_tmp',top.document).append("<textarea id='s_order_id_seqs' name='s_order_id_seqs' style='display:none;' />");
									
									for(var i=0;i<len;i++){
										sTmp += "\n"+getCellValue(gridObj_s_3,i,'order_id')+getCellValue(gridObj_s_3,i,'log_seq');	
									}
									$('#s_order_id_seqs',top.document).val(sTmp);
									
									$('#f_tmp',top.document).append("<input type='hidden' id='s_data_center' name='s_data_center' />");
									$('#s_data_center',top.document).val(doc_etc_4);
									
									top.popActJobErr(doc_etc_1);
								}else{
									$('#f_tmp',top.document).empty();
									sTmp = '';
									
									$('#f_tmp',top.document).append("<textarea id='s_job_id_seqs' name='s_job_id_seqs' style='display:none;' />");
									
									for(var i=0;i<len;i++){
										sTmp += "\n"+getCellValue(gridObj_s_3,i,'job_id')+getCellValue(gridObj_s_3,i,'log_seq');	
									}
									$('#s_job_id_seqs',top.document).val(sTmp);
									
									top.popActJobErr(doc_etc_1);
								}
								
								
							}else if(doc_gb=='21'){
								if(doc_etc_3=='CTM'){
									alert('개발중입니다.');
								}else{
									$('#f_tmp',top.document).append("<input type='hidden' id='s_order_ymd' name='s_order_ymd' style='display:none;' />");
									$('#s_order_ymd',top.document).val(doc_etc_1);
									top.popActJobM();
								}
								
							}else if(doc_gb=='03'||doc_gb=='13'){
								if(doc_etc_3=='CTM'){
									$('#f_tmp',top.document).append("<input type='hidden' id='s_doc_cd' name='s_doc_cd' />");
									$('#s_doc_cd',top.document).val(doc_cd);
									
									if(doc_gb=='13') top.popActJobM_ctm(doc_etc_3,doc_etc_3_nm,doc_etc_4);
									else top.popDefJobM_ctm(doc_etc_3,doc_etc_3_nm,doc_etc_4,'');
								}else{
									top.popDefJobMUdt('Y', doc_state, doc_cd); 
//									top.popDefJobMDocUdt(doc_cd,'N');
								}
								
							}else{
								if(doc_etc_3=='CTM'){
									if(doc_gb=='01'||doc_gb=='02'){
										$('#f_tmp',top.document).append("<input type='hidden' id='s_doc_cd' name='s_doc_cd' />");
										$('#s_doc_cd',top.document).val(doc_cd);
										top.popDefJobM_ctm(doc_etc_3,doc_etc_3_nm,doc_etc_4,'');
									}else{
										top.popDefJobV_ctm(doc_etc_3,doc_etc_3_nm,doc_etc_4);
									}
								}else{
									if(doc_gb=='11'){ 
										// 결재문서의(비정시수행의뢰) 작업보기 버튼 시에만 작업상태 표시 2021.09.28 이상훈
										$('#f_tmp',top.document).append("<input type='hidden' id='s_job_status' name='s_job_status' value='1'/>");
									}
									top.popDefJobM('','','','','','','Y');
								}
								
							}
							
						}
						
					});
					
					$( "#btn_job_graph" ).button().unbind('click').click(function(){
					
					//수행의뢰서(업무권한)  
					if(doc_gb=='31'){
						var aSelRow = new Array;
						aSelRow = $('#'+gridObj_s_3.id).data('grid').getSelectedRows();
						var length = $('#'+gridObj_s_3.id).data('dataView').getLength();
						if(aSelRow.length>1){
							alert('하나의 업무만 선택해주세요.');
							return false; 
						}else if((length > 1) && (aSelRow.length==0)){
							alert('업무를 선택해주세요.');
							return false;
						}else if(length == 1){
							var grid = $('#'+gridObj_s_3.id).data('grid');
							var job_kind = getCellValue(gridObj_s_3,0,'job_kind');
							var job_work = getCellValue(gridObj_s_3,0,'job_work');
							var svr_grp = getCellValue(gridObj_s_3,0,'svr_grp'); 
							
							top.popDefJobGraph(
									job_kind 
									,job_work
									,''   
									,''
									,svr_grp
									,'' 
									,doc_gb  
									,'list_del'
									,'Y'
							);
						}else if(aSelRow.length==1){
							for(var k=0; k<aSelRow.length; k++){
								var grid = $('#'+gridObj_s_3.id).data('grid');
								var job_kind = getCellValue(gridObj_s_3,aSelRow[k],'job_kind');
								var job_work = getCellValue(gridObj_s_3,aSelRow[k],'job_work');
								var svr_grp = getCellValue(gridObj_s_3,aSelRow[k],'svr_grp'); 
								
								top.popDefJobGraph(
										job_kind 
										,job_work
										,''   
										,''
										,svr_grp
										,'' 
										,doc_gb  
										,'list_del'
										,'Y'
								);
							}
						}
					}else if(doc_gb=='03'){
						var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
						if(len>0){
								var obj 	= $('#'+gridObj_s_3.id).data('gridObj');
								var grid 	= $('#'+gridObj_s_3.id).data('grid');
								 
								var job_kind = getCellValue(gridObj_s_3, 0,'job_kind');  
	 							var job_work = getCellValue(gridObj_s_3, 0,'job_work');
	 							var svr_grp = getCellValue(gridObj_s_3, 0,'svr_grp');
								
								var job_ids = '';
								for(let i = 0; i < grid.getDataLength(); i++) {
									var job_id = getCellValue(gridObj_s_3, i, 'job_id');
									if(job_ids != '') {
										job_ids += "\n"; 
									}
									job_ids += job_id;  
								}
								top.popDefJobGraphUdt(
										job_kind
										,job_work
										,''
										,''
										,svr_grp
										,job_ids
										,doc_gb
										,'list_del'
										,'Y'
										,doc_state
										,doc_cd
										);
							}
					}else{
						var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
						if(len>0){
								var obj 	= $('#'+gridObj_s_3.id).data('gridObj');
								var grid 	= $('#'+gridObj_s_3.id).data('grid');
								 
								var job_kind = getCellValue(gridObj_s_3, 0,'job_kind');  
	 							var job_work = getCellValue(gridObj_s_3, 0,'job_work');
	 							var svr_grp = getCellValue(gridObj_s_3, 0,'svr_grp');
								
								var job_ids = '';
								for(let i = 0; i < grid.getDataLength(); i++) {
									var job_id = getCellValue(gridObj_s_3, i, 'job_id');
									if(job_ids != '') {
										job_ids += "\n"; 
									}
									job_ids += job_id;  
								}
								 
								top.popDefJobGraph(
										job_kind
										,job_work
										,''
										,''
										,svr_grp
										,job_ids
										,doc_gb
										,'list_del'
										,'Y'
										);
							}
						} 
					});
					
					if(doc_gb=='02'||doc_gb=='12') doc_gb_nm = "<span style='color:red;'>"+doc_gb_nm+"</span>";
					else if(doc_gb=='03'||doc_gb=='13') doc_gb_nm = "<span style='color:blue;'>"+doc_gb_nm+"</span>";
					dlPop01('dl_tmp',doc_gb_nm,1300,600,false);
					
					if(doc_gb=='41'){
						if(doc_etc_3=='CTM') getDocJobErrList_ctm(sContextPath,doc_cd);
						else getDocJobErrList(sContextPath,doc_cd);
					}else if(doc_gb=='31') getDocWorkList(sContextPath,doc_cd);
					else{
						if (doc_etc_3=='CTM') {
							getDocJobList_ctm(sContextPath,doc_cd,doc_gb,doc_etc_4);
						} else {
							if (doc_gb == '51') {
								getDocJobList_file(sContextPath,doc_cd);
							} else {
								getDocJobList(sContextPath,doc_cd);
							}
						}
					}
					getApprovalLineUserList(gb,sContextPath,doc_cd,doc_state,cur_approval_order,ss_user_cd, gridObj_s_3,confirm_yn,doc_user_cd);
					
				});
			}
	, null );
	
	xhr.sendRequest();
	
	
}

function getApprovalLineUserList(gb,sContextPath,doc_cd,doc_state,cur_approval_order,ss_user_cd, gridObj_s_3,confirm_yn,doc_user_cd){    
	
	var url = sContextPath+'/common.do?c=cData&itemGb=approvalLineUserList&s_doc_cd='+doc_cd;
	
	var xhr = new XHRHandler( url, null
			,function(){
				var xmlDoc = this.req.responseXML;
				if(xmlDoc==null){
					try{viewProgBar(false);}catch(e){}
					//alert('접속에러');
					return false;
				}
				if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
					goCommonError(sContextPath,'_self',$(xmlDoc).find('msg_code').text());
					return false;
				}
				$(xmlDoc).find('doc').each(function(){
					var chkApproval = 'N';
					var chkApproval_seq = '';
					var chkDoc_state = '';
					var chkPostApproval = 'N';
					
					var chkComment = 'N';
					
					var items = $(this).find('items');
					
					var rowsObj = new Array();
					
					if(items.attr('cnt')=='0'){
					}else{
						
						var bCancel = false;
						items.find('item').each(function(i){
							var approval_seq = $(this).find('approval_seq').text();
							
							var approval_user_cd = $(this).find('approval_user_cd').text();
							var approval_user_nm = $(this).find('approval_user_nm').text();
							var approval_dept_nm = $(this).find('approval_dept_nm').text();
							var approval_duty_nm = $(this).find('approval_duty_nm').text();
							
							var approval_order = $(this).find('approval_order').text();
							var approval_gb = $(this).find('approval_gb').text();
							var approval_gb_nm = $(this).find('approval_gb_nm').text();
							
							var approval_state = $(this).find('approval_state').text();
							var approval_state_nm = $(this).find('approval_state_nm').text();
							var approval_date = $(this).find('approval_date').text();
							var approval_comment = $(this).find('approval_comment').text();
							
							var org_approval_user_cd = $(this).find('org_approval_user_cd').text();
							
							var proxy_approval_yn = $(this).find('proxy_approval_yn').text();
							var org_approval_user_nm = $(this).find('org_approval_user_nm').text();
							var org_approval_dept_nm = $(this).find('org_approval_dept_nm').text();
							var org_approval_duty_nm = $(this).find('org_approval_duty_nm').text();
							var proxy_approval_info = '';
							if(proxy_approval_yn=='Y'){
								proxy_approval_info = "<span style='color:blue;' title='["+org_approval_dept_nm+"]["+org_approval_duty_nm+"] "+org_approval_user_nm+"'>[대결]</span>";
							}
							
							var approval_info = '';
							if(approval_comment!=''){
								approval_info+="<div >["+approval_state_nm+"]<span id='ly_comment' title='"+approval_comment+"'>[....]</span></div>";
							}else{
								approval_info+="<div >["+approval_state_nm+"]</div>";
							}
							if(approval_date!='') approval_info+="<div>["+approval_date+"]</div>";
							
							if(approval_state=='01' && gb=='AA' && (doc_state=='01'|| doc_state=='03') ){
								approval_info+="<div><input type='text' id='udt_docusers"+approval_seq+"' class='udt_docusers' style='width:98%' /></div>";
							}
							
							//if(parseInt(approval_order,10)==99) approval_info = '';
							
							rowsObj.push({
											'grid_idx':i
											,'row_num':(i+1)
											,'doc_cd':doc_cd
											,'approval_seq':approval_seq
											,'approval_user_cd':approval_user_cd
											,'approval_user_nm':proxy_approval_info+'['+approval_dept_nm+']'+'<div>['+approval_duty_nm+'] '+approval_user_nm+'</div>'
											,'approval_order':approval_order
											,'approval_gb':approval_gb
											,'approval_gb_nm':approval_gb_nm
											,'approval_info':approval_info
							});
							
							//밑에 주석한 소스를 정리해서 다시 만듬
							if( 
//								( (gb=='AA' && (ss_user_cd==approval_user_cd||ss_user_cd==org_approval_user_cd)) || (gb=='A' && (ss_user_cd==approval_user_cd||ss_user_cd==org_approval_user_cd)) )
//								&& ( doc_state=='01'|| doc_state=='03' || (doc_state=='02' && parseInt(approval_order,10)<99) )
								
								//관리자계정으로 문서결재 시 user_cd 볼 필요 없음. 2025.07.29 이상훈 
								( (gb=='AA' ) || (gb=='A' && (ss_user_cd==approval_user_cd||ss_user_cd==org_approval_user_cd)) )
								&& ( doc_state=='01'|| doc_state=='03' || (doc_state=='02' && parseInt(approval_order,10)<99) ) 
							){
								if(approval_order == cur_approval_order) {
									if(approval_state=='01' || approval_state=='03' ){
										chkDoc_state = doc_state;
										chkApproval = 'Y';
										if(chkApproval_seq=='') chkApproval_seq = approval_seq;
										
										if(ss_user_cd==approval_user_cd||ss_user_cd==org_approval_user_cd) chkApproval_seq = approval_seq;
									}
									if( ss_user_cd!=approval_user_cd&&ss_user_cd!=org_approval_user_cd ) chkComment = 'Y'; 
								}
								
								if(approval_order == '98' && approval_state == '98') {
									chkPostApproval = 'Y';
									chkApproval_seq = approval_seq;
								}
							}
							
							if(approval_state=='01' && Number(approval_gb)<90) bCancel = true;
							
							//관리자계정 문서결재 시 결재차수 기존로직 주석처리 2025.07.29 이상훈
//							if(gb=='AA' && chkApproval_seq=='') chkApproval_seq = approval_seq;
							
							/*
							if( 
								( (gb=='AA' && (ss_user_cd==approval_user_cd||ss_user_cd==org_approval_user_cd)) ||	(gb=='A' && (ss_user_cd==approval_user_cd||ss_user_cd==org_approval_user_cd)) )
								&& cur_approval_order==approval_order 
								&& ( doc_state=='01'|| doc_state=='03' || (doc_state=='02' && parseInt(approval_order,10)<99) ) 
							){
								if(approval_state=='01' || approval_state=='03' ){
									chkDoc_state = doc_state;
									chkApproval = 'Y';
									if(chkApproval_seq=='') chkApproval_seq = approval_seq;
									
									if(ss_user_cd==approval_user_cd||ss_user_cd==org_approval_user_cd) chkApproval_seq = approval_seq;
								}
								
								if( ss_user_cd!=approval_user_cd&&ss_user_cd!=org_approval_user_cd ) chkComment = 'Y'; 
							}
							
							if(approval_state=='01' && Number(approval_gb)<90) bCancel = true;
//							if(approval_order=='1' && approval_state!='01' ) bCancel = false;
							
							if(
								( (gb=='AA' && (ss_user_cd==approval_user_cd||ss_user_cd==org_approval_user_cd)) || (gb=='A' && (ss_user_cd==approval_user_cd||ss_user_cd==org_approval_user_cd)) ) 
								&& approval_order == '98' 
								&& ( doc_state=='01'|| doc_state=='03' || (doc_state=='02' && parseInt(approval_order,10)<99) ) 
							){
								if(approval_order == '98' && approval_state == '98'){
									chkPostApproval = 'Y';
									chkApproval_seq = approval_seq;
								}
							}*/
						});
					
					}
					
					var obj = $("#g_tmp2").data('gridObj');
					obj.rows = rowsObj;
					setGridRows(obj);
					
					//의뢰자 금지어조회
					getUserDetail(sContextPath,doc_user_cd);  
					//의뢰자 그룹 금지어조회  
					getUserGroupDetail(sContextPath,doc_user_cd);    
					
					if(chkApproval=='Y'){
						$('#approval_comment').show();
						$('#btn_approval_02').show();
						if(chkDoc_state!='02'){
//							$('#btn_approval_03').show();
							$('#btn_approval_04').show();
							//$('#btn_approval_05').show();
						}
						
						$( "#btn_approval_02" ).button().unbind('click').click( function(){
							
							$('#f_app #approval_state').val('02');
							$('#f_app #approval_seq').val(chkApproval_seq);
							
							if(chkComment=='Y'){
								if( isNullInput($('#f_app #approval_comment'),'[대결]사유를 입력하세요.') ) return false;
							} 
							
							var f = document.f_app;
							
							var arr_fb_cmd = $( "#user_fb_cmd" ).val() + ',' +  $( "#group_fb_cmd" ).val();
					 		var r_msg = "";
					 		var job_command = "";
 					 		var arr_fb_cmd_2 = arr_fb_cmd.split(','); 
					 		
					 		var doc_gb 	= $("#doc_gb").val();
 					 		if(doc_gb == '01' || doc_gb == '11'){
								var len = $('#'+gridObj_s_3.id).data('dataView').getLength();
								if(len>0){
									for(var i=0;i<len;i++){ 
										for(var j=0;j<arr_fb_cmd_2.length;j++){
											if(arr_fb_cmd_2[j] == '' || arr_fb_cmd_2[j] == null) continue;
											job_command = getCellValue(gridObj_s_3,i,'cmd');
											if(job_command.trim().indexOf(arr_fb_cmd_2[j].trim()) != -1 ){     
												r_msg += 'JOB_ID : ' + getCellValue(gridObj_s_3,i,'job_id') + " '" + arr_fb_cmd_2[j] + "' " + '해당작업의 실행명령어 문자열 중 금지어가 포함되어 있습니다.' + "\n";  
												break;  
											}
										}  
										$('#checkShellContents_result').val(r_msg); 
									} 
									
								}
 					 		} 
 					 		
 					 		// 파일 전송 금지어 검출
 					 		if (doc_gb == '51') {
 					 			if ( $('#f_app #checkFileDetect_cnt').val() > 0 ) {
 					 				alert('금지어가 검출되었습니다.\n검출 내용은 전송내역에서 확인 가능합니다.');
 					 			}
 					 		}
 					 		
 					 		
							
							// 해당작업 쉘파일에 문자열 중 (INSERT or UPDATE or DELETE) 체크
							//checkShellContents(f, "approval");
							
							// 해당작업 금지어 체크
							//await checkShellContents_bnk('f_app', "approval");

							if ($('#checkShellContents_result').val() != "" ) {
								if(confirm_yn == 'Y'){ 
									if( !confirm($('#checkShellContents_result').val() + "\n\n계속 진행 하시겠습니까?")) return;
								}else{ 
									alert($('#checkShellContents_result').val());
									return false; 
								} 
							}
							
//							return new Promise((resolve, reject) => { 
//								resolve(true); 
//							});  
							
							if(confirm('[승인]하시겠습니까?')) {
//								if ( document.getElementById('checkShellContents_result').value != "" ) {
//										if( !confirm(document.getElementById('checkShellContents_result').value + "\n계속 진행 하시겠습니까?") ) return;
//									} 
									
								goPrcApproval(sContextPath);
							} 
						});
						$( "#btn_approval_03" ).button().unbind('click').click(function(){
							
							$('#f_app #approval_state').val('03');
							$('#f_app #approval_seq').val(chkApproval_seq);
							
							if( isNullInput($('#f_app #approval_comment'),'[보류]사유를 입력하세요.') ) return false;
							if(confirm('[보류]하시겠습니까?')) goPrcApproval(sContextPath);
						});
						$( "#btn_approval_04" ).button().unbind('click').click(function(){
							
							$('#f_app #approval_state').val('04');
							$('#f_app #approval_seq').val(chkApproval_seq);
							if( isNullInput($('#f_app #approval_comment'),'[반려]사유를 입력하세요.') ) return false;
							if(confirm('[반려]하시겠습니까?')) goPrcApproval(sContextPath);
						});
						$( "#btn_approval_05" ).button().unbind('click').click(function(){
							
							$('#f_app #approval_state').val('05');
							$('#f_app #approval_seq').val(chkApproval_seq);
							if( isNullInput($('#f_app #approval_comment'),'[전결]사유를 입력하세요.') ) return false;
							
							var doc_gb = $("#doc_gb").val();
							
 					 		// 파일 전송 금지어 검출
 					 		if (doc_gb == '51') {
 					 			if ( $('#f_app #checkFileDetect_cnt').val() > 0 ) {
 					 				alert('금지어가 검출되었습니다.\n검출 내용은 전송내역에서 확인 가능합니다.');
 					 			}
 					 		}
							
							if(confirm('[전결]하시겠습니까?')) goPrcApproval(sContextPath);
						});
					} else if(
						gb=='AA' && ( doc_state=='01'|| doc_state=='03' || (doc_state=='02' && parseInt(approval_order,10)<99) ) 
					) {
						$('#approval_comment').show();
						$( "#btn_approval_04" ).show().button().unbind('click').click(function(){
							
							$('#f_app #approval_state').val('04');
							$('#f_app #approval_seq').val(chkApproval_seq);
							if( isNullInput($('#f_app #approval_comment'),'[반려]사유를 입력하세요.') ) return false;
							if(confirm('[반려]하시겠습니까?')) goPrcApproval(sContextPath);
						});
					}
					
					if(chkPostApproval == 'Y' && chkDoc_state!='02'){
						$( "#btn_approval_98" ).show();
						$( "#btn_approval_98" ).button().unbind('click').click(function(){
							
							$('#f_app #approval_state').val('02');
							$('#f_app #approval_seq').val(chkApproval_seq);
							//if( isNullInput($('#f_app #approval_comment'),'[전결]사유를 입력하세요.') ) return false;
							
							var doc_gb = $("#doc_gb").val();
							
 					 		// 파일 전송 금지어 검출
 					 		if (doc_gb == '51') {
 					 			if ( $('#f_app #checkFileDetect_cnt').val() > 0 ) {
 					 				alert('금지어가 검출되었습니다.\n검출 내용은 전송내역에서 확인 가능합니다.');
 					 			}
 					 		}
							
							if(confirm('[후결]하시겠습니까?')) goPrcApproval(sContextPath);
						});
					}
					
					if( bCancel && $( "#btn_cancel" ).length>0 ){
						$( "#btn_cancel" ).show().button().unbind('click').click(function(){
							if(confirm('[결재취소]하시겠습니까?')){
								try{viewProgBar(true);}catch(e){}
								postHref(sContextPath+"/works.do?c=c0202_p&flag=cancel&doc_cd="+doc_cd,prcFrameId);
							}
						});
					}
					
					$("#ly_comment").poshytip({
						className: 'tip-yellowsimple'
						,bgImageFrameSize:12
						,showTimeout: 50
						,hideTimeout:100
						,liveEvents:true
						,allowTipHover: true
						,followCursor:false
						,showOn:'hover' // 'hover', 'focus', 'none'
						,alignTo: 'target' // 'cursor', 'target'
						,alignX: 'left' // 'right', 'center', 'left', 'inner-left', 'inner-right'
						,alignY:'center'
						,offsetX:10
						,bHtml:false
					});
					
					$('.udt_docusers').keydown(function(e){
						if(e.keyCode==13){
							var approval_seq = $(this).attr('id');
							approval_seq = approval_seq.replace('udt_docusers','');
							if(trim($(this).val())!='') getUdtApprovalUser(gb,this,sContextPath,doc_cd,approval_seq);
						}
					});
					
				});
			}
	, null );
	
	xhr.sendRequest();
}


function getUdtApprovalUser(gb,obj,sContextPath,doc_cd,approval_seq){
	var url = sContextPath+'/common.do?c=cData&itemGb=userList&s_use_yn=Y&s_approval_auth_yn=Y&s_user_nm='+encodeURIComponent($(obj).val());
	
	var xhr = new XHRHandler( url, null
		,function(){
			var xmlDoc = this.req.responseXML;
			
			$(xmlDoc).find('doc').each(function(){
				
				var items = $(this).find('items');
					
				var aTags = new Array();
				if(items.attr('cnt')=='0'){
				}else{
					items.find('item').each(function(i){
						aTags.push({value: $(this).find('user_nm').text()
									,label:'['+$(this).find('dept_nm').text()+'] '+$(this).find('user_nm').text()
									,user_cd:$(this).find('user_cd').text()
									,dept_nm:$(this).find('dept_nm').text()
									,duty_nm:$(this).find('duty_nm').text()
									});
					});
				}
				
				try{$(obj).autocomplete( "destroy" );}catch(e){};
				$(obj).autocomplete({
					source: aTags
					,autoFocus: false
					,focus: function( event, ui ) {
								
							}
					,select: function( event, ui ) {
								try{viewProgBar(true);}catch(e){}
								var url = sContextPath+"/works.do?c=c0201_user&flag=udt_docuser&gb="+gb;
								url += "&approval_line_cd="+doc_cd;
								url += "&approval_seq="+approval_seq;
								url += "&approval_user_cd="+ui.item.user_cd;
								postHref(url,prcFrameId);
							}
					,disabled: false
					,create: function( event, ui ) {
								$(this).autocomplete('search',$(this).val()); 
							}
					,open: function( event, ui ) {
								$(this).autocomplete('widget').css('z-index',2999); 
							}
					,close: function( event, ui ) {
								$(this).autocomplete( "destroy" );
								$(this).blur();
							}
					
				}).data( "autocomplete" )._renderItem = function( ul, item ) {
															return $( "<li></li>" )
																.data( "item.autocomplete", item )
																.append( "<a>" + item.label + "</a>" )
																.appendTo( ul );
														};
				
			});
			
		}
	, null );
	
	xhr.sendRequest();
}


function goPrcApproval(sContextPath){
	
	var f = document.f_app;
	
	try{viewProgBar(true);}catch(e){}
	f.target = prcFrameId;
	f.action = sContextPath+"/works.do?c=c0203_approval"; 
	f.submit();
}


function getDocJobErrList(sContextPath,doc_cd){
	try{viewProgBar(true);}catch(e){}
	
	var frm = null;
	
	var url = sContextPath+'/common.do?c=cData&itemGb=docJobErrList&doc_cd='+doc_cd;
	
	var xhr = new XHRHandler( url, frm
		,function(){
			var xmlDoc = this.req.responseXML;
			if(xmlDoc==null){
				try{viewProgBar(false);}catch(e){}
				//alert('접속에러');
				return false;
			}
			if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
				goCommonError(sContextPath,'_self',$(xmlDoc).find('msg_code').text());
				return false;
			}
			$(xmlDoc).find('doc').each(function(){
				
				var items = $(this).find('items');
					
				var rowsObj = new Array();
				if(items.attr('cnt')=='0'){
				}else{
					rowsObj = $.parseJSON($(this).find('json').text());
				}
				
				var obj = $('#g_jobs').data('gridObj');
				obj.rows = rowsObj;
				setGridRows(obj);
				
			});
			
			try{viewProgBar(false);}catch(e){}
		}
	, null );
	
	xhr.sendRequest();
}

function getDocJobErrList_ctm(sContextPath,doc_cd){
	try{viewProgBar(true);}catch(e){}
	
	var frm = null;
	
	var url = sContextPath+'/common.do?c=cData_ctm&itemGb=docJobErrList&s_doc_cd='+doc_cd;
	
	var xhr = new XHRHandler( url, frm
		,function(){
			var xmlDoc = this.req.responseXML;
			if(xmlDoc==null){
				try{viewProgBar(false);}catch(e){}
				//alert('접속에러');
				return false;
			}
			if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
				goCommonError(sContextPath,'_self',$(xmlDoc).find('msg_code').text());
				return false;
			}
			$(xmlDoc).find('doc').each(function(){
				
				var items = $(this).find('items');
					
				var rowsObj = new Array();
				if(items.attr('cnt')=='0'){
				}else{
					rowsObj = $.parseJSON($(this).find('json').text());
				}
				
				var obj = $('#g_jobs').data('gridObj');
				obj.rows = rowsObj;
				setGridRows(obj);
				
			});
			
			try{viewProgBar(false);}catch(e){}
		}
	, null );
	
	xhr.sendRequest();
}

function getDocJobList(sContextPath,doc_cd){
	try{viewProgBar(true);}catch(e){}
	
	var frm = null;
	
	var url = sContextPath+'/common.do?c=cData&itemGb=docJobList&doc_cd='+doc_cd;
	
	var xhr = new XHRHandler( url, frm
		,function(){
			var xmlDoc = this.req.responseXML;
			if(xmlDoc==null){
				try{viewProgBar(false);}catch(e){}
				//alert('접속에러');
				return false;
			}
			if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
				goCommonError(sContextPath,'_self',$(xmlDoc).find('msg_code').text());
				return false;
			}
			$(xmlDoc).find('doc').each(function(){
				
				var items = $(this).find('items');
					
				var rowsObj = new Array();
				if(items.attr('cnt')=='0'){
				}else{
					rowsObj = $.parseJSON($(this).find('json').text());
				}
				
				var obj = $('#g_jobs').data('gridObj');
				obj.rows = rowsObj;
				setGridRows(obj);
				//컬럼 자동 조정 기능  
				$('body').resizeAllColumns(); 
				
			});
			
			try{viewProgBar(false);}catch(e){}
		}
	, null );
	
	xhr.sendRequest();
}

function getDocJobList_file(sContextPath, doc_cd) {
	
	try{viewProgBar(true);}catch(e){}
	
	var frm = null;
	
	var url = sContextPath+'/common.do?c=cData&itemGb=docFileList&doc_cd='+doc_cd;
	
	var xhr = new XHRHandler( url, frm
		,function(){
			var xmlDoc = this.req.responseXML;
			if(xmlDoc==null){
				try{viewProgBar(false);}catch(e){}
				//alert('접속에러');
				return false;
			}
			if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
				goCommonError(sContextPath,'_self',$(xmlDoc).find('msg_code').text());
				return false;
			}
			$(xmlDoc).find('doc').each(function(){
				
				var items 		= $(this).find('items');					
				var rowsObj 	= new Array();
				var detect_cnt 	= "";
				var detect_sum 	= "";
				
				if(items.attr('cnt')=='0'){
				}else{
					rowsObj = $.parseJSON($(this).find('json').text());
					
					// 파일 금지어 체크
					for ( var ii = 0; ii < items.attr('cnt'); ii++ ) {
						detect_cnt = rowsObj[ii].detect_cnt;
						
						// 앞에 +는 형변환 의미
						detect_sum = +detect_cnt + +detect_sum;
					}
					
					$('#f_app #checkFileDetect_cnt').val(detect_sum);
				}
				
				var obj = $('#g_jobs').data('gridObj');
				obj.rows = rowsObj;
				setGridRows(obj);
				//컬럼 자동 조정 기능  
				$('body').resizeAllColumns(); 
				
			});
			
			try{viewProgBar(false);}catch(e){}
		}
	, null );
	
	xhr.sendRequest();
}

function getDocJobList_ctm(sContextPath,doc_cd,doc_gb,data_center){
	try{viewProgBar(true);}catch(e){}
	
	var frm = null;
	
	var url = sContextPath+'/common.do?c=cData_ctm&itemGb=docJobList&s_doc_cd='+doc_cd+'&s_doc_gb='+doc_gb+'&s_data_center='+data_center;
	
	var xhr = new XHRHandler( url, frm
		,function(){
			var xmlDoc = this.req.responseXML;
			if(xmlDoc==null){
				try{viewProgBar(false);}catch(e){}
				//alert('접속에러');
				return false;
			}
			if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
				goCommonError(sContextPath,'_self',$(xmlDoc).find('msg_code').text());
				return false;
			}
			$(xmlDoc).find('doc').each(function(){
				
				var items = $(this).find('items');
					
				var rowsObj = new Array();
				if(items.attr('cnt')=='0'){
				}else{
					rowsObj = $.parseJSON($(this).find('json').text());
				}
				
				var obj = $('#g_jobs').data('gridObj');
				obj.rows = rowsObj;
				setGridRows(obj);
				//컬럼 자동 조정 기능  
				$('body').resizeAllColumns(); 
				
			});
			
			try{viewProgBar(false);}catch(e){}
		}
	, null );
	
	xhr.sendRequest();
}

function getDocWorkList(sContextPath,doc_cd){
	try{viewProgBar(true);}catch(e){}
	
	var frm = null;
	
	var url = sContextPath+'/common.do?c=cData&itemGb=docWorkList&doc_cd='+doc_cd;
	
	var xhr = new XHRHandler( url, frm
		,function(){
			var xmlDoc = this.req.responseXML;
			if(xmlDoc==null){
				try{viewProgBar(false);}catch(e){}
				//alert('접속에러');
				return false;
			}
			if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
				goCommonError(sContextPath,'_self',$(xmlDoc).find('msg_code').text());
				return false;
			}
			$(xmlDoc).find('doc').each(function(){
				
				var items = $(this).find('items');
					
				var rowsObj = new Array();
				if(items.attr('cnt')=='0'){
				}else{
					rowsObj = $.parseJSON($(this).find('json').text());
				}
				
				var obj = $('#g_jobs').data('gridObj');
				obj.rows = rowsObj;
				setGridRows(obj);
				
			});
			
			try{viewProgBar(false);}catch(e){}
		}
	, null );
	
	xhr.sendRequest();
}

function setDpCalOrderYmds(sContextPath,id,job_kind,svr_grp,job_work,del_yn){
	$( "#"+id ).data('dp_disable',false);
	$( "#"+id ).data('dp_ymds',null);
	
	var frm = null;
	
	var url = sContextPath+'/common.do?c=cData&itemGb=orderYmdList';
	if(job_kind!=null && job_kind.length>0) url+='&job_kind='+job_kind;
	if(svr_grp!=null && svr_grp.length>0) url+='&svr_grp='+svr_grp;
	if(job_work!=null && job_work.length>0) url+='&job_work='+job_work;
	if(del_yn!=null && del_yn.length>0) url+='&del_yn='+del_yn;
	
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
					$( "#"+id ).data('dp_ymds',trim($(this).find('order_ymds').text()).split(','));
				}
				
			});
			
		}
	, null );
	
	xhr.sendRequest();
}

function setDpCalOrderYmds2(sContextPath,id,job_kind,svr_grp,job_work,del_yn, group_cd, dept_cd){
	$( "#"+id ).data('dp_disable',false);
	$( "#"+id ).data('dp_ymds',null);
	
	var frm = null;

	var url = sContextPath+'/common.do?c=cData&itemGb=orderYmdList2';
	if(job_kind!=null && job_kind.length>0) url+='&job_kind='+job_kind;
	if(svr_grp!=null && svr_grp.length>0) url+='&svr_grp='+svr_grp;
	if(job_work!=null && job_work.length>0) url+='&job_work='+job_work;
	if(del_yn!=null && del_yn.length>0) url+='&del_yn='+del_yn;
	if(group_cd!=null && group_cd.length>0) url+='&group_cd='+group_cd;
	if(dept_cd!=null && dept_cd.length>0) url+='&dept_cd='+dept_cd;
	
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
					$( "#"+id ).data('dp_ymds',trim($(this).find('order_ymds').text()).split(','));
				}
				
			});
			
		}
	, null );
	
	xhr.sendRequest();
}

function titleJobAvgOver(){
	var s = '-- 경고기준 --\n';
	
	s+="평균수행시간 10분미만 : 평균기준 5분초과\n";
	s+="평균수행시간 30분미만 : 평균기준 10분초과\n";
	s+="평균수행시간 60분미만 : 평균기준 20분초과\n";
	s+="평균수행시간 60분초과 : 평균기준 30분초과";
	
	return s;
}
function isJobAvgOver(avg_sec, elapsed_time_sec) {
	var bChk = false;
	if( avg_sec!=null && avg_sec!='' &&  elapsed_time_sec!=null && elapsed_time_sec!='' ){
		var iAvg =  parseInt(avg_sec,10);
		var iElapsed =  parseInt(elapsed_time_sec,10);
		
		if( iAvg<(10*60) && iElapsed>(iAvg+(5*10)) ) bChk = true;
		else if( iAvg<(30*60) && iElapsed>(iAvg+(10*60)) ) bChk = true;
		else if( iAvg<(60*60) && iElapsed>(iAvg+(20*60)) ) bChk = true;
		else if( iAvg>(60*60) && iElapsed>(iAvg+(30*60)) ) bChk = true;
		
	}
	
	return bChk;
}

function checkShellContents(f, flag) {

	var doc_gb 	= $("#doc_gb").val();
	var doc_cd 	= $("#doc_cd").val();
	
	var checkShellContents_result = "";

	if ( flag != "del" ) {

		if ( doc_gb == "11" ) {
	
			var url = '/common.do?c=cData&itemType=select&itemGb=checkShellContents';
			
			var xhr = new XHRHandler( url, f
					,function(){
						var xmlDoc = this.req.responseXML;
						if(xmlDoc==null){
							try{viewProgBar(false);}catch(e){}
							alert('세션이 만료되었습니다 다시 로그인해 주세요');
							return false;
						}
						
						if($(xmlDoc).find('select').length == 0 && $(xmlDoc).find('error').length > 0){
							try{viewProgBar(false);}catch(e){}
							alert($(xmlDoc).find('msg_code').text());
							return false;
						}
						
						$(xmlDoc).find('select').each(function(){
							
							var items 	= $(this).find('items');
							
							var rowsObj = new Array();
						
							var if_return = "";
							
							if(items.attr('cnt')=='0'){
							}else{
								items.find('item').each(function(i) {
								
									checkShellContents_result += $(this).find("r_msg").text() + "\n";
								});
							}
//							alert(checkShellContents_result);
							$("#checkShellContents_result").val(checkShellContents_result);
						});
						try{viewProgBar(false);}catch(e){}
					}
			, null );
			
			xhr.sendRequest();
		}
	}
}
 
//function checkShellContents_bnk(formId, flag) {   
//
//	var doc_gb 	= $("#doc_gb").val();  
//	var doc_cd 	= $("#doc_cd").val();  
//	
//	var checkShellContents_result = "";
//	
//	if ( flag != "del" ) {
//
//		if ( doc_gb == "11" || doc_gb == "01") {
//			var url = '/common.do'; 
//			
//			var param = "c=cData&itemType=json&itemGb=checkShellContents_bnk&";
//			
//			var formData = param + $("#" + formId).serialize();
//			
//			var options = { 
//				method: "POST"
//			    ,headers: {
//			    	"Content-Type": "application/x-www-form-urlencoded; charset=UTF-8"
//			    }
//				,body: new URLSearchParams(formData)
//		    };
//			var response 	= await fetch(url, options);
////	 		var data		= await response.json();  
//			var data		= await response.text(); 
//			data 			= $.parseJSON(data);
//			
//			if (response.ok) {
//			$.each(data, function(idx,data){
//				var r_msg 	= data.r_msg;
//				
//				checkShellContents_result += r_msg + "\n";
//			});
//			$('#checkShellContents_result').val(checkShellContents_result);
//			
//			} else {
//				throw Error(data);
//			}
//			return new Promise((resolve, reject) => {
//				resolve(true);
//			}); 
//		}
//	}
//}

/* 문자열 길이 한글 2글자로 계산 */
function strHangulLen(str) {
    var len = 0;
    for (var i = 0; i < str.length; i++) {
        if (escape(str.charAt(i)).length > 4) {
            len++;
        }
        len++;
    }
    return len;
}

/* 문자열 길이 한글 2글자로 계산 */
function replaceAll(str, searchStr, replaceStr){
	return str.split(searchStr).join(replaceStr);
}

function getUserDetail(sContextPath,doc_user_cd){
	try{viewProgBar(true);}catch(e){}
	
	var frm = null;
	
	var url = sContextPath+'/common.do?c=cData&itemGb=userDetailList&s_user_cd='+doc_user_cd;
	
	var xhr = new XHRHandler( url, frm
		,function(){
			var xmlDoc = this.req.responseXML;
			if(xmlDoc==null){
				try{viewProgBar(false);}catch(e){}
				//alert('접속에러');
				return false;
			}
			if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
				goCommonError(sContextPath,'_self',$(xmlDoc).find('msg_code').text());
				return false;
			}
			$(xmlDoc).find('doc').each(function(){
				var items = $(this).find('items');
				var rowsObj = new Array();
				if(items.attr('cnt')=='0'){ 
				}else{
					var fb_cmd_user = '';
					items.find('item').each(function(i){
							var user_cd = $(this).find('user_cd').text();
							fb_cmd_user = $(this).find('fb_cmd').text();
							  
						});
						$('#user_fb_cmd').val(fb_cmd_user);
						$('#user_fb_cmd_m').val(fb_cmd_user); 
				}
			});
			
			try{viewProgBar(false);}catch(e){}
		}
	, null );
	
	xhr.sendRequest();
}

function getUserGroupDetail(sContextPath,doc_user_cd){
	try{viewProgBar(true);}catch(e){}
	
	var frm = null;
	
	var url = sContextPath+'/common.do?c=cData&itemGb=userGroupDetailList&s_user_cd='+doc_user_cd;
	
	var xhr = new XHRHandler( url, frm
		,function(){
			var xmlDoc = this.req.responseXML;
			if(xmlDoc==null){
				try{viewProgBar(false);}catch(e){}
				//alert('접속에러');
				return false;
			}
			if($(xmlDoc).find('doc').length == 0 && $(xmlDoc).find('error').length > 0){
				goCommonError(sContextPath,'_self',$(xmlDoc).find('msg_code').text());
				return false;
			}
			$(xmlDoc).find('doc').each(function(){
				
				var items = $(this).find('items');
					
				var rowsObj = new Array();
				if(items.attr('cnt')=='0'){
				}else{
					var fb_cmd_group = '';
					items.find('item').each(function(i){
							var user_cd = $(this).find('user_cd').text();
							fb_cmd_group = $(this).find('fb_cmd').text();
						});
						$('#group_fb_cmd').val(fb_cmd_group);
						$('#group_fb_cmd_m').val(fb_cmd_group);   
				}
			});
			
			try{viewProgBar(false);}catch(e){}
		}
	, null );
	
	xhr.sendRequest();
}

//부장 결재자 카운트
function checkHeadApprovalCntSync(approval_line_cd) {

	var frm 		= null;
	var total_count = "";
	
	var url = '/common.do?c=cData&itemGb=checkHeadApprovalCnt&approval_line_cd='+approval_line_cd;
	
	var xhr = new XMLHttpRequest();
    xhr.open('GET', url, false); // ❗ 동기 호출
    xhr.send(null); // 동기이므로 send()가 끝날 때까지 기다림

    if (xhr.status === 200) {
        var xmlDoc = xhr.responseXML;

        if (!xmlDoc || $(xmlDoc).find("error").length > 0) {
            alert("오류 또는 세션 만료");
            return null;
        }

        var total_cnt = "0";
        $(xmlDoc).find("doc").each(function () {
            var items = $(this).find('items');
            if (items.attr("cnt") !== "0") {
                items.find("item").each(function () {
                    total_cnt = $(this).find("total_count").text();
                });
            }
        });

        return total_cnt;
    } else {
        alert("서버 통신 실패");
        return null;
    }
}