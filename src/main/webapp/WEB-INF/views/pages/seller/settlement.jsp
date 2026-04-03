<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>정산 신청</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/seller/settlement-style.css">
    <script src="${pageContext.request.contextPath}/js/port.js"></script> <!-- ★ port.js 먼저 -->
    <script src="${pageContext.request.contextPath}/js/seller/settlementChart.js"></script> <!-- ★ 그다음 settlementChart.js -->
</head>
<body>
<div class="settlement-wrapper">
    <!-- 매출현황 -->
    <div class="section">
        <h3>매출현황(구매 확정)</h3>
        <table class="sales-table">
            <thead>
                <tr>
                    <th>건수</th>
                    <th>정산대상판매가(A)</th>
                    <th>수수료(n%)</th>
                    <th>정산 가능 금액</th>
                </tr>
            </thead>
            <tbody>
                <tr>
					<td id="count">-</td>
					<td id="totalPrice">-</td>
					<td id="fee">-</td>
					<td id="availablePrice">-</td>
                </tr>
            </tbody>
        </table>
    </div>    
</div>
<div class="settlement-wrapper">
	<jsp:include page="applySettlement.jsp"></jsp:include>
</div>
</body>
</html>