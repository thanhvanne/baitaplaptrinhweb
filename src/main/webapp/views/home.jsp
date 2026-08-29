<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Trang chủ | ServletAssignment</title>

    <style>

        * {
            box-sizing: border-box;
        }

        html,
        body {
            margin: 0;

            min-height: 100%;

            font-family: Arial, Helvetica, sans-serif;

            color: #555;
            background: #0797e3;
        }


        /* TOPBAR */

        .topbar {
            height: 52px;

            display: flex;
            align-items: center;
            justify-content: space-between;

            padding: 0 20px;

            background: #078ed3;
            color: white;

            border-bottom:
                1px solid rgba(255,255,255,.3);
        }

        .brand {
            font-size: 22px;
        }

        .topbar-right {
            display: flex;
            align-items: center;

            gap: 14px;

            font-size: 13px;
        }

        .logout-btn {
            padding: 7px 12px;

            background: #e85b55;
            color: white;

            border-radius: 2px;

            text-decoration: none;
        }


        /* LAYOUT */

        .layout {
            display: flex;

            min-height: calc(100vh - 52px);
        }


        /* SIDEBAR */

        .sidebar {
            width: 235px;

            flex: 0 0 235px;

            color: white;
        }

        .user-panel {
            padding: 30px 15px;

            text-align: center;
        }

        .avatar {
            width: 95px;
            height: 95px;

            margin: 0 auto 13px;

            display: flex;
            align-items: center;
            justify-content: center;

            background: white;
            color: #0797e3;

            border:
                4px solid rgba(255,255,255,.35);

            border-radius: 50%;

            font-size: 46px;
        }

        .user-name {
            margin-bottom: 7px;

            font-size: 14px;
            font-weight: bold;
        }

        .user-role {
            color: #e7f7ff;

            font-size: 12px;
        }

        .menu-item {
            min-height: 52px;

            display: flex;
            align-items: center;

            gap: 12px;

            padding: 0 18px;

            color: white;

            text-decoration: none;
        }

        .menu-item.active {
            background: #111;
        }

        .menu-icon {
            width: 28px;

            text-align: center;

            font-size: 20px;
        }


        /* CONTENT */

        .main-content {
            flex: 1;

            min-width: 0;

            padding: 28px 25px 45px;
        }

        .content-box {
            min-height: 650px;

            padding: 20px;

            background: white;

            border: 1px solid #ddd;

            box-shadow:
                0 1px 3px rgba(0,0,0,.15);
        }

        .page-header {
            margin-bottom: 25px;
        }

        .page-header h1 {
            margin: 0 0 6px;

            color: #b54c50;

            font-size: 25px;
            font-weight: 400;
        }

        .page-header p {
            margin: 0;

            color: #777;

            font-size: 12px;
        }

        .welcome-card {
            padding: 22px;

            border: 1px solid #ddd;

            background: #fafafa;
        }

        .welcome-card h2 {
            margin: 0 0 10px;

            color: #555;

            font-size: 19px;
            font-weight: 400;
        }

        .welcome-card p {
            margin: 0;

            color: #777;

            font-size: 13px;

            line-height: 1.6;
        }

        .footer {
            margin-top: 30px;

            color: white;

            text-align: right;

            font-size: 12px;
        }


        /* MOBILE */

        .mobile-btn {
            display: none;

            border: 0;

            background: transparent;
            color: white;

            font-size: 22px;

            cursor: pointer;
        }

        @media (max-width: 700px) {

            .mobile-btn {
                display: inline-block;
            }

            .brand {
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .sidebar {
                position: fixed;

                top: 52px;
                bottom: 0;
                left: -235px;

                z-index: 1000;

                width: 235px;

                background: #0797e3;

                transition: left .2s;
            }

            body.sidebar-open .sidebar {
                left: 0;
            }

            .main-content {
                width: 100%;

                padding: 15px 10px;
            }

            .hello-text {
                display: none;
            }

        }

    </style>

</head>

<body>


<header class="topbar">

    <div class="brand">

        <button type="button"
                class="mobile-btn"
                onclick="toggleSidebar()">

            ☰

        </button>

        Dashboard

    </div>


    <div class="topbar-right">

        <span class="hello-text">

            Xin chào

            <strong>

                <c:choose>

                    <c:when test="${not empty sessionScope.account.fullName}">
                        <c:out value="${sessionScope.account.fullName}"/>
                    </c:when>

                    <c:when test="${not empty sessionScope.account.userName}">
                        <c:out value="${sessionScope.account.userName}"/>
                    </c:when>

                    <c:otherwise>
                        Guest
                    </c:otherwise>

                </c:choose>

            </strong>

        </span>


        <a href="${pageContext.request.contextPath}/logout"
           class="logout-btn"
           onclick="return confirm('Đăng xuất?')">

            Đăng xuất

        </a>

    </div>

</header>


<div class="layout">


    <!-- SIDEBAR -->

    <aside class="sidebar">

        <div class="user-panel">

            <div class="avatar">
                👤
            </div>


            <div class="user-name">

                <c:choose>

                    <c:when test="${not empty sessionScope.account.fullName}">
                        <c:out value="${sessionScope.account.fullName}"/>
                    </c:when>

                    <c:when test="${not empty sessionScope.account.userName}">
                        <c:out value="${sessionScope.account.userName}"/>
                    </c:when>

                    <c:otherwise>
                        Guest
                    </c:otherwise>

                </c:choose>

            </div>

            <div class="user-role">
                Thành viên
            </div>

        </div>


        <nav>

            <a href="${pageContext.request.contextPath}/home"
               class="menu-item active">

                <span class="menu-icon">
                    ◉
                </span>

                Trang chủ

            </a>

        </nav>

    </aside>


    <!-- CONTENT -->

    <main class="main-content">

        <section class="content-box">


            <div class="page-header">

                <h1>Trang người dùng</h1>

                <p>
                    ServletAssignment
                </p>

            </div>


            <div class="welcome-card">

                <h2>

                    Xin chào,

                    <c:choose>

                        <c:when test="${not empty sessionScope.account.fullName}">
                            <c:out value="${sessionScope.account.fullName}"/>
                        </c:when>

                        <c:otherwise>
                            <c:out value="${sessionScope.account.userName}"/>
                        </c:otherwise>

                    </c:choose>

                </h2>

                <p>
                    Bạn đã đăng nhập thành công.
                    Hiện tại tài khoản người dùng chưa có
                    chức năng quản trị danh mục.
                </p>

            </div>

        </section>


        <footer class="footer">
            ServletAssignment
        </footer>

    </main>

</div>


<script>

    function toggleSidebar() {

        document.body.classList.toggle(
            "sidebar-open"
        );
    }

</script>

</body>
</html>