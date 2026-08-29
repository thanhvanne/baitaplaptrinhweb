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
            max-width: 390px;
        }

        .brand {
            margin-bottom: 20px;

            text-align: center;
            color: white;
        }

        .brand h1 {
            margin: 0 0 7px;

            font-size: 30px;
            font-weight: 500;
        }

        .brand p {
            margin: 0;

            color: #e6f6ff;

            font-size: 13px;
        }

        .login-card {
            background: white;

            border-radius: 3px;

            box-shadow:
                0 3px 12px rgba(0,0,0,.18);
        }

        .card-header {
            padding: 18px 22px;

            border-bottom: 1px solid #ddd;

            text-align: center;
        }

        .card-header h2 {
            margin: 0;

            color: #555;

            font-size: 20px;
            font-weight: 400;
        }

        .card-body {
            padding: 23px;
        }

        .alert {
            margin-bottom: 17px;

            padding: 10px 12px;

            background: #f2dede;
            color: #a94442;

            border: 1px solid #ebccd1;
            border-radius: 3px;

            font-size: 13px;
        }

        .form-group {
            margin-bottom: 17px;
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

            left: 11px;
            top: 50%;

            transform: translateY(-50%);

            color: #999;
        }

        .form-control {
            width: 100%;
            height: 40px;

            padding: 8px 10px 8px 38px;

            border: 1px solid #ccc;
            border-radius: 3px;

            font-size: 14px;

            outline: none;
        }

        .form-control:focus {
            border-color: #0797e3;

            box-shadow:
                0 0 0 2px rgba(7,151,227,.1);
        }

        .remember {
            display: flex;
            align-items: center;
            gap: 7px;

            margin-bottom: 20px;

            color: #666;

            font-size: 13px;
        }

        .login-btn {
            width: 100%;
            height: 40px;

            border: 0;
            border-radius: 3px;

            background: #0797e3;
            color: white;

            font-size: 14px;
            font-weight: bold;

            cursor: pointer;
        }

        .login-btn:hover {
            background: #087fbd;
        }

        .card-footer {
            padding: 13px;

            background: #fafafa;

            border-top: 1px solid #ddd;

            color: #888;

            text-align: center;

            font-size: 11px;
        }

        @media (max-width: 480px) {

            body {
                align-items: flex-start;

                padding-top: 50px;
            }

            .card-body {
                padding: 20px 17px;
            }

        }

    </style>

</head>

<body>


<div class="login-wrapper">

    <div class="brand">

        <h1>Dashboard</h1>

        <p>
            ServletAssignment
        </p>

    </div>


    <div class="login-card">


        <div class="card-header">

            <h2>
                Đăng nhập hệ thống
            </h2>

        </div>


        <div class="card-body">


            <c:if test="${not empty alert}">

                <div class="alert">

                    <c:out value="${alert}"/>

                </div>

            </c:if>


            <form action="${pageContext.request.contextPath}/login"
                  method="post">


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


                <label class="remember">

                    <input type="checkbox"
                           name="remember">

                    Ghi nhớ đăng nhập

                </label>


                <button type="submit"
                        class="login-btn">

                    Đăng nhập

                </button>

            </form>

        </div>


        <div class="card-footer">
            ServletAssignment
        </div>

    </div>

</div>

</body>
</html>