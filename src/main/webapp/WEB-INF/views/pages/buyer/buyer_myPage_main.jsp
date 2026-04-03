<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>주문/배송 내역</title>
    <link rel="stylesheet" href="/css/buyer/order_main.css">
    <script src="${pageContext.request.contextPath}/js/buyer/buyer_main.js"></script>
</head>
<body>
<div class="order-main-wrapper">

    <!-- 주문/배송 내역 -->
    <div class="order-header">
       	<a href="/buyer/myPage/orders" class="title">주문/배송 내역 &gt;</a>
    </div>

    <div class="order-status-box">
        <div class="status-circle">
            <span class="count paidOrReady"></span>
            <span class="label">주문접수</span>
        </div>
        <div class="arrow">&gt;</div>
        <div class="status-circle">
            <span class="count shipped"></span>
            <span class="label">배송중</span>
        </div>
        <div class="arrow">&gt;</div>
        <div class="status-circle">
            <span class="count completed delivered"></span>
            <span class="label">배송완료</span>
        </div>
    </div>

    <!-- 찜한 상품 -->
    <div class="wishlist-header">
        <span class="title">
        	<a href="/buyer/wish">찜한 상품 &gt;</a>
        </span>
    </div>
		<div class="wishlist-items">
			
		</div>
	</div>
</body>
</html>
