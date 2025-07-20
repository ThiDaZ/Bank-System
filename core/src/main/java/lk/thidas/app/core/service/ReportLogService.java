package lk.thidas.app.core.service;

import jakarta.ejb.Remote;
import lk.thidas.app.core.model.ReportLog;

@Remote
public interface ReportLogService {
    ReportLog getLatestTransactionCountReport();
    ReportLog getLatestScheduledTransactionsCountReport();
    ReportLog getLatestDailyInterestReport();
}