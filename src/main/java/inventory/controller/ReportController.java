package inventory.controller;

import inventory.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import javax.servlet.http.HttpSession;

@Controller
public class ReportController {

    @Autowired
    private ProductService productService;

    @GetMapping("/report/top-selling")
    public String topSelling(Model model, HttpSession session) {
        // Kiểm tra đăng nhập
        if (session.getAttribute("userInfo") == null) {
            return "redirect:/login";
        }

        // Lấy top 10 sản phẩm

        model.addAttribute("products", productService.getTopSellingProducts(10));

        // Thêm title cho trang
        model.addAttribute("title", "Top 10 Sản Phẩm Bán Chạy");

        return "top-selling";
    }
}