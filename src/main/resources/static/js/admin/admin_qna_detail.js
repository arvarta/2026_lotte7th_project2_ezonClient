$(function() {
	var userRole = "ADMIN";
	// 답변 등록
	console.log(userRole);
	$('#answerForm').on('submit', function(e) {
		e.preventDefault();
		var answerContent = $('#answerTextarea').val().trim();
		if (!answerContent) {
			$('#answerError').text('답변 내용을 입력하세요.');
			return;
		}
		var qnaId = location.pathname.split('/').pop();
		$.ajax({
			url: '/admin/qna/' + qnaId + '/answer',
			method: 'POST',
			contentType: 'application/json',
			data: JSON.stringify({ 
				answerContent: answerContent,
				userRole: userRole
			}),
			success: function() {
				location.reload();
			},
			error: function(xhr) {
				$('#answerError').text(xhr.responseText || '오류 발생');
			}
		});
	});

	//var answerContent = document.getElementById("editAnswerTextarea");
	// 답변 수정 폼 토글
	$('.btn-edit-answer').on('click', function() {
		$('.answer-content').hide();
		$('.btn-edit-answer').hide();
		$('#editAnswerForm').show();
	});

	// 답변 수정 취소
	$('.btn-cancel-edit').on('click', function() {
		$('#editAnswerForm').hide();
		$('.answer-content').show();
		$('.btn-edit-answer').show();
		$('#answerError').text('');
	});

	// 답변 수정 저장
	$('.btn-save-edit').on('click', function() {
		var answerContent = $('#editAnswerTextarea').val().trim();
		var qnaId = location.pathname.split('/').pop();
		if (!answerContent) {
			$('#answerError').text('답변 내용을 입력하세요.');
			return;
		}
		$.ajax({
			url: '/admin/qna/' + qnaId + '/answer/update',
			method: 'POST',
			contentType: 'application/json',
			data: JSON.stringify({ 
				answerContent: answerContent,
				userRole: userRole 
			}),
			success: function() { location.reload(); },
			error: function(xhr) { $('#answerError').text(xhr.responseText || '오류 발생'); }
		});
	});
});
