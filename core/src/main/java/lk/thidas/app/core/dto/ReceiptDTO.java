package lk.thidas.app.core.dto;

public class ReceiptDTO {
    private Long receiptId;
    private String recipient;
    private String accountNumber;
    private double amount;

    public ReceiptDTO() {
    }

    public ReceiptDTO(Long receiptId, String recipient, String accountNumber, double amount) {
        this.receiptId = receiptId;
        this.recipient = recipient;
        this.accountNumber = accountNumber;
        this.amount = amount;
    }

    public Long getReceiptId() {
        return receiptId;
    }

    public void setReceiptId(Long receiptId) {
        this.receiptId = receiptId;
    }

    public String getRecipient() {
        return recipient;
    }

    public void setRecipient(String recipient) {
        this.recipient = recipient;
    }

    public String getAccountNumber() {
        return accountNumber;
    }

    public void setAccountNumber(String accountNumber) {
        this.accountNumber = accountNumber;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }
}
