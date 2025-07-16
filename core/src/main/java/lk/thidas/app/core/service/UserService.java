package lk.thidas.app.core.service;

import jakarta.ejb.Remote;
import lk.thidas.app.core.model.User;

@Remote
public interface UserService {
    User getUserByUsername(String username);
    User getUserById(Long id);
    void addUser(User user);
    void updateUser(User user);
    void deleteUser(Long id);
    boolean validateUser(String username, String password);

}
