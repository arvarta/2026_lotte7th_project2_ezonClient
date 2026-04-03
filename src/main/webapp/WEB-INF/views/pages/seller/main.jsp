<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<link rel="stylesheet" href="/css/seller/seller_main.css">
<main class="seller-main">
    <section class="seller-cards">
        <div class="seller-card">
            <div class="seller-card__title">주문·배송 <span class="seller-card__subtitle">최근 1주일 기준</span></div>
            <div>주문 접수 <span class="seller-card__value">${orderReceived}건</span></div>
            <div>주문 진행 <span class="seller-card__value">${orderProcessing}건</span></div>
            <div>주문 완료 <span class="seller-card__value">${orderCompleted}건</span></div>
        </div>
        <div class="seller-card">
            <div class="seller-card__title">정산</div>
            <div>정산 가능 금액 <span class="seller-card__value">${settleAvailable}원</span></div>
        </div>
        <div class="seller-card">
            <div class="seller-card__title">미답변 문의</div>
            <div>고객문의 <span class="seller-card__value">${qnaWaitCount}건</span></div>
        </div>
    </section>
    <section class="seller-notice">
        <div class="seller-notice__title">공지사항</div>
        <ul class="seller-notice__list">
        <%--<li><span class="seller-notice__badge badge--red">휴로</span> [일반]발송기간 경과로 인한 발주해제 처리된 주문의 취소요청 자동 취소 <span class="seller-notice__date">2025.06.01.</span></li>
            <li><span class="seller-notice__badge badge--red">휴로</span> [일반]N배송 프로그램 이용약관 개정 안내 <span class="seller-notice__date">2025.05.30.</span></li>
            <li><span class="seller-notice__badge badge--green">마케팅</span> [모집] 원데이 활용 클래스X숏클립 교육 신청 안내 <span class="seller-notice__date">2025.05.21.</span></li>
            <li><span class="seller-notice__badge badge--blue">작업안내</span> 스마트스토어센터 일부 1년 경과 판매자의 발빌팅기 데이터 삭제 안내 <span class="seller-notice__date">2025.05.16.</span></li>
            <li><span class="seller-notice__badge badge--gray">알림</span> 쿠폰 카테고리 일부 세부카테고리 대상 포인트 및 멤버십 적립 제외 안내 <span class="seller-notice__date">2025.06.05.</span></li>--%>
        	<li><b>[긴급]서버 점검 및 서비스 일시 중단 안내</b><span class="seller-notice__date">2025.06.25.</span></li>
            <li><b>[필독]여름철 식품 상품 취급 주의 안내</b><span class="seller-notice__date">2025.06.25.</span></li>
            <li><b>판매상품 광고비 지원 사업 안내</b><span class="seller-notice__date">2025.06.25.</span></li>
            <li><b>판매중지 상품 사전 안내</b><span class="seller-notice__date">2025.06.24.</span></li>
            <li><b>비회원 주문 배송조회 방법</b><span class="seller-notice__date">2025.06.24.</span></li>
        </ul>
    </section>
</main>