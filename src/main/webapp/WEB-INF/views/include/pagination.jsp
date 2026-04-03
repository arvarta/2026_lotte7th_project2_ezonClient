<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/common/pagination.css" />
<!--
    include 하는 곳에서
    totalPage, currentPage, perPage(옵션), path(옵션), paramMap(옵션) 등을 model에 담아줘야 함
-->
<div class="pagination">
    <c:if test="${totalPage > 1}">
        <ul class="pagination-list">
            <c:if test="${currentPage > 1}">
                <li>
                    <a href="?page=${currentPage - 1}&perPage=${perPage}">&lt; 이전</a>
                </li>
            </c:if>
            <c:forEach begin="1" end="${totalPage}" var="i">
                <li <c:if test="${currentPage == i}">class="active"</c:if>>
                    <a href="?page=${i}&perPage=${perPage}">${i}</a>
                </li>
            </c:forEach>
            <c:if test="${currentPage < totalPage}">
                <li>
                    <a href="?page=${currentPage + 1}&perPage=${perPage}">다음 &gt;</a>
                </li>
            </c:if>
        </ul>
    </c:if>
</div>

