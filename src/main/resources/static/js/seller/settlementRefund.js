document.addEventListener("DOMContentLoaded", () => {
    let currentPage = 1;
    let selectedRefundId = null;
    let selectedAction = null;

    const modal = document.getElementById("returnModal");
    const confirmBtn = document.getElementById("confirmBtn");
    const courierSelect = document.getElementById("courierSelect");
    const trackingDisplay = document.getElementById("trackingNumber");

    fetchRefundPage(currentPage);

    function fetchRefundPage(page) {
        fetch(settlementUrl + `/refunds/seller/${userId}?page=${page}`)
            .then(res => res.json())
            .then(data => {
                renderRefundTable(data.refundList);
                renderPagination(data.totalPage);
                totalPage = data.totalPage;
            });
    }

	function renderRefundTable(refundList) {
	    const tbody = document.querySelector(".sales-table tbody");
	    tbody.innerHTML = "";

	    // ✅ 카운팅 초기화
	    let rejectCount = 0;
	    let readyCount = 0;
	    let completeCount = 0;
	    let processingCount = 0;
		if(refundList){
		    refundList.forEach(refund => {
		        const status = refund.status;
	
		        // 카운팅 로직
		        if (["REJECTED", "REJECTED_POSTING", "REJECTED_COMPLETED"].includes(status)) {
		            rejectCount++;
		        }
	
		        if (status === "READY") {
		            readyCount++;
		        }
	
		        if (["APPROVAL", "APPROVAL_POSTING", "APPROVAL_COMPLETED"].includes(status)) {
		            completeCount++;
		        }
	
		        // 미처리/처리중 (완료 제외)
		        if (!["APPROVAL_COMPLETED", "REJECTED_COMPLETED"].includes(status)) {
		            processingCount++;
		        }
	
		        // 기존 행 렌더링
		        const row = document.createElement("tr");
		        row.innerHTML = `
		            <td>${refund.orderNumber}</td>
		            <td>${mapStatus(status)}</td>
		            <td>${refund.totalAmount}</td>
		            <td>${refund.paymentMethod}</td>
		            <td>${refund.reason}</td>
		            <td>
		                ${status === 'READY' ? `
		                    <button class="btn btn-gray btn-reject" data-id="${refund.refundId}">거절</button>
		                    <button class="btn btn-red btn-approve" data-id="${refund.refundId}">승인</button>
		                ` : status === 'APPROVAL' ? `<button class="btn btn-red">출고완료</button>`
		                : status === 'REJECTED' ? `<button class="btn btn-red">출고완료</button>`
		                : status === 'APPROVAL_POSTING' ? `<button class="btn btn-red">배송추적</button>`
		                : status === 'REJECTED_POSTING' ? `<button class="btn btn-red">배송추적</button>`
		                : status === 'REJECTED_COMPLETED' ? `반송완료`
		                : status === 'APPROVAL_COMPLETED' ? `계좌환불완료`
		                : '-'}
		            </td>
		        `;
		        tbody.appendChild(row);
		    });
		}

	    // ✅ DOM에 값 삽입
	    document.getElementById("rejectCount").textContent = `${rejectCount} 건`;
	    document.getElementById("readyCount").textContent = `${readyCount} 건`;
	    document.getElementById("completeCount").textContent = `${completeCount} 건`;
	    document.getElementById("processingCount").textContent = `${processingCount}`;
	    
	    attachModalTriggers();
	}


    function renderPagination(totalPages) {
        const container = document.querySelector(".pagination");
        container.innerHTML = "";
		if(totalPages >= 1){
	        for (let i = 1; i <= totalPages; i++) {
	            const pageElem = document.createElement("span");
	            pageElem.textContent = i;
	            if (i === currentPage) pageElem.style.fontWeight = 'bold';
	            pageElem.addEventListener("click", () => {
	                currentPage = i;
	                fetchRefundPage(i);
	            });
	            container.appendChild(pageElem);
	        }
		}else{
			const pageElem = document.createElement("span");
            pageElem.textContent = 1;
            pageElem.style.fontWeight = 'bold';
            pageElem.addEventListener("click", () => {
                currentPage = i;
                fetchRefundPage(i);
            });
            container.appendChild(pageElem);
		}
    }

    function attachModalTriggers() {
        document.querySelectorAll(".btn-approve, .btn-reject").forEach(btn => {
            btn.addEventListener("click", () => {
                selectedAction = btn.classList.contains("btn-approve") ? "approve" : "reject";
                selectedRefundId = btn.dataset.id;
                openModal();
            });
        });
    }

    function openModal() {
        modal.style.display = "block";
        courierSelect.innerHTML = `<option value="">택배사 선택</option>`;
        trackingDisplay.textContent = "-";

        fetch("/delivery/seller")
            .then(res => res.json())
            .then(list => {
                list.forEach(delivery => {
                    const option = document.createElement("option");
                    option.value = delivery.shipping_name;
                    option.textContent = delivery.shipping_name;
                    courierSelect.appendChild(option);
                });
            });

        courierSelect.addEventListener("change", () => {
            const selectedName = courierSelect.value;
            trackingDisplay.textContent = selectedName || "-"; // shipping_name 사용
        });
    }

    confirmBtn.addEventListener("click", () => {
        const courier = courierSelect.value;
        const tracking = trackingDisplay.textContent;

        if (!courier || !tracking || tracking === "-") {
            alert("택배사 및 운송장 번호를 확인해주세요.");
            return;
        }

        const method = selectedAction === "approve" ? "PUT" : "DELETE";

        fetch(`/refund/${selectedRefundId}/seller`, {
            method,
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
                courier,
                trackingNumber: tracking
            })
        })
        .then(res => res.json())
        .then(result => {
            if (result.message === "process success") {
                modal.style.display = "none";
                fetchRefundPage(currentPage);
            } else {
                alert("처리 실패: " + result.message);
            }
        });
    });

    function mapStatus(status) {
        const statusMap = {
            READY: "반품접수",
            APPROVAL: "반품거절(반송 준비중)",
            REJECTED: "반품거절(반송 준비중)",
            APPROVAL_POSTING: "반품거절(반송중)",
            REJECTED_POSTING: "반품거절(반송중)",
            APPROVAL_COMPLETED: "반품완료",
            REJECTED_COMPLETED: "반송완료"
        };
        return statusMap[status] || status;
    }
});
