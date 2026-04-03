<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>거래 목록</title>
	<script src="${pageContext.request.contextPath}/js/admin/orderList.js"></script>
	<link href="${pageContext.request.contextPath}/css/admin/order-style.css" rel="stylesheet" type="text/css">
</head>
<body>

<div class="tab-container">
    <button id="user-btn" class="tab-button active">구매자 거래 목록</button>
</div>

<table id="order-table">
    <thead>
    <tr>
        <th>주문번호</th>
        <th>제품이름</th>
        <th>주문날짜</th>
        <th>판매자</th>
        <th>구매자</th>
        <th>결제수단</th>
        <th>주문상태</th>
        <th>주문수량(개)</th>
        <th>주문금액</th>
    </tr>
    </thead>
    <tbody>
    <tr>
    	<td>100001</td>
    	<td>jsp임시상품</td>
    	<td>2024.12.15</td>
    	<td>김덕춘</td>
    	<td>김복자</td>
    	<td>환불 완료</td>
    	<td>3</td>
    	<td>73,526</td>
    </tr>
    </tbody>
</table>
    <div id="pagination" class="pagination">
        <span>&laquo;</span>
        <span>&lsaquo;</span>
        <a href="#">1</a>
        <a href="#">2</a>
        <a href="#">3</a>
        <a href="#">4</a>
        <a href="#">5</a>
        <span>&rsaquo;</span>
        <span>&raquo;</span>
    </div>
</html>
