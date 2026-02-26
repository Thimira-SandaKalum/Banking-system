package lk.jiat.system.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.system.core.entity.User;
import lk.jiat.system.core.entity.UserType;
import lk.jiat.system.core.service.UserService;

import java.io.IOException;

@WebServlet("/admin/register")
public class Register extends HttpServlet {

    @EJB
    private UserService userService;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User user = new User(email, password, UserType.ADMIN);

        user = userService.registerUser(user);


    }
}
