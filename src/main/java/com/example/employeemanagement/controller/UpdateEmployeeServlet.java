package com.example.employeemanagement.controller;

import com.example.employeemanagement.config.DBContext;
import com.example.employeemanagement.model.Employee;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet(name = "UpdateEmployeeServlet", value = "/update-employee")
public class UpdateEmployeeServlet extends HttpServlet {
    @Override
    protected void doGet(jakarta.servlet.http.HttpServletRequest request, jakarta.servlet.http.HttpServletResponse response) throws jakarta.servlet.ServletException, java.io.IOException {
        String idString = request.getParameter("id");
        if (idString != null && !idString.isEmpty()) {
            try {
                int id = Integer.parseInt(idString);
                Connection conn = DBContext.getConnection();
                String sql = "SELECT * FROM Employees WHERE id = ?";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setInt(1, id);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    Employee employee = new Employee(
                            rs.getInt("id"),
                            rs.getString("full_name"),
                            rs.getString("email"),
                            rs.getString("password"),
                            rs.getInt("department_id"),
                            rs.getInt("role_id")
                    );
                    request.setAttribute("nhanVienSua", employee);
                    request.getRequestDispatcher("update-employee.jsp").forward(request, response);
                } else {
                    response.sendRedirect("employee-list");
                }
                conn.close();
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("employee-list");
            }
        }
    }
    @Override
    protected void doPost(jakarta.servlet.http.HttpServletRequest request, jakarta.servlet.http.HttpServletResponse response) throws jakarta.servlet.ServletException, java.io.IOException {
        request.setCharacterEncoding("UTF-8");
        int id = Integer.parseInt(request.getParameter("id"));
        String fullname = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        int departmentId = Integer.parseInt(request.getParameter("departmentId"));
        int roleId = Integer.parseInt(request.getParameter("roleId"));
        try {
            Connection conn = DBContext.getConnection();
            String sql = "UPDATE Employees SET full_name = ?, email = ?, password = ?, department_id = ?, role_id = ? WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, fullname);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setInt(4, departmentId);
            ps.setInt(5, roleId);
            ps.setInt(6, id);
            ps.executeUpdate();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        response.sendRedirect("employee-list");
    }
}
