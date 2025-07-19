package lk.thidas.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.thidas.app.core.dto.ReceiptDTO;
import lk.thidas.app.core.exception.AccountNotFoundException;
import lk.thidas.app.core.exception.InsufficientFundsException;
import lk.thidas.app.core.exception.TransferFailedException;
import lk.thidas.app.core.service.TransactionService;

import java.io.IOException;

@WebServlet("/transfer")
public class Transfer extends HttpServlet {

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String fromAccount = req.getParameter("fromAccount");
        String toAccount = req.getParameter("toAccount");
        double amount = Double.parseDouble(req.getParameter("amount"));

        if (fromAccount == null || toAccount == null || fromAccount.isBlank() || toAccount.isBlank()) {
            throw new TransferFailedException("Account numbers must not be null or empty");
        }else if (amount <= 0) {
            throw new TransferFailedException("Transfer amount must be positive");
        }else if(fromAccount.equals(toAccount)){
            throw new TransferFailedException("Recipient and sender accounts must not be same");
        }


        System.out.println("From Account: " + fromAccount);
        System.out.println("To Account: " + toAccount);
        System.out.println("Amount: " + amount);

        try {
            ReceiptDTO receipt = transactionService.transferMoney(fromAccount, toAccount, amount);
            System.out.println("Transaction Completed");
            req.getSession().setAttribute("receipt", receipt);
            resp.sendRedirect(req.getContextPath() + "/user/transaction-success.jsp");
        } catch (AccountNotFoundException e) {
            throw new TransferFailedException("Invalid account number");
        } catch (InsufficientFundsException e) {
            throw new TransferFailedException("Insufficient funds to transfer the amount: " + amount);
        } catch (Exception e) {
            System.out.println(e.getMessage());
            throw new TransferFailedException("An error occurred while transferring the amount: " + amount);
        }
    }
}
