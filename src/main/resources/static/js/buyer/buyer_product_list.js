document.addEventListener('DOMContentLoaded', function () {
    const form = document.getElementById('searchForm');
    if (form) {
        form.addEventListener('submit', function (e) {
            const minPrice = form.minPrice.value;
            const maxPrice = form.maxPrice.value;
            if (minPrice && maxPrice && parseInt(minPrice) > parseInt(maxPrice)) {
                alert("최소가격은 최대가격 이하로 입력하세요.");
                form.minPrice.focus();
                e.preventDefault();
            }
        });
    }
});