package Controller;

import Authservice.Auth;
import jakarta.mail.MessagingException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.EmployeeClass;
import model.Role;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;

@WebServlet("/profile")
public class EmployeeProfile extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        EmployeeClass emp = (EmployeeClass) req.getSession().getAttribute("Employee");

        if (emp == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        req.getRequestDispatcher("Profile.jsp").forward(req, resp);
    }


    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        EmployeeClass employee = (EmployeeClass) req.getSession().getAttribute("Employee");
        System.out.println("ID = " + employee.getId());

        resp.setContentType("text/html");
        PrintWriter out = resp.getWriter();

        try {
            Auth.UpdateProfile(employee.getId(),name, email);
            resp.sendRedirect("Profile.jsp");


        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

}