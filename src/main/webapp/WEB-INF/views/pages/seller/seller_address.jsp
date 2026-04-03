<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>주소지 관리</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/seller/sellerAddress.css">
    <script src="https://t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
</head>
<body>	
	<div class="tit_wrap">
		<h2>주소지 관리</h2>
		<button class="btn btn-primary" onclick="openAddModal()">주소지 등록</button>
	</div>
	<table class="address-table">
		 <colgroup>
	        <col style="width: 180px;">
	        <col style="width: 100px">
	        <col style="width: 160px">
	        <col>
	        <col style="width: 260px">
	        <col style="width: 130px">
	    </colgroup>
	    <thead>
		    <tr>
		        <th>주소지명</th>
		        <th>담당자</th0>
		        <th>연락처</th>
		        <th>주소</th>
		        <th>요청사항</th>
		        <th>관리</th>
		    </tr>
	    </thead>
	    <tbody id="addressTableBody">
		    <c:choose>
		        <c:when test="${empty addressList}">
		            <tr>
		                <td colspan="6" style="text-align: center; padding: 20px;">등록된 주소지가 없습니다.</td>
		            </tr>
		        </c:when>
		        <c:otherwise>
		            <c:forEach var="item" items="${addressList}">
		                <tr>
		                    <td>${item.shippingName}</td>
		                    <td>${item.managerName}</td>
		                    <td>${item.managerTel}</td>
		                    <td>${item.shippingAddr1} ${item.shippingAddr2}</td>
		                    <td>${item.shippingReq}</td>
		                    <td>
		                        <button
		                            onclick="openEditModal(this)"
		                            data-id="${item.sellerAddressId}"
		                            data-name="${item.shippingName}"
		                            data-manager="${item.managerName}"
		                            data-tel="${item.managerTel}"
		                            data-addr1="${item.shippingAddr1}"
		                            data-addr2="${item.shippingAddr2}"
		                            data-zipcode="${item.shippingZipcode}"
		                            data-req="${item.shippingReq}" class="btn btn-secondary">수정</button>
		
		                        <button onclick="openDeleteModal(${item.sellerAddressId})" class="btn btn-grey">삭제</button>
		                    </td>
		                </tr>
		            </c:forEach>
		        </c:otherwise>
		    </c:choose>
		</tbody>
	</table>
	
	<!-- 페이지네이션 -->
	<c:if test="${not empty addressList}">
	    <div class="pagination">
	        <c:if test="${pageNum > 0}">
	            <button onclick="goToPage(${pageNum - 1})" class="page-btn">&lsaquo;</button>
	        </c:if>
	
	        <c:forEach var="i" begin="0" end="${totalPages - 1}">
	            <button
	                onclick="goToPage(${i})"
	                class="page-btn ${i == pageNum ? 'active' : ''}">
	                ${i + 1}
	            </button>
	        </c:forEach>
	
	        <c:if test="${!last}">
	            <button onclick="goToPage(${pageNum + 1})" class="page-btn">&rsaquo;</button>
	        </c:if>
	    </div>
	</c:if>
		
	<!-- 주소지 모달 -->
	<div id="addressModal" class="modal">
	    <div class="modal-content">
	        <div class="modal-header" id="modalTitle">주소지 등록</div>
	        <form id="addressForm">
	            <input type="hidden" id="sellerAddressId">
	            <div class="form-group">
	                <label>주소지명</label>
	                <input type="text" id="shippingName" name="shippingName" placeholder="주소지명" required>
	            </div>
	            <div class="form-group">
	                <label>담당자명</label>
	                <input type="text" id="managerName" name="managerName" placeholder="담당자명" required>
	            </div>
	            <div class="form-group">
	                <label>연락처</label>
	                <input type="text" id="managerTel" name="managerTel" placeholder="연락처" required>
	            </div>
	            <div class="form-group">
				    <label>주소</label>
				    <div class="flex-wrap">
					    <input type="text" class="disabled" id="shippingZipcode" name="shippingZipcode" placeholder="우편번호" readonly required>
					    <button type="button" onclick="execDaumPostcode()" class="btn btn-primary">우편번호 찾기</button>
				    </div>
				    <input type="text" class="disabled" id="shippingAddr1" name="shippingAddr1" placeholder="기본 주소" readonly required>
				    <input type="text" id="shippingAddr2" name="shippingAddr2" placeholder="상세 주소 및 건물명" required>
				</div>
	            <div class="form-group">
				    <label>요청사항</label>
				    <select id="shippingReq" name="shippingReq" class="form-control">
				        <option value="배송 전 연락 부탁드립니다.">배송 전 연락 부탁드립니다.</option>
				        <option value="파손 주의 부탁드립니다.">파손 주의 부탁드립니다.</option>
				        <option value="반품 시 꼭 지정 반품지로 보내주세요.">반품 시 꼭 지정 반품지로 보내주세요.</option>
				        <option value="출고 전 제품 상태 확인 바랍니다.">출고 전 제품 상태 확인 바랍니다.</option>
				    </select>
				</div>
	            <div class="modal-footer">
	                <button type="button" class="btn btn-grey" onclick="closeModal()">취소</button>
	                <button type="submit" class="btn btn-primary">저장</button>
	            </div>
	        </form>
	    </div>
	</div>
	
	<!-- 삭제 확인 모달 -->
	<div id="deleteModal" class="modal">
	    <div class="modal-content">
	        <p>정말 삭제하시겠습니까?</p>
	        <div class="modal-footer">
	            <button onclick="closeDeleteModal()" class="btn btn-grey">취소</button>
	            <button onclick="confirmDelete()" class="btn btn-primary">삭제</button>
	        </div>
	    </div>
	</div>
	
	<script>
	    let deleteTargetId = null;
	
	    // 주소지 등록 모달 열기
	    function openAddModal() {
	        document.getElementById("modalTitle").innerText = "주소지 등록";
	        document.getElementById("addressForm").reset();
	        document.getElementById("sellerAddressId").value = "";
	        document.getElementById("addressModal").style.display = "flex";
	    }
	
	    // 주소지 수정 모달 열기
	    function openEditModal(button) {
	        document.getElementById("modalTitle").innerText = "주소지 수정";
	        document.getElementById("sellerAddressId").value = button.dataset.id;
	        document.getElementById("shippingName").value = button.dataset.name;
	        document.getElementById("managerName").value = button.dataset.manager;
	        document.getElementById("managerTel").value = button.dataset.tel;
	        document.getElementById("shippingAddr1").value = button.dataset.addr1;
	        document.getElementById("shippingAddr2").value = button.dataset.addr2;
	        document.getElementById("shippingZipcode").value = button.dataset.zipcode;
	        document.getElementById("shippingReq").value = button.dataset.req;
	        document.getElementById("addressModal").style.display = "flex";
	    }
	
	    // 모달 닫기
	    function closeModal() {
	        document.getElementById("addressModal").style.display = "none";
	    }
	
	    // 삭제 확인 모달 열기
	    function openDeleteModal(id) {
	        deleteTargetId = id;
	        document.getElementById("deleteModal").style.display = "flex";
	    }
	
	    // 삭제 모달 닫기
	    function closeDeleteModal() {
	        deleteTargetId = null;
	        document.getElementById("deleteModal").style.display = "none";
	    }
	
	    // 삭제 실행
	    function confirmDelete() {
	        if (!deleteTargetId) return;
	        fetch("http://localhost:10500/api/delivery/seller/" + deleteTargetId, {
	            method: "DELETE"
	        }).then(() => {
	            closeDeleteModal();
	            location.reload();
	        });
	    }
	
	    // 저장 버튼 이벤트 등록 (등록 또는 수정)
	    document.getElementById("addressForm").addEventListener("submit", function (e) {
	        e.preventDefault();
	
	        const id = document.getElementById("sellerAddressId").value;
	        const url = id
	            ? "http://localhost:10500/api/delivery/seller/" + id // 수정
	            : "http://localhost:10500/api/delivery/seller";     // 등록
	        const method = id ? "PUT" : "POST";
	
	        const data = {
	            userId: userId, // TODO: 로그인 사용자 ID로 교체
	            shippingName: document.getElementById("shippingName").value,
	            managerName: document.getElementById("managerName").value,
	            managerTel: document.getElementById("managerTel").value,
	            shippingAddr1: document.getElementById("shippingAddr1").value,
	            shippingAddr2: document.getElementById("shippingAddr2").value,
	            shippingZipcode: document.getElementById("shippingZipcode").value,
	            shippingReq: document.getElementById("shippingReq").value
	        };
	
	        fetch(url, {
	            method: method,
	            headers: { "Content-Type": "application/json" },
	            body: JSON.stringify(data)
	        }).then(res => {
	            if (res.ok) {
	                closeModal();
	                location.reload(); // 또는 테이블만 갱신
	            } else {
	                alert("저장에 실패했습니다.");
	            }
	        });
	    });
	    
	    function execDaumPostcode() {
	        new daum.Postcode({
	            oncomplete: function(data) {
	                let fullAddr = ''; // 최종 주소 변수
	                let extraAddr = ''; // 참고 항목

	                if (data.userSelectedType === 'R') {
	                    fullAddr = data.roadAddress;
	                } else {
	                    fullAddr = data.jibunAddress;
	                }

	                // 참고항목 조합
	                if (data.userSelectedType === 'R') {
	                    if (data.bname !== '' && /[동|로|가]$/g.test(data.bname)) {
	                        extraAddr += data.bname;
	                    }
	                    if (data.buildingName !== '' && data.apartment === 'Y') {
	                        extraAddr += (extraAddr !== '' ? ', ' + data.buildingName : data.buildingName);
	                    }
	                    if (extraAddr !== '') {
	                        fullAddr += ' (' + extraAddr + ')';
	                    }
	                }

	                // 입력 필드에 반영
	                document.getElementById("shippingZipcode").value = data.zonecode;
	                document.getElementById("shippingAddr1").value = fullAddr;
	                document.getElementById("shippingAddr2").focus();
	            }
	        }).open();
	    }
	    
	    function goToPage(pageNum) {
	        location.href = "?pageNum=" + pageNum; // 또는 서버 쪽에서 처리하는 URL로 수정
	    }
	</script>

</body>
</html>