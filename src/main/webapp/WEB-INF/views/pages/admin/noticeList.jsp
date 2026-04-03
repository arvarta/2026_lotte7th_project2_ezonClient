<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin/admin_notice.css" />

<div class="notice-main">
    <div class="notice-header-row" style="display: flex; align-items: center;">
        <span class="notice-title">공지사항</span>
        <button id="btnNoticeWrite" class="btn-red" style="margin-left: auto;">공지사항 등록</button>
    </div>
    <div class="notice-divider"></div>

    <c:choose>
        <c:when test="${empty noticeList}">
            <div class="notice-empty-msg">공지사항이 없습니다.</div>
        </c:when>
        <c:otherwise>
            <ul class="notice-list">
                <c:forEach var="notice" items="${noticeList}">
                    <li class="notice-item">
                        <a href="javascript:void(0);" class="notice-link" data-notice-id="${notice.noticeId}">
                            <span class="notice-subject">${notice.title}</span>
                            <span class="notice-date">
                                <fmt:parseDate value="${notice.createdAt}" var="parsedDate" pattern="yyyy-MM-dd'T'HH:mm:ss"/>
                                <fmt:formatDate value="${parsedDate}" pattern="yyyy.MM.dd"/>
                            </span>
                        </a>
                        <div class="notice-content" style="display: none;">
                            <pre>${notice.content}</pre>
                            <c:if test="${not empty notice.attachment}">
                                <a href="${notice.attachment}" target="_blank" class="notice-attach">[첨부파일]</a>
                            </c:if>
                            <div style="margin-top: 12px; text-align: right;">
                                <button class="btn-notice-edit btn-red" 
                                        data-id="${notice.noticeId}" 
                                        data-title="${notice.title}" 
                                        data-content="${notice.content}" 
                                        data-attachment="${notice.attachment}">
                                    수정
                                </button>
                                <button class="btn-notice-delete btn-red" data-id="${notice.noticeId}">삭제</button>
                            </div>
                        </div>
                    </li>
                </c:forEach>
            </ul>
        </c:otherwise>
    </c:choose>
</div>

<jsp:include page="../../include/pagination.jsp" />

<!-- 등록/수정 공지사항 모달 -->
<div id="noticeWriteModal" class="notice-modal" style="display: none;">
    <div class="notice-modal-content">
        <button class="notice-modal-close" id="noticeModalCloseBtn" title="닫기">×</button>
        <h3 id="noticeModalTitle">공지사항 등록</h3>
        <form id="noticeWriteForm" action="javascript:void(0);">
            <input type="text" name="title" placeholder="공지 제목" required />
            <textarea name="content" placeholder="공지 내용" required></textarea>
            <input type="text" name="attachment" placeholder="첨부파일 URL (선택)" />
            <input type="hidden" name="noticeId" /> <!-- 수정용 -->
            <input type="hidden" name="type" value="ADMIN" />
            <div class="notice-modal-btns">
                <button type="button" id="noticeModalCancelBtn" class="btn-red">취소</button>
                <button type="submit" class="btn-red">저장</button>
            </div>
        </form>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/admin/admin_notice.js"></script>
