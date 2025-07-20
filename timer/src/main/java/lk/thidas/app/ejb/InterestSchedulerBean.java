package lk.thidas.app.ejb;

import jakarta.ejb.EJB;
import jakarta.ejb.Schedule;
import jakarta.ejb.Singleton;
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

@Singleton
@Stateless
public class InterestSchedulerBean implements InterestSchedulerService {
    private static final Logger logger = Logger.getLogger(InterestSchedulerBean.class.getName());

    @PersistenceContext
    private EntityManager em;

    @EJB
    private AccountService accountService;

    @EJB
    private TransactionService transactionService;

    /**
     * Schedules daily interest calculation for all active accounts.
     * Runs every day at 12:00 AM. The transaction for this method will be independent.
     */
    @Override
    @Schedule(hour = "0", minute = "0", second = "0", persistent = true)// Configures an EJB Timer to run this method:
    // hour = "0", minute = "0", second = "0": Specifies the time of day for execution (midnight).
    // persistent = true: Ensures the timer configuration is stored in the database and survives server restarts.
    public void calculateDailyInterest() {
        // Retrieve a list of all active accounts from the account service.
        List<Account> accountList = accountService.getAllAccount();
        logger.info("Calculating interest for " + accountList.size() + " accounts");

        int successCount = 0;
        double totalInterestAmount = 0.0;
        // Iterate through each account to apply interest.
        for (Account account : accountList) {
            try {
                // Call the transaction service to add interest to the current account.
                // InterestType.SAVINGS indicates the type of interest being applied.
                double interestAmount = transactionService.addInterest(account, InterestType.SAVINGS);
                totalInterestAmount += interestAmount;
                successCount++; // Increment count for successfully processed accounts.
            } catch (Exception e) {
                // Log a warning if interest application fails for a specific account.
                logger.warning("Failed to apply interest to account "
                        + account.getAccountNumber() + ": " + e.getMessage());
            }
        }
        // Prepare a summary message for the daily interest calculation report
        String reportMessage = "Successfully applied interest to " + successCount +
                " out of " + accountList.size() +
                " accounts with total interest amount: " + totalInterestAmount;
        logger.info(reportMessage);

        ReportLog reportLog = new ReportLog();
        reportLog.setReportType("DAILY_INTEREST_REPORT");
        reportLog.setGeneratedBy("InterestSchedulerBean:calculateDailyInterest()");
        reportLog.setGeneratedAt(LocalDateTime.now());
        reportLog.setRecordCount((int) (totalInterestAmount * 100));
        reportLog.setReportMessage(reportMessage);
        reportLog.setReportStatus(ReportStatus.SUCCESS);
        em.persist(reportLog); // Persist the report log entry to the database.
        logger.info("Daily interest report logged successfully");
    }
}
