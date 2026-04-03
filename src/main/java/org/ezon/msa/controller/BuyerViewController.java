package org.ezon.msa.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.ezon.msa.common.Pagination;
import org.ezon.msa.service.BuyerService;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/buyer")
public class BuyerViewController {

	private final BuyerService buyerService;
	private final RedisTemplate<String, String> redisTemplate;
	
	private boolean isNotLoggedIn(Long userId, HttpServletResponse response) throws IOException {
        if (userId == null) {
            response.setContentType("text/html; charset=UTF-8");
            PrintWriter out = response.getWriter();
            out.println("<script>");
            out.println("alert('로그인 후 이용 바랍니다.');");
            out.println("location.href='/api/auth/login';"); 
            out.println("</script>");
            out.flush();
            out.close();
            return true;
        }
        return false;
    }
	
	public BuyerViewController(BuyerService buyerService,
		RedisTemplate<String, String> redisTemplate) {
		this.buyerService = buyerService;
		this.redisTemplate = redisTemplate;
	}

	private Long checkUserId() {
		String tempId = redisTemplate.opsForValue().get("userId");
		if(tempId == null) {
			return null;
		}
		return Long.parseLong(tempId);
	}
	
	
	/*******************************************/
	/*           마이페이지 메인                */
	/*******************************************/
	@GetMapping("/myPage")
    public String buyerMy(Model model, HttpServletResponse response) throws IOException {
        Long userId = checkUserId();
        if (isNotLoggedIn(userId, response)) return null;

        model.addAttribute("contentPage", "pages/buyer/buyer_myPage_layout.jsp");
        model.addAttribute("subContentPage", "pages/buyer/buyer_myPage_main.jsp");
        return "buyer_layout";
    }

	/*******************************************/
	/*           장바구니                       */
	/*******************************************/
	@GetMapping("/cart")
	public String cart(Model model, HttpServletResponse response) throws IOException {
		Long userId = checkUserId();
		 if (isNotLoggedIn(userId, response)) return null;
		
		model.addAttribute("contentPage", "pages/buyer/cart.jsp");
		return "buyer_layout";
	}

	/*******************************************/
	/*           찜                            */
	/*******************************************/
	@GetMapping("/wish")
	public String wish(Model model, HttpServletResponse response) throws IOException {
		Long userId = checkUserId();
		if(isNotLoggedIn(userId, response)) return null;
		
		model.addAttribute("contentPage", "pages/buyer/buyer_myPage_layout.jsp");
		model.addAttribute("subContentPage", "pages/buyer/wish.jsp");
		return "buyer_layout";
	}

	/*******************************************/
	/*           주문                           */
	/*******************************************/
	@GetMapping("/order")
	public String buyerOrder(@RequestParam(name = "userId", required = false, defaultValue = "1") Long userId,
	                         @RequestParam("productId") List<Long> productIds,
	                         Model model, HttpServletResponse response) throws IOException {
		
		
			
		
		if(isNotLoggedIn(userId, response)) return null;
		// 선택상품만 가져올 때
		List<Map<String, Object>> cartItems = buyerService.getCartItemsByIds(userId, productIds);
		model.addAttribute("cartItems", cartItems);

		System.out.println("cartItems: " + cartItems);
		model.addAttribute("contentPage", "pages/buyer/buyer_order_payment.jsp");
		return "buyer_layout";
	}

	@GetMapping("/order/complete")
	public String orderCompletePage(@RequestParam String orderedNum, Model model) {
		Map<String, Object> orderDetail = buyerService.getOrderDetail(orderedNum);
		System.out.println("orderDetail: " + orderDetail);
		model.addAttribute("orderDetail", orderDetail);
		model.addAttribute("contentPage", "pages/buyer/buyer_order_complete.jsp");
		return "buyer_layout";
	}

