<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ taglib prefix="c"
           uri="jakarta.tags.core" %>

<!DOCTYPE html>

<html>

<head>

    <title>
        <c:out value="${product.productName}"/>
        | ServletShop
    </title>

    <style>

        .detail-card {
            display: grid;

            grid-template-columns:
                minmax(0, 1fr)
                minmax(0, 1.1fr);

            gap: 35px;

            padding: 28px;

            background: white;

            border: 1px solid #e0e4e7;
            border-radius: 7px;
        }

        .detail-image {
            height: 400px;

            display: flex;
            align-items: center;
            justify-content: center;

            padding: 20px;

            background: #fafafa;

            border: 1px solid #eee;
        }

        .detail-image img {
            max-width: 100%;
            max-height: 100%;

            object-fit: contain;
        }

        .detail-category {
            display: inline-block;

            margin-bottom: 10px;
            padding: 5px 8px;

            background: #eaf7fd;
            color: #078fd1;

            font-size: 12px;
        }

        .detail-title {
            margin: 5px 0 15px;

            color: #18354b;

            font-size: 29px;
        }

        .detail-price {
            margin-bottom: 22px;

            color: #d33;

            font-size: 24px;
            font-weight: bold;
        }

        .detail-description {
            color: #666;

            line-height: 1.8;

            font-size: 14px;

            white-space: pre-line;
        }

        .detail-back {
            display: inline-block;

            margin-top: 25px;
            padding: 9px 13px;

            background: #707b83;
            color: white;

            border-radius: 4px;

            text-decoration: none;

            font-size: 13px;
        }

        @media (max-width: 700px) {

            .detail-card {
                grid-template-columns: 1fr;
            }

            .detail-image {
                height: 320px;
            }
        }

    </style>

</head>

<body>


<div class="profile-header">

    <h1>
        Chi tiết sản phẩm
    </h1>

    <p>
        Thông tin chi tiết sản phẩm
    </p>

</div>


<div class="detail-card">


    <!-- IMAGE -->

    <div class="detail-image">

        <c:choose>

            <c:when test="${empty product.images}">

                <span>
                    🖼️ Chưa có hình ảnh
                </span>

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


    <!-- INFORMATION -->

    <div>

        <div class="detail-category">

            <c:out value="${product.category.categoryname}"/>

        </div>


        <h1 class="detail-title">

            <c:out value="${product.productName}"/>

        </h1>


        <div class="detail-price">

            <c:out value="${product.price}"/>
            VNĐ

        </div>


        <h3>
            Mô tả sản phẩm
        </h3>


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


        <a href="${pageContext.request.contextPath}/product"
           class="detail-back">

            ← Quay lại sản phẩm

        </a>

    </div>


</div>

</body>

</html>