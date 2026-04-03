<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<link rel="stylesheet" href="/css/admin/admin_qna_list.css">

<div class="admin-qna-wrap">
	<h2>1:1 문의 목록</h2>
	<form id="searchForm">
		<input type="text" id="searchKeyword" name="keyword"
			value="${keyword}" placeholder="검색어 입력">
		<button type="submit">검색</button>
	</form>
	<div id="qnaListArea">
		<table class="qna-table">
			<thead>
				<tr>
					<th>No</th>
					<th>유형</th>
					<th>상태</th>
					<th>문의내용</th>
					<th>작성자</th>
					<th>작성일</th>
					<th>답변</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="q" items="${qnaList}" varStatus="status">
					<tr>
						<%-- 번호 계산 (역순, 페이징 반영) --%>
						<td>${(totalCnt - ((curPage - 1) * perPage)) - status.index}</td>
						<td>${q.type}</td>
						<td>${q.status}</td>
						<td><a href="/admin/qna/${q.qnaId}"> <c:choose>
									<c:when test="${fn:length(q.content) > 30}">
                                    ${fn:substring(q.content, 0, 30)}...
                                </c:when>
									<c:otherwise>
                                    ${q.content}
                                </c:otherwise>
								</c:choose>
						</a></td>
						<td>${q.userId}</td>
						<td>${fn:replace(q.createdAt, 'T', ' ')}</td>
						<td><c:choose>
								<c:when test="${q.status eq 'ANSWERED'}">완료</c:when>
								<c:otherwise>대기</c:otherwise>
							</c:choose></td>
					</tr>
				</c:forEach>
				<c:if test="${empty qnaList}">
					<tr>
						<td colspan="7" style="text-align: center;">문의 내역이 없습니다.</td>
					</tr>
				</c:if>
			</tbody>
		</table>
		<div class="paging-wrap">
			<c:if test="${totalPage > 1}">
				<c:if test="${curPage > 1}">
					<a href="?keyword=${keyword}&page=${curPage-1}&perPage=${perPage}"
						class="page-btn" data-page="${curPage-1}">&laquo; 이전</a>
				</c:if>
				<c:forEach var="i" begin="${blockStart}" end="${blockEnd}">
					<a href="?keyword=${keyword}&page=${i}&perPage=${perPage}"
						class="page-btn${curPage == i ? ' active' : ''}" data-page="${i}">${i}</a>
				</c:forEach>
				<c:if test="${curPage < totalPage}">
					<a href="?keyword=${keyword}&page=${curPage+1}&perPage=${perPage}"
						class="page-btn" data-page="${curPage+1}">다음 &raquo;</a>
				</c:if>
			</c:if>
		</div>
	</div>
</div>
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="/js/admin/admin_qna_list.js"></script>