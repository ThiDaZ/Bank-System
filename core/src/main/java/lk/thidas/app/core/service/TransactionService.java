package lk.thidas.app.core.service;

import jakarta.ejb.Remote;
import lk.thidas.app.core.dto.Receipt;

@Remote
public interface TransactionService {
     Receipt transferMoney(String fromAccountNum, String toAccountNum, double amount);
}
