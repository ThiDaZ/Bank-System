package lk.thidas.app.core.service;

import jakarta.ejb.Remote;
import lk.thidas.app.core.model.ScheduledTransactions;

import java.time.LocalDateTime;

@Remote
public interface SchedulerTransactionService {
    Integer getTodayScheduledTransactionsCount();
    void scheduleTransaction(LocalDateTime date, String toAccount, String fromAccount, double amount);
    void addScheduledRecord(ScheduledTransactions scheduledTransactions);
}
