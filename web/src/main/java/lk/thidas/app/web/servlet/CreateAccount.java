package lk.thidas.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.thidas.app.core.dto.AccountRegisterDTO;
import lk.thidas.app.core.exception.AccountCreateException;
import lk.thidas.app.core.service.AccountRegistrationService;

import java.io.IOException;

@WebServlet("/createAccount")
public class CreateAccount extends HttpServlet {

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
            resp.sendRedirect(req.getContextPath() + "/admin/account-management.jsp");

        } catch (AccountCreateException e) {
            throw new AccountCreateException("An error occurred while creating the account: " + e.getMessage());
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
}
