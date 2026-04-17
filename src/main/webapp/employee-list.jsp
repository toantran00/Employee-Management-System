<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
	<meta charset="UTF-8">
	<title>Danh sach nhan vien</title>
	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
	<div class="container">
		<a class="navbar-brand" href="#">FSoft Intern Project</a>
		<div class="d-flex text-white align-items-center">
			<span class="me-3">Xin chào, <strong>${USER_LOGGED_IN.fullName}</strong>!</span>
			<a href="logout" class="btn btn-danger btn-sm">Đăng Xuất</a>
		</div>
	</div>
</nav>

<div class="container">
	<div class="card shadow-sm">
		<div class="card-header bg-white d-flex justify-content-between align-items-center">
			<h4 class="mb-0 text-primary">Danh Sách Nhân Sự</h4>
			<a href="add-employee" class="btn btn-success"> + Thêm Nhân Viên Mới</a>
		</div>
		<div class="card-body">

			<table class="table table-bordered table-hover mt-3">
				<thead class="table-secondary text-center">
				<tr>
					<th>ID</th>
					<th>Họ Tên</th>
					<th>Email</th>
					<th>Phòng Ban</th>
					<th>Quyền</th>
					<th>Hành động</th>
				</tr>
				</thead>
				<tbody>
				<c:forEach items="${danhSachNV}" var="emp">
					<tr class="text-center align-middle">
						<td>${emp.id}</td>
						<td class="text-start">${emp.fullName}</td>
						<td>${emp.email}</td>
						<td>${emp.departmentId}</td>
						<td>${emp.roleId}</td>
						<td>
							<a href="update-employee?id=${emp.id}" class="btn btn-warning btn-sm">Sửa</a>
							<a href="delete-employee?id=${emp.id}" class="btn btn-outline-danger btn-sm" onclick="return confirm('Ông có chắc chắn muốn đuổi việc nhân viên ID = ${emp.id} này không?');">Xóa</a>
						</td>
					</tr>
				</c:forEach>
				</tbody>
			</table>

		</div>
	</div>
</div>

</body>
</html>
