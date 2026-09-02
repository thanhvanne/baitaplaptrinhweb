<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<title>Quản lý sản phẩm</title>
<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/admin.css">
</head>

<body>

<header class="topbar">
<div class="brand">Dashboard</div>

<div class="topbar-right">
Xin chào
<strong>${sessionScope.account.fullName}</strong>

<a class="logout-btn"
href="${pageContext.request.contextPath}/logout">
Đăng xuất
</a>
</div>
</header>

<div class="admin-layout">

<aside class="sidebar">

<div class="user-panel">
<div class="avatar">👤</div>
<div class="user-name">${sessionScope.account.fullName}</div>
<div class="user-role">Bạn là Admin</div>
</div>

<nav class="menu">

<a href="${pageContext.request.contextPath}/admin/categories"
class="menu-item">
<span class="menu-icon">📁</span>
Quản lý Danh mục
</a>

<a href="${pageContext.request.contextPath}/admin/products"
class="menu-item active">
<span class="menu-icon">📦</span>
Quản lý Sản phẩm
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

<main class="main-content">

<section class="content-box">

<div class="page-header">
<h1>Quản lý sản phẩm</h1>
<p>CRUD Products bằng JPA</p>
</div>

<div class="panel">

<div class="panel-title">
Danh sách sản phẩm
</div>

<div class="panel-body">

<table class="category-table">

<tr>
<th>ID</th>
<th>Ảnh</th>
<th>Tên</th>
<th>Giá</th>
<th>Danh mục</th>
<th>Trạng thái</th>
<th>Hành động</th>
</tr>

<c:forEach items="${products}" var="p">

<tr>

<td>${p.productId}</td>

<td>
<c:if test="${not empty p.images}">
<c:url value="/image" var="img">
<c:param name="fname" value="${p.images}"/>
</c:url>
<img src="${img}"
style="width:80px;height:70px;object-fit:contain">
</c:if>
</td>

<td><c:out value="${p.productName}"/></td>

<td>${p.price}</td>

<td>
<c:out value="${p.category.categoryname}"/>
</td>

<td>
${p.status == 1 ? 'Hoạt động' : 'Khóa'}
</td>

<td>

<a href="${pageContext.request.contextPath}/admin/product/edit?id=${p.productId}">
Sửa
</a>

|

<a href="${pageContext.request.contextPath}/admin/product/delete?id=${p.productId}"
onclick="return confirm('Xóa sản phẩm?')">
Xóa
</a>

</td>

</tr>

</c:forEach>

</table>

</div>
</div>
</section>
</main>
</div>

</body>
</html>