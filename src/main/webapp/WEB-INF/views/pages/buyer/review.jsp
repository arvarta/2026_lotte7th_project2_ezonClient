<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<div class="review-section">
	<div class="review-title">상품 리뷰</div>
	<section>
		<c:choose>
			<c:when test="${not empty reviewList}">
				<c:forEach var="review" items="${reviewList}">
					<div class="review-item">
						<img src="${review.image}" alt="리뷰 이미지" class="review-img"  />
						<div class="review-content">
							<div class="review-stars">
								<c:forEach begin="1" end="${review.rating}" var="i">★</c:forEach>
								<c:forEach begin="${review.rating + 1}" end="5" var="i">☆</c:forEach>
							</div>
							<div class="review-text">${review.content}</div>
							<div class="review-date">${review.createdAt}</div>
						</div>
					</div>
				</c:forEach>
			</c:when>

			<c:otherwise>
				<div class="no-review">등록된 리뷰가 없습니다.</div>
			</c:otherwise>
		</c:choose>
		<c:if test="${totalPage > 0}">
			<div class="paging-wrap">
				<c:forEach begin="1" end="${totalPage}" var="i">
					<c:choose>
						<c:when test="${curPage == i}">
							<span class="page-current">${i}</span>
						</c:when>
						<c:otherwise>
							<a class="page-link" href="?page=${i}#review">${i}</a>
						</c:otherwise>
					</c:choose>
				</c:forEach>
			</div>
		</c:if>
	</section>
</div>