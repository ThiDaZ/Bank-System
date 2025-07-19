package lk.thidas.app.ejb.bean;

import jakarta.annotation.Resource;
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


    @Override
    public Integer getTodayScheduledTransactionsCount() {
        return em.createNamedQuery("ScheduledTransactions.countTodayScheduledTransactions", Integer.class)
                .setParameter("scheduledStatus", ScheduledStatus.SCHEDULED)
                .getSingleResult();
    }

    @Override
    public void scheduleTransaction(LocalDateTime dateTime, String toAccount, String fromAccount, double amount) {

        System.out.println("Scheduling transaction for date: " + dateTime + " from account: " + fromAccount + " to account: " + toAccount + " amount: " + amount);

        Account accountFrom = accountService.findAccountByNum(fromAccount);
        Account accountTo = accountService.findAccountByNum(toAccount);

        try {
            accountService.debitAccount(fromAccount, amount);

            ScheduledTransactions scheduled = new ScheduledTransactions();
            scheduled.setAmount(amount);
            scheduled.setAccount(accountFrom);
            scheduled.setAccountTo(accountTo);
            scheduled.setAccountFrom(accountFrom);
            scheduled.setScheduledTime(dateTime);
            scheduled.setScheduledStatus(ScheduledStatus.SCHEDULED);
            addScheduledRecord(scheduled);

            Date date = Date.from(dateTime.atZone(ZoneId.systemDefault()).toInstant());
            TimerConfig config = new TimerConfig(scheduled.getId(), true);
            timerService.createSingleActionTimer(date, config);

            logger.info("Transaction scheduled successfully for account: " + fromAccount + " to account: " + toAccount + " amount: " + amount + " at: " + dateTime);

        } catch (Exception e) {
            logger.severe("Error scheduling transaction: " + e.getMessage());
        }
    }

    @Timeout
    public void timeout(Timer timer) {
        System.out.println("Timer fired at: " + timer.getInfo());

        Serializable info = timer.getInfo();
        if (info instanceof Long) {
            Long scheduledId = (Long) info;
            ScheduledTransactions scheduled = em.find(ScheduledTransactions.class, scheduledId);
            try {
                System.out.println(
                        "TO ACCOUNT :"
                                + scheduled.getAccountTo().getAccountNumber()
                                + ", FROM ACCOUNT"
                                + scheduled.getAccountFrom().getAccountNumber()
                );
                transactionService.scheduleTransfer(scheduled.getAccountFrom(), scheduled.getAccountTo(), scheduled.getAmount());
                scheduled.setScheduledStatus(ScheduledStatus.COMPLETED);
                em.merge(scheduled);

                logger.info("Scheduled transfer completed successfully for account: " + scheduled.getAccountFrom().getAccountNumber() + " to account: " + scheduled.getAccountTo().getAccountNumber() + " amount: " + scheduled.getAmount());

            } catch (Exception e) {
                scheduled.setScheduledStatus(ScheduledStatus.FAILED);
                accountService.creditAccount(scheduled.getAccountFrom().getAccountNumber(), scheduled.getAmount());
                em.merge(scheduled);
                logger.severe("Scheduled transfer failed: " + e.getMessage());
            }
        }

    }

    @Override
    public void addScheduledRecord(ScheduledTransactions scheduledTransactions) {
        em.persist(scheduledTransactions);
    }

}
