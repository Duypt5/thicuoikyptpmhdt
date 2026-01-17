package inventory.service;

import inventory.dao.AuthDAO;
import inventory.dao.UserDAO;
import inventory.model.Auth;
import inventory.model.User;
import inventory.model.UserRole;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;

@Service
@Transactional
public class UserServiceImpl implements UserService {

    @Autowired
    private UserDAO userDAO;

    @Autowired
    private AuthDAO authDAO;

    @Override
    public User login(String username, String password) {
        return userDAO.findUser(username, password);
    }

    @Override
    public List<Auth> getMenusByUser(int userId) {
        List<UserRole> roles = userDAO.getUserRoles(userId);
        if (roles != null && !roles.isEmpty()) {

            return authDAO.getAuthByRole(roles.get(0).getRole().getId());
        }
        return new ArrayList<>();
    }
}