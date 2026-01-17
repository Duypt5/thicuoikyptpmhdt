package inventory.dao;

import inventory.model.User;
import inventory.model.UserRole;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
@Transactional
public class UserDAOImpl implements UserDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public User findUser(String username, String password) {

        String hql = "FROM User u WHERE u.userName = :user AND u.password = :pass AND u.activeFlag = 1";
        List<User> result = sessionFactory.getCurrentSession()
                .createQuery(hql, User.class)
                .setParameter("user", username)
                .setParameter("pass", password)
                .list();

        if (result != null && !result.isEmpty()) {
            return result.get(0);
        }
        return null;
    }

    @Override
    public List<UserRole> getUserRoles(Integer userId) {
        // Lấy danh sách Role dựa trên userId
        String hql = "FROM UserRole ur WHERE ur.user.id = :userId";
        return sessionFactory.getCurrentSession()
                .createQuery(hql, UserRole.class)
                .setParameter("userId", userId)
                .list();
    }
}