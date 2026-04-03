package org.ezon.msa.controller;

import java.util.List;
import java.util.Map;

import org.ezon.msa.common.Pagination;
import org.ezon.msa.service.BuyerService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class HomeController {

    @Autowired
    private BuyerService buyerService;

    @GetMapping(value = {"/", "/buyer", "/buyer/"})
    public String main(@RequestParam(defaultValue = "1") int page, Model model) {
        if (page < 1) page = 1;
        List<Map<String, Object>> allProductList = buyerService.getProductList();
        System.out.println("allProductList: " + allProductList);
        // 페이징!
        List<Map<String, Object>> pagedList = Pagination.paging(allProductList, 48, page);
        
        int totalPage = Pagination.totalPage(allProductList, 50);
        if (totalPage < 1) totalPage = 1;
        model.addAttribute("curPage", page);
        model.addAttribute("totalPage", totalPage);
        model.addAttribute("total", allProductList.size());
        model.addAttribute("productList", pagedList);
        model.addAttribute("contentPage", "pages/buyer/buyer_main.jsp");
        return "buyer_layout";
    }

    // 통합 검색
    @GetMapping("/search")
    public String searchProducts(@RequestParam String keyword, Model model) {
        List<Map<String, Object>> productList = buyerService.searchProducts(keyword);
        model.addAttribute("productList", productList);
        model.addAttribute("contentPage", "pages/buyer/buyer_product_list.jsp");
        return "buyer_layout";
    }

    // 상품 목록 조회 (검색/필터)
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
        List<Map<String, Object>> allList = buyerService.searchProductsV2(
            keyword, categoryId, minPrice, maxPrice, minRating, sort
        );
        int totalPage = Pagination.totalPage(allList, Pagination.PER_PAGE);
        List<Map<String, Object>> productList = Pagination.paging(allList, Pagination.PER_PAGE, page);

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
        model.addAttribute("contentPage", "pages/buyer/buyer_product_list.jsp");
        return "buyer_layout";
    }

    // 상품 상세 보기
    @GetMapping("/products/{productId}")
    public String getProductDetail(@PathVariable int productId, Model model) {
        Map<String, Object> productDetail = buyerService.getProductDetail(productId);
        model.addAttribute("productDetail", productDetail);
        model.addAttribute("categoryPath", productDetail.get("categoryPath"));
        model.addAttribute("contentPage", "pages/buyer/buyer_product_detail.jsp");
        return "buyer_layout";
    }

    // 카테고리별 상품
    @GetMapping("/products/categories/{categoryId}")
    public String getProductsByCategory(@PathVariable Long categoryId, Model model) {
        List<Map<String, Object>> productList = buyerService.getProductsByCategory(categoryId);
        model.addAttribute("productList", productList);
        model.addAttribute("contentPage", "pages/buyer/buyer_product_list.jsp");
        return "buyer_layout";
    }

    @ModelAttribute("categories")
    public List<Map<String, Object>> categories() {
        List<Map<String, Object>> categories = buyerService.getCategoryHierarchy();
        System.out.println("categories : " + categories); // 이거 무조건 찍혀야 함
        return categories;
    }
}
