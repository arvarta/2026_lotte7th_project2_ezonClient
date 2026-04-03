package org.ezon.msa.controller;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.ezon.msa.common.Pagination;
import org.ezon.msa.service.SellerService;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/seller")
public class SellerViewController {

	private final SellerService sellerService;
	private final RedisTemplate<String, String> redisTemplate;
	//실제 경로로 고쳐야함! 매우 중요!!!!!!!!!!!
	//private String savePath = "D:/projects_dongeon/green_on/ezonClient/src/main/resources/static/img/file";
	//private String savePath = "C:/Users/KDP/Downloads/lotte/last/ezonClient/src/main/resources/static/img/file";
	private String savePath = "D:/ojg/workspace_project2_final/ezonClient/src/main/resources/static/img/file";
	
	public SellerViewController(SellerService sellerService, RedisTemplate<String, String> redisTemplate) {
		this.sellerService = sellerService;
		this.redisTemplate = redisTemplate;
	}

	private Long checkUserId() {
		String tempId = redisTemplate.opsForValue().get("userId");
		if (tempId == null) {
			return null;
		}
		return Long.parseLong(tempId);
	}

	/*******************************************/
	/* 메인 */
	/*******************************************/
	@GetMapping
	public String sellerMain(Model model) {
		model.addAttribute("contentPage", "pages/seller/main.jsp");
		return "seller_layout";
	}

	/*******************************************/
	/* 정산, 환불, 교환 */
	/*******************************************/
	@GetMapping("/settlement")
	public String sellerSettlement(Model model) {
		model.addAttribute("contentPage", "pages/seller/settlement.jsp");
		return "seller_layout";
	}

	@GetMapping("/settlementList")
	public String settlementList(Model model) {
		model.addAttribute("contentPage", "pages/seller/settlementList.jsp");
		return "seller_layout";
	}

	@GetMapping("/claim")
	public String refund(Model model) {
		model.addAttribute("contentPage", "pages/seller/claim.jsp");
		return "seller_layout";
	}
	@GetMapping("/cancel")
	public String cancelList(Model model) {
		model.addAttribute("contentPage", "pages/seller/orderCancelList.jsp");
		return "seller_layout";
	}

	@GetMapping("/exchange")
	public String exchange(Model model) {
		model.addAttribute("contentPage", "pages/seller/exchange.jsp");
		return "seller_layout";
	}

	/*******************************************/
	/* 주소지 관리 */
	/*******************************************/
	// 주소지 목록 조회 (페이징)
	@GetMapping("/address")
	public String sellerAddressPage(@RequestParam(defaultValue = "0") int pageNum, Model model, HttpSession session) {
		Long userId = checkUserId();
		if (userId == null) {
			return "pages/login";
		}

		Map<String, Object> pageData = sellerService.getSellerAddresses(userId, pageNum);

		model.addAttribute("addressList", (List<Map<String, Object>>) pageData.get("content"));
		model.addAttribute("pageNum", pageData.get("pageNumber"));
		model.addAttribute("totalPages", pageData.get("totalPages"));
		model.addAttribute("last", pageData.get("last"));
		model.addAttribute("userId", userId);
		model.addAttribute("contentPage", "pages/seller/seller_address.jsp");
		return "seller_layout";
	}

	// 주소지 등록/수정
	@PostMapping("/address/save")
	public ResponseEntity<Void> saveAddress(@RequestBody Map<String, Object> requestData) {
		if (requestData.get("sellerAddressId") == null || requestData.get("sellerAddressId").toString().isEmpty()) {
			sellerService.registerSellerAddress(requestData);
		} else {
			int id = Integer.parseInt(requestData.get("sellerAddressId").toString());
			sellerService.updateSellerAddress(id, requestData);
		}
		return ResponseEntity.ok().build();
	}

	// 주소지 삭제
	@PostMapping("/address/delete")
	public ResponseEntity<Void> deleteAddress(@RequestBody Map<String, Object> request) {
		int id = Integer.parseInt(request.get("id").toString());
		sellerService.deleteSellerAddress(id);
		return ResponseEntity.ok().build();
	}

