package org.ezon.msa.service;

import static org.ezon.msa.common.ApiEndpointConstants.DELIVERY_SERVICE_URL;
import static org.ezon.msa.common.ApiEndpointConstants.GATEWAY_URL;
import static org.ezon.msa.common.ApiEndpointConstants.PRODUCT_SERVICE_URL;
import static org.ezon.msa.common.ApiEndpointConstants.INQUIRY_SERVICE_URL;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.stream.Collectors;

import org.ezon.msa.common.ApiEndpointConstants;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.HttpMethod;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.multipart.MultipartFile;

@Service
public class SellerService {

	private final RestTemplate restTemplate;

	public SellerService(RestTemplate restTemplate) {
		this.restTemplate = restTemplate;
	}

	// ================================
	// 주소지 관리
	// ================================

	// 게이트웨이 경유(페이징 포함)
	public Map<String, Object> getSellerAddresses(Long userId, int pageNum) {
		String url = GATEWAY_URL + "/api/delivery/seller?userId=" + userId + "&pageNum=" + pageNum;
		ResponseEntity<Map<String, Object>> response = restTemplate.exchange(url, HttpMethod.GET, null,
				new ParameterizedTypeReference<Map<String, Object>>() {
				});
		Map<String, Object> body = response.getBody();
		System.out.println(body);
		return (body != null) ? body : Map.of();
	}

	// 딜리버리 직접 조회(페이징 포함)
	public Map<String, Object> getSellerAddresses(int userId, int pageNum) {
		String url = DELIVERY_SERVICE_URL + "/seller?userId=" + userId + "&pageNum=" + pageNum;
		ResponseEntity<Map> response = restTemplate.getForEntity(url, Map.class);
		Map<String, Object> body = response.getBody();
		return (body != null) ? body : Map.of();
	}

	// 딜리버리에서 List 반환 받을 때 (페이징X)
	public List<Map<String, Object>> getSellerAddresses(int userId) {
		String url = DELIVERY_SERVICE_URL + "/seller?userId=" + userId;
		ResponseEntity<Object> response = restTemplate.getForEntity(url, Object.class);

		Object body = response.getBody();
		if (body instanceof List) {
			return (List<Map<String, Object>>) body;
		} else if (body instanceof Map) {
			return List.of((Map<String, Object>) body);
		} else {
			return new ArrayList<>();
		}
	}

	// 주소지 등록 (게이트웨이)
	public Map<String, Object> registerSellerAddress(Map<String, Object> requestData) {
		String url = GATEWAY_URL + "/api/delivery/seller";
		return restTemplate.postForObject(url, requestData, Map.class);
	}

	// 주소지 등록 (딜리버리 직접)
	public Map<String, Object> registerSellerAddressDirect(Map<String, Object> requestData) {
		String url = DELIVERY_SERVICE_URL + "/seller";
		return restTemplate.postForObject(url, requestData, Map.class);
	}

	// 주소지 수정 (게이트웨이)
	public void updateSellerAddress(int id, Map<String, Object> requestData) {
		String url = GATEWAY_URL + "/api/delivery/seller/" + id;
		restTemplate.put(url, requestData);
	}

	// 주소지 수정 (딜리버리 직접)
	public void updateSellerAddressDirect(int id, Map<String, Object> requestData) {
		String url = DELIVERY_SERVICE_URL + "/seller/" + id;
		restTemplate.put(url, requestData);
	}

	// 주소지 삭제 (게이트웨이)
	public void deleteSellerAddress(int id) {
		String url = GATEWAY_URL + "/api/delivery/seller/" + id;
		restTemplate.delete(url);
	}

	// 주소지 삭제 (딜리버리 직접)
	public void deleteSellerAddressDirect(int id) {
		String url = DELIVERY_SERVICE_URL + "/seller/" + id;
		restTemplate.delete(url);
	}

	// ================================
	// 상품 관리
	// ================================

	// 내 상품 전체 조회
	public List<Map<String, Object>> getSellerProductList(long userId) {
		String url = PRODUCT_SERVICE_URL + "/seller?userId=" + userId + "&role=SELLER";
		ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
		return response.getBody();
	}

	// 내 상품 검색/필터
	public List<Map<String, Object>> getSellerProductListFiltered(Long userId, String keyword, Long categoryId) {
		StringBuilder url = new StringBuilder(PRODUCT_SERVICE_URL + "/seller?userId=" + userId + "&role=SELLER");
		if (keyword != null && !keyword.isBlank())
			url.append("&keyword=").append(keyword);
		if (categoryId != null)
			url.append("&categoryId=").append(categoryId);
		ResponseEntity<List> response = restTemplate.getForEntity(url.toString(), List.class);
		return response.getBody();
	}

