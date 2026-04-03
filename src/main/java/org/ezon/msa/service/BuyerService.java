package org.ezon.msa.service;

import static org.ezon.msa.common.ApiEndpointConstants.INQUIRY_SERVICE_URL;
import static org.ezon.msa.common.ApiEndpointConstants.GATEWAY_URL;
import static org.ezon.msa.common.ApiEndpointConstants.ORDER_SERVICE_URL;
import static org.ezon.msa.common.ApiEndpointConstants.PRODUCT_SERVICE_URL;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

@Service
public class BuyerService {

    private final RestTemplate restTemplate;

    public BuyerService(RestTemplate restTemplate) {
        this.restTemplate = restTemplate;
    }

    // ====================================
    // 주문 관련
    // ====================================

    // 전체 주문 목록 조회 (조건별)
    public List<Map<String, Object>> getOrderList(Long userId, String startDate, String endDate, String status, String keyword) {
        String url = GATEWAY_URL + "/api/orders/users?userId=" + userId;

        if(startDate != null && endDate != null)
            url += "&startDate=" + startDate + "&endDate=" + endDate;
        if(status != null && !status.isBlank())
            url += "&status=" + status;
        if(keyword != null && !keyword.isBlank())
            url += "&keyword=" + keyword;

        ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
        return response.getBody();
    }

    // 클레임(환불/교환 등) 주문 목록 조회
    public List<Map<String, Object>> getOrderListByClaims(Long userId, String startDate, String endDate, String status, String keyword) {
        String url = GATEWAY_URL + "/api/orders/users/claims?userId=" + userId;

        if(startDate != null && endDate != null)
            url += "&startDate=" + startDate + "&endDate=" + endDate;
        if(status != null && !status.isBlank())
            url += "&status=" + status;
        if(keyword != null && !keyword.isBlank())
            url += "&keyword=" + keyword;

        ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
        return response.getBody();
    }

    // 주문 상세조회
    public Map<String, Object> getOrderDetail(String orderedNum) {
        String url = GATEWAY_URL + "/api/orders/" + orderedNum;
        ResponseEntity<Map> response = restTemplate.getForEntity(url, Map.class);
        return response.getBody();
    }

    // 내 주문 목록 (기간/상태/검색 파라미터 없이)
    public List<Map<String, Object>> getOrderList(Long userId) {
        String url = GATEWAY_URL + "/api/orders/users?userId=" + userId;
        ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
        return response.getBody();
    }

    // 구매확정된 상품 리스트 (리뷰 안 쓴 것만 필터링, 리뷰서비스 연동)
    public List<Map<String, Object>> getConfirmedPurchase(Long userId) {
        String url = ORDER_SERVICE_URL + "/items/purchase-confirmed/" + userId;
        ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
        List<Map<String, Object>> orderItemList = response.getBody();

        // 리뷰서비스에서 이미 쓴 orderItemId 목록 조회
        String reviewUrl = PRODUCT_SERVICE_URL + "/reviews/orderItemIds/" + userId;
        ResponseEntity<List> reviewResponse = restTemplate.getForEntity(reviewUrl, List.class);

        List<Long> reviewedOrderItemIds = ((List<?>) reviewResponse.getBody()).stream()
            .map(val -> ((Number) val).longValue())
            .collect(Collectors.toList());

        // 리뷰 안 쓴 아이템만 필터링
        return orderItemList.stream()
            .filter(item -> {
                Long oiId = ((Number) item.get("orderItemId")).longValue();
                return !reviewedOrderItemIds.contains(oiId);
            })
            .collect(Collectors.toList());
    }

    // ====================================
    // 상품 관련
    // ====================================

    // 상품 통합검색 (키워드만)
    public List<Map<String, Object>> searchProducts(String keyword) {
        String url = PRODUCT_SERVICE_URL + "?keyword=" + keyword;
        ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
        return response.getBody();
    }

    // 상품 통합검색/필터/정렬/카테고리 (V2)
    public List<Map<String, Object>> searchProductsV2(String keyword, Long categoryId, Integer minPrice, Integer maxPrice, Double minRating, String sort) {
        StringBuilder url = new StringBuilder(PRODUCT_SERVICE_URL + "?");
        if (keyword != null && !keyword.isBlank())
            url.append("&keyword=").append(keyword);
        if (categoryId != null)
            url.append("&categoryId=").append(categoryId);
        if (minPrice != null)
            url.append("&minPrice=").append(minPrice);
        if (maxPrice != null)
            url.append("&maxPrice=").append(maxPrice);
        if (minRating != null)
            url.append("&minRating=").append(minRating);
        if (sort != null && !sort.isBlank())
            url.append("&sort=").append(sort);

        ResponseEntity<List> response = restTemplate.getForEntity(url.toString().replace("?&", "?"), List.class);
        return response.getBody();
    }

    // 상품 전체 목록
    public List<Map<String, Object>> getProductList() {
        return getProductList(null);
    }

    // 상품 전체 목록(키워드)
    public List<Map<String, Object>> getProductList(String keyword) {
        String url = PRODUCT_SERVICE_URL;
        if (keyword != null && !keyword.isEmpty()) {
            url += "?keyword=" + keyword;
        }
        ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
        return response.getBody();
    }

