<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String aGb[] = null;
	
	String s_cal_cd = CommonUtil.isNull(paramMap.get("s_cal_cd"));
	String s_year = CommonUtil.isNull(paramMap.get("s_year"));
	
	CommonBean codeBean = CommonUtil.getCustomCodeDetail("CAL_CD",s_cal_cd);
	List<CommonBean> calDateList		= (List)request.getAttribute("calDateList");
	
	List<String> lYmd = new ArrayList<String>();
	
	for(int i=0;calDateList!=null&&i<calDateList.size();i++){
		CommonBean bean = calDateList.get(i);
		
		lYmd.add(bean.getCal_ymd());
	}
	
	String ex_yn = CommonUtil.isNull(codeBean.getC_etc_1());
	
	String m_cal_cd = "";
	String m_cal_nm = "";
	String cal_month = "";
	String cal_week = "";
	String cal_day = "";
	List<CommonBean> calBList = null;
	if("Y".equals(ex_yn)){
		List<CommonBean> calExList = CommonUtil.getCalExList(codeBean.getC_cd(),null);
		if(calExList.size()>0){
			m_cal_cd = CommonUtil.isNull(calExList.get(0).getM_cal_cd());
			m_cal_nm = CommonUtil.isNull(calExList.get(0).getM_cal_nm());
			cal_month = CommonUtil.isNull(calExList.get(0).getCal_month());
			cal_week = CommonUtil.isNull(calExList.get(0).getCal_week());
			cal_day = CommonUtil.isNull(calExList.get(0).getCal_day());
		}
		
		calBList = CommonUtil.getCustomCodeAndList("CAL_CD"
								,new String[]{"s_use_yn","s_c_etc_1"}
								,new String[]{"Y","N"}
							);
	}
	
	String adm = CommonUtil.isNull(paramMap.get("adm"));
	
	List<CommonBean> calYList = null;
	calYList = CommonUtil.getCalYList2(s_cal_cd);
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_cal_cd'  name='s_cal_cd' value='<%=s_cal_cd %>' />
	<input type='hidden' id='s_year'  name='s_year' value='<%=s_year %>' />
	<input type='hidden' id='adm'  name='adm' value='<%=adm %>' />
	<input type='hidden' id='SS_USER_GB'  name='SS_USER_GB' value='<%=SS_USER_GB %>' />

</form>
<form id="f_p" name="f_p" method="post" onsubmit="return false;">
	<input type='hidden' id='cal_cd'  name='cal_cd' value='<%=s_cal_cd %>' />
	<input type='hidden' id='cal_y'  name='cal_y' value='<%=s_year %>' />
	
	<input type='hidden' id='cal_ymds'  name='cal_ymds'  />
	
	<input type='hidden' id='m_cal_cd'  name='m_cal_cd'  />
	<input type='hidden' id='cal_month'  name='cal_month'  />
	<input type='hidden' id='cal_week'  name='cal_week'  />
	<input type='hidden' id='cal_day'  name='cal_day'  />
</form>

<table style='width:100%;height:100%;border:none;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='title_area' style="display: flex; justify-content: space-between; align-items: center;">
					<span>
						[<%=codeBean.getC_cd() %>] <%=codeBean.getC_nm() %> (<%=s_year %>)
					</span>
					
					<div style="display:flex; align-items:center; gap:8px;">
				    <div id="chkAll" style="visibility:hidden; cursor:pointer;">[전체]</div>
				
					    <select id='calYList' name='calYList' style='width:70px;'>  
					      <% 
						    java.util.Calendar cal = java.util.Calendar.getInstance();
						    int currentYear = cal.get(java.util.Calendar.YEAR);
						    int nextYear = currentYear + 1;
						
						    // 기존 DB에서 불러온 calYList 출력
						    for (int i=0; i<calYList.size(); i++) {
						      String y = calYList.get(i).getCal_y();
						      out.print("<option value='" + y + "'>" + y + "</option>");
						    }
						
						    // 현재년도 없으면 추가
						    boolean hasCurrent = false;
						    boolean hasNext = false;
						    for (int i=0; i<calYList.size(); i++) {
						      String y = calYList.get(i).getCal_y();
						      if (y.equals(String.valueOf(currentYear))) hasCurrent = true;
						      if (y.equals(String.valueOf(nextYear))) hasNext = true;
						    }
						
						    if (!hasCurrent) {
						      out.print("<option value='" + currentYear + "'>" + currentYear + "</option>");
						    }
						    if (!hasNext) {
						      out.print("<option value='" + nextYear + "'>" + nextYear + "</option>");
						    }
						  %>
					    </select>
					    
				    </div>
				</div>
			</h4>
		</td>
	</tr>
	<tr >
		<td style='vertical-align:top;' >
			
			
