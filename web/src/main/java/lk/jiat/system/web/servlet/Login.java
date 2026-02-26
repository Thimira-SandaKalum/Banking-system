package lk.jiat.system.web.servlet;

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
import lk.jiat.system.core.entity.Account;
import lk.jiat.system.core.entity.Customer;
import lk.jiat.system.core.entity.User;
import lk.jiat.system.core.entity.UserType;
import lk.jiat.system.core.exceptions.LoginFailedException;
import lk.jiat.system.core.service.AccountService;
import lk.jiat.system.core.service.CustomerService;
import lk.jiat.system.core.service.UserService;

import java.io.IOException;
import java.util.List;
import java.util.Random;

@WebServlet("/login")
public class Login extends HttpServlet {
    @Inject
    private SecurityContext securityContext;

    @EJB
    private UserService userService;

    @EJB
    private CustomerService customerService;

    @EJB
    private AccountService accountService;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        AuthenticationParameters parameters = AuthenticationParameters.withParams()
                .credential(new UsernamePasswordCredential(email, password));

        AuthenticationStatus status = securityContext.authenticate(request, response, parameters);

        System.out.println("Authentication status: " + status);

        if (status == AuthenticationStatus.SUCCESS) {

            User user = userService.getUserByEmail(email);

            if (user.getUserType() == UserType.CUSTOMER) {

                request.getSession().setAttribute("user", user);


            }

            if (user.getUserType() == UserType.ADMIN) {
                response.sendRedirect(request.getContextPath() + "/admin/index.jsp");
            }else{
                response.sendRedirect(request.getContextPath() + "/customer/index.jsp");
            }

//            if (request.isUserInRole("ADMIN")) {
//                System.out.println("ADMIN pass");
//                response.sendRedirect(request.getContextPath() + "/admin/index.jsp");
//            } else {
//                System.out.println("USER pass");
//                response.sendRedirect(request.getContextPath() + "/customer/index.jsp");
//            }

        }else {
            throw new LoginFailedException("Invalid credentials");
        }
    }
}
