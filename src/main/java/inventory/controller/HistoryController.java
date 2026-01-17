package inventory.controller;

import inventory.service.HistoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import javax.servlet.http.HttpSession;

@Controller
public class HistoryController {

    @Autowired
    private HistoryService historyService;

    @GetMapping("/history")
    public String viewHistory(Model model, HttpSession session) {

        // Kiểm tra đăng nhập trước khi xem lịch sử
        if (session.getAttribute("userInfo") == null) {
            return "redirect:/login";
        }

        // Gọi qua Service thay vì gọi trực tiếp DAO
        model.addAttribute("histories", historyService.findAll());
        return "history-list";
    }
}