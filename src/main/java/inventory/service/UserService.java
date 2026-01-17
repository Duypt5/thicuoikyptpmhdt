package inventory.service;

import inventory.model.Auth;
import inventory.model.User;
import java.util.List;

public interface UserService {
    User login(String username, String password);
    List<Auth> getMenusByUser(int userId);
}