<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %><!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thêm Nhân Viên Mới</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-header bg-success text-white">
                    <h5 class="mb-0">Thêm Nhân Viên Mới</h5>
                </div>
                <div class="card-body">

                    <form action="add-employee" method="post">

                        <div class="mb-3">
                            <label class="form-label">Họ và Tên</label>
                            <input type="text" name="fullName" class="form-control" required placeholder="Nhập tên nhân viên...">
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Email (Tài khoản)</label>
                            <input type="email" name="email" class="form-control" required placeholder="name@congty.com">
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Mật khẩu khởi tạo</label>
                            <input type="password" name="password" class="form-control" required>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Phòng Ban</label>
                                <select name="departmentId" class="form-select">
                                    <option value="1">Phòng IT</option>
                                    <option value="2">Phòng HR</option>
                                    <option value="3">Phòng Sales</option>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Cấp bậc (Quyền)</label>
                                <select name="roleId" class="form-select">
                                    <option value="3">Nhân viên thường</option>
                                    <option value="2">Quản lý</option>
                                    <option value="1">Admin</option>
                                </select>
                            </div>
                        </div>

                        <div class="d-flex justify-content-between mt-4">
                            <a href="employee-list" class="btn btn-outline-secondary">Quay lại danh sách</a>
                            <button type="submit" class="btn btn-success">Lưu Nhân Viên</button>
                        </div>

                    </form>

                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>