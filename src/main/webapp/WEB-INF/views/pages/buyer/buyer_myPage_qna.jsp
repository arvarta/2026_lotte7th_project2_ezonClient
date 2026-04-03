<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/buyer/myPage_qna.css" />
<div class="qna-container">
	<h2 class="qna-title-main">1:1 문의 내역</h2>
	<input type="hidden" id="userId" value="${userId}" />
	<div class="qna-tabs">
		<a href="?tab=system&userId=${userId}&page=1&perPage=${perPage}"
			class="qna-tab${activeTab == 'system' ? ' active' : ''}">고객센터 문의</a>
		<a href="?tab=product&userId=${userId}&page=1&perPage=${perPage}"
			class="qna-tab${activeTab == 'product' ? ' active' : ''}">판매자 문의</a>
	</div>
	<div class="qna-summary">
		<div>
			<span>총 문의</span> <b>${totalCnt}</b>
		</div>
		<div>
			<span>답변 완료</span> <b>${answeredCnt}</b>
		</div>
		<div>
			<span>처리중</span> <b>${waitingCnt}</b>
		</div>
		<div>
			<span>접수</span> <b>${waitingCnt}</b>
		</div>
	</div>
	<div class="qna-list">
		<c:choose>
			<c:when test="${empty myQnaList}">
				<div class="qna-empty">
					<div class="empty-icon">&#128196;</div>
					문의 내역이 없습니다.
				</div>
			</c:when>
			<c:otherwise>
				<c:forEach var="qna" items="${myQnaList}">
					<div class="qna-item" data-qna-id="${qna.qnaId}">
						<div class="qna-question">
							<span class="qna-title"> Q. <c:if
									test="${activeTab == 'product'}">[${qna.productName}] </c:if> <span
								class="qna-content-ellipsis">${qna.content}</span> <c:if
									test="${qna.status == 'WAITING'}">
									<span class="qna-label">접수</span>
								</c:if> <c:if test="${qna.status == 'ANSWERED'}">
									<span class="qna-label answered">답변완료</span>
								</c:if>
							</span> <span class="qna-date">${fn:substring(fn:replace(qna.createdAt, 'T', ' '), 0, 16)}</span>
							<button class="qna-toggle-detail" type="button">&#9660;</button>
						</div>
						<div class="qna-detail" style="display: none;">
							<div class="qna-actions" style="margin-bottom: 14px;">
								<c:if test="${qna.status == 'WAITING'}">
									<button type="button" class="qna-edit"
										data-qna-id="${qna.qnaId}" data-type="${qna.type}"
										data-content="${fn:escapeXml(qna.content)}">수정</button>
								</c:if>
								<button type="button" class="qna-delete"
									data-qna-id="${qna.qnaId}">삭제</button>
							</div>

							<div class="qna-content">${qna.content}</div>
							<c:choose>
								<c:when test="${qna.status == 'ANSWERED'}">
									<div class="qna-answer">
										<b>A. 처리완료</b>
										<div>${qna.answerContent}</div>
										<span class="qna-answer-company">${qna.companyName}</span> <span
											class="qna-answer-date">${fn:substring(qna.answeredAt, 0, 10)}</span>
									</div>
								</c:when>
								<c:otherwise>
									<div class="qna-no-answer">
										아직 등록된 답변이 없습니다.<br>'접수' 상태에서는 문의를 수정하실 수 있습니다.
									</div>
								</c:otherwise>
							</c:choose>
						</div>
					</div>
				</c:forEach>
			</c:otherwise>
		</c:choose>
	</div>
	<div class="qna-pagination">
		<c:forEach var="p" items="${pageList}">
			<c:choose>
				<c:when test="${p == curPage}">
					<b class="page-active">${p}</b>
				</c:when>
				<c:otherwise>
					<a
						href="?tab=${activeTab}&userId=${userId}&page=${p}&perPage=${perPage}">${p}</a>
				</c:otherwise>
			</c:choose>
		</c:forEach>
	</div>
</div>
<!-- 수정 모달 -->
<div id="qna-edit-modal" style="display: none;">
	<div class="modal-bg"></div>
	<div class="modal-content">
		<h3>문의 수정</h3>
		<textarea id="qna-edit-content" style="width: 100%; height: 80px;">${qna.content}</textarea>
		<div style="margin-top: 16px;">
			<button type="button" id="qna-edit-confirm">저장</button>
			<button type="button" id="qna-edit-cancel">취소</button>
		</div>
	</div>
</div>
<!-- 삭제 모달 -->
<div id="qna-delete-modal" style="display: none;">
	<div class="modal-bg"></div>
	<div class="modal-content">
		<p>
			삭제된 내용은 복구되지 않으며,<br>삭제 후 문의 재등록 시 답변이 지연될 수 있습니다.<br>삭제하시겠습니까?
		</p>
		<button type="button" id="qna-delete-confirm">확인</button>
		<button type="button" id="qna-delete-cancel">취소</button>
	</div>
</div>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script
	src="${pageContext.request.contextPath}/js/buyer/buyer_myPage_qna.js"></script>