	/*******************************************/
	/* 상품 관리 */
	/*******************************************/
	// 내 상품 목록
	@GetMapping("/products")
	public String getMyProducts(Model model, HttpSession session, RedirectAttributes redirectAttrs,
			@RequestParam(required = false) String keyword, @RequestParam(required = false) Long categoryId,
			@RequestParam(defaultValue = "1") int page) {
		Long userId = checkUserId();
		if (userId == null) {
			return "pages/login";
		}

		List<Map<String, Object>> categories = sellerService.getCategoryHierarchy();
		List<Map<String, Object>> allList = sellerService.getSellerProductListFiltered(userId, keyword, categoryId);

		int totalPage = Pagination.totalPage(allList, Pagination.PER_PAGE);
		List<Map<String, Object>> productList = Pagination.paging(allList, Pagination.PER_PAGE, page);

		model.addAttribute("productList", productList);
		model.addAttribute("categories", categories);
		model.addAttribute("categoryId", categoryId);
		model.addAttribute("keyword", keyword);
		model.addAttribute("curPage", page);
		model.addAttribute("totalPage", totalPage);
		model.addAttribute("contentPage", "pages/seller/seller_product_list.jsp");
		return "seller_layout";
	}

	// 상품 등록 폼
	@GetMapping("/products/register")
	public String registerProductForm(Model model, HttpSession session, RedirectAttributes redirectAttrs) {
//	      if (!AuthUtil.checkLogin(session, redirectAttrs)) return "redirect:/login";
//	      Long userId = AuthUtil.getLoginUserId(session);
		Long userId = checkUserId();
		if (userId == null) {
			return "pages/login";
		}
		List<Map<String, Object>> addressList = sellerService.getSellerAddresses(userId.intValue()); // userId.intValue());
		model.addAttribute("addressList", addressList);
		model.addAttribute("contentPage", "pages/seller/add_product.jsp");
		return "seller_layout";
	}

	// 상품 등록 처리
	@PostMapping("/products/register")
	public String registerProduct(
	        @RequestParam Map<String, Object> params, 
	        @RequestParam("productImages") List<MultipartFile> productImages,
	        HttpSession session, 
	        RedirectAttributes redirectAttrs) {

	    Long userId = checkUserId();
	    if (userId == null) {
	        return "pages/login";
	    }

	    params.put("userId", userId);
	    
	    String sellerAddressId = (String) params.get("sellerAddressId");
	    if (sellerAddressId != null && sellerAddressId.trim().isEmpty()) {
	        params.remove("sellerAddressId");
	    }

	    List<String> imageUrls = new ArrayList<>();

	    try {
	        File folder = new File(savePath);
	        if (!folder.exists()) {
	            folder.mkdirs();
	        }

	        if (productImages != null && !productImages.isEmpty()) {
	            for (MultipartFile file : productImages) {
	                if (!file.isEmpty()) {
	                    String fileName = file.getOriginalFilename();
	                    
	                    File saveFile = new File(savePath, fileName);
	                    
	                    file.transferTo(saveFile); 
	                    
	                    imageUrls.add(fileName);
	                }
	            }
	        }

	        sellerService.createProduct(params, imageUrls);

	        redirectAttrs.addFlashAttribute("msg", "상품이 등록되었습니다.");
	        return "redirect:/seller/products";

	    } catch (Exception e) {
	        e.printStackTrace();
	        redirectAttrs.addFlashAttribute("msg", "상품 등록에 실패했습니다: " + e.getMessage());
	        return "redirect:/seller/products/register";
	    }
	}

	// 상품 수정 폼
	@GetMapping("/products/{productId}/edit")
	public String editProductForm(@PathVariable Long productId, HttpSession session, Model model,
			RedirectAttributes redirectAttrs) {
		Long userId = checkUserId();
		if (userId == null) {
			return "pages/login";
		}
		Map<String, Object> product = sellerService.getProductById(productId, userId,
				redisTemplate.opsForValue().get("userRole")); // ✅

		List<Map<String, Object>> addressList = sellerService.getSellerAddresses(userId.intValue()); // userId.intValue());
		model.addAttribute("product", product);
		model.addAttribute("addressList", addressList);
		model.addAttribute("contentPage", "pages/seller/product_edit.jsp");
		return "seller_layout";
	}

