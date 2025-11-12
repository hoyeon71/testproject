//popup.js
//1:scrollbars=yes
//2:resizable=yes
//3:scrollbars=yes and resizable=yes

function openPopup(url,name,w,h,x,y) {
	var win=window.open(url,name,"left="+x+",top="+y+",width="+w+",height="+h+",toolbar=0,directories=0,status=0,menubar=0,scrollbars=0,resizable=0");
	//win.focus();
	//return win;
}
function openPopup1(url,name,w,h,x,y) {
	var win = window.open(url,name,"left="+x+",top="+y+",width="+w+",height="+h+",toolbar=0,directories=0,status=0,menubar=0,scrollbars=1,resizable=0");
	//win.focus();
	//return win;
}
function openPopup2(url,name,w,h,x,y) {
	var win=window.open(url,name,"left="+x+",top="+y+",width="+w+",height="+h+",toolbar=0,directories=0,status=0,menubar=0,scrollbars=0,resizable=1");
	//win.focus();
	//return win;
}
function openPopup3(url,name,w,h,x,y) {
	var win=window.open(url,name,"left="+x+",top="+y+",width="+w+",height="+h+",toolbar=0,directories=0,status=0,menubar=0,scrollbars=1,resizable=1");
	//win.focus();
	//return win;
}

function openPopupCenter(url,name,w,h) {
	var x 	= (screen.width-w)/2;
	var y 	= (screen.height-h)/2;
	var win = window.open(url,name,"left="+x+",top="+y+",width="+w+",height="+h+",toolbar=0,directories=0,status=0,menubar=0,scrollbars=0,resizable=0");
	//win.focus();
	//return win;
}
function openPopupCenter1(url,name,w,h) {
	var x 	= (screen.width-w)/2;
	var y 	= (screen.height-h)/2;
	var win = window.open(url,name,"left="+x+",top="+y+",width="+w+",height="+h+",toolbar=0,directories=0,status=0,menubar=0,scrollbars=1,resizable=0");
	//win.focus();
	//return win;
}
function openPopupCenter2(url,name,w,h) {
	var x 	= (screen.width-w)/2;
	var y 	= (screen.height-h)/2;
	var win = window.open(url,name,"left="+x+",top="+y+",width="+w+",height="+h+",toolbar=0,directories=0,status=0,menubar=0,scrollbars=0,resizable=1");
	//win.focus();
	//return win;
}
function openPopupCenter3(url,name,w,h) {
	var x 	= (screen.width-w)/2;
	var y 	= (screen.height-h)/2;
	var win = window.open(url,name,"left="+x+",top="+y+",width="+w+",height="+h+",toolbar=0,directories=0,status=0,menubar=0,scrollbars=1,resizable=1");
	//win.focus();
	//return win;
}
