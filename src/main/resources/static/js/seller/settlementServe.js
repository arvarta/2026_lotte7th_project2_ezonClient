document.addEventListener('DOMContentLoaded', function() {
    const button = document.querySelector('.btn-confirm');

    button.addEventListener('click', function(e) {
        e.preventDefault();

        // 폼 데이터 추출
        const amount = document.getElementById('amount').value;
        const bankName = document.getElementById('bankName').value;
        const accountNum = document.getElementById('accountNum').value;
        const userName = document.getElementById('userName').value;

        // 간단한 유효성 검사
        if(!amount || !bankName || !accountNum || !userName) {
            alert('모든 항목을 입력해 주세요.');
            return;
        }
//		if(amount < 1){
 //           alert('0 이하의 값은 신청할 수 없습니다.');
  //          return;
	//	}

        // 전송 데이터 객체
        const requestData = {
            amount: amount,
            bankName: bankName,
            accountNum: accountNum,
            userName: userName
        };

        // AJAX POST 요청
        fetch(settlementUrl + `/seller/${userId}`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(requestData)
        })
        .then(response => response.json())
        .then(data => {
            if(data.message === "post success") {
                alert('정산 신청이 완료되었습니다.');
				document.querySelectorAll("input").forEach(input => {
					input.value = "";
				});
				chartLoad();
                // location.reload() 또는 location.href = ... 등 처리 가능
            } else {
                alert('정산 신청 실패: ' + (data.message || '알 수 없는 에러'));
            }
        })
        .catch(err => {
            alert('서버 오류: ' + err);
        });
    });
});
