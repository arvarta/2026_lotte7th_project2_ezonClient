

function selectCard() {
	// 카드 클릭 시 처리 로직 (활성화 UI 등)
}

// 총 결제금액 계산 (상품별 합 + 배송비)
function calcTotalPrice() {
	let total = 0, ship = 0;
	document.querySelectorAll('.order-item-row').forEach(function(row, i) {
		let price = Number(row.querySelector('input[name=price]').value);
		let discount = Number(row.querySelector('input[name=discountPrice]').value);
		let qty = Number(row.querySelector('input[name=quantity]').value);
		let shipFee = Number(row.querySelector('input[name=shippingFee]').value);
		let applied = discount > 0 ? discount : price;
		total += (applied * qty);
		ship += shipFee;
	});
	document.getElementById('shippingFeeSum').innerText = ship.toLocaleString() + "원";
	document.getElementById('totalPrice').innerText = (total + ship).toLocaleString() + "원";
	return total + ship;
}
window.onload = calcTotalPrice;

//let isOrderRequested = false;

// 주문/결제 통합 처리
async function orderRequest() {
	/*
	if (isOrderRequested) {
        alert("이미 주문이 완료되었습니다.");
        return;
    }
	
    isOrderRequested = true; // 1회 실행 플래그
	*/
	// 1. 배송지 저장
	const addressReq = {
		recipientName: document.getElementById('receiver').value,
		recipientTel: document.getElementById('phone').value,
		recipientAddr1: document.getElementById('addr1').value,
		recipientAddr2: document.getElementById('addr2').value,
		recipientZipcode: document.getElementById('zipcode').value,
		recipientReq: document.getElementById('deliveryRequest').value
	};
	let addressId;
	try {
		const addrRes = await fetch(deliveryUrl + '/user', {
			method: 'POST',
			headers: { 'Content-Type': 'application/json' },
			body: JSON.stringify(addressReq),
			credentials: "include"
		});
		const addrData = await addrRes.json();
		addressId = addrData.buyerAddressId;

		console.log("addressId" + addressId);
	} catch (e) {
		alert('배송지 저장 실패');
		return;
	}
	// 2. 결제 처리
	let paymentId;
	try {
		const payRes = await fetch(paymentUrl, {
			method: 'POST',
			headers: { 'Content-Type': 'application/json' },
			body: JSON.stringify({
				userId: userId,	// '${userId}'
				amount: calcTotalPrice(),
				method: 'CARD',
				cardType: document.getElementById('cardType').value
			}),
			credentials: "include"
		});
		const payData = await payRes.json();
		console.log("payData: " + payData);
		paymentId = payData.paymentId;

		console.log("paymentId" + paymentId);
	} catch (e) {
		alert('결제 실패');
		return;
	}
	// 3. 상품 정보 수집
	let items = [];
	document.querySelectorAll('.order-item-row').forEach(function(row, idx) {
		items.push({
			productId: row.querySelector('input[name=productId]').value,
			productName: row.querySelector('input[name=productName]').value,
			quantity: row.querySelector('input[name=quantity]').value,
			price: row.querySelector('input[name=price]').value,
			discountPrice: row.querySelector('input[name=discountPrice]').value,
			shippingFee: row.querySelector('input[name=shippingFee]').value
		});
	});
	
	// 4. 주문 생성
	const orderReq = {
		userId: userId,
		addressId: addressId,
		paymentId: paymentId,
		items: items
	};

	try {
		const orderRes = await fetch(orderUrl, {
			method: 'POST',
			headers: { 'Content-Type': 'application/json' },
			body: JSON.stringify(orderReq),
			credentials: "include"
		});
		
		const text = await orderRes.text();

	    if (!orderRes.ok) {
	        throw new Error('주문 서버 오류: ' + text);
	    }
		
		let orderData;
	    try {
	        orderData = JSON.parse(text);
	    } catch (e) {
	        alert('서버 응답 파싱 오류: ' + text);
	        throw e;
	    }
	    if (!orderData || !orderData.orderedNum) {
	        alert('주문번호가 내려오지 않음! (응답: ' + text + ')');
	        return;
	    }
		
		window.location.href = "/buyer/order/complete?orderedNum=" + orderData.orderedNum;

	} catch (e) {
		alert('주문 생성 실패: ' + (e.message || e));
	}
}

function goOrderDetail() {
	if (!window.orderedNum) {
        alert('주문번호가 없습니다.');
        return;
    }
    // 주문상세 페이지로 이동
    location.href = '/buyer/myPage/order_detail?orderedNum=' + window.orderedNum;
}
function goMain() {
    location.href = '/buyer';
}

