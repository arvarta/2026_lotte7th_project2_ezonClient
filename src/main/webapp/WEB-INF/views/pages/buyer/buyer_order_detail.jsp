<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>주문 상세</title>
<link rel="stylesheet" href="/css/buyer/order_detail.css">
<link rel="stylesheet" href="/css/buyer/order_claim.css">
<script src="${pageContext.request.contextPath}/js/port.js"></script>
<script
	src="${pageContext.request.contextPath}/js/buyer/order_delivery.js"></script>
</head>
</head>
<body>
<div class="order-detail-container">
    <h2 class="order-detail-title">주문 상세</h2>

    <!-- 주문번호/날짜 -->
    <div class="order-detail-number">
        <b>${orderDetail.order.orderedAt}</b>
        <span class="order-num">${orderDetail.order.orderedNum}</span>
    </div>

    <!-- 상품 카드 -->
    <c:forEach var="item" items="${orderDetail.items}">
    	<c:set var="hasReview" value="false" />
		<c:forEach var="review" items="${reviewList}">
		    <c:if test="${item.orderItemId == review.orderItemId}">
		        <c:set var="hasReview" value="true" />
		    </c:if>
		</c:forEach>
	    <div class="order-product-card">
	        <div class="order-product-header">
	            <b>${item.companyName}</b>
	            <span class="inquiry-btn"><a href="">문의하기</a></span>
	        </div>
	        <div class="order-product-content">
	            <img src="${item.image}" class="product-thumb">
	            <div class="order-product-desc">
	                <span class="order-product-desc">
	                    ${item.productName}
	                </span>
	                <div class="order-product-price">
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
	                    <span class="order-qty">수량 ${item.quantity}</span>
	                </div>
	            </div>
	            <div class="order-product-actions">
					<c:choose>
						<c:when test="${item.status == 'PAID'}">
							<span class="purchase-status">주문접수</span>
							<div class="purchase-msg">고객님의 주문이 정상적으로 접수되었습니다.</div>
							<button class="cancel-btn"
								onclick="openClaimModal(${item.orderItemId}, 'CANCEL', {
					            	image: '${ item.image }',
					            	companyName: '${ item.companyName }',
					            	name: '${ item.productName }',
					            	price: ${item.price},
					            	discountPrice: ${item.discountPrice},
  									quantity: ${item.quantity}
					            }, this)">취소하기</button>
						</c:when>
						
						<c:when test="${item.status == 'READY_SHIPMENT'}">
							<span class="purchase-status">배송 준비중</span>
							<div class="purchase-msg">택배사에 인계될 준비를 하고 있습니다.</div>
						</c:when>

						<c:when test="${item.status == 'SHIPPED'}">
							<span class="purchase-status">배송중</span>
							<div class="purchase-msg">상품이 택배사로 인계되어 이동 중입니다.</div>
							<button class="delivery-btn" onclick="openDeliveryModal(${item.orderItemId})">배송조회</button>
						</c:when>

						<c:when test="${item.status == 'DELIVERED'}">
							<span class="purchase-status">배송완료</span>
							<div class="purchase-msg">상품 배송이 완료되었습니다.</div>
							<button class="confirm-btn" onclick="confirmPurchase(${item.orderItemId})">구매확정</button>
							<div class="flex-wrap">
								<button class="return-btn"
									onclick="openClaimModal(${item.orderItemId}, 'REFUND', {
								    	image: '${ item.image }',
								    	companyName: '${ item.companyName }',
								    	name: '${ item.productName }',
								    	price: ${item.price},
								    	discountPrice: ${item.discountPrice},
								    	quantity: ${item.quantity}
								    }, this)">환불요청</button>

								<button class="exchange-btn"
									onclick="openClaimModal(${item.orderItemId}, 'EXCHANGE', {
								    	image: '${ item.image }',
								    	companyName: '${ item.companyName }',
								    	name: '${ item.productName }',
								    	price: ${item.price},
								    	discountPrice: ${item.discountPrice},
								    	quantity: ${item.quantity}
								    }, this)">교환요청</button>
							</div>
						</c:when>

						<c:when test="${item.status == 'PURCHASE_CONFIRMED'}">
							<span class="purchase-status">구매확정</span>
							<div class="purchase-msg">구매가 확정되었습니다.</div>
							<c:if test="${not hasReview}">
							<button class="review-btn">
								<a href="/buyer/reviews/register?productId=${item.productId}&
								productName=${item.productName}&companyName=${item.companyName}&image=${item.image}&orderItemId=${item.orderItemId}">리뷰쓰기</a>
							</button>
							</c:if>
						</c:when>
						
						<c:when test="${item.status == 'REFUND_REQUESTED'}">
							<span class="purchase-status">환불요청</span>
							<div class="purchase-msg">환불 요청이 접수되었습니다.</div>
						</c:when>
						
						<c:when test="${item.status == 'REFUND_APPROVED'}">
							<span class="purchase-status">환불완료</span>
							<div class="purchase-msg">환불 처리가 완료되었습니다.</div>
						</c:when>
						
						<c:when test="${item.status == 'REFUND_REJECTED'}">
							<span class="purchase-status">환불거절</span>
							<div class="purchase-msg">구매자 과실로 환불이 거절되었습니다.</div>
						</c:when>
						
						<c:when test="${item.status == 'EXCHANGE_REQUESTED'}">
							<span class="purchase-status">교환요청</span>
							<div class="purchase-msg">교환 요청이 접수되었습니다.</div>
						</c:when>
						
						<c:when test="${item.status == 'EXCHANGE_APPROVED'}">
							<span class="purchase-status">교환완료</span>
							<div class="purchase-msg">교환이 완료되었습니다.</div>
						</c:when>
						
						<c:when test="${item.status == 'EXCHANGE_REJECTED'}">
							<span class="purchase-status">교환거절</span>
							<div class="purchase-msg">구매자 과실로 교환이 거절되었습니다.</div>
						</c:when>

						<c:when test="${item.status == 'CANCELLED'}">
							<span class="purchase-status">취소완료</span>
							<div class="purchase-msg">카드 취소 최대 3~5 영업일 소요</div>
						</c:when>

						<c:otherwise>
							<span class="purchase-status">상태확인필요</span>
						</c:otherwise>
					</c:choose>
				</div>
	        </div>
	    </div>
    </c:forEach>
    
    <!-- 배송정보 -->
    <div class="order-shipping-block">
        <h3>배송정보</h3>
        <table class="order-shipping-table">
            <tr>
                <th>받는분</th>
                <td>${orderDetail.address.recipientName}</td>
            </tr>
            <tr>
                <th>연락처</th>
                <td>${orderDetail.address.recipientTel}</td>
            </tr>
            <tr>
                <th>주소</th>
                <td>
                    (${orderDetail.address.recipientZipcode})<br>
                    ${orderDetail.address.recipientAddr1} ${orderDetail.address.recipientAddr2}
                </td>
            </tr>
            <tr>
                <th>배송메시지</th>
                <td>${orderDetail.address.recipientReq}</td>
            </tr>
        </table>
    </div>

    <!-- 결제정보 -->
    <div class="order-payment-block">
        <h3>결제정보</h3>
        <div class="order-payment-summary">
            <div class="order-payment-row">
                <span class="order-payment-title">주문금액</span>
            	<!-- 
                <span class="order-payment-value highlight">${orderDetail.order.totalAmount}원</span>
            	 -->
            </div>
            <div class="order-payment-detail">
                <span>총 상품금액</span>
                <fmt:formatNumber value="${orderDetail.itemsTotal}" type="number" />원
            </div>
            <div class="order-payment-detail">
                <span>총 배송비</span>
                <fmt:formatNumber value="${orderDetail.shippingTotal}" type="number" />원
            </div>
            <div class="order-payment-row total">
                <span class="order-payment-title">총 결제금액</span>
                <span class="order-payment-value highlight">
                	<fmt:formatNumber value="${orderDetail.itemsTotal + orderDetail.shippingTotal}" type="number" />원
                </span>
            </div>
        </div>
    </div>
    
    <c:set var="hasRefundItem" value="false"/>
    <c:forEach var="item" items="${ orderDetail.items }">
    	<c:if test="${ item.status == 'CANCELLED'
    				|| fn:contains(item.status, 'REFUND_APPROVED')}">
    		<c:set var="hasRefundItem" value="true" />
    	</c:if>
    </c:forEach>
    
    <!-- 환불 내역 (상태별로 출력 분기 가능) -->
	<c:if test="${ hasRefundItem }">
	<div class="order-payment-block">
	    <h3>환불 내역</h3>
	    <div class="order-payment-summary">
	        <div class="order-payment-row">
	            <span class="order-payment-title">취소금액</span>
	        </div>
	        <div class="order-payment-detail">
	            <span>취소 상품금액</span>
	            <fmt:formatNumber value="${orderDetail.cancelItemsTotal}" type="number" />원
	        </div>
	        <div class="order-payment-detail">
	            <span>취소 배송비</span>
	            <fmt:formatNumber value="${orderDetail.cancelShippingTotal}" type="number" />원
	        </div>
	        <div class="order-payment-row total">
	            <span class="order-payment-title">환불금액</span>
	            <span class="order-payment-value highlight">
	                <fmt:formatNumber value="${orderDetail.cancelTotalAmount}" type="number" />원
	            </span>
	        </div>
	    </div>
	</div>
	</c:if>
    
    <div class="order-detail-btns">
    	<c:choose>
    		<c:when test="${ from eq 'claims' }">
		        <button class="order-back-btn" onclick="location.href='/buyer/myPage/orders/claims'">목록</button>    		
    		</c:when>
    		<c:otherwise>
    			<button class="order-back-btn" onclick="location.href='/buyer/myPage/orders'">목록</button>
    		</c:otherwise>
    	</c:choose>
    </div>
