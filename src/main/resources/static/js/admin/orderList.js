document.addEventListener("DOMContentLoaded", () => {
    document.getElementById("user-btn").addEventListener("click", () => {
        fetchDataAndRender(1);
    });

    fetchDataAndRender(1);
});

async function fetchDataAndRender(page) {
    try {
        const res = await fetch(orderUrl + "/users/orderList?page=" + page);
		if(res.ok){
        	const data = await res.json();
        	renderTable(data.orderList);
        	renderPagination(data.totalPage, page);
		}else{
			throw new Error();
		}
    } catch (err) {
        alert("데이터를 불러오지 못했습니다.");
        console.error(err);
    }
}

function renderTable(orderList) {
	
    const tableBody = document.querySelector("#order-table tbody");
    tableBody.innerHTML = "";
	if(orderList && orderList.length > 0){
		orderList.forEach(order => {
			order.items.forEach(item => {
		        const tr = document.createElement("tr");
		        tr.innerHTML = `<td>${item.orderedNum}</td>
				<td>${item.productName}</td>
				<td>${order.order.orderedAt}</td>
				<td>${item.sellerName}</td>
				<td>${item.buyerName}</td>
				<td>${mapPMethod(item.cardType)}</td>
		        <td>${mapStatus(item.status)}</td>
		        <td>${item.quantity}</td>
		        <td>${item.totalAmount}</td>
		        `;
		        tableBody.appendChild(tr);
			});
	    });
	}
}

function renderPagination(totalPage,page) {
    pagination.innerHTML = ''; // 초기화
	if(totalPage > 1){
		var span1 = document.createElement('span');
		span1.innerHTML = "&laquo;";
		span1.addEventListener('click', () => fetchDataAndRender(1));
		pagination.appendChild(span1);
		
		var span2 = document.createElement('span');
		span2.innerHTML = "&lsaquo;";
		var p1 = page-1;
		span2.addEventListener('click', () => fetchDataAndRender(p1 > 1 ? p1:1));
		pagination.appendChild(span2);
		
	    for (let i = 1; i <= totalPage; i++) {
			const a = document.createElement('a');
			a.textContent = i;
			a.className = i === page ? 'active' : '';
			a.addEventListener('click', () => fetchDataAndRender(i));
			pagination.appendChild(a);
	    }
		
		var span3 = document.createElement('span');
		span3.innerHTML = "&rsaquo;";
		var p2 = page+1;
		span3.addEventListener('click', () => fetchDataAndRender(p2 < totalPage ? p2:totalPage));
		pagination.appendChild(span3);
		
		var span4 = document.createElement('span');
		span4.innerHTML = "&raquo;";
		span4.addEventListener('click', () => fetchDataAndRender(totalPage));
		pagination.appendChild(span4);
	}else{
		const a = document.createElement('a');
		a.textContent = 1;
		a.className = 'active';
		a.addEventListener('click', () => fetchDataAndRender(i));
		pagination.appendChild(a);
	}
}
function mapStatus(status) {
	const statusMap = {
		PAID: "주문 접수",
		CANCELLED: "주문 취소",
		READY_PRODUCT: "상품 준비중",
		READY_SHIPMENT: "배송 준비중",
		SHIPPED: "배송 중",
		DELIVERED: "배송 완료",
		PURCHASE_CONFIRMED: "구매확정",
		CLAIMED : "환불 처리"
	};
	return statusMap[status] || status;
}
function mapPMethod(pMethod) {
    const statusMap = {
		LOTTE: "롯데카드",
		SHINHAN: "신한카드",
		KB: "국민카드",
		SAMSUNG: "삼성카드",
		HYUNDAI: "현대카드"
    };
    return statusMap[pMethod] || "알 수 없음";
}