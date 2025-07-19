package lk.thidas.app.ejb;

import jakarta.ejb.EJB;
import jakarta.ejb.Schedule;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.thidas.app.core.model.ReportLog;
import lk.thidas.app.core.model.ReportStatus;
import lk.thidas.app.core.service.SchedulerTransactionService;
import lk.thidas.app.core.service.TimerService;

import java.time.LocalDateTime;
import java.util.logging.Logger;

@Stateless
public class TimerSessionBean implements TimerService {

    Logger logger = Logger.getLogger(TimerSessionBean.class.getName());

    @PersistenceContext
    private EntityManager em;

    @EJB
    private SchedulerTransactionService schedulerTransactionService;

    @Override
    @Schedule(hour = "0", minute = "0", second = "0", persistent = true)
    public void calculateDailySchedulesCount() {

        Long count = schedulerTransactionService.getTodayScheduledTransactionsCount();
        logger.info("Scheduled transactions count: " + count);

        String reportMessage = "Scheduled transactions count: " + count;

        ReportLog reportLog = new ReportLog();
        reportLog.setReportType("SCHEDULED_TRANSACTIONS_REPORT");
        reportLog.setGeneratedBy("TimerServiceBean:calculateDailySchedulesCount()");
        reportLog.setGeneratedAt(LocalDateTime.now());
        reportLog.setRecordCount(count.intValue());
        reportLog.setReportMessage(reportMessage);
        reportLog.setReportStatus(ReportStatus.SUCCESS);
        em.persist(reportLog);
        logger.info("Scheduled transactions report logged successfully");
    }

    @Override
    @Schedule(hour = "0", minute = "0", second = "0", persistent = true)
    public void calculateDailyTransactionCount() {
        LocalDateTime yesterday = LocalDateTime.now().minusDays(1);
        Long count = em.createNamedQuery("Transaction.countTodayTransactions", Long.class)
                .setParameter("transactionDate", yesterday)
                .getSingleResult();
        logger.info("Transactions count: " + count);

        String reportMessage = "Transactions count: " + count;

        ReportLog reportLog = new ReportLog();
        reportLog.setReportType("TRANSACTIONS_REPORT");
        reportLog.setGeneratedBy("TimerServiceBean:calculateDailyTransactionCount()");
        reportLog.setGeneratedAt(LocalDateTime.now());
        reportLog.setRecordCount(count.intValue());
        reportLog.setReportMessage(reportMessage);
        reportLog.setReportStatus(lk.thidas.app.core.model.ReportStatus.SUCCESS);
        em.persist(reportLog);
        logger.info("Transactions report logged successfully");
    }
}
