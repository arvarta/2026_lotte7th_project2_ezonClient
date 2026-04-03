<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/buyer/faq.css" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/buyer/notice.css" />

<div class="notice-main">
    <div class="notice-header-row">
        <span class="notice-title">공지사항</span>
    </div>
    <div class="notice-divider"></div>

    <ul class="notice-list">
        <c:choose>
            <c:when test="${empty noticeList}">
                <li class="notice-empty-msg">공지사항이 없습니다.</li>
            </c:when>
            <c:otherwise>
                <c:forEach var="notice" items="${noticeList}" varStatus="status">
					<li class="faq-item <c:if test='${status.first}'>open</c:if>'">
					    <div class="faq-question-row notice-link" data-notice-id="${notice.noticeId}">
					        <div class="faq-question-wrap">
					            <span class="faq-question">${notice.title}</span>
					        </div>
					        <span class="notice-date">
					            <c:choose>
					                <c:when test="${not empty notice.createdAt}">
					                    <fmt:parseDate value="${notice.createdAt}" var="parsedDate" pattern="yyyy-MM-dd'T'HH:mm:ss"/>
					                    <fmt:formatDate value="${parsedDate}" pattern="yyyy.MM.dd"/>
					                </c:when>
					                <c:otherwise>-</c:otherwise>
					            </c:choose>
					        </span>
					        <span class="faq-arrow notice-arrow"></span>
					    </div>
					    <div class="faq-answer notice-content">
					        <pre>${notice.content}</pre>
					        <c:if test="${not empty notice.attachment}">
					            <a href="${notice.attachment}" target="_blank" class="notice-attach">[첨부파일]</a>
					        </c:if>
					    </div>
					</li>
                </c:forEach>
            </c:otherwise>
        </c:choose>
    </ul>
</div>

<jsp:include page="../../include/pagination.jsp" />
<script src="${pageContext.request.contextPath}/js/buyer/notice.js"></script>
