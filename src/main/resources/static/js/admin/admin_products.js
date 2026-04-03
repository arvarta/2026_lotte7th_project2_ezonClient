$(function() {
	// 승인
	$('.approve-btn').click(function() {
		var productId = $(this).data('id');
		if (!confirm('해당 상품을 승인하시겠습니까?')) return;
		$.post('/admin/' + productId + '/approve', function(res) {
			alert('승인 처리되었습니다.');
			location.reload();
		});
	});

	// 거절
	$('.reject-btn').click(function() {
		var productId = $(this).data('id');
		if (!confirm('해당 상품을 거절하시겠습니까?')) return;
		$.post('/admin/' + productId + '/reject', function(res) {
			alert('거절 처리되었습니다.');
			location.reload();
		});
	});

	// 대기전환
	$('.pending-btn').click(function() {
		var productId = $(this).data('id');
		if (!confirm('해당 상품을 승인대기 상태로 변경하시겠습니까?')) return;
		$.post('/admin/' + productId + '/pending', function(res) {
			alert('대기 상태로 변경되었습니다.');
			location.reload();
		});
	});

	// 탭 활성화 처리
	var path = window.location.pathname;
	$('.tab').each(function() {
		if (this.href.indexOf(path) !== -1) {
			$(this).addClass('active');
		}
	});
});