	@GetMapping("/order/single")
	public String buyerOrderSingle(
			@RequestParam("productId") Long productId,
			@RequestParam(value = "quantity", defaultValue = "1") int quantity,
			Model model, HttpServletResponse response
	) throws IOException {
		Long userId = checkUserId();
		
		if(isNotLoggedIn(userId, response)) return null;
		Map<String, Object> product = buyerService.getProductById(productId);
		product.put("quantity", quantity);
		// productName 필드가 없다면 name을 productName으로도 추가(EL 충돌 방지)
		product.put("productName", product.get("name"));
		model.addAttribute("product", product);
		System.out.println("product: " + product);
		model.addAttribute("contentPage", "pages/buyer/buyer_order_payment.jsp");
		return "buyer_layout";
	}

	/*******************************************/
	/*           내 주문목록                    */
	/*******************************************/
	@GetMapping("/myPage/orders")
	public String buyerMyOrders(
			@RequestParam(required = false) String startDate,
			@RequestParam(required = false) String endDate,
			@RequestParam(required = false) String status,
			@RequestParam(required = false) String keyword,
			Model model, HttpServletResponse response) throws IOException {
		Long userId = checkUserId();
		
		if(isNotLoggedIn(userId, response)) return null;
		List<Map<String, Object>> orderList = buyerService.getOrderList(userId, startDate, endDate, status, keyword);
		List<Map<String, Object>> reviewList = buyerService.getUserReviewList(userId);
		model.addAttribute("orderList", orderList);
		model.addAttribute("reviewList", reviewList);
		model.addAttribute("contentPage", "pages/buyer/buyer_myPage_layout.jsp");
		model.addAttribute("subContentPage", "pages/buyer/buyer_order_delivery.jsp");
		return "buyer_layout";
	}

	@GetMapping("/myPage/orders/claims")
	public String buyerMyOrdersByClaims(
			@RequestParam(required = false) String startDate,
			@RequestParam(required = false) String endDate,
			@RequestParam(required = false) String status,
			@RequestParam(required = false) String keyword,
			Model model) {
		Long userId = checkUserId();
		if(userId == null) {
			return "pages/login";
		}
		List<Map<String, Object>> orderList = buyerService.getOrderListByClaims(userId, startDate, endDate, status, keyword);
		model.addAttribute("orderList", orderList);
		model.addAttribute("contentPage", "pages/buyer/buyer_myPage_layout.jsp");
		model.addAttribute("subContentPage", "pages/buyer/buyer_order_claim.jsp");
		return "buyer_layout";
	}

	@GetMapping("/myPage/order_detail")
	public String buyerMyOrderDetails(@RequestParam String orderedNum,
		@RequestParam(required = false) String from, Model model,HttpSession session) {
		Long userId = checkUserId();
		if(userId == null) {
			return "pages/login";
		}
		Map<String, Object> orderDetail = buyerService.getOrderDetail(orderedNum);
		List<Map<String, Object>> reviewList = buyerService.getUserReviewList(userId);
        model.addAttribute("orderDetail", orderDetail);
        model.addAttribute("reviewList", reviewList);
        model.addAttribute("from", from);
		model.addAttribute("contentPage", "pages/buyer/buyer_myPage_layout.jsp");
		model.addAttribute("subContentPage", "pages/buyer/buyer_order_detail.jsp");
		return "buyer_layout";
	}

	/*******************************************/
	/*           고객센터                       */
	/*******************************************/
	@GetMapping("/customer")
	public String customer(Model model, HttpServletRequest request, HttpServletResponse response) throws IOException {
	    
	    // 1. 세션(Redis)에서 userId를 가져옴
	    Long userIdLong = checkUserId(); 
	    
	    // 2. 로그인 체크 실행 (null이면 alert 후 리다이렉트)
	    if (isNotLoggedIn(userIdLong, response)) return null;

	    // 3. 이후 로직 진행 (userId가 String으로 필요하다면 변환)
	    String userId = String.valueOf(userIdLong);
	    String role = redisTemplate.opsForValue().get("userRole");

	    // FAQ 5개
	    List<Map<String, Object>> faqList = buyerService.getFaqList(userId, role);
	    if (faqList != null && faqList.size() > 5) {
	        faqList = faqList.subList(0, 5);
	    }

	    // 공지사항 5개
	    String noticeType = "BUYER";
	    if ("seller".equalsIgnoreCase(role)) {
	        noticeType = "SELLER";
	    }
	    List<Map<String, Object>> noticeList = buyerService.getNoticesList(noticeType);

	    // 모델에 추가
	    model.addAttribute("faqList", faqList);
	    model.addAttribute("noticeList", noticeList); 

	    model.addAttribute("isAdmin", "admin".equalsIgnoreCase(role));
	    model.addAttribute("isSeller", "seller".equalsIgnoreCase(role));
	    model.addAttribute("contentPage", "pages/buyer/customer_layout.jsp");
	    model.addAttribute("subContentPage", "pages/buyer/customer_main.jsp");
	    return "buyer_layout";
	}


