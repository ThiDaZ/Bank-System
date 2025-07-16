package lk.thidas.app.core.service;

import jakarta.ejb.Remote;
import lk.thidas.app.core.model.Customer;

import java.util.List;

@Remote
public interface CustomerService {

    List<Customer> getAllCustomer();
    Customer getCustomerById(Long id);
    Customer getCustomerByUsername(String username);
    void createCustomer(Customer customer);
    void updateCustomer(Customer customer);
    void deleteCustomer(Long id);
}
