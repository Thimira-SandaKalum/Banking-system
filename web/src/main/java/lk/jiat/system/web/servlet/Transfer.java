package lk.jiat.system.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.system.core.service.fundTransferService;

import java.io.IOException;

@WebServlet("/customer/transfer")
public class Transfer extends HttpServlet {

    @EJB
    private fundTransferService fundTransferService;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String sourceAccountNumber = request.getParameter("sourceAccountNo");
        String destinationAccountNumber = request.getParameter("destinationAccountNo");
        String amount = request.getParameter("amount");

        System.out.println("sourceAccountNumber: " + sourceAccountNumber + " destinationAccountNumber: " + destinationAccountNumber + " amount: " + amount);

        fundTransferService.normalFundTransfer(sourceAccountNumber,destinationAccountNumber,Double.parseDouble(amount));

        response.sendRedirect(request.getContextPath() + "/customer/index.jsp");
    }
}
