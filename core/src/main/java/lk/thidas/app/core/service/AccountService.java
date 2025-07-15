package lk.thidas.app.core.service;

import jakarta.ejb.Remote;
import lk.thidas.app.core.model.Account;

import java.util.List;

@Remote
public interface AccountService {
    Account getAccountById(Long id);
    Account getAccountByCustomerID(Long customerId);
    List<Account> getAllAccount();
    void createAccount(Account account);
    void updateAccount(Account account);
    void changeStatusAccount(Long id, String accountStatus);
    double getInterestRate();

}
