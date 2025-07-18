package lk.thidas.app.core.service;

import jakarta.ejb.Remote;
import lk.thidas.app.core.dto.AccountRegisterDTO;
import lk.thidas.app.core.exception.AccountCreateException;
import lk.thidas.app.core.model.Account;

@Remote
public interface AccountRegistrationService {
    Account registerNewAccount(AccountRegisterDTO accountRegisterDTO) throws AccountCreateException;
}