	// 상품 수정 처리
	@PostMapping("/products/{productId}/edit")
	public String editProduct(@PathVariable Long productId, 
	                         @RequestParam Map<String, Object> params,
	                         @RequestParam(value = "productImages", required = false) List<MultipartFile> productImages,
	                         HttpSession session,
	                         RedirectAttributes redirectAttrs) {
	    
	    Long userId = checkUserId();
	    if (userId == null) {
	        return "pages/login";
	    }
	    params.put("userId", userId);

	    List<String> imageUrls = new ArrayList<>();

	    try {
	        File folder = new File(savePath);
	        if (!folder.exists()) {
	            folder.mkdirs();
	        }

	        if (productImages != null && !productImages.isEmpty() && !productImages.get(0).isEmpty()) {
	            for (MultipartFile file : productImages) {
	                if (!file.isEmpty()) {
	                    String fileName = file.getOriginalFilename();
	                    
	                    File saveFile = new File(savePath, fileName);
	                    file.transferTo(saveFile); 
	                    
	                    imageUrls.add(fileName);
	                }
	            }
	        }

	        sellerService.editProduct(productId, params, imageUrls);

	        redirectAttrs.addFlashAttribute("msg", "상품이 수정되었습니다.");
	        return "redirect:/seller/products";

	    } catch (Exception e) {
	        e.printStackTrace();
	        redirectAttrs.addFlashAttribute("msg", "상품 수정에 실패했습니다: " + e.getMessage());
	        return "redirect:/seller/products/" + productId + "/edit";
	    }
	}
	
	// 상품 삭제
	@PostMapping("/products/{productId}/delete")
	public String deleteProduct(@PathVariable Long productId, 
	                           HttpSession session, 
	                           RedirectAttributes redirectAttrs) {
	    Long userId = checkUserId();
	    if (userId == null) {
	        return "pages/login";
	    }
	    
	    try {
	        sellerService.deleteProduct(productId, userId, "SELLER");
	        
	        redirectAttrs.addFlashAttribute("msg", "삭제되었습니다.");
	    } catch (Exception e) {
	        e.printStackTrace();
	        redirectAttrs.addFlashAttribute("msg", "삭제 실패: " + e.getMessage());
	    }
	    
	    return "redirect:/seller/products";
	}

	// 리뷰 목록, 내 상품에 달린 리뷰 목록
	@GetMapping("/reviews")
	public String getMyReview(Model model, HttpSession session, RedirectAttributes redirectAttrs,
			@RequestParam(required = false) String keyword, @RequestParam(defaultValue = "1") int page) {
//		        if (!AuthUtil.checkLogin(session, redirectAttrs)) return "redirect:/login";
//		        Long userId = AuthUtil.getLoginUserId(session);
		Long userId = 10L;

		List<Map<String, Object>> allList = sellerService.getSellerReviewList(userId); // categoryId);

		int totalPage = Pagination.totalPage(allList, Pagination.PER_PAGE);
		List<Map<String, Object>> reviewList = Pagination.paging(allList, Pagination.PER_PAGE, page);

		model.addAttribute("reviewList", reviewList);
		model.addAttribute("curPage", page);
		model.addAttribute("totalPage", totalPage);
		model.addAttribute("contentPage", "pages/seller/seller_review_list.jsp");
		return "seller_layout";
	}

	/*******************************************/
	/* 카테고리 트리 제공 */
	/*******************************************/
	@ModelAttribute("categories")
	public List<Map<String, Object>> categories() {
		return sellerService.getCategoryHierarchy();
	}

	/*******************************************/
	/* 이미지 업로드(Summernote 등) */
	/*******************************************/
	@PostMapping("/summernote/image")
	@ResponseBody
	public String uploadSummernoteImage(@RequestParam("file") MultipartFile file) throws IOException {
		String imgUrl = sellerService.saveImageAndGetUrl(file);
		return imgUrl;
	}

	/*******************************************/
	/* 주문 목록 */
	/*******************************************/
	@GetMapping("/orders")
	public String orderList(Model model) {
		model.addAttribute("contentPage", "pages/seller/orderList.jsp");
		return "seller_layout";
	}

