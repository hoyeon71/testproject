package com.ghayoun.works.repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.*;
import java.io.*;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.jdbc.datasource.DataSourceUtils;
import org.springframework.orm.ibatis.support.SqlMapClientDaoSupport;

import com.ghayoun.works.domain.*;
import com.ghayoun.common.util.*;
import com.ghayoun.mina.ActJobWorks;
import com.ghayoun.my.MyInfo;
import com.ibatis.sqlmap.engine.transaction.TransactionManager;

public class WorksPrcDaoImpl extends SqlMapClientDaoSupport implements WorksPrcDao {

    protected final Logger logger = LoggerFactory.getLogger(getClass());
	
    public Map dPrcUser(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spUserPrc",map);
		return map;
	}
    
    public Map dPrcDept(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spDeptPrc",map);
		return map;
	}
    
    public Map dPrcGroup(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spGroupPrc",map);
		return map;
	}
    
    public Map dPrcDuty(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spDutyPrc",map);
		return map;
	}

    public Map dPrcUserMsgPrc(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spUserMsgPrc",map);
		return map;
	}

    public Map dPrcCustomCode(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spCustomCodePrc",map);
		return map;
	}

    public Map dPrcCalDate(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spCalDatePrc",map);
		return map;
	}
    

    public Map dPrcMBoardCodeM(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spMBoardCodeMPrc",map);
		return map;
	}
    
    public Map dPrcMBoardCodeB(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spMBoardCodeBPrc",map);
		return map;
	}
    
    public Map dPrcMBoardFile(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spMBoardFilePrc",map);
		return map;
	}
    
    public Map dPrcMBoard(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spMBoardPrc",map);
		if( ( "ins".equals(map.get("flag")) || "udt".equals(map.get("flag")) ) && "1".equals(map.get("r_code")) ){
			this.prcTextBoard(map);
		}
		return map;
	}
		
	 public Map dPrcTopMenu(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spTopMenuPrc",map);
		return map;
	}
	    
    public Map dPrcSubMenu(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spSubMenuPrc",map);
		return map;
	}
    
    public Map dPrcSystemMenu(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spSystemMenuPrc",map);
		return map;
	}
    
    public Map dPrcWorkMenu(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spWorkMenuPrc",map);
		return map;
	}

    public Map dPrcApprovalLineConf(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spApprovalLineConfPrc",map);
		return map;
	}
    public Map dPrcApprovalLineConfUser(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spApprovalLineConfUserPrc",map);
		return map;
	}
    
    public Map dPrcDoc(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spDocPrc",map);
		return map;
	}

    public Map dPrcDocApproval(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spDocApprovalPrc",map);
		return map;
	}
    
    public Map dPrcMetaDb(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spMetaDbPrc",map);
		return map;
	}
    
    public Map dPrcDefJob(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spDefJobPrc",map);
		return map;
    }
    
    public Map dPrcDefJobLk(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spDefJobLkPrc",map);
		return map;
    }

    public Map dPrcActJob(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spActJobPrc",map);
		return map;
    }
    
    public Map dPrcActJobLk(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spActJobLkPrc",map);
		return map;
    }
    
    public Map dPrcDefJobOrder(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spDefJobOrderPrc",map);
		return map;
    }
    
    public Map dPrcDefJobUdtUser(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spDefJobUdtUserPrc",map);
		return map;
    }
    public Map dPrcDefJobUdtUserCtm(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spDefJobUdtUserCtmPrc",map);
		return map;
    }

    public Map dPrcActJobAct(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spActJobActPrc",map);
    	
    	if("Y".equals(CommonUtil.getMessage("JOB.CTM_COND_YN")) 
    			&& "job_fok".equals(map.get("flag")) && "1".equals(map.get("r_out")) ){
    		ActJobWorks.getInstance().actJobCtmAddCond(CommonUtil.isNull(map.get("order_ymd")), CommonUtil.isNull(map.get("job_id")));
    	}
    	
		return map;
    }
    
    public Map dPrcActJobAlarm(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spActJobAlarmPrc",map);
		return map;
    }

    public Map dPrcActJobAlarmCtm(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spActJobAlarmCtmPrc",map);
		return map;
    }


    public Map dPrcChkNodeItem(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spChkNodeItemPrc",map);
		return map;
    }
    

    public Map dPrcPlanDefLk(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spPlanDefLkPrc",map);
		return map;
    }

    public Map dPrcPlanAct(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spPlanActPrc",map);
		return map;
    }

    public Map dPrcKMScript(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spKMScriptPrc",map);
    	if( ( "ins".equals(map.get("flag")) || "udt".equals(map.get("flag")) ) && "1".equals(map.get("r_code")) ){
			this.prcTextKm(map);
		}
    	
		return map;
    }

    public Map dPrcKMScriptBv(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spKMScriptBvPrc",map);
		return map;
    }

