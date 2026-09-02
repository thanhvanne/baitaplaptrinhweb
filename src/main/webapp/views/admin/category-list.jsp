<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Quản lý danh mục</title>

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


        <!-- MENU -->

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

            <!-- HEADER -->

            <div class="page-header">

                <h1>Quản lý danh mục</h1>

                <p>
                    Nơi bạn có thể quản lý danh mục của mình
                </p>

            </div>


            <!-- CATEGORY PANEL -->

            <div class="panel">

                <div class="panel-title">
                    Danh sách danh mục
                </div>


                <div class="panel-body">

                    <!-- TOOLBAR -->

                    <div class="table-toolbar">

                        <div class="toolbar-left">

                            <select>
                                <option>10</option>
                                <option>25</option>
                                <option>50</option>
                            </select>

                            <span>records per page</span>

                        </div>


                        <div class="toolbar-right">

                            <label for="search">
                                Search:
                            </label>

                            <input type="text"
                                   id="search"
                                   class="search-input"
                                   onkeyup="filterCategories()">

                        </div>

                    </div>


                    <!-- TABLE -->

                    <div class="table-responsive">

                        <table class="category-table"
                               id="categoryTable">

                            <thead>

                            <tr>

                                <th style="width: 7%;">
                                    STT
                                </th>

                                <th style="width: 25%;">
                                    Hình ảnh
                                </th>

                                <th>
                                    Tên danh mục
                                </th>

                                <th style="width: 14%;">
                                    Trạng thái
                                </th>

                                <th style="width: 16%;">
                                    Hành động
                                </th>

                            </tr>

                            </thead>


                            <tbody>

                            <c:forEach items="${listcate}"
                                       var="cate"
                                       varStatus="STT">

                                <tr>

                                    <!-- STT -->

                                    <td>
                                        ${STT.index + 1}
                                    </td>


                                    <!-- IMAGE -->

                                    <td>

                                        <div class="category-image">

                                            <c:choose>

                                                <c:when test="${empty cate.images}">

                                                    <span class="no-image">
                                                        Chưa có ảnh
                                                    </span>

                                                </c:when>


                                                <c:when test="${cate.images.startsWith('http://')
                                                               || cate.images.startsWith('https://')}">

                                                    <img src="<c:out value='${cate.images}'/>"
                                                         alt="Ảnh danh mục">

                                                </c:when>


                                                <c:otherwise>

                                                    <c:url value="/image"
                                                           var="imgUrl">

                                                        <c:param name="fname"
                                                                 value="${cate.images}"/>

                                                    </c:url>

                                                    <img src="${imgUrl}"
                                                         alt="Ảnh danh mục">

                                                </c:otherwise>

                                            </c:choose>

                                        </div>

                                    </td>


                                    <!-- NAME -->

                                    <td class="category-name">

                                        <c:out value="${cate.categoryname}"/>

                                    </td>


                                    <!-- STATUS -->

                                    <td>

                                        <c:choose>

                                            <c:when test="${cate.status == 1}">

                                                <span class="status status-active">
                                                    Hoạt động
                                                </span>

                                            </c:when>


                                            <c:otherwise>

                                                <span class="status status-locked">
                                                    Khóa
                                                </span>

                                            </c:otherwise>

                                        </c:choose>

                                    </td>


                                    <!-- ACTION -->

                                    <td>

                                        <c:url value="/admin/category/edit"
                                               var="editUrl">

                                            <c:param name="id"
                                                     value="${cate.categoryid}"/>

                                        </c:url>


                                        <c:url value="/admin/category/delete"
                                               var="deleteUrl">

                                            <c:param name="id"
                                                     value="${cate.categoryid}"/>

                                        </c:url>


                                        <a href="${editUrl}"
                                           class="action-link">
                                            Sửa
                                        </a>

                                        |

                                        <a href="${deleteUrl}"
                                           class="action-link delete-link"
                                           onclick="return confirm('Bạn có chắc muốn xóa danh mục này?')">
                                            Xóa
                                        </a>

                                    </td>

                                </tr>

                            </c:forEach>

                            </tbody>

                        </table>

                    </div>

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


    function filterCategories() {

        const input =
            document.getElementById("search");

        const keyword =
            input.value.toLowerCase();

        const table =
            document.getElementById("categoryTable");

        const rows =
            table.querySelectorAll("tbody tr");

        rows.forEach(function(row) {

            const cell =
                row.querySelector(".category-name");

            if (!cell) {
                return;
            }

            const categoryName =
                cell.textContent.toLowerCase();

            row.style.display =
                categoryName.includes(keyword)
                    ? ""
                    : "none";
        });
    }

</script>

</body>
</html>