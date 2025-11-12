//common.js

if (!String.prototype.startsWith) {
	String.prototype.startsWith = function(search, pos) {
		return this.substr(!pos || pos < 0 ? 0 : +pos, search.length) === search;
	};
}

if (!String.prototype.endsWith) {
	String.prototype.endsWith = function(search, this_len) {
		if (this_len === undefined || this_len > this.length) {
			this_len = this.length;
		}
		return this.substring(this_len - search.length, this_len) === search;
	};
}

Date.prototype.format = function(f) {
	if (!this.valueOf()) return " ";
	
	var d = this;
     
    return f.replace(/(yyyy|MM|dd|HH|mm|ss)/gi, function($1) {
        switch ($1) {
            case "yyyy": return d.getFullYear();
            case "MM": return (d.getMonth() + 1) < 10 ? "0"+(d.getMonth() + 1) : ""+(d.getMonth() + 1);
            case "dd": return d.getDate() < 10 ? "0"+d.getDate() : ""+d.getDate();
            case "HH": return d.getHours() < 10 ? "0"+d.getHours() : ""+d.getHours();
            case "mm": return d.getMinutes() < 10 ? "0"+d.getMinutes() : ""+d.getMinutes();
            case "ss": return d.getSeconds() < 10 ? "0"+d.getSeconds() : ""+d.getSeconds();
            default: return $1;
        }
    });
};

function toDateFormat(d,f) {
	if (!d.valueOf()) return " ";
	
	return f.replace(/(yyyy|MM|dd|HH|mm|ss)/gi, function($1) {
        switch ($1) {
            case "yyyy": return d.substring(0,4);
            case "MM": return d.substring(4,6);
            case "dd": return d.substring(6,8);
            case "HH": return d.substring(8,10);
            case "mm": return d.substring(10,12);
            case "ss": return d.substring(12,14);
            default: return $1;
        }
    });
};

//map
Map = function(){
	this.map = new Object();
};   

Map.prototype = {   
	put : function(key, value){   
		this.map[key] = value;
	},   
	get : function(key){   
		return this.map[key];
	},
	containsKey : function(key){    
		return key in this.map;
	},
	containsValue : function(value){    
		for(var prop in this.map){
			if(this.map[prop] == value) return true;
		}
		return false;
	},
	isEmpty : function(key){    
		return (this.size() == 0);
	},
	clear : function(){   
		//for(var prop in this.map){
		//	delete this.map[prop];
		//}
		this.map = {};
	},
	remove : function(key){    
		delete this.map[key];
	},
	keys : function(){   
		var keys = new Array();   
		for(var prop in this.map){   
			keys.push(prop);
		}   
		return keys;
	},
	values : function(){   
		var values = new Array();   
		for(var prop in this.map){   
			values.push(this.map[prop]);
		}   
		return values;
	},
	size : function(){
		var count = 0;
		for (var prop in this.map) {
		count++;
		}
		return count;
	}
};

function toHtmlV(v){
	if(v==null) v='';
	v = $('<p>'+v+'</p>').text();
	return v;
}

function isNull(v1,v2){
	if(v1==null) return v2;
	else v1;
}

function toRound(v,n){
	return parseFloat(parseFloat(v).toFixed(n));
}

function getCurDate(){
	var s = '';
	
	var oDate = new Date();
	s = oDate.getFullYear();
	
	var m = oDate.getMonth()+1;
	if(m<10){
		s+=('0'+m);
	}else{
		s+=(''+m);
	}
	
	var d = oDate.getDate();
	if(d<10){
		s+=('0'+d);
	}else{
		s+=(''+d);
	}
	
	return s;
}

