package lk.thidas.app.ejb.bean;

import jakarta.annotation.Resource;
import jakarta.annotation.security.RolesAllowed;
import jakarta.ejb.*;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.thidas.app.core.model.Account;
import lk.thidas.app.core.model.ScheduledStatus;
import lk.thidas.app.core.model.ScheduledTransactions;
import lk.thidas.app.core.service.AccountService;
import lk.thidas.app.core.service.SchedulerTransactionService;
import lk.thidas.app.core.service.TransactionService;

import java.io.Serializable;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.Date;
import java.util.logging.Logger;

@Stateless
public class SchedulerTransactionBean implements SchedulerTransactionService {

    @Resource
    private TimerService timerService;

    @PersistenceContext
    private EntityManager em;

    @EJB
    private AccountService accountService;

    @EJB
    private TransactionService transactionService;

    private static final Logger logger = Logger.getLogger(SchedulerTransactionBean.class.getName());

    //Only allow users with the customer role
    @RolesAllowed({"CUSTOMER"})
    @Override
    public void scheduleTransaction(LocalDateTime dateTime, String toAccount, String fromAccount, double amount) {

        // Getting the sender and reciver's account objects using their account numbers
        Account accountFrom = accountService.findAccountByNum(fromAccount);
        Account accountTo = accountService.findAccountByNum(toAccount);
        try {
            // Immediately hold the amount from the sender's account
            // This ensures the funds are available and prevents double-spending.
            accountService.debitAccount(fromAccount, amount);

            // Create a new ScheduledTransactions entity to record the details of the scheduled transfer.
            ScheduledTransactions scheduled = new ScheduledTransactions();
            scheduled.setAmount(amount);
            scheduled.setAccount(accountFrom); // Set the sender's account object as the main reference
            scheduled.setAccountTo(accountTo);
            scheduled.setAccountFrom(accountFrom);
            scheduled.setScheduledTime(dateTime); // Set the scheduled date time to transfer
            scheduled.setScheduledStatus(ScheduledStatus.SCHEDULED); // Set the status as SCHEDULED
            addScheduledRecord(scheduled);  // Persist the scheduled transaction record in the database

            // Convert LocalDateTime to Date object
            Date date = Date.from(dateTime.atZone(ZoneId.systemDefault()).toInstant());

            // Configure the EJB Timer:
            // The info object (scheduled.getId()) is passed to the @Timeout method when the timer fires.
            // The 'true' flag indicates that this is a persistent timer, meaning it will survive server restarts.
            TimerConfig config = new TimerConfig(scheduled.getId(), true);

            // Create a single-action timer that will fire once at the specified 'date'.
            // When it fires, the @Timeout method in this EJB will be invoked.
            timerService.createSingleActionTimer(date, config);
            logger.info("Transaction scheduled successfully for account: " + fromAccount + " to account: "
                    + toAccount + " amount: " + amount + " at: " + dateTime);
        } catch (Exception e) {
            logger.severe("Error scheduling transaction: " + e.getMessage());
        }
    }

    @Timeout
    public void timeout(Timer timer) {
        // Retrieve the info object passed in TimerConfig
        Serializable info = timer.getInfo();

        if (info instanceof Long) { // Check if the info object is of the expected type (Long for scheduledId)
            Long scheduledId = (Long) info;
            // Retrieve the full ScheduledTransactions entity using its ID from the EntityManager.
            ScheduledTransactions scheduled = em.find(ScheduledTransactions.class, scheduledId);
            try {

                // Execute the actual fund transfer via a transaction service.
                // This method would typically handle the credit to the 'toAccount' and ensure atomicity.
                transactionService.scheduleTransfer(scheduled.getAccountFrom(),
                        scheduled.getAccountTo(), scheduled.getAmount());

                // Update the status of the scheduled transaction to COMPLETED.
                scheduled.setScheduledStatus(ScheduledStatus.COMPLETED);
                em.merge(scheduled); // Persist the updated status to the database.

                logger.info("Scheduled transfer completed successfully for account: " +
                        scheduled.getAccountFrom().getAccountNumber() + " to account: " +
                        scheduled.getAccountTo().getAccountNumber() + " amount: " + scheduled.getAmount());
            } catch (Exception e) {
                // If the scheduled transfer fails (e.g., due to an issue during the actual transfer):
                // 1. Update the scheduled transaction status to FAILED.
                scheduled.setScheduledStatus(ScheduledStatus.FAILED);
                // 2. Credit back the amount to the 'from' account, as it was debited during scheduling.
                //    This is crucial for ensuring data consistency and preventing loss of funds.
                accountService.creditAccount(scheduled.getAccountFrom().getAccountNumber(), scheduled.getAmount());
                em.merge(scheduled); // Persist the updated status and credited amount.
                logger.severe("Scheduled transfer failed: " + e.getMessage());
            }
        }
    }

    @RolesAllowed({"ADMIN"})
    @Override
    public Long getTodayScheduledTransactionsCount() {
        return em.createNamedQuery("ScheduledTransactions.countTodayScheduledTransactions", Long.class)
                .setParameter("scheduledStatus", ScheduledStatus.SCHEDULED)
                .getSingleResult();
    }

    @Override
    public void addScheduledRecord(ScheduledTransactions scheduledTransactions) {
        em.persist(scheduledTransactions);
    }

}
