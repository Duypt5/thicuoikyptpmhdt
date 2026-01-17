package inventory.controller;

import inventory.model.Invoice;
import inventory.service.InvoiceService;
import inventory.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/invoice")
public class InvoiceController {

    @Autowired
    private InvoiceService invoiceService;

    @Autowired
    private ProductService productService;

    @GetMapping("/import")
    public String importForm(Model model, HttpSession session) {
        if (session.getAttribute("userInfo") == null) return "redirect:/login";

        Invoice invoice = new Invoice();
        invoice.setType(1); // NHẬP

        model.addAttribute("invoice", invoice);
        model.addAttribute("products", productService.getAllProducts());
        model.addAttribute("title", "Nhập kho");
        model.addAttribute("action", "import");
        return "invoice-form";
    }

    @GetMapping("/export")
    public String exportForm(Model model, HttpSession session) {
        if (session.getAttribute("userInfo") == null) return "redirect:/login";

        Invoice invoice = new Invoice();
        invoice.setType(2); // XUẤT

        model.addAttribute("invoice", invoice);
        model.addAttribute("products", productService.getAllProducts());
        model.addAttribute("title", "Xuất kho");
        model.addAttribute("action", "export");
        return "invoice-form";
    }

    @PostMapping("/save")
    public String saveInvoice(@ModelAttribute Invoice invoice, HttpSession session, Model model) {
        if (session.getAttribute("userInfo") == null) return "redirect:/login";

        try {
            invoiceService.saveInvoice(invoice);
        } catch (Exception e) {
            model.addAttribute("error", e.getMessage());
            model.addAttribute("products", productService.getAllProducts());
            model.addAttribute("title", invoice.getType() == 1 ? "Nhập kho" : "Xuất kho");
            model.addAttribute("action", invoice.getType() == 1 ? "import" : "export");
            return "invoice-form";
        }

        return "redirect:/invoice/list";
    }

    @GetMapping("/list")
    public String listInvoice(Model model, HttpSession session, @RequestParam(defaultValue = "1") int page) {
        if (session.getAttribute("userInfo") == null) return "redirect:/login";

        int limit = 10;
        model.addAttribute("invoices", invoiceService.listInvoices(page, limit));
        model.addAttribute("total", invoiceService.countTotal());
        model.addAttribute("currentPage", page);
        return "invoice-list";
    }
}