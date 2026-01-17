package inventory.dao;

import inventory.model.History;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
@Transactional
public class HistoryDAOImpl implements HistoryDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(History history) {
        sessionFactory.getCurrentSession().save(history);
    }

    @Override
    public List<History> findAll() {
        return sessionFactory.getCurrentSession()
                .createQuery("from History order by createDate desc", History.class)
                .list();
    }
}
