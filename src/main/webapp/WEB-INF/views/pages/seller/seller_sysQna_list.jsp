<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<link rel="stylesheet" href="/css/seller/seller_sysQna_list.css">

<div class="sysqna-container">
	<div class="sysqna-topbar">
		<div class="sysqna-title-main">1:1 문의 내역</div>
		<a href="/seller/system/write" class="btn-write">1:1 문의하기</a>
	</div>
	<div class="sysqna-summary">
		<div>
			<div class="sysqna-summary-label">총 문의</div>
			<div class="sysqna-summary-value">${totalCnt}</div>
		</div>
		<div>
			<div class="sysqna-summary-label">답변 완료</div>
			<div class="sysqna-summary-value">${answeredCnt}</div>
		</div>
		<div>
			<div class="sysqna-summary-label">접수</div>
			<div class="sysqna-summary-value">${waitingCnt}</div>
		</div>
	</div>
	<div class="sysqna-list">
		<c:choose>
			<c:when test="${empty sysQnaList}">
				<div class="sysqna-empty">
					<div class="empty-icon">&#128196;</div>
					문의 내역이 없습니다.
				</div>
			</c:when>
			<c:otherwise>
				<c:forEach var="qna" items="${sysQnaList}">
					<div class="sysqna-item" data-qna-id="${qna.qnaId}">
						<div class="sysqna-question">
							<span class="sysqna-title"> Q. <span
								class="sysqna-content-ellipsis">${qna.content}</span> <c:if
									test="${qna.status == 'WAITING'}">
									<span class="sysqna-label">접수</span>
								</c:if> <c:if test="${qna.status == 'ANSWERED'}">
									<span class="sysqna-label answered">답변완료</span>
								</c:if>
							</span> <span class="sysqna-date">${fn:substring(fn:replace(qna.createdAt, 'T', ' '), 0, 16)}</span>
							<button class="sysqna-toggle-detail" type="button">&#9660;</button>
						</div>
						<div class="sysqna-detail" style="display: none;">
							<div class="sysqna-actions" style="margin-bottom: 14px;">
								<c:if test="${qna.status == 'WAITING'}">
									<a href="/seller/system/edit?qnaId=${qna.qnaId}"
										class="sysqna-edit">수정</a>
								</c:if>
							</div>
							<div class="sysqna-content">${qna.content}</div>
							<c:choose>
								<c:when test="${not empty qna.answerContent}">
									<div class="sysqna-answer">
										<b>A. 답변완료</b>
										<div>${qna.answerContent}</div>
										<span>
											
										</span>
										<span class="sysqna-answer-date">
											관리자 ${fn:substring(fn:replace(qna.answeredAt, 'T', ' '), 0, 16)}
										</span>
									</div>
								</c:when>
								<c:otherwise>
									<div class="sysqna-no-answer">
										아직 등록된 답변이 없습니다.<br>‘접수’ 상태에서는 문의를 수정하실 수 있습니다.
									</div>
								</c:otherwise>
							</c:choose>
						</div>
					</div>
				</c:forEach>
			</c:otherwise>
		</c:choose>
	</div>
	<!-- 페이징 -->
	<div class="paging-container">
		<c:if test="${totalPage > 1}">
			<ul class="paging">
				<c:if test="${curPage > 1}">
					<li><a href="?userId=${userId}&page=${curPage-1}">이전</a></li>
				</c:if>
				<c:forEach var="p" items="${pageList}">
					<li class="${curPage == p ? 'active' : ''}"><a
						href="?userId=${userId}&page=${p}">${p}</a></li>
				</c:forEach>
				<c:if test="${curPage < totalPage}">
					<li><a href="?userId=${userId}&page=${curPage+1}">다음</a></li>
				</c:if>
			</ul>
		</c:if>
	</div>
</div>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="/js/seller/seller_sysQna_list.js"></script>