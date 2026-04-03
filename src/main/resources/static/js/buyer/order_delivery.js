function openClaimModal(orderItemId, type, productInfo, buttonElement) {
	// 주문번호 표시
	let orderedNum = null;
	try {
		const orderCard = buttonElement.closest('.order-product-card');
		orderedNum = orderCard.querySelector('.order-list-ordnum')?.innerText;
	} catch (e) {
		console.warn("주문번호 찾기 실패", e);
	}

	if (orderedNum) {
		document.getElementById('modalOrderedNum').innerText = orderedNum;
	}

	// 필수 input 세팅
	document.getElementById('orderItemId').value = orderItemId;
	document.getElementById('claimType').value = type;

	// 제목 설정
	const title = type === 'CANCEL' ? '취소 요청' :
				  type === 'REFUND' ? '환불 요청' :
				  type === 'EXCHANGE' ? '교환 요청' : '요청하기';
	document.getElementById('modalTitle').innerText = title;
	
	// 모달 버튼 텍스트 변경
	const submitBtn = document.querySelector('.btn-submit');
	submitBtn.textContent = title;

	// 상품 정보
	document.getElementById('modalProductImage').src = productInfo.image || '';
	document.getElementById('modalProductCompanyName').innerText = productInfo.companyName || '';
	document.getElementById('modalProductName').innerText = productInfo.name || '';
	document.getElementById('modalProductQty').innerText = `수량 ${productInfo.quantity}개`;

	const displayPrice = productInfo.discountPrice > 0 ? productInfo.discountPrice : productInfo.price;
	document.getElementById('modalProductPrice').innerText = `${displayPrice.toLocaleString()}원`;

	const total = displayPrice * productInfo.quantity;
	document.getElementById('modalRefundAmount').innerText = `${total.toLocaleString()}원`;

	// 동적 select option 설정
	const reasonSelect = document.getElementById('reasonSelect');
	reasonSelect.innerHTML = ''; // 초기화

	const defaultOption = document.createElement('option');
	defaultOption.value = '';
	defaultOption.textContent = '사유 선택';
	reasonSelect.appendChild(defaultOption);

	const reasons = {
	  CANCEL: ['단순 변심', '옵션 설정', '결제수단 변경', '배송지연'],
	  REFUND: ['단순 변심', '파손 및 불량', '주문 실수', '오배송'],
	  EXCHANGE: ['색상 및 사이즈 교환', '파손 및 불량', '주문 실수', '오배송 및 지연']
	};

	reasons[type]?.forEach(reasonText => {
	  const option = document.createElement('option');
	  option.value = reasonText;
	  option.textContent = reasonText;
	  reasonSelect.appendChild(option);
	});
	
	// 환불정보 및 동의 항목 영역 제어
	const refundInfoBox = document.querySelector('.refund-info');
	const agreeWrapper = document.querySelector('.agree-wrapper');
	const noticeText = document.querySelector('.notice-text');
	
	const reasonCardBox = document.getElementById('reasonCardBox');

	if (type === 'CANCEL') {
		refundInfoBox.style.display = 'block';
		agreeWrapper.style.display = 'block';
		noticeText.style.display = 'block';
		reasonSelect.style.display = 'block';
		reasonCardBox.style.display = 'none';
	} else {
		refundInfoBox.style.display = 'none';
		agreeWrapper.style.display = 'none';
		noticeText.style.display = 'none';
		reasonSelect.style.display = 'none';
		reasonCardBox.style.display = 'block';
	}

	// 동의 항목 초기화
	document.querySelectorAll('.agree-wrapper input[type="checkbox"]').forEach(c => c.checked = false);

	// 모달 열기
	document.getElementById('claimModal').style.display = 'flex';
	
	document.getElementById('reasonCardBox').addEventListener('click', function (e) {
		if (e.target.classList.contains('reason-btn')) {
			// 모든 버튼에서 selected 제거
			document.querySelectorAll('.reason-btn').forEach(btn => btn.classList.remove('selected'));

			// 클릭된 버튼에 selected 추가
			e.target.classList.add('selected');

			// 숨겨진 input에 값 설정
			document.getElementById('reasonInput').value = e.target.dataset.value;
		}
	});
}

