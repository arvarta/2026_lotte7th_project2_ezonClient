function goOrderDetail() {
	const orderedNum = document.getElementById('orderedNum')?.value;
    if (!orderedNum) {
        alert('주문번호가 없습니다.');
        return;
    }
    location.href = '/buyer/myPage/order_detail?orderedNum=' + orderedNum;
}

function goMain() {
    location.href = '/buyer';
}
