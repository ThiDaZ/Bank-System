package lk.thidas.app.ejb.bean;

import jakarta.ejb.Stateless;
import jakarta.ejb.TransactionAttribute;
import jakarta.ejb.TransactionAttributeType;
import jakarta.persistence.EntityExistsException;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.thidas.app.core.exception.AccountCreateException;
import lk.thidas.app.core.model.User;
import lk.thidas.app.core.service.UserService;
import lk.thidas.app.core.util.PasswordHasher;

import java.util.logging.Logger;

@Stateless
public class UserSessionBean implements UserService {

    // Checked when the username does not exist, so a login takes the same time either way.
    private static final String UNKNOWN_USER_HASH = PasswordHasher.hash("unknown-user");

    @PersistenceContext
    private EntityManager em;

    Logger logger = Logger.getLogger(UserSessionBean.class.getName());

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

    @TransactionAttribute(TransactionAttributeType.MANDATORY)
    @Override
    public User addUser(String username, String password) throws AccountCreateException {
        logger.info("Adding user with username: " + username);

        if (username == null || password == null) {
            throw new AccountCreateException("Username and password cannot be null");
        }

        User user = new User();
        user.setUsername(username);
        user.setPassword(PasswordHasher.hash(password));

        try {
            em.persist(user);
            logger.info("User added successfully with username: " + username);
            return user;
        } catch (EntityExistsException e) {
            throw new AccountCreateException("User already exists with username: " + username);
        } catch (Exception e) {
            throw new AccountCreateException("Failed to add user: " + e.getMessage());
        }
    }


    @Override
    public void updateUser(User user) {

    }

    @Override
    public void deleteUser(Long id) {

    }

    @Override
    public boolean validateUser(String username, String password) {
        User user = em.createNamedQuery("User.findByUsername", User.class)
                .setParameter("username", username)
                .getResultStream()
                .findFirst()
                .orElse(null);

        boolean passwordMatches = PasswordHasher.verify(password, user != null ? user.getPassword() : UNKNOWN_USER_HASH);
        return user != null && passwordMatches;
    }
}
