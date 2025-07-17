package lk.thidas.app.ejb.bean;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import lk.thidas.app.core.exception.AccountNotFoundException;
import lk.thidas.app.core.exception.InsufficientFundsException;
import lk.thidas.app.core.model.Account;
import lk.thidas.app.core.model.AccountStatus;
import lk.thidas.app.core.model.InterestRates;
import lk.thidas.app.core.model.InterestType;
import lk.thidas.app.core.service.AccountService;

import java.util.List;
import java.util.logging.Logger;

@Stateless
public class AccountSessionBean implements AccountService {

    @PersistenceContext
    private EntityManager em;

    private static final Logger logger = Logger.getLogger(AccountSessionBean.class.getName());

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
    public void createAccount(Account account) {
        em.persist(account);
    }

    @Override
    public void updateAccount(Account account) {
        em.merge(account);
    }

    @Override
    public void changeStatusAccount(Long id, AccountStatus accountStatus) {
        Account account = em.find(Account.class, id);
        if (account != null) {
            account.setAccountStatus(accountStatus);
            em.merge(account);
        } else {
            throw new AccountNotFoundException("Account not found with account number: " + id);
        }
    }

    @Override
    public double getInterestRate() {
        InterestRates interestRates = em.createNamedQuery("InterestRates.findByInterestType", InterestRates.class)
                .setParameter("interestType", InterestType.SAVINGS).getSingleResult();
        return interestRates.getRate();
    }

    @Override
    public void creditAccount(String accountNum, double amount) throws AccountNotFoundException {
        logger.info("Crediting account: " + accountNum + " with amount: " + amount);
        Account account = findAccountByNum(accountNum);
        account.setBalance(account.getBalance() + amount);
        em.merge(account);
        logger.info("Account credited successfully");
    }

    @Override
    public void debitAccount(String accountNum, double amount) throws InsufficientFundsException, AccountNotFoundException {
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
