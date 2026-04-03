document.addEventListener("DOMContentLoaded", function () {
    const btnOpen = document.getElementById("btnNoticeWrite");
    const modal = document.getElementById("noticeWriteModal");
    const closeBtn = document.getElementById("noticeModalCloseBtn");
    const cancelBtn = document.getElementById("noticeModalCancelBtn");
    const form = document.getElementById("noticeWriteForm");
    const titleField = form.querySelector("input[name='title']");
    const contentField = form.querySelector("textarea[name='content']");
    const attachField = form.querySelector("input[name='attachment']");
    const idField = form.querySelector("input[name='noticeId']");

    // 모달 열기
    const openModal = (isEdit = false, data = {}) => {
        form.reset();
        if (isEdit) {
            document.getElementById("noticeModalTitle").innerText = "공지사항 수정";
            titleField.value = data.title || "";
            contentField.value = data.content || "";
            attachField.value = data.attachment || "";
            idField.value = data.id;
        } else {
            document.getElementById("noticeModalTitle").innerText = "공지사항 등록";
        }
        modal.style.display = "block";
    };

    // 모달 닫기
    const closeModal = () => modal.style.display = "none";

    btnOpen.addEventListener("click", () => openModal());
    closeBtn.addEventListener("click", closeModal);
    cancelBtn.addEventListener("click", closeModal);

    // 공지 클릭 시 toggle
    document.querySelectorAll(".notice-link").forEach(link => {
        link.addEventListener("click", () => {
            const item = link.closest(".notice-item");
            const content = item.querySelector(".notice-content");
            const isOpen = item.classList.contains("open");

            document.querySelectorAll(".notice-item.open").forEach(i => {
                i.classList.remove("open");
                i.querySelector(".notice-content").style.display = "none";
            });

            if (!isOpen) {
                item.classList.add("open");
                content.style.display = "block";
            }
        });
    });

    // 수정 버튼 클릭 시
    document.querySelectorAll(".btn-notice-edit").forEach(btn => {
        btn.addEventListener("click", () => {
            const data = {
                id: btn.dataset.id,
                title: btn.dataset.title,
                content: btn.dataset.content,
                attachment: btn.dataset.attachment
            };
            openModal(true, data);
        });
    });

    // 삭제 버튼 클릭 시
    document.querySelectorAll(".btn-notice-delete").forEach(btn => {
        btn.addEventListener("click", () => {
            if (confirm("정말 삭제하시겠습니까?")) {
                fetch(`http://localhost:8080/api/customer/notice/${btn.dataset.id}`, {
                    method: "DELETE"
                }).then(res => {
                    if (res.ok) location.reload();
                    else alert("삭제 실패");
                });
            }
        });
    });

    // 등록/수정 submit
    form.addEventListener("submit", () => {
        const payload = {
            title: titleField.value,
            content: contentField.value,
            attachment: attachField.value,
            type: "ADMIN",
            userId: userId
        };
		console.log(payload);
        const noticeId = idField.value;
        const method = noticeId ? "PUT" : "POST";
        const url = noticeId
            ? `http://localhost:8080/api/customer/notice/${noticeId}`
            : `http://localhost:8080/api/customer/notice`;

        fetch(url, {
            method: method,
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify(payload)
        }).then(res => {
            if (res.ok) location.reload();
            else alert("저장 실패");
        });
    });
});
