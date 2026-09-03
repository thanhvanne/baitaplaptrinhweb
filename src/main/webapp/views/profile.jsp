<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ taglib prefix="c"
           uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>

<head>
    <title>Hồ sơ cá nhân</title>
</head>

<body>

<div class="profile-header">

    <h1>
        Hồ sơ cá nhân
    </h1>

    <p>
        Cập nhật thông tin tài khoản của bạn
    </p>

</div>


<div class="profile-card">


    <div class="profile-left">

        <div class="profile-avatar">

            <c:choose>

                <c:when test="${not empty user.avatar}">

                    <c:url value="/image"
                           var="profileAvatar">

                        <c:param name="fname"
                                 value="${user.avatar}"/>

                    </c:url>

                    <img src="${profileAvatar}"
                         alt="Avatar">

                </c:when>

                <c:otherwise>

                    👤

                </c:otherwise>

            </c:choose>

        </div>


        <div class="profile-username">

            <c:out value="${user.userName}"/>

        </div>


        <div class="profile-email">

            <c:out value="${user.email}"/>

        </div>

    </div>


    <div class="profile-body">


        <c:if test="${param.success == '1'}">

            <div class="alert-success">

                Cập nhật hồ sơ thành công.

            </div>

        </c:if>


        <c:if test="${not empty alert}">

            <div class="alert-error">

                <c:out value="${alert}"/>

            </div>

        </c:if>


        <form action="${pageContext.request.contextPath}/profile"
              method="post"
              enctype="multipart/form-data">


            <div class="form-group">

                <label class="form-label">
                    Username
                </label>

                <input type="text"
                       class="form-control"
                       value="<c:out value='${user.userName}'/>"
                       readonly>

            </div>


            <div class="form-group">

                <label class="form-label">
                    Email
                </label>

                <input type="email"
                       class="form-control"
                       value="<c:out value='${user.email}'/>"
                       readonly>

            </div>


            <div class="form-group">

                <label class="form-label"
                       for="fullname">

                    Họ và tên

                </label>

                <input type="text"
                       id="fullname"
                       name="fullname"
                       class="form-control"
                       value="<c:out value='${user.fullName}'/>"
                       placeholder="Nhập họ và tên...">

            </div>


            <div class="form-group">

                <label class="form-label"
                       for="phone">

                    Số điện thoại

                </label>

                <input type="tel"
                       id="phone"
                       name="phone"
                       class="form-control"
                       value="<c:out value='${user.phone}'/>"
                       placeholder="Nhập số điện thoại...">

            </div>


            <div class="form-group">

                <label class="form-label"
                       for="images">

                    Ảnh đại diện mới

                </label>

                <input type="file"
                       id="images"
                       name="images"
                       class="form-control"
                       accept="image/*">

                <small class="form-help">

                    Nếu không chọn ảnh mới,
                    hệ thống sẽ giữ nguyên ảnh hiện tại.
                    Kích thước file tối đa 5MB.

                </small>

            </div>


            <div class="profile-actions">

                <button type="submit"
                        class="btn btn-primary">

                    Cập nhật hồ sơ

                </button>


                <a href="${pageContext.request.contextPath}/home"
                   class="btn btn-secondary">

                    Hủy

                </a>

            </div>

        </form>

    </div>

</div>

</body>

</html>