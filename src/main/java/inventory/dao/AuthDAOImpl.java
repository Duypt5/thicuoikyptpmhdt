package inventory.dao;
import inventory.model.Auth;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Repository
@Transactional
public class AuthDAOImpl implements AuthDAO {
    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public List<Auth> getAuthByRole(Integer roleId) {
        // Chỉ lấy các menu có ActiveFlag = 1 và Permission = 1
        String hql = "from Auth where role.id = :roleId and permission = 1 and activeFlag = 1";
        return sessionFactory.getCurrentSession()
                .createQuery(hql, Auth.class)
                .setParameter("roleId", roleId)
                .list();
    }
}