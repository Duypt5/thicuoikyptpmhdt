package inventory.service;

import inventory.dao.HistoryDAO;
import inventory.model.History;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.List;

@Service
@Transactional
public class HistoryServiceImpl implements HistoryService {

    @Autowired
    private HistoryDAO historyDAO;

    @Override
    public List<History> findAll() {
        return historyDAO.findAll();
    }

    @Override
    public void save(History history) {
        // Tự động thiết lập thời gian khi lưu lịch sử
        history.setCreateDate(Instant.now());
        history.setUpdateDate(Instant.now());
        history.setActiveFlag(1);
        historyDAO.save(history);
    }
}