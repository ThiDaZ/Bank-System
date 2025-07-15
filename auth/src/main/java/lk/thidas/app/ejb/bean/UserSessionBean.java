package lk.thidas.app.ejb.bean;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.thidas.app.core.model.User;
import lk.thidas.app.core.service.UserService;

@Stateless
public class UserSessionBean implements UserService {

    @PersistenceContext
    private EntityManager em;

    @Override
    public User getUserByUsername(String username) {

        return em.createNamedQuery("User.findByUsername", User.class)
                .setParameter("username", username)
                .getSingleResult();
    }

    @Override
    public User getUserById(Long id) {
        return null;
    }

    @Override
    public void addUser(User user) {

    }

    @Override
    public void updateUser(User user) {

    }

    @Override
    public void deleteUser(Long id) {

    }

    @Override
    public boolean validateUser(String username, String password) {
            User user = em.createNamedQuery("User.findByUsernameAndPassword", User.class)
                    .setParameter("username", username)
                    .setParameter("password", password)
                    .getSingleResult();

            return user != null;
    }
}