<table style='width:100%;height:100%;border:none;' >
<tr  >
<td style='vertical-align:top;padding:10 10 10 10'>

<table style='width:100%;height:100%;border:none;' >
<%
for(int iMon=0;iMon<12;iMon++){ 
	if(iMon==0) out.println("<tr>");
	if(iMon==6) out.println("</tr><tr height='15px'><td></td></tr><tr>");
	if(iMon==12) out.println("</tr>");
	
	%>
		<td style="vertical-align:top;">
		
<%
	Calendar cal2 = Calendar.getInstance();
	cal2.set(Calendar.YEAR,Integer.parseInt(s_year));
	cal2.set(Calendar.MONTH,iMon);
	cal2.set(Calendar.DATE,1);
	
	int iYear 		= cal2.get(Calendar.YEAR);
	int iMonth 		= cal2.get(Calendar.MONTH)+1;
	int iDayOfWeek 	= cal2.get(Calendar.DAY_OF_WEEK);
	int iMaxDay 	= cal2.getActualMaximum(Calendar.DAY_OF_MONTH);
	
	Vector vDate = new Vector();
	
	//first monday
	//if(iDayOfWeek==Calendar.SUNDAY) for(int i=0;i<6;i++) vDate.add("");
	//else for(int i=0;i<iDayOfWeek-2;i++) vDate.add("");
	
	//first sunday
	for(int i=0;i<iDayOfWeek-1;i++) vDate.add("");
	
	
	for(int i=1;i<=42;i++) vDate.add(Integer.toString(i));
%>
<div id='ly_mons<%=iMonth %>' class='ly_mons_wrap' >
<table width="100%" border="0" cellspacing="0" cellpadding="0">
	<tr>
		<td style='vertical-align:top;'>
			<div class='ly_mons' ><span><%=iMonth %></span>월</div>
		</td>
	</tr>
	<tr>
		<td style='vertical-align:top;padding:2px'>
			<table width="100%" border="0" cellspacing="1" cellpadding="1" bgcolor="#dcdcdc" >
				<tr height="25" align="center" bgcolor="#f1f1f1">
					<td style="color:red;"><div id='ly_<%=iMonth %>_1' class='ly_weeks' >일</div></td>
					<td ><div id='ly_<%=iMonth %>_2' class='ly_weeks' >월</div></td>
					<td ><div id='ly_<%=iMonth %>_3' class='ly_weeks' >화</div></td>
					<td ><div id='ly_<%=iMonth %>_4' class='ly_weeks' >수</div></td>
					<td ><div id='ly_<%=iMonth %>_5' class='ly_weeks' >목</div></td>
					<td ><div id='ly_<%=iMonth %>_6' class='ly_weeks' >금</div></td>
					<td style="color:blue;"><div id='ly_<%=iMonth %>_7' class='ly_weeks' >토</div></td>
				</tr>
				<tr height="20" bgcolor="#ffffff" align='center' >
				<%
				String sDay 	= "";
				boolean bLink 	= false;
				String strDate 	= "";
				int iTdCnt 		= 0;
				for (int i=0;i<=41;i++) {
					sDay = (String)vDate.get(i);
					if ( iMaxDay >= Integer.parseInt(sDay.equals("")?"0":sDay) ){
						bLink 		= true;
						strDate 	= iYear+"";
						if( iMonth < 10 ){
							strDate += ("0"+iMonth);
						}else{
							strDate += iMonth;
						}
						if( sDay.equals("") ){
							strDate += "00";
						}else{
							if( Integer.parseInt(sDay) < 10 ){
								strDate += ("0"+Integer.parseInt(sDay));
							}else{
								strDate += Integer.parseInt(sDay);
							}
							
						}
						
						
						if( (i%7)==0 ){
				%>
					<%iTdCnt++;%>
					<td >
						<%if( !"".equals(sDay) ){%>
							<div class='ly_<%=iMonth %>_<%=iTdCnt %>' >
								<div class='ly_dates' style="width:100%;height:100%;color:red;<%=( (lYmd.contains(strDate))? "background-color:#ffdab9;":"" ) %>" >
									<input type='hidden' name='chk_yn' value='<%=( (lYmd.contains(strDate))? "Y":"N" ) %>'  />
									<input type='hidden' name='cal_ymd' value='<%=strDate %>'  />
									<%=sDay%>
								</div>
							</div>
						<%} %>
						
					</td>
				<%		}else{
							iTdCnt++;
							if( iTdCnt==7 ){
				%>
							<td>
								<%if( !"".equals(sDay) ){%>
									<div class='ly_<%=iMonth %>_<%=iTdCnt %>' >
										<div class='ly_dates' style="width:100%;height:100%;color:blue;<%=( (lYmd.contains(strDate))? "background-color:#ffdab9;":"" ) %>" >
											<input type='hidden' name='chk_yn' value='<%=( (lYmd.contains(strDate))? "Y":"N" ) %>'  />
											<input type='hidden' name='cal_ymd' value='<%=strDate %>'  />
											<%=sDay%>
										</div>
									</div>
								<%} %>
								
							</td>
				<%			}else{
				%>
							<td>
								<%if( !"".equals(sDay) ){%>
									<div class='ly_<%=iMonth %>_<%=iTdCnt %>' >
										<div class='ly_dates' style="width:100%;height:100%;color:black;<%=( (lYmd.contains(strDate))? "background-color:#ffdab9;":"" ) %>" >
											<input type='hidden' name='chk_yn' value='<%=( (lYmd.contains(strDate))? "Y":"N" ) %>'  />
											<input type='hidden' name='cal_ymd' value='<%=strDate %>'  />
											<%=sDay%>
										</div>
									</div>
								<%} %>
								
							</td>
				<%			}
						}
						
						if( iMaxDay > Integer.parseInt(sDay.equals("")?"0":sDay) && iTdCnt==7 ){
							iTdCnt = 0;
							out.print("</tr><tr height='20' bgcolor='#ffffff' align='center' >");
						}
					}
					if( iMaxDay < Integer.parseInt(sDay.equals("")?"0":sDay) ){
						if( 0<iTdCnt && iTdCnt<7 ){
							for( int k=iTdCnt;k<7;k++ ) out.print("<td></td>");
						}
						break;
					}
				}
				%>
				</tr>
				
			</table>
		</td>
	</tr>
</table>
</div>
		
		</td>
	<%} %>
