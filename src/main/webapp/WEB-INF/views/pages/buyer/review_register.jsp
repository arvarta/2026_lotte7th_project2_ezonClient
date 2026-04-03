<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<style>
    .review-form {
        max-width: 600px;
        margin: 40px auto;
        padding: 24px;
        border: 1px solid #ccc;
        border-radius: 10px;
        font-family: Arial, sans-serif;
    }
    .review-form img {
        width: 120px;
        height: 120px;
        object-fit: cover;
        border-radius: 8px;
        border: 1px solid #ddd;
    }
    .product-info {
        margin-top: 16px;
    }
    .product-info div {
        margin-bottom: 6px;
    }
    .rating {
        margin: 16px 0;
    }
    .rating label {
        margin-right: 10px;
    }
    .review-content {
        margin-bottom: 20px;
    }
    textarea {
        width: 100%;
        height: 100px;
        padding: 10px;
        font-size: 14px;
        border: 1px solid #ccc;
        border-radius: 6px;
        resize: vertical;
    }
    .submit-btn {
        background-color: #333;
        color: white;
        border: none;
        padding: 10px 24px;
        font-size: 15px;
        border-radius: 6px;
        cursor: pointer;
    }
    .rating {
	  direction: rtl; /* 오른쪽부터 별 배치 */
	  unicode-bidi: bidi-override;
	  text-align: left;
	  display: inline-block;
	}
	
	.rating input[type="radio"] {
	  display: none;
	}
	
	.rating label {
	  font-size: 32px;
	  color: #ccc;
	  cursor: pointer;
	  transition: color 0.2s;
	}
	
	.rating input[type="radio"]:checked ~ label,
	.rating label:hover,
	.rating label:hover ~ label {
	  color: #f5c518; /* 노란 별 */
	}
	.review-image {
	    margin-bottom: 20px;
	    font-size: 14px;
	}
	.review-image input[type="file"] {
	    margin-top: 8px;
	}
</style>
<div class="review-form">
    <h2>리뷰 작성</h2>

    <div>
        <img src="${item.image}" alt="상품 이미지" />
    </div>

    <div class="product-info">
        <div>${item.companyName}</div>
        <div>${item.productName}</div>
    </div>
    <form action="/buyer/reviews/save" method="post">
        <input type="hidden" name="product_id" value="${item.productId}" />
        <input type="hidden" name="order_item_id" value="${item.orderItemId}" />
		<div class="rating">
		  <input type="radio" id="star5" name="rating" value="5"><label for="star5">★</label>
		  <input type="radio" id="star4" name="rating" value="4"><label for="star4">★</label>
		  <input type="radio" id="star3" name="rating" value="3"><label for="star3">★</label>
		  <input type="radio" id="star2" name="rating" value="2"><label for="star2">★</label>
		  <input type="radio" id="star1" name="rating" value="1"><label for="star1">★</label>
		</div>

        <div class="review-content">
            <textarea name="content" placeholder="리뷰를 작성해주세요" required></textarea>
        </div>
        <!-- 이미지첨부 -->
        <div class="review-image">
		    <label for="image">이미지 첨부 (1장):</label><br/>
		    <input type="file" id="image" name="image" accept="image/*" />
		</div>

        <button type="submit" class="submit-btn">등록</button>
    </form>
</div>

<c:if test="${not empty msg}">
    <script>
        alert("${msg}");
    </script>
</c:if>