	@GetMapping("/faq")
	public String faq(
	        @RequestParam(defaultValue = "1") int page,
	        @RequestParam(defaultValue = "10") int perPage,
	        Model model, HttpServletRequest request
	) {
		String userId = redisTemplate.opsForValue().get("userId");
		String role = redisTemplate.opsForValue().get("userRole");

	    Map<String, Object> result = buyerService.getFaqListPaged(userId, role, page, perPage);

//	    // === 로그 ===
	    List<Map<String, Object>> faqList = (List<Map<String, Object>>) result.get("faqList");
//	    System.out.println("컨트롤러 faqList size: " + (faqList != null ? faqList.size() : 0));
//	    if (faqList != null) {
//	        for (Map<String, Object> faq : faqList) {
//	            System.out.println("컨트롤러 FAQ title: " + faq.get("faqTitle"));
//	        }
//	    }
//	    // ==============

	    model.addAttribute("faqList", faqList);
	    model.addAttribute("totalPage", result.get("totalPage"));
	    model.addAttribute("currentPage", page);
	    model.addAttribute("contentPage", "pages/buyer/customer_layout.jsp");
	    model.addAttribute("subContentPage", "pages/buyer/faq.jsp");
	    model.addAttribute("isAdmin", "admin".equalsIgnoreCase(role));
	    model.addAttribute("isSeller", "seller".equalsIgnoreCase(role));
	    return "buyer_layout";
	}
	
	@GetMapping("/notice")
	public String notice(
	        @RequestParam(defaultValue = "1") int page,
	        @RequestParam(defaultValue = "10") int perPage,
	        Model model, HttpServletRequest request
	) {
	    String role = redisTemplate.opsForValue().get("userRole");

	    // 문자열 type 결정 (enum import X)
	    String noticeType = "BUYER";
	    if ("seller".equalsIgnoreCase(role)) {
	        noticeType = "SELLER";
	    }

	    // API 콜 (RestTemplate 등) → Map<String, Object> 구조
	    Map<String, Object> result = buyerService.getNoticeListPaged(noticeType, page, perPage);

	    List<Map<String, Object>> noticeList = (List<Map<String, Object>>) result.get("noticeList");
	    int totalPage = (int) result.get("totalPage");

	    model.addAttribute("noticeList", noticeList);
	    model.addAttribute("totalPage", totalPage);
	    model.addAttribute("currentPage", page);

	    model.addAttribute("contentPage", "pages/buyer/customer_layout.jsp");
	    model.addAttribute("subContentPage", "pages/buyer/notice.jsp");
	    model.addAttribute("isAdmin", "admin".equalsIgnoreCase(role));
	    model.addAttribute("isSeller", "seller".equalsIgnoreCase(role));
	    return "buyer_layout";
	}

