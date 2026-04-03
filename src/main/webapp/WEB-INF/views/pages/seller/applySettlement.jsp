<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<script src="${pageContext.request.contextPath}/js/seller/settlementServe.js"></script>
</head>
<body>
	<div class="section withdrawal-section">
        <h3>출금신청(1영업일 이후 지급)</h3>
        <form class="withdrawal-form">
            <div class="form-group">
                <label for="amount">신청 금액</label>
                <input type="text" id="amount" name="amount"/> 원
            </div>
            <div class="form-group account-info">
                <label>계좌 정보</label>
                <select id="bankName" name="bankName">
                    <option value="">은행 선택</option>
                    <option value="KB">국민은행</option>
                    <option value="SHINHAN">신한은행</option>
                    <option value="LOTTE">우리은행</option>
                    <option value="SAMSUNG">우리은행</option>
                    <option value="HYUNDAI">하나은행</option>
                    <!-- ... 기타 은행 -->
                </select>
                <input type="text" id="accountNum" name="accountNum" placeholder="계좌번호"/>
                <input type="text" id="userName" name="userName" placeholder="신청인"/>
            </div>
            <div class="form-group form-action">
                <button type="submit" class="btn-confirm">정산 신청</button>
            </div>
        </form>
    </div>
</body>
</html>