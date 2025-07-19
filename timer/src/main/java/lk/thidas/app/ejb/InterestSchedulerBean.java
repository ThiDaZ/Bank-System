package lk.thidas.app.ejb;

import jakarta.ejb.EJB;
import jakarta.ejb.Schedule;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.thidas.app.core.model.Account;
import lk.thidas.app.core.model.InterestType;
import lk.thidas.app.core.model.ReportLog;
import lk.thidas.app.core.model.ReportStatus;
import lk.thidas.app.core.service.AccountService;
import lk.thidas.app.core.service.InterestSchedulerService;
import lk.thidas.app.core.service.TransactionService;

import java.time.LocalDateTime;
import java.util.List;
import java.util.logging.Logger;

@Stateless
public class InterestSchedulerBean implements InterestSchedulerService {

    private static final Logger logger = Logger.getLogger(InterestSchedulerBean.class.getName());

    @PersistenceContext
    private EntityManager em;

    @EJB
    private AccountService accountService;

    @EJB
    private TransactionService transactionService;

    @Override
    @Schedule(hour = "0", minute = "0", second = "0", persistent = true)
    public void calculateDailyInterest() {
        List<Account> accountList = accountService.getAllAccount();
        logger.info("Calculating interest for " + accountList.size() + " accounts");

        int successCount = 0;
        double totalInterestAmount = 0.0;
        for (Account account : accountList) {
            try {
                double interestAmount = transactionService.addInterest(account, InterestType.SAVINGS);
                totalInterestAmount += interestAmount;
                successCount++;
            } catch (Exception e) {
                logger.warning("Failed to apply interest to account " + account.getAccountNumber() + ": " + e.getMessage());
            }
        }

        String reportMessage = "Successfully applied interest to " + successCount + " out of " + accountList.size() + " accounts with total interest amount: " + totalInterestAmount;
        logger.info(reportMessage);

        ReportLog reportLog = new ReportLog();
        reportLog.setReportType("DAILY_INTEREST_REPORT");
        reportLog.setGeneratedBy("InterestSchedulerBean:calculateDailyInterest()");
        reportLog.setGeneratedAt(LocalDateTime.now());
        reportLog.setRecordCount((int) (totalInterestAmount * 100));
        reportLog.setReportMessage(reportMessage);
        reportLog.setReportStatus(ReportStatus.SUCCESS);
        em.persist(reportLog);
        logger.info("Daily interest report logged successfully");
    }
}