	/*******************************************/
	/*           상품                           */
	/*******************************************/
	@GetMapping("/products")
	public String getProductList(
	    @RequestParam(required = false) String keyword,
	    @RequestParam(required = false) Long categoryId,
	    @RequestParam(required = false) Integer minPrice,
	    @RequestParam(required = false) Integer maxPrice,
	    @RequestParam(required = false) Double minRating,
	    @RequestParam(required = false) String sort,
	    @RequestParam(defaultValue = "1") int page,
	    Model model
	) {
	    // 통합 서비스 호출 (전체 상품리스트 조회)
	    List<Map<String, Object>> allList = buyerService.searchProductsV2(
	        keyword, categoryId, minPrice, maxPrice, minRating, sort);

	    int perPage = 20; // 한 페이지당 20개
	    int totalPage = Pagination.totalPage(allList, perPage);
	    List<Map<String, Object>> productList = Pagination.paging(allList, perPage, page);

	    // 한 번에 10개 페이지 번호만 보여주는 블록 계산
	    int blockSize = 10;
	    int blockStart = ((page - 1) / blockSize) * blockSize + 1;
	    int blockEnd = Math.min(blockStart + blockSize - 1, totalPage);

	    model.addAttribute("productList", productList);
	    model.addAttribute("categories", buyerService.getCategoryHierarchy());
	    model.addAttribute("categoryId", categoryId);
	    model.addAttribute("keyword", keyword);
	    model.addAttribute("minPrice", minPrice);
	    model.addAttribute("maxPrice", maxPrice);
	    model.addAttribute("minRating", minRating);
	    model.addAttribute("sort", sort);
	    model.addAttribute("curPage", page);
	    model.addAttribute("totalPage", totalPage);
	    // 페이지블록 정보 추가
	    model.addAttribute("blockStart", blockStart);
	    model.addAttribute("blockEnd", blockEnd);

	    model.addAttribute("contentPage", "pages/buyer/buyer_product_list.jsp");
	    return "buyer_layout";
	}

	// 상품 상세 보기
	@GetMapping("/products/{productId}")
	public String getProductDetail(
			@PathVariable int productId, 
			@RequestParam(defaultValue = "1") int page,
			Model model
	) {
		Map<String, Object> productDetail = buyerService.getProductDetail(productId);
		// 조유진 추가
		List<Map<String, Object>> reviewAllList = buyerService.getProductReviewList(productId);
		int totalPage = Pagination.totalPage(reviewAllList, 5);
		List<Map<String, Object>> reviewList = Pagination.paging(reviewAllList, 5, page);

		model.addAttribute("productDetail", productDetail);
		model.addAttribute("reviewAllList", reviewAllList);
		model.addAttribute("reviewList", reviewList);
		model.addAttribute("curPage", page);
		model.addAttribute("totalPage", totalPage);
		model.addAttribute("categoryPath", productDetail.get("categoryPath"));
		model.addAttribute("contentPage", "pages/buyer/buyer_product_detail.jsp");
		return "buyer_layout";
	}

	@GetMapping("/products/categories/{categoryId}")
	public String getProductsByCategory(@PathVariable Long categoryId, Model model) {
		List<Map<String, Object>> productList = buyerService.getProductsByCategory(categoryId);
		model.addAttribute("productList", productList);
		model.addAttribute("contentPage", "pages/buyer/buyer_product_list.jsp");
		return "buyer_layout";
	}

	/*******************************************/
	/*           리뷰                           */
	/*******************************************/
	@GetMapping("/myPage/reviews")
	public String buyerMyReview(Model model) {
		Long userId = checkUserId();
		if(userId == null) {
			return "pages/login";
		}
		// 리뷰 작성가능한 목록 불러오기
		List<Map<String, Object>> confirmedPurchaseList = buyerService.getConfirmedPurchase(userId);
		model.addAttribute("orderList", confirmedPurchaseList);
		model.addAttribute("contentPage", "pages/buyer/buyer_myPage_layout.jsp");
		model.addAttribute("subContentPage", "pages/buyer/buyer_myPage_review.jsp");

		System.out.println("orderList22<< " + confirmedPurchaseList);
		// 내가 작성한 리뷰 목록 불러오기
		List<Map<String, Object>> reviewList = buyerService.getUserReviewList(userId);

		model.addAttribute("reviewList", reviewList);
		return "buyer_layout";
	}

