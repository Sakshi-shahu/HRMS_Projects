package Dau;

import Dbconnection.dbconn;
import jakarta.mail.MessagingException;
import model.EmployeeClass;
import model.Role;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

public class EmployeeDao {

    public static String EmpployeeID() throws SQLException {
        Random random = new Random();
        String customerId;

        do {
            int number = 10000 + random.nextInt(90000);
            customerId = "EMP" + number;
        } while (EmployeeExits(customerId));

        return customerId;
    }


    public static String passwordgenerate(String name) throws SQLException {
        Random random = new Random();
        String EmpID;
        String prefix = name.substring(0, Math.min(3, name.length())).toUpperCase();
        do {
            int number = 10000 + random.nextInt(90000);

            EmpID = prefix + number;
        }
        while ((EmployeeExits(EmpID)));
        return EmpID;
    }

    public static boolean EmployeeExits(String empid) throws SQLException {
        String sql = "select * from employee where empid=? ";

        try (Connection connection = dbconn.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, empid);
            ResultSet rs = statement.executeQuery();
            return rs.next();
        }

    }


    public static EmployeeClass create(String name, String email, String department, double salary, Role role) throws SQLException, MessagingException {

        String empId = EmpployeeID();
        String pass = passwordgenerate(name);

        String sql = "insert into employee(empid,name,email,dept,role,salary,password) values (?,?,?,?,?,?,?) ";
        try (Connection connection = dbconn.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
            statement.setString(1, empId);
            statement.setString(2, name);
            statement.setString(3, email);
            statement.setString(4, department);
            statement.setString(5, role.name());
            statement.setDouble(6, salary);
            statement.setString(7, pass);
            statement.executeUpdate();
            String subject = "Employee Login Details";

            String message =
                    "Welcome " + name + "\n\n" +
                            "Employee ID : " + empId + "\n" +
                            "Password : " + pass + "\n\n" +
                            "Please change your password after first login.";

            mailsender.sendMail(email, subject, message);

            try (ResultSet keys = statement.getGeneratedKeys()) {

                if (keys.next()) {

                    int id = keys.getInt(1);

                    EmployeeClass employeeClass = FindbyId(id);

                    if (employeeClass == null) {
                        System.out.println("Employee not found after insert");
                    }

                    return employeeClass;

                } else {
                    System.out.println("ID not generated after insert");
                }
            }
        }
        return null;
    }



    public static EmployeeClass FindbyId(int id) throws SQLException {

        String sql = "SELECT * FROM employee WHERE id=?";

        try (Connection connection = dbconn.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, id);

            try (ResultSet resultSet = statement.executeQuery()) {

                if (resultSet.next()) {

                    EmployeeClass employee = map(resultSet);

                    employee.setId(resultSet.getInt("id"));
                    employee.setPassword(resultSet.getString("password"));
                    return employee;
                }
            }
        }

        return null;
    }

    public static EmployeeClass AdminLogin(String email,String pass) throws SQLException {
        String sql = "select * from employee where email=? and password=?";
        try (Connection connection = dbconn.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, email);
            statement.setString(2, pass);
            try (ResultSet resultSet = statement.executeQuery()) {
                return resultSet.next() ? map(resultSet) : null;
            }
        }

    }


    public static EmployeeClass EmployeeLogin(String email,String pass) throws SQLException {
        String sql = "select * from employee where email=? and password=?";
        try (Connection connection = dbconn.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, email);
            statement.setString(2, pass);
            ResultSet resultSet = statement.executeQuery();

            if (resultSet.next()) {
                EmployeeClass employee = map(resultSet);
                employee.setId(resultSet.getInt("id"));
                employee.setPassword(resultSet.getString("password"));
                employee.setChangepassword(resultSet.getBoolean("change_password"));

                return employee;
            }
        }

        return null;
    }

    public static EmployeeClass ChangePassword(int id,String NewPassWord)throws SQLException {
        String sql = "update employee set password=?,change_password=true where id=?";
        try (Connection connection = dbconn.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1,NewPassWord);
            statement.setInt(2,id);

            int rows = statement.executeUpdate();

            System.out.println("Rows Updated = " + rows);
            System.out.println("ID = " + id);
            System.out.println("Password = " + NewPassWord);

            if (rows > 0) {
                return FindbyId(id);
            }

        }

        return null;
    }

    public static boolean IsPasswordChanged(int id) throws SQLException {
        String sql = "SELECT change_password FROM employee WHERE id=?";
        try (Connection con = dbconn.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getBoolean("change_password");
            }
        }

        return false;
    }

public static List<EmployeeClass> ListofEmployee() throws SQLException {

    List<EmployeeClass> list=new ArrayList<>();

    String sql="select empid,name,email,dept,salary,role from employee order by  created_at desc " ;

    try (Connection connection = dbconn.getConnection();
         PreparedStatement statement = connection.prepareStatement(sql);
         ResultSet rs = statement.executeQuery()) {
        while (rs.next()) {
            list.add(map(rs));
        }
    }
    return list;
}


    public static EmployeeClass UpdateProfile(int id, String name, String email) throws SQLException {

        System.out.println("Updating ID = " + id);

        String sql = "UPDATE employee SET name=?, email=? WHERE id=?";

        try (Connection connection = dbconn.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setString(1, name);
            statement.setString(2, email);
            statement.setInt(3, id);

            int rows = statement.executeUpdate();

            System.out.println("Rows Updated = " + rows);

            if (rows > 0) {
                return FindbyId(id);
            }
        }

        return null;
    }





    private static EmployeeClass map(ResultSet rs) throws SQLException {

        return new EmployeeClass(
                rs.getInt("id"),
                rs.getString("empid"),
                rs.getString("name"),
                rs.getString("email"),
                rs.getString("dept"),
                rs.getDouble("salary"),
                Role.valueOf(rs.getString("role"))
        );
    }




}