    // 상품 상세 조회
    public Map<String, Object> getProductDetail(int productId) {
        String url = PRODUCT_SERVICE_URL + "/" + productId;
        ResponseEntity<Map> response = restTemplate.getForEntity(url, Map.class);
        return response.getBody();
    }

    // 카테고리별 상품
    public List<Map<String, Object>> getProductsByCategory(Long categoryId) {
        String url = PRODUCT_SERVICE_URL + "/categories/" + categoryId;
        ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
        return response.getBody();
    }

    // 카테고리 트리
    public List<Map<String, Object>> getCategoryHierarchy() {
        String url = PRODUCT_SERVICE_URL + "/categories";
        ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
        return response.getBody();
    }

    // 단일 상품 정보 (주문/결제시 등)
    public Map<String, Object> getProductById(Long productId) {
        String url = GATEWAY_URL + "/api/products/cart/" + productId;
        ResponseEntity<Map> response = restTemplate.getForEntity(url, Map.class);
        return response.getBody();
    }

    // 카트(장바구니)에서 선택상품만 조회 (ids 파라미터 등으로)
    public List<Map<String, Object>> getCartItemsByIds(Long userId, List<Long> productIds) {
        String ids = productIds.stream().map(String::valueOf).collect(Collectors.joining(","));
        String cartItemUrl = GATEWAY_URL + "/api/cart/items?userId=" + userId + "&ids=" + ids;
        ResponseEntity<List> cartRes = restTemplate.getForEntity(cartItemUrl, List.class);
        List<Map<String, Object>> cartItems = cartRes.getBody();

        String productUrl = GATEWAY_URL + "/api/products?productIds=" + ids;
        ResponseEntity<List> prodRes = restTemplate.getForEntity(productUrl, List.class);
        List<Map<String, Object>> productList = prodRes.getBody();

        // 상품정보 Map 변환
        Map<Long, Map<String, Object>> productMap = new HashMap<>();
        for (Map<String, Object> product : productList) {
            Long pid = Long.parseLong(product.get("productId").toString());
            productMap.put(pid, product);
        }

        // 장바구니 아이템에 상품정보 매핑
        for (Map<String, Object> cartItem : cartItems) {
            Long pid = Long.parseLong(cartItem.get("productId").toString());
            Map<String, Object> prod = productMap.get(pid);
            if (prod != null) {
                cartItem.put("name", prod.get("name"));
                cartItem.put("productName", prod.get("name"));
                cartItem.put("price", prod.get("price"));
                cartItem.put("discountPrice", prod.get("discountPrice"));
                cartItem.put("image", prod.get("image"));
                cartItem.put("shippingFee", prod.get("shippingFee"));
            }
        }
        return cartItems;
    }

    // 상품별 리뷰(상품상세 내) - 최신추가
    public List<Map<String, Object>> getProductReviewList(int productId) {
        String url = PRODUCT_SERVICE_URL + "/product/" + productId + "/reviews";
        ResponseEntity<Map> response = restTemplate.getForEntity(url, Map.class);
        return (List<Map<String, Object>>) response.getBody().get("reviews");
    }

    // ====================================
    // FAQ, 문의(QnA), 리뷰
    // ====================================

    // FAQ 전체 조회 (최대 5개)
    public List<Map<String, Object>> getFaqList(String userId, String role) {
        Map<String, Object> result = getFaqListPaged(userId, role, 1, 5);
        return result.get("faqList") != null ? (List<Map<String, Object>>) result.get("faqList") : List.of();
    }
    
    public List<Map<String, Object>> getNoticesList(String type) {
        Map<String, Object> result = getNoticeListPaged(type, 1, 5);
        return result.get("noticeList") != null ? (List<Map<String, Object>>) result.get("noticeList") : List.of();
    }
    
    // FAQ 페이징 조회
    public Map<String, Object> getFaqListPaged(String userId, String role, int page, int perPage) {
        String url = "http://localhost:10700/api/customer/faq?page=" + page + "&perPage=" + perPage;
        HttpHeaders headers = new HttpHeaders();
        if (userId != null) headers.add("user_id", userId);
        if (role != null) headers.add("role", role);
        HttpEntity<String> entity = new HttpEntity<>(headers);

        ResponseEntity<Map> response = restTemplate.exchange(
            url, HttpMethod.GET, entity, Map.class
        );
        Map<String, Object> body = response.getBody();

        List<Map<String, Object>> faqList = (List<Map<String, Object>>) body.get("faqList");
        int totalPage = (body.get("totalPage") != null) ? ((Number) body.get("totalPage")).intValue() : 1;
        int total = (body.get("total") != null) ? ((Number) body.get("total")).intValue() : 0;

        Map<String, Object> result = new HashMap<>();
        result.put("faqList", faqList != null ? faqList : List.of());
        result.put("totalPage", totalPage);
        result.put("total", total);
        return result;
    }
    
