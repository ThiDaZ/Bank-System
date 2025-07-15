package lk.thidas.app.ejb.bean;

import jakarta.ejb.Stateless;
import lk.thidas.app.core.model.Account;
import lk.thidas.app.core.model.AccountStatus;
import lk.thidas.app.core.service.AccountService;

@Stateless
public class AccountSessionBean implements AccountService {
    @Override
    public Account getAccountById(Long id) {
        return null;
    }

    @Override
    public void getAllAccount() {

    }

    @Override
    public void createAccount(Account account) {

    }

    @Override
    public void updateAccount(Account account) {

    }

    @Override
    public void changeStatusAccount(Long id, AccountStatus accountStatus) {

    }
}
