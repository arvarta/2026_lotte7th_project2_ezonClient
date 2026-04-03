package org.ezon.msa.controller;

import java.util.List;
import java.util.Map;

import org.ezon.msa.common.Pagination;
import org.ezon.msa.service.AdminService;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/admin")
public class AdminViewController {

	private final AdminService adminService;
	private final RedisTemplate<String, String> redisTemplate;
	
	public AdminViewController(AdminService adminService,
		RedisTemplate<String, String> redisTemplate) {
		this.adminService = adminService;
		this.redisTemplate = redisTemplate;
	}
	
	private Long checkUserId() {
		String tempId = redisTemplate.opsForValue().get("userId");
		if(tempId == null) {
			return null;
		}
		return Long.parseLong(tempId);
	}

	@GetMapping
	public String adminMain(Model model, HttpSession session, RedirectAttributes redirectAttrs) {
		// if (!AuthUtil.checkLogin(session, redirectAttrs)) return "redirect:/login";
		model.addAttribute("waitSettleCount", adminService.getWaitSettleCount());
		model.addAttribute("waitQnaCount", adminService.getWaitQnaCount());
		model.addAttribute("contentPage", "pages/admin/main.jsp");
		return "admin_layout";
	}
	@GetMapping("/settlement")
	public String adminSettlement(Model model, HttpSession session, RedirectAttributes redirectAttrs) {
		// if (!AuthUtil.checkLogin(session, redirectAttrs)) return "redirect:/login";
		model.addAttribute("contentPage", "pages/admin/settlement.jsp");
		return "admin_layout";
	}
	

	// 1. 전체 상품 목록 페이지
	@GetMapping("/products/all")
	public String adminProductList(Model model, @RequestParam(defaultValue = "1") int page) {
		List<Map<String, Object>> allList = adminService.getAllProducts();
		int totalPage = Pagination.totalPage(allList, 10);
		List<Map<String, Object>> productList = Pagination.paging(allList, 10, page);
		model.addAttribute("productList", productList);
		model.addAttribute("curPage", page);
		model.addAttribute("totalPage", totalPage);
		model.addAttribute("contentPage", "pages/admin/product_list.jsp");
		return "admin_layout";
	}

	// 2. 승인 대기 상품 목록 페이지
	@GetMapping("/products/pending")
	public String adminProductPendingList(@RequestParam(defaultValue = "1") int page, Model model) {
		List<Map<String, Object>> allList = adminService.getPendingProducts();
		int totalPage = Pagination.totalPage(allList, 10);
		List<Map<String, Object>> productList = Pagination.paging(allList, 10, page);
		model.addAttribute("productList", productList);
		model.addAttribute("curPage", page);
		model.addAttribute("totalPage", totalPage);
		model.addAttribute("contentPage", "pages/admin/product_list.jsp");
		return "admin_layout";
	}

	// 3. 상품 승인 처리
	@PostMapping("/{productId}/approve")
	@ResponseBody
	public String approveProduct(@PathVariable Long productId) {
		adminService.approveProduct(productId);
		return "admin_layout";
	}

	// 4. 상품 거절 처리
	@PostMapping("/{productId}/reject")
	@ResponseBody
	public String rejectProduct(@PathVariable Long productId) {
		adminService.rejectProduct(productId);
		return "success";
	}
	
	//승인 대기 목록 조회
	@PostMapping("/{productId}/pending")
	@ResponseBody
	public String setPending(@PathVariable Long productId) {
	    adminService.setPending(productId);
	    return "success";
	}
	
	@GetMapping("/orders")
	public String adminOrderList(Model model) {
		model.addAttribute("contentPage", "pages/admin/userOrderList.jsp");
		return "admin_layout";
	}
	
