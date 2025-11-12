package com.ghayoun.works.repository;

import java.util.*;
import java.io.*;

import javax.servlet.http.HttpServletRequest;

import com.ghayoun.works.domain.*;

public interface WorksPrcDao {
	
	public Map dPrcUser(Map map);
	
	public Map dPrcDept(Map map);
	
	public Map dPrcGroup(Map map);
    
	public Map dPrcDuty(Map map);
    
	public Map dPrcUserMsgPrc(Map map);
	
	public Map dPrcCustomCode(Map map);

	public Map dPrcCalDate(Map map);
	
    public Map dPrcMBoardCodeM(Map map);
    
    public Map dPrcMBoardCodeB(Map map);
    
    public Map dPrcMBoardFile(Map map);
    
    public Map dPrcMBoard(Map map);
    
    public Map dPrcApprovalLineConf(Map map);
    public Map dPrcApprovalLineConfUser(Map map);
    
    public Map dPrcDoc(Map map);

    public Map dPrcDocApproval(Map map);
    
    public Map dPrcMetaDb(Map map);
    
    public Map dPrcDefJob(Map map);
    
    public Map dPrcDefJobLk(Map map);
    
    public Map dPrcActJob(Map map);
    
    public Map dPrcActJobLk(Map map);
    
    public Map dPrcDefJobOrder(Map map);
    
    public Map dPrcDefJobUdtUser(Map map);
    public Map dPrcDefJobUdtUserCtm(Map map);
    
    public Map dPrcActJobAct(Map map);
    
    public Map dPrcActJobAlarm(Map map);
    public Map dPrcActJobAlarmCtm(Map map);
    
    public Map dPrcChkNodeItem(Map map);
    
    public Map dPrcPlanDefLk(Map map);
    
    public Map dPrcPlanAct(Map map);
    
    public Map dPrcKMScript(Map map);
    
    public Map dPrcKMScriptBv(Map map);
    
    public Map dPrcDrFlow(Map map);
    
    public Map dPrcJobMemo(Map map);
    public Map dPrcJobMemoCtm(Map map);
    
    public Map dPrcSshOwner(Map map);

    public Map dPrcCtmJobInfoVerDoc(Map map);
    
	public Map dPrcCtmJobDef(Map map);
	
	public Map dPrcCtmJobDefCondI(Map map);
	
	public Map dPrcCtmJobDefCondO(Map map);
	
	public Map dPrcCtmJobDefSetVar(Map map);
	
	public Map dPrcCtmJobDefShout(Map map);
	
	public Map dPrcCtmJobDefResQ(Map map);
	
	public Map dPrcCtmJobDefOnDo(Map map);
	
	public Map dPrcCtmJobInfoVer(Map map);
	
	public Map dPrcCtmDocUdt(Map map);
	
	public Map dPrcCtmDocUdtCondI(Map map);
	
	public Map dPrcCtmDocUdtSetVar(Map map);
	
	public Map dPrcAgent(Map map);
	
	public Map dPrcAgentPreview(Map map);
	
	public Map dPrcAgInfoPreview(Map map);
	
	public Map dPrcTopMenu(Map map);
	    
    public Map dPrcSubMenu(Map map);

    public Map dPrcSystemMenu(Map map);
    
    public Map dPrcWorkMenu(Map map);
    
    public Map dPrcDirCommon(Map Map);
    
    public Map dPrcLog(Map map); //22.07.06 send log
    
    public Map dPrcExDefJobOrderResult(Map Map);
	
}
    
    