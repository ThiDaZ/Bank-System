package lk.thidas.app.core.service;

import lk.thidas.app.core.model.User;

public interface UserService {
    User getUserByUsername(String username);
    User getUserById(Long id);
    void addUser(User user);
    void updateUser(User user);
    void deleteUser(Long id);
    boolean validateUser(String username, String password);

}
