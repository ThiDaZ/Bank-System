package lk.thidas.app.ejb.bean;

import jakarta.ejb.EJB;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.thidas.app.core.exception.AccountNotFoundException;
import lk.thidas.app.core.exception.InsufficientFundsException;
import lk.thidas.app.core.model.Account;
import lk.thidas.app.core.model.TransactionStatus;
import lk.thidas.app.core.model.TransactionType;
import lk.thidas.app.core.model.Transactions;
import lk.thidas.app.core.service.AccountService;
import lk.thidas.app.core.service.TransactionService;

import java.util.logging.Logger;

@Stateless
public class TransactionSessionBean implements TransactionService {

    @PersistenceContext
    private EntityManager em;

    @EJB
    private AccountService accountService;

    private static final Logger logger = Logger.getLogger(TransactionSessionBean.class.getName());

    @Override
    public void transferMoney(String fromAccountNum, String toAccountNum, double amount) throws AccountNotFoundException, InsufficientFundsException {

        if (fromAccountNum == null || toAccountNum == null || fromAccountNum.isBlank() || toAccountNum.isBlank()) {
            throw new IllegalArgumentException("Account numbers must not be null or empty");
        }

        if (amount <= 0) {
            throw new IllegalArgumentException("Transfer amount must be positive");
        }
        logger.info("Initiating transfer from " + fromAccountNum + " to " + toAccountNum + " amount: " + amount);

        Account accountFrom = accountService.findAccountByNum(fromAccountNum);
        Account accountTo = accountService.findAccountByNum(toAccountNum);

        accountService.debitAccount(fromAccountNum, amount);
        accountService.creditAccount(toAccountNum, amount);

        Transactions transaction = new Transactions();
        transaction.setTransactionType(TransactionType.TRANSFER);
        transaction.setTransactionStatus(TransactionStatus.SUCCESS);
        transaction.setAmount(amount);
        transaction.setAccount(accountFrom);
        transaction.setAccountFrom(accountFrom);
        transaction.setAccountTo(accountTo);

        em.persist(transaction);

        logger.info("Transfer successful and transaction recorded.");
    }
}