	/********************************************/
	/* 문의 */
	/********************************************/
	// 문의 내역 조회
	@GetMapping("/qna")
	public String qnaList(@RequestParam(defaultValue = "1") int page, @RequestParam(required = false) String keyword,
			@RequestParam(required = false) String status, @RequestParam(required = false) String period,
			@RequestParam(required = false) String startDate, @RequestParam(required = false) String endDate,
			Model model) {
//	      if (!AuthUtil.checkLogin(session, redirectAttrs)) return "redirect:/login";
//	      Long sellerId = AuthUtil.getLoginUserId(session);
		Long userId = checkUserId();
		if (userId == null) {
			return "pages/login";
		}
//	      List<Map<String, Object>> qnaList = sellerService.getQnaListForSeller(sellerId);
		int pageSize = 10;

		List<Map<String, Object>> allList = sellerService.getQnaListForSellerFiltered(userId, keyword, status, period,
				startDate, endDate);
		int totalPage = Pagination.totalPage(allList, pageSize);
		List<Map<String, Object>> qnaList = Pagination.paging(allList, pageSize, page);

		int blockSize = 10;
		int blockStart = ((page - 1) / blockSize) * blockSize + 1;
		int blockEnd = Math.min(blockStart + blockSize - 1, totalPage);

		model.addAttribute("qnaList", qnaList);
		model.addAttribute("curPage", page);
		model.addAttribute("totalPage", totalPage);
		model.addAttribute("blockStart", blockStart);
		model.addAttribute("blockEnd", blockEnd);
		model.addAttribute("keyword", keyword);
		model.addAttribute("status", status);
		model.addAttribute("period", period);
		model.addAttribute("param",
				Map.of("startDate", startDate == null ? "" : startDate, "endDate", endDate == null ? "" : endDate,
						"period", period == null ? "" : period, "keyword", keyword == null ? "" : keyword, "status",
						status == null ? "" : status));
		model.addAttribute("contentPage", "pages/seller/seller_qna_list.jsp");
		return "seller_layout";
	}

	// 상품별 문의 리스트 가져오기
	@GetMapping("/products/{productId}/qna")
	public String productQnaList(@PathVariable Long productId, Model model) {
		List<Map<String, Object>> qnaList = sellerService.getQnaListByProduct(productId);
		System.out.println("productQnaList called with productId = " + productId);
		model.addAttribute("qnaList", qnaList);
		model.addAttribute("productId", productId);
		model.addAttribute("contentPage", "pages/seller/seller_product_qna_list.jsp"); // 원하는 JSP 경로
		return "seller_layout";
	}

	// 등록 폼
	@GetMapping("/qna/answerWrite")
	public String answerWriteForm(@RequestParam Long qnaId, Model model) {
		Map<String, Object> qna = sellerService.getQnaDetail(qnaId);
		model.addAttribute("qna", qna);
		model.addAttribute("contentPage", "pages/seller/seller_qna_answer_write.jsp");
		return "seller_layout";
	}

	// 문의 답변 등록
	@PostMapping("/qna/answerWrite")
	public String submitAnswerWrite(@RequestParam Long qnaId, @RequestParam String answerContent,
			RedirectAttributes redirectAttrs) {
		Long userId = checkUserId();
		if (userId == null) {
			return "pages/login";
		}
		sellerService.answerQna(qnaId, userId, answerContent);
		redirectAttrs.addFlashAttribute("msg", "답변 등록 완료!");
		return "redirect:/seller/qna";
	}

	// 문의 답변 수정 폼
	@GetMapping("/qna/answerEdit")
	public String answerEditForm(@RequestParam Long qnaId, Model model) {
		Map<String, Object> qna = sellerService.getQnaDetail(qnaId);
		model.addAttribute("qna", qna);
		model.addAttribute("contentPage", "pages/seller/seller_qna_answer_edit.jsp");
		return "seller_layout";
	}

	// 답변 수정
	@PostMapping("/qna/answerEdit")
	public String submitAnswerEdit(@RequestParam Long qnaId, @RequestParam String answerContent,
			RedirectAttributes redirectAttrs) {
		Long userId = checkUserId();
		if (userId == null) {
			return "pages/login";
		}

		sellerService.updateAnswer(qnaId, userId, answerContent);
		redirectAttrs.addFlashAttribute("msg", "답변 수정 완료!");
		return "redirect:/seller/qna";
	}

