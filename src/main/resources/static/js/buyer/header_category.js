// header_category.js
function doHeaderSearch() {
	var kw = document.getElementById('headerSearchId').value.trim();
	if (kw.length > 0) {
		// 검색 결과 페이지로 이동
		window.location.href = '/buyer/products?keyword=' + encodeURIComponent(kw);
	}
}

document.addEventListener("DOMContentLoaded", function() {
	const menuItems = document.querySelectorAll(".menuInner > li");

	menuItems.forEach(function(item) {
		const depth2 = item.querySelector(".depth2");

		item.addEventListener("mouseenter", function() {
			if (depth2) {
				depth2.style.display = "block";
			}
		});

		item.addEventListener("mouseleave", function() {
			if (depth2) {
				depth2.style.display = "none";
			}
		});
	});

	//added
	document.getElementById('headerSearchId').addEventListener('keydown', function(e) {
		if (e.key === 'Enter') {
			e.preventDefault(); // form 있을 때만 필요, 여기선 사실상 영향 없음
			doHeaderSearch();
		}
	});
});