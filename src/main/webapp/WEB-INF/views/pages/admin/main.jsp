<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<link href="${pageContext.request.contextPath}/css/admin/main.css" rel="stylesheet" type="text/css">
<div class="dashboard-container">
    <h2 class="dashboard-title">대시보드</h2>
    <div class="dashboard-cards">
        <div class="dashboard-card">
            <div class="dashboard-card-title">문의 답변 대기 수</div>
            <div class="dashboard-card-value">${waitQnaCount}건</div>
        </div>
        <div class="dashboard-card">
            <div class="dashboard-card-title">정산 대기 수</div>
            <div class="dashboard-card-value">${waitSettleCount}건</div>
        </div>
    </div>
</div>