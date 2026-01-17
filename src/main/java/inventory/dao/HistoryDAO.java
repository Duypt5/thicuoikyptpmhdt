package inventory.dao;

import inventory.model.History;
import java.util.List;

public interface HistoryDAO {
    void save(History history);
    List<History> findAll();
}
