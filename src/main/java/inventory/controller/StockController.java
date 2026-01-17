package inventory.controller;

import inventory.service.StockService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import javax.servlet.http.HttpSession;

@Controller
public class StockController {

    @Autowired
    private StockService stockService;

    @GetMapping("/stock")
    public String viewStock(Model model, HttpSession session) {

        // 1. Kiểm tra đăng nhập (Bảo mật)
        if (session.getAttribute("userInfo") == null) {
            return "redirect:/login";
        }

        // 2. Lấy dữ liệu từ Service và gửi sang View
        model.addAttribute("stocks", stockService.getAll());

        // Trả về file stock-list.jsp
        return "stock-list";
    }
}