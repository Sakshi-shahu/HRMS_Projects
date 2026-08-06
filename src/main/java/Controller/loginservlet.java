package Controller;

import Authservice.Auth;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.EmployeeClass;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;

@WebServlet("/logins")
public class loginservlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email=req.getParameter("email");
        String pass=req.getParameter("pass");
        resp.setContentType("text/html");
        PrintWriter out=resp.getWriter();
        EmployeeClass ss= null;
        EmployeeClass ss1= null;
        try {
            ss= Auth.AdminSingin(email,pass);
            ss1=Auth.EmployeeSingIn(email,pass);
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }

        if(ss!=null){
          HttpSession session= req.getSession();
          session.setAttribute("Employee",ss);
          RequestDispatcher dispatcher = req.getRequestDispatcher("Dashboard.jsp");
          dispatcher.forward(req,resp);
          //String name=(String) session.getAttribute("name");
         // out.println("success login   "+name);

      } else if (ss1!=null) {

            System.out.println("Before Session ID = " + ss1.getId());

            HttpSession session = req.getSession();
            session.setAttribute("Employee", ss1);
            RequestDispatcher dispatcher = req.getRequestDispatcher("Dashboard.jsp");
            dispatcher.forward(req,resp);

        } else{
            out.println("incoreect password");
        }

    }
}
