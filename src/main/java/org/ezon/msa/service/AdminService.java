package org.ezon.msa.service;

import static org.ezon.msa.common.ApiEndpointConstants.INQUIRY_SERVICE_URL;
import static org.ezon.msa.common.ApiEndpointConstants.PRODUCT_SERVICE_URL;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.ezon.msa.common.ApiEndpointConstants;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

@Service
public class AdminService {

    private final RestTemplate restTemplate;

    public AdminService(RestTemplate restTemplate) {
        this.restTemplate = restTemplate;
    }

    // 1. 관리자 전체 상품 목록 (상태 무관)
    public List<Map<String, Object>> getAllProducts() {
        String url = PRODUCT_SERVICE_URL + "/admin/all"; // 또는 /products?admin=true
        ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
        return response.getBody();
    }

    // 2. 관리자 승인 대기 상품 목록
    public List<Map<String, Object>> getPendingProducts() {
        String url = PRODUCT_SERVICE_URL + "/admin/pending";
        ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
        return response.getBody();
    }

    // 3. 상품 승인
    public void approveProduct(Long productId) {
        String url = PRODUCT_SERVICE_URL + "/" + productId + "/approve?adminId=1&role=ADMIN";
        restTemplate.postForEntity(url, null, Void.class);
    }

    // 4. 상품 거절
    public void rejectProduct(Long productId) {
        String url = PRODUCT_SERVICE_URL + "/" + productId + "/reject?adminId=1&role=ADMIN";
        restTemplate.postForEntity(url, null, Void.class);
    }
    
    // 대기 상태로 전환
    public void setPending(Long productId) {
        String url = PRODUCT_SERVICE_URL + "/" + productId + "/pending?adminId=1&role=ADMIN";
        restTemplate.postForEntity(url, null, Void.class);
    }
    
    // 공지사항 페이징 조회
    public Map<String, Object> getNoticeListPaged(String type, int page, int perPage) {
        String url = "http://localhost:10700/api/customer/notice?type=" + type + "&page=" + page + "&perPage=" + perPage;

        HttpEntity<String> entity = new HttpEntity<>(null);

        ResponseEntity<Map> response = restTemplate.exchange(
            url, HttpMethod.GET, entity, Map.class
        );
        Map<String, Object> body = response.getBody();

        List<Map<String, Object>> noticeList = (List<Map<String, Object>>) body.get("noticeList");
        int totalPage = (body.get("totalPage") != null) ? ((Number) body.get("totalPage")).intValue() : 1;
        int total = (body.get("total") != null) ? ((Number) body.get("total")).intValue() : 0;

        Map<String, Object> result = new HashMap<>();
        result.put("noticeList", noticeList != null ? noticeList : List.of());
        result.put("totalPage", totalPage);
        result.put("total", total);

        return result;
    }
 // 문의 목록 (검색/페이징)
 	public List<Map<String, Object>> getQnaList(String keyword, int page, int perPage) {
 		String url = INQUIRY_SERVICE_URL + "/search/admin?keyword=" + keyword + "&page=" + page + "&perPage=" + perPage;
 		ResponseEntity<List> response = restTemplate.getForEntity(url, List.class);
 		return response.getBody();
 	}

 	// [문의 상세 조회] 관리자 상세 조회
 	public Map<String, Object> getQnaDetail(Long qnaId) {
 		String url = INQUIRY_SERVICE_URL + "/" + qnaId; // ex: http://localhost:10600/api/oneToOnes/12
 		ResponseEntity<Map> response = restTemplate.getForEntity(url, Map.class);
 		return response.getBody();
 	}

 	// 답변 등록
 	public void answerQna(Long qnaId, Long adminId, String answerContent) {
 	    String url = ApiEndpointConstants.INQUIRY_SERVICE_URL + "/" + qnaId + "/answer?userId=" + adminId;
 	    Map<String, Object> req = new HashMap<>();
 	    req.put("answerContent", answerContent);
 	    HttpHeaders headers = new HttpHeaders();
 	    headers.setContentType(MediaType.APPLICATION_JSON);
 	    HttpEntity<Map<String, Object>> entity = new HttpEntity<>(req, headers);
 	    restTemplate.postForEntity(url, entity, Void.class);
 	}

 	// [답변 수정]
 	public void updateAnswer(Long qnaId, Long adminId, String answerContent) {
 		String url = INQUIRY_SERVICE_URL + "/" + qnaId + "/answer?userId=" + adminId;
 		Map<String, Object> req = new HashMap<>();
 		req.put("answerContent", answerContent);
 		HttpHeaders headers = new HttpHeaders();
 		headers.setContentType(MediaType.APPLICATION_JSON);
 		HttpEntity<Map<String, Object>> entity = new HttpEntity<>(req, headers);
 		restTemplate.put(url, entity);
 	}
 	
 	// [답변 삭제]
     public void deleteAnswer(Long qnaId, Long adminId) {
         String url = INQUIRY_SERVICE_URL + "/" + qnaId + "/answer?userId=" + adminId;
         restTemplate.delete(url); // userId는 필요하면 파라미터 추가
     }

	public int getWaitSettleCount() {
		String url = "http://localhost:10800/api/settlement/admin/wait";
		return restTemplate.getForObject(url, List.class).size();
	}

	public int getWaitQnaCount() {
		String url = "http://localhost:10600/api/oneToOnes/search/admin";
		return restTemplate.getForObject(url, List.class).size();
	}
}
