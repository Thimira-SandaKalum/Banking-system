package lk.jiat.system.core.service;

import jakarta.ejb.Remote;
import lk.jiat.system.core.entity.Customer;
import lk.jiat.system.core.entity.User;

@Remote
public interface CustomerService {
    Customer registerCustomer(Customer customer);
    Customer getCustomerByUser(User user);
}
