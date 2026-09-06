<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ taglib prefix="c"
           uri="jakarta.tags.core" %>

<!DOCTYPE html>

<html lang="vi">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>Đăng ký</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet">

</head>

<body class="bg-primary">

<div class="container py-5">

    <div class="row justify-content-center">

        <div class="col-md-6 col-lg-5">

            <div class="card shadow">

                <div class="card-body p-4">

                    <h2 class="mb-4">
                        Đăng ký tài khoản
                    </h2>

                    <c:if test="${not empty alert}">

                        <div class="alert alert-danger">

                            <c:out value="${alert}"/>

                        </div>

                    </c:if>

                    <form method="post"
                          action="${pageContext.request.contextPath}/register">

                        <div class="mb-3">

                            <label class="form-label">
                                Username
                            </label>

                            <input name="username"
                                   class="form-control"
                                   value="<c:out value='${formUser.userName}'/>"
                                   minlength="3"
                                   maxlength="100"
                                   required>

                            <div class="text-danger small">
                                <c:out value="${errors.username}"/>
                            </div>

                        </div>

                        <div class="mb-3">

                            <label class="form-label">
                                Email
                            </label>

                            <input type="email"
                                   name="email"
                                   class="form-control"
                                   value="<c:out value='${formUser.email}'/>"
                                   maxlength="255"
                                   required>

                            <div class="text-danger small">
                                <c:out value="${errors.email}"/>
                            </div>

                        </div>

                        <div class="mb-3">

                            <label class="form-label">
                                Họ tên
                            </label>

                            <input name="fullname"
                                   class="form-control"
                                   value="<c:out value='${formUser.fullName}'/>"
                                   maxlength="255">

                            <div class="text-danger small">
                                <c:out value="${errors.fullname}"/>
                            </div>

                        </div>

                        <div class="mb-3">

                            <label class="form-label">
                                Mật khẩu
                            </label>

                            <input type="password"
                                   name="password"
                                   class="form-control"
                                   minlength="6"
                                   required>

                            <div class="text-danger small">
                                <c:out value="${errors.password}"/>
                            </div>

                        </div>

                        <div class="mb-3">

                            <label class="form-label">
                                Xác nhận mật khẩu
                            </label>

                            <input type="password"
                                   name="confirmPassword"
                                   class="form-control"
                                   minlength="6"
                                   required>

                            <div class="text-danger small">
                                <c:out value="${errors.confirmPassword}"/>
                            </div>

                        </div>

                        <button type="submit"
                                class="btn btn-primary w-100">

                            Đăng ký và nhận OTP

                        </button>

                    </form>

                    <div class="text-center mt-3">

                        <a href="${pageContext.request.contextPath}/login">
                            Đăng nhập
                        </a>

                    </div>

                </div>

            </div>

        </div>

    </div>

</div>

</body>

</html>