<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Cập Nhật Nhân Viên</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-header bg-warning text-dark">
                    <h5 class="mb-0">Cập Nhật Thông Tin Nhân Viên</h5>
                </div>
                <div class="card-body">

                    <form action="update-employee" method="post">
                        <input type="hidden" name="id" value="${nhanVienSua.id}">

                        <div class="mb-3">
                            <label class="form-label">Họ và Tên</label>
                            <input type="text" name="fullName" class="form-control" required value="${nhanVienSua.fullName}">
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Email (Tài khoản)</label>
                            <input type="email" name="email" class="form-control" required value="${nhanVienSua.email}">
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Mật khẩu</label>
                            <input type="text" name="password" class="form-control" required value="${nhanVienSua.password}">
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Phòng Ban (1:IT, 2:HR, 3:Sales)</label>
                                <input type="number" name="departmentId" class="form-control" required value="${nhanVienSua.departmentId}">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Cấp bậc (1:Admin, 2:QL, 3:NV)</label>
                                <input type="number" name="roleId" class="form-control" required value="${nhanVienSua.roleId}">
                            </div>
                        </div>

                        <div class="d-flex justify-content-between mt-4">
                            <a href="employee-list" class="btn btn-outline-secondary">Hủy bỏ</a>
                            <button type="submit" class="btn btn-warning">Lưu Thay Đổi</button>
                        </div>
                    </form>

                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>