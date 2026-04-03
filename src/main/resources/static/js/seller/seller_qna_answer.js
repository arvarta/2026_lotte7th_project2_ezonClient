// 답변 등록
function submitAnswer(qnaId, sellerId) {
    sellerId = sellerId || 9; // 임시 sellerId
    const answerContent = document.getElementById(`answerContent_${qnaId}`).value.trim();
    if (!answerContent) {
        alert("답변 내용을 입력해주세요.");
        return;
    }
    $.ajax({
        url: `/seller/${qnaId}/answer`,
        method: "POST",
        data: { sellerId, answerContent },
        success: function(res) {
            alert("답변이 등록되었습니다."); location.reload();
        },
        error: function(xhr) { alert("답변 등록에 실패했습니다."); }
    });
}

// 답변 수정(수정모드 UI)
function editAnswer(qnaId, answer) {
    $(`#answerDiv_${qnaId}`).hide();
    $(`#editAnswerDiv_${qnaId}`).show();
    $(`#editAnswerContent_${qnaId}`).val(answer);
}
function cancelEdit(qnaId) {
    $(`#editAnswerDiv_${qnaId}`).hide();
    $(`#answerDiv_${qnaId}`).show();
}

// 답변 저장
function updateAnswer(qnaId, sellerId) {
    sellerId = sellerId || 9;
    const answerContent = document.getElementById(`editAnswerContent_${qnaId}`).value.trim();
    if (!answerContent) {
        alert("답변 내용을 입력해주세요."); return;
    }
    $.ajax({
        url: `/seller/${qnaId}/answer`,
        method: "PUT",
        data: { sellerId, answerContent },
        success: function(res) {
            alert("답변이 수정되었습니다."); location.reload();
        },
        error: function(xhr) { alert("답변 수정에 실패했습니다."); }
    });
}

// 답변 삭제
function deleteAnswer(qnaId, sellerId) {
    sellerId = sellerId || 9;
    if (!confirm("정말 답변을 삭제하시겠습니까?")) return;
    $.ajax({
        url: `/seller/${qnaId}/answer`,
        method: "DELETE",
        data: { sellerId },
        success: function(res) {
            alert("답변이 삭제되었습니다."); location.reload();
        },
        error: function(xhr) { alert("답변 삭제에 실패했습니다."); }
    });
}
