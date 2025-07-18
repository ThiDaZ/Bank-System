package lk.thidas.app.core.service;

import jakarta.ejb.Remote;
import lk.thidas.app.core.model.Customer;
import lk.thidas.app.core.model.User;

import java.util.List;

@Remote
public interface CustomerService {

    List<Customer> getAllCustomer();
    Customer getCustomerById(Long id);
    Customer getCustomerByUsername(String username);
    Customer createCustomer(User user, String firstName, String lastName, String address, String mobile, String email);
    void updateCustomer(Customer customer);
    void deleteCustomer(Long id);
}
