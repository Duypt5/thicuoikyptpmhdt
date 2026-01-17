package inventory.service;

import inventory.dao.InvoiceDAO;
import inventory.dao.ProductInStockDAO;
import inventory.model.Invoice;
import inventory.model.ProductInStock;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.List;

@Service
@Transactional
public class InvoiceServiceImpl implements InvoiceService {

    @Autowired
    private InvoiceDAO invoiceDAO;

    @Autowired
    private ProductInStockDAO productInStockDAO;

    @Override
    public void saveInvoice(Invoice invoice) throws Exception {
        // 1. Sinh mã hóa đơn
        String prefix = (invoice.getType() == 1) ? "NK-" : "XK-";
        invoice.setCode(prefix + System.currentTimeMillis());

        // 2. Logic kiểm tra xuất kho
        if (invoice.getType() == 2) {
            ProductInStock stock = productInStockDAO.findAll().stream()
                    .filter(s -> s.getProduct().getId().equals(invoice.getProduct().getId()))
                    .findFirst()
                    .orElse(null);

            if (stock == null || stock.getQty() < invoice.getQty()) {
                throw new Exception("Số lượng tồn kho không đủ!");
            }
        }

        // 3. Thiết lập thông tin mặc định
        invoice.setActiveFlag(1);
        invoice.setCreateDate(Instant.now());
        invoice.setUpdateDate(Instant.now());

        invoiceDAO.save(invoice);
    }

    @Override
    public List<Invoice> listInvoices(int page, int limit) {
        int offset = (page - 1) * limit;
        return invoiceDAO.list(offset, limit);
    }

    @Override
    public long countTotal() {
        return invoiceDAO.countTotal();
    }
}