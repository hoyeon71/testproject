/*
 *  Sftp Progress
 */

package com.ghayoun.common.util;
import java.util.Map;
import javax.sql.DataSource;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.context.ContextLoader;
import org.springframework.web.context.WebApplicationContext;
import com.chilkatsoft.CkSFtpProgress;
import com.chilkatsoft.CkTask;

public class MySftpProgress extends CkSFtpProgress{
	
	Logger logger = LoggerFactory.getLogger(this.getClass());
	
	public static WebApplicationContext getWebApplicationContext(){
		return ContextLoader.getCurrentWebApplicationContext();
	}
	public static Object getSpringBean(String beanName) {
		return getWebApplicationContext().getBean(beanName);
	}
	
//	public static SecurityDataSourceWorks getDataSourceWorksJndi() {
//		
//		SecurityDataSourceWorks ds = (SecurityDataSourceWorks)getSpringBean("dataSource_works");
//		
//		return ds;
//	}
	
	public static DataSource getDataSourceWorksJndi5() {
		final org.springframework.jdbc.datasource.lookup.JndiDataSourceLookup dslp = new org.springframework.jdbc.datasource.lookup.JndiDataSourceLookup();
		
		String jndi = CommonUtil.getMessage(CommonUtil.getMessage("host.prop." + CommonUtil.getMessage("init.host")) + ".jdbc.works.jndiName");
		dslp.setResourceRef(true);
		javax.sql.DataSource ds = dslp.getDataSource(jndi);
		
		return ds;
	}
	
	public int percent = 0;
	public long file_size = 0;
	public String target = "";
	public Map<String, Object> map;
	
	public boolean AborCheck(){
		
		return false;
	}
	@Override
	public boolean PercentDone(int pctDone){
		
		percent = pctDone;
		
		return false;
	}
	
	@Override
	public void ProgressInfo(String name, String value){
		
		
	}
	@Override
	public void TaskCompleted(CkTask task){
		
	}
	@Override
	public void UploadRate(long filesize, long param2){
		double bytes = filesize;
		double kilobytes = 0;
		kilobytes = (bytes / 1024);
		String size = Math.ceil(kilobytes)+"Kb";
	  
		System.out.println(percent+"%--"+size);
	}
	@Override
	public void DownloadRate(long filesize, long param2){
		double bytes = filesize;
		double kilobytes = 0;
		kilobytes = (bytes / 1024);
		String size = Math.ceil(kilobytes)+"Kb";
	    file_size = filesize;
		System.out.println(percent+"%--"+size);
	}	
	
	public String getTarget() {
		return target;
	}
	public void setTarget(String target) {
		this.target = target;
	}
	public Map<String, Object> getMap() {
		return map;
	}
	public void setMap(Map<String, Object> map) {
		this.map = map;
	}	
}
