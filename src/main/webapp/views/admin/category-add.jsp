<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Thêm danh mục</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/admin.css">

</head>

<body>


<!-- ================= TOPBAR ================= -->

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


<div class="admin-layout">


    <!-- ================= SIDEBAR ================= -->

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
                Bạn là Admin
            </div>

        </div>


        <nav class="menu">

		    <!-- DASHBOARD -->
		    <a href="${pageContext.request.contextPath}/admin/home"
		       class="menu-item">
		
		        <span class="menu-icon">◉</span>
		        <span>Dashboard</span>
		
		    </a>
		
		
		    <!-- QUẢN LÝ CATEGORY -->
		    <a href="${pageContext.request.contextPath}/admin/categories"
		       class="menu-item active">
		
		        <span class="menu-icon">📁</span>
		        <span>Quản lý Danh mục</span>
		
		    </a>
		
		    <div class="submenu">
		
		        <a href="${pageContext.request.contextPath}/admin/category/add">
		            ├ Thêm danh mục mới
		        </a>
		
		        <a href="${pageContext.request.contextPath}/admin/categories">
		            └ Danh sách danh mục
		        </a>
		
		    </div>
		
		
		    <!-- QUẢN LÝ PRODUCT -->
		    <a href="${pageContext.request.contextPath}/admin/products"
		       class="menu-item">
		
		        <span class="menu-icon">📦</span>
		        <span>Quản lý Sản phẩm</span>
		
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


    <!-- ================= CONTENT ================= -->

    <main class="main-content">

        <section class="content-box">

            <div class="page-header">

                <h1>Thêm danh mục</h1>

                <p>
                    Thêm danh mục mới vào hệ thống
                </p>

            </div>


            <div class="panel form-container">

                <div class="panel-title">
                    Thông tin danh mục
                </div>


                <div class="panel-body">

                    <form action="${pageContext.request.contextPath}/admin/category/insert"
                          method="post"
                          enctype="multipart/form-data">


                        <!-- CATEGORY NAME -->

                        <div class="form-group">

                            <label class="form-label"
                                   for="categoryname">

                                Tên danh mục

                                <span class="required">
                                    *
                                </span>

                            </label>

                            <input type="text"
                                   id="categoryname"
                                   name="categoryname"
                                   class="form-control"
                                   placeholder="Nhập tên danh mục..."
                                   required>

                        </div>


                        <!-- IMAGE LINK -->

                        <div class="form-group">

                            <label class="form-label"
                                   for="images">

                                Link hình ảnh

                            </label>

                            <input type="text"
                                   id="images"
                                   name="images"
                                   class="form-control"
                                   placeholder="https://example.com/image.jpg">

                            <small class="form-help">

                                Có thể nhập đường dẫn hình ảnh
                                trên Internet.

                            </small>

                        </div>


                        <!-- IMAGE UPLOAD -->

                        <div class="form-group">

                            <label class="form-label"
                                   for="images1">

                                Upload hình ảnh

                            </label>

                            <input type="file"
                                   id="images1"
                                   name="images1"
                                   class="form-control"
                                   accept="image/*">

                            <small class="form-help">

                                Nếu upload file, hệ thống sẽ
                                sử dụng file được chọn.

                            </small>

                        </div>


                        <!-- STATUS -->

                        <div class="form-group">

                            <label class="form-label">
                                Trạng thái
                            </label>


                            <div class="radio-group">

                                <label class="radio-item">

                                    <input type="radio"
                                           name="status"
                                           value="1"
                                           checked>

                                    Hoạt động

                                </label>


                                <label class="radio-item">

                                    <input type="radio"
                                           name="status"
                                           value="0">

                                    Khóa

                                </label>

                            </div>

                        </div>


                        <!-- ACTION -->

                        <div class="form-actions">

                            <button type="submit"
                                    class="btn btn-primary">

                                + Thêm danh mục

                            </button>


                            <a href="${pageContext.request.contextPath}/admin/categories"
                               class="btn btn-secondary">

                                Hủy

                            </a>

                        </div>

                    </form>

                </div>

            </div>

        </section>


        <footer class="footer">
            ServletAssignment - CRUD Category bằng JPA
        </footer>

    </main>

</div>


<script>

    function toggleSidebar() {
        document.body.classList.toggle("sidebar-open");
    }

</script>

</body>
</html>