package lk.jiat.system.ejb.bean;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.jiat.system.core.entity.Customer;
import lk.jiat.system.core.entity.User;
import lk.jiat.system.core.service.UserService;

import java.util.List;

@Stateless
public class UserSessionBean implements UserService {

    @PersistenceContext
    private EntityManager em;

    @Override
    public User getUserByEmail(String email) {
        return em.createNamedQuery("User.findByEmail", User.class)
                .setParameter("email", email)
                .getSingleResult();
    }

    @Override
    public List<User> getAllUsers() {
        try{
            return em.createNamedQuery("User.findAllUsers", User.class)
                    .getResultList();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return List.of();
    }

    @Override
    public User registerUser(User user) {
        em.persist(user);
        return user;
    }




    @Override
    public void updateUser(User user) {
        em.merge(user);

    }

    @Override
    public void deleteUser(User user) {
        em.remove(user);
    }

    @Override
    public boolean validate(String email, String password) {

        try{
            User user = em.createNamedQuery("User.findByEmail", User.class)
                    .setParameter("email", email).getSingleResult();

            return user != null && user.getPassword().equals(password);
        } catch (Exception e) {
            return false;
        }

    }
}
