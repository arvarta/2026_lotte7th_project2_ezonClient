package org.ezon.msa.controller;

import java.util.Map;

import org.springframework.core.io.ByteArrayResource;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.LinkedMultiValueMap;
import org.springframework.util.MultiValueMap;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.RestClientException;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/api/profile/users")
@RequiredArgsConstructor
public class ProfileController {

    private final RestTemplate restTemplate;
    private final RedisTemplate<String, String> redisTemplate;
    private final ObjectMapper objectMapper;

    private static final String AUTH_BASE = "http://localhost:10000/profile/users";

    /** 1) /api/profile/users → /me 로 리다이렉트 */
    @GetMapping
    public String redirectToMe() {
        return "redirect:/api/profile/users/me";
    }

    /** 2) GET /api/profile/users/me → 프로필 조회 & 화면 렌더링 */
    @GetMapping("/me")
    public String showProfileManagement(HttpSession session, Model model) {
        try {
        	Long userId = Long.parseLong(redisTemplate.opsForValue().get("userId"));
        	System.out.println(userId);
        	String resp = restTemplate.getForObject(AUTH_BASE + "/" + userId, String.class);
            JsonNode profile = objectMapper.readTree(resp);

            model.addAttribute("profile", profile);
            model.addAttribute("contentPage", "pages/buyer/buyer_myPage_layout.jsp");
            model.addAttribute("subContentPage", "pages/profileManagement.jsp");
            return "buyer_layout";

        } catch (Exception e) {
        	System.out.println("[문제 발생] : " + e.getMessage());
            e.printStackTrace();
            return "redirect:/";
        }
    }
    
    /** 3) PUT /api/profile/users/me/edit → 뷰 랜더링 */
    @GetMapping("/me/edit")
    public String goEdit(HttpSession session, Model model) {
    	 try {
    		 Long userId = Long.parseLong(redisTemplate.opsForValue().get("userId"));

             String resp = restTemplate.getForObject(AUTH_BASE + "/" + userId, String.class);
             JsonNode profile = objectMapper.readTree(resp);

             model.addAttribute("profile", profile);
             model.addAttribute("contentPage", "pages/buyer/buyer_myPage_layout.jsp");
             model.addAttribute("subContentPage", "pages/my_page.jsp");
             return "buyer_layout";

         } catch (Exception e) {
             e.printStackTrace();
             return "redirect:/";
         }
    }
    
    /** 3) PUT /api/profile/users/me/edit → 변경 처리 */
    @PutMapping("/me/edit")
    public String updateProfile(
            HttpSession session,
            @RequestParam String tel,
            RedirectAttributes red) {
        try {
        	Long userId = Long.parseLong(redisTemplate.opsForValue().get("userId"));

            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            Map<String,String> body = Map.of("tel", tel);
            HttpEntity<Map<String,String>> req = new HttpEntity<>(body, headers);

            restTemplate.put(AUTH_BASE + "/" + userId, req);

            red.addFlashAttribute("message", "회원정보가 성공적으로 수정되었습니다.");
        } catch (Exception e) {
            e.printStackTrace();
            red.addFlashAttribute("error", "정보 수정 중 오류가 발생했습니다.");
        }
        return "redirect:/api/profile/users/me";
    }
    
