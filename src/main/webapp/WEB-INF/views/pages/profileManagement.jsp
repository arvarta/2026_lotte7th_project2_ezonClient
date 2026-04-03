<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%-- <%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %> --%>
<!DOCTYPE html>
<html>
<head>
  <meta name="_csrf" content="${_csrf.token}" />
  <meta name="_csrf_header" content="${_csrf.headerName}" />
  <meta charset="UTF-8">
  <title>회원정보 관리</title>
  <style>
    /* 메인 UI – 변경 금지 */
    .my-page-container { padding:2rem; max-width:980px; margin:auto; background:#fff; }
    .profile-summary { display:flex; align-items:center; margin-bottom:4rem; background:#f8f9fa; padding:2rem; border-radius:12px; }
    .profile-image { width:72px; height:72px; border-radius:50%; overflow:hidden; margin-right:1.5rem; }
    .profile-info p { color:#868e96; margin:0; font-size:1rem; }
    .profile-info h3 { margin:0.5rem 0 0 0; font-size:2rem; font-weight:700; display:flex; align-items:center; gap:0.5rem; }
    .profile-edit-link { text-decoration:none; color:#ced4da; font-weight:bold; transition:color 0.2s; }
    .info-section { margin-bottom:4rem; }
    .section-title { font-size:1.5rem; font-weight:600; border-bottom:2px solid #212529; padding-bottom:1rem; margin-bottom:1rem; }
    .info-box .info-item { display:flex; justify-content:space-between; align-items:center; padding:1rem 0; border-bottom:1px solid #f1f3f5; }
    .info-item .item-label { font-weight:600; color:#495057; width:150px; }
    .btn-action { padding:0.5rem 1.5rem; border:1px solid #dee2e6; background:#fff; cursor:pointer; border-radius:4px; font-weight:600; color:#495057; transition:background 0.2s; }
    .btn-action:hover { background:#f8f9fa; }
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
    <h4 class="section-title">회원정보관리</h4>
    <div class="info-box">
      <div class="info-item">
        <span class="item-label">개인정보 수정</span>
        <a href="${pageContext.request.contextPath}/api/profile/users/me/edit" class="btn-action">수정</a>
      </div>
      <div class="info-item">
        <span class="item-label">프로필 관리</span>
        <a href="${pageContext.request.contextPath}/api/profile/users/me/avatar" class="btn-action">바로가기</a>
      </div>
      <div class="info-item">
          <span class="item-label"></span>
          <a id="openDeleteModal" class="link-action">회원탈퇴</a>
        </div>
    </div>
  </section>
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
  const csrfToken  = document.querySelector('meta[name="_csrf"]').content;
  const csrfHeader = document.querySelector('meta[name="_csrf_header"]').content;

  const openBtn   = document.getElementById('openDeleteModal');
  const modal     = document.getElementById('deleteModal');
  const closeX    = document.getElementById('closeDeleteModal');
  const confirm   = document.getElementById('confirmDeleteBtn');
  const agreeChk  = document.getElementById('agreeDelete');
  const pwdInput  = document.getElementById('deletePassword');
  const errDiv    = document.getElementById('deleteError');
  const ctx       = '${pageContext.request.contextPath}';

  openBtn.onclick = () => {
    document.body.classList.add('modal-open');
    errDiv.textContent = '';
    agreeChk.checked  = false;
    pwdInput.value    = '';
    modal.classList.add('show');
  };
  closeX.onclick = () => {
    modal.classList.remove('show');
    document.body.classList.remove('modal-open');
  };

  confirm.onclick = () => {
    errDiv.textContent = '';
    if (!agreeChk.checked) {
      errDiv.textContent = '탈퇴 안내사항에 동의해주세요.';
      return;
    }
    const pwd = pwdInput.value.trim();
    if (!pwd) {
      errDiv.textContent = '비밀번호를 입력해주세요.';
      pwdInput.focus();
      return;
    }

    fetch("http://localhost:30000/api/profile/users/me", {
      method: 'DELETE',
      headers: {'Content-Type': 'application/json'},
      body: JSON.stringify({ password: pwd })
    })
    .then(res => res.ok
        ? res.json()
        : res.json().then(e => Promise.reject(e))
    )
    .then(data => {
      alert(data.message || '탈퇴가 완료되었습니다.');
      window.location = ctx + '/';
    })
    .catch(e => {
      errDiv.textContent = e.error || '탈퇴 처리 중 오류가 발생했습니다.';
    });
  };
</script>

</body>
</html>
