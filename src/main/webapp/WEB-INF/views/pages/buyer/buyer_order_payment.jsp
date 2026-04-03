<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>주문/결제</title>
<link
	href="${pageContext.request.contextPath}/css/buyer/order_payment.css"
	rel="stylesheet" type="text/css">
<script src="${pageContext.request.contextPath}/js/port.js"></script>
<script src="${pageContext.request.contextPath}/js/buyer/buyer_order.js"></script>
<script src="https://t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>

<script>
  if (userId === null) {
      alert("로그인이 필요합니다.");
      //location.href = "/login";
  }
</script>

</head>
<body>
	<div class="container">
		<h2 class="pageTitle">주문/결제</h2>
		<div class="orderPayWrap">
			<!-- 배송정보 입력 -->
			<div class="form-section">
				<div class="flexTitleWrap">
					<h2 class="titSmall orderTitle">배송정보</h2>
				</div>
				<div class="form-row">
					<div>
						<label>받는 사람 *</label> <input type="text" id="receiver" required>
					</div>
					<div>
						<label>휴대폰 번호 *</label> <input type="text" id="phone" required>
					</div>
				</div>
				<div>
					<label>배송지 주소 *</label> 
					<div class="flex-wrap">
						<input type="text" class="disabled" id="zipcode" placeholder="우편번호" readonly>
						<button type="button" onclick="execDaumPostcode()" class="btn btn-primary">우편번호 찾기</button> 
					</div>
					<input type="text" class="disabled" id="addr1" placeholder="기본 주소" readonly> 
					<input type="text" id="addr2" placeholder="상세 주소 및 건물명"> 
					<label>배송 요청 사항</label>
					<select id="deliveryRequest">
						<option>문 앞에 놓아주세요</option>
						<option>경비실에 맡겨주세요</option>
						<option>택배함에 넣어주세요</option>
						<option>직접 받겠습니다(부재 시 문 앞)</option>
						<option>배송 전에 연락주세요</option>
					</select>
				</div>
			</div>
			<!-- 상품정보 -->
			<div class="product-info">
				<div class="flexTitleWrap">
					<h2 class="titSmall orderTitle">상품정보</h2>
				</div>
				<ul class="listArea" id="itemList">
					<c:choose>
						<c:when test="${ not empty cartItems }">
							<c:forEach var="item" items="${cartItems}">
								<!-- 여러 상품 주문: 장바구니 출신 -->
								<li class="order-item-row">
									<div class="item">
										<div class="thumb">
											<a href="#"><img src="${item.image}" alt=""></a>
										</div>
										<div class="info">
											<div class="title">
												<!-- 
												<a href="#"> <strong>판매자 스토어</strong> ${item.name}
												 --><a href="#">${item.name}</a>
											</div>
											<ul class="price">
												<li class="many">수량 ${item.quantity}</li>
												<li class="price-fraction">
											        <c:choose>
											            <c:when test="${item.discountPrice > 0}">
											                <span class="origin-price">
											                	<fmt:formatNumber value="${item.price}" type="number" />원
											                </span>
											                <span class="final-price">
											                	<fmt:formatNumber value="${item.discountPrice}" type="number" />원
											                </span>
											            </c:when>
											            <c:otherwise>
											                <span class="final-price">
											                	<fmt:formatNumber value="${item.price}" type="number" />원
											                </span>
											            </c:otherwise>
											        </c:choose>
											    </li>
											</ul>
											<!-- 숨김 input(주문 요청용) -->
											<input type="hidden" name="productId" value="${item.productId}">
											<input type="hidden" name="productName"
												value="${item.productName}"> <input type="hidden"
												name="quantity" value="${item.quantity}"> <input
												type="hidden" name="price" value="${item.price}"> <input
												type="hidden" name="discountPrice"
												value="${item.discountPrice}"> <input type="hidden"
												name="shippingFee" value="${item.shippingFee}">
											<!-- totalAmount는 서버에서 계산 -->
										</div>
									</div>
								</li>
							</c:forEach>
						</c:when>
						<c:otherwise>
							<!-- 단일 상품 주문: 상품상세 출신 -->
							<li class="order-item-row">
								<!-- 
								<input type="hidden" name="productId" value="1">
				                <input type="hidden" name="productName" value="테스트상품">
				                <input type="hidden" name="quantity" value="1">
				                <input type="hidden" name="price" value="50000">
				                <input type="hidden" name="discountPrice" value="">
				                <input type="hidden" name="shippingFee" value="3000">
				                 -->
				                 
				                <input type="hidden" name="productId" value="${product.productId}">
				                <input type="hidden" name="productName" value="${product.productName}">
				                <input type="hidden" name="quantity" value="${ product.quantity }">
				                <input type="hidden" name="price" value="${product.price}">
				                <input type="hidden" name="discountPrice" value="${product.discountPrice}">
				                <input type="hidden" name="shippingFee" value="${product.shippingFee}">
				                
				                <div class="item">
					                <div class="thumb">
						            	<a href="#"><img src="${product.image}" alt=""></a>
						            </div>
					                <div class="info">
					                    <div class="title">
					                        <strong>${product.productName}</strong>
					                    </div>
					                    <ul class="price">
					                    	<li class="many">수량 ${product.quantity}</li>
						                    <li class="price-fraction">
										        <c:choose>
										            <c:when test="${product.discountPrice > 0}">
										                <span class="origin-price">
										                	<fmt:formatNumber value="${product.price}" type="number" />원
										                </span>
										                <span class="final-price">
										                	<fmt:formatNumber value="${product.discountPrice}" type="number" />원
										                </span>
										            </c:when>
										            <c:otherwise>
										                <span class="final-price">
										                	<fmt:formatNumber value="${product.price}" type="number" />원
										                </span>
										            </c:otherwise>
										        </c:choose>
										    </li>
						                </ul>
					                </div>
				                </div>
				            </li>
						</c:otherwise>
					</c:choose>
					
				</ul>
			</div>
			<!-- 결제수단 -->
			<div class="flex-box">
				<div class="payment-section">
					<div class="flexTitleWrap">
						<h2 class="titSmall orderTitle">결제수단</h2>
					</div>
					<div class="cardWrap">
						<div class="payment-buttons">
							<button type="button" onclick="selectCard()">신용카드</button>
						</div>
						<label>카드 선택</label> <select id="cardType">
							<option value="LOTTE">롯데카드</option>
							<option value="SHINHAN">신한카드</option>
							<option value="KB">국민카드</option>
							<option value="SAMSUNG">삼성카드</option>
							<option value="HYUNDAI">현대카드</option>
						</select>
					</div>
				</div>
				<div class="price-summary">
					<div>
						<span>배송비</span><span id="shippingFeeSum">0원</span>
					</div>
					<div class="total">
						<span>총 결제금액</span><span id="totalPrice">0원</span>
					</div>
					<button class="pay-btn" type="button" onclick="orderRequest()">결제하기</button>
				</div>
			</div>
			<ul class="notice">
				<li>* 통신판매중개자인 롯데쇼핑(주)은 상품정보 및 거래에 책임을 지지 않습니다.</li>
			</ul>
		</div>
	</div>
	
	<script>
		function execDaumPostcode() {
	        new daum.Postcode({
	            oncomplete: function(data) {
	                let fullAddr = ''; // 최종 주소 변수
	                let extraAddr = ''; // 참고 항목
	
	                if (data.userSelectedType === 'R') {
	                    fullAddr = data.roadAddress;
	                } else {
	                    fullAddr = data.jibunAddress;
	                }
	
	                // 참고항목 조합
	                if (data.userSelectedType === 'R') {
	                    if (data.bname !== '' && /[동|로|가]$/g.test(data.bname)) {
	                        extraAddr += data.bname;
	                    }
	                    if (data.buildingName !== '' && data.apartment === 'Y') {
	                        extraAddr += (extraAddr !== '' ? ', ' + data.buildingName : data.buildingName);
	                    }
	                    if (extraAddr !== '') {
	                        fullAddr += ' (' + extraAddr + ')';
	                    }
	                }
	
	                // 입력 필드에 반영
	                document.getElementById("zipcode").value = data.zonecode;
	                document.getElementById("addr1").value = fullAddr;
	                document.getElementById("addr2").focus();
	            }
	        }).open();
	    }
	</script>
	
</body>
</html>
