<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ taglib prefix="c"
           uri="jakarta.tags.core" %>

<header class="web-header">

    <div class="web-header-inner">

        <a href="${pageContext.request.contextPath}/home"
           class="web-logo">

            Servlet<span>Shop</span>

        </a>


        <nav class="web-nav">

            <a href="${pageContext.request.contextPath}/home">
                Trang chủ
            </a>

            <a href="${pageContext.request.contextPath}/product">
                Sản phẩm
            </a>

            <c:if test="${sessionScope.account != null}">

                <a href="${pageContext.request.contextPath}/profile">
                    Hồ sơ
                </a>

            </c:if>

        </nav>


        <div class="web-account">

            <c:choose>

                <c:when test="${sessionScope.account != null}">

                    <div class="header-profile">

                        <c:choose>

                            <c:when test="${not empty sessionScope.account.avatar}">

                                <c:url value="/image"
                                       var="headerAvatar">

                                    <c:param name="fname"
                                             value="${sessionScope.account.avatar}"/>

                                </c:url>

                                <img src="${headerAvatar}"
                                     class="header-avatar"
                                     alt="Avatar">

                            </c:when>

                            <c:otherwise>

                                <div class="header-avatar default-avatar">
                                    👤
                                </div>

                            </c:otherwise>

                        </c:choose>


                        <span>

                            <c:choose>

                                <c:when test="${not empty sessionScope.account.fullName}">

                                    <c:out value="${sessionScope.account.fullName}"/>

                                </c:when>

                                <c:otherwise>

                                    <c:out value="${sessionScope.account.userName}"/>

                                </c:otherwise>

                            </c:choose>

                        </span>

                    </div>


                    <a href="${pageContext.request.contextPath}/logout"
                       class="web-logout"
                       onclick="return confirm('Đăng xuất?')">

                        Đăng xuất

                    </a>

                </c:when>


                <c:otherwise>

                    <a href="${pageContext.request.contextPath}/login"
                       class="web-login">

                        Đăng nhập

                    </a>

                </c:otherwise>

            </c:choose>

        </div>

    </div>

</header>