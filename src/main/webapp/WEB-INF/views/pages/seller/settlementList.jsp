<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>정산 신청 내역 조회</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/seller/settlement-style.css">
	<script src="${pageContext.request.contextPath}/js/seller/settlementList.js"></script>
</head>
<body>
<div class="settlement-wrapper">
    <div class="section">
        <h3>정산 신청 내역</h3>
        <table class="sales-table">
            <thead>
                <tr>
                    <th>상태</th>
                    <th>신청일</th>
                    <th>지급일</th>
                    <th>정산 금액</th>
                    <th>계좌 정보</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>신청 완료</td>
                    <td>2025-06-09</td>
                    <td>-</td>
                    <td>250,000 원</td>
                    <td>농협 3521036708343 홍길동</td>
                </tr>
                <tr>
                    <td>지급 완료</td>
                    <td>2025-05-31</td>
                    <td>2025-06-02</td>
                    <td>880,000 원</td>
                    <td>농협 3521036708343 홍길동</td>
                </tr>
                <tr>
                    <td>지급 완료</td>
                    <td>2025-05-30</td>
                    <td>2025-06-02</td>
                    <td>110,000 원</td>
                    <td>농협 3521036708343 홍길동</td>
                </tr>
            </tbody>
        </table>
        <div class="pagination">
            <span>&laquo;</span>
            <span>&lsaquo;</span>
            <a href="#">1</a>
            <a href="#">2</a>
            <a href="#">3</a>
            <a href="#">4</a>
            <a href="#">5</a>
            <a href="#">6</a>
            <a href="#">7</a>
            <a href="#">8</a>
            <a href="#">9</a>
            <a href="#">10</a>
            <span>&rsaquo;</span>
            <span>&raquo;</span>
        </div>
    </div>
</div>
</body>
</html>