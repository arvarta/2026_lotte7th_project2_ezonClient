<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/buyer/customer.css" />

<div class="cs-container">
    <!-- 좌측 LNB -->
    <nav class="cs-lnb">
        <h2 class="cs-lnb-title">고객센터</h2>
        <ul class="cs-lnb-list">
            <li>
                <a href="/buyer/faq">쇼핑 FAQ</a>
            </li>
            <li>
                <a href="/buyer/notice">공지사항</a>
            </li>
            <li>
                <a href="/buyer/customer/oneToOnes/write">1:1 문의하기</a>
            </li>
        </ul>
    </nav>

  	<div class="contentInner">
		<c:import url="${subContentPage}"></c:import>
    </div>
</div>
