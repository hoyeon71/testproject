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
 * 만기예정 파일 메신저로 알림 : 삭제 1일전
 */
public class BatchExpiringFileNoticeProc extends QuartzJobBean implements StatefulJob{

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
		
		logger.debug("#BatchExpiringFileNoticeProc Start");
		if(QLOCK.tryLock()){
			
			Map<String, Object> map = new HashMap<String, Object>();
			AttachService attachService = (AttachService)getSpringBean("attachService");
			
			try{
				attachService.getExpiringList(map);   
			}catch(Exception e){
				e.printStackTrace();
			}finally{
				QLOCK.unlock();
			}
		}
		logger.debug("#BatchExpiringFileNoticeProc End");
	}
	
}
