<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Trang chủ | ServletShop</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/shop.css">
</head>

<body>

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


<nav class="shop-nav">

    <div class="nav-inner">

        <a href="${pageContext.request.contextPath}/home"
           class="nav-item active">
            Trang chủ
        </a>

        <a href="${pageContext.request.contextPath}/product"
           class="nav-item">
            Sản phẩm
        </a>

    </div>

</nav>


<main class="shop-main">

    <section class="hero">

        <div class="hero-content">

            <span class="hero-label">
                SẢN PHẨM MỚI
            </span>

            <h1>
                Khám phá những sản phẩm mới nhất
            </h1>

            <p>
                Cập nhật những sản phẩm công nghệ mới
                trong hệ thống. Xem thông tin, giá bán
                và chi tiết từng sản phẩm.
            </p>

            <a href="${pageContext.request.contextPath}/product"
               class="hero-button">
                Xem tất cả sản phẩm
            </a>

        </div>

        <div class="hero-icon">
            🛍️
        </div>

    </section>


    <section>

        <div class="section-heading">

            <div>

                <h2>
                    10 sản phẩm mới nhất
                </h2>

                <p>
                    Các sản phẩm được cập nhật gần đây
                </p>

            </div>

            <a href="${pageContext.request.contextPath}/product"
               class="view-all">
                Xem tất cả →
            </a>

        </div>


        <div class="product-grid">

            <c:choose>

                <c:when test="${empty products}">

                    <div class="empty-state">
                        Hiện chưa có sản phẩm nào.
                    </div>

                </c:when>

                <c:otherwise>

                    <c:forEach items="${products}" var="p">

                        <article class="product-card">

                            <div class="product-image">

                                <span class="product-badge">
                                    Mới
                                </span>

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

                                    <c:when test="${p.images.startsWith('http://') || p.images.startsWith('https://')}">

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


                            <div class="product-body">

                                <div class="product-category">
                                    <c:out value="${p.category.categoryname}"/>
                                </div>

                                <h3 class="product-name">
                                    <c:out value="${p.productName}"/>
                                </h3>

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

    </section>

</main>


<footer class="shop-footer">

    <div class="footer-inner">

        <div class="footer-brand">
            ServletShop
        </div>

        <div>
            ServletAssignment · Java Servlet/JSP · JPA
        </div>

    </div>

</footer>

</body>

</html>