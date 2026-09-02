<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<title>Đăng ký</title>
<style>
body{font-family:Arial;background:#0797e3;margin:0;padding:50px}
.box{max-width:450px;margin:auto;background:#fff;padding:25px;border-radius:5px}
input{box-sizing:border-box;width:100%;padding:10px;margin:6px 0 15px;border:1px solid #ccc}
button{width:100%;padding:11px;border:0;background:#0797e3;color:white;cursor:pointer}
.error{color:#c33}.links{text-align:center;margin-top:15px}
</style>
</head>
<body>
<div class="box">
<h2>Đăng ký tài khoản</h2>

<c:if test="${not empty alert}">
<p class="error"><c:out value="${alert}"/></p>
</c:if>

<form method="post" action="${pageContext.request.contextPath}/register">
<label>Username</label>
<input name="username" required>

<label>Email</label>
<input type="email" name="email" required>

<label>Họ tên</label>
<input name="fullname">

<label>Mật khẩu</label>
<input type="password" name="password" required>

<label>Xác nhận mật khẩu</label>
<input type="password" name="confirmPassword" required>

<button type="submit">Đăng ký và nhận OTP</button>
</form>

<div class="links">
<a href="${pageContext.request.contextPath}/login">Đăng nhập</a>
</div>
</div>
</body>
</html>