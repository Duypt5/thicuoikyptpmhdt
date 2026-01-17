package inventory.dao;

import inventory.model.ProductInStock;
import java.util.List;

public interface ProductInStockDAO {
    List<ProductInStock> findAll();
}
