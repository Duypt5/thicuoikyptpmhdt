package inventory.dao;

import inventory.model.ProductInStock;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
@Transactional
public class ProductInStockDAOImpl implements ProductInStockDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public List<ProductInStock> findAll() {
        return sessionFactory
                .getCurrentSession()
                .createQuery("from ProductInStock", ProductInStock.class)
                .list();
    }
}
