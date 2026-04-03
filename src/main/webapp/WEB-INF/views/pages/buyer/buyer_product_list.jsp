<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/buyer/product_list.css">
<script
	src="${pageContext.request.contextPath}/js/buyer/product_list.js"></script>

<div class="main-flex">
	<!-- === 왼쪽 사이드 필터 === -->
	<aside class="side-filter">
		<form method="get"
			action="${pageContext.request.contextPath}/buyer/products"
			class="filter-form">
			<!-- 카테고리 -->
			<div class="filter-block">
				<label>카테고리</label> <select name="categoryId">
					<option value="">전체</option>
					<c:forEach var="cat" items="${categories}">
						<!-- 대분류 -->
						<option value="${cat.id}" style="font-weight: bold;">${cat.name}</option>
						<c:forEach var="child" items="${cat.children}">
							<!-- 중분류, 들여쓰기 -->
							<option value="${child.id}">&nbsp;&nbsp;&nbsp;${child.name}</option>
						</c:forEach>
					</c:forEach>
				</select>
			</div>
			<!-- 가격 -->
			<div class="filter-block">
				<label>가격</label> <input type="number" name="minPrice"
					placeholder="최소가격" value="${minPrice}"> <input
					type="number" name="maxPrice" placeholder="최대가격"
					value="${maxPrice}">
			</div>
			<!-- 별점 -->
			<div class="filter-block">
				<label>별점</label> <select name="minRating">
					<option value="">전체</option>
					<option value="1" <c:if test="${minRating == 1}">selected</c:if>>1점
						이상</option>
					<option value="1.5"
						<c:if test="${minRating == 1.5}">selected</c:if>>1.5점 이상</option>
					<option value="2" <c:if test="${minRating == 2}">selected</c:if>>2점
						이상</option>
					<option value="2.5"
						<c:if test="${minRating == 2.5}">selected</c:if>>2.5점 이상</option>
					<option value="3" <c:if test="${minRating == 3}">selected</c:if>>3점
						이상</option>
					<option value="3.5"
						<c:if test="${minRating == 3.5}">selected</c:if>>3.5점 이상</option>
					<option value="4" <c:if test="${minRating == 4}">selected</c:if>>4점
						이상</option>
					<option value="4.5"
						<c:if test="${minRating == 4.5}">selected</c:if>>4.5점 이상</option>
				</select>
			</div>
			<!-- 정렬 -->
			<div class="filter-block">
				<label>정렬</label> <select name="sort">
					<option value="price_asc"
						<c:if test="${sort == 'price_asc'}">selected</c:if>>가격↑</option>
					<option value="price_desc"
						<c:if test="${sort == 'price_desc'}">selected</c:if>>가격↓</option>
					<option value="rating_asc"
						<c:if test="${sort == 'rating_desc'}">selected</c:if>>별점순↑</option>
					<option value="rating_desc"
						<c:if test="${sort == 'rating_desc'}">selected</c:if>>별점순↓</option>
				</select>
			</div>
			<input type="hidden" name="keyword" value="${keyword}">
			<button type="submit" class="btn btn-search">검색</button>
		</form>
	</aside>

	<!-- === 오른쪽 상품 목록 영역 === -->
	<section class="product-section">
		<h2 class="product-title">
			<c:choose>
				<c:when test="${not empty keyword}">
	                "${keyword}"의 검색 결과
	            </c:when>
			</c:choose>
		</h2>
		<c:if test="${not empty msg}">
			<div class="alert alert-info" style="margin-bottom: 18px;">
				${msg}</div>
		</c:if>
		<div class="product-grid">
			<c:forEach var="prod" items="${productList}">
				<div class="product-card" data-product-id="${prod.productId}"
					data-detail-url="${pageContext.request.contextPath}/buyer/products/${prod.productId}"
					style="cursor: pointer;">
					<!-- 상품 이미지 -->
					<div class="img-wrap">
						<img
							src="${prod.image != null ? prod.image : '/images/noimg.png'}"
							alt="${prod.name}">
					</div>
					<!-- 브랜드명(회사명) -->
					<div class="brand">
						<c:out value="${prod.brandName}" />
					</div>
					<!-- 상품명 -->
					<div class="name">
						<c:out value="${prod.name}" />
					</div>
					<!-- 카테고리(필요시) -->
					<div class="category">
						<c:out value="${prod.categoryName}" />
					</div>
					<!-- 가격, 할인, 원가 -->
					<div class="prices">
						<c:if
							test="${prod.discountPrice > 0 && prod.discountPrice < prod.price}">
							<span class="origin-price"> <fmt:formatNumber
									value="${prod.price}" type="currency" currencySymbol="₩" />
							</span>
							<span class="sale-price"> <fmt:formatNumber
									value="${prod.discountPrice}" type="currency"
									currencySymbol="₩" />
							</span>
							<span class="discount-rate"> <fmt:formatNumber
									value="${((prod.price - prod.discountPrice) * 100.0 / prod.price)}"
									maxFractionDigits="1" />%
							</span>
						</c:if>
						<c:if
							test="${prod.discountPrice == 0 || prod.discountPrice >= prod.price}">
							<span class="sale-price"> <fmt:formatNumber
									value="${prod.price}" type="currency" currencySymbol="₩" />
							</span>
						</c:if>
					</div>
					<!-- 별점 및 리뷰 수 -->
					<div class="etc-info">
						<span class="stars"> <c:forEach var="i" begin="1" end="5">
								<c:choose>
									<c:when test="${prod.averageRating >= i}">
										<i class="fa-solid fa-star"></i>
									</c:when>
									<c:when test="${prod.averageRating >= i - 0.5}">
										<i class="fa-solid fa-star-half-stroke"></i>
									</c:when>
									<c:otherwise>
										<i class="fa-regular fa-star"></i>
									</c:otherwise>
								</c:choose>
							</c:forEach>
						</span> <span class="review"> <c:out value="${prod.reviewCount}" />건
						</span>
					</div>
					<!-- 배송, 상태 등 -->
					<div class="extra">
						<c:if test="${prod.shippingFee == 0}">
							<span class="delivery">무료배송</span>
						</c:if>
						<c:if test="${prod.status eq 'SOLD_OUT'}">
							<span class="sold-out">품절</span>
						</c:if>
					</div>
					<!-- 상세 버튼 -->
					<!-- 찜/장바구니 등은 여기에 -->
				</div>
			</c:forEach>
			<c:if test="${empty productList}">
				<div class="no-result">검색 결과가 없습니다.</div>
			</c:if>
		</div>
		<c:if test="${totalPage > 0}">
			<div class="paging-wrap">
				<c:if test="${blockStart > 1}">
					<a class="page-link" href="?page=${blockStart-1}&keyword=${keyword}&categoryId=${categoryId}&minPrice=${minPrice}&maxPrice=${maxPrice}&minRating=${minRating}&sort=${sort}">&laquo;</a>
				</c:if>
				<c:forEach var="i" begin="${blockStart}" end="${blockEnd}">
					<c:choose>
						<c:when test="${curPage == i}">
							<span class="page-current">${i}</span>
						</c:when>
						<c:otherwise>
							<a class="page-link" href="?page=${i}&keyword=${keyword}&categoryId=${categoryId}&minPrice=${minPrice}&maxPrice=${maxPrice}&minRating=${minRating}&sort=${sort}">${i}</a>
						</c:otherwise>
					</c:choose>
				</c:forEach>
				<c:if test="${blockEnd < totalPage}">
					<a class="page-link" href="?page=${blockEnd+1}&keyword=${keyword}&categoryId=${categoryId}&minPrice=${minPrice}&maxPrice=${maxPrice}&minRating=${minRating}&sort=${sort}">&raquo;</a>
				</c:if>
			</div>
		</c:if>
	</section>
</div>
