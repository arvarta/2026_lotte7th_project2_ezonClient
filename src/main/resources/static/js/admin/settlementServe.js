document.addEventListener("DOMContentLoaded", () => {
    let currentPage = 1;
    let totalPage = 1;

    fetchSettlementPage(currentPage);

    function fetchSettlementPage(page) {
        fetch(settlementUrl+`/admin?page=${page}`)
            .then(res => res.json())
            .then(data => {
				if(data.message === "load success"){
		            totalPage = data.totalPage;
		            currentPage = page;
		            renderSettlementTable(data.settlementList);
		            renderPagination(data.totalPage);
				}else{
					throw new Error();
				}
            })
            .catch(err => {
                console.error(err);
            });
    }

    function renderSettlementTable(list) {
        const tbody = document.getElementById("settlementTableBody");
        tbody.innerHTML = "";
		if(list){
	    	list.forEach(item => {
	            const isCompleted = item.paymentAt !== null;
	            const row = document.createElement("tr");
	
	            row.innerHTML = `
	                <td>${item.settlementId}</td>
	                <td>${item.userName}</td>
	                <td>₩${Number(item.amount).toLocaleString()}</td>
	                <td>${item.writeAt}</td>
	                <td>
	                    <span class="status ${isCompleted ? 'complete' : 'pending'}">
	                        ${isCompleted ? '완료' : '미처리'}
	                    </span>
	                </td>
	                <td>
	                    ${isCompleted
	                        ? '<button class="btn btn-disabled" disabled>처리 완료</button>'
	                        : `<button class="btn btn-blue process-btn" data-id="${item.settlementId}">처리</button>`}
	                </td>
	            `;
	            tbody.appendChild(row);
	        });
		}

        attachProcessEvents();
    }

	function renderPagination(totalPage) {
		var pagination = document.querySelector(".pagination");
	    pagination.innerHTML = ''; // 초기화
		if(totalPage > 1){
			var span1 = document.createElement('span');
			span1.innerHTML = "&laquo;";
			span1.addEventListener('click', () => fetchSettlementPage(1));
			pagination.appendChild(span1);
			
			var span2 = document.createElement('span');
			span2.innerHTML = "&lsaquo;";
			var p1 = currentPage-1;
			span2.addEventListener('click', () => fetchSettlementPage(p1 > 1 ? p1:1));
			pagination.appendChild(span2);
			
		    for (let i = 1; i <= totalPage; i++) {
				const a = document.createElement('a');
				a.textContent = i;
				a.className = i === currentPage ? 'active' : '';
				a.addEventListener('click', () => fetchSettlementPage(i));
				pagination.appendChild(a);
		    }
			
			var span3 = document.createElement('span');
			span3.innerHTML = "&rsaquo;";
			var p2 = currentPage+1;
			span3.addEventListener('click', () => fetchSettlementPage(p2 < totalPage ? p2:totalPage));
			pagination.appendChild(span3);
			
			var span4 = document.createElement('span');
			span4.innerHTML = "&raquo;";
			span4.addEventListener('click', () => fetchSettlementPage(totalPage));
			pagination.appendChild(span4);
		}else{
			const a = document.createElement('a');
			a.textContent = 1;
			a.className = 'active';
			a.addEventListener('click', () => fetchSettlementPage(i));
			pagination.appendChild(a);
		}
	}

    function attachProcessEvents() {
        document.querySelectorAll(".process-btn").forEach(btn => {
            btn.addEventListener("click", () => {
                const settlementId = btn.dataset.id;

                fetch(settlementUrl +`/${settlementId}/admin`, {
                    method: "PUT"
                })
                .then(res => res.json())
                .then(result => {
                    const message = result.message;
                    if (message === "process success") {
                        alert("정산 처리가 완료되었습니다.");
                        fetchSettlementPage(currentPage);
                    } else if (message === "process fail") {
                        alert("정산 처리에 실패했습니다.");
                    } else if (message === "exception") {
                        alert("서버 처리 중 예외가 발생했습니다.");
                    } else {
                        alert("알 수 없는 응답입니다.");
                    }
                })
                .catch(err => {
                    alert("요청 처리 중 오류가 발생했습니다.");
                    console.error(err);
                });
            });
        });
    }
});
