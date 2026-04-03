<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>정산 관리</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin/settlement-style.css">
	<script src="${pageContext.request.contextPath}/js/admin/settlementServe.js"></script>
</head>
<body>
<div class="container">
    <h2>정산 관리</h2>

    <div class="top-buttons">
        <button class="btn btn-blue">정산 목록 전체 조회</button>
    </div>

    <table id="settlementTableBody" class="settlement-table">
        <thead>
            <tr>
                <th>정산 번호</th>
                <th>판매자</th>
                <th>정산 금액</th>
                <th>정산일</th>
                <th>상태</th>
                <th>처리</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>S2025001</td>
                <td>abc_shop</td>
                <td>₩1,200,000</td>
                <td>2025-06-01</td>
                <td><span class="status complete">완료</span></td>
                <td><button class="btn btn-disabled" disabled>처리 완료</button></td>
            </tr>
            <tr>
                <td>S2025001</td>
                <td>abc_shop</td>
                <td>₩1,200,000</td>
                <td>2025-06-01</td>
                <td><span class="status pending">미처리</span></td>
                <td><button class="btn btn-blue">처리</button></td>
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
</body>
</html>
