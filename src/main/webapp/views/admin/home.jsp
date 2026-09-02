<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Admin Dashboard | ServletAssignment</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/admin.css">

    <style>

        /* =========================
           DASHBOARD CARDS
           ========================= */

        .dashboard-grid {
            display: grid;

            grid-template-columns:
                repeat(2, minmax(0, 1fr));

            gap: 20px;

            margin-top: 20px;
        }

        .dashboard-card {
            display: flex;
            align-items: center;

            min-height: 150px;

            padding: 22px;

            border: 1px solid #ddd;
            border-radius: 3px;

            background: #fff;

            box-shadow:
                0 1px 3px rgba(0,0,0,.08);

            transition:
                transform .15s,
                box-shadow .15s;
        }

        .dashboard-card:hover {
            transform: translateY(-2px);

            box-shadow:
                0 4px 10px rgba(0,0,0,.12);
        }

        .dashboard-icon {
            width: 80px;
            height: 80px;

            flex: 0 0 80px;

            display: flex;
            align-items: center;
            justify-content: center;

            margin-right: 20px;

            border-radius: 50%;

            background: #e9f7fd;

            color: #0797e3;

            font-size: 37px;
        }

        .dashboard-info {
            flex: 1;
        }

        .dashboard-info h2 {
            margin: 0 0 8px;

            color: #555;

            font-size: 19px;
            font-weight: 500;
        }

        .dashboard-info p {
            margin: 0 0 15px;

            color: #888;

            font-size: 12px;

            line-height: 1.6;
        }

        .dashboard-link {
            display: inline-block;

            padding: 8px 13px;

            border-radius: 2px;

            background: #0797e3;
            color: white;

            text-decoration: none;

            font-size: 12px;
        }

        .dashboard-link:hover {
            background: #087fbd;
        }


        /* =========================
           WELCOME
           ========================= */

        .welcome-box {
            padding: 16px 18px;

            border-left: 4px solid #0797e3;

            background: #f7fbfd;

            color: #666;

            font-size: 13px;

            line-height: 1.6;
        }

        .welcome-box strong {
            color: #333;
        }


        /* =========================
           RESPONSIVE
           ========================= */

        @media (max-width: 850px) {

            .dashboard-grid {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 450px) {

            .dashboard-card {
                align-items: flex-start;
                flex-direction: column;
            }

            .dashboard-icon {
                margin: 0 0 15px;
            }
        }

    </style>

</head>


<body>


<!-- =====================================================
     TOPBAR
     ===================================================== -->

<header class="topbar">

    <div class="brand">

        <button type="button"
                class="mobile-menu-btn"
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


<!-- =====================================================
     LAYOUT
     ===================================================== -->

<div class="admin-layout">


    <!-- =================================================
         SIDEBAR
         ================================================= -->

    <aside class="sidebar">


        <!-- USER -->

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
                Bạn là Admin
            </div>

        </div>


        <!-- MENU -->

        <nav class="menu">


            <!-- DASHBOARD -->

            <a href="${pageContext.request.contextPath}/admin/home"
               class="menu-item active">

                <span class="menu-icon">
                    ◉
                </span>

                <span>
                    Dashboard
                </span>

            </a>


            <!-- CATEGORY -->

            <a href="${pageContext.request.contextPath}/admin/categories"
               class="menu-item">

                <span class="menu-icon">
                    📁
                </span>

                <span>
                    Quản lý Danh mục
                </span>

            </a>


            <div class="submenu">

                <a href="${pageContext.request.contextPath}/admin/category/add">

                    ├ Thêm danh mục mới

                </a>

                <a href="${pageContext.request.contextPath}/admin/categories">

                    └ Danh sách danh mục

                </a>

            </div>


            <!-- PRODUCT -->

            <a href="${pageContext.request.contextPath}/admin/products"
               class="menu-item">

                <span class="menu-icon">
                    📦
                </span>

                <span>
                    Quản lý Sản phẩm
                </span>

            </a>


            <div class="submenu">

                <a href="${pageContext.request.contextPath}/admin/product/add">

                    ├ Thêm sản phẩm mới

                </a>

                <a href="${pageContext.request.contextPath}/admin/products">

                    └ Danh sách sản phẩm

                </a>

            </div>


        </nav>

    </aside>


    <!-- =================================================
         MAIN CONTENT
         ================================================= -->

    <main class="main-content">


        <section class="content-box">


            <!-- PAGE HEADER -->

            <div class="page-header">

                <h1>
                    Admin Dashboard
                </h1>

                <p>
                    Trang quản trị hệ thống ServletAssignment
                </p>

            </div>


            <!-- WELCOME -->

            <div class="welcome-box">

                Xin chào

                <strong>

                    <c:choose>

                        <c:when test="${not empty sessionScope.account.fullName}">

                            <c:out value="${sessionScope.account.fullName}"/>

                        </c:when>

                        <c:otherwise>

                            <c:out value="${sessionScope.account.userName}"/>

                        </c:otherwise>

                    </c:choose>

                </strong>.

                Bạn đang đăng nhập với quyền
                <strong>Administrator</strong>.

            </div>


            <!-- =================================================
                 DASHBOARD FUNCTION CARDS
                 ================================================= -->

            <div class="dashboard-grid">


                <!-- CATEGORY -->

                <div class="dashboard-card">


                    <div class="dashboard-icon">
                        📁
                    </div>


                    <div class="dashboard-info">

                        <h2>
                            Quản lý Danh mục
                        </h2>

                        <p>

                            Xem danh sách, thêm mới,
                            chỉnh sửa và xóa các danh mục
                            sản phẩm trong hệ thống.

                        </p>


                        <a href="${pageContext.request.contextPath}/admin/categories"
                           class="dashboard-link">

                            Quản lý danh mục

                        </a>

                    </div>


                </div>


                <!-- PRODUCT -->

                <div class="dashboard-card">


                    <div class="dashboard-icon">
                        📦
                    </div>


                    <div class="dashboard-info">

                        <h2>
                            Quản lý Sản phẩm
                        </h2>

                        <p>

                            Xem danh sách, thêm mới,
                            chỉnh sửa, xóa sản phẩm
                            và upload hình ảnh sản phẩm.

                        </p>


                        <a href="${pageContext.request.contextPath}/admin/products"
                           class="dashboard-link">

                            Quản lý sản phẩm

                        </a>

                    </div>


                </div>


            </div>


        </section>


        <!-- FOOTER -->

        <footer class="footer">

            ServletAssignment -
            JPA · Category · Products

        </footer>


    </main>

</div>


<!-- =====================================================
     SCRIPT
     ===================================================== -->

<script>

    function toggleSidebar() {

        document.body.classList.toggle(
            "sidebar-open"
        );
    }

</script>


</body>

</html>