	@RequestMapping(value = "/reviews/register", method = { RequestMethod.GET, RequestMethod.POST })
	public String registerReviewForm(@RequestParam(value = "productId", required = false) Long productId,
			@RequestParam(value = "image", required = false) String image,
			@RequestParam(value = "companyName", required = false) String companyName,
			@RequestParam(value = "productName", required = false) String productName,
			@RequestParam(value = "orderItemId", required = false) Long orderItemId, Model model) {
		// Long userId = AuthUtil.getLoginUserId(session);

		// 모델에 직접 상품 정보 전달
		model.addAttribute("item", Map.of("productId", productId, "image", image, "companyName", companyName,
				"productName", productName, "orderItemId", orderItemId));
		model.addAttribute("contentPage", "pages/buyer/buyer_myPage_layout.jsp");
		model.addAttribute("subContentPage", "pages/buyer/review_register.jsp");

		return "buyer_layout";
	}

	@PostMapping("/reviews/save")
	public String registerReview(@RequestParam Map<String, Object> params, Model model,
			RedirectAttributes redirectAttrs) {
		Long userId = checkUserId();
		if(userId == null) {
			return "pages/login";
		}
		try {
			System.err.println(params.toString());
			params.put("user_id", userId);
			buyerService.registerReview(params);
			redirectAttrs.addFlashAttribute("msg", "리뷰가 등록되었습니다.");
			return "redirect:/buyer/myPage/reviews";
		} catch (Exception e) {
			model.addAttribute("msg", "리뷰 등록에 실패했습니다: " + e.getMessage());
			model.addAttribute("contentPage", "pages/buyer/buyer_myPage_layout.jsp");
			model.addAttribute("subContentPage", "pages/buyer/review_register.jsp");
			return "buyer_layout";
		}
	}

	@PostMapping("/reviews/update/save")
	public String updateReview(@RequestParam Map<String, Object> params, Model model,
			RedirectAttributes redirectAttrs) {
		Long userId = checkUserId();
		if(userId == null) {
			return "pages/login";
		}

		try {
			System.err.println(params.toString());
			params.put("user_id", userId);
			buyerService.updateReview(params);
			redirectAttrs.addFlashAttribute("msg", "리뷰가 수정되었습니다.");
			return "redirect:/buyer/myPage/reviews";
		} catch (Exception e) {
			model.addAttribute("msg", "리뷰 수정에 실패했습니다: " + e.getMessage());
			model.addAttribute("contentPage", "pages/buyer/buyer_myPage_layout.jsp");
			model.addAttribute("subContentPage", "pages/buyer/review_update.jsp");
			return "buyer_layout";
		}
	}

	@PostMapping("/reviews/{reviewId}/delete")
	public String deleteReview(@PathVariable Long reviewId, Model model) {
		Long userId = checkUserId();
		if(userId == null) {
			return "pages/login";
		}

		buyerService.deleteReview(reviewId);
		List<Map<String, Object>> confirmedPurchaseList = buyerService.getConfirmedPurchase(userId);
		model.addAttribute("orderList", confirmedPurchaseList);

		List<Map<String, Object>> reviewList = buyerService.getUserReviewList(userId);
		model.addAttribute("reviewList", reviewList);

		model.addAttribute("contentPage", "pages/buyer/buyer_myPage_layout.jsp");
		model.addAttribute("subContentPage", "pages/buyer/buyer_myPage_review.jsp");

		return "buyer_layout";
	}

	@PostMapping("/reviews/update")
	public String editReviewForm(@RequestParam(value = "reviewId") Long reviewId,
			@RequestParam(value = "productId", required = false) Long productId,
			@RequestParam(value = "image", required = false) String image,
			@RequestParam(value = "productImage", required = false) String productImage,
			@RequestParam(value = "companyName", required = false) String companyName,
			@RequestParam(value = "productName", required = false) String productName,
			@RequestParam(value = "orderItemId", required = false) Long orderItemId,
			@RequestParam(value = "rating", required = false) Integer rating,
			@RequestParam(value = "content", required = false) String content, Model model) {

		// 수정에 필요한 정보 Map으로 포장
		Map<String, Object> item = new HashMap<>();
		item.put("reviewId", reviewId);
		item.put("productId", productId);
		item.put("image", image);
		item.put("productImage", productImage);
		item.put("companyName", companyName);
		item.put("productName", productName);
		item.put("orderItemId", orderItemId);
		item.put("rating", rating);
		item.put("content", content);

		model.addAttribute("item", item);

		model.addAttribute("contentPage", "pages/buyer/buyer_myPage_layout.jsp");
		model.addAttribute("subContentPage", "pages/buyer/review_update.jsp");

		return "buyer_layout";
	}

