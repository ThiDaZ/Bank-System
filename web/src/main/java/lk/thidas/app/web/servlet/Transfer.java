package lk.thidas.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.thidas.app.core.exception.AccountNotFoundException;
import lk.thidas.app.core.exception.InsufficientFundsException;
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

        try {
            transactionService.transferMoney(fromAccount, toAccount, amount);
            System.out.println("Transaction Completed");

            resp.sendRedirect(req.getContextPath() + "user/index.jsp");
        } catch (AccountNotFoundException | InsufficientFundsException e) {
            System.out.println("SERVLET EXCEPTION:");
            System.out.println(e.getMessage());
        } catch (Exception e) {
            System.out.println(e.getMessage());
//            resp.sendRedirect(req.getContextPath()+"/index.jsp");
        }
    }
}
