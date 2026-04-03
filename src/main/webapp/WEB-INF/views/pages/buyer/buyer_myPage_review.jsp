<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/buyer/buyer_review.css">
<h2>나의 리뷰</h2>
<div class="review-list-wrap">
	<section>
		<div class="review-header">
			<span>리뷰쓰기</span>
		</div>
		<div class="review-list">
			<c:forEach var="item" items="${orderList}">
				<div class="review-item">
					<div class="review-product">
						<img src="${item.image}" alt="상품 이미지" class="product-img" />
						<div class="product-info">
							<div class="date">주문일자 <span>${item.orderedAt}</span></div>
							<div class="company-name">${item.companyName}</div>
							<div class="product-name">${item.productName}</div>
						</div>
					</div>
					<div class="review-btn-wrap">
						<button class="review-write-btn"
							data-product-id="${item.productId}"
							data-order-item-id="${item.orderItemId}"
							data-image="${item.image}"
							data-company-name="${item.companyName}"
							data-product-name="${item.productName}">
							리뷰 쓰기
						</button>
					</div>
				</div>
			</c:forEach>
		</div>
		<c:if test="${totalPage > 0}">
			<div class="paging-wrap">
				<c:forEach begin="1" end="${totalPage}" var="i">
					<c:choose>
						<c:when test="${curPage == i}">
							<span class="page-current">${i}</span>
						</c:when>
						<c:otherwise>
							<a class="page-link" href="?writePage=${i}&reviewPage=${reviewCurPage}">${i}</a>
						</c:otherwise>
					</c:choose>
				</c:forEach>
			</div>
		</c:if>
	</section>
	<section>
		<div class="review-header">
			<span>내가 쓴 리뷰</span>
		</div>
		<div class="review-list">
			<c:forEach var="review" items="${reviewList}">
			    <div class="review-item">
			        <div class="review-product">
						<img src="${review.productImage}" alt="상품 이미지" class="product-img" />
						<div class="product-info">	                
				            <div class="product-name">${review.productName}</div>
							<div class="product-price">${review.productPrice} 원</div>
			            </div>
			        </div>
					<div class="review-product">
			            <img src="${pageContext.request.contextPath}${not empty empDto.uProfile ? empDto.uProfile : '/img/noImg.jpg'}" alt="리뷰 이미지" class="review-img" />				
			            <div class="product-info">
			                <div class="date">작성일자 <span>${review.createdAt}</span></div>
			                <p class="review-stars">
			                    <c:forEach begin="1" end="5" var="i">
			                        <c:choose>
			                            <c:when test="${i <= review.rating}">★</c:when>
			                            <c:otherwise>☆</c:otherwise>
			                        </c:choose>
			                    </c:forEach>
			                    (${review.rating}점)
			                </p>
			                <p>${review.content}</p>
			            </div>
					</div>
			        <div class="review-btn-wrap">
						<button class="review-btn edit-btn"
							data-review-id="${review.reviewId}"
							data-product-id="${review.productId}"
							data-image="${review.image}"
							data-product-image="${review.productImage}"
							data-product-name="${review.productName}"
							data-content="${review.content}"
							data-rating="${review.rating}">
							수정
						</button>
			            <button class="review-btn delete-btn" data-review-id="${review.reviewId}">삭제</button>
			        </div>
			    </div>
			</c:forEach>
		</div>
		<c:if test="${reviewTotalPage > 0}">
			<div class="paging-wrap">
				<c:forEach begin="1" end="${reviewTotalPage}" var="i">
					<c:choose>
						<c:when test="${reviewCurPage == i}">
							<span class="page-current">${i}</span>
						</c:when>
						<c:otherwise>
							<a class="page-link" href="?reviewPage=${i}&writePage=${curPage}">${i}</a>
						</c:otherwise>
					</c:choose>
				</c:forEach>
			</div>
		</c:if>
	</section>
</div>
<script src="${pageContext.request.contextPath}/js/buyer/buyer_review.js"></script>
