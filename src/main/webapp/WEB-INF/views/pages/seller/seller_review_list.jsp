<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/seller/review_list.css">
<div class="container">
	<h2>내 상품 리뷰 목록</h2>
	 <table class="review-table">
		<thead>
			<tr>
				<th>작성일</th>
                 <th>리뷰 ID</th>
                 <th>상품명</th>
                 <th>내용</th>
                 <th>평점</th>
                 <th>작성자 ID</th>
                 <th>이미지</th>
			</tr>
		</thead>
		<tbody>
	        <c:forEach var="review" items="${reviewList}">
	            <tr>
	                <td>${review.createdAt}</td>
	                <td>${review.reviewId}</td>
	                <td>${review.productName}</td>
	                <td>${review.content}</td>
	                <td>${review.rating}</td>
	                <td>${review.userId}</td>
	                <td>
	                    <c:if test="${not empty review.image}">
	                        <img src="${review.image}" alt="리뷰 이미지" style="width: 60px; height: 60px; object-fit: cover;" />
	                    </c:if>
	                </td>
	            </tr>
	        </c:forEach>
	    </tbody>
	</table>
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
</div>
