document.addEventListener("DOMContentLoaded", () => {
    const userId = 1; // 실제로 동적으로 바인딩 필요 => 현재는 임시 데이터
    let currentPage = 1;

    const modal = document.getElementById("returnModal");
    const confirmBtn = document.getElementById("confirmBtn");
    const trackingDisplay = document.getElementById("trackingNumber");
    const pagination = document.querySelector(".pagination");

    fetchRefundPage(currentPage);

    function fetchRefundPage(page) {
        fetch(orderUrl + `/claims/seller/${userId}?page=${page}&type=REFUND`)
            .then(res => res.json())
            .then(data => {
				currentPage = page;
                renderRefundTable(data);
                renderPagination(data.totalPage, page);
                totalPage = data.totalPage;
            });
    }

	function renderRefundTable(data) {
	    const tbody = document.querySelector(".sales-table tbody");
	    var claimList = data.claimList;
		
		tbody.innerHTML = "";
		if(claimList){
		    claimList.forEach(claim => {
		        const status = claim.status;
		        const row = document.createElement("tr");
		        row.innerHTML = `
		            <td>${claim.orderNumber}</td>
		            <td>${mapStatus(status)}</td>
		            <td>${claim.totalAmount}</td>
		            <td>${claim.reason}</td>
		            <td>
		                ${status === 'REQUESTED' ? `
		                    <button class="btn btn-gray btn-reject" data-id="${claim.claimId}">거절</button>
		                    <button class="btn btn-red btn-approve" data-id="${claim.claimId}">승인</button>
		                ` : status === 'APPROVED' ? `환불 완료됨`
		                : status === 'REJECTED' ? `환불 거절됨`
		                : '-'}
		            </td>
		        `;
		        tbody.appendChild(row);
		    });
		}
		
		var count = data.statusCount;
		
	    document.getElementById("rejectCount").innerHTML = `반품거절<span>${count.rejectCount} 건</span>`;
	    document.getElementById("readyCount").innerHTML = `반품접수<span>${count.readyCount} 건</span>`;
	    document.getElementById("completeCount").innerHTML = `반품승인<span>${count.completeCount} 건</span>`;
	    document.getElementById("processingCount").textContent = `${count.processingCount}`;
	    
	    attachModalTriggers();
	}


	function renderPagination(totalPage,page) {
	    pagination.innerHTML = ''; // 초기화
		if(totalPage > 1){
	    for (let i = 1; i <= totalPage; i++) {
			const btn = document.createElement('button');
			btn.textContent = i;
			btn.className = i === page ? 'active' : '';
			btn. style="margin-left: 10px;";
			btn.addEventListener('click', () => fetchorderPage(i));
			pagination.appendChild(btn);
	    }
		}else{
			const btn = document.createElement('button');
			btn.textContent = 1;
			btn.className = 'active';
			btn. style="margin-left: 10px;";
			btn.addEventListener('click', () => fetchorderPage(i));
			pagination.appendChild(btn);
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
        trackingDisplay.textContent = "-";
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

    confirmBtn.addEventListener("click", () => {
        const tracking = trackingDisplay.textContent;

        if (!tracking || tracking === "-") {
            alert("운송장 번호를 확인해주세요.");
            return;
        }

        const method = selectedAction === "approve" ? "PUT" : "DELETE";

        fetch(`/refund/${selectedRefundId}/seller`, {
            method,
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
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
            REQUESTED: "환불접수",
            REJECTED: "환불거절",
            APPROVED: "환불완료"
        };
        return statusMap[status] || status;
    }
});
