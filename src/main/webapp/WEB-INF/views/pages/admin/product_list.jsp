<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/admin/admin_products.css" />
<script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
<script
	src="${pageContext.request.contextPath}/js/admin/admin_products.js"></script>
<div class="admin-container">
	<h2>상품 관리</h2>
	<div class="tab-wrap">
		<a href="${pageContext.request.contextPath}/admin/products/all"
			class="tab">전체</a> <a
			href="${pageContext.request.contextPath}/admin/products/pending"
			class="tab">승인 대기</a>
	</div>
	<table class="product-table">
		<thead>
			<tr>
				<th>ID</th>
				<th>상품명</th>
				<th>판매자</th>
				<th>상태</th>
				<th>등록일</th>
				<th>관리</th>
			</tr>
		</thead>
		<tbody>
			<c:forEach var="product" items="${productList}">
				<tr>
					<td>${product.productId}</td>
					<td>${product.name}</td>
					<td>${product.userName}</td>
					<td class="status">${product.status}</td>
					<td>${product.addedAt}</td>
					<td><c:choose>
								<c:when test="${product.status eq 'PENDING'}">
									<button class="approve-btn" data-id="${product.productId}">승인</button>
									<button class="reject-btn" data-id="${product.productId}">거절</button>
								</c:when>
								<c:when test="${product.status eq 'APPROVED'}">
									<button class="pending-btn" data-id="${product.productId}">대기전환</button>
									<button class="reject-btn" data-id="${product.productId}">거절</button>
								</c:when>
								<c:when test="${product.status eq 'REJECTED'}">
									<button class="approve-btn" data-id="${product.productId}">승인</button>
								</c:when>
						</c:choose>
					</td>
				</tr>
			</c:forEach>
		</tbody>
	</table>
	<div class="pagination-wrap">
		<c:if test="${totalPage > 1}">
			<ul class="pagination">
				<!-- 이전 -->
				<c:if test="${curPage > 1}">
					<li><a href="?page=${curPage - 1}">&laquo; 이전</a></li>
				</c:if>

				<!-- 숫자 페이지 -->
				<c:forEach var="i" begin="1" end="${totalPage}">
					<li class="${curPage == i ? 'active' : ''}"><a
						href="?page=${i}">${i}</a></li>
				</c:forEach>

				<!-- 다음 -->
				<c:if test="${curPage < totalPage}">
					<li><a href="?page=${curPage + 1}">다음 &raquo;</a></li>
				</c:if>
			</ul>
		</c:if>
	</div>
</div>