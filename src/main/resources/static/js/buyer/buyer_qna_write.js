$("#systemQnaForm").on("submit", function(e) {
    e.preventDefault(); // 폼 전송 막고
    var type = $("#qna-type").val();
    var content = $("#qna-content").val();

    // 유효성 체크(선택사항)
    if (!type) {
        alert("문의유형을 선택하세요.");
        return false;
    }
    if (!content.trim()) {
        alert("문의내용을 입력하세요.");
        return false;
    }

    $.ajax({
        type: "POST",
        url: "/buyer/oneToOnes/system",
        contentType: "application/json",
        data: JSON.stringify({
            userId: userId,
            type: type,
            content: content
        }),
        success: function(res) {
            if (res === "ok") {
                // 성공 시 마이페이지 이동
                window.location.href = "/buyer/myPage/qna?userId=" + userId;
            } else {
                alert("문의 등록 실패: " + res);
            }
        },
        error: function(xhr) {
            alert("오류 발생: " + xhr.responseText);
        }
    });
});
