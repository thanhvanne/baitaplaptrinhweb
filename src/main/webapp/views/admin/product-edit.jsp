<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<title>Sửa sản phẩm</title>
<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/admin.css">
</head>

<body>

<div style="max-width:800px;margin:40px auto">

<div class="panel">

<div class="panel-title">
Sửa sản phẩm
</div>

<div class="panel-body">

<form method="post"
action="${pageContext.request.contextPath}/admin/product/update"
enctype="multipart/form-data">

<input type="hidden"
name="productId"
value="${product.productId}">

<div class="form-group">
<label class="form-label">Tên sản phẩm</label>

<input class="form-control"
name="productName"
value="<c:out value='${product.productName}'/>"
required>
</div>

<div class="form-group">
<label class="form-label">Mô tả</label>

<textarea class="form-control"
name="description"
rows="5"><c:out value="${product.description}"/></textarea>
</div>

<div class="form-group">
<label class="form-label">Giá</label>

<input class="form-control"
type="number"
step="0.01"
name="price"
value="${product.price}"
required>
</div>

<div class="form-group">

<label class="form-label">
Danh mục
</label>

<select class="form-control"
name="categoryId">

<c:forEach items="${categories}" var="c">

<option value="${c.categoryid}"
${c.categoryid == product.category.categoryid ? 'selected' : ''}>

<c:out value="${c.categoryname}"/>

</option>

</c:forEach>

</select>

</div>

<c:if test="${not empty product.images}">

<c:url value="/image" var="img">
<c:param name="fname" value="${product.images}"/>
</c:url>

<img src="${img}"
style="max-width:200px;max-height:150px">

</c:if>

<div class="form-group">

<label class="form-label">
Chọn ảnh mới
</label>

<input class="form-control"
type="file"
name="images"
accept="image/*">

<small class="form-help">
Không chọn thì giữ ảnh cũ.
</small>

</div>

<div class="form-group">

<label>
<input type="radio"
name="status"
value="1"
${product.status == 1 ? 'checked' : ''}>
Hoạt động
</label>

<label>
<input type="radio"
name="status"
value="0"
${product.status == 0 ? 'checked' : ''}>
Khóa
</label>

</div>

<button class="btn btn-primary">
Cập nhật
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