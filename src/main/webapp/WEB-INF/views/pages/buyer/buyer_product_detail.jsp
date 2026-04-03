<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/buyer/product_detail.css" />
<div class="product">
	<!-- 카테고리 위치 표시 -->
	<div class="locationWrap">
		<ol class="locationList">
			<a href="/">홈</a>&nbsp;&nbsp;>&nbsp;
			<c:forEach var="cat" items="${productDetail.categoryPath}"
				varStatus="status">
				<li class="item${status.last ? ' active' : ''}"><a
					href="${pageContext.request.contextPath}/buyer/products?category=${fn:escapeXml(cat)}">${cat}</a>
					<c:if test="${!status.last}"></c:if></li>
			</c:forEach>
		</ol>
	</div>

	<!-- 상품 메인 영역 (이미지 + 정보) -->
	<div class="product-main-row">
		<!-- 상품 이미지 -->
		<div class="product-image-area">
			<div class="largeImgSlide">
				<c:forEach var="img" items="${productDetail.images}"
					varStatus="status">
					<div class="imgWrap"
						style="${status.first ? 'display:block;' : 'display:none;'}">
						<img src="${img.photoPath}/${img.photoName}" alt="${productDetail.name}" />
					</div>
				</c:forEach>
			</div>
			<div class="productVisualThumbs">
				<c:forEach var="img" items="${productDetail.images}"
					varStatus="status">
					<div class="imgWrap">
						<img src="${img.photoPath}/${img.photoName}" alt="썸네일" style="cursor:pointer;"/>
					</div>
				</c:forEach>
			</div>
		</div>
		<!-- 상품 정보 -->
		<div class="product-info-area">
			<p class="pd-widget1__product-seller">
				<a
					href="${pageContext.request.contextPath}/buyer/products?brand=${fn:escapeXml(productDetail.brand)}">
					${productDetail.brand} </a>
				<button id="btnWishlist" class="wishlistBtn"
					data-product-id="${productDetail.productId}" aria-label="찜하기"
					style="background: none; border: none; cursor: pointer;">
					<span class="icon" id="wishlistIcon"></span> <span class="blind">찜하기</span>
				</button>
			</p>
			<div style="display: flex; align-items: center; gap: 10px;">
				<h1 class="pd-widget1__product-name" style="margin: 0;">
					${productDetail.name}</h1>
			</div>
			<div>
				<span style="color: #fa0; font-size: 15px; font-weight: bold;">
					★ <fmt:formatNumber value="${productDetail.averageRating}"
						pattern="#.#" />
				</span> <span style="margin-left: 10px; color: #888;"> 리뷰
					(${fn:length(reviewAllList)}건) </span>
			</div>
			<div class="pd-price__info">
				<strong> <fmt:formatNumber
						value="${productDetail.discountPrice}" pattern="#,###" />원
				</strong>
				<c:if test="${productDetail.discountPrice lt productDetail.price}">
					<span class="originPrice"> <fmt:formatNumber
							value="${productDetail.price}" pattern="#,###" />원
					</span>
					<span class="discount"> <fmt:formatNumber
							value="${100 - (productDetail.discountPrice * 100 / productDetail.price)}"
							type="number" maxFractionDigits="0" />%
					</span>
				</c:if>
			</div>
			<div class="optionWrap">
				<div class="selectResult" style="margin-bottom: 14px;">
					<span class="resultTitle">수량</span>
					<button type="button" onclick="changeQty(-1)" class="qty-btn">-</button>
					<input type="text" id="qtyInput" name="quantity" value="1"
						data-unit-price="${productDetail.discountPrice}"
						data-stock="${productDetail.stockQuantity}"
						style="height: 29px; text-align: center;">
					<button type="button" onclick="changeQty(1)" class="qty-btn">+</button>
					<span id="stockInfo"
						style="display: none; color: #fa0; margin-left: 10px; font-weight: bold;"></span>
				</div>
				<ul class="selectLists">
					<c:forEach var="option" items="${productDetail.options}">
						<li><span class="labelImage"><img src="${option.img}"
								alt="" /></span>
							<div class="labelTextWrap">
								<span class="caption">${option.name}</span>
							</div></li>
					</c:forEach>
				</ul>
			</div>
			<div class="totalPriceWrap">
				<dl class="totalPrice">
					<dt class="title">
						총 <span id="qtyCount">1</span>개
					</dt>
					<dd class="value">
						<h2>
							<span class="won" id="totalPrice"> <fmt:formatNumber
									value="${productDetail.discountPrice}" pattern="#,###" />
							</span>원
						</h2>
					</dd>
				</dl>
				<div class="buttonGroup col4 gift">
					<button id="btnAddToCart" class="strokeRed sizeLarge alignLeft">장바구니
						담기</button>
					<button id="btnBuyNow"
						class="hasBgColor bgColorRed sizeLarge alignLeft">바로 구매하기</button>
				</div>
			</div>
			<span>배송정보</span> <span> ${productDetail.courier_name} | <c:choose>
					<c:when test="${productDetail.shippingFee == 0}">
					배송비 무료
			    </c:when>
					<c:otherwise>
			    	배송비 <fmt:formatNumber value="${productDetail.shippingFee}"
							pattern="#,###" />원
			    </c:otherwise>
				</c:choose>
			</span>
			<!-- 문의하기 버튼 (상품정보 우측/하단 적절 위치에 배치) -->
			<div class="sellerInfo">
				<div class="seller">
					<div class="sellerInfoBtnWrap">
						<div class="sellerTalkBtn">
							<button type="button" id="btnQnaModalOpen">
								<span>문의하기</span>
							</button>
						</div>
					</div>
				</div>
			</div>

			<!-- 문의하기 모달 -->
			<div id="qnaModal" class="qna-modal-overlay" style="display: none;">
				<div class="qna-modal">
					<button type="button" class="qna-modal-close" id="btnQnaModalClose"
						aria-label="닫기">×</button>
					<form id="qnaForm">
						<h2 style="margin-bottom: 22px;">판매자 문의하기</h2>
						<label for="qnaType">문의유형</label> 
						<select id="qnaType" name="type" required style="width: 100%; margin-bottom: 16px;">
							<option value="">문의유형 선택</option>
							<option value="PRODUCT">상품</option>
							<option value="PRODUCT">교환/반품/AS</option>
							<option value="PRODUCT">배송</option>
							<option value="PRODUCT">주문/결제</option>
							<option value="PRODUCT">환불/영정</option>
							<option value="PRODUCT">취소</option>
						</select> 
						<label for="qnaContent">문의내용</label>
						<textarea id="qnaContent" name="content"
							placeholder="최소 10자 이상 입력" minlength="10" maxlength="1000"
							required style="width: 100%; height: 110px; margin-bottom: 16px;"></textarea>
						<div style="text-align: right; margin-bottom: 14px;">
							<span id="qnaCharCount">0</span>/1000
						</div>
						<div style="display: flex; gap: 12px;">
							<button type="button" class="qna-cancel-btn"
								id="btnQnaModalClose2" style="flex: 1;">취소</button>
							<button type="submit" class="qna-submit-btn"
								style="flex: 1; background: #f33; color: #fff;">확인</button>
						</div>
					</form>
				</div>
			</div>
		</div>
	</div>

	<!-- 탭 영역, 상세/리뷰/QnA 등 -->
	<div class="scrollTab full">
		<ul class="scrollTabWrapper">
			<li class="targetTab customActive"><a><strong>상세정보</strong></a></li>
			<li class="targetTab"><a><strong>리뷰</strong><span
					class="count">(${fn:length(reviewAllList)})</span></a></li>
			<li class="targetTab"><a><strong>QnA</strong><span
					class="count">(${fn:length(qnaAllList)})</span></a></li>
		</ul>
	</div>
	<div class="tabArea">
		<div class="tabContents">
			<div class="productDetailContents">${productDetail.description}</div>
			<div style="display: none;"><jsp:include page="review.jsp" /></div>
			<div style="display: none;"><jsp:include page="qna.jsp" /></div>
		</div>
	</div>
</div>
<script>
	window.PRODUCT_DETAIL = {
		productId : "${productDetail.productId}",
		contextPath : "${pageContext.request.contextPath}"
	};
</script>
<script
	src="${pageContext.request.contextPath}/js/buyer/product_detail.js"></script>