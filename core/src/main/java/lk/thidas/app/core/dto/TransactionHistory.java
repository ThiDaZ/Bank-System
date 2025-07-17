package lk.thidas.app.core.dto;

import java.io.Serializable;

public class TransactionHistory implements Serializable {
    private String id;
    private String date;
    private String time;
    private String description;
    private String type;
    private String amount;
    private String status;

    public TransactionHistory() {
    }

    public TransactionHistory(String id, String date, String time, String description, String type, String amount, String status) {
        this.id = id;
        this.date = date;
        this.time = time;
        this.description = description;
        this.type = type;
        this.amount = amount;
        this.status = status;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getDate() {
        return date;
    }

    public void setDate(String date) {
        this.date = date;
    }

    public String getTime() {
        return time;
    }

    public void setTime(String time) {
        this.time = time;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public String getAmount() {
        return amount;
    }

    public void setAmount(String amount) {
        this.amount = amount;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
