package lk.thidas.app.core.service;

import lk.thidas.app.core.model.Account;
import lk.thidas.app.core.model.AccountStatus;

public interface AccountService {
    Account getAccountById(Long id);
    void getAllAccount();
    void createAccount(Account account);
    void updateAccount(Account account);
    void changeStatusAccount(Long id, AccountStatus accountStatus);

}