</div>

<!-- 클레임 요청 모달 -->
<div id="claimModal" class="modal-overlay" style="display: none;">
	<div class="modal-content long">
		<span class="close" onclick="closeModal()">&times;</span>
		<h3 id="modalTitle" class="modal-title">취소 요청</h3>

		<!-- hidden form -->
		<form id="claimForm">
			<input type="hidden" id="orderItemId" name="orderItemId" /> <input
				type="hidden" id="claimType" name="claimType" />
		</form>

		<!-- 안내문 -->
		<p class="notice-text">
			· 일부 상품의 경우 판매자 확인 후 취소가 진행됩니다.<br> · 상품이 이미 배송 중이거나 출고된 경우, 배송
			완료 후 반품으로 진행됩니다.<br> · 주문한 상품은 상품별로 각각 취소 가능합니다.
		</p>
		<div class="order-number">
			<span id="modalOrderedNum">주문번호 표시 예정</span>
		</div>
		<!-- 상품 정보 영역 -->
		<div class="order-box">

			<div class="product-box">
				<input type="checkbox" checked disabled> <img
					id="modalProductImage" src="" alt="상품 이미지" />
				<div class="product-info">
					<div class="nameContainer">
						<div id="modalProductCompanyName" class="companyName">상호명</div>
						<div id="modalProductName" class="name">상품명</div>
					</div>
					<div>
						<span id="modalProductPrice" class="price">가격</span> <span
							id="modalProductQty" class="qty">수량</span>
					</div>
					<select id="reasonSelect" class="claim-reason"
						style="display: none;">
					</select>
				</div>
			</div>
		</div>

		<!-- 환불/교환 모달에만 적용 -->
		<div id="reasonCardBox" style="display: none;">
			<div class="reason-group">
				<p class="reason-title">배송비 구매자 부담</p>
				<div class="reason-options">
					<button type="button" class="reason-btn" data-value="단순 변심">단순
						변심</button>
					<button type="button" class="reason-btn" data-value="주문 실수">주문
						실수</button>
				</div>
			</div>
			<div class="reason-group">
				<p class="reason-title">배송비 판매자 부담</p>
				<div class="reason-options">
					<button type="button" class="reason-btn" data-value="파손 및 불량">파손
						및 불량</button>
					<button type="button" class="reason-btn" data-value="오배송">오배송</button>
				</div>
			</div>
			<input type="hidden" id="reasonInput" name="reason">
			<p>택배사 별 허용 된 규격 초과 시 현장수거 불가할 수 있으며, 강제수거요청 시 판매자가 추가비용 별도 청구할
				수 있습니다.</p>
		</div>

		<!-- 환불 정보 -->
		<div class="refund-info" style="display: none;">
			<div style="font-size: 18px;">환불정보</div>
			<span>상품 취소 금액</span> <span id="modalRefundAmount" class="amount">0원</span>
		</div>

		<!-- 동의 항목 -->
		<div class="agree-wrapper" style="display: none;">

			<div class="agree-title">
				<input type="checkbox" id="agreeAll" /> <label for="agreeAll">
					<strong>주문취소, 결제 서비스 이용 동의</strong>
				</label>
			</div>

			<div class="agree-section">
				<div class="agree-item">
					<input type="checkbox" id="agreeCancel" />
					<div class="agree-content">
						<div class="agree-label-top">
							<label for="agreeCancel"> <strong>주문취소 동의</strong>
							</label>
						</div>
						<div class="agree-description">
							<p>결제수단 변경에 대한 선택카드를 확인하였으며, 결제수단 변경에 동의하시겠습니까?</p>
							<p>(전자상거래법 제8조 제2항)</p>
						</div>
					</div>
				</div>

				<div class="agree-item">
					<input type="checkbox" id="agreeTerms" />
					<div class="agree-content">
						<div class="agree-label-top">
							<label for="agreeTerms"> <strong>결제서비스 이용약관 동의</strong>
							</label>
						</div>
						<p>· 전자금융거래 이용약관 동의</p>
						<p>· 개인정보 수집 및 이용 동의</p>
						<p>· 개인정보 제3자 제공/위탁 동의</p>
					</div>
				</div>

			</div>

		</div>


		<!-- 버튼 영역 -->
		<div class="button-row">
			<button class="btn-cancel" onclick="closeModal()">취소</button>
			<button class="btn-submit" type="submit" form="claimForm">취소요청</button>
		</div>
	</div>
</div>
<%@ include file="deliveryModal.jsp" %>
</body>
</html>