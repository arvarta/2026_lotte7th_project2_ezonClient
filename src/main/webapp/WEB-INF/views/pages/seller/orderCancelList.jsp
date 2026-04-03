<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>주문취소 조회</title>
    <link rel="stylesheet" href="/css/seller/order-style.css">
</head>
<body>
<div class="order-wrapper">

    <!-- 주문취소 조회 제목 -->
    <h3>주문취소 조회</h3>

    <!-- 상단 카드 -->
    <div class="status-boxes">
        <div class="status-box">
            구매자 주문취소
            <span>1 건</span>
        </div>
        <div class="status-box">
            판매자 주문취소
            <span>1 건</span>
        </div>
    </div>

    <!-- 주문취소 내역 -->
    <h3>주문취소 내역 <span>(총 2건)</span></h3>
    <table class="sales-table">
        <thead>
            <tr>
                <th>주문번호</th>
                <th>구분</th>
                <th>취소사유</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>101123123456</td>
                <td>구매자</td>
                <td>단순변심</td>
            </tr>
            <tr>
                <td>101123123456</td>
                <td>판매자</td>
                <td>일시품절</td>
            </tr>
        </tbody>
    </table>

    <!-- 페이징 -->
    <div class="pagination">
        <span>&laquo;</span>
        <span class="active">1</span>
        <a href="#">2</a>
        <a href="#">3</a>
        <a href="#">4</a>
        <a href="#">5</a>
        <a href="#">6</a>
        <a href="#">7</a>
        <a href="#">8</a>
        <a href="#">9</a>
        <a href="#">10</a>
        <span>&raquo;</span>
    </div>
</div>
</body>
</html>
