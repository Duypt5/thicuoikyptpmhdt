package inventory.dao;
import inventory.model.Auth;
import java.util.List;

public interface AuthDAO {
    // Lấy danh sách quyền (bao gồm thông tin Menu) dựa trên Role của User
    List<Auth> getAuthByRole(Integer roleId);
}