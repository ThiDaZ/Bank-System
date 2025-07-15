package lk.thidas.app.ejb.bean;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.thidas.app.core.model.Customer;
import lk.thidas.app.core.service.CustomerService;

import java.util.List;

@Stateless
public class CustomerSessionBean implements CustomerService {

    @PersistenceContext
    private EntityManager em;

    @Override
    public List<Customer> getAllCustomer() {
        return  em.createNamedQuery("Customer.findAll", Customer.class).getResultList();
    }

    @Override
    public Customer getCustomerById(Long id) {
        if(id != null){
            return em.find(Customer.class, id);
        }
        return null;
    }

    @Override
    public Customer getCustomerByUsername(String username) {
        if(username != null){
            return em.createNamedQuery("Customer.findByUsername", Customer.class)
                    .setParameter("username", username)
                    .getSingleResult();
        }
        return null;
    }

    @Override
    public void createCustomer(Customer customer) {
        em.persist(customer);
    }

    @Override
    public void updateCustomer(Customer customer) {
        em.merge(customer);
    }

    @Override
    public void deleteCustomer(Long id) {
        em.remove(em.find(Customer.class, id));
    }
}
