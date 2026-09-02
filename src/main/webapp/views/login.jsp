<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Đăng nhập | ServletAssignment</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;

            display: flex;
            align-items: center;
            justify-content: center;

            padding: 20px;

            font-family: Arial, Helvetica, sans-serif;

            background: #0797e3;
        }

        .login-wrapper {
            width: 100%;
            max-width: 400px;
        }

        /* =========================
           BRAND
           ========================= */

        .brand {
            margin-bottom: 22px;

            color: white;
            text-align: center;
        }

        .brand h1 {
            margin: 0 0 7px;

            font-size: 30px;
            font-weight: 500;
        }

        .brand p {
            margin: 0;

            color: #e8f7ff;

            font-size: 13px;
        }

        /* =========================
           LOGIN CARD
           ========================= */

        .login-card {
            overflow: hidden;

            background: white;

            border: 1px solid rgba(0, 0, 0, .08);
            border-radius: 4px;

            box-shadow:
                0 4px 15px rgba(0, 0, 0, .18);
        }

        .card-header {
            padding: 19px 22px;

            border-bottom: 1px solid #ddd;

            text-align: center;
        }

        .card-header h2 {
            margin: 0;

            color: #555;

            font-size: 20px;
            font-weight: 400;
        }

        .card-header p {
            margin: 7px 0 0;

            color: #999;

            font-size: 12px;
        }

        .card-body {
            padding: 24px;
        }

        /* =========================
           ALERT
           ========================= */

        .alert {
            margin-bottom: 18px;

            padding: 11px 12px;

            border: 1px solid #ebccd1;
            border-radius: 3px;

            background: #f2dede;
            color: #a94442;

            font-size: 13px;
            line-height: 1.5;
        }

        .success {
            margin-bottom: 18px;

            padding: 11px 12px;

            border: 1px solid #b7dfb9;
            border-radius: 3px;

            background: #e7f6e8;
            color: #34743a;

            font-size: 13px;
        }

        /* =========================
           FORM
           ========================= */

        .form-group {
            margin-bottom: 18px;
        }

        .form-label {
            display: block;

            margin-bottom: 7px;

            color: #555;

            font-size: 13px;
            font-weight: bold;
        }

        .input-group {
            position: relative;
        }

        .input-icon {
            position: absolute;

            top: 50%;
            left: 11px;

            transform: translateY(-50%);

            color: #999;

            font-size: 16px;

            pointer-events: none;
        }

        .form-control {
            display: block;

            width: 100%;
            height: 41px;

            padding: 8px 11px 8px 39px;

            border: 1px solid #ccc;
            border-radius: 3px;

            background: white;
            color: #444;

            font-family: inherit;
            font-size: 14px;

            outline: none;

            transition:
                border-color .15s,
                box-shadow .15s;
        }

        .form-control:focus {
            border-color: #0797e3;

            box-shadow:
                0 0 0 2px rgba(7, 151, 227, .1);
        }

        .form-control::placeholder {
            color: #aaa;
        }

        /* =========================
           REMEMBER
           ========================= */

        .remember-row {
            display: flex;
            align-items: center;
            justify-content: space-between;

            margin-bottom: 20px;

            color: #666;

            font-size: 13px;
        }

        .remember-label {
            display: flex;
            align-items: center;

            gap: 7px;

            cursor: pointer;
        }

        .remember-label input {
            margin: 0;
        }

        /* =========================
           BUTTON
           ========================= */

        .login-btn {
            display: block;

            width: 100%;
            height: 41px;

            border: 0;
            border-radius: 3px;

            background: #0797e3;
            color: white;

            font-family: inherit;
            font-size: 14px;
            font-weight: bold;

            cursor: pointer;

            transition: background .15s;
        }

        .login-btn:hover {
            background: #087fbd;
        }

        /* =========================
           AUTH LINKS
           ========================= */

        .auth-links {
            display: flex;
            align-items: center;
            justify-content: center;

            gap: 10px;

            margin-top: 20px;

            font-size: 13px;
        }

        .auth-links a {
            color: #0789ca;
            text-decoration: none;
        }

        .auth-links a:hover {
            text-decoration: underline;
        }

        .divider {
            color: #ccc;
        }

        /* =========================
           FOOTER
           ========================= */

        .card-footer {
            padding: 13px 20px;

            border-top: 1px solid #ddd;

            background: #fafafa;

            color: #999;

            text-align: center;

            font-size: 11px;
        }

        /* =========================
           RESPONSIVE
           ========================= */

        @media (max-width: 480px) {

            body {
                align-items: flex-start;

                padding: 50px 15px 25px;
            }

            .brand h1 {
                font-size: 26px;
            }

            .card-body {
                padding: 21px 18px;
            }

            .auth-links {
                flex-direction: column;
                gap: 8px;
            }

            .divider {
                display: none;
            }
        }

    </style>

