<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8"/>
  <meta name="_csrf" content="${_csrf.token}"/>
  <meta name="_csrf_header" content="${_csrf.headerName}"/>
  <title>마이페이지</title>
  <style>
    /* 비밀번호 변경 모달 */
    #passwordModal.modal { display: none; position: fixed; top: 0; left: 0; width: 100vw; height: 100vh; background: rgba(0,0,0,0.6); align-items: center; justify-content: center; z-index: 1000; }
    #passwordModal.modal.show { display: flex; }
    #passwordModal .modal-content { background: #fff; border-radius: 8px; width: 90%; max-width: 400px; margin: 0 1rem; padding: 2rem; box-shadow: 0 4px 12px rgba(0,0,0,0.3); position: relative; transform: translateY(-20px); opacity: 0; animation: slideDown 0.3s ease-out forwards; }
    @keyframes slideDown { to { transform: translateY(0); opacity: 1; } }
    #passwordModal .modal-content .close { position: absolute; top: 0.75rem; right: 0.75rem; font-size: 1.25rem; color: #888; cursor: pointer; transition: color 0.2s; }
    #passwordModal .modal-content .close:hover { color: #333; }
    #passwordModal .form-group { margin-bottom: 1rem; }
    #passwordModal .form-group label { display: block; margin-bottom: 0.5rem; font-weight: 600; color: #444; }
    #passwordModal .form-group input { width: 100%; padding: 0.5rem; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
    #passwordModal .error-msg { color: #e03131; margin-top: 0.5rem; }
    #passwordModal .success-msg { color: #2f9e44; margin-top: 0.5rem; }
    #passwordModal .btn-action { display: block; width: 100%; padding: 0.75rem; margin-top: 1rem; background-color: #ff3b30; color: #fff; border: none; border-radius: 4px; font-weight: 600; cursor: pointer; transition: background-color 0.2s; }
    #passwordModal .btn-action:hover { background-color: #e02a1d; }

    /* 프로필/정보관리 */
    .my-page-container { padding: 2rem; max-width: 980px; margin: auto; background-color: #fff; }
    .info-section { margin-bottom: 4rem; }
    .section-title { font-size: 1.5rem; font-weight: 600; border-bottom: 2px solid #212529; padding-bottom: 1rem; margin-bottom: 0; }
    .info-box .info-item { display: flex; justify-content: space-between; align-items: center; padding: 1.5rem 0.5rem; border-bottom: 1px solid #f1f3f5; font-size: 1rem; }
    .info-item .item-label { font-weight: 600; color: #495057; width: 150px; }
    .info-item .item-value { color: #212529; }
    .btn-action { padding: 0.5rem 1.5rem; border: 1px solid #dee2e6; background-color: #fff; cursor: pointer; border-radius: 4px; font-weight: 600; color: #495057; transition: background-color 0.2s, border-color 0.2s; }
    .btn-action:hover { background-color: #f8f9fa; border-color: #adb5bd; }
    .link-action { font-size: 0.95rem; color: #868e96; text-decoration: none; font-weight: 500; }
    .link-action:hover { text-decoration: underline; }

    /* 모달 오버레이, 본문 스크롤 잠금 */
    body.modal-open { overflow:hidden; }
    .modal { display:none; position:fixed; inset:0; background:rgba(0,0,0,0.4); align-items:center; justify-content:center; z-index:1000; }
    .modal.show { display:flex; }
    /* 모달 박스 */
    .modal-content { width:600px; max-width:95%; background:#fff; border-radius:8px; padding:2rem; position:relative; }
    .modal-content .close { position:absolute; top:1rem; right:1rem; font-size:1.25rem; color:#888; cursor:pointer; transition:color .2s; }
    .modal-content .close:hover { color:#333; }
    .delete-terms { font-size:.9rem; line-height:1.6; color:#555; margin-bottom:1.5rem; white-space:pre-line; }
    .form-group { margin-bottom:1rem; }
    .form-group label { display:flex; align-items:center; font-size:.95rem; color:#333; }
    .form-group input[type="checkbox"] { margin-right:.5rem; }
    .form-group input[type="password"] { width:100%; padding:.6rem; border:1px solid #ccc; border-radius:4px; font-size:.95rem; }
    .modal-content .btn-action { width:100%; padding:.75rem; background:#ff3b30; color:#fff; border:none; border-radius:4px; font-size:1rem; font-weight:600; transition:background .2s; }
    .modal-content .btn-action:hover { background:#e02a1d; }
    #deleteError { margin-top:.75rem; font-size:.9rem; color:#e03131; }
    #deleteModal .form-group input[type="checkbox"] {
  width: 16px;
  height: 16px;
  margin-right: 0.5rem;
  -webkit-appearance: checkbox;   /* 사파리, 크롬 */
  -moz-appearance: checkbox;      /* 파이어폭스 */
  appearance: checkbox;
}
  </style>
</head>
<body>
  <div class="my-page-container">
    <section class="info-section">
      <h4 class="section-title">개인정보 수정</h4>
      <div class="info-box">
        <div class="info-item">
          <span class="item-label">이름</span>
          <span class="item-value">${profile.get('name').asText()}</span>
        </div>
        <div class="info-item">
          <span class="item-label">이메일</span>
          <span class="item-value">${profile.get('email').asText()}</span>
        </div>
        <div class="info-item">
          <span class="item-label">비밀번호 변경</span>
          <button id="openPwdModal" type="button" class="btn-action">변경하기</button>
        </div>
        <div class="info-item">
          <span class="item-label">연락처</span>
          <span class="item-value">${profile.get('tel').asText()}</span>
        </div>
        <c:if test="${sessionScope.userRole == 'SELLER'}">
          <div class="info-item">
            <span class="item-label">회사명</span>
            <span class="item-value">${not empty profile.get('companyName').asText() ? profile.get('companyName').asText() : '-'}</span>
          </div>
          <div class="info-item">
            <span class="item-label">사업자번호</span>
            <span class="item-value">${not empty profile.get('businessNum').asText() ? profile.get('businessNum').asText() : '-'}</span>
          </div>
        </c:if>
        <div class="info-item">
          <span class="item-label"></span>
          <a id="openDeleteModal" class="link-action">회원탈퇴</a>
        </div>
    </div>
    </section>
  </div>

  <div id="passwordModal" class="modal">
    <div class="modal-content">
      <span class="close">&times;</span>
      <h3>비밀번호 변경</h3>
      <form id="passwordForm">
        <div class="form-group">
          <label for="currentPassword">현재 비밀번호</label>
          <input type="password" id="currentPassword" name="currentPassword" required/>
        </div>
        <div class="form-group">
          <label for="newPassword">새 비밀번호</label>
          <input type="password" id="newPassword" name="newPassword" required minlength="6" placeholder="6자리이상"/>
        </div>
        <div class="form-group">
          <label for="confirmPassword">새 비밀번호 확인</label>
          <input type="password" id="confirmPassword" name="confirmPassword" required/>
        </div>
        <button type="submit" class="btn-action">저장</button>
      </form>
      <div id="passwordError" class="error-msg"></div>
      <div id="passwordSuccess" class="success-msg"></div>
    </div>
  </div>

  <div id="deleteModal" class="modal">
    <div class="modal-content">
      <span class="close" id="closeDeleteModal">&times;</span>
      <h3>회원탈퇴 안내</h3>
      <div class="delete-terms">
        <h4>회원탈퇴 전 유의사항을 확인해 주세요.</h4>
        <ul>
          <li>부정 이용 방지를 위해 탈퇴 후 48시간 이내 재가입이 불가합니다.</li>
          <li>탈퇴 후 작성 리뷰/댓글은 복구되지 않습니다.</li>
          <li>거래 기록은 관련 법령에 따라 보관될 수 있습니다.</li>
          <li>전자상거래법상 청약철회 기간(7일) 경과 시 모든 주문 취소·환불 불가합니다.</li>
          <li>개인정보는 소비자 분쟁처리(3년), 계약철회 등(5년), 대금결제(5년) 후 파기됩니다.</li>
          <li>진행 중인 주문·클레임, 정기배송·공동구매 신청·보관금이 남아있다면 해소 후 탈퇴 가능합니다.</li>
        </ul>
      </div>
      <div class="form-group">
        <label><input type="checkbox" id="agreeDelete" name="agreeDelete"/>위 내용을 모두 확인하였으며, 탈퇴에 동의합니다.</label>
      </div>
      <div class="form-group">
        <label for="deletePassword">현재 비밀번호</label>
        <input type="password" id="deletePassword" placeholder="비밀번호를 입력하세요"/>
      </div>
      <button id="confirmDeleteBtn" class="btn-action">확인</button>
      <div id="deleteError"></div>
    </div>
  </div>

  <script>
    document.addEventListener('DOMContentLoaded', () => {
      const ctx = '${pageContext.request.contextPath}';
      const csrfMeta = document.querySelector('meta[name="_csrf"]');
      const csrfToken = csrfMeta ? csrfMeta.content : '';
      const csrfHdr = document.querySelector('meta[name="_csrf_header"]');
      const csrfHeader = csrfHdr ? csrfHdr.content : '';

      // 비밀번호 변경
      const openPwd = document.getElementById('openPwdModal');
      const pwdModal = document.getElementById('passwordModal');
      const pwdClose = pwdModal.querySelector('.close');
      const pwdForm = document.getElementById('passwordForm');
      const pwdErr = document.getElementById('passwordError');
      const pwdOk = document.getElementById('passwordSuccess');

      openPwd.addEventListener('click', e => {
        e.preventDefault();
        pwdErr.textContent = '';
        pwdOk.textContent = '';
        pwdForm.reset();
        pwdModal.classList.add('show');
        document.body.classList.add('modal-open');
      });
      pwdClose.addEventListener('click', () => {
        pwdModal.classList.remove('show');
        document.body.classList.remove('modal-open');
      });
      pwdForm.addEventListener('submit', e => {
        e.preventDefault();
        pwdErr.textContent = '';
        const current = pwdForm.currentPassword.value;
        const next = pwdForm.newPassword.value;
        const confirm = pwdForm.confirmPassword.value;
        if (next !== confirm) {
          pwdErr.textContent = '새 비밀번호가 일치하지 않습니다.';
          return;
        }
        fetch(`${ctx}/api/auth/reset-password`, {
          method: 'POST',
          headers: {'Content-Type':'application/json'},
          body: JSON.stringify({
            email: '${profile.get("email").asText()}',
            currentPassword: current,
            newPassword: next
          })
        })
        .then(res => res.ok ? res.text() : res.text().then(t => { throw new Error(t); }))
        .then(() => {
          pwdOk.textContent = '비밀번호가 변경되었습니다.';
          setTimeout(() => {
            pwdModal.classList.remove('show');
            document.body.classList.remove('modal-open');
          }, 1200);
        })
        .catch(err => {
          pwdErr.textContent = err.message || '변경 중 오류가 발생했습니다.';
        });
      });

      // 회원탈퇴
      const openDel = document.getElementById('openDeleteModal');
      const delModal = document.getElementById('deleteModal');
      const delClose = document.getElementById('closeDeleteModal');
      const delBtn = document.getElementById('confirmDeleteBtn');
      const delChk = document.getElementById('agreeDelete');
      const delPwd = document.getElementById('deletePassword');
      const delErr = document.getElementById('deleteError');

      openDel.addEventListener('click', () => {
        delErr.textContent = '';
        delChk.checked = false;
        delPwd.value = '';
        delModal.classList.add('show');
        document.body.classList.add('modal-open');
      });
      delClose.addEventListener('click', () => {
        delModal.classList.remove('show');
        document.body.classList.remove('modal-open');
      });
      delBtn.addEventListener('click', () => {
        delErr.textContent = '';
        if (!delChk.checked) {
          delErr.textContent = '탈퇴 안내사항에 동의해주세요.';
          return;
        }
        const pwd = delPwd.value.trim();
        if (!pwd) {
          delErr.textContent = '비밀번호를 입력해주세요.';
          delPwd.focus();
          return;
        }
        fetch("http://localhost:30000/api/profile/users/me", {
          method: 'DELETE',
          headers: {'Content-Type': 'application/json'},
          body: JSON.stringify({ password: pwd })
        })
        .then(res => res.ok ? res.json() : res.json().then(e => Promise.reject(e)))
        .then(data => {
          alert(data.message || '탈퇴가 완료되었습니다.');
          window.location = '/';
        })
        .catch(e => {
          console.log(e);
          delErr.textContent = e.error || '탈퇴 처리 중 오류가 발생했습니다.';
        });
      });
    });
  </script>
</body>
</html>
