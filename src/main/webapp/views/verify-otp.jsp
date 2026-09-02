<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<title>Xác nhận OTP</title>
<style>
body{font-family:Arial;background:#0797e3;padding:80px}
.box{max-width:400px;margin:auto;background:white;padding:25px}
input,button{box-sizing:border-box;width:100%;padding:11px;margin-top:10px}
button{background:#0797e3;color:white;border:0}.error{color:red}
</style>
</head>
<body>
<div class="box">
<h2>Kích hoạt tài khoản</h2>
<p>Nhập OTP đã được gửi tới email của bạn.</p>

<c:if test="${not empty alert}">
<p class="error"><c:out value="${alert}"/></p>
</c:if>

<form method="post" action="${pageContext.request.contextPath}/verify-otp">
<input name="otp" maxlength="6" placeholder="Nhập OTP" required>
<button type="submit">Xác nhận OTP</button>
</form>
</div>
</body>
</html>