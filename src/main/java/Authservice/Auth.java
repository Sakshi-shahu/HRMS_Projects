package Authservice;

import Dau.EmployeeDao;
import jakarta.mail.MessagingException;
import model.EmployeeClass;
import model.Role;
import model.passwordhash;

import java.sql.SQLException;

public class Auth {

    public static EmployeeClass addEmp(String name, String email, String department, double salary, Role role) throws SQLException, MessagingException {
        EmployeeClass employeeClass = EmployeeDao.create(name, email, department, salary, role);
        return employeeClass;
    }


    public static EmployeeClass AdminSingin(String email, String pass) throws SQLException {
        EmployeeClass employeeClass = EmployeeDao.AdminLogin(email, passwordhash.hash(pass));
        return employeeClass;
    }

    public static EmployeeClass ChangePass(int id, String newPassword) throws Exception {

        EmployeeClass employee = EmployeeDao.FindbyId(id);

        if (employee == null) {
            throw new Exception("Employee Not Found");
        }
        String defaultPassword = employee.getPassword();

        if (newPassword.equals(defaultPassword)) {
            return  null;
        }
        String hashedPassword = passwordhash.hash(newPassword);
        if (employee.isChangepassword()) {
            if (hashedPassword.equals(employee.getPassword())) {
                return  null;
            }

        }
        return EmployeeDao.ChangePassword(id, hashedPassword);

    }



    public static EmployeeClass EmployeeSingIn(String email, String pass) throws SQLException {
        EmployeeClass employee = EmployeeDao.EmployeeLogin(email, pass);
        if(employee == null){
            return null;
        }
        boolean changed = EmployeeDao.IsPasswordChanged(employee.getId());
        if(!changed){
            return employee;
        }
        else{return employee;

        }

    }


    public static EmployeeClass UpdateProfile(int id, String name, String email) throws SQLException {
        return EmployeeDao.UpdateProfile(id, name, email);
    }

}