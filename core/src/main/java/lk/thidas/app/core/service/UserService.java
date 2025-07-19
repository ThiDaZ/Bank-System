package lk.thidas.app.core.service;

import jakarta.ejb.Remote;
import lk.thidas.app.core.model.User;

@Remote
public interface UserService {
    User getUserByUsername(String username);
    User getUserById(Long id);
    User addUser(String username, String password);
    void updateUser(User user);
    void deleteUser(Long id);
    boolean validateUser(String username, String password);

}
