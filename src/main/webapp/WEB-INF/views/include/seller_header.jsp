<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="ko">
<head>
	<title>Ezon</title>
	<script>
		var userId = "${userId}";
		var lsId = Number(localStorage.getItem("userId"));
		// 로컬스토리지에 저장
		if (userId && userId !== lsId) {
		    localStorage.setItem("userId", userId.toString());
		}else if(lsId){
			userId = lsId;
		}
	</script>
</head>
<body>
	<!-- 판매자 헤더-->
	<div class="gnbBox">
		<ul id="gnb" class="gnb">
			<li>
				<a href="/buyer" class="line_type">
					롯데온 바로가기
				</a>
			</li>
			<li>
				<a href="/seller/system?userId=${userId}" class="line_type">
					1:1 문의
				</a>
			</li>
			<li>
				<a href="/api/auth/logout" class="line_type">
					로그아웃
				</a>
			</li>
		</ul>
	</div>
	<!-- // 판매자 헤더-->
</body>
</html>