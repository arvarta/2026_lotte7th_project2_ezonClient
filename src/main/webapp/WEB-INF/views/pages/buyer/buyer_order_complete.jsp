<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<link
	href="${pageContext.request.contextPath}/css/buyer/order_payment.css"
	rel="stylesheet" type="text/css">
<script src="${pageContext.request.contextPath}/js/port.js"></script>
<script src="${pageContext.request.contextPath}/js/buyer/buyer_order_complete.js"></script>

<input type="hidden" id="orderedNum" value="${orderDetail.order.orderedNum}">

<!-- buyer_order_complete.jsp -->
<div class="order-success-page" id="successPage">
    <div class="order-success-center">
        <div class="order-success-check"><span>&#10003;</span></div>
        <div class="order-success-title">즐거운 쇼핑 하셨나요?</div>
        <div class="order-success-mainbox">
            <div class="order-success-addressbar">
                <b>${orderDetail.address.recipientName}</b>
                <span>${orderDetail.address.recipientAddr1} ${orderDetail.address.recipientAddr2}<br>${orderDetail.address.recipientTel}</span>
            </div>
            <div class="order-success-amountline">
                <div class="order-success-amountlabel">
                    결제금액은 <b id="successTotal"><fmt:formatNumber value="${orderDetail.order.totalAmount}" type="number"/></b>원이에요
                </div>
            </div>
            <div class="order-success-payrow">
                <span class="order-success-method">
	                <c:choose>
				        <c:when test="${orderDetail.cardType == 'LOTTE'}">롯데카드</c:when>
				        <c:when test="${orderDetail.cardType == 'SHINHAN'}">신한카드</c:when>
				        <c:when test="${orderDetail.cardType == 'KB'}">국민카드</c:when>
				        <c:when test="${orderDetail.cardType == 'SAMSUNG'}">삼성카드</c:when>
				        <c:when test="${orderDetail.cardType == 'HYUNDAI'}">현대카드</c:when>
				        <c:otherwise>카드결제</c:otherwise>
				    </c:choose>
                </span>
                <span class="order-success-payamount">
                    <fmt:formatNumber value="${orderDetail.order.totalAmount}" type="number"/>원
                </span>
            </div>
            <div class="order-success-btnline">
                <button class="order-success-detailbtn" onclick="goOrderDetail('${orderDetail.orderedNum}')">주문상세보기</button>
                <button class="order-success-mainbtn" onclick="location.href='/buyer'">계속 쇼핑하기</button>
            </div>
        </div>
    </div>
</div>

