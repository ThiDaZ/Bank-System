package lk.thidas.app.ejb.bean;

import jakarta.annotation.security.PermitAll;
import jakarta.annotation.security.RolesAllowed;
import jakarta.ejb.EJB;
import jakarta.ejb.Stateless;
import jakarta.ejb.TransactionAttribute;
import jakarta.ejb.TransactionAttributeType;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.thidas.app.core.dto.ReceiptDTO;
import lk.thidas.app.core.dto.ScheduleHistoryDTO;
import lk.thidas.app.core.dto.TransactionFullHistoryDTO;
import lk.thidas.app.core.dto.TransactionHistoryDTO;
import lk.thidas.app.core.exception.AccountNotFoundException;
import lk.thidas.app.core.exception.InsufficientFundsException;
import lk.thidas.app.core.model.*;
import lk.thidas.app.core.service.AccountService;
import lk.thidas.app.core.service.CustomerService;
import lk.thidas.app.core.service.TransactionService;
import lk.thidas.app.core.util.InterestCalculatorUtil;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Logger;

@Stateless
public class TransactionSessionBean implements TransactionService {

    @PersistenceContext
    private EntityManager em;

    @EJB
    private AccountService accountService;

    @EJB
    private CustomerService customerService;

    private static final Logger logger = Logger.getLogger(TransactionSessionBean.class.getName());

    @RolesAllowed({"ADMIN"})
    @Override
    public List<TransactionFullHistoryDTO> allTransactionsRecords() {

        List<Transactions> transactionsList = em.createNamedQuery("Transactions.findAll", Transactions.class).getResultList();
        List<TransactionFullHistoryDTO> transactionFullHistoryDTOS = new ArrayList<>();

        for (Transactions trx : transactionsList) {
            TransactionType trxType = trx.getTransactionType();

            if (trxType == TransactionType.INTEREST || trxType == TransactionType.DEPOSIT || trxType == TransactionType.WITHDRAWAL) {
                Account account = accountService.findAccountById(trx.getAccount().getId());

                TransactionFullHistoryDTO dto = new TransactionFullHistoryDTO();
                dto.setId(trx.getId().toString());
                dto.setDateTime(formatDateTime(trx.getTransactionDate()));
                dto.setAccountName(account.getCustomer().getFirstName() + " " + account.getCustomer().getLastName());
                dto.setAccountNumber(account.getAccountNumber());
                dto.setStatus(trx.getTransactionStatus().toString());

                switch (trxType) {
                    case INTEREST: {
                        dto.setType("INTEREST");
                        dto.setAmount("+" + String.format("%.2f", trx.getAmount()));
                        dto.setCredited(true);
                        break;
                    }
                    case DEPOSIT: {
                        dto.setType("DEPOSIT");
                        dto.setAmount("+" + String.format("%.2f", trx.getAmount()));
                        dto.setCredited(true);
                        break;
                    }
                    case WITHDRAWAL: {
                        dto.setType("WITHDRAWAL");
                        dto.setAmount("-" + String.format("%.2f", trx.getAmount()));
                        dto.setCredited(false);
                        break;
                    }
                }

                transactionFullHistoryDTOS.add(dto);

            } else if (trxType == TransactionType.TRANSFER || trxType == TransactionType.SCHEDULED_TRANSFER) {
                processTransferLike(transactionFullHistoryDTOS, trx, trxType == TransactionType.SCHEDULED_TRANSFER);
            }
        }

        return transactionFullHistoryDTOS;
    }

    private void processTransferLike(List<TransactionFullHistoryDTO> list, Transactions trx, boolean isScheduled) {
        Account from = accountService.findAccountById(trx.getAccountFrom().getId());
        Account to = accountService.findAccountById(trx.getAccountTo().getId());
        String type = isScheduled ? "SCHEDULED_TRANSFER" : "TRANSFER";

        // Sender (debit)
        TransactionFullHistoryDTO debit = new TransactionFullHistoryDTO();
        debit.setId(trx.getId().toString());
        debit.setDateTime(formatDateTime(trx.getTransactionDate()));
        debit.setType(type);
        debit.setAccountName(from.getCustomer().getFirstName() + " " + from.getCustomer().getLastName());
        debit.setAccountNumber(from.getAccountNumber());
        debit.setAmount("-" + String.format("%.2f", trx.getAmount()));
        debit.setStatus(trx.getTransactionStatus().toString());
        debit.setCredited(false);
        list.add(debit);

        // Receiver (credit)
        TransactionFullHistoryDTO credit = new TransactionFullHistoryDTO();
        credit.setId(trx.getId().toString());
        credit.setDateTime(formatDateTime(trx.getTransactionDate()));
        credit.setType(type);
        credit.setAccountName(to.getCustomer().getFirstName() + " " + to.getCustomer().getLastName());
        credit.setAccountNumber(to.getAccountNumber());
        credit.setAmount("+" + String.format("%.2f", trx.getAmount()));
        credit.setStatus(trx.getTransactionStatus().toString());
        credit.setCredited(true);
        list.add(credit);
    }

