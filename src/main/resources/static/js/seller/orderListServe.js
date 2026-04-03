var currentPage = 1;
document.addEventListener("DOMContentLoaded", () => {
   
    const trackingDisplay = document.getElementById("trackingNumber");

    fetchorderPage(1);

    function fetchorderPage(page) {
        fetch(orderUrl + "/sellers/"+userId+"?page="+page)
            .then(res => res.json())
            .then(data => {
				currentPage = page;
				currentData = data;
                renderOrderTable(data);
				renderPagination(data.totalPage, page);
            });
    }
	
	function orderStatusChange(oiId, method) {
        fetch(orderUrl + `/orderItem/${oiId}/seller`, {
			method: method,
	        headers: {
	            'Content-Type': 'application/json'
	        }
		})
        .then(res => {
			if(res.ok){
				res.json();
			}else{
				throw new Error("시스템 오류");
			}
		})
        .then(() => {
			fetchorderPage(1);
   		})
		.catch(err => {
       		alert(err);
    	});
    }

	function renderOrderTable(data) {
	    const tbody = document.querySelector(".sales-table tbody");
	    tbody.innerHTML = "";
		const orderList = data.orderList;
		if(orderList && orderList.length > 0){
		    orderList.forEach(order => {
		        const status = order.status;
		        // 기존 행 렌더링
		        const row = document.createElement("tr");
				let oiId = order.orderItemId;
		        row.innerHTML = `
		            <td id="orderNum">
						${order.orderedNum}
					</td>
		            <td>${order.productName}</td>
		            <td>${mapStatus(status)}</td>
		            <td>${order.totalAmount}</td>
		            <td>${mapPMethod(order.cardType)} </td>
		            <td>
		                ${status === 'PAID' ? `
		                    <button class="btn btn-gray btn-reject" data-id="${oiId}">거절</button>
		                    <button class="btn btn-red btn-approve" data-id="${oiId}">승인</button>
		                ` : status === 'READY_PRODUCT' ? 
						`<button class="btn btn-red change">배송하기</button>`
		                : status === 'READY_SHIPMENT' ? 
						`<button class="btn btn-red change">출고완료</button>`
		                : status === 'SHIPPED' ? `<button class="btn btn-red check">배송추적</button>`
		                : status === 'DELIVERED' ? `배송완료`
		                : status === 'PURCHASE_CONFIRMED' ? `구매확정`
		                : '-'}
		            </td>
					<input type="hidden" name="oiId" value=${oiId}>
		        `;
		        tbody.appendChild(row);
		    });
		}
		const statusCount = data.statusCount;
	    // ✅ DOM에 값 삽입
	    document.getElementById("paidCount").innerHTML = `주문접수<span>${statusCount.paidCount} 건</span>`;
	    document.getElementById("readyCount").innerHTML = `주문진행<span>${statusCount.readyCount} 건</span>`;
	    document.getElementById("completeCount").innerHTML = `주문완료<span>${statusCount.completeCount} 건</span>`;
	    document.getElementById("processingCount").textContent = `${statusCount.processingCount}`;
	    
	    attachModalTriggers();
	}


	function renderPagination(totalPage,page) {
	    pagination.innerHTML = ''; // 초기화
		if(totalPage > 1){
			var span1 = document.createElement('span');
			span1.innerHTML = "&laquo;";
			span1.addEventListener('click', () => fetchorderPage(1));
			pagination.appendChild(span1);
			
			var span2 = document.createElement('span');
			span2.innerHTML = "&lsaquo;";
			var p1 = page-1;
			span2.addEventListener('click', () => fetchorderPage(p1 > 1 ? p1:1));
			pagination.appendChild(span2);
			
		    for (let i = 1; i <= totalPage; i++) {
				const a = document.createElement('a');
				a.textContent = i;
				a.className = i === page ? 'active' : '';
				a.addEventListener('click', () => fetchorderPage(i));
				pagination.appendChild(a);
		    }
			
			var span3 = document.createElement('span');
			span3.innerHTML = "&rsaquo;";
			var p2 = page+1;
			span3.addEventListener('click', () => fetchorderPage(p2 < totalPage ? p2:totalPage));
			pagination.appendChild(span3);
			
			var span4 = document.createElement('span');
			span4.innerHTML = "&raquo;";
			span4.addEventListener('click', () => fetchorderPage(totalPage));
			pagination.appendChild(span4);
		}else{
			const a = document.createElement('a');
			a.textContent = 1;
			a.className = 'active';
			a.addEventListener('click', () => fetchorderPage(i));
			pagination.appendChild(a);
		}
	}

    function attachModalTriggers() {
        document.querySelectorAll(".btn-approve").forEach(btn => {
			const tr = btn.closest('tr'); // 버튼이 속한 tr 찾기
			const oiId = tr.querySelector('input[name="oiId"]').value;
            
			btn.addEventListener("click", () => {
                openModal(oiId, 'deliveryModal');
            });
        });
		document.querySelectorAll(".check").forEach(btn => {
			const tr = btn.closest('tr'); // 버튼이 속한 tr 찾기
			const oiId = tr.querySelector('input[name="oiId"]').value;
			btn.addEventListener("click", () => {
				openModal(oiId, 'nowDeliveryModal');
			});
        });
		document.querySelectorAll(".change").forEach(btn => {
			const tr = btn.closest('tr'); // 버튼이 속한 tr 찾기
			const oiId = tr.querySelector('input[name="oiId"]').value;
            
			btn.addEventListener("click", () => {
				orderStatusChange(oiId, "PUT");
            });
        });
		document.querySelector(".temp-change").addEventListener("click", function() {
			const div = document.querySelector(".temp-change").parentElement; // 버튼이 속한 tr 찾기
			const oiId = div.querySelector('input[id="tempOiId"]').value;
			orderStatusChange(oiId, "PUT");
			document.getElementById("nowDeliveryModal").style.display = 'none';
        });
		
		document.querySelectorAll(".btn-reject").forEach(btn => {
			const tr = btn.closest('tr'); // 버튼이 속한 tr 찾기
			const oiId = tr.querySelector('input[name="oiId"]').value;
            const orderNum = tr.querySelector('td[id="orderNum"]').textContent;
			btn.addEventListener("click", () => {
				openModal(oiId, "cancelModal", orderNum);
            });
        });
    }

    function openModal(oiId, formName, orderNum) {
		if(formName === "deliveryModal"){
			document.getElementById('targetOiId').value = oiId;
		}else if(formName === "cancelModal"){
			document.getElementById('cTargetOiId').value = oiId;
			document.getElementById('oNum').innerText = orderNum;
		}else if(formName === "nowDeliveryModal"){
			document.getElementById('tempOiId').value = oiId;			
		}
		var modal = document.getElementById(formName); 
        modal.style.display = "block";
        trackingDisplay.value = "";
		// 닫기 버튼 (×)
		var closes = document.querySelectorAll('.close');
		closes.forEach(close => {close.addEventListener('click', () => {
			modal.style.display = 'none';
		})});
		
		// 바깥 클릭 시 닫기
		window.addEventListener('click', function (e) {
			if (e.target === modal) {
				modal.style.display = 'none';
			}
		});
		
	}
	const cancelBtn = document.querySelector(".cancel");
	cancelBtn.addEventListener("click", () => {
		const div = document.querySelector(".cancel").parentElement; // 버튼이 속한 tr 찾기
		var oiId = div.querySelector('input[id="cTargetOiId"]').value;
		var reason = document.querySelector('select[name="reason"]').value;
        fetch(orderUrl + `/orderItem/${oiId}/seller`, {
			method: "DELETE",
	        headers: {'Content-Type': 'application/json'},
			body: JSON.stringify({
                "reason": reason
            })
		})
        .then(res => {
			if(res.ok){
				res.json();
			}else{
				throw new Error("시스템 오류");
			}
		})
        .then(() => {
			document.getElementById("cancelModal").style.display = 'none';
			fetchorderPage(1);
   		})
		.catch(err => {
       		alert(err);
    	});
    });
	const confirmBtn = document.querySelector(".confirm");
    confirmBtn.addEventListener("click", () => {
        const tracking = trackingDisplay.value;
        const oiId = document.getElementById('targetOiId').value;
		if (!tracking || tracking === "-") {
            alert("운송장 번호를 확인해주세요.");
            return;
        }
        fetch(orderUrl + "/orderItem/"+ oiId+"/seller", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
                trackingNumber: tracking
            })
        })
        .then(res => res.json())
        .then(result => {	
            if (result.message === "process success") {
                document.getElementById("deliveryModal").style.display = "none";
                fetchorderPage(currentPage);
            } else {
                throw new Error("시스템 오류");
            }
        })
		.catch(error => {
			alert("처리 실패 : " + error);
		});
    });
	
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
});