    public Map dPrcDrFlow(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spDrFlowPrc",map);
		return map;
    }

    public Map dPrcJobMemo(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spJobMemoPrc",map);
		return map;
    }

    public Map dPrcJobMemoCtm(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spJobMemoCtmPrc",map);
		return map;
    }

    public Map dPrcSshOwner(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spSshOwnerPrc",map);
		return map;
    }
    
    public Map dPrcGroupServerList(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spSshOwnerPrc",map);
		return map;
    }
    
    //prc text
    
	private void prcTextBoard(Map m) {
		PreparedStatement ps = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			String b_cd = CommonUtil.isNull(m.get("b_cd"));
			if("ins".equals(m.get("flag")))  b_cd = CommonUtil.isNull(m.get("r_out"));
			
			sql.setLength(0);
			sql.append( "\n update ws_mboard set b_content = ? ");
			sql.append( "\n where 1=1 ");
			sql.append( "\n and b_cd='"+b_cd+"' ");
			
			logger.debug(sql.toString());
			ps = DataSourceUtils.getConnection(getSqlMapClient().getDataSource()).prepareStatement(sql.toString());
			ps.setString(1, CommonUtil.isNull(m.get("b_content")) );
			int cnt = ps.executeUpdate();
			
			if(cnt<1) throw new Exception("update("+b_cd+") count is 0");
			
		}catch(Exception e){
			m.put("r_code","-1");
			m.put("r_msgcode","ERROR.01");
			m.put("r_msg",e.getMessage());
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
		}
		
	}
	
	private void prcTextKm(Map m) {
		PreparedStatement ps = null;
		
		StringBuffer sql = new StringBuffer();
		try{
			String sc_id = CommonUtil.isNull(m.get("sc_id"));
			
			sql.setLength(0);
			sql.append( "\n update ws_km_script set sc_content = ? ");
			sql.append( "\n where 1=1 ");
			sql.append( "\n and sc_id='"+sc_id+"' ");
			
			logger.debug(sql.toString());
			ps = DataSourceUtils.getConnection(getSqlMapClient().getDataSource()).prepareStatement(sql.toString());
			ps.setString(1, CommonUtil.isNull(m.get("sc_content")) );
			int cnt = ps.executeUpdate();
			
			if(cnt<1) throw new Exception("update("+sc_id+") count is 0");
			
		}catch(Exception e){
			m.put("r_code","-1");
			m.put("r_msgcode","ERROR.01");
			m.put("r_msg",e.getMessage());
		}finally{
			try{if(ps!=null) ps.close();ps=null;}catch(Exception e){}
		}
		
	}

	public Map dPrcCtmJobInfoVerDoc(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spCtmJobInfoVerDocPrc",map);
		return map;
    }
	
	public Map dPrcCtmJobDef(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spCtmJobDefPrc",map);
		return map;
    }
	
	public Map dPrcCtmJobDefCondI(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spCtmJobDefCondIPrc",map);
		return map;
    }
	
	public Map dPrcCtmJobDefCondO(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spCtmJobDefCondOPrc",map);
		return map;
    }
	
	public Map dPrcCtmJobDefSetVar(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spCtmJobDefSetVarPrc",map);
		return map;
    }
	
	public Map dPrcCtmJobDefShout(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spCtmJobDefShoutPrc",map);
		return map;
    }
	
	public Map dPrcCtmJobDefResQ(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spCtmJobDefResQPrc",map);
		return map;
    }
	
	public Map dPrcCtmJobDefOnDo(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spCtmJobDefOnDoPrc",map);
		return map;
    }
	
	public Map dPrcCtmJobInfoVer(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spCtmJobInfoVerPrc",map);
		return map;
    }
	
	public Map dPrcCtmDocUdt(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spCtmDocUdtPrc",map);
		return map;
    }
	
	public Map dPrcCtmDocUdtCondI(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spCtmDocUdtCondIPrc",map);
		return map;
    }
	
	public Map dPrcCtmDocUdtSetVar(Map map){
    	getSqlMapClientTemplate().queryForObject("WORKS_PRC.spCtmDocUdtSetVarPrc",map);
		return map;
    }
	
	public Map dPrcAgent(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spAgentPrc",map);
		return map;
	}
	
	public Map dPrcAgentPreview(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spAgentPreviewPrc",map);
		return map;
	}
	
	public Map dPrcAgInfoPreview(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spAgentPreviewPrc",map);
		return map;
	}
	
	public Map dPrcDirCommon(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spDirCommonPrc",map);
		return map;
	}

	@Override
	public Map dPrcLog(Map map) {
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spLogPrc",map);
		return map;
	}
	
	public Map dPrcExDefJobOrderResult(Map map){
		getSqlMapClientTemplate().queryForObject("WORKS_PRC.spExDefJobOrderResultPrc",map);
		return map;
	}
}


