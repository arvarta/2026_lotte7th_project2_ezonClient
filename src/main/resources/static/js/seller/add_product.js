document.addEventListener("DOMContentLoaded", function() {
    // 여러 이미지 미리보기로 수정
    window.previewImg = function(input) {
        const container = document.getElementById('image-preview-container'); // JSP에 만든 div

        container.innerHTML = "";

        if (input.files && input.files.length > 0) {
            Array.from(input.files).forEach((file) => {
                if (file.type.startsWith("image/")) {
                    const reader = new FileReader();

                    reader.onload = function(ev) {
                        const img = document.createElement('img');
                        img.src = ev.target.result;

                        img.style.width = "100px";
                        img.style.height = "100px";
                        img.style.objectFit = "cover";
                        img.style.borderRadius = "5px";
                        img.style.border = "1px solid #ddd";

                        container.appendChild(img);
                    };
                    reader.readAsDataURL(file);
                }
            });
        }
    };

    // 주소지 모달 열기
    window.openAddressModal = function() {
        const userId = 10; // 로그인 연동 필요 시 변경
        fetch("/api/delivery/seller/all?userId=" + userId)
            .then(res => res.json())
            .then(list => {
                const table = document.getElementById('addressTable');
                table.innerHTML = '';
                if (!list || list.length === 0) {
                    table.innerHTML = '<tr><td colspan="6">등록된 주소지가 없습니다.</td></tr>';
                    document.getElementById('addressModal').style.display = 'block';
                    return;
                }
                list.forEach(addr => {
                    const tr = document.createElement('tr');
                    tr.innerHTML = `
            <td>${addr.shippingName}</td>
            <td>${addr.shippingAddr1} ${addr.shippingAddr2}</td>
            <td>${addr.managerName}</td>
            <td>${addr.managerTel}</td>
            <td>${addr.shippingZipcode}</td>
            <td>
              <button type="button" onclick="selectAddress('${addr.sellerAddressId}', '${addr.shippingName}')">선택</button>
            </td>
          `;
                    table.appendChild(tr);
                });
                document.getElementById('addressModal').style.display = 'block';
            }).catch(() => {
                alert("주소지 조회 실패");
            });
    };

    window.closeAddressModal = function() {
        document.getElementById('addressModal').style.display = 'none';
    };

    window.selectAddress = function(id, name) {
        // 아래 id값은 jsp input/select name 속성 확인해서 맞게 수정
        const addrSelect = document.querySelector('select[name="sellerAddressId"]');
        if (addrSelect) {
            addrSelect.value = id;
        }
        // 만약 텍스트로도 보여주고 싶으면 아래도 사용
        const addrNameInput = document.getElementById('sellerAddressName');
        if (addrNameInput) {
            addrNameInput.value = name;
        }
        closeAddressModal();
    };

    // Summernote + 이미지 업로드 AJAX 핸들러
    $('#summernote').summernote({
        height: 240,
        minHeight: 140,
        maxHeight: 500,
        lang: 'ko-KR',
        placeholder: '상품 상세설명을 입력하세요. (이미지/글/표/링크 삽입 가능)',
        toolbar: [
            ['style', ['bold', 'italic', 'underline', 'clear']],
            ['font', ['strikethrough', 'color']],
            ['para', ['ul', 'ol', 'paragraph']],
            ['insert', ['picture', 'link', 'video', 'table']],
            ['view', ['fullscreen', 'codeview', 'help']]
        ],
        callbacks: {
            onImageUpload: function(files) {
                // 여러개 동시 업로드 가능
                for (let i = 0;i < files.length;i++) {
                    uploadSummernoteImage(files[i], this);
                }
            }
        }
    });

    $('form').on('submit', function() {
        const code = $('#summernote').summernote('code');
        $('textarea[name="description"]').val(code);
    });

    // summernote 이미지 업로드 ajax
    function uploadSummernoteImage(file, editor) {
        const data = new FormData();
        data.append("file", file);
        $.ajax({
            url: '/seller/summernote/image',
            type: 'POST',
            data: data,
            processData: false,
            contentType: false,
            success: function(imgUrl) {
                $(editor).summernote('insertImage', imgUrl);
            },
            error: function(e) {
                alert("이미지 업로드 실패");
            }
        });
    }
});