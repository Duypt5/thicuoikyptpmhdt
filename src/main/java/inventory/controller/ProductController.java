package inventory.controller;

import inventory.model.ProductInfo;
import inventory.service.CategoryService;
import inventory.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.propertyeditors.CustomDateEditor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.*;

import java.text.SimpleDateFormat;
import java.util.Date;

@Controller
public class ProductController {

    @Autowired
    private ProductService productService;

    @Autowired
    private CategoryService categoryService;

    @InitBinder
    public void initBinder(WebDataBinder binder) {
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        binder.registerCustomEditor(Date.class, new CustomDateEditor(dateFormat, true));
    }

    @GetMapping("/product/add")
    public String add(Model model) {
        model.addAttribute("title", "Thêm sản phẩm mới");

        model.addAttribute("product", new ProductInfo());
        model.addAttribute("categories", categoryService.getAllCategories());
        return "product-action";
    }

    @GetMapping("/product/edit/{id}")
    public String edit(Model model, @PathVariable("id") int id) {
        ProductInfo productInfo = productService.getProductById(id);
        if (productInfo != null) {
            model.addAttribute("title", "Sửa sản phẩm");

            model.addAttribute("product", productInfo);
            model.addAttribute("categories", categoryService.getAllCategories());
            return "product-action";
        }
        return "redirect:/index";
    }

    @PostMapping("/product/save")

    public String save(@ModelAttribute("product") ProductInfo productInfo) {
        productService.saveProduct(productInfo);
        return "redirect:/index";
    }

    @GetMapping("/product/delete/{id}")
    public String delete(@PathVariable("id") int id) {
        productService.deleteProduct(id);
        return "redirect:/index";
    }
}