package com.ghayoun.quartz;

import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.quartz.Job;
import org.quartz.JobExecutionContext;
import org.quartz.JobExecutionException;
import org.springframework.scheduling.quartz.QuartzJobBean;
// ... (기타 import)

import com.ghayoun.common.util.CommonUtil;
import com.ghayoun.common.util.DbUtil;

import java.io.IOException;
import java.net.HttpURLConnection;
import java.net.InetAddress;
import java.net.URL;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;

public class IsAliveCheckManager extends QuartzJobBean implements Job { // Job 인터페이스 구현

    protected final Log logger = LogFactory.getLog(getClass());
    private static final Lock QLOCK = new ReentrantLock();

    private static final int FAILURE_THRESHOLD = 3;
    private static final Map<String, Integer> failureCounts = new ConcurrentHashMap<>();

    @Override
    protected void executeInternal(JobExecutionContext context) throws JobExecutionException {
    	
    	String HA_YN = CommonUtil.getMessage("HA.YN");
    	
        if ("Y".equals(HA_YN)) {
            try {
                check_Alive();
            } catch (Exception e) {
                logger.error("Error during HA check_Alive execution.", e);
            }
        }
    }

    public void check_Alive() throws Exception {
        logger.info("#IsAliveCheckManager Start (Active-Active with N-Strikes)");
        String[] haIpsArr = CommonUtil.getMessage("HA.URL").split(",");
        String local_ip = InetAddress.getLocalHost().getHostAddress();

        for (String haIpInfo : haIpsArr) {
            String[] haIpParts = haIpInfo.split("\\|");
            if (haIpParts.length < 2) continue; // 파싱 실패 시 건너뛰기

            String targetUrlStr = "http://" + haIpParts[0].trim();
            String targetHostName = haIpParts[1].trim();

            if (targetUrlStr.contains(local_ip)) continue;

            HttpURLConnection conn = null;
            try {
                URL url = new URL(targetUrlStr);
                conn = (HttpURLConnection) url.openConnection();
                conn.setRequestMethod("GET");
                conn.setConnectTimeout(4000);
                conn.setReadTimeout(4000);

                int responseCode = conn.getResponseCode();
//                logger.info("Health Check -> Peer: {} ({}) | Response Code: {}", targetHostName, url, responseCode);

                if (responseCode == 200) {
                    if (failureCounts.remove(targetHostName) != null) {
//                        logger.info("Peer [{}] has recovered. Resetting failure count.", targetHostName);
                    }
                } else {
                    handleFailure(targetHostName);
                }
            } catch (IOException e) {
//                logger.warn("Health check connection failed for peer [{}].", targetHostName);
                handleFailure(targetHostName);
            } finally {
                if (conn != null) conn.disconnect();
            }
        }
        logger.info("#IsAliveCheckManager End");
    }

    private void handleFailure(String failedHostName) {
        // 1. DB에서 현재 매니저 호스트 정보를 먼저 조회합니다.
        String curHost = CommonUtil.getCustomCodeSV("Q_HOST");

        // 2. 장애가 발생한 호스트가 현재 매니저가 아니라면,
        //    Failover 대상이 아니므로 경고 로그만 남기고 로직을 즉시 종료합니다.
        //    이 부분이 카운트가 무한정 증가하는 것을 막는 핵심입니다.
        if (!curHost.equals(failedHostName)) {
            logger.warn(String.format("Peer [%s] is down, but it is not the current manager ([%s]). No action required.", failedHostName, curHost));
            failureCounts.remove(failedHostName); // 불필요하게 쌓일 수 있는 카운트도 제거
            return;
        }

        // --- 이 아래 로직은 장애가 발생한 호스트가 '현재 매니저'일 경우에만 실행됩니다. ---

        // 3. 실패 카운트를 1 증가시킵니다.
        int newFailures = failureCounts.getOrDefault(failedHostName, 0) + 1;
        failureCounts.put(failedHostName, newFailures);

        String logMessage = String.format("CRITICAL: Current Manager [%s] failure detected. Count: %d/%d", failedHostName, newFailures, FAILURE_THRESHOLD);
        logger.warn(logMessage);

        // 4. 실패 카운트가 임계값에 도달하면 Failover를 시작합니다.
        if (newFailures >= FAILURE_THRESHOLD) {
            logger.error("Initiating failover for manager [" + failedHostName + "]");
            try {
                this.prcChangeManager(failedHostName);

                // Failover 성공 후, 실패 카운트를 초기화합니다.
                failureCounts.remove(failedHostName);
                logger.info("Failure count for [" + failedHostName + "] has been reset after failover.");

            } catch (Exception e) {
                logger.error("Failed to execute prcChangeManager for host: " + failedHostName, e);
            }
        }
    }

    private void prcChangeManager(String failedHostname) throws Exception {
        QLOCK.lock(); // [개선 3] 경합 상태 방지를 위한 Lock 시작
        try {
            logger.info("prcChangeManager initiated for failed host: " + failedHostname);
            String[] haHostArr = CommonUtil.getMessage("HA.URL").split(",");
            String newManagerHost = null;
            
            // 현재 살아있는 다른 호스트를 새 매니저로 찾음
            InetAddress local = InetAddress.getLocalHost();
		    String myHostname = local.getHostName();

            for (String hostInfo : haHostArr) {
                String[] hostParts = hostInfo.split("\\|");
                if (hostParts.length > 1 && !hostParts[1].trim().equals(failedHostname)) {
                    // 자기 자신을 새 매니저로 지정
                    newManagerHost = myHostname;
                    break;
                }
            }
            
            if (newManagerHost == null) {
                logger.error("No available host to switch to. Manager change aborted.");
                return;
            }

            // [개선 4] Try-with-resources 및 [개선 1] PreparedStatement 사용
            String updateSql = "UPDATE ws_custom_code SET c_etc_1 = ? WHERE c_cd = 'Q_HOST'";
            
            
//            String logSql = "INSERT INTO WS_HA_LOG (ins_date, changed_manager) VALUES (SYSDATE, ?)";
            String logSql = "INSERT INTO \"WS_HA_LOG\" (\"ins_date\", \"changed_manager\") VALUES (SYSDATE, ?)";
            
//			sql.setLength(0);
//			sql.append("\nINSERT INTO \"WS_HA_LOG\" (\"ins_date\",\"changed_manager\") ")
//			   .append("VALUES (SYSDATE, '")
//			   .append(HaHosts[1])
//			   .append("')");
            
            try (Connection conn = DbUtil.getConnection(CommonUtil.getDataSourceWorksJndi5())) {
                conn.setAutoCommit(false);

                try (PreparedStatement psUpdate = conn.prepareStatement(updateSql)) {
                    psUpdate.setString(1, newManagerHost);
                    psUpdate.executeUpdate();
                    logger.info("Manager host updated to: " + newManagerHost);
                }

                try (PreparedStatement psLog = conn.prepareStatement(logSql)) {
                    psLog.setString(1, newManagerHost);
                    psLog.executeUpdate();
                    logger.info("Manager change logged for: " + newManagerHost);
                }
                
                conn.commit();
            } catch (Exception e) {
                // 롤백은 DB Connection Pool에서 처리하거나 명시적으로 호출할 수 있음
                logger.error("DB operation failed during manager change.", e);
                throw e; // 예외를 다시 던져서 상위에서 처리하도록 함
            }

        } finally {
            QLOCK.unlock(); // [개선 3] Lock 해제
        }
    }

}