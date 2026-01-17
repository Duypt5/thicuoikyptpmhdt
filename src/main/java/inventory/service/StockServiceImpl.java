package inventory.service;

import inventory.dao.ProductInStockDAO;
import inventory.model.ProductInStock;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class StockServiceImpl implements StockService {

    @Autowired
    private ProductInStockDAO productInStockDAO;

    @Override
    public List<ProductInStock> getAll() {
        // Lấy danh sách tồn kho từ DAO
        return productInStockDAO.findAll();
    }
}