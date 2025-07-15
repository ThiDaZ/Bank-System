package lk.thidas.app.core.service;

import jakarta.ejb.Remote;

@Remote
public interface TransactionService {
     void transferMoney(String fromAccountNum, String toAccountNum, double amount);
}
