package lk.thidas.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.thidas.app.core.dto.AccountRegisterDTO;
import lk.thidas.app.core.exception.AccountCreateException;
import lk.thidas.app.core.model.Account;
import lk.thidas.app.core.model.Customer;
import lk.thidas.app.core.model.User;
import lk.thidas.app.core.service.AccountRegistrationService;
import lk.thidas.app.core.service.AccountService;
import lk.thidas.app.core.service.CustomerService;
import lk.thidas.app.core.service.UserService;

import java.io.IOException;

@WebServlet("/createAccount")
public class CreateAccount extends HttpServlet {

    @EJB
    private UserService userService;

    @EJB
    private CustomerService customerService;

    @EJB
    private AccountService accountService;

    @EJB
    private AccountRegistrationService accountRegistrationService;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        String firstName = req.getParameter("first-name");
        String lastName = req.getParameter("last-name");
        String address = req.getParameter("address");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");

        double deposit = Double.parseDouble(req.getParameter("opening-deposit"));

        if (username.isBlank() || password.isBlank() || firstName.isBlank() || lastName.isBlank() || address.isBlank() || email.isBlank() || phone.isBlank()) {
            throw new AccountCreateException("All fields must not be blank");
        } else if (username.length() < 4 || username.length() > 10) {
            throw new AccountCreateException("Username must be 4-10 characters long");
        } else if (deposit < 500) {
            throw new AccountCreateException("Opening deposit must be greater than 500");
        }

        try {

            AccountRegisterDTO registerDTO = new AccountRegisterDTO(
                    username, password, firstName, lastName, address, email, phone, deposit
            );

            accountRegistrationService.registerNewAccount(registerDTO);

//            User user = userService.addUser(username, password);
//            Customer customer = customerService.createCustomer(user, firstName, lastName, address, phone, email);
//            Account account = accountService.createAccount(customer, deposit);

//            System.out.println(
//                    "---- created new account ----" +
//                            "\nusername : " + user.getUsername() +
//                            "\npassword : " + user.getPassword() +
//                            "\nfull Name : " + customer.getFirstName() + " " + customer.getLastName() +
//                            "\naddress : " + customer.getAddress() +
//                            "\nphone : " + customer.getPhoneNumber() +
//                            "\nemail : " + customer.getEmail() +
//                            "\naccount number : " + account.getAccountNumber() +
//                            "\nopening balance : " + account.getBalance() +
//                            "\ncreated at : " + account.getCreatedAt()
//            );
        } catch (AccountCreateException e) {
            throw new AccountCreateException("An error occurred while creating the account: " + e.getMessage());
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
}
