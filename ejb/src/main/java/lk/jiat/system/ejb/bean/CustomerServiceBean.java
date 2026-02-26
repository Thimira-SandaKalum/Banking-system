package lk.jiat.system.ejb.bean;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.jiat.system.core.entity.Customer;
import lk.jiat.system.core.entity.User;
import lk.jiat.system.core.service.CustomerService;

@Stateless
public class CustomerServiceBean implements CustomerService {

    @PersistenceContext
    private EntityManager em;

    @Override
    public Customer registerCustomer(Customer customer) {
        em.persist(customer);
        return customer;
    }

    @Override
    public Customer getCustomerByUser(User user) {
        return null;
    }

}
