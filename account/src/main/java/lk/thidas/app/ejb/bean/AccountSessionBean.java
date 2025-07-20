package lk.thidas.app.ejb.bean;

import jakarta.annotation.security.RolesAllowed;
import jakarta.ejb.*;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import lk.thidas.app.core.dto.AccountListDTO;
import lk.thidas.app.core.exception.AccountNotFoundException;
import lk.thidas.app.core.exception.InsufficientFundsException;
import lk.thidas.app.core.model.*;
import lk.thidas.app.core.service.AccountService;
import lk.thidas.app.core.service.TransactionService;
import lk.thidas.app.core.util.AccountNumberGenerator;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Logger;

import static lk.thidas.app.core.util.AccountNumberGenerator.generateUniqueAccountNumber;

@Stateless
public class AccountSessionBean implements AccountService {

    @EJB
    private TransactionService transactionService;

    @PersistenceContext
    private EntityManager em;

    private static final Logger logger = Logger.getLogger(AccountSessionBean.class.getName());

    @Override
    public Account findAccountById(Long id) throws AccountNotFoundException {

        try {
            return em.find(Account.class, id);
        }catch (NoResultException e){
            logger.warning("Account not found with id: " + id);
            throw new AccountNotFoundException("Account not found with id: " + id);
        }
    }

    @Override
    public Account findAccountByNum(String accountNum) throws AccountNotFoundException {
        try {
            return em.createNamedQuery("Account.findByAccountNum", Account.class)
                    .setParameter("accountNumber", accountNum)
                    .getSingleResult();
        } catch (NoResultException e) {
            logger.warning("Account not found with account number: " + accountNum);
            throw new AccountNotFoundException("Account not found with account number: " + accountNum);
        }
    }

    @Override
    public Account getAccountByCustomerID(Long customerId) {
        try{
            return em.createNamedQuery("Account.findByCustomerId", Account.class)
                    .setParameter("customerId", customerId)
                    .getSingleResult();
        }catch (NoResultException e){
            logger.warning("Account not found with customer id: " + customerId);
            throw new AccountNotFoundException("Account not found with customer id: " + customerId);
        }
    }

    @Override
    public List<Account> getAllAccount() {
        return em.createNamedQuery("Account.findAll", Account.class).getResultList();
    }

    @Override
    public List<AccountListDTO> getAllAccountListDTO() {

        List<Account> accounts = getAllAccount();

        List<AccountListDTO> accountListDTOS = new ArrayList<>();

        for (Account account : accounts) {
            AccountListDTO accountListDTO = new AccountListDTO();
            accountListDTO.setId(account.getId().toString());
            accountListDTO.setAccountNo(account.getAccountNumber());
            accountListDTO.setFullName(account.getCustomer().getFirstName() + " " + account.getCustomer().getLastName());
            accountListDTO.setInterestEarned(account.getEarnedInterest());
            accountListDTO.setBalance(account.getBalance());
            accountListDTO.setStatus(account.getAccountStatus().toString());
            accountListDTOS.add(accountListDTO);
        }

        return accountListDTOS;
    }

    @RolesAllowed({"ADMIN"})
    @TransactionAttribute(TransactionAttributeType.MANDATORY)
    @Override
    public Account createAccount(Customer customer, double openingBalance) throws AccountNotFoundException {

        if (customer == null || openingBalance <= 0) {
            throw new AccountNotFoundException("Customer must not be null and opening balance must be greater than 0");
        }

        try{
            String newAccountNumber = AccountNumberGenerator.generateUniqueAccountNumber(em);

            Account account = new Account();
            account.setCustomer(customer);
            account.setAccountNumber(newAccountNumber);
            account.setBalance(0);
            account.setAccountStatus(AccountStatus.INACTIVE);
            account.setCreatedAt(LocalDateTime.now());
            em.persist(account);

            transactionService.depositMoney(account.getAccountNumber(), openingBalance);

            Account updateAccount = em.find(Account.class, account.getId());
            updateAccount.setAccountStatus(AccountStatus.ACTIVE);
            em.merge(updateAccount);

            return updateAccount;
        }catch (Exception e){
            logger.warning("Failed to create account: " + e.getMessage());
            throw new AccountNotFoundException("Failed to create account: " + e.getMessage());
        }
    }

    @RolesAllowed({"ADMIN"})
    @Override
    public void updateAccount(Account account) {
        em.merge(account);
    }

    @RolesAllowed({"ADMIN"})
    @Override
    public void changeStatusAccount(Long id, AccountStatus accountStatus) {
        try{
            Account account = em.find(Account.class, id);
            if (account != null) {
                account.setAccountStatus(accountStatus);
                em.merge(account);
            } else {
                throw new AccountNotFoundException("Account not found with account number: " + id);
            }
        } catch (EJBAccessException e) {
            logger.warning("Access denied to change account status: " + e.getMessage());
            throw new EJBAccessException("Access denied to change account status: " + e.getMessage());
        }
    }

    @Override
    public double getInterestRate() {
        InterestRates interestRates = em.createNamedQuery("InterestRates.findByInterestType", InterestRates.class)
                .setParameter("interestType", InterestType.SAVINGS).getSingleResult();
        return interestRates.getRate();
    }

    @TransactionAttribute(TransactionAttributeType.MANDATORY)
    @Override
    public void creditAccount(String accountNum, double amount) throws AccountNotFoundException {
        logger.info("Crediting account: " + accountNum + " with amount: " + amount);
        Account account = findAccountByNum(accountNum);
        account.setBalance(account.getBalance() + amount);
        em.merge(account);
        logger.info("Account credited successfully");
    }

    @TransactionAttribute(TransactionAttributeType.MANDATORY)
    @Override
    public void debitAccount(String accountNum, double amount)
            throws InsufficientFundsException, AccountNotFoundException {
        logger.info("Debiting account: " + accountNum + " with amount: " + amount);
        Account account = findAccountByNum(accountNum);
        double currentBalance = account.getBalance();
        if (amount > currentBalance) {
            logger.warning("Insufficient funds for account: " + accountNum);
            throw new InsufficientFundsException("Insufficient funds for account: " + accountNum);
        }
        account.setBalance(currentBalance - amount);
        em.merge(account);
        logger.info("Account debited successfully");
    }

    @Override
    public void creditInterest(Account account, double amount){
        logger.info("Crediting interest to account: " + account.getAccountNumber() + " with amount: " + amount);

        account.setBalance(account.getBalance() + amount);
        account.setEarnedInterest(account.getEarnedInterest() + amount);
        em.merge(account);

        logger.info("Earned interest: " + account.getEarnedInterest());
    }
}
