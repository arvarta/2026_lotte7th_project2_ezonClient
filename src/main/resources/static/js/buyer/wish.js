// [공통 상수]
const WISH_API_BASE = 'http://localhost:8080/api/wish';

// ========================
// [공통] 유저ID 조회 함수
// ========================

// ========================
// [공통] 장바구니 담기
// ========================
function addToCart(productId, quantity = 1) {
    fetch('http://localhost:8080/api/cart', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ userId, productId, quantity })
    })
    .then(res => {
        if (res.ok) alert('장바구니에 담겼습니다.');
        else alert('장바구니 담기 실패');
    })
    .catch(() => alert('장바구니 담기 중 오류가 발생했습니다.'));
}

// ========================
// [공통] 찜 여부 조회 (상세/목록에서 모두 사용)
// ========================
function fetchWishStatus(productId, callback) {
    fetch(`${WISH_API_BASE}/products?userId=${userId}`)
        .then(res => res.json())
        .then(data => {
            const wishStatus = !!(data && Array.isArray(data) && data.some(item => item.productId == productId));
            if (callback) callback(wishStatus);
        }).catch(() => {
            if (callback) callback(false);
        });
}

// ========================
// [공통] 찜 토글 (상세/목록에서 모두 사용)
// ========================
function toggleWish(productId, onResult) {
    fetch(`${WISH_API_BASE}/products/toggle`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: `userId=${userId}&productId=${productId}`
    })
    .then(res => res.json())
    .then(result => {
        if (onResult) onResult(!!result);
    })
    .catch(() => {
        alert('찜 처리 중 오류가 발생했습니다.');
        if (onResult) onResult(false);
    });
}

// ================================
// [찜 목록 페이지 한정]
// 상품찜 목록 + 상품정보 합쳐서 테이블 렌더링
// (기존 구조 + 버튼기능 완전동일)
// ================================
async function loadProductWishList() {
    const res = await fetch(`${WISH_API_BASE}/products?userId=${userId}`);
    const list = await res.json();

    const wrap = document.getElementById('wishProductTab');
    if (!wrap) return;
    if (!list || list.length === 0) {
        wrap.innerHTML = `<div class="wish-empty">찜한 상품이 없습니다.</div>`;
        return;
    }

    // 상품 상세 정보 추가 조회
    const productIds = list.map(item => item.productId);
    let productInfoList = [];
    if (productIds.length > 0) {
        const res2 = await fetch(`http://localhost:8080/api/products?productIds=${productIds.join(',')}`);
        productInfoList = await res2.json();
    }
    const productInfoMap = {};
    productInfoList.forEach(item => productInfoMap[item.productId] = item);

    // 테이블 렌더링
    let html = `
    <div class="wish-toolbar">
        <button type="button" class="wish-btn" id="btn-select-delete">선택삭제</button>
        <button type="button" class="wish-btn" id="btn-all-delete">전체삭제</button>
    </div>
    <table class="wish-table">
        <thead>
            <tr>
                <th style="width:45px;"><input type="checkbox" id="allCheckHead" class="wish-checkbox"/></th>
                <th style="width:90px;">이미지</th>
                <th>상품명</th>
                <th style="width:140px;">가격</th>
                <th style="width:160px;">기능</th>
            </tr>
        </thead>
        <tbody>
    `;
    list.forEach(item => {
        const info = productInfoMap[item.productId] || {};
        const finalPrice = (info.discountPrice && info.discountPrice > 0) ? info.discountPrice : info.price;
        const isDiscounted = (info.discountPrice && info.discountPrice > 0 && info.discountPrice < info.price);
        let discountRate = 0;
        if (isDiscounted) discountRate = Math.round((1 - info.discountPrice / info.price) * 100);

        html += `
        <tr>
            <td><input type="checkbox" class="wish-checkbox row-check" data-product-id="${item.productId}"/></td>
            <td><img class="wish-thumb" src="${info.image || ''}" alt="상품이미지"></td>
            <td><span class="wish-name" onclick="location.href='/buyer/products/${item.productId}'">${info.name || '상품명'}</span></td>
            <td>
                <div class="wish-price-box">
                    ${isDiscounted
                        ? `
                            <span class="discount-rate">${discountRate}%↓</span>
                            <div class="wish-discount-row">
                                <span class="origin-price">${info.price?.toLocaleString() || ''}원</span>
                                <span class="wish-price">${finalPrice?.toLocaleString() || ''}원</span>
                            </div>
                        `
                        : `<span class="wish-price">${finalPrice ? finalPrice.toLocaleString() + '원' : ''}</span>`
                    }
                </div>
            </td>
            <td>
                <div class="wish-action">
					<button type="button" class="wish-cart-btn" data-product-id="${item.productId}" title="장바구니 담기">
					    <img src="/img/icon_cart.svg" alt="장바구니">
					</button>
                    <button type="button" class="cart-remove-btn wish-del-btn" data-product-id="${item.productId}">&times;</button>
                </div>
            </td>
        </tr>
        `;
    });
    html += '</tbody></table>';
    wrap.innerHTML = html;

    // 전체선택 연동
    const allCheckHead = wrap.querySelector('#allCheckHead');
    const rowChecks = wrap.querySelectorAll('.row-check');
    function setAllChecked(checked) {
        rowChecks.forEach(chk => chk.checked = checked);
        allCheckHead.checked = checked;
    }
    allCheckHead.onclick = () => setAllChecked(allCheckHead.checked);
    rowChecks.forEach(chk => {
        chk.onclick = () => {
            const allChecked = Array.from(rowChecks).every(c => c.checked);
            allCheckHead.checked = allChecked;
        };
    });

    // 선택삭제
    wrap.querySelector('#btn-select-delete').onclick = () => {
        const checkedIds = Array.from(rowChecks)
            .filter(c => c.checked)
            .map(c => c.dataset.productId);
        if (checkedIds.length === 0) return alert('삭제할 상품을 선택하세요!');
        if (!confirm('선택한 상품을 찜 목록에서 삭제하시겠습니까?')) return;
        Promise.all(checkedIds.map(pid =>
            fetch(`${WISH_API_BASE}/products/${pid}?userId=${userId}`, { method: 'DELETE' })
        )).then(() => loadProductWishList());
    };

    // 전체삭제
    wrap.querySelector('#btn-all-delete').onclick = () => {
        if (!confirm('찜한 상품을 모두 삭제하시겠습니까?')) return;
        Promise.all(list.map(item =>
            fetch(`${WISH_API_BASE}/products/${item.productId}?userId=${userId}`, { method: 'DELETE' })
        )).then(() => loadProductWishList());
    };

    // 각 상품의 장바구니/삭제 버튼
    wrap.querySelectorAll('.wish-cart-btn').forEach(btn => {
        btn.onclick = function() {
            const productId = btn.dataset.productId;
            addToCart(productId, 1);
        };
    });
    wrap.querySelectorAll('.wish-del-btn').forEach(btn => {
        btn.onclick = function() {
            const productId = btn.dataset.productId;
            if (!confirm('이 상품을 찜 목록에서 삭제하시겠습니까?')) return;
            fetch(`${WISH_API_BASE}/products/${productId}?userId=${userId}`, { method: 'DELETE' })
                .then(res => {
                    if (res.ok) loadProductWishList();
                    else alert('삭제 실패');
                });
        };
    });
}