    // 공지사항 페이징 조회 (FAQ와 동일 패턴, MSA 구조)
    public Map<String, Object> getNoticeListPaged(String type, int page, int perPage) {
        // 실제 고객센터/공지사항 서비스 API 엔드포인트로 호출 (localhost:10700 예시)
        String url = "http://localhost:10700/api/customer/notice?type=" + type + "&page=" + page + "&perPage=" + perPage;

        HttpHeaders headers = new HttpHeaders();
        // 필요시 로그인/권한 정보 등 추가
        // (예시) headers.add("user_id", userId);
        // (예시) headers.add("role", role);

        // GET 요청 + 결과 Map으로 받기 (noticeList/totalPage 등 포함)
        ResponseEntity<Map<String, Object>> response = restTemplate.exchange(
        		url, 
        		HttpMethod.GET,
        		null,
        		new ParameterizedTypeReference<Map<String, Object>>() {}
        );
        Map<String, Object> body = response.getBody();

        // 실제로 noticeList, totalPage, total 등 key명 맞추기
        List<Map<String, Object>> noticeList = (List<Map<String, Object>>) body.get("noticeList");
        int totalPage = (body.get("totalPage") != null) ? ((Number) body.get("totalPage")).intValue() : 1;
        int total = (body.get("total") != null) ? ((Number) body.get("total")).intValue() : 0;

        Map<String, Object> result = new HashMap<>();
        result.put("noticeList", noticeList != null ? noticeList : List.of());
        result.put("totalPage", totalPage);
        result.put("total", total);

        return result;
    }


	//============= Q&A
	// 내 문의(QnA) 목록 조회
	public List<Map<String, Object>> getMyQnaList(Long userId) {
	    String url = INQUIRY_SERVICE_URL + "/user/" + userId;
	    ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
	    return response.getBody();
	}
	
	//상품별 문의 목록 조회
	public List<Map<String, Object>> getProductQnaList(Long productId) {
	    String url = INQUIRY_SERVICE_URL + "/product/" + productId;
	    ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
	    return response.getBody();
	}
	
	//문의 상세 조회
	public Map<String, Object> getQnaDetail(Long qnaId) {
	    String url = INQUIRY_SERVICE_URL + "/" + qnaId;
	    ResponseEntity<Map> response = restTemplate.getForEntity(url, Map.class);
	    return response.getBody();
	}
	
	//상품 문의 작성
	public void writeProductQna(Long userId, Long productId, String type, String content) {
	    String url = INQUIRY_SERVICE_URL + "/products/" + productId + "?userId=" + userId;
	    Map<String, Object> req = new HashMap<>();
	    req.put("type", type);
	    req.put("content", content);

	    HttpHeaders headers = new HttpHeaders();
	    headers.setContentType(MediaType.APPLICATION_JSON);
	    HttpEntity<Map<String, Object>> entity = new HttpEntity<>(req, headers);

	    restTemplate.postForEntity(url, entity, Void.class);
	}
	
	//시스템 문의 작성
	public void writeSystemQna(Long userId, String type, String content) {
	    String url = INQUIRY_SERVICE_URL + "/system?userId=" + userId;
	    Map<String, Object> req = new HashMap<>();
	    req.put("type", type);
	    req.put("content", content);
	    HttpHeaders headers = new HttpHeaders();
	    headers.setContentType(MediaType.APPLICATION_JSON);
	    HttpEntity<Map<String, Object>> entity = new HttpEntity<>(req, headers);
	    restTemplate.postForEntity(url, entity, Void.class);
	}

	//문의 수정
	public void updateQna(Long qnaId, Long userId, String type, String content) {
	    String url = INQUIRY_SERVICE_URL + "/" + qnaId;
	    Map<String, Object> req = new HashMap<>();
	    req.put("userId", userId);
	    req.put("type", type);
	    req.put("content", content);
	    restTemplate.put(url, req);
	}
	
	//믄의 삭제
	public void deleteQna(Long qnaId, Long userId) {
	    String url = INQUIRY_SERVICE_URL + "/" + qnaId + "?userId=" + userId;
	    restTemplate.delete(url);
	}

    // 리뷰 - 내가 쓴 리뷰 목록
    public List<Map<String, Object>> getUserReviewList(Long userId) {
        String url = PRODUCT_SERVICE_URL + "/" + userId + "/reviews";
        ResponseEntity<Map> response = restTemplate.getForEntity(url, Map.class);
        return (List<Map<String, Object>>) response.getBody().get("reviews");
    }

    // 리뷰 등록
    public void registerReview(Map<String, Object> params) {
        String url = PRODUCT_SERVICE_URL + "/reviews/save";
        restTemplate.postForEntity(url, params, Void.class);
    }

    // 리뷰 수정
    public void updateReview(Map<String, Object> params) {
        String url = PRODUCT_SERVICE_URL + "/reviews/update/save";
        restTemplate.postForEntity(url, params, Void.class);
    }

    // 리뷰 삭제
    public void deleteReview(Long reviewId) {
        String url = PRODUCT_SERVICE_URL + "/" + reviewId + "/delete";
        restTemplate.delete(url);
    }

}
