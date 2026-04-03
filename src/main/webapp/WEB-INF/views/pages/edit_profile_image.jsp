<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <link href="${pageContext.request.contextPath}/css/buyer/editProfileImg.css" rel="stylesheet" type="text/css">
    <title>프로필 관리</title>
</head>
<body>

<div class="content-wrapper">
    <h2 class="main-title">회원 정보 관리 - 프로필 관리</h2>

    <div class="profile-section-box">
    <div style="background-color: #ffc; padding: 10px; border: 1px solid #ccc;">
	    <h3>[디버깅 정보]</h3>
	    <p>Profile 객체: <strong>${profile}</strong></p>
	    <p>Profile ID: <strong>${profile.get('id')}</strong></p>
	</div>

<form method="POST" action="<c:url value='/api/profile/users/me/avatar'/>" enctype="multipart/form-data">
    <table class="profile-table">
        <tbody>
            <tr>
                <th>프로필</th>
                <td>
                    <div class="profile-image-area">
                        <c:choose>
                            <c:when test="${profile.has('profileImgPath') and not empty profile.get('profileImgPath').asText()}">
						        <img id="imagePreview" src="${profile.get('profileImgPath').asText()}" alt="프로필 이미지">
						    </c:when>
                            <c:otherwise>
                                <img id="imagePreview" src="<c:url value='/img/img_profile_default.svg'/>" alt="기본 프로필 이미지">
                            </c:otherwise>
                        </c:choose>
                        <div class="email-and-button">
                            <span class="user-email">
                                <c:if test="${profile.has('email')}">${profile.get('email').asText()}</c:if>
                            </span>
                            <label for="profileImageFile" class="upload-btn">사진 등록</label>
                            <input type="file" id="profileImageFile" name="profileImageFile" accept="image/png, image/jpeg, image/gif">
                        </div>
                    </div>
                </td>
            </tr>
        </tbody>
    </table>
    <div class="form-actions">
        <button type="submit" class="save-btn">저장</button>
    </div>
</form>

    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const fileInput = document.getElementById('profileImageFile');
        const imagePreview = document.getElementById('imagePreview');

        if (fileInput) {
            fileInput.addEventListener('change', function(event) {
                const file = event.target.files[0];
                if (file) {
                    const reader = new FileReader();
                    reader.onload = function(e) {
                        imagePreview.src = e.target.result;
                    }
                    reader.readAsDataURL(file);
                }
            });
        }
    });
</script>

</body>
</html>