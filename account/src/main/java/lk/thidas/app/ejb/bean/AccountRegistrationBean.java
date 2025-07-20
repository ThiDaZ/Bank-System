package lk.thidas.app.ejb.bean;

import jakarta.annotation.security.RolesAllowed;
import jakarta.ejb.*;
import lk.thidas.app.core.dto.AccountRegisterDTO;
import lk.thidas.app.core.exception.AccountCreateException;
import lk.thidas.app.core.model.Account;
import lk.thidas.app.core.model.Customer;
import lk.thidas.app.core.model.User;
import lk.thidas.app.core.service.AccountRegistrationService;
import lk.thidas.app.core.service.AccountService;
import lk.thidas.app.core.service.CustomerService;
import lk.thidas.app.core.service.UserService;

@Stateless
public class AccountRegistrationBean implements AccountRegistrationService {

    @EJB
    private AccountService accountService;

    @EJB
    private CustomerService customerService;

    @EJB
    private UserService userService;

    @RolesAllowed({"ADMIN"})
    @TransactionAttribute(TransactionAttributeType.REQUIRED)
    @Override
    public Account registerNewAccount(AccountRegisterDTO accountRegisterDTO) throws AccountCreateException {

        try{

            User user = userService.addUser(accountRegisterDTO.getUsername(), accountRegisterDTO.getPassword());
            Customer customer = customerService.createCustomer(
                    user,
                    accountRegisterDTO.getFirstName(),
                    accountRegisterDTO.getLastName(),
                    accountRegisterDTO.getAddress(),
                    accountRegisterDTO.getPhone(),
                    accountRegisterDTO.getEmail());
            Account account = accountService.createAccount(customer, accountRegisterDTO.getDepositAmount());

            return account;

        }catch(Exception e){
            throw new AccountCreateException("Failed to register new account: " + e.getMessage());
        }
    }
}
