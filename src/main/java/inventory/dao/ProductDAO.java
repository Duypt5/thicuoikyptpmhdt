package inventory.dao;

import inventory.model.ProductInfo;
import java.util.List;

public interface ProductDAO {
    List<ProductInfo> getAllProducts();

    void saveProduct(ProductInfo product);

    void updateProduct(ProductInfo product);

    void deleteProduct(int id);

    ProductInfo getProductById(int id);

    List<ProductInfo> findProduct(String keyword);

    List<ProductInfo> getProductsPaging(int offset, int limit);

    long countTotalProducts();


    List<ProductInfo> getTopSellingProducts(int limit);
}