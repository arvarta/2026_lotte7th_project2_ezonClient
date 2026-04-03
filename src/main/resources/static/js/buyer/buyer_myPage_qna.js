let editingQnaId = null;
let editingQnaType = null;
let deleteTargetId = null;

// 상세 펼침/접기
// 한 번에 하나만 열림
$(document).on("click", ".qna-toggle-detail", function () {
    var $item = $(this).closest(".qna-item");
    var $detail = $item.find(".qna-detail");

    if ($item.hasClass("open")) {
        // 이미 열려있으면 닫기
        $item.removeClass("open");
        $detail.css("display", "none");
    } else {
        // 다른 아이템 모두 닫기
        $(".qna-item.open").removeClass("open").find(".qna-detail").css("display", "none");
        // 현재 것만 열기
        $item.addClass("open");
        $detail.css("display", "block");
    }
});

// 수정 버튼 클릭
$(document).on("click", ".qna-edit", function(e){
    e.preventDefault();
    editingQnaId = $(this).data("qna-id");
    editingQnaType = $(this).data("type") || "SYSTEM"; // 타입 꼭 가져오기!
    $("#qna-edit-content").val($(this).data("content"));
    $("#qna-edit-modal").fadeIn(100);
});

// 모달 내용 클릭 시 닫힘 방지 (stopPropagation)
$(document).on("click", "#qna-edit-modal .modal-content", function(e){
    e.stopPropagation();
});

// 모달 배경 클릭 시 닫기
$(document).on("click", "#qna-edit-modal .modal-bg", function(e){
    e.preventDefault();
    $("#qna-edit-modal").fadeOut(100);
    editingQnaId = null;
    editingQnaType = null;
});

// 취소 버튼 클릭 시 닫기
$(document).on("click", "#qna-edit-cancel", function(e){
    e.preventDefault();
    $("#qna-edit-modal").fadeOut(100);
    editingQnaId = null;
    editingQnaType = null;
});

// 저장(수정) 버튼 클릭 시
$(document).on("click", "#qna-edit-confirm", function(e){
    e.preventDefault();
    const newContent = $("#qna-edit-content").val();
    const type = editingQnaType || "SYSTEM";
    if(!newContent.trim()) {
        alert("내용을 입력하세요.");
        return;
    }
    const userId = $("#userId").val() || 10;
    $.ajax({
        url: "http://localhost:8080/api/oneToOnes/" + editingQnaId + "?userId=" + userId,
        method: "PUT",
        contentType: "application/json",
        data: JSON.stringify({ type: type, content: newContent }),
        success: function(){ location.reload(); },
        error: function(){ alert("수정에 실패했습니다."); }
    });
});

// 삭제 버튼 클릭 시
$(document).on("click", ".qna-delete", function(e){
    e.preventDefault();
    deleteTargetId = $(this).data("qna-id");
    $("#qna-delete-modal").fadeIn(100);
});

// 삭제 모달 내용부 클릭 시 닫힘 방지
$(document).on("click", "#qna-delete-modal .modal-content", function(e){
    e.stopPropagation();
});

// 삭제 모달 배경 클릭 시 닫기
$(document).on("click", "#qna-delete-modal .modal-bg", function(e){
    e.preventDefault();
    $("#qna-delete-modal").fadeOut(100);
    deleteTargetId = null;
});

// 삭제 취소 버튼 클릭 시 닫기
$(document).on("click", "#qna-delete-cancel", function(e){
    e.preventDefault();
    $("#qna-delete-modal").fadeOut(100);
    deleteTargetId = null;
});

// 삭제 확인 버튼 클릭 시
$(document).on("click", "#qna-delete-confirm", function(e){
    e.preventDefault();
    const userId = $("#userId").val() || 10;
    if(deleteTargetId){
        $.ajax({
            url: "http://localhost:8080/api/oneToOnes/" + deleteTargetId + "?userId=" + userId,
            method: "DELETE",
            success: function(){ location.reload(); },
            error: function(){ alert("삭제에 실패했습니다."); }
        });
    }
    $("#qna-delete-modal").fadeOut(100);
});
