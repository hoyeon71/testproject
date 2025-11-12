<%@page import="org.apache.log4j.Logger"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,java.util.*,java.io.*,java.text.*,java.net.*" %>
<%@ page import="javax.servlet.http.HttpServletRequest" %>
<%@ page import="javax.servlet.http.HttpServletResponse" %>
<%@ page import="javax.servlet.jsp.*" %>
<%@ page import="com.google.gson.*" %>
<%@ page import="net.sf.json.*" %>
<%@ page import="com.ghayoun.common.util.*" %>
<%@ page import="com.ghayoun.works.domain.*" %>
<%@ page import="com.ghayoun.works.service.*" %>
<%@ page import="com.ghayoun.mina.*" %>
<%@ page import="com.ghayoun.ctm.*" %>
<%@ page import="com.ghayoun.ctm.bean.*" %>
<%@ page import="com.ghayoun.my.*" %>

<%
	/* Logger logger = Logger.getLogger(this.getClass());

	org.apache.commons.httpclient.HttpClient hc = new org.apache.commons.httpclient.HttpClient();
	org.apache.commons.httpclient.methods.PostMethod pm = null;

	try{
		
		String url = "http://172.23.1.61:12555";
		
		pm = new org.apache.commons.httpclient.methods.PostMethod(url);
		
		pm.setRequestHeader("Content-Type", "application/x-www-form-urlencoded;charset=UTF-8");
		
		pm.addParameter("CMD", 					"ALERT");
		pm.addParameter("Action", 				"ALERT");
		pm.addParameter("SystemName", 			"EZRA");
		pm.addParameter("SystemName_Encode", 	"UTF-8");
		pm.addParameter("RecvID", 				"s1213188");
		pm.addParameter("Subject", 				"[EARA 시스템 경고] 확인 및 조치 바랍니다");
		pm.addParameter("Subject_Encode", 		"UTF-8");
		pm.addParameter("Contents", 			"[P][EzRA] 작업에러\n- 작업ID : agentless\n- 기준일(Run) : 20200107(1)\n- 작업명 : AGENTLESS_1");
		pm.addParameter("Contents_Encode", 		"UTF-8");
		
		int ret_code = hc.executeMethod(pm);
		
		logger.info("ret_code : " + ret_code);
		
		if(ret_code==org.apache.commons.httpclient.HttpStatus.SC_OK){
			
			out.println("메신저 발송 성공");
			
		}else{
			throw new Exception("msg("+url+") error(code:"+ret_code+").");
		}
		
	}catch(Exception e){
		throw e;
	}finally{
		if(pm!=null) pm.releaseConnection();
	} */
	
	Connection conn = null;
	PreparedStatement ps = null;
	try{
		/*
		SELECT * FROM EAIIF.EAI_RAUSMU_DD1_E0003
		
		EAI_DATA_OCCR_DT		CHARACTER VARYING(8) NOT NULL	
			,EAI_DATA_SRNO			NUMERIC(9) NOT NULL	
			,EAI_DATA_OCCR_TCD		CHARACTER(1) NOT NULL	
			,EAI_DATA_OCCR_DTTM		CHARACTER VARYING(17) NOT NULL	
			,EAI_DATA_PRC_SCD		CHARACTER(1) NOT NULL
			,EAI_PROC_PRC_DTTM		CHARACTER VARYING(17)
			,EAI_PROC_TCD			CHARACTER(3)
			
			,OCCR_DT				CHARACTER VARYING(8) NOT NULL
			,OCCR_SEQ				CHARACTER VARYING(10) NOT NULL 					-- 'S' or 'L' or 'M' or 'K' + 9자리 순번
			,LETR_MSG_CD			CHARACTER(5) NOT NULL 							-- 업무코드 5자리 필수
			,LETR_MSG_SRNO			NUMERIC(9) NOT NULL	 							-- 업무 상세 일련번호
			,CS_NO					CHARACTER(8) DEFAULT '416' NOT NULL 			-- 고객번호
			,ACNO					CHARACTER VARYING(12) DEFAULT '416' NOT NULL 	-- 전화(수신)번호와 약정 맺은 계좌번호
			,PGM_ID					CHARACTER VARYING(100) NOT NULL 				-- 프로그램 아이디
			,EMP_NO					CHARACTER VARYING(10) NOT NULL 					-- 사원 번호
			,MT_REFKEY				CHARACTER VARYING(20)  							-- 메시지사용 정산코드
			,PRIORITY				CHARACTER VARYING(2) DEFAULT 'S' NOT NULL 		-- VF-Very Fast, F-Fast, S-Slow
			,DATE_CLIENT_REQ		TIMESTAMP	DEFAULT to_date('19700101000000','YYYYMMDDHH24MISS')	NOT NULL 		-- 전송 예약 시간,클라이언트의 전송 요청 시간
			,SUBJECT				CHARACTER VARYING(40) DEFAULT '[미래에셋대우 알림]' NOT NULL	-- 실패시 LMS 전환용 제목
			,CONTENT				CHARACTER VARYING(255) NOT NULL 				-- 메시지 내용(영문 or 한글 1000자로 제한)
			,ENCR_YN				CHARACTER(1) DEFAULT 'Y' NOT NULL 				-- 'Y' or 'N' 수발신번호 암호화 여부
			,CALLBACK				CHARACTER VARYING(50) NOT NULL 					-- 공백없이 *,#,번호 만 가능
			,MSG_TYPE				NUMERIC(11)	DEFAULT 1008 						-- 1008-알림톡, 1009-친구톡
			,RECIPIENT_NUM			CHARACTER VARYING(50) NOT NULL 					-- 수신자 전화 번호(수신번호)
			,FAILBACK_YN			CHARACTER VARYING(1) DEFAULT 'Y' 				-- 발송 실패 시 MT 발송 전환 여부
			,SENDER_KEY				CHARACTER VARYING(40) NOT NULL 					-- 카카오톡 알림톡 발신 프로필 키

			insert into EAIIF.EAI_RAUSMU_DD1_E0003 (
				    EAI_DATA_OCCR_DT,EAI_DATA_SRNO
					,EAI_DATA_OCCR_TCD,EAI_DATA_OCCR_DTTM,EAI_DATA_PRC_SCD
					
				    ,occr_dt, occr_seq
				    , letr_msg_cd, letr_msg_srno
				    , pgm_id, emp_no, date_client_req
				    , subject, content
				    , callback, recipient_num,ENCR_YN,SENDER_KEY
				)values(
				    TO_CHAR(sysdate,'YYYYMMDD'),(select nvl(max(EAI_DATA_SRNO),0)+1 from EAIIF.EAI_RAUSMU_DD1_E0003)
				    ,'I',TO_CHAR(SYSTIMESTAMP,'YYYYMMDDHH24MISSFF3'),'N'
				    
				    ,TO_CHAR(sysdate,'YYYYMMDD'), (select 'K'||lpad(cast(nvl(replace(max(occr_seq),'K',''),'0') as numeric)+1,9,'0') from EAIIF.EAI_RAUSMU_DD1_E0003)
				    , 'ZZ001', 8
				    , 'ZZPGM001', 'S1213189', sysdate
				    ,'[미래에셋대우 알림]','[시스템 경고] 확인 및 조치 바랍니다 :  #{문자테스트입니다.'||chr(13)||chr(10)||'sldfjlskdjf} '
				    , '22223333', '01027592290','N','0d4c8bf75ec4ca11bfa073712602b68a9dc9ee81'
				);
		*/
		
		String user_id = "s1213188";
		String user_hp = "01031602836";
		String msg = "TEST발송";
		StringBuffer sql = new StringBuffer();
		
		conn = DbUtil.getConnection(CommonUtil.getDataSourceWorks());
		
		//dept
		sql.setLength(0);
		sql.append( "\n insert into EAIIF.EAI_RAUSMU_DD1_E0003 (  ");
		sql.append( "\n 	EAI_DATA_OCCR_DT,EAI_DATA_SRNO ");
		sql.append( "\n 	,EAI_DATA_OCCR_TCD,EAI_DATA_OCCR_DTTM,EAI_DATA_PRC_SCD ");
		sql.append( "\n 	,occr_dt, occr_seq ");
		sql.append( "\n 	,letr_msg_cd, letr_msg_srno ");
		sql.append( "\n 	,pgm_id, emp_no, date_client_req ");
		sql.append( "\n 	,subject, content ");
		sql.append( "\n 	,callback, recipient_num,ENCR_YN,SENDER_KEY ");
		sql.append( "\n )values( ");
		sql.append( "\n 	TO_CHAR(sysdate,'YYYYMMDD'),(select nvl(max(EAI_DATA_SRNO),0)+1 from EAIIF.EAI_RAUSMU_DD1_E0003) ");
		sql.append( "\n 	,'I',TO_CHAR(SYSTIMESTAMP,'YYYYMMDDHH24MISSFF3'),'N' ");
		sql.append( "\n 	,TO_CHAR(sysdate,'YYYYMMDD'), (select 'K'||lpad(cast(nvl(replace(max(occr_seq),'K',''),'0') as numeric)+1,9,'0') from EAIIF.EAI_RAUSMU_DD1_E0003) ");
		sql.append( "\n 	,'ZZ001', 8 ");
		sql.append( "\n 	,'ZZPGM001', '"+user_id+"', sysdate ");
		sql.append( "\n 	,'[미래에셋대우 알림]',? ");
		sql.append( "\n 	, '22223333', '"+user_hp+"','N','0d4c8bf75ec4ca11bfa073712602b68a9dc9ee81' ");
		sql.append( "\n ) ");
		
		ps = conn.prepareStatement(sql.toString());
		ps.setString(1,"[결재요청] 결재문서 확인바랍니다. :  #{"+msg+"}");
		ps.executeUpdate();
		
	}catch(Exception e){
		throw e;
	}finally{
		try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
		try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
	}
%>

