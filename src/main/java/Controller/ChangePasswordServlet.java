package Controller;

import Authservice.Auth;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.EmployeeClass;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/changePassword")
public class ChangePasswordServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String newPassword = req.getParameter("newPassword");

        EmployeeClass employee = (EmployeeClass) req.getSession().getAttribute("Employee");

        System.out.println("Session Employee ID = " + employee.getId());
        if(employee == null){
            resp.sendRedirect("login.jsp");
            return;

        }
        try {
            EmployeeClass updated = Auth.ChangePass(employee.getId(), newPassword);

            if (updated == null) {
                req.setAttribute("error", "New password cannot be same as old password");
                req.getRequestDispatcher("ChangePassword.jsp").forward(req, resp);
                return;
            }
            req.getSession().setAttribute("Employee", updated);
            resp.sendRedirect("Profile.jsp");


        } catch (SQLException e) {
            throw new ServletException(e);


        } catch (Exception e) {
            throw new RuntimeException(e);
        }

    }



}