package com.example.employeemanagement.config;

import java.sql.Connection;
import java.sql.SQLException;

public class DBContext {
        private static final String URL = "jdbc:sqlserver://localhost:1433;databaseName=EmployeeManagement;encrypt=true;trustServerCertificate=true";
        private static final String USER = "sa";
        private static final String PASSWORD = "123456";

        public static Connection getConnection() {
            try {
                Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
                return java.sql.DriverManager.getConnection(URL, USER, PASSWORD);
            } catch (ClassNotFoundException | SQLException e) {
                System.out.println("Lỗi kết nối SQL!" + e.getMessage());
                return null;
            }
        }
    }
