document.addEventListener("DOMContentLoaded", function() {
    // FAQ 펼치기/접기
    document.querySelectorAll('.faq-item').forEach(function(item) {
        item.querySelector('.faq-question-row').addEventListener('click', function(e) {
            // 수정/삭제 버튼 클릭 시에는 열기/닫기 안함
            if (e.target.classList.contains('btn-faq-edit') || e.target.classList.contains('btn-faq-delete')) return;
            if (item.classList.contains('open')) {
                item.classList.remove('open');
            } else {
                document.querySelectorAll('.faq-item.open').forEach(opened => opened.classList.remove('open'));
                item.classList.add('open');
            }
        });
    });

    // FAQ 등록/수정 모달
    const writeBtn = document.getElementById('btnFaqWrite');
    const modal = document.getElementById('faqWriteModal');
    const closeBtn = document.getElementById('faqModalCloseBtn');
    const cancelBtn = document.getElementById('faqModalCancelBtn');
    const modalTitle = document.getElementById('faqModalTitle');
    const faqWriteForm = document.getElementById('faqWriteForm');

    let editFaqId = null;

    if (writeBtn && modal) {
        writeBtn.addEventListener('click', function() {
            modalTitle.textContent = "FAQ 등록";
            faqWriteForm.reset();
            editFaqId = null;
            modal.style.display = 'block';
        });
    }
    if (closeBtn && modal) closeBtn.addEventListener('click', () => modal.style.display = 'none');
    if (cancelBtn && modal) cancelBtn.addEventListener('click', () => modal.style.display = 'none');

    // 수정 버튼 (모달 열고 값 채우기)
    document.querySelectorAll('.btn-faq-edit').forEach(btn => {
        btn.addEventListener('click', function(e) {
            e.stopPropagation();
            const id = btn.dataset.id;
            const title = btn.dataset.title;
            const content = btn.dataset.content;
            faqWriteForm.faqTitle.value = title;
            faqWriteForm.faqContent.value = content;
            modalTitle.textContent = "FAQ 수정";
            editFaqId = id;
            modal.style.display = 'block';
        });
    });

    // 삭제 버튼
    document.querySelectorAll('.btn-faq-delete').forEach(btn => {
        btn.addEventListener('click', async function(e) {
            e.stopPropagation();
            if (!confirm("정말 삭제하시겠습니까?")) return;
            const id = btn.dataset.id;
            const res = await fetch(`http://localhost:8080/api/customer/faq/${id}`, {
                method: 'DELETE',
                headers: {
                    'user_id': '11',
                    'role': 'admin'
                }
            });
            if (res.ok) {
                alert('삭제 완료');
                location.reload();
            } else {
                alert('삭제 실패');
            }
        });
    });

    // 등록/수정 submit
    if (faqWriteForm) {
        faqWriteForm.addEventListener('submit', async function(e) {
            e.preventDefault();
            const data = {
                faqTitle: this.faqTitle.value,
                faqContent: this.faqContent.value,
                status: true
            };
            let url = 'http://localhost:8080/api/customer/faq';
            let method = 'POST';
            if (editFaqId) {
                url += `/${editFaqId}`;
                method = 'PUT';
            }
            const res = await fetch(url, {
                method,
                headers: {
                    'Content-Type': 'application/json',
                    'user_id': '11',
                    'role': 'admin'
                },
                body: JSON.stringify(data)
            });
            if (res.ok) {
                alert(editFaqId ? 'FAQ 수정 완료' : 'FAQ 등록 완료');
                modal.style.display = 'none';
                location.reload();
            } else {
                alert(editFaqId ? 'FAQ 수정 실패' : 'FAQ 등록 실패');
            }
        });
    }
});
