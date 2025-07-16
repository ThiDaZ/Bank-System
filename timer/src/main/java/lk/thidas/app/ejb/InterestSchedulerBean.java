package lk.thidas.app.ejb;

import jakarta.ejb.EJB;
import jakarta.ejb.Schedule;
import jakarta.ejb.Stateless;
import lk.thidas.app.core.model.Account;
import lk.thidas.app.core.model.InterestType;
import lk.thidas.app.core.service.AccountService;
import lk.thidas.app.core.service.InterestSchedulerService;
import lk.thidas.app.core.service.TransactionService;

import java.util.List;
import java.util.logging.Logger;

@Stateless
public class InterestSchedulerBean  implements InterestSchedulerService {

    private static final Logger logger = Logger.getLogger(InterestSchedulerBean.class.getName());

    @EJB
    private AccountService accountService;

    @EJB
    private TransactionService transactionService;

    @Override
    @Schedule(hour = "0", minute = "0", second = "0", persistent = true)
    public void calculateDailyInterest() {
        List<Account> accountList = accountService.getAllAccount();
        logger.info("Calculating interest for " + accountList.size() + " accounts");
        for (Account account : accountList) {
            try {
                transactionService.addInterest(account, InterestType.SAVINGS);
            } catch (Exception e) {
                logger.warning("Failed to apply interest to account " + account.getAccountNumber() + ": " + e.getMessage());
            }
        }
    }
}
