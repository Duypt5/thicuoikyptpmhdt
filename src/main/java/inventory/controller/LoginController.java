package inventory.controller;

import inventory.model.Auth;
import inventory.model.User;
import inventory.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
public class LoginController {

    @Autowired
    private UserService userService;

    @GetMapping("/login")
    public String loginPage() {
        return "login"; // Trả về view login.jsp
    }

    @PostMapping("/processLogin")
    public String processLogin(@RequestParam("username") String user,
                               @RequestParam("password") String pass,
                               HttpSession session, Model model) {

        // 1. Kiểm tra đăng nhập
        User loggedInUser = userService.login(user, pass);

        if (loggedInUser != null) {
            // Đăng nhập thành công -> Lưu session
            session.setAttribute("userInfo", loggedInUser);

            // 2. Lấy menu
            List<Auth> menuList = userService.getMenusByUser(loggedInUser.getId());
            session.setAttribute("menuList", menuList);

            return "redirect:/index";
        }

        // Đăng nhập thất bại
        model.addAttribute("msg", "Tài khoản hoặc mật khẩu không chính xác!");
        return "login";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}