	/*******************************************/
	/*           카테고리 계층 정보 전체 제공   */
	/*******************************************/
	@ModelAttribute("categories")
	public List<Map<String, Object>> categories() {
		return buyerService.getCategoryHierarchy();
	}
	
	/*******************************************/
	/*                     문의				   */
	/*******************************************/
	// 내 문의(QnA) 목록 페이지
	@GetMapping("/myPage/qna")
	public String getMyQnaList(
	    @RequestParam(required = false) Long userId,
	    @RequestParam(defaultValue = "system") String tab,
	    @RequestParam(defaultValue = "1") int page,
	    @RequestParam(defaultValue = "10") int perPage,
	    Model model
	) {
		String tempId = redisTemplate.opsForValue().get("userId");
	    if (tempId == null) return "/buyer/login"; // (테스트용 하드코딩)
	    userId = Long.parseLong(tempId);
	    List<Map<String, Object>> allQnaList = buyerService.getMyQnaList(userId);

	    // 타입별 분리
	    List<Map<String, Object>> systemQnaList = new ArrayList<>();
	    List<Map<String, Object>> productQnaList = new ArrayList<>();
	    for (Map<String, Object> q : allQnaList) {
	        Object type = q.get("type");
	        if ("SYSTEM".equals(type)) systemQnaList.add(q);
	        else if ("PRODUCT".equals(type)) productQnaList.add(q);
	    }

	    // 현재 탭의 리스트만 페이징
	    List<Map<String, Object>> viewQnaList = "product".equals(tab) ? productQnaList : systemQnaList;
	    int totalCnt = viewQnaList.size();
	    int totalPage = Pagination.totalPage(viewQnaList, perPage);
	    if (page < 1) page = 1;
	    if (page > totalPage) page = totalPage > 0 ? totalPage : 1;
	    List<Map<String, Object>> myQnaList = Pagination.paging(viewQnaList, perPage, page);

	    // 상태별 카운트 (해당 탭에서만)
	    int answeredCnt = 0, waitingCnt = 0;
	    for (Map<String, Object> q : viewQnaList) {
	        String status = String.valueOf(q.get("status"));
	        if ("ANSWERED".equals(status)) answeredCnt++;
	        else if ("WAITING".equals(status)) waitingCnt++;
	    }

	    List<Integer> pageList = new ArrayList<>();
	    for (int i = 1; i <= totalPage; i++) pageList.add(i);

	    model.addAttribute("myQnaList", myQnaList);
	    model.addAttribute("activeTab", tab);
	    model.addAttribute("curPage", page);
	    model.addAttribute("perPage", perPage);
	    model.addAttribute("totalPage", totalPage);
	    model.addAttribute("totalCnt", totalCnt);
	    model.addAttribute("answeredCnt", answeredCnt);
	    model.addAttribute("waitingCnt", waitingCnt);
	    model.addAttribute("pageList", pageList);
	    model.addAttribute("userId", userId);

	    model.addAttribute("contentPage", "pages/buyer/buyer_myPage_layout.jsp");
	    model.addAttribute("subContentPage", "pages/buyer/buyer_myPage_qna.jsp");
	    return "buyer_layout";
	}

	// 상품별 문의(QnA) 목록 (상품 상세페이지에서 사용)
	@GetMapping("/products/{productId}/oneToOnes")
	public String getProductQnaList(@PathVariable Long productId, Model model) {
	    List<Map<String, Object>> qnaList = buyerService.getProductQnaList(productId);
	    model.addAttribute("qnaList", qnaList);
	    model.addAttribute("contentPage", "pages/buyer/buyer_product_detail.jsp");
	    return "buyer_layout";
	}

	// 상품 문의(QnA) 작성 폼
	@GetMapping("/products/{productId}/oneToOnes/write")
	public String writeQnaForm(@PathVariable Long productId, Model model) {
	    model.addAttribute("productId", productId);
	    model.addAttribute("contentPage", "pages/buyer/buyer_qna_write.jsp");
	    return "buyer_layout";
	}

