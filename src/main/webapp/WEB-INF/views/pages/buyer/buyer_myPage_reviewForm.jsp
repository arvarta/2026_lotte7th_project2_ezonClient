<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>리뷰 작성</title>
    <style>
        .form-group { margin-bottom: 10px; }
        .form-group label { display: block; font-weight: bold; }
        .form-group input, .form-group textarea { width: 100%; padding: 8px; }
        .btn-primary { background-color: #007bff; color: white; padding: 8px 16px; border: none; cursor: pointer; }
    </style>
</head>
<body>
    <h2>리뷰 작성</h2>
    <form id="reviewForm">
        <input type="hidden" id="orderItemId" value="${orderItemId}">
        <input type="hidden" id="productId" value="${productId}">

        <div class="form-group">
            <label for="rating">별점 (1~5)</label>
            <input type="number" id="rating" name="rating" min="1" max="5" required>
        </div>

        <div class="form-group">
            <label for="comment">리뷰 내용</label>
            <textarea id="comment" name="comment" rows="5" required></textarea>
        </div>

        <button type="submit" class="btn-primary">저장</button>
    </form>

    <script>
        document.getElementById("reviewForm").addEventListener("submit", function (e) {
            e.preventDefault();

            const data = {
                orderItemId: document.getElementById("orderItemId").value,
                productId: document.getElementById("productId").value,
                rating: document.getElementById("rating").value,
                comment: document.getElementById("comment").value
            };

            fetch("/buyer/review/save", {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify(data)
            }).then(res => {
                if (res.ok) {
                    alert("리뷰가 등록되었습니다.");
                    location.href = "/buyer/orders"; // or review list
                } else {
                    alert("등록 실패");
                }
            });
        });
    </script>
</body>
</html>