function closeModal() {
	document.getElementById('claimModal').style.display = 'none';
	document.getElementById('claimForm').reset();
	
	// 환불/교환 reason 선택 초기화
	const selectedBtns = document.querySelectorAll('.reason-btn.selected');
	selectedBtns.forEach(btn => btn.classList.remove('selected'));

	// 숨겨진 reasonInput도 초기화
	document.getElementById('reasonInput').value = '';

	// select 초기화 (취소 요청용)
	document.getElementById('reasonSelect').selectedIndex = 0;
}

document.addEventListener('DOMContentLoaded', function() {
	const form = document.getElementById('claimForm');
	if (!form) return;

	form.addEventListener('submit', async function(e) {
		e.preventDefault();

		const orderItemId = document.getElementById('orderItemId').value;
		const claimType = document.getElementById('claimType').value;
		const reason = claimType === 'CANCEL'
			? document.getElementById('reasonSelect').value
			: document.getElementById('reasonInput').value;

		if (!reason) return alert("사유를 선택해주세요.");

		if (claimType === 'CANCEL') {
			const checkboxes = document.querySelectorAll('.agree-wrapper input[type="checkbox"]');
			const allChecked = Array.from(checkboxes).every(c => c.checked);
			if (!allChecked) return alert("모든 동의 항목에 체크해주세요.");
		}
		
		const res = await fetch(orderUrl + "/items/" + orderItemId + "/claims", {
			method: 'PUT',
			headers: { 'Content-Type': 'application/json' },
			body: JSON.stringify({ type: claimType, reason })
		});

		if (res.ok) {
			alert('요청이 접수되었습니다.');
			location.reload();
		} else {
			alert('요청 처리에 실패했습니다.');
		}
	});
});

document.addEventListener('DOMContentLoaded', function() {
	const all = document.getElementById('agreeAll');
	const subs = [
		document.getElementById('agreeCancel'),
		document.getElementById('agreeTerms')
	];

	// 전체동의 클릭 → 하위 모두 체크/해제
	all.addEventListener('change', function() {
		subs.forEach(cb => cb.checked = all.checked);
	});

	// 하위 체크박스 변경 → 전체동의 자동 반영
	subs.forEach(cb => {
		cb.addEventListener('change', function() {
			all.checked = subs.every(c => c.checked);
		});
	});
});

async function confirmPurchase(orderItemId) {
    const confirmed = confirm("구매를 확정하시겠습니까?");
    if (!confirmed) return;

    const res = await fetch("http://localhost:8080/api/orders/items/" + orderItemId + "/confirm", {
        method: 'PUT'
    });
	
	console.log(res);
    if (res.ok) {
        alert("구매가 확정되었습니다.");
        location.reload();
    } else {
        alert("처리에 실패했습니다.");
    }
}

function filterByRecent(months) {
	const today = new Date();
	const from = new Date();
	from.setMonth(today.getMonth() - months);
	
	const start = from.toISOString().slice(0, 10);
	const end = today.toISOString().slice(0, 10);
	
	searchOrders(start, end);
}

function searchOrders(startDate, endDate) {
	const status = document.getElementById('orderStatus').value;
	const keyword = document.getElementById('keyword').value;
	
	const queryParams = new URLSearchParams();
	
	if(startDate && endDate) {
		queryParams.append("startDate", startDate);
		queryParams.append("endDate", endDate);
	}
	
	if(status) queryParams.append("status", status);
	if(keyword) queryParams.append("keyword", keyword);
	
	location.href = "/buyer/myPage/orders?" + queryParams.toString();
}

function filterByRecentClaims(months) {
	const today = new Date();
	const from = new Date();
	from.setMonth(today.getMonth() - months);
	
	const start = from.toISOString().slice(0, 10);
	const end = today.toISOString().slice(0, 10);
	
	searchClaims(start, end);
}

function searchClaims(startDate, endDate) {
	const status = document.getElementById('orderStatus').value;
	const keyword = document.getElementById('keyword').value;
	
	const queryParams = new URLSearchParams();
	
	if(startDate && endDate) {
		queryParams.append("startDate", startDate);
		queryParams.append("endDate", endDate);
	}
	
	if(status) queryParams.append("status", status);
	if(keyword) queryParams.append("keyword", keyword);
	
	location.href = "/buyer/myPage/orders/claims?" + queryParams.toString();
}














