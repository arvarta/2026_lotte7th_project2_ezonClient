document.addEventListener("DOMContentLoaded", function () {
    // 이미지 슬라이더
    const thumbs = document.querySelectorAll('.productVisualThumbs .imgWrap img');
    const bigImgs = document.querySelectorAll('.largeImgSlide .imgWrap img');
    thumbs.forEach((thumb, idx) => {
        thumb.addEventListener('click', () => {
            bigImgs.forEach((img, i) => {
                img.parentElement.style.display = (i === idx) ? "block" : "none";
            });
        });
    });
    // 첫 이미지만 보이게
    if (bigImgs.length > 0) {
        bigImgs.forEach((img, i) => img.parentElement.style.display = (i === 0) ? "block" : "none");
    }

    // 탭 전환
    const tabLinks = document.querySelectorAll('.scrollTabWrapper .targetTab');
    const tabContents = document.querySelectorAll('.tabContents > div');
    tabLinks.forEach((tab, idx) => {
        tab.addEventListener('click', function() {
            tabLinks.forEach(t => t.classList.remove('customActive'));
            this.classList.add('customActive');
            tabContents.forEach((content, i) => content.style.display = (i === idx) ? 'block' : 'none');
        });
    });

    // 수량 증감/금액 계산
    const qtyInput = document.getElementById('qtyInput');
    const unitPrice = parseInt(qtyInput.getAttribute('data-unit-price'), 10) || 0;
    window.changeQty = function(diff) {
        let count = parseInt(qtyInput.value, 10) || 1;
        count += diff;
        if (count < 1) count = 1;
        qtyInput.value = count;
        updateTotalPrice();
    }
    function updateTotalPrice() {
        let count = parseInt(qtyInput.value, 10) || 1;
        let total = unitPrice * count;
        document.getElementById('totalPrice').innerText = total.toLocaleString();
        document.getElementById('qtyCount').innerText = count;
    }
    qtyInput.addEventListener('input', updateTotalPrice);
    updateTotalPrice();

    // 옵션 선택
    document.addEventListener("click", function(e) {
        if (e.target.closest(".selectLists li")) {
            const name = e.target.closest("li").querySelector(".caption").textContent;
            document.querySelector(".selectResult input[name='bundleOptData']").value = name;
            // label 요소가 있으면 텍스트 변경
            if (document.querySelector(".selectResult label")) {
                document.querySelector(".selectResult label").textContent = name + " 선택됨";
            }
        }
    });
});

const productId = window.PRODUCT_DETAIL.productId;
const contextPath = window.PRODUCT_DETAIL.contextPath;
document.getElementById("btnAddToCart").addEventListener("click", function() {
    const qty = document.getElementById("qtyInput").value;
	fetch("http://localhost:8080/api/cart", {
	    method: "POST",
	    headers: { "Content-Type": "application/json" },
	    credentials: "include",
	    body: JSON.stringify({
	        productId: productId,
	        quantity: qty
	    })
	})
	
    .then(res => {
        if (res.ok) {
            alert("장바구니에 상품이 추가되었습니다.");
        } else {
            alert("장바구니 담기에 실패했습니다.");
        }
    })
    .catch(err => {
        console.error("장바구니 에러:", err);
        alert("로그인 후 이용가능 합니다.");
		location.href='/api/auth/login';
    });
});

document.getElementById("btnBuyNow").addEventListener("click", function() {
    const productId = window.PRODUCT_DETAIL.productId;
    const contextPath = window.PRODUCT_DETAIL.contextPath;
    const quantity = document.getElementById("qtyInput").value;
    let url = contextPath + "/buyer/order/single?productId=" + encodeURIComponent(productId)
			+ "&quantity=" + encodeURIComponent(quantity);

    // 옵션이 있을 경우, 선택된 옵션 값도 추가
    const optInput = document.querySelector(".selectResult input[name='bundleOptData']");
    if(optInput && optInput.value) {
        url += "&option=" + encodeURIComponent(optInput.value);
    }

    window.location.href = url;
});

document.addEventListener("DOMContentLoaded", function () {
    const btnWishlist = document.getElementById('btnWishlist');
    const wishlistIcon = document.getElementById('wishlistIcon');
    const productId = btnWishlist ? btnWishlist.getAttribute('data-product-id') : null;

    // 상품상세에 찜 상태(기본값) 받아오고 싶으면 서버에서 아래 변수 true/false로 렌더링해줘!
    // let isWishlisted = ${productDetail.wishlisted}; // 서버 렌더링 값
    let isWishlisted = false; // 임시: 기본 찜해제 상태로 가정

    // 최초 렌더링 시 하트 모양 적용
	
	fetch(wishUrl+'/products?userId='+userId, {
        method: "GET",
        headers: {"Content-Type": "application/json"}
    })
	.then(response => response.json())
    .then(data => {
        if (data) {
            data.forEach(wish => {
				if(wish.productId == productId){
					isWishlisted = true;
				}
			});
        }
		updateWishlistIcon();
    });
    if (btnWishlist) {
        btnWishlist.addEventListener('click', function (e) {
            e.preventDefault();

            // 로그인 체크 (window.IS_LOGGED_IN 변수에 따라, 백엔드 연동 필요)
          	if (!userId) {
            	alert("로그인 후 이용할 수 있습니다.");
                location.href = '/api/auth/login'; // 필요 시 로그인 페이지 이동
                return;
            }

            // 요청 보낼 url (예시: /wishlist/toggle)
            fetch(wishUrl+'/products/toggle', {
                method: "POST",
                headers: {
                    "Content-Type": "application/json"
                },
                body: JSON.stringify({ productId: productId,userId:userId })
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    isWishlisted = data.wishlisted; // 서버가 true/false 반환
                    updateWishlistIcon();
                    alert(isWishlisted ? "위시리스트에 추가되었습니다." : "위시리스트에서 해제되었습니다.");
                } else {
                    alert(data.message || "처리에 실패했습니다.");
                }
            })
            .catch(err => {
                alert("오류가 발생했습니다.");
            });
        });
    }

    function updateWishlistIcon() {
        if (isWishlisted) {
            wishlistIcon.classList.add('active'); // 찜 상태
            wishlistIcon.setAttribute('aria-label', '찜해제');
        } else {
            wishlistIcon.classList.remove('active'); // 찜 아님
            wishlistIcon.setAttribute('aria-label', '찜하기');
        }
    }
});

