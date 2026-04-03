<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<link rel="stylesheet" href="/css/admin/admin_qna_detail.css">

<div class="admin-qna-detail-wrap">
	<h2>1:1 문의 상세</h2>
	<div class="qna-info">
		<dl>
			<dt>유형</dt>
			<dd>${qna.type}</dd>
			<dt>상태</dt>
			<dd>${qna.status}</dd>
			<dt>작성자</dt>
			<dd>${qna.userId}</dd>
			<dt>작성일</dt>
			<dd>${fn:replace(qna.createdAt, 'T', ' ')}</dd>
			<dt>문의내용</dt>
			<dd class="qna-content">${qna.content}</dd>
		</dl>
	</div>
	<div class="answer-section">
		<h3>답변</h3>
		<c:choose>
			<c:when test="${not empty qna.answeredAt}">
				<div class="answer-content">${qna.answerContent}</div>
				<button class="btn-edit-answer">답변 수정</button>
				<div id="editAnswerForm" style="display: none;">
					<textarea id="editAnswerTextarea" name="answerContent" minlength="10" maxlength="4000">${qna.answer}</textarea>
					<div class="answer-btns">
						<button class="btn-save-edit">수정 완료</button>
						<button class="btn-cancel-edit">취소</button>
					</div>
				</div>
			</c:when>
			<c:otherwise>
				<form action="/admin/qna/${qna.qnaId}/answer" method="post">
					<input type="hidden" name="qnaId" value="${qna.qnaId}">
					<textarea id="answerTextarea" name="answerContent" minlength="10" maxlength="4000" placeholder="답변 내용을 입력하세요"></textarea>
					<button type="submit">등록</button>
				</form>
			</c:otherwise>
		</c:choose>
		<div id="answerError" class="answer-error"></div>
	</div>
	<div class="btn-back-wrap">
		<a href="/admin/qna?keyword=${keyword}" class="btn-back">목록으로</a>
	</div>
</div>
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="/js/admin/admin_qna_detail.js"></script>
