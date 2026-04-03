<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>주문/배송관리</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/seller/order-style.css">
	<script src="${pageContext.request.contextPath}/js/seller/orderListServe.js"></script>
</head>
<body>
<div class="section">
    <h3>주문/배송관리 </h3>

    <div class="status-boxes">
        <div id="paidCount" class="status-box">
            주문접수
            <span>1 건</span>
        </div>
        <div id="readyCount" class="status-box">
            주문진행
            <span>1 건</span>
        </div>
        <div id="completeCount" class="status-box">
            주문완료
            <span>1 건</span>
        </div>
    </div>

    <h3>반품내역 (미처리/처리중<span id = "processingCount" class="highlight-red">3</span>건)</h3>
    <table class="sales-table">
        <thead>
            <tr>
                <th>주문번호</th>
                <th>상품명</th>
                <th>주문 상세 상태</th>
                <th>상품 결제 금액</th>
                <th>결제수단</th>
                <th>관리</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>101123123456</td>
                <td>줄무늬양말</td>
                <td>주문접수</td>
                <td>67900</td>
                <td>국민카드</td>
                <td>
                    <button class="btn btn-gray btn-reject">거절</button>
                    <button class="btn btn-red btn-approve">승인</button>
                </td>
            </tr>
            <tr>
                <td>101123123456</td>
                <td>나프탈렌</td>
                <td>상품 준비중</td>
                <td>67900</td>
                <td>롯데카드</td>
                <td><button class="btn btn-red change">배송시작</button></td>
            </tr>
            <tr>
                <td>101123123456</td>
                <td>페브리즈</td>
                <td>배송 준비중</td>
                <td>67900</td>
                <td>삼성카드</td>
                <td><button class="btn btn-red change">출고완료</button></td>
            </tr>
            <tr>
                <td>101123123456</td>
                <td>당근 10kg</td>
                <td>배송 중</td>
                <td>67900</td>
                <td>국민카드</td>
                <td><button class="btn btn-red check">배송추적</button></td>
            </tr>
            <tr>
                <td>101123123456</td>
                <td>짱구 잠옷</td>
                <td>배송 완료</td>
                <td>67900</td>
                <td>신한카드</td>
                <td></td>
            </tr>
            <tr>
                <td>179033123456</td>
                <td>마인크래프트 곡괭이</td>
                <td>구매 확정</td>
                <td>67900</td>
                <td>롯데카드</td>
                <td></td>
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
</div>
<!-- 배송 모달 -->
<div id="deliveryModal" class="modal">
  <div class="modal-content">
    <span class="close">&times;</span>
    <h3>배송하기</h3>
    <label>운송장 번호</label>
    <input type="text" id="trackingNumber" placeholder="운송장 번호 입력">
    <input type="hidden" id="targetOiId">
    <button class="btn btn-red confirm">확인</button>
  </div>
</div>
<!-- 거부 모달 -->
<div id="cancelModal" class="modal">
  <div class="modal-content">
    <span class="close">&times;</span>
    <h3>주문 취소</h3>
    <div>
      <span>주문 번호</span>
      <span id="oNum">101565454</span>
    </div>
    <div class="cancel-info">
      <div class="cancel-label">취소 사유</div>
        <select name="reason">
        	<option value="일시 품절">일시 품절</option>
        	<option value="배송불가지역">배송불가지역</option>
        </select>
    </div>
	<input type="hidden" id="cTargetOiId">
    <button type="button" class="btn btn-red cancel">확인</button>
  </div>
</div>
<!-- 배달 현황 모달 -->
<div id="nowDeliveryModal" class="modal">
	<div class="modal-content">
	    <input type="hidden" id="tempOiId">
		<span class="close">&times;</span>
	    <h3>배송추적</h3>
		<img alt="현황 이미지" src="/ezonClient/src/main/resources/static/img/delivary.svg">
		<br>
		<button class="btn btn-red temp-change">임시완료</button>
	</div>
</div>