    @DeleteMapping("/me") // 경로와 메소드 변경
    public ResponseEntity<Map<String,String>> deleteAccount(@RequestBody Map<String, String> json,
    	HttpSession session) {

        log.info("======================================================");
        log.info(">>>>>> /api/profile/users/me/delete POST 요청 진입 <<<<<<");
        log.info("======================================================");

        Long userId = Long.parseLong(redisTemplate.opsForValue().get("userId"));
        String password = json.get("password");
        if (password == null || password.isBlank()) {
            return ResponseEntity.badRequest().body(Map.of("error", "비밀번호를 입력해주세요."));
        }

        try {
            // [수정] 백엔드 API 호출 URL 변경
            String backendApiUrl = "http://localhost:10000/profile/users/" + userId;
            System.out.println("백엔드 API 호출 시작 (POST). URL: " + backendApiUrl);

            Map<String, Object> body = Map.of("userId", userId, "password", password);
            
            // [수정] HttpMethod.DELETE -> HttpMethod.POST
            restTemplate.exchange(
                backendApiUrl,
                HttpMethod.POST,
                new HttpEntity<>(body),
                Void.class
            );

            System.out.println(">>>>>> 백엔드 API 호출 성공. 회원 탈퇴 완료. userId: " + userId);
            redisTemplate.delete("userId");
            redisTemplate.delete("userName");
            redisTemplate.delete("userRole");
            session.invalidate();
            return ResponseEntity.ok(Map.of("message", "회원 탈퇴가 완료되었습니다."));

        } catch (HttpClientErrorException e) {
            String responseBody = e.getResponseBodyAsString();
            log.error(">>>>>> [HttpClientErrorException] 백엔드가 클라이언트 오류(4xx) 응답. 상태코드: {}, 응답: {}", e.getStatusCode(), responseBody, e);
            return ResponseEntity.status(e.getStatusCode()).body(Map.of("error", "입력 정보를 확인해주세요. (오류: " + e.getStatusCode() + ")"));

        } catch (RestClientException e) {
            log.error(">>>>>> [RestClientException] 백엔드 API 연결 실패!", e);
            return ResponseEntity.status(500).body(Map.of("error", "백엔드 서버에 연결할 수 없습니다."));
            
        } catch (Exception e) {
            log.error(">>>>>> [Exception] 회원 탈퇴 처리 중 알 수 없는 오류 발생", e);
            return ResponseEntity.status(500).body(Map.of("error", "알 수 없는 오류로 탈퇴에 실패했습니다."));
        }
    }
    
    @GetMapping("/me/avatar")
    public String showAvatarEditPage(Model model) {
        try {
            String tempId = redisTemplate.opsForValue().get("userId");
            if(tempId == null) {
            	return "/buyer/login";
            }
            Long userId = Long.parseLong(tempId);
            model.addAttribute("loginUserId", userId);

            String resp = restTemplate.getForObject("http://localhost:10000/profile/users/" + userId, String.class);
            JsonNode profile = objectMapper.readTree(resp);

            model.addAttribute("profile", profile); 
            log.info("[[profile]]" + profile);

            model.addAttribute("contentPage", "pages/buyer/buyer_myPage_layout.jsp");
            model.addAttribute("subContentPage", "pages/edit_profile_image.jsp");
            return "buyer_layout";

        } catch (Exception e) {
            log.error("프로필 이미지 수정 페이지 로딩 중 오류 발생", e);
            return "redirect:/api/profile/users/me";
        }
    }
    
    @PostMapping("/me/avatar")
    public String updateAvatar(
            @RequestParam MultipartFile profileImageFile,
            RedirectAttributes red) {

        try {
        	String tempId = redisTemplate.opsForValue().get("userId");
            if(tempId == null) {
            	return "/buyer/login";
            }
            Long userId = Long.parseLong(tempId);

            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.MULTIPART_FORM_DATA);

            MultiValueMap<String, Object> body = new LinkedMultiValueMap<>();

            ByteArrayResource fileResource = new ByteArrayResource(profileImageFile.getBytes()) {
                @Override
                public String getFilename() {
                    return profileImageFile.getOriginalFilename();
                }
            };
            body.add("profileImageFile", fileResource);

            HttpEntity<MultiValueMap<String, Object>> requestEntity = new HttpEntity<>(body, headers);

            String url = AUTH_BASE + "/" + userId + "/avatar";
            ResponseEntity<String> response = restTemplate.exchange(
                    url,
                    HttpMethod.POST,
                    requestEntity,
                    String.class
            );
            if (response.getStatusCode().is2xxSuccessful()) {
                red.addFlashAttribute("message", "프로필 이미지가 성공적으로 변경되었습니다.");
            } else {
                JsonNode errorNode = objectMapper.readTree(response.getBody());
                red.addFlashAttribute("error", errorNode.get("error").asText("이미지 변경에 실패했습니다."));
            }

        } catch (HttpClientErrorException e) {
            log.error("프로필 이미지 업데이트 API 호출 실패: {}", e.getResponseBodyAsString(), e);
            red.addFlashAttribute("error", "이미지 변경 처리 중 오류가 발생했습니다. (파일 형식, 크기 등 확인)");
        } catch (Exception e) {
            log.error("프로필 이미지 업데이트 중 시스템 오류 발생", e);
            red.addFlashAttribute("error", "시스템 오류로 이미지 변경에 실패했습니다.");
        }

        return "redirect:/api/profile/users/me";
    }
}
