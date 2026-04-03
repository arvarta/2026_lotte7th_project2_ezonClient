<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/seller/addProduct.css">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/summernote@0.8.20/dist/summernote-lite.min.css">
<script
	src="https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.min.js"></script>
<script
	src="https://cdn.jsdelivr.net/npm/summernote@0.8.20/dist/summernote-lite.min.js"></script>
<div class="container">
	<h2>상품 수정</h2>
	<form
		action="${pageContext.request.contextPath}/seller/products/${product.productId}/edit"
		method="post" enctype="multipart/form-data" class="product-form">
		<div class="form-group">
			<label>상품명</label> <input type="text" name="name"
				class="form-control" value="${product.name}" required />
		</div>
		<div class="form-group">
			<label>카테고리</label> <select name="categoryId" class="form-control"
				required>
				<option value="">선택하세요</option>
				<c:forEach var="cat" items="${categories}">
					<optgroup label="${cat.name}">
						<c:forEach var="child" items="${cat.children}">
							<option value="${child.id}">${child.name}</option>
						</c:forEach>
					</optgroup>
				</c:forEach>
			</select>
		</div>
		<div class="form-group">
			<label>상세 설명</label>
			<textarea id="summernote" name="description" class="form-control">${product.description}</textarea>
		</div>
		<div class="section-title">가격 및 재고</div>
		<div class="form-row">
			<div class="form-group">
				<label>상품 가격</label> <input type="number" name="price"
					class="form-control" value="${product.price}" required />
			</div>
			<div class="form-group">
				<label>할인가</label> <input type="number" name="discountPrice"
					class="form-control" value="${product.discountPrice}" />
			</div>
			<div class="form-group">
				<label>재고 수량</label> <input type="number" name="stockQuantity"
					class="form-control" value="${product.stockQuantity}" required />
			</div>
		</div>
		<div class="form-group">
			<label>상품 이미지 (수정 시 기존 이미지는 모두 교체됩니다)</label> <input type="file"
				name="productImages" class="form-control" accept="image/*" multiple
				onchange="previewImg(this)" /> <span class="img-info">최대 5장
				선택 가능 (수정 시 새로 선택한 파일로 대체됩니다)</span>

			<div id="image-preview-container"
				style="display: flex; gap: 10px; margin-top: 10px; flex-wrap: wrap;">

				<c:if test="${not empty photos}">
					<c:forEach var="p" items="${photos}">
						<div class="existing-img-wrapper" style="position: relative;">
							<img src="${p.photoName}" alt="기존 이미지"
								style="width: 100px; height: 100px; object-fit: cover; border-radius: 5px; border: 1px solid #ddd;" />
							<span
								style="position: absolute; top: 2px; left: 5px; background: rgba(0, 0, 0, 0.5); color: white; font-size: 10px; padding: 2px 5px; border-radius: 3px;">기존</span>
						</div>
					</c:forEach>
				</c:if>
			</div>
		</div>
		<div class="section-title">배송</div>
		<div class="form-row">
			<div class="form-group">
				<label>택배사</label> <select name="courierName" class="form-control">
					<option value="cj"
						<c:if test="${product.courierName == 'cj'}">selected</c:if>>CJ대한통운</option>
					<option value="hanjin"
						<c:if test="${product.courierName == 'hanjin'}">selected</c:if>>한진택배</option>
					<option value="logen"
						<c:if test="${product.courierName == 'logen'}">selected</c:if>>로젠택배</option>
					<option value="postOffice"
						<c:if test="${product.courierName == 'postOffice'}">selected</c:if>>우체국택배</option>
				</select>
			</div>
			<div class="form-group">
				<label>배송비</label> <input type="number" name="shippingFee"
					class="form-control" value="${product.shippingFee}" min="0" />
			</div>
		</div>
		<div class="section-title">출고/반품지 선택</div>
		<div class="form-row">
			<div class="form-group">
				<label>출고지/반품지</label> <select name="sellerAddressId"
					class="form-control" required>
					<option value="">주소지를 선택하세요</option>
					<c:set var="addrPage" value="${addressList[0]}" />
					<c:forEach var="addr" items="${addrPage.content}">
						<option value="${addr.sellerAddressId}"
							<c:if test="${addr.sellerAddressId == product.sellerAddressId}">selected</c:if>>
							${addr.shippingName} (${addr.shippingAddr1}
							${addr.shippingAddr2})</option>
					</c:forEach>
				</select>
			</div>
		</div>
		<button type="submit" class="btn btn-primary"
			style="width: 100%; margin-top: 14px;">수정 완료</button>
	</form>
</div>
<script
	src="${pageContext.request.contextPath}/js/seller/add_product.js"></script>