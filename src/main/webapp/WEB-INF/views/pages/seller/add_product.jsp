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
	<h2>상품 등록</h2>
	<form
		action="${pageContext.request.contextPath}/seller/products/register"
		method="post" enctype="multipart/form-data" class="product-form">
		<div class="form-group">
			<label>상품명</label> <input type="text" name="name"
				class="form-control" required />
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
			<textarea id="summernote" name="description" class="form-control"></textarea>
		</div>
		<div class="section-title">가격 및 재고</div>
		<div class="form-row">
			<div class="form-group">
				<label>상품 가격</label> <input type="number" name="price"
					class="form-control" required />
			</div>
			<div class="form-group">
				<label>할인가</label> <input type="number" name="discountPrice"
					class="form-control" />
			</div>
			<div class="form-group">
				<label>재고 수량</label> <input type="number" name="stockQuantity"
					class="form-control" required />
			</div>
		</div>
		<div class="section-title">이미지</div>
		<div class="form-group">
			<label>상품 이미지 (여러 장 선택 가능)</label> <input type="file"
				name="productImages" class="form-control" accept="image/*" multiple
				onchange="previewImg(this)" /> <span class="img-info">최대 5장,
				각 1MB 이하 권장</span>

			<div id="image-preview-container"
				style="display: flex; gap: 10px; margin-top: 10px; flex-wrap: wrap;">
			</div>
		</div>
		<div class="section-title">배송</div>
		<div class="form-row">
			<div class="form-group">
				<label>택배사</label> <select name="courierName" class="form-control">
					<option value="cj">CJ대한통운</option>
					<option value="hanjin">한진택배</option>
					<option value="logen">로젠택배</option>
					<option value="postOffice">우체국택배</option>
				</select>
			</div>
			<div class="form-group">
				<label>배송비</label> <input type="number" name="shippingFee"
					class="form-control" value="0" min="0" />
			</div>
		</div>
		<div class="section-title">판매 상태</div>
		<div class="form-group">
			<label>상태</label> <select name="status" class="form-control">
				<option value="PENDING">판매 준비중</option>
			</select>
		</div>
		<div class="section-title">출고/반품지 선택</div>
		<div class="form-row">
			<div class="form-group">
				<label>출고지/반품지</label> <select name="sellerAddressId"
					class="form-control" required>
					<option value="">주소지를 선택하세요</option>
					<c:set var="addrPage" value="${addressList[0]}" />
					<c:forEach var="addr" items="${addrPage.content}">
						<option value="${addr.sellerAddressId}">
							${addr.shippingName} (${addr.shippingAddr1}
							${addr.shippingAddr2})</option>
					</c:forEach>
				</select>
			</div>
		</div>
		<button type="submit" class="btn btn-primary"
			style="width: 100%; margin-top: 14px;">상품 등록</button>
	</form>
</div>

<!-- 주소지 선택 모달 -->
<!-- 주소지 선택 모달(위 JS에서 바인딩) -->
<div id="addressModal" class="address-modal">
	<div class="modal-content">
		<h4>주소지 선택</h4>
		<table id="addressTable" class="address-table"></table>
		<button type="button" onclick="closeAddressModal()">닫기</button>
	</div>
</div>
<script
	src="${pageContext.request.contextPath}/js/seller/add_product.js"></script>