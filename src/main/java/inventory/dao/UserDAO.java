package inventory.dao;

import inventory.model.User;
import inventory.model.UserRole;
import java.util.List;

public interface UserDAO {
    User findUser(String username, String password);
    List<UserRole> getUserRoles(Integer userId); // Thêm dòng này
}