
document.addEventListener("DOMContentLoaded", function () {
	const paidOrReadyCount = document.querySelector(".paidOrReady");
	const shippedCount = document.querySelector(".shipped");
	const deliveredCount = document.querySelector(".delivered");
	fetch(orderUrl +"/users/count?userId="+userId)
	.then(res => res.json())
	.then(data => {
		if(data){
			paidOrReadyCount.textContent = data.paidOrReadyCount;
			shippedCount.textContent = data.shippedCount;
			deliveredCount.textContent = data.deliveredCount;
		}else{
			alert("No data");
		}
	});
	
	const wishlistItems = document.querySelector(".wishlist-items");
	fetch(wishUrl+`/products?userId=${userId}`)
	.then(res => res.json())
	.then(list => {
		list.forEach((item, i) => {
	       var id = item.sellerUserId ?? item.seller_user_id ?? '';
	       var seller = sellersInfo[i] || {};
	       // ⬇️ 판매자명 클릭 시 상세페이지 이동(예: /buyer/sellerDetail?sellerUserId=ID)
	       wishlistItems += `
	       <tr>
	           <td><input type="checkbox" class="wish-checkbox row-check-seller" data-seller-id="${id}"/></td>
	           <td>
	               <img class="wish-thumb" src="${seller.profile_img || ''}" alt="프로필">
	           </td>
	           <td>
	               <span class="wish-name" style="cursor:pointer;" onclick="location.href='/buyer/sellerInfo?sellerUserId=${id}'">
	                   ${seller.company_name || seller.name || '(미등록)'}
	               </span>
	           </td>
	           <td>
	               <button type="button" class="cart-remove-btn wish-del-btn" data-seller-id="${id}">&times;</button>
	           </td>
	       </tr>
	       `;
	   });
	});
});