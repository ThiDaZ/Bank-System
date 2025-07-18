package lk.thidas.app.core.service;

import jakarta.ejb.Remote;
import lk.thidas.app.core.dto.Receipt;
import lk.thidas.app.core.dto.ScheduleHistory;
import lk.thidas.app.core.dto.TransactionHistory;
import lk.thidas.app.core.exception.AccountNotFoundException;
import lk.thidas.app.core.model.Account;
import lk.thidas.app.core.model.InterestType;
import lk.thidas.app.core.model.ScheduledTransactions;
import lk.thidas.app.core.model.Transactions;

import java.util.List;


@Remote
public interface TransactionService {
     List<Transactions> allTransactionsRecords();
     List<TransactionHistory> allTransactionsRecordsByUserName(String username);
     List<ScheduleHistory> allScheduledRecordsByUserName(String username);
     Receipt transferMoney(String fromAccountNum, String toAccountNum, double amount);
     void scheduleTransfer(Account fromAccount, Account toAccount, double amount);
     void addInterest(Account account, InterestType interestType) throws AccountNotFoundException;
     void depositMoney(String accountNum, double amount);

}
