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

    <title>Hồ sơ cá nhân</title>

    <style>

        .avatar-actions {
            margin-top: 15px;
        }

        .delete-avatar-btn {
            padding: 8px 12px;

            border: 0;
            border-radius: 4px;

            background: #dc3545;
            color: white;

            font-size: 12px;
            cursor: pointer;
        }

        .delete-avatar-btn:hover {
            background: #bb2d3b;
        }

        .password-card {
            margin-top: 25px;
            padding: 25px;

            background: white;

            border: 1px solid #e0e4e7;
            border-radius: 7px;
        }

        .password-card h2 {
            margin: 0 0 6px;

            color: #18354b;

            font-size: 20px;
        }

        .password-description {
            margin: 0 0 22px;

            color: #777;

            font-size: 13px;
        }

    </style>

</head>

<body>


<div class="profile-header">

    <h1>Hồ sơ cá nhân</h1>

    <p>
        Cập nhật thông tin tài khoản của bạn
    </p>

</div>


<c:if test="${param.success == '1'}">

    <div class="alert-success">
        Cập nhật hồ sơ thành công.
    </div>

</c:if>


<c:if test="${param.avatarDeleted == '1'}">

    <div class="alert-success">
        Xóa ảnh đại diện thành công.
    </div>

</c:if>


<c:if test="${not empty alert}">

    <div class="alert-error">
        <c:out value="${alert}"/>
    </div>

</c:if>


<div class="profile-card">


    <div class="profile-left">


        <div class="profile-avatar">

            <c:choose>

                <c:when test="${not empty user.avatar}">

                    <c:choose>

                        <c:when test="${user.avatar.startsWith('http://')
                                     || user.avatar.startsWith('https://')}">

                            <img src="<c:out value='${user.avatar}'/>"
                                 alt="Avatar">

                        </c:when>

                        <c:otherwise>

                            <c:url value="/image"
                                   var="profileAvatar">

                                <c:param name="fname"
                                         value="${user.avatar}"/>

                            </c:url>

                            <img src="${profileAvatar}"
                                 alt="Avatar">

                        </c:otherwise>

                    </c:choose>

                </c:when>


                <c:otherwise>

                    <span>👤</span>

                </c:otherwise>

            </c:choose>

        </div>


        <div class="profile-username">

            <c:out value="${user.userName}"/>

        </div>


        <div class="profile-email">

            <c:out value="${user.email}"/>

        </div>


        <c:if test="${not empty user.avatar}">

            <div class="avatar-actions">

                <form action="${pageContext.request.contextPath}/profile"
                      method="post">

                    <input type="hidden"
                           name="action"
                           value="deleteAvatar">

                    <button type="submit"
                            class="delete-avatar-btn"
                            onclick="return confirm('Bạn có chắc muốn xóa ảnh đại diện?')">

                        Xóa ảnh đại diện

                    </button>

                </form>

            </div>

        </c:if>


    </div>


    <div class="profile-body">


        <form action="${pageContext.request.contextPath}/profile"
              method="post"
              enctype="multipart/form-data">

            <input type="hidden"
                   name="action"
                   value="updateProfile">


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
                       maxlength="255"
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
                       minlength="9"
                       maxlength="20"
                       pattern="[0-9+\- ]{9,20}"
                       placeholder="Nhập số điện thoại...">

                <small class="form-help">
                    Số điện thoại từ 9 đến 20 ký tự.
                </small>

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

                    Chỉ nhận file hình ảnh.
                    Dung lượng tối đa 5MB.
                    Không chọn ảnh mới thì giữ ảnh hiện tại.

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


<div class="password-card">

    <h2>
        Đổi mật khẩu
    </h2>

    <p class="password-description">
        Nhập mật khẩu hiện tại và mật khẩu mới
        để thay đổi mật khẩu đăng nhập.
    </p>


    <c:if test="${param.passwordChanged == '1'}">

        <div class="alert-success">
            Đổi mật khẩu thành công.
        </div>

    </c:if>


    <c:if test="${not empty passwordAlert}">

        <div class="alert-error">
            <c:out value="${passwordAlert}"/>
        </div>

    </c:if>


    <form action="${pageContext.request.contextPath}/profile"
          method="post">

        <input type="hidden"
               name="action"
               value="changePassword">


        <div class="form-group">

            <label class="form-label"
                   for="currentPassword">

                Mật khẩu hiện tại

            </label>

            <input type="password"
                   id="currentPassword"
                   name="currentPassword"
                   class="form-control"
                   autocomplete="current-password"
                   required>

        </div>


        <div class="form-group">

            <label class="form-label"
                   for="newPassword">

                Mật khẩu mới

            </label>

            <input type="password"
                   id="newPassword"
                   name="newPassword"
                   class="form-control"
                   minlength="6"
                   maxlength="255"
                   autocomplete="new-password"
                   required>

            <small class="form-help">
                Mật khẩu phải có ít nhất 6 ký tự.
            </small>

        </div>


        <div class="form-group">

            <label class="form-label"
                   for="confirmNewPassword">

                Xác nhận mật khẩu mới

            </label>

            <input type="password"
                   id="confirmNewPassword"
                   name="confirmNewPassword"
                   class="form-control"
                   minlength="6"
                   maxlength="255"
                   autocomplete="new-password"
                   required>

        </div>


        <div class="profile-actions">

            <button type="submit"
                    class="btn btn-primary">

                Đổi mật khẩu

            </button>

        </div>


    </form>

</div>


</body>

</html>