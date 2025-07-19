package lk.thidas.app.core.service;

import jakarta.ejb.Remote;
import lk.thidas.app.core.dto.AccountListDTO;
import lk.thidas.app.core.exception.AccountNotFoundException;
import lk.thidas.app.core.exception.InsufficientFundsException;
import lk.thidas.app.core.model.Account;
import lk.thidas.app.core.model.AccountStatus;
import lk.thidas.app.core.model.Customer;

import java.util.List;

@Remote
public interface AccountService {
    Account findAccountById(Long id) throws AccountNotFoundException;
    Account findAccountByNum(String accountNum) throws AccountNotFoundException;
    Account getAccountByCustomerID(Long customerId);
    List<Account> getAllAccount();
    List<AccountListDTO> getAllAccountListDTO();
    Account createAccount(Customer customer, double openingBalance);
    void updateAccount(Account account);
    void changeStatusAccount(Long id, AccountStatus accountStatus);
    double getInterestRate();
    void creditAccount(String accountNum, double amount) throws AccountNotFoundException;
    void debitAccount(String accountNum, double amount) throws InsufficientFundsException, AccountNotFoundException;
    void creditInterest(Account account, double amount) throws AccountNotFoundException;

}
