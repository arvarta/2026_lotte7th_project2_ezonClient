<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/seller/seller_qna_list.css">

<%
    // 기간 상단 표시용
    String startDateStr = request.getParameter("startDate");
    String endDateStr = request.getParameter("endDate");
    String periodDisplay = "기간 전체";
    if (startDateStr != null && !startDateStr.isBlank() && endDateStr != null && !endDateStr.isBlank()) {
        String start = startDateStr.replaceFirst("^0+", "").replace("-", ".");
        String end = endDateStr.replaceFirst("^0+", "").replace("-", ".");
        periodDisplay = start + " ~ " + end;
    } else if ("today".equals(request.getParameter("period"))) {
        periodDisplay = "기간 오늘";
    } else if ("7days".equals(request.getParameter("period"))) {
        periodDisplay = "기간 지난 7일";
    } else if ("30days".equals(request.getParameter("period"))) {
        periodDisplay = "기간 지난 30일";
    }
%>
<div class="qna-container">
    <!-- 검색 필터 상단 -->
    <div class="qna-filter-wrap">
        <button type="button" class="qna-btn qna-btn-red active"><%= periodDisplay %></button>
        <button type="button" class="qna-btn qna-btn-red-outline">
            <c:choose>
                <c:when test="${empty param.status || param.status eq ''}">판매상태 전체</c:when>
                <c:when test="${param.status eq 'ANSWERED'}">답변 완료</c:when>
                <c:when test="${param.status eq 'WAITING'}">미답변</c:when>
                <c:otherwise>${param.status}</c:otherwise>
            </c:choose>
        </button>
        <button type="button" class="qna-btn qna-btn-red-outline">
            <c:choose>
                <c:when test="${not empty param.keyword}">키워드: ${param.keyword}</c:when>
                <c:otherwise>상세조건 없음</c:otherwise>
            </c:choose>
        </button>
    </div>
    <!-- 검색박스 -->
    <div class="qna-search-box">
        <form id="qna-search-form" method="get" autocomplete="off">
            <div class="qna-row">
                <div class="qna-label">기간</div>
                <div class="qna-date-btns">
                    <button type="button" class="qna-btn small <c:if test='${empty param.period || param.period == "today"}'>qna-btn-red active</c:if>">오늘</button>
                    <button type="button" class="qna-btn small <c:if test='${param.period == "7days"}'>qna-btn-red active</c:if>">지난 7일</button>
                    <button type="button" class="qna-btn small <c:if test='${param.period == "30days"}'>qna-btn-red active</c:if>">지난 30일</button>
                </div>
                <input type="hidden" name="period" value="${param.period}"/>
                <input type="text" name="startDate" id="startDateInput"
                    value="<c:out value='${fn:replace(param.startDate, "-", ".")}'/>"
                    placeholder="연도.월.일" style="width:100px;text-align:center;" />
                ~
                <input type="text" name="endDate" id="endDateInput"
                    value="<c:out value='${fn:replace(param.endDate, "-", ".")}'/>"
                    placeholder="연도.월.일" style="width:100px;text-align:center;" />

                <div class="qna-label">상태</div>
                <select name="status" id="qna-status">
                    <option value="">전체</option>
                    <option value="ANSWERED" <c:if test='${param.status == "ANSWERED"}'>selected</c:if>>답변 완료</option>
                    <option value="WAITING" <c:if test='${param.status == "WAITING"}'>selected</c:if>>미답변</option>
                </select>
                <div class="qna-label">상세검색</div>
                <input type="text" name="keyword" value="${param.keyword}" placeholder="검색어 입력">
                <button type="reset" class="qna-btn qna-btn-gray small">초기화</button>
                <button type="submit" class="qna-btn qna-btn-red small">검색</button>
            </div>
        </form>
    </div>

    <!-- QnA 테이블 -->
    <table class="qna-table">
        <thead>
            <tr>
                <th>등록일</th>
                <th>문의 ID</th>
                <th>상품명</th>
                <th>질문</th>
                <th>답변 상태</th>
                <th>작성자</th>
                <th>답변 작성일</th>
                <th>처리</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="qna" items="${qnaList}" varStatus="status">
                <tr>
                    <td>
                        <c:choose>
                            <c:when test="${not empty qna.createdAt}">
                                <c:out value="${fn:replace(qna.createdAt, '-', '.')}"/>
                            </c:when>
                            <c:otherwise>-</c:otherwise>
                        </c:choose>
                    </td>
                    <td>${qna.qnaId}</td>
                    <td>${qna.productName}</td>
                    <td>${qna.content}</td>
                    <td class="${empty qna.answerContent ? 'waiting' : 'answered'}">
                        <c:choose>
                            <c:when test="${not empty qna.answerContent}">답변 완료</c:when>
                            <c:otherwise>미답변</c:otherwise>
                        </c:choose>
                    </td>
                    <td>${qna.userId}</td>
                    <td>
                        <c:choose>
                            <c:when test="${not empty qna.answerContent}">
                                <c:out value="${fn:replace(qna.answeredAt, '-', '.')}" />
                            </c:when>
                            <c:otherwise>-</c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${not empty qna.answerContent}">
                                <button type="button" class="qna-btn qna-btn-gray small"
                                    onclick="location.href='${pageContext.request.contextPath}/seller/qna/answerEdit?qnaId=${qna.qnaId}'">수정</button>
                            </c:when>
                            <c:otherwise>
                                <button type="button" class="qna-btn qna-btn-red small"
                                    onclick="location.href='${pageContext.request.contextPath}/seller/qna/answerWrite?qnaId=${qna.qnaId}'">답변작성</button>
                            </c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <!-- 페이징 네비게이션 -->
    <div class="pagination">
        <c:if test="${curPage > 1}">
            <a href="?page=${curPage - 1}&keyword=${keyword}&status=${status}&period=${period}&startDate=${param.startDate}&endDate=${param.endDate}">&lt;</a>
        </c:if>
        <c:forEach begin="${blockStart}" end="${blockEnd}" var="p">
            <a href="?page=${p}&keyword=${keyword}&status=${status}&period=${period}&startDate=${param.startDate}&endDate=${param.endDate}" class="${p == curPage ? 'active' : ''}">${p}</a>
        </c:forEach>
        <c:if test="${curPage < totalPage}">
            <a href="?page=${curPage + 1}&keyword=${keyword}&status=${status}&period=${period}&startDate=${param.startDate}&endDate=${param.endDate}">&gt;</a>
        </c:if>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/seller/seller_qna_search.js"></script>