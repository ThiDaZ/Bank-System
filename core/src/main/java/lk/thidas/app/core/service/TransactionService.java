package lk.thidas.app.core.service;

import jakarta.ejb.Remote;
import lk.thidas.app.core.dto.ReceiptDTO;
import lk.thidas.app.core.dto.ScheduleHistoryDTO;
import lk.thidas.app.core.dto.TransactionFullHistoryDTO;
import lk.thidas.app.core.dto.TransactionHistoryDTO;
import lk.thidas.app.core.exception.AccountNotFoundException;
import lk.thidas.app.core.model.Account;
import lk.thidas.app.core.model.InterestType;
import lk.thidas.app.core.model.Transactions;

import java.util.List;


@Remote
public interface TransactionService {
     List<TransactionFullHistoryDTO> allTransactionsRecords();
     List<TransactionHistoryDTO> allTransactionsRecordsByUserName(String username);
     List<ScheduleHistoryDTO> allScheduledRecordsByUserName(String username);
     ReceiptDTO transferMoney(String fromAccountNum, String toAccountNum, double amount);
     void scheduleTransfer(Account fromAccount, Account toAccount, double amount);
     double addInterest(Account account, InterestType interestType) throws AccountNotFoundException;
     void depositMoney(String accountNum, double amount);

}
