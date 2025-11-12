<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String aGb[] = null;
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	
// 	String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	String s_data_center 	= CommonUtil.getMessage("CTM.DATA_CENTER").split(",")[0];
	String s_cal_cd 		= CommonUtil.isNull(paramMap.get("cal_cd"));
	String s_year 			= CommonUtil.isNull(paramMap.get("cal_y"));
	
	List<String> lYmd 		= CtmEmDb.getInstance().getCalDateList2(paramMap);
	
	CommonBean codeBean 	= CommonUtil.getCustomCodeDetail("CAL_CD",s_cal_cd);
	List<CommonBean> calDateList		= (List)request.getAttribute("calDateList");

	List<String> lYmd_earz = new ArrayList<String>();
	for(int i=0;calDateList!=null&&i<calDateList.size();i++){
		CommonBean bean = calDateList.get(i);
		lYmd_earz.add(bean.getCal_ymd());
	}
	
%>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_job_kind'  name='s_job_kind' value='<%=s_job_kind %>' />
	
	<input type='hidden' id='s_data_center'  name='s_data_center' value='<%=s_data_center %>' />
	<input type='hidden' id='s_cal_cd'  name='s_cal_cd' value='<%=s_cal_cd %>' />
	<input type='hidden' id='s_year'  name='s_year' value='<%=s_year %>' />

</form>

<table style='width:50%;height:100%;border:none;float:left;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
<%-- 					[<%=CommonUtil.getMessage("CTM."+s_data_center+".NM") %>] <%=s_cal_cd %> (<%=s_year %>) --%>
					[CTM]<%=s_cal_cd %> (<%=s_year %>)
					<div id='chkAll' style='display:none;padding-right:10px;float:right;'>
						[전체]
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
	Calendar cal = Calendar.getInstance();
	cal.set(Calendar.YEAR,Integer.parseInt(s_year));
	cal.set(Calendar.MONTH,iMon);
	cal.set(Calendar.DATE,1);
	
	int iYear 		= cal.get(Calendar.YEAR);
	int iMonth 		= cal.get(Calendar.MONTH)+1;
	int iDayOfWeek 	= cal.get(Calendar.DAY_OF_WEEK);
	int iMaxDay 	= cal.getActualMaximum(Calendar.DAY_OF_MONTH);
	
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
<!-- 					<span id='btn_sync' style=''>등록</span> -->
				</div>
			</h4>
		</td>
	</tr>
</table>


<!-- 우측 -->
<table style='width:50%;height:100%;border:none;float:right;'>
	<tr style='height:10px;'>
		<td style='vertical-align:top;height:0px;'>
			<h4 class="ui-widget-header ui-corner-all"  >
				<div class='title_area' >
<%-- 					[<%=CommonUtil.getMessage("CTM."+s_data_center+".NM") %>] <%=s_cal_cd %> (<%=s_year %>) --%>
					[EZRA]<%=s_cal_cd %> (<%=s_year %>)
					<div id='chkAll' style='display:none;padding-right:10px;float:right;'>
						[전체]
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
	Calendar cal = Calendar.getInstance();
	cal.set(Calendar.YEAR,Integer.parseInt(s_year));
	cal.set(Calendar.MONTH,iMon);
	cal.set(Calendar.DATE,1);
	
	int iYear 		= cal.get(Calendar.YEAR);
	int iMonth 		= cal.get(Calendar.MONTH)+1;
	int iDayOfWeek 	= cal.get(Calendar.DAY_OF_WEEK);
	int iMaxDay 	= cal.getActualMaximum(Calendar.DAY_OF_MONTH);
	
	Vector vDate = new Vector();
	
	//first monday
	//if(iDayOfWeek==Calendar.SUNDAY) for(int i=0;i<6;i++) vDate.add("");
	//else for(int i=0;i<iDayOfWeek-2;i++) vDate.add("");
	
	//first sunday
	for(int i=0;i<iDayOfWeek-1;i++) vDate.add("");
	
	
	for(int i=1;i<=42;i++) vDate.add(Integer.toString(i));
