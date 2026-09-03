<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ taglib prefix="c"
           uri="jakarta.tags.core" %>

<!DOCTYPE html>

<html>

<head>

    <title>
        Sản phẩm | ServletShop
    </title>

</head>

<body>


<div class="profile-header">

    <h1>
        Tất cả sản phẩm
    </h1>

    <p>
        Danh sách sản phẩm -
        6 sản phẩm trên mỗi trang
    </p>

</div>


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


                        <h2 class="product-name">

                            <c:out value="${p.productName}"/>

                        </h2>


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


<!-- PAGINATION -->

<c:if test="${totalPages > 0}">

    <div class="pagination">


        <c:if test="${currentPage > 1}">

            <c:url value="/product"
                   var="previousUrl">

                <c:param name="page"
                         value="${currentPage - 1}"/>

            </c:url>

            <a href="${previousUrl}">
                ←
            </a>

        </c:if>


        <c:forEach begin="1"
                   end="${totalPages}"
                   var="i">

            <c:url value="/product"
                   var="pageUrl">

                <c:param name="page"
                         value="${i}"/>

            </c:url>


            <a href="${pageUrl}"
               class="${i == currentPage ? 'active' : ''}">

                ${i}

            </a>

        </c:forEach>


        <c:if test="${currentPage < totalPages}">

            <c:url value="/product"
                   var="nextUrl">

                <c:param name="page"
                         value="${currentPage + 1}"/>

            </c:url>

            <a href="${nextUrl}">
                →
            </a>

        </c:if>


    </div>

</c:if>


</body>

</html>