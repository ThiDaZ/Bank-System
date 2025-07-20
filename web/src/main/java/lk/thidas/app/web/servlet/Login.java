package lk.thidas.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.inject.Inject;
import jakarta.security.enterprise.AuthenticationStatus;
import jakarta.security.enterprise.SecurityContext;
import jakarta.security.enterprise.authentication.mechanism.http.AuthenticationParameters;
import jakarta.security.enterprise.credential.UsernamePasswordCredential;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.thidas.app.core.exception.LoginFailedException;
import lk.thidas.app.core.model.User;
import lk.thidas.app.core.model.UserRole;
import lk.thidas.app.core.service.UserService;

import java.io.IOException;

@WebServlet("/login")
public class Login extends HttpServlet {

    @Inject
    private SecurityContext securityContext;

    @EJB
    private UserService userService;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        AuthenticationParameters params = AuthenticationParameters
                .withParams()
                .credential(new UsernamePasswordCredential(username, password));

        AuthenticationStatus status = securityContext.authenticate(req, resp, params);

        if (status == AuthenticationStatus.SUCCESS) {
            System.out.println("Authentication successful for user: " + username);
            System.out.println("User principal: " + req.getUserPrincipal());

            req.getSession(true);

            User user = userService.getUserByUsername(username);
            boolean isAdmin = (user != null && user.getUserRole() == UserRole.ADMIN);

            System.out.println("Is in ADMIN role (from UserService): " + isAdmin);
            System.out.println("Is in ADMIN role (from request): " + req.isUserInRole("ADMIN"));

            if (isAdmin) {
                System.out.println("ADMIN pass - redirecting to admin panel");
                resp.sendRedirect(req.getContextPath() + "/admin/index.jsp");
            } else {
                System.out.println("USER pass - redirecting to user panel");
                resp.sendRedirect(req.getContextPath() + "/user/index.jsp");
            }
        } else {
            throw new LoginFailedException("Invalid username or password");
        }

    }

}
