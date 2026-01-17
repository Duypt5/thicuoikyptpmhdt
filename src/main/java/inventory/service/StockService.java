package inventory.service;

import inventory.model.ProductInStock;
import java.util.List;

public interface StockService {
    List<ProductInStock> getAll();
}