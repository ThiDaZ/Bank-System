package lk.thidas.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.thidas.app.core.exception.AccountNotFoundException;
import lk.thidas.app.core.model.AccountStatus;
import lk.thidas.app.core.service.AccountService;

import java.io.IOException;
import java.util.logging.Logger;

@WebServlet("/changeAccountStatus")
public class ChangeAccountStatus extends HttpServlet {

    @EJB
    private AccountService accountService;

    private static final Logger logger = Logger.getLogger(ChangeAccountStatus.class.getName());

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String accountId = req.getParameter("accountId");
        String newStatusStr = req.getParameter("newStatus");

        if (accountId == null || accountId.isEmpty() || newStatusStr == null || newStatusStr.isEmpty()) {
            req.setAttribute("error", "Account ID and new status are required");
            req.getRequestDispatcher("/admin/account-management.jsp").forward(req, resp);
            return;
        }

        try {
            Long id = Long.parseLong(accountId);
            AccountStatus newStatus = AccountStatus.valueOf(newStatusStr);

            logger.info("Changing account status for account ID: " + id + " to " + newStatus);
            accountService.changeStatusAccount(id, newStatus);

            req.getSession().setAttribute("success", "Account status successfully changed to " + newStatus);
            resp.sendRedirect(req.getContextPath() + "/admin/account-management.jsp");

        } catch (NumberFormatException e) {
            logger.warning("Invalid account ID format: " + accountId);
            req.setAttribute("error", "Invalid account ID format");
            req.getRequestDispatcher("/admin/account-management.jsp").forward(req, resp);
        } catch (IllegalArgumentException e) {
            logger.warning("Invalid account status: " + newStatusStr);
            req.setAttribute("error", "Invalid account status");
            req.getRequestDispatcher("/admin/account-management.jsp").forward(req, resp);
        } catch (AccountNotFoundException e) {
            logger.warning("Account not found: " + e.getMessage());
            req.setAttribute("error", "Account not found: " + e.getMessage());
            req.getRequestDispatcher("/admin/account-management.jsp").forward(req, resp);
        } catch (Exception e) {
            logger.severe("Error changing account status: " + e.getMessage());
            req.setAttribute("error", "Error changing account status: " + e.getMessage());
            req.getRequestDispatcher("/admin/account-management.jsp").forward(req, resp);
        }
    }
}
