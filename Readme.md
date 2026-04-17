# 🏢 Employee Management System - Java Web

Dự án Hệ thống Quản lý Nhân sự được xây dựng theo mô hình **MVC** (Model - View - Controller), sử dụng công nghệ Java Servlet/JSP và cơ sở dữ liệu SQL Server.
Đây là project áp dụng toàn bộ luồng xử lý dữ liệu thực tế, sẵn sàng cho vị trí Thực tập sinh Software Engineer.

![Java](https://img.shields.io/badge/Java-17%2B-ED8B00?style=for-the-badge&logo=java&logoColor=white)
![Servlet](https://img.shields.io/badge/Jakarta_Servlet-6.0-blue?style=for-the-badge)
![SQL Server](https://img.shields.io/badge/SQL_Server-2019-CC2927?style=for-the-badge&logo=microsoft-sql-server&logoColor=white)
![Bootstrap](https://img.shields.io/badge/Bootstrap-5.3-7952B3?style=for-the-badge&logo=bootstrap&logoColor=white)

## ✨ Tính năng nổi bật (Features)
- **Authentication:** Đăng nhập, đăng xuất có kiểm tra xác thực từ Database và lưu trữ phiên bản bằng `HttpSession`.
- **CRUD Hoàn chỉnh:** - **Create:** Thêm nhân viên mới vào hệ thống.
    - **Read:** Hiển thị danh sách nhân viên tự động lặp bằng JSTL.
    - **Update:** Lấy dữ liệu cũ và cập nhật thông tin mới.
    - **Delete:** Xóa nhân viên với cảnh báo xác nhận (JavaScript Confirm).
- **Giao diện (UI/UX):** Sử dụng Bootstrap 5 mang lại giao diện Dashboard quản trị chuyên nghiệp, Reponsive tốt.
- **Bảo mật:** Sử dụng `PreparedStatement` để phòng chống triệt để lỗi SQL Injection.

## 📂 Cấu trúc dự án (Mô hình MVC)
```text
src/main/
├── java/com/example/employeemanagement/
│   ├── config/      # Cấu hình kết nối DB (DBContext.java)
│   ├── controller/  # Bộ não điều hướng (Các file Servlet: Login, CRUD...)
│   └── model/       # Khuôn chứa dữ liệu (Employee.java)
└── webapp/          # Giao diện hiển thị (Các file JSP + HTML/CSS)