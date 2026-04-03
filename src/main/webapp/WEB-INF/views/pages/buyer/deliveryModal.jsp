<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<html>
<head>
<title>주문/배송 내역</title>
<link rel="stylesheet" href="/css/buyer/delivery_modal.css">
</head>
<body>
	<!-- 배송조회 모달 -->
	<div id="deliveryModal" class="modal-overlay" style="display: none;">
		<div class="modal-delivery-content">
			<div class="delivery-tracking">
				<span class="close" onclick="closeDeliveryModal('deliveryModal')">&times;</span>
				<h3 class="modal-title">배송조회</h3>
				<div class="tracking-timeline">
					<!-- 배송 완료 -->
					<div class="tracking-item">
						<img src="${pageContext.request.contextPath}/img/ico_delivery04.png" class="tracking-icon" alt="배송완료">
						<div class="tracking-info">
							<div class="tracking-date">
								2025-06-19 <span class="tracking-time">11:50:13</span>
							</div>
							<div class="tracking-loc">서울신성수</div>
							<div class="tracking-msg">배송을 완료하였습니다.</div>
						</div>
					</div>
	
					<!-- 배송 출발 -->
					<div class="tracking-item">
						<img src="${pageContext.request.contextPath}/img/ico_delivery02_on.png" class="tracking-icon" alt="배송출발">
						<div class="tracking-info">
							<div class="tracking-date">
								2025-06-19 <span class="tracking-time">11:16:15</span>
							</div>
							<div class="tracking-loc">서울신성수</div>
							<div class="tracking-msg">배송 출발하였습니다.</div>
						</div>
					</div>
	
					<!-- 간선 하차 -->
					<div class="tracking-item">
						<img src="${pageContext.request.contextPath}/img/ico_delivery03.png" class="tracking-icon" alt="간선하차">
						<div class="tracking-info">
							<div class="tracking-date">
								2025-06-17 <span class="tracking-time">07:27:40</span>
							</div>
							<div class="tracking-loc">성동2Sub</div>
							<div class="tracking-msg">배송할 터미널에 도착하였습니다.</div>
						</div>
					</div>
	
					<!-- 간선 상차 -->
					<div class="tracking-item">
						<img src="${pageContext.request.contextPath}/img/ico_delivery02.png" class="tracking-icon" alt="간선상차">
						<div class="tracking-info">
							<div class="tracking-date">
								2025-06-17 <span class="tracking-time">02:38:11</span>
							</div>
							<div class="tracking-loc">곤지암Hub</div>
							<div class="tracking-msg">택배 상품이 이동중입니다.</div>
						</div>
					</div>
	
					<!-- 집화처리 -->
					<div class="tracking-item">
						<img src="${pageContext.request.contextPath}/img/ico_delivery01.png" class="tracking-icon" alt="집화처리">
						<div class="tracking-info">
							<div class="tracking-date">
								2025-06-16 <span class="tracking-time">17:14:08</span>
							</div>
							<div class="tracking-loc">부산신연제</div>
							<div class="tracking-msg">배송 예정인 상품을 인수하였습니다.</div>
						</div>
					</div>
				</div>
	
				<div class="button-row">
					<button class="btn-confirm-submit" onclick="closeDeliveryModal('deliveryModal')">확인</button>
				</div>
			</div>
		</div>
	</div>

	<script>
	function openDeliveryModal(orderItemId) {
	  const modal = document.getElementById('deliveryModal');
	  modal.style.display = 'block';
	}
	
	function closeDeliveryModal(id) {
	  document.getElementById(id).style.display = 'none';
	}
</script>

</body>
</html>