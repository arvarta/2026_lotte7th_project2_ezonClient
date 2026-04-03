<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<link rel="stylesheet" href="/css/buyer/buyer_myPage.css">
<div class="mypage_wrap">
    <div class="lnbWrap">
        <h2 class="pageTitle">마이페이지</h2>
        <ul>
            <li>
                <div class="lnbTitle">주문/배송</div>
                <ul>
					<li>
	                    <a href="/buyer/myPage/orders">주문/배송 내역</a>
                    </li>
                </ul>
            </li>
            <li>
                <div class="lnbTitle">취소/환불/교환</div>
                <ul>
                    <li>
                    	<a href="/buyer/myPage/orders/claims">취소/환불/교환 내역</a>
                    </li>
                </ul>
            </li>
            <li>
                <div class="lnbTitle">나의 정보 관리</div>
                <ul>
                    <li><a href="/buyer/myPage/reviews">나의 리뷰</a></li>
                    <li><a href="/buyer/wish">나의 찜</a></li>
                    <li><a href="/api/profile/users/me">회원정보 관리</a></li>
                    
                    <c:if test="${sessionScope.userRole == 'SELLER'}">
                        <li><a href="/seller/dashboard">판매자 센터</a></li>
                    </c:if>
                </ul>
            </li>
            <li>
                <div class="lnbTitle">나의 문의 내역</div>
                <ul>
                    <li><a href="/buyer/myPage/qna?userId=${userId}">1:1 문의 내역</a></li>
                </ul>
            </li>
        </ul>
        <div class="customerInfo">
            <div class="title">EZON 고객센터</div>
            <div class="tell"><span class="number">1899-7000</span></div>
            <div class="workingTime">월~금요일 09:00 ~ 18:00<br>주말, 공휴일 휴무</div>
        </div>
        <div class="adWrap">
            <a href="/buyer/customer">고객센터</a>
            <a href="/buyer/customer/oneToOnes/write">1:1 문의하기</a>
        </div>
    </div>

    <div class="rightWarp">
        <c:if test="${not empty sessionScope.userName}">
            <div class="memberInner">
                <div class="profileWrap">
                    <button onclick="location.href='/api/profile/users/me/edit'">
                        <div class="faceWrap">
                            <c:choose>
                                <c:when test="${not empty profile.get('profile') and not profile.get('profile').isNull()}">
                                    <img src="${profile.get('profile').asText()}" alt="프로필 관리" class="loaded">
                                </c:when>
                                <c:otherwise>
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" class="default-profile-svg" style="width:100%; height:auto;">
                                        <circle cx="50" cy="50" r="50" fill="#e9ecef"/>
                                        <circle cx="50" cy="40" r="15" fill="#adb5bd"/>
                                        <path d="M25,85 A40,40 0 0,1 75,85" fill="#adb5bd"/>
                                    </svg>
                                </c:otherwise>
                            </c:choose>
                            <div class="btnEdit">프로필<br>수정</div>
                        </div>
                    </button>
                    <div class="nicknameWrap">
                        <p class="infoWord">쇼핑하기 좋은 날 이에요!</p>
                        <div class="nickname">
                            <a href="/api/profile/users/me">
                                <strong>${sessionScope.userName}</strong>님
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </c:if>
	
		
<!-- 	<section class="info-section"> -->
<!--         <h4 class="section-title">회원정보관리</h4> -->
<!--         <div class="info-box"> -->
<!--             <div class="info-item"> -->
<!--                 <span class="item-label">이메일</span> -->
<%--                 <span class="item-value">${profile.get('email').asText()}</span> --%>
<!--             </div> -->
<!--              <div class="info-item"> -->
<!--                 <span class="item-label">연락처</span> -->
<%--                 <span class="item-value">${profile.get('tel').asText()}</span> --%>
<!--             </div> -->
<%--             <c:if test="${sessionScope.userRole == 'SELLER'}"> --%>
<!--                  <div class="info-item"> -->
<!--                     <span class="item-label">회사명</span> -->
<%--                     <span class="item-value">${not empty profile.get('companyName') and not profile.get('companyName').isNull() ? profile.get('companyName').asText() : '-'}</span> --%>
<!--                 </div> -->
<!--                  <div class="info-item"> -->
<!--                     <span class="item-label">사업자번호</span> -->
<%--                     <span class="item-value">${not empty profile.get('businessNum') and not profile.get('businessNum').isNull() ? profile.get('businessNum').asText() : '-'}</span> --%>
<!--                 </div> -->
<%--             </c:if> --%>
<!--             <div class="info-item"> -->
<!--                 <span class="item-label">비밀번호 변경</span> -->
<!--                 <button class="btn-action" onclick="location.href='/api/profile/change-password'">변경하기</button> -->
<!--             </div> -->
<!--             <div class="info-item"> -->
<!--                 <span class="item-label">회원 탈퇴</span> -->
<!--                 <a href="/api/profile/withdraw" onclick="return confirm('정말로 탈퇴하시겠습니까? 모든 정보는 복구할 수 없습니다.');" class="link-action">탈퇴하기</a> -->
<!--             </div> -->
<!--         </div> -->
<!--     </section> -->
        <div class="contentInner">
	    	<c:import url="/WEB-INF/views/${subContentPage}"></c:import>
	    </div>
    </div>
</div>
</body>
</html>