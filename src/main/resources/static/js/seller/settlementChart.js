document.addEventListener("DOMContentLoaded",
	() => {
	    fetch(settlementUrl + `/seller/${userId}/total`, {
	        method: "GET",
	        headers: {"Content-Type": "application/json"}
	    })
	    .then(res => res.json())
	    .then(data => {
	        if (!data.settlement) {
	            throw new Error("정산 데이터가 없습니다");
	        }
	        const s = data.settlement;
	        document.getElementById("count").innerText = (s.totalSaleCount).toLocaleString();
	        document.getElementById("totalPrice").innerText = (s.totalSaleAmount).toLocaleString();
	        document.getElementById("fee").innerText = (s.totalFee).toLocaleString();
	        document.getElementById("availablePrice").innerText = (s.settlementAvailableAmount).toLocaleString();
	    })
	    .catch(error => {
	        console.error("정산 데이터 로딩 실패:", error);
	    });
	}
);
