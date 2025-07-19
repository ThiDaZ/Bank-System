package lk.thidas.app.core.model;

import jakarta.persistence.*;

import java.io.Serializable;
import java.time.LocalDateTime;

@Entity
@Table(name = "transactions")
@NamedQueries({
        @NamedQuery(name = "Transactions.findByAccount", query = "SELECT t FROM Transactions t WHERE t.account.id = :accountId"),
        @NamedQuery(name = "Transactions.findAll", query = "SELECT t FROM Transactions t ORDER BY t.transactionDate DESC"),
        @NamedQuery(
                name = "Transaction.findRecordsByAccount",
                query = "SELECT t FROM Transactions t WHERE t.accountFrom = :account OR t.accountTo = :account OR t.account = :account ORDER BY t.transactionDate DESC"
        ),
        @NamedQuery(name = "Transaction.countTodayTransactions", query = "SELECT COUNT(t) FROM Transactions t WHERE t.transactionDate = :transactionDate"),
})
public class Transactions implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "account_id", nullable = false)
    private Account account;

    @Enumerated(EnumType.STRING)
    @Column(name = "transaction_type", nullable = false)
    private TransactionType transactionType;

    @Column(nullable = false)
    private double amount;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "to_account_id")
    private Account accountTo;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "from_account_id")
    private Account accountFrom;

    @Enumerated(EnumType.STRING)
    @Column(name = "transaction_status", nullable = false)
    private TransactionStatus transactionStatus = TransactionStatus.PENDING;

    @Column(name = "transaction_date_time", nullable = false)
    private LocalDateTime transactionDate;

    public Transactions() {
    }

    public Transactions(Account initiatorAccount, TransactionType transactionType, double amount, Account accountTo, Account accountFrom, TransactionStatus transactionStatus) {
        this.account = initiatorAccount;
        this.transactionType = transactionType;
        this.amount = amount;
        this.accountTo = accountTo;
        this.accountFrom = accountFrom;
        this.transactionStatus = transactionStatus;
    }

    @PrePersist
    protected void onCreate() {
        this.transactionDate = LocalDateTime.now();
    }


    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Account getAccount() {
        return account;
    }

    public void setAccount(Account account) {
        this.account = account;
    }

    public TransactionType getTransactionType() {
        return transactionType;
    }

    public void setTransactionType(TransactionType transactionType) {
        this.transactionType = transactionType;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public Account getAccountTo() {
        return accountTo;
    }

    public void setAccountTo(Account accountTo) {
        this.accountTo = accountTo;
    }

    public Account getAccountFrom() {
        return accountFrom;
    }

    public void setAccountFrom(Account accountFrom) {
        this.accountFrom = accountFrom;
    }

    public TransactionStatus getTransactionStatus() {
        return transactionStatus;
    }

    public void setTransactionStatus(TransactionStatus transactionStatus) {
        this.transactionStatus = transactionStatus;
    }

    public LocalDateTime getTransactionDate() {
        return transactionDate;
    }

    public void setTransactionDate(LocalDateTime transactionDate) {
        this.transactionDate = transactionDate;
    }
}
