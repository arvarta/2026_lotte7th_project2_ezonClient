<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>반품관리</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/seller/settlement-style.css">
	<script src="${pageContext.request.contextPath}/js/seller/settlementChart.js"></script>
</head>
<body>
<div class="settlement-wrapper">
    <div class="section">
        <h3>교환관리</h3>

        <div class="status-boxes">
            <div class="status-box">
                교환거절
                <span>1 건</span>
            </div>
            <div class="status-box">
                교환접수
                <span>1 건</span>
            </div>
            <div class="status-box">
                교환진행
                <span>1 건</span>
            </div>
            <div class="status-box">
                교환완료
                <span>1 건</span>
            </div>
        </div>

        <h3>교환내역(미처리/처리중<span class="highlight-red">7</span>건)</h3>
        <table class="sales-table">
            <thead>
                <tr>
                    <th>주문번호</th>
                    <th>상태</th>
                    <th>교환사유</th>
                    <th>관리</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>101356123456</td>
                    <td>교환접수</td>
                    <td>색상 및 사이즈 교환</td>
                    <td>
                        <button class="btn btn-gray">거절</button>
                        <button class="btn btn-red">승인</button>
                    </td>
                </tr>
                <tr>
                    <td>101234756456</td>
                    <td>교환거절(반송준비중)</td>
                    <td>파손 및 불량</td>
                    <td><button class="btn btn-red">출고완료</button></td>
                </tr>
                <tr>
                    <td>101128644436</td>
                    <td>교환거절(반송중)</td>
                    <td>파손 및 불량</td>
                    <td><button class="btn btn-red">배송추적</button></td>
                </tr>
                <tr>
                    <td>101348423456</td>
                    <td>교환거절(거절완료)</td>
                    <td>파손 및 불량</td>
                    <td>반송완료</td>
                </tr>
                <tr>
                    <td>101123467556</td>
                    <td>교환진행(배송준비중)</td>
                    <td>파손 및 불량</td>
                    <td><button class="btn btn-red">출고완료</button></td>
                </tr>
                <tr>
                    <td>101975465676</td>
                    <td>교환진행(배송중)</td>
                    <td>파손 및 불량</td>
                    <td><button class="btn btn-red">배송추적</button></td>
                </tr>
                <tr>
                    <td>101112355774</td>
                    <td>교환완료</td>
                    <td>파손 및 불량</td>
                    <td>-</td>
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
</body>
</html>