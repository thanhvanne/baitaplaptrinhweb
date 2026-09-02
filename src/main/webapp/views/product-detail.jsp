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
        <c:out value="${product.productName}"/>
        | ServletShop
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


    <!-- BREADCRUMB -->

    <div class="breadcrumb">

        <a href="${pageContext.request.contextPath}/home">
            Trang chủ
        </a>

        &nbsp;/&nbsp;

        <a href="${pageContext.request.contextPath}/product">
            Sản phẩm
        </a>

        &nbsp;/&nbsp;

        <c:out value="${product.productName}"/>

    </div>


    <!-- =================================================
         PRODUCT DETAIL
         ================================================= -->

    <article class="product-detail-card">


        <!-- IMAGE -->

        <div class="detail-image">


            <c:choose>


                <c:when test="${empty product.images}">

                    <div class="detail-no-image">

                        <span class="icon">
                            🖼️
                        </span>

                        Chưa có hình ảnh sản phẩm

                    </div>

                </c:when>


                <c:when test="${product.images.startsWith('http://')
                               || product.images.startsWith('https://')}">

                    <img src="<c:out value='${product.images}'/>"
                         alt="<c:out value='${product.productName}'/>">

                </c:when>


                <c:otherwise>

                    <c:url value="/image"
                           var="imgUrl">

                        <c:param name="fname"
                                 value="${product.images}"/>

                    </c:url>


                    <img src="${imgUrl}"
                         alt="<c:out value='${product.productName}'/>">

                </c:otherwise>


            </c:choose>


        </div>


        <!-- INFO -->

        <div class="detail-info">


            <!-- CATEGORY -->

            <div class="detail-category">

                <c:out value="${product.category.categoryname}"/>

            </div>


            <!-- NAME -->

            <h1 class="detail-title">

                <c:out value="${product.productName}"/>

            </h1>


            <!-- PRICE -->

            <div class="detail-price">

                <c:out value="${product.price}"/>
                VNĐ

            </div>


            <div class="detail-line"></div>


            <!-- DESCRIPTION -->

            <div class="detail-description-title">
                Mô tả sản phẩm
            </div>


            <div class="detail-description">

                <c:choose>

                    <c:when test="${not empty product.description}">

                        <c:out value="${product.description}"/>

                    </c:when>

                    <c:otherwise>

                        Chưa có mô tả cho sản phẩm này.

                    </c:otherwise>

                </c:choose>

            </div>


            <!-- STATUS -->

            <div class="detail-status">

                ✓ Sản phẩm đang hoạt động

            </div>


            <!-- BACK -->

            <a href="${pageContext.request.contextPath}/product"
               class="back-button">

                ← Quay lại danh sách sản phẩm

            </a>


        </div>


    </article>


</main>


<!-- FOOTER -->

<footer class="shop-footer">

    <div class="footer-inner">

        <div class="footer-brand">
            ServletShop
        </div>

        <div>
            ServletAssignment · Product Detail
        </div>

    </div>

</footer>


</body>

</html>