	// 내 상품 키워드 검색(별도)
	public List<Map<String, Object>> searchMyProducts(Long userId, String keyword, Long categoryId) {
		StringBuilder url = new StringBuilder(PRODUCT_SERVICE_URL + "/seller?userId=" + userId);
		if (keyword != null && !keyword.isBlank())
			url.append("&keyword=").append(keyword);
		if (categoryId != null)
			url.append("&categoryId=").append(categoryId);
		ResponseEntity<List> response = restTemplate.getForEntity(url.toString(), List.class);
		return response.getBody();
	}

	// 상품 상세 조회(판매자)
	public Map<String, Object> getProductById(Long productId, Long userId, String role) {
		String url = PRODUCT_SERVICE_URL + "/" + productId + "/seller?userId=" + userId + "&role=" + role;
		ResponseEntity<Map> response = restTemplate.getForEntity(url, Map.class);
		return response.getBody();
	}

	// [상품 등록]
	public void createProduct(Map<String, Object> params, List<String> imageUrls) {
	    String url = PRODUCT_SERVICE_URL + "/seller";
	    
	    params.put("imageUrls", imageUrls);
	    
	    restTemplate.postForEntity(url, params, Void.class);
	}

	// [상품 수정]
	public void editProduct(Long productId, Map<String, Object> params, List<String> imageUrls) {
	    String url = PRODUCT_SERVICE_URL + "/" + productId + "/seller";
	    
	    if (imageUrls != null && !imageUrls.isEmpty()) {
	        params.put("imageUrls", imageUrls);
	    }
	    
	    restTemplate.put(url, params);
	}

	// [상품 삭제]
	public void deleteProduct(Long productId, Long userId, String role) {
	    String url = PRODUCT_SERVICE_URL + "/" + productId + "/seller?userId=" + userId + "&role=" + role;
	    restTemplate.delete(url);
	}

	// 상품 재고 조회
	public int getInventory(Long productId) {
		String url = PRODUCT_SERVICE_URL + "/" + productId + "/seller/inventory";
		ResponseEntity<Map> response = restTemplate.getForEntity(url, Map.class);
		return (int) response.getBody().get("stock_quantity");
	}

	// 상품 재고 변경
	public void updateInventory(Long productId, int stockQuantity) {
		String url = PRODUCT_SERVICE_URL + "/" + productId + "/seller/inventory";
		Map<String, Object> req = Map.of("stock_quantity", stockQuantity);
		restTemplate.put(url, req);
	}

	// ================================
	// 카테고리
	// ================================

	public List<Map<String, Object>> getCategoryHierarchy() {
		String url = PRODUCT_SERVICE_URL + "/categories";
		ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
		return response.getBody();
	}

	// ================================
	// 이미지 업로드
	// ================================

	public String saveImageAndGetUrl(MultipartFile image) throws IOException {
		String uploadDir = "src/main/resources/static/upload";
		String fileName = UUID.randomUUID() + "_" + image.getOriginalFilename();
		Path filePath = Paths.get(uploadDir, fileName);
		Files.createDirectories(filePath.getParent());
		Files.copy(image.getInputStream(), filePath, StandardCopyOption.REPLACE_EXISTING);
		return "/upload/" + fileName;
	}

	// ========QNA
	// QnA 리스트 (판매자)
	public List<Map<String, Object>> getQnaListForSellerFiltered(Long sellerId, String keyword, String status,
			String period, String startDate, // ← 추가
			String endDate // ← 추가
	) {
		String url = INQUIRY_SERVICE_URL + "/search/seller?sellerId=" + sellerId;
		if (keyword != null && !keyword.isBlank())
			url += "&keyword=" + keyword;
		if (status != null && !status.isBlank())
			url += "&status=" + status;
		ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
		List<Map<String, Object>> list = response.getBody();
		if (list == null)
			list = new ArrayList<>();

		// 1. 날짜 입력값 우선, 없으면 period 해석
		java.time.LocalDate sDate = null, eDate = null;
		if (startDate != null && !startDate.isBlank() && endDate != null && !endDate.isBlank()) {
			// yyyy.mm.dd or yyyy-MM-dd
			String s = startDate.replace(".", "-");
			String e = endDate.replace(".", "-");
			sDate = java.time.LocalDate.parse(s);
			eDate = java.time.LocalDate.parse(e);
		} else if (period != null && !period.isBlank()) {
			java.time.LocalDate today = java.time.LocalDate.now();
			if ("today".equals(period)) {
				sDate = today;
				eDate = today;
			} else if ("7days".equals(period)) {
				sDate = today.minusDays(6);
				eDate = today;
			} else if ("30days".equals(period)) {
				sDate = today.minusDays(29);
				eDate = today;
			}
		}

		if (sDate != null && eDate != null) {
			final java.time.LocalDate fStartDate = sDate;
			final java.time.LocalDate fEndDate = eDate;
			list = list.stream().filter(q -> {
				Object createdAtObj = q.get("createdAt");
				if (createdAtObj == null)
					return false;
				String createdAtStr = createdAtObj.toString().substring(0, 10); // "2025-06-30T09:16:18"
				java.time.LocalDate createdAtDate;
				try {
					createdAtDate = java.time.LocalDate.parse(createdAtStr);
				} catch (Exception e) {
					return false;
				}
				return !createdAtDate.isBefore(fStartDate) && !createdAtDate.isAfter(fEndDate);
			}).collect(Collectors.toList());
		}
		return list;
	}

