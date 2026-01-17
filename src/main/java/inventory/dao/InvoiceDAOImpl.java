package inventory.dao;

import inventory.model.History;
import inventory.model.Invoice;
import inventory.model.ProductInStock;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.List;

@Repository
@Transactional
public class InvoiceDAOImpl implements InvoiceDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(Invoice invoice) {
        Session session = sessionFactory.getCurrentSession();

        // 1. LƯU HÓA ĐƠN
        invoice.setCreateDate(Instant.now());
        invoice.setUpdateDate(Instant.now());
        session.save(invoice);

        // 2. TÍNH SỐ LƯỢNG THAY ĐỔI
        int changeQty = (invoice.getType() == 1)
                ? invoice.getQty()      // Nhập
                : -invoice.getQty();    // Xuất

        // 3. TÌM TỒN KHO
        String hqlFind = "from ProductInStock where product.id = :pid";
        ProductInStock stock = session.createQuery(hqlFind, ProductInStock.class)
                .setParameter("pid", invoice.getProduct().getId())
                .uniqueResult();

        // 4. CẬP NHẬT / TẠO TỒN KHO
        if (stock == null) {
            ProductInStock newStock = new ProductInStock();
            newStock.setProduct(invoice.getProduct());
            newStock.setQty(changeQty);
            newStock.setActiveFlag(1);
            newStock.setCreateDate(Instant.now());
            newStock.setUpdateDate(Instant.now());
            session.save(newStock);
        } else {
            stock.setQty(stock.getQty() + changeQty);
            stock.setUpdateDate(Instant.now());
            session.update(stock);
        }

        // 5. 🔥 LƯU LỊCH SỬ
        History history = new History();
        history.setActionName(invoice.getType() == 1 ? "Nhập kho" : "Xuất kho");
        history.setType(invoice.getType());
        history.setProduct(invoice.getProduct());
        history.setQty(invoice.getQty());
        history.setPrice(invoice.getPrice());
        history.setActiveFlag(1);
        history.setCreateDate(Instant.now());
        history.setUpdateDate(Instant.now());

        session.save(history);

        System.out.println(">>> SAVE HISTORY OK <<<");
    }

    @Override
    public List<Invoice> list(int offset, int limit) {
        return sessionFactory.getCurrentSession()
                .createQuery("from Invoice order by createDate desc", Invoice.class)
                .setFirstResult(offset)
                .setMaxResults(limit)
                .list();
    }

    @Override
    public long countTotal() {
        return (long) sessionFactory.getCurrentSession()
                .createQuery("select count(*) from Invoice")
                .uniqueResult();
    }
}
