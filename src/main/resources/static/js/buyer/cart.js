// MSA별 포트 구분

let cartItems = [];
let selectedIds = new Set();

// 상품정보 조회 (productIds 배열 전달)
async function fetchProductInfoList(productIds) {
    if (!productIds || productIds.length === 0) return [];
    // 상품 서비스 직접 호출
    const res = await fetch(productUrl+`?productIds=${productIds.join(',')}`);
    // 로그로 응답 상태와 데이터 확인
    console.log("[fetchProductInfoList] status:", res.status);
    const data = await res.json();
    console.log("[fetchProductInfoList] data:", data);
    return data;
}

// 장바구니 + 상품정보 합치기 (fetch 없이 서버에서 받은 cartData 활용)
async function fetchCartWithProductInfo() {
	try{
		const res = await fetch(cartUrl, {
			method: "GET",
		});
		if(!res.ok){
			throw new Error("시스템 오류");
		}
		const data = await res.json();
		if (!data || !Array.isArray(data) || data.length === 0) {
	        cartItems = [];
	        renderCart();
	        return;
	    }

	    // 상품 상세정보 fetch
	    const productIds = data.map(item => item.productId);
	    const productInfoList = await fetchProductInfoList(productIds);

	    // productId → 상품정보 매핑
	    const productInfoMap = {};
	    productInfoList.forEach(item => productInfoMap[item.productId] = item);

	    // 장바구니 + 상품정보 merge
	    cartItems = data.map(item => ({
	        ...item,
	        ...productInfoMap[item.productId]
	    }));

	    renderCart();
	}catch(err){
   		alert(err.message || "알수 없는 오류가 발생했습니다.");
	}
    
}

// ===================================
// 장바구니 화면 렌더링 (이전과 동일)
// ===================================
function renderCart() {
    const listDiv = document.getElementById('cartList');
    if (!cartItems || cartItems.length === 0) {
        listDiv.innerHTML = `<div style="text-align:center; color:#aaa; font-size:20px; padding:70px 0;">장바구니에 담긴 상품이 없습니다.</div>`;
        document.getElementById('itemSum').innerText = 0;
        document.getElementById('shippingFee').innerText = 0;
        document.getElementById('orderTotal').innerText = '0원';
        document.getElementById('itemCount').innerText = 0;
        return;
    }
    let sum = 0, checkedCount = 0;
    let html = '';

    const checkedProductIds = new Set();
    let shippingFeeSum = 0;

    for (let i = 0; i < cartItems.length; i++) {
        const item = cartItems[i];
        const finalPrice = (item.discountPrice && item.discountPrice > 0) ? item.discountPrice : item.price;
        const isDiscounted = (item.discountPrice && item.discountPrice > 0 && item.discountPrice < item.price);
        let discountRate = 0;
        if (isDiscounted) {
            discountRate = Math.round((1 - item.discountPrice / item.price) * 100);
        }
        const checked = selectedIds.has(item.cartItemId);

        if (checked) {
            sum += finalPrice * item.quantity;
            checkedCount++;
            if (!checkedProductIds.has(item.productId)) {
                shippingFeeSum += item.shippingFee ? Number(item.shippingFee) : 0;
                checkedProductIds.add(item.productId);
            }
        }

        html += `
        <div class="cart-card">
            <input type="checkbox" class="cart-checkbox" 
                id="cartChk_${item.cartItemId}" 
                ${checked ? 'checked' : ''} 
                onchange="toggleItem(${item.cartItemId})">
            <img src="${item.image || 'https://cdn.pixabay.com/photo/2016/03/05/19/02/salad-1238248_1280.jpg'}" class="cart-img" alt="상품">
            <div class="cart-card-info">
                <div class="cart-card-title">${item.name || '상품명'}</div>
            </div>
            <div class="cart-card-action">
                <div class="cart-qty-wrap">
                    <button class="qty-btn" onclick="changeQuantity(${item.cartItemId}, ${item.quantity - 1})">-</button>
                    <input type="number" class="qty-input" min="1" value="${item.quantity}" onchange="setQuantity(${item.cartItemId}, this.value)">
                    <button class="qty-btn" onclick="changeQuantity(${item.cartItemId}, ${item.quantity + 1})">+</button>
                </div>
                ${
                    isDiscounted
                    ? `<span class="discount-rate">${discountRate}%↓</span>`
                    : `<span class="discount-rate">&nbsp;</span>`
                }
                <div class="cart-price-fraction">
                    ${
                        isDiscounted
                        ? `<span class="origin-price">${(item.price * item.quantity).toLocaleString()}원</span>
                           <span class="final-price">${(finalPrice * item.quantity).toLocaleString()}원</span>`
                        : `<span class="final-price">${(finalPrice * item.quantity).toLocaleString()}원</span>`
                    }
                </div>
                <button class="cart-remove-btn" onclick="deleteItem(${item.cartItemId})">&times;</button>
            </div>
        </div>
        `;
    }

    listDiv.innerHTML = html;
    document.getElementById('itemSum').innerText = sum.toLocaleString();
    document.getElementById('shippingFee').innerText = shippingFeeSum.toLocaleString();
    document.getElementById('orderTotal').innerText = (sum + shippingFeeSum).toLocaleString() + '원';
    document.getElementById('itemCount').innerText = checkedCount;

    // 전체선택 체크박스 동기화
    const selectAll = document.getElementById('selectAll');
    if (selectAll) {
        selectAll.checked = (checkedCount > 0 && checkedCount === cartItems.length);
        selectAll.indeterminate = (checkedCount > 0 && checkedCount < cartItems.length);
    }
}