document.addEventListener("DOMContentLoaded", function() {
    const qtyInput = document.getElementById('qtyInput');
    const stock = parseInt(qtyInput.dataset.stock, 10);
    const stockInfo = document.getElementById('stockInfo');
    const btns = document.querySelectorAll('.qty-btn');

    // 초기 경고 표시
    updateStockInfo();

    btns.forEach(btn => btn.addEventListener('click', function() {
        setTimeout(updateStockInfo, 0);
    }));

    qtyInput.addEventListener('input', updateStockInfo);

    function updateStockInfo() {
        let qty = parseInt(qtyInput.value, 10) || 1;
        if (qty < 1) qty = 1;
        if (qty > stock) qty = stock;
        qtyInput.value = qty;

        // 10개 이하일 때 경고 표기
        if (stock <= 10 && stock > 0) {
            stockInfo.style.display = 'inline';
            stockInfo.textContent = `잔여 재고 ${stock}개`;
        } else {
            stockInfo.style.display = 'none';
            stockInfo.textContent = '';
        }

        // 최대 수량 제한
        if (qty >= stock) {
            // 수량이 재고 이상이면 + 버튼 비활성화
            btns[1].disabled = true;
        } else {
            btns[1].disabled = false;
        }
        // 1 미만은 - 버튼 비활성화
        btns[0].disabled = (qty <= 1);
    }
	// ================= 문의하기 모달 오픈/닫기, 글자수 =================
	
		document.getElementById("btnQnaModalOpen").onclick = function() {
			if(userId.length > 0){
				document.getElementById("qnaModal").style.display = "flex";
				document.body.style.overflow = "hidden";
			}else{
				alert("로그인 후 이용가능 합니다.");
				window.location = "/api/auth/login";
			}
		};
		document.getElementById("btnQnaModalClose").onclick =
			document.getElementById("btnQnaModalClose2").onclick = function() {
				document.getElementById("qnaModal").style.display = "none";
				document.body.style.overflow = "";
				document.getElementById("qnaForm").reset();
				document.getElementById("qnaCharCount").innerText = "0";
			};
		document.getElementById("qnaContent").addEventListener("input", function() {
			document.getElementById("qnaCharCount").innerText = this.value.length;
		});
		
		// ================= QnA(문의) 등록 fetch: 이 부분이 "등록"입니다! =================
		const qnaForm = document.getElementById("qnaForm");
		const qnaModal = document.getElementById("qnaModal");
		const qnaType = document.getElementById("qnaType");
		const qnaContent = document.getElementById("qnaContent");
		const qnaCharCount = document.getElementById("qnaCharCount");
		
		qnaForm && qnaForm.addEventListener("submit", async function(e) {
			e.preventDefault();
		
			// 입력값 검증
			const type = qnaType.value.trim();
			const content = qnaContent.value.trim();
			if (!type) {
				alert("문의유형을 선택하세요.");
				qnaType.focus();
				return;
			}
			if (content.length < 10) {
				alert("문의내용을 10자 이상 입력하세요.");
				qnaContent.focus();
				return;
			}
			// CSRF 토큰 등 필요시 추가
			let csrfToken = "";
			try {
				csrfToken = document.querySelector('meta[name="_csrf"]').content;
			} catch (e) { }
			const headers = {
				"Content-Type": "application/json"
			};
			if (csrfToken) headers["X-CSRF-TOKEN"] = csrfToken;
		
		
			// 👉 여기서 fetch 호출 (QnA 등록 API)
			try {
				const res = await fetch("http://localhost:8080/api/oneToOnes/products/" + productId + "?userId=" + userId, {
					method: "POST",
					headers: { "Content-Type": "application/json" },
					body: JSON.stringify({ type, content })
				})
				if (!res.ok) {
					const errorText = await res.text();
					throw new Error("서버 오류: " + errorText);
				}
				const result = await res.text();
				if (result === "ok") {
					alert("문의가 정상적으로 등록되었습니다!");
					qnaModal.style.display = "none";
					document.body.style.overflow = "";
					qnaForm.reset();
					qnaCharCount.innerText = "0";
					location.reload(); // QnA 탭 새로고침
				} else {
					alert("등록 완료되었습니다.");
				}
			} catch (err) {
				console.error("QnA 등록 에러:", err);
				alert("문의 등록 중 오류 발생: " + (err.message || err));
			}
			});
	
});