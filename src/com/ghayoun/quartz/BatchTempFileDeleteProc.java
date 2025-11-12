package com.ghayoun.quartz;

import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.quartz.JobExecutionContext;
import org.quartz.JobExecutionException;
import org.quartz.StatefulJob;
import org.springframework.scheduling.quartz.QuartzJobBean;
import com.ghayoun.common.config.Config;
import com.ghayoun.common.util.FileHandler;

/*
 * 임시파일 삭제 처리 : Temp 밑 파일 및 디렉토리 삭제
 */
public class BatchTempFileDeleteProc extends QuartzJobBean implements StatefulJob{
	
	protected final Log logger = LogFactory.getLog(getClass());
	private static final Lock QLOCK = new ReentrantLock();
	
	@Override
	protected void executeInternal(JobExecutionContext arg0) throws JobExecutionException {
		
		logger.debug("#BatchTempFileDeleteProc Start");
		if(QLOCK.tryLock()){
			
			try{
				String file_path = Config.getString("file.upload.dir");
				
				boolean flag = FileHandler.dirAllDelete(file_path+"/Temp", "N");
				logger.debug("flag=========>"+flag);
			}catch(Exception e){
				logger.debug("#BatchTempFileDeleteProc Error~~~~~~~~");
			}finally{
				QLOCK.unlock();
			}
		}
		logger.debug("#BatchTempFileDeleteProc End");
	}
	
}
