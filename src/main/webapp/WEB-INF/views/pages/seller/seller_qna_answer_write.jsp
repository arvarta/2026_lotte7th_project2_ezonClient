<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/seller/seller_qna_answer_form.css">

<div class="qna-answer-container">
    <h2>문의 답변</h2>
    <div class="qna-question-box">
        <div class="question-title">상품명</div>
        <div class="question-value">${qna.productName}</div>
        <div class="question-title">질문내용</div>
        <div class="question-value">${qna.content}</div>
        <div class="question-title">작성자</div>
        <div class="question-value">${qna.userName}</div>
        <div class="question-title">문의 등록일</div>
        <div class="question-value">
            <c:out value="${fn:substring(fn:replace(qna.createdAt, 'T', ' '), 0, 16)}" />
        </div>
    </div>
    <form id="answerForm" method="post"
      action="${pageContext.request.contextPath}/seller/qna/${mode == 'edit' ? 'answerEdit' : 'answerWrite'}">
        <input type="hidden" name="qnaId" value="${qna.qnaId}" />
        <div class="answer-label">답변 내용</div>
        <textarea name="answerContent" id="answerContent" rows="8" placeholder="답변을 입력하세요">${qna.answerContent}</textarea>
        <div class="answer-actions">
            <button type="button" class="qna-btn qna-btn-gray" onclick="history.back();">취소</button>
            <button type="submit" class="qna-btn qna-btn-red">
                <c:choose>
                    <c:when test="${not empty qna.answerContent}">수정하기</c:when>
                    <c:otherwise>답변 등록</c:otherwise>
                </c:choose>
            </button>
        </div>
    </form>
</div>
