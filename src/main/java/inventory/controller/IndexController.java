package inventory.controller;

import inventory.model.ProductInfo;
import inventory.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
public class IndexController {

    @Autowired
    private ProductService productService;

    // @Autowired


    @GetMapping({"/", "/index"})
    public String indexPage(Model model, HttpSession session,
                            @RequestParam(value = "search", required = false) String search,
                            @RequestParam(value = "page", defaultValue = "1") int page) {

        // 1. Kiểm tra session đăng nhập (Bắt buộc)
        if (session.getAttribute("userInfo") == null) {
            return "redirect:/login";
        }

        // 2. Logic lấy dữ liệu sản phẩm cho trang chủ
        int limit = 10;
        List<ProductInfo> products;
        long totalProducts;

        // Nếu có từ khóa tìm kiếm
        if (search != null && !search.trim().isEmpty()) {
            products = productService.findProduct(search);
            totalProducts = products.size();
            model.addAttribute("search", search);
        } else {
            // Nếu không tìm kiếm -> Lấy tất cả theo phân trang
            products = productService.getProductsPaging(page, limit);
            totalProducts = productService.countTotalProducts();
        }

        // 3. Tính tổng số trang
        int totalPages = (int) Math.ceil((double) totalProducts / limit);

        // 4. Gửi dữ liệu sang JSP
        model.addAttribute("products", products);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("currentPage", page);

        // Thêm tiêu đề trang
        model.addAttribute("title", "Trang chủ - Quản lý kho");

        return "index"; // Trả về file index.jsp
    }


}