	// QnA 답변 삭제 (AJAX)
	@DeleteMapping("/{qnaId}/answer")
	@ResponseBody
	public String deleteAnswer(@PathVariable Long qnaId, @RequestParam Long sellerId, Model model) {
		sellerService.deleteAnswer(qnaId, sellerId);
		model.addAttribute("contentPage", "pages/seller/seller_qna_list.jsp");
		return "seller_layout";
	}

	@GetMapping("/system")
	public String getSellerSysQna(@RequestParam(required = false) Long userId,
			@RequestParam(defaultValue = "1") int page, @RequestParam(defaultValue = "10") int perPage, Model model) {
		userId = checkUserId();
		if (userId == null) {
			return "pages/login";
		}
		List<Map<String, Object>> allSystemQnaList = sellerService.getSellerSysQnaList(userId);

		// ======== 요약 데이터 계산 ========
		int totalCnt = allSystemQnaList.size();
		int answeredCnt = (int) allSystemQnaList.stream().filter(q -> "ANSWERED".equals(q.get("status"))).count();
		int waitingCnt = (int) allSystemQnaList.stream().filter(q -> "WAITING".equals(q.get("status"))).count();

		int totalPage = Pagination.totalPage(allSystemQnaList, perPage);
		if (page < 1)
			page = 1;
		if (page > totalPage)
			page = totalPage > 0 ? totalPage : 1;
		List<Map<String, Object>> sysQnaList = Pagination.paging(allSystemQnaList, perPage, page);
		List<Integer> pageList = new ArrayList<>();
		for (int i = 1; i <= totalPage; i++)
			pageList.add(i);

		// ======= 모델에 추가 =======
		model.addAttribute("sysQnaList", sysQnaList);
		model.addAttribute("pageList", pageList);
		model.addAttribute("curPage", page);
		model.addAttribute("totalPage", totalPage);
		model.addAttribute("userId", userId);
		model.addAttribute("totalCnt", totalCnt);
		model.addAttribute("answeredCnt", answeredCnt);
		model.addAttribute("waitingCnt", waitingCnt);

		model.addAttribute("contentPage", "pages/seller/seller_sysQna_list.jsp");
		return "seller_layout";
	}

	// 등록 폼
	@GetMapping("/system/write")
	public String sysQnaWriteForm(@RequestParam(required = false) Long userId, Model model) {
		userId = checkUserId();
		if (userId == null) {
			return "pages/login";
		}
		model.addAttribute("userId", userId);
		model.addAttribute("contentPage", "pages/seller/seller_sysQna_form.jsp");
		return "seller_layout";
	}

	// 등록 처리
	@PostMapping("/system/write")
	public String sysQnaWrite(@RequestParam Long userId, @RequestParam String qnaType, @RequestParam String content,
			RedirectAttributes redirectAttrs) {
		// 서비스에 문의유형 전달
		sellerService.createSellerSysQna(userId, qnaType, content);
		redirectAttrs.addFlashAttribute("msg", "시스템 문의가 등록되었습니다.");
		return "redirect:/seller/system?userId=" + userId;
	}

	// 수정 폼
	@GetMapping("/system/edit")
	public String sysQnaEditForm(@RequestParam Long qnaId, @RequestParam(required = false) Long userId, Model model) {
		userId = checkUserId();
		if (userId == null) {
			return "pages/login";
		}
		// 기존 문의 내용 조회
		List<Map<String, Object>> list = sellerService.getSellerSysQnaList(userId);
		Map<String, Object> qna = list.stream().filter(m -> qnaId.equals(Long.valueOf(m.get("qnaId").toString())))
				.findFirst().orElse(null);
		model.addAttribute("userId", userId);
		model.addAttribute("qna", qna);
		model.addAttribute("contentPage", "pages/seller/seller_sysQna_form.jsp");
		return "seller_layout";
	}

	// 수정 처리
	@PostMapping("/system/edit")
	public String sysQnaEdit(@RequestParam Long userId, @RequestParam Long qnaId, @RequestParam String qnaType,
			@RequestParam String content, RedirectAttributes redirectAttrs) {
		sellerService.updateSellerSysQna(userId, qnaId, qnaType, content); // 문의유형 포함!
		redirectAttrs.addFlashAttribute("msg", "시스템 문의가 수정되었습니다.");
		return "redirect:/seller/system?userId=" + userId;
	}
}
