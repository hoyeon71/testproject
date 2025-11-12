package com.ghayoun.quartz;

import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.quartz.JobExecutionContext;
import org.quartz.JobExecutionException;
import org.quartz.StatefulJob;
import org.springframework.scheduling.quartz.QuartzJobBean;
import org.springframework.web.context.ContextLoader;
import org.springframework.web.context.WebApplicationContext;
import com.ghayoun.works.service.AttachService;

/*
 * 원본파일 삭제
 */
public class BatchExpiringFileDelProc extends QuartzJobBean implements StatefulJob{

	protected final Log logger = LogFactory.getLog(getClass());
	private static final Lock QLOCK = new ReentrantLock();

	public static WebApplicationContext getWebApplicationContext(){
		return ContextLoader.getCurrentWebApplicationContext();
	}
	public static String getWebRootPath() {    
		String file_path = getWebApplicationContext().getServletContext().getRealPath("/").replaceAll("\\\\", "/");
		return file_path.substring(0,file_path.length()-1);
	}
	public static Object getSpringBean(String beanName) {
		return getWebApplicationContext().getBean(beanName);
	}
	
	@Override
	protected void executeInternal(JobExecutionContext arg0) throws JobExecutionException {
		
		logger.info("#BatchExpiringFileDelProc Start");
		if(QLOCK.tryLock()){
			
			Map<String, Object> map = new HashMap<String, Object>();
			AttachService attachService = (AttachService)getSpringBean("attachService");
			
			try{
				attachService.setExpiringFileDel(map);
			}catch(Exception e){
				e.getMessage();
			}finally{
				QLOCK.unlock();
			}
		}
		logger.info("#BatchExpiringFileDelProc End");
	}
	
	
}
