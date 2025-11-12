<%@page import="net.sf.json.JSONArray"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/jsp/works/common/inc/header.jsp"%>

<%
	Map<String, Object> paramMap = CommonUtil.collectParameters(request);
	String c = CommonUtil.isNull(paramMap.get("c"));
	String gridId = "g_"+c;
	
	String s_job_kind = CommonUtil.isNull(paramMap.get("s_job_kind"));
	String s_data_center = CommonUtil.isNull(paramMap.get("s_data_center"));
	String s_ctm_sched_table = CommonUtil.isNull(paramMap.get("s_ctm_sched_table"));
	String s_job_ids = CommonUtil.isNull(paramMap.get("s_job_ids"));
	String s_ver_seq = CommonUtil.isNull(paramMap.get("s_ver_seq"));
	String s_job_id = CommonUtil.isNull(paramMap.get("s_job_id"));
	String apply_gb = CommonUtil.isNull(paramMap.get("apply_gb"));
	String s_doc_cd = CommonUtil.isNull(paramMap.get("s_doc_cd"));
	
	String s_ctm_table_id = CommonUtil.isNull(paramMap.get("s_ctm_table_id"));
	String s_ctm_job_id = CommonUtil.isNull(paramMap.get("s_ctm_job_id"));

	String select_name_array[] = CommonUtil.getMessage("CTM.SELECT.NAME").split(",");
	String check_name_array[] = CommonUtil.getMessage("CTM.CHECK.NAME").split(",");
	String month_type_name_array[] = CommonUtil.getMessage("CTM.MONTH.TYPE.NAME").split(",");
	
	String new_day_h = CommonUtil.getCustomCodeSV("NEW_DAY_H");
	String curOrderYmd = CommonUtil.getCurOrderYmd(new_day_h);
	
	String cur_year = CommonUtil.getCurDate("Y");
	String next_year = Integer.toString(Integer.parseInt(CommonUtil.getCurDate("Y"))+1);
%>
<style type="text/css">
.cellTitle_1{
	height:20px;
	border-bottom:1px solid silver !important;
	text-align:left;
	padding:3px 0px 0px 0px; 
}
.cellTitle_1_noline{
	height:21px;
	text-align:left;
	padding:3px 0px 0px 0px; 
}
</style>

<form id="f_s" name="f_s" method="post" onsubmit="return false;">
	<input type='hidden' id='s_data_center' name='s_data_center' value='<%=s_data_center %>' />
	<textarea id='s_job_ids' name='s_job_ids' style='display:none;' ><%=s_job_ids %></textarea>
	
	<input type='hidden' id='apply_gb' name='apply_gb' value='<%=apply_gb %>' />
	<input type='hidden' id='s_doc_cd' name='s_doc_cd' value='<%=s_doc_cd %>' />
	
	<input type='hidden' id='s_job_id' name='s_job_id' value='<%=s_job_id %>' />
	<input type='hidden' id='s_ver_seq' name='s_ver_seq' value='<%=s_ver_seq %>' />
</form>

<form id="f_1" name="f_1" method="post" onsubmit="return false;" style='width:100%;height:100%;'>
<input type='hidden' name='flag' id='flag' />
<input type='hidden' name='ver_seq' id='ver_seq' value="<%=s_ver_seq %>" />

<input type='hidden' name='data_center' value='<%=s_data_center %>' />
<input type='hidden' name='ctm_sched_table' value='<%=s_ctm_sched_table %>' />

<input type="hidden" name="from_time" id="from_time" />
<input type="hidden" name="to_time" id="to_time" />
<!-- 
<input type="hidden" name="late_sub" id="late_sub" />
<input type="hidden" name="late_time" id="late_time" />

<input type='hidden' name='shout_when_cond' id='late_sub_when_cond' disabled />
<input type='hidden' name='shout_time' id='late_sub_shout_time' disabled />
<input type='hidden' name='shout_dest' id='late_sub_shout_dest' disabled />
<input type='hidden' name='shout_urgency' id='late_sub_urgency' disabled />
<input type='hidden' name='shout_message' id='late_sub_message' disabled />
<input type='hidden' name='shout_when_cond' id='late_time_when_cond' disabled />
<input type='hidden' name='shout_time' id='late_time_shout_time' disabled />
<input type='hidden' name='shout_dest' id='late_time_shout_dest' disabled />
<input type='hidden' name='shout_urgency' id='late_time_urgency' disabled />
<input type='hidden' name='shout_message' id='late_time_message' disabled />
<input type='hidden' name='shout_when_cond' id='late_exec_when_cond' disabled />
<input type='hidden' name='shout_time' id='late_exec_shout_time' disabled />
<input type='hidden' name='shout_dest' id='late_exec_shout_dest' disabled />
<input type='hidden' name='shout_urgency' id='late_exec_urgency' disabled />
<input type='hidden' name='shout_message' id='late_exec_message' disabled />
 -->

<input type='hidden' name='sms_yn' value='Y' />
<input type='hidden' name='sms_yn_1' value='N' />
<input type='hidden' name='sms_yn_2' value='N' />
<input type='hidden' name='sms_yn_3' value='N' />

<input type='hidden' name='email_yn' value='Y' />
<input type='hidden' name='email_yn_1' value='N' />
<input type='hidden' name='email_yn_2' value='N' />
<input type='hidden' name='email_yn_3' value='N' />

<input type='hidden' name='msg_yn' value='Y' />
<input type='hidden' name='msg_yn_1' value='N' />
<input type='hidden' name='msg_yn_2' value='N' />
<input type='hidden' name='msg_yn_3' value='N' />

<input type='hidden' name='cyclic_interval_sequence' id='cyclic_interval_sequence' />
<input type='hidden' name='cyclic_specific_times' id='cyclic_specific_times' />

<input type="hidden" id="appl_type" name="appl_type" value="" />
<input type="hidden" id="appl_form" name="appl_form" value="" />

<input type='hidden' name='author' id='author' value="<%=CommonUtil.isNull(SS_USER_ID) %>" />

<div id="aft_set_var_list" style="display:none;"></div>

<div id="set_var_div" style="position:absolute; width:750px;left:120px;top:50px; z-index:99; border:3px solid #807e7a; background-color:#ffffff; display:none;">
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td colspan="2" style="border-bottom:1px solid #cccccc">
                <table border="0" cellpadding="0" cellspacing="0" width="100%">
                    <tr>
                        <td class="txt_title3" height="30" style='text-align:center;'>
                            <strong>Parameters 설명</strong>
                        </td>
                        <td width="27">
                            <img alt="닫기" height="20" onClick="set_var_div.style.display='none'" src="/imgs/btn_layerclose02.gif" style="cursor:hand;" width="20"/>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td class="txt_title3" style="padding:15px 15px 5px 5px; line-height:30px;">
                <div style='height:350px;overflow-y:scroll;'>
                    <table border='0' cellpadding='1' cellspacing='1' width='100%' style="background-color: aliceblue;">
                        <tr class='tbl_list_title'>
                            <td style='width:80px'>NAME</td>
                            <td style='width:120px'>VALUE</td>
                            <td>DESC</td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM1</td>
                            <td>%%$ODATE</td>
                            <td style='text-align:left;padding-left:5px;'>작업이 오더된 날짜 (YYYYMMDD)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM2</td>
                            <td>%%$PREV</td>
                            <td style='text-align:left;padding-left:5px;'>작업이 오더된 전 날짜 ODATE (YYYYMMDD)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM3</td>
                            <td>%%$DATE</td>
                            <td style='text-align:left;padding-left:5px;'>현주날자 CURRENTDATE (YYYYMMDD) (YYYYMMDD)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM4</td>
                            <td>%%$OYEAR</td>
                            <td style='text-align:left;padding-left:5px;'>작업이 오더된 년도(YYYY)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM5</td>
                            <td>%%$RDATE</td>
                            <td style='text-align:left;padding-left:5px;'>등록일자 RDATE (YYYYMMDD)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM6</td>
                            <td>%%$YEAR</td>
                            <td style='text-align:left;padding-left:5px;'>등록년도 RYEAR (YYYY)</td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM7</td>
                            <td>%%$YEAR</td>
                            <td style='text-align:left;padding-left:5px;'>현재년도(YYYY)</td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM8</td>
                            <td>%%$APPLGROUP</td>
                            <td style='text-align:left;padding-left:5px;'>작업이 속한 그룹 이름 APPLGROUP(그룹명)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM9</td>
                            <td>%%$APPLIC</td>
                            <td style='text-align:left;padding-left:5px;'>작업이 속한 application 이름 APPLIC(application명)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM10</td>
                            <td>%%$CENT</td>
                            <td style='text-align:left;padding-left:5px;'>현재 년도의 앞 두자리 CENT (YY)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM11</td>
                            <td>%%$CYCLICV</td>
                            <td style='text-align:left;padding-left:5px;'>작업의 반복(CYCLICV)의 여부 (Y|N)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM12</td>
                            <td>%%$DATACENTER</td>
                            <td style='text-align:left;padding-left:5px;'>CONTROL DATACENTER명(데이터 센터명)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM13</td>
                            <td>%%$DAY</td>
                            <td style='text-align:left;padding-left:5px;'>현재 날자 두자리 DAY (DD)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM14</td>
                            <td>%%$GROUP_ORDID</td>
                            <td style='text-align:left;padding-left:5px;'>오더된 작업의 그룹정보 GROUP(그룹명)</td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM15</td>
                            <td>%%$JOBNAME</td>
                            <td style='text-align:left;padding-left:5px;'>등록한 작업명 명JOBNAME (작업명)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM16</td>
                            <td>%%$JULDAY</td>
                            <td style='text-align:left;padding-left:5px;'>올해의 현재 시스템 일 (율리우스 형식). (nnn)</td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM17</td>
                            <td>%%$MEMLIB</td>
                            <td style='text-align:left;padding-left:5px;'>해당 작업 쉘, 스크립트가 있는 위치 (경로)</td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM18</td>
                            <td>%%$MONTH</td>
                            <td style='text-align:left;padding-left:5px;'>현재 월 두자리 (mm)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM19</td>
                            <td>%%$NEXT</td>
                            <td style='text-align:left;padding-left:5px;'>해당 작업 의 다음 수행일자 (yymmdd)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM21</td>
                            <td>%%$MONTH</td>
                            <td style='text-align:left;padding-left:5px;'>오더된 작업의 월 두지리 (mm)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM22</td>
                            <td>%%$OJULDAY</td>
                            <td style='text-align:left;padding-left:5px;'>올해의 작업 스케쥴 줄리언 형식 (nnn)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM23</td>
                            <td>%%$ORDERID</td>
                            <td style='text-align:left;padding-left:5px;'>작업 오더한 계정ID (nnnnnn)</td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM24</td>
                            <td>%%$OWDAY</td>
                            <td style='text-align:left;padding-left:5px;'>금주의 원래 작업 지정일 [1= Sun., 2= Mon., and 0=Sat] (d)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM25</td>
                            <td>%%$OWNER</td>
                            <td style='text-align:left;padding-left:5px;'>작업 담당자ID (담당자ID)</td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM26</td>
                            <td>%%$OYEAR</td>
                            <td style='text-align:left;padding-left:5px;'>오더된 작업 년도 두자리 (yy)</td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM27</td>
                            <td>%%$POSTCMD</td>
                            <td style='text-align:left;padding-left:5px;'>작업 등록후 즉시 수행[긴급작업해당]<br/>[MEMNAME에 의해 정의.반환 코드는 무시됩니다,SYSOUT 없음] (command명령)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM28</td>
                            <td>%%$PRECMD</td>
                            <td style='text-align:left;padding-left:5px;'>작업 등록 후 스케쥴링 무시하고 금일 한번 수행 [정기오더]
                                <br/>[MEMNAME에 의해 정의.반환 코드는 무시됩니다,SYSOUT 없음] (command명령)</td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM29</td>
                            <td>%%$RUNCOUNT</td>
                            <td style='text-align:left;padding-left:5px;'>작업 반복 횟수 확인 (nnn)
                            </td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM30</td>
                            <td>%%$SCHEDTAB</td>
                            <td style='text-align:left;padding-left:5px;'>작업 테이블 명 (테이블명)</td>
                        </tr>
                        <tr class='tbl_list'>
                            <td>%%PARM31</td>
                            <td>%%$WDAY</td>
                            <td style='text-align:left;padding-left:5px;'>금주의 현재 시스템 일 [1 = 일, 2 = 월] (n)</td>
                        </tr>
                    </table>
                </div>
            </td>
        </tr>
    </table>
</div>

<div id="month_days_div" style="position:absolute;overflow-y:scroll;width:500px;left:300px;top:50px;height:420px; z-index:99; border:3px solid #807e7a; background-color:#ffffff; display:none;">
	<table width="100%" border="0" cellspacing="0" cellpadding="0">
	<tr>
		<td style="border-bottom:1px solid #cccccc" colspan="2">
			<table width="100%" border="0" cellspacing="0" cellpadding="0">
			<tr>
				<td height="30" class="txt_title3">&nbsp;&nbsp;<strong>Calendar 옵션 사용에 관한 내용 입니다.</strong><br></td>
				<td width="27">
					<img src="/imgs/btn_layerclose02.gif" alt="닫기" width="20" height="20" onClick="month_days_div.style.display='none'" style="cursor:hand;" />
				</td>
			</tr>
			</table>
		</td>
	</tr>
	<tr>
		<td style="solid #cccccc"><strong><br>실행 날짜</strong></td>
	</tr>
	<tr>
		<td style="padding:5px 5px 5px 5px; line-height:28px;" class="txt_title3" align="left">
			<font color="red">* 날짜, +, -, <, >, D, -D, L, -L 옵션 등을 입력</font><br>
			1. +n : Calendar의 영업일 에 해당일자를 +<br>
			2. -n : Calendar의 영업일 에 해당일자를 -<br>
			3. >n : Calendar에서 해당 영업일자의 익일만 수행(당일포함)<br>
			4. &#60;n : Calendar에서 해당 영업일자의 전일만 수행(당일포함)<br>
			5. Dn : Calendar에서 영업일 중 n번째 영업일만 수행<br>
			6. -Dn : Calendar에서 영업일 중 n번째 영업일만 빼고 수행<br>
			7. Ln : Calendar에서 마지막 영업일 중 n번째 영업일만 수행<br>
			8. -Ln : Calendar에서 마지막 영업일 중 n번째 영업일만 빼고 수행<br><br>
		</td>
	</tr>
	<tr>
		<td style="solid #cccccc"><strong>수행 범위일</strong></td>
	</tr>
	<tr>
		<td style="padding:5px 5px 5px 5px; line-height:28px;" class="txt_title3" align="left">
			FROM ~ TO : 시작일로 부터 종료일까지 영업일에 수행
		</td>
	</tr>	
	</table>
</div>

<table style='width:100%;height:100%;border:none;' >
	<tr>
		<td style='vertical-align:top;width:200px;' >
			<table class='sub_table' style='width:100%;border:none;'>
				<tr style='height:10px;'>
					<td style='vertical-align:top;' >
						<h4  class="ui-widget-header ui-corner-all"  >
							<div class='title_area' >
								<%=CommonUtil.getMessage("CTM."+s_data_center+".NM")  %>
							</div>
						</h4>
					</td>
				</tr>
				<tr>
					<td id='ly_g_m' style='vertical-align:top;' >
						<div id="g_m" class="ui-widget-header ui-corner-all" ></div>
					</td>
				</tr>
				<tr style='height:10px;'>
					<td style='vertical-align:top;height:0px;'>
						<h4  class="ui-widget-header ui-corner-all" >
							<div align='right' class='btn_area' >
								<div id='ly_total_cnt' style='padding-top:5px;float:left;'></div>
								
							</div>
						</h4>
					</td>
				</tr>
			</table>
		</td>
		<td>
			<table style='width:100%;height:100%;border:none;'>
				<tr>
					<td id='td_detail' style='vertical-align:top;' >
						<div id='ly_detail' style='overflow-y:scroll;overflow-x:hidden;'>
							<table style='width:100%;height:100%;border:none;'>
								
								<!-- <colgroup>
									<col width="50%;" />
									<col width="50%;" />
								</colgroup> -->
								
								<tr style='height:10px;'>
									<td colspan="2" style='vertical-align:top;'>
										<h4 class="ui-widget-header ui-corner-all"  >
											<div class='title_area' >
												<span>기본정보</span>
											</div>
										</h4>
									</td>
								</tr>
								<tr style='height:380px;'>
									<td colspan="2" id='ly_<%=gridId %>_basic' style='vertical-align:top;'>
										<div id="<%=gridId %>_basic" class="ui-widget-header ui-corner-all" ></div>
									</td>
								</tr>
								<tr style='height:10px;'>
									<td colspan="2" style='vertical-align:top;'>
										<h4 class="ui-widget-header ui-corner-all"  >
											<div class='title_area' >
												<span>스케줄</span>
											</div>
										</h4>
									</td>
								</tr>
								<tr style='height:130px;'>
									<td colspan="2" id='ly_<%=gridId %>_schedule' style='vertical-align:top;'>
										<div id="<%=gridId %>_schedule" class="ui-widget-header ui-corner-all" ></div>
									</td>
								</tr>
								<tr>
									<td colspan="2" style='vertical-align:top;'>
										<table style='width:100%;border:none;'>
											<tr style='height:10px;'>
												<td style='vertical-align:top;width:50%;height:10px;' >
													<h4 class="ui-widget-header ui-corner-all"  >
														<div class='title_area' >
															<span>선행</span>
															<span style='float:right;'>
																<a href="#" class="icon_03_add" action="cond_i_add" title="추가" style="height:15px;"></a>
																<a href="#" class="icon_03_del" action="cond_i_del" title="제외" style="height:15px;"></a>
															</span>
														</div>
													</h4>
												</td>
												<td style='vertical-align:top;width:50%;height:10px;' >
													<h4 class="ui-widget-header ui-corner-all"  >
														<div class='title_area' >
															<span>후행</span>
															<span style='float:right;'>
																MAYBE COND : <input type="checkbox" id="chk_maybe_cond" />
																<!-- <a href="#" class="icon_03_add" action="cond_o_add" title="추가" style="height:15px;"></a>
																<a href="#" class="icon_03_del" action="cond_o_del" title="제외" style="height:15px;"></a> -->
															</span>
														</div>
													</h4>
												</td>
											</tr>
										</table>
									</td>
								</tr>
								<tr>
									<td colspan="2" style='vertical-align:top;'>
										<table style='width:100%;border:none;'>
											<tr>
												<td id='ly_<%=gridId %>_condition_i' style='vertical-align:top;width:50%;height:110px;' >
													<div id="<%=gridId %>_condition_i" class="ui-widget-header ui-corner-all" ></div>
												</td>
												<td id='ly_<%=gridId %>_condition_o' style='vertical-align:top;width:50%;height:110px;' >
													<div id="<%=gridId %>_condition_o" class="ui-widget-header ui-corner-all" ></div>
												</td>
											</tr>
										</table>
									</td>
								</tr>
								<tr style='height:10px;'>
									<td colspan="2" style='vertical-align:top;'>
										<h4 class="ui-widget-header ui-corner-all"  >
											<div class='title_area' >
												<span>변수</span>
												<span>
													<a href="#" id="set_var_div_open" style="font-weight:normal;">[도움말]</a>
												</span>
												<span style='float:right;'>
													<a href="#" class="icon_03_add" action="var_add" title="추가" style="height:15px;"></a>
													<a href="#" class="icon_03_del" action="var_del" title="제외" style="height:15px;"></a>
												</span>
											</div>
										</h4>
									</td>
								</tr>
								<tr style='height:110px;'>
									<td colspan="2" id='ly_<%=gridId %>_var' style='vertical-align:top;' >
										<div id="<%=gridId %>_var" class="ui-widget-header ui-corner-all" ></div>
									</td>
								</tr>
								<tr style='height:10px;'>
									<td colspan="2" style='vertical-align:top;'>
										<h4 class="ui-widget-header ui-corner-all"  >
											<div class='title_area' >
												<span>AFT</span>
												<span style='float:right;'>
													<a href="#" class="icon_03_add" action="aft_add" title="추가" style="height:15px;display:none;"></a>
													<a href="#" class="icon_03_del" action="aft_del" title="제외" style="height:15px;display:none;"></a>
												</span>
											</div>
										</h4>
									</td>
								</tr>
								<tr style='height:110px;'>
									<td colspan="2" id='ly_<%=gridId %>_aft' style='vertical-align:top;' >
										<div id="<%=gridId %>_aft" class="ui-widget-header ui-corner-all" ></div>
									</td>
								</tr>
								<tr style='height:10px;'>
									<td colspan="2" style='vertical-align:top;'>
										<h4 class="ui-widget-header ui-corner-all"  >
											<div class='title_area' >
												<span>메세지</span>
												<span style='float:right;'>
													<a href="#" class="icon_03_add" action="shout_add" title="추가" style="height:15px;"></a>
													<a href="#" class="icon_03_del" action="shout_del" title="제외" style="height:15px;"></a>
												</span>
											</div>
										</h4>
									</td>
								</tr>
								<tr style='height:110px;'>
									<td colspan="2" id='ly_<%=gridId %>_shout' style='vertical-align:top;' >
										<div id="<%=gridId %>_shout" class="ui-widget-header ui-corner-all" ></div>
									</td>
								</tr>
								<tr style='height:10px; display:none;'>
									<td colspan="2" style='vertical-align:top;'>
										<h4 class="ui-widget-header ui-corner-all"  >
											<div class='title_area' >
												<span>리소스</span>
												<span style='float:right;'>
													<a href="#" class="icon_03_add" action="resource_add" title="추가" style="height:15px;"></a>
													<a href="#" class="icon_03_del" action="resource_del" title="제외" style="height:15px;"></a>
												</span>
											</div>
										</h4>
									</td>
								</tr>
								<tr style='height:110px; display:none;'>
									<td colspan="2" id='ly_<%=gridId %>_resource' style='vertical-align:top;' >
										<div id="<%=gridId %>_resource" class="ui-widget-header ui-corner-all" ></div>
									</td>
								</tr>
								<tr style='height:10px;'>
									<td colspan="2" style='vertical-align:top;'>
										<h4 class="ui-widget-header ui-corner-all"  >
											<div class='title_area' >
												<span>On-Do</span>
												<!-- <span style='float:right;'>
													<a href="#" class="icon_03_add" action="on_do_add" title="추가" style="height:15px;"></a>
													<a href="#" class="icon_03_del" action="on_do_del" title="제외" style="height:15px;"></a>
												</span> -->
											</div>
										</h4>
									</td>
								</tr>
								<tr style='height:110px;'>
									<td colspan="2" id='ly_<%=gridId %>_on_do' style='vertical-align:top;' >
										<div id="<%=gridId %>_on_do" class="ui-widget-header ui-corner-all" ></div>
									</td>
								</tr>
							</table>
						</div>
					</td>
				</tr>
				<tr style='height:10px;'>
					<td colspan="2" style='vertical-align:top;'>
						<h4 class="ui-widget-header ui-corner-all" >
							<div align='right' class='btn_area'>
								<span id='btn_modify' class="ctm_btn" style='display:none'>편집</span>
								<span id='btn_cancel' class="ctm_btn" style='display:none'>취소</span>
								<span id='btn_ins' class="ctm_btn" style='display:none'>저장</span>
								<span id='btn_udt' class="ctm_btn" style='display:none'>저장</span>
								<span id='btn_del' class="ctm_btn" style='display:none'>삭제</span>
							</div>
						</h4>
					</td>
				</tr>
			</table>
		</td>
	</tr>
	<tr style='height:2px;'><td colspan="2"></td></tr>
</table>
</form>

