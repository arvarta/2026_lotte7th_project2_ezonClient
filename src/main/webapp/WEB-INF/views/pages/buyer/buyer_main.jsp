<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/swiper@10/swiper-bundle.min.css" />
<link rel="stylesheet" href="/css/buyer/main.css">
<link rel="stylesheet" href="/css/buyer/banner_main.css">
<div class="app">
	<!-- 메인 배너 슬라이드 -->
	<div class="moduleWrap banner_card_motion">
		<div class="moduleInnerWrap">
			<div class="banner-wrap" style="position: relative;">
				<div class="swiper-container banner-slide">
					<div class="swiper-wrapper" id="banner-swiper-wrapper"></div>
				</div>
				<button class="swiper-button__prev swiper-button-prev"
					aria-label="이전"></button>
				<button class="swiper-button__next swiper-button-next"
					aria-label="다음"></button>
				<div class="page-overlay">
					<div class="swiper-pagination"></div>
					<button id="banner-autoplay-toggle" class="autoplay-toggle-btn"
						aria-label="재생/멈춤"></button>
				</div>
			</div>
		</div>
	</div>
	<!-- 상품 그리드 -->
	<section>
		<div class="product-grid">
			<c:forEach var="prod" items="${productList}">
				<div class="product-box" data-product-id="${prod.productId}"
					onclick="location.href='${pageContext.request.contextPath}/buyer/products/${prod.productId}'">
					<!-- 상품 이미지 -->
					<img class="thumb-img"
						src="${prod.image != null ? prod.image : '/images/noimg.png'}"
						alt="${prod.name}" />
					<!-- 브랜드명(회사명) -->
					<div class="prod-brand">
						<c:out value="${prod.brandName}" />
					</div>
					<!-- 상품명 -->
					<div class="prod-name">
						<c:out value="${prod.name}" />
					</div>
					<!-- 카테고리명 -->
					<div class="prod-category">
						<c:out value="${prod.categoryName}" />
					</div>
					<!-- 가격/할인/할인율 -->
					<div class="prod-price-area">
						<c:if
							test="${prod.discountPrice > 0 && prod.discountPrice < prod.price}">
							<%-- 원래 가격 --%>
							<span class="prod-price"> <fmt:formatNumber
									value="${prod.price}" pattern="₩#,###" />
							</span>

							<%-- 할인된 가격 --%>
							<span class="prod-discount"> <fmt:formatNumber
									value="${prod.discountPrice}" pattern="₩#,###" />
							</span>

							<%-- 할인율 (소수점 1자리 유지) --%>
							<span class="prod-rate"> <fmt:formatNumber
									value="${((prod.price - prod.discountPrice) * 100.0 / prod.price)}"
									maxFractionDigits="1" />%
							</span>
						</c:if>
						<c:if
							test="${prod.discountPrice == 0 || prod.discountPrice >= prod.price}">
							<span class="prod-discount"> 
								<fmt:formatNumber value="${prod.price}" pattern="₩#,###" />
							</span>
						</c:if>
					</div>
					<!-- 별점 및 리뷰 수 -->
					<div class="prod-extra">
						<span class="prod-stars"> <c:forEach var="i" begin="1"
								end="5">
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
						</span> <span class="prod-review"><c:out
								value="${prod.reviewCount}" />건</span>
					</div>
					<!-- 배송, 상태 등 -->
					<div class="prod-extra">
						<c:if test="${prod.shippingFee == 0}">
							<span class="prod-delivery">무료배송</span>
						</c:if>
						<c:if
							test="${prod.status eq 'SOLD_OUT' || prod.stockQuantity == 0}">
							<span class="prod-soldout">품절</span>
						</c:if>
					</div>
				</div>
			</c:forEach>
			<c:if test="${empty productList}">
				<div class="no-result">상품이 없습니다.</div>
			</c:if>
		</div>
		<c:if test="${totalPage > 0}">
			<div class="paging-wrap">
				<c:forEach begin="1" end="${totalPage}" var="i">
					<c:choose>
						<c:when test="${curPage == i}">
							<span class="page-current">${i}</span>
						</c:when>
						<c:otherwise>
							<a class="page-link" href="?page=${i}">${i}</a>
						</c:otherwise>
					</c:choose>
				</c:forEach>
			</div>
		</c:if>
	</section>
</div>
<!-- Swiper JS CDN + 커스텀 JS -->
<script
	src="https://cdn.jsdelivr.net/npm/swiper@10/swiper-bundle.min.js"></script>
<script src="/js/buyer/main.js"></script>