    private String formatDateTime(LocalDateTime dateTime) {
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
        return dateTime.format(formatter);
    }

    @Override
    public List<TransactionHistoryDTO> allTransactionsRecordsByUserName(String username) {

        Customer customer = customerService.getCustomerByUsername(username);
        Account account = accountService.getAccountByCustomerID(customer.getId());

        List<Transactions> transactionsList = em.createNamedQuery("Transaction.findRecordsByAccount", Transactions.class)
                .setParameter("account", account).getResultList();

        List<TransactionHistoryDTO> trxRecordList = new ArrayList<>();

        for (Transactions trx : transactionsList) {
            TransactionHistoryDTO trxHistory = new TransactionHistoryDTO();
            trxHistory.setId(trx.getId().toString());
            trxHistory.setAmount(trx.getTransactionStatus().toString());

            LocalDateTime trxDateTime = trx.getTransactionDate();
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("HH:mm:ss");
            trxHistory.setDate(trxDateTime.toLocalDate().toString());
            trxHistory.setTime(trxDateTime.toLocalTime().format(formatter));

            if (trx.getTransactionType().equals(TransactionType.INTEREST)) {
                trxHistory.setAmount("+" + String.format("%.2f", trx.getAmount()));
                trxHistory.setType("INTEREST");
                trxHistory.setDescription("Interest Added");
                trxHistory.setCredited(true);
            } else if (trx.getTransactionType().equals(TransactionType.TRANSFER)) {
                processTransferLike(trxHistory, trx, account, false);
            } else if (trx.getTransactionType().equals(TransactionType.SCHEDULED_TRANSFER)) {
                processTransferLike(trxHistory, trx, account, true);
            } else if (trx.getTransactionType().equals(TransactionType.DEPOSIT)) {
                trxHistory.setType("DEPOSIT");
                trxHistory.setAmount("+" + String.format("%.2f", trx.getAmount()));
                trxHistory.setDescription("DEPOSIT");
                trxHistory.setCredited(true);
            } else if (trx.getTransactionType().equals(TransactionType.WITHDRAWAL)) {
                trxHistory.setType("WITHDRAWAL");
                trxHistory.setAmount("-" + String.format("%.2f", trx.getAmount()));
                trxHistory.setDescription("Withdrawal");
            }

            trxRecordList.add(trxHistory);
        }

        return trxRecordList;
    }

    private void processTransferLike(TransactionHistoryDTO trxHistory, Transactions trx, Account account, boolean isScheduled) {

        String type = isScheduled ? "SCHEDULED_TRANSFER" : "TRANSFER";
        trxHistory.setType(type);

        boolean isSender = trx.getAccount().getId().equals(account.getId());
        String amount = (isSender ? "-" : "+") + String.valueOf(trx.getAmount());
        trxHistory.setAmount(amount);
        trxHistory.setCredited(!isSender);

        Account otherAccount = isSender ? trx.getAccountTo() : trx.getAccountFrom();
        String recipient = otherAccount.getCustomer().getFirstName() + " " + otherAccount.getCustomer().getLastName();
        trxHistory.setDescription((isSender ? "TO " : "FROM ") + recipient.toUpperCase());
    }

    @Override
    public List<ScheduleHistoryDTO> allScheduledRecordsByUserName(String username) {

        Customer customer = customerService.getCustomerByUsername(username);
        Account account = accountService.getAccountByCustomerID(customer.getId());

        List<ScheduledTransactions> scheduledTransactionsList =
                em.createNamedQuery("ScheduledTransactions.findByAccount", ScheduledTransactions.class)
                        .setParameter("account", account).getResultList();

        List<ScheduleHistoryDTO> scheduledRecordsList = new ArrayList<>();

        for (ScheduledTransactions scheduled : scheduledTransactionsList) {
            ScheduleHistoryDTO scheduledRecord = new ScheduleHistoryDTO();

            Customer recipient = em.find(Account.class, scheduled.getAccountTo().getId()).getCustomer();

            scheduledRecord.setId(scheduled.getId().toString());
            scheduledRecord.setRecipient(recipient.getFirstName() + " " + recipient.getLastName());
            scheduledRecord.setAmount(String.format("%.2f", scheduled.getAmount()));
            scheduledRecord.setScheduledTime(scheduled.getScheduledTime().format(DateTimeFormatter.ofPattern("dd-MM-yyyy HH:mm:ss")));
            scheduledRecord.setStatus(scheduled.getScheduledStatus().toString());

            scheduledRecordsList.add(scheduledRecord);
        }

        return scheduledRecordsList;
    }

