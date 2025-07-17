package lk.thidas.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.thidas.app.core.dto.ScheduleHistory;
import lk.thidas.app.core.dto.TransactionHistory;
import lk.thidas.app.core.model.Transactions;
import lk.thidas.app.core.service.AccountService;
import lk.thidas.app.core.service.CustomerService;
import lk.thidas.app.core.service.TransactionService;

import java.io.IOException;
import java.util.List;

@WebServlet("/test")
public class Test extends HttpServlet {

    @EJB
    private AccountService accountService;

    @EJB
    private CustomerService customerService;

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        List<ScheduleHistory> transactions = transactionService.allScheduledRecordsByUserName("Bobby");
        for (ScheduleHistory trxHistory : transactions) {
            System.out.println(
                    "-------------------------" +
                            "\nID: " + trxHistory.getId() +
                            "\nDATE: " + trxHistory.getScheduledDate() +
                            "\nTIME: " + trxHistory.getScheduledTime() +
                            "\nRECIPIENT: " + trxHistory.getRecipient() +
                            "\nSTATUS: " + trxHistory.getStatus() +
                            "\nAMOUNT: " + trxHistory.getAmount()
            );
        }


    }
}
