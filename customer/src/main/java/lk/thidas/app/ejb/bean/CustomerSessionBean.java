package lk.thidas.app.ejb.bean;

import jakarta.annotation.security.RolesAllowed;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityExistsException;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.thidas.app.core.exception.AccountCreateException;
import lk.thidas.app.core.model.Customer;
import lk.thidas.app.core.model.User;
import lk.thidas.app.core.service.CustomerService;

import java.time.LocalDateTime;
import java.util.List;

@Stateless
public class CustomerSessionBean implements CustomerService {

    @PersistenceContext
    private EntityManager em;

    @Override
    public List<Customer> getAllCustomer() {
        return em.createNamedQuery("Customer.findAll", Customer.class).getResultList();
    }

    @Override
    public Customer getCustomerById(Long id) {
        if (id != null) {
            return em.find(Customer.class, id);
        }
        return null;
    }

    @Override
    public Customer getCustomerByUsername(String username) {
        if (username != null) {
            return em.createNamedQuery("Customer.findByUsername", Customer.class)
                    .setParameter("username", username)
                    .getSingleResult();
        }
        return null;
    }

    @RolesAllowed({"ADMIN"})
    @Override
    public Customer createCustomer(User user, String firstName, String lastName, String address, String mobile, String email) {

        if (user == null || firstName == null || lastName == null || address == null || mobile == null || email == null) {
            throw new AccountCreateException("User, first name, last name, address, mobile and email cannot be null");
        }

        Customer customer = new Customer();
        customer.setFirstName(firstName);
        customer.setLastName(lastName);
        customer.setAddress(address);
        customer.setEmail(email);
        customer.setPhoneNumber(mobile);
        customer.setUser(user);
        customer.setCreatedAt(LocalDateTime.now());

        try {
            em.persist(customer);
            return customer;
        } catch (EntityExistsException e) {
            throw new AccountCreateException("Customer already exists with username: " + user.getUsername());
        } catch (Exception e) {
            throw new AccountCreateException("Failed to create customer: " + e.getMessage());
        }
    }


    @RolesAllowed({"ADMIN"})
    @Override
    public void updateCustomer(Customer customer) {
        em.merge(customer);
    }

    @RolesAllowed({"ADMIN"})
    @Override
    public void deleteCustomer(Long id) {
        em.remove(em.find(Customer.class, id));
    }
}
