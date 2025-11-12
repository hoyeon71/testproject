package com.ghayoun.chk;

import java.sql.*;
import java.io.*;
import java.util.*;
import java.text.*;
import java.util.concurrent.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.ghayoun.common.util.*;
import com.ghayoun.my.*;
import com.ghayoun.works.domain.*;
import com.ghayoun.works.repository.*;
import com.ghayoun.works.service.JobService;
import com.ibatis.sqlmap.client.*;

import name.fraser.neil.plaintext.diff_match_patch;
import name.fraser.neil.plaintext.diff_match_patch.*;

public class JobApprovalShChk {
	private static final JobApprovalShChk jobApprovalShChk = new JobApprovalShChk();
	protected final Logger logger = LoggerFactory.getLogger(getClass());
	
	private JobApprovalShChk(){
		
	}
	
	public static JobApprovalShChk getInstance(){
		return jobApprovalShChk;
	}
	
	public void chkApprovalSh(){
		
		try{
			Map<String, String> pMap = new HashMap<String, String>();
			
			JobService jobService = (JobService)CommonUtil.getSpringBean("jobService");
			List<JobBean> beanList = jobService.dGetJobApprovalShChkList(pMap);
			
			
			for(int i=0;i<beanList.size();i++){
				pMap.put("job_id", CommonUtil.isNull(beanList.get(i).getJob_id()));
				List<JobBean> _beanList = jobService.dGetJobApprovalShChkList(pMap);
				if(_beanList.size()>0){
					JobBean bean = _beanList.get(0);
					
					String job_id = CommonUtil.isNull(bean.getJob_id());
					String doc_cd = CommonUtil.isNull(bean.getDoc_cd());
					
					String cmd_node = CommonUtil.isNull(bean.getCmd_node());
					String cmd_path = CommonUtil.isNull(bean.getCmd_path());
					String file_nm = CommonUtil.isNull(bean.getCmd()).split(" ")[0];
					
					String sh_content_org = CommonUtil.toCrypDec(bean.getSh_content_org());
					
					//Thread.sleep(100);
					
					this.prcChkApprovalSh(job_id, doc_cd, sh_content_org, cmd_node, cmd_path, file_nm);
				}
			}
			
			logger.info("chkApprovalSh Complete >> "+beanList.size());
			
		}catch(Exception e){
			logger.error("chkApprovalSh Exception] : " + e);
		}
	}
	
	private void prcChkApprovalSh(String job_id, String doc_cd, String sh_org
									, String cmd_node, String cmd_path, String file_nm ) throws Exception{
		
		Connection conn = null;
		PreparedStatement ps = null;
		StringBuffer sql = new StringBuffer();
		try{
			String sh_new = "";
			if(file_nm.startsWith("KM-")) sh_new = CommonUtil.getKMScriptCmd(file_nm);
			else{
				try{
					sh_new = MyExe.getInstance().getWorkout("SH",cmd_node,cmd_path,file_nm);
				}catch(Exception e){}
			}
			conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5());
			conn.setAutoCommit(false);
			if(!"".equals(sh_new)){
				if(!"".equals(sh_org)){
					diff_match_patch dmp = new diff_match_patch();
					LinkedList<Diff> diffs = dmp.diff_main(sh_org,sh_new,true);
					int iDiff = dmp.diff_levenshtein(diffs);
					if(iDiff>0){
						sql.setLength(0);
						sql.append( 	"\n update ws_job_approval_shchk set ");
						sql.append( 	"\n 	udt_date = current_timestamp, compare_diff_yn = 'Y'	");
						sql.append( 	"\n where job_id = '"+job_id+"'	");
						logger.debug(sql.toString());
						ps = conn.prepareStatement(sql.toString());
						ps.executeUpdate();
						ps.close();ps=null;
					
						sql.setLength(0);
						sql.append( 	"\n update ws_job_approval_shchk_n set ");
						sql.append( 	"\n 	sh_content_new = ?	");
						sql.append( 	"\n where job_id = '"+job_id+"'	");
						logger.debug(sql.toString());
						ps = conn.prepareStatement(sql.toString());
						ps.setString(1, CommonUtil.toCrypEnc(sh_new));
						ps.executeUpdate();
					}else{
						sql.setLength(0);
						sql.append( 	"\n update ws_job_approval_shchk set ");
						sql.append( 	"\n 	udt_date = current_timestamp, compare_diff_yn = 'N'	");
						sql.append( 	"\n where job_id = '"+job_id+"'	");
						logger.debug(sql.toString());
						ps = conn.prepareStatement(sql.toString());
						ps.executeUpdate();
						ps.close();ps=null;
						
						sql.setLength(0);
						sql.append( 	"\n update ws_job_approval_shchk_n set ");
						sql.append( 	"\n 	sh_content_new = null	");
						sql.append( 	"\n where job_id = '"+job_id+"'	");
						logger.debug(sql.toString());
						ps = conn.prepareStatement(sql.toString());
						ps.executeUpdate();
					}
					
				}else{
					sql.setLength(0);
					sql.append( 	"\n delete from ws_job_approval_shchk_n ");
					sql.append( 	"\n where job_id = '"+job_id+"'	");
					logger.debug(sql.toString());
					ps = conn.prepareStatement(sql.toString());
					ps.executeUpdate();
					ps.close();ps=null;
					
					sql.setLength(0);
					sql.append( 	"\n delete from ws_job_approval_shchk ");
					sql.append( 	"\n where job_id = '"+job_id+"'	");
					logger.debug(sql.toString());
					ps = conn.prepareStatement(sql.toString());
					ps.executeUpdate();
					ps.close();ps=null;
					
					sql.setLength(0);
					sql.append( "\n insert into ws_job_approval_shchk( ");
					sql.append( "\n job_id, doc_cd, compare_diff_yn, udt_date ");
					sql.append( "\n ,sh_content_org ");
					sql.append( "\n )values( '"+job_id+"','"+doc_cd+"','N',current_timestamp,?) ");
					
					logger.debug(sql.toString());
					ps = conn.prepareStatement(sql.toString());
					ps.setString(1, CommonUtil.toCrypEnc(sh_new));
					ps.executeUpdate();
					ps.close();ps=null;
					
					sql.setLength(0);
					sql.append( "\n insert into ws_job_approval_shchk_n( ");
					sql.append( "\n job_id ");
					sql.append( "\n )values( '"+job_id+"' ) ");
					
					logger.debug(sql.toString());
					ps = conn.prepareStatement(sql.toString());
					ps.executeUpdate();
				}
			}
			
			conn.commit();
		}catch(Exception e){
			try{if(conn!=null) conn.rollback();}catch(Exception ee){}
			throw e;
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
			try{if(conn!=null) conn.close();conn=null;}catch(Exception e){}
		}
		
	}
	
	
}