// ===============================
// 장바구니 선택/수량/삭제 관련
// ===============================
window.toggleItem = function(cartItemId) {
    if (selectedIds.has(cartItemId)) {
        selectedIds.delete(cartItemId);
    } else {
        selectedIds.add(cartItemId);
    }
    renderCart();
}

window.toggleAll = function(checkbox) {
    if (checkbox.checked) {
        selectedIds = new Set(cartItems.map(item => item.cartItemId));
    } else {
        selectedIds = new Set();
    }
    renderCart();
}

// ===============================
// 수량 변경(증감/직접입력)
// ===============================
// 수량 증감 버튼 클릭
function changeQuantity(cartItemId, quantity) {
    if (quantity < 1) return;
    fetch(cartUrl+`/${cartItemId}`, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ quantity }),
        credentials: "include"
    })
    .then(res => {
        if (res.status === 401) {
            alert('로그인 세션이 만료되었습니다. 다시 로그인해주세요.');
            location.href = '/auth/login'; // 필요시 경로 맞게 수정
            return;
        }
        if (!res.ok) {
            alert('수량 변경 실패! (코드: ' + res.status + ')');
            return;
        }
        fetchCartWithProductInfo(); // 성공 시 장바구니 새로고침
    })
    .catch(err => {
        alert('서버 통신 오류: ' + err);
    });
}

// 수량 직접 입력 시
function setQuantity(cartItemId, quantity) {
    quantity = parseInt(quantity, 10);
    if (isNaN(quantity) || quantity < 1) return;
    fetch(cartUrl+`/${cartItemId}`, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ quantity }),
        credentials: "include"
    })
    .then(res => {
        if (res.status === 401) {
            alert('로그인 세션이 만료되었습니다. 다시 로그인해주세요.');
            location.href = '/auth/login'; // 필요시 경로 맞게 수정
            return;
        }
        if (!res.ok) {
            alert('수량 변경 실패! (코드: ' + res.status + ')');
            return;
        }
        fetchCartWithProductInfo();
    })
    .catch(err => {
        alert('서버 통신 오류: ' + err);
    });
}

// ===============================
// 장바구니 상품 삭제
// ===============================
function deleteItem(cartItemId) {
    fetch(cartUrl+`/${cartItemId}`, {
        method: 'DELETE',
        credentials: "include"
    }).then(res => {
        if(res.ok) {
            selectedIds.delete(cartItemId);
            fetchCartWithProductInfo();
        }
    });
}

// ====================================
// 주문하기 버튼 클릭 처리 (생략 가능)
// ====================================
function orderNow() {
    if (selectedIds.size === 0) {
        alert("주문할 상품을 선택해주세요.");
        return;
    }
    const form = document.getElementById('orderForm');
    form.innerHTML = "";
	
	form.innerHTML += `<input type="hidden" name="userId" value="${userId}">`;
    for (const item of cartItems) {
        if (selectedIds.has(item.cartItemId)) {
            form.innerHTML += `<input type="hidden" name="productId" value="${item.productId}">`;
            form.innerHTML += `<input type="hidden" name="name" value="${item.name}">`;
            form.innerHTML += `<input type="hidden" name="quantity" value="${item.quantity}">`;
            form.innerHTML += `<input type="hidden" name="price" value="${item.price}">`;
            form.innerHTML += `<input type="hidden" name="discountPrice" value="${item.discountPrice}">`;
            form.innerHTML += `<input type="hidden" name="image" value="${item.image}">`;
            form.innerHTML += `<input type="hidden" name="shippingFee" value="${item.shippingFee}">`;
        }
    }
    form.submit();
}

// ===============================
// 페이지 진입시 장바구니 조회
// ===============================
window.onload = function() {
    fetchCartWithProductInfo();
};
