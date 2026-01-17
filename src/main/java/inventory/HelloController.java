package inventory;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
class HelloControllerController {
    @GetMapping("/Hello")
    public String index(){
        return "index";
    }
}


