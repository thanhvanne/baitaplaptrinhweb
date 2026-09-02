<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<title>Quên mật khẩu</title>
<style>
body{font-family:Arial;background:#0797e3;padding:80px}
.box{max-width:400px;margin:auto;background:white;padding:25px}
input,button{box-sizing:border-box;width:100%;padding:11px;margin:8px 0}
button{border:0;background:#0797e3;color:white}.error{color:red}
</style>
</head>
<body>
<div class="box">
<h2>Quên mật khẩu</h2>

<c:if test="${not empty alert}">
<p class="error"><c:out value="${alert}"/></p>
</c:if>

<form method="post" action="${pageContext.request.contextPath}/forgot-password">
<label>Email tài khoản</label>
<input type="email" name="email" required>
<button>Gửi OTP</button>
</form>

<a href="${pageContext.request.contextPath}/login">Quay lại đăng nhập</a>
</div>
</body>
</html>