<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원탈퇴</title>
<style>
    body {
        font-family: "돋움", Dotum, "Apple SD Gothic Neo", "Malgun Gothic", "맑은 고딕", sans-serif;
        color: #4c4c4c;
        background-color: #fff;
    }

    .withdrawal-container {
        width: 100%;
        max-width: 860px;
        margin: 50px auto; 
        padding: 20px;
        box-sizing: border-box;
    }
    
    h1 {
        font-size: 30px; 
        font-weight: 600;
        padding-bottom: 25px; 
        border-bottom: 2px solid #222;
        margin-top: 0;
        margin-bottom: 50px; 
        color: #222;
        text-align: center;
    }

    .notice-section {
        border: 1px solid #e5e5e5;
        background-color: #f7f7f7;
        padding: 40px; 
        margin-bottom: 40px; 
    }
    
    .notice-section .notice-title {
        font-weight: bold;
        margin-top: 0;
        margin-bottom: 25px; 
        font-size: 17px;
        color: #333;
    }
    
    .notice-section ul {
        list-style: none;
        padding-left: 10px;
        margin: 0;
        color: #555;
        font-size: 15px; 
        line-height: 2.2;
    }
    
    .notice-section ul li::before {
        content: "·"; 
        font-weight: bold;
        display: inline-block;
        width: 1em;
        margin-left: -1em;
    }

    .agreement-section {
        text-align: center;
        margin-bottom: 50px;
    }
    
    .agreement-section label {
        font-size: 15px; 
        cursor: pointer;
        color: #333;
    }
    
    .agreement-section input[type="checkbox"] {
        width: 18px; /* 크기 살짝 증가 */
        height: 18px;
        margin-right: 8px;
        vertical-align: -4px;
        -webkit-appearance: checkbox; 
        -moz-appearance: checkbox;
        appearance: checkbox;
    }
    
    .error-message {
        color: #e03131;
        font-size: 15px; 
        font-weight: bold;
        text-align: center;
        margin-bottom: 25px; 
    }

    .password-section {
        margin-bottom: 50px; 
        border-top: 1px solid #e5e5e5;
        padding-top: 40px; 
    }
    
    .password-section label {
        display: block;
        font-weight: bold;
        margin-bottom: 15px;
        font-size: 16px; 
        color: #333;
    }
    
    .password-input {
        width: 100%;
        height: 50px;
        padding: 0 15px;
        font-size: 16px; 
        border: 1px solid #ccc;
        box-sizing: border-box;
    }
    
    .submit-btn {
        width: 240px; 
        height: 56px; 
        display: block;
        margin: 0 auto;
        font-size: 17px; 
        font-weight: bold;
        color: #fff;
        background-color: #d7211e;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        transition: background-color 0.2s;
    }
    
    .submit-btn:hover {
        background-color: #c01310;
    }
</style>
</head>
<body>

<div class="withdrawal-container">
    <h1>회원탈퇴</h1>

    <div class="notice-section">
        <p class="notice-title">회원탈퇴 전 다음 사항을 확인해 주세요.</p>
        <ul>
            <li>탈퇴 후 48시간 이내 재가입이 불가능합니다.</li>
            <li>작성 리뷰/댓글은 복구되지 않습니다.</li>
            <li>진행 중인 주문/클레임은 해소 후 탈퇴 가능합니다.</li>
        </ul>
    </div>
    
    <form id="withdrawalForm" action="/api/profile/users/me/withdraw" method="POST" onsubmit="return validateForm();">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

        <div class="agreement-section">
            <label for="agree">
                <input type="checkbox" id="agree" name="agree">
                위 내용을 모두 확인하였으며, 탈퇴에 동의합니다.
            </label>
        </div>
	    
	    <c:if test="${not empty error}">
	        <p class="error-message">${error}</p>
	    </c:if>

        <div class="password-section">
            <label for="password">현재 비밀번호</label>
            <input type="password" id="password" name="password" class="password-input" placeholder="비밀번호를 입력하세요" required>
        </div>

        <button type="submit" class="submit-btn">탈퇴하기</button>
    </form>
</div>

<script>
    function validateForm() {
        const isAgreed = document.getElementById('agree').checked;
        if (!isAgreed) {
            alert('탈퇴 안내 사항 확인 후 동의해주세요.');
            return false;
        }

        const password = document.getElementById('password').value;
        if (!password) {
            alert('비밀번호를 입력해주세요.');
            document.getElementById('password').focus();
            return false;
        }
        
        if (!confirm('정말로 회원 탈퇴를 진행하시겠습니까?')) {
            return false;
        }

        return true;
    }
</script>

</body>
</html>