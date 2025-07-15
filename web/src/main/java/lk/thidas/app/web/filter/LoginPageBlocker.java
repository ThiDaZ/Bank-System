package lk.thidas.app.web.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebFilter("/index.jsp")
public class LoginPageBlocker implements Filter {
    @Override
    public void doFilter(ServletRequest req, ServletResponse resp, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpReq = (HttpServletRequest) req;
        HttpServletResponse httpResp = (HttpServletResponse) resp;

        if (httpReq.getUserPrincipal() != null) {
            if (httpReq.isUserInRole("ADMIN")) {
                httpResp.sendRedirect(httpReq.getContextPath() + "/admin/index.jsp");
                return;
            } else {
                httpResp.sendRedirect(httpReq.getContextPath() + "/user/index.jsp");
                return;
            }
        }

        chain.doFilter(req, resp);
    }
}

