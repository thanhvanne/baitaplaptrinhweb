<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<title>Đặt lại mật khẩu</title>
<style>
body{font-family:Arial;background:#0797e3;padding:70px}
.box{max-width:420px;margin:auto;background:white;padding:25px}
input,button{box-sizing:border-box;width:100%;padding:10px;margin:7px 0 14px}
button{border:0;background:#0797e3;color:white}.error{color:red}
</style>
</head>
<body>
<div class="box">

<h2>Đặt lại mật khẩu</h2>

<c:if test="${not empty alert}">
<p class="error"><c:out value="${alert}"/></p>
</c:if>

<form method="post" action="${pageContext.request.contextPath}/reset-password">

<label>OTP</label>
<input name="otp" maxlength="6" required>

<label>Mật khẩu mới</label>
<input type="password" name="password" required>

<label>Xác nhận mật khẩu</label>
<input type="password" name="confirmPassword" required>

<button>Đổi mật khẩu</button>
</form>

</div>
</body>
</html>