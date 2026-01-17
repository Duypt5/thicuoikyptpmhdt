package inventory.dao;

import inventory.model.Invoice;
import java.util.List;

public interface InvoiceDAO {
    void save(Invoice invoice);
    // phtrang
    List<Invoice> list(int offset, int limit);
    long countTotal();
}