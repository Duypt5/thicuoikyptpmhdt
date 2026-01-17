package inventory.service;

import inventory.model.History;
import java.util.List;

public interface HistoryService {
    List<History> findAll();
    void save(History history);
}