package inventory.service;

import inventory.model.ProductInfo;
import java.util.List;

public interface ProductService {
    List<ProductInfo> getAllProducts();

    List<ProductInfo> findProduct(String name);

    List<ProductInfo> getProductsPaging(int page, int limit);

    long countTotalProducts();

    ProductInfo getProductById(int id);

    void saveProduct(ProductInfo product);

    void deleteProduct(int id);


    List<ProductInfo> getTopSellingProducts(int limit);
}