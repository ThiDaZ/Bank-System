package lk.thidas.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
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

        transactionService.allTransactionsRecordsByUserName("Bobby");

//        List<Transactions> transactionsList = transactionService.allTransactionsRecordsByUserName("Bobby");
//        for(Transactions transactions : transactionsList){
//            System.out.println("Transaction Id: " + transactions.getId());
//        }

//        customerService.getAllCustomer();
//
//        Customer customer = customerService.getCustomerByUsername("Bobby");
//        double interestRate = accountService.getInterestRate();
//
//        System.out.println("Customer Full Name:" + customer.getFirstName() + " " + customer.getLastName());
//        System.out.println("Interest Rate: " + interestRate);

//        accountService.getAccountById()

    }
}
