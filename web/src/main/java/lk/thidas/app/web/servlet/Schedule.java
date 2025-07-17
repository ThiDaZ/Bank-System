package lk.thidas.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.thidas.app.core.exception.AccountNotFoundException;
import lk.thidas.app.core.exception.InsufficientFundsException;
import lk.thidas.app.core.exception.ScheduleFailedException;

import lk.thidas.app.core.service.SchedulerTransactionService;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;

@WebServlet("/schedule")
public class Schedule extends HttpServlet {

    @EJB
    private SchedulerTransactionService schedulerTransactionService;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String fromAccount = req.getParameter("fromAccount");
        String toAccount = req.getParameter("toAccount");
        double amount = Double.parseDouble(req.getParameter("amount"));
        String dateTimeStr = req.getParameter("dateTime");

        if (fromAccount == null || toAccount == null || fromAccount.isBlank() || toAccount.isBlank()) {
            throw new ScheduleFailedException("Account numbers must not be null or empty");
        } else if (amount <= 0) {
            throw new ScheduleFailedException("Transfer amount must be positive");
        } else if (fromAccount.length() != 10 || toAccount.length() != 10) {
            throw new ScheduleFailedException("Account numbers must be 10 digits long");
        } else if (fromAccount.equals(toAccount)) {
            throw new ScheduleFailedException("Recipient and sender accounts must not be same");
        }else if(dateTimeStr == null || dateTimeStr.isBlank()){
            throw new ScheduleFailedException("Scheduled date must not be null or empty");
        }

        LocalDateTime scheduledDateTime;

        try {
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");

            scheduledDateTime = LocalDateTime.parse(dateTimeStr, formatter);
            ;
        } catch (DateTimeParseException e) {
            throw new ScheduleFailedException("Invalid date-time format. Use yyyy-MM-dd'T'HH:mm");
        }

        if (scheduledDateTime.isBefore(LocalDateTime.now())) {
            throw new ScheduleFailedException("Scheduled date must be in the future");
        }

        System.out.println("From Account: " + fromAccount);
        System.out.println("To Account: " + toAccount);
        System.out.println("Amount: " + amount);
        System.out.println("Scheduled Date: " + scheduledDateTime);

        try {
            schedulerTransactionService.scheduleTransaction(scheduledDateTime, toAccount, fromAccount, amount);
            System.out.println("Transaction Scheduled");
            req.getSession().setAttribute("scheduled", true);
            resp.sendRedirect(req.getContextPath() + "/user/schedule.jsp");
        } catch (AccountNotFoundException e) {
            throw new ScheduleFailedException("Invalid account number");
        } catch (InsufficientFundsException e) {
            throw new ScheduleFailedException("Insufficient funds to transfer the amount: " + amount);
        } catch (Exception e) {
            System.out.println(e.getMessage());
            throw new ScheduleFailedException("An error occurred while transferring the amount: " + amount);
        }

    }
}
