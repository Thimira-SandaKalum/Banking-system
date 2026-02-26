package lk.jiat.system.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.system.core.entity.Account;
import lk.jiat.system.core.entity.Customer;
import lk.jiat.system.core.entity.User;
import lk.jiat.system.core.entity.UserType;
import lk.jiat.system.core.service.AccountService;
import lk.jiat.system.core.service.CustomerService;
import lk.jiat.system.core.service.UserService;

import java.io.IOException;

@WebServlet("/admin/addUser")
public class AddUser extends HttpServlet {

    @EJB
    private UserService userService;

    @EJB
    private AccountService accountService;

    @EJB
    private CustomerService customerService;


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String address = request.getParameter("address");
        String contact = request.getParameter("contactNo");

        System.out.println(name + " " + email + " " + password + " " + address + " " + contact );

        User user = new User(email, password, UserType.CUSTOMER);
        user = userService.registerUser(user);

        Customer customer = new Customer(name,contact,address,user);
        customer = customerService.registerCustomer(customer);

        Account account = new Account();
        account.setCustomer(customer);
        account.setAccountNo(accountService.generateAccountNo());
        account.setBalance(0.0);

        accountService.createAccount(account);

        response.sendRedirect(request.getContextPath() + "/admin/index.jsp");

    }
}