function sReplace(s,s1,s2){
	if(s==null){
		return '';
	}else{
		var re = new RegExp(s1,"g");
		return s.replace(re,s2);
	}
}
function escapeJson(s) {
	if(s==null){
		return '';
	}else{
		return s.replace(/[\b]/g, '\\b')
			    .replace(/[\f]/g, '\\f')
			    .replace(/[\n]/g, '\\n')
			    .replace(/[\r]/g, '\\r')
			    .replace(/[\t]/g, '\\t');
	}
}
function escapeSel(s){ 
  return s.replace(/([;&,\.\+\*\~':"\!\^#$%@\[\]\(\)=>\|])/g, '\\$1'); 
}

function trim(str){
	/*
	var leftI = 0;
	var rightI = 0;
	for(var i = 0; i<str.length;i++){
		if(str.substring(i,i+1)==" "){
			leftI++;
		}else{
			break;
		}
	}
	str = str.substring(leftI,str.length);

	for(var j=str.length; j>0;j--){
		if(str.substring(j-1,j)==" "){
			rightI++;
		}else{
			break;
		}
	}
	str = str.substring(0,str.length - rightI);

	return str;
	*/
	return $.trim(str);
}

function addComma(obj) {

	var num_str = obj.value;
	num_str = num_str.replace(/,/gi, "");
	var result = "";

	var num_rep = Number(num_str);
	if(num_rep < 0 ){
		num_str=num_str.substring(1,num_str.length);
	}

	for(var i=0; i<num_str.length; i++) {
		var tmp = num_str.length-(i+1);

		if(i%3==0 && i!=0){
			result = "," + result;
		}
	    result = num_str.charAt(tmp) + result;
	}
	if(num_rep < 0 ){
		result = '-'+result;
	}
	obj.value = result;
}


function rmComma(obj) {
	var num_str = obj.value;
    obj.value = num_str.replace(/,/gi,"");
}

function toComma(v) {

	var num_str = v+'';
	num_str = num_str.replace(/,/gi, "");
	var result = "";

	var num_rep = Number(num_str);
	if(num_rep < 0 ){
		num_str=num_str.substring(1,num_str.length);
	}

	for(var i=0; i<num_str.length; i++) {
		var tmp = num_str.length-(i+1);

		if(i%3==0 && i!=0){
			result = "," + result;
		}
	    result = num_str.charAt(tmp) + result;
	}
	if(num_rep < 0 ){
		result = '-'+result;
	}
	
	return result;
}


function getOnlyNum(sValue) {
	return (trim(sValue).replace(/[^0-9]/g, ""));
}

function getOnlyEng(v){
	var len = v.length;
	var s ='';
	
	for(var i=0; i<len; i++) {
		var sTmp = v.substring(i,i+1);
		
		if(2>(sTmp.length+(escape(sTmp)+"%u").match(/%u/g).length-1)){
			s+=sTmp;
		}
	}
	
	return s;
	
}

//0123456789
function isOnlyNum(sValue) {
	var reg = new RegExp("^([0-9]+)$", "gi");
	if ( !reg.test(sValue) ){
		return false;
	}
	return true;
}

//0123456789abcdefghijklmnopqrstuvwxyz
function isId(sValue,minLen){

	if( sValue.length < minLen) return false;

    var reg = new RegExp("^([a-z])+([0-9a-z]+)$", "g");
	if ( !reg.test(sValue) ){
		return false;
	}
	
    return true;
}

function isEmail(sValue){

	var sChk = sValue;

	var reg = new RegExp("^([\\w\\-]+)+(\\@)+([\\w\\-]+)+(\\.[a-zA-Z]{2,3})$", "gi");
	if ( !reg.test(sChk) ){
		reg = new RegExp("^([\\w\\-]+)+(\\@)+([\\w\\\-]+)+(\\.[a-zA-Z]{2})+(\\.[a-zA-Z]{2})$", "gi");
		if ( !reg.test(sChk) ){
			return false;
		}
	}
	return true;
}

function isPw(sValue){
	var sChk = sValue;

	if(sChk.length<8) return false;
	
	var chk_1 = sChk.search(/[a-zA-Z]/gi);
	var chk_2 = sChk.search(/[0-9]/gi);
	var chk_3 = sChk.search(/[!,@,#,$,%,^,&,*,?,_,~]/gi); 
	if(chk_1 < 0 || chk_2 < 0 || chk_3 < 0 ) return false;
	
	return true;
}

function isJobId(sValue){
	var sChk = sValue;

	var reg = new RegExp("^([a-zA-Z])+([0-9a-zA-Z,@,#,$,_,-]+)$", "g");
	if ( !reg.test(sChk) ){
		return false;
	}
	
	return true;
}

function isJobGrp(sValue){
	var sChk = sValue;

	var reg = new RegExp("^([a-zA-Z])+([0-9a-zA-Z,@,#,$,_,-]+)$", "g");
	if ( !reg.test(sChk) ){
		return false;
	}
	
	return true;
}

function isCCd(sValue){
	var sChk = sValue;

	var reg = new RegExp("^([a-zA-Z])+([0-9a-zA-Z,_,-]+)$", "g");
	if ( !reg.test(sChk) ){
		return false;
	}
	
	return true;
}

function getClickedObjectIndex( obj ){

	var iGetedIndex  		= 0;
	var objAll 				= document.getElementsByTagName("*");
	var len 		    	= objAll.length;
	var arrObj            	= new Array(len);
	for( var i=0;i<len;i++ ){
		arrObj[i]  = objAll[i];
	}
	for( i=0;i<len;i++ ){
		if( arrObj[i] == obj ) break;
		if( arrObj[i].name == obj.name ) ++iGetedIndex;
	}
	return iGetedIndex;
}


function getObjIdx( obj,nm ){

	var objs  	= document.getElementsByName(nm);
	
	var idx = 0;
	for(var i=0;i<objs.length;i++){
		if( objs[i] == obj ){
			idx = i;
			break;
		}
	}
	
	return idx;
}


function resizeIframe(obj){
	if(obj.contentDocument){
		obj.height = obj.contentDocument.body.scrollHeight;
	} else {
		obj.height = obj.contentWindow.document.body.scrollHeight;
	}
}

function isIExplorer(version, equation) {
    var rv = -1,
    re;

	if (navigator.appName == 'Microsoft Internet Explorer') {
	  re = new RegExp("MSIE ([0-9]{1,}[\.0-9]{0,})");
	} else if (navigator.appName == 'Netscape') {
	  re = new RegExp("Trident/.*rv:([0-9]{1,}[\.0-9]{0,})");
	}
	
	if (re && re.exec(navigator.userAgent) != null) {
	  rv = parseFloat(RegExp.$1);
	}
	
	if (rv === -1) { return false; }
	if (!version) { return true; }
	if (!equation) { return version === rv; }
	if (equation === "<") { return version < rv; }
	if (equation === ">") { return version > rv; }
	if (equation === "<=") { return version <= rv; }
	if (equation === ">=") { return version >= rv; }
}

function isNetscape(){
	return navigator.appName == "Netscape";
}

function getFileKb(str){
	var kb = "";
	if( str != null && str != "" ){
		var idx = str.lastIndexOf(".");

		if( idx != -1 ){
			kb = str.substring(idx+1,str.length);
			kb = kb.toLowerCase();
		}
	}
	return kb;
}

function getFileName(str){
	var nm = "";
	if( str != null && str != "" ){
		var idx = str.lastIndexOf("\\");

		if( idx != -1 ){
			nm = str.substring(idx+1,str.length);
		}else{
			idx = str.lastIndexOf("/");
			if( idx != -1 ){
				nm = str.substring(idx+1,str.length);
			}
		}
	}
	return nm;
}

function getHostUrl(sUrl){
	var aHost = new Array();
	var vUrl = "";

	aHost = sUrl.split("//");
	vUrl = aHost[0]+"//"+aHost[1].substring(0,aHost[1].indexOf("/"));
	return vUrl;
}

function isNullInput(obj,msg){
	var sValue = "";
	
	try{
		sValue = ( (obj.val()!=null&&obj.val()!='')? trim(obj.val()):"" );
	}catch(e){
		sValue = ( (obj.value!='')? trim(obj.value):"" );
	}
	
	if( sValue != "" ) return false;

	alert(msg);
	try{obj.focus();}catch(e){}
	return true;
}

function isNullChecked(obj,msg){
	if( obj == null ) return false;

	if( obj.length > 1){
		var iChk = 0;
		for(var i=0; i<obj.length; i++){
			if( obj[i].checked ) iChk++;
		}
		if( iChk==0 ){
			alert(msg);
			try{obj[0].focus();}catch(e){}
			return true;
		}
	}else{
		if( !obj.checked ){
			alert(msg);
			try{obj.focus();}catch(e){}
			return true;
		}
	}


}

function moveLayer(obj,iTop){
	obj.style.top =  iTop + ( (document.body.scrollTop==0)?document.documentElement.scrollTop:document.body.scrollTop );
}

function setSelectMonth(year,objM,objD,idx) {

	var k = "";
	objM.length = 12+idx;
	for(var i=0; i < 12; i++){

		if( (i+1)<10 ){
			k = "0"+(i+1);
			objM[i+idx].value = k;
			objM[i+idx].text  = k;
		}else{
			objM[i+idx].value = (i+1);
			objM[i+idx].text  = (i+1);
		}
	}
	setSelectDay(year,objM.value,objD,0);
}

function setSelectDay(year,month,obj,idx) {

	var iYear  = parseInt(year,10);
	var iMonth = parseInt(month,10)-1;

	var last  = new Array(31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30 ,31);
	if ((iYear%400==0 ) || (iYear%4==0 && iYear%100 != 0)) {
		last[1]=29;
	}

	var k = "";
	obj.length  = last[iMonth]+idx;
	for(var i=0; i < last[iMonth]; i++){
		if( (i+1)<10 ){
			k = "0"+(i+1);
			obj[i+idx].value = k;
			obj[i+idx].text  = k;
		}else{
			obj[i+idx].value = (i+1);
			obj[i+idx].text  = (i+1);
		}
	}
}

function setRssFeedLink(url,title){
	var oLink = top.document.getElementsByTagName("link");

	var sTmp = "";
	var sRel = "alternate";
	var obj = null;
	for( var i=0; oLink!=null && i<oLink.length; i++ ){
		if( oLink[i].getAttribute("rel") != null ){
			sTmp = oLink[i].getAttribute("rel");
			if( sRel == sTmp.toLowerCase() ) obj = oLink[i];
		}
	}

	if( obj != null ){
		obj.setAttribute("href",url);
		obj.setAttribute("title",title);
	}else{
		obj = top.document.createElement("link");
		obj.setAttribute("rel",sRel);
		obj.setAttribute("type","application/rss+xml");
		obj.setAttribute("href",url);
		obj.setAttribute("title",title);

		var oHead = top.document.getElementsByTagName("head")[0];
		oHead.appendChild(obj);
	}
}

function select2select(obj1, obj2) {
	var k = "";
	var tmpValue = obj1.value;
	obj1.length = 1;
	obj1.length = obj2.length;
	for(var i=0; i < obj2.length; i++){

		obj1[i].value = obj2[i].value;
		obj1[i].text  = obj2[i].text;
	}
	for(var i=0; i < obj1.length; i++){
		if( tmpValue!="" && tmpValue==obj1[i].value) obj1[i].selected = true;	
	}
	//결재문서의 해당 사용자의 결재선이 1개 일때 자동세팅 	2021.11.10 이상훈
	if(obj1.id == 'approval_line_cd' && obj1.length == 2){ 
		 obj1[1].selected = true; 
	}
	
	if(obj2.offsetWidth>0) obj1.style.width = obj2.offsetWidth;
}

function select2select_1(obj1, obj2) {
	var k = "";
	var tmpValue = obj1.value;
	obj1.length = 1;
	obj1.length = obj2.length;
	for(var i=0; i < obj2.length; i++){

		obj1[i].value = obj2[i].value;
		obj1[i].text  = obj2[i].text;
	}
	for(var i=0; i < obj1.length; i++){
		if( tmpValue!="" && tmpValue==obj1[i].value) obj1[i].selected = true;	
	}
}

function changeImg(obj,img_path){
	obj.src = img_path;
}

function displayLayer(id){
	var obj = document.getElementById(id);
	
	if( obj != null ){
		if( obj.style.display == "none"){
			obj.style.display = "inline";
		}else{
			obj.style.display = "none";
		}
	}
}

function rdoSelectedValue(obj){
	if( obj != null ){
		for(var i=0; i<obj.length; i++){
			if(obj[i].checked){
				return obj[i].value;
			}
		}
	}
	return '';
}

function setRadio(obj,v){
	if( obj != null ){
		for(var i=0; i<obj.length; i++){
			if(obj[i].value == v){
				obj[i].checked = true;
				return;
			}
		}
	}
	return '';
}

function setSelectedValue(obj,v){
	if( obj != null ){
		for(var i=0; i<obj.length; i++){
			if(obj[i].value == v){
				obj[i].selected = true;
				return;
			}
		}
		try{obj[0].selected = true;}catch(e){}
	}
}

function setSelectedText(obj,t){
	if( obj != null ){
		for(var i=0; i<obj.length; i++){
			if(obj[i].text == t){
				obj[i].selected = true;
				return;
			}
		}
		try{obj[0].selected = true;}catch(e){}
	}
}

function setSelectedValue_1(obj,v,t){
	if( obj != null ){
		for(var i=0; i<obj.length; i++){
			if(obj[i].value == v){
				obj[i].selected = true;
				return;
			}
		}
		obj.length = obj.length+1;
		obj[obj.length-1].value = v;
		obj[obj.length-1].text  = t;
		obj[obj.length-1].selected = true;
	}
}

function getStringByteCnt(s){
	return(s.length+(escape(s)+"%u").match(/%u/g).length-1);
}

function getArrExtChar(){
	return new Array('※','☆','★','○','●','◎','◇','◆','□','■','△','▲','▽','▼','→','←','↑','↓','↔','◁','♪','◀','▷','▶','♤','♠','♡','♥','♧','♣','⊙','◈','▣','◐','◑','♨','☏','☎','☞','☜','㈜','℡','↗','↙','↖','↘','ψ');
	
}

function getDocumentTextSelection(){
	if(window.getSelection) return window.getSelection();
	else if(document.getSelection) return document.getSelection();
	else if(document.selection) return document.selection.createRange().text;
}

function removeDocumentTextSelection(){
	var sel = window.getSelection ? window.getSelection() : document.selection;
	if (sel) {
	    if (sel.removeAllRanges) {
	        sel.removeAllRanges();
	    } else if (sel.empty) {
	        sel.empty();
	    }
	}
}

function resetFocusDocumentTextSelection(obj){
	var len = obj.value.length;

	obj.selectionStart = len;
	obj.selectionEnd = len;

	obj.focus();
}

function postHref(url,target) { 
	
	if(document.getElementById('postHref')!=null) document.body.removeChild(document.getElementById('postHref')); 
	
	var f = document.createElement("FORM");
	
	f.setAttribute('method','post');
	f.setAttribute('target',target);
	f.setAttribute('action',url);
	f.setAttribute('id','postHref');
	f.setAttribute('enctype','multipart/form-data');
	
	document.body.appendChild(f);
	
	document.getElementById('postHref').submit();
	
} 

function goCommonError(sContextPath,target,msg_code){
	postHref(sContextPath+'/common.do?c=c00&a=works.common.error&msg_code='+msg_code,target);
}

function getDateOfWeekKor(date){
	var cal = new Date(parseInt(date.substring(0,4),10),parseInt(date.substring(4,6),10)-1,parseInt(date.substring(6,8),10));
	var aDayOfWeek=["일","월","화","수","목","금","토"];
		
	return aDayOfWeek[cal.getDay()];
 
}

function toDateObj(date){
	var cal = null;
	if(date.length=='14'){
		cal = new Date(parseInt(date.substring(0,4),10)
				,parseInt(date.substring(4,6),10)-1
				,parseInt(date.substring(6,8),10)
				,parseInt(date.substring(8,10),10)
				,parseInt(date.substring(10,12),10)
				,parseInt(date.substring(12,14),10)
				);
	}else if(date.length=='12'){
		cal = new Date(parseInt(date.substring(0,4),10)
				,parseInt(date.substring(4,6),10)-1
				,parseInt(date.substring(6,8),10)
				,parseInt(date.substring(8,10),10)
				,parseInt(date.substring(10,12),10)
				);
	}else if(date.length=='10'){
		cal = new Date(parseInt(date.substring(0,4),10)
				,parseInt(date.substring(4,6),10)-1
				,parseInt(date.substring(6,8),10)
				,parseInt(date.substring(8,10),10)
				);
	}else if(date.length=='8'){
		cal = new Date(parseInt(date.substring(0,4),10)
				,parseInt(date.substring(4,6),10)-1
				,parseInt(date.substring(6,8),10)
				);
	}
	return cal;
}

function getTimeFormat(sec){
	var s = "00:00:00";
	if( sec>0 ){
		var iTmp1 = sec%3600;
		var iSec = iTmp1%60;
		var iHour = (sec - iTmp1)/3600;
		var iMin = (iTmp1 - iSec)/60;
		
		s = ((iHour<10)?"0"+iHour:""+iHour)+":"+((iMin<10)?"0"+iMin:""+iMin)+":"+((iSec<10)?"0"+iSec:""+iSec);
	}
	return s;
}

function setSelectItemList(url){
	var frm = document.f_si;
	
	var xhr = new XHRHandler( url,frm
			,function(){
				var xmlDoc = this.req.responseXML;
					
				var obj = null;
					
				var oSelect = xmlDoc.getElementsByTagName('select')[0];
				
				obj = document.createElement("select");
				obj.setAttribute("id",oSelect.getAttribute('id'));
				obj.setAttribute("name",oSelect.getAttribute('name'));
				
				var oOption = xmlDoc.getElementsByTagName('option');
				for(var i=0;i<oOption.length;i++){
					if(oOption[i].firstChild==null) continue;
					
					var oTmp = document.createElement("option");
					oTmp.value = oOption[i].getAttribute('value');
					oTmp.text = oOption[i].firstChild.nodeValue;
						
					obj.options.add(oTmp);
				}
					
				if(null!=document.getElementById(obj.getAttribute('id'))) select2select(document.getElementById(obj.getAttribute('id')),obj);
				
			}
	,null );
	xhr.sendRequest();
}

function setSelectItemList_1(url,v){
	var frm = document.f_si;
	
	var xhr = new XHRHandler( url,frm
			,function(){
				var xmlDoc = this.req.responseXML;
					
				var obj = null;
					
				var oSelect = xmlDoc.getElementsByTagName('select')[0];
				
				obj = document.createElement("select");
				obj.setAttribute("id",oSelect.getAttribute('id'));
				obj.setAttribute("name",oSelect.getAttribute('name'));
				
				var oOption = xmlDoc.getElementsByTagName('option');
				for(var i=0;i<oOption.length;i++){
					if(oOption[i].firstChild==null) continue;
					
					var oTmp = document.createElement("option");
					oTmp.value = oOption[i].getAttribute('value');
					oTmp.text = oOption[i].firstChild.nodeValue;
						
					obj.options.add(oTmp);
				}
					
				if(null!=document.getElementById(obj.getAttribute('id'))){
					select2select(document.getElementById(obj.getAttribute('id')),obj);
					setSelectedValue(document.getElementById(obj.getAttribute('id')),v);
				}
				
			}
	,null );
	xhr.sendRequest();
}

function getDiffDate(sYmd, eYmd){
	
	var sDate = new Date(parseInt(sYmd.substring(0,4),10)
			,parseInt(sYmd.substring(4,6),10)-1
			,parseInt(sYmd.substring(6,8),10)
			);
	var eDate = new Date(parseInt(eYmd.substring(0,4),10)
			,parseInt(eYmd.substring(4,6),10)-1
			,parseInt(eYmd.substring(6,8),10)
			);
	var datediff = eDate.getTime() - sDate.getTime();
    return (datediff / (24*60*60*1000));
   
}

function getDateAddYMD(ymd,addYear,addMonth,addDay){     
	
	var oDate = new Date(parseInt(ymd.substring(0,4),10)+addYear
			,parseInt(ymd.substring(4,6),10)-1+addMonth
			,parseInt(ymd.substring(6,8),10)+addDay
			);
	
	var s = oDate.getFullYear();
	
	var m = oDate.getMonth()+1;
	if(m<10){
		s+=('0'+m);
	}else{
		s+=(''+m);
	}
	
	var d = oDate.getDate();
	if(d<10){
		s+=('0'+d);
	}else{
		s+=(''+d);
	}
	
	return s;
}

function setArrSort(arr,gb){
	try{
		if(arr!=null && arr.length>0){
			arr.sort(
					function(a,b){
						var x = a+'';
						var y = b+'';
						
						x = x.replace(/,/g,'');
						y = y.replace(/,/g,'');
						
						x=(!isNaN(x)&&!isNaN(y))?parseFloat(x+'.0'):x;
						y=(!isNaN(x)&&!isNaN(y))?parseFloat(y+'.0'):y;
						
						if(gb!=null && gb==1) return(x==y)?0:(x>y)?-1:1;
						else return(x==y)?0:(x>y)?1:-1;
			});
		}
	}catch(e){}
}

function exportDataSvg(svgData,file_nm) {
	svgData = svgData.replace(/url\(&quot;#(\w+)&quot;\)/g,"url(#$1)");
	svgData = svgData.replace(/xmlns:NS[0-9]+="http:\/\/www\.w3\.org\/XML\/1998\/namespace"/g,"");
	svgData = svgData.replace(/NS[0-9]+:space/g,"xml:space");
	
	var preface = '<?xml version="1.0" standalone="no"?>';
	var svgBlob = new Blob([preface, svgData], {type:"image/svg+xml;charset=utf-8"});
    
    if(window.navigator.msSaveOrOpenBlob) {
		window.navigator.msSaveOrOpenBlob(svgBlob, file_nm+'.svg');
    }else{
    	var svgUrl = URL.createObjectURL(svgBlob);
    	
    	var downloadLink = document.createElement("a");
	 	downloadLink.target = '_blank';
	 	downloadLink.href = svgUrl;
	 	downloadLink.download = file_nm+'.svg';
	 	document.body.appendChild(downloadLink);
	 	downloadLink.click();
	 	document.body.removeChild(downloadLink);
	 	
	 	URL.revokeObjectURL(svgUrl);
    }
}

