package model;

import java.time.LocalDateTime;

public class EmployeeClass {
    private int id;
    private String empid;
    private String name;
    private String email;
    private String password;
    private double salary;
    private Role role;
    private String department;
    private boolean Changepassword;
    private LocalDateTime created_at;

    public EmployeeClass(int id,String empid,String name,String email, String department,double salary, Role role) {
       this.id=id;
        this.empid=empid;
        this.name = name;
        this.email = email;
        this.department = department;
        this.salary=salary;
        this.role = role;

    }


    public boolean isChangepassword() {
        return Changepassword;
    }

    public void setChangepassword(boolean changepassword) {
        Changepassword = changepassword;
    }

    public LocalDateTime getCreated_at() {
        return created_at;
    }

    public void setCreated_at(LocalDateTime created_at) {
        this.created_at = created_at;
    }

    public String getDepartment() {
        return department;
    }

    public void setDepartment(String department) {
        this.department = department;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public Role getRole() {
        return role;
    }

    public void setRole(Role role) {
        this.role = role;
    }

    public String getEmpid() {
        return empid;
    }

    public void setEmpid(String empid) {
        this.empid = empid;
    }

    public double getSalary() {
        return salary;
    }

    public void setSalary(double salary) {
        this.salary = salary;
    }

    @Override
    public String toString() {
        return "EmployeeClass{" +
                "id=" + id +
                ", empid='" + empid + '\'' +
                ", name='" + name + '\'' +
                ", email='" + email + '\'' +
                ", password='" + password + '\'' +
                ", salary=" + salary +
                ", role=" + role +
                ", department='" + department + '\'' +
                ", Changepassword=" + Changepassword +
                ", created_at=" + created_at +
                '}';
    }
}
