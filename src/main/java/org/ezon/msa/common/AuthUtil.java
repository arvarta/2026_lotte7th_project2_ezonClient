package org.ezon.msa.common;

import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;

public class AuthUtil {
	public static Long getLoginUserId(HttpSession session) {
        Object id = session.getAttribute("userId");
        if (id instanceof Long) return (Long) id;
        if (id instanceof Integer) return ((Integer) id).longValue();
        return null;
    }
	
	public static String getLoginRole(HttpSession session) {
	    Object role = session.getAttribute("role");
	    if (role == null) return null;
	    return role.toString();
	}

    // 공통 로그인 체크 함수 (리다이렉트 처리)
    public static boolean checkLogin(HttpSession session, RedirectAttributes redirectAttrs) {
        Long userId = getLoginUserId(session);
        if (userId == null) {
            redirectAttrs.addFlashAttribute("msg", "로그인이 필요합니다.");
            return false;
        }
        return true;
    }
}