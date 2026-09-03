<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"
         buffer="64kb"
         autoFlush="true" %>

<%@ taglib prefix="c"
           uri="jakarta.tags.core" %>

<!DOCTYPE html>

<html>

<head>

    <title>
        Trang chủ | ServletShop
    </title>

</head>

<body>


<!-- HERO -->

<section class="hero">

    <h1>
        Khám phá những sản phẩm mới nhất
    </h1>

    <p>
        Cập nhật những sản phẩm công nghệ mới
        trong hệ thống. Xem thông tin, giá bán
        và chi tiết từng sản phẩm.
    </p>

    <a href="${pageContext.request.contextPath}/product"
       class="btn btn-primary">

        Xem tất cả sản phẩm

    </a>

</section>


<!-- NEWEST PRODUCTS -->

<div class="profile-header">

    <h1>
        10 sản phẩm mới nhất
    </h1>

    <p>
        Các sản phẩm được cập nhật gần đây
    </p>

</div>


<div class="product-grid">

    <c:choose>

        <c:when test="${empty products}">

            <div class="empty-state">

                Hiện chưa có sản phẩm nào.

            </div>

        </c:when>


        <c:otherwise>

            <c:forEach items="${products}"
                       var="p">

                <article class="product-card">

                    <div class="product-image">

                        <c:choose>

                            <c:when test="${empty p.images}">

                                <span>
                                    🖼️ Chưa có ảnh
                                </span>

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


                    <div class="product-body">

                        <small>
                            <c:out value="${p.category.categoryname}"/>
                        </small>

                        <h3 class="product-name">

                            <c:out value="${p.productName}"/>

                        </h3>

                        <div class="product-price">

                            <c:out value="${p.price}"/>
                            VNĐ

                        </div>


                        <c:url value="/product/detail"
                               var="detailUrl">

                            <c:param name="id"
                                     value="${p.productId}"/>

                        </c:url>

                        <a href="${detailUrl}"
                           class="product-link">

                            Xem chi tiết →

                        </a>

                    </div>

                </article>

            </c:forEach>

        </c:otherwise>

    </c:choose>

</div>

</body>

</html>