</head>


<body>

<div class="login-wrapper">


    <!-- =========================
         BRAND
         ========================= -->

    <div class="brand">

        <h1>Dashboard</h1>

        <p>
            ServletAssignment
        </p>

    </div>


    <!-- =========================
         LOGIN CARD
         ========================= -->

    <div class="login-card">


        <!-- HEADER -->

        <div class="card-header">

            <h2>
                Đăng nhập hệ thống
            </h2>

            <p>
                Vui lòng đăng nhập để tiếp tục
            </p>

        </div>


        <!-- BODY -->

        <div class="card-body">


            <!-- LOGIN ERROR -->

            <c:if test="${not empty alert}">

                <div class="alert">

                    <c:out value="${alert}"/>

                </div>

            </c:if>


            <!-- VERIFY SUCCESS -->

            <c:if test="${param.verified == '1'}">

                <div class="success">

                    Kích hoạt tài khoản thành công.
                    Bạn có thể đăng nhập.

                </div>

            </c:if>


            <!-- RESET PASSWORD SUCCESS -->

            <c:if test="${param.reset == '1'}">

                <div class="success">

                    Đổi mật khẩu thành công.
                    Vui lòng đăng nhập lại.

                </div>

            </c:if>


            <!-- =========================
                 LOGIN FORM
                 ========================= -->

            <form action="${pageContext.request.contextPath}/login"
                  method="post">


                <!-- USERNAME -->

                <div class="form-group">

                    <label class="form-label"
                           for="username">

                        Tài khoản

                    </label>


                    <div class="input-group">

                        <span class="input-icon">
                            👤
                        </span>

                        <input type="text"
                               id="username"
                               name="username"
                               class="form-control"
                               placeholder="Nhập tên đăng nhập..."
                               autocomplete="username"
                               required>

                    </div>

                </div>


                <!-- PASSWORD -->

                <div class="form-group">

                    <label class="form-label"
                           for="password">

                        Mật khẩu

                    </label>


                    <div class="input-group">

                        <span class="input-icon">
                            🔒
                        </span>

                        <input type="password"
                               id="password"
                               name="password"
                               class="form-control"
                               placeholder="Nhập mật khẩu..."
                               autocomplete="current-password"
                               required>

                    </div>

                </div>


                <!-- REMEMBER ME -->

                <div class="remember-row">

                    <label class="remember-label">

                        <input type="checkbox"
                               name="remember">

                        <span>
                            Ghi nhớ đăng nhập
                        </span>

                    </label>

                </div>


                <!-- SUBMIT -->

                <button type="submit"
                        class="login-btn">

                    Đăng nhập

                </button>

            </form>


            <!-- =========================
                 REGISTER / FORGOT PASSWORD
                 ========================= -->

            <div class="auth-links">

                <a href="${pageContext.request.contextPath}/register">

                    Đăng ký tài khoản

                </a>


                <span class="divider">
                    |
                </span>


                <a href="${pageContext.request.contextPath}/forgot-password">

                    Quên mật khẩu?

                </a>

            </div>

        </div>


        <!-- FOOTER -->

        <div class="card-footer">

            ServletAssignment · JPA · Servlet/JSP

        </div>

    </div>

</div>

</body>
</html>