// ================================
// [판매자찜] 레코드 + 프로필 + 회사명 + X 버튼
// ================================
async function loadSellerWishList() {
    const res = await fetch(`${WISH_API_BASE}/sellers?userId=${userId}`);
    const list = await res.json();

    const wrap = document.getElementById('wishSellerTab');
    if (!wrap) return;
    if (!list || list.length === 0) {
        wrap.innerHTML = `<div class="wish-empty">찜한 판매자가 없습니다.</div>`;
        return;
    }

    // 판매자 상세 정보 병렬 조회
    const sellerIds = list.map(item => item.sellerUserId ?? item.seller_user_id ?? '');
    const sellersInfo = await Promise.all(
        sellerIds.map(id =>
            fetch(`${WISH_API_BASE}/sellers/info/${id}`)
                .then(res => res.ok ? res.json() : null)
                .catch(() => null)
        )
    );

    // ✔ 테이블 구조: 체크박스 | 프로필 | 회사명(클릭시 상세) | X버튼
    let html = `
    <div class="wish-toolbar">
        <button type="button" class="wish-btn" id="btn-select-delete-seller">선택삭제</button>
        <button type="button" class="wish-btn" id="btn-all-delete-seller">전체삭제</button>
    </div>
    <table class="wish-table">
        <thead>
            <tr>
                <th style="width:45px;"><input type="checkbox" id="allCheckHeadSeller" class="wish-checkbox"/></th>
                <th style="width:90px;">프로필</th>
                <th>판매자명</th>
                <th style="width:90px;">기능</th>
            </tr>
        </thead>
        <tbody>
    `;
    list.forEach((item, i) => {
        const id = item.sellerUserId ?? item.seller_user_id ?? '';
        const seller = sellersInfo[i] || {};
        // ⬇️ 판매자명 클릭 시 상세페이지 이동(예: /buyer/sellerDetail?sellerUserId=ID)
        html += `
        <tr>
            <td><input type="checkbox" class="wish-checkbox row-check-seller" data-seller-id="${id}"/></td>
            <td>
                <img class="wish-thumb" src="${seller.profile_img || ''}" alt="프로필">
            </td>
            <td>
                <span class="wish-name" style="cursor:pointer;" onclick="location.href='/buyer/sellerInfo?sellerUserId=${id}'">
                    ${seller.company_name || seller.name || '(미등록)'}
                </span>
            </td>
            <td>
                <button type="button" class="cart-remove-btn wish-del-btn" data-seller-id="${id}">&times;</button>
            </td>
        </tr>
        `;
    });
    html += '</tbody></table>';
    wrap.innerHTML = html;

    // (아래 삭제, 선택삭제, 전체삭제, 전체선택 로직은 동일)
    // X(삭제) 버튼 이벤트
    wrap.querySelectorAll('.wish-del-btn-seller').forEach(btn => {
        btn.onclick = function() {
            const sellerUserId = btn.dataset.sellerId;
            if (!confirm('이 판매자를 찜 목록에서 삭제하시겠습니까?')) return;
            fetch(`${WISH_API_BASE}/sellers/${sellerUserId}?userId=${userId}`, { method: 'DELETE' })
                .then(res => {
                    if (res.ok) loadSellerWishList();
                    else alert('삭제 실패');
                });
        };
    });

    // 전체선택 연동
    const allCheckHead = wrap.querySelector('#allCheckHeadSeller');
    const rowChecks = wrap.querySelectorAll('.row-check-seller');
    function setAllChecked(checked) {
        rowChecks.forEach(chk => chk.checked = checked);
        allCheckHead.checked = checked;
    }
    if (allCheckHead) allCheckHead.onclick = () => setAllChecked(allCheckHead.checked);
    rowChecks.forEach(chk => {
        chk.onclick = () => {
            const allChecked = Array.from(rowChecks).every(c => c.checked);
            if (allCheckHead) allCheckHead.checked = allChecked;
        };
    });

    // 선택삭제
    wrap.querySelector('#btn-select-delete-seller').onclick = () => {
        const checkedIds = Array.from(rowChecks)
            .filter(c => c.checked)
            .map(c => c.dataset.sellerId);
        if (checkedIds.length === 0) return alert('삭제할 판매자를 선택하세요!');
        if (!confirm('선택한 판매자를 찜 목록에서 삭제하시겠습니까?')) return;
        Promise.all(checkedIds.map(sellerId =>
            fetch(`${WISH_API_BASE}/sellers/${sellerId}?userId=${userId}`, { method: 'DELETE' })
        )).then(() => loadSellerWishList());
    };

    // 전체삭제
    wrap.querySelector('#btn-all-delete-seller').onclick = () => {
        if (!confirm('찜한 판매자를 모두 삭제하시겠습니까?')) return;
        Promise.all(list.map(item =>
            fetch(`${WISH_API_BASE}/sellers/${item.sellerUserId ?? item.seller_user_id}?userId=${userId}`, { method: 'DELETE' })
        )).then(() => loadSellerWishList());
    };
}