<script>
	var basic_idx_no = -1;
	var schedule_idx_no = -1;
	var int_seq_idx_no = -1;
	var spec_times_idx_no = -1;
	var condition_i_idx_no = -1;
	var condition_o_idx_no = -1;
	var var_idx_no = -1;
	var shout_idx_no = -1;
	var resource_idx_no = -1;
	var on_do_idx_no = -1;
	var aft_idx_no = -1;
	
	var select_no = -1;
	var check_no = -1;
	var input_no = -1;
	var aft_sub_no = 0;
	
	var appl_array = JSON.parse('${ja_appl}');
	var node_array = JSON.parse('${ja_node}');
	var cal_array = JSON.parse('${ja_cal}');
	var appl_type_array = JSON.parse('${ja_appl_type}');
	
	var ss_user_gb = '<%=SS_USER_GB %>';
	var grid_id = '<%=gridId %>';
	var cur_year = '<%=cur_year %>';
	var next_year = '<%=next_year %>';
	var ss_user_cd = '<%=CommonUtil.isNull(SS_USER_CD) %>';
	var ss_user_id = '<%=CommonUtil.isNull(SS_USER_ID) %>';
	var ss_user_nm = '<%=CommonUtil.isNull(SS_USER_NM) %>';
	var cond_post_fix = '<%=CommonUtil.getMessage("CTM.COND.POSTFIX") %>';
	var cond_maybe = '<%=CommonUtil.getMessage("CTM.COND.MAYBE") %>';
	var empty_cal = '<%=CommonUtil.getMessage("CTM.EM.EMPTY_CAL") %>';
	var job_user_title_0 = '<%=CommonUtil.getMessage("JOB.USER.TITLE.0") %>';
	var job_user_title_1 = '<%=CommonUtil.getMessage("JOB.USER.TITLE.1") %>';
	var job_user_title_2 = '<%=CommonUtil.getMessage("JOB.USER.TITLE.2") %>';
	var job_user_title_3 = '<%=CommonUtil.getMessage("JOB.USER.TITLE.3") %>';
	
	var select_name_array = [
							'task_type'
							,'sched_table'
							,'appl_name'
							,'group_name'
							,'node_id'
							,'owner'
							,'mem_lib'
							,'from_time'
							,'to_time'
							,'late_sub'
							,'late_time'
							,'priority'
							,'job_class'
							,'cyclic_type'
							,'cyclic_ind'
							,'cyclic_interval_type'
							,'days_cal'
							,'days_and_or'
							,'weeks_cal'
							,'aft_account'
	];
	
	var check_name_array = [
							'w_day_str'
							,'month_total'
	];
	
	var month_type_name_array = [
							'month_1'
							,'month_2'
							,'month_3'
							,'month_4'
							,'month_5'
							,'month_6'
							,'month_7'
							,'month_8'
							,'month_9'
							,'month_10'
							,'month_11'
							,'month_12'
	];
	
	var g_m = {
			id : 'g_m'
			,colModel:[
				{formatter:gridCellRowNumFormatter,field:'no',id:'no',name:'순번',width:40,headerCssClass:'cellCenter',cssClass:'cellCenter'}
				,{formatter:gridCellNoneFormatter,field:'job_name',id:'job_name',name:'작업ID',width:130,headerCssClass:'cellCenter',cssClass:'cellLeft'}
		   		
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'ctm_table_id',id:'ctm_table_id',name:'ctm_table_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		,{formatter:gridCellNoneFormatter,field:'ctm_job_id',id:'ctm_job_id',name:'ctm_job_id',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		   		
		   	]
			,rows:[]
			
			,grid_idx:0
			,selectedIdx:-1
			
		};
	
	var basicGridArray = new Array();
	
	var hTmp1_g = "";
	var hTmp1_v = "";
	var hTmp2_g = "";
	var hTmp2_v = "";
	var hTmp3_g = "";
	var hTmp3_v = "";
	hTmp1_g += '<div class="cellTitle_1" >작업ID <span style="color:red;">*</span></div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="job_name" id="job_name" class="ime_disabled" style="width:100%;"></div>';
	hTmp2_g += '<div class="cellTitle_1" >작업명 <span style="color:red;">*</span></div>';
	hTmp2_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="description" id="description" style="width:100%;"></div>';
	hTmp3_g += '<div class="cellTitle_1" >작업타입</div>';
	hTmp3_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'"></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >스케줄테이블</div>';
	hTmp1_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'"></div>';
	hTmp2_g += '<div class="cellTitle_1" >업무그룹 <span style="color:red;">*</span></div>';
	hTmp2_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'"></div>';
	hTmp3_g += '<div class="cellTitle_1" >작업그룹 <span style="color:red;">*</span></div>';
	hTmp3_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'"></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >서버 <span style="color:red;">*</span></div>';
	hTmp1_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'"></div>';
	hTmp2_g += '<div class="cellTitle_1" >계정 <span style="color:red;">*</span></div>';
	hTmp2_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'"></div>';
	hTmp3_g += '<div class="cellTitle_1" >Confirm</div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="checkbox" id="chk_confirm_flag" /><input type="hidden" id="confirm_flag" name="confirm_flag" value="0" /></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >실행쉘경로 <span id="aster_mem_lib" style="color:red;">*</span></div>';
	//hTmp1_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="mem_lib" id="mem_lib" class="ime_disabled" style="width:100%;"></div>';
	hTmp1_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'"></div>';
	hTmp2_g += '<div class="cellTitle_1" >실행쉘이름 <span id="aster_memname" style="color:red;">*</span></div>';
	hTmp2_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="memname" id="memname" class="ime_disabled" style="width:100%;"></div>';
	hTmp3_g += '<div class="cellTitle_1" >실행명령어 <span id="aster_cmd_line" style="color:red; display:none;">*</span></div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="cmd_line" id="cmd_line" class="ime_disabled" style="width:100%;"></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >시작시간</div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" title="'+select_name_array[++select_no]+'"></div><div class="cellContent_1 gridInput_area" title="'+select_name_array[++select_no]+'" style="display:none;"><input type="hidden" name="to_time" id="to_time" /></div>';
	hTmp2_g += '<div class="cellTitle_1" >시작한계시간</div></div><div class="cellTitle_1" style="display:none;">종료시간</div>';
	hTmp2_v += '<div class="cellContent_1 gridInput_area" title="'+select_name_array[++select_no]+'"></div>';
	hTmp3_g += '<div class="cellTitle_1" >종료한계시간</div><div class="cellTitle_1" style="display:none;">수행한계시간(분)</div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" title="'+select_name_array[++select_no]+'"></div><div class="cellContent_1 gridInput_area" style="display:none;"><input type="text" id="imsi_late_exec" name="imsi_late_exec" class="ime_disabled_num" maxlength="3" style="width:100%;"" /></div>';
	
	hTmp1_g += '<div class="cellTitle_1" style="display:none;">Critical</div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" style="display:none;"><input type="checkbox" id="chk_critical" /><input type="hidden" id="critical" name="critical" value="0" /></div>';
	hTmp2_g += '<div class="cellTitle_1" style="display:none;">우선순위</div>';
	hTmp2_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'" style="display:none;"></div>';
	hTmp3_g += '<div class="cellTitle_1" style="display:none;">등급</div>';
	hTmp3_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'" style="display:none;"></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >최대대기일</div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="max_wait" id="max_wait" class="ime_disabled_num" maxlength="2" style="width:100%;" value="7"></div>';
	hTmp2_g += '<div class="cellTitle_1" >반복작업종류</div>';
	hTmp2_v += '<div class="cellContent_1 gridInput_area" title="'+select_name_array[++select_no]+'"></div>';
	hTmp3_g += '<div class="cellTitle_1" >반복기준 <span id="aster_cyclic_type" style="color:red; display:none;">*</span></div>';
	hTmp3_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'"></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >최대반복횟수</div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="cyclic_max_rerun" id="cyclic_max_rerun" class="ime_disabled_num" maxlength="2" style="width:100%;" value="0"></div>';
	hTmp2_g += '<div class="cellTitle_1" style="height:93px;">반복주기</br>(불규칙)</br></br><span><a href="#" class="icon_03_add" action="cyclic_int_seq_add" title="추가" style="height:15px;"></a><a href="#" class="icon_03_del" action="cyclic_int_seq_del" title="제외" style="height:15px;"></a></span></div>';
	hTmp2_v += '<div class="cellContent_1" style="height:93px;"><tr><td id="ly_'+grid_id+'_interval_sequence" style="vertical-align:top;"><div id="'+grid_id+'_interval_sequence" class="ui-widget-header ui-corner-all" ></div></td></tr></div>';
	hTmp3_g += '<div class="cellTitle_1" style="height:93px;">반복주기</br>(시간지정)</br></br><span><a href="#" class="icon_03_add" action="cyclic_spec_times_add" title="추가" style="height:15px;"></a><a href="#" class="icon_03_del" action="cyclic_spec_times_del" title="제외" style="height:15px;"></a></span></div>';
	hTmp3_v += '<div class="cellContent_1" style="height:93px;"><tr><td id="ly_'+grid_id+'_specific_times" style="vertical-align:top;"><div id="'+grid_id+'_specific_times" class="ui-widget-header ui-corner-all" ></div></td></tr></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >반복작업</div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" ><input type="checkbox" id="chk_cyclic" /><input type="hidden" id="cyclic" name="cyclic" value="0" /></div>';
	//hTmp2_g += '<div class="cellTitle_1" ></div>';
	///hTmp2_v += '<div class="cellTitle_1" ></div>';
	//hTmp3_g += '<div class="cellTitle_1" ></div>';
	//hTmp3_v += '<div class="cellTitle_1" ></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >반복주기 <span id="aster_cyclic_interval_keyin" style="color:red; display:none;">*</span></div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="cyclic_interval_keyin" id="cyclic_interval_keyin" class="ime_disabled_num" maxlength="2" style="width:60%;"><input type="hidden" id="cyclic_interval" name="cyclic_interval" />&nbsp;<select title="'+select_name_array[++select_no]+'" id="'+select_name_array[select_no]+'" name="'+select_name_array[select_no]+'"></select></div>';
	//hTmp2_g += '<div class="cellTitle_1" ></div>';
	//hTmp2_v += '<div class="cellTitle_1" ></div>';
	//hTmp3_g += '<div class="cellTitle_1" ></div>';
	//hTmp3_v += '<div class="cellTitle_1" ></div>';
	
	hTmp1_g += '<div class="cellTitle_1" >허용오차(분) <span id="aster_cyclic_tolerance" style="color:red; display:none;">*</span></div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="cyclic_tolerance" id="cyclic_tolerance" class="ime_disabled_num" maxlength="4" style="width:100%;" value="0"></div>';
	//hTmp2_g += '<div class="cellTitle_1" ></div>';
	//hTmp2_v += '<div class="cellTitle_1" ></div>';
	//hTmp3_g += '<div class="cellTitle_1" ></div>';
	//hTmp3_v += '<div class="cellTitle_1" ></div>';
	
	hTmp1_g += '<div class="cellTitle_1" 	style="height:100px;" >작업상세</div>';
	hTmp1_v += '<div class="cellContent_1" 	style="height:100px;"><textarea style="height:90%;width:95%;resize:none;" id="job_desc" name="job_desc" /></div>';
	hTmp2_g += '<div class="cellTitle_1" 	style="height:100px;">오류상세</div>';
	hTmp2_v += '<div class="cellContent_1" 	style="height:100px;"><textarea style="height:90%;width:95%;resize:none;" id="err_desc" name="err_desc" /></div>';
	/*
	hTmp3_g += '<div class="cellTitle_1" 	>담당자 <span style="color:red;">*</span></div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="text" id="user_nm" name="user_nm" style="width:40%;" value="'+ss_user_nm+'" /><span class="user_sub_info">SMS:<input type="checkbox" id="chk_sms_yn" checked /> 메일:<input type="checkbox" id="chk_email_yn" checked /> 메신저:<input type="checkbox" id="chk_msg_yn" checked /><a href="#" class="icon_03_del" action="user_nm" title="제외" style="height:15px;"></a></span></div>';
	hTmp3_g += '<div class="cellTitle_1" 	>부담당자_1</div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="text" id="user_nm_1" name="user_nm_1" style="width:40%;" /><span class="user_sub_info">SMS:<input type="checkbox" id="chk_sms_yn_1" /> 메일:<input type="checkbox" id="chk_email_yn_1" /> 메신저:<input type="checkbox" id="chk_msg_yn_1" /><a href="#" class="icon_03_del" action="user_nm_1" title="제외" style="height:15px;"></a></span></div>';
	hTmp3_g += '<div class="cellTitle_1" 	>부담당자_2</div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="text" id="user_nm_2" name="user_nm_2" style="width:40%;" /><span class="user_sub_info">SMS:<input type="checkbox" id="chk_sms_yn_2" /> 메일:<input type="checkbox" id="chk_email_yn_2" /> 메신저:<input type="checkbox" id="chk_msg_yn_2" /><a href="#" class="icon_03_del" action="user_nm_2" title="제외" style="height:15px;"></a></span></div>';
	hTmp3_g += '<div class="cellTitle_1" 	>부담당자_3</div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="text" id="user_nm_3" name="user_nm_3" style="width:40%;" /><span class="user_sub_info">SMS:<input type="checkbox" id="chk_sms_yn_3" /> 메일:<input type="checkbox" id="chk_email_yn_3" /> 메신저:<input type="checkbox" id="chk_msg_yn_3" /><a href="#" class="icon_03_del" action="user_nm_3" title="제외" style="height:15px;"></a></span></div>';
	*/
	
	hTmp3_g += '<div class="cellTitle_1" 	>'+job_user_title_0+' <span style="color:red;">*</span></div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="text" id="user_nm" name="user_nm" style="width:70%;" value="'+ss_user_nm+'" /><input type="hidden" name="user_cd" value="'+ss_user_cd+'" /><span class="user_sub_info" style="display:none;">SMS:<input type="checkbox" id="chk_sms_yn" checked /> 메일:<input type="checkbox" id="chk_email_yn" checked /> 메신저:<input type="checkbox" id="chk_msg_yn" checked /></span><a href="#" class="icon_03_del" action="user_nm" title="제외" style="height:15px;float:right;"></a></div>';
	hTmp3_g += '<div class="cellTitle_1" 	>'+job_user_title_1+'</div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="text" id="user_nm_1" name="user_nm_1" style="width:70%;" /><input type="hidden" name="user_cd_1" /><span class="user_sub_info" style="display:none;">SMS:<input type="checkbox" id="chk_sms_yn_1" /> 메일:<input type="checkbox" id="chk_email_yn_1" /> 메신저:<input type="checkbox" id="chk_msg_yn_1" /></span><a href="#" class="icon_03_del" action="user_nm_1" title="제외" style="height:15px;float:right;"></a></div>';
	hTmp3_g += '<div class="cellTitle_1" 	>'+job_user_title_2+'</div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="text" id="user_nm_2" name="user_nm_2" style="width:70%;" /><input type="hidden" name="user_cd_2" /><span class="user_sub_info" style="display:none;">SMS:<input type="checkbox" id="chk_sms_yn_2" /> 메일:<input type="checkbox" id="chk_email_yn_2" /> 메신저:<input type="checkbox" id="chk_msg_yn_1" /></span><a href="#" class="icon_03_del" action="user_nm_2" title="제외" style="height:15px;float:right;"></a></div>';
	hTmp3_g += '<div class="cellTitle_1" 	>'+job_user_title_3+'</div>';
	hTmp3_v += '<div class="cellContent_1 gridInput_area" ><input type="text" id="user_nm_3" name="user_nm_3" style="width:70%;" /><input type="hidden" name="user_cd_3" /><span class="user_sub_info" style="display:none;">SMS:<input type="checkbox" id="chk_sms_yn_3" /> 메일:<input type="checkbox" id="chk_email_yn_3" /> 메신저:<input type="checkbox" id="chk_msg_yn_1" /></span><a href="#" class="icon_03_del" action="user_nm_3" title="제외" style="height:15px;float:right;"></a></div>';
	
	hTmp3_g += '<div class="cellTitle_1" 	></div>';
	hTmp3_v += '<div class="cellTitle_1"	></div>';
	hTmp3_g += '<div class="cellTitle_1" 	></div>';
	hTmp3_v += '<div class="cellTitle_1" 	></div>';
	hTmp3_g += '<div class="cellTitle_1" 	></div>';
	hTmp3_v += '<div class="cellTitle_1" 	></div>';
	hTmp3_g += '<div class="cellTitle_1" 	></div>';
	hTmp3_v += '<div class="cellTitle_1" 	></div>';
	
	basicGridArray.push({name:hTmp1_g,id_s:'c_1',id_e:'c_1'});
	basicGridArray.push({name:hTmp1_v,id_s:'c_2',id_e:'c_2'});
	basicGridArray.push({name:hTmp2_g,id_s:'c_3',id_e:'c_3'});
	basicGridArray.push({name:hTmp2_v,id_s:'c_4',id_e:'c_4'});
	basicGridArray.push({name:hTmp3_g,id_s:'c_5',id_e:'c_5'});
	basicGridArray.push({name:hTmp3_v,id_s:'c_6',id_e:'c_6'});
	
	var basicGridObj = {
		id : grid_id + '_basic'
		,colModel:[
		  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구 분',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내 용 ',width:200,headerCssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'c_3',id:'c_3',name:'구 분',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'c_4',id:'c_4',name:'내 용 ',width:200,headerCssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'c_5',id:'c_5',name:'구 분',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'c_6',id:'c_6',name:'내 용 ',width:200,headerCssClass:'cellCenter'}
		   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
		]
		,rows:[]
		,headerRowHeight: 500
		,colspan: basicGridArray
		,vscroll: false
	};
	
	var schedGridArray = new Array();
	
	hTmp1_g = '';
	hTmp1_v = '';
	hTmp2_g = '';
	hTmp2_v = '';
	hTmp3_g = '';
	hTmp3_v = '';
	hTmp1_g += '<div class="cellTitle_1" >월캘린더 <span id="aster_days_cal" style="color:red;">*</span></div>';
	hTmp1_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'"></div>';
	hTmp2_g += '<div class="cellTitle_1_noline" >조건</div>';
	hTmp2_v += '<div class="cellContent_1_noline" title="'+select_name_array[++select_no]+'" style="text-align:center !important;"></div>';
	hTmp3_g += '<div class="cellTitle_1" >일캘린더</div>';
	hTmp3_v += '<div class="cellContent_1" title="'+select_name_array[++select_no]+'"></div>';

	hTmp1_g += '<div class="cellTitle_1" >실행날짜 <span id="aster_dates_str" style="color:red;display:none;">*</span></div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="day_str" id="day_str" class="ime_disabled" style="width:60%;"><a href="#" id="month_days_div_open" style="float:right;">[도움말]</a></div>';
	//<input type="text" name="dates_str" id="dates_str" class="ime_disabled" style="width:100%;display:none;">
	hTmp2_g += '<div class="cellTitle_1" ></div>';
	hTmp2_v += '<div class="cellContent_1" ></div>';
	hTmp3_g += '<div class="cellTitle_1" >실행요일</div>';
	hTmp3_v += '<div class="cellContent_1" title="'+check_name_array[++check_no]+'"></div>';

	hTmp1_g += '<div class="cellTitle_1" >반영일자 <span id="aster_active_from" style="color:red;display:none;">*</span></div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="active_from" id="active_from" class="ime_disabled" style="width:100%;"></div>';
	hTmp2_g += '<div class="cellTitle_1" ></div>';
	hTmp2_v += '<div class="cellTitle_1" ></div>';
	hTmp3_g += '<div class="cellTitle_1_noline" >실행월</div>';
	hTmp3_v += '<div class="cellContent_1_noline" title="'+check_name_array[++check_no]+'"></div>';
	
	//hTmp1_g += '<div class="cellTitle_1" >수행범위일(To) <span id="aster_active_till" style="color:red;display:none;">*</span></div>';
	//hTmp1_v += '<div class="cellContent_1 gridInput_area" ><input type="text" name="active_till" id="active_till" class="ime_disabled" style="width:100%;"></div>';
	hTmp1_g += '<div class="cellTitle_1" ></div>';
	hTmp1_v += '<div class="cellContent_1 gridInput_area" ></div>';
	hTmp2_g += '<div class="cellTitle_1" ></div>';
	hTmp2_v += '<div class="cellTitle_1" ></div>';
	hTmp3_g += '<div class="cellTitle_1" ></div>';
	hTmp3_v += '<div class="cellContent_1"></div>';
	
	schedGridArray.push({name:hTmp1_g,id_s:'c_1',id_e:'c_1'});
	schedGridArray.push({name:hTmp1_v,id_s:'c_2',id_e:'c_2'});
	schedGridArray.push({name:hTmp2_g,id_s:'c_3',id_e:'c_3'});
	schedGridArray.push({name:hTmp2_v,id_s:'c_4',id_e:'c_4'});
	schedGridArray.push({name:hTmp3_g,id_s:'c_5',id_e:'c_5'});
	schedGridArray.push({name:hTmp3_v,id_s:'c_6',id_e:'c_6'});
	
	var schdGridObj = {
			id : grid_id + '_schedule'
			,colModel:[
			  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구 분',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내 용 ',width:210,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_3',id:'c_3',name:'구 분',width:70,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_4',id:'c_4',name:'내 용 ',width:80,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_5',id:'c_5',name:'구 분',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_6',id:'c_6',name:'내 용 ',width:300,headerCssClass:'cellCenter'}
		   		
			   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			]
			,rows:[]
			,headerRowHeight: 500
			,colspan: schedGridArray
			,vscroll: false
	};
	
	var intSeqGridObj = {
			id : grid_id + '_interval_sequence'
			,vscroll: false
			,colModel:[
			  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'내 용',width:160,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			]
			,rows:[]
	};
	
	var specTimesGridObj = {
			id : grid_id + '_specific_times'
			,vscroll: false
			,colModel:[
			  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'내 용',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			]
			,rows:[]
	};
	
	var condIGridObj = {
			id : grid_id + '_condition_i'
			,vscroll:false
			,colModel:[
			  		{formatter:gridCellNoneFormatter,field:'cond_name',id:'c_1',name:'선행작업조건명',width:200,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'odate',id:'c_2',name:'일자유형 ',width:100,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'and_or',id:'c_3',name:'구 분',width:100,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			]
			,rows:[]
	};
	
	var condOGridObj = {
			id : grid_id + '_condition_o'
			,vscroll:false
			,colModel:[
			  		{formatter:gridCellNoneFormatter,field:'cond_name',id:'c_1',name:'후행작업조건명',width:200,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'odate',id:'c_2',name:'일자유형 ',width:100,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'sign',id:'c_3',name:'구 분',width:100,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			]
			,rows:[
					{grid_idx : ++condition_o_idx_no
					,grid_title : '후행'
					,cond_name : '<div class="gridInput_area" ><input type="text" name="cond_o_name" class="ime_disabled" style="width:100%;" /></div>'
					,odate : '<select name="cond_o_odate" style="width:100%;">' +
								'<option value="ODAT" selected>ODAT</option>' +
								'<option value="STAT">STAT</option>' +
								'<option value="PREV">PREV</option>' +
							'</select>'
					,sign : '<select name="cond_o_sign" style="width:100%;">' +
								'<option value="+" selected>+</option>' +
								'<option value="-">-</option>' +
							'</select>'
					}
			]
	};
	
	var varGridObj = {
			id : grid_id + '_var'
			,vscroll:false
			,colModel:[
			  		{formatter:gridCellNoneFormatter,field:'var_name',id:'c_1',name:'Name',width:200,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'var_value',id:'c_2',name:'Value',width:200,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			]
			,rows:[
			       {grid_idx : ++var_idx_no
			    	,grid_title : '변수'
			    	,var_name : '<div class="gridInput_area"><input type="text" name="var_name" class="ime_disabled" style="width:100%;" value="%%PARM1" /></div>'
			    	,var_value : '<div class="gridInput_area"><input type="text" name="var_value" class="ime_disabled" style="width:100%;" value="%%JOBNAME" /></div>'}
			       ,{grid_idx : ++var_idx_no
			    	,grid_title : '변수'
			    	,var_name : '<div class="gridInput_area"><input type="text" name="var_name" class="ime_disabled" style="width:100%;" value="%%PARM2" /></div>'
			    	,var_value : '<div class="gridInput_area"><input type="text" name="var_value" class="ime_disabled" style="width:100%;" value="%%$ODATE" /></div>'}
			]
	};
	
	var shoutGridObj = {
			id : grid_id + '_shout'
			,vscroll:false
			,colModel:[
			  		{formatter:gridCellNoneFormatter,field:'when_cond',id:'c_1',name:'When',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			  		,{formatter:gridCellNoneFormatter,field:'shout_time',id:'c_2',name:'time',width:100,headerCssClass:'cellCenter'}
			  		,{formatter:gridCellNoneFormatter,field:'shout_dest',id:'c_3',name:'Destination',width:100,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'urgency',id:'c_4',name:'Urgency',width:120,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'message',id:'c_5',name:'Message',width:200,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			]
			,rows:[
				{grid_idx:++shout_idx_no
				,grid_title : 'message'
				,when_cond:'<div class="gridInput_area" ><input type="text" class="late_sub_imsi_disabled" name="shout_when_cond" style="width:100%;background-color:rgb(235,235,228);" value="LATESUB" disabled /></div>'
				,shout_time:'<div class="gridInput_area" ><input type="text" class="late_sub_imsi_disabled" id="late_sub" name="shout_time" style="width:100%;background-color:rgb(235,235,228);" disabled /></div>'
				,shout_dest:'<div class="gridInput_area" ><input type="text" class="late_sub_imsi_disabled" name="shout_dest" style="width:100%;background-color:rgb(235,235,228);" value="EM" disabled/></div>'
				,urgency:'<div class="gridInput_area" ><input type="text" class="late_sub_imsi_disabled" name="imsi_shout_urgency" style="width:100%;background-color:rgb(235,235,228);" value="URGENT" disabled /><input type="hidden" class="late_sub_imsi_disabled" name="shout_urgency" value="U" disabled /></div>'
				,message:'<div class="gridInput_area" ><input type="text" class="late_sub_imsi_disabled" name="shout_message" style="width:100%;background-color:rgb(235,235,228);" value="LATE_SUB" disabled /></div>'}
				,{grid_idx:++shout_idx_no
				,grid_title : 'message'
				,when_cond:'<div class="gridInput_area" ><input type="text" class="late_time_imsi_disabled" name="shout_when_cond" style="width:100%;background-color:rgb(235,235,228);" value="LATETIME" disabled /></div>'
				,shout_time:'<div class="gridInput_area" ><input type="text" class="late_time_imsi_disabled" id="late_time" name="shout_time" style="width:100%;background-color:rgb(235,235,228);" disabled /></div>'
				,shout_dest:'<div class="gridInput_area" ><input type="text" class="late_time_imsi_disabled" name="shout_dest" style="width:100%;background-color:rgb(235,235,228);" value="EM" disabled/></div>'
				,urgency:'<div class="gridInput_area" ><input type="text" class="late_time_imsi_disabled" name="imsi_shout_urgency" style="width:100%;background-color:rgb(235,235,228);" value="URGENT" disabled /><input type="hidden" class="late_time_imsi_disabled" name="shout_urgency" value="U" disabled /></div>'
				,message:'<div class="gridInput_area" ><input type="text" class="late_time_imsi_disabled" name="shout_message" style="width:100%;background-color:rgb(235,235,228);" value="LATE_TIME" disabled /></div>'}
				,{grid_idx:++shout_idx_no
				,grid_title : 'message'
				,when_cond:'<div class="gridInput_area" ><input type="text" class="late_exec_imsi_disabled" name="shout_when_cond" style="width:100%;background-color:rgb(235,235,228);" value="EXECTIME" disabled /></div>'
				,shout_time:'<div class="gridInput_area" ><input type="text" class="late_exec_imsi_disabled" id="enco_late_exec" style="width:100%;background-color:rgb(235,235,228);" disabled /><input type="hidden" class="late_exec_imsi_disabled" id="late_exec" name="shout_time" disabled /></div>'
				,shout_dest:'<div class="gridInput_area" ><input type="text" class="late_exec_imsi_disabled" name="shout_dest" style="width:100%;background-color:rgb(235,235,228);" value="EM" disabled/></div>'
				,urgency:'<div class="gridInput_area" ><input type="text" class="late_exec_imsi_disabled" name="imsi_shout_urgency" style="width:100%;background-color:rgb(235,235,228);" value="URGENT" disabled /><input type="hidden" class="late_exec_imsi_disabled" name="shout_urgency" value="U" disabled /></div>'
				,message:'<div class="gridInput_area" ><input type="text" class="late_exec_imsi_disabled" name="shout_message" style="width:100%;background-color:rgb(235,235,228);" value="LATE_EXEC" disabled /></div>'}
			]
	};
	
	var resourceGridObj = {
			id : grid_id + '_resource'
			,vscroll:false
			,colModel:[
			  		{formatter:gridCellNoneFormatter,field:'res_name',id:'c_1',name:'Quantitative Resource',width:200,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'quant',id:'c_2',name:'Quant',width:100,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			]
			,rows:[]
	};
	
	var onDoGridObj = {
			id : grid_id + '_on_do'
			,vscroll:false
			,colModel:[
			  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'On/Do',width:120,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'Act',width:120,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_3',id:'c_3',name:'구분',width:100,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_4',id:'c_4',name:'내용',width:120,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_5',id:'c_5',name:'구분',width:100,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_6',id:'c_6',name:'내용',width:120,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_7',id:'c_7',name:'구분',width:100,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_8',id:'c_8',name:'내용',width:100,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_9',id:'c_9',name:'구분',width:100,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_10',id:'c_10',name:'내용',width:100,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_11',id:'c_11',name:'구분',width:100,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_12',id:'c_12',name:'내용',width:200,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			]
			,rows:[]
	};
	
	var aftGridObj = {
			id : grid_id + '_aft'
			,vscroll:false
			,colModel:[
			  		{formatter:gridCellNoneFormatter,field:'c_1',id:'c_1',name:'구분',width:100,headerCssClass:'cellCenter',cssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_2',id:'c_2',name:'내용',width:270,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_3',id:'c_3',name:'구분',width:100,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_4',id:'c_4',name:'내용',width:270,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'c_5',id:'c_5',name:'옵션',width:150,headerCssClass:'cellCenter'}
			   		,{formatter:gridCellNoneFormatter,field:'grid_idx',id:'grid_idx',name:'grid_idx',width:0,minWidth:0,headerCssClass:'cellHid',cssClass:'cellHid'}
			]
			,rows:[
					{grid_idx:++aft_idx_no
					,grid_title : 'aft'
					,c_1: '<div class="cellTitle_1" >FILTER</div>'
					,c_2: '<div class="gridInput_area" title="aft_account" >' +
								//'<input type="text" name="s_aft_ac" class="ime_disabled" style="width:100%;">' +
								'<select id="aft_account" name="aft_account" style="width:100%;">' +
									'<option value="">선택</option>' +
								'</select>' +
							'</div>'
					,c_3: '<div class="cellTitle_1" >AFT IGNORE</div>'
					,c_4: '<div class="gridInput_area" >' +
								'<select id="ignore_yn" name="ignore_yn" style="width:100%;">' +
									'<option value="N">N</option>' +
									'<option value="Y">Y</option>' +
								'</select>' +
							'</div>'}
					
					,{grid_idx:++aft_idx_no
						,grid_title : 'aft'
						,c_1: '<div class="cellTitle_1" >HOST / USER</div>'
						,c_2: '<div class="gridInput_area" title="left_info" >' +
									'<input type="text" id="left_host" style="width:45%;" /> <span class="slash">/</span> <input type="text" id="left_user" style="width:45%;" />' +
								'</div>'
						,c_3: '<div class="cellTitle_1" >HOST / USER</div>'
						,c_4: '<div class="gridInput_area" title="right_info" >' +
									'<input type="text" id="right_host" style="width:45%;" /> <span class="slash">/</span> <input type="text" id="right_user" style="width:45%;" />' +
								'</div>'}
			]
	};
	
	var resizeBody = function(){
		$('#ly_detail').height(0);
		setTimeout(function(){
			$('#ly_detail').height($('#td_detail').height());
		}, 10);
	};
	
	var ime_disabled = function() {
		$(".ime_disabled").unbind('keyup').keyup(function(e){
			var start = this.selectionStart;
	        var end = this.selectionEnd;
	        
			if(this.value!=getOnlyEng(this.value)) this.value = getOnlyEng(this.value);
			
			this.setSelectionRange(start, end);
		}).unbind('focusout').focusout(function(e){
			if(this.value!=getOnlyEng(this.value)) this.value = getOnlyEng(this.value);
		});
	};
	
	var ime_disabled_num = function() {
		$(".ime_disabled_num").unbind('keyup').keyup(function(e){
			var start = this.selectionStart;
	        var end = this.selectionEnd;
			
			if(this.value!=getOnlyNum(this.value)) this.value = getOnlyNum(this.value);
			
			this.setSelectionRange(start, end);
		}).unbind('focusout').focusout(function(e){
			if(this.value!=getOnlyNum(this.value)) this.value = getOnlyNum(this.value);
		});
	};
	
	var widthSet_1 = function() {
		setInterval(function() {
			if($('#'+grid_id+'_interval_sequence').width() != 0) {
				return clearInterval(widthSet_1);
			} else {
				$('#'+grid_id+'_interval_sequence').width('100%');
				$('#'+grid_id+'_interval_sequence').height('100%');
			}
		}, 500);
	};
	
	var widthSet_2 = function() {
		setInterval(function() {
			if($('#'+grid_id+'_specific_times').width() != 0) {
				return clearInterval(widthSet_2);
			} else {
				$('#'+grid_id+'_specific_times').width('100%');
				$('#'+grid_id+'_specific_times').height('100%');
			}
		}, 500);
	};
	
	var jobListClick = function() {
		
		var data_center='';
		var job_name='';
		var ver_seq='';
		
		var grid_idx='';
		var aSelRow = new Array();
		aSelRow = $('#'+g_m.id).data('grid').getSelectedRows();
		
		if(aSelRow.length>0){
			grid_idx = getCellValue(g_m,aSelRow[0],'grid_idx');
			
			//if(g_m.selectedIdx==aSelRow[0]) return false;
			g_m.selectedIdx = aSelRow[0];
			
			data_center = getCellValue(g_m,aSelRow[0],'data_center');
			job_name = getCellValue(g_m,aSelRow[0],'job_name');
			ver_seq = getCellValue(g_m,aSelRow[0],'ver_seq');
			
			$('.gridInput_area').find('input').not('input[type=checkbox]').css('display', 'none');
			$('.cellContent_1').find('textarea').css('display', 'none');
			$('input[type=checkbox]').attr('checked', false);
			$('a[action^=cyclic]').each(function(i) {
				$(this).removeClass('imsi_hide');
			});
			
			delGrid(intSeqGridObj);
			delGrid(specTimesGridObj);
			delGrid(condIGridObj);
			delGrid(condOGridObj);
			delGrid(varGridObj);
			delGrid(shoutGridObj);
			delGrid(resourceGridObj);
			delGrid(onDoGridObj);
			delGrid(aftGridObj);
			
			basic_idx_no = -1;
			schedule_idx_no = -1;
			int_seq_idx_no = -1;
			spec_times_idx_no = -1;
			condition_i_idx_no = -1;
			condition_o_idx_no = -1;
			var_idx_no = -1;
			shout_idx_no = -1;
			resource_idx_no = -1;
			on_do_idx_no = -1;
			aft_idx_no = 1;
			
			select_no = -1;
			check_no = -1;
			input_no = -1;
			aft_sub_no = 0;
			
			$('#aft_set_var_list').html('');
			$('span[class=imsi_text]').remove();
			
			getDefJobDetail(data_center, job_name, ver_seq)
			getDefJobCondInList(data_center, job_name, ver_seq)
			getDefJobCondOutList(data_center, job_name, ver_seq);
			getDefJobSetVarList(data_center, job_name, ver_seq);
			getDefJobShoutList(data_center, job_name, ver_seq);
			getDefJobResQList(data_center, job_name, ver_seq);
			getDefJobOnDoList(data_center, job_name, ver_seq);
			
			$('#ver_seq').val(ver_seq);
			$('input[type=checkbox]').attr('disabled', true);
			$('select').hide();
			$('.icon_03_add').hide();
			$('.icon_03_del').hide();
			$('#btn_ins').hide();
			$('#btn_udt').hide();
			$('#btn_cancel').hide();
			$('#btn_modify').show();
			$('#btn_del').show();
		}
	};
	
	$(document).ready(function(){
		$(window).bind('resizestop',resizeBody);
		resizeBody.call();
		
		$('#btn_ins').show();
		// grid view
		viewGrid_1(g_m,'ly_'+g_m.id);
		setGridOptions(g_m,{multiSelect:false});
		viewGrid_1(basicGridObj,"ly_"+basicGridObj.id);
		viewGrid_1(schdGridObj,"ly_"+schdGridObj.id);
		viewGrid_1(intSeqGridObj,"ly_"+intSeqGridObj.id);
		viewGrid_1(specTimesGridObj,"ly_"+specTimesGridObj.id);
		viewGrid_1(condIGridObj,"ly_"+condIGridObj.id);
		viewGrid_1(condOGridObj,"ly_"+condOGridObj.id);
		viewGrid_1(varGridObj,"ly_"+varGridObj.id);
		viewGrid_1(shoutGridObj,"ly_"+shoutGridObj.id);
		viewGrid_1(resourceGridObj,"ly_"+resourceGridObj.id);
		viewGrid_1(onDoGridObj,"ly_"+onDoGridObj.id);
		viewGrid_1(aftGridObj,"ly_"+aftGridObj.id);
		// rander
		setCellValueRowsEnd(basicGridObj);
		setCellValueRowsEnd(schdGridObj);
		setCellValueRowsEnd(intSeqGridObj);
		setCellValueRowsEnd(specTimesGridObj);
		setCellValueRowsEnd(condIGridObj);
		setCellValueRowsEnd(condOGridObj);
		setCellValueRowsEnd(varGridObj);
		setCellValueRowsEnd(shoutGridObj);
		setCellValueRowsEnd(resourceGridObj);
		setCellValueRowsEnd(onDoGridObj);
		setCellValueRowsEnd(aftGridObj);
		
		widthSet_1();
		widthSet_2();
		
		for(var i=0; i<check_name_array.length; i++) {
			
			var check_html = '';
			var blank = '';
			
			if(check_name_array[i] == 'w_day_str') {
				
				blank = '&nbsp;';
				
				check_html = "<div title='"+check_name_array[i]+"'>" +
								"<input type='checkbox' id='chk_w_day_str_0' value='0' /><span style='color:red;'>일</span>" + blank +
								"<input type='checkbox' id='chk_w_day_str_1' value='1' />월" + blank +
								"<input type='checkbox' id='chk_w_day_str_2' value='2' />화" + blank +
								"<input type='checkbox' id='chk_w_day_str_3' value='3' />수" + blank +
							    "<input type='checkbox' id='chk_w_day_str_4' value='4' />목" + blank +
							    "<input type='checkbox' id='chk_w_day_str_5' value='5' />금" + blank +
							    "<input type='checkbox' id='chk_w_day_str_6' value='6' /><span style='color:blue;'>토</span>" +
							    "<input type='hidden' id='"+check_name_array[i]+"' name='"+check_name_array[i]+"' />" +
							"</div>";
							
			} else if(check_name_array[i] == 'month_total') {
				
				check_html = "<div title='"+check_name_array[i]+"'>";
				
				for(var j=0; j<month_type_name_array.length; j++) {
					
					if(j == 4) {
						blank = '&nbsp;';
					} else if(j == 5) {
						blank = '&nbsp;&nbsp;';
					} else {
						blank = '';
					}
					
					check_html += blank + "<input type='checkbox' id='chk_"+month_type_name_array[j]+"' checked />"+(j+1)+"월" +
									"<input type='hidden' id='"+month_type_name_array[j]+"' name='"+month_type_name_array[j]+"' value='1' />";
									
					if(j == 5) {
						check_html += '</br>';
					}
				}
				check_html += "</div>";
			}
			
			$('div[title='+check_name_array[i]+']').html(check_html);
		}
		$('.user_sub_info').css('float', 'right');
		
		/* 빈 컬럼 set start */
		for(var i=0; i<select_name_array.length; i++) {
			
			var select_html = '';
			
			select_html += "<select name='"+select_name_array[i]+"' id='"+select_name_array[i]+"' style='width:100%;'>";
			
			if(select_name_array[i] == 'sched_table') {
				
				select_html += "<option value="+'<%=s_ctm_sched_table %>'+">"+'<%=s_ctm_sched_table %>'+"</option>" +
							"</select>";
				
			} else if(select_name_array[i] == 'task_type') {
				
				select_html = "<select name='"+select_name_array[i]+"' id='"+select_name_array[i]+"' style='width:50%;'>";
				select_html += "<option value='Job'>JOB</option>" +
								//"<option value='Command'>COMMAND</option>" +
								"<option value='Dummy'>DUMMY</option>" +
							"</select>";
				select_html += "<select id='aft_sel' style='width:50%;'>" +
									"<option value=''>--선택--</option>" +
									"<option value='AFT'>AFT</option>" +
								"</select>";
				
			} else if(select_name_array[i] == 'job_class') {
				
				select_html += "<option value='A' selected>A</option>" +
								"<option value='B'>B</option>" +
								"<option value='C'>C</option>" +
							"</select>";
			} else if(select_name_array[i] == 'from_time' || select_name_array[i] == 'to_time'
					|| select_name_array[i] == 'late_sub' || select_name_array[i] == 'late_time') {
				
				select_html = '<select id="'+select_name_array[i]+'_hh">' +
									'<option value="">--</option>';
				for(var j=0; j<24; j++) {
					select_html += '<option value="'+strPad(2, String(j), '0', 'L')+'">'+strPad(2, String(j), '0', 'L')+'</option>';
				}
				select_html += '</select> <span class="colon">:</span> ';
				select_html += '<select id="'+select_name_array[i]+'_mm">' +
									'<option value="">--</option>';
									
				for(var j=0; j<60; j++) {
					select_html += '<option value="'+strPad(2, String(j), '0', 'L')+'">'+strPad(2, String(j), '0', 'L')+'</option>';
				}
				select_html += '</select>';
				
			} else if(select_name_array[i] == 'priority') {
				
				select_html += "<option value='99' selected>상</option>" +
								//"<option value='0A'>중</option>" +
								"<option value='SA'>중</option>" +
								//"<option value='JA'>중</option>" +
								"<option value='AA'>하</option>" +
							"</select>";
				
			} else if(select_name_array[i] == 'appl_name') {
				
				select_html += "<option value=''>--선택--</option>"
				
				for(var j=0; j<appl_array.length; j++) {
					select_html += "<option value='"+appl_array[j].c_cd+"'>"+appl_array[j].c_nm+"</option>"
				}
				
				select_html += "</select>";
				
			} else if(select_name_array[i] == 'group_name') {
				
				select_html += "<option value=''>업무그룹을 선택하세요</option>" +
							"</select>";
				
			} else if(select_name_array[i] == 'days_cal') {
				var empty_cal_text = '';
				
				if(empty_cal == '') {
					empty_cal_text = '비정규';
				} else {
					empty_cal_text = empty_cal;
				}
				
				select_html = '<select id="'+select_name_array[i]+'" name="'+select_name_array[i]+'" style="width:60%;">';
				select_html += '<option value="*">--선택--</option>';
				select_html += '<option id="op_empty_cal" style="display:none;" value="'+empty_cal+'">'+empty_cal_text+'</option>';
				
				for(var j=0; j<cal_array.length; j++) {
					if(cal_array[j].cal_y == cur_year) {
						select_html += "<option value='"+cal_array[j].cal_cd+"'>"+cal_array[j].cal_cd+"</option>";
					}
				}
				select_html += '</select>';
				select_html += '<span style="float:right;"><input type="checkbox" id="chk_empty_cal" />:비정규 </span>';
				
			} else if(select_name_array[i] == 'weeks_cal') {
				
				select_html += "<option value=''>--선택--</option>";
				
				for(var j=0; j<cal_array.length; j++) {
					if(cal_array[j].cal_y == cur_year) {
						select_html += "<option value='"+cal_array[j].cal_cd+"'>"+cal_array[j].cal_cd+"</option>";
					}
				}
				select_html += "</select>";
				select_html += "<input type='hidden' id='sub_weeks_cal' name='"+select_name_array[i]+"' value='' disabled>";
				
			} else if(select_name_array[i] == 'days_and_or') {
				
				select_html += "<option value='O'>OR</option>" +
								"<option value='A'>AND</option>" +
							"</select>";
				
			} else if(select_name_array[i] == 'node_id') {
				
				select_html += "<option value=''>--선택--</option>"
				
				for(var j=0; j<node_array.length; j++) {
					select_html += "<option value='"+node_array[j].c_cd+"'>"+node_array[j].c_cd+"</option>"
				}
				select_html += "</select>";
				
			} else if(select_name_array[i] == 'owner') {
				
				select_html += "<option value=''>서버를 선택하세요</option>" +
							"</select>";
				
			} else if(select_name_array[i] == 'mem_lib') {
				
				select_html += "<option value=''>서버를 선택하세요</option>" +
							"</select>";
				
			} else if(select_name_array[i] == 'cyclic_type') {
				
				select_html += "<option value='C' cyclic_type='interval'>반복주기</option>" +
								"<option value='V' cyclic_type='interval_sequence'>반복주기(불규칙)</option>" +
								"<option value='S' cyclic_type='specific_times'>반복주기(시간지정)</option>" +
							"</select>";
				
			} else if(select_name_array[i] == 'cyclic_interval_type') {
				
				select_html = "<option value='M'>분</option>" +
								"<option value='H'>시간</option>";
								//"<option value='D'>일</option>"
						
			} else if(select_name_array[i] == 'cyclic_ind') {
				
				select_html += "<option value='S'>START</option>" +
								"<option value='E'>END</option>" +
								"<option value='T'>TARGET</option>" +
							"</select>";
						
			} else if(select_name_array[i] == 'aft_account') {
				select_html += "<option value=''>--선택--</option>"
					
				for(var j=0; j<appl_type_array.length; j++) {
					select_html += "<option value='"+appl_type_array[j].c_nm+"' lhost='"+appl_type_array[j].c_etc_1+
									"' luser='"+appl_type_array[j].c_etc_2+"' rhost='"+appl_type_array[j].c_etc_3+
									"' ruser='"+appl_type_array[j].c_etc_4+"'>"+appl_type_array[j].c_nm+"</option>"
				}
				select_html += "</select>";
			}
			
			$('div[title='+select_name_array[i]+'], select[title='+select_name_array[i]+']').html(select_html);
		}
		
		/* 빈 컬럼 set end */
		
		// 버튼 set
		$('.icon_03_add').button({icons:{primary:'ui-icon-plus'},text:false});
		$('.icon_03_del').button({icons:{primary:'ui-icon-minus'},text:false});
		$('a[action^=cyclic]').hide();
		
		// 실행날짜(dates_str) 달력
		$('#dates_str').addClass('ime_disabled').addClass('mask-pint').attr('maxlength','4').keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;});
		$('#dates_str').unbind('click').click(function() {
			dpCalMin(this.id,'yymmdd','<%=CommonUtil.getDateAddYMD(curOrderYmd,0,0,1) %>');
		});
		
		// 수행범위일(from) 달력
		$('#active_from').addClass('ime_disabled').addClass('mask-pint').attr('maxlength','8').keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;});
		$("#active_from").unbind('click').click(function() {
			dpCalMin(this.id,'yymmdd','<%=CommonUtil.getDateAddYMD(curOrderYmd,0,0,1) %>');
		});
		
		// 수행범위일(to) 달력
		$('#active_till').addClass('ime_disabled').addClass('mask-pint').attr('maxlength','8').keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;});
		$("#active_till").unbind('click').click(function() {
			dpCalMin(this.id,'yymmdd','<%=CommonUtil.getDateAddYMD(curOrderYmd,0,0,1) %>');
		});
		
		// 비활성화
		$('#cmd_line, #cyclic_type, #cyclic_ind, #cyclic_max_rerun, input[name="cond_o_name"]').css('background-color', 'rgb(235, 235, 228)');	// input만 적용, select는 제외
		$('#cmd_line, #cyclic_max_rerun, input[name="cond_o_name"]').attr('readOnly', true);
		$('#cyclic_type, #cyclic_interval_keyin, #cyclic_interval_type, #cyclic_ind, #cyclic_tolerance').attr('disabled', true);
		$('#'+grid_id+'_aft, div[id^=ly_aft_ad_]').find('input, select').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
		
		// 등록/보기 구분
		if($('input[name=ctm_sched_table]').val() == '') {
			getDefJobList();
		}
		
		$('#'+g_m.id).data('grid').onSelectedRowsChanged.subscribe(function (e, args) {
			jobListClick();
		});
	});
	
	// change 이벤트 바인딩
	$(document).on('change', function(event) {
		var change_type = event.target.type; // checkbox,text..
		var change_id = event.target.id;
		var change_value = event.target.value;
		var is_checked = false;	// checkbox 체크여부
		var div_idx = '';
		
		if(change_type == 'checkbox') {
			is_checked = event.target.checked;
		}
		
		if(change_id == 'task_type') {
			taskTypeChange(change_value);
		} else if(change_id == 'appl_name') {
			applChange(change_value);
		} else if(change_id == 'node_id') {
			nodeChange(change_value);
		} else if(change_id == 'chk_confirm_flag') {
			confirmCheck(change_id, is_checked);
		} else if(change_id == 'chk_critical') {
			criticalCheck(change_id, is_checked);
		} else if(change_id.indexOf('chk_sms_yn') > -1 || change_id.indexOf('chk_email_yn') > -1 || change_id.indexOf('chk_msg_yn') > -1) {
			smsEmailCheck(change_id, is_checked);
		} else if(change_id.indexOf('chk_w_day_str_') > -1) {
			wDayStrCheck(change_value);
		} else if(change_id.indexOf('chk_month_') > -1) {
			monthCheck(change_id, is_checked);
		} else if(change_id == 'chk_cyclic') {
			cyclicCheck(change_id, is_checked);
		} else if(change_id == 'cyclic_type') {
			cyclicTypeChange(change_value);
		} else if(change_id.indexOf('ondo_type_') > -1) {
			div_idx = $(event.target).attr('div_idx');
			onDoTypeChange(change_id, change_value, event, div_idx, grid_id);
		} else if(change_id.indexOf('do_act_') > -1) {
			div_idx = $(event.target).parent().attr('div_idx');
			// on은 1개여서 do만 event
			doTypeChange(change_value, event, div_idx, grid_id);
		} else if(change_id.indexOf('do_force_odate_') > -1 || change_id.indexOf('do_cond_odate_') > -1 || change_id == 'dates_str') {
			$('#'+change_id).val(change_value.substring(4));
		} else if(change_id.indexOf('_hh') > -1 || change_id.indexOf('_mm') > -1) {
			hhMmChange(change_id);
		} else if(change_id == 'aft_sel') {
			aftTypeChange(change_value, grid_id);
		} else if(change_id == 'chk_maybe_cond') {
			maybeCondAddDel(is_checked, condOGridObj);
		} else if(change_id == 'days_cal') {
			daysCalChange(change_value, empty_cal);
		} else if(change_id == 'chk_empty_cal') {
			emptyCalCheck(is_checked);
		} else if(change_id == 'active_till') {
			if($('#days_cal').val() == empty_cal) {
				$('#'+change_id).val('');
				alert('비정기일 경우 수행범위은 From만 지정 가능합니다.');
			}
		} else if(change_id.indexOf('chk_aft_') > -1) {
			aftMenuCheck(change_id, is_checked);
		} else if(change_id.indexOf('aft_srcopt_') > -1) {
			aftSrcoptChange(change_id, change_value);
		} else if(change_id.indexOf('aft_if_exist_') > -1) {
			aftDstoptChange(change_id, change_value);
		} else if(change_id == 'aft_account') {
			aftAccountChange();
		} else if(change_id == 'ignore_yn') {
			ignoreYnChange(change_value);
		}
		
		$('input[name^=user_nm]').unbind('keypress').keypress(function(e){
			if(e.keyCode==13 && trim($(this).val())!=''){
				getUserList($(this).val(), $(this).attr('name'), 'user_cd');
			}
		});
	});
	
	$(document).on('keyup', '#job_name', function(e){
		if($('#job_name').val() != '' && $('#job_name').val() != undefined) {
			$('input[name=cond_o_name]').each(function(i) {
				if(i == 0) {
					$(this).val($('#job_name').val()+cond_post_fix);
				} else if($(this).attr('id') == 'maybe_cond_o_name') {
					$(this).val(cond_maybe+$('#job_name').val()+cond_post_fix);
				}
			});
			$('input[name=memname]').val($('#job_name').val()+'.sh');
		} else {
			$('input[name=cond_o_name], input[name=memname]').each(function(i) {
				$(this).val('');
				return false;
			});
		}
	});
	
	$(document).on('keyup', 'input[name=cond_i_name], input[name=cond_o_name]', function(e){
		if(e.keyCode==13 && trim($(this).val())!=''){
			getAutoActJobList(this);
		}
	});
	
	$(document).on('keyup', '#imsi_late_exec', function(e){
		if($('#imsi_late_exec').val() != '' && $('#imsi_late_exec').val() != undefined) {
			var late_exec = '>' + strPad(3, $('#imsi_late_exec').val(), '0', 'L');	
			
			$('#enco_late_exec').val(late_exec);
			//$('#late_exec').val(encodeURIComponent(late_exec));
		} else {
			$('#enco_late_exec').val('');
		}
	});
	
	// click 이벤트 바인딩
	$(document).on('click','a[class^=icon_03]', function(event) {
		
		var action = $(this).attr('action');	// cyclic,condition 등등
		var cyclic_type = '';
		var cyclic_type_text = '';
		
		if(action.indexOf('user_nm') > -1) {
			userInfoDel(this);
		} else if(action.indexOf('cyclic_int_seq') > -1) {
			
			cyclic_type = $('#cyclic_type :selected').attr('cyclic_type');
			cyclic_type_text = $('#cyclic_type :selected').text();
			
			cyclicIntSeqRowAddDel(intSeqGridObj, action, cyclic_type, cyclic_type_text);
		} else if(action.indexOf('cyclic_spec_times') > -1) {
			cyclic_type = $('#cyclic_type :selected').attr('cyclic_type');
			cyclic_type_text = $('#cyclic_type :selected').text();
			
			cyclicSpecTimesRowAddDel(specTimesGridObj, action, cyclic_type, cyclic_type_text);
		} else if(action.indexOf('cond_i') > -1) {
			condIRowAddDel(condIGridObj, action);
		} else if(action.indexOf('cond_o') > -1) {
			condORowAddDel(condOGridObj, action, false);
		} else if(action.indexOf('var') > -1) {
			varRowAddDel(varGridObj, action);
		} else if(action.indexOf('shout') > -1) {
			shoutRowAddDel(shoutGridObj, action);
		} else if(action.indexOf('resource') > -1) {
			resourceRowAddDel(resourceGridObj, action);
		} else if(action.indexOf('on_do') > -1) {
			onDoRowAddDel(onDoGridObj, action);
		} else if(action.indexOf('aft') > -1) {
			aftRowAddDel(aftGridObj, action);
		}
	});
	
	// click 이벤트 바인딩
	$(document).on('click','span[id^=show_ly_]', function(event) {
		var aft_sub_no = $(this).attr('aft_sub_no');
		$('#ly_aft_ad_'+aft_sub_no).show();
	});
	
	// click 이벤트 바인딩
	$(document).on('click','span[id^=ly_close_]', function(event) {
		var aft_sub_no = $(this).attr('aft_sub_no');
		$('#ly_aft_ad_'+aft_sub_no).hide();
	});
	
	$(document).on('click','#month_days_div_open', function(event) {
		$('#month_days_div').show();
	});
	
	$('#set_var_div_open').on('click', function(event) {
		$('#set_var_div').show();
	});
	
	$('#btn_ins').button().unbind('click').click(function() {
		var msg = '';
		
		if(confirm('작업을 저장하시겠습니까?')) {
			var valid_obj = ctmValidation(grid_id);
			
			if(valid_obj.result) {
				if($('#aft_sel').val() == 'AFT') {
					aftSet();
				}
				afterSet();
				goPrc('ins');
			} else {
				for(var i=0; i<valid_obj.msg.length; i++) {
					msg += i + '. ' + valid_obj.msg[i] + '\n';
				}
				alert(msg);
			}
		}
	});
	
	$('#btn_udt').button().unbind('click').click(function() {
		var msg = '';
		
		if(confirm('작업을 수정하시겠습니까?')) {
			var valid_obj = ctmValidation(grid_id);
			
			if(valid_obj.result) {
				if($('#aft_sel').val() == 'AFT') {
					aftSet();
				}
				afterSet();
				goPrc('udt');
			} else {
				for(var i=0; i<valid_obj.msg.length; i++) {
					msg += i + '. ' + valid_obj.msg[i] + '\n';
				}
				alert(msg);
			}
		}
	});
	
	$('#btn_del').button().unbind('click').click(function() {
		if(confirm('작업을 삭제하시겠습니까?')) {
			goPrc('del');
		}
	});
	
	$('#btn_modify').button().unbind('click').click(function() {
		$('.imsi_text').hide();
		$('input').show();
		$('input[type=checkbox]').removeAttr('disabled');
		$('select').show();
		$('#job_desc').show();
		$('#err_desc').show();
		
		$('#btn_udt').show();
		$('#btn_cancel').show();
		$('#btn_modify').hide();
		$('#btn_del').hide();
		
		$('a[class^=icon_03]').not($('a[action^=cyclic], a[action^=aft]')).show();
		$('.imsi_hide').show();
		$('.colon').show();
		$('.slash').show();
		//$('#'+grid_id+'_aft').find('select').css('background-color', 'white');
		//$('div[id^=ly_aft_ad_]').find('input, select').removeAttr('disabled').removeAttr('readOnly').css('background-color', 'white');
		if($('#aft_sel').val() == 'AFT') {
			$('#aft_sel').val('AFT').trigger('change');
			$('div[id^=ly_aft_ad_]').each(function(i) {
				if($(this).find('select[name=aft_srcopt]').val() == '2' || $(this).find('select[name=aft_srcopt]').val() == '3') {
					$(this).find('input[name=aft_newname]').removeAttr('readOnly').css('background-color', 'white');
				} else {
					$(this).find('input[name=aft_newname]').css('background-color', 'rgb(235, 235, 228)');
				}
				if($(this).find('select[name=aft_dstopt]').val() == '1' || $(this).find('select[name=aft_dstopt]').val() == '2') {
					$(this).find('input[name=aft_dest_newname]').removeAttr('readOnly').css('background-color', 'white');
				} else {
					$(this).find('input[name=aft_dest_newname]').css('background-color', 'rgb(235, 235, 228)');
				}
				
				$(this).find('input[name=aft_file_pfx]').removeAttr('readOnly').css('background-color', 'white');
			});
		} else {
			$('#aft_sel').val('');
		}
		
		// maybe 비활성화
		$('input[name=cond_o_name]').each(function(i) {
			if($(this).val().indexOf(cond_maybe) > -1) {
				$(this).attr('readOnly', true).css('background-color', 'rgb(235, 235, 228)');
			}
		});
		
		$('#'+grid_id+'_on_do').find('select, input').css('background-color', 'rgb(235, 235, 228)');
		$('#'+grid_id+'_on_do').find('select').attr('disabled', true);
		$('#'+grid_id+'_on_do').find('input').attr('readOnly', true);
	});
	
	$('#btn_cancel').button().unbind('click').click(function(e) {
		jobListClick();
	});
	
	function goPrc(flag){
		
		var f_1 = document.f_1;
		
		f_1.flag.value = flag;
		/*
		if(flag == 'ins') {
			f_1.ver_seq.value = '1';
		}
		*/
		//return;
		
		try{viewProgBar(true);}catch(e){}
		f_1.target = prcFrameId;
		f_1.action = "<%=sContextPath %>/works.do?c=popDefJobM_ctm_p"; 
		f_1.submit();
	}
	
	function taskTypeChange(task_type) {
		
		$('#aster_memname').hide();
		$('#aster_mem_lib').hide();
		$('#aster_cmd_line').hide();
		
		$('input[name=memname]').val('');
		$('select[name=mem_lib]').val('');
		$('input[name=cmd_line]').val('');
		
		$('input[name=memname]').removeAttr('readonly');
		$('select[name=mem_lib]').removeAttr('disabled');
		$('input[name=cmd_line]').removeAttr('readonly');
		
		$('input[name=memname]').css('background-color', 'white');
		$('select[name=mem_lib]').css('background-color', 'white');
		$('input[name=cmd_line]').css('background-color', 'white');
		
		if(task_type == 'Job') {
			
			$('#aster_memname').show();
			$('#aster_mem_lib').show();
			
			$('select[name=cmd_line]').attr('disabled', true);
			
			$('selet[name=cmd_line]').css('background-color', 'rgb(235, 235, 228)');
			$('#aft_sel').removeAttr('disabled').css('background-color', 'white');
			
		} else if(task_type == 'Command') {
			
			$('#aster_cmd_line').show();
			
			$('input[name=memname]').attr('readonly', true);
			$('select[name=mem_lib]').attr('disabled', true);
			
			$('input[name=memname]').css('background-color', 'rgb(235, 235, 228)');
			$('select[name=mem_lib]').css('background-color', 'rgb(235, 235, 228)');
			
			$('#aft_sel').val('');
			$('#aft_sel').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			
		} else if(task_type == 'Dummy') {
			
			//$('input[name=owner]').val('ctmagent');
			$('input[name=memname]').val('dummy');
			$('select[name=mem_lib]').val('');
			//$('input[name=cmd_line]').val('dummy');
			
			$('input[name=memname]').attr('readonly', true);
			$('select[name=mem_lib]').attr('disabled', true);
			$('input[name=cmd_line]').attr('readonly', true);
			
			$('input[name=memname]').css('background-color', 'rgb(235, 235, 228)');
			$('select[name=mem_lib]').css('background-color', 'rgb(235, 235, 228)');
			$('input[name=cmd_line]').css('background-color', 'rgb(235, 235, 228)');
			
			$('#aft_sel').val('');
			$('#aft_sel').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
		}
	}
	
	function applChange(change_value) {
		
		var group_name_html = '';
		
		if(change_value == '' || change_value == undefined) {
			
			group_name_html = '<option value="">업무그룹을 선택하세요</option>';
			
		} else {
			
			for(var i=0; i<appl_array.length; i++) {
				if(appl_array[i].c_cd == change_value) {
					var group_names = appl_array[i].c_etc_9.split(',');
					
					group_name_html = '<option value="">--선택--</option>';
					
					for(var j=0; j<group_names.length; j++) {
						group_name_html += '<option value="'+group_names[j]+'">'+group_names[j]+'</option>';
					}
				}
			}
		}
		
		$('#group_name').html(group_name_html);
	}
	
	function nodeChange(change_value, mem_lib_value) {
		
		var owner_html = '';
		
		if(change_value == '' || change_value == undefined) {
			
			owner_html = '<option value="">서버를 선택하세요</option>';
			
		} else {
			
			for(var i=0; i<node_array.length; i++) {
				if(node_array[i].c_cd == change_value) {
					var owners = node_array[i].c_etc_7.split(',');
					
					owner_html = '<option value="">--선택--</option>';
					
					for(var j=0; j<owners.length; j++) {
						owner_html += '<option value="'+owners[j]+'">'+owners[j]+'</option>';
					}
				}
			}
		}
		
		$('#owner').html(owner_html);
		
		if(mem_lib_value != undefined && mem_lib_value != '') {
			setMemLib(change_value, mem_lib_value);
		}
	}
	
	function confirmCheck(change_id, is_checked) {
		
		var confirm_val = 0;
		var confirm_id = change_id.substring(4);	// chk_ 제거
		
		if(is_checked) {
			confirm_val = 1;
		}
		
		$('#'+confirm_id).val(confirm_val);
	}

	function criticalCheck(change_id, is_checked) {
		
		var critical_val = 0;
		var critical_id = change_id.substring(4);	// chk_ 제거
		
		if(is_checked) {
			critical_val = 1;
		}
		
		$('#'+critical_id).val(critical_val);
	}
	
	function smsEmailCheck(check_id, is_checked) {
		
		var value = 'N';
		check_id = check_id.substring(4);	// chk_ 제거
		
		if(is_checked) {
			value = 'Y';
		}
		
		$('input[name='+check_id+']').val(value);
	}

	function wDayStrCheck(check_value) {
		
		var w_day_str_length = $('input[id^=chk_w_day_str]').length;
		var w_day_str_val = '';
		
		for(var i=0; i<w_day_str_length; i++) {
			
			var is_checked = $('#chk_w_day_str_'+i).is(':checked');
			
			if(is_checked) {
				w_day_str_val += $('#chk_w_day_str_'+i).val() + ',';
			}
		}
		
		w_day_str_val = w_day_str_val.substring(0, w_day_str_val.length-1);	// 끝의 , 제거
		$('#w_day_str').val(w_day_str_val);
	}

	function monthCheck(change_id, is_checked) {
		
		var month_val = 0;
		var month_id = change_id.substring(4);	// chk_ 제거
		
		if(is_checked) {
			month_val = 1;
		}
		
		$('#'+month_id).val(month_val);
	}
	
	function cyclicCheck(change_id, is_checked) {
		
		var cyclic_val = 0;
		var cyclic_id = change_id.substring(4);	// chk_ 제거
		
		if(!is_checked) {	//cyclic이 아닐 때
			
			$('a[action^=cyclic]').hide();
			$('[name^=cyclic_]').not($('#cyclic_max_rerun')).attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			$('[id^=aster_cyclic]').hide();
			
			$('#max_wait').val('7');
			$('#cyclic_max_rerun').val('0').attr('readOnly', true).css('background-color', 'rgb(235, 235, 228)');
			
		} else if(is_checked) {	//cyclic일 때
			
			var cyclic_type = $('#cyclic_type :selected').val();
			cyclic_val = 1;
			
			$('#cyclic_type').removeAttr('disabled').css('background-color', 'white');
			cyclicTypeChange(cyclic_type);
			
			$('#max_wait').val('0');
			$('#cyclic_max_rerun').removeAttr('readOnly').css('background-color', 'white');
		}
		$('#'+cyclic_id).val(cyclic_val);
	}
	
	function cyclicTypeChange(cyclic_type) {
		
		$('a[action^=cyclic]').hide();
		$('[id^=aster_cyclic]').hide();
		
		if(cyclic_type == 'C') {
			
			$('#cyclic_interval_keyin').removeAttr('disabled').css('background-color', 'white');
			$('#cyclic_interval_type').removeAttr('disabled').css('background-color', 'white');
			$('#cyclic_ind').removeAttr('disabled').css('background-color', 'white');
			
			$('#cyclic_tolerance').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			$('input[name=cyclic_specific_times]').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			//$('input[name=cyclic_specific_times_keyin]').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			$('#cylic_specific_times_hh, #cyclic_specific_times_mm').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			$('input[name=cyclic_interval_sequence]').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			$('input[name=cyclic_interval_sequence_keyin]').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			$('select[id^=specific_times_]').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			$('input[id^=specific_times_]').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			
			$('#aster_cyclic_interval_keyin').show();
			
			$('#cyclic_ind option').each(function(i) {	// target 활성화
				if($('#cyclic_ind option:eq('+i+')').val() == 'T') {
					$('#cyclic_ind option:eq('+i+')').show();
				}
			});
			
		} else if(cyclic_type == 'V') {
			
			$('#cyclic_interval_keyin').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			$('#cyclic_interval_type').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			$('#cyclic_tolerance').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			
			$('input[name=cyclic_specific_times]').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			//$('input[name=cyclic_specific_times_keyin]').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			$('#cylic_specific_times_hh, #cyclic_specific_times_mm').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			
			$('#cyclic_ind').removeAttr('disabled').css('background-color', 'white');
			$('input[name=cyclic_interval_sequence]').removeAttr('disabled').css('background-color', 'white');
			$('input[name=cyclic_interval_sequence_keyin]').removeAttr('disabled').css('background-color', 'white');
			$('select[name=cyclic_interval_sequence_type]').removeAttr('disabled').css('background-color', 'white');
			$('select[id^=specific_times_]').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			$('input[id^=specific_times_]').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			
			$('a[action^=cyclic_int_seq]').show();
			
			$('#cyclic_ind option').each(function(i) {	// target 비활성화
				if($('#cyclic_ind option:eq('+i+')').val() == 'T') {
					$('#cyclic_ind option:eq('+i+')').hide();
					$('#cyclic_ind').val('S').attr('selected');
				}
			});
			
		} else if(cyclic_type == 'S') {
			
			$('#cyclic_interval_keyin').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			$('#cyclic_interval_type').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			$('#cyclic_ind').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			
			$('input[name=cyclic_interval_sequence]').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			$('input[name=cyclic_interval_sequence_keyin]').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			$('select[name=cyclic_interval_sequence_type]').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			
			$('#cyclic_tolerance').removeAttr('disabled').css('background-color', 'white');
			$('input[name=cyclic_specific_times]').removeAttr('disabled').css('background-color', 'white');
			//$('input[name=cyclic_specific_times_keyin]').removeAttr('disabled').css('background-color', 'white');
			$('#cylic_specific_times_hh, #cyclic_specific_times_mm').removeAttr('disabled').css('background-color', 'white');
			$('select[id^=specific_times_]').removeAttr('disabled').css('background-color', 'white');
			$('input[id^=specific_times_]').removeAttr('disabled').css('background-color', 'white');
			
			$('#aster_cyclic_tolerance').show();
			$('a[action^=cyclic_spec_times]').show();
		}
	}
	
	function cyclicIntSeqRowAddDel(intSeqGridObj, action, cyclic_type, cyclic_type_text, value, value_type) {
		
		if(action.indexOf('add') > -1) {
			
			var selected_m = '';
			var selected_h = '';
			var selected_d = '';
			var int_seq_type = '';
			var display_html = '';
			var text = '';
			
			if(value != '' && value != undefined && value_type != '' && value_type != undefined) {
				if(value_type == 'M') {
					selected_m = 'selected';
					value_type = '분';
				} else if(value_type == 'H') {
					selected_h = 'selected';
					value_type = '시간';
				} else if(value_type == 'D') {
					selected_d = 'selected';
					value_type = '일';
				}
				display_html = 'display:none;';
				
			} else {
				value = '';
				value_type = '';
			}
			
			text = '<spna class="imsi_text">' + value + value_type + '</span>';
			
			var select_html = '<select name="cyclic_interval_sequence_type" style="'+display_html+'">' +
								'<option value="M" '+selected_m+'>분</option>' +
								'<option value="H" '+selected_h+'>시간</option>' +
								//'<option value="D" '+selected_d+'>일</option>' +
							'</select>';
			var input_name = 'cyclic_' + cyclic_type + '_keyin';
			
			var row = {
						grid_idx : ++int_seq_idx_no
						,grid_title : cyclic_type
						//,c_1 : cyclic_type_text
						,c_1 : '<div class="gridInput_area" >' + 
									'<input type="text" name="'+input_name+'" class="ime_disabled_num" maxlength="4" style="width:68%;'+display_html+'" value="'+value+'">' +
									'&nbsp;' +
									select_html + text +
								'</div>'
			};
			
			addGridRow(intSeqGridObj, row);
			
		} else if(action.indexOf('del') > -1) {
			
			var grid_idxs = new Array();
			var is_equal_cyclic_type = false;
			var grid_title = '';
			var aSelRow = $('#'+intSeqGridObj.id).data('grid').getSelectedRows();
			
			for(var i=0; i<aSelRow.length; i++) {
				grid_title = getCellValue(intSeqGridObj, aSelRow[i], 'grid_title');
				
				if(grid_title == cyclic_type) {	// 불규칙일때는 불규칙만 삭제/ 시간지정일때는 시간지정만 삭제
					grid_idxs.push(getCellValue(intSeqGridObj, aSelRow[i], 'grid_idx'));
				}
			}
			
			for(var i=0; i<grid_idxs.length; i++) {
				delGridRowNoInvGridIdx(intSeqGridObj, grid_idxs[i]);
			}
		}
		
		ime_disabled_num();
	}
	
	function cyclicSpecTimesRowAddDel(specTimesGridObj, action, cyclic_type, cyclic_type_text, value) {
		
		if(action.indexOf('add') > -1) {
			
			var display_html = '';
			var text = '';
			var select_html = '';
			var value_hh = '';
			var value_mm = '';
			var selected_html = '';
			
			if(value != '' && value != undefined && value.length == 4 && Number(value) < 2360 ) {
				display_html = 'display:none;';
				value_hh = value.substring(0,2);
				value_mm = value.substring(2);
			} else {
				value = '';
			}
			
			text = '<span class="imsi_text">' + value + '</span>';
			
			select_html  = '<select id="'+cyclic_type+'_'+(spec_times_idx_no+1)+'_hh" style="'+display_html+'">' +
						'<option value="">--</option>';
			for(var j=0; j<24; j++) {
				if(strPad(2, String(j), '0', 'L') == value_hh) {
					selected_html = 'selected';
				} else {
					selected_html = '';
				}
				select_html += '<option value="'+strPad(2, String(j), '0', 'L')+'" '+selected_html+'>'+strPad(2, String(j), '0', 'L')+'</option>';
			}
			select_html += '</select> : ';
			select_html  += '<select id="'+cyclic_type+'_'+(spec_times_idx_no+1)+'_mm" style="'+display_html+'">' +
						'<option value="">--</option>';
						
			for(var j=0; j<60; j++) {
				if(strPad(2, String(j), '0', 'L') == value_mm) {
					selected_html = 'selected';
				} else {
					selected_html = '';
				}
				select_html += '<option value="'+strPad(2, String(j), '0', 'L')+'" '+selected_html+'>'+strPad(2, String(j), '0', 'L')+'</option>';
			}
			select_html += '</select>';
			
			var row = {
						grid_idx : ++spec_times_idx_no
						,grid_title : cyclic_type
						//,c_1 : cyclic_type_text
						,c_1 : '<div title="cyclic_'+cyclic_type+'" >' + 
									select_html +
									'<input type="hidden" id="'+cyclic_type+'_'+(spec_times_idx_no)+'" name="'+cyclic_type+'_'+(spec_times_idx_no)+'" value="'+value+'" />' +
									text +
								'</div>'
			};
			
			addGridRow(specTimesGridObj, row);
			
		} else if(action.indexOf('del') > -1) {
			
			var grid_idxs = new Array();
			var is_equal_cyclic_type = false;
			var grid_title = '';
			var aSelRow = $('#'+specTimesGridObj.id).data('grid').getSelectedRows();
			
			for(var i=0; i<aSelRow.length; i++) {
				grid_title = getCellValue(specTimesGridObj, aSelRow[i], 'grid_title');
				
				if(grid_title == cyclic_type) {	// 불규칙일때는 불규칙만 삭제/ 시간지정일때는 시간지정만 삭제
					grid_idxs.push(getCellValue(specTimesGridObj, aSelRow[i], 'grid_idx'));
				}
			}
			
			for(var i=0; i<grid_idxs.length; i++) {
				delGridRowNoInvGridIdx(specTimesGridObj, grid_idxs[i]);
			}
		}
		
		ime_disabled_num();
	}
	
	function userInfoDel(this_) {
		$(this_).parent().find('input').css('background-color', 'white');
		$(this_).parent().find('input[name^=user]').val('');
		$(this_).parent().find('input[type=checkbox]:checked').trigger('click');
	}
	
	function condIRowAddDel(condIGridObj, action, cond_name, odate, and_or, and_or_text) {
		
		if(action == 'cond_i_add') {
			
			var selected_odate_odat = '';
			var selected_odate_stat = '';
			var selected_odate_prev = '';
			
			var selected_and_or_a = '';
			var selected_and_or_o = '';
			
			var style_html = '';
			
			if(cond_name != '' && cond_name != undefined && odate != '' && odate != undefined && and_or != '' && and_or != undefined) {
				if(odate == 'ODAT') {
					selected_odate_odat = 'selected';
				} else if(odate == 'STAT') {
					selected_odate_stat = 'selected';
				} else if(odate == 'PREV') {
					selected_odate_prev = 'selected';
				}
				
				if(and_or == 'A') {
					selected_and_or_a = 'selected';
				} else if(and_or == 'O') {
					selected_and_or_o = 'selected';
				}
				
				style_html = 'display:none;';
			} else {
				selected_odate_odat = 'selected';
				selected_and_or_a = 'selected';
				
				cond_name = '';
				odate = '';
				and_or = '';
				and_or_text = '';
			}
			
			var cond_i_date_select_html = '<select name="cond_i_odate" style="width:100%;'+style_html+'">' +
											'<option value="ODAT" '+selected_odate_odat+'>ODAT</option>' +
											'<option value="STAT" '+selected_odate_stat+'>STAT</option>' +
											'<option value="PREV" '+selected_odate_prev+'>PREV</option>' +
										'</select>' +
										'<span class="imsi_text">' + odate + '</span>';
			
			var cond_i_and_or_html = '<select name="cond_i_and_or" style="width:100%;'+style_html+'">' +
										'<option value="A" '+selected_and_or_a+'>AND</option>' +
										'<option value="O" '+selected_and_or_o+'>OR</option>' +
									'</select>' +
									'<span class="imsi_text">' + and_or_text + '</span>';
			
			var row = {
					grid_idx : ++condition_i_idx_no
					,grid_title : 'condition_i'
					,cond_name : '<div class="gridInput_area" >' + 
								'<input type="text" name="cond_i_name" class="ime_disabled" style="width:100%;'+style_html+'" placeholder="작업명 검색어 입력" value="'+cond_name+'" />' +
								'<span class="imsi_text">'+cond_name+'</span>' +
							'</div>'
					,odate : cond_i_date_select_html
					,and_or : cond_i_and_or_html
			};
			
			addGridRow(condIGridObj, row);
			ime_disabled();
			
		} else if(action == 'cond_i_del') {
			
			var grid_idxs = new Array();
			var aSelRow = $('#'+condIGridObj.id).data('grid').getSelectedRows();
			
			for(var i=0; i<aSelRow.length; i++) {
				grid_idxs.push(getCellValue(condIGridObj, aSelRow[i], 'grid_idx'));
			}
			for(var i=0; i<grid_idxs.length; i++) {
				delGridRowNoInvGridIdx(condIGridObj, grid_idxs[i]);
			}
		}
	}
	
	function condORowAddDel(condOGridObj, action, is_maybe, cond_name, odate, sign) {
		
		if(action == 'cond_o_add') {
			
			var selected_odate_odat = '';
			var selected_odate_stat = '';
			var selected_odate_prev = '';
			
			var selected_sign_p = '';
			var selected_sign_m = '';
			
			var style_html = '';
			
			var id_html = '';
			
			if(cond_name != '' && cond_name != undefined && odate != '' && odate != undefined && sign != '' && sign != undefined) {
				if(odate == 'ODAT') {
					selected_odate_odat = 'selected';
				} else if(odate == 'STAT') {
					selected_odate_stat = 'selected';
				} else if(odate == 'PREV') {
					selected_odate_prev = 'selected';
				}
				
				if(sign == '+') {
					selected_sign_p = 'selected';
				} else if(sign == '-') {
					selected_sign_m = 'selected';
				}
				
				style_html = 'display:none;';
			} else {
				selected_sign_p = 'selected';
				selected_sign_m = '';
				
				cond_name = '';
				odate = '';
				sign = '';
			}
			
			if(is_maybe) {
				id_html = 'id="maybe_cond_o_name"';
			}
			
			var cond_o_date_select_html = '<select name="cond_o_odate" style="width:100%;'+style_html+'">' +
											'<option value="ODAT" '+selected_odate_odat+'>ODAT</option>' +
											'<option value="STAT" '+selected_odate_stat+'>STAT</option>' +
											'<option value="PREV" '+selected_odate_prev+'>PREV</option>' +
										'</select>' +
										'<span class="imsi_text">'+odate+'</span>';
			
			var cond_o_sign_html = '<select name="cond_o_sign" style="width:100%;'+style_html+'">' +
										'<option value="+" '+selected_sign_p+'>+</option>' +
										'<option value="-" '+selected_sign_m+'>-</option>' +
									'</select>' +
									'<span class="imsi_text">'+sign+'</span>';
			
			var row = {
					grid_idx : ++condition_o_idx_no
					,grid_title : 'condition_o'
					,cond_name : '<div class="gridInput_area">' + 
								'<input type="text" '+id_html+' name="cond_o_name" class="ime_disabled" style="width:100%;'+style_html+'" value="'+cond_name+'" />' +
								'<span class="imsi_text">'+cond_name+'</span>' +
							'</div>'
					,odate : cond_o_date_select_html
					,sign : cond_o_sign_html
			};
			
			addGridRow(condOGridObj, row);
			ime_disabled();
			
		} else if(action == 'cond_o_del') {
			
			var grid_idxs = new Array();
			var aSelRow = $('#'+condOGridObj.id).data('grid').getSelectedRows();
			
			for(var i=0; i<aSelRow.length; i++) {
				var is_maybe = false;
				$('#'+condOGridObj.id).find('input[name=cond_o_name]').each(function(j) {
					if(j == aSelRow[i]) {
						if($(this).val().indexOf(cond_maybe) > -1 && $('#chk_maybe_cond').is(':checked')) {
							is_maybe = true;
						}
					}
				});
				
				if(!is_maybe) {
					grid_idxs.push(getCellValue(condOGridObj, aSelRow[i], 'grid_idx'));
				}
			}
			for(var i=0; i<grid_idxs.length; i++) {
				delGridRowNoInvGridIdx(condOGridObj, grid_idxs[i]);
			}
			
			if(is_maybe) {
				alert('MAYBE CONDITION 삭제는 체크박스를 해제해 주세요.');
			}
		}
	}
	
	function varRowAddDel(varGridObj, action, var_name, var_value) {
		
		if(action == 'var_add') {
			
			var style_html = '';
			
			if(var_name != undefined && var_value != undefined) {
				style_html = 'display:none;';
			} else {
				var_name = '';
				var_value = '';
			}
			
			var var_name_html = '<div class="gridInput_area">' + 
									'<input type="text" name="var_name" class="ime_disabled" style="width:100%;'+style_html+'" value="'+var_name+'" />' +
									'<span class="imsi_text">'+var_name+'</span>' +
								'</div>';
			
			var var_value_html = '<div class="gridInput_area">' + 
									'<input type="text" name="var_value" class="ime_disabled" style="width:100%;'+style_html+'" value="'+var_value+'" />' +
									'<span class="imsi_text">'+var_value+'</span>' +
								'</div>';
			
			var row = {
					grid_idx : ++var_idx_no
					,grid_title : 'var'
					,var_name : var_name_html
					,var_value : var_value_html
			};
			
			addGridRow(varGridObj, row);
			
		} else if(action == 'var_del') {
			
			var grid_idxs = new Array();
			var aSelRow = $('#'+varGridObj.id).data('grid').getSelectedRows();
			
			for(var i=0; i<aSelRow.length; i++) {
				grid_idxs.push(getCellValue(varGridObj, aSelRow[i], 'grid_idx'));
			}
			for(var i=0; i<grid_idxs.length; i++) {
				delGridRowNoInvGridIdx(varGridObj, grid_idxs[i]);
			}
		}
	}
	
	function shoutRowAddDel(shoutGridObj, action, when_cond, time, dest, urgency, urgency_text, message) {
		
		if(action == 'shout_add') {
			
			var selected_when_cond_ok = '';
			var selected_when_cond_not_ok = '';
			var selected_when_cond_rerun = '';
			var selected_when_cond_sub = '';
			var selected_when_cond_time = '';
			var selected_when_cond_exec = '';
			
			var selected_urgency_r = '';
			var selected_urgency_u = '';
			var selected_urgency_v = '';
			
			var selected_dest_em = '';
			var selected_dest_dest = '';
			var selected_dest_log = '';
			var selected_dest_console = '';
			var selected_dest_sms = '';
			
			var disabled_html = '';
			var style_html = '';
			var sub_option_html = '';
			var id_html = '';
			
			var add_class_html = '';
			var class_html = '';
			
			if(when_cond != undefined && time != undefined && dest != undefined && urgency != undefined && message != undefined) {
				if(when_cond == 'OK') {
					selected_when_cond_ok = 'selected';
				} else if(when_cond == 'NOTOK') {
					selected_when_cond_not_ok = 'selected';
				} else if(when_cond == 'RERUN') {
					selected_when_cond_rerun = 'selected';
				} else if(when_cond == 'LATESUB') {
					selected_when_cond_sub = 'selected';
					disabled_html = 'disabled';
				} else if(when_cond == 'LATETIME') {
					selected_when_cond_time = 'selected';
					disabled_html = 'disabled';
				} else if(when_cond == 'EXECTIME') {
					selected_when_cond_exec = 'selected';
					disabled_html = 'disabled';
				}
				
				if(urgency == 'R') {
					selected_urgency_r = 'selected';
				} else if(urgency == 'U') {
					selected_urgency_u = 'selected';
				} else if(urgency == 'V') {
					selected_urgency_v = 'selected';
				}
				
				if(dest == 'EM') {
					selected_dest_em = 'selected';
				} else if(dest == 'dest') {
					selected_dest_dest = 'selected';
				} else if(dest == 'IOALOG') {
					selected_dest_log = 'selected';
				} else if(dest == 'CONSOLE') {
					selected_dest_console = 'selected';
				} else if(dest == 'SMS') {
					selected_dest_sms = 'selected';
				}
				
				if(when_cond == 'LATESUB' || when_cond == 'LATETIME' || when_cond == 'EXECTIME') {
					sub_option_html = '<option value="LATESUB" '+selected_when_cond_sub+'>LATESUB</option>' +
										'<option value="LATETIME" '+selected_when_cond_time+'>LATETIME</option>' +
										'<option value="EXECTIME" '+selected_when_cond_exec+'>EXECTIME</option>';
				
					if(when_cond == 'LATESUB') {
						
						id_html = 'id="late_sub"';
						add_class_html = ' late_sub_imsi_disabled';
						class_html = 'late_sub_imsi_disabled';
						
					} else if(when_cond == 'LATETIME') {
						
						id_html = 'id="late_time"';
						add_class_html = ' late_time_imsi_disabled';
						class_html = 'late_time_imsi_disabled';
						
					} else if(when_cond == 'EXECTIME') {
						
						id_html = 'id="late_exec"';
						add_class_html = ' late_exec_imsi_disabled';
						class_html = 'late_exec_imsi_disabled';
					}
				}
				
				style_html = 'display:none;';
			} else {
				selected_when_cond_ok = 'selected';
				selected_urgency_r = 'selected';
				
				when_cond = '';
				time = '';
				dest = '';
				urgency = '';
				urgency_text = '';
				message = '';
			}
			
			var shout_when_html = '<select name="shout_when_cond" style="width:100%;'+style_html+'" '+disabled_html+' class="'+class_html+'">' + 
									'<option value="OK" '+selected_when_cond_ok+'>OK</option>' +
									'<option value="NOTOK" '+selected_when_cond_not_ok+'>NOTOK</option>' +
									'<option value="RERUN" '+selected_when_cond_rerun+'>RERUN</option>' +
									sub_option_html +
								'</select>' +
								'<span class="imsi_text">'+when_cond+'</span>';

			var shout_time_html = '';
			
			if(when_cond == '' && time == '' && dest == '' && urgency == '' && urgency_text == '' && message == '') {
				shout_time_html = '<div class="gridInput_area">' + 
									'<input type="hidden" name="shout_time" />' +
								'</div>';
			} else {
				if(when_cond == 'EXECTIME') {
					shout_time_html = '<div class="gridInput_area">' + 
										'<input type="text" class="late_exec_imsi_disabled" id="enco_late_exec" maxlength="4" style="width:100%;'+style_html+'" '+disabled_html+' value="'+time+'" />' +
										'<input type="hidden" class="late_exec_imsi_disabled" id="late_exec" name="shout_time" disabled />' +
										'<span class="imsi_text">'+time+'</span>' +
									'</div>';
				} else {
					shout_time_html = '<div class="gridInput_area">' + 
										'<input type="text" name="shout_time" '+id_html+' class="ime_disabled_num'+add_class_html+'" maxlength="4" style="width:100%;'+style_html+'" '+disabled_html+' value="'+time+'" />' +
										'<span class="imsi_text">'+time+'</span>' +
									'</div>';
				}
			}
			
			var shout_dest_html = '<select name="shout_dest" style="width:100%;'+style_html+'" '+disabled_html+' class="'+class_html+'">' + 
									'<option value="EM" '+selected_dest_em+'>EM</option>' +
									//'<option value="dest" '+selected_dest_dest+'>DEST</option>' +
									'<option value="IOALOG" '+selected_dest_log+'>IOALOG</option>' +
									'<option value="CONSOLE" '+selected_dest_console+'>CONSOLE</option>' +
									//'<option value="SMS" '+selected_dest_sms+'>SMS</option>' +
								'</select>' +
								'<span class="imsi_text">'+dest+'</span>';
									
			var shout_urgency_html = '<select name="shout_urgency" style="width:100%;'+style_html+'" '+disabled_html+' class="'+class_html+'">' + 
										'<option value="R" '+selected_urgency_r+'>REGULAR</option>' +
										'<option value="U" '+selected_urgency_u+'>URGENT</option>' +
										'<option value="V" '+selected_urgency_v+'>VERY URGENT</option>' +
									'</select>' +
									'<span class="imsi_text">'+urgency_text+'</span>';
			
			var shout_message_html = '<div class="gridInput_area" >' + 
										'<input type="text" name="shout_message" class="ime_disabled'+add_class_html+'" style="width:100%;'+style_html+'" '+disabled_html+' value="'+message+'" />' +
										'<span class="imsi_text">'+message+'</span>' +
									'</div>';
			var row = {
					grid_idx : ++shout_idx_no
					,grid_title : 'message'
					,when_cond : shout_when_html
					,shout_time : shout_time_html
					,shout_dest : shout_dest_html
					,urgency : shout_urgency_html
					,message : shout_message_html
			};
			
			addGridRow(shoutGridObj, row);
			
		} else if(action == 'shout_del') {
			var is_del = false;
			var grid_idxs = new Array();
			var aSelRow = $('#'+shoutGridObj.id).data('grid').getSelectedRows();
			
			for(var i=0; i<aSelRow.length; i++) {
				// 기본셋팅 late_sub/late_time/exec_time 제외
				if(getCellValue(shoutGridObj, aSelRow[i], 'grid_idx') != '0' && getCellValue(shoutGridObj, aSelRow[i], 'grid_idx') != '1'
					&& getCellValue(shoutGridObj, aSelRow[i], 'grid_idx') != '2') {
					grid_idxs.push(getCellValue(shoutGridObj, aSelRow[i], 'grid_idx'));
				} else {
					is_del = true;
				}
			}
			for(var i=0; i<grid_idxs.length; i++) {
				delGridRowNoInvGridIdx(shoutGridObj, grid_idxs[i]);
			}
			
			if(is_del) {
				alert('고정항목은 삭제할 수 없습니다.');
			}
		}
		
		ime_disabled_num();
		ime_disabled();
	}
	
	function resourceRowAddDel(resourceGridObj, action, res_name, quant) {
		
		if(action == 'resource_add') {
			
			var style_html = '';
			
			if(res_name != undefined && quant != undefined) {
				style_html = 'display:none;';
			} else {
				res_name = '';
				quant = '';
			}
			
			var resource_name_html = '<div class="gridInput_area" >' + 
										'<input type="text" name="res_name" class="ime_disabled" style="width:100%;'+style_html+'" value="'+res_name+'" />' +
										'<span class="imsi_text">'+res_name+'</span>' +
									'</div>';
			
			var resource_val_html = '<div class="gridInput_area" >' + 
										'<input type="text" name="quant" class="ime_disabled" style="width:100%;'+style_html+'" value="'+quant+'" />' +
										'<span class="imsi_text">'+quant+'</span>' +
									'</div>';
			
			var row = {
					grid_idx : ++resource_idx_no
					,grid_title : 'resource'
					,res_name : resource_name_html
					,quant : resource_val_html
			};
			
			addGridRow(resourceGridObj, row);
			
		} else if(action == 'resource_del') {
			
			var grid_idxs = new Array();
			var aSelRow = $('#'+resourceGridObj.id).data('grid').getSelectedRows();
			
			for(var i=0; i<aSelRow.length; i++) {
				grid_idxs.push(getCellValue(resourceGridObj, aSelRow[i], 'grid_idx'));
			}
			for(var i=0; i<grid_idxs.length; i++) {
				delGridRowNoInvGridIdx(resourceGridObj, grid_idxs[i]);
			}
		}
	}
	
	function onDoRowAddDel(onDoGridObj, action) {
		
		if(action == 'on_do_add') {
			
			var on_do_html = '<select name="ondo_type" id="ondo_type_'+(on_do_idx_no+1)+'" div_idx="'+(on_do_idx_no+1)+'" style="width:100%;">' +
								'<option value="">선택</option>' +
								'<option value="ON">ON</option>' +
								'<option value="DO">DO</option>' +
								'<option value="DOSHOUT">DOSHOUT</option>' +
								'<option value="DOCOND">DOCOND</option>' +
								'<option value="DOVARIABLE">DOVARIABLE</option>' +
								'<option value="DOFORCEJOB">DOFORCEJOB</option>' +
								'<option value="DOOUTPUT">DOOUTPUT</option>' +
								'<option value="DOMAIL">DOMAIL</option>' +
							'</select>';
									
			var type_html = '<div class="on_do_act" div_idx="'+(on_do_idx_no+1)+'"></div>';
			
			var param_1_k_html = '<div class="param_1_k" div_idx="'+(on_do_idx_no+1)+'"></div>';
			var param_1_v_html = '<div class="param_1_v" div_idx="'+(on_do_idx_no+1)+'"></div>';
			var param_2_k_html = '<div class="param_2_k" div_idx="'+(on_do_idx_no+1)+'"></div>';
			var param_2_v_html = '<div class="param_2_v" div_idx="'+(on_do_idx_no+1)+'"></div>';
			var param_3_k_html = '<div class="param_3_k" div_idx="'+(on_do_idx_no+1)+'"></div>';
			var param_3_v_html = '<div class="param_3_v" div_idx="'+(on_do_idx_no+1)+'"></div>';
			var param_4_k_html = '<div class="param_4_k" div_idx="'+(on_do_idx_no+1)+'"></div>';
			var param_4_v_html = '<div class="param_4_v" div_idx="'+(on_do_idx_no+1)+'"></div>';
			var param_5_k_html = '<div class="param_5_k" div_idx="'+(on_do_idx_no+1)+'"></div>';
			var param_5_v_html = '<div class="param_5_v" div_idx="'+(on_do_idx_no+1)+'"></div>';
			
			var row = {
					grid_idx : ++on_do_idx_no
					,grid_title : 'on_do'
					,c_1 : on_do_html
					,c_2 : type_html
					,c_3 : param_1_k_html
					,c_4 : param_1_v_html
					,c_5 : param_2_k_html
					,c_6 : param_2_v_html
					,c_7 : param_3_k_html
					,c_8 : param_3_v_html
					,c_9 : param_4_k_html
					,c_10 : param_4_v_html
					,c_11 : param_5_k_html
					,c_12 : param_5_v_html
			};
			
			addGridRow(onDoGridObj, row);
			
		} else if(action == 'on_do_del') {
			
			var grid_idxs = new Array();
			var aSelRow = $('#'+onDoGridObj.id).data('grid').getSelectedRows();
			
			for(var i=0; i<aSelRow.length; i++) {
				grid_idxs.push(getCellValue(onDoGridObj, aSelRow[i], 'grid_idx'));
			}
			for(var i=0; i<grid_idxs.length; i++) {
				delGridRowNoInvGridIdx(onDoGridObj, grid_idxs[i]);
			}
		}
	}
	
	function onDoTypeChange(change_id, on_do, event, div_idx, grid_id) {
		
		var is_valid = false;
		
		var type_html = '';
		var get_div_dix  = '';
		var get_on_do = '';
		
		var do_act_hidden_html = onDoHiddenHtml('DO_ACT');
		var stmt_hidden_html = onDoHiddenHtml('STATEMENT');
		var set_var_hidden_html = onDoHiddenHtml('DOVARIABLE');
		var shout_hidden_html = onDoHiddenHtml('DOSHOUT');
		var force_job_hidden_html = onDoHiddenHtml('DOFORCEJOB');
		var sysout_hidden_html = onDoHiddenHtml('DOFORCEJOB');
		var cond_hidden_html = onDoHiddenHtml('DOCOND');
		var mail_hidden_html = onDoHiddenHtml('DOMAIL');
		
		var param_1_k_html = '';
		var param_1_v_html = '';
		var param_2_k_html = '';
		var param_2_v_html = '';
		var param_3_k_html = '';
		var param_3_v_html = '';
		var param_4_k_html = '';
		var param_4_v_html = '';
		var param_5_k_html = '';
		var param_5_v_html = '';
		
		is_valid = onDoChangeValid(change_id, on_do, event, div_idx, grid_id);
		
		if(!is_valid) {
			
			$(event.target).parent().parent().find('div[class^=param]').html('');
			
			if(on_do == 'ON') {
				
				type_html = '<select name="on_act" id="on_act_"'+div_idx+' style="width:100%;">' +
								'<option value="statment" selected>STATEMENT</option>' +
							'</select>';
				
				param_1_k_html = 'STMT';
				param_1_v_html = '<div class="gridInput_area" >' + 
									'<input type="text" name="on_stmt" class="ime_disabled" style="width:100%;" />' +
								'</div>';
				param_2_k_html = 'CODE';
				param_2_v_html = '<div class="gridInput_area" >' + 
									'<input type="text" name="on_code" class="ime_disabled" style="width:100%;" />' +
								'</div>' +
								do_act_hidden_html + set_var_hidden_html + shout_hidden_html + force_job_hidden_html +
								sysout_hidden_html + cond_hidden_html + mail_hidden_html;
				
			} else if(on_do == 'DO') {
				
				type_html = '<select name="do_act" id="do_act_'+div_idx+'" style="width:100%;">' +
								'<option value="" selected>선택</option>' +
								'<option value="OK">OK</option>' +
								'<option value="NOTOK">NOTOK</option>' +
								'<option value="RERUN">RERUN</option>' +
								'<option value="SPCYC">STOP CYCLIC</option>' +
							'</select>';
			
			} else if(on_do == 'DOVARIABLE') {
				
				param_1_k_html = 'NAME';
				param_1_v_html = '<div class="gridInput_area" >' +
									'<input type="text" name="do_var_name" class="ime_disabled" style="width:100%;" />' +
								'</div>';
				
				param_2_k_html = 'VALUE';
				param_2_v_html = '<div class="gridInput_area" >' +
									'<input type="text" name="do_var_value" class="ime_disabled" style="width:100%;" />' +
								'</div>' +
								do_act_hidden_html + stmt_hidden_html + shout_hidden_html + force_job_hidden_html +
								sysout_hidden_html + cond_hidden_html + mail_hidden_html;
								
			} else if(on_do == 'DOSHOUT') {
				
				param_1_k_html = 'DESTINATION';
				param_1_v_html = '<div class="gridInput_area" >' +
									'<input type="text" name="do_shout_dest" class="ime_disabled" style="width:100%;" />' +
								'</div>';
								
				param_2_k_html = 'URGENCY';
				param_2_v_html = '<select name="do_shout_urgency">' + 
									'<option value="R" selected>REGULAR</option>' +
									'<option value="U">URGENT</option>' +
									'<option value="V">VERY URGENT</option>' +
								'</select>';
								
				param_3_k_html = 'MESSAGE';
				param_3_v_html = '<div class="gridInput_area" >' +
									'<input type="text" name="do_shout_message" class="ime_disabled" style="width:100%;" />' +
								'</div>' +
								do_act_hidden_html + stmt_hidden_html + set_var_hidden_html + force_job_hidden_html +
								sysout_hidden_html + cond_hidden_html + mail_hidden_html;
								
			} else if(on_do == 'DOFORCEJOB') {
				
				param_1_k_html = 'TABLE';
				param_1_v_html = '<div class="gridInput_area" >' +
									'<input type="text" name="do_force_table" class="ime_disabled" style="width:100%;" />' +
								'</div>';
								
				param_2_k_html = 'JOBNAME';
				param_2_v_html = '<div class="gridInput_area" >' +
									'<input type="text" name="do_force_job" class="ime_disabled" style="width:100%;" />' +
								'</div>';
								
				param_3_k_html = 'DATE';
				param_3_v_html = '<div class="gridInput_area" >' +
									'<input type="text" name="do_force_odate" id="do_force_odate_'+div_idx+'" class="ime_disabled" style="width:100%;" />' +
								'</div>' +
								do_act_hidden_html + stmt_hidden_html + set_var_hidden_html + shout_hidden_html +
								sysout_hidden_html + cond_hidden_html + mail_hidden_html;
								
			} else if(on_do == 'DOOUTPUT') {
				
				param_1_k_html = 'OPTION';
				param_1_v_html = '<select name="do_output_opt" style="width:100%;">' +
									'<option value="Copy">COPY</option>' +
									'<option value="Move">MOVE</option>' +
									'<option value="Delete">DELETE</option>' +
									'<option value="Release">RELEASE</option>' +
								'</select>';
								
				param_2_k_html = 'PARM';
				param_2_v_html = '<div class="gridInput_area" >' +
									'<input type="text" name="do_output_parm" class="ime_disabled" style="width:100%;" />' +
								'</div>' +
								do_act_hidden_html + stmt_hidden_html + set_var_hidden_html + shout_hidden_html +
								force_job_hidden_html + cond_hidden_html + mail_hidden_html;
								
			} else if(on_do == 'DOCOND') {
				
				param_1_k_html = 'NAME';
				param_1_v_html = '<div class="gridInput_area" >' +
									'<input type="text" name="do_cond_name" class="ime_disabled" style="width:100%;" />' +
								'</div>';
								
				param_2_k_html = 'DATE';
				param_2_v_html = '<div class="gridInput_area" >' +
									'<input type="text" name="do_cond_odate" id="do_cond_odate_'+div_idx+'" class="ime_disabled" style="width:100%;" />' +
								'</div>';
								
				param_3_k_html = 'SIGN';
				param_3_v_html = '<select name="do_cond_sign" style="width:100%;">' +
									'<option value="+">+</option>' +
									'<option value="-">-</option>' +
								'</select>' +
								do_act_hidden_html + stmt_hidden_html + set_var_hidden_html + shout_hidden_html +
								force_job_hidden_html + sysout_hidden_html + mail_hidden_html;
								
			} else if(on_do == 'DOMAIL') {
				
				param_1_k_html = 'URGENCY';
				param_1_v_html = '<select name="do_mail_urgency" style="width:100%;">' +
									'<option value="R">REGULAR</option>' +
									'<option value="U">URGENT</option>' +
									'<option value="V">VERY URGENT</option>' +
								'</select>';
								
				param_2_k_html = 'TO';
				param_2_v_html = '<div class="gridInput_area" >' +
									'<input type="text" name="do_mail_dest" class="ime_disabled" style="width:100%;" />' +
								'</div>';
								
				param_3_k_html = 'CC';
				param_3_v_html = '<div class="gridInput_area" >' +
									'<input type="text" name="do_mail_dest_cc" class="ime_disabled" style="width:100%;" />' +
								'</div>';
								
				param_4_k_html = 'SUBJECT';
				param_4_v_html = '<div class="gridInput_area" >' +
									'<input type="text" name="do_mail_subject" class="ime_disabled" style="width:100%;" />' +
								'</div>';
								
				param_5_k_html = 'MESSAGE';
				param_5_v_html = '<div class="gridInput_area" >' +
									'<input type="text" name="do_mail_message" class="ime_disabled" style="width:100%;" />' +
								'</div>' +
								do_act_hidden_html + stmt_hidden_html + set_var_hidden_html + shout_hidden_html +
								force_job_hidden_html + sysout_hidden_html + cond_hidden_html;
								
			} else if(on_do == '') {
				$(event.target).parent().parent().find('div[class^=param]').html('');
			}
			$(event.target).parent().parent().find('.param_1_k').html(param_1_k_html);
			$(event.target).parent().parent().find('.param_1_v').html(param_1_v_html);
			$(event.target).parent().parent().find('.param_2_k').html(param_2_k_html);
			$(event.target).parent().parent().find('.param_2_v').html(param_2_v_html);
			$(event.target).parent().parent().find('.param_3_k').html(param_3_k_html);
			$(event.target).parent().parent().find('.param_3_v').html(param_3_v_html);
			$(event.target).parent().parent().find('.param_4_k').html(param_4_k_html);
			$(event.target).parent().parent().find('.param_4_v').html(param_4_v_html);
			$(event.target).parent().parent().find('.param_5_k').html(param_5_k_html);
			$(event.target).parent().parent().find('.param_5_v').html(param_5_v_html);
			
			$(event.target).parent().parent().find('.on_do_act').html(type_html);
		}
		
		if(on_do == 'DOCOND' || on_do == 'DOFORCEJOB') {
			$('input[name=do_force_odate], input[name=do_cond_odate]').addClass('ime_disabled').addClass('mask-pint').attr('maxlength','4').keydown(function(e){if(e.keyCode==8) $(this).attr('value',''); return false;});
			$("input[name=do_force_odate], input[name=do_cond_odate]").unbind('click').click(function() {
				dpCalMin(this.id,'yymmdd','<%=CommonUtil.getDateAddYMD(curOrderYmd,0,0,1) %>');
			});
		}
	}
	
	function doTypeChange(do_value, event, div_idx, grid_id) {
		
		var is_valid = false;
		var is_first_do = false;	// 
		
		var do_act_array = new Array();
		
		//var do_act_hidden_html = onDoHiddenHtml('do_act');
		var stmt_hidden_html = onDoHiddenHtml('STATEMENT');
		var set_var_hidden_html = onDoHiddenHtml('DOVARIABLE');
		var shout_hidden_html = onDoHiddenHtml('DOSHOUT');
		var force_job_hidden_html = onDoHiddenHtml('DOFORCEJOB');
		var sysout_hidden_html = onDoHiddenHtml('DOOUTPUT');
		var cond_hidden_html = onDoHiddenHtml('DOCOND');
		var mail_hidden_html = onDoHiddenHtml('DOMAIL');
		
		var param_1_k_html = '';
		var param_1_v_html = '';
		var param_2_k_html = '';
		var param_2_v_html = '';
		var param_3_k_html = '';
		var param_3_v_html = '';
		var param_4_k_html = '';
		var param_4_v_html = '';
		var param_5_k_html = '';
		var param_5_v_html = '';
		
		$(event.target).parent().parent().parent().find('input[name=do_act]').val('');
		
		if(do_value == 'OK' || do_value == 'NOTOK' || do_value == 'RERUN' || do_value == 'SPCYC') {
			/*
			param_1_v_html = '<input type="hidden" name="do_act" value="'+do_value+'" />' + 
								stmt_hidden_html + set_var_hidden_html + shout_hidden_html + force_job_hidden_html +
								sysout_hidden_html + cond_hidden_html + mail_hidden_html;
			*/
			param_1_v_html = stmt_hidden_html + set_var_hidden_html + shout_hidden_html + force_job_hidden_html +
							sysout_hidden_html + cond_hidden_html + mail_hidden_html;
			
			$(event.target).parent().parent().parent().find('input[name=do_act]').val(do_value);
		} 
		
		$(event.target).parent().parent().parent().find('.param_1_k').html(param_1_k_html);
		$(event.target).parent().parent().parent().find('.param_1_v').html(param_1_v_html);
		$(event.target).parent().parent().parent().find('.param_2_k').html(param_2_k_html);
		$(event.target).parent().parent().parent().find('.param_2_v').html(param_2_v_html);
		$(event.target).parent().parent().parent().find('.param_3_k').html(param_3_k_html);
		$(event.target).parent().parent().parent().find('.param_3_v').html(param_3_v_html);
		$(event.target).parent().parent().parent().find('.param_4_k').html(param_4_k_html);
		$(event.target).parent().parent().parent().find('.param_4_v').html(param_4_v_html);
		$(event.target).parent().parent().parent().find('.param_5_k').html(param_5_k_html);
		$(event.target).parent().parent().parent().find('.param_5_v').html(param_5_v_html);
		
		//$(event.target).val('');
		//$(event.target).parent().parent().parent().find('div[class^=param]').html('');
	}
	
	function onDoHiddenHtml(input_name, value) {
		
		var hidden_html = '';
		
		if(value == undefined) {
			value = '';
		}
		
		if(input_name == 'ONDO_TYPE') {
			hidden_html = '<input type="hidden" name="ondo_type" value="'+value+'" />';
		} else if(input_name == 'DO_ACT') {
			hidden_html = '<input type="hidden" name="do_act" value="'+value+'" />';
		} else if(input_name == 'STATEMENT') {
			hidden_html = '<input type="hidden" name="on_stmt" /><input type="hidden" name="on_code" />';
		} else if(input_name == 'DOVARIABLE') {
			hidden_html = '<input type="hidden" name="do_var_name" /><input type="hidden" name="do_var_value" />';
		} else if(input_name == 'DOSHOUT') {
			hidden_html = '<input type="hidden" name="do_shout_dest" /><input type="hidden" name="do_shout_urgency" />' +
							'<input type="hidden" name="do_shout_message" />';
		} else if(input_name == 'DOFORCEJOB') {
			hidden_html = '<input type="hidden" name="do_force_table" /><input type="hidden" name="do_force_job" />' +
							'<input type="hidden" name="do_force_odate" />'
		} else if(input_name == 'DOOUTPUT') {
			hidden_html = '<input type="hidden" name="do_output_opt" /><input type="hidden" name="do_output_parm" />';
		} else if(input_name == 'DOCOND') {
			hidden_html = '<input type="hidden" name="do_cond_name" /><input type="hidden" name="do_cond_odate" />' +
							'<input type="hidden" name="do_cond_sign" />';
		} else if(input_name == 'DOMAIL') {
			hidden_html = '<input type="hidden" name="do_mail_urgency" /><input type="hidden" name="do_mail_dest" />' +
							'<input type="hidden" name="do_mail_dest_cc" /><input type="hidden" name="do_mail_subject" />' +
							'<input type="hidden" name="do_mail_message" />';
		}
		
		return hidden_html;
	}
	
	function onDoChangeValid(change_id, on_do, event, div_idx, grid_id) {
		
		var ondo_type_array = new Array();
		var is_valid = false;
		var nm_1 = '';
		
		$('#'+grid_id+'_on_do').find('select[name=ondo_type]').each(function(i) {
			ondo_type_array.push($(this).val());
			
		});

		for(var i=0; i<ondo_type_array.length; i++) {
			nm_1 = ondo_type_array[i];
			
			if(i == 0 && nm_1 != 'ON' && nm_1 != '') {
				alert('ON으로 시작 해야 합니다.');
				$('#'+change_id).val('').trigger('change');
				is_valid = true;
				break;
			} else if(nm_1 != '' && (nm_1 == ondo_type_array[i+1] || nm_1 == ondo_type_array[i-1])) {
				alert('동일한 타입을 연속 선언할 수 없습니다.');
				$('#'+change_id).val('').trigger('change');
				is_valid = true;
				break;
			}
		}
		return is_valid;
	}
	
	function aftRowAddDel(aftGridObj, action, var_name, var_value) {
		
		var cnt = aftGridObj.rows.length;
		
		if(cnt == 6 && action == 'aft_add') {
			alert('최대 5개까지 가능합니다.');
			return;
		}
		
		if(action == 'aft_add') {
			
			var style_html = '';
			var lpath_html = '';
			var rpath_html = '';
			var gubun_1_html = '<div class="cellTitle_1" >경로.'+(aft_sub_no+1)+'</div>';
			var gubun_2_html = '';
			var selected_1 = '';
			var selected_2 = '';
			var selected_3 = '';
			var selected_4 = '';
			var selected_5 = '';
			var btn_html = '';
			var advanced_html = '';
			
			if(var_name != undefined) {
				
				style_html = 'display:none;';
				
				if(var_name == '%%FTP-ACCOUNT') {
					$('#aft_account').val(var_name);
				} else if(var_name.indexOf('%%FTP-LPATH') > -1) {
					lpath_html = '<div class="gridInput_area" >' + 
									'<input type="text" name="aft_lpath" class="ime_disabled" style="width:100%;'+style_html+'" placeholder="PATH" value="'+value+'" />' +
								'</div>' +
								'<span class="imsi_text">'+var_value+'</span>';
								
				} else if(var_name.indexOf('%%FTP-RFTP') > -1) {
					rpath_html = '<div class="gridInput_area" >' + 
									'<input type="text" name="aft_rpath" class="ime_disabled" style="width:100%;'+style_html+'" placeholder="PATH" value="'+value+'" />' +
								'</div>' +
								'<span class="imsi_text">'+var_value+'</span>';
								
				} else if(var_name.indexOf('%%FTP-UPLOAD') > -1) {
					
					if(var_value == '1') {
						selected_1 = 'selected';
					} else if(var_value == '2') {
						selected_2 = 'selected';
					} else if(var_value == '3') {
						selected_3 = 'selected';
					} else if(var_value == '4') {
						selected_4 = 'selected';
					} else if(var_value == '5') {
						selected_5 = 'selected';
					}
					
					gubun_2_html = '<div class="cellTitle_1" >' +
										'<select name="aft_upload" style="width:100%;'+style_html+'">' +
											//'<option value="" selected>선택</option>' +
											'<option value="1" title="transfer from left to right" '+selected_1+'>=></option>' +
											'<option value="2" title="transfer from right to left" '+selected_2+'><=</option>' +
											//'<option value="3" title="watch and transfer right to left" '+selected_3+'><-</option>' +
											//'<option value="4" title="watch and transfer left to right" '+selected_4+'>-></option>' +
											//'<option value="5" title="watch only" '+selected_5+'>@</option>' +
										'</select>' +
									'</div>' +
									'<span class="imsi_text">'+var_value+'</span>';
									
				} else if(var_name.indexOf('%%FTP-TYPE') > -1) {
					
					if(var_value == 'I') {
						selected_1 = 'selected';
						var_value = 'BINARY';
					} else if(var_value == 'A') {
						selected_2 = 'selected';
						var_value = 'ASCII';
					}
					
					btn_html = '<div class="cellContent_1" >' + 
									'<select name="aft_type" style="width:55%;float:left;'+style_html+'">' +
										'<option value="I" '+selected_1+'>BINARY</option>' +
										'<option value="A" '+selected_2+'>ASCII</option>' +
									'</select>' +
									'<span class="imsi_text">'+var_value+'</span>';
									'<div align="right" class="btn_area" >' +
										'<span id="show_ly_'+(aft_sub_no+1)+'" aft_sub_no="'+(aft_sub_no+1)+'" class="ui-button ui-widget ui-state-default ui-corner-all ui-button-text-only" role="button" aria-disabled="false" style="position:absolute;top:5px;right:10px;">' +
											'<span class="ui-button-text" style="line-height:0.6;font-size:6pt;">ADV</span>' +
										'</span>' +
									'</div>' +
								'</div>';
				}
			} else {
				lpath_html = '<div class="gridInput_area" >' + 
								'<input type="text" name="aft_lpath" class="ime_disabled" style="width:100%;'+style_html+'" placeholder="PATH" />' +
							'</div>';
				
				gubun_2_html = '<div class="cellTitle_1" >' +
								'<select name="aft_upload" style="width:100%;">' +
									//'<option value="" selected>선택</option>' +
									'<option value="1" title="transfer from left to right">=></option>' +
									'<option value="2" title="transfer from right to left"><=</option>' +
									//'<option value="3" title="watch and transfer right to left"><-</option>' +
									//'<option value="4" title="watch and transfer left to right">-></option>' +
									//'<option value="5" title="watch only">@</option>' +
								'</select>' +
							'</div>';
				
				rpath_html = '<div class="gridInput_area" >' + 
									'<input type="text" name="aft_rpath" class="ime_disabled" style="width:100%;'+style_html+'" placeholder="PATH" />' +
								'</div>';
								
				btn_html = '<div class="cellContent_1" >' + 
								'<select name="aft_type" style="width:55%;float:left;">' +
									'<option value="I" selected>BINARY</option>' +
									'<option value="A">ASCII</option>' +
								'</select>' +
								'<div align="right" class="btn_area" >' +
									'<span id="show_ly_'+(aft_sub_no+1)+'" aft_sub_no="'+(aft_sub_no+1)+'" class="ui-button ui-widget ui-state-default ui-corner-all ui-button-text-only" role="button" aria-disabled="false" style="position:absolute;top:5px;right:10px;">' +
										'<span class="ui-button-text" style="line-height:0.6;font-size:6pt;">ADV</span>' +
									'</span>' +
								'</div>' +
							'</div>';
			}
			/*
			if(var_name.indexOf('%%FTP-SRCOPT') > -1) {
				if(var_value == '0') {
					selected
				}
			}
			*/
			advanced_html = '<div id="ly_aft_ad_'+(aft_sub_no+1)+'" style="position:absolute;width:600px;left:300px;bottom:180px;z-index:99;border:3px solid #807e7a;' +
							'background-color:#ffffff;display:none;">' +
								'<table style="width:100%;border:0;cellspacing:0;cellpadding:0;">' +
									'<tr>' +
										'<td style="border-bottom:1px solid #cccccc" colspan="2">' +
											'<table style="width:100%;border:0;cellspacing:0;cellpadding:0;">' +
												'<tr>' +
													'<td style="text-align:center;height:30px;" class="txt_title3"><strong>['+(aft_sub_no+1)+'] ADVANCED</string></td>' +
													'<td style="width:27px;"><span id="ly_close_'+(aft_sub_no+1)+'" aft_sub_no="'+(aft_sub_no+1)+'" class="ui-icon ui-icon-closethick">close</span></td>' +
												'</tr>' +
											'</table>' +
										'</td>' +
									'</tr>' +
									'<tr>' +
										'<td style="padding:5px;line-height:28px;">' +
											'<div>After the completion of a successful file trancefer the source file will be : ' +
												'<select id="aft_srcopt_'+(aft_sub_no+1)+'" name="aft_srcopt">' +
													'<option value="0">LEFT AS IS</option>' +
													'<option value="1">DELETED</option>' +
													'<option value="2">RENAMED</option>' +
													'<option value="3">MOVED</option>' +
												'</select>' +
											'</div>' +
											'<div style="float:left;width:150px;clear:both;">FILE NAME : </div>' +
											'<input type="text" name="aft_newname" style="width:60%;background-color:rgb(235,235,228);" readOnly />'  +
											'<hr size="1" />' +
											'<div>If a file of the same name as the destination file aleady exists : ' +
												'<select id="aft_if_exist_'+(aft_sub_no+1)+'"  name="aft_if_exist">' +
													'<option value="0">OVERWRITE</option>' +
													'<option value="1">APPEND</option>' +
													'<option value="2">ABORT</option>' +
													'<option value="3">SKIP</option>' +
												'</select>' +
											'</div>' +
											'<hr size="1" />' +
											'<div>After the completion of a successful file transfer the destination file will be : ' +
												'<select name="aft_dstopt">' +
													'<option value="0">LEFT AS IS</option>' +
													'<option value="1">RENAMED</option>' +
													'<option value="2">MOVED</option>' +
												'</select>' +
											'</div>' +
											'<div style="float:left;width:150px;clear:both;">FILE NAME : </div>' +
											'<input type="text" name="aft_dest_newname" style="width:60%;background-color:rgb(235,235,228);" readOnly />'  +
											'<div style="display:none;">' +
												'</br>' +
												'<div style="float:left;width:150px;clear:both;">CREATE EMPTY FILE NAME : </div>' +
												'<input type="text" name="aft_empty_dest_file_name" style="width:60%;" />'  +
											'</div>' +
											'<hr size="1" style="clear:both;" />' +
											'<div style="float:left;width:150px;clear:both;">TEMPORARY FILE PREFIX : </div>' +
											'<input type="text" name="aft_file_pfx" style="width:60%;" />'  +
											'<div style="clear:both;">' +
												'<input type="checkbox" id="chk_aft_cont_exe" name="chk_aft_cont_exe" /> Continue on failure' +
											'</div>' +
											'<div style="clear:both;">' +
												'<input type="checkbox" id="chk_aft_postcmd_on_failure" name="chk_aft_postcmd_on_failure" /> Do post AFT command on failure' +
											'</div>' +
											'<div style="clear:both;">' +
												'<input type="checkbox" id="chk_aft_del_dest_on_failure" name="chk_aft_del_dest_on_failure" /> Delete destination file on failure' +
											'</div>' +
											'<input type="hidden" name="aft_postcmd_on_failure" value="0" />' +
											'<input type="hidden" name="aft_cont_exe" value="0" />' +
											'<input type="hidden" name="aft_del_dest_on_failure" value="0" />' +
										'</td>' +
									'</tr>' +
								'</table>' +
							'</div>';
			
			var row = {
					grid_idx : ++aft_idx_no
					,grid_title : 'aft'
					,c_1 : gubun_1_html
					,c_2 : lpath_html
					,c_3 : gubun_2_html
					,c_4 : rpath_html
					,c_5 : btn_html
			};
			
			++aft_sub_no;
			addGridRow(aftGridObj, row);
			$('#ly_'+grid_id +'_aft').parent().append(advanced_html);
			
		} else if(action == 'aft_del') {
			
			var is_del = false;
			var grid_idxs = new Array();
			var aSelRow = $('#'+aftGridObj.id).data('grid').getSelectedRows();
			
			for(var i=0; i<aSelRow.length; i++) {
				if(getCellValue(aftGridObj, aSelRow[i], 'grid_idx') != '0' && getCellValue(aftGridObj, aSelRow[i], 'grid_idx') != '1') {
					grid_idxs.push(getCellValue(aftGridObj, aSelRow[i], 'grid_idx'));
				} else {
					is_del = true;
				}
			}
			for(var i=0; i<grid_idxs.length; i++) {
				delGridRowNoInvGridIdx(aftGridObj, grid_idxs[i]);
			}
			
			if(is_del) {
				alert('고정항목은 삭제할 수 없습니다.');
			}
		}
	}
	
	function aftSrcoptChange(change_id, change_value) {
		var ly_no = change_id.substring(change_id.length-1);
		
		if(change_value == '2' || change_value == '3') {
			$('#ly_aft_ad_'+ly_no).find('input[name=aft_newname]').removeAttr('readOnly').css('background-color', 'white');
		} else {
			$('#ly_aft_ad_'+ly_no).find('input[name=aft_newname]').val('').attr('readOnly', true).css('background-color', 'rgb(235, 235, 228)');
		}
	}
	
	function aftDstoptChange(change_id, change_value) {
		var ly_no = change_id.substring(change_id.length-1);
		
		if(change_value == '1' || change_value == '2') {
			$('#ly_aft_ad_'+ly_no).find('input[name=aft_dest_newname]').removeAttr('readOnly').css('background-color', 'white');
		} else {
			$('#ly_aft_ad_'+ly_no).find('input[name=aft_dest_newname]').val('').attr('readOnly', true).css('background-color', 'rgb(235, 235, 228)');
		}
	}
	
	function aftAccountChange() {
		$('#left_host').val($('#aft_account option:selected').attr('lhost'));
		$('#left_user').val($('#aft_account option:selected').attr('luser'));
		$('#right_host').val($('#aft_account option:selected').attr('rhost'));
		$('#right_user').val($('#aft_account option:selected').attr('ruser'));
	}
	
	function ignoreYnChange(change_value) {
		
		var is_aft_ignore = false;
		
		if(change_value == 'Y') {
			$('input[name=on_code]').each(function(i) {
				if($(this).val() == '*o matching file*') {
					is_aft_ignore = true;
				}
			});
			
			if(is_aft_ignore == false) {
				onDoAdd_ignore();
			}
		} else {	// ignore 때문에 on-do는 사용자컨트롤제외 및 ignore정보만 담는다.
			delGrid(onDoGridObj);
		}
	}
	
	function ctmValidation(id) {
		
		var valid_obj = new Object();
		var msg_array = new Array();
		
		var result = false;
		var is_valid = false;
		
		var is_var_nm_chk_1 = false;
		var is_var_nm_chk_2 = false;
		var is_var_nm_dup = false;
		var is_var_val_chk_1 = false;
		
		var vaild_msg = '';
		
		if(trim($('#job_name').val()) == '' || $('#job_name').val() == undefined) {
			msg_array.push('작업ID가 없습니다.');
		}
		
		if(trim($('#description').val()) == '' || $('#description').val() == undefined) {
			msg_array.push('작업명이 없습니다.');
		}
		
		if(trim($('#appl_name').val()) == '' || $('#appl_name').val() == undefined) {
			msg_array.push('업무그룹을 선택하세요.');
		}
		
		if(trim($('#group_name').val()) == '' || $('#group_name').val() == undefined) {
			msg_array.push('작업그룹을 선택하세요.');
		}
		
		if(trim($('#node_id').val()) == '' || $('#node_id').val() == undefined) {
			msg_array.push('서버를 선택하세요.');
		}
		
		if(trim($('#owner').val()) == '' || $('#owner').val() == undefined) {
			msg_array.push('계정을 선택하세요.');
		}
		
		if($('#task_type').val() == 'Job') {
			if($('#aft_sel').val() == '') {
				if(trim($('#mem_lib').val()) == '' || $('#mem_lib').val() == undefined) {
					msg_array.push('실행쉘경를 선택하세요.');
				}
				if(trim($('#memname').val()) == '' || $('#memname').val() == undefined) {
					msg_array.push('실행쉘이름이 없습니다.');
				}
			}
		} else if($('#task_type').val() == 'Command') {
			if(trim($('#cmd_line').val()) == '' || $('#cmd_line').val() == undefined) {
				msg_array.push('실행명령어가 없습니다.');
			}
		}
		
		if($('#from_time').val() != '' && $('#from_time').val() != undefined) {
			if($('#from_time_hh').val() == '' || $('#from_time_mm').val() == '') {
				msg_array.push('시작시간을 확인해 주세요.');
			}
		}
		
		if($('#to_time').val() != '' && $('#to_time').val() != undefined) {
			if($('#to_time_hh').val() == '' || $('#to_time_mm').val() == '') {
				msg_array.push('종료시간을 확인해 주세요.');
			}
		}
		
		if(trim($('#late_sub').val()) != '' && $('#late_sub').val() != undefined) {
			if($('#late_sub_hh').val() == '' || $('#late_sub_mm').val() == '') {
				msg_array.push('시작한계시간을 확인해 주세요.');
			}
		}
		
		if(trim($('#late_time').val()) != '' && $('#late_time').val() != undefined) {
			if($('#late_time_hh').val() == '' || $('#late_time_mm').val() == '') {
				msg_array.push('종료한계시간을 확인해 주세요.');
			}
		}
		
		if(Number($('#max_wait').val()) > 98) {
			msg_array.push('최대대기일은 98일까지 가능합니다.');
		}
		
		if($('#cyclic').val() == '1') {
			if($('#cyclic_type').val() == 'C') {
				if($('#cyclic_interval_keyin').val() == '' || $('#cyclic_interval_keyin').val() == undefined) {
					msg_array.push('반복주기가 없습니다.');
				}
				if($('#cyclic_interval_type').val() == 'D' && Number($('#cyclic_interval_keyin').val()) > 45) {
					msg_array.push('반복주기는 45일을 넘어갈 수 없습니다.');
				}
			} else if($('#cyclic_type').val() == 'V') {
				if(intSeqGridObj.rows.length == 0) {
					msg_array.push('반복주기(불규칙) 정보가 없습니다.');
				} else {
					$('input[name=cyclic_interval_sequence_keyin]').each(function(i) {
						if($(this).val() == '' || $(this).val() == undefined) {
							msg_array.push('작성되지 않은 반복주기(시간지정)가 있습니다.');
							return false;
						}
					});
				}
			} else if($('#cyclic_type').val() == 'S') {
				if(specTimesGridObj.rows.length == 0) {
					msg_array.push('반복주기(시간지정) 정보가 없습니다.');
				} else {
					$('input[id^=specific_times_]').each(function(i) {
						if($(this).val() == '' || $(this).val() == undefined || $(this).val().length < 4) {
							msg_array.push('선택되지 않은 반복주기(시간지정)가 있습니다.');
							return false;
						}
					});
				}
			}
		}
		
		if($('input[name=user_cd]').val() == '' || $('input[name=user_cd]').val() == undefined) {
			msg_array.push(job_user_title_0 + ' 정보가 없습니다.');
		}
		
		if($('#days_cal').val() == '*' || $('#days_cal').val() == undefined) {
			msg_array.push('월캘린더를 선택하세요.');
		}
		
		if($('#days_cal').val() == empty_cal) {
			if($('#dates_str').val() == '' || $('#dates_str').val() == undefined) {
				//msg_array.push('실행날짜가 없습니다.');
			}
			
			if($('#active_from').val() == '' || $('#active_from').val() == undefined) {
				//msg_array.push('수행범위일(From)이 없습니다.');
				msg_array.push('반영일자가 없습니다.');
			}
			
			if($('#active_till').val() == '' || $('#active_till').val() == undefined) {
				//msg_array.push('수행범위일(To)이 없습니다.');
			}
		}
		
		$('input[name=cond_i_name]').each(function(i) {
			if($(this).val() == '' || $(this).val() == undefined) {
				msg_array.push('작성되지 않은 선행이 있습니다.');
				return false;
			}
		});
		
		$('input[name=cond_o_name]').each(function(i) {
			if($(this).val() == '' || $(this).val() == undefined) {
				msg_array.push('작성되지 않은 후행이 있습니다.');
				return false;
			}
		});
		
		$('input[name=var_name]').each(function(i) {
			var var_name_1 = $(this).val();
			var var_name_2 = '';
			
			if($(this).val() == '' || $(this).val() == undefined) {
				is_var_nm_chk_2 = true;
			}
			
			if($(this).val().indexOf('%%') != 0) {
				is_var_nm_chk_1 = true;
			}
			
			$('input[name=var_name]').each(function(j) {
				if(i != j) {
					var_name_2 = $(this).val();
					if(var_name_1 == var_name_2) {
						is_var_nm_dup = true;
					}
				}
			});
		});
		
		$('input[name=var_value]').each(function(i) {
			if($(this).val() == '' || $(this).val() == undefined) {
				msg_array.push('작성되지 않은 변수값이 있습니다.');
				return false;
			}
		});
		/*
		$('input[name=var_value]').each(function(i) {
			if($(this).val().indexOf('%%') != 0) {
				is_var_val_chk_1 = true;
			}
		});
		*/
		if(is_var_nm_chk_2) {
			msg_array.push('작성되지 않은 변수명이 있습니다.');
		}
		if(is_var_nm_dup) {
			msg_array.push('중복되는 변수명이 존재합니다.');
		}
		if(is_var_nm_chk_1) {
			msg_array.push('변수명은 %% 로 시작해야합니다.');
		}
		/*
		if(is_var_val_chk_1) {
			msg_array.push('변수값은 % 혹은 %% 로 시작해야합니다.');
		}
		*/
		/*
		if($('input[name=res_name]').length == 0 && $('input[name=quant]').length == 0) {
			msg_array.push('Resource 정보가 없습니다.');
		}
		*/
		$('input[name=res_name]').each(function(i) {
			if($(this).val() == '' || $(this).val() == undefined) {
				msg_array.push('작성되지 않은 Resource명이 있습니다.');
				return false;
			}
		});
		
		$('input[name=quant]').each(function(i) {
			if($(this).val() == '' || $(this).val() == undefined) {
				msg_array.push('작성되지 않은 Quant가 있습니다.');
				return false;
			}
		});
		
		$('select[name=ondo_type]').each(function(i) {
			if($(this).val() == '' || $(this).val() == undefined) {
				msg_array.push('선택되지 않은 On/Do가 있습니다.');
				return false;
			}
		});
		
		$('select[name=ondo_type]').each(function(i) {
			if(i==$('select[name=ondo_type]').length-1 && $(this).val() == 'ON') {
				msg_array.push('On-Do 항목이 ON으로 끝날 수 없습니다.');
				return false;
			}
		});
		
		$('select[name=on_act], select[name=do_act]').each(function(i) {
			if($(this).val() == '' || $(this).val() == undefined) {
				msg_array.push('선택되지 않은 Act가 있습니다.');
				return false;
			}
		});
		
		$('#ly_'+id+'_on_do').find('input[type=text]').each(function(i) {
			if($(this).val() == '' || $(this).val() == undefined) {
				msg_array.push('작성되지 않은 On-Do 항목이 있습니다.');
				return false;
			}
		});
		
		if($('#aft_sel').val() == 'AFT') {
			if($('#ly_'+id+'_aft').find('input[name=aft_lpath]').length == 0) {
				msg_array.push('AFT 정보를 추가하세요.');
			}
			
			$('#ly_'+id+'_aft').find('select').each(function(i) {
				if($(this).val() == '' || $(this).val() == undefined) {
					msg_array.push('선택되지 않은 AFT 항목이 있습니다.');
					return false;
				}
			});
			
			$('#ly_'+id+'_aft').find('input[name=aft_lpath]').each(function(i) {
				if($(this).val() == '' || $(this).val() == undefined) {
					msg_array.push('작성되지 않은 AFT 왼쪽경로가 있습니다.');
					return false;
				}
			});
			
			$('#ly_'+id+'_aft').find('input[name=aft_rpath]').each(function(i) {
				if($(this).val() == '' || $(this).val() == undefined) {
					msg_array.push('작성되지 않은 AFT 오른쪽경로가 있습니다.');
					return false;
				}
			});
		}
		
		if(msg_array.length == 0) {
			result = true;
		}
		
		valid_obj = {
				result: result
				,msg: msg_array
		};
		
		return valid_obj;
	}
	
	function hhMmChange(change_id) {
		change_id = change_id.substring(0, change_id.length-3);
		$('#'+change_id).val($('#'+change_id+'_hh').val()+$('#'+change_id+'_mm').val())
	}
	
	function strPad(length, ori_str, add_str, type) {	// 최종문자열수, 원문자, add할문자, add할 방향(R/L)
		
		var temp = '';
	
		for(var i=ori_str.length; i<length; i++) {
			temp += add_str;
		}
		
		if(type == 'R') {
			ori_str = ori_str + temp;
		} else if(type == 'L') {
			ori_str = temp + ori_str;
		}
		return ori_str;
	}
	
	function setJobName(job_name) {
		if($('#s_job_ids').text() == '' || $('#s_job_ids').text() == undefined) {
			$('#s_job_ids').text($('#s_job_ids').text()+job_name);
		} else {
			$('#s_job_ids').text($('#s_job_ids').text()+'\n'+job_name);
		}
		
		getDefJobList();
	}
	
	/*
	function cyclicIntSeqConvertGrid(interval_sequence, interval_sequence_type) {
		
		var selected_m = '';
		var selected_h = '';
		var selected_d = '';
		var int_seq_type = '';
		
		if(interval_sequence_type == 'M') {
			selected_m = 'selected';
			int_seq_type = '분';
		} else if(interval_sequence_type == 'H') {
			selected_h = 'selected';
			int_seq_type = '시간';
		} else if(interval_sequence_type == 'D') {
			selected_d = 'selected';
			int_seq_type = '일';
		}
		
		var select_html = '<select name="cyclic_interval_sequence_type" style="display:none;">' +
							'<option value="M" '+selected_m+'>분</option>' +
							'<option value="H" '+selected_h+'>시간</option>' +
							'<option value="D" '+selected_d+'>일</option>' +
						'</select>';
		
		var text = interval_sequence + int_seq_type;
		
		var row = {
				grid_idx : ++int_seq_idx_no
				,grid_title : 'interval_sequence'
				,c_1 : '반복주기(불규칙)'
				,c_2 : '<div class="gridInput_area" >' + 
							'<input type="text" name="cyclic_interval_sequence_keyin" class="ime_disabled_num" maxlength="4" style="width:78%;display:none;" value="'+interval_sequence+'">' +
							'&nbsp;' +
							select_html + text +
						'</div>'
		};
		addGridRow(intSeqGridObj, row);
	}
	*/
	
	function delGrid(obj) {
		var grid_idxs = new Array();
		var grid_length = obj.rows.length;
		
		for(var i=0; i<grid_length; i++) {
			// aft의 1,2번째 row는 고정행으로 삭제하지 않는다.
			if(!(obj.id == grid_id + '_aft' && (getCellValue(obj, i, 'grid_idx') == 0 || getCellValue(obj, i, 'grid_idx') == 1))) {
				grid_idxs.push(getCellValue(obj, i, 'grid_idx'));
			}
		}
		
		for(var i=0; i<grid_idxs.length; i++) {
			delGridRowNoInvGridIdx(obj, grid_idxs[i]);
		}
	}
	
	function afterSet() {
		
		var cyclic_interval_sequence = '';
		var cyclic_specific_times = '';
		
		// cyclic
		if($('#cyclic_interval_keyin').val() != '' && $('#cyclic_interval_keyin').val() != undefined) {
			$('#cyclic_interval').val($('#cyclic_interval_keyin').val() + $('#cyclic_interval_type').val());
		}
		
		if($('input[name=cyclic_interval_sequence_keyin]').val() != '' && $('input[name=cyclic_interval_sequence_keyin]').val() != undefined) {			
			$('input[name=cyclic_interval_sequence_keyin]').each(function(i) {
				cyclic_interval_sequence += $(this).val() + $('select[name=cyclic_interval_sequence_type]:eq('+i+')').val() + ',';
			});
			cyclic_interval_sequence = cyclic_interval_sequence.substring(0, cyclic_interval_sequence.length-1);	// 끝의 , 제거
			$('input[name=cyclic_interval_sequence]').val(cyclic_interval_sequence);
		}
		
		if($('input[name=cyclic_specific_times_keyin]').val() != '' && $('input[name=cyclic_specific_times_keyin]').val() != undefined) {			
			$('input[name=cyclic_specific_times_keyin]').each(function(i) {
				cyclic_specific_times += $(this).val() + ',';
			});
			cyclic_specific_times = cyclic_specific_times.substring(0, cyclic_specific_times.length-1);	// 끝의 , 제거
			$('input[name=cyclic_specific_times]').val(cyclic_specific_times);
		}
		
		$('#late_exec').val(encodeURIComponent($('#enco_late_exec').val()));
		
		if($('#late_sub').val() != '' && $('#late_sub').val() != undefined) {
			$('.late_sub_imsi_disabled').removeAttr('disabled');
			$('.late_sub_imsi_disabled').attr('readOnly');
		}
		if($('#late_time').val() != '' && $('#late_time').val() != undefined) {
			$('.late_time_imsi_disabled').removeAttr('disabled');
			$('.late_time_imsi_disabled').attr('readOnly');
		}
		if($('#late_exec').val() != '' && $('#late_exec').val() != undefined) {
			$('.late_exec_imsi_disabled').removeAttr('disabled');
			$('.late_exec_imsi_disabled').attr('readOnly');
		}
		
		$('#'+grid_id+'_on_do').find('select').removeAttr('disabled');
		$('#'+grid_id+'_on_do').find('input').removeAttr('readOnly');
	}
	
	function aftSet() {
		
		var html = '';
		var var_name = '';
		var var_value = '';
		
		var_name = '%%FTP-PATH';
		var_value = 'Not in use for application jobs';
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		
		var_name = '%%FTP-ACCOUNT';
		var_value = $('#aft_account').val();
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		/*
		var_name = '%%FTP-LOSTYPE';
		var_value = 'Unix';
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		
		var_name = '%%FTP-CONNTYPE1';
		var_value = 'SFTP';
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		*/
		var_name = '%%FTP-LHOST';
		var_value = $('#aft_account option:selected').attr('lhost');
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		
		var_name = '%%FTP-LUSER';
		var_value = $('#aft_account option:selected').attr('luser');
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		
		var_name = '%%FTP-LPASSIVE';
		var_value = '0';
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		/*
		var_name = '%%FTP-ROSTYPE';
		var_value = 'Unix';
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		
		var_name = '%%FTP-CONNTYPE2';
		var_value = 'FTP';
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		*/
		var_name = '%%FTP-RHOST';
		var_value = $('#aft_account option:selected').attr('rhost');
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		
		var_name = '%%FTP-RUSER';
		var_value = $('#aft_account option:selected').attr('ruser');
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		
		var_name = '%%FTP-RPASSIVE';
		var_value = '0';
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		
		var_name = '%%FTP-CLEAR_ALL';
		var_value = '0';
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		
		var_name = '%%FTP-TRANSFER_NUM';
		var_value = $('input[name=aft_lpath]').length;
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		
		var_name = '%%FTP-CONT_EXE_NOTOK';
		var_value = '1';
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		
		var_name = '%%FTP-RPF';
		var_value = '1';
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		
		var_name = '%%FTP-USE_DEF_NUMRETRIES';
		var_value = '0';
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		
		var_name = '%%FTP-NUM_RETRIES';
		var_value = '3';
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		
		var_name = '%%FTP-Is';
		var_value = '5';
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		
		var_name = '%%FTP-AUTOREFRESH';
		var_value = 'False';
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		/*
		var_name = '%%FTP-CM_VER';
		var_value = '9.0.00';
		html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
				'<input type="hidden" name="var_value" value="'+var_value+'" />';
		*/
		$('input[name=aft_lpath]').each(function(i) {
			
			var_name = '%%FTP-TYPE'+(i+1);
			var_value = $('select[name=aft_type]')[i].value;
			html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
					'<input type="hidden" name="var_value" value="'+var_value+'" />';
			
			var_name = '%%FTP-UPLOAD'+(i+1);
			var_value = $('select[name=aft_upload')[i].value;
			html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
					'<input type="hidden" name="var_value" value="'+var_value+'" />';
			
			var_name = '%%FTP-LPATH'+(i+1);
			var_value = $('input[name=aft_lpath')[i].value;
			html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
					'<input type="hidden" name="var_value" value="'+var_value+'" />';
			
			var_name = '%%FTP-RPATH'+(i+1);
			var_value = $('input[name=aft_rpath')[i].value;
			html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
					'<input type="hidden" name="var_value" value="'+var_value+'" />';
			
			var_name = '%%FTP-TIMELIMIT'+(i+1);
			var_value = '0';
			html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
					'<input type="hidden" name="var_value" value="'+var_value+'" />';
			
			var_name = '%%FTP-ABSTIME'+(i+1);
			var_value = '0';
			html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
					'<input type="hidden" name="var_value" value="'+var_value+'" />';
			
			var_name = '%%FTP-ST'+(i+1);
			var_value = 'Abandoned';
			html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
					'<input type="hidden" name="var_value" value="'+var_value+'" />';
			
			var_name = '%%FTP-SRCOPT'+(i+1);
			var_value = $('select[name=aft_srcopt]')[i].value;
			html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
					'<input type="hidden" name="var_value" value="'+var_value+'" />';
			
			var_name = '%%FTP-IF_EXIST'+(i+1);
			var_value = $('select[name=aft_if_exist]')[i].value;
			html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
					'<input type="hidden" name="var_value" value="'+var_value+'" />';
			
			var_name = '%%FTP-DSTOPT'+(i+1);
			var_value = $('select[name=aft_dstopt]')[i].value;
			html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
					'<input type="hidden" name="var_value" value="'+var_value+'" />';

			var_name = '%%FTP-UNIQUE'+(i+1);
			var_value = '0';
			html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
					'<input type="hidden" name="var_value" value="'+var_value+'" />';
			
			var_name = '%%FTP-RECURSIVE'+(i+1);
			var_value = '0';
			html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
					'<input type="hidden" name="var_value" value="'+var_value+'" />';
			
			var_name = '%%FTP-TRIM'+(i+1);
			var_value = '1';
			html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
					'<input type="hidden" name="var_value" value="'+var_value+'" />';

			var_name = '%%FTP-NULLFLDS'+(i+1);
			var_value = '0';
			html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
					'<input type="hidden" name="var_value" value="'+var_value+'" />';

			var_name = '%%FTP-VERNUM'+(i+1);
			var_value = '0';
			html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
					'<input type="hidden" name="var_value" value="'+var_value+'" />';
			
			var_name = '%%FTP-EXCLUDE_WILDCARD'+(i+1);
			var_value = '0';
			html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
					'<input type="hidden" name="var_value" value="'+var_value+'" />';
			
			var_name = '%%FTP-CASEIFS'+(i+1);
			var_value = '0';
			html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
					'<input type="hidden" name="var_value" value="'+var_value+'" />';
			
			var_name = '%%FTP-NEWNAME'+(i+1);
			var_value = $('input[name=aft_newname]')[i].value;
			if(var_value != '') {
				html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
						'<input type="hidden" name="var_value" value="'+var_value+'" />';
			}
			
			var_name = '%%FTP-DEST_NEWNAME'+(i+1);
			var_value = $('input[name=aft_dest_newname]')[i].value;
			if(var_value != '') {
				html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
						'<input type="hidden" name="var_value" value="'+var_value+'" />';
			}
			
			var_name = '%%FTP-EMPTY_DEST_FILE_NAME'+(i+1);
			var_value = $('input[name=aft_empty_dest_file_name]')[i].value;
			if(var_value != '') {
				html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
						'<input type="hidden" name="var_value" value="'+var_value+'" />';
			}
			
			var_name = '%%FTP-FILE_PFX'+(i+1);
			var_value = $('input[name=aft_file_pfx]')[i].value;
			if(var_value != '') {
				html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
						'<input type="hidden" name="var_value" value="'+var_value+'" />';
			}

			var_name = '%%FTP-CONT_EXE'+(i+1);
			var_value = $('input[name=aft_cont_exe]')[i].value;
			if(var_value != '') {
				html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
						'<input type="hidden" name="var_value" value="'+var_value+'" />';
			}

			var_name = '%%FTP-POSTCMD_ON_FAILURE'+(i+1);
			var_value = $('input[name=aft_postcmd_on_failure]')[i].value;
			if(var_value != '') {
				html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
						'<input type="hidden" name="var_value" value="'+var_value+'" />';
			}

			var_name = '%%FTP-DEL_DEST_ON_FAILURE'+(i+1);
			var_value = $('input[name=aft_del_dest_on_failure]')[i].value;
			if(var_value != '') {
				html += '<input type="hidden" name="var_name" value="'+var_name+'" />' +
						'<input type="hidden" name="var_value" value="'+var_value+'" />';
			}
		});
		
		$('#aft_set_var_list').html(html);
	}
	
	function aftTypeChange(change_value, grid_id) {
		
		if(change_value == 'AFT') {
			
			$('#aster_memname').hide();
			$('#aster_mem_lib').hide();
			$('#aster_cmd_line').hide();
			
			$('input[name=memname]').val('AFT');
			$('select[name=mem_lib]').val('');
			$('input[name=cmd_line]').val('AFT');
			
			$('input[name=memname]').attr('readonly', true);
			$('select[name=mem_lib]').attr('disabled', true);
			$('input[name=cmd_line]').attr('readonly', true);
			
			$('input[name=memname]').css('background-color', 'rgb(235, 235, 228)');
			$('select[name=mem_lib]').css('background-color', 'rgb(235, 235, 228)');
			$('input[name=cmd_line]').css('background-color', 'rgb(235, 235, 228)');
			
			$('#appl_type').val('FILE_TRANS');
			$('#appl_form').val('AFT');
			$('a[action^=aft_]').show();
			
			$('#'+grid_id+'_aft, div[id^=ly_aft_ad_]').find('input, select').not('input[id^=left_], input[id^=right_]').removeAttr('disabled').css('background-color', 'white');
		} else {
			
			$('#task_type').val($('#task_type').val()).trigger('change');	// 실행쉘/명령어 관련 컨트롤을 trigger로
			
			$('#appl_type').val('');
			$('#appl_form').val('');
			$('a[action^=aft_]').hide();
			
			$('#'+grid_id+'_aft, div[id^=ly_aft_ad_]').find('input, select').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
		}
	}
	
	function onDoAdd_ignore() {
		onDoRowAddDel(onDoGridObj, 'on_do_add');
		onDoRowAddDel(onDoGridObj, 'on_do_add');
		onDoRowAddDel(onDoGridObj, 'on_do_add');
		onDoRowAddDel(onDoGridObj, 'on_do_add');
		
		$($('select[name=ondo_type]').get().reverse()).each(function(i) {
			var row = $(this).parent().parent();
			
			if(i == 0 || i == 2) {
				$(this).val('DO').trigger('change');
				$(row).find('select[name=do_act]').val('OK').trigger('change');
			} else if(i == 1) {
				$(this).val('ON').trigger('change');
				$(row).find('input[name=on_stmt]').val('*');
				$(row).find('input[name=on_code]').val('*not found*');
			} else if(i == 3) {
				$(this).val('ON').trigger('change');
				$(row).find('input[name=on_stmt]').val('*');
				$(row).find('input[name=on_code]').val('*o matching file*');
			} else {
				return false;
			}
		});
		
		$('#'+grid_id+'_on_do').find('select, input').css('background-color', 'rgb(235, 235, 228)');
		$('#'+grid_id+'_on_do').find('select').attr('disabled', true);
		$('#'+grid_id+'_on_do').find('input').attr('readOnly', true);
	}
	
	function maybeCondAddDel(is_checked, obj) {
		var cond_name = cond_maybe + $('#job_name').val() + cond_post_fix;
		
		if(is_checked == true) {
			/*
			if($('#job_name').val() == '') {
				alert('작업ID를 입력해주세요.');
				$('#chk_maybe_cond').prop("checked", false);
			} else {
			*/
				condORowAddDel(obj, 'cond_o_add', true);
				
				$($('input[name=cond_o_name]').get().reverse()).each(function(i) {
					$(this).val(cond_name);
					$(this).attr('readOnly', true).css('background-color', 'rgb(235, 235, 228)');
					return false;
				});
			//}
		} else {
			$('#'+obj.id).find('input[name=cond_o_name]').each(function(i) {
				if($(this).val().indexOf(cond_maybe) > -1) {
					$(this).trigger('click');
				}
			});
			
			condORowAddDel(obj, 'cond_o_del', true);
		}
	}
	
	function daysCalChange(change_value, empty_cal) {
		if(change_value == empty_cal) {
			/*
			$('#day_str').hide();
			$('#dates_str').show();
			$('#aster_dates_str').show();
			$('#active_from').val('');
			*/
			$('#day_str').val('');
			$('#aster_active_from').show();
			$('#active_till').val('');
			$('#weeks_cal').val('');
			
			$('input[id^=chk_w_day_str_]').attr('checked', false).trigger('change').attr('disabled', true);
			$('input[id^=chk_month_]').attr('checked', true).trigger('change').attr('disabled', true);
			$('#weeks_cal').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
			$('#day_str, #active_till').attr('readOnly', true).css('background-color', 'rgb(235, 235, 228)')
			$('#sub_weeks_cal').removeAttr('disabled');
		} else {
			/*
			$('#dates_str').val('');
			$('#dates_str').hide();
			$('#aster_dates_str').hide();
			$('#day_str').show();
			*/
			$('#aster_active_from').hide();
			$('#day_str, #active_till').removeAttr('readOnly').css('background-color', 'white');
			$('#weeks_cal, input[id^=chk_w_day_str_]').removeAttr('disabled').css('background-color', 'white');
			$('#sub_weeks_cal').attr('disabled', true);
			$('input[id^=chk_month_]').removeAttr('disabled');
		}
	}
	
	function aftMenuCheck(change_id, is_checked) {
		change_id = change_id.substring(4);
		if(is_checked) {
			$('input[name='+change_id+']').val('1');
		} else {
			$('input[name='+change_id+']').val('0');
		}
	}
	
	function emptyCalCheck(is_checked) {
		if(is_checked) {
			$('#op_empty_cal').show();
			$('#days_cal').val(empty_cal).trigger('change');
			$('#days_cal').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
		} else {
			$('#op_empty_cal').hide();
			$('#days_cal').val('*').trigger('change');
			$('#days_cal').removeAttr('disabled').css('background-color', 'white');
		}
	}
	
	function getDefJobList() {
		try{viewProgBar(true);}catch(e){}
		$('#ly_total_cnt').html('');
		
		<%-- var url = '<%=sContextPath %>/common.do?c=cData_ctm&apply_gb=CTM&itemType=json&itemGb=defJobList'; --%>
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=defJobList';
		
		var xhr = new XHRHandler( url, f_s
				,function(){
					var json = null;
					try{
						json = $.parseJSON(this.req.responseText);
					}catch(e){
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
					}
							
					var rowsObj = new Array();
					if(json.length=='0'){
					}else{
						rowsObj = json;
					}
					
					g_m.rows = rowsObj;
					setGridRows(g_m);
					$('#ly_total_cnt').html('[ TOTAL : '+toComma(rowsObj.length)+' ]');
					
					if(rowsObj.length>0) setGridSelectedRow(g_m,0);
					
					
					try{viewProgBar(false);}catch(e){}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDefJobDetail(data_center, job_name, ver_seq) {
		//try{viewProgBar(true);}catch(e){}
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=defJobList&s_data_center='+data_center+'&s_job_id='+job_name+'&s_ver_seq='+ver_seq;
		
		var xhr = new XHRHandler( url, null
				,function(){
					var json = null;
					try{
						json = $.parseJSON(this.req.responseText);
					}catch(e){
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
					}
							
					var rowsObj = new Array();
					
					if(json.length=='0'){
					}else{
						rowsObj = json;
						var s_html = '<span class="imsi_text">';
						var e_html = '</span>';
						var priority = '';
						var cyclic_type = '';
						var cyclic_ind = '';
						var str_cyclic_interval = '';
						var str_cyclic_interval_type = '';
						var str_cyclic_interval_type_text = '';
						var spl_cyclic_specific_times = '';
						var days_and_or = '';
						var days_cal = '';
						
						var spl_cyclic_interval_sequence = null;
						var obj_ = null;
						
						//$('span[class=imsi_text]').remove();
						$('span[class=colon]').hide();
						$('span[class=slash]').hide();
						
						if(rowsObj[0].priority == '99') {
							priority = '상';
						} else if(rowsObj[0].priority == 'SA') {
							priority = '중';
						} else if(rowsObj[0].priority == 'AA') {
							priority = '하';
						} else {
							priority = '';
						}
						
						if(rowsObj[0].confirm_yn == 'Y') {
							$('#chk_confirm_flag').attr('checked', true).trigger('change');
						}
						if(rowsObj[0].critical_yn == 'Y') {
							$('#chk_critical').attr('checked', true).trigger('change');
						}
						if(rowsObj[0].cyclic_yn == 'Y') {
							$('#chk_cyclic').attr('checked', true).trigger('change');
						}
						
						if(rowsObj[0].w_day_str != '' && rowsObj[0].w_day_str != undefined) {
							var w_day_str = rowsObj[0].w_day_str.split(',');
							
							$('#w_day_str').val('');
							for(var i=0; i<w_day_str.length; i++) {
								$('#chk_w_day_str_'+w_day_str[i]).attr('checked', true).trigger('change');
							}
						}
						
						obj_ = rowsObj[0];
						for(var i=1; i<13; i++) {
							if(obj_['month_'+i] == '1') {
								$('#chk_month_'+i).attr('checked', true).trigger('change');
							} else {
								$('#chk_month_'+i).attr('checked', false).trigger('change');
							}
						}
						
						for(var i=0; i<4; i++) {
							var _count = '';
							
							if(i!=0) {
								_count = '_'+i;
							}
							
							$('#user_nm'+_count).parent().prepend(s_html + obj_['user_nm'+_count] + e_html);
							$('#user_nm'+_count).val(obj_['user_nm'+_count]);
							
							if(obj_['sms_yn'+_count] == 'Y') {
								$('#chk_sms_yn'+_count).attr('checked', true).trigger('change');
							}
							if(obj_['email_yn'+_count] == 'Y') {
								$('#chk_email_yn'+_count).attr('checked', true).trigger('change');
							}
							if(obj_['msg_yn'+_count] == 'Y') {
								$('#chk_msg_yn'+_count).attr('checked', true).trigger('change');
							}
						}
						
						if(rowsObj[0].cyclic_type == 'C') {
							//cyclic_type = 'INTERVAL';
							cyclic_type = '반복주기';
						} else if(rowsObj[0].cyclic_type == 'V') {
							//cyclic_type = 'INTERVAL SEQUENCE';
							cyclic_type = '반복주기(불규칙)';
						} else if(rowsObj[0].priority == 'S') {
							//cyclic_type = 'SPECIFIC TIMES';
							cyclic_type = '반복주기(시간지정)';
						} else {
							cyclic_type = '';
						}
						
						if(rowsObj[0].cyclic_ind == 'S') {
							cyclic_ind = 'START';
						} else if(rowsObj[0].cyclic_ind == 'E') {
							cyclic_ind = 'END';
						} else if(rowsObj[0].cyclic_ind == 'T') {
							cyclic_ind = 'TARGET';
						} else {
							cyclic_ind = '';
						}
						
						str_cyclic_interval = rowsObj[0].cyclic_interval.substring(0, rowsObj[0].cyclic_interval.length-1);
						str_cyclic_interval_type = rowsObj[0].cyclic_interval.substring(rowsObj[0].cyclic_interval.length-1);
						
						if(str_cyclic_interval_type == 'M') {
							str_cyclic_interval_type_text = '분';
						} else if(str_cyclic_interval_type == 'H') {
							str_cyclic_interval_type_text = '시간';
						} else if(str_cyclic_interval_type == 'D') {
							str_cyclic_interval_type_text = '일';
						} else {
							str_cyclic_interval_type_text = '';
						}
						
						spl_cyclic_interval_sequence = rowsObj[0].cyclic_interval_sequence.split(',');
						
						if(spl_cyclic_interval_sequence != '' && spl_cyclic_interval_sequence != undefined) {
							for(var i=0; i<spl_cyclic_interval_sequence.length; i++) {
								var interval_sequence = spl_cyclic_interval_sequence[i].substring(0, spl_cyclic_interval_sequence[i].length-1);
								var interval_sequence_type = spl_cyclic_interval_sequence[i].substring(spl_cyclic_interval_sequence[i].length-1);
								
								//cyclicIntSeqConvertGrid(interval_sequence, interval_sequence_type);
								cyclicIntSeqRowAddDel(intSeqGridObj, 'cyclic_int_seq_add', 'interval_sequence', '반복주기(불규칙)', interval_sequence, interval_sequence_type);
							}
						}
						
						spl_cyclic_specific_times = rowsObj[0].cyclic_specific_times.split(',');
						
						if(spl_cyclic_specific_times != '' && spl_cyclic_specific_times != undefined) {
							for(var i=0; i<spl_cyclic_specific_times.length; i++) {
								
								cyclicSpecTimesRowAddDel(specTimesGridObj, 'cyclic_spec_times_add', 'specific_times', '반복주기(시간지정)', spl_cyclic_specific_times[i]);
							}
						}
						
						if(rowsObj[0].cyclic_tolerance == '') {
							rowsObj[0].cyclic_tolerance = '0';
						}
						
						if(rowsObj[0].days_cal == empty_cal) {
							days_cal = '비정규';
							$('#chk_empty_cal').prop('checked', true).trigger('change');
						} else {
							days_cal = rowsObj[0].days_cal;
						}
						
						/* view set */
						$('#job_name').parent().append(s_html + rowsObj[0].job_name + e_html);
						$('#description').parent().append(s_html + rowsObj[0].description + e_html);
						$('div[title=task_type]').append(s_html + rowsObj[0].task_type + ' / ' + rowsObj[0].appl_form + e_html);
						$('div[title=sched_table]').append(s_html + rowsObj[0].sched_table + e_html);
						$('div[title=appl_name]').append(s_html + rowsObj[0].appl_name + e_html);
						$('div[title=group_name]').append(s_html + rowsObj[0].group_name + e_html);
						$('div[title=node_id]').append(s_html + rowsObj[0].node_id + e_html);
						$('div[title=owner]').append(s_html + rowsObj[0].owner + e_html);
						$('div[title=priority]').append(s_html + priority + e_html);
						$('div[title=job_class]').append(s_html + rowsObj[0].job_class + e_html);
						$('#mem_lib').parent().append(s_html + rowsObj[0].mem_lib + e_html);
						$('#memname').parent().append(s_html + rowsObj[0].memname + e_html);
						$('#cmd_line').parent().append(s_html + rowsObj[0].cmd_line + e_html);
						$('#job_desc').parent().append(s_html + rowsObj[0].job_desc + e_html);
						$('#err_desc').parent().append(s_html + rowsObj[0].err_desc + e_html);
						
						$('div[title=from_time]').append(s_html + rowsObj[0].sched_time + e_html);
						$('div[title=to_time]').append(s_html + rowsObj[0].sched_time_to + e_html);
						$('div[title=days_cal]').append(s_html + days_cal + e_html);
						$('div[title=weeks_cal]').append(s_html + rowsObj[0].weeks_cal + e_html);
						$('div[title=days_and_or]').append(s_html + rowsObj[0].days_and_or_ao + e_html);
						
						$('#day_str').parent().append(s_html + rowsObj[0].day_str + e_html);
						$('#dates_str').parent().append(s_html + rowsObj[0].dates_str + e_html);
						$('#active_from').parent().append(s_html + rowsObj[0].active_from + e_html);
						$('#active_till').parent().append(s_html + rowsObj[0].active_till + e_html);
						
						$('div[title=late_sub]').append(s_html + rowsObj[0].crs_time + e_html);
						$('div[title=late_time]').append(s_html + rowsObj[0].cri_time + e_html);
						$('#imsi_late_exec').parent().append(s_html + rowsObj[0].max_time_min + e_html);
						
						$('#max_wait').parent().append(s_html + rowsObj[0].max_wait + e_html);
						$('#cyclic_max_rerun').parent().append(s_html + rowsObj[0].cyclic_max_rerun + e_html);
						$('#cyclic_type').parent().append(s_html + cyclic_type + e_html);
						$('#cyclic_ind').parent().append(s_html + cyclic_ind + e_html);
						$('#cyclic_tolerance').parent().append(s_html + rowsObj[0].cyclic_tolerance + e_html);
						$('#cyclic_interval_keyin').parent().append(s_html + str_cyclic_interval + str_cyclic_interval_type_text + e_html);
						//$('#cyclic_interval_sequance').parent().append(s_html + rowsObj[0].cyclic_interval_sequance + e_html);
						//$('#cyclic_specific_times').parent().append(s_html + rowsObj[0].cyclic_specific_times + e_html);
						
						if(rowsObj[0].days_and_or_ao == 'AND') {
							days_and_or = 'A';
						} else if(rowsObj[0].days_and_or_ao == 'OR') {
							days_and_or = 'O';
						}
						
						/* editing set */
						$('#job_name').val(rowsObj[0].job_name);
						$('#description').val(rowsObj[0].description);
						$('select[name=task_type]').val(rowsObj[0].task_type);
						$('#aft_sel').val(rowsObj[0].appl_form);
						$('select[name=sched_table]').html('<option value="'+rowsObj[0].sched_table+'" selected>'+rowsObj[0].sched_table+'</option>');
						$('select[name=appl_name]').val(rowsObj[0].appl_name).trigger('change');
						$('select[name=group_name]').val(rowsObj[0].group_name);
						$('select[name=priority]').val(rowsObj[0].priority);
						$('select[name=job_class]').val(rowsObj[0].job_class);
						$.when(
							$('select[name=node_id]').val(rowsObj[0].node_id)
							,nodeChange(rowsObj[0].node_id, rowsObj[0].mem_lib)
						).done(function() {
							$('select[name=owner]').val(rowsObj[0].owner);
							$('#mem_lib').val(rowsObj[0].mem_lib);
						});
						$('#memname').val(rowsObj[0].memname);
						$('#cmd_line').val(rowsObj[0].cmd_line);
						$('#job_desc').text(rowsObj[0].job_desc);
						$('#err_desc').text(rowsObj[0].err_desc);
						
						$('#from_time_hh').val(rowsObj[0].sched_time_h).trigger('change');
						$('#from_time_mm').val(rowsObj[0].sched_time_m).trigger('change');
						$('#to_time_hh').val(rowsObj[0].sched_time_to_h).trigger('change');
						$('#to_time_mm').val(rowsObj[0].sched_time_to_m).trigger('change');
						$('#days_cal').val(rowsObj[0].days_cal);
						$('#weeks_cal').val(rowsObj[0].weeks_cal);
						$('#days_and_or').val(days_and_or);
						
						$('#day_str').val(rowsObj[0].day_str);
						$('#dates_str').val(rowsObj[0].dates_str);
						$('#active_from').val(rowsObj[0].active_from);
						$('#active_till').val(rowsObj[0].active_till);
						
						$('#late_sub_hh').val(rowsObj[0].crs_time_h);
						$('#late_sub_mm').val(rowsObj[0].crs_time_m);
						$('#late_time_hh').val(rowsObj[0].cri_time_h);
						$('#late_time_mm').val(rowsObj[0].cri_time_m);
						$('#imsi_late_exec').val(rowsObj[0].max_time_min);
						
						$('#max_wait').val(rowsObj[0].max_wait);
						$('#cyclic_max_rerun').val(rowsObj[0].cyclic_max_rerun);
						// 빈값일경우 반복주기 선택으로 트리거를 걸 경우 cyclic_ind가 풀림 방지
						if(rowsObj[0].cyclic_type != '') {
							$('#cyclic_type').val(rowsObj[0].cyclic_type).trigger('change');
						}
						$('#cyclic_ind').val(cyclic_ind);
						$('#cyclic_tolerance').val(rowsObj[0].cyclic_tolerance);
						$('#cyclic_interval_keyin').val(str_cyclic_interval);
						$('#cyclic_interval_type').val(str_cyclic_interval_type);
						
						$('a[action^=cyclic]').each(function(i) {
							if($(this).css('display') != 'none') {
								$(this).addClass('imsi_hide');
							}
						});
						$('a[action^=cyclic]').hide();
						
						
						
						if(rowsObj[0].doc_state == '02' && ss_user_gb != '99') {
							$('.ctm_btn').hide();
						} else if(rowsObj[0].doc_state != '02' && ss_user_gb != '99' && ss_user_cd != rowsObj[0].user_cd
								&& ss_user_cd != rowsObj[0].user_cd_1 && ss_user_cd != rowsObj[0].user_cd_2 && ss_user_cd != rowsObj[0].user_cd_3) {
							$('.ctm_btn').hide();
						}
						
						if(rowsObj[0].doc_state == '02' && rowsObj[0].apply_date != '') {
							$('.ctm_btn').hide();
						}
					}
				}
		, null );
		
		xhr.sendRequest();
	}

	function getDefJobCondInList(data_center, job_name, ver_seq) {
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=defJobCondInList&s_data_center='+data_center+'&s_job_id='+job_name+'&s_ver_seq='+ver_seq;
		
		var xhr = new XHRHandler( url, null
				,function(){
					var json = null;
					try{
						json = $.parseJSON(this.req.responseText);
					}catch(e){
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
					}
							
					var rowsObj = new Array();
					if(json.length=='0'){
					}else{
						rowsObj = json;
					}
					
					for(var i=0; i<rowsObj.length; i++) {
						
						var and_or_text = '';
						
						if(rowsObj[i].and_or = 'A') {
							and_or_text = 'AND';
						} else if(rowsObj[i].and_or = 'O') {
							and_or_text = 'OR';
						}
						condIRowAddDel(condIGridObj, 'cond_i_add', rowsObj[i].cond_name, rowsObj[i].odate, rowsObj[i].and_or, and_or_text );
					}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDefJobCondOutList(data_center, job_name, ver_seq) {
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=defJobCondOutList&s_data_center='+data_center+'&s_job_id='+job_name+'&s_ver_seq='+ver_seq;
		
		var xhr = new XHRHandler( url, null
				,function(){
					var json = null;
					try{
						json = $.parseJSON(this.req.responseText);
					}catch(e){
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
					}
							
					var rowsObj = new Array();
					if(json.length=='0'){
					}else{
						rowsObj = json;
					}
					
					//condOGridObj.rows = rowsObj;
					//setGridRows(condOGridObj);
					
					for(var i=0; i<rowsObj.length; i++) {
						if(rowsObj[i].cond_name.indexOf(cond_maybe) > -1) {
							$('#chk_maybe_cond').prop('checked', true);
						}
						condORowAddDel(condOGridObj, 'cond_o_add', false, rowsObj[i].cond_name, rowsObj[i].odate, rowsObj[i].sign);
					}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDefJobSetVarList(data_center, job_name, ver_seq) {
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=defJobSetVarList&s_data_center='+data_center+'&s_job_id='+job_name+'&s_ver_seq='+ver_seq;
		
		var xhr = new XHRHandler( url, null
				,function(){
					var json = null;
					try{
						json = $.parseJSON(this.req.responseText);
					}catch(e){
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
					}
					
					var is_aft = false;
					var rowsObj = new Array();
					if(json.length=='0'){
					}else{
						rowsObj = json;
					}
					
					// 변수 set
					for(var i=0; i<rowsObj.length; i++) {
						if(rowsObj[i].var_name.indexOf('%%FTP-') == -1) {
							varRowAddDel(varGridObj, 'var_add', rowsObj[i].var_name, rowsObj[i].var_value);
						} else {
							is_aft = true;
						}
					}
					
					// aft set start
					if(is_aft) {
						var aft_row_cnt = new Array();	// each를 위한 count 체크
						var map = new Map();
						
						var s_html = '<span class="imsi_text">';
						var e_html = '</span>';
						var text = '';
						
						for(var i=0; i<rowsObj.length; i++) {
							if(rowsObj[i].var_name.indexOf('%%FTP-RPATH') > -1) {
								//aft_row_cnt++;
								aft_row_cnt.push({
									RPATH : rowsObj[i].var_value
								});
							}
							
							// 고정항목
							if(rowsObj[i].var_name == '%%FTP-ACCOUNT') {
								$('#aft_account').val(rowsObj[i].var_value);
								$('#aft_account').parent().append(s_html + rowsObj[i].var_value + e_html);
								
								$('#left_host').val($('#aft_account option:selected').attr('lhost'));
								$('#left_user').val($('#aft_account option:selected').attr('luser'));
								$('#right_host').val($('#aft_account option:selected').attr('rhost'));
								$('#right_user').val($('#aft_account option:selected').attr('ruser'));
								$('div[title=left_info]').parent().append(s_html + $('#aft_account option:selected').attr('lhost') + ' / '+$('#aft_account option:selected').attr('luser') + e_html);
								$('div[title=right_info]').parent().append(s_html + $('#aft_account option:selected').attr('rhost') + ' / '+$('#aft_account option:selected').attr('ruser') + e_html);
							}
							
							map.put(rowsObj[i].var_name, rowsObj[i].var_value);
						}
						
						$.when($(aft_row_cnt).each(function(i) {
							aftRowAddDel(aftGridObj, 'aft_add');
						}))
						.done($('input[name=aft_lpath]').each(function(i) {
							$(this).val(map.get('%%FTP-LPATH'+(i+1)));
							$(this).parent().append(s_html + map.get('%%FTP-LPATH'+(i+1)) + e_html);
							$(this).parent().parent().parent().find('input[name=aft_rpath]').val(map.get('%%FTP-RPATH'+(i+1)));
							$(this).parent().parent().parent().find('input[name=aft_rpath]').parent().append(s_html + map.get('%%FTP-RPATH'+(i+1)) + e_html);
							
							if(map.get('%%FTP-UPLOAD'+(i+1)) == '1') {
								text = '=>';
							} else if(map.get('%%FTP-UPLOAD'+(i+1)) == '2') {
								text = '<=';
							} else if(map.get('%%FTP-UPLOAD'+(i+1)) == '3') {
								text = '<-';
							} else if(map.get('%%FTP-UPLOAD'+(i+1)) == '4') {
								text = '->';
							}
							$(this).parent().parent().parent().find('select[name=aft_upload]').val(map.get('%%FTP-UPLOAD'+(i+1)));
							$(this).parent().parent().parent().find('select[name=aft_upload]').parent().append(s_html + text + e_html);
							
							if(map.get('%%FTP-TYPE'+(i+1)) == 'I' || !map.containsKey('%%FTP-TYPE'+(i+1))) {
								text = 'BINARY';
							} else if(map.get('%%FTP-TYPE'+(i+1)) == 'A') {
								text = 'ASCII';
							}
							$(this).parent().parent().parent().find('select[name=aft_type]').val(map.get('%%FTP-TYPE'+(i+1)));
							$(this).parent().parent().parent().find('select[name=aft_type]').parent().prepend(s_html + text + e_html);
							/*
							if(map.get('%%FTP-SRCOPT'+(i+1)) == '1' || map.containsKey('%%FTP-SRCOPT'+(i+1))) {
								text = 'LEFT AS IS';
							} else if(map.get('%%FTP-SRCOPT'+(i+1)) == '2') {
								text = 'DELETED';
							} else if(map.get('%%FTP-SRCOPT'+(i+1)) == '3') {
								text = 'RENAMED';
							} else if(map.get('%%FTP-SRCOPT'+(i+1)) == '4') {
								text = 'MOVED';
							}
							*/
							$('#ly_aft_ad_'+(i+1)).find('select[name=aft_srcopt]').val(map.get('%%FTP-SRCOPT'+(i+1))).trigger('change');
							//$('#ly_aft_ad_'+(i+1)).find('select[name=aft_srcopt]').parent().append(s_html + text + e_html);
							if(map.containsKey('%%FTP-NEWNAME'+(i+1))) {
								$('#ly_aft_ad_'+(i+1)).find('input[name=aft_newname]').val(map.get('%%FTP-NEWNAME'+(i+1)));
							}
							/*
							if(map.get('%%FTP-IF_EXIST'+(i+1)) == '1' || map.containsKey('%%FTP-IF_EXIST'+(i+1))) {
								text = 'OVERWRITE';
							} else if(map.get('%%FTP-IF_EXIST'+(i+1)) == '2') {
								text = 'APPEND';
							} else if(map.get('%%FTP-IF_EXIST'+(i+1)) == '3') {
								text = 'ABORT';
							} else if(map.get('%%FTP-IF_EXIST'+(i+1)) == '4') {
								text = 'SKIP';
							}
							*/
							$('#ly_aft_ad_'+(i+1)).find('select[name=aft_if_exist]').val(map.get('%%FTP-IF_EXIST'+(i+1))).trigger('change');
							//$('#ly_aft_ad_'+(i+1)).find('select[name=aft_if_exist]').parent().append(e_html + text + s_html);
							/*
							if(map.get('%%FTP-DSTOPT'+(i+1)) == '1' || map.containsKey('%%FTP-DSTOPT'+(i+1))) {
								text = 'LEFT AS IS';
							} else if(map.get('%%FTP-DSTOPT'+(i+1)) == '2') {
								text = 'RENAMED';
							} else if(map.get('%%FTP-DSTOPT'+(i+1)) == '3') {
								text = 'MOVED';
							}
							*/
							$('#ly_aft_ad_'+(i+1)).find('select[name=aft_dstopt]').val(map.get('%%FTP-DSTOPT'+(i+1))).trigger('change');
							//$('#ly_aft_ad_'+(i+1)).find('select[name=aft_dstopt]').parent().append(e_html + text + s_html);
							
							if(map.containsKey('%%FTP-DEST_NEWNAME'+(i+1))) {
								$('#ly_aft_ad_'+(i+1)).find('input[name=aft_dest_newname]').val(map.get('%%FTP-DEST_NEWNAME'+(i+1)));
							}
							if(map.containsKey('%%FTP-FILE_PFX'+(i+1))) {
								$('#ly_aft_ad_'+(i+1)).find('input[name=aft_file_pfx]').val(map.get('%%FTP-FILE_PFX'+(i+1)));
							}
							if(map.containsKey('%%FTP-CONT_EXE'+(i+1))) {
								if(map.get('%%FTP-CONT_EXE'+(i+1)) == '1') {
									$('#ly_aft_ad_'+(i+1)).find('input[name=chk_aft_cont_exe]').attr('checked', true).trigger('change');
								}
							}
							if(map.containsKey('%%FTP-POSTCMD_ON_FAILURE'+(i+1))) {
								if(map.get('%%FTP-POSTCMD_ON_FAILURE'+(i+1)) == '1') {
									$('#ly_aft_ad_'+(i+1)).find('input[name=chk_aft_postcmd_on_failure]').attr('checked', true).trigger('change');
								}
							}
							if(map.containsKey('%%FTP-DEL_DEST_ON_FAILURE'+(i+1))) {
								if(map.get('%%FTP-DEL_DEST_ON_FAILURE'+(i+1)) == '1') {
									$('#ly_aft_ad_'+(i+1)).find('input[name=chk_aft_del_dest_on_failure]').attr('checked', true).trigger('change');
								}
							}
						}));
						
						$('#sel_aft').val('AFT');
						$('#'+grid_id+'_aft').find('input, select').css('display', 'none');
						$('div[id^=ly_aft_ad_]').find('input').attr('readOnly', true);
						$('div[id^=ly_aft_ad_]').find('input, select').attr('disabled', true).css('background-color', 'rgb(235, 235, 228)');
					}
					// aft set end
				}
		, null );
		
		xhr.sendRequest();
	}
	

	function getDefJobShoutList(data_center, job_name, ver_seq) {
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=defJobShoutList&s_data_center='+data_center+'&s_job_id='+job_name+'&s_ver_seq='+ver_seq;
		
		var xhr = new XHRHandler( url, null
				,function(){
					var json = null;
					var urgency_text = '';
					var is_late_sub = false;
					var is_late_time = false;
					var is_late_exec = false;
					try{
						json = $.parseJSON(this.req.responseText);
					}catch(e){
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
					}
							
					var rowsObj = new Array();
					if(json.length=='0'){
					}else{
						rowsObj = json;
					}
					
					//shoutGridObj.rows = rowsObj;
					//setGridRows(shoutGridObj);
					
					for(var i=0; i<rowsObj.length; i++) {
						if(rowsObj[i].when_cond == 'LATESUB') {
							is_late_sub = true;
						} else if(rowsObj[i].when_cond == 'LATETIME') {
							is_late_time = true;
						} else if(rowsObj[i].when_cond == 'EXECTIME') {
							is_late_exec = true;
						}
					}
					
					if(!is_late_sub) {
						shoutRowAddDel(shoutGridObj, 'shout_add', 'LATESUB', '', 'EM', 'R', 'REGULAR', 'LATE_SUB');
					} else {
						for(var i=0; i<rowsObj.length; i++) {
							
							urgency_text = '';
							
							if(rowsObj[i].urgency == 'R') {
								urgency_text = 'REGULAR';
							} else if(rowsObj[i].urgency == 'U') {
								urgency_text = 'URGENT';
							} else if(rowsObj[i].urgency == 'V') {
								urgency_text = 'VERY URGENT';
							}
							
							if(rowsObj[i].when_cond == 'LATESUB') {
								shoutRowAddDel(shoutGridObj, 'shout_add', rowsObj[i].when_cond, rowsObj[i].shout_time, rowsObj[i].shout_dest
										, rowsObj[i].urgency, urgency_text, rowsObj[i].message);
							}
						}
					}
					
					if(!is_late_time) {
						shoutRowAddDel(shoutGridObj, 'shout_add', 'LATETIME', '', 'EM', 'R', 'REGULAR', 'LATE_TIME');
					} else {
						for(var i=0; i<rowsObj.length; i++) {
							
							urgency_text = '';
							
							if(rowsObj[i].urgency == 'R') {
								urgency_text = 'REGULAR';
							} else if(rowsObj[i].urgency == 'U') {
								urgency_text = 'URGENT';
							} else if(rowsObj[i].urgency == 'V') {
								urgency_text = 'VERY URGENT';
							}
							
							if(rowsObj[i].when_cond == 'LATETIME') {
								shoutRowAddDel(shoutGridObj, 'shout_add', rowsObj[i].when_cond, rowsObj[i].shout_time, rowsObj[i].shout_dest
										, rowsObj[i].urgency, urgency_text, rowsObj[i].message);
							}
						}
					}
					
					if(!is_late_exec) {
						shoutRowAddDel(shoutGridObj, 'shout_add', 'EXECTIME', '', 'EM', 'R', 'REGULAR', 'LATE_EXEC');
					} else {
						for(var i=0; i<rowsObj.length; i++) {
							
							urgency_text = '';
							
							if(rowsObj[i].urgency == 'R') {
								urgency_text = 'REGULAR';
							} else if(rowsObj[i].urgency == 'U') {
								urgency_text = 'URGENT';
							} else if(rowsObj[i].urgency == 'V') {
								urgency_text = 'VERY URGENT';
							}
							
							if(rowsObj[i].when_cond == 'EXECTIME') {
								shoutRowAddDel(shoutGridObj, 'shout_add', rowsObj[i].when_cond, rowsObj[i].shout_time, rowsObj[i].shout_dest
										, rowsObj[i].urgency, urgency_text, rowsObj[i].message);
							}
						}
					}
					
					for(var i=0; i<rowsObj.length; i++) {
						
						urgency_text = '';
						
						if(rowsObj[i].urgency == 'R') {
							urgency_text = 'REGULAR';
						} else if(rowsObj[i].urgency == 'U') {
							urgency_text = 'URGENT';
						} else if(rowsObj[i].urgency == 'V') {
							urgency_text = 'VERY URGENT';
						}
						
						if(rowsObj[i].when_cond != 'LATESUB' && rowsObj[i].when_cond != 'LATETIME' && rowsObj[i].when_cond != 'EXECTIME') {
							shoutRowAddDel(shoutGridObj, 'shout_add', rowsObj[i].when_cond, rowsObj[i].shout_time, rowsObj[i].shout_dest
									, rowsObj[i].urgency, urgency_text, rowsObj[i].message);
						}
					}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDefJobResQList(data_center, job_name, ver_seq) {
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=defJobResQList&s_data_center='+data_center+'&s_job_id='+job_name+'&s_ver_seq='+ver_seq;
		
		var xhr = new XHRHandler( url, null
				,function(){
					var json = null;
					try{
						json = $.parseJSON(this.req.responseText);
					}catch(e){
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
					}
							
					var rowsObj = new Array();
					if(json.length=='0'){
					}else{
						rowsObj = json;
					}
					
					//resourceGridObj.rows = rowsObj;
					//setGridRows(resourceGridObj);
					
					for(var i=0; i<rowsObj.length; i++) {
						resourceRowAddDel(resourceGridObj, 'resource_add', rowsObj[i].res_name, rowsObj[i].quant);
					}
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function getDefJobOnDoList(data_center, job_name, ver_seq) {
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=defJobOnDoList&s_data_center='+data_center+'&s_job_id='+job_name+'&s_ver_seq='+ver_seq;
		
		var xhr = new XHRHandler( url, null
				,function(){
					var json = null;
					var is_1 = false;
					var is_2 = false;
					try{
						json = $.parseJSON(this.req.responseText);
					}catch(e){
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
					}
						
					var rowsObj = new Array();
					if(json.length=='0'){
					}else{
						rowsObj = json;
					}
					
					//onDoGridObj.rows = rowsObj;
					//setGridRows(onDoGridObj);
					
					for(var i=0; i<rowsObj.length; i++) {
						//if(rowsObj[i].ondo_type != 'DOMAIL') {
							onDoRowAdd(resourceGridObj, rowsObj[i]);
						//}
					}
					
					$('input[name=on_code]').each(function(i) {
						if($(this).val() == '*o matching file*') {
							is_1 = true;
						}
						if($(this).val() == '*not found*') {
							is_2 = true;
						}
					});
					
					if(is_1 && is_2) {
						$('#ignore_yn').val('Y');
					} else {
						$('#ignore_yn').val('N');
					}
					$('#ignore_yn').parent().append('<span class="imsi_text">' + $('#ignore_yn').val() + '</span>');
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function onDoRowAdd(resourceGridObj, obj) {
		var style_html = 'display:none;';
		
		var selected_html = '';
		var selected_on_html = '';
		var selected_do_html = '';
		
		var selected_do_ok = '';
		var selected_do_notok = '';
		var selected_do_rerun = '';
		var selected_do_spcyc = '';
		var selected_do_var = '';
		var selected_do_shout = '';
		var selected_do_force = '';
		var selected_do_out = '';
		var selected_do_cond = '';
		var selected_do_mail = '';
		
		var on_do_html = '';
		var type_html = '';
		
		var do_act_text = '';
		var do_act_text_2 = '';
		
		var param_1_k_html = '<div class="param_1_k" div_idx="'+(on_do_idx_no+1)+'"></div>';
		var param_1_v_html = '<div class="param_1_v" div_idx="'+(on_do_idx_no+1)+'"></div>';
		var param_2_k_html = '<div class="param_2_k" div_idx="'+(on_do_idx_no+1)+'"></div>';
		var param_2_v_html = '<div class="param_2_v" div_idx="'+(on_do_idx_no+1)+'"></div>';
		var param_3_k_html = '<div class="param_3_k" div_idx="'+(on_do_idx_no+1)+'"></div>';
		var param_3_v_html = '<div class="param_3_v" div_idx="'+(on_do_idx_no+1)+'"></div>';
		var param_4_k_html = '<div class="param_4_k" div_idx="'+(on_do_idx_no+1)+'"></div>';
		var param_4_v_html = '<div class="param_4_v" div_idx="'+(on_do_idx_no+1)+'"></div>';
		var param_5_k_html = '<div class="param_5_k" div_idx="'+(on_do_idx_no+1)+'"></div>';
		var param_5_v_html = '<div class="param_5_v" div_idx="'+(on_do_idx_no+1)+'"></div>';
		
		var on_do_hidden_html = '';
		var do_act_hidden_html = onDoHiddenHtml('DO_ACT');
		var stmt_hidden_html = onDoHiddenHtml('STATEMENT');
		var set_var_hidden_html = onDoHiddenHtml('DOVARIABLE');
		var shout_hidden_html = onDoHiddenHtml('DOSHOUT');
		var force_job_hidden_html = onDoHiddenHtml('DOFORCEJOB');
		var sysout_hidden_html = onDoHiddenHtml('DOOUTPUT');
		var cond_hidden_html = onDoHiddenHtml('DOCOND');
		var mail_hidden_html = onDoHiddenHtml('DOMAIL');
		
		if(obj.ondo_type == 'ON') {
			
			selected_on_html = 'selected';
			
			type_html = '<div class="on_do_act" div_idx="'+(on_do_idx_no+1)+'">' +
							'<select name="on_act" id="on_act_'+(on_do_idx_no+1)+'" style="width:100%;'+style_html+'">' +
								'<option value="statment" selected>STATEMENT</option>' +
							'</select>' +
						'</div>' +
						'<span class="imsi_text">STATEMENT</span>';
			
			param_1_k_html = '<div class="param_1_k" div_idx="'+(on_do_idx_no+1)+'">STMT</div>';
			param_1_v_html = '<div class="param_1_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<input type="text" name="on_stmt" class="ime_disabled" style="width:100%;'+style_html+'" value="'+obj.on_stmt+'" />' +
							'</div>' +
							'<span class="imsi_text">'+obj.on_stmt+'</span>';
			
			param_2_k_html = '<div class="param_2_k" div_idx="'+(on_do_idx_no+1)+'">CODE</div>';
			param_2_v_html = '<div class="param_2_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<input type="text" name="on_code" class="ime_disabled" style="width:100%;'+style_html+'" value="'+obj.on_code+'" />' +
							'</div>' +
							'<span class="imsi_text">'+obj.on_code+'</span>' +
							do_act_hidden_html + set_var_hidden_html + shout_hidden_html + force_job_hidden_html +
							sysout_hidden_html + cond_hidden_html + mail_hidden_html;
							
		} else if(obj.ondo_type == 'DO') {
			
			selected_do_html = 'selected';
			
			if(obj.do_act == 'OK') {
				selected_do_ok = 'selected';
				do_act_text = obj.do_act;
				do_act_text_2 = obj.do_act;
				
				param_1_v_html = '<div class="param_1_v" div_idx="'+(on_do_idx_no+1)+'"></div>' +
									stmt_hidden_html + set_var_hidden_html + shout_hidden_html + force_job_hidden_html +
									sysout_hidden_html + cond_hidden_html + mail_hidden_html;
				
			} else if(obj.do_act == 'NOTOK') {
				selected_do_notok = 'selected';
				do_act_text = obj.do_act;
				do_act_text_2 = obj.do_act;
				
				param_1_v_html = '<div class="param_1_v" div_idx="'+(on_do_idx_no+1)+'"></div>' +
									stmt_hidden_html + set_var_hidden_html + shout_hidden_html + force_job_hidden_html +
									sysout_hidden_html + cond_hidden_html + mail_hidden_html;
				
			} else if(obj.do_act == 'RERUN') {
				selected_do_rerun = 'selected';
				do_act_text = obj.do_act;
				do_act_text_2 = obj.do_act;
				
				param_1_v_html = '<div class="param_1_v" div_idx="'+(on_do_idx_no+1)+'"></div>' +
									stmt_hidden_html + set_var_hidden_html + shout_hidden_html + force_job_hidden_html +
									sysout_hidden_html + cond_hidden_html + mail_hidden_html;
				
			} else if(obj.do_act == 'SPCYC') {
				selected_do_spcyc = 'selected';
				do_act_text = obj.do_act;
				do_act_text_2 = 'STOP CYCLIC';
				
				param_1_v_html = '<div class="param_1_v" div_idx="'+(on_do_idx_no+1)+'"></div>' +
									stmt_hidden_html + set_var_hidden_html + shout_hidden_html + force_job_hidden_html +
									sysout_hidden_html + cond_hidden_html + mail_hidden_html;
			}
			
			type_html = '<div class="on_do_act" div_idx="'+(on_do_idx_no+1)+'">' +
							'<select name="do_act" id="do_act_'+(on_do_idx_no+1)+'" style="width:100%;'+style_html+'">' +
								'<option value="">선택</option>' +
								'<option value="OK" '+selected_do_ok+'>OK</option>' +
								'<option value="NOTOK" '+selected_do_notok+'>NOTOK</option>' +
								'<option value="RERUN" '+selected_do_rerun+'>RERUN</option>' +
								'<option value="SPCYC" '+selected_do_spcyc+'>STOP CYCLIC</option>' +
							'</select>' +
							'<span class="imsi_text">'+do_act_text_2+'</span>' +
						'</div>';
						
		} else if(obj.ondo_type == 'DOVARIABLE') {
			selected_do_var = 'selected';
			do_act_text_2 = 'SET-VAR';
			
			param_1_k_html = '<div class="param_1_k" div_idx="'+(on_do_idx_no+1)+'">NAME</div>';
			param_1_v_html = '<div class="param_1_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<input type="text" name="do_var_name" class="ime_disabled" style="width:100%;'+style_html+'" value="'+obj.var_name+'" />' +
							'</div>' +
							'<span class="imsi_text">'+obj.var_name+'</span>';
			
			param_2_k_html = '<div class="param_2_k" div_idx="'+(on_do_idx_no+1)+'">CODE</div>';
			param_2_v_html = '<div class="param_2_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<input type="text" name="do_var_value" class="ime_disabled" style="width:100%;'+style_html+'" value="'+obj.var_value+'" />' +
							'</div>' +
							'<span class="imsi_text">'+obj.var_value+'</span>' +
							stmt_hidden_html + do_act_hidden_html + shout_hidden_html + force_job_hidden_html +
							sysout_hidden_html + cond_hidden_html + mail_hidden_html;
							
		} else if(obj.ondo_type == 'DOSHOUT') {
			
			var selected_r = '';
			var selected_u = '';
			var selected_v = '';
			
			if(obj.shout_urgency == 'R') {
				selected_r = 'selected';
			} else if(obj.shout_urgency == 'U') {
				selected_u = 'selected';
			} else if(obj.shout_urgency == 'V') {
				selected_v = 'selected';
			}
			
			selected_do_shout = 'selected';
			do_act_text_2 = 'SHOUT';
			
			param_1_k_html = '<div class="param_1_k" div_idx="'+(on_do_idx_no+1)+'">DESTINATION</div>';
			param_1_v_html = '<div class="param_1_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<input type="text" name="do_shout_dest" class="ime_disabled" style="width:100%;'+style_html+'" value="'+obj.shout_dest+'" />' +
							'</div>' +
							'<span class="imsi_text">'+obj.shout_dest+'</span>';
							
			param_2_k_html = '<div class="param_2_k" div_idx="'+(on_do_idx_no+1)+'">URGENCY</div>';
			param_2_v_html = '<div class="param_2_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<select name="do_shout_urgency" style="width:100%;'+style_html+'">' + 
									'<option value="R" '+selected_r+'>REGULAR</option>' +
									'<option value="U" '+selected_u+'>URGENT</option>' +
									'<option value="V" '+selected_v+'>VERY URGENT</option>' +
								'</select>' +
							'</div>' +
							'<span class="imsi_text">'+obj.shout_urgency+'</span>';
							
			param_3_k_html = '<div class="param_3_k" div_idx="'+(on_do_idx_no+1)+'">MESSAGE</div>';
			param_3_v_html = '<div class="param_3_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<input type="text" name="do_shout_message" class="ime_disabled" style="width:100%;'+style_html+'" value="'+obj.shout_message+'" />' +
							'</div>' +
							'<span class="imsi_text">'+obj.shout_message+'</span>' +
							stmt_hidden_html + do_act_hidden_html + set_var_hidden_html + force_job_hidden_html +
							sysout_hidden_html + cond_hidden_html + mail_hidden_html;
							
		} else if(obj.ondo_type == 'DOFORCEJOB') {
			selected_do_force = 'selected';
			do_act_text_2 = 'FORCE-JOB';
			
			param_1_k_html = '<div class="param_1_k" div_idx="'+(on_do_idx_no+1)+'">TABLE</div>';
			param_1_v_html = '<div class="param_1_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<input type="text" name="do_force_table" class="ime_disabled" style="width:100%;'+style_html+'" value="'+obj.force_table+'" />' +
							'</div>' +
							'<span class="imsi_text">'+obj.force_table+'</span>';
							
			param_2_k_html = '<div class="param_2_k" div_idx="'+(on_do_idx_no+1)+'">JOBNAME</div>';
			param_2_v_html = '<div class="param_2_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<input type="text" name="do_force_job" class="ime_disabled" style="width:100%;'+style_html+'" value="'+obj.force_job+'" />' +
							'</div>' +
							'<span class="imsi_text">'+obj.force_job+'</span>';
							
			param_3_k_html = '<div class="param_3_k" div_idx="'+(on_do_idx_no+1)+'">DATE</div>';
			param_3_v_html = '<div class="param_3_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<input type="text" name="do_force_odate" class="ime_disabled" style="width:100%;'+style_html+'" value="'+obj.force_odate+'" />' +
							'</div>' +
							'<span class="imsi_text">'+obj.force_odate+'</span>' +
							stmt_hidden_html + do_act_hidden_html + set_var_hidden_html + force_job_hidden_html +
							sysout_hidden_html + cond_hidden_html + mail_hidden_html;
							
		} else if(obj.ondo_type == 'DOOUTPUT') {
			
			var selected_copy = '';
			var selected_move = '';
			var selected_del = '';
			var selected_rel = '';
			
			if(obj.shout_urgency == 'Copy') {
				selected_copy = 'selected';
			} else if(obj.shout_urgency == 'Move') {
				selected_move = 'selected';
			} else if(obj.shout_urgency == 'Delete') {
				selected_del = 'selected';
			} else if(obj.shout_urgency == 'Release') {
				selected_rel = 'selected';
			}
			
			selected_do_out = 'selected';
			do_act_text_2 = 'SYSOUT';
			
			param_1_k_html = '<div class="param_1_k" div_idx="'+(on_do_idx_no+1)+'">OPTION</div>';
			param_1_v_html = '<div class="param_1_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<select name="do_output_opt" style="width:100%;'+style_html+'">' +
									'<option value="Copy" '+selected_copy+'>Copy</option>' +
									'<option value="Move" '+selected_move+'>Move</option>' +
									'<option value="Delete" '+selected_del+'>Delete</option>' +
									'<option value="Release" '+selected_rel+'>Release</option>' +
								'</select>' +
							'</div>' +
							'<span class="imsi_text">'+obj.output_opt+'</span>';
							
			param_2_k_html = '<div class="param_2_k" div_idx="'+(on_do_idx_no+1)+'">PARM</div>';
			param_2_v_html = '<div class="param_2_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<input type="text" name="do_output_parm" class="ime_disabled" style="width:100%;'+style_html+'" value="'+obj.output_parm+'" />' +
							'</div>' +
							'<span class="imsi_text">'+obj.output_parm+'</span>' +
							stmt_hidden_html + do_act_hidden_html + set_var_hidden_html + shout_hidden_html +
							force_job_hidden_html + cond_hidden_html + mail_hidden_html;
							
		} else if(obj.ondo_type == 'DOCOND') {
			
			var selected_p = '';
			var selected_m = '';
			
			if(obj.cond_sign == '+') {
				selected_p = 'selected';
			} else if(obj.cond_sign == '-') {
				selected_m = 'selected';
			}
			
			selected_do_cond = 'selected';
			do_act_text_2 = 'CONDITION';
			
			param_1_k_html = '<div class="param_1_k" div_idx="'+(on_do_idx_no+1)+'">NAME</div>';
			param_1_v_html = '<div class="param_1_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<input type="text" name="do_cond_name" class="ime_disabled" style="width:100%;'+style_html+'" value="'+obj.cond_name+'" />' +
							'</div>' +
							'<span class="imsi_text">'+obj.cond_name+'</span>';
							
			param_2_k_html = '<div class="param_2_k" div_idx="'+(on_do_idx_no+1)+'">DATE</div>';
			param_2_v_html = '<div class="param_2_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<input type="text" id="do_cond_odate_'+(on_do_idx_no+1)+'" name="do_cond_odate" class="ime_disabled" style="width:100%;'+style_html+'" value="'+obj.cond_odate+'" />' +
							'</div>' +
							'<span class="imsi_text">'+obj.cond_odate+'</span>';
							
			param_3_k_html = '<div class="param_3_k" div_idx="'+(on_do_idx_no+1)+'">SIGN</div>';
			param_3_v_html = '<div class="param_3_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<select name="do_cond_sign" style="width:100%;'+style_html+'">' +
									'<option value="+" '+selected_p+'>+</option>' +
									'<option value="-" '+selected_m+'>-</option>' +
								'</select>' +
							'</div>' +
							'<span class="imsi_text">'+obj.cond_sign+'</span>' +
							stmt_hidden_html + do_act_hidden_html + set_var_hidden_html + shout_hidden_html +
							force_job_hidden_html + sysout_hidden_html + mail_hidden_html;
							
		} else if(obj.ondo_type == 'DOMAIL') {
			
			var selected_r = '';
			var selected_u = '';
			var selected_v = '';
			
			if(obj.mail_urgency == 'R') {
				selected_r = 'selected';
			} else if(obj.mail_urgency == 'U') {
				selected_u = 'selected';
			} else if(obj.mail_urgency == 'V') {
				selected_v = 'selected';
			}
			
			selected_do_mail = 'selected';
			do_act_text_2 = 'MAIL';
			
			param_1_k_html = '<div class="param_1_k" div_idx="'+(on_do_idx_no+1)+'">URGENCY</div>';
			param_1_v_html = '<div class="param_1_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<select name="do_mail_urgency" style="width:100%;'+style_html+'">' +
									'<option value="R" '+selected_r+'>REGULAR</option>' +
									'<option value="U" '+selected_u+'>URGENT</option>' +
									'<option value="V" '+selected_v+'>VERY URGENT</option>' +
								'</select>' +
							'</div>' +
							'<span class="imsi_text">'+obj.mail_urgency+'</span>';
							
			param_2_k_html = '<div class="param_2_k" div_idx="'+(on_do_idx_no+1)+'">TO</div>';
			param_2_v_html = '<div class="param_2_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<input type="text" name="do_mail_dest" class="ime_disabled" style="width:100%;'+style_html+'" value="'+obj.mail_dest+'" />' +
							'</div>' +
							'<span class="imsi_text">'+obj.mail_dest+'</span>';
							
			param_3_k_html = '<div class="param_3_k" div_idx="'+(on_do_idx_no+1)+'">CC</div>';
			param_3_v_html = '<div class="param_3_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<input type="text" name="do_mail_dest_cc" class="ime_disabled" style="width:100%;'+style_html+'" value="'+obj.mail_dest_cc+'" />' +
							'</div>' +
							'<span class="imsi_text">'+obj.mail_dest_cc+'</span>';
							
			param_4_k_html = '<div class="param_4_k" div_idx="'+(on_do_idx_no+1)+'">SUBJECT</div>';
			param_4_v_html = '<div class="param_4_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<input type="text" name="do_mail_subject" class="ime_disabled" style="width:100%;'+style_html+'" value="'+obj.mail_subject+'" />' +
							'</div>' +
							'<span class="imsi_text">'+obj.mail_subject+'</span>';
							
			param_5_k_html = '<div class="param_5_k" div_idx="'+(on_do_idx_no+1)+'">MSG</div>';
			param_5_v_html = '<div class="param_5_v" div_idx="'+(on_do_idx_no+1)+'">' +
								'<input type="text" name="do_mail_message" class="ime_disabled" style="width:100%;'+style_html+'" value="'+obj.mail_message+'" />' +
							'</div>' +
							'<span class="imsi_text">'+obj.mail_message+'</span>' +
							stmt_hidden_html + do_act_hidden_html + set_var_hidden_html + shout_hidden_html +
							force_job_hidden_html + sysout_hidden_html + cond_hidden_html;
		}
		
		on_do_html = '<select name="ondo_type" id="ondo_type_'+(on_do_idx_no+1)+'" div_idx="'+(on_do_idx_no+1)+'" style="width:100%;'+style_html+'">' +
						'<option value="">선택</option>' +
						'<option value="ON" '+selected_on_html+'>ON</option>' +
						'<option value="DO" '+selected_do_html+'>DO</option>' +
						'<option value="DOVARIABLE" '+selected_do_var+'>DOVARIABLE</option>' +
						'<option value="DOSHOUT" '+selected_do_shout+'>DOSHOUT</option>' +
						'<option value="DOFORCEJOB" '+selected_do_force+'>DOFORCEJOB</option>' +
						'<option value="DOOUTPUT" '+selected_do_out+'>DOOUTPUT</option>' +
						'<option value="DOCOND" '+selected_do_cond+'>DOCOND</option>' +
						'<option value="MAIL" '+selected_do_mail+'>MAIL</option>' +
					'</select>' +
					'<span class="imsi_text">' + obj.ondo_type + '</span>';
		
		var row = {
				grid_idx : ++on_do_idx_no
				,grid_title : 'on_do'
				,c_1 : on_do_html
				,c_2 : type_html
				,c_3 : param_1_k_html
				,c_4 : param_1_v_html
				,c_5 : param_2_k_html
				,c_6 : param_2_v_html
				,c_7 : param_3_k_html
				,c_8 : param_3_v_html
				,c_9 : param_4_k_html
				,c_10 : param_4_v_html
				,c_11 : param_5_k_html
				,c_12 : param_5_v_html
		};
		
		addGridRow(onDoGridObj, row);
	}
	
	function getUserList(user_nm, input_nm, change_txt) {
		var frm = null;
		
		var target_nm = '';
		
		if(input_nm.indexOf('user_nm') > -1) {
			target_nm = change_txt + input_nm.substring(7);
		}
		
		var url = '<%=sContextPath %>/common.do?c=cData&itemGb=userList&s_use_yn=Y&s_none_user_cd=<%=SS_USER_CD %>&s_user_nm='+encodeURIComponent(user_nm);
		
		var xhr = new XHRHandler( url, frm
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
										});
						});
					}
					
					try{$('input[name='+input_nm+']').autocomplete( "destroy" );}catch(e){};
					$('input[name='+input_nm+']').autocomplete({
						source: aTags
						,autoFocus: false
						,focus: function( event, ui ) {
									
								}
						,select: function( event, ui ) {
									$(this).val(ui.item.value);
									$('input[name='+target_nm+']').val(ui.item.user_cd);
									
									$(this).parent().find('input[type=checkbox]').prop('checked', true).trigger('change');
									
									$(this).data('sel_v',$(this).val());
									$(this).removeClass('input_complete').addClass('input_complete');
								}
						,disabled: false
						,create: function( event, ui ) {
									$(this).autocomplete('search',$(this).val()); 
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
	
	function getAutoActJobList(obj){
		var frm = null;
		
		var url = '<%=sContextPath %>/common.do?c=cData_ctm&itemType=json&itemGb=defJobList&s_del_yn=N&s_data_center='+$('#s_data_center').val()+'&sl_job_id='+$(obj).val();
		
		var xhr = new XHRHandler( url, frm
				,function(){
					var json = null;
					try{
						json = $.parseJSON(this.req.responseText);
					}catch(e){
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
					}
							
					var rowsObj = new Array();
					var aTags = new Array();
					if(json.length=='0'){
					}else{
						rowsObj = json;
						
						$.each(rowsObj,function(i,data){
							aTags.push({value: rowsObj[i].job_name+cond_post_fix
										,label:rowsObj[i].job_name
										,job_id:rowsObj[i].job_name
										});
						});
					}
					
					try{$( obj ).autocomplete( "destroy" );}catch(e){};
					$( obj ).autocomplete({
						source: aTags
						,autoFocus: false
						,focus: function( event, ui ) {
									
								}
						,select: function( event, ui ) {
									$(this).val(ui.item.value);
								}
						,disabled: false
						,create: function( event, ui ) {
									$(this).autocomplete('search',$(this).val()); 
								}
						,close: function( event, ui ) {
									$(this).autocomplete( "destroy" );
									$(this).blur();
								}
						//,position: { my : "center bottom", at: "center top" }
						
					}).data( "autocomplete" )._renderItem = function( ul, item ) {
																return $( "<li></li>" )
																	.data( "item.autocomplete", item )
																	.append( "<a>" + item.label + "</a>" )
																	.appendTo( ul );
															};
				}
		, null );
		
		xhr.sendRequest();
	}
	
	function setMemLib(c_cd, value) {
		<%-- var xhr = new XHRHandler('<%=sContextPath %>/common.do?c=cData&itemGb=customCodeDetail&s_c_gb=<%=s_c_gb %>&s_c_cd='+c_cd, null --%>
		var xhr = new XHRHandler('<%=sContextPath %>/common.do?c=cData&itemGb=customCodeDetail&s_c_gb=CTM_CMD_NODE&s_c_cd='+c_cd+'&col_gb=c_etc_91', null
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
						var mem_lib_html = '';
						
						if(items.attr('cnt')=='0'){
							mem_lib_html = '<option value="">서버를 선택하세요</option>';
						}else{
							rowsObj = $.parseJSON($(this).find('json').text());
							
							var mem_lib_list = rowsObj[0].c_etc_91.split('\n');
							mem_lib_html = '<option value="">--선택--</option>';
							selected_html = '';
							
							for(var i=0; i<mem_lib_list.length; i++) {
								if(value == mem_lib_list[i].trim()) {
									selected_html = 'selected';
								} else {
									selected_html = '';
								}
								mem_lib_html += '<option value="'+mem_lib_list[i].trim()+'" '+selected_html+'>'+mem_lib_list[i].trim()+'</option>';
							}
						}
						
						$('#mem_lib').html(mem_lib_html);
					});
					
				}
		, null ).sendRequest();
	}
</script>

