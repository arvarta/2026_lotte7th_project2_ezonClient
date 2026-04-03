document.addEventListener("DOMContentLoaded", function () {
	document.querySelectorAll(".review-write-btn").forEach(button => {
		button.addEventListener("click", function (e) {
			e.preventDefault();
			const productId = this.dataset.productId;
			const orderItemId = this.dataset.orderItemId;
			const image = this.dataset.image;
			const companyName = this.dataset.companyName;
			const productName = this.dataset.productName;

			fetch("/buyer/reviews/register", {
				method: "POST",
				headers: { "Content-Type": "application/x-www-form-urlencoded" },
				body: new URLSearchParams({ productId, orderItemId, image, companyName, productName })
			})
			.then(response => response.text())
			.then(html => {
				document.open();
				document.write(html);
				document.close();
			})
			.catch(err => console.error("리뷰 등록 요청 실패:", err));
		});
	});

	document.querySelectorAll(".edit-btn").forEach(button => {
		button.addEventListener("click", function () {
			const productId = this.dataset.productId;
			const image = this.dataset.image;
			const productImage = this.dataset.productImage;
			const productName = this.dataset.productName;
			const content = this.dataset.content;
			const rating = this.dataset.rating;
			const reviewId = this.dataset.reviewId;

			fetch("/buyer/reviews/update", {
				method: "POST",
				headers: { "Content-Type": "application/x-www-form-urlencoded" },
				body: new URLSearchParams({
					productId, image, productImage, productName, content, rating, reviewId, mode: "edit"
				})
			})
			.then(response => response.text())
			.then(html => {
				document.open();
				document.write(html);
				document.close();
			})
			.catch(err => console.error("리뷰 수정 요청 실패:", err));
		});
	});

	document.querySelectorAll(".delete-btn").forEach(button => {
		button.addEventListener("click", function () {
			const reviewId = this.getAttribute("data-review-id");
			if (!confirm("정말 삭제하시겠습니까?")) return;

			fetch("/buyer/reviews/" + reviewId + "/delete", {
				method: "POST",
				headers: { "Content-Type": "application/x-www-form-urlencoded" },
				body: new URLSearchParams({ _method: "delete" })
			})
			.then(res => {
				if (res.ok) {
					alert("리뷰가 삭제되었습니다.");
					location.reload();
				} else {
					throw new Error("삭제 실패");
				}
			})
			.catch(err => {
				console.error(err);
				alert("오류가 발생했습니다.");
			});
		});
	});
});
