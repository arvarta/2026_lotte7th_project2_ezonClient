<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<head>
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/common/trending.css" />
    <script src="${pageContext.request.contextPath}/js/buyer/header_category.js"></script>
	<script src="${pageContext.request.contextPath}/js/trending.js"></script>
	<script src="${pageContext.request.contextPath}/js/port.js"></script>
	<c:set var="userId" value="${sessionScope.userId}" />
	<script>
		var userId = "${userId}";
		var lsId = Number(localStorage.getItem("userId"));
		// 로컬스토리지에 저장
		if (userId && userId !== lsId) {
		    localStorage.setItem("userId", userId.toString());
		}else if(lsId){
			userId = lsId;
		}
	</script>
</head>
<body>
	<div class="headerWrapper">
	    <div class="util innerContent">
	        <div class="accountArea">
	            <ul>
	                <c:choose>
					    <c:when test="${empty sessionScope.userName}">
					        <li><a href="/api/auth/login">로그인/회원가입</a></li>
					    </c:when>
					    <c:otherwise>
					        <li><a href="/buyer/myPage">${sessionScope.userName}님 환영합니다.</a></li>
					        <li><a href="/api/auth/logout">로그아웃</a></li>
					        <c:choose>
					            <c:when test="${sessionScope.userRole eq 'SELLER'}">
					                <li><a href="/seller">판매자 센터 바로가기</a></li>
					            </c:when>
					            <c:when test="${sessionScope.userRole eq 'ADMIN'}">
					                <li><a href="/admin">관리자 센터 바로가기</a></li>
					            </c:when>
					        </c:choose>
					    </c:otherwise>
					</c:choose>
	                <li><a href="/buyer/myPage/orders">주문배송</a></li>
	                <li><a href="/buyer/customer">고객센터</a></li>
	            </ul>
	        </div>
	    </div>
		<div class="main innerContent">
			<h1 class="logoArea">
				<a href="/"></a>
			</h1>
			<div class="searchAreaWrap">
				<div class="searchArea">
					<label for="headerSearchId" class="blind">검색어</label> <input
						title="검색어 입력" id="headerSearchId" type="search"
						placeholder="검색어를 입력하세요">
					<button type="button" class="btnSearchInner"
						onclick="doHeaderSearch()">
						<span class="blind">검색</span>
					</button>
				</div>
			</div>
	        <div class="buttonArea">
	            <ul>
	            	<c:if test="${sessionScope.userRole != 'SELLER'}">
	            
	                <li>
	                    <a href="/buyer/wish" class="heart">나의 찜</a>
	                </li>
	                <li>
	                    <a href="/buyer/myPage" class="my">마이롯데</a>
	                </li>
	                <li>
	                    <a href="/buyer/cart" class="cart">장바구니</a>
	                </li>
	                </c:if>
	            </ul>
	        </div>
	    </div>
	    <div class="sub">
			<div class="innerContent">
				<div class="category_sear">
					<div class="category on">
						<div class="menu">
							<ul class="menuInner">
								<li><a href="/"> <span>홈</span>
								</a></li>
								<c:forEach var="cat" items="${categories}">
									<li><a href="/buyer/products/categories/${cat.id}"><span>${cat.name}</span></a>
										<c:if test="${not empty cat.children}">
											<div class="depth2" style="display: none;">
												<ul>
													<c:forEach var="sub" items="${cat.children}">
														<li><a href="/buyer/products/categories/${sub.id}">
																<span>${sub.name}</span>
														</a></li>
													</c:forEach>
												</ul>
											</div>
										</c:if></li>
								</c:forEach>
							</ul>
						</div>
					</div>
					<div class="trending-keywords">
						<div class="trend-list" id="trend-list"></div>
					</div>
						<button type="button" class="trend-arrow-btn"
							id="openTrendingModal" title="인기검색어 전체보기">
							<img
								src="https://static.lotteon.com/p/common/foCommon/assets/img/icon_search_down.svg"
								alt="더보기" />
						</button>
	
					<!-- 모달 (body 하단에 위치 필수!) -->
					<div id="trendingModal" class="trending-modal-bg"
						style="display: none;">
						<div class="trending-modal">
							<div class="trending-modal-header">
								<span>인기검색어</span>
								<button type="button" class="trending-modal-close"
									id="closeTrendingModal">&times;</button>
							</div>
							<div class="trending-modal-body" id="modalTrendingBody"></div>
							<div class="trending-modal-footer" id="modalTrendingFooter"></div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>