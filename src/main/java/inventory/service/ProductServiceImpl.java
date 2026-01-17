package inventory.service;

import inventory.dao.ProductDAO;
import inventory.model.ProductInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.List;

@Service
@Transactional
public class ProductServiceImpl implements ProductService {

    @Autowired
    private ProductDAO productDAO;

    @Override
    public List<ProductInfo> getAllProducts() {
        return productDAO.getAllProducts();
    }

    @Override
    public List<ProductInfo> findProduct(String name) {
        return productDAO.findProduct(name);
    }

    @Override
    public List<ProductInfo> getProductsPaging(int page, int limit) {
        return productDAO.getProductsPaging((page - 1) * limit, limit);
    }

    @Override
    public long countTotalProducts() {
        return productDAO.countTotalProducts();
    }

    @Override
    public ProductInfo getProductById(int id) {
        return productDAO.getProductById(id);
    }

    @Override
    public void saveProduct(ProductInfo product) {
        // Nếu có ID -> Update
        if (product.getId() != null && product.getId() > 0) {
            product.setUpdateDate(Instant.now());
            productDAO.updateProduct(product);
        } else {
            // Nếu chưa có ID -> Insert mới
            product.setActiveFlag(1);
            product.setCreateDate(Instant.now());
            product.setUpdateDate(Instant.now());
            productDAO.saveProduct(product);
        }
    }

    @Override
    public void deleteProduct(int id) {
        productDAO.deleteProduct(id);
    }



    @Override
    public List<ProductInfo> getTopSellingProducts(int limit) {
        return productDAO.getTopSellingProducts(limit);
    }
}