    @RolesAllowed({"CUSTOMER"})
    @TransactionAttribute(TransactionAttributeType.REQUIRED)
    @Override
    public ReceiptDTO transferMoney(String fromAccountNum, String toAccountNum, double amount)
            throws AccountNotFoundException, InsufficientFundsException {
        if (fromAccountNum == null || toAccountNum == null || fromAccountNum.isBlank() || toAccountNum.isBlank()) {
            throw new IllegalArgumentException("Account numbers must not be null or empty");
        }
        if (amount <= 0) {
            throw new IllegalArgumentException("Transfer amount must be positive");
        }
        logger.info("Initiating transfer from "
                + fromAccountNum + " to " + toAccountNum
                + " amount: " + amount);

        Account accountFrom = accountService.findAccountByNum(fromAccountNum);
        Account accountTo = accountService.findAccountByNum(toAccountNum);

        //calling account service for debit and credit amount
        accountService.debitAccount(fromAccountNum, amount);
        accountService.creditAccount(toAccountNum, amount);

        Transactions trx = new Transactions();
        trx.setTransactionType(TransactionType.TRANSFER);
        trx.setTransactionStatus(TransactionStatus.SUCCESS);
        trx.setAmount(amount);
        trx.setAccount(accountFrom);
        trx.setAccountFrom(accountFrom);
        trx.setAccountTo(accountTo);

        em.persist(trx);

        String recipient = accountTo.getCustomer().getFirstName() + " "
                + accountTo.getCustomer().getLastName();

        ReceiptDTO receipt = new ReceiptDTO();
        receipt.setReceiptId(trx.getId());
        receipt.setAmount(amount);
        receipt.setAccountNumber(accountTo.getAccountNumber());
        receipt.setRecipient(recipient);

        logger.info("Transfer successful and transaction recorded.");
        return receipt;
    }

    @RolesAllowed({"CUSTOMER"})
    @Override
    public void scheduleTransfer(Account fromAccount, Account toAccount, double amount) {
        if (amount <= 0) {
            throw new IllegalArgumentException("Transfer amount must be positive");
        }

        accountService.creditAccount(toAccount.getAccountNumber(), amount);

        Transactions trx = new Transactions();
        trx.setTransactionType(TransactionType.SCHEDULED_TRANSFER);
        trx.setTransactionStatus(TransactionStatus.SUCCESS);
        trx.setAmount(amount);
        trx.setAccount(fromAccount);
        trx.setAccountFrom(fromAccount);
        trx.setAccountTo(toAccount);

        em.persist(trx);
        logger.info("Scheduled Transfer successful and transaction recorded.");
    }

    @Override
    public double addInterest(Account account, InterestType interestType) throws AccountNotFoundException {
        if (account.getAccountStatus() == AccountStatus.ACTIVE) {
            if (account.getBalance() > 0) {
                ;
                logger.info("Calculating interest for account: " + account.getAccountNumber());
                double interestRate = em.createNamedQuery("InterestRates.findByInterestType", InterestRates.class)
                        .setParameter("interestType", interestType).getSingleResult().getRate();

                double interest = InterestCalculatorUtil.calculateDailyInterest(account.getBalance(), interestRate);

                accountService.creditInterest(account, interest);

                Transactions trx = new Transactions();
                trx.setAccount(account);
                trx.setTransactionType(TransactionType.INTEREST);
                trx.setTransactionStatus(TransactionStatus.SUCCESS);
                trx.setAmount(interest);
                em.persist(trx);


                logger.info("Interest added to account: " + account.getAccountNumber() + " with amount: " + interest);
                return interest;
            } else {
                logger.warning("Account balance is zero, no interest will be added.");
                return 0.0;
            }
        } else {
            logger.warning("Account inactive: " + account.getAccountNumber());
            return 0.0;
        }
    }

    @PermitAll
    @TransactionAttribute(TransactionAttributeType.MANDATORY)
    @Override
    public void depositMoney(String accountNum, double amount) throws AccountNotFoundException {
        try {
            accountService.creditAccount(accountNum, amount);

            Transactions trx = new Transactions();
            trx.setTransactionType(TransactionType.DEPOSIT);
            trx.setTransactionStatus(TransactionStatus.SUCCESS);
            trx.setAmount(amount);
            trx.setAccount(accountService.findAccountByNum(accountNum));

            em.persist(trx);

            logger.info("Deposit successful and transaction recorded.");

        } catch (AccountNotFoundException e) {
            throw new AccountNotFoundException("Account not found with account number: " + accountNum);
        }
    }
}
