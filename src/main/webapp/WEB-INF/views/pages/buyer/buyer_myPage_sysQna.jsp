<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<link rel="stylesheet" href="/css/buyer/buyer_sysQna_write.css">

<div class="qna-write-wrap">
    <h2>1:1 문의하기</h2>
    <!-- 문의작성 안내 문구 -->	
	<div class="qna-guide-msg">
	    · 오후 4시 이후 접수 건은 다음날(영업일) 오전 9시 이후 답변드리겠습니다.
	</div>
    <form id="systemQnaForm">
        <!--<input type="hidden" name="userId" value="${userId}">-->
        <input type="hidden" name="userId">
        <div class="qna-field">
            <label>문의유형</label>
            <select name="type" id="qna-type" required>
                <option value="">문의유형 선택</option>
                <option value="SYSTEM">오류</option>
                <option value="SYSTEM">사이트이용/개선</option>
                <option value="SYSTEM">회원정보</option>
            </select>
        </div>
        <div class="qna-field">
            <label>문의내용</label>
            <textarea name="content" id="qna-content" minlength="10" maxlength="4000" placeholder="문의 내용을 입력해 주세요. 문의 내용을 상세히 기재해 주시면 보다 정확하고 빠르게 답변드리겠습니다." required></textarea>
            <div class="qna-count"><span id="content-count">0</span>/4000</div>
        </div>
        <div class="qna-btns">
            <button type="button" id="cancel-btn">취소</button>
            <button type="submit" class="red">등록하기</button>
        </div>
    </form>
</div>
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="/js/buyer/buyer_qna_write.js"></script>