package Controller;

import Authservice.Auth;
import Dau.EmployeeDao;
import jakarta.mail.MessagingException;
import jakarta.servlet.RequestDispatcher;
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


@WebServlet("/employee")
public class EmployeeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            req.setAttribute("employees", EmployeeDao.ListofEmployee());
            RequestDispatcher dispatcher = req.getRequestDispatcher("Employee.jsp");
            dispatcher.forward(req,resp);
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name=req.getParameter("name");
        String email=req.getParameter("email");
        String dept=req.getParameter("department");
        double salary= Double.parseDouble(req.getParameter("salary"));

        resp.setContentType("text/html");
        PrintWriter out = resp.getWriter();

        try {
            Auth.addEmp(name,email,dept,salary, Role.EMPLOYEE);
            resp.sendRedirect("employee");


        } catch (SQLException e) {
            throw new RuntimeException(e);
        } catch (MessagingException e) {
            throw new RuntimeException(e);
        }
    }
}
