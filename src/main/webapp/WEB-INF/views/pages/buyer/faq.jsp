<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/buyer/faq.css" />

<div class="faq-container">
    <c:if test="${isAdmin}">
        <button id="btnFaqWrite">FAQ 등록</button>
    </c:if>
    <div class="faq-main">
        <div class="faq-header-row">
            <span class="faq-title">쇼핑 FAQ</span>
        </div>
        <div class="faq-divider"></div>
        <ul class="faq-list">
            <c:choose>
                <c:when test="${empty faqList}">
                    <li class="faq-empty-msg">FAQ가 없습니다.</li>
                </c:when>
                <c:otherwise>
                    <c:forEach var="faq" items="${faqList}" varStatus="status">
						<li class="faq-item" id="faq${faq.faqId}">
						    <div class="faq-question-row">
						        <div class="faq-question-wrap">
						            <span class="faq-question">${faq.faqTitle}</span>
						        </div>
						        <c:if test="${isAdmin}">
						            <div class="faq-actions">
						                <button type="button" class="btn-faq-edit" 
						                    data-id="${faq.faqId}" 
						                    data-title="${faq.faqTitle}" 
						                    data-content="${faq.faqContent}">
						                    수정
						                </button>
						                <button type="button" class="btn-faq-delete" data-id="${faq.faqId}">삭제</button>
						            </div>
						        </c:if>
						        <span class="faq-arrow"></span>
						    </div>
						    <div class="faq-answer">${faq.faqContent}</div>
						</li>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </ul>
    </div>
</div>

<c:if test="${isAdmin}">
    <div id="faqWriteModal">
        <div class="faq-modal-content">
            <button class="faq-modal-close" id="faqModalCloseBtn" title="닫기">×</button>
            <h3 id="faqModalTitle">FAQ 등록</h3>
            <form id="faqWriteForm" action="javascript:void(0);">
                <input type="text" name="faqTitle" placeholder="FAQ 제목" required />
                <textarea name="faqContent" placeholder="FAQ 내용" required></textarea>
                <div class="faq-modal-btns">
                    <button type="button" id="faqModalCancelBtn">취소</button>
                    <button type="submit">등록</button>
                </div>
            </form>
        </div>
    </div>
</c:if>
<jsp:include page="../../include/pagination.jsp" />
<script src="${pageContext.request.contextPath}/js/buyer/faq.js"></script>