	// 상품 문의(QnA) 작성 처리
	@PostMapping("/products/{productId}/oneToOnes")
	@ResponseBody
	public String writeQna(@PathVariable Long productId, @RequestBody Map<String, Object> map) {
	    //Long userId = map.get("userId") != null ? Long.valueOf(map.get("userId").toString()) : null;
		Long userId = checkUserId();
		if(userId == null) {
			return "pages/login";
		}
	    String type = map.get("type") != null ? map.get("type").toString() : "";
	    String content = map.get("content") != null ? map.get("content").toString() : "";
	    if (userId == null || type.isEmpty() || content.isEmpty()) throw new IllegalArgumentException("입력값 누락");

	    buyerService.writeProductQna(userId, productId, type, content);
	    return "ok";
	}
	
	// 문의(QnA) 상세 조회
	@GetMapping("/products/oneToOnes/{qnaId}")
	public String getQnaDetail(@PathVariable Long qnaId, Model model) {
	    Map<String, Object> qna = buyerService.getQnaDetail(qnaId);
	    model.addAttribute("qna", qna);
	    model.addAttribute("contentPage", "pages/buyer/buyer_qna_detail.jsp");
	    return "buyer_layout";
	}

	// 상품 문의(QnA) 수정 폼
	@GetMapping("/products/oneToOnes/{qnaId}/edit")
	public String editQnaForm(@PathVariable Long qnaId, Model model) {
	    Map<String, Object> qna = buyerService.getQnaDetail(qnaId);
	    model.addAttribute("qna", qna);
	    model.addAttribute("contentPage", "pages/buyer/buyer_qna_edit.jsp");
	    return "buyer_layout";
	}

	// 상품 문의(QnA) 수정 처리
	@PostMapping("/products/oneToOnes/{qnaId}/edit")
	public String updateQna(@PathVariable Long qnaId,
	                        @RequestParam Long userId,
	                        @RequestParam String type,
	                        @RequestParam String content) {
	    buyerService.updateQna(qnaId, userId, type, content);
	    return "redirect:/buyer/products/oneToOnes/" + qnaId;
	}

	// 상품 문의(QnA) 삭제
	@PostMapping("/products/oneToOnes/{qnaId}/delete")
	public String deleteQna(@PathVariable Long qnaId, @RequestParam Long userId) {
	    buyerService.deleteQna(qnaId, userId);
	    return "redirect:/buyer/myPage/oneToOnes?userId=" + userId;
	}

	// 시스템 문의 작성 폼
	@GetMapping("/customer/oneToOnes/write")
	public String writeSystemQnaForm(Model model, HttpSession session) {
	    Long userId = (Long) session.getAttribute("user_id");
	    model.addAttribute("userId", userId);
	    model.addAttribute("contentPage", "pages/buyer/customer_layout.jsp");
	    model.addAttribute("subContentPage", "pages/buyer/buyer_myPage_sysQna.jsp");
	    return "buyer_layout";
	}

	@PostMapping("/oneToOnes/system")
	@ResponseBody
	public String writeSystemQna(
	        @RequestBody Map<String, Object> map,
	        RedirectAttributes redirectAttributes
	) {
	    Long userId = map.get("userId") != null ? Long.valueOf(map.get("userId").toString()) : null;
	    if(userId == null) return "/buyer/login";
	    String type = map.get("type") != null ? map.get("type").toString() : "";
	    String content = map.get("content") != null ? map.get("content").toString() : "";

	    try {
	        buyerService.writeSystemQna(userId, type, content);
	        redirectAttributes.addFlashAttribute("success", true);
	        return "ok";
	    } catch (Exception e) {
	        redirectAttributes.addFlashAttribute("error", e.getMessage());
	        return "fail";
	    }
	}

	// 등록완료 안내(팝업 or 별도 JSP)
	@GetMapping("/customer/oneToOnes/write/result")
	public String writeQnaResult(Model model) {
	    model.addAttribute("contentPage", "pages/buyer/customer_qna_write_result.jsp");
	    return "buyer_layout";
	}
}
