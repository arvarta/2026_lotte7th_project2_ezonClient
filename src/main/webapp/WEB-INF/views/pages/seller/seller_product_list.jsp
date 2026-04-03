<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/seller/product_list.css">
<div class="container">
	<h2 class="product-title">상품 조회</h2>
	<form method="get"
		action="${pageContext.request.contextPath}/seller/products"
		class="search-form">
		<%--<select name="categoryId">
			<option value="">전체</option>
		
			<c:forEach var="cat" items="${categories}">
				<option value="${cat.id}"
					<c:if test="${categoryId == cat.id}">selected</c:if>>${cat.name}</option>
			</c:forEach>
			
		</select>--%> <input type="text" name="keyword" placeholder="상품 이름으로 검색"
			value="${keyword}">
		<button type="submit" class="btn btn-search">검색</button>
	</form>
	<table class="product-table">
		<thead>
			<tr>
				<th>상품 이미지</th>
				<th>상품명</th>
				<th>카테고리</th>
				<th>재고</th>
				<th>상태</th>
				<th>판매 가격</th>
				<th>관리</th>
			</tr>
		</thead>
		<tbody>
			<c:forEach var="prod" items="${productList}">
				<tr>
					<td><img src="${prod.image}" alt="${prod.name}"
						class="prod-img" /></td>
					<td>${prod.name}</td>
					<td>${prod.categoryName}</td>
					<td>${prod.stockQuantity}</td>
					<td><c:choose>
							<c:when test="${prod.status == 'PENDING'}">승인 대기</c:when>
							<c:when test="${prod.status == 'APPROVED'}">판매 중</c:when>
							<c:when test="${prod.status == 'REJECTED'}">판매 거절</c:when>
							<c:when test="${prod.status == 'SOLD_OUT'}">품절</c:when>
							<c:otherwise>미정</c:otherwise>
						</c:choose></td>
					<td><fmt:formatNumber value="${prod.price}" type="currency"
							currencySymbol="₩" /></td>
					<td><a
						href="${pageContext.request.contextPath}/seller/products/${prod.productId}/edit"
						class="btn btn-edit">수정</a>
						<form
							action="${pageContext.request.contextPath}/seller/products/${prod.productId}/delete"
							method="post" style="display: inline;">
							<button type="submit" class="btn btn-delete"
								onclick="return confirm('삭제하시겠습니까?')">삭제</button>
						</form></td>
				</tr>
			</c:forEach>
		</tbody>
	</table>

	<!-- 페이징 -->
	<div class="pagination">
		<c:if test="${totalPage > 1}">
			<c:forEach begin="1" end="${totalPage}" var="i">
				<c:choose>
					<c:when test="${curPage == i}">
						<span class="page-current">${i}</span>
					</c:when>
					<c:otherwise>
						<a class="page-link"
							href="?page=${i}&keyword=${keyword}&categoryId=${categoryId}">${i}</a>
					</c:otherwise>
				</c:choose>
			</c:forEach>
			<c:if test="${curPage < totalPage}">
				<a class="page-link"
					href="?page=${curPage + 1}&keyword=${keyword}&categoryId=${categoryId}">다음</a>
			</c:if>
		</c:if>
	</div>
</div>