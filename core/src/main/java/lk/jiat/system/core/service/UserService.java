package lk.jiat.system.core.service;

import jakarta.ejb.Remote;
import lk.jiat.system.core.entity.Customer;
import lk.jiat.system.core.entity.User;

import java.util.List;

@Remote
public interface UserService {
    User getUserByEmail(String email);
    List<User> getAllUsers();
    User registerUser(User user);
    void updateUser(User user);
    void deleteUser(User user);
    boolean validate(String email, String password);

}