	// 제품별(QnA) 문의 목록 가져오기
	public List<Map<String, Object>> getQnaListByProduct(Long productId) {
		String url = ApiEndpointConstants.INQUIRY_SERVICE_URL + "/product/" + productId;
		ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
		List<Map<String, Object>> list = response.getBody();
		return list != null ? list : new ArrayList<>();
	}

	// QnA 상세
	public Map<String, Object> getQnaDetail(Long qnaId) {
		String url = ApiEndpointConstants.INQUIRY_SERVICE_URL + "/" + qnaId;
		return restTemplate.getForEntity(url, Map.class).getBody();
	}

	// 답변 등록
	public void answerQna(Long qnaId, Long sellerId, String answerContent) {
		String url = ApiEndpointConstants.INQUIRY_SERVICE_URL + "/" + qnaId + "/answer?userId=" + sellerId;
		Map<String, Object> req = Map.of("answerContent", answerContent);
		restTemplate.postForEntity(url, req, Void.class);
	}

	// 답변 수정
	public void updateAnswer(Long qnaId, Long sellerId, String answerContent) {
		String url = ApiEndpointConstants.INQUIRY_SERVICE_URL + "/" + qnaId + "/answer?userId=" + sellerId;
		Map<String, Object> req = Map.of("answerContent", answerContent);
		restTemplate.put(url, req);
	}

	// 답변 삭제
	public void deleteAnswer(Long qnaId, Long sellerId) {
		String url = ApiEndpointConstants.INQUIRY_SERVICE_URL + "/" + qnaId + "/answer?userId=" + sellerId;
		restTemplate.delete(url);
	}

	// 시스템 문의 목록 조회
	public List<Map<String, Object>> getSellerSysQnaList(Long userId) {
		String url = ApiEndpointConstants.INQUIRY_SERVICE_URL + "/system?userId=" + userId;
		ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
		List<Map<String, Object>> list = response.getBody();
		return list != null ? list : new ArrayList<>();
	}

	// 판매자 시스템 문의 작성
	public void createSellerSysQna(Long userId, String qnaType, String content) {
		String url = ApiEndpointConstants.INQUIRY_SERVICE_URL + "/system?userId=" + userId;
		Map<String, Object> req = Map.of("type", qnaType, "content", content);
		restTemplate.postForEntity(url, req, Void.class);
	}

	// 시스템 문의 수정
	public void updateSellerSysQna(Long userId, Long qnaId, String qnaType, String content) {
		String url = ApiEndpointConstants.INQUIRY_SERVICE_URL + "/" + qnaId + "?userId=" + userId;
		Map<String, Object> req = Map.of("type", qnaType, "content", content);
		restTemplate.put(url, req);
	}

	// =========== 리뷰 ===========
	// 내 상품의 리뷰 조회
	public List<Map<String, Object>> getSellerReviewList(long userId) {
		// 1. 나의 상품 리스트 불러오기
		String url = PRODUCT_SERVICE_URL + "/seller?userId=" + userId + "&role=SELLER";
		ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
		List<Map<String, Object>> productList = response.getBody();

		// productId → productName 맵 만들기
		Map<Long, String> productNameMap = productList.stream().collect(
				Collectors.toMap(p -> Long.parseLong(p.get("productId").toString()), p -> p.get("name").toString()));

		// 리뷰 모으기
		List<Map<String, Object>> allReviews = new ArrayList<>();
		for (Long productId : productNameMap.keySet()) {
			String reviewUrl = PRODUCT_SERVICE_URL + "/" + productId + "/reviews";
			ResponseEntity<Map> reviewResponse = restTemplate.getForEntity(reviewUrl, Map.class);

			Map<String, Object> body = reviewResponse.getBody();
			if (body != null && body.get("reviews") instanceof List) {
				List<Map<String, Object>> reviews = (List<Map<String, Object>>) body.get("reviews");

				for (Map<String, Object> review : reviews) {
					review.put("productName", productNameMap.get(productId)); // 이름 추가
					allReviews.add(review);
				}
			}
		}

		return allReviews;
	}
}
