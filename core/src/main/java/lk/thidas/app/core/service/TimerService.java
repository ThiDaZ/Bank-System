package lk.thidas.app.core.service;

import jakarta.ejb.Remote;

@Remote
public interface TimerService {
    void calculateDailySchedulesCount();
    void calculateDailyTransactionCount();
}
