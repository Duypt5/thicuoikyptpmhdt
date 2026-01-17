package inventory.service;

import inventory.model.Invoice;
import java.util.List;

public interface InvoiceService {
    void saveInvoice(Invoice invoice) throws Exception;
    List<Invoice> listInvoices(int page, int limit);
    long countTotal();
}