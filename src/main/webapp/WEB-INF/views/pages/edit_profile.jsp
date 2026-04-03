<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>개인정보 수정</title>
<style>
    body {
        font-family: -apple-system, BlinkMacSystemFont, "Apple SD Gothic Neo", "Pretendard Variable", Pretendard, Roboto, "Noto Sans KR", "Segoe UI", "Malgun Gothic", "Apple Color Emoji", "Segoe UI Emoji", "Segoe UI Symbol", sans-serif;
        background-color: #fff; /* 마이페이지 콘텐츠 영역의 배경은 흰색 */
    }
    .edit-container {
        padding: 2rem;
        max-width: 720px;
        margin: auto;
    }
    .section-title {
        font-size: 1.8rem;
        font-weight: 600;
        border-bottom: 2px solid #212529;
        padding-bottom: 1rem;
        margin-bottom: 1rem;
    }
    .form-row {
        display: flex;
        align-items: center;
        padding: 1.2rem 0;
        border-bottom: 1px solid #f1f3f5;
    }
    .form-row label {
        width: 140px;
        flex-shrink: 0;
        font-weight: 600;
        font-size: 1rem;
        color: #495057;
    }
    .form-row .input-wrapper {
        flex-grow: 1;
        display: flex;
        align-items: center;
        gap: 0.8rem;
    }
    .form-row input[type="text"], .form-row input[type="password"], .form-row input[type="tel"] {
        width: 100%;
        height: 48px;
        padding: 0 15px;
        box-sizing: border-box;
        border: 1px solid #dee2e6;
        border-radius: 4px;
        font-size: 1rem;
    }
    .form-row input:read-only {
        background-color: #f8f9fa;
        color: #868e96;
        border: 1px solid #e9ecef;
    }
    .btn-change {
        flex-shrink: 0;
        padding: 0 1.5rem;
        height: 48px;
        border: 1px solid #495057;
        background-color: #495057;
        color: white;
        cursor: pointer;
        border-radius: 4px;
        font-weight: 600;
    }
    .form-actions {
        text-align: right;
        margin-top: 1.5rem;
        position: relative;
    }
    .link-withdraw {
        position: absolute;
        right: 0;
        bottom: 100%;
        margin-bottom: 1rem;
        font-size: 0.9rem;
        color: #868e96;
        text-decoration: none;
    }
    .link-withdraw:hover {
        text-decoration: underline;
    }
    .btn-save {
        width: 200px;
        height: 52px;
        background-color: #E6002D;
        color: white;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        font-size: 1.1rem;
        font-weight: bold;
    }
</style>
</head>
<body>
    <div class="edit-container">
        <h2 class="section-title">개인정보 수정</h2>
        
        <form action="/api/profile/users/me" method="post">
        <input type="hidden" name="_method" value="PUT">
            <div class="form-row">
                <label for="email">아이디</label>
                <div class="input-wrapper">
                    <input type="text" id="email" name="email" value="이메일 주소(수정 불가)" readonly>
                </div>
            </div>
            
            <div class="form-row">
                <label for="name">이름</label>
                <div class="input-wrapper">
                    <input type="text" id="name" name="name" value="사용자 이름(수정 불가)" readonly>
                </div>
            </div>

            <div class="form-row">
                <label for="password">비밀번호</label>
                <div class="input-wrapper">
                    <input type="password" id="password" value="************" readonly>
                    <button type="button" class="btn-change">변경</button>
                </div>
            </div>

            <div class="form-row">
                <label for="tel">휴대폰 번호</label>
                <div class="input-wrapper">
                    <input type="tel" id="tel" name="tel" placeholder="'-' 없이 휴대폰 번호 입력">
                </div>
            </div>
            
            <div class="form-actions">
                <button type="submit" class="btn-save">저장</button>
            </div>
        </form>
    </div>
</body>
</html>