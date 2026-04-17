package com.example.employeemanagement.model;

public class Employee {
    private int id;
    private String fullName;
    private String email;
    private String password;
    private int departmentId;
    private int roleId;

    // 1. Constructor rỗng (Bắt buộc)
    public Employee() {
    }

    // 2. Constructor đầy đủ
    public Employee(int id, String fullName, String email, String password, int departmentId, int roleId) {
        this.id = id;
        this.fullName = fullName;
        this.email = email;
        this.password = password;
        this.departmentId = departmentId;
        this.roleId = roleId;
    }

    // 3. Getter và Setter (Alt + Insert -> Getter and Setter)
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public int getDepartmentId() { return departmentId; }
    public void setDepartmentId(int departmentId) { this.departmentId = departmentId; }

    public int getRoleId() { return roleId; }
    public void setRoleId(int roleId) { this.roleId = roleId; }
}