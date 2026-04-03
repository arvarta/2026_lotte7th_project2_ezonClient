<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<link rel="stylesheet" href="/css/seller/seller_sysQna_form.css">

<div class="sysqna-form-wrap">
    <h2 class="sysqna-form-title">1:1 문의하기</h2>
    <div class="sysqna-form-info">
        · 오후 4시 이후 접수 건은 다음날(영업일) 오전 9시 이후 답변드리겠습니다.
    </div>
    <form method="post" action="${qna != null ? '/seller/system/edit' : '/seller/system/write'}" autocomplete="off">
        <input type="hidden" name="userId" value="${userId}" />
        <c:if test="${qna != null}">
            <input type="hidden" name="qnaId" value="${qna.qnaId}" />
        </c:if>

        <div class="form-row">
            <label for="qnaType">문의유형</label>
            <select id="qnaType" name="qnaType" required>
                <option value="">문의유형 선택</option>
                <option value="SYSTEM" ${qna.qnaType == '상품관리' ? 'selected' : ''}>상품관리</option>
                <option value="SYSTEM" ${qna.qnaType == '주문배송·취소' ? 'selected' : ''}>주문배송·취소</option>
                <option value="SYSTEM" ${qna.qnaType == '정산관리' ? 'selected' : ''}>정산관리</option>
                <option value="SYSTEM" ${qna.qnaType == '스토어 관리' ? 'selected' : ''}>스토어 관리</option>
                <option value="SYSTEM" ${qna.qnaType == '고객/리뷰 관리' ? 'selected' : ''}>고객/리뷰 관리</option>
            </select>
        </div>

        <div class="form-row">
            <label for="content">문의내용</label>
            <textarea id="content" name="content" rows="8" maxlength="4000" required
                placeholder="문의 내용을 입력해 주세요. 문의 내용을 상세히 기재해 주시면 보다 정확하고 빠르게 답변드리겠습니다.">${qna != null ? qna.content : ''}</textarea>
            <div class="form-helper"><span id="content-length">0</span>/4000</div>
        </div>

        <div class="form-actions">
            <button type="button" class="btn-cancel" onclick="location.href='/seller/system?userId=${userId}'">취소</button>
            <button type="submit" class="btn-submit">${qna != null ? '수정하기' : '등록하기'}</button>
        </div>
    </form>
</div>

<script>
    // 실시간 글자수
    const textarea = document.getElementById('content');
    const counter = document.getElementById('content-length');
    if (textarea && counter) {
        textarea.addEventListener('input', function() {
            counter.textContent = textarea.value.length;
        });
        counter.textContent = textarea.value.length;
    }
</script>
