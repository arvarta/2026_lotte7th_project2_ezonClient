<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/buyer/customer.css" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/buyer/faq.css" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/buyer/notice.css" />

<div class="cs-container sub">
    <main class="cs-main">
        <!-- 고객센터 안내 -->
        <div class="cs-contact-title">롯데ON 고객센터</div>
        <section class="cs-contact-box">
            <div class="cs-contact-box-left">
                <div class="cs-contact-number">
                    1899-7000 <span class="cs-contact-free">(유료)</span>
                </div>
                <div class="cs-contact-desc">월~금요일 09:00 ~ 18:00 · 주말, 공휴일 휴무</div>
            </div>
            <a href="/buyer/customer/oneToOnes/write" class="cs-inquiry-btn">1:1 문의하기</a>
        </section>

        <!-- FAQ 영역 -->
        <section class="cs-faq-top">
            <div class="cs-faq-title-row">
                <span class="cs-section-title">쇼핑 FAQ</span>
                <a href="/buyer/faq" class="cs-more-link">전체보기 &gt;</a>
            </div>
            <div class="cs-section-divider"></div>
            <c:choose>
                <c:when test="${empty faqList}">
                    <div class="cs-empty-msg">FAQ가 없습니다.</div>
                </c:when>
                <c:otherwise>
                    <ul class="faq-list">
                        <c:forEach var="faq" items="${faqList}">
                            <li class="faq-item" id="faq${faq.faqId}">
                                <div class="faq-question-row">
                                    <span class="faq-question">${faq.faqTitle}</span>
                                    <span class="faq-arrow"></span>
                                </div>
                                <div class="faq-answer">${faq.faqContent}</div>
                            </li>
                        </c:forEach>
                    </ul>
                </c:otherwise>
            </c:choose>
        </section>

        <!-- 공지사항 영역 -->
        <section class="cs-notice-section">
            <div class="cs-faq-title-row">
                <span class="cs-section-title">공지사항</span>
                <a href="/buyer/notice" class="cs-more-link">전체보기 &gt;</a>
            </div>
            <div class="cs-section-divider"></div>
            <c:choose>
                <c:when test="${empty noticeList}">
                    <div class="cs-empty-msg">공지사항이 없습니다.</div>
                </c:when>
                <c:otherwise>
                    <ul class="faq-list">
                        <c:forEach var="notice" items="${noticeList}">
                            <li class="faq-item" id="notice${notice.noticeId}">
                                <div class="faq-question-row" style="justify-content: space-between;">
                                    <span class="faq-question">${notice.title}</span>
                                    <span class="cs-notice-date">
                                        <c:choose>
                                            <c:when test="${not empty notice.createdAt}">
                                                <fmt:parseDate value="${notice.createdAt}" var="parsedDate" pattern="yyyy-MM-dd'T'HH:mm:ss" />
                                                <fmt:formatDate value="${parsedDate}" pattern="yyyy.MM.dd" />
                                            </c:when>
                                            <c:otherwise>-</c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                                <div class="faq-answer">${notice.content}</div>
                            </li>
                        </c:forEach>
                    </ul>
                </c:otherwise>
            </c:choose>
        </section>
    </main>
</div>

<script src="${pageContext.request.contextPath}/js/buyer/faq.js"></script>
