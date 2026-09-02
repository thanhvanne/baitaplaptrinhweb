<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<title>Thêm sản phẩm</title>
<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/admin.css">
</head>

<body>

<div style="max-width:800px;margin:40px auto">

<div class="panel">

<div class="panel-title">
Thêm sản phẩm
</div>

<div class="panel-body">

<form method="post"
action="${pageContext.request.contextPath}/admin/product/insert"
enctype="multipart/form-data">

<div class="form-group">
<label class="form-label">Tên sản phẩm</label>
<input class="form-control"
name="productName"
required>
</div>

<div class="form-group">
<label class="form-label">Mô tả</label>
<textarea class="form-control"
name="description"
rows="5"></textarea>
</div>

<div class="form-group">
<label class="form-label">Giá</label>
<input class="form-control"
type="number"
step="0.01"
min="0"
name="price"
required>
</div>

<div class="form-group">
<label class="form-label">Danh mục</label>

<select class="form-control"
name="categoryId"
required>

<c:forEach items="${categories}" var="c">
<option value="${c.categoryid}">
<c:out value="${c.categoryname}"/>
</option>
</c:forEach>

</select>
</div>

<div class="form-group">
<label class="form-label">Ảnh</label>

<input class="form-control"
type="file"
name="images"
accept="image/*">
</div>

<div class="form-group">

<label>
<input type="radio"
name="status"
value="1"
checked>
Hoạt động
</label>

<label>
<input type="radio"
name="status"
value="0">
Khóa
</label>

</div>

<button class="btn btn-primary">
Thêm sản phẩm
</button>

<a class="btn btn-secondary"
href="${pageContext.request.contextPath}/admin/products">
Hủy
</a>

</form>

</div>
</div>
</div>

</body>
</html>