%>
<div id='ly_mons<%=iMonth %>2' class='ly_mons_wrap' >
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
				String sDay2 	= "";
				boolean bLink2 	= false;
				String strDate2 	= "";
				int iTdCnt2 		= 0;
				for (int i=0;i<=41;i++) {
					sDay2 = (String)vDate.get(i);
					if ( iMaxDay >= Integer.parseInt(sDay2.equals("")?"0":sDay2) ){
						bLink2 		= true;
						strDate2 	= iYear+"";
						if( iMonth < 10 ){
							strDate2 += ("0"+iMonth);
						}else{
							strDate2 += iMonth;
						}
						if( sDay2.equals("") ){
							strDate2 += "00";
						}else{
							if( Integer.parseInt(sDay2) < 10 ){
								strDate2 += ("0"+Integer.parseInt(sDay2));
							}else{
								strDate2 += Integer.parseInt(sDay2);
							}
							
						}
						
						
						if( (i%7)==0 ){
				%>
					<%iTdCnt2++;%>
					<td >
						<%if( !"".equals(sDay2) ){%>
							<div class='ly_<%=iMonth %>_<%=iTdCnt2 %>' >
								<div class='ly_dates' style="width:100%;height:100%;color:red;<%=( (lYmd_earz.contains(strDate2))? "background-color:#ffdab9;":"" ) %>" >
									<input type='hidden' name='chk_yn' value='<%=( (lYmd.contains(strDate2))? "Y":"N" ) %>'  />
									<input type='hidden' name='cal_ymd' value='<%=strDate2 %>'  />
									<%=sDay2%>
								</div>
							</div>
						<%} %>
						
					</td>
				<%		}else{
							iTdCnt2++;
							if( iTdCnt2==7 ){
				%>
							<td>
								<%if( !"".equals(sDay2) ){%>
									<div class='ly_<%=iMonth %>_<%=iTdCnt2 %>' >
										<div class='ly_dates' style="width:100%;height:100%;color:blue;<%=( (lYmd_earz.contains(strDate2))? "background-color:#ffdab9;":"" ) %>" >
											<input type='hidden' name='chk_yn' value='<%=( (lYmd_earz.contains(strDate2))? "Y":"N" ) %>'  />
											<input type='hidden' name='cal_ymd' value='<%=strDate2 %>'  />
											<%=sDay2%>
										</div>
									</div>
								<%} %>
								
							</td>
				<%			}else{
				%>
							<td>
								<%if( !"".equals(sDay2) ){%>
									<div class='ly_<%=iMonth %>_<%=iTdCnt2 %>' >
										<div class='ly_dates' style="width:100%;height:100%;color:black;<%=( (lYmd_earz.contains(strDate2))? "background-color:#ffdab9;":"" ) %>" >
											<input type='hidden' name='chk_yn' value='<%=( (lYmd_earz.contains(strDate2))? "Y":"N" ) %>'  />
											<input type='hidden' name='cal_ymd' value='<%=strDate2 %>'  />
											<%=sDay2%>
										</div>
									</div>
								<%} %>
								
							</td>
				<%			}
						}
						
						if( iMaxDay > Integer.parseInt(sDay2.equals("")?"0":sDay2) && iTdCnt2==7 ){
							iTdCnt2 = 0;
							out.print("</tr><tr height='20' bgcolor='#ffffff' align='center' >");
						}
					}
					if( iMaxDay < Integer.parseInt(sDay2.equals("")?"0":sDay2) ){
						if( 0<iTdCnt2 && iTdCnt2<7 ){
							for( int k=iTdCnt2;k<7;k++ ) out.print("<td></td>");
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
					<span id='btn_sync' style=''>동기화</span>
				</div>
			</h4>
		</td>
	</tr>
</table>


<script type='text/javascript'>
<!--
	$(document).ready(function(){
		
		$( "#btn_sync" ).button().unbind('click').click(function(){
			
			if(!confirm("동기화 하시겠습니까?")){
				return;
			}
			
			goSync();
		});
		
	});
		
	
	function goSearch(cal_cd, cal_y){
		var f_s = document.f_s;
		
		f_s.target = "_self";
		f_s.action = "<%=sContextPath %>/works.do?c=<%=c %>&cal_cd="+cal_cd+"&cal_y="+cal_y;
<%-- 		f_s.action = "<%=sContextPath %>/works.do?c=ctmCalSync"; --%>
		f_s.submit();
	}
	
	function goSync(){
		var f = document.f_s;

		try{viewProgBar(true);}catch(e){}
		f.target = prcFrameId;
		f.action = "<%=sContextPath %>/works.do?c=ctmCalSync_ctm";
		f.submit();
	}
	
//-->
</script>