	@GetMapping("/notice")
	public String notice(
	        @RequestParam(defaultValue = "1") int page,
	        @RequestParam(defaultValue = "10") int perPage,
	        Model model
	) {
	    // 관리자 전용 공지사항 조회 (type 고정 또는 생략)
	    Map<String, Object> result = adminService.getNoticeListPaged("ADMIN", page, perPage);

	    List<Map<String, Object>> noticeList = (List<Map<String, Object>>) result.get("noticeList");
	    int totalPage = (int) result.get("totalPage");

	    model.addAttribute("noticeList", noticeList);
	    model.addAttribute("totalPage", totalPage);
	    model.addAttribute("currentPage", page);

	    // JSP 경로
	    model.addAttribute("contentPage", "pages/admin/noticeList.jsp");

	    return "admin_layout";
	}
	//문의 목록 조회
	@GetMapping("/qna")
	public String qnaList(
	        @RequestParam(defaultValue = "") String keyword,
	        @RequestParam(defaultValue = "1") int page,
	        @RequestParam(defaultValue = "10") int perPage,
	        Model model
	) {
	    // 전체 목록 조회
	    List<Map<String, Object>> allList = adminService.getQnaList(keyword, page, perPage);

	    // type이 "system"인 항목만 필터링
	    List<Map<String, Object>> filteredList = allList.stream()
	            .filter(qna -> "SYSTEM".equals(qna.get("type")))
	            .toList();

	    int totalCnt = filteredList.size();
	    int totalPage = Pagination.totalPage(filteredList, perPage);

	    // 페이지/블록 보정
	    if (page < 1) page = 1;
	    if (totalPage < 1) totalPage = 1;
	    if (page > totalPage) page = totalPage;

	    int blockSize = 10;
	    int blockStart = ((page - 1) / blockSize) * blockSize + 1;
	    int blockEnd = Math.min(blockStart + blockSize - 1, totalPage);

	    List<Map<String, Object>> qnaList = Pagination.paging(filteredList, perPage, page);

	    model.addAttribute("qnaList", qnaList);
	    model.addAttribute("curPage", page);
	    model.addAttribute("totalPage", totalPage);
	    model.addAttribute("blockStart", blockStart);
	    model.addAttribute("blockEnd", blockEnd);
	    model.addAttribute("perPage", perPage);
	    model.addAttribute("totalCnt", totalCnt);
	    model.addAttribute("keyword", keyword);
	    model.addAttribute("contentPage", "pages/admin/admin_qna_list.jsp");
	    return "admin_layout";
	}
	
	//문의 내역 상세 보기
	// 관리자 문의 상세 및 답변 등록
	@GetMapping("/qna/{qnaId}")
	public String qnaDetail(@PathVariable Long qnaId, Model model) {
	    Map<String, Object> qna = adminService.getQnaDetail(qnaId);
	    model.addAttribute("qna", qna);
	    model.addAttribute("contentPage", "pages/admin/admin_qna_detail.jsp");
	    return "admin_layout";
	}
	
	// 답변 등록 (AJAX)
	@PostMapping("/qna/{qnaId}/answer")
	public String answerQna(
	    @PathVariable Long qnaId,
	    @RequestParam String answerContent,
	    RedirectAttributes redirectAttrs
	) {
		Long userId = checkUserId();
		if(userId == null) {
			return "pages/login";
		}
		adminService.answerQna(qnaId, userId, answerContent);
	    redirectAttrs.addFlashAttribute("msg", "답변 등록 완료!");
	    return "redirect:/admin/qna";
	}
	
	// 답변 수정
	@PostMapping("/qna/{qnaId}/answer/update")
	@ResponseBody // AJAX 응답은 보통 붙여줌
	public String updateQnaAjax(
	    @PathVariable Long qnaId,
	    @RequestBody Map<String, String> req,
	    Model model
	) {
		Long userId = checkUserId();
		if(userId == null) {
			return "pages/login";
		}
	    String answerContent = req.get("answerContent");
	    adminService.updateAnswer(qnaId, userId, answerContent); // userId 하드코딩 예시
	    model.addAttribute("contentPage", "pages/admin/admin_qna_detail.jsp");
	    return "admin_layout";
	}
}