</table>

</td></tr></table>
			
			
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4  class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area' >
					<%if("99".equals(SS_USER_GB)){ %>
					<div style='float:left'>
						<span style='color:red;'>*캘린더의 확장여부 변경시 새로고침후 편집하세요.</span>
					</div>
					
					<%if("Y".equals(ex_yn)){ %>
					[ 기본캘린더 : <%=CommonUtil.isNull(m_cal_nm,"-") %> ]
					<%} %>
					
					<span id='btn_modify' >편집</span>
					<span id='btn_cancel' style='display:none'>취소</span>
					<span id='btn_udt' style='display:none'>저장</span>
					<%} %>
				</div>
			</h4>
		</td>
	</tr>
</table>

<div id="dl_ex" style='overflow:hidden;display:none;padding:0;'>
	<table style='width:100%;height:100%;border:none;'>
	<tr>
		<td id='ly_g_ex' style='vertical-align:top;' >
			<div id="g_ex" class="ui-widget-header ui-corner-all" ></div>
		</td>
	</tr>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h5 class="ui-widget-header ui-corner-all" >
				<div align='right' class='btn_area_s' >
					<span id='btn_udt_e' >저장</span>
				</div>
			</h5>
		</td>
	</tr>
	</table>
</div>

<script type='text/javascript'>
<!--
	$(document).ready(function(){
		
		$( "#btn_modify" ).button().unbind('click').click(function(){
			$(this).hide();
			$("#calYList").hide();
			
			<%if("Y".equals(ex_yn)){%>
				popEx();
				return false;
			<%}%>
			
			$( "#btn_add" ).hide();
			$( "#btn_cancel" ).show();
			$( "#btn_udt" ).show();
			
// 			$("#chkAll").show().css({'cursor':'pointer'}).unbind('click').click(function(){ 
			$("#chkAll").css({'visibility':'visible', 'cursor':'pointer'}).unbind('click').click(function(){;
				$(".ly_dates").each(function(i){
					if($(this).find("[name='chk_yn']").val()=='N'){
						$(this).css({'background-color':'#ffdab9'});
						$(this).find("[name='chk_yn']").val('Y');
						
					}else{
						$(this).css({'background-color':'#ffffff'});
						$(this).find("[name='chk_yn']").val('N');
					}
				});
			});
			
			$( ".ly_dates" ).css({'cursor':'pointer'}).unbind('click').click(function(){
				if($(this).find("[name='chk_yn']").val()=='N'){
					$(this).css({'background-color':'#ffdab9'});
					$(this).find("[name='chk_yn']").val('Y');
					
				}else{
					$(this).css({'background-color':'#ffffff'});
					$(this).find("[name='chk_yn']").val('N');
				}
				
			});
			
			$( ".ly_mons" ).css({'cursor':'pointer'}).unbind('click').click(function(){
				$('#ly_mons'+$(this).find('span').text()).find(".ly_dates").each(function(i){
					if($(this).find("[name='chk_yn']").val()=='N'){
						$(this).css({'background-color':'#ffdab9'});
						$(this).find("[name='chk_yn']").val('Y');
						
					}else{
						$(this).css({'background-color':'#ffffff'});
						$(this).find("[name='chk_yn']").val('N');
					}
				});
				
			});
			
			$( ".ly_weeks" ).css({'cursor':'pointer'}).unbind('click').click(function(){
				$('.'+$(this).attr('id')).each(function(i){
					if($(this).find(".ly_dates").find("[name='chk_yn']").val()=='N'){
						$(this).find(".ly_dates").css({'background-color':'#ffdab9'});
						$(this).find(".ly_dates").find("[name='chk_yn']").val('Y');
						
					}else{
						$(this).find(".ly_dates").css({'background-color':'#ffffff'});
						$(this).find(".ly_dates").find("[name='chk_yn']").val('N');
					}
				});
				
			});
		});
		
		$( "#btn_cancel" ).button().unbind('click').click(function(){
			goSearch();  
		});
		
		$( "#btn_udt" ).button().unbind('click').click(function(){
			$("[name='chk_yn']" ).each(function(i){
				if($(this).val()=='Y'){
					if($('#cal_ymds').val()==''){
						$('#cal_ymds').val($("[name='cal_ymd']" ).eq(i).val());
					}else{
						$('#cal_ymds').val($('#cal_ymds').val()+','+$("[name='cal_ymd']" ).eq(i).val());
					}
					
				} 
			});
			
			if($('#cal_ymds').val()==''){
				alert("<%=CommonUtil.getMessage("ERROR.15") %>");
				return false;
			}
			
			goPrc('i');
		});
		
		var s_year = "<%= CommonUtil.isNull(paramMap.get("s_year")) %>";
		var s_cal_cd = "<%= CommonUtil.isNull(paramMap.get("s_cal_cd")) %>";
		
        $('#calYList').val(s_year);  
        
        $("#calYList").unbind('change').change(function() {
        	
        	try{viewProgBar(true);}catch(e){}
        	
        	var s_year = $(this).val();
            var s_cal_cd = "<%= s_cal_cd %>";
            var adm = "<%= adm %>";
            
            location.href = '<%=sContextPath%>/works.do?c=a0401&s_cal_cd=' + s_cal_cd + '&s_year=' + s_year + '&adm=' + adm;
    					
			try{viewProgBar(false);}catch(e){}
		});
        
	});
		
	
	function goSearch(){
		
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>"; 
		f_s.submit();
	}
	
	function goPrc(flag){
		
		var f_p = document.f_p;
		
		try{viewProgBar(true);}catch(e){}
		f_p.target = prcFrameId;
		f_p.action = "<%=sContextPath %>/works.do?c=a0401_p&flag="+flag; 
		f_p.submit();
	}
	
	function popEx(){
		
		var headerObj = new Array();
		var gridObj_s = {
			id : "g_ex"
			,colModel:[
				{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구분',width:80,headerCssClass:'cellCenter',cssClass:'cellCenter'}
	   		,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내용',width:400,headerCssClass:'cellCenter',cssClass:'cellLeft'}
	   		
	   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			]
			,rows:[]
			,vscroll:false
			,rowHeight:45
		};
		
		$('#'+gridObj_s.id).width(400);
		viewGrid_1(gridObj_s,'ly_'+gridObj_s.id);
		
		var sTmp = "";
		var rowsObj = new Array();
		
		sTmp = "";
		sTmp += "<div ><select id='i_m_cal_cd' style='width:100%;'><option value=''>--</option>";
		<%
			for(int i=0;calBList!=null&&i<calBList.size();i++){
				if("ETC".equals(calBList.get(i).getC_cd())) continue;
				out.println("sTmp += \"<option value='"+calBList.get(i).getC_cd()+"'>"+calBList.get(i).getC_nm()+"</option>\"");
			}
		%>
		sTmp += "</select></div>";
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"기본캘린더",'c_2':sTmp	
		});
		
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"월",'c_2':"<div style='color:red'>예) 1,2,3,4,5,6,7,8,9,10,11,12</div><div class='gridInput_area' ><input type='text' id='i_cal_month' class='ime_disabled' style='width:100%;'></div>"	
		});
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"요일",'c_2':"<div style='color:red'>예) 일,월,화,수,목,금,토 (금+,금- : 휴일일 경우 익영업일,전영업일)</div><div class='gridInput_area' ><input type='text' id='i_cal_week' style='width:100%;'></div>"	
		});
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"일",'c_2':"<div style='color:red'>예) F0,15,L1,W1,WL -> 첫째일,15일,마지막일(-1),1주차,마지막주차</div><div class='gridInput_area' ><input type='text' id='i_cal_day' class='ime_disabled' style='width:100%;'></div>"	
		});
		
		sTmp = "";
		sTmp += "<select id='i_cal_shift' style='width:50%;'>";
		sTmp += "<option value='1'>사용 안함</option>";
		sTmp += "<option value='2'>캘린더 기준으로 Shift</option>";
		sTmp += "<option value='3'>일자 기준으로 Shift</option>";
		sTmp += "</select>";
		sTmp += "&nbsp;";
		sTmp += "<select id='i_cal_shift_num' style='width:10%;'>";

		<%
			for(int i = -6; i < 7; i++ ) {
				
				if (i == 0) {
					out.println("sTmp += \"<option value='" + i + "' selected>" + i + "</option>\"");
				} else {
					out.println("sTmp += \"<option value='" + i + "'>" + i + "</option>\"");
				}
			}
		%>

		sTmp += "</select>";
		
		rowsObj.push({'grid_idx':rowsObj.length
			,'c_1':"Shift",'c_2':"<div style='color:red'>예) [영업일] 선택 후 [-1] -> 영업일 기준 하루씩 왼쪽으로 이동</div><div class='gridInput_area' >"
			+ sTmp
			+ "</div>"	
		});
		
		gridObj_s.rows = rowsObj;
		setGridRows(gridObj_s);
		
		setSelectedValue(document.getElementById('i_m_cal_cd'),'<%=m_cal_cd %>');
		$('#i_cal_month').val('<%=cal_month %>');
		$('#i_cal_week').val('<%=cal_week %>');
		$('#i_cal_day').val('<%=cal_day %>');
		
		initIme();
		
		dlPop02('dl_ex',"확장설정",510,305,false,function(){$('#btn_modify').show();});
		
		$( "#btn_udt_e" ).button().unbind('click').click(function(){
			if( isNullInput($('#i_m_cal_cd'),'<%=CommonUtil.getMessageSplit("ERROR.PARAM.01","[기본캘린더]","") %>') ) return false;
			
			$('#m_cal_cd').val($('#i_m_cal_cd').val());
			$('#cal_month').val($('#i_cal_month').val());
			$('#cal_week').val($('#i_cal_week').val());
			$('#cal_day').val($('#i_cal_day').val());
			
			goPrc('e');
		});
	
	}
//-->
</script>

