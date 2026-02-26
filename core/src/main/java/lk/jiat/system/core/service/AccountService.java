package lk.jiat.system.core.service;

import jakarta.ejb.Remote;
import lk.jiat.system.core.entity.Account;
import lk.jiat.system.core.entity.Customer;

import java.util.List;

@Remote
public interface AccountService {
    void createAccount (Account account);
    void updateAccount (Account account);
    String generateAccountNo();
    List<Account> getAccountsByCustomer(Customer customer);
    Account getAccountByAccountNo(String accountNo);
    List<Account> getAllAccounts();
    void debitFromAccount (String accountNo, double amount);
    void creditToAccount (String accountNo, double amount);
}
