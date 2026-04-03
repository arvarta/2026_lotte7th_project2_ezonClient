// 여러 장 이미지 지원 시 (상품 상세 등에서 사용, 필요 없으면 생략)
document.addEventListener("DOMContentLoaded", function () {
    // 각 카드마다 썸네일-메인 교체
    document.querySelectorAll('.product-card').forEach(function(card) {
        let mainImg = card.querySelector('.img-wrap img');
        let thumbs = card.querySelectorAll('.thumbs img');
        thumbs.forEach(function(thumb) {
            thumb.addEventListener('click', function() {
                mainImg.src = this.src;
            });
        });
    });
});

document.addEventListener("DOMContentLoaded", function () {
    document.querySelectorAll('.btn-wish').forEach(function(btn){
        btn.addEventListener('click', function(){
            // 아이콘/텍스트 토글
            if(btn.classList.contains('active')) {
                btn.classList.remove('active');
                btn.innerHTML = "♡";
            } else {
                btn.classList.add('active');
                btn.innerHTML = "♥";
            }
            // TODO: 서버에 찜 상태 저장하려면 fetch/axios 등으로 비동기 호출
        });
    });
});
document.addEventListener("DOMContentLoaded", function () {
    // 필터 select 변경 시 자동 submit
    document.querySelectorAll('.search-form select').forEach(function(sel){
        sel.addEventListener('change', function(){
            sel.form.submit();
        });
    });
    // 가격/검색어 등은 엔터 입력 시 submit (input[type=number], input[type=text])
    document.querySelectorAll('.search-form input').forEach(function(input){
        input.addEventListener('keydown', function(e){
            if(e.key === 'Enter') input.form.submit();
        });
    });
});
document.addEventListener("DOMContentLoaded", function () {
    document.querySelectorAll('.btn-cart').forEach(function(btn){
        btn.addEventListener('click', function(){
            let productId = btn.closest('.product-card').dataset.productId;
            // 예시: 장바구니 담기 요청 (ajax/fetch)
            fetch('/cart/add', {
                method: 'POST',
                headers: {'Content-Type':'application/json'},
                body: JSON.stringify({ productId: productId })
            }).then(res => res.json())
            .then(data => {
                if(data.success) {
                    alert('장바구니에 담았습니다.');
                } else {
                    alert('이미 담긴 상품입니다.');
                }
            });
        });
    });
});
document.addEventListener("DOMContentLoaded", function () {
    // 찜(하트) 토글
    document.querySelectorAll('.btn-wish').forEach(function(btn){
        btn.addEventListener('click', function(){
            btn.classList.toggle('active');
            btn.innerHTML = btn.classList.contains('active') ? "♥" : "♡";
            // 서버 연동 필요 시 ajax 추가
        });
    });
    // 검색/필터 자동 submit
    document.querySelectorAll('.search-form select').forEach(function(sel){
        sel.addEventListener('change', function(){
            sel.form.submit();
        });
    });
    document.querySelectorAll('.search-form input').forEach(function(input){
        input.addEventListener('keydown', function(e){
            if(e.key === 'Enter') input.form.submit();
        });
    });
    // 장바구니 예시(서버 연동 시)
    document.querySelectorAll('.btn-cart').forEach(function(btn){
        btn.addEventListener('click', function(){
            let productId = btn.closest('.product-card').dataset.productId;
            fetch('/cart/add', {
                method: 'POST',
                headers: {'Content-Type':'application/json'},
                body: JSON.stringify({ productId: productId })
            }).then(res => res.json())
            .then(data => {
                alert(data.success ? '장바구니에 담았습니다.' : '이미 담긴 상품입니다.');
            });
        });
    });
});
document.addEventListener("DOMContentLoaded", function () {
    document.querySelectorAll('.product-card').forEach(function(card){
        card.addEventListener('click', function(e){
            // 상세로 이동 (버튼 등 내부요소 클릭은 예외)
            if(!e.target.closest('.btn-detail') && !e.target.closest('.btn-wish') && !e.target.closest('.btn-cart')) {
                const url = card.getAttribute('data-detail-url');
                if(url) window.location.href = url;
            }
        });
    });
});
	