// ================================
// [판매자 단일 상세 페이지] 판매자 찜 상태/토글 (추가)
// ================================
function fetchSellerWishStatusSingle(sellerUserId, callback) {
    fetch(`${WISH_API_BASE}/sellers?userId=${userId}`)
        .then(res => res.json())
        .then(data => {
            const isWished = !!(data && Array.isArray(data) && data.some(item => item.sellerUserId == sellerUserId));
            if (callback) callback(isWished);
        }).catch(() => {
            if (callback) callback(false);
        });
}

function toggleSellerWishSingle(sellerUserId, callback) {
    fetch(`${WISH_API_BASE}/sellers/toggle`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: `userId=${userId}&sellerUserId=${sellerUserId}`
    })
    .then(res => res.json())
    .then(result => {
        if (callback) callback(!!result);
    })
    .catch(() => {
        alert('찜 처리 중 오류가 발생했습니다.');
        if (callback) callback(false);
    });
}

// ================================
// [초기 로딩·탭 스위칭은 기존 window.onload에 그대로 사용]
// ================================
window.onload = function() {
    loadProductWishList();
    loadSellerWishList && loadSellerWishList();
    document.querySelectorAll('.wish-tab').forEach(tab => {
        tab.addEventListener('click', function() {
            document.querySelectorAll('.wish-tab').forEach(t => t.classList.remove('active'));
            tab.classList.add('active');
            if (tab.dataset.tab === 'product') {
                document.getElementById('wishProductTab').style.display = '';
                document.getElementById('wishSellerTab').style.display = 'none';
            } else {
                document.getElementById('wishProductTab').style.display = 'none';
                document.getElementById('wishSellerTab').style.display = '';
            }
        });
    });
};

