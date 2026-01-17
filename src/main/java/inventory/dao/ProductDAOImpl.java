package inventory.dao;

import inventory.model.ProductInfo;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.List;

@Repository
@Transactional
public class ProductDAOImpl implements ProductDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public List<ProductInfo> getAllProducts() {
        return sessionFactory.getCurrentSession()
                .createQuery("from ProductInfo order by id desc", ProductInfo.class)
                .list();
    }

    @Override
    public void updateProduct(ProductInfo product) {
        sessionFactory.getCurrentSession().update(product);
    }

    @Override
    public void saveProduct(ProductInfo product) {
        if (product.getActiveFlag() == null) {
            product.setActiveFlag(1);
        }
        if (product.getId() == null) {
            product.setCreateDate(Instant.now());
        }
        product.setUpdateDate(Instant.now());
        sessionFactory.getCurrentSession().saveOrUpdate(product);
    }

    @Override
    public ProductInfo getProductById(int id) {
        return sessionFactory.getCurrentSession().get(ProductInfo.class, id);
    }

    @Override
    public void deleteProduct(int id) {
        ProductInfo product = getProductById(id);
        if (product != null) {
            sessionFactory.getCurrentSession().delete(product);
        }
    }

    @Override
    public List<ProductInfo> findProduct(String keyword) {
        String hql = "from ProductInfo p where lower(p.name) like :kw or lower(p.code) like :kw order by p.id desc";
        return sessionFactory.getCurrentSession()
                .createQuery(hql, ProductInfo.class)
                .setParameter("kw", "%" + keyword.toLowerCase() + "%")
                .list();
    }

    @Override
    public List<ProductInfo> getProductsPaging(int offset, int limit) {
        return sessionFactory.getCurrentSession()
                .createQuery("from ProductInfo order by id desc", ProductInfo.class)
                .setFirstResult(offset)
                .setMaxResults(limit)
                .list();
    }

    @Override
    public long countTotalProducts() {
        return (long) sessionFactory.getCurrentSession()
                .createQuery("select count(*) from ProductInfo")
                .uniqueResult();
    }

    // Hàm lấy top bán chạy
    @Override
    public List<ProductInfo> getTopSellingProducts(int limit) {
        String hql = "SELECT i.product FROM Invoice i WHERE i.type = 2 GROUP BY i.product ORDER BY SUM(i.qty) DESC";
        return sessionFactory.getCurrentSession()
                .createQuery(hql, ProductInfo.class)
                .setMaxResults(limit)
                .list();
    }
}