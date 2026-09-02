<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ taglib prefix="c"
           uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        Sản phẩm | ServletShop
    </title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/shop.css">

</head>

<body>


<!-- HEADER -->

<header class="shop-header">

    <div class="header-main">

        <a href="${pageContext.request.contextPath}/home"
           class="logo">

            Servlet<span>Shop</span>

        </a>


        <div class="header-user">

            <c:choose>

                <c:when test="${sessionScope.account != null}">

                    <span class="hello-text">

                        Xin chào,

                        <strong>

                            <c:choose>

                                <c:when test="${not empty sessionScope.account.fullName}">
                                    <c:out value="${sessionScope.account.fullName}"/>
                                </c:when>

                                <c:otherwise>
                                    <c:out value="${sessionScope.account.userName}"/>
                                </c:otherwise>

                            </c:choose>

                        </strong>

                    </span>


                    <a href="${pageContext.request.contextPath}/logout"
                       class="logout-link"
                       onclick="return confirm('Đăng xuất?')">

                        Đăng xuất

                    </a>

                </c:when>


                <c:otherwise>

                    <a href="${pageContext.request.contextPath}/login"
                       class="login-link">

                        Đăng nhập

                    </a>

                </c:otherwise>

            </c:choose>

        </div>

    </div>

</header>


<!-- NAV -->

<nav class="shop-nav">

    <div class="nav-inner">

        <a href="${pageContext.request.contextPath}/home"
           class="nav-item">

            Trang chủ

        </a>


        <a href="${pageContext.request.contextPath}/product"
           class="nav-item active">

            Sản phẩm

        </a>

    </div>

</nav>


<!-- MAIN -->

<main class="shop-main">


    <!-- BANNER -->

    <section class="page-banner">

        <h1>
            Tất cả sản phẩm
        </h1>

        <p>
            Danh sách sản phẩm được phân trang
            6 sản phẩm trên mỗi trang.
        </p>

    </section>


    <!-- PRODUCTS -->

    <div class="product-grid">


        <c:choose>


            <c:when test="${empty products}">

                <div class="empty-state">

                    Không có sản phẩm để hiển thị.

                </div>

            </c:when>


            <c:otherwise>


                <c:forEach items="${products}"
                           var="p">


                    <article class="product-card">


                        <!-- IMAGE -->

                        <div class="product-image">


                            <c:choose>


                                <c:when test="${empty p.images}">

                                    <div class="no-product-image">

                                        <span class="icon">
                                            🖼️
                                        </span>

                                        <span>
                                            Chưa có ảnh
                                        </span>

                                    </div>

                                </c:when>


                                <c:when test="${p.images.startsWith('http://')
                                               || p.images.startsWith('https://')}">

                                    <img src="<c:out value='${p.images}'/>"
                                         alt="<c:out value='${p.productName}'/>">

                                </c:when>


                                <c:otherwise>

                                    <c:url value="/image"
                                           var="imgUrl">

                                        <c:param name="fname"
                                                 value="${p.images}"/>

                                    </c:url>


                                    <img src="${imgUrl}"
                                         alt="<c:out value='${p.productName}'/>">

                                </c:otherwise>


                            </c:choose>


                        </div>


                        <!-- BODY -->

                        <div class="product-body">


                            <div class="product-category">

                                <c:out value="${p.category.categoryname}"/>

                            </div>


                            <h2 class="product-name">

                                <c:out value="${p.productName}"/>

                            </h2>


                            <div class="product-price">

                                <c:out value="${p.price}"/>
                                VNĐ

                            </div>


                            <div class="product-actions">


                                <c:url value="/product/detail"
                                       var="detailUrl">

                                    <c:param name="id"
                                             value="${p.productId}"/>

                                </c:url>


                                <a href="${detailUrl}"
                                   class="detail-button">

                                    Xem chi tiết

                                </a>


                            </div>


                        </div>


                    </article>


                </c:forEach>


            </c:otherwise>


        </c:choose>


    </div>


    <!-- =================================================
         PAGINATION
         ================================================= -->

    <c:if test="${totalPages > 0}">

        <nav class="pagination">


            <!-- PREVIOUS -->

            <c:if test="${currentPage > 1}">

                <c:url value="/product"
                       var="previousUrl">

                    <c:param name="page"
                             value="${currentPage - 1}"/>

                </c:url>


                <a href="${previousUrl}"
                   class="page-link">

                    ←

                </a>

            </c:if>


            <!-- PAGE NUMBERS -->

            <c:forEach begin="1"
                       end="${totalPages}"
                       var="pageNumber">


                <c:url value="/product"
                       var="pageUrl">

                    <c:param name="page"
                             value="${pageNumber}"/>

                </c:url>


                <a href="${pageUrl}"
                   class="page-link ${pageNumber == currentPage ? 'active' : ''}">

                    ${pageNumber}

                </a>


            </c:forEach>


            <!-- NEXT -->

            <c:if test="${currentPage < totalPages}">

                <c:url value="/product"
                       var="nextUrl">

                    <c:param name="page"
                             value="${currentPage + 1}"/>

                </c:url>


                <a href="${nextUrl}"
                   class="page-link">

                    →

                </a>

            </c:if>


        </nav>

    </c:if>


</main>


<!-- FOOTER -->

<footer class="shop-footer">

    <div class="footer-inner">

        <div class="footer-brand">
            ServletShop
        </div>

        <div>
            ServletAssignment · Products
        </div>

    </div>

</footer>


</body>

</html>