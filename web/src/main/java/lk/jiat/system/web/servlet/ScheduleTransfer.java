package lk.jiat.system.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.system.core.service.ScheduleTransferService;
import lk.jiat.system.core.service.fundTransferService;

import java.io.IOException;
import java.time.LocalDateTime;

@WebServlet("/customer/schedule-transfer")
public class ScheduleTransfer extends HttpServlet {

    @EJB
    private fundTransferService fundTransferService;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String sourceAccountNo = request.getParameter("sourceAccountNo");
        String destinationAccountNo = request.getParameter("destinationAccountNo");
        String amount = request.getParameter("amount");
        String scheduleTime = request.getParameter("scheduleTime");

        fundTransferService.scheduleFundTransfer(sourceAccountNo,destinationAccountNo,Double.parseDouble(amount), LocalDateTime.parse(scheduleTime));

        response.sendRedirect(request.getContextPath() + "/customer/index.jsp");

    }
}
