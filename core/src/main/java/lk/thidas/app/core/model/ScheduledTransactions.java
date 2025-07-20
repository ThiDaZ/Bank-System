package lk.thidas.app.core.model;

import jakarta.persistence.*;

import java.io.Serializable;
import java.time.LocalDateTime;

@Entity
@Table(name = "scheduled_transactions")
@NamedQueries({
        @NamedQuery(name = "ScheduledTransactions.findByAccount", query = "SELECT s FROM ScheduledTransactions s WHERE s.account = :account"),
        @NamedQuery(name = "ScheduledTransactions.countTodayScheduledTransactions", query = "SELECT COUNT(s) FROM ScheduledTransactions s WHERE s.scheduledStatus = :scheduledStatus"),
})
public class ScheduledTransactions implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "account_id")
    private Account account;
    private double amount = 0;
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "to_account_id")
    private Account accountTo;
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "from_account_id")
    private Account accountFrom;
    @Enumerated(EnumType.STRING)
    @Column(name = "scheduled_status", nullable = false)
    private ScheduledStatus scheduledStatus = ScheduledStatus.SCHEDULED;
    @Column(name = "scheduled_time", nullable = false)
    private LocalDateTime scheduledTime;
    @Column(name = "created_at", nullable = false)
    private LocalDateTime createdAt;

    public ScheduledTransactions() {
    }

    @PrePersist
    protected void onCreate() {
        this.createdAt = LocalDateTime.now();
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

    public ScheduledStatus getScheduledStatus() {
        return scheduledStatus;
    }

    public void setScheduledStatus(ScheduledStatus scheduledStatus) {
        this.scheduledStatus = scheduledStatus;
    }

    public LocalDateTime getScheduledTime() {
        return scheduledTime;
    }

    public void setScheduledTime(LocalDateTime scheduledTime) {
        this.scheduledTime = scheduledTime;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }
}
