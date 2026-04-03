<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>반품관리</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/seller/order-style.css">
	<script src="${pageContext.request.contextPath}/js/seller/orderClaim.js"></script>
</head>
<body>
<div class="settlement-wrapper">
    <div class="section">
        <h3>반품관리 </h3>

        <div class="status-boxes">
            <div id="rejectCount" class="status-box">
                반품거절
                <span>1 건</span>
            </div>
            <div id="readyCount" class="status-box">
                반품접수
                <span>1 건</span>
            </div>
            <div id="completeCount" class="status-box">
                반품승인
                <span>1 건</span>
            </div>
        </div>

        <h3>반품내역 (미처리/처리중<span id = "processingCount" class="highlight-red">3</span>건)</h3>
        <table class="sales-table">
            <thead>
                <tr>
                    <th>주문번호</th>
                    <th>상태</th>
                    <th>주문금액</th>
                    <th>반품사유</th>
                    <th>관리</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>101123123456</td>
                    <td>반품접수</td>
                    <td>67900</td>
                    <td>단순변심</td>
                    <td>
                        <button class="btn btn-gray">거절</button>
                        <button class="btn btn-red">승인</button>
                    </td>
                </tr>
                <tr>
                    <td>101123123456</td>
                    <td>반품거절(반송 준비중)</td>
                    <td>67900</td>
                    <td>단순변심</td>
                    <td><button class="btn btn-red">출고완료</button></td>
                </tr>
                <tr>
                    <td>101123123456</td>
                    <td>반품거절(반송중)</td>
                    <td>67900</td>
                    <td>파손 및 불량</td>
                    <td><button class="btn btn-red">배송추적</button></td>
                </tr>
                <tr>
                    <td>101123123456</td>
                    <td>반품거절(거절완료)</td>
                    <td>67900</td>
                    <td>단순변심</td>
                    <td>반송완료</td>
                </tr>
                <tr>
                    <td>101123123456</td>
                    <td>반품완료</td>
                    <td>67900</td>
                    <td>파손 및 불량</td>
                    <td>계좌환불완료</td>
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
            <span>&rsaquo;</span>
            <span>&raquo;</span>
        </div>
    </div>
</div>
<!-- 모달 -->
<div id="returnModal" class="modal">
  <div class="modal-content">
    <span class="close">&times;</span>
    <h3>교환승인</h3>
    <label>운송장 번호</label>
    <input type="text" id="trackingNumber" placeholder="운송장 번호 입력">
    <input type="hidden" id="targetOiId">
    <button class="btn btn-red confirm">확인</button>
  </div>
</div>