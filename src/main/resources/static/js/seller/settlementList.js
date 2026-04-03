document.addEventListener('DOMContentLoaded', function () {
//	const token = localStorage.getItem("jwt");
//	const userId = getUserIdFromToken(token); // 선택: 직접 파싱도 가능

	// 임시 유저 번호
	const tableBody = document.querySelector('tbody');
	const pagination = document.querySelector('.pagination');

  fetchAndRender(1); // 초기 로딩

  function fetchAndRender(page) {
    fetch(settlementUrl + `/seller/${userId}?page=${page}`)
      .then(response => response.json())
      .then(data => {
        renderTable(data.settlementList);
        renderPagination(data.totalPage, page);
      });
  }

  function renderTable(list) {
    tableBody.innerHTML = ''; // 초기화
	if(list){
	    list.forEach(item => {
	      const status = item.paymentAt ? '지급 완료' : '신청 완료';
	      const writeAt = item.writeAt ? item.writeAt.split('T')[0] : '-';
	      const paymentAt = item.paymentAt ? item.paymentAt.split('T')[0] : '-';
	      const bankNameEng = item.bankName;
	      var bankName = "";
		  if(bankNameEng === "KB"){
			bankName = "KB국민은행";
		  }else if(bankNameEng === "SHINHAN"){
			bankName = "신한은행";
		  }else if(bankNameEng === "LOTTE"){
			bankName = "롯데카드";
		  }else if(bankNameEng === "SAMSUNG"){
			bankName = "삼성카드";
		  }else if(bankNameEng === "HYUNDAI"){
			bankName = "현대카드";
		  }else{
			bankName = "기타";
		  }
		  const accountInfo = `${bankName} ${item.accountNum}`;
	      const amount = item.amount.toLocaleString() + ' 원';
	
	      const row = `
	        <tr>
	          <td>${status}</td>
	          <td>${writeAt}</td>
	          <td>${paymentAt}</td>
	          <td>${amount}</td>
	          <td>${accountInfo}</td>
	        </tr>`;
	      tableBody.insertAdjacentHTML('beforeend', row);
	    });
	}
  }

  function renderPagination(totalPages, currentPage) {
    pagination.innerHTML = ''; // 초기화
	if(totalPages > 1){
	    for (let i = 1; i <= totalPages; i++) {
			const btn = document.createElement('button');
			btn.textContent = i;
			btn.className = i === currentPage ? 'active' : '';
			btn.addEventListener('click', () => fetchAndRender(i));
			pagination.appendChild(btn);
	    }
	}else{
		const btn = document.createElement('button');
		btn.textContent = 1;
		btn.className = 'active';
		btn.addEventListener('click', () => fetchAndRender(i));
		pagination.appendChild(btn);
	}
  }
});
