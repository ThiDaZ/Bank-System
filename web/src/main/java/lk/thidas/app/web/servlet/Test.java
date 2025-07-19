package lk.thidas.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.thidas.app.core.dto.AccountListDTO;
import lk.thidas.app.core.model.Account;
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

       List<AccountListDTO> accountList = accountService.getAllAccountListDTO();
       System.out.println(accountList);
       for(AccountListDTO account:accountList){
           System.out.println(account.getAccountNo());
           System.out.println(account.getFullName());
           System.out.println(account.getBalance());

       }


    }
}
