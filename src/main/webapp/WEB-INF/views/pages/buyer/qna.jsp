<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<div class="qna-list-wrap">
    <h3 class="qna-title">QnA</h3>
    <c:if test="${empty qnaList}">
        <div class="no-qna">등록된 문의가 없습니다.</div>
    </c:if>
    <c:if test="${not empty qnaList}">
        <c:forEach var="qna" items="${qnaList}">
            <div class="qna-item">
                <div class="qna-content-wrap">
                    <div class="qna-question">
                        <span class="qna-label">Q.</span>
                        <span class="qna-content">${qna.content}</span>
                    </div>
                    <div class="qna-meta">
                        <span class="qna-user">${qna.userName != null ? qna.userName : qna.userId}</span>
                        <span class="qna-date">
                            <c:out value="${fn:substring(qna.createdAt, 0, 10)}"/>
                            <span style="color:#aaa; font-size:13px; margin-left:2px;">${fn:substring(qna.createdAt, 11, 16)}</span>
                        </span>
                    </div>
                </div>
                <c:choose>
                    <c:when test="${not empty qna.answerContent}">
                        <div class="qna-answer-wrap">
                            <span class="qna-label answered">A.</span>
                            <span class="qna-answer">${qna.answerContent}</span>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="qna-answer-wrap">
                            <span class="qna-label waiting">A.</span>
                            <span class="qna-answer waiting">답변대기</span>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </c:forEach>